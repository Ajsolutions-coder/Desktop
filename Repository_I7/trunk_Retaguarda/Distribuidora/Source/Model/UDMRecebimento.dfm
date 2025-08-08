object DMRecebimento: TDMRecebimento
  Height = 733
  Width = 1247
  object fdtrnsRecebimento: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 64
    Top = 32
  end
  object fdqryLISTA_RECEBIMENTO: TFDQuery
    OnCalcFields = fdqryLISTA_RECEBIMENTOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecebimento
    SQL.Strings = (
      'select distinct'
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_empresa,'
      '    tb_recebimento.rec_tipo,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_cliente,'
      '    tb_recebimento.rec_dt_emissao,'
      '    tb_recebimento.rec_dt_vencimento,'
      
        '    case tb_recebimento.rec_aberto when '#39'S'#39' then iif((current_da' +
        'te <= (select(DATA) from SP_PROXIMO_DIA_UTIL(tb_recebimento.rec_' +
        'dt_vencimento))), 0, (current_date - tb_recebimento.rec_dt_venci' +
        'mento))'
      
        '                                   when '#39'N'#39' then (tb_recebimento' +
        '.rec_dias_atraso) '
      '                                  end as rec_dias_atraso,'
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
      '    (coalesce(tb_recebimento.rec_valor, 0)'
      '     - coalesce(tb_recebimento.rec_valor_desc_cartao, 0)'
      '     - coalesce(tb_recebimento.rec_valor_desconto, 0)'
      '     + coalesce(tb_recebimento.rec_valor_acrescimo, 0)'
      '     /* + coalesce(tb_recebimento.rec_valor_juros, 0) */'
      '    ) as VALOR_DOCUMENTO,'
      
        '    (select coalesce(valor_aberto, 0) from sp_recebimento_aberto' +
        '(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date' +
        ')) as VALOR_ABERTO,'
      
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
      '    tb_recebimento.rec_boleto_antecipado,'
      '    tb_recebimento.rec_boleto,'
      '    tb_recebimento.rec_perc_comissao,'
      '    tb_recebimento.rec_valor_comissao,'
      '    tb_recebimento.rec_vendedor,'
      '    tb_vendedor.vdr_rsocial_nome,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_recebimento.rec_forma_pagto,'
      '    (tb_boleto_conf.bolc_banco||'#39'-'#39'||'
      '     tb_boleto_conf.bolc_banco_nome||'#39'/'#39'||'
      '     tb_boleto_conf.bolc_cedente_agencia||'#39'-'#39'||'
      '     tb_boleto_conf.bolc_cedente_agencia_dig||'#39'/'#39'||'
      '     tb_boleto_conf.bolc_cedente_conta||'#39'-'#39
      '     ||tb_boleto_conf.bolc_cedente_conta_dig) as Dados_boleto,'
      '     tb_recebimento.rec_representada,'
      '     tb_representada.rep_rsocial_nome'
      'from tb_recebimento'
      
        '   left outer join tb_vendedor on (tb_recebimento.rec_empresa = ' +
        'tb_vendedor.vdr_empresa) and (tb_recebimento.rec_vendedor = tb_v' +
        'endedor.vdr_id)'
      
        '   left outer join tb_cliente on (tb_recebimento.rec_empresa = t' +
        'b_cliente.cli_empresa) and (tb_recebimento.rec_cliente = tb_clie' +
        'nte.cli_id)'
      
        '   left outer join tb_representada on (tb_recebimento.rec_empres' +
        'a = tb_representada.rep_empresa) and (tb_recebimento.rec_represe' +
        'ntada = tb_representada.rep_id)'
      
        '   left outer join tb_boleto on (tb_recebimento.rec_empresa = tb' +
        '_boleto.bol_empresa) and (tb_recebimento.rec_id = tb_boleto.bol_' +
        'recebimento)'
      
        '   left outer join tb_boleto_conf on (tb_boleto.bol_empresa = tb' +
        '_boleto_conf.bolc_empresa) and (tb_boleto.bol_boleto_conf = tb_b' +
        'oleto_conf.bolc_id)'
      
        '   left outer join tb_emp_conf_cadastros on (tb_recebimento.rec_' +
        'empresa = tb_emp_conf_cadastros.empc_empresa)'
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_dt_emissao = :rec_dt_emissao)'
      '   )'
      'order by tb_recebimento.rec_id desc')
    Left = 64
    Top = 82
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'REC_DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
        Value = 42335d
      end>
    object fdqryLISTA_RECEBIMENTOREC_EMPRESA: TIntegerField
      FieldName = 'REC_EMPRESA'
      Origin = 'REC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_RECEBIMENTOREC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'REC_TIPO'
      Origin = 'REC_TIPO'
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_RECEBIMENTOREC_DOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqryLISTA_RECEBIMENTOREC_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
    end
    object fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Dt. Vencto'
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object fdqryLISTA_RECEBIMENTOVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Docto'
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOVALOR_ABERTO: TBCDField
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
    object fdqryLISTA_RECEBIMENTOREC_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
    end
    object fdqryLISTA_RECEBIMENTOCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_RECEBIMENTOREC_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'REC_DT_LANCAMENTO'
      Origin = 'REC_DT_LANCAMENTO'
    end
    object fdqryLISTA_RECEBIMENTOREC_VALOR: TBCDField
      DisplayLabel = 'Valor Doc.'
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'REC_VALOR_DESCONTO'
      Origin = 'REC_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Acr'#233'scimo'
      FieldName = 'REC_VALOR_ACRESCIMO'
      Origin = 'REC_VALOR_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'REC_USUARIO'
      Origin = 'REC_USUARIO'
    end
    object fdqryLISTA_RECEBIMENTOREC_ABERTO: TStringField
      DisplayLabel = 'Aberto'
      FieldName = 'REC_ABERTO'
      Origin = 'REC_ABERTO'
      Size = 1
    end
    object fdqryLISTA_RECEBIMENTOREC_SELECIONADO: TStringField
      FieldName = 'REC_SELECIONADO'
      Origin = 'REC_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_RECEBIMENTOREC_OBSERVACAO: TBlobField
      FieldName = 'REC_OBSERVACAO'
      Origin = 'REC_OBSERVACAO'
    end
    object fdqryLISTA_RECEBIMENTOREC_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'REC_ORIGEM'
      Origin = 'REC_ORIGEM'
      Size = 30
    end
    object fdqryLISTA_RECEBIMENTOREC_ID_ORIGEM: TIntegerField
      DisplayLabel = 'C'#243'd. Origem'
      FieldName = 'REC_ID_ORIGEM'
      Origin = 'REC_ID_ORIGEM'
    end
    object fdqryLISTA_RECEBIMENTOREC_PLANO_CONTAS: TIntegerField
      DisplayLabel = 'Plano de Contas'
      FieldName = 'REC_PLANO_CONTAS'
      Origin = 'REC_PLANO_CONTAS'
    end
    object fdqryLISTA_RECEBIMENTOREC_NOSSO_NUMERO: TIntegerField
      FieldName = 'REC_NOSSO_NUMERO'
      Origin = 'REC_NOSSO_NUMERO'
    end
    object fdqryLISTA_RECEBIMENTODATA_ULT_REC: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dt. Pagto'
      FieldName = 'DATA_ULT_REC'
      Origin = 'DATA_ULT_REC'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RECEBIMENTOREC_JUROS: TBCDField
      DisplayLabel = 'Juros (%)'
      FieldName = 'REC_JUROS'
      Origin = 'REC_JUROS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_COBRAR_JUROS: TStringField
      Alignment = taCenter
      DisplayLabel = 'Cobr.Juros'
      FieldName = 'REC_COBRAR_JUROS'
      Origin = 'REC_COBRAR_JUROS'
      Size = 1
    end
    object fdqryLISTA_RECEBIMENTOREC_VALOR_JUROS: TBCDField
      DisplayLabel = 'Juros Rec.'
      FieldName = 'REC_VALOR_JUROS'
      Origin = 'REC_VALOR_JUROS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOFC_VALOR_TOTAL: TCurrencyField
      DisplayLabel = 'Valor Total'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryLISTA_RECEBIMENTOFC_DIAS_ATRASO: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'Dias Atraso'
      FieldKind = fkInternalCalc
      FieldName = 'FC_DIAS_ATRASO'
    end
    object fdqryLISTA_RECEBIMENTOFC_VALOR_ABERTO: TCurrencyField
      DisplayLabel = 'Valor Aberto'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_ABERTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryLISTA_RECEBIMENTOJUROS_ABERTO: TBCDField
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
    object fdqryLISTA_RECEBIMENTOJUROS_TOTAL: TBCDField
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
    object fdqryLISTA_RECEBIMENTOREC_VALOR_MULTA: TBCDField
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
    object fdqryLISTA_RECEBIMENTOREC_MULTA: TBCDField
      DisplayLabel = 'Multa(%)'
      FieldName = 'REC_MULTA'
      Origin = 'REC_MULTA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_PERC_COMISSAO: TBCDField
      DisplayLabel = 'Comiss'#227'o(%)'
      FieldName = 'REC_PERC_COMISSAO'
      Origin = 'REC_PERC_COMISSAO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_VALOR_COMISSAO: TBCDField
      DisplayLabel = 'Valor Comiss'#227'o'
      FieldName = 'REC_VALOR_COMISSAO'
      Origin = 'REC_VALOR_COMISSAO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_VENDEDOR: TIntegerField
      DisplayLabel = 'Vendedor'
      FieldName = 'REC_VENDEDOR'
      Origin = 'REC_VENDEDOR'
    end
    object fdqryLISTA_RECEBIMENTOVDR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Vendedor'
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_RECEBIMENTOREC_BOLETO_ANTECIPADO: TStringField
      DisplayLabel = 'Boleto Antecipado'
      FieldName = 'REC_BOLETO_ANTECIPADO'
      Origin = 'REC_BOLETO_ANTECIPADO'
      Size = 1
    end
    object fdqryLISTA_RECEBIMENTOREC_BOLETO: TStringField
      DisplayLabel = 'Boleto'
      FieldName = 'REC_BOLETO'
      Origin = 'REC_BOLETO'
      Size = 1
    end
    object fdqryLISTA_RECEBIMENTOREC_DIAS_ATRASO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dias Atraso'
      FieldName = 'REC_DIAS_ATRASO'
      Origin = 'REC_DIAS_ATRASO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RECEBIMENTOREC_FORMA_PAGTO: TIntegerField
      DisplayLabel = 'Forma Pagto'
      FieldName = 'REC_FORMA_PAGTO'
      Origin = 'REC_FORMA_PAGTO'
    end
    object fdqryLISTA_RECEBIMENTODADOS_BOLETO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dados da Conta'
      DisplayWidth = 50
      FieldName = 'DADOS_BOLETO'
      Origin = 'DADOS_BOLETO'
      ProviderFlags = []
      ReadOnly = True
      Size = 129
    end
    object fdqryLISTA_RECEBIMENTOREC_REPRESENTADA: TIntegerField
      DisplayLabel = 'C'#243'd. Rep.'
      FieldName = 'REC_REPRESENTADA'
      Origin = 'REC_REPRESENTADA'
    end
    object fdqryLISTA_RECEBIMENTOREP_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social Representada'
      FieldName = 'REP_RSOCIAL_NOME'
      Origin = 'REP_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object fdqryTB_RECEBIMENTO: TFDQuery
    OnCalcFields = fdqryTB_RECEBIMENTOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecebimento
    SQL.Strings = (
      'select '
      '   '
      
        '    ( coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_recebi' +
        'mento.rec_valor_desc_cartao, 0) - coalesce(tb_recebimento.rec_va' +
        'lor_desconto, 0) + coalesce(tb_recebimento.rec_valor_acrescimo, ' +
        '0) + coalesce(tb_recebimento.rec_valor_juros, 0) ) as VALOR_DOCU' +
        'MENTO,'
      
        '    (select coalesce(valor_aberto, 0) from sp_recebimento_aberto' +
        '(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date' +
        ')) as VALOR_ABERTO,'
      
        '    (select coalesce(valor_juros, 0) from sp_rec_juros_aberto(tb' +
        '_recebimento.rec_empresa, tb_recebimento.rec_id, current_date)) ' +
        'as VALOR_JUROS,    '
      
        '    case tb_recebimento.rec_aberto when '#39'S'#39' then (current_date -' +
        ' (select(DATA) from SP_PROXIMO_DIA_UTIL(tb_recebimento.rec_dt_ve' +
        'ncimento))) '
      
        '                                   when '#39'N'#39' then (tb_recebimento' +
        '.rec_dias_atraso) '
      '                                   end as rec_dias_atraso,'
      '    tb_recebimento.*'
      'from tb_recebimento'
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_id = :rec_id)'
      '   )')
    Left = 64
    Top = 286
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REC_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_RECEBIMENTOREC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_RECEBIMENTOREC_EMPRESA: TIntegerField
      FieldName = 'REC_EMPRESA'
      Origin = 'REC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_RECEBIMENTOREC_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'REC_TIPO'
      Origin = 'REC_TIPO'
      Size = 2
    end
    object fdqryTB_RECEBIMENTOREC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      Size = 2
    end
    object fdqryTB_RECEBIMENTOREC_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
    end
    object fdqryTB_RECEBIMENTOREC_DT_EMISSAO: TDateField
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
    end
    object fdqryTB_RECEBIMENTOREC_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Data Vencimento'
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object fdqryTB_RECEBIMENTOREC_DT_LANCAMENTO: TSQLTimeStampField
      Alignment = taCenter
      DisplayLabel = 'Data Lan'#231'amento'
      FieldName = 'REC_DT_LANCAMENTO'
      Origin = 'REC_DT_LANCAMENTO'
    end
    object fdqryTB_RECEBIMENTOREC_DOCUMENTO: TStringField
      Alignment = taCenter
      DisplayLabel = 'Documento'
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqryTB_RECEBIMENTOVALOR_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Aberto'
      FieldName = 'VALOR_ABERTO'
      Origin = 'VALOR_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEBIMENTOREC_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEBIMENTOREC_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'REC_VALOR_DESCONTO'
      Origin = 'REC_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEBIMENTOREC_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Valor Acr'#233'scimo'
      FieldName = 'REC_VALOR_ACRESCIMO'
      Origin = 'REC_VALOR_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEBIMENTOREC_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'REC_USUARIO'
      Origin = 'REC_USUARIO'
    end
    object fdqryTB_RECEBIMENTOREC_ABERTO: TStringField
      DisplayLabel = 'Aberto'
      FieldName = 'REC_ABERTO'
      Origin = 'REC_ABERTO'
      Visible = False
      Size = 1
    end
    object fdqryTB_RECEBIMENTOREC_SELECIONADO: TStringField
      DisplayLabel = 'Selecionado'
      FieldName = 'REC_SELECIONADO'
      Origin = 'REC_SELECIONADO'
      Size = 1
    end
    object fdqryTB_RECEBIMENTOREC_OBSERVACAO: TBlobField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'REC_OBSERVACAO'
      Origin = 'REC_OBSERVACAO'
    end
    object fdqryTB_RECEBIMENTOREC_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      DisplayWidth = 30
      FieldName = 'REC_ORIGEM'
      Origin = 'REC_ORIGEM'
      Size = 30
    end
    object fdqryTB_RECEBIMENTOREC_ID_ORIGEM: TIntegerField
      DisplayLabel = 'C'#243'digo Origem'
      FieldName = 'REC_ID_ORIGEM'
      Origin = 'REC_ID_ORIGEM'
    end
    object fdqryTB_RECEBIMENTOFC_VALOR_TOTAL: TFloatField
      DisplayLabel = 'Valor Total'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
    end
    object fdqryTB_RECEBIMENTOVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Documento'
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEBIMENTOREC_VALOR_DESC_CARTAO: TBCDField
      DisplayLabel = 'Valor Desc. Cart'#227'o'
      FieldName = 'REC_VALOR_DESC_CARTAO'
      Origin = 'REC_VALOR_DESC_CARTAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEBIMENTOREC_SISTEMA: TStringField
      DisplayLabel = 'Sistema'
      FieldName = 'REC_SISTEMA'
      Origin = 'REC_SISTEMA'
      Size = 10
    end
    object fdqryTB_RECEBIMENTOREC_PAGO_CARTAO: TStringField
      DisplayLabel = 'Pago no Cart'#227'o'
      FieldName = 'REC_PAGO_CARTAO'
      Origin = 'REC_PAGO_CARTAO'
      Size = 1
    end
    object fdqryTB_RECEBIMENTOREC_BOLETO: TStringField
      DisplayLabel = 'Boleto Impresso'
      FieldName = 'REC_BOLETO'
      Origin = 'REC_BOLETO'
      Size = 1
    end
    object fdqryTB_RECEBIMENTOREC_VENDA: TIntegerField
      DisplayLabel = 'Venda'
      FieldName = 'REC_VENDA'
      Origin = 'REC_VENDA'
    end
    object fdqryTB_RECEBIMENTOREC_PLANO_CONTAS: TIntegerField
      DisplayLabel = 'Plano de Contas'
      FieldName = 'REC_PLANO_CONTAS'
      Origin = 'REC_PLANO_CONTAS'
    end
    object fdqryTB_RECEBIMENTOREC_CAIXA: TIntegerField
      DisplayLabel = 'Caixa'
      FieldName = 'REC_CAIXA'
      Origin = 'REC_CAIXA'
    end
    object fdqryTB_RECEBIMENTOREC_NOSSO_NUMERO: TIntegerField
      FieldName = 'REC_NOSSO_NUMERO'
      Origin = 'REC_NOSSO_NUMERO'
    end
    object fdqryTB_RECEBIMENTOREC_VALOR_JUROS: TBCDField
      DisplayLabel = 'Valor Juros'
      FieldName = 'REC_VALOR_JUROS'
      Origin = 'REC_VALOR_JUROS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEBIMENTOREC_JUROS: TBCDField
      DisplayLabel = 'Juros'
      FieldName = 'REC_JUROS'
      Origin = 'REC_JUROS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEBIMENTOREC_DIAS_ATRASO: TIntegerField
      DisplayLabel = 'Dias Atraso'
      FieldName = 'REC_DIAS_ATRASO'
      Origin = 'REC_DIAS_ATRASO'
    end
    object fdqryTB_RECEBIMENTOREC_COBRAR_JUROS: TStringField
      DisplayLabel = 'Cobrar Juros'
      FieldName = 'REC_COBRAR_JUROS'
      Origin = 'REC_COBRAR_JUROS'
      Size = 1
    end
    object fdqryTB_RECEBIMENTOFC_VALOR_ABERTO: TCurrencyField
      DisplayLabel = 'Valor Aberto'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_ABERTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_RECEBIMENTOFC_DIAS_ATRASO: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'Dias Atraso'
      FieldKind = fkInternalCalc
      FieldName = 'FC_DIAS_ATRASO'
    end
    object fdqryTB_RECEBIMENTOVALOR_JUROS: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Juros'
      FieldName = 'VALOR_JUROS'
      Origin = 'VALOR_JUROS'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEBIMENTOREC_VALOR_MULTA: TBCDField
      DisplayLabel = 'Valor Multa'
      FieldName = 'REC_VALOR_MULTA'
      Origin = 'REC_VALOR_MULTA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEBIMENTOREC_MULTA: TBCDField
      DisplayLabel = 'Multa(%)'
      FieldName = 'REC_MULTA'
      Origin = 'REC_MULTA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEBIMENTOFC_VALOR_MULTA: TCurrencyField
      DisplayLabel = 'Valor Multa'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_MULTA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_RECEBIMENTOREC_PERC_COMISSAO: TBCDField
      DisplayLabel = 'Percentual Comiss'#227'o'
      FieldName = 'REC_PERC_COMISSAO'
      Origin = 'REC_PERC_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEBIMENTOREC_VALOR_COMISSAO: TBCDField
      DisplayLabel = 'Valor Comiss'#227'o'
      FieldName = 'REC_VALOR_COMISSAO'
      Origin = 'REC_VALOR_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEBIMENTOREC_VENDEDOR: TIntegerField
      DisplayLabel = 'C'#243'd. Vendedor'
      FieldName = 'REC_VENDEDOR'
      Origin = 'REC_VENDEDOR'
    end
    object fdqryTB_RECEBIMENTOFC_VALOR_COMISSAO: TCurrencyField
      DisplayLabel = 'Valor Comiss'#227'o'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_RECEBIMENTOREC_VENC_ORIGINAL: TDateField
      DisplayLabel = 'Vencimento Original'
      FieldName = 'REC_VENC_ORIGINAL'
      Origin = 'REC_VENC_ORIGINAL'
    end
    object fdqryTB_RECEBIMENTOREC_BOLETO_ANTECIPADO: TStringField
      DisplayLabel = 'Boleto Antecipado'
      FieldName = 'REC_BOLETO_ANTECIPADO'
      Origin = 'REC_BOLETO_ANTECIPADO'
      Size = 1
    end
    object fdqryTB_RECEBIMENTOREC_CONTA_DEBITO: TIntegerField
      DisplayLabel = 'Conta D'#233'bito'
      FieldName = 'REC_CONTA_DEBITO'
      Origin = 'REC_CONTA_DEBITO'
    end
    object fdqryTB_RECEBIMENTOREC_CONTA_CREDITO: TIntegerField
      DisplayLabel = 'Conta Cr'#233'dito'
      FieldName = 'REC_CONTA_CREDITO'
      Origin = 'REC_CONTA_CREDITO'
    end
    object fdqryTB_RECEBIMENTOREC_FORMA_PAGTO: TIntegerField
      DisplayLabel = 'Forma Pagto'
      FieldName = 'REC_FORMA_PAGTO'
      Origin = 'REC_FORMA_PAGTO'
    end
    object fdqryTB_RECEBIMENTOREC_PERC_COMISSAO_SUP: TBCDField
      FieldName = 'REC_PERC_COMISSAO_SUP'
      Origin = 'REC_PERC_COMISSAO_SUP'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEBIMENTOREC_VALOR_COMISSAO_SUP: TBCDField
      FieldName = 'REC_VALOR_COMISSAO_SUP'
      Origin = 'REC_VALOR_COMISSAO_SUP'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEBIMENTOFC_VALOR_COMISSAO_SUP: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_COMISSAO_SUP'
    end
    object fdqryTB_RECEBIMENTOREC_SUPERVISOR: TIntegerField
      FieldName = 'REC_SUPERVISOR'
      Origin = 'REC_SUPERVISOR'
    end
    object fdqryTB_RECEBIMENTOREC_SERIE: TStringField
      FieldName = 'REC_SERIE'
      Origin = 'REC_SERIE'
      Size = 1
    end
    object fdqryTB_RECEBIMENTOREC_DIAS_CARENCIA: TIntegerField
      FieldName = 'REC_DIAS_CARENCIA'
      Origin = 'REC_DIAS_CARENCIA'
    end
    object fdqryTB_RECEBIMENTOREC_NOTA_FISCAL: TIntegerField
      FieldName = 'REC_NOTA_FISCAL'
      Origin = 'REC_NOTA_FISCAL'
    end
    object fdqryTB_RECEBIMENTOREC_ESPECIE_MOEDA: TStringField
      FieldName = 'REC_ESPECIE_MOEDA'
      Origin = 'REC_ESPECIE_MOEDA'
      Size = 2
    end
    object fdqryTB_RECEBIMENTOREC_TECNICO: TIntegerField
      FieldName = 'REC_TECNICO'
      Origin = 'REC_TECNICO'
    end
    object fdqryTB_RECEBIMENTOREC_VALOR_EDITADO: TBCDField
      FieldName = 'REC_VALOR_EDITADO'
      Origin = 'REC_VALOR_EDITADO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEBIMENTOREC_EDITADO: TStringField
      FieldName = 'REC_EDITADO'
      Origin = 'REC_EDITADO'
      Size = 1
    end
    object fdqryTB_RECEBIMENTOREC_VALOR_BASE: TBCDField
      FieldName = 'REC_VALOR_BASE'
      Origin = 'REC_VALOR_BASE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEBIMENTOREC_REPRESENTADA: TIntegerField
      FieldName = 'REC_REPRESENTADA'
      Origin = 'REC_REPRESENTADA'
    end
  end
  object dsLISTA_RECEBIMENTO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_RECEBIMENTO
    Left = 64
    Top = 133
  end
  object dsTB_RECEBIMENTO: TDataSource
    DataSet = fdqryTB_RECEBIMENTO
    Left = 64
    Top = 339
  end
  object fdqryLISTA_REC_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecebimento
    SQL.Strings = (
      'select '
      '    tb_recebimento_item.rit_empresa,'
      '    tb_recebimento_item.rit_recebimento,'
      '    tb_recebimento_item.rit_sequencial,'
      '    tb_recebimento_item.rit_acao,'
      '    tb_recebimento_item.rit_dt_acao,'
      '    tb_recebimento_item.rit_valor,'
      '    tb_recebimento_item.rit_historico,'
      '    tb_recebimento_item.rit_dt_lancamento,'
      '    tb_recebimento_item.rit_origem_movimento,'
      '    tb_recebimento_item.rit_origem_numero,'
      '    tb_recebimento_item.rit_usuario,'
      '    tb_recebimento_item.rit_especie_moeda,'
      '    tb_recebimento_item.rit_caixa,'
      '    case when tb_recebimento_item.rit_pix = '#39'S'#39' then '#39'SIM'#39
      '                                                else '#39'NAO'#39
      '    end as rit_pix,'
      '    tb_usuario.usu_id,'
      '    tb_usuario.usu_nome,'
      '    tb_caixa.cax_descricao'
      'from tb_recebimento_item'
      
        '   left outer join tb_usuario on (tb_recebimento_item.rit_usuari' +
        'o = tb_usuario.usu_id)'
      
        '   left outer join tb_caixa on (tb_recebimento_item.rit_empresa ' +
        '= tb_caixa.cax_empresa) and (tb_recebimento_item.rit_caixa = tb_' +
        'caixa.cax_id)'
      'where '
      '   ('
      '      (tb_recebimento_item.rit_empresa = :rit_empresa)'
      '   and '
      '      (tb_recebimento_item.rit_recebimento = :rit_recebimento)'
      '   )'
      'order by tb_recebimento_item.rit_sequencial desc')
    Left = 64
    Top = 183
    ParamData = <
      item
        Name = 'RIT_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'RIT_RECEBIMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_REC_ITEMRIT_EMPRESA: TIntegerField
      FieldName = 'RIT_EMPRESA'
      Origin = 'RIT_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_REC_ITEMRIT_RECEBIMENTO: TIntegerField
      FieldName = 'RIT_RECEBIMENTO'
      Origin = 'RIT_RECEBIMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_REC_ITEMRIT_SEQUENCIAL: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'RIT_SEQUENCIAL'
      Origin = 'RIT_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_REC_ITEMRIT_ACAO: TStringField
      DisplayLabel = 'A'#231#227'o'
      FieldName = 'RIT_ACAO'
      Origin = 'RIT_ACAO'
      Size = 2
    end
    object fdqryLISTA_REC_ITEMRIT_DT_ACAO: TDateField
      DisplayLabel = 'Data A'#231#227'o'
      FieldName = 'RIT_DT_ACAO'
      Origin = 'RIT_DT_ACAO'
    end
    object fdqryLISTA_REC_ITEMRIT_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'RIT_VALOR'
      Origin = 'RIT_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_ITEMRIT_HISTORICO: TStringField
      DisplayLabel = 'Hist'#243'rico'
      FieldName = 'RIT_HISTORICO'
      Origin = 'RIT_HISTORICO'
      Size = 80
    end
    object fdqryLISTA_REC_ITEMRIT_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data Hora Lan'#231'amento'
      FieldName = 'RIT_DT_LANCAMENTO'
      Origin = 'RIT_DT_LANCAMENTO'
    end
    object fdqryLISTA_REC_ITEMRIT_ORIGEM_MOVIMENTO: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'RIT_ORIGEM_MOVIMENTO'
      Origin = 'RIT_ORIGEM_MOVIMENTO'
      Required = True
    end
    object fdqryLISTA_REC_ITEMRIT_ORIGEM_NUMERO: TIntegerField
      DisplayLabel = 'C'#243'd. Origem'
      FieldName = 'RIT_ORIGEM_NUMERO'
      Origin = 'RIT_ORIGEM_NUMERO'
      Required = True
    end
    object fdqryLISTA_REC_ITEMRIT_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'RIT_USUARIO'
      Origin = 'RIT_USUARIO'
    end
    object fdqryLISTA_REC_ITEMUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_REC_ITEMUSU_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'USU_ID'
      Origin = 'USU_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_REC_ITEMRIT_ESPECIE_MOEDA: TStringField
      DisplayLabel = 'Esp'#233'cie Moeda'
      FieldName = 'RIT_ESPECIE_MOEDA'
      Origin = 'RIT_ESPECIE_MOEDA'
      Size = 2
    end
    object fdqryLISTA_REC_ITEMRIT_CAIXA: TIntegerField
      DisplayLabel = 'Caixa'
      FieldName = 'RIT_CAIXA'
      Origin = 'RIT_CAIXA'
    end
    object fdqryLISTA_REC_ITEMCAX_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o do Caixa'
      FieldName = 'CAX_DESCRICAO'
      Origin = 'CAX_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_REC_ITEMRIT_PIX: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'PIX?'
      FieldName = 'RIT_PIX'
      Origin = 'RIT_PIX'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 3
    end
  end
  object dsLISTA_REC_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_REC_ITEM
    Left = 64
    Top = 235
  end
  object fdqryRel_Contas_Receber_Sintetico: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecebimento
    SQL.Strings = (
      'select'
      '    tb_empresa.emp_fantasia,'
      '    tb_cliente.cli_id,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_telefone,'
      '    tb_regiao.reg_descricao,'
      '    tb_vendedor.vdr_fantasia_apelido,'
      '    sum(coalesce(tb_recebimento.rec_valor, 0)) as rec_valor,'
      '    sum(coalesce(tb_recebimento.rec_valor, 0) -'
      '        coalesce(tb_recebimento.rec_valor_desc_cartao, 0) -'
      '        coalesce(tb_recebimento.rec_valor_desconto, 0) +'
      '        coalesce(tb_recebimento.rec_valor_acrescimo, 0) +'
      
        '        coalesce(iif(tb_recebimento.rec_cobrar_juros = '#39'S'#39' and c' +
        'urrent_date > tb_recebimento.rec_dt_vencimento, tb_recebimento.r' +
        'ec_valor_multa, 0), 0) +'
      
        '        (coalesce(tb_recebimento.rec_valor_juros, 0) + (select c' +
        'oalesce(valor_juros, 0) from sp_rec_juros_aberto(tb_recebimento.' +
        'rec_empresa, tb_recebimento.rec_id, current_date)))'
      '    )as VALOR_DOCUMENTO,'
      
        '    sum((select coalesce(valor_aberto, 0) from sp_recebimento_ab' +
        'erto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_' +
        'date))) as VALOR_ABERTO,'
      '    sum(coalesce(tb_recebimento.rec_valor, 0) -'
      '        coalesce(tb_recebimento.rec_valor_desc_cartao, 0) -'
      '        coalesce(tb_recebimento.rec_valor_desconto, 0) +'
      '        coalesce(tb_recebimento.rec_valor_acrescimo, 0) +'
      
        '        coalesce(iif(tb_recebimento.rec_cobrar_juros = '#39'S'#39' and c' +
        'urrent_date > tb_recebimento.rec_dt_vencimento, tb_recebimento.r' +
        'ec_valor_multa, 0), 0) +'
      
        '        (coalesce(tb_recebimento.rec_valor_juros, 0) + (select c' +
        'oalesce(valor_juros, 0) from sp_rec_juros_aberto(tb_recebimento.' +
        'rec_empresa, tb_recebimento.rec_id, current_date)))'
      
        '        - (select coalesce(valor_aberto, 0) from sp_recebimento_' +
        'aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, curren' +
        't_date))) as VALOR_PAGO,'
      
        '    case :Tipo_Quebra when '#39'CLIENTE'#39'    then tb_cliente.cli_rsoc' +
        'ial_nome'
      
        '                      when '#39'VENDEDOR'#39'   then tb_vendedor.vdr_fan' +
        'tasia_apelido'
      
        '                      when '#39'REGIAO'#39'     then tb_regiao.reg_descr' +
        'icao'
      '    end as rec_tipo_quebra'
      'from tb_recebimento'
      
        '   left outer join tb_empresa on (tb_recebimento.rec_empresa = t' +
        'b_empresa.emp_id)'
      
        '   left outer join tb_cliente on (tb_recebimento.rec_empresa = t' +
        'b_cliente.cli_empresa) and (tb_recebimento.rec_cliente = tb_clie' +
        'nte.cli_id) '
      
        '   left outer join tb_vendedor on (tb_cliente.cli_empresa = tb_v' +
        'endedor.vdr_empresa) and (tb_cliente.cli_vendedor = tb_vendedor.' +
        'vdr_id)'
      
        '   left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regi' +
        'ao.reg_id)'
      'where'
      '   (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and'
      '   (tb_recebimento.rec_status <> '#39'CN'#39')'
      '   and'
      '   (tb_recebimento.rec_tipo <> '#39'CR'#39')'
      'group by tb_empresa.emp_fantasia,'
      '         tb_cliente.cli_id, '
      '         tb_cliente.cli_rsocial_nome, '
      '         tb_cliente.cli_telefone, '
      '         tb_regiao.reg_descricao, '
      '         tb_vendedor.vdr_fantasia_apelido, '
      '         rec_tipo_quebra'
      '')
    Left = 488
    Top = 32
    ParamData = <
      item
        Name = 'TIPO_QUEBRA'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 8
        Value = Null
      end
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryRel_Contas_Receber_SinteticoEMP_FANTASIA: TStringField
      FieldName = 'EMP_FANTASIA'
      Origin = 'EMP_FANTASIA'
      Size = 80
    end
    object fdqryRel_Contas_Receber_SinteticoCLI_ID: TIntegerField
      FieldName = 'CLI_ID'
      Origin = 'CLI_ID'
    end
    object fdqryRel_Contas_Receber_SinteticoCLI_RSOCIAL_NOME: TStringField
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryRel_Contas_Receber_SinteticoCLI_TELEFONE: TStringField
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
    end
    object fdqryRel_Contas_Receber_SinteticoVALOR_DOCUMENTO: TBCDField
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Contas_Receber_SinteticoVALOR_ABERTO: TBCDField
      FieldName = 'VALOR_ABERTO'
      Origin = 'VALOR_ABERTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Contas_Receber_SinteticoVALOR_PAGO: TBCDField
      FieldName = 'VALOR_PAGO'
      Origin = 'VALOR_PAGO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Contas_Receber_SinteticoREG_DESCRICAO: TStringField
      FieldName = 'REG_DESCRICAO'
      Origin = 'REG_DESCRICAO'
      Size = 100
    end
    object fdqryRel_Contas_Receber_SinteticoVDR_FANTASIA_APELIDO: TStringField
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryRel_Contas_Receber_SinteticoREC_TIPO_QUEBRA: TStringField
      FieldName = 'REC_TIPO_QUEBRA'
      Origin = 'REC_TIPO_QUEBRA'
      Size = 100
    end
    object fdqryRel_Contas_Receber_SinteticoREC_VALOR: TBCDField
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      Precision = 18
      Size = 2
    end
  end
  object fdqryRel_Contas_Receber_Analitico_RDPrint: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecebimento
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_id,'
      '    case tb_recebimento.rec_tipo when '#39'DP'#39' then '#39'D'#201'BITO'#39
      '                                 when '#39'CR'#39' then '#39'CR'#201'DITO'#39
      '                                 when '#39'JR'#39' then '#39'JUROS'#39
      '                                 end as rec_tipo,'
      '    case tb_recebimento.rec_status when '#39'AB'#39' then '#39'ABERTO'#39
      '                                   when '#39'BX'#39' then '#39'BAIXADO'#39
      '                                   when '#39'PB'#39' then '#39'PARC.BX'#39
      '                                   when '#39'PC'#39' then '#39'PG.CC'#39
      '                                   end as rec_status,'
      '    tb_recebimento.rec_documento,'
      '    tb_recebimento.rec_dt_emissao,'
      '    tb_recebimento.rec_dt_vencimento,'
      
        '    (coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_recebim' +
        'ento.rec_valor_desc_cartao, 0) - coalesce(tb_recebimento.rec_val' +
        'or_desconto, 0) + coalesce(tb_recebimento.rec_valor_acrescimo, 0' +
        ')) as VALOR_DOCUMENTO,'
      
        '    ((select coalesce(valor_aberto, 0) from sp_recebimento_abert' +
        'o(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_dat' +
        'e))) as VALOR_ABERTO,'
      
        '    (coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_recebim' +
        'ento.rec_valor_desc_cartao, 0) - coalesce(tb_recebimento.rec_val' +
        'or_desconto, 0) + coalesce(tb_recebimento.rec_valor_acrescimo, 0' +
        ')'
      
        '      - (select coalesce(valor_aberto, 0) from sp_recebimento_ab' +
        'erto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_' +
        'date))) as VALOR_PAGO'
      'from tb_recebimento'
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_cliente = :rec_cliente)'
      '   )'
      '   order by tb_recebimento.rec_id desc')
    Left = 256
    Top = 183
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REC_CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryRel_Contas_Receber_Analitico_RDPrintREC_ID: TIntegerField
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRel_Contas_Receber_Analitico_RDPrintREC_TIPO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REC_TIPO'
      Origin = 'REC_TIPO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 7
    end
    object fdqryRel_Contas_Receber_Analitico_RDPrintREC_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 7
    end
    object fdqryRel_Contas_Receber_Analitico_RDPrintREC_DOCUMENTO: TStringField
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqryRel_Contas_Receber_Analitico_RDPrintREC_DT_EMISSAO: TDateField
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
    end
    object fdqryRel_Contas_Receber_Analitico_RDPrintREC_DT_VENCIMENTO: TDateField
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object bcdfldRel_Contas_Receber_Analitico_RDPrintVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRel_Contas_Receber_Analitico_RDPrintVALOR_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_ABERTO'
      Origin = 'VALOR_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRel_Contas_Receber_Analitico_RDPrintVALOR_PAGO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_PAGO'
      Origin = 'VALOR_PAGO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryRel_Cx_Sintetico: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecebimento
    SQL.Strings = (
      
        ' select                                                         ' +
        '                                       '
      
        '     cast(tb_recebimento_item.rit_dt_lancamento AS DATE) as rit_' +
        'dt_acao,                               '
      
        '     case tb_recebimento_item.rit_especie_moeda  when '#39'DN'#39' then ' +
        #39'DINHEIRO'#39'                         '
      
        '                                                 when '#39'CH'#39' then ' +
        #39'CHEQUE'#39'                           '
      
        '                                                 when '#39'CC'#39' then ' +
        #39'CARTAO CREDITO'#39'                   '
      
        '                                                 when '#39'CD'#39' then ' +
        #39'CARTAO DEBITO'#39'                    '
      
        '                                                 when '#39'BL'#39' then ' +
        #39'BOLETO'#39'                           '
      
        '                                                 when '#39'CR'#39' then ' +
        #39'CREDITO'#39'                          '
      
        '     end rit_especie_moeda,                                     ' +
        '                                       '
      '     sum(tb_recebimento_item.rit_valor) as rit_valor,'
      '     coalesce((select'
      '         sum(coalesce(tb_rec_item.rit_valor, 0))'
      '     from tb_recebimento_item tb_rec_item'
      
        '        left outer join tb_recebimento tb_rec on (tb_rec_item.ri' +
        't_recebimento = tb_rec.rec_id) and (tb_rec_item.rit_empresa = tb' +
        '_rec.rec_empresa)'
      '     where'
      '         (tb_rec_item.rit_empresa = :rec_empresa)'
      '       and'
      
        '         (tb_rec_item.rit_especie_moeda = tb_recebimento_item.ri' +
        't_especie_moeda)'
      '       and'
      
        '         (cast(tb_rec_item.rit_dt_lancamento as date) between :d' +
        'ata1 and :data2)'
      '       and'
      
        '          ((tb_rec.rec_tipo = '#39'DP'#39') and (tb_rec_item.rit_acao = ' +
        #39'RC'#39')'
      '       or'
      
        '          (tb_rec.rec_tipo = '#39'CR'#39') and (tb_rec_item.rit_acao = '#39 +
        'IN'#39') and (tb_rec_item.rit_origem_movimento <> '#39'MANUAL'#39'))'
      '       and (tb_rec.rec_sistema = '#39'S'#39')), 0)'
      '     as rec_sistema,'
      ''
      '     coalesce((select'
      '         sum(coalesce(tb_rec_item.rit_valor, 0))'
      '     from tb_recebimento_item tb_rec_item'
      
        '        left outer join tb_recebimento tb_rec on (tb_rec_item.ri' +
        't_recebimento = tb_rec.rec_id) and (tb_rec_item.rit_empresa = tb' +
        '_rec.rec_empresa)'
      '     where'
      '         (tb_rec_item.rit_empresa = :rec_empresa)'
      '       and'
      
        '         (tb_rec_item.rit_especie_moeda = tb_recebimento_item.ri' +
        't_especie_moeda)'
      '       and'
      
        '         (cast(tb_rec_item.rit_dt_lancamento as date) between :d' +
        'ata1 and :data2)'
      '       and'
      
        '          ((tb_rec.rec_tipo = '#39'DP'#39') and (tb_rec_item.rit_acao = ' +
        #39'RC'#39')'
      '       or'
      
        '          (tb_rec.rec_tipo = '#39'CR'#39') and (tb_rec_item.rit_acao = '#39 +
        'IN'#39') and (tb_rec_item.rit_origem_movimento <> '#39'MANUAL'#39'))'
      '       and (tb_rec.rec_sistema = '#39'N'#39')), 0)'
      '     as rec_gerencial'
      
        ' from tb_recebimento_item                                       ' +
        '                                       '
      
        '    left outer join tb_recebimento on (tb_recebimento_item.rit_r' +
        'ecebimento = tb_recebimento.rec_id) and (tb_recebimento_item.rit' +
        '_empresa = tb_recebimento.rec_empresa) '
      ' where'
      '    (tb_recebimento_item.rit_empresa = :rec_empresa)      '
      
        '  and                                                           ' +
        '                         '
      
        '    (cast(tb_recebimento_item.rit_dt_lancamento as date) between' +
        ' :data1 and :data2) '
      '  and'
      
        '    ((tb_recebimento_item.rit_especie_moeda = '#39'DN'#39') or (tb_receb' +
        'imento_item.rit_especie_moeda = '#39'CH'#39') or (tb_recebimento_item.ri' +
        't_especie_moeda = '#39'CC'#39') or (tb_recebimento_item.rit_especie_moed' +
        'a = '#39'BL'#39'))'
      
        '  and                                                           ' +
        '                         '
      
        '    ((tb_recebimento.rec_tipo = '#39'DP'#39') and (tb_recebimento_item.r' +
        'it_acao = '#39'RC'#39')'
      '  or'
      
        '    (tb_recebimento.rec_tipo = '#39'CR'#39') and (tb_recebimento_item.ri' +
        't_acao = '#39'IN'#39') and (tb_recebimento_item.rit_origem_movimento <> ' +
        #39'MANUAL'#39'))'
      ' group by tb_recebimento_item.rit_especie_moeda, rit_dt_acao'
      ' Order by tb_recebimento_item.rit_especie_moeda, rit_dt_acao')
    Left = 258
    Top = 32
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DATA1'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA2'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryRel_Cx_SinteticoRIT_DT_ACAO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'RIT_DT_ACAO'
      Origin = 'RIT_DT_ACAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRel_Cx_SinteticoRIT_ESPECIE_MOEDA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'RIT_ESPECIE_MOEDA'
      Origin = 'RIT_ESPECIE_MOEDA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 14
    end
    object fdqryRel_Cx_SinteticoRIT_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'RIT_VALOR'
      Origin = 'RIT_VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRel_Cx_SinteticoREC_SISTEMA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'REC_SISTEMA'
      Origin = 'REC_SISTEMA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRel_Cx_SinteticoREC_GERENCIAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'REC_GERENCIAL'
      Origin = 'REC_GERENCIAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryRel_Cx_Analitico: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecebimento
    SQL.Strings = (
      
        ' select                                                         ' +
        '                                       '
      
        '     cast(tb_recebimento_item.rit_dt_lancamento AS DATE) as rit_' +
        'dt_acao,                               '
      
        '     case tb_recebimento_item.rit_especie_moeda  when '#39'DN'#39' then ' +
        #39'DINHEIRO'#39'                         '
      
        '                                                 when '#39'CH'#39' then ' +
        #39'CHEQUE'#39'                           '
      
        '                                                 when '#39'CC'#39' then ' +
        #39'CARTAO CREDITO'#39'                   '
      
        '                                                 when '#39'CD'#39' then ' +
        #39'CARTAO DEBITO'#39'                    '
      
        '                                                 when '#39'BL'#39' then ' +
        #39'BOLETO'#39'                           '
      
        '                                                 when '#39'CR'#39' then ' +
        #39'CREDITO'#39'                          '
      
        '     end rit_especie_moeda,                                     ' +
        '                                       '
      
        '     tb_recebimento.rec_cliente,                                ' +
        '                                       '
      
        '     tb_cliente.cli_rsocial_nome,                               ' +
        '                                       '
      
        '     tb_estado.est_sigla,                                       ' +
        '                                       '
      
        '     tb_cidade.cid_nome,                                        ' +
        '                                       '
      
        '     sum(tb_recebimento_item.rit_valor) as rit_valor,           ' +
        '                                       '
      '     tb_vendedor.vdr_fantasia_apelido,'
      '     coalesce((select'
      '         sum(coalesce(tb_rec_item.rit_valor, 0))'
      '     from tb_recebimento_item tb_rec_item'
      
        '        left outer join tb_recebimento tb_rec on (tb_rec_item.ri' +
        't_recebimento = tb_rec.rec_id) and (tb_rec_item.rit_empresa = tb' +
        '_rec.rec_empresa)'
      '     where'
      '        (tb_rec_item.rit_empresa = :rec_empresa)'
      '      and'
      '        ((tb_rec_item.rit_especie_moeda = '#39'DN'#39')'
      '      or (tb_rec_item.rit_especie_moeda = '#39'CH'#39')'
      '      or (tb_rec_item.rit_especie_moeda = '#39'CC'#39')'
      '      or (tb_rec_item.rit_especie_moeda = '#39'BL'#39'))'
      
        '      and                                                       ' +
        '                             '
      '         ((tb_rec.rec_tipo = '#39'DP'#39') and'
      '         (tb_rec_item.rit_acao = '#39'RC'#39')'
      '      or'
      '         (tb_rec.rec_tipo = '#39'CR'#39') and'
      '         (tb_rec_item.rit_acao = '#39'IN'#39') and'
      '         (tb_rec_item.rit_origem_movimento <> '#39'MANUAL'#39'))'
      '     and (tb_rec.rec_cliente = tb_recebimento.rec_cliente)'
      '     and (tb_rec.rec_id_origem = tb_recebimento.rec_id_origem)'
      '     and (tb_rec.rec_sistema = '#39'S'#39')), 0) as rec_sistema,'
      '     coalesce((select'
      '         sum(coalesce(tb_rec_item.rit_valor, 0))'
      '     from tb_recebimento_item tb_rec_item'
      
        '        left outer join tb_recebimento tb_rec on (tb_rec_item.ri' +
        't_recebimento = tb_rec.rec_id) and (tb_rec_item.rit_empresa = tb' +
        '_rec.rec_empresa)'
      '     where'
      '        (tb_rec_item.rit_empresa = :rec_empresa)'
      '      and'
      '        ((tb_rec_item.rit_especie_moeda = '#39'DN'#39')'
      '      or (tb_rec_item.rit_especie_moeda = '#39'CH'#39')'
      '      or (tb_rec_item.rit_especie_moeda = '#39'CC'#39')'
      '      or (tb_rec_item.rit_especie_moeda = '#39'BL'#39'))'
      
        '      and                                                       ' +
        '                             '
      '         ((tb_rec.rec_tipo = '#39'DP'#39') and'
      '         (tb_rec_item.rit_acao = '#39'RC'#39')'
      '      or'
      '         (tb_rec.rec_tipo = '#39'CR'#39') and'
      '         (tb_rec_item.rit_acao = '#39'IN'#39') and'
      '         (tb_rec_item.rit_origem_movimento <> '#39'MANUAL'#39'))'
      '     and (tb_rec.rec_cliente = tb_recebimento.rec_cliente)'
      '     and (tb_rec.rec_id_origem = tb_recebimento.rec_id_origem)'
      '     and (tb_rec.rec_sistema = '#39'N'#39')), 0) as rec_gerencial'
      
        ' from tb_recebimento_item                                       ' +
        '                                       '
      
        '    left outer join tb_recebimento on (tb_recebimento_item.rit_r' +
        'ecebimento = tb_recebimento.rec_id) and (tb_recebimento_item.rit' +
        '_empresa = tb_recebimento.rec_empresa) '
      
        '    left outer join tb_pdv on (tb_recebimento.rec_empresa = tb_p' +
        'dv.pdv_empresa) and (tb_recebimento.rec_id_origem = tb_pdv.pdv_i' +
        'd) and (tb_recebimento.rec_origem = '#39'PDV'#39') '
      
        '    left outer join tb_orcamento on (tb_recebimento.rec_empresa ' +
        '= tb_orcamento.orc_empresa) and (tb_recebimento.rec_id_origem = ' +
        'tb_orcamento.orc_id) and (tb_recebimento.rec_origem = '#39'ORCAMENTO' +
        #39') '
      
        '    left outer join tb_vendedor on (tb_pdv.pdv_empresa = tb_vend' +
        'edor.vdr_empresa) and (tb_pdv.pdv_vendedor = tb_vendedor.vdr_id)' +
        ' '
      
        '    left outer join tb_cliente on (tb_recebimento.rec_empresa = ' +
        'tb_cliente.cli_empresa) and (tb_recebimento.rec_cliente = tb_cli' +
        'ente.cli_id) '
      
        '    left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cid' +
        'ade.cid_id) '
      
        '    left outer join tb_estado on (tb_cidade.cid_estado = tb_esta' +
        'do.est_id) '
      
        ' where                                                          ' +
        '                         '
      '    (tb_recebimento_item.rit_empresa = :rec_empresa)      '
      
        '  and                                                           ' +
        '                         '
      
        '    (cast(tb_recebimento_item.rit_dt_lancamento as date) between' +
        ' :data1 and :data2) '
      
        '  and ((tb_recebimento_item.rit_especie_moeda = '#39'DN'#39') or (tb_rec' +
        'ebimento_item.rit_especie_moeda = '#39'CH'#39') or (tb_recebimento_item.' +
        'rit_especie_moeda = '#39'CC'#39') or (tb_recebimento_item.rit_especie_mo' +
        'eda = '#39'BL'#39'))   '
      
        '  and                                                           ' +
        '                         '
      
        '       ((tb_recebimento.rec_tipo = '#39'DP'#39') and (tb_recebimento_ite' +
        'm.rit_acao = '#39'RC'#39')   '
      
        '        or                                                      ' +
        '                         '
      
        '        (tb_recebimento.rec_tipo = '#39'CR'#39') and (tb_recebimento_ite' +
        'm.rit_acao = '#39'IN'#39') and (tb_recebimento_item.rit_origem_movimento' +
        ' <> '#39'MANUAL'#39'))  '
      ' group by tb_recebimento_item.rit_especie_moeda,     '
      '     rit_dt_acao,                                    '
      '     tb_recebimento.rec_cliente,                     '
      '     tb_cliente.cli_rsocial_nome,                    '
      '     tb_estado.est_sigla,                            '
      '     tb_cidade.cid_nome,                             '
      '     tb_vendedor.vdr_fantasia_apelido,'
      '     tb_recebimento.rec_cliente,'
      '     tb_recebimento.rec_id_origem'
      'Order by tb_recebimento_item.rit_especie_moeda, rit_dt_acao ')
    Left = 710
    Top = 32
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DATA1'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA2'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryRel_Cx_AnaliticoRIT_DT_ACAO: TDateField
      DisplayLabel = 'Dt Recebimento'
      FieldName = 'RIT_DT_ACAO'
      Origin = 'RIT_DT_ACAO'
    end
    object fdqryRel_Cx_AnaliticoRIT_ESPECIE_MOEDA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Esp'#233'cie'
      FieldName = 'RIT_ESPECIE_MOEDA'
      Origin = 'RIT_ESPECIE_MOEDA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 14
    end
    object fdqryRel_Cx_AnaliticoRIT_VALOR: TBCDField
      DisplayLabel = 'Valor Recebido'
      FieldName = 'RIT_VALOR'
      Origin = 'RIT_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Cx_AnaliticoCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Cliente'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRel_Cx_AnaliticoEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Estado'
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryRel_Cx_AnaliticoCID_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cidade'
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryRel_Cx_AnaliticoREC_CLIENTE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRel_Cx_AnaliticoVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRel_Cx_AnaliticoREC_SISTEMA: TBCDField
      FieldName = 'REC_SISTEMA'
      Origin = 'REC_SISTEMA'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Cx_AnaliticoREC_GERENCIAL: TBCDField
      FieldName = 'REC_GERENCIAL'
      Origin = 'REC_GERENCIAL'
      Precision = 18
      Size = 2
    end
  end
  object frxdbdtstRel_Cx_Analitico: TfrxDBDataset
    UserName = 'frxDBDatasetCxAnalitico'
    CloseDataSource = False
    FieldAliases.Strings = (
      'RIT_DT_ACAO=RIT_DT_ACAO'
      'RIT_ESPECIE_MOEDA=RIT_ESPECIE_MOEDA'
      'RIT_VALOR=RIT_VALOR'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'EST_SIGLA=EST_SIGLA'
      'CID_NOME=CID_NOME'
      'REC_CLIENTE=REC_CLIENTE'
      'VDR_FANTASIA_APELIDO=VDR_FANTASIA_APELIDO'
      'REC_SISTEMA=REC_SISTEMA'
      'REC_GERENCIAL=REC_GERENCIAL')
    DataSet = fdqryRel_Cx_Analitico
    BCDToCurrency = False
    DataSetOptions = []
    Left = 715
    Top = 133
  end
  object frxdbdtstRel_Cx_Sintetico: TfrxDBDataset
    UserName = 'frxDBDatasetCxSintetico'
    CloseDataSource = False
    FieldAliases.Strings = (
      'RIT_DT_ACAO=RIT_DT_ACAO'
      'RIT_ESPECIE_MOEDA=RIT_ESPECIE_MOEDA'
      'RIT_VALOR=RIT_VALOR'
      'REC_SISTEMA=REC_SISTEMA'
      'REC_GERENCIAL=REC_GERENCIAL')
    DataSet = fdqryRel_Cx_Sintetico
    BCDToCurrency = False
    DataSetOptions = []
    Left = 256
    Top = 82
  end
  object frxrprtRel_Cx_Sintetico: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 44764.695079606480000000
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
      ''
      'begin'
      ''
      'end.')
    Left = 256
    Top = 133
    Datasets = <
      item
        DataSet = frxdbdtstRel_Cx_Sintetico
        DataSetName = 'frxDBDatasetCxSintetico'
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
    object RelatorioFechamentoCxSintetico: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 26.456710000000000000
        Top = 181.417440000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRel_Cx_Sintetico
        DataSetName = 'frxDBDatasetCxSintetico'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object frxDBDatasetCxSinteticoVALOR1: TfrxMemoView
          AllowVectorExport = True
          Left = 169.944960000000000000
          Top = 4.118120000000000000
          Width = 151.181200000000000000
          Height = 18.897650000000000000
          DataField = 'RIT_VALOR'
          DataSet = frxdbdtstRel_Cx_Sintetico
          DataSetName = 'frxDBDatasetCxSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetCxSintetico."RIT_VALOR"]')
          ParentFont = False
        end
        object frxDBDatasetCxSinteticoRIT_ESPECIE_MOEDA1: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 4.118120000000000000
          Width = 162.519790000000000000
          Height = 18.897650000000000000
          DataField = 'RIT_ESPECIE_MOEDA'
          DataSet = frxdbdtstRel_Cx_Sintetico
          DataSetName = 'frxDBDatasetCxSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetCxSintetico."RIT_ESPECIE_MOEDA"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 26.456710000000000000
        Top = 362.834880000000000000
        Width = 755.906000000000000000
        object Memo3: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Width = 755.906000000000000000
          Frame.Typ = [ftTop]
          Frame.Width = 2.000000000000000000
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 1.000000000000000000
          Height = 22.677180000000000000
          AutoWidth = True
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 680.315400000000000000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
        end
      end
      object Header1: TfrxHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 86.929190000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 396.850193540000000000
          Top = 35.015745590000000000
          Width = 359.055350000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vEndEmpresa1]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 396.850193540000000000
          Top = 64.251966060000000000
          Width = 359.055350000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vEndEmpresa2]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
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
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 38.015770000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 68.031540000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 155.740260000000000000
          Top = 68.031583940000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 68.811070000000000000
          Top = 68.031583940000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 396.850637800000000000
          Top = 7.779530000000000000
          Width = 359.055118110236000000
          Height = 18.897637800000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[vNomeEmpresa]')
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 196.535560000000000000
          Top = 68.031540000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 30.236240000000000000
        Top = 128.504020000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetCxSintetico."RIT_DT_ACAO"'
        object Memo8: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 7.000000000000000000
          Width = 151.181200000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Data Recebimento:')
          ParentFont = False
        end
        object frxDBDatasetCxSinteticoRIT_DT_ACAO: TfrxMemoView
          AllowVectorExport = True
          Left = 157.063080000000000000
          Top = 7.000000000000000000
          Width = 188.976500000000000000
          Height = 18.897650000000000000
          DataField = 'RIT_DT_ACAO'
          DataSet = frxdbdtstRel_Cx_Sintetico
          DataSetName = 'frxDBDatasetCxSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetCxSintetico."RIT_DT_ACAO"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 26.456710000000000000
        Top = 230.551330000000000000
        Width = 755.906000000000000000
        object Memo1: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object frxDBDatasetCxSinteticoVALOR: TfrxMemoView
          AllowVectorExport = True
          Left = 169.944960000000000000
          Top = 3.779530000000000000
          Width = 151.181200000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstRel_Cx_Sintetico
          DataSetName = 'frxDBDatasetCxSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetCxSintetico."RIT_VALOR">,MasterData1)]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 71.811070000000000000
          Top = 3.779529999999990000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total do dia:')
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
        Top = 317.480520000000000000
        Width = 755.906000000000000000
        object frxDBDatasetCxSinteticoVALOR2: TfrxMemoView
          AllowVectorExport = True
          Left = 169.944960000000000000
          Top = 2.779530000000000000
          Width = 151.181200000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstRel_Cx_Sintetico
          DataSetName = 'frxDBDatasetCxSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetCxSintetico."RIT_VALOR">,MasterData1)]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 71.811070000000000000
          Top = 2.220469999999980000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
        end
      end
    end
  end
  object frxrprtRel_Cx_Analitico: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 44221.682232858800000000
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
      ''
      'procedure Header1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if (<vResumo> = 1) then'
      '    ReportSummary1.Visible := False'
      '  else'
      '    ReportSummary1.Visible := True;                 '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 712
    Top = 235
    Datasets = <
      item
        DataSet = frxdbdtstRel_Cx_Analitico_Forma_Pgto
        DataSetName = 'frxDBDatasetCxAnaliticoFormaPgto'
      end
      item
        DataSet = frxdbdtstRel_Cx_Analitico
        DataSetName = 'frxDBDatasetCxAnalitico'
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
        Name = 'vResumo'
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
    object RelatorioFechamentoCxAnalitico: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 192.756030000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRel_Cx_Analitico
        DataSetName = 'frxDBDatasetCxAnalitico'
        RowCount = 0
        object Memo29: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 1.661409999999989000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetCxAnalitico."RIT_DT_ACAO"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 75.590600000000000000
          Top = 1.661409999999989000
          Width = 346.582723540000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetCxAnalitico."REC_CLIENTE">] - [<frxDBDatasetCxAnal' +
              'itico."CLI_RSOCIAL_NOME">]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 462.630180000000000000
          Top = 1.661409999999989000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetCxAnalitico."RIT_VALOR"]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 629.165740000000000000
          Top = 1.661409999999989000
          Width = 120.944960000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetCxAnalitico."EST_SIGLA">] - [<frxDBDatasetCxAnalit' +
              'ico."CID_NOME">]')
          ParentFont = False
        end
        object frxDBDatasetRESUMO_VENDASVDR_RSOCIAL_NOME: TfrxMemoView
          AllowVectorExport = True
          Left = 542.134200000000000000
          Top = 1.661409999999989000
          Width = 83.149660000000000000
          Height = 15.118120000000000000
          DataField = 'VDR_FANTASIA_APELIDO'
          DataSet = frxdbdtstRel_Cx_Analitico
          DataSetName = 'frxDBDatasetCxAnalitico'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetCxAnalitico."VDR_FANTASIA_APELIDO"]')
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 19.897650000000000000
        Top = 472.441250000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 1.000000000000000000
          Height = 22.677180000000000000
          AutoWidth = True
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 680.315400000000000000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
        end
      end
      object Header1: TfrxHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 105.826840000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'Header1OnBeforePrint'
        object Memo1: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Top = 84.826840000000000000
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 2.779530000000001000
          Width = 374.173470000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 37.015770000000010000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 67.031540000000010000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 155.740260000000000000
          Top = 67.031583940000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 68.811070000000000000
          Top = 67.031583940000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 196.535560000000000000
          Top = 67.031540000000010000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 86.606370000000000000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt Recebido')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 75.590600000000000000
          Top = 86.606370000000000000
          Width = 346.582701570000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Cliente')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 462.630180000000000000
          Top = 86.606370000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Rcbo')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 629.165740000000000000
          Top = 86.606370000000000000
          Width = 120.944960000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Estado / Cidade')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 542.134199999999900000
          Top = 86.606370000000000000
          Width = 83.149660000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Vendedor')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 147.401670000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetCxAnalitico."RIT_ESPECIE_MOEDA"'
        object frxDBDatasetCxAnaliticoRIT_ESPECIE_MOEDA: TfrxMemoView
          AllowVectorExport = True
          Left = 89.047310000000000000
          Top = 2.000000000000000000
          Width = 113.385900000000000000
          Height = 18.897650000000000000
          DataField = 'RIT_ESPECIE_MOEDA'
          DataSet = frxdbdtstRel_Cx_Analitico
          DataSetName = 'frxDBDatasetCxAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetCxAnalitico."RIT_ESPECIE_MOEDA"]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 2.000000000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Forma Pgto:')
          ParentFont = False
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
        Top = 234.330860000000000000
        Width = 755.906000000000000000
        object Memo30: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object frxDBDatasetCxAnaliticoRIT_VALOR: TfrxMemoView
          AllowVectorExport = True
          Left = 462.630180000000000000
          Top = 3.779529999999994000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRel_Cx_Analitico
          DataSetName = 'frxDBDatasetCxAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetCxAnalitico."RIT_VALOR">,MasterData1)]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 350.078850000000000000
          Top = 3.779529999999994000
          Width = 113.385900000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total da Forma Pgto:')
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
        Height = 131.677180000000000000
        Top = 317.480520000000000000
        Width = 755.906000000000000000
        object frxDBDatasetCxAnaliticoRIT_VALOR1: TfrxMemoView
          AllowVectorExport = True
          Left = 462.630180000000000000
          Top = 3.779530000000022000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRel_Cx_Analitico
          DataSetName = 'frxDBDatasetCxAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetCxAnalitico."RIT_VALOR">,MasterData1)]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 350.078850000000000000
          Top = 3.779530000000022000
          Width = 113.385900000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total do Per'#237'odo:')
          ParentFont = False
        end
        object Subreport1: TfrxSubreport
          Align = baWidth
          AllowVectorExport = True
          Top = 19.519480000000000000
          Width = 755.906000000000000000
          Height = 106.897650000000000000
          Page = frxrprtRel_Cx_Analitico.Page2
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Top = 0.519479999999987300
          Width = 315.968503937008000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Memo.UTF8W = (
            'Resumo de Recebimento:')
          ParentFont = False
        end
      end
    end
    object Page2: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object MasterData2: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 19.661410000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        DataSet = frxdbdtstRel_Cx_Analitico_Forma_Pgto
        DataSetName = 'frxDBDatasetCxAnaliticoFormaPgto'
        RowCount = 0
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Width = 315.968535670000000000
          Height = 19.661410000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          ParentFont = False
        end
        object frxDBDatasetCxAnaliticoFormaPgtoRIT_ESPECIE_MOEDA: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Top = 0.763760000000001000
          Width = 197.283550000000000000
          Height = 18.897650000000000000
          DataField = 'RIT_ESPECIE_MOEDA'
          DataSet = frxdbdtstRel_Cx_Analitico_Forma_Pgto
          DataSetName = 'frxDBDatasetCxAnaliticoFormaPgto'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetCxAnaliticoFormaPgto."RIT_ESPECIE_MOEDA"]')
          ParentFont = False
        end
        object frxDBDatasetCxAnaliticoFormaPgtoRIT_VALOR: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 199.905455670000000000
          Top = 0.763760000000000000
          Width = 117.165430000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstRel_Cx_Analitico_Forma_Pgto
          DataSetName = 'frxDBDatasetCxAnaliticoFormaPgto'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetCxAnaliticoFormaPgto."RIT_VALOR"]')
          ParentFont = False
        end
      end
    end
  end
  object frxdbdtstRel_Contas_Receber_Sintetico: TfrxDBDataset
    UserName = 'frxDBDatasetRelContasReceberSintetico'
    CloseDataSource = False
    FieldAliases.Strings = (
      'EMP_FANTASIA=EMP_FANTASIA'
      'CLI_ID=CLI_ID'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'CLI_TELEFONE=CLI_TELEFONE'
      'VALOR_DOCUMENTO=VALOR_DOCUMENTO'
      'VALOR_ABERTO=VALOR_ABERTO'
      'VALOR_PAGO=VALOR_PAGO'
      'REG_DESCRICAO=REG_DESCRICAO'
      'VDR_FANTASIA_APELIDO=VDR_FANTASIA_APELIDO'
      'REC_TIPO_QUEBRA=REC_TIPO_QUEBRA'
      'REC_VALOR=REC_VALOR')
    DataSet = fdqryRel_Contas_Receber_Sintetico
    BCDToCurrency = False
    DataSetOptions = []
    Left = 488
    Top = 82
  end
  object frxdbdtstRel_Contas_Receber_Analitico: TfrxDBDataset
    UserName = 'frxDBDatasetRelContasReceberAnalitico'
    CloseDataSource = False
    FieldAliases.Strings = (
      'CLI_ID=CLI_ID'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'REG_DESCRICAO=REG_DESCRICAO'
      'VDR_FANTASIA_APELIDO=VDR_FANTASIA_APELIDO'
      'REC_ID=REC_ID'
      'REC_TIPO=REC_TIPO'
      'REC_STATUS=REC_STATUS'
      'REC_DOCUMENTO=REC_DOCUMENTO'
      'REC_DT_EMISSAO=REC_DT_EMISSAO'
      'REC_DT_VENCIMENTO=REC_DT_VENCIMENTO'
      'VALOR_DOCUMENTO=VALOR_DOCUMENTO'
      'VALOR_ABERTO=VALOR_ABERTO'
      'VALOR_PAGO=VALOR_PAGO'
      'REC_VALOR=REC_VALOR'
      'CLI_TELEFONE=CLI_TELEFONE'
      'REC_TIPO_QUEBRA=REC_TIPO_QUEBRA'
      'EMP_FANTASIA=EMP_FANTASIA')
    DataSet = fdqryRel_Contas_Receber_Analitico
    BCDToCurrency = False
    DataSetOptions = []
    Left = 488
    Top = 286
  end
  object frxrprtRel_Contas_Receber_Sintetico: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 42627.393920925890000000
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
      ''
      'begin'
      ''
      'end.')
    Left = 488
    Top = 133
    Datasets = <
      item
        DataSet = frxdbdtstRel_Contas_Receber_Sintetico
        DataSetName = 'frxDBDatasetRelContasReceberSintetico'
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
    object RelatorioContasReceberSintetico: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 185.196970000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRel_Contas_Receber_Sintetico
        DataSetName = 'frxDBDatasetRelContasReceberSintetico'
        RowCount = 0
        object mmoLinha: TfrxMemoView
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
        object frxDBDatasetRelContasReceberSinteticoCLI_RSOCIAL_NOME: TfrxMemoView
          AllowVectorExport = True
          Left = 55.795300000000000000
          Top = 3.779529999999994000
          Width = 289.133807010000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[<frxDBDatasetRelContasReceberSintetico."CLI_RSOCIAL_NOME">]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object frxDBDatasetRelContasReceberSinteticoVALOR_DOCUMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 508.205010000000000000
          Top = 3.779529999999994000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataField = 'VALOR_DOCUMENTO'
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberSintetico."VALOR_DOCUMENTO"]')
          ParentFont = False
        end
        object frxDBDatasetRelContasReceberSinteticoVALOR_ABERTO: TfrxMemoView
          AllowVectorExport = True
          Left = 670.756325350000000000
          Top = 3.779529999999994000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Highlight.Font.Charset = DEFAULT_CHARSET
          Highlight.Font.Color = clRed
          Highlight.Font.Height = -11
          Highlight.Font.Name = 'Arial'
          Highlight.Font.Style = []
          Highlight.Condition = '<frxDBDatasetRelContasReceberSintetico."VALOR_ABERTO"> > 0'
          Highlight.FillType = ftBrush
          Highlight.Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberSintetico."VALOR_ABERTO"]')
          ParentFont = False
        end
        object frxDBDatasetRelContasReceberSinteticoVALOR_PAGO: TfrxMemoView
          AllowVectorExport = True
          Left = 589.031850000000000000
          Top = 3.779529999999994000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataField = 'VALOR_PAGO'
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberSintetico."VALOR_PAGO"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 3.779529999999994000
          Width = 51.023622047244100000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberSintetico."CLI_ID"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 427.263157890000000000
          Top = 4.276714209999994000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberSintetico."REC_VALOR"]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 347.716760000000000000
          Top = 3.779529999999994000
          Width = 75.590548740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberSintetico."CLI_TELEFONE"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 313.700990000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 1.000000000000000000
          Height = 22.677180000000000000
          AutoWidth = True
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
      end
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 105.826840000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Top = 84.826840000000000000
          Width = 752.126470000000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Top = 3.779530000000001000
          Width = 755.906000000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Top = 38.015770000000010000
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 68.031540000000010000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 153.519790000000000000
          Top = 68.031583940000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 66.590600000000000000
          Top = 68.031583940000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 194.315090000000000000
          Top = 68.031540000000010000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 55.795300000000000000
          Top = 88.370130000000000000
          Width = 289.133807010000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Nome do cliente')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 508.205010000000000000
          Top = 88.370130000000000000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Total')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 670.756325350000000000
          Top = 88.370130000000000000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Aberto')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 589.031850000000000000
          Top = 88.370130000000000000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Pago')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 88.370130000000000000
          Width = 51.023622047244100000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 427.263157890000000000
          Top = 88.470771050000000000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Dcto')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 347.716760000000000000
          Top = 88.370130000000000000
          Width = 75.590548740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Telefone')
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
        Top = 268.346630000000000000
        Width = 755.906000000000000000
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 508.205010000000000000
          Top = 3.779530000000022000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."VALOR_DOCUMENTO">,M' +
              'asterData1)]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 670.756325350000000000
          Top = 3.779530000000022000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Highlight.Font.Charset = DEFAULT_CHARSET
          Highlight.Font.Color = clRed
          Highlight.Font.Height = -11
          Highlight.Font.Name = 'Arial'
          Highlight.Font.Style = []
          Highlight.Condition = '<frxDBDatasetRelContasReceberSintetico."VALOR_ABERTO"> > 0'
          Highlight.FillType = ftBrush
          Highlight.Frame.Typ = []
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."VALOR_ABERTO">,Mast' +
              'erData1)]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 589.031850000000000000
          Top = 3.779530000000022000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."VALOR_PAGO">,Master' +
              'Data1)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 329.810987010000000000
          Top = 3.779530000000022000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Totalizadores:')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 427.263157890000000000
          Top = 3.779530000000022000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."REC_VALOR">,MasterD' +
              'ata1)]')
          ParentFont = False
        end
      end
    end
  end
  object frxrprtRel_Contas_Receber_Analitico: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 42627.410602824070000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;'
      'end;'
      ''
      'procedure memoStatusOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  if (<frxDBDatasetRelContasReceberAnalitico."REC_DT_VENCIMENTO"' +
        '> < Date) And ((<frxDBDatasetRelContasReceberAnalitico."REC_STAT' +
        'US"> = '#39'ABERTO'#39') Or (<frxDBDatasetRelContasReceberAnalitico."REC' +
        '_STATUS"> = '#39'PARC.BX'#39')) then'
      '    begin                 '
      '      memoStatus.Font.Color := clRed;'
      '      memoTipo.Font.Color := clRed;'
      '      memoCodRecbto.Font.Color := clRed;  '
      '      memoCodDcto.Font.Color := clRed;  '
      '      memoDtEmissao.Font.Color := clRed;  '
      '      memoVencimento.Font.Color := clRed;  '
      '      memoVlrDcto.Font.Color := clRed;'
      '      memoVlrTotal.Font.Color := clRed;          '
      '      memoVlrAberto.Font.Color := clRed;  '
      '      memoVlrPago.Font.Color := clRed;'
      '    end              '
      '    else'
      '    begin                '
      '      memoStatus.Font.Color := clBlack;'
      '      memoTipo.Font.Color := clBlack;'
      '      memoCodRecbto.Font.Color := clBlack;  '
      '      memoCodDcto.Font.Color := clBlack;  '
      '      memoDtEmissao.Font.Color := clBlack;  '
      '      memoVencimento.Font.Color := clBlack;  '
      '      memoVlrDcto.Font.Color := clBlack;'
      '      memoVlrTotal.Font.Color := clBlack;          '
      '      memoVlrAberto.Font.Color := clBlack;  '
      '      memoVlrPago.Font.Color := clBlack;'
      '    end              '
      'end;'
      ''
      'begin                    '
      'end.')
    Left = 488
    Top = 339
    Datasets = <
      item
        DataSet = frxdbdtstRel_Contas_Receber_Analitico
        DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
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
        Name = 'vTaVencido'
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
    object RelatorioContasReceberAnalitico: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 366.614410000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 1.000000000000000000
          Width = 464.882190000001000000
          Height = 15.118120000000000000
          AutoWidth = True
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 680.315400000000000000
          Top = 2.000000000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 192.756030000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRel_Contas_Receber_Analitico
        DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object memoTipo: TfrxMemoView
          AllowVectorExport = True
          Left = 60.252010000000000000
          Top = 3.779530000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_TIPO"]')
          ParentFont = False
        end
        object memoCodRecbto: TfrxMemoView
          AllowVectorExport = True
          Left = 126.724490000000000000
          Top = 3.779529999999994000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_ID"]')
        end
        object memoCodDcto: TfrxMemoView
          AllowVectorExport = True
          Left = 196.874150000000000000
          Top = 3.779529999999994000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_DOCUMENTO"]')
          ParentFont = False
        end
        object memoDtEmissao: TfrxMemoView
          AllowVectorExport = True
          Left = 278.023810000000000000
          Top = 3.779529999999994000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_DT_EMISSAO"]')
          ParentFont = False
        end
        object memoVencimento: TfrxMemoView
          AllowVectorExport = True
          Left = 358.953000000000000000
          Top = 3.779529999999994000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_DT_VENCIMENTO"]')
          ParentFont = False
        end
        object memoVlrTotal: TfrxMemoView
          AllowVectorExport = True
          Left = 522.323130000000000000
          Top = 3.779529999999994000
          Width = 75.590548740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."VALOR_DOCUMENTO"]')
          ParentFont = False
        end
        object memoVlrAberto: TfrxMemoView
          AllowVectorExport = True
          Left = 677.740570000000000000
          Top = 3.779529999999994000
          Width = 75.590548740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."VALOR_ABERTO"]')
          ParentFont = False
        end
        object memoVlrPago: TfrxMemoView
          AllowVectorExport = True
          Left = 600.354670000000000000
          Top = 3.779529999999994000
          Width = 75.590548740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."VALOR_PAGO"]')
          ParentFont = False
        end
        object memoStatus: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 3.779530000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          OnBeforePrint = 'memoStatusOnBeforePrint'
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_STATUS"]')
        end
        object memoVlrDcto: TfrxMemoView
          AllowVectorExport = True
          Left = 440.000000000000000000
          Top = 3.779529999999994000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_VALOR"]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 26.456710000000000000
        Top = 143.622140000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetRelContasReceberAnalitico."CLI_RSOCIAL_NOME"'
        object frxDBDatasetRelContasReceberAnaliticoCLI_RSOCIAL_NOME: TfrxMemoView
          AllowVectorExport = True
          Left = 58.063080000000000000
          Top = 5.779529999999994000
          Width = 476.220780000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetRelContasReceberAnalitico."CLI_ID">] - [<frxDBData' +
              'setRelContasReceberAnalitico."CLI_RSOCIAL_NOME">]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end
            item
            end>
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 3.000000000000000000
          Top = 5.779529999999994000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Cliente:')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 612.118430000000000000
          Top = 5.779529999999994000
          Width = 136.063080000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."CLI_TELEFONE"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 543.645950000000000000
          Top = 5.779529999999994000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Telefone:')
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
        Top = 321.260050000000000000
        Width = 755.906000000000000000
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 343.834880000000000000
          Top = 3.779530000000022000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 522.323130000000000000
          Top = 3.779530000000022000
          Width = 75.590548740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_DOCUMENTO">,M' +
              'asterData1)]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 677.740570000000000000
          Top = 3.779530000000022000
          Width = 75.590548740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_ABERTO">,Mast' +
              'erData1)]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 600.354670000000000000
          Top = 3.779530000000022000
          Width = 75.590548740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_PAGO">,Master' +
              'Data1)]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 440.000000000000000000
          Top = 3.779530000000022000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."REC_VALOR">,MasterD' +
              'ata1)]')
          ParentFont = False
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
        Top = 238.110390000000000000
        Width = 755.906000000000000000
        object Memo29: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 522.323130000000000000
          Top = 3.779529999999994000
          Width = 75.590548740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_DOCUMENTO">,M' +
              'asterData1)]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 677.740570000000000000
          Top = 3.779529999999994000
          Width = 75.590548740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_ABERTO">,Mast' +
              'erData1)]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 600.354670000000000000
          Top = 3.779529999999994000
          Width = 75.590548740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_PAGO">,Master' +
              'Data1)]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 343.834880000000000000
          Top = 3.779529999999994000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total do Cliente:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 440.000000000000000000
          Top = 3.779529999999994000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."REC_VALOR">,MasterD' +
              'ata1)]')
          ParentFont = False
        end
      end
      object Header1: TfrxHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 102.047310000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Top = 81.047310000000000000
          Width = 1043.150280000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Width = 381.732530000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 34.236240000000000000
          Width = 748.346940000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 392.858367800000000000
          Top = 6.000000000000000000
          Width = 359.055118110000000000
          Height = 18.897637800000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[vNomeEmpresa]')
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 84.149660000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Status')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 60.252010000000000000
          Top = 84.149660000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Tipo')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 126.724490000000000000
          Top = 84.149660000000000000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'd. Recbto')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 196.874150000000000000
          Top = 84.149660000000000000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'd. Dcto')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 278.023810000000000000
          Top = 84.149660000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Dt. Emiss'#227'o')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 358.953000000000000000
          Top = 84.149660000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vencimento')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 522.323130000000000000
          Top = 84.149660000000000000
          Width = 75.590548740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Total')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 677.740570000000000000
          Top = 84.149660000000000000
          Width = 75.590548740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Aberto')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 600.354670000000000000
          Top = 84.149660000000000000
          Width = 75.590548740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Pago')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 440.000000000000000000
          Top = 84.149660000000000000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Doc.')
          ParentFont = False
        end
      end
    end
  end
  object fdqryRel_Contas_Receber_Analitico: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecebimento
    SQL.Strings = (
      'select '
      '    tb_empresa.emp_fantasia,'
      '    tb_cliente.cli_id,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_telefone,'
      '    tb_regiao.reg_descricao,'
      '    tb_vendedor.vdr_fantasia_apelido,'
      '    tb_recebimento.rec_id,'
      '    case tb_recebimento.rec_tipo when '#39'DP'#39' then '#39'D'#201'BITO'#39
      '                                 when '#39'CR'#39' then '#39'CR'#201'DITO'#39
      '                                 when '#39'JR'#39' then '#39'JUROS'#39
      '                                 end as rec_tipo,'
      '    case tb_recebimento.rec_status when '#39'AB'#39' then '#39'ABERTO'#39
      '                                   when '#39'BX'#39' then '#39'BAIXADO'#39
      '                                   when '#39'PB'#39' then '#39'PARC.BX'#39
      '                                   when '#39'PC'#39' then '#39'PG.CC'#39
      '                                   when '#39'BL'#39' then '#39'BOLETO'#39
      '                                   end as rec_status,'
      '    tb_recebimento.rec_documento,'
      '    tb_recebimento.rec_dt_emissao,'
      '    tb_recebimento.rec_dt_vencimento,'
      '    tb_recebimento.rec_valor,'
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
      '    ) as VALOR_DOCUMENTO,'
      
        '    ((select coalesce(valor_aberto, 0) from sp_recebimento_abert' +
        'o(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_dat' +
        'e))) as VALOR_ABERTO,'
      
        '    (coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_recebim' +
        'ento.rec_valor_desc_cartao, 0) - coalesce(tb_recebimento.rec_val' +
        'or_desconto, 0) + coalesce(tb_recebimento.rec_valor_acrescimo, 0' +
        ') + coalesce(tb_recebimento.rec_valor_juros, 0)'
      
        '      - (select coalesce(valor_aberto, 0) from sp_recebimento_ab' +
        'erto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_' +
        'date))) as VALOR_PAGO,'
      
        '    case :Tipo_Quebra when '#39'CLIENTE'#39'    then tb_cliente.cli_rsoc' +
        'ial_nome || '#39'  Telefone: '#39' || tb_cliente.cli_telefone'
      
        '                      when '#39'EMISSAO'#39'    then tb_recebimento.rec_' +
        'dt_emissao'
      
        '                      when '#39'VENCIMENTO'#39' then tb_recebimento.rec_' +
        'dt_vencimento'
      
        '                      when '#39'VENDEDOR'#39'   then tb_vendedor.vdr_fan' +
        'tasia_apelido'
      
        '                      when '#39'REGIAO'#39'     then tb_regiao.reg_descr' +
        'icao'
      '    end as rec_tipo_quebra'
      'from tb_recebimento'
      
        '   left outer join tb_empresa on (tb_recebimento.rec_empresa = t' +
        'b_empresa.emp_id)    '
      
        '   left outer join tb_cliente on (tb_recebimento.rec_empresa = t' +
        'b_cliente.cli_empresa) and (tb_recebimento.rec_cliente = tb_clie' +
        'nte.cli_id)'
      
        '   left outer join tb_vendedor on (tb_cliente.cli_empresa = tb_v' +
        'endedor.vdr_empresa) and (tb_cliente.cli_vendedor = tb_vendedor.' +
        'vdr_id)'
      
        '   left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regi' +
        'ao.reg_id)'
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_cliente = :rec_cliente)'
      '   and'
      '       (tb_recebimento.rec_tipo <> '#39'CR'#39')'
      '   )'
      
        '   order by tb_cliente.cli_rsocial_nome, tb_recebimento.rec_id d' +
        'esc')
    Left = 488
    Top = 235
    ParamData = <
      item
        Name = 'TIPO_QUEBRA'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 10
        Value = Null
      end
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REC_CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryRel_Contas_Receber_AnaliticoCLI_ID: TIntegerField
      FieldName = 'CLI_ID'
      Origin = 'CLI_ID'
    end
    object fdqryRel_Contas_Receber_AnaliticoCLI_RSOCIAL_NOME: TStringField
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryRel_Contas_Receber_AnaliticoREG_DESCRICAO: TStringField
      FieldName = 'REG_DESCRICAO'
      Origin = 'REG_DESCRICAO'
      Size = 100
    end
    object fdqryRel_Contas_Receber_AnaliticoVDR_FANTASIA_APELIDO: TStringField
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryRel_Contas_Receber_AnaliticoREC_ID: TIntegerField
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRel_Contas_Receber_AnaliticoREC_TIPO: TStringField
      FieldName = 'REC_TIPO'
      Origin = 'REC_TIPO'
      FixedChar = True
      Size = 7
    end
    object fdqryRel_Contas_Receber_AnaliticoREC_STATUS: TStringField
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      FixedChar = True
      Size = 7
    end
    object fdqryRel_Contas_Receber_AnaliticoREC_DOCUMENTO: TStringField
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqryRel_Contas_Receber_AnaliticoREC_DT_EMISSAO: TDateField
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
    end
    object fdqryRel_Contas_Receber_AnaliticoREC_DT_VENCIMENTO: TDateField
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object fdqryRel_Contas_Receber_AnaliticoVALOR_DOCUMENTO: TBCDField
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Contas_Receber_AnaliticoVALOR_ABERTO: TBCDField
      FieldName = 'VALOR_ABERTO'
      Origin = 'VALOR_ABERTO'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Contas_Receber_AnaliticoVALOR_PAGO: TBCDField
      FieldName = 'VALOR_PAGO'
      Origin = 'VALOR_PAGO'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Contas_Receber_AnaliticoREC_VALOR: TBCDField
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Contas_Receber_AnaliticoCLI_TELEFONE: TStringField
      DisplayLabel = 'Telefone'
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
    end
    object fdqryRel_Contas_Receber_AnaliticoREC_TIPO_QUEBRA: TStringField
      FieldName = 'REC_TIPO_QUEBRA'
      Origin = 'REC_TIPO_QUEBRA'
      Size = 132
    end
    object fdqryRel_Contas_Receber_AnaliticoEMP_FANTASIA: TStringField
      FieldName = 'EMP_FANTASIA'
      Origin = 'EMP_FANTASIA'
      Size = 80
    end
  end
  object frxrprtRel_Contas_Rec_Analitico_quebra: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 42639.656851145800000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;'
      'end;'
      ''
      'procedure memoStatusOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  if (<frxDBDatasetRelContasReceberAnalitico."REC_DT_VENCIMENTO"' +
        '> < Date) And ((<frxDBDatasetRelContasReceberAnalitico."REC_STAT' +
        'US"> = '#39'ABERTO'#39') Or (<frxDBDatasetRelContasReceberAnalitico."REC' +
        '_STATUS"> = '#39'PARC.BX'#39')) then'
      '    begin                 '
      '      memoStatus.Font.Color := clRed;'
      '      memoTipo.Font.Color := clRed;'
      '      memoCodRecbto.Font.Color := clRed;  '
      '      memoCodDcto.Font.Color := clRed;  '
      '      memoDtEmissao.Font.Color := clRed;  '
      '      memoVencimento.Font.Color := clRed;'
      '      memoVlrDcto.Font.Color := clRed;          '
      '      memoVlrTotal.Font.Color := clRed;  '
      '      memoVlrAberto.Font.Color := clRed;  '
      '      memoVlrPago.Font.Color := clRed;'
      '      memoCliente.Font.Color := clRed;'
      '      memoVendedor.Font.Color := clRed;          '
      '    end              '
      '    else'
      '    begin                '
      '      memoStatus.Font.Color := clBlack;'
      '      memoTipo.Font.Color := clBlack;'
      '      memoCodRecbto.Font.Color := clBlack;  '
      '      memoCodDcto.Font.Color := clBlack;  '
      '      memoDtEmissao.Font.Color := clBlack;  '
      '      memoVencimento.Font.Color := clBlack;  '
      '      memoVlrDcto.Font.Color := clBlack;'
      '      memoVlrTotal.Font.Color := clBlack;          '
      '      memoVlrAberto.Font.Color := clBlack;  '
      '      memoVlrPago.Font.Color := clBlack;'
      '      memoCliente.Font.Color := clBlack;'
      '      memoVendedor.Font.Color := clBlack;          '
      '    end              '
      'end;'
      ''
      'procedure GroupHeader1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  memoQuebra.Visible        := False;'
      '  memoQuebraVcto.Visible    := False;'
      '  memoQuebraEmissao.Visible := False;'
      '    '
      '  if <vQuebra> = '#39'EMISSAO'#39' then'
      
        '    memoQuebraEmissao.Visible := True                           ' +
        '                                                '
      '  else'
      '  if <vQuebra> = '#39'VENCIMENTO'#39' then'
      
        '    memoQuebraVcto.Visible := True                              ' +
        '                                             '
      '  else            '
      '  if <vQuebra> = '#39'VENDEDOR'#39' then'
      '  begin'
      
        '    memoQuebra.Visible := True;                                 ' +
        '                                          '
      
        '    memoQuebra.Text := '#39'VENDEDOR: '#39' + <frxDBDatasetRelContasRece' +
        'berAnalitico."REC_TIPO_QUEBRA">;  '
      '  end            '
      '  else                      '
      '  if <vQuebra> = '#39'REGIAO'#39' then'
      '  begin'
      '    memoQuebra.Visible := True;                 '
      
        '    memoQuebra.Text := '#39'REGIAO: '#39' + <frxDBDatasetRelContasRecebe' +
        'rAnalitico."REC_TIPO_QUEBRA">;'
      '  end'
      '  else                      '
      '  if <vQuebra> = '#39'NOTA FISCAL'#39' then'
      '  begin'
      '    memoQuebra.Visible := True;                 '
      '    memoQuebra.Text := '#39'NOTA FISCAL: '#39' + '
      
        '                       <frxDBDatasetRelContasReceberAnalitico."R' +
        'EC_TIPO_QUEBRA"> +'
      '                       '#39'     '#39' +'
      '                       '#39'CLIENTE: '#39' +'
      
        '                       IntToStr(<frxDBDatasetRelContasReceberAna' +
        'litico."CLI_ID">) +'
      
        '                       '#39' - '#39' +                                  ' +
        '        '
      
        '                       <frxDBDatasetRelContasReceberAnalitico."C' +
        'LI_RSOCIAL_NOME">;'
      '  end              '
      'end;'
      ''
      'begin                    '
      'end.')
    Left = 488
    Top = 390
    Datasets = <
      item
        DataSet = frxdbdtstRel_Contas_Receber_Analitico
        DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
      end>
    Variables = <
      item
        Name = ' Variav'#233'is Externas'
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
        Name = 'vTaVencido'
        Value = Null
      end
      item
        Name = 'vQuebra'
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
    object RelatorioContasReceberAnaliticoQuebra: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 222.992270000000000000
        Width = 1046.929810000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRel_Contas_Receber_Analitico
        DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object memoTipo: TfrxMemoView
          AllowVectorExport = True
          Left = 58.252010000000000000
          Top = 3.779529999999994000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_TIPO"]')
          ParentFont = False
        end
        object memoCodRecbto: TfrxMemoView
          AllowVectorExport = True
          Left = 112.724490000000000000
          Top = 3.779529999999994000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_ID"]')
        end
        object memoCodDcto: TfrxMemoView
          AllowVectorExport = True
          Left = 182.874150000000000000
          Top = 3.779529999999994000
          Width = 71.811018740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_DOCUMENTO"]')
          ParentFont = False
        end
        object memoDtEmissao: TfrxMemoView
          AllowVectorExport = True
          Left = 257.023810000000000000
          Top = 3.779529999999994000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_DT_EMISSAO"]')
          ParentFont = False
        end
        object memoVencimento: TfrxMemoView
          AllowVectorExport = True
          Left = 327.953000000000000000
          Top = 3.779529999999994000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_DT_VENCIMENTO"]')
          ParentFont = False
        end
        object memoVlrTotal: TfrxMemoView
          AllowVectorExport = True
          Left = 481.323130000000000000
          Top = 3.779529999999994000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."VALOR_DOCUMENTO"]')
          ParentFont = False
        end
        object memoVlrAberto: TfrxMemoView
          AllowVectorExport = True
          Left = 644.401980000000000000
          Top = 3.779529999999994000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."VALOR_ABERTO"]')
          ParentFont = False
        end
        object memoVlrPago: TfrxMemoView
          AllowVectorExport = True
          Left = 562.913730000000000000
          Top = 3.779529999999994000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."VALOR_PAGO"]')
          ParentFont = False
        end
        object memoStatus: TfrxMemoView
          AllowVectorExport = True
          Left = 3.000000000000000000
          Top = 3.779529999999994000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          OnBeforePrint = 'memoStatusOnBeforePrint'
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_STATUS"]')
        end
        object MemoCliente: TfrxMemoView
          AllowVectorExport = True
          Left = 726.000000000000000000
          Top = 3.779529999999994000
          Width = 241.889920000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetRelContasReceberAnalitico."CLI_ID">] - [<frxDBData' +
              'setRelContasReceberAnalitico."CLI_RSOCIAL_NOME">]')
          ParentFont = False
        end
        object MemoVendedor: TfrxMemoView
          AllowVectorExport = True
          Left = 970.000000000000000000
          Top = 3.779529999999994000
          Width = 73.700787400000000000
          Height = 15.118120000000000000
          DataField = 'VDR_FANTASIA_APELIDO'
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."VDR_FANTASIA_APELIDO"]')
          ParentFont = False
        end
        object memoVlrDcto: TfrxMemoView
          AllowVectorExport = True
          Left = 399.105263160000000000
          Top = 3.779529999999994000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_VALOR"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 396.850650000000000000
        Width = 1046.929810000000000000
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 1.000000000000000000
          Height = 18.897650000000000000
          AutoWidth = True
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [<Page#>]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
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
        Top = 351.496290000000000000
        Width = 1046.929810000000000000
        object Memo28: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 481.323130000000000000
          Top = 3.779530000000022000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_DOCUMENTO">,M' +
              'asterData1)]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 644.401980000000000000
          Top = 3.779530000000022000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_ABERTO">,Mast' +
              'erData1)]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 562.913730000000000000
          Top = 3.779530000000022000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_PAGO">,Master' +
              'Data1)]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 301.496290000000000000
          Top = 3.779530000000022000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 399.105263160000000000
          Top = 3.779530000000022000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."REC_VALOR">,MasterD' +
              'ata1)]')
          ParentFont = False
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
        Top = 268.346630000000000000
        Width = 1046.929810000000000000
        object Memo29: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 481.323130000000000000
          Top = 3.779530000000022000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_DOCUMENTO">,M' +
              'asterData1)]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 644.401980000000000000
          Top = 3.779530000000022000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_ABERTO">,Mast' +
              'erData1)]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 562.913730000000000000
          Top = 3.779530000000022000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_PAGO">,Master' +
              'Data1)]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 301.496290000000000000
          Top = 3.779530000000022000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Totalizadores:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 399.105263160000000000
          Top = 3.779530000000022000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."REC_VALOR">,MasterD' +
              'ata1)]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.495980000000000000
        Top = 177.637910000000000000
        Width = 1046.929810000000000000
        OnBeforePrint = 'GroupHeader1OnBeforePrint'
        Condition = 'frxDBDatasetRelContasReceberAnalitico."REC_TIPO_QUEBRA"'
        object MemoQuebra: TfrxMemoView
          AllowVectorExport = True
          Left = 2.559060000000000000
          Top = 3.688929999999999000
          Width = 931.630180000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          ParentFont = False
        end
        object MemoQuebraVcto: TfrxMemoView
          AllowVectorExport = True
          Left = 2.559060000000000000
          Top = 3.688929999999999000
          Width = 931.630180000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = 'dd/mm/yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            
              'Data Vencimento: [<frxDBDatasetRelContasReceberAnalitico."REC_DT' +
              '_VENCIMENTO">]')
          ParentFont = False
        end
        object MemoQuebraEmissao: TfrxMemoView
          AllowVectorExport = True
          Left = 2.559060000000000000
          Top = 3.688929999999999000
          Width = 931.630180000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = 'dd/mm/yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            
              'Data Emiss'#227'o: [frxDBDatasetRelContasReceberAnalitico."REC_DT_EMI' +
              'SSAO"]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 99.401574800000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo34: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Top = 76.134046220000000000
          Width = 1046.929810000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Top = 1.102350000000001000
          Width = 1042.732530000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Top = 33.212586220000000000
          Width = 1042.732530000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 55.212586220000010000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 196.960730000000000000
          Top = 55.212630160000010000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 66.031540000000000000
          Top = 55.212630160000010000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 237.756030000000000000
          Top = 55.212586220000010000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Left = 379.512370000000000000
          Top = 55.212586220000010000
          Width = 118.165430000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'P'#225'gina [<Page#>]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo42: TfrxMemoView
          AllowVectorExport = True
          Left = 2.000000000000000000
          Top = 80.212586220000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Status')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          AllowVectorExport = True
          Left = 57.252010000000000000
          Top = 80.212586220000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Tipo')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          AllowVectorExport = True
          Left = 113.724490000000000000
          Top = 80.212586220000000000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'd. Recbto')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          AllowVectorExport = True
          Left = 183.874150000000000000
          Top = 80.212586220000000000
          Width = 71.811018740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'd. Dcto')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          AllowVectorExport = True
          Left = 258.023810000000000000
          Top = 80.212586220000000000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Dt. Emiss'#227'o')
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          AllowVectorExport = True
          Left = 328.953000000000000000
          Top = 80.212586220000000000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vencimento')
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          AllowVectorExport = True
          Left = 481.323130000000000000
          Top = 80.212586220000000000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Total')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          AllowVectorExport = True
          Left = 644.401980000000000000
          Top = 80.212586220000000000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Aberto')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          AllowVectorExport = True
          Left = 562.913730000000000000
          Top = 80.212586220000000000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Pago')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          AllowVectorExport = True
          Left = 726.000000000000000000
          Top = 80.212586220000000000
          Width = 241.889920000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Raz'#227'o Social')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          AllowVectorExport = True
          Left = 971.000000000000000000
          Top = 80.212586220000000000
          Width = 73.700787400000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Vendedor')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 399.105263160000000000
          Top = 80.212586220000000000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Dcto')
          ParentFont = False
        end
      end
    end
  end
  object frxrprtRel_Contas_Receber_Sintetico_Quebra: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 42627.396640983800000000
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
      ''
      'procedure GroupHeader1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if <vQuebra> = '#39'VENDEDOR'#39' then'
      
        '    memoQuebra.Text := '#39'VENDEDOR: '#39' + <frxDBDatasetRelContasRece' +
        'berSintetico."REC_TIPO_QUEBRA">  '
      '  else                      '
      '  if <vQuebra> = '#39'REGIAO'#39' then'
      
        '    memoQuebra.Text := '#39'REGIAO: '#39' + <frxDBDatasetRelContasRecebe' +
        'rSintetico."REC_TIPO_QUEBRA">;'
      'end;'
      ''
      'procedure MemoTituloOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if <vQuebra> = '#39'VENDEDOR'#39' then'
      '    memoTitulo.Text := '#39'Regi'#227'o'#39'                          '
      '  else                      '
      '  if <vQuebra> = '#39'REGIAO'#39' then'
      '    memoTitulo.Text := '#39'Vendedor'#39';        '
      'end;'
      ''
      'procedure MemoDadosOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if <vQuebra> = '#39'VENDEDOR'#39' then'
      
        '    memoDados.Text := <frxDBDatasetRelContasReceberSintetico."RE' +
        'G_DESCRICAO">           '
      '  else                      '
      '  if <vQuebra> = '#39'REGIAO'#39' then'
      
        '    memoDados.Text := <frxDBDatasetRelContasReceberSintetico."VD' +
        'R_FANTASIA_APELIDO">;  '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 488
    Top = 183
    Datasets = <
      item
        DataSet = frxdbdtstRel_Contas_Receber_Sintetico
        DataSetName = 'frxDBDatasetRelContasReceberSintetico'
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
    object RelatorioContasReceberSinteticoQuebra: TfrxReportPage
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
        Height = 101.669291338582700000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo1: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Top = 81.149660000000000000
          Width = 755.906000000000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          HAlign = haRight
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Top = 0.102350000000001300
          Width = 755.906000000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Top = 34.338590000000010000
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 0.559060000000000000
          Top = 64.354360000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 156.519790000000000000
          Top = 64.354403940000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 65.590600000000000000
          Top = 64.354403940000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 197.315090000000000000
          Top = 64.354360000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 0.559060000000000000
          Top = 84.692950000000000000
          Width = 258.897567010000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Nome do cliente')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 523.205010000000000000
          Top = 84.692950000000000000
          Width = 75.590551180000010000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Total')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 678.181510000000000000
          Top = 84.692950000000000000
          Width = 75.590551180000010000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Aberto')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 600.709030000000000000
          Top = 84.692950000000000000
          Width = 75.590551180000010000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Pago')
          ParentFont = False
        end
        object MemoTitulo: TfrxMemoView
          AllowVectorExport = True
          Left = 341.000000000000000000
          Top = 84.692950000000000000
          Width = 101.047310000000000000
          Height = 15.118120000000000000
          OnBeforePrint = 'MemoTituloOnBeforePrint'
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 444.210526320000000000
          Top = 84.692950000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Dcto')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 262.787570000000000000
          Top = 84.692950000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Telefone')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 226.771800000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRel_Contas_Receber_Sintetico
        DataSetName = 'frxDBDatasetRelContasReceberSintetico'
        RowCount = 0
        object mmoLinha: TfrxMemoView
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
        object frxDBDatasetRelContasReceberSinteticoCLI_RSOCIAL_NOME: TfrxMemoView
          AllowVectorExport = True
          Left = 0.559060000000000000
          Top = 3.779530000000000000
          Width = 258.897567010000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetRelContasReceberSintetico."CLI_ID"] - [<frxDBDatase' +
              'tRelContasReceberSintetico."CLI_RSOCIAL_NOME">]')
          ParentFont = False
        end
        object frxDBDatasetRelContasReceberSinteticoVALOR_DOCUMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 523.205010000000000000
          Top = 3.779529999999994000
          Width = 75.590551180000010000
          Height = 15.118120000000000000
          DataField = 'VALOR_DOCUMENTO'
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberSintetico."VALOR_DOCUMENTO"]')
          ParentFont = False
        end
        object frxDBDatasetRelContasReceberSinteticoVALOR_ABERTO: TfrxMemoView
          AllowVectorExport = True
          Left = 677.740570000000000000
          Top = 3.779529999999994000
          Width = 75.590551180000010000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Highlight.Font.Charset = DEFAULT_CHARSET
          Highlight.Font.Color = clRed
          Highlight.Font.Height = -11
          Highlight.Font.Name = 'Arial'
          Highlight.Font.Style = []
          Highlight.Condition = '<frxDBDatasetRelContasReceberSintetico."VALOR_ABERTO"> > 0'
          Highlight.FillType = ftBrush
          Highlight.Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberSintetico."VALOR_ABERTO"]')
          ParentFont = False
        end
        object frxDBDatasetRelContasReceberSinteticoVALOR_PAGO: TfrxMemoView
          AllowVectorExport = True
          Left = 600.709030000000000000
          Top = 3.779529999999994000
          Width = 75.590551180000010000
          Height = 15.118120000000000000
          DataField = 'VALOR_PAGO'
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberSintetico."VALOR_PAGO"]')
          ParentFont = False
        end
        object MemoDados: TfrxMemoView
          AllowVectorExport = True
          Left = 341.000000000000000000
          Top = 3.779530000000000000
          Width = 101.047310000000000000
          Height = 15.118120000000000000
          OnBeforePrint = 'MemoDadosOnBeforePrint'
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 444.210526320000000000
          Top = 3.779529999999994000
          Width = 75.590551180000010000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberSintetico."REC_VALOR"]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 262.787570000000000000
          Top = 3.779530000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          OnBeforePrint = 'MemoDadosOnBeforePrint'
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberSintetico."CLI_TELEFONE"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 400.630180000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 1.000000000000000000
          Height = 22.677180000000000000
          AutoWidth = True
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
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
        Top = 355.275820000000000000
        Width = 755.906000000000000000
        object Memo25: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          HAlign = haRight
          Memo.UTF8W = (
            '')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 523.205010000000000000
          Top = 3.779530000000022000
          Width = 75.590551180000010000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."VALOR_DOCUMENTO">,M' +
              'asterData1)]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 677.740570000000000000
          Top = 3.779530000000022000
          Width = 75.590551180000010000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Highlight.Font.Charset = DEFAULT_CHARSET
          Highlight.Font.Color = clRed
          Highlight.Font.Height = -11
          Highlight.Font.Name = 'Arial'
          Highlight.Font.Style = []
          Highlight.Condition = '<frxDBDatasetRelContasReceberSintetico."VALOR_ABERTO"> > 0'
          Highlight.FillType = ftBrush
          Highlight.Frame.Typ = []
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."VALOR_ABERTO">,Mast' +
              'erData1)]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 600.709030000000000000
          Top = 3.779530000000022000
          Width = 75.590551180000010000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."VALOR_PAGO">,Master' +
              'Data1)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 347.559060000000000000
          Top = 3.779530000000022000
          Width = 94.488249999999990000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 444.210526320000000000
          Top = 3.779530000000022000
          Width = 75.590551180000010000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."REC_VALOR">,MasterD' +
              'ata1)]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 181.417440000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'GroupHeader1OnBeforePrint'
        Condition = 'frxDBDatasetRelContasReceberSintetico."REC_TIPO_QUEBRA"'
        object MemoQuebra: TfrxMemoView
          AllowVectorExport = True
          Left = 3.000000000000000000
          Top = 3.803030000000007000
          Width = 587.692950000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            '')
          ParentFont = False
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
        Top = 272.126160000000000000
        Width = 755.906000000000000000
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 523.205010000000000000
          Top = 3.779530000000022000
          Width = 75.590551180000010000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."VALOR_DOCUMENTO">,M' +
              'asterData1)]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 677.740570000000000000
          Top = 3.779530000000022000
          Width = 75.590551180000010000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Highlight.Font.Charset = DEFAULT_CHARSET
          Highlight.Font.Color = clRed
          Highlight.Font.Height = -11
          Highlight.Font.Name = 'Arial'
          Highlight.Font.Style = []
          Highlight.Condition = '<frxDBDatasetRelContasReceberSintetico."VALOR_ABERTO"> > 0'
          Highlight.FillType = ftBrush
          Highlight.Frame.Typ = []
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."VALOR_ABERTO">,Mast' +
              'erData1)]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 600.709030000000000000
          Top = 3.779530000000022000
          Width = 75.590551180000010000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."VALOR_PAGO">,Master' +
              'Data1)]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 347.559060000000000000
          Top = 3.779530000000022000
          Width = 94.488249999999990000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Totalizadores:')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 444.210526320000000000
          Top = 3.779530000000022000
          Width = 75.590551180000010000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."REC_VALOR">,MasterD' +
              'ata1)]')
          ParentFont = False
        end
      end
    end
  end
  object fdqryRel_Cx_Analitico_Forma_Pgto: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = DMBase.fdtrnsBase
    SQL.Strings = (
      'select '
      
        '    case tb_recebimento_item.rit_especie_moeda  when '#39'DN'#39' then '#39 +
        'DINHEIRO'#39
      
        '                                                when '#39'CH'#39' then '#39 +
        'CHEQUE'#39
      
        '                                                when '#39'CC'#39' then '#39 +
        'CARTAO CREDITO'#39
      
        '                                                when '#39'CD'#39' then '#39 +
        'CARTAO DEBITO'#39
      
        '                                                when '#39'BL'#39' then '#39 +
        'BOLETO'#39
      
        '                                                when '#39'CR'#39' then '#39 +
        'CREDITO'#39
      '    end rit_especie_moeda,'
      '    sum(tb_recebimento_item.rit_valor) as rit_valor'
      'from tb_recebimento_item'
      
        '   left outer join tb_recebimento on (tb_recebimento_item.rit_re' +
        'cebimento = tb_recebimento.rec_id) and (tb_recebimento_item.rit_' +
        'empresa = tb_recebimento.rec_empresa)   '
      
        '   left outer join tb_orcamento on (tb_recebimento.rec_empresa =' +
        ' tb_orcamento.orc_empresa) and (tb_recebimento.rec_id_origem = t' +
        'b_orcamento.orc_id) and (tb_recebimento.rec_origem = '#39'ORCAMENTO'#39 +
        ')'
      'where'
      ' ('
      ' (tb_recebimento_item.rit_empresa = :rit_empresa)'
      ' and '
      ' (tb_recebimento_item.rit_dt_acao = :data)'
      ' and '
      ' (tb_recebimento_item.rit_especie_moeda <> '#39'CR'#39')   '
      ' and '
      
        ' ((tb_recebimento.rec_tipo = '#39'DP'#39') and (tb_recebimento_item.rit_' +
        'acao = '#39'RC'#39')'
      '       or'
      
        '       (tb_recebimento.rec_tipo = '#39'CR'#39') and (tb_recebimento_item' +
        '.rit_acao <> '#39'IN'#39'))'
      ''
      ' )'
      ' group by tb_recebimento_item.rit_especie_moeda')
    Left = 712
    Top = 82
    ParamData = <
      item
        Name = 'RIT_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DATA'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryRel_Cx_Analitico_Forma_PgtoRIT_ESPECIE_MOEDA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'RIT_ESPECIE_MOEDA'
      Origin = 'RIT_ESPECIE_MOEDA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 14
    end
    object fdqryRel_Cx_Analitico_Forma_PgtoRIT_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'RIT_VALOR'
      Origin = 'RIT_VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object frxdbdtstRel_Cx_Analitico_Forma_Pgto: TfrxDBDataset
    UserName = 'frxDBDatasetCxAnaliticoFormaPgto'
    CloseDataSource = False
    FieldAliases.Strings = (
      'RIT_ESPECIE_MOEDA=RIT_ESPECIE_MOEDA'
      'RIT_VALOR=RIT_VALOR')
    DataSet = fdqryRel_Cx_Analitico_Forma_Pgto
    BCDToCurrency = False
    DataSetOptions = []
    Left = 715
    Top = 183
  end
  object fdqryRelComissaoSintetico: TFDQuery
    OnCalcFields = fdqryLISTA_RECEBIMENTOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecebimento
    SQL.Strings = (
      'select '
      
        '    sum(round(tb_recebimento.rec_valor_comissao, 2)) valor_comis' +
        'sao,'
      
        '    avg(round(tb_recebimento.rec_perc_comissao, 2)) media_comiss' +
        'ao,'
      '    sum(round(tb_recebimento.rec_valor, 2)) valor_venda,'
      '    tb_vendedor.vdr_rsocial_nome'
      'from tb_recebimento'
      
        '   left outer join tb_vendedor on (tb_recebimento.rec_empresa = ' +
        'tb_vendedor.vdr_empresa) and (tb_recebimento.rec_vendedor = tb_v' +
        'endedor.vdr_id)'
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      
        '      (tb_recebimento.rec_dt_emissao between :data_inicial and :' +
        'data_final)'
      '   and '
      '      (tb_recebimento.rec_vendedor = :rec_vendedor)'
      '   and '
      '      (tb_recebimento.rec_tipo = '#39'DP'#39')'
      '   )'
      'group by tb_vendedor.vdr_rsocial_nome')
    Left = 912
    Top = 32
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'REC_VENDEDOR'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryRelComissaoSinteticoVALOR_COMISSAO: TBCDField
      FieldName = 'VALOR_COMISSAO'
      Origin = 'VALOR_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqryRelComissaoSinteticoMEDIA_COMISSAO: TBCDField
      FieldName = 'MEDIA_COMISSAO'
      Origin = 'MEDIA_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqryRelComissaoSinteticoVALOR_VENDA: TBCDField
      FieldName = 'VALOR_VENDA'
      Origin = 'VALOR_VENDA'
      Precision = 18
      Size = 2
    end
    object fdqryRelComissaoSinteticoVDR_RSOCIAL_NOME: TStringField
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      Size = 100
    end
  end
  object fdqryRelComissaoAnalitico: TFDQuery
    OnCalcFields = fdqryLISTA_RECEBIMENTOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecebimento
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_dt_emissao,'
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_dt_vencimento,'
      '    tb_recebimento.rec_documento,'
      '    tb_recebimento.rec_valor,'
      '    tb_recebimento.rec_perc_comissao,'
      '    tb_recebimento.rec_valor_comissao'
      'from tb_recebimento'
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      
        '      (tb_recebimento.rec_dt_emissao between :data_inicial and :' +
        'data_final)'
      '   and '
      '      (tb_recebimento.rec_vendedor = :rec_vendedor)'
      '   and '
      '      (tb_recebimento.rec_tipo = '#39'DP'#39')'
      '   )'
      
        'group by tb_recebimento.rec_dt_emissao, tb_recebimento.rec_id, t' +
        'b_recebimento.rec_dt_vencimento, tb_recebimento.rec_documento, t' +
        'b_recebimento.rec_valor, tb_recebimento.rec_perc_comissao, tb_re' +
        'cebimento.rec_valor_comissao')
    Left = 912
    Top = 82
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'REC_VENDEDOR'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryRelComissaoAnaliticoREC_DT_EMISSAO: TDateField
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
    end
    object fdqryRelComissaoAnaliticoREC_ID: TIntegerField
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRelComissaoAnaliticoREC_DT_VENCIMENTO: TDateField
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object fdqryRelComissaoAnaliticoREC_DOCUMENTO: TStringField
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqryRelComissaoAnaliticoREC_VALOR: TBCDField
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryRelComissaoAnaliticoREC_PERC_COMISSAO: TBCDField
      FieldName = 'REC_PERC_COMISSAO'
      Origin = 'REC_PERC_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqryRelComissaoAnaliticoREC_VALOR_COMISSAO: TBCDField
      FieldName = 'REC_VALOR_COMISSAO'
      Origin = 'REC_VALOR_COMISSAO'
      Precision = 18
      Size = 2
    end
  end
  object fdqryRelMensalistaVendedor: TFDQuery
    OnCalcFields = fdqryLISTA_RECEBIMENTOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecebimento
    SQL.Strings = (
      'select '
      '    tb_cliente.cli_id,'
      '    tb_cliente.cli_fantasia_apelido,   '
      
        '    sum( round(tb_recebimento.rec_valor_comissao, 2) ) valor_com' +
        'issao,'
      '    sum( round(tb_recebimento.rec_valor, 2) ) valor_venda,'
      '    tb_vendedor.vdr_id,'
      '    tb_vendedor.vdr_fantasia_apelido'
      'from tb_recebimento'
      
        '   left outer join tb_vendedor on (tb_recebimento.rec_empresa = ' +
        'tb_vendedor.vdr_empresa) and (tb_recebimento.rec_vendedor = tb_v' +
        'endedor.vdr_id)'
      
        '   left outer join tb_cliente on (tb_recebimento.rec_empresa = t' +
        'b_cliente.cli_empresa) and (tb_recebimento.rec_cliente = tb_clie' +
        'nte.cli_id)'
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      
        '      (tb_recebimento.rec_dt_vencimento between :data_inicial an' +
        'd :data_final)'
      '   and'
      '      (tb_recebimento.rec_tipo = '#39'DP'#39')'
      '   and'
      '      (tb_recebimento.rec_status = '#39'CN'#39')'
      '   and'
      '      (tb_recebimento.rec_valor_comissao > 0)'
      '   )'
      
        'group by tb_vendedor.vdr_fantasia_apelido, tb_vendedor.vdr_id, t' +
        'b_cliente.cli_fantasia_apelido, tb_cliente.cli_id'
      '         '
      '')
    Left = 912
    Top = 133
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryRelMensalistaVendedorCLI_ID: TIntegerField
      FieldName = 'CLI_ID'
      Origin = 'CLI_ID'
    end
    object fdqryRelMensalistaVendedorCLI_FANTASIA_APELIDO: TStringField
      FieldName = 'CLI_FANTASIA_APELIDO'
      Origin = 'CLI_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryRelMensalistaVendedorVALOR_COMISSAO: TBCDField
      FieldName = 'VALOR_COMISSAO'
      Origin = 'VALOR_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqryRelMensalistaVendedorVALOR_VENDA: TBCDField
      FieldName = 'VALOR_VENDA'
      Origin = 'VALOR_VENDA'
      Precision = 18
      Size = 2
    end
    object fdqryRelMensalistaVendedorVDR_ID: TIntegerField
      FieldName = 'VDR_ID'
      Origin = 'VDR_ID'
    end
    object fdqryRelMensalistaVendedorVDR_FANTASIA_APELIDO: TStringField
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      Size = 100
    end
  end
  object fdqryRelMensalistaPreposto: TFDQuery
    OnCalcFields = fdqryLISTA_RECEBIMENTOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecebimento
    SQL.Strings = (
      'select '
      '    tb_cliente.cli_id,'
      '    tb_cliente.cli_fantasia_apelido,'
      
        '    sum( round(tb_cliente.cli_valor_mensalidade, 2) ) valor_mens' +
        'alidade,'
      
        '    sum( round(((tb_cliente.cli_valor_mensalidade * tb_cliente.c' +
        'li_comissao_preposto) / 100), 2) ) valor_comissao'
      'from tb_cliente'
      'where '
      '   ('
      '      (tb_cliente.cli_empresa = :cli_empresa)'
      '   and'
      '      (tb_cliente.cli_comissao_preposto > 0)'
      '   and'
      '      (tb_cliente.cli_status <> '#39'I'#39')'
      '   )'
      'group by tb_cliente.cli_fantasia_apelido, tb_cliente.cli_id ')
    Left = 912
    Top = 183
    ParamData = <
      item
        Name = 'CLI_EMPRESA'
        ParamType = ptInput
      end>
    object fdqryRelMensalistaPrepostoCLI_ID: TIntegerField
      FieldName = 'CLI_ID'
      Origin = 'CLI_ID'
    end
    object fdqryRelMensalistaPrepostoCLI_FANTASIA_APELIDO: TStringField
      FieldName = 'CLI_FANTASIA_APELIDO'
      Origin = 'CLI_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryRelMensalistaPrepostoVALOR_MENSALIDADE: TBCDField
      FieldName = 'VALOR_MENSALIDADE'
      Origin = 'VALOR_MENSALIDADE'
      Precision = 18
      Size = 2
    end
    object fdqryRelMensalistaPrepostoVALOR_COMISSAO: TBCDField
      FieldName = 'VALOR_COMISSAO'
      Origin = 'VALOR_COMISSAO'
      Precision = 18
    end
  end
  object fdmPromissorias: TFDMemTable
    FieldDefs = <>
    IndexDefs = <
      item
        Name = 'fdmPromissoriasIndex1'
        Fields = 'PRO_ORDEM'
      end>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Left = 912
    Top = 286
    object fdqryPromissoriasPRO_EMPRESA: TStringField
      FieldName = 'PRO_EMPRESA'
      Size = 255
    end
    object fdqryPromissoriasPRO_EMPRESA_DADOS: TMemoField
      FieldName = 'PRO_EMPRESA_DADOS'
      BlobType = ftMemo
    end
    object fdqryPromissoriasPRO_EMPRESA_CNPJ: TStringField
      FieldName = 'PRO_EMPRESA_CNPJ'
    end
    object fdqryPromissoriasPRO_EMPRESA_RAZAO: TStringField
      FieldName = 'PRO_EMPRESA_RAZAO'
      Size = 255
    end
    object fdqryPromissoriasPRO_ORDEM: TIntegerField
      FieldName = 'PRO_ORDEM'
    end
    object fdqryPromissoriasPRO_DOCUMENTO: TStringField
      FieldName = 'PRO_DOCUMENTO'
    end
    object fdqryPromissoriasPRO_NUMERO_VENDA: TStringField
      FieldName = 'PRO_NUMERO_VENDA'
    end
    object fdqryPromissoriasPRO_DT_EMISSAO: TDateField
      FieldName = 'PRO_DT_EMISSAO'
    end
    object fdqryPromissoriasPRO_DT_VENCIMENTO: TDateField
      FieldName = 'PRO_DT_VENCIMENTO'
    end
    object fdqryPromissoriasPRO_VALOR: TCurrencyField
      FieldName = 'PRO_VALOR'
    end
    object fdqryPromissoriasPRO_EXTENSO: TMemoField
      FieldName = 'PRO_EXTENSO'
      BlobType = ftMemo
    end
    object fdqryPromissoriasPRO_SACADO: TStringField
      FieldName = 'PRO_SACADO'
      Size = 255
    end
    object fdqryPromissoriasPRO_CNPJ_CPF_SACADO: TStringField
      FieldName = 'PRO_CNPJ_CPF_SACADO'
    end
    object fdqryPromissoriasPRO_END_SACADO: TStringField
      FieldName = 'PRO_END_SACADO'
      Size = 255
    end
    object fdqryPromissoriasPRO_BAI_SACADO: TStringField
      FieldName = 'PRO_BAI_SACADO'
      Size = 50
    end
    object fdqryPromissoriasPRO_CID_SACADO: TStringField
      FieldName = 'PRO_CID_SACADO'
      Size = 50
    end
    object fdqryPromissoriasPRO_EST_SACADO: TStringField
      FieldName = 'PRO_EST_SACADO'
      Size = 2
    end
    object fdqryPromissoriasPRO_CEP_SACADO: TStringField
      DisplayWidth = 10
      FieldName = 'PRO_CEP_SACADO'
      Size = 10
    end
    object fdqryPromissoriasPRO_TEL_SACADO: TStringField
      FieldName = 'PRO_TEL_SACADO'
    end
    object fdqryPromissoriasPRO_VENDEDOR: TStringField
      FieldName = 'PRO_VENDEDOR'
      Size = 50
    end
    object fdqryPromissoriasPRO_CEL_SACADO: TStringField
      FieldName = 'PRO_CEL_SACADO'
    end
    object fdqryPromissoriasPRO_TRAB_RAZAO: TStringField
      FieldName = 'PRO_TRAB_RAZAO'
      Size = 100
    end
    object fdqryPromissoriasPRO_TRAB_COMPLEMENTO: TStringField
      FieldName = 'PRO_TRAB_COMPLEMENTO'
      Size = 80
    end
    object fdqryPromissoriasPRO_TRAB_ENDERECO: TStringField
      FieldName = 'PRO_TRAB_ENDERECO'
      Size = 100
    end
    object fdqryPromissoriasPRO_TRAB_NUMERO: TStringField
      FieldName = 'PRO_TRAB_NUMERO'
      Size = 10
    end
    object fdqryPromissoriasPRO_TRAB_BAIRRO: TStringField
      FieldName = 'PRO_TRAB_BAIRRO'
      Size = 50
    end
    object fdqryPromissoriasPRO_TRAB_CIDADE: TStringField
      FieldName = 'PRO_TRAB_CIDADE'
      Size = 50
    end
    object fdqryPromissoriasPRO_TRAB_UF: TStringField
      FieldName = 'PRO_TRAB_UF'
      Size = 2
    end
    object fdqryPromissoriasPRO_TRAB_CEP: TStringField
      FieldName = 'PRO_TRAB_CEP'
      Size = 10
    end
    object fdqryPromissoriasPRO_TRAB_TELEFONE: TStringField
      FieldName = 'PRO_TRAB_TELEFONE'
    end
    object fdqryPromissoriasPRO_FAX_SACADO: TStringField
      FieldName = 'PRO_FAX_SACADO'
    end
    object fdqryPromissoriasPRO_COM_SACADO: TStringField
      FieldName = 'PRO_COM_SACADO'
      Size = 100
    end
    object fdqryPromissoriasPRO_VALOR_ABERTO: TCurrencyField
      FieldName = 'PRO_VALOR_ABERTO'
    end
    object fdqryPromissoriasPRO_EXTENSO_VLR_ABERTO: TMemoField
      FieldName = 'PRO_EXTENSO_VLR_ABERTO'
      BlobType = ftMemo
    end
  end
  object fdqryIMP_PROMISSORIAS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecebimento
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_empresa,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_cliente,'
      '    tb_recebimento.rec_dt_vencimento,'
      '    tb_recebimento.rec_dt_emissao,'
      '    tb_recebimento.rec_origem,'
      '    tb_recebimento.rec_id_origem,'
      '    tb_recebimento.rec_documento,'
      
        '    (coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_recebim' +
        'ento.rec_valor_desc_cartao, 0)- coalesce(tb_recebimento.rec_valo' +
        'r_desconto, 0) + coalesce(tb_recebimento.rec_valor_acrescimo, 0)' +
        ' ) as VALOR_DOCUMENTO,'
      
        '    (select coalesce(valor_aberto, 0) from sp_recebimento_aberto' +
        '(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date' +
        ')) as VALOR_ABERTO,'
      '    tb_recebimento.rec_vendedor,'
      '    tb_vendedor.vdr_fantasia_apelido'
      'from tb_recebimento'
      
        '   left outer join tb_vendedor on (tb_recebimento.rec_empresa = ' +
        'tb_vendedor.vdr_empresa) and (tb_recebimento.rec_vendedor = tb_v' +
        'endedor.vdr_id)'
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_id = :rec_id)'
      '   and '
      
        '      ((tb_recebimento.rec_status = '#39'AB'#39') or (tb_recebimento.rec' +
        '_status = '#39'PB'#39'))'
      '   )'
      'order by tb_recebimento.rec_id')
    Left = 912
    Top = 235
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REC_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMP_PROMISSORIASREC_ID: TIntegerField
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_PROMISSORIASREC_EMPRESA: TIntegerField
      FieldName = 'REC_EMPRESA'
      Origin = 'REC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_PROMISSORIASREC_STATUS: TStringField
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      Size = 2
    end
    object fdqryIMP_PROMISSORIASREC_CLIENTE: TIntegerField
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
    end
    object fdqryIMP_PROMISSORIASREC_DT_VENCIMENTO: TDateField
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object fdqryIMP_PROMISSORIASREC_DT_EMISSAO: TDateField
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
    end
    object fdqryIMP_PROMISSORIASREC_ORIGEM: TStringField
      FieldName = 'REC_ORIGEM'
      Origin = 'REC_ORIGEM'
      Required = True
      Size = 30
    end
    object fdqryIMP_PROMISSORIASREC_ID_ORIGEM: TIntegerField
      FieldName = 'REC_ID_ORIGEM'
      Origin = 'REC_ID_ORIGEM'
    end
    object fdqryIMP_PROMISSORIASREC_DOCUMENTO: TStringField
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqryIMP_PROMISSORIASVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryIMP_PROMISSORIASREC_VENDEDOR: TIntegerField
      FieldName = 'REC_VENDEDOR'
      Origin = 'REC_VENDEDOR'
    end
    object fdqryIMP_PROMISSORIASVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMP_PROMISSORIASVALOR_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_ABERTO'
      Origin = 'VALOR_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object frxImprimir_Promissoria: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 44406.663408194440000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      ''
      'begin'
      ''
      'end.')
    ShowProgress = False
    Left = 912
    Top = 390
    Datasets = <
      item
        DataSet = frxdbdtstPromissorias
        DataSetName = 'frxDBDatasetPromissorias'
      end>
    Variables = <
      item
        Name = ' Variav'#233'is Externas'
        Value = Null
      end
      item
        Name = 'vEmpresa'
        Value = Null
      end
      item
        Name = 'vDadosEmpresa'
        Value = Null
      end
      item
        Name = 'vRazaoSocial'
        Value = Null
      end
      item
        Name = 'vCNPJ'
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
    object RelPromissorias: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      Orientation = poLandscape
      PaperWidth = 210.000000000000000000
      PaperHeight = 148.500000000000000000
      PaperSize = 256
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      Duplex = dmSimplex
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 542.362204720000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstPromissorias
        DataSetName = 'frxDBDatasetPromissorias'
        RowCount = 0
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 3.039269999999998000
          Width = 451.653660470000000000
          Height = 26.456710000000000000
          DataField = 'PRO_EMPRESA'
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_EMPRESA"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmDadosEmpresa: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 29.544682410000000000
          Width = 451.653660470000000000
          Height = 45.354360000000000000
          DataField = 'PRO_EMPRESA_DADOS'
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_EMPRESA_DADOS"]')
          ParentFont = False
        end
        object frxDBDatasetPromissoriasREC_DT_VENCIMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 520.000000000000000000
          Top = 3.039269999999998000
          Width = 177.637910000000000000
          Height = 34.015770000000000000
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -27
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_DT_VENCIMENTO"]')
          ParentFont = False
        end
        object frxDBDatasetPromissoriasVALOR_DOCUMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 520.000000000000000000
          Top = 40.883294380000000000
          Width = 177.637910000000000000
          Height = 34.015748030000000000
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -27
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'R$[frxDBDatasetPromissorias."PRO_VALOR"]')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Top = 72.119512410000000000
          Width = 718.110700000000000000
          Height = 3.779530000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -27
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object frxDBDatasetPromissoriasREC_DOCUMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 79.102350000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Documento:')
          ParentFont = False
        end
        object frxDBDatasetPromissoriasREC_DOCUMENTO1: TfrxMemoView
          AllowVectorExport = True
          Left = 77.000000000000000000
          Top = 79.102350000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          DataField = 'PRO_DOCUMENTO'
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_DOCUMENTO"]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 293.157700000000000000
          Top = 78.779530000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Venda:')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 339.480520000000000000
          Top = 78.779530000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          DataField = 'PRO_NUMERO_VENDA'
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_NUMERO_VENDA"]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 561.000000000000000000
          Top = 79.102350000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Emiss'#227'o:')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 621.000000000000000000
          Top = 79.102350000000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          DataField = 'PRO_DT_EMISSAO'
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_DT_EMISSAO"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 57.000000000000000000
          Top = 130.102350000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'No dia')
          ParentFont = False
        end
        object frxDBDatasetPromissoriasPRO_DT_VENCIMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 102.000000000000000000
          Top = 130.102350000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_DT_VENCIMENTO"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 178.000000000000000000
          Top = 130.102350000000000000
          Width = 468.661720000001000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              'pagarei por esta '#250'nica via de NOTA PRONISS'#211'RIA emitida por compu' +
              'tador a')
          ParentFont = False
        end
        object vRazaoSocial: TfrxMemoView
          AllowVectorExport = True
          Left = 19.000000000000000000
          Top = 151.102350000000000000
          Width = 680.315075350000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_EMPRESA_RAZAO"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 19.000000000000000000
          Top = 189.102350000000000000
          Width = 680.315075350000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'ou a sua ordem, a quantia de')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 19.000000000000000000
          Top = 208.102350000000000000
          Width = 680.315075350000000000
          Height = 37.795275590000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_EXTENSO"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 245.102350000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Sacado:')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 264.102350000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Cnpj/Cpf:')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 283.102350000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Endere'#231'o:')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 321.102350000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Cidade:')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 340.102350000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Telefone:')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 515.000000000000000000
          Top = 339.834880000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Ven:')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 22.000000000000000000
          Top = 463.102350000000000000
          Width = 166.299320000000000000
          Height = 35.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '_____/_____/__________'
            'Data do Aceite')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 191.000000000000000000
          Top = 463.102350000000000000
          Width = 506.457020000000000000
          Height = 35.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            
              '________________________________________________________________' +
              '____'
            'Assinatura do Sacado')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 69.000000000000000000
          Top = 245.102350000000000000
          Width = 631.181510000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_SACADO"]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 69.000000000000000000
          Top = 264.102350000000000000
          Width = 158.740260000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_CNPJ_CPF_SACADO"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 69.000000000000000000
          Top = 283.102350000000000000
          Width = 439.929190000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_END_SACADO"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 515.000000000000000000
          Top = 283.102350000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Bairro:')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 560.000000000000000000
          Top = 283.102350000000000000
          Width = 139.842610000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_BAI_SACADO"]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 69.000000000000000000
          Top = 321.102350000000000000
          Width = 233.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_CID_SACADO"]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 307.000000000000000000
          Top = 321.102350000000000000
          Width = 26.456710000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'UF:')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 333.000000000000000000
          Top = 321.102350000000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_EST_SACADO"]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 373.000000000000000000
          Top = 321.102350000000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Cep:')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 407.000000000000000000
          Top = 321.102350000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_CEP_SACADO"]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 69.000000000000000000
          Top = 340.102350000000000000
          Width = 105.826771650000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_TEL_SACADO"]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 556.559370000000000000
          Top = 339.834880000000000000
          Width = 144.448670000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_VENDEDOR"]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 19.000000000000000000
          Top = 170.102350000000000000
          Width = 680.315075350000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'CNPJ: [frxDBDatasetPromissorias."PRO_EMPRESA_CNPJ"]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 186.346630000000000000
          Top = 339.834880000000000000
          Width = 45.354330710000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Cel:')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 232.346630000000000000
          Top = 339.834880000000000000
          Width = 98.267711650000000000
          Height = 18.897650000000000000
          DataField = 'PRO_CEL_SACADO'
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_CEL_SACADO"]')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 3.000000000000000000
          Top = 366.614410000000000000
          Width = 151.181200000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'LOCAL DE TRABALHO:')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 385.512060000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Empresa:')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 68.031540000000000000
          Top = 385.512060000000000000
          Width = 325.866110000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_TRAB_RAZAO"]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 411.968770000000000000
          Top = 385.512060000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Complemento:')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 506.220780000000000000
          Top = 385.512060000000000000
          Width = 201.141620000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_TRAB_COMPLEMENTO"]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 402.409710000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Endere'#231'o:')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 68.031540000000000000
          Top = 402.409710000000000000
          Width = 435.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_TRAB_ENDERECO"]')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Left = 434.645950000000000000
          Top = 402.409710000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'N'#250'mero:')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          AllowVectorExport = True
          Left = 498.897960000000000000
          Top = 402.409710000000000000
          Width = 170.905380000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_TRAB_NUMERO"]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 420.086890000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Bairro:')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          AllowVectorExport = True
          Left = 68.031540000000000000
          Top = 420.086890000000000000
          Width = 325.866110000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_TRAB_BAIRRO"]')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 438.425480000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Cidade:')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          AllowVectorExport = True
          Left = 68.031540000000000000
          Top = 438.425480000000000000
          Width = 325.866110000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_TRAB_CIDADE"]')
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          AllowVectorExport = True
          Left = 400.630180000000000000
          Top = 438.425480000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'UF:')
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          AllowVectorExport = True
          Left = 464.882190000000000000
          Top = 438.425480000000000000
          Width = 31.062770000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_TRAB_UF"]')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          AllowVectorExport = True
          Left = 506.457020000000000000
          Top = 438.425480000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'CEP:')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          AllowVectorExport = True
          Left = 570.709030000000000000
          Top = 438.425480000000000000
          Width = 110.432900000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_TRAB_CEP"]')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          AllowVectorExport = True
          Left = 434.645950000000000000
          Top = 420.086890000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Telefone:')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          AllowVectorExport = True
          Left = 498.897960000000000000
          Top = 420.086890000000000000
          Width = 170.905380000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_TRAB_TELEFONE"]')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          AllowVectorExport = True
          Left = 357.575140000000000000
          Top = 339.834880000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Cel 2:')
          ParentFont = False
        end
        object Memo54: TfrxMemoView
          AllowVectorExport = True
          Left = 403.102418350000000000
          Top = 339.834880000000000000
          Width = 105.826771650000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_FAX_SACADO"]')
          ParentFont = False
        end
        object Memo55: TfrxMemoView
          AllowVectorExport = True
          Left = 0.559060000000000000
          Top = 302.362400000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Compl:')
          ParentFont = False
        end
        object Memo56: TfrxMemoView
          AllowVectorExport = True
          Left = 69.000000000000000000
          Top = 302.362400000000000000
          Width = 438.425480000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_COM_SACADO"]')
          ParentFont = False
        end
      end
    end
  end
  object frxdbdtstPromissorias: TfrxDBDataset
    UserName = 'frxDBDatasetPromissorias'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PRO_EMPRESA=PRO_EMPRESA'
      'PRO_EMPRESA_DADOS=PRO_EMPRESA_DADOS'
      'PRO_EMPRESA_CNPJ=PRO_EMPRESA_CNPJ'
      'PRO_EMPRESA_RAZAO=PRO_EMPRESA_RAZAO'
      'PRO_ORDEM=PRO_ORDEM'
      'PRO_DOCUMENTO=PRO_DOCUMENTO'
      'PRO_NUMERO_VENDA=PRO_NUMERO_VENDA'
      'PRO_DT_EMISSAO=PRO_DT_EMISSAO'
      'PRO_DT_VENCIMENTO=PRO_DT_VENCIMENTO'
      'PRO_VALOR=PRO_VALOR'
      'PRO_EXTENSO=PRO_EXTENSO'
      'PRO_SACADO=PRO_SACADO'
      'PRO_CNPJ_CPF_SACADO=PRO_CNPJ_CPF_SACADO'
      'PRO_END_SACADO=PRO_END_SACADO'
      'PRO_BAI_SACADO=PRO_BAI_SACADO'
      'PRO_CID_SACADO=PRO_CID_SACADO'
      'PRO_EST_SACADO=PRO_EST_SACADO'
      'PRO_CEP_SACADO=PRO_CEP_SACADO'
      'PRO_TEL_SACADO=PRO_TEL_SACADO'
      'PRO_VENDEDOR=PRO_VENDEDOR'
      'PRO_CEL_SACADO=PRO_CEL_SACADO'
      'PRO_TRAB_RAZAO=PRO_TRAB_RAZAO'
      'PRO_TRAB_COMPLEMENTO=PRO_TRAB_COMPLEMENTO'
      'PRO_TRAB_ENDERECO=PRO_TRAB_ENDERECO'
      'PRO_TRAB_NUMERO=PRO_TRAB_NUMERO'
      'PRO_TRAB_BAIRRO=PRO_TRAB_BAIRRO'
      'PRO_TRAB_CIDADE=PRO_TRAB_CIDADE'
      'PRO_TRAB_UF=PRO_TRAB_UF'
      'PRO_TRAB_CEP=PRO_TRAB_CEP'
      'PRO_TRAB_TELEFONE=PRO_TRAB_TELEFONE'
      'PRO_FAX_SACADO=PRO_FAX_SACADO'
      'PRO_COM_SACADO=PRO_COM_SACADO'
      'PRO_VALOR_ABERTO=PRO_VALOR_ABERTO'
      'PRO_EXTENSO_VLR_ABERTO=PRO_EXTENSO_VLR_ABERTO')
    DataSet = fdmPromissorias
    BCDToCurrency = False
    DataSetOptions = []
    Left = 912
    Top = 339
  end
  object dsDESCARTAR_VALOR: TDataSource
    DataSet = fdqryDESCARTAR_VALOR
    Left = 256
    Top = 286
  end
  object fdqryDESCARTAR_VALOR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecebimento
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_status,'
      
        '    ( coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_recebi' +
        'mento.rec_valor_desc_cartao, 0) - coalesce(tb_recebimento.rec_va' +
        'lor_desconto, 0) + coalesce(tb_recebimento.rec_valor_acrescimo, ' +
        '0) + coalesce(tb_recebimento.rec_valor_juros, 0) ) as VALOR_DOCU' +
        'MENTO,'
      
        '    (select coalesce(valor_aberto, 0) from sp_recebimento_aberto' +
        '(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date' +
        ')) as VALOR_ABERTO,'
      
        '    (select coalesce(valor_juros, 0) from sp_rec_juros_aberto(tb' +
        '_recebimento.rec_empresa, tb_recebimento.rec_id, current_date)) ' +
        'as JUROS_ABERTO,   '
      
        '    (coalesce(tb_recebimento.rec_valor_juros, 0) + (select coale' +
        'sce(valor_juros, 0) from sp_rec_juros_aberto(tb_recebimento.rec_' +
        'empresa, tb_recebimento.rec_id, current_date))) as JUROS_TOTAL,'
      '    tb_recebimento.rec_valor_desconto,'
      '    tb_recebimento.rec_valor_acrescimo,'
      
        '    coalesce(tb_recebimento.rec_valor_juros, 0) as rec_valor_jur' +
        'os,'
      
        '    coalesce(tb_recebimento.rec_valor_multa, 0) as rec_valor_mul' +
        'ta,'
      '    tb_recebimento.rec_aberto,'
      '    tb_recebimento.rec_cobrar_juros'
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
      '      (tb_recebimento.rec_id = :rec_id)'
      '   )'
      '')
    Left = 254
    Top = 235
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REC_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryDESCARTAR_VALORREC_ID: TIntegerField
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryDESCARTAR_VALORREC_STATUS: TStringField
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      Size = 2
    end
    object fdqryDESCARTAR_VALORVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryDESCARTAR_VALORVALOR_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_ABERTO'
      Origin = 'VALOR_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryDESCARTAR_VALORJUROS_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'JUROS_ABERTO'
      Origin = 'JUROS_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryDESCARTAR_VALORJUROS_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'JUROS_TOTAL'
      Origin = 'JUROS_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryDESCARTAR_VALORREC_VALOR_DESCONTO: TBCDField
      FieldName = 'REC_VALOR_DESCONTO'
      Origin = 'REC_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryDESCARTAR_VALORREC_VALOR_ACRESCIMO: TBCDField
      FieldName = 'REC_VALOR_ACRESCIMO'
      Origin = 'REC_VALOR_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqryDESCARTAR_VALORREC_VALOR_JUROS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'REC_VALOR_JUROS'
      Origin = 'REC_VALOR_JUROS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryDESCARTAR_VALORREC_VALOR_MULTA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'REC_VALOR_MULTA'
      Origin = 'REC_VALOR_MULTA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryDESCARTAR_VALORREC_ABERTO: TStringField
      FieldName = 'REC_ABERTO'
      Origin = 'REC_ABERTO'
      Size = 1
    end
    object fdqryDESCARTAR_VALORREC_COBRAR_JUROS: TStringField
      FieldName = 'REC_COBRAR_JUROS'
      Origin = 'REC_COBRAR_JUROS'
      Size = 1
    end
  end
  object fdmtbBOLETO_AVULSO: TFDMemTable
    IndexFieldNames = 'REC_SEQ'
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 62
    Top = 389
    object fdqryBOLETO_AVULSOREC_SEQ: TIntegerField
      DisplayLabel = 'Parcela'
      FieldName = 'REC_SEQ'
    end
    object fdqryBOLETO_AVULSOREC_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Vecimento'
      FieldName = 'REC_DT_VENCIMENTO'
    end
    object fdqryBOLETO_AVULSOREC_VALOR: TCurrencyField
      DisplayLabel = 'Valor'
      FieldName = 'REC_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryBOLETO_AVULSOREC_DIAS: TIntegerField
      DisplayLabel = 'Dias'
      FieldName = 'REC_DIAS'
    end
    object fdqryBOLETO_AVULSOREC_DOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'REC_DOCUMENTO'
    end
    object fdqryBOLETO_AVULSOREC_CLIENTE: TIntegerField
      FieldName = 'REC_CLIENTE'
    end
    object fdqryBOLETO_AVULSOREC_VENDEDOR: TIntegerField
      FieldName = 'REC_VENDEDOR'
    end
    object fdqryBOLETO_AVULSOREC_REPRESENTADA: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'REC_REPRESENTADA'
    end
  end
  object dsBOLETO_AVULSO: TDataSource
    DataSet = fdmtbBOLETO_AVULSO
    Left = 62
    Top = 437
  end
  object fdqryLISTA_BOLETO_AVULSO: TFDQuery
    OnCalcFields = fdqryLISTA_RECEBIMENTOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecebimento
    SQL.Strings = (
      'select *'
      'from tb_recebimento'
      'where'
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and'
      '      (tb_recebimento.rec_origem = :rec_origem)'
      '   and'
      '      (tb_recebimento.rec_id_origem = :rec_id_origem)'
      'order by tb_recebimento.rec_id')
    Left = 256
    Top = 339
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'REC_ORIGEM'
        DataType = ftString
        ParamType = ptInput
        Size = 30
      end
      item
        Name = 'REC_ID_ORIGEM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_BOLETO_AVULSOREC_ID: TIntegerField
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BOLETO_AVULSOREC_EMPRESA: TIntegerField
      FieldName = 'REC_EMPRESA'
      Origin = 'REC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BOLETO_AVULSOREC_TIPO: TStringField
      FieldName = 'REC_TIPO'
      Origin = 'REC_TIPO'
      Size = 2
    end
    object fdqryLISTA_BOLETO_AVULSOREC_STATUS: TStringField
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      Size = 2
    end
    object fdqryLISTA_BOLETO_AVULSOREC_CLIENTE: TIntegerField
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
    end
    object fdqryLISTA_BOLETO_AVULSOREC_DT_EMISSAO: TDateField
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
    end
    object fdqryLISTA_BOLETO_AVULSOREC_DT_VENCIMENTO: TDateField
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object fdqryLISTA_BOLETO_AVULSOREC_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'REC_DT_LANCAMENTO'
      Origin = 'REC_DT_LANCAMENTO'
    end
    object fdqryLISTA_BOLETO_AVULSOREC_DOCUMENTO: TStringField
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqryLISTA_BOLETO_AVULSOREC_VALOR: TBCDField
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETO_AVULSOREC_VALOR_DESCONTO: TBCDField
      FieldName = 'REC_VALOR_DESCONTO'
      Origin = 'REC_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETO_AVULSOREC_VALOR_ACRESCIMO: TBCDField
      FieldName = 'REC_VALOR_ACRESCIMO'
      Origin = 'REC_VALOR_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETO_AVULSOREC_USUARIO: TIntegerField
      FieldName = 'REC_USUARIO'
      Origin = 'REC_USUARIO'
    end
    object fdqryLISTA_BOLETO_AVULSOREC_ABERTO: TStringField
      FieldName = 'REC_ABERTO'
      Origin = 'REC_ABERTO'
      Size = 1
    end
    object fdqryLISTA_BOLETO_AVULSOREC_SELECIONADO: TStringField
      FieldName = 'REC_SELECIONADO'
      Origin = 'REC_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_BOLETO_AVULSOREC_OBSERVACAO: TBlobField
      FieldName = 'REC_OBSERVACAO'
      Origin = 'REC_OBSERVACAO'
    end
    object fdqryLISTA_BOLETO_AVULSOREC_ORIGEM: TStringField
      FieldName = 'REC_ORIGEM'
      Origin = 'REC_ORIGEM'
      Required = True
      Size = 30
    end
    object fdqryLISTA_BOLETO_AVULSOREC_ID_ORIGEM: TIntegerField
      FieldName = 'REC_ID_ORIGEM'
      Origin = 'REC_ID_ORIGEM'
    end
    object fdqryLISTA_BOLETO_AVULSOREC_SERIE: TStringField
      FieldName = 'REC_SERIE'
      Origin = 'REC_SERIE'
      Size = 1
    end
    object fdqryLISTA_BOLETO_AVULSOREC_VALOR_DESC_CARTAO: TBCDField
      FieldName = 'REC_VALOR_DESC_CARTAO'
      Origin = 'REC_VALOR_DESC_CARTAO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETO_AVULSOREC_PAGO_CARTAO: TStringField
      FieldName = 'REC_PAGO_CARTAO'
      Origin = 'REC_PAGO_CARTAO'
      Size = 1
    end
    object fdqryLISTA_BOLETO_AVULSOREC_SISTEMA: TStringField
      FieldName = 'REC_SISTEMA'
      Origin = 'REC_SISTEMA'
      Size = 10
    end
    object fdqryLISTA_BOLETO_AVULSOREC_BOLETO: TStringField
      FieldName = 'REC_BOLETO'
      Origin = 'REC_BOLETO'
      Size = 1
    end
    object fdqryLISTA_BOLETO_AVULSOREC_VENDA: TIntegerField
      FieldName = 'REC_VENDA'
      Origin = 'REC_VENDA'
    end
    object fdqryLISTA_BOLETO_AVULSOREC_PLANO_CONTAS: TIntegerField
      FieldName = 'REC_PLANO_CONTAS'
      Origin = 'REC_PLANO_CONTAS'
    end
    object fdqryLISTA_BOLETO_AVULSOREC_CAIXA: TIntegerField
      FieldName = 'REC_CAIXA'
      Origin = 'REC_CAIXA'
    end
    object fdqryLISTA_BOLETO_AVULSOREC_NOSSO_NUMERO: TIntegerField
      FieldName = 'REC_NOSSO_NUMERO'
      Origin = 'REC_NOSSO_NUMERO'
    end
    object fdqryLISTA_BOLETO_AVULSOREC_VALOR_JUROS: TBCDField
      FieldName = 'REC_VALOR_JUROS'
      Origin = 'REC_VALOR_JUROS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETO_AVULSOREC_DIAS_ATRASO: TIntegerField
      FieldName = 'REC_DIAS_ATRASO'
      Origin = 'REC_DIAS_ATRASO'
    end
    object fdqryLISTA_BOLETO_AVULSOREC_COBRAR_JUROS: TStringField
      FieldName = 'REC_COBRAR_JUROS'
      Origin = 'REC_COBRAR_JUROS'
      Size = 1
    end
    object fdqryLISTA_BOLETO_AVULSOREC_JUROS: TBCDField
      FieldName = 'REC_JUROS'
      Origin = 'REC_JUROS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETO_AVULSOREC_MULTA: TBCDField
      FieldName = 'REC_MULTA'
      Origin = 'REC_MULTA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETO_AVULSOREC_VALOR_MULTA: TBCDField
      FieldName = 'REC_VALOR_MULTA'
      Origin = 'REC_VALOR_MULTA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETO_AVULSOREC_PERC_COMISSAO: TBCDField
      FieldName = 'REC_PERC_COMISSAO'
      Origin = 'REC_PERC_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETO_AVULSOREC_VALOR_COMISSAO: TBCDField
      FieldName = 'REC_VALOR_COMISSAO'
      Origin = 'REC_VALOR_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETO_AVULSOREC_VENDEDOR: TIntegerField
      FieldName = 'REC_VENDEDOR'
      Origin = 'REC_VENDEDOR'
    end
    object fdqryLISTA_BOLETO_AVULSOREC_VENC_ORIGINAL: TDateField
      FieldName = 'REC_VENC_ORIGINAL'
      Origin = 'REC_VENC_ORIGINAL'
    end
    object fdqryLISTA_BOLETO_AVULSOREC_BOLETO_ANTECIPADO: TStringField
      FieldName = 'REC_BOLETO_ANTECIPADO'
      Origin = 'REC_BOLETO_ANTECIPADO'
      Size = 1
    end
    object fdqryLISTA_BOLETO_AVULSOREC_CONTA_DEBITO: TIntegerField
      FieldName = 'REC_CONTA_DEBITO'
      Origin = 'REC_CONTA_DEBITO'
    end
    object fdqryLISTA_BOLETO_AVULSOREC_CONTA_CREDITO: TIntegerField
      FieldName = 'REC_CONTA_CREDITO'
      Origin = 'REC_CONTA_CREDITO'
    end
    object fdqryLISTA_BOLETO_AVULSOREC_FORMA_PAGTO: TIntegerField
      FieldName = 'REC_FORMA_PAGTO'
      Origin = 'REC_FORMA_PAGTO'
    end
    object fdqryLISTA_BOLETO_AVULSOREC_DIAS_CARENCIA: TIntegerField
      FieldName = 'REC_DIAS_CARENCIA'
      Origin = 'REC_DIAS_CARENCIA'
    end
    object fdqryLISTA_BOLETO_AVULSOREC_NOTA_FISCAL: TIntegerField
      FieldName = 'REC_NOTA_FISCAL'
      Origin = 'REC_NOTA_FISCAL'
    end
    object fdqryLISTA_BOLETO_AVULSOREC_ESPECIE_MOEDA: TStringField
      FieldName = 'REC_ESPECIE_MOEDA'
      Origin = 'REC_ESPECIE_MOEDA'
      Size = 2
    end
    object fdqryLISTA_BOLETO_AVULSOREC_PERC_COMISSAO_SUP: TBCDField
      FieldName = 'REC_PERC_COMISSAO_SUP'
      Origin = 'REC_PERC_COMISSAO_SUP'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETO_AVULSOREC_VALOR_COMISSAO_SUP: TBCDField
      FieldName = 'REC_VALOR_COMISSAO_SUP'
      Origin = 'REC_VALOR_COMISSAO_SUP'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETO_AVULSOREC_SUPERVISOR: TIntegerField
      FieldName = 'REC_SUPERVISOR'
      Origin = 'REC_SUPERVISOR'
    end
    object fdqryLISTA_BOLETO_AVULSOREC_TECNICO: TIntegerField
      FieldName = 'REC_TECNICO'
      Origin = 'REC_TECNICO'
    end
    object fdqryLISTA_BOLETO_AVULSOREC_VALOR_EDITADO: TBCDField
      FieldName = 'REC_VALOR_EDITADO'
      Origin = 'REC_VALOR_EDITADO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETO_AVULSOREC_EDITADO: TStringField
      FieldName = 'REC_EDITADO'
      Origin = 'REC_EDITADO'
      Size = 1
    end
    object fdqryLISTA_BOLETO_AVULSOREC_VALOR_BASE: TBCDField
      FieldName = 'REC_VALOR_BASE'
      Origin = 'REC_VALOR_BASE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETO_AVULSOREC_REPRESENTADA: TIntegerField
      FieldName = 'REC_REPRESENTADA'
      Origin = 'REC_REPRESENTADA'
    end
  end
  object dsLISTA_BOLETO_AVULSO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_BOLETO_AVULSO
    Left = 256
    Top = 389
  end
  object fdqryRECEBIMENTO_CONFIG: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select *'
      'from tb_recebimento_config'
      'where '
      '   ('
      '      (tb_recebimento_config.rco_empresa = :rco_empresa)'
      '   )')
    Left = 256
    Top = 437
    ParamData = <
      item
        Name = 'RCO_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryRECEBIMENTO_CONFIGRCO_EMPRESA: TIntegerField
      FieldName = 'RCO_EMPRESA'
      Origin = 'RCO_EMPRESA'
    end
    object fdqryRECEBIMENTO_CONFIGRCO_CAMINHO_REIMPRESSAO: TStringField
      FieldName = 'RCO_CAMINHO_REIMPRESSAO'
      Origin = 'RCO_CAMINHO_REIMPRESSAO'
      Size = 255
    end
  end
  object dsRECEBIMENTO_CONFIG: TDataSource
    AutoEdit = False
    DataSet = fdqryRECEBIMENTO_CONFIG
    Left = 256
    Top = 487
  end
  object frxReimpressao: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintMode = pmSplit
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42425.726429004600000000
    ReportOptions.LastChange = 44706.571537268500000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 912
    Top = 446
    Datasets = <
      item
        DataSet = frxdbdtstPromissorias
        DataSetName = 'frxDBDatasetPromissorias'
      end>
    Variables = <
      item
        Name = ' Variaveis Externas'
        Value = Null
      end
      item
        Name = 'vNomeEmpresa'
        Value = Null
      end
      item
        Name = 'vImpDebito'
        Value = Null
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object ReimpressaoTicketRecebimento: TfrxReportPage
      PaperWidth = 72.000000000000000000
      PaperHeight = 10000.000000000000000000
      PaperSize = 256
      LeftMargin = 2.000000000000000000
      RightMargin = 2.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 10.000000000000000000
      Bin = 257
      BinOtherPages = 257
      Frame.Typ = []
      EndlessHeight = True
      MirrorMode = []
      ResetPageNumbers = True
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 364.378543960000000000
        Top = 18.897650000000000000
        Width = 257.008040000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstPromissorias
        DataSetName = 'frxDBDatasetPromissorias'
        RowCount = 0
        StartNewPage = True
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Top = 223.102350000000000000
          Width = 145.511730470000000000
          Height = 17.480210000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'COM VENCIMENTO NO DIA')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Top = 196.000000000000000000
          Width = 258.897637800000000000
          Height = 28.818800000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '          RECONHECO A DIVIDA REPRESENTADA '
            'PELA VENDA DE NUMERO')
          ParentFont = False
          Formats = <
            item
            end
            item
            end
            item
            end>
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Top = 0.154981580000001200
          Width = 258.897637795276000000
          Height = 170.078740160000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 1.359681580000000000
          Width = 258.897637800000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Top = 20.464944740000000000
          Width = 258.897637800000000000
          Height = 16.170751580000000000
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'NUMERO: [frxDBDatasetPromissorias."PRO_NUMERO_VENDA"]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Top = 37.254418420000000000
          Width = 258.897637800000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'DATA: [frxDBDatasetPromissorias."PRO_DT_EMISSAO"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Top = 51.991260530000010000
          Width = 258.897637795276000000
          Height = 26.456710000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'PROMISS'#211'RIA')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Top = 78.412313160000000000
          Width = 258.897637800000000000
          Height = 15.118120000000000000
          DataSet = DMOrcamento.frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'CLIENTE: [frxDBDatasetPromissorias."PRO_SACADO"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Top = 93.616313680000000000
          Width = 258.897637800000000000
          Height = 15.118120000000000000
          DataSet = DMOrcamento.frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Uppercase(<frxDBDatasetPromissorias."PRO_END_SACADO">)]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Top = 108.405787370000000000
          Width = 258.897637800000000000
          Height = 15.118120000000000000
          DataSet = DMOrcamento.frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[Uppercase(<frxDBDatasetPromissorias."PRO_BAI_SACADO">]) - [<frx' +
              'DBDatasetPromissorias."PRO_CID_SACADO">]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Top = 123.247892630000000000
          Width = 258.897637800000000000
          Height = 15.118120000000000000
          DataSet = DMOrcamento.frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetPromissorias."PRO_EST_SACADO"] - [frxDBDatasetPromi' +
              'ssorias."PRO_CEP_SACADO"] - TEL: [frxDBDatasetPromissorias."PRO_' +
              'TEL_SACADO"] [frxDBDatasetPromissorias."PRO_CEL_SACADO"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end
            item
            end
            item
            end>
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Top = 138.464944740000000000
          Width = 258.897637800000000000
          Height = 15.118120000000000000
          DataSet = DMOrcamento.frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'CNPJ/CPF: [frxDBDatasetPromissorias."PRO_CNPJ_CPF_SACADO"]')
          ParentFont = False
        end
        object frxDBDatasetParcelasREC_DOCUMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 137.952677800000000000
          Top = 205.997086840000000000
          Width = 120.944960000000000000
          Height = 18.897650000000000000
          DataSet = DMOrcamento.frxdbdtstParcelas
          DataSetName = 'frxDBDatasetParcelas'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_DOCUMENTO"]')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Top = 281.102350000000000000
          Width = 258.897637800000000000
          Height = 79.519285260000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'ASS.: _____________________________________ '
            ''
            ''
            ''
            ''
            '.')
          ParentFont = False
        end
        object frxDBDatasetParcelasREC_DT_VENCIMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 141.732207800000000000
          Top = 221.576034210000000000
          Width = 117.165430000000000000
          Height = 18.897650000000000000
          DataSet = DMOrcamento.frxdbdtstParcelas
          DataSetName = 'frxDBDatasetParcelas'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_DT_VENCIMENTO"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Top = 237.260244740000000000
          Width = 126.614080470000000000
          Height = 17.480210000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'NO VALOR A PRAZO DE')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 125.890095210000000000
          Top = 235.733928950000000000
          Width = 128.504020000000000000
          Height = 18.897650000000000000
          DataSet = DMOrcamento.frxdbdtstParcelas
          DataSetName = 'frxDBDatasetParcelas'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'R$ [frxDBDatasetPromissorias."PRO_VALOR_ABERTO"]')
          ParentFont = False
        end
      end
    end
  end
  object frxRel_Cx_Analitico_Novo: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 44937.465942858800000000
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
      ''
      'procedure Header1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if (<vResumo> = 1) then'
      '    ReportSummary1.Visible := False'
      '  else'
      '    ReportSummary1.Visible := True;                 '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 1120
    Top = 133
    Datasets = <
      item
        DataSet = frxdbdtstRel_Cx_Analitico
        DataSetName = 'frxDBDatasetCxAnalitico'
      end
      item
        DataSet = frxdbdtstRel_Cx_Analitico_Forma_Pgto
        DataSetName = 'frxDBDatasetCxAnaliticoFormaPgto'
      end
      item
        DataSet = frxdbRel_Cx_Analitico_Fg_Novo
        DataSetName = 'frxDBDatasetCxAnaliticoFormaPgtoNovo'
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
        Name = 'vResumo'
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
    object RelatorioFechamentoCxAnaliticoNovo: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 192.756030000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRel_Cx_Analitico
        DataSetName = 'frxDBDatasetCxAnalitico'
        RowCount = 0
        object Memo29: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 0.779530000000000000
          Top = 1.661410000000000000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetCxAnalitico."RIT_DT_ACAO"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 273.590600000000000000
          Top = 1.661410000000000000
          Width = 242.645669290000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetCxAnalitico."REC_CLIENTE">] - [<frxDBDatasetCxAnal' +
              'itico."CLI_RSOCIAL_NOME">]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 674.630180000000000000
          Top = 1.661410000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[<frxDBDatasetCxAnalitico."REC_SISTEMA"> + <frxDBDatasetCxAnalit' +
              'ico."REC_GERENCIAL">]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 157.590600000000000000
          Top = 1.661410000000000000
          Width = 113.385900000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetCxAnalitico."EST_SIGLA">] - [<frxDBDatasetCxAnalit' +
              'ico."CID_NOME">]')
          ParentFont = False
        end
        object frxDBDatasetRESUMO_VENDASVDR_RSOCIAL_NOME: TfrxMemoView
          AllowVectorExport = True
          Left = 72.472480000000000000
          Top = 2.440940000000000000
          Width = 83.149660000000000000
          Height = 15.118120000000000000
          DataField = 'VDR_FANTASIA_APELIDO'
          DataSet = frxdbdtstRel_Cx_Analitico
          DataSetName = 'frxDBDatasetCxAnalitico'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetCxAnalitico."VDR_FANTASIA_APELIDO"]')
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 596.071120000000000000
          Top = 1.661410000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DataField = 'REC_SISTEMA'
          DataSet = frxdbdtstRel_Cx_Analitico
          DataSetName = 'frxDBDatasetCxAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGreen
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetCxAnalitico."REC_SISTEMA"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 517.921460000000000000
          Top = 1.661410000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DataField = 'REC_GERENCIAL'
          DataSet = frxdbdtstRel_Cx_Analitico
          DataSetName = 'frxDBDatasetCxAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetCxAnalitico."REC_GERENCIAL"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 19.897650000000000000
        Top = 472.441250000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 1.000000000000000000
          Height = 22.677180000000000000
          AutoWidth = True
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 680.315400000000000000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
        end
      end
      object Header1: TfrxHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 105.826840000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'Header1OnBeforePrint'
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 2.779530000000000000
          Width = 374.173470000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 37.015770000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 67.031540000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 155.740260000000000000
          Top = 67.031583940000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 68.811070000000000000
          Top = 67.031583940000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 196.535560000000000000
          Top = 67.031540000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 0.779530000000000000
          Top = 86.606370000000000000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt Recebido')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 273.590600000000000000
          Top = 86.606370000000000000
          Width = 242.645669290000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Cliente')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 674.630180000000000000
          Top = 86.606370000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Recebido')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 157.590600000000000000
          Top = 86.606370000000000000
          Width = 113.385900000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Estado / Cidade')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 72.472480000000000000
          Top = 86.606370000000000000
          Width = 83.149660000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Vendedor')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 596.071120000000000000
          Top = 86.929190000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Sistema')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 517.921460000000000000
          Top = 86.929190000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Gerencial')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Top = 85.149660000000000000
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 147.401670000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetCxAnalitico."RIT_ESPECIE_MOEDA"'
        object frxDBDatasetCxAnaliticoRIT_ESPECIE_MOEDA: TfrxMemoView
          AllowVectorExport = True
          Left = 86.047310000000000000
          Top = 2.000000000000000000
          Width = 113.385900000000000000
          Height = 18.897650000000000000
          DataField = 'RIT_ESPECIE_MOEDA'
          DataSet = frxdbdtstRel_Cx_Analitico
          DataSetName = 'frxDBDatasetCxAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetCxAnalitico."RIT_ESPECIE_MOEDA"]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 0.779530000000000000
          Top = 2.000000000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Forma Pgto:')
          ParentFont = False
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
        Top = 234.330860000000000000
        Width = 755.906000000000000000
        object Memo30: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object frxDBDatasetCxAnaliticoRIT_VALOR: TfrxMemoView
          AllowVectorExport = True
          Left = 674.630180000000000000
          Top = 3.779530000000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRel_Cx_Analitico
          DataSetName = 'frxDBDatasetCxAnalitico'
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
            
              '[SUM(<frxDBDatasetCxAnalitico."REC_SISTEMA"> + <frxDBDatasetCxAn' +
              'alitico."REC_GERENCIAL">,MasterData1)]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 396.440940000000000000
          Top = 3.779530000000000000
          Width = 113.385900000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total da Forma Pgto:')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 596.071120000000000000
          Top = 3.779530000000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRel_Cx_Analitico
          DataSetName = 'frxDBDatasetCxAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGreen
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetCxAnalitico."REC_SISTEMA">,MasterData1)]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 513.921460000000000000
          Top = 3.779530000000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRel_Cx_Analitico
          DataSetName = 'frxDBDatasetCxAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetCxAnalitico."REC_GERENCIAL">,MasterData1)]')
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
        Height = 131.677180000000000000
        Top = 317.480520000000000000
        Width = 755.906000000000000000
        object frxDBDatasetCxAnaliticoRIT_VALOR1: TfrxMemoView
          AllowVectorExport = True
          Left = 674.630180000000000000
          Top = 1.779530000000000000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRel_Cx_Analitico
          DataSetName = 'frxDBDatasetCxAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetCxAnalitico."REC_SISTEMA">+<frxDBDatasetCxAnal' +
              'itico."REC_GERENCIAL">,MasterData1)]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 396.440940000000000000
          Top = 1.779530000000000000
          Width = 113.385900000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total do Per'#237'odo:')
          ParentFont = False
        end
        object Subreport1: TfrxSubreport
          Align = baWidth
          AllowVectorExport = True
          Top = 19.519480000000000000
          Width = 755.906000000000000000
          Height = 106.897650000000000000
          Page = frxRel_Cx_Analitico_Novo.Page2
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 596.071120000000000000
          Top = 1.779530000000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRel_Cx_Analitico
          DataSetName = 'frxDBDatasetCxAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGreen
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetCxAnalitico."REC_SISTEMA">,MasterData1)]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 513.921460000000000000
          Top = 1.779530000000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRel_Cx_Analitico
          DataSetName = 'frxDBDatasetCxAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetCxAnalitico."REC_GERENCIAL">,MasterData1)]')
          ParentFont = False
        end
      end
    end
    object Page2: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object MasterData2: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 19.661410000000000000
        Top = 64.252010000000000000
        Width = 755.906000000000000000
        DataSet = frxdbRel_Cx_Analitico_Fg_Novo
        DataSetName = 'frxDBDatasetCxAnaliticoFormaPgtoNovo'
        RowCount = 0
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Width = 438.425196850000000000
          Height = 19.661410000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 319.039580000000000000
          Top = 0.763760000000000000
          Width = 119.055118110000000000
          Height = 17.007874020000000000
          DataSet = frxdbRel_Cx_Analitico_Fg_Novo
          DataSetName = 'frxDBDatasetCxAnaliticoFormaPgtoNovo'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGreen
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetCxAnaliticoFormaPgtoNovo."REC_SISTEMA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDatasetCxAnaliticoFormaPgtoRIT_VALOR: TfrxMemoView
          AllowVectorExport = True
          Left = 199.905455670000000000
          Top = 0.763760000000000000
          Width = 119.055118110000000000
          Height = 17.007874020000000000
          DataSet = frxdbdtstRel_Cx_Analitico_Forma_Pgto
          DataSetName = 'frxDBDatasetCxAnaliticoFormaPgto'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft]
          HAlign = haRight
          Memo.UTF8W = (
            '[<frxDBDatasetCxAnaliticoFormaPgtoNovo."REC_GERENCIAL">]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDatasetCxAnaliticoFormaPgtoRIT_ESPECIE_MOEDA: TfrxMemoView
          AllowVectorExport = True
          Top = 0.763760000000000000
          Width = 200.314960630000000000
          Height = 17.007874020000000000
          DataField = 'RIT_ESPECIE_MOEDA'
          DataSet = frxdbRel_Cx_Analitico_Fg_Novo
          DataSetName = 'frxDBDatasetCxAnaliticoFormaPgtoNovo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft]
          Memo.UTF8W = (
            '[frxDBDatasetCxAnaliticoFormaPgtoNovo."RIT_ESPECIE_MOEDA"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object Header2: TfrxHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Top = 3.000000000000000000
          Width = 438.425196850000000000
          Height = 19.661410000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Top = 1.779530000000000000
          Width = 201.063080000000000000
          Height = 18.897650000000000000
          DataSet = frxdbRel_Cx_Analitico_Fg_Novo
          DataSetName = 'frxDBDatasetCxAnaliticoFormaPgtoNovo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft]
          Memo.UTF8W = (
            'Resumo de Recebimento:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 199.905455670000000000
          Top = 1.779530000000000000
          Width = 119.055118110000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstRel_Cx_Analitico_Forma_Pgto
          DataSetName = 'frxDBDatasetCxAnaliticoFormaPgto'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft]
          HAlign = haRight
          Memo.UTF8W = (
            'Gerencial')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 319.039580000000000000
          Top = 1.779530000000000000
          Width = 119.055118110000000000
          Height = 18.897650000000000000
          DataSet = frxdbRel_Cx_Analitico_Fg_Novo
          DataSetName = 'frxDBDatasetCxAnaliticoFormaPgtoNovo'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGreen
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft]
          HAlign = haRight
          Memo.UTF8W = (
            'Sistema')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object Footer1: TfrxFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 105.826840000000000000
        Width = 755.906000000000000000
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Width = 438.425196850000000000
          Height = 19.661410000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 319.039580000000000000
          Width = 119.055118110000000000
          Height = 17.007874020000000000
          DataSet = frxdbRel_Cx_Analitico_Fg_Novo
          DataSetName = 'frxDBDatasetCxAnaliticoFormaPgtoNovo'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGreen
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft]
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetCxAnaliticoFormaPgtoNovo."REC_SISTEMA">,Master' +
              'Data2)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 199.905455670000000000
          Width = 119.055118110000000000
          Height = 17.007874020000000000
          DataSet = frxdbdtstRel_Cx_Analitico_Forma_Pgto
          DataSetName = 'frxDBDatasetCxAnaliticoFormaPgto'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft]
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetCxAnaliticoFormaPgtoNovo."REC_GERENCIAL">,Mast' +
              'erData2)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Width = 200.314960630000000000
          Height = 17.007874020000000000
          DataSet = frxdbRel_Cx_Analitico_Fg_Novo
          DataSetName = 'frxDBDatasetCxAnaliticoFormaPgtoNovo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
        end
      end
    end
  end
  object frxRel_Cx_Sintetico_Novo: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 44946.571700104200000000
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
      ''
      'begin'
      ''
      'end.')
    Left = 1120
    Top = 183
    Datasets = <
      item
        DataSet = frxdbdtstRel_Cx_Sintetico
        DataSetName = 'frxDBDatasetCxSintetico'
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
    object RelatorioFechamentoCxSinteticoNovo: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 26.456710000000000000
        Top = 207.874150000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRel_Cx_Sintetico
        DataSetName = 'frxDBDatasetCxSintetico'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object frxDBDatasetCxSinteticoVALOR1: TfrxMemoView
          AllowVectorExport = True
          Left = 169.944960000000000000
          Top = 4.118120000000004000
          Width = 151.181200000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstRel_Cx_Sintetico
          DataSetName = 'frxDBDatasetCxSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetCxSintetico."REC_GERENCIAL"]')
          ParentFont = False
        end
        object frxDBDatasetCxSinteticoRIT_ESPECIE_MOEDA1: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 4.118120000000004000
          Width = 162.519790000000000000
          Height = 18.897650000000000000
          DataField = 'RIT_ESPECIE_MOEDA'
          DataSet = frxdbdtstRel_Cx_Sintetico
          DataSetName = 'frxDBDatasetCxSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetCxSintetico."RIT_ESPECIE_MOEDA"]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 325.039580000000000000
          Top = 4.118120000000004000
          Width = 151.181200000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstRel_Cx_Sintetico
          DataSetName = 'frxDBDatasetCxSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetCxSintetico."REC_SISTEMA"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 478.779840000000000000
          Top = 4.118120000000004000
          Width = 151.181200000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstRel_Cx_Sintetico
          DataSetName = 'frxDBDatasetCxSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[<frxDBDatasetCxSintetico."REC_GERENCIAL"> + <frxDBDatasetCxSint' +
              'etico."REC_SISTEMA">]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 26.456710000000000000
        Top = 389.291590000000000000
        Width = 755.906000000000000000
        object Memo3: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Width = 755.906000000000000000
          Frame.Typ = [ftTop]
          Frame.Width = 2.000000000000000000
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 1.000000000000000000
          Height = 22.677180000000000000
          AutoWidth = True
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 680.315400000000000000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
        end
      end
      object Header1: TfrxHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 113.385826771654000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo24: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Top = 86.929190000000000000
          Width = 755.906000000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 396.850193540000000000
          Top = 35.015745590000000000
          Width = 359.055350000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vEndEmpresa1]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 396.850193540000000000
          Top = 64.251966060000000000
          Width = 359.055350000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vEndEmpresa2]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 3.779530000000001000
          Width = 374.173470000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 38.015770000000010000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 68.031540000000010000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 155.740260000000000000
          Top = 68.031583940000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 68.811070000000000000
          Top = 68.031583940000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 396.850637800000000000
          Top = 7.779530000000001000
          Width = 359.055118110236000000
          Height = 18.897637800000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[vNomeEmpresa]')
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 196.535560000000000000
          Top = 68.031540000000010000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 89.929190000000000000
          Width = 162.519790000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Esp'#233'cie Moeda')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 169.944960000000000000
          Top = 89.929190000000000000
          Width = 151.181200000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Gerencial')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 325.039580000000000000
          Top = 89.929190000000000000
          Width = 151.181200000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Sistema')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 478.779840000000000000
          Top = 89.929190000000000000
          Width = 151.181200000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Recebido')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 30.236240000000000000
        Top = 154.960730000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetCxSintetico."RIT_DT_ACAO"'
        object Memo8: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 7.000000000000000000
          Width = 151.181200000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Data Recebimento:')
          ParentFont = False
        end
        object frxDBDatasetCxSinteticoRIT_DT_ACAO: TfrxMemoView
          AllowVectorExport = True
          Left = 157.063080000000000000
          Top = 7.000000000000000000
          Width = 188.976500000000000000
          Height = 18.897650000000000000
          DataField = 'RIT_DT_ACAO'
          DataSet = frxdbdtstRel_Cx_Sintetico
          DataSetName = 'frxDBDatasetCxSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetCxSintetico."RIT_DT_ACAO"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 26.456710000000000000
        Top = 257.008040000000000000
        Width = 755.906000000000000000
        object Memo1: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object frxDBDatasetCxSinteticoVALOR: TfrxMemoView
          AllowVectorExport = True
          Left = 169.944960000000000000
          Top = 3.779530000000022000
          Width = 151.181200000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstRel_Cx_Sintetico
          DataSetName = 'frxDBDatasetCxSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetCxSintetico."REC_GERENCIAL">,MasterData1)]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 71.811070000000000000
          Top = 3.779530000000022000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total do dia:')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 325.039580000000000000
          Top = 3.779530000000022000
          Width = 151.181200000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstRel_Cx_Sintetico
          DataSetName = 'frxDBDatasetCxSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetCxSintetico."REC_SISTEMA">,MasterData1)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 478.779840000000000000
          Top = 3.779530000000022000
          Width = 151.181200000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstRel_Cx_Sintetico
          DataSetName = 'frxDBDatasetCxSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetCxSintetico."REC_GERENCIAL">,MasterData1) + SU' +
              'M(<frxDBDatasetCxSintetico."REC_SISTEMA">,MasterData1)]')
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
        Top = 343.937230000000000000
        Width = 755.906000000000000000
        object frxDBDatasetCxSinteticoVALOR2: TfrxMemoView
          AllowVectorExport = True
          Left = 169.944960000000000000
          Top = 1.220469999999977000
          Width = 151.181200000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstRel_Cx_Sintetico
          DataSetName = 'frxDBDatasetCxSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetCxSintetico."REC_GERENCIAL">,MasterData1)]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 71.811070000000000000
          Top = 1.220469999999977000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 325.039580000000000000
          Top = 1.220469999999977000
          Width = 151.181200000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstRel_Cx_Sintetico
          DataSetName = 'frxDBDatasetCxSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGreen
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetCxSintetico."REC_SISTEMA">,MasterData1)]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 478.779840000000000000
          Top = 1.220469999999977000
          Width = 151.181200000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstRel_Cx_Sintetico
          DataSetName = 'frxDBDatasetCxSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetCxSintetico."REC_GERENCIAL">,MasterData1) + SU' +
              'M(<frxDBDatasetCxSintetico."REC_SISTEMA">,MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
  object fdqryRel_Cx_Analitico_Fg_Novo: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = DMBase.fdtrnsBase
    SQL.Strings = (
      ' select'
      
        '     case tb_recebimento_item.rit_especie_moeda  when '#39'DN'#39' then ' +
        #39'DINHEIRO'#39'                         '
      
        '                                                 when '#39'CH'#39' then ' +
        #39'CHEQUE'#39'                           '
      
        '                                                 when '#39'CC'#39' then ' +
        #39'CARTAO CREDITO'#39'                   '
      
        '                                                 when '#39'CD'#39' then ' +
        #39'CARTAO DEBITO'#39'                    '
      
        '                                                 when '#39'BL'#39' then ' +
        #39'BOLETO'#39'                           '
      
        '                                                 when '#39'CR'#39' then ' +
        #39'CREDITO'#39'                          '
      
        '                                                 when '#39'TB'#39' then ' +
        #39'TRANS. BANC'#39' '
      
        '     end rit_especie_moeda,                                     ' +
        '                                       '
      '     sum(tb_recebimento_item.rit_valor) as rit_valor,'
      '     coalesce((select'
      '                   sum(coalesce(tb_rec_item.rit_valor, 0))'
      '               from tb_recebimento_item tb_rec_item'
      
        '                  left outer join tb_recebimento tb_rec on (tb_r' +
        'ec_item.rit_recebimento = tb_rec.rec_id) and (tb_rec_item.rit_em' +
        'presa = tb_rec.rec_empresa)'
      '               where'
      '                   (tb_rec_item.rit_empresa = :rit_empresa)'
      '                and'
      
        '                   (cast(tb_rec_item.rit_dt_lancamento as date) ' +
        'between :DataInicial and :DataFinal)'
      '                and'
      
        '                   (tb_rec_item.rit_especie_moeda = tb_recebimen' +
        'to_item.rit_especie_moeda)'
      '                and'
      
        '                   ((tb_rec.rec_tipo = '#39'DP'#39') and (tb_rec_item.ri' +
        't_acao = '#39'RC'#39')'
      '                or'
      
        '                   (tb_rec.rec_tipo = '#39'CR'#39') and (tb_rec_item.rit' +
        '_acao <> '#39'IN'#39') and (tb_rec_item.rit_origem_movimento <> '#39'MANUAL'#39 +
        '))'
      ''
      '                and'
      '                   (tb_rec.rec_sistema = '#39'S'#39')), 0)'
      '     as rec_sistema,'
      
        '     coalesce((select                                           ' +
        '                                       '
      '                   sum(coalesce(tb_rec_item.rit_valor, 0))'
      '               from tb_recebimento_item tb_rec_item'
      
        '                  left outer join tb_recebimento tb_rec on (tb_r' +
        'ec_item.rit_recebimento = tb_rec.rec_id) and (tb_rec_item.rit_em' +
        'presa = tb_rec.rec_empresa)'
      '               where'
      '                   (tb_rec_item.rit_empresa = :rit_empresa)'
      '                and'
      
        '                   (cast(tb_rec_item.rit_dt_lancamento as date) ' +
        'between :DataInicial and :DataFinal)'
      '                and'
      
        '                   (tb_rec_item.rit_especie_moeda = tb_recebimen' +
        'to_item.rit_especie_moeda)'
      '                and'
      
        '                   ((tb_rec.rec_tipo = '#39'DP'#39') and (tb_rec_item.ri' +
        't_acao = '#39'RC'#39')'
      '                or'
      
        '                   (tb_rec.rec_tipo = '#39'CR'#39') and (tb_rec_item.rit' +
        '_acao <> '#39'IN'#39') and (tb_rec_item.rit_origem_movimento <> '#39'MANUAL'#39 +
        '))'
      '                and'
      
        '                   (coalesce(tb_rec.rec_sistema, '#39'N'#39') = '#39'N'#39')), 0' +
        ')'
      
        '     as rec_gerencial                                           ' +
        ' '
      
        ' from tb_recebimento_item                                       ' +
        '                                       '
      
        '    left outer join tb_recebimento on (tb_recebimento_item.rit_r' +
        'ecebimento = tb_recebimento.rec_id) and (tb_recebimento_item.rit' +
        '_empresa = tb_recebimento.rec_empresa) '
      
        '    left outer join tb_pdv on (tb_recebimento.rec_empresa = tb_p' +
        'dv.pdv_empresa) and (tb_recebimento.rec_id_origem = tb_pdv.pdv_i' +
        'd) and (tb_recebimento.rec_origem = '#39'PDV'#39') '
      
        '    left outer join tb_orcamento on (tb_recebimento.rec_empresa ' +
        '= tb_orcamento.orc_empresa) and (tb_recebimento.rec_id_origem = ' +
        'tb_orcamento.orc_id) and (tb_recebimento.rec_origem = '#39'ORCAMENTO' +
        #39') '
      
        '    left outer join tb_vendedor on (tb_pdv.pdv_empresa = tb_vend' +
        'edor.vdr_empresa) and (tb_pdv.pdv_vendedor = tb_vendedor.vdr_id)' +
        ' '
      
        '    left outer join tb_cliente on (tb_recebimento.rec_empresa = ' +
        'tb_cliente.cli_empresa) and (tb_recebimento.rec_cliente = tb_cli' +
        'ente.cli_id) '
      
        '    left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cid' +
        'ade.cid_id) '
      
        '    left outer join tb_estado on (tb_cidade.cid_estado = tb_esta' +
        'do.est_id) '
      
        ' where                                                          ' +
        '                         '
      '    (tb_recebimento_item.rit_empresa = :rit_empresa)      '
      
        '  and                                                           ' +
        '                         '
      
        '    (cast(tb_recebimento_item.rit_dt_lancamento as date) between' +
        ' :DataInicial and :DataFinal)'
      '  and'
      '    ((tb_recebimento_item.rit_especie_moeda = '#39'DN'#39') or'
      '     (tb_recebimento_item.rit_especie_moeda = '#39'CH'#39') or'
      '     (tb_recebimento_item.rit_especie_moeda = '#39'CC'#39') or'
      '     (tb_recebimento_item.rit_especie_moeda = '#39'CD'#39') or'
      '     (tb_recebimento_item.rit_especie_moeda = '#39'TB'#39') or'
      '     (tb_recebimento_item.rit_especie_moeda = '#39'BL'#39'))'
      
        '  and                                                           ' +
        '                         '
      
        '       ((tb_recebimento.rec_tipo = '#39'DP'#39') and (tb_recebimento_ite' +
        'm.rit_acao = '#39'RC'#39')   '
      
        '        or                                                      ' +
        '                         '
      
        '        (tb_recebimento.rec_tipo = '#39'CR'#39') and (tb_recebimento_ite' +
        'm.rit_acao = '#39'IN'#39') and (tb_recebimento_item.rit_origem_movimento' +
        ' <> '#39'MANUAL'#39'))  '
      ' group by tb_recebimento_item.rit_especie_moeda')
    Left = 1120
    Top = 32
    ParamData = <
      item
        Name = 'RIT_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATAINICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATAFINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryRel_Cx_Analitico_Fg_NovoRIT_ESPECIE_MOEDA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'RIT_ESPECIE_MOEDA'
      Origin = 'RIT_ESPECIE_MOEDA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 14
    end
    object fdqryRel_Cx_Analitico_Fg_NovoRIT_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'RIT_VALOR'
      Origin = 'RIT_VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRel_Cx_Analitico_Fg_NovoREC_SISTEMA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'REC_SISTEMA'
      Origin = 'REC_SISTEMA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRel_Cx_Analitico_Fg_NovoREC_GERENCIAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'REC_GERENCIAL'
      Origin = 'REC_GERENCIAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object frxdbRel_Cx_Analitico_Fg_Novo: TfrxDBDataset
    UserName = 'frxDBDatasetCxAnaliticoFormaPgtoNovo'
    CloseDataSource = False
    FieldAliases.Strings = (
      'RIT_ESPECIE_MOEDA=RIT_ESPECIE_MOEDA'
      'RIT_VALOR=RIT_VALOR'
      'REC_SISTEMA=REC_SISTEMA'
      'REC_GERENCIAL=REC_GERENCIAL')
    DataSet = fdqryRel_Cx_Analitico_Fg_Novo
    BCDToCurrency = False
    DataSetOptions = []
    Left = 1123
    Top = 82
  end
  object frxRelContasRecMESintetico: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 45133.613518981480000000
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
      ''
      'begin'
      ''
      'end.')
    Left = 488
    Top = 437
    Datasets = <
      item
        DataSet = frxdbdtstRel_Contas_Receber_Sintetico
        DataSetName = 'frxDBDatasetRelContasReceberSintetico'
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
    object RelatorioContasRecMESintetico: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 230.551330000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRel_Contas_Receber_Sintetico
        DataSetName = 'frxDBDatasetRelContasReceberSintetico'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object frxDBDatasetRelContasReceberSinteticoCLI_RSOCIAL_NOME: TfrxMemoView
          AllowVectorExport = True
          Left = 55.795300000000000000
          Top = 1.000000000000000000
          Width = 289.133807010000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[<frxDBDatasetRelContasReceberSintetico."CLI_RSOCIAL_NOME">]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object frxDBDatasetRelContasReceberSinteticoVALOR_DOCUMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 508.205010000000000000
          Top = 1.000000000000000000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataField = 'VALOR_DOCUMENTO'
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberSintetico."VALOR_DOCUMENTO"]')
          ParentFont = False
        end
        object frxDBDatasetRelContasReceberSinteticoVALOR_ABERTO: TfrxMemoView
          AllowVectorExport = True
          Left = 670.756325350000000000
          Top = 1.000000000000000000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Highlight.Font.Charset = DEFAULT_CHARSET
          Highlight.Font.Color = clRed
          Highlight.Font.Height = -11
          Highlight.Font.Name = 'Arial'
          Highlight.Font.Style = []
          Highlight.Condition = '<frxDBDatasetRelContasReceberSintetico."VALOR_ABERTO"> > 0'
          Highlight.FillType = ftBrush
          Highlight.Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberSintetico."VALOR_ABERTO"]')
          ParentFont = False
        end
        object frxDBDatasetRelContasReceberSinteticoVALOR_PAGO: TfrxMemoView
          AllowVectorExport = True
          Left = 589.031850000000000000
          Top = 1.000000000000000000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataField = 'VALOR_PAGO'
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberSintetico."VALOR_PAGO"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 1.000000000000000000
          Width = 51.023622047244100000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberSintetico."CLI_ID"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 427.263157890000000000
          Top = 1.000000000000000000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberSintetico."REC_VALOR"]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 347.716760000000000000
          Top = 1.000000000000000000
          Width = 75.590548740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberSintetico."CLI_TELEFONE"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 400.630180000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 1.000000000000000000
          Height = 22.677180000000000000
          AutoWidth = True
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
      end
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 105.826840000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Top = 84.826840000000000000
          Width = 752.126470000000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Top = 3.779530000000001000
          Width = 755.906000000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Top = 38.015770000000010000
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 68.031540000000010000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 153.519790000000000000
          Top = 68.031583940000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 66.590600000000000000
          Top = 68.031583940000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 194.315090000000000000
          Top = 68.031540000000010000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 55.795300000000000000
          Top = 88.370130000000000000
          Width = 289.133807010000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Nome do cliente')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 508.205010000000000000
          Top = 88.370130000000000000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Total')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 670.756325350000000000
          Top = 88.370130000000000000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Aberto')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 589.031850000000000000
          Top = 88.370130000000000000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Pago')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 88.370130000000000000
          Width = 51.023622047244100000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 427.263157890000000000
          Top = 88.470771050000000000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Dcto')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 347.716760000000000000
          Top = 88.370130000000000000
          Width = 75.590548740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Telefone')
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
        Top = 355.275820000000000000
        Width = 755.906000000000000000
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 508.205010000000000000
          Top = 3.779530000000022000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."VALOR_DOCUMENTO">,M' +
              'asterData1)]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 670.756325350000000000
          Top = 3.779530000000022000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Highlight.Font.Charset = DEFAULT_CHARSET
          Highlight.Font.Color = clRed
          Highlight.Font.Height = -11
          Highlight.Font.Name = 'Arial'
          Highlight.Font.Style = []
          Highlight.Condition = '<frxDBDatasetRelContasReceberSintetico."VALOR_ABERTO"> > 0'
          Highlight.FillType = ftBrush
          Highlight.Frame.Typ = []
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."VALOR_ABERTO">,Mast' +
              'erData1)]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 589.031850000000000000
          Top = 3.779530000000022000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."VALOR_PAGO">,Master' +
              'Data1)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 329.810987010000000000
          Top = 3.779530000000022000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Totalizadores:')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 427.263157890000000000
          Top = 3.779530000000022000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."REC_VALOR">,MasterD' +
              'ata1)]')
          ParentFont = False
        end
      end
      object GroupEmpresa: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 185.196970000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetRelContasReceberSintetico."EMP_FANTASIA"'
        StartNewPage = True
        object frxDBDatasetRelContasReceberSinteticoEMP_FANTASIA: TfrxMemoView
          AllowVectorExport = True
          Top = 1.755905509999991000
          Width = 755.906000000000000000
          Height = 18.897637800000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Fill.BackColor = 15466455
          Memo.UTF8W = (
            'Empresa: [frxDBDatasetRelContasReceberSintetico."EMP_FANTASIA"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupFooterEmpresa: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 272.126160000000000000
        Width = 755.906000000000000000
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 508.205009999999900000
          Top = 3.779530000000022000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."VALOR_DOCUMENTO">,M' +
              'asterData1)]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 670.756325350000000000
          Top = 3.779530000000022000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Highlight.Font.Charset = DEFAULT_CHARSET
          Highlight.Font.Color = clRed
          Highlight.Font.Height = -11
          Highlight.Font.Name = 'Arial'
          Highlight.Font.Style = []
          Highlight.Condition = '<frxDBDatasetRelContasReceberSintetico."VALOR_ABERTO"> > 0'
          Highlight.FillType = ftBrush
          Highlight.Frame.Typ = []
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."VALOR_ABERTO">,Mast' +
              'erData1)]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 589.031849999999900000
          Top = 3.779530000000022000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."VALOR_PAGO">,Master' +
              'Data1)]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 328.819058740000000000
          Top = 3.779530000000022000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Empresa:')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 427.263157890000000000
          Top = 3.779530000000022000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."REC_VALOR">,MasterD' +
              'ata1)]')
          ParentFont = False
        end
      end
    end
  end
  object frxRelContasRecMESinteticoQuebra: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 45223.594200219910000000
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
      ''
      'procedure GroupHeader1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if <vQuebra> = '#39'VENDEDOR'#39' then'
      
        '    memoQuebra.Text := '#39'VENDEDOR: '#39' + <frxDBDatasetRelContasRece' +
        'berSintetico."REC_TIPO_QUEBRA">  '
      '  else                      '
      '  if <vQuebra> = '#39'REGIAO'#39' then'
      
        '    memoQuebra.Text := '#39'REGIAO: '#39' + <frxDBDatasetRelContasRecebe' +
        'rSintetico."REC_TIPO_QUEBRA">;'
      'end;'
      ''
      'procedure MemoTituloOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if <vQuebra> = '#39'VENDEDOR'#39' then'
      '    memoTitulo.Text := '#39'Regi'#227'o'#39'                          '
      '  else                      '
      '  if <vQuebra> = '#39'REGIAO'#39' then'
      '    memoTitulo.Text := '#39'Vendedor'#39';        '
      'end;'
      ''
      'procedure MemoDadosOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if <vQuebra> = '#39'VENDEDOR'#39' then'
      
        '    memoDados.Text := <frxDBDatasetRelContasReceberSintetico."RE' +
        'G_DESCRICAO">           '
      '  else                      '
      '  if <vQuebra> = '#39'REGIAO'#39' then'
      
        '    memoDados.Text := <frxDBDatasetRelContasReceberSintetico."VD' +
        'R_FANTASIA_APELIDO">;  '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 488
    Top = 487
    Datasets = <
      item
        DataSet = frxdbdtstRel_Contas_Receber_Sintetico
        DataSetName = 'frxDBDatasetRelContasReceberSintetico'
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
    object RelatorioContasRecMESinteticoQuebra: TfrxReportPage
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
        Height = 101.669291340000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo1: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Top = 81.149660000000000000
          Width = 755.906000000000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          HAlign = haRight
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Top = 0.102350000000001300
          Width = 755.906000000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Top = 34.338590000000010000
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 0.559060000000000000
          Top = 64.354360000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 156.519790000000000000
          Top = 64.354403940000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 65.590600000000000000
          Top = 64.354403940000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 197.315090000000000000
          Top = 64.354360000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 0.559060000000000000
          Top = 84.692950000000000000
          Width = 258.897567010000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Nome do cliente')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 523.205010000000000000
          Top = 84.692950000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Total')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 678.181510000000000000
          Top = 84.692950000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Aberto')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 600.709030000000000000
          Top = 84.692950000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Pago')
          ParentFont = False
        end
        object MemoTitulo: TfrxMemoView
          AllowVectorExport = True
          Left = 341.000000000000000000
          Top = 84.692950000000000000
          Width = 101.047310000000000000
          Height = 15.118120000000000000
          OnBeforePrint = 'MemoTituloOnBeforePrint'
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 444.210526320000000000
          Top = 84.692950000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Dcto')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 262.787570000000000000
          Top = 84.692950000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Telefone')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 272.126160000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRel_Contas_Receber_Sintetico
        DataSetName = 'frxDBDatasetRelContasReceberSintetico'
        RowCount = 0
        object mmoLinha: TfrxMemoView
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
        object frxDBDatasetRelContasReceberSinteticoCLI_RSOCIAL_NOME: TfrxMemoView
          AllowVectorExport = True
          Left = 0.559060000000000000
          Top = 3.779530000000022000
          Width = 258.897567010000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetRelContasReceberSintetico."CLI_ID"] - [<frxDBDatase' +
              'tRelContasReceberSintetico."CLI_RSOCIAL_NOME">]')
          ParentFont = False
        end
        object frxDBDatasetRelContasReceberSinteticoVALOR_DOCUMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 523.205010000000000000
          Top = 3.779529999999965000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataField = 'VALOR_DOCUMENTO'
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberSintetico."VALOR_DOCUMENTO"]')
          ParentFont = False
        end
        object frxDBDatasetRelContasReceberSinteticoVALOR_ABERTO: TfrxMemoView
          AllowVectorExport = True
          Left = 677.740570000000000000
          Top = 3.779529999999965000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Highlight.Font.Charset = DEFAULT_CHARSET
          Highlight.Font.Color = clRed
          Highlight.Font.Height = -11
          Highlight.Font.Name = 'Arial'
          Highlight.Font.Style = []
          Highlight.Condition = '<frxDBDatasetRelContasReceberSintetico."VALOR_ABERTO"> > 0'
          Highlight.FillType = ftBrush
          Highlight.Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberSintetico."VALOR_ABERTO"]')
          ParentFont = False
        end
        object frxDBDatasetRelContasReceberSinteticoVALOR_PAGO: TfrxMemoView
          AllowVectorExport = True
          Left = 600.709030000000000000
          Top = 3.779529999999965000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataField = 'VALOR_PAGO'
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberSintetico."VALOR_PAGO"]')
          ParentFont = False
        end
        object MemoDados: TfrxMemoView
          AllowVectorExport = True
          Left = 341.000000000000000000
          Top = 3.779530000000022000
          Width = 101.047310000000000000
          Height = 15.118120000000000000
          OnBeforePrint = 'MemoDadosOnBeforePrint'
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 444.210526320000000000
          Top = 3.779529999999965000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberSintetico."REC_VALOR"]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 262.787570000000000000
          Top = 3.779530000000022000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          OnBeforePrint = 'MemoDadosOnBeforePrint'
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberSintetico."CLI_TELEFONE"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 491.338900000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 1.000000000000000000
          Height = 22.677180000000000000
          AutoWidth = True
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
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
        Top = 445.984540000000000000
        Width = 755.906000000000000000
        object Memo25: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          HAlign = haRight
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 523.205010000000000000
          Top = 3.779530000000022000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."VALOR_DOCUMENTO">,M' +
              'asterData1)]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 677.740570000000000000
          Top = 3.779530000000022000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Highlight.Font.Charset = DEFAULT_CHARSET
          Highlight.Font.Color = clRed
          Highlight.Font.Height = -11
          Highlight.Font.Name = 'Arial'
          Highlight.Font.Style = []
          Highlight.Condition = '<frxDBDatasetRelContasReceberSintetico."VALOR_ABERTO"> > 0'
          Highlight.FillType = ftBrush
          Highlight.Frame.Typ = []
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."VALOR_ABERTO">,Mast' +
              'erData1)]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 600.709030000000000000
          Top = 3.779530000000022000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."VALOR_PAGO">,Master' +
              'Data1)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 346.819058740000000000
          Top = 3.779530000000022000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 444.210526320000000000
          Top = 3.779530000000022000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."REC_VALOR">,MasterD' +
              'ata1)]')
          ParentFont = False
        end
      end
      object GroupQuebra: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 226.771800000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'GroupHeader1OnBeforePrint'
        Condition = 'frxDBDatasetRelContasReceberSintetico."REC_TIPO_QUEBRA"'
        object MemoQuebra: TfrxMemoView
          AllowVectorExport = True
          Left = 3.000000000000000000
          Top = 3.803030000000007000
          Width = 587.692950000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
        end
      end
      object GroupFooterQuebra: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 317.480520000000000000
        Width = 755.906000000000000000
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 523.205010000000000000
          Top = 3.779530000000022000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."VALOR_DOCUMENTO">,M' +
              'asterData1)]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 677.740570000000000000
          Top = 3.779530000000022000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Highlight.Font.Charset = DEFAULT_CHARSET
          Highlight.Font.Color = clRed
          Highlight.Font.Height = -11
          Highlight.Font.Name = 'Arial'
          Highlight.Font.Style = []
          Highlight.Condition = '<frxDBDatasetRelContasReceberSintetico."VALOR_ABERTO"> > 0'
          Highlight.FillType = ftBrush
          Highlight.Frame.Typ = []
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."VALOR_ABERTO">,Mast' +
              'erData1)]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 600.709030000000000000
          Top = 3.779530000000022000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."VALOR_PAGO">,Master' +
              'Data1)]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 346.819058740000000000
          Top = 3.779530000000022000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Totalizadores:')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 444.210526320000000000
          Top = 3.779530000000022000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."REC_VALOR">,MasterD' +
              'ata1)]')
          ParentFont = False
        end
      end
      object GroupEmpresa: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 181.417440000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetRelContasReceberSintetico."EMP_FANTASIA"'
        StartNewPage = True
        object frxDBDatasetRelContasReceberSinteticoEMP_FANTASIA: TfrxMemoView
          AllowVectorExport = True
          Top = 1.755905509999991000
          Width = 755.906000000000000000
          Height = 18.897637800000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Fill.BackColor = 15466455
          Memo.UTF8W = (
            'Empresa: [frxDBDatasetRelContasReceberSintetico."EMP_FANTASIA"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupFooterEmpresa: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 362.834880000000000000
        Width = 755.906000000000000000
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 523.205010000000000000
          Top = 3.779530000000022000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."VALOR_DOCUMENTO">,M' +
              'asterData1)]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 677.740570000000000000
          Top = 3.779530000000022000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Highlight.Font.Charset = DEFAULT_CHARSET
          Highlight.Font.Color = clRed
          Highlight.Font.Height = -11
          Highlight.Font.Name = 'Arial'
          Highlight.Font.Style = []
          Highlight.Condition = '<frxDBDatasetRelContasReceberSintetico."VALOR_ABERTO"> > 0'
          Highlight.FillType = ftBrush
          Highlight.Frame.Typ = []
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."VALOR_ABERTO">,Mast' +
              'erData1)]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 600.709030000000000000
          Top = 3.779530000000022000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."VALOR_PAGO">,Master' +
              'Data1)]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 346.819058740000000000
          Top = 3.779530000000022000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Empresa:')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 444.210526320000000000
          Top = 3.779530000000022000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."REC_VALOR">,MasterD' +
              'ata1)]')
          ParentFont = False
        end
      end
    end
  end
  object frxRelContasRecMEAnalitico: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 45223.594330497680000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;'
      'end;'
      ''
      'procedure memoStatusOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  if (<frxDBDatasetRelContasReceberAnalitico."REC_DT_VENCIMENTO"' +
        '> < Date) And ((<frxDBDatasetRelContasReceberAnalitico."REC_STAT' +
        'US"> = '#39'ABERTO'#39') Or (<frxDBDatasetRelContasReceberAnalitico."REC' +
        '_STATUS"> = '#39'PARC.BX'#39')) then'
      '    begin                 '
      '      memoStatus.Font.Color := clRed;'
      '      memoTipo.Font.Color := clRed;'
      '      memoCodRecbto.Font.Color := clRed;  '
      '      memoCodDcto.Font.Color := clRed;  '
      '      memoDtEmissao.Font.Color := clRed;  '
      '      memoVencimento.Font.Color := clRed;  '
      '      memoVlrDcto.Font.Color := clRed;'
      '      memoVlrTotal.Font.Color := clRed;          '
      '      memoVlrAberto.Font.Color := clRed;  '
      '      memoVlrPago.Font.Color := clRed;'
      '    end              '
      '    else'
      '    begin                '
      '      memoStatus.Font.Color := clBlack;'
      '      memoTipo.Font.Color := clBlack;'
      '      memoCodRecbto.Font.Color := clBlack;  '
      '      memoCodDcto.Font.Color := clBlack;  '
      '      memoDtEmissao.Font.Color := clBlack;  '
      '      memoVencimento.Font.Color := clBlack;  '
      '      memoVlrDcto.Font.Color := clBlack;'
      '      memoVlrTotal.Font.Color := clBlack;          '
      '      memoVlrAberto.Font.Color := clBlack;  '
      '      memoVlrPago.Font.Color := clBlack;'
      '    end              '
      'end;'
      ''
      'begin                    '
      'end.')
    Left = 713
    Top = 437
    Datasets = <
      item
        DataSet = frxdbdtstRel_Contas_Receber_Analitico
        DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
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
        Name = 'vTaVencido'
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
    object RelatorioContasRecMEAnalitico: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 495.118430000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 1.000000000000000000
          Width = 464.882190000001000000
          Height = 15.118120000000000000
          AutoWidth = True
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 680.315400000000000000
          Top = 2.000000000000057000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 275.905690000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRel_Contas_Receber_Analitico
        DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object memoTipo: TfrxMemoView
          AllowVectorExport = True
          Left = 60.252010000000000000
          Top = 3.779529999999965000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_TIPO"]')
          ParentFont = False
        end
        object memoCodRecbto: TfrxMemoView
          AllowVectorExport = True
          Left = 126.724490000000000000
          Top = 3.779529999999965000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_ID"]')
        end
        object memoCodDcto: TfrxMemoView
          AllowVectorExport = True
          Left = 196.874150000000000000
          Top = 3.779529999999965000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_DOCUMENTO"]')
          ParentFont = False
        end
        object memoDtEmissao: TfrxMemoView
          AllowVectorExport = True
          Left = 278.023810000000000000
          Top = 3.779529999999965000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_DT_EMISSAO"]')
          ParentFont = False
        end
        object memoVencimento: TfrxMemoView
          AllowVectorExport = True
          Left = 358.953000000000000000
          Top = 3.779529999999965000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_DT_VENCIMENTO"]')
          ParentFont = False
        end
        object memoVlrTotal: TfrxMemoView
          AllowVectorExport = True
          Left = 522.323130000000000000
          Top = 3.779529999999965000
          Width = 75.590548740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."VALOR_DOCUMENTO"]')
          ParentFont = False
        end
        object memoVlrAberto: TfrxMemoView
          AllowVectorExport = True
          Left = 677.740570000000000000
          Top = 3.779529999999965000
          Width = 75.590548740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."VALOR_ABERTO"]')
          ParentFont = False
        end
        object memoVlrPago: TfrxMemoView
          AllowVectorExport = True
          Left = 600.354670000000000000
          Top = 3.779529999999965000
          Width = 75.590548740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."VALOR_PAGO"]')
          ParentFont = False
        end
        object memoStatus: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 3.779529999999965000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          OnBeforePrint = 'memoStatusOnBeforePrint'
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_STATUS"]')
        end
        object memoVlrDcto: TfrxMemoView
          AllowVectorExport = True
          Left = 440.000000000000000000
          Top = 3.779529999999965000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_VALOR"]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 26.456710000000000000
        Top = 226.771800000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetRelContasReceberAnalitico."CLI_RSOCIAL_NOME"'
        object frxDBDatasetRelContasReceberAnaliticoCLI_RSOCIAL_NOME: TfrxMemoView
          AllowVectorExport = True
          Left = 58.063080000000000000
          Top = 5.779529999999965000
          Width = 476.220780000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetRelContasReceberAnalitico."CLI_ID">] - [<frxDBData' +
              'setRelContasReceberAnalitico."CLI_RSOCIAL_NOME">]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end
            item
            end>
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 3.000000000000000000
          Top = 5.779529999999965000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Cliente:')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 612.118430000000000000
          Top = 5.779529999999965000
          Width = 136.063080000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."CLI_TELEFONE"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 543.645950000000000000
          Top = 5.779529999999965000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Telefone:')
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
        Top = 449.764070000000000000
        Width = 755.906000000000000000
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 343.834880000000000000
          Top = 3.779530000000079000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 522.323130000000000000
          Top = 3.779530000000079000
          Width = 75.590548740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_DOCUMENTO">,M' +
              'asterData1)]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 677.740570000000000000
          Top = 3.779530000000079000
          Width = 75.590548740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_ABERTO">,Mast' +
              'erData1)]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 600.354670000000000000
          Top = 3.779530000000079000
          Width = 75.590548740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_PAGO">,Master' +
              'Data1)]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 440.000000000000000000
          Top = 3.779530000000079000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."REC_VALOR">,MasterD' +
              'ata1)]')
          ParentFont = False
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
        Top = 321.260050000000000000
        Width = 755.906000000000000000
        object Memo29: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 522.323130000000000000
          Top = 3.779530000000022000
          Width = 75.590548740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_DOCUMENTO">,M' +
              'asterData1)]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 677.740570000000000000
          Top = 3.779530000000022000
          Width = 75.590548740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_ABERTO">,Mast' +
              'erData1)]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 600.354670000000000000
          Top = 3.779530000000022000
          Width = 75.590548740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_PAGO">,Master' +
              'Data1)]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 343.834880000000000000
          Top = 3.779530000000022000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total do Cliente:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 440.000000000000000000
          Top = 3.779530000000022000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."REC_VALOR">,MasterD' +
              'ata1)]')
          ParentFont = False
        end
      end
      object GroupEmpresa: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 181.417440000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetRelContasReceberAnalitico."EMP_FANTASIA"'
        StartNewPage = True
        object frxDBDatasetRelContasReceberSinteticoEMP_FANTASIA: TfrxMemoView
          AllowVectorExport = True
          Top = 1.000000000000000000
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Fill.BackColor = 15466455
          Memo.UTF8W = (
            'Empresa: [frxDBDatasetRelContasReceberAnalitico."EMP_FANTASIA"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupFooterEmpresa: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 366.614410000000000000
        Width = 755.906000000000000000
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 522.323130000000000000
          Top = 3.220469999999978000
          Width = 75.590548740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_DOCUMENTO">,M' +
              'asterData1)]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 677.740570000000000000
          Top = 3.220469999999978000
          Width = 75.590548740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_ABERTO">,Mast' +
              'erData1)]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 600.354670000000000000
          Top = 3.220469999999978000
          Width = 75.590548740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_PAGO">,Master' +
              'Data1)]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 343.834880000000000000
          Top = 3.220469999999978000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Empresa:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 440.000000000000000000
          Top = 3.220469999999978000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."REC_VALOR">,MasterD' +
              'ata1)]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 103.181102360000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Top = 83.047310000000000000
          Width = 1043.150280000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 1.000000000000000000
          Width = 381.732530000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 35.236240000000000000
          Width = 748.346940000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 65.252010000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 153.519790000000000000
          Top = 65.252053940000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 66.590600000000000000
          Top = 65.252053940000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 392.858367800000000000
          Top = 7.000000000000000000
          Width = 359.055118110000000000
          Height = 18.897637800000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[vNomeEmpresa]')
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 194.315090000000000000
          Top = 65.252010000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 85.149660000000000000
          Width = 56.692950000000010000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Status')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 60.252010000000000000
          Top = 85.149660000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Tipo')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 126.724490000000000000
          Top = 85.149660000000000000
          Width = 68.031540000000010000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'd. Recbto')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 196.874150000000000000
          Top = 85.149660000000000000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'd. Dcto')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 278.023810000000000000
          Top = 85.149660000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Dt. Emiss'#227'o')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 358.953000000000000000
          Top = 85.149660000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vencimento')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 522.323130000000000000
          Top = 85.149660000000000000
          Width = 75.590548740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Total')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 677.740570000000000000
          Top = 85.149660000000000000
          Width = 75.590548740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Aberto')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 600.354670000000000000
          Top = 85.149660000000000000
          Width = 75.590548740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Pago')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 440.000000000000000000
          Top = 85.149660000000000000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Doc.')
          ParentFont = False
        end
      end
    end
  end
  object frxRelContasRecMEAnaliticoQuebra: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 45223.594443275460000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;'
      'end;'
      ''
      'procedure memoStatusOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  if (<frxDBDatasetRelContasReceberAnalitico."REC_DT_VENCIMENTO"' +
        '> < Date) And ((<frxDBDatasetRelContasReceberAnalitico."REC_STAT' +
        'US"> = '#39'ABERTO'#39') Or (<frxDBDatasetRelContasReceberAnalitico."REC' +
        '_STATUS"> = '#39'PARC.BX'#39')) then'
      '    begin                 '
      '      memoStatus.Font.Color := clRed;'
      '      memoTipo.Font.Color := clRed;'
      '      memoCodRecbto.Font.Color := clRed;  '
      '      memoCodDcto.Font.Color := clRed;  '
      '      memoDtEmissao.Font.Color := clRed;  '
      '      memoVencimento.Font.Color := clRed;'
      '      memoVlrDcto.Font.Color := clRed;          '
      '      memoVlrTotal.Font.Color := clRed;  '
      '      memoVlrAberto.Font.Color := clRed;  '
      '      memoVlrPago.Font.Color := clRed;'
      '      memoCliente.Font.Color := clRed;'
      '      memoVendedor.Font.Color := clRed;          '
      '    end              '
      '    else'
      '    begin                '
      '      memoStatus.Font.Color := clBlack;'
      '      memoTipo.Font.Color := clBlack;'
      '      memoCodRecbto.Font.Color := clBlack;  '
      '      memoCodDcto.Font.Color := clBlack;  '
      '      memoDtEmissao.Font.Color := clBlack;  '
      '      memoVencimento.Font.Color := clBlack;  '
      '      memoVlrDcto.Font.Color := clBlack;'
      '      memoVlrTotal.Font.Color := clBlack;          '
      '      memoVlrAberto.Font.Color := clBlack;  '
      '      memoVlrPago.Font.Color := clBlack;'
      '      memoCliente.Font.Color := clBlack;'
      '      memoVendedor.Font.Color := clBlack;          '
      '    end              '
      'end;'
      ''
      'procedure GroupHeader1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  memoQuebra.Visible        := False;'
      '  memoQuebraVcto.Visible    := False;'
      '  memoQuebraEmissao.Visible := False;'
      '    '
      '  if <vQuebra> = '#39'EMISSAO'#39' then'
      
        '    memoQuebraEmissao.Visible := True                           ' +
        '                                                '
      '  else'
      '  if <vQuebra> = '#39'VENCIMENTO'#39' then'
      
        '    memoQuebraVcto.Visible := True                              ' +
        '                                             '
      '  else            '
      '  if <vQuebra> = '#39'VENDEDOR'#39' then'
      '  begin'
      
        '    memoQuebra.Visible := True;                                 ' +
        '                                          '
      
        '    memoQuebra.Text := '#39'VENDEDOR: '#39' + <frxDBDatasetRelContasRece' +
        'berAnalitico."REC_TIPO_QUEBRA">;  '
      '  end            '
      '  else                      '
      '  if <vQuebra> = '#39'REGIAO'#39' then'
      '  begin'
      '    memoQuebra.Visible := True;                 '
      
        '    memoQuebra.Text := '#39'REGIAO: '#39' + <frxDBDatasetRelContasRecebe' +
        'rAnalitico."REC_TIPO_QUEBRA">;'
      '  end'
      '  else                      '
      '  if <vQuebra> = '#39'NOTA FISCAL'#39' then'
      '  begin'
      '    memoQuebra.Visible := True;                 '
      '    memoQuebra.Text := '#39'NOTA FISCAL: '#39' + '
      
        '                       <frxDBDatasetRelContasReceberAnalitico."R' +
        'EC_TIPO_QUEBRA"> +'
      '                       '#39'     '#39' +'
      '                       '#39'CLIENTE: '#39' +'
      
        '                       IntToStr(<frxDBDatasetRelContasReceberAna' +
        'litico."CLI_ID">) +'
      
        '                       '#39' - '#39' +                                  ' +
        '        '
      
        '                       <frxDBDatasetRelContasReceberAnalitico."C' +
        'LI_RSOCIAL_NOME">;'
      '  end              '
      'end;'
      ''
      'begin                    '
      'end.')
    Left = 712
    Top = 487
    Datasets = <
      item
        DataSet = frxdbdtstRel_Contas_Receber_Analitico
        DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
      end>
    Variables = <
      item
        Name = ' Variav'#233'is Externas'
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
        Name = 'vTaVencido'
        Value = Null
      end
      item
        Name = 'vQuebra'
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
    object RelatorioContasRecMEAnaliticoQuebra: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 268.346630000000000000
        Width = 1046.929810000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRel_Contas_Receber_Analitico
        DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object memoTipo: TfrxMemoView
          AllowVectorExport = True
          Left = 58.252010000000000000
          Top = 3.779530000000022000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_TIPO"]')
          ParentFont = False
        end
        object memoCodRecbto: TfrxMemoView
          AllowVectorExport = True
          Left = 112.724490000000000000
          Top = 3.779530000000022000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_ID"]')
        end
        object memoCodDcto: TfrxMemoView
          AllowVectorExport = True
          Left = 182.874150000000000000
          Top = 3.779530000000022000
          Width = 71.811018740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_DOCUMENTO"]')
          ParentFont = False
        end
        object memoDtEmissao: TfrxMemoView
          AllowVectorExport = True
          Left = 257.023810000000000000
          Top = 3.779530000000022000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_DT_EMISSAO"]')
          ParentFont = False
        end
        object memoVencimento: TfrxMemoView
          AllowVectorExport = True
          Left = 327.953000000000000000
          Top = 3.779530000000022000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_DT_VENCIMENTO"]')
          ParentFont = False
        end
        object memoVlrTotal: TfrxMemoView
          AllowVectorExport = True
          Left = 481.323130000000000000
          Top = 3.779530000000022000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."VALOR_DOCUMENTO"]')
          ParentFont = False
        end
        object memoVlrAberto: TfrxMemoView
          AllowVectorExport = True
          Left = 644.401980000000000000
          Top = 3.779530000000022000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."VALOR_ABERTO"]')
          ParentFont = False
        end
        object memoVlrPago: TfrxMemoView
          AllowVectorExport = True
          Left = 562.913730000000000000
          Top = 3.779530000000022000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."VALOR_PAGO"]')
          ParentFont = False
        end
        object memoStatus: TfrxMemoView
          AllowVectorExport = True
          Left = 3.000000000000000000
          Top = 3.779530000000022000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          OnBeforePrint = 'memoStatusOnBeforePrint'
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_STATUS"]')
        end
        object MemoCliente: TfrxMemoView
          AllowVectorExport = True
          Left = 726.000000000000000000
          Top = 3.779530000000022000
          Width = 241.889920000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetRelContasReceberAnalitico."CLI_ID">] - [<frxDBData' +
              'setRelContasReceberAnalitico."CLI_RSOCIAL_NOME">]')
          ParentFont = False
        end
        object MemoVendedor: TfrxMemoView
          AllowVectorExport = True
          Left = 970.000000000000000000
          Top = 3.779530000000022000
          Width = 73.700787400000000000
          Height = 15.118120000000000000
          DataField = 'VDR_FANTASIA_APELIDO'
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."VDR_FANTASIA_APELIDO"]')
          ParentFont = False
        end
        object memoVlrDcto: TfrxMemoView
          AllowVectorExport = True
          Left = 399.105263160000000000
          Top = 3.779530000000022000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_VALOR"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 487.559370000000000000
        Width = 1046.929810000000000000
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 1.000000000000000000
          Height = 18.897650000000000000
          AutoWidth = True
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [<Page#>]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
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
        Top = 442.205010000000000000
        Width = 1046.929810000000000000
        object Memo28: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 481.323130000000000000
          Top = 3.779530000000022000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_DOCUMENTO">,M' +
              'asterData1)]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 644.401980000000000000
          Top = 3.779530000000022000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_ABERTO">,Mast' +
              'erData1)]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 562.913730000000000000
          Top = 3.779530000000022000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_PAGO">,Master' +
              'Data1)]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 301.496290000000000000
          Top = 3.779530000000022000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 399.105263160000000000
          Top = 3.779530000000022000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."REC_VALOR">,MasterD' +
              'ata1)]')
          ParentFont = False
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
        Top = 313.700990000000000000
        Width = 1046.929810000000000000
        object Memo29: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 481.323130000000000000
          Top = 3.779530000000022000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_DOCUMENTO">,M' +
              'asterData1)]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 644.401980000000000000
          Top = 3.779530000000022000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_ABERTO">,Mast' +
              'erData1)]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 562.913730000000000000
          Top = 3.779530000000022000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_PAGO">,Master' +
              'Data1)]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 301.496290000000000000
          Top = 3.779530000000022000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Totalizadores:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 399.105263160000000000
          Top = 3.779530000000022000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."REC_VALOR">,MasterD' +
              'ata1)]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.495980000000000000
        Top = 222.992270000000000000
        Width = 1046.929810000000000000
        OnBeforePrint = 'GroupHeader1OnBeforePrint'
        Condition = 'frxDBDatasetRelContasReceberAnalitico."REC_TIPO_QUEBRA"'
        object MemoQuebra: TfrxMemoView
          AllowVectorExport = True
          Left = 2.559060000000000000
          Top = 3.688929999999999000
          Width = 931.630180000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          ParentFont = False
        end
        object MemoQuebraVcto: TfrxMemoView
          AllowVectorExport = True
          Left = 2.559060000000000000
          Top = 3.688929999999999000
          Width = 931.630180000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = 'dd/mm/yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            
              'Data Vencimento: [<frxDBDatasetRelContasReceberAnalitico."REC_DT' +
              '_VENCIMENTO">]')
          ParentFont = False
        end
        object MemoQuebraEmissao: TfrxMemoView
          AllowVectorExport = True
          Left = 2.559060000000000000
          Top = 3.688929999999999000
          Width = 931.630180000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = 'dd/mm/yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            
              'Data Emiss'#227'o: [frxDBDatasetRelContasReceberAnalitico."REC_DT_EMI' +
              'SSAO"]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 99.401574800000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo34: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Top = 78.134046220000000000
          Width = 1046.929810000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Top = 1.102350000000001000
          Width = 1042.732530000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Top = 33.212586220000000000
          Width = 1042.732530000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 55.212586220000010000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 196.960730000000000000
          Top = 55.212630160000010000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 66.031540000000000000
          Top = 55.212630160000010000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 237.756030000000000000
          Top = 55.212586220000010000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Left = 379.512370000000000000
          Top = 55.212586220000010000
          Width = 118.165430000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'P'#225'gina [<Page#>]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo42: TfrxMemoView
          AllowVectorExport = True
          Left = 2.000000000000000000
          Top = 80.212586220000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Status')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          AllowVectorExport = True
          Left = 57.252010000000000000
          Top = 80.212586220000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Tipo')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          AllowVectorExport = True
          Left = 113.724490000000000000
          Top = 80.212586220000000000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'd. Recbto')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          AllowVectorExport = True
          Left = 183.874150000000000000
          Top = 80.212586220000000000
          Width = 71.811018740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'd. Dcto')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          AllowVectorExport = True
          Left = 258.023810000000000000
          Top = 80.212586220000000000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Dt. Emiss'#227'o')
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          AllowVectorExport = True
          Left = 328.953000000000000000
          Top = 80.212586220000000000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vencimento')
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          AllowVectorExport = True
          Left = 481.323130000000000000
          Top = 80.212586220000000000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Total')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          AllowVectorExport = True
          Left = 644.401980000000000000
          Top = 80.212586220000000000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Aberto')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          AllowVectorExport = True
          Left = 562.913730000000000000
          Top = 80.212586220000000000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Pago')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          AllowVectorExport = True
          Left = 726.000000000000000000
          Top = 80.212586220000000000
          Width = 241.889920000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Raz'#227'o Social')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          AllowVectorExport = True
          Left = 971.000000000000000000
          Top = 80.212586220000000000
          Width = 73.700787400000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Vendedor')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 399.105263160000000000
          Top = 80.212586220000000000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Dcto')
          ParentFont = False
        end
      end
      object GroupEmpresa: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 177.637910000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBDatasetRelContasReceberAnalitico."EMP_FANTASIA"'
        StartNewPage = True
        object frxDBDatasetRelContasReceberSinteticoEMP_FANTASIA: TfrxMemoView
          AllowVectorExport = True
          Top = 1.000000000000000000
          Width = 1046.929810000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Fill.BackColor = 15466455
          Memo.UTF8W = (
            'Empresa: [frxDBDatasetRelContasReceberAnalitico."EMP_FANTASIA"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupFooterEmpresa: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 359.055350000000000000
        Width = 1046.929810000000000000
        object Memo2: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 301.496290000000000000
          Top = 4.220469999999978000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Empresa:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 481.323130000000000000
          Top = 4.220469999999978000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_DOCUMENTO">,M' +
              'asterData1)]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 644.401980000000000000
          Top = 4.220469999999978000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_ABERTO">,Mast' +
              'erData1)]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 562.913730000000000000
          Top = 4.220469999999978000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_PAGO">,Master' +
              'Data1)]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 399.105263160000000000
          Top = 4.220469999999978000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."REC_VALOR">,MasterD' +
              'ata1)]')
          ParentFont = False
        end
      end
    end
  end
end
