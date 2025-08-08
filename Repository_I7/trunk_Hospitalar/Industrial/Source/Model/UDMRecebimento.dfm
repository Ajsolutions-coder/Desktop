object DMRecebimento: TDMRecebimento
  OldCreateOrder = False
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
      'select '
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_empresa,'
      '    tb_recebimento.rec_tipo,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_cliente,'
      '    tb_recebimento.rec_dt_emissao,'
      '    tb_recebimento.rec_dt_vencimento,'
      
        '    case tb_recebimento.rec_aberto when '#39'S'#39' then (current_date -' +
        ' (select(DATA) from SP_PROXIMO_DIA_UTIL(tb_recebimento.rec_dt_ve' +
        'ncimento))) '
      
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
      
        '    (select SUM(COALESCE(tb_recebimento_item.rit_valor, 0)) VALO' +
        'R from tb_recebimento_item            '
      
        '         where                                                  ' +
        '                                  '
      
        '           (                                                    ' +
        '                                  '
      
        '              (tb_recebimento_item.rit_empresa = :rec_empresa)  ' +
        '                                  '
      
        '           and                                                  ' +
        '                                  '
      
        '              (tb_recebimento_item.rit_recebimento = tb_recebime' +
        'nto.rec_id)                       '
      
        '           and                                                  ' +
        '                                  '
      
        '             (tb_recebimento_item.rit_acao = '#39'RC'#39')              ' +
        '                                '
      
        '           )) as VALOR_PAGO,                                    ' +
        '                                 '
      ''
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
      '    tb_recebimento.rec_forma_pagto,'
      '    tb_forma_pagto.fpg_descricao,'
      '    tb_forma_pagto.fpg_boleto_conf,'
      '    tb_recebimento.rec_perc_comissao,'
      '    tb_recebimento.rec_valor_comissao,'
      '    tb_recebimento.rec_ctac_banco,'
      '    tb_recebimento.rec_ctac_agencia,'
      '    tb_recebimento.rec_ctac_digito_agencia,'
      '    tb_recebimento.rec_ctac_conta,'
      '    tb_recebimento.rec_ctac_digito_conta,'
      '    tb_recebimento.rec_vendedor,'
      '    tb_recebimento.rec_avalista,'
      '    tb_recebimento.rec_sistema,'
      '    tb_recebimento.rec_cessao_titulo,'
      '    tb_vendedor.vdr_rsocial_nome,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_avalista.cli_rsocial_nome as ava_rsocial_nome,'
      '    tb_cliente.cli_grupo,'
      '    tb_cliente_grupo.clig_descricao'
      'from tb_recebimento'
      
        '   left outer join tb_vendedor on (tb_recebimento.rec_vendedor =' +
        ' tb_vendedor.vdr_id)'
      
        '   left outer join tb_cliente on (tb_recebimento.rec_cliente = t' +
        'b_cliente.cli_id)'
      
        '   left outer join tb_cliente_grupo on (tb_cliente.cli_grupo = t' +
        'b_cliente_grupo.clig_id)'
      
        '   left outer join tb_cliente tb_avalista on (tb_recebimento.rec' +
        '_avalista = tb_avalista.cli_id)'
      
        '   left outer join tb_emp_conf_cadastros on (tb_recebimento.rec_' +
        'empresa = tb_emp_conf_cadastros.empc_empresa)'
      
        '   left outer join tb_forma_pagto on (tb_recebimento.rec_forma_p' +
        'agto = tb_forma_pagto.fpg_id)'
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
    object fdqryLISTA_RECEBIMENTOVALOR_PAGO: TBCDField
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
    object fdqryLISTA_RECEBIMENTOREC_CTAC_DIGITO_AGENCIA: TStringField
      DisplayLabel = 'Dig. Ag'
      FieldName = 'REC_CTAC_DIGITO_AGENCIA'
      Origin = 'REC_CTAC_DIGITO_AGENCIA'
      Size = 1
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
      DisplayLabel = 'Cod Forma Pagto'
      FieldName = 'REC_FORMA_PAGTO'
      Origin = 'REC_FORMA_PAGTO'
    end
    object fdqryLISTA_RECEBIMENTOREC_NOSSO_NUMERO: TStringField
      DisplayLabel = 'Nosso N'#250'mero'
      FieldName = 'REC_NOSSO_NUMERO'
      Origin = 'REC_NOSSO_NUMERO'
      Size = 12
    end
    object fdqryLISTA_RECEBIMENTOFPG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Forma Pagto'
      FieldName = 'FPG_DESCRICAO'
      Origin = 'FPG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_RECEBIMENTOREC_CTAC_BANCO: TIntegerField
      DisplayLabel = 'Banco Boleto'
      FieldName = 'REC_CTAC_BANCO'
      Origin = 'REC_CTAC_BANCO'
    end
    object fdqryLISTA_RECEBIMENTOREC_CESSAO_TITULO: TStringField
      DisplayLabel = 'Cess'#227'o T'#237'tulo'
      FieldName = 'REC_CESSAO_TITULO'
      Origin = 'REC_CESSAO_TITULO'
      Size = 1
    end
    object fdqryLISTA_RECEBIMENTOREC_CTAC_AGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia Boleto'
      FieldName = 'REC_CTAC_AGENCIA'
      Origin = 'REC_CTAC_AGENCIA'
      Size = 10
    end
    object fdqryLISTA_RECEBIMENTOREC_CTAC_CONTA: TStringField
      DisplayLabel = 'Conta Boleto'
      FieldName = 'REC_CTAC_CONTA'
      Origin = 'REC_CTAC_CONTA'
      Size = 15
    end
    object fdqryLISTA_RECEBIMENTOREC_CTAC_DIGITO_CONTA: TStringField
      DisplayLabel = 'Dig. Conta'
      FieldName = 'REC_CTAC_DIGITO_CONTA'
      Origin = 'REC_CTAC_DIGITO_CONTA'
      Size = 1
    end
    object fdqryLISTA_RECEBIMENTOREC_SISTEMA: TStringField
      DisplayLabel = 'Sistema'
      FieldName = 'REC_SISTEMA'
      Origin = 'REC_SISTEMA'
      Size = 10
    end
    object fdqryLISTA_RECEBIMENTOFPG_BOLETO_CONF: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Conv'#234'nio'
      FieldName = 'FPG_BOLETO_CONF'
      Origin = 'FPG_BOLETO_CONF'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RECEBIMENTOREC_AVALISTA: TIntegerField
      DisplayLabel = 'Avalista'
      FieldName = 'REC_AVALISTA'
      Origin = 'REC_AVALISTA'
    end
    object fdqryLISTA_RECEBIMENTOAVA_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome Avalista'
      FieldName = 'AVA_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_RECEBIMENTOCLI_GRUPO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Grupo'
      FieldName = 'CLI_GRUPO'
      Origin = 'CLI_GRUPO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RECEBIMENTOCLIG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Grupo Cliente'
      FieldName = 'CLIG_DESCRICAO'
      Origin = 'CLIG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_RECEBIMENTOFC_VALOR_PAGO: TCurrencyField
      DisplayLabel = 'Valor Pago'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_PAGO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
  end
  object fdqryTB_RECEBIMENTO: TFDQuery
    OnCalcFields = fdqryTB_RECEBIMENTOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecebimento
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_venda,'
      '    tb_recebimento.rec_empresa,'
      '    tb_recebimento.rec_tipo,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_cliente,'
      '    tb_recebimento.rec_avalista,'
      '    tb_recebimento.rec_dt_emissao,'
      '    tb_recebimento.rec_dt_vencimento,'
      '    tb_recebimento.rec_venc_original,'
      '    tb_recebimento.rec_dt_lancamento,'
      '    tb_recebimento.rec_documento,'
      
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
        'as VALOR_JUROS,'
      '    tb_recebimento.rec_valor,'
      '    tb_recebimento.rec_valor_desconto,'
      '    tb_recebimento.rec_valor_desc_cartao, '
      '    tb_recebimento.rec_valor_acrescimo,'
      '    tb_recebimento.rec_valor_juros,'
      '    tb_recebimento.rec_valor_multa,'
      '    tb_recebimento.rec_observacao,'
      '    tb_recebimento.rec_usuario,'
      '    tb_recebimento.rec_aberto,'
      '    tb_recebimento.rec_selecionado,'
      '    tb_recebimento.rec_sistema,'
      '    tb_recebimento.rec_pago_cartao,'
      '    tb_recebimento.rec_boleto, '
      '    tb_recebimento.rec_boleto_antecipado, '
      '    tb_recebimento.rec_origem,'
      '    tb_recebimento.rec_plano_contas,'
      '    tb_recebimento.rec_id_origem,'
      '    tb_recebimento.rec_nosso_numero,'
      '    tb_recebimento.rec_caixa,'
      '    tb_recebimento.rec_juros,'
      '    tb_recebimento.rec_multa,'
      '    tb_recebimento.rec_perc_comissao,'
      '    tb_recebimento.rec_valor_comissao,'
      '    tb_recebimento.rec_vendedor,'
      '    tb_recebimento.rec_forma_pagto,'
      '    tb_recebimento.rec_cobrar_juros,'
      
        '    case tb_recebimento.rec_aberto when '#39'S'#39' then (current_date -' +
        ' (select(DATA) from SP_PROXIMO_DIA_UTIL(tb_recebimento.rec_dt_ve' +
        'ncimento))) '
      
        '                                   when '#39'N'#39' then (tb_recebimento' +
        '.rec_dias_atraso) '
      '                                  end as rec_dias_atraso,'
      '    tb_recebimento.rec_conta_debito,'
      '    tb_recebimento.rec_conta_credito,'
      '    tb_recebimento.rec_supervisor,'
      '    tb_recebimento.rec_cessao_titulo,'
      '    tb_recebimento.rec_perc_comissao_supervisor,'
      '    tb_recebimento.rec_valor_comissao_supervisor        '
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
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEBIMENTOREC_VALOR_COMISSAO: TBCDField
      DisplayLabel = 'Valor Comiss'#227'o'
      FieldName = 'REC_VALOR_COMISSAO'
      Origin = 'REC_VALOR_COMISSAO'
      DisplayFormat = ',0.00'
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
    object fdqryTB_RECEBIMENTOREC_NOSSO_NUMERO: TStringField
      DisplayLabel = 'Nosso Numero'
      FieldName = 'REC_NOSSO_NUMERO'
      Origin = 'REC_NOSSO_NUMERO'
      Size = 12
    end
    object fdqryTB_RECEBIMENTOREC_SUPERVISOR: TIntegerField
      FieldName = 'REC_SUPERVISOR'
      Origin = 'REC_SUPERVISOR'
    end
    object fdqryTB_RECEBIMENTOREC_PERC_COMISSAO_SUPERVISOR: TBCDField
      FieldName = 'REC_PERC_COMISSAO_SUPERVISOR'
      Origin = 'REC_PERC_COMISSAO_SUPERVISOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEBIMENTOREC_VALOR_COMISSAO_SUPERVISOR: TBCDField
      FieldName = 'REC_VALOR_COMISSAO_SUPERVISOR'
      Origin = 'REC_VALOR_COMISSAO_SUPERVISOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEBIMENTOREC_AVALISTA: TIntegerField
      DisplayLabel = 'Avalista'
      FieldName = 'REC_AVALISTA'
      Origin = 'REC_AVALISTA'
    end
    object fdqryTB_RECEBIMENTOREC_CESSAO_TITULO: TStringField
      DisplayLabel = 'Cess'#227'o T'#237'tulo'
      FieldName = 'REC_CESSAO_TITULO'
      Origin = 'REC_CESSAO_TITULO'
      Size = 1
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
      '    tb_usuario.usu_id,'
      '    tb_usuario.usu_nome,'
      '    tb_caixa.cax_descricao'
      'from tb_recebimento_item'
      
        '   left outer join tb_usuario on (tb_recebimento_item.rit_usuari' +
        'o = tb_usuario.usu_id)'
      
        '   left outer join tb_caixa on (tb_recebimento_item.rit_caixa = ' +
        'tb_caixa.cax_id)'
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
      
        '    case :Tipo_Quebra when '#39'CLIENTE'#39'       then tb_cliente.cli_r' +
        'social_nome'
      
        '                      when '#39'VENDEDOR'#39'      then tb_vendedor.vdr_' +
        'fantasia_apelido'
      
        '                      when '#39'REGIAO'#39'        then tb_regiao.reg_de' +
        'scricao'
      
        '                      when '#39'GRUPO CLIENTE'#39' then tb_cliente_grupo' +
        '.clig_descricao'
      '    end as rec_tipo_quebra'
      'from tb_recebimento'
      
        '   left outer join tb_cliente on (tb_recebimento.rec_cliente = t' +
        'b_cliente.cli_id) '
      
        '   left outer join tb_vendedor on (tb_cliente.cli_vendedor = tb_' +
        'vendedor.vdr_id)'
      
        '   left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regi' +
        'ao.reg_id)'
      
        '   left outer join tb_cliente_grupo on (tb_cliente.cli_grupo = t' +
        'b_cliente_grupo.clig_id)'
      
        '   left outer join tb_recebimento_item on (tb_recebimento_item.r' +
        'it_empresa = tb_recebimento.rec_empresa) and (tb_recebimento_ite' +
        'm.rit_recebimento = tb_recebimento.rec_id)'
      'where'
      '   (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and'
      '   (tb_recebimento.rec_status <> '#39'CN'#39')'
      '   and'
      '   (tb_recebimento.rec_tipo <> '#39'CR'#39')'
      
        'group by tb_cliente.cli_id, tb_cliente.cli_rsocial_nome, tb_clie' +
        'nte.cli_telefone, tb_regiao.reg_descricao, tb_vendedor.vdr_fanta' +
        'sia_apelido, rec_tipo_quebra'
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
      'select'
      ' tb_recebimento_item.rit_dt_acao,'
      
        ' case tb_recebimento_item.rit_especie_moeda when '#39'DN'#39' then '#39'DINH' +
        'EIRO'#39
      
        '                                            when '#39'CH'#39' then '#39'CHEQ' +
        'UE'#39
      
        '                                            when '#39'CC'#39' then '#39'CART' +
        'AO CREDITO'#39
      
        '                                            when '#39'CD'#39' then '#39'CART' +
        'AO DEBITO'#39
      
        '                                            when '#39'BL'#39' then '#39'BOLE' +
        'TO'#39
      
        '                                            when '#39'CR'#39' then '#39'CRED' +
        'ITO'#39
      ' end as rit_especie_moeda,'
      ' sum(tb_recebimento_item.rit_valor) as Valor'
      'from tb_recebimento_item'
      
        'left outer join tb_recebimento on (tb_recebimento_item.rit_receb' +
        'imento = tb_recebimento.rec_id) and (tb_recebimento_item.rit_emp' +
        'resa = tb_recebimento.rec_empresa)'
      'where '
      ' ('
      ' (tb_recebimento_item.rit_empresa = :rit_empresa)'
      ' and '
      ' (tb_recebimento_item.rit_dt_acao = :data)'
      ' and '
      
        ' ((tb_recebimento.rec_tipo = '#39'DP'#39') and (tb_recebimento_item.rit_' +
        'acao = '#39'RC'#39')'
      '       or'
      
        '       (tb_recebimento.rec_tipo = '#39'CR'#39') and (tb_recebimento_item' +
        '.rit_acao = '#39'IN'#39'))'
      ' )'
      
        ' group by tb_recebimento_item.rit_dt_acao, tb_recebimento_item.r' +
        'it_especie_moeda')
    Left = 258
    Top = 32
    ParamData = <
      item
        Name = 'RIT_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATA'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryRel_Cx_SinteticoRIT_DT_ACAO: TDateField
      DisplayLabel = 'Dt Recebimento'
      FieldName = 'RIT_DT_ACAO'
      Origin = 'RIT_DT_ACAO'
    end
    object fdqryRel_Cx_SinteticoRIT_ESPECIE_MOEDA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Esp'#233'cie Moeda'
      FieldName = 'RIT_ESPECIE_MOEDA'
      Origin = 'RIT_ESPECIE_MOEDA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 14
    end
    object fdqryRel_Cx_SinteticoVALOR: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Total'
      FieldName = 'VALOR'
      Origin = 'VALOR'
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
      'select '
      ''
      '    tb_recebimento_item.rit_dt_acao,'
      ''
      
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
      '    tb_recebimento.rec_cliente,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_estado.est_sigla,'
      '    tb_cidade.cid_nome,'
      '    sum(tb_recebimento_item.rit_valor) as rit_valor'
      'from tb_recebimento_item'
      
        '   left outer join tb_recebimento on (tb_recebimento_item.rit_re' +
        'cebimento = tb_recebimento.rec_id) and (tb_recebimento_item.rit_' +
        'empresa = tb_recebimento.rec_empresa)   '
      
        '   left outer join tb_cliente on (tb_recebimento.rec_cliente = t' +
        'b_cliente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      '  '
      'where '
      ''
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
        '.rit_acao = '#39'IN'#39'))'
      ''
      ' )'
      ' group by tb_recebimento_item.rit_dt_acao,'
      '    tb_recebimento_item.rit_especie_moeda,'
      '    tb_recebimento.rec_cliente,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_estado.est_sigla,'
      '    tb_cidade.cid_nome'
      
        ' Order by tb_recebimento_item.rit_dt_acao, tb_recebimento_item.r' +
        'it_especie_moeda')
    Left = 710
    Top = 32
    ParamData = <
      item
        Name = 'RIT_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATA'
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
  end
  object frxdbdtstRel_Cx_Analitico: TfrxDBDataset
    UserName = 'frxDBDatasetCxAnalitico'
    CloseDataSource = False
    DataSet = fdqryRel_Cx_Analitico
    BCDToCurrency = False
    Left = 715
    Top = 133
  end
  object frxdbdtstRel_Cx_Sintetico: TfrxDBDataset
    UserName = 'frxDBDatasetCxSintetico'
    CloseDataSource = False
    DataSet = fdqryRel_Cx_Sintetico
    BCDToCurrency = False
    Left = 256
    Top = 82
  end
  object frxrprtRel_Cx_Sintetico: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 42041.574754606500000000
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
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 26.456710000000000000
        Top = 181.417440000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRel_Cx_Sintetico
        DataSetName = 'frxDBDatasetCxSintetico'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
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
          Left = 169.944960000000000000
          Top = 4.118120000000004000
          Width = 151.181200000000000000
          Height = 18.897650000000000000
          DataField = 'VALOR'
          DataSet = frxdbdtstRel_Cx_Sintetico
          DataSetName = 'frxDBDatasetCxSintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetCxSintetico."VALOR"]')
          ParentFont = False
        end
        object frxDBDatasetCxSinteticoRIT_ESPECIE_MOEDA1: TfrxMemoView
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
          Memo.UTF8W = (
            '[frxDBDatasetCxSintetico."RIT_ESPECIE_MOEDA"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 26.456710000000000000
        Top = 362.834880000000000000
        Width = 755.906000000000000000
        object Memo3: TfrxMemoView
          Align = baWidth
          Width = 755.906000000000000000
          Frame.Typ = [ftTop]
          Frame.Width = 2.000000000000000000
        end
        object Memo4: TfrxMemoView
          Top = 1.000000000000000000
          Height = 22.677180000000000000
          AutoWidth = True
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baRight
          Left = 680.315400000000000000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
        end
      end
      object Header1: TfrxHeader
        FillType = ftBrush
        Height = 86.929190000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo10: TfrxMemoView
          Left = 396.850193540000000000
          Top = 35.015745590000000000
          Width = 359.055350000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vEndEmpresa1]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 396.850193540000000000
          Top = 64.251966060000000000
          Width = 359.055350000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vEndEmpresa2]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 3.779530000000000000
          Top = 3.779530000000001000
          Width = 374.173470000000000000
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
          Left = 3.779530000000000000
          Top = 38.015770000000010000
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
        object Memo14: TfrxMemoView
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
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo15: TfrxMemoView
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
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo16: TfrxMemoView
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
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo18: TfrxMemoView
          Left = 396.850637800000000000
          Top = 7.779530000000001000
          Width = 359.055118110000000000
          Height = 18.897637800000000000
          Memo.UTF8W = (
            '[vNomeEmpresa]')
        end
        object Memo17: TfrxMemoView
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
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Height = 30.236240000000000000
        Top = 128.504020000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetCxSintetico."RIT_DT_ACAO"'
        object Memo8: TfrxMemoView
          Align = baClient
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
          Left = 3.779530000000000000
          Top = 7.000000000000000000
          Width = 151.181200000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Data Recebimento:')
          ParentFont = False
        end
        object frxDBDatasetCxSinteticoRIT_DT_ACAO: TfrxMemoView
          Left = 157.063080000000000000
          Top = 7.000000000000000000
          Width = 181.417440000000000000
          Height = 18.897650000000000000
          DataField = 'RIT_DT_ACAO'
          DataSet = frxdbdtstRel_Cx_Sintetico
          DataSetName = 'frxDBDatasetCxSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetCxSintetico."RIT_DT_ACAO"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        Height = 26.456710000000000000
        Top = 230.551330000000000000
        Width = 755.906000000000000000
        object Memo1: TfrxMemoView
          Align = baClient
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
          Left = 169.944960000000000000
          Top = 3.779529999999994000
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
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetCxSintetico."VALOR">,MasterData1)]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 71.811070000000000000
          Top = 3.779529999999994000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total do dia:')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 317.480520000000000000
        Width = 755.906000000000000000
        object frxDBDatasetCxSinteticoVALOR2: TfrxMemoView
          Left = 169.944960000000000000
          Top = 2.779530000000022000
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
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetCxSintetico."VALOR">,MasterData1)]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 71.811070000000000000
          Top = 2.220469999999978000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
        end
      end
    end
  end
  object frxrprtRel_Cx_Analitico: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 42475.445120902780000000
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
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 192.756030000000000000
        Width = 755.905999999999900000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRel_Cx_Analitico
        DataSetName = 'frxDBDatasetCxAnalitico'
        RowCount = 0
        object Memo29: TfrxMemoView
          Align = baClient
          Width = 755.905999999999900000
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
          Width = 755.905999999999900000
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
          Left = 3.779530000000000000
          Top = 1.661409999999989000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetCxAnalitico."RIT_DT_ACAO"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 75.590600000000000000
          Top = 1.661409999999989000
          Width = 467.527683540000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetCxAnalitico."REC_CLIENTE">] - [<frxDBDatasetCxAnal' +
              'itico."CLI_RSOCIAL_NOME">]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 548.630180000000000000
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetCxAnalitico."RIT_VALOR"]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 629.165740000000000000
          Top = 1.661409999999989000
          Width = 120.944960000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetCxAnalitico."EST_SIGLA">] - [<frxDBDatasetCxAnalit' +
              'ico."CID_NOME">]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 19.897650000000000000
        Top = 472.441250000000000000
        Width = 755.905999999999900000
        object Memo4: TfrxMemoView
          Top = 1.000000000000000000
          Height = 22.677180000000000000
          AutoWidth = True
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baRight
          Left = 680.315400000000000000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
        end
      end
      object Header1: TfrxHeader
        FillType = ftBrush
        Height = 105.826840000000000000
        Top = 18.897650000000000000
        Width = 755.905999999999900000
        object Memo1: TfrxMemoView
          Align = baWidth
          Top = 85.826840000000000000
          Width = 755.905999999999900000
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
          Left = 3.779530000000000000
          Top = 3.779530000000001000
          Width = 374.173470000000000000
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
          Left = 3.779530000000000000
          Top = 38.015770000000000000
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
        object Memo14: TfrxMemoView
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
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo15: TfrxMemoView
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
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo16: TfrxMemoView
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
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo17: TfrxMemoView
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
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo2: TfrxMemoView
          Left = 3.779530000000000000
          Top = 88.606370000000000000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt Recebido')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 75.590600000000000000
          Top = 88.606370000000000000
          Width = 467.527661570000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Cliente')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 548.630180000000000000
          Top = 88.606370000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Rcbo')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 629.165740000000000000
          Top = 88.606370000000000000
          Width = 120.944960000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Estado / Cidade')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 147.401670000000000000
        Width = 755.905999999999900000
        Condition = 'frxDBDatasetCxAnalitico."RIT_ESPECIE_MOEDA"'
        object frxDBDatasetCxAnaliticoRIT_ESPECIE_MOEDA: TfrxMemoView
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
          Memo.UTF8W = (
            '[frxDBDatasetCxAnalitico."RIT_ESPECIE_MOEDA"]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 3.779530000000000000
          Top = 2.000000000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Forma Pgto:')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 234.330860000000000000
        Width = 755.905999999999900000
        object Memo30: TfrxMemoView
          Align = baClient
          Width = 755.905999999999900000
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
          Left = 546.512060000000000000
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
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetCxAnalitico."RIT_VALOR">,MasterData1)]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 433.008040000000000000
          Top = 3.779529999999994000
          Width = 113.385900000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total da Forma Pgto:')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        Height = 131.677180000000000000
        Top = 317.480520000000000000
        Width = 755.905999999999900000
        object frxDBDatasetCxAnaliticoRIT_VALOR1: TfrxMemoView
          Left = 546.512111260000000000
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
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetCxAnalitico."RIT_VALOR">,MasterData1)]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 432.260050000000000000
          Top = 3.779530000000022000
          Width = 113.385900000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total do Per'#237'odo:')
          ParentFont = False
        end
        object Subreport1: TfrxSubreport
          Align = baWidth
          Top = 19.519479999999990000
          Width = 755.905999999999900000
          Height = 106.897650000000000000
          Page = frxrprtRel_Cx_Analitico.Page2
        end
        object Memo7: TfrxMemoView
          Top = 0.519479999999987300
          Width = 315.968503937007800000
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
      object MasterData2: TfrxMasterData
        FillType = ftBrush
        Height = 19.661410000000000000
        Top = 18.897650000000000000
        Width = 755.905999999999900000
        DataSet = frxdbdtstRel_Cx_Analitico_Forma_Pgto
        DataSetName = 'frxDBDatasetCxAnaliticoFormaPgto'
        RowCount = 0
        object Memo3: TfrxMemoView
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
          Top = 0.763760000000001300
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
          Memo.UTF8W = (
            '[frxDBDatasetCxAnaliticoFormaPgto."RIT_ESPECIE_MOEDA"]')
          ParentFont = False
        end
        object frxDBDatasetCxAnaliticoFormaPgtoRIT_VALOR: TfrxMemoView
          Align = baBottom
          Left = 199.905455670000000000
          Top = 0.763760000000001300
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
    Left = 488
    Top = 82
  end
  object frxdbdtstRel_Contas_Receber_Analitico: TfrxDBDataset
    UserName = 'frxDBDatasetRelContasReceberAnalitico'
    CloseDataSource = False
    FieldAliases.Strings = (
      'CLI_ID=CLI_ID'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'CLI_TELEFONE=CLI_TELEFONE'
      'REG_DESCRICAO=REG_DESCRICAO'
      'VDR_FANTASIA_APELIDO=VDR_FANTASIA_APELIDO'
      'REC_ID=REC_ID'
      'REC_TIPO=REC_TIPO'
      'REC_STATUS=REC_STATUS'
      'REC_SISTEMA=REC_SISTEMA'
      'REC_DOCUMENTO=REC_DOCUMENTO'
      'REC_DT_EMISSAO=REC_DT_EMISSAO'
      'REC_DT_VENCIMENTO=REC_DT_VENCIMENTO'
      'REC_VALOR=REC_VALOR'
      'VALOR_DOCUMENTO=VALOR_DOCUMENTO'
      'VALOR_ABERTO=VALOR_ABERTO'
      'VALOR_PAGO=VALOR_PAGO'
      'REC_TIPO_QUEBRA=REC_TIPO_QUEBRA'
      'REC_FORMA_PAGTO=REC_FORMA_PAGTO'
      'FPG_DESCRICAO=FPG_DESCRICAO'
      'RIT_DT_ACAO=RIT_DT_ACAO')
    DataSet = fdqryRel_Contas_Receber_Analitico
    BCDToCurrency = False
    Left = 488
    Top = 286
  end
  object frxrprtRel_Contas_Receber_Sintetico: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43332.579906898150000000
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
    object RelatorioContasReceberSintetico: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 104.677180000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo25: TfrxMemoView
          Left = 1.559060000000000000
          Top = 81.645640000000000000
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
        object Memo26: TfrxMemoView
          Top = 0.598330000000000600
          Width = 453.906000000000000000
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
        object Memo27: TfrxMemoView
          Align = baWidth
          Top = 34.834570000000000000
          Width = 755.906000000000000000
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
        object Memo28: TfrxMemoView
          Left = 1.559060000000000000
          Top = 64.850340000000010000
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
        object Memo29: TfrxMemoView
          Left = 153.519790000000000000
          Top = 64.850383940000000000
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
        object Memo30: TfrxMemoView
          Left = 66.590600000000000000
          Top = 64.850383940000000000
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
        object Memo31: TfrxMemoView
          Left = 194.315090000000000000
          Top = 64.850340000000010000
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
        object Memo32: TfrxMemoView
          Left = 55.795300000000000000
          Top = 85.188930000000000000
          Width = 289.133807010000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Nome do cliente')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 508.205010000000000000
          Top = 85.188930000000000000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Total')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 670.756325350000000000
          Top = 85.188930000000000000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Aberto')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 590.031850000000000000
          Top = 85.188930000000000000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Pago')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Left = 1.559060000000000000
          Top = 85.188930000000000000
          Width = 51.023622050000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          Left = 426.263157890000000000
          Top = 85.289571050000000000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Dcto')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 347.716760000000000000
          Top = 85.188930000000000000
          Width = 75.590548740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Telefone')
          ParentFont = False
        end
        object vNomeEmpresa: TfrxMemoView
          Left = 501.000000000000000000
          Top = 0.102350000000001300
          Width = 253.370130000000000000
          Height = 30.236240000000000000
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
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 185.196970000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRel_Contas_Receber_Sintetico
        DataSetName = 'frxDBDatasetRelContasReceberSintetico'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberSintetico."VALOR_DOCUMENTO"]')
          ParentFont = False
        end
        object frxDBDatasetRelContasReceberSinteticoVALOR_ABERTO: TfrxMemoView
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
          HAlign = haRight
          Highlight.Font.Charset = DEFAULT_CHARSET
          Highlight.Font.Color = clRed
          Highlight.Font.Height = -11
          Highlight.Font.Name = 'Arial'
          Highlight.Font.Style = []
          Highlight.Condition = '<frxDBDatasetRelContasReceberSintetico."VALOR_ABERTO"> > 0'
          Highlight.FillType = ftBrush
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberSintetico."VALOR_ABERTO"]')
          ParentFont = False
        end
        object frxDBDatasetRelContasReceberSinteticoVALOR_PAGO: TfrxMemoView
          Left = 590.031850000000000000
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberSintetico."VALOR_PAGO"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 1.559060000000000000
          Top = 3.779529999999994000
          Width = 51.023622050000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberSintetico."CLI_ID"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 426.263157890000000000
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberSintetico."REC_VALOR"]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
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
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberSintetico."CLI_TELEFONE"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 313.700990000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          Top = 1.000000000000000000
          Height = 22.677180000000000000
          AutoWidth = True
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 268.346630000000000000
        Width = 755.906000000000000000
        object Memo9: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."VALOR_DOCUMENTO">,M' +
              'asterData1)]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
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
          HAlign = haRight
          Highlight.Font.Charset = DEFAULT_CHARSET
          Highlight.Font.Color = clRed
          Highlight.Font.Height = -11
          Highlight.Font.Name = 'Arial'
          Highlight.Font.Style = []
          Highlight.Condition = '<frxDBDatasetRelContasReceberSintetico."VALOR_ABERTO"> > 0'
          Highlight.FillType = ftBrush
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."VALOR_ABERTO">,Mast' +
              'erData1)]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."VALOR_PAGO">,Master' +
              'Data1)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 329.810987010000000000
          Top = 3.779530000000022000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Totalizadores:')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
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
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43332.581659930550000000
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
      '      memoForma.Font.Color := clRed;          '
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
      '      memoForma.Font.Color := clBlack;          '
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
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 404.409710000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          Top = 1.000000000000000000
          Width = 464.882190000001000000
          Height = 15.118120000000000000
          AutoWidth = True
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baRight
          Left = 680.315400000000000000
          Top = 2.000000000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 230.551330000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRel_Contas_Receber_Analitico
        DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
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
        object memoCodRecbto: TfrxMemoView
          Left = 59.724490000000000000
          Top = 3.779529999999937000
          Width = 68.031540000000010000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_ID"]')
        end
        object memoCodDcto: TfrxMemoView
          Left = 129.874150000000000000
          Top = 3.779529999999937000
          Width = 60.472428740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_DOCUMENTO"]')
          ParentFont = False
        end
        object memoDtEmissao: TfrxMemoView
          Left = 192.023810000000000000
          Top = 3.779529999999937000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_DT_EMISSAO"]')
          ParentFont = False
        end
        object memoVencimento: TfrxMemoView
          Left = 253.953000000000000000
          Top = 3.779529999999937000
          Width = 60.472440940000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_DT_VENCIMENTO"]')
          ParentFont = False
        end
        object memoVlrTotal: TfrxMemoView
          Left = 390.323130000000000000
          Top = 3.779529999999994000
          Width = 71.811023620000000000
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."VALOR_DOCUMENTO"]')
          ParentFont = False
        end
        object memoVlrAberto: TfrxMemoView
          Left = 537.740570000000100000
          Top = 3.779529999999994000
          Width = 71.811023620000000000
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."VALOR_ABERTO"]')
          ParentFont = False
        end
        object memoVlrPago: TfrxMemoView
          Left = 464.354670000000000000
          Top = 3.779529999999937000
          Width = 71.811023620000000000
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."VALOR_PAGO"]')
          ParentFont = False
        end
        object memoStatus: TfrxMemoView
          Left = 1.000000000000000000
          Top = 3.779529999999994000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          OnBeforePrint = 'memoStatusOnBeforePrint'
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_STATUS"]')
        end
        object memoVlrDcto: TfrxMemoView
          Left = 316.000000000000000000
          Top = 3.779529999999994000
          Width = 71.811023620000000000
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_VALOR"]')
          ParentFont = False
        end
        object memoForma: TfrxMemoView
          Left = 612.000000000000000000
          Top = 3.779529999999937000
          Width = 109.850401020000000000
          Height = 15.118120000000000000
          DataField = 'FPG_DESCRICAO'
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."FPG_DESCRICAO"]')
        end
        object memoTipo: TfrxMemoView
          Left = 724.094981260000000000
          Top = 3.779529999999937000
          Width = 29.590548740000000000
          Height = 15.118120000000000000
          DataField = 'REC_SISTEMA'
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_SISTEMA"]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Height = 26.456710000000000000
        Top = 181.417440000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetRelContasReceberAnalitico."CLI_RSOCIAL_NOME"'
        object frxDBDatasetRelContasReceberAnaliticoCLI_RSOCIAL_NOME: TfrxMemoView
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
          Left = 3.000000000000000000
          Top = 5.779529999999994000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Cliente:')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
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
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."CLI_TELEFONE"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 543.645950000000000000
          Top = 5.779529999999994000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Telefone:')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 359.055350000000000000
        Width = 755.906000000000000000
        object Memo27: TfrxMemoView
          Left = 219.937190940000000000
          Top = 3.779530000000022000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Left = 390.323130000000000000
          Top = 3.779530000000022000
          Width = 71.811023620000000000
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
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_DOCUMENTO">,M' +
              'asterData1)]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 537.740570000000100000
          Top = 3.779530000000022000
          Width = 71.811023620000000000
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
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_ABERTO">,Mast' +
              'erData1)]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 464.354670000000000000
          Top = 3.779530000000022000
          Width = 71.811023620000000000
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
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_PAGO">,Master' +
              'Data1)]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 316.000000000000000000
          Top = 3.779530000000022000
          Width = 71.811023620000000000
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
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."REC_VALOR">,MasterD' +
              'ata1)]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 275.905690000000000000
        Width = 755.906000000000000000
        object Memo29: TfrxMemoView
          Align = baClient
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
          Left = 390.323130000000000000
          Top = 3.779529999999965000
          Width = 71.811023620000000000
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
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_DOCUMENTO">,M' +
              'asterData1)]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 537.740570000000100000
          Top = 3.779529999999965000
          Width = 71.811023620000000000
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
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_ABERTO">,Mast' +
              'erData1)]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 464.354670000000000000
          Top = 3.779529999999965000
          Width = 71.811023620000000000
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
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_PAGO">,Master' +
              'Data1)]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 219.937190940000000000
          Top = 3.779529999999965000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total do Cliente:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo34: TfrxMemoView
          Left = 316.000000000000000000
          Top = 3.779529999999965000
          Width = 71.811023620000000000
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
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."REC_VALOR">,MasterD' +
              'ata1)]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 103.677180000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo1: TfrxMemoView
          Align = baBottom
          Top = 81.000000000000000000
          Width = 753.811023620000000000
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
          Left = 1.559060000000000000
          Top = 1.102350000000001000
          Width = 517.795610000000000000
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
          Top = 32.338590000000010000
          Width = 752.795610000000000000
          Height = 34.015770000000010000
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
          Top = 65.354360000000000000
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
          Top = 65.354403940000000000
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
          Top = 65.354403940000000000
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
          Left = 523.441481890000000000
          Top = 1.102350000000001000
          Width = 230.244048110000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 194.315090000000000000
          Top = 65.354360000000000000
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
          Left = 1.000000000000000000
          Top = 85.252010000000000000
          Width = 56.692950000000010000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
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
        object Memo8: TfrxMemoView
          Left = 59.724490000000000000
          Top = 85.252010000000000000
          Width = 68.031540000000010000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'd. Recbto')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 129.874150000000000000
          Top = 85.252010000000000000
          Width = 60.472428740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'd. Dcto')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 192.023810000000000000
          Top = 85.252010000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Emiss'#227'o')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 253.953000000000000000
          Top = 85.252010000000000000
          Width = 60.472440940000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Vcto')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 390.323130000000000000
          Top = 85.252010000000000000
          Width = 71.811023620000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Total')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 537.740570000000100000
          Top = 85.252010000000000000
          Width = 71.811023620000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Aberto')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 464.354670000000000000
          Top = 85.252010000000000000
          Width = 71.811023620000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Pago')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 316.000000000000000000
          Top = 85.252010000000000000
          Width = 71.811023620000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Dcto')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 612.000000000000000000
          Top = 85.252010000000000000
          Width = 109.850401020000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Forma Pgto')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          Left = 724.094981260000000000
          Top = 85.204700000000000000
          Width = 29.590548740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Tipo')
          ParentFont = False
        end
      end
    end
  end
  object fdqryRel_Contas_Receber_Analitico: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecebimento
    SQL.Strings = (
      ' select distinct'
      
        '     tb_cliente.cli_id,                                         ' +
        '                    '
      
        '     tb_cliente.cli_rsocial_nome,                               ' +
        '                    '
      
        '     tb_cliente.cli_telefone,                                   ' +
        '                    '
      
        '     tb_regiao.reg_descricao,                                   ' +
        '                    '
      
        '     tb_vendedor.vdr_fantasia_apelido,                          ' +
        '                    '
      
        '     tb_recebimento.rec_id,                                     ' +
        '                    '
      
        '     case tb_recebimento.rec_tipo when '#39'DP'#39' then '#39'D'#201'BITO'#39'       ' +
        '                '
      
        '                                  when '#39'CR'#39' then '#39'CR'#201'DITO'#39'      ' +
        '                '
      
        '                                  when '#39'JR'#39' then '#39'JUROS'#39'        ' +
        '                '
      
        '                                  end as rec_tipo,              ' +
        '                    '
      
        '     case tb_recebimento.rec_status when '#39'AB'#39' then '#39'ABERTO'#39'     ' +
        '                '
      
        '                                    when '#39'BX'#39' then '#39'BAIXADO'#39'    ' +
        '                '
      
        '                                    when '#39'PB'#39' then '#39'PARC.BX'#39'    ' +
        '                '
      
        '                                    when '#39'PC'#39' then '#39'PG.CC'#39'      ' +
        '                '
      
        '                                    when '#39'BL'#39' then '#39'BOLETO'#39'     ' +
        '                '
      
        '                                    when '#39'BN'#39' then '#39'NEGOCIADO'#39'  ' +
        '                '
      
        '                                    end as rec_status,          ' +
        '                    '
      
        '    case tb_recebimento.rec_sistema when '#39'S'#39' then '#39'SIM'#39'         ' +
        '                '
      
        '                                    else '#39'NAO'#39'                  ' +
        '                  '
      
        '                                   end as rec_sistema,          ' +
        '                    '
      
        '     tb_recebimento.rec_documento,                              ' +
        '                    '
      
        '     tb_recebimento.rec_dt_emissao,                             ' +
        '                    '
      
        '     tb_recebimento.rec_dt_vencimento,                          ' +
        '                    '
      
        '     tb_recebimento.rec_valor,                                  ' +
        '                    '
      
        '       (coalesce(tb_recebimento.rec_valor, 0)                   ' +
        '                    '
      
        '         - coalesce(tb_recebimento.rec_valor_desc_cartao, 0)    ' +
        '                    '
      
        '         - coalesce(tb_recebimento.rec_valor_desconto, 0)       ' +
        '                    '
      
        '         + coalesce(tb_recebimento.rec_valor_acrescimo, 0)      ' +
        '                    '
      
        '         + coalesce(iif(tb_recebimento.rec_cobrar_juros = '#39'S'#39' an' +
        'd :DataBase > tb_recebimento.rec_dt_vencimento, coalesce(tb_rece' +
        'bimento.rec_valor_multa, 0) +  '
      
        '                 (select coalesce(valor_juros, 0) from sp_rec_ju' +
        'ros_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, :D' +
        'ataBase)), 0), 0)  '
      
        '         + (coalesce(tb_recebimento.rec_valor_juros, 0)         ' +
        '                  ) '
      
        '        ) as VALOR_DOCUMENTO,                                   ' +
        '                     '
      
        '     ((select coalesce(valor_aberto, 0) from sp_recebimento_aber' +
        'to(tb_recebimento.rec_empresa, tb_recebimento.rec_id, :DataBase)' +
        ')) as VALOR_ABERTO,  '
      
        '     (select SUM(COALESCE(tb_rec_item.rit_valor, 0)) VALOR from ' +
        'tb_recebimento_item tb_rec_item                                 ' +
        '             '
      
        '              where                                             ' +
        '                                                                ' +
        '                     '
      
        '                (                                               ' +
        '                                                                ' +
        '                     '
      
        '                   (tb_rec_item.rit_empresa = :rec_empresa)     ' +
        '                                                                ' +
        '             '
      
        '                and                                             ' +
        '                                                                ' +
        '                     '
      
        '                   (tb_rec_item.rit_recebimento = tb_recebimento' +
        '.rec_id)                                                        ' +
        '             '
      
        '                and                                             ' +
        '                                                                ' +
        '                     '
      
        '                  (tb_rec_item.rit_acao = '#39'RC'#39')                 ' +
        '                                                                ' +
        '           '
      
        '                )) as VALOR_PAGO,                               ' +
        '                                                                ' +
        '                     '
      
        '     case :Tipo_Quebra when '#39'CLIENTE'#39'       then tb_recebimento.' +
        'rec_cliente || '#39' - '#39' || tb_cliente.cli_rsocial_nome || '#39'  Telefo' +
        'ne: '#39' || tb_cliente.cli_telefone         '
      
        '                       when '#39'EMISSAO'#39'       then tb_recebimento.' +
        'rec_dt_emissao                           '
      
        '                       when '#39'VENCIMENTO'#39'    then tb_recebimento.' +
        'rec_dt_vencimento                        '
      
        '                       when '#39'VENDEDOR'#39'      then tb_vendedor.vdr' +
        '_fantasia_apelido                        '
      
        '                       when '#39'REGIAO'#39'        then tb_regiao.reg_d' +
        'escricao                                 '
      
        '                       when '#39'GRUPO CLIENTE'#39' then tb_cliente_grup' +
        'o.clig_descricao                         '
      
        '                       when '#39'LIQUIDA'#199#195'O'#39'    then (select first 1' +
        ' tb_rec_liquidacao.rit_dt_acao from tb_recebimento_item tb_rec_l' +
        'iquidacao '
      
        '                                                  where         ' +
        '                                                                ' +
        '            '
      
        '                                                  ((tb_rec_liqui' +
        'dacao.rit_empresa = :rec_empresa)                               ' +
        '            '
      
        '                                                  and           ' +
        '                                                                ' +
        '            '
      
        '                                                  (tb_rec_liquid' +
        'acao.rit_recebimento = tb_recebimento.rec_id)                   ' +
        '            '
      
        '                                                  and           ' +
        '                                                                ' +
        '            '
      
        '                                                  (tb_rec_liquid' +
        'acao.rit_acao <> '#39'IN'#39'))                                         ' +
        '          '
      
        '                                                  order by tb_re' +
        'c_liquidacao.rit_sequencial desc)                               ' +
        '            '
      
        '     end as rec_tipo_quebra,                                    ' +
        '                                           '
      
        '     tb_recebimento.rec_forma_pagto,                            ' +
        '                                           '
      
        '     (tb_recebimento.rec_forma_pagto || '#39' - '#39' || tb_forma_pagto.' +
        'fpg_descricao) as fpg_descricao,         '
      
        '     (select first 1 tb_rec_data.rit_dt_acao from tb_recebimento' +
        '_item tb_rec_data                          '
      
        '      where                                                     ' +
        '                                           '
      
        '      ((tb_rec_data.rit_empresa = :rec_empresa)                 ' +
        '                                           '
      
        '      and                                                       ' +
        '                                           '
      
        '      (tb_rec_data.rit_recebimento = tb_recebimento.rec_id)     ' +
        '                                           '
      
        '      and                                                       ' +
        '                                           '
      
        '      (tb_rec_data.rit_acao <> '#39'IN'#39'))                           ' +
        '                                         '
      
        '      order by tb_rec_data.rit_sequencial desc) as rit_dt_acao  ' +
        '   '
      'from tb_recebimento'
      
        '   left outer join tb_cliente on (tb_recebimento.rec_cliente = t' +
        'b_cliente.cli_id)'
      
        '   left outer join tb_vendedor on (tb_cliente.cli_vendedor = tb_' +
        'vendedor.vdr_id)'
      
        '   left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regi' +
        'ao.reg_id)'
      
        '   left outer join tb_cliente_grupo on (tb_cliente.cli_grupo = t' +
        'b_cliente_grupo.clig_id)'
      
        '   left outer join tb_forma_pagto on (tb_recebimento.rec_forma_p' +
        'agto = tb_forma_pagto.fpg_id)   '
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and'
      '       (tb_recebimento.rec_tipo <> '#39'CR'#39')'
      '   )'
      
        '   order by tb_cliente.cli_rsocial_nome, tb_recebimento.rec_id d' +
        'esc')
    Left = 488
    Top = 235
    ParamData = <
      item
        Name = 'DATABASE'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TIPO_QUEBRA'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 10
        Value = Null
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
    object fdqryRel_Contas_Receber_AnaliticoCLI_TELEFONE: TStringField
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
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
      Size = 9
    end
    object fdqryRel_Contas_Receber_AnaliticoREC_SISTEMA: TStringField
      FieldName = 'REC_SISTEMA'
      Origin = 'REC_SISTEMA'
      Required = True
      FixedChar = True
      Size = 3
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
    object fdqryRel_Contas_Receber_AnaliticoREC_VALOR: TBCDField
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      Precision = 18
      Size = 2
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
    object fdqryRel_Contas_Receber_AnaliticoREC_TIPO_QUEBRA: TStringField
      FieldName = 'REC_TIPO_QUEBRA'
      Origin = 'REC_TIPO_QUEBRA'
      Size = 146
    end
    object fdqryRel_Contas_Receber_AnaliticoREC_FORMA_PAGTO: TIntegerField
      FieldName = 'REC_FORMA_PAGTO'
      Origin = 'REC_FORMA_PAGTO'
    end
    object fdqryRel_Contas_Receber_AnaliticoFPG_DESCRICAO: TStringField
      FieldName = 'FPG_DESCRICAO'
      Origin = 'FPG_DESCRICAO'
      Size = 114
    end
    object fdqryRel_Contas_Receber_AnaliticoRIT_DT_ACAO: TDateField
      FieldName = 'RIT_DT_ACAO'
      Origin = 'RIT_DT_ACAO'
    end
  end
  object frxrprtRel_Contas_Rec_Analitico_quebra: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43762.638892129630000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;      '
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
      '      memoVlrDcto.Font.Color := clRed;'
      '      memoVlrTotal.Font.Color := clRed;          '
      '      memoVlrAberto.Font.Color := clRed;  '
      '      memoVlrPago.Font.Color := clRed;'
      '      memoCliente.Font.Color := clRed;'
      '      memoVendedor.Font.Color := clRed;'
      '      memoSistema.Font.Color := clRed;'
      '      memoDtPgto.Font.Color := clRed;          '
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
      '      memoVendedor.Font.Color := clBlack;'
      '      memoSistema.Font.Color := clBlack;'
      
        '      memoDtPgto.Font.Color := clBlack;                         ' +
        '     '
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
      '  if <vQuebra> = '#39'CLIENTE'#39' then'
      '  begin'
      '    memoQuebra.Visible := True;                 '
      
        '    memoQuebra.Text := '#39'CLIENTE: '#39' + <frxDBDatasetRelContasReceb' +
        'erAnalitico."REC_TIPO_QUEBRA">;'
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
      '  end;  '
      'end;'
      ''
      'begin'
      '  '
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
      end
      item
        Name = 'vNomeEmpresa'
        Value = ''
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
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 245.669450000000000000
        Width = 1084.725110000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRel_Contas_Receber_Analitico
        DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 1084.725110000000000000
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
          Left = 57.252010000000000000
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
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_TIPO"]')
          ParentFont = False
        end
        object memoCodRecbto: TfrxMemoView
          Left = 111.724490000000000000
          Top = 3.779529999999994000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_ID"]')
        end
        object memoCodDcto: TfrxMemoView
          Left = 181.874150000000000000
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_DOCUMENTO"]')
          ParentFont = False
        end
        object memoDtEmissao: TfrxMemoView
          Left = 256.023810000000000000
          Top = 3.779529999999994000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_DT_EMISSAO"]')
          ParentFont = False
        end
        object memoVencimento: TfrxMemoView
          Left = 317.953000000000000000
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
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_DT_VENCIMENTO"]')
          ParentFont = False
        end
        object memoVlrAberto: TfrxMemoView
          Left = 703.401980000000000000
          Top = 3.779529999999994000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataField = 'VALOR_ABERTO'
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."VALOR_ABERTO"]')
          ParentFont = False
        end
        object memoVlrPago: TfrxMemoView
          Left = 621.913730000000000000
          Top = 3.779529999999994000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataField = 'VALOR_PAGO'
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."VALOR_PAGO"]')
          ParentFont = False
        end
        object memoStatus: TfrxMemoView
          Left = 2.000000000000000000
          Top = 3.779529999999994000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          OnBeforePrint = 'memoStatusOnBeforePrint'
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_STATUS"]')
        end
        object MemoCliente: TfrxMemoView
          Left = 785.000000000000000000
          Top = 3.779529999999994000
          Width = 195.401555280000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetRelContasReceberAnalitico."CLI_ID">] - [<frxDBData' +
              'setRelContasReceberAnalitico."CLI_RSOCIAL_NOME">]')
          ParentFont = False
        end
        object MemoVendedor: TfrxMemoView
          Left = 982.000000000000000000
          Top = 3.779529999999994000
          Width = 69.921257400000000000
          Height = 15.118120000000000000
          DataField = 'VDR_FANTASIA_APELIDO'
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."VDR_FANTASIA_APELIDO"]')
          ParentFont = False
        end
        object memoVlrTotal: TfrxMemoView
          Left = 540.472790000000000000
          Top = 3.779529999999994000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataField = 'VALOR_DOCUMENTO'
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."VALOR_DOCUMENTO"]')
          ParentFont = False
        end
        object memoSistema: TfrxMemoView
          Left = 1054.000000000000000000
          Top = 4.007730000000010000
          Width = 30.236239999999990000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_SISTEMA"]')
          ParentFont = False
        end
        object memoDtPgto: TfrxMemoView
          Left = 387.850650000000000000
          Top = 3.779529999999994000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          DataField = 'RIT_DT_ACAO'
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."RIT_DT_ACAO"]')
          ParentFont = False
        end
        object memoVlrDcto: TfrxMemoView
          Left = 458.323130000000000000
          Top = 3.779529999999994000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataField = 'REC_VALOR'
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberAnalitico."REC_VALOR"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 419.527830000000000000
        Width = 1084.725110000000000000
        object Memo4: TfrxMemoView
          Top = 1.000000000000000000
          Height = 18.897650000000000000
          AutoWidth = True
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baClient
          Width = 1084.725110000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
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
        Height = 22.677180000000000000
        Top = 374.173470000000000000
        Width = 1084.725110000000000000
        OnBeforePrint = 'ReportSummary1OnBeforePrint'
        object Memo28: TfrxMemoView
          Align = baClient
          Width = 1084.725110000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object mmTotalGeral: TfrxMemoView
          Left = 540.472790000000000000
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
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_DOCUMENTO">,M' +
              'asterData1)]')
          ParentFont = False
        end
        object mmTotalGeralAberto: TfrxMemoView
          Left = 703.401980000000000000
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
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_ABERTO">,Mast' +
              'erData1)]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 621.913730000000000000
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
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_PAGO">,Master' +
              'Data1)]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 361.393940000000000000
          Top = 3.779530000000022000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 458.323130000000000000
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
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."REC_VALOR">,MasterD' +
              'ata1)]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 291.023810000000000000
        Width = 1084.725110000000000000
        OnBeforePrint = 'GroupFooter1OnBeforePrint'
        object Memo29: TfrxMemoView
          Align = baClient
          Width = 1084.725110000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object mmTotQuebra: TfrxMemoView
          Left = 540.472790000000000000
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
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_DOCUMENTO">,M' +
              'asterData1)]')
          ParentFont = False
        end
        object mmTotQuebraAberto: TfrxMemoView
          Left = 703.401980000000000000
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
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_ABERTO">,Mast' +
              'erData1)]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 621.913730000000000000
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
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."VALOR_PAGO">,Master' +
              'Data1)]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 361.393940000000000000
          Top = 3.779530000000022000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Totalizadores:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 458.323130000000000000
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
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberAnalitico."REC_VALOR">,MasterD' +
              'ata1)]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Height = 22.495980000000000000
        Top = 200.315090000000000000
        Width = 1084.725110000000000000
        OnBeforePrint = 'GroupHeader1OnBeforePrint'
        Condition = 'frxDBDatasetRelContasReceberAnalitico."REC_TIPO_QUEBRA"'
        object MemoQuebra: TfrxMemoView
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
          ParentFont = False
        end
        object MemoQuebraVcto: TfrxMemoView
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
          Memo.UTF8W = (
            
              'Data Vencimento: [<frxDBDatasetRelContasReceberAnalitico."REC_DT' +
              '_VENCIMENTO">]')
          ParentFont = False
        end
        object MemoQuebraEmissao: TfrxMemoView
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
          Memo.UTF8W = (
            
              'Data Emiss'#227'o: [frxDBDatasetRelContasReceberAnalitico."REC_DT_EMI' +
              'SSAO"]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 122.078754800000000000
        Top = 18.897650000000000000
        Width = 1084.725110000000000000
        object Memo34: TfrxMemoView
          Align = baLeft
          Top = 100.134046220000000000
          Width = 1084.725110000000000000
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
          Top = 1.322820000000000000
          Width = 1042.732530000000000000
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
        object Memo36: TfrxMemoView
          Align = baLeft
          Top = 57.212586220000010000
          Width = 1042.732530000000000000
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
        object Memo37: TfrxMemoView
          Left = 1.000000000000000000
          Top = 79.212586220000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 196.960730000000000000
          Top = 79.212630160000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 66.031540000000000000
          Top = 79.212630160000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 237.756030000000000000
          Top = 79.212586220000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Left = 379.512370000000000000
          Top = 79.212586220000000000
          Width = 118.165430000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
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
          Left = 2.000000000000000000
          Top = 104.212586220000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Status')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          Left = 57.252010000000000000
          Top = 104.212586220000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Tipo')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          Left = 111.724490000000000000
          Top = 104.212586220000000000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'd. Recbto')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          Left = 181.874150000000000000
          Top = 104.212586220000000000
          Width = 71.811018740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'd. Dcto')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          Left = 256.023810000000000000
          Top = 104.212586220000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Emiss'#227'o')
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          Left = 317.953000000000000000
          Top = 104.212586220000000000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Vcto')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          Left = 703.401980000000000000
          Top = 104.212586220000000000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Aberto')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          Left = 621.913730000000000000
          Top = 104.212586220000000000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Pago')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          Left = 785.000000000000000000
          Top = 104.212586220000000000
          Width = 195.401555280000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Raz'#227'o Social')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          Left = 982.000000000000000000
          Top = 104.212586220000000000
          Width = 69.921257400000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Vendedor')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          Left = 458.323130000000000000
          Top = 104.212586220000000000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Dcto')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 1054.000000000000000000
          Top = 104.212586220000000000
          Width = 30.236239999999990000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Mod.')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 387.850650000000000000
          Top = 104.212586220000000000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Pgto')
          ParentFont = False
        end
        object vNomeEmpresa: TfrxMemoView
          Top = 32.881880000000000000
          Width = 1043.150280000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Empresa: [vNomeEmpresa]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 540.472790000000000000
          Top = 104.212586220000000000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Total')
          ParentFont = False
        end
      end
    end
  end
  object frxrprtRel_Contas_Receber_Sintetico_Quebra: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43332.575243750000000000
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
        'rSintetico."REC_TIPO_QUEBRA">'
      '  else                        '
      '  if <vQuebra> = '#39'CLIENTE'#39' then'
      
        '    memoQuebra.Text := '#39'CLIENTE: '#39' + <frxDBDatasetRelContasReceb' +
        'erSintetico."REC_TIPO_QUEBRA">'
      '  else                        '
      '  if <vQuebra> = '#39'EMISSAO'#39' then'
      
        '    memoQuebra.Text := '#39'EMISS'#195'O: '#39' + <frxDBDatasetRelContasReceb' +
        'erSintetico."REC_TIPO_QUEBRA">'
      '  else                        '
      '  if <vQuebra> = '#39'VENCIMENTO'#39' then'
      
        '    memoQuebra.Text := '#39'VENCIMENTO: '#39' + <frxDBDatasetRelContasRe' +
        'ceberSintetico."REC_TIPO_QUEBRA">'
      '  else                        '
      '  if <vQuebra> = '#39'GRUPO CLIENTE'#39' then'
      
        '    memoQuebra.Text := '#39'GRUPO CLIENTE: '#39' + <frxDBDatasetRelConta' +
        'sReceberSintetico."REC_TIPO_QUEBRA">;  '
      'end;'
      ''
      'procedure MemoTituloOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if <vQuebra> = '#39'VENDEDOR'#39' then'
      '    memoTitulo.Text := '#39'Regi'#227'o'#39'                          '
      '  else                      '
      '  if <vQuebra> = '#39'REGIAO'#39' then'
      '    memoTitulo.Text := '#39'Vendedor'#39
      '  else'
      '    memoTitulo.Text := '#39'Vendedor'#39';                   '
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
        'R_FANTASIA_APELIDO">'
      '  else'
      
        '    memoDados.Text := <frxDBDatasetRelContasReceberSintetico."VD' +
        'R_FANTASIA_APELIDO">;      '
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
    object RelContasReceberSinteticoQuebra: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 101.669291340000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo1: TfrxMemoView
          Align = baWidth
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
          Top = 0.102350000000001300
          Width = 491.906000000000000000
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
          Align = baWidth
          Top = 34.338590000000010000
          Width = 755.906000000000000000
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
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo15: TfrxMemoView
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
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo16: TfrxMemoView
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
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo17: TfrxMemoView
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
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo2: TfrxMemoView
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
          Memo.UTF8W = (
            'Nome do cliente')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Total')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Aberto')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Pago')
          ParentFont = False
        end
        object MemoTitulo: TfrxMemoView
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
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo26: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Dcto')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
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
          HAlign = haCenter
          Memo.UTF8W = (
            'Telefone')
          ParentFont = False
        end
        object vNomeEmpresa: TfrxMemoView
          Left = 516.000000000000000000
          Top = 0.102350000000001300
          Width = 238.370130000000000000
          Height = 30.236240000000000000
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
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 226.771800000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRel_Contas_Receber_Sintetico
        DataSetName = 'frxDBDatasetRelContasReceberSintetico'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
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
          Left = 0.559060000000000000
          Top = 3.779529999999994000
          Width = 258.897567010000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              '[frxDBDatasetRelContasReceberSintetico."CLI_ID"] - [<frxDBDatase' +
              'tRelContasReceberSintetico."CLI_RSOCIAL_NOME">]')
          ParentFont = False
        end
        object frxDBDatasetRelContasReceberSinteticoVALOR_DOCUMENTO: TfrxMemoView
          Left = 523.205010000000000000
          Top = 3.779529999999994000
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberSintetico."VALOR_DOCUMENTO"]')
          ParentFont = False
        end
        object frxDBDatasetRelContasReceberSinteticoVALOR_ABERTO: TfrxMemoView
          Left = 677.740570000000000000
          Top = 3.779529999999994000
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
          HAlign = haRight
          Highlight.Font.Charset = DEFAULT_CHARSET
          Highlight.Font.Color = clRed
          Highlight.Font.Height = -11
          Highlight.Font.Name = 'Arial'
          Highlight.Font.Style = []
          Highlight.Condition = '<frxDBDatasetRelContasReceberSintetico."VALOR_ABERTO"> > 0'
          Highlight.FillType = ftBrush
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberSintetico."VALOR_ABERTO"]')
          ParentFont = False
        end
        object frxDBDatasetRelContasReceberSinteticoVALOR_PAGO: TfrxMemoView
          Left = 600.709030000000000000
          Top = 3.779529999999994000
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberSintetico."VALOR_PAGO"]')
          ParentFont = False
        end
        object MemoDados: TfrxMemoView
          Left = 341.000000000000000000
          Top = 3.779529999999994000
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
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo3: TfrxMemoView
          Left = 444.210526320000000000
          Top = 3.779529999999994000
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberSintetico."REC_VALOR"]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 262.787570000000000000
          Top = 3.779529999999994000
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
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRelContasReceberSintetico."CLI_TELEFONE"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 400.630180000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          Top = 1.000000000000000000
          Height = 22.677180000000000000
          AutoWidth = True
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 355.275820000000000000
        Width = 755.906000000000000000
        object Memo25: TfrxMemoView
          Align = baClient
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
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."VALOR_DOCUMENTO">,M' +
              'asterData1)]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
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
          HAlign = haRight
          Highlight.Font.Charset = DEFAULT_CHARSET
          Highlight.Font.Color = clRed
          Highlight.Font.Height = -11
          Highlight.Font.Name = 'Arial'
          Highlight.Font.Style = []
          Highlight.Condition = '<frxDBDatasetRelContasReceberSintetico."VALOR_ABERTO"> > 0'
          Highlight.FillType = ftBrush
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."VALOR_ABERTO">,Mast' +
              'erData1)]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."VALOR_PAGO">,Master' +
              'Data1)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 347.559060000000000000
          Top = 3.779530000000022000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."REC_VALOR">,MasterD' +
              'ata1)]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 181.417440000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'GroupHeader1OnBeforePrint'
        Condition = 'frxDBDatasetRelContasReceberSintetico."REC_TIPO_QUEBRA"'
        object MemoQuebra: TfrxMemoView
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
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Align = baClient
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
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 272.126160000000000000
        Width = 755.906000000000000000
        object Memo11: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."VALOR_DOCUMENTO">,M' +
              'asterData1)]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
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
          HAlign = haRight
          Highlight.Font.Charset = DEFAULT_CHARSET
          Highlight.Font.Color = clRed
          Highlight.Font.Height = -11
          Highlight.Font.Name = 'Arial'
          Highlight.Font.Style = []
          Highlight.Condition = '<frxDBDatasetRelContasReceberSintetico."VALOR_ABERTO"> > 0'
          Highlight.FillType = ftBrush
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."VALOR_ABERTO">,Mast' +
              'erData1)]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelContasReceberSintetico."VALOR_PAGO">,Master' +
              'Data1)]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 347.559060000000000000
          Top = 3.779530000000022000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Totalizadores:')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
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
        '.rit_acao = '#39'IN'#39'))'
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
      
        '   left outer join tb_vendedor on (tb_recebimento.rec_vendedor =' +
        ' tb_vendedor.vdr_id)'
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
      
        '   left outer join tb_vendedor on (tb_recebimento.rec_vendedor =' +
        ' tb_vendedor.vdr_id)'
      
        '   left outer join tb_cliente on (tb_recebimento.rec_cliente = t' +
        'b_cliente.cli_id)'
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
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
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
    Active = True
    FieldDefs = <
      item
        Name = 'PRO_EMPRESA'
        DataType = ftString
        Size = 255
      end
      item
        Name = 'PRO_EMPRESA_DADOS'
        DataType = ftMemo
      end
      item
        Name = 'PRO_EMPRESA_CNPJ'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'PRO_EMPRESA_RAZAO'
        DataType = ftString
        Size = 255
      end
      item
        Name = 'PRO_ORDEM'
        DataType = ftInteger
      end
      item
        Name = 'PRO_DOCUMENTO'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'PRO_NUMERO_VENDA'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'PRO_DT_EMISSAO'
        DataType = ftDate
      end
      item
        Name = 'PRO_DT_VENCIMENTO'
        DataType = ftDate
      end
      item
        Name = 'PRO_VALOR'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'PRO_EXTENSO'
        DataType = ftMemo
      end
      item
        Name = 'PRO_SACADO'
        DataType = ftString
        Size = 255
      end
      item
        Name = 'PRO_CNPJ_CPF_SACADO'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'PRO_END_SACADO'
        DataType = ftString
        Size = 255
      end
      item
        Name = 'PRO_BAI_SACADO'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'PRO_CID_SACADO'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'PRO_EST_SACADO'
        DataType = ftString
        Size = 2
      end
      item
        Name = 'PRO_CEP_SACADO'
        DataType = ftString
        Size = 10
      end
      item
        Name = 'PRO_TEL_SACADO'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'PRO_VENDEDOR'
        DataType = ftString
        Size = 50
      end>
    IndexDefs = <
      item
        Name = 'fdmPromissoriasIndex1'
        Fields = 'PRO_ORDEM'
      end>
    Indexes = <
      item
        Active = True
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
      
        '    ( coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_recebi' +
        'mento.rec_valor_desc_cartao, 0)- coalesce(tb_recebimento.rec_val' +
        'or_desconto, 0) + coalesce(tb_recebimento.rec_valor_acrescimo, 0' +
        ') ) as VALOR_DOCUMENTO,'
      '    tb_recebimento.rec_vendedor,'
      '    tb_vendedor.vdr_fantasia_apelido'
      'from tb_recebimento'
      
        '   left outer join tb_vendedor on (tb_recebimento.rec_vendedor =' +
        ' tb_vendedor.vdr_id)'
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_id = :rec_id)'
      '   and '
      '      (tb_recebimento.rec_status = '#39'AB'#39')'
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
  end
  object frxImprimir_Promissoria: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 42600.726432592600000000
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
        Value = ''
      end
      item
        Name = 'vDadosEmpresa'
        Value = ''
      end
      item
        Name = 'vRazaoSocial'
        Value = ''
      end
      item
        Name = 'vCNPJ'
        Value = ''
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
    object RelPromissorias: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      Orientation = poLandscape
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 256
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      Duplex = dmSimplex
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 542.362204720000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstPromissorias
        DataSetName = 'frxDBDatasetPromissorias'
        RowCount = 0
        object Memo2: TfrxMemoView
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
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_EMPRESA"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmDadosEmpresa: TfrxMemoView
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
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_EMPRESA_DADOS"]')
          ParentFont = False
        end
        object frxDBDatasetPromissoriasREC_DT_VENCIMENTO: TfrxMemoView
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
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_DT_VENCIMENTO"]')
          ParentFont = False
        end
        object frxDBDatasetPromissoriasVALOR_DOCUMENTO: TfrxMemoView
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
          HAlign = haCenter
          Memo.UTF8W = (
            'R$[frxDBDatasetPromissorias."PRO_VALOR"]')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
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
          Memo.UTF8W = (
            'Documento:')
          ParentFont = False
        end
        object frxDBDatasetPromissoriasREC_DOCUMENTO1: TfrxMemoView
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
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_DOCUMENTO"]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            'Venda:')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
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
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_NUMERO_VENDA"]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            'Emiss'#227'o:')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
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
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_DT_EMISSAO"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 57.000000000000000000
          Top = 130.102350000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'No dia')
          ParentFont = False
        end
        object frxDBDatasetPromissoriasPRO_DT_VENCIMENTO: TfrxMemoView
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
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_DT_VENCIMENTO"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 178.000000000000000000
          Top = 130.102350000000000000
          Width = 468.661720000001000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            
              'pagarei por esta '#250'nica via de NOTA PRONISS'#211'RIA emitida por compu' +
              'tador a')
          ParentFont = False
        end
        object vRazaoSocial: TfrxMemoView
          Left = 19.000000000000000000
          Top = 151.102350000000000000
          Width = 680.315075350000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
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
          Left = 19.000000000000000000
          Top = 189.102350000000000000
          Width = 680.315075350000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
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
          Left = 19.000000000000000000
          Top = 208.102350000000000000
          Width = 680.315075350000000000
          Height = 37.795275590000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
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
          Left = 1.000000000000000000
          Top = 287.102350000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Sacado:')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 1.000000000000000000
          Top = 306.102350000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Cnpj/Cpf:')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 1.000000000000000000
          Top = 325.102350000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Endere'#231'o:')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 1.000000000000000000
          Top = 344.102350000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Cidade:')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 1.000000000000000000
          Top = 363.102350000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Telefone:')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 1.000000000000000000
          Top = 382.102350000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vendedor:')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 22.000000000000000000
          Top = 463.102350000000000000
          Width = 166.299320000000000000
          Height = 35.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '_____/_____/__________'
            'Data do Aceite')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo18: TfrxMemoView
          Left = 191.000000000000000000
          Top = 463.102350000000000000
          Width = 506.457020000000000000
          Height = 35.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            
              '________________________________________________________________' +
              '____'
            'Assinatura do Sacado')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo19: TfrxMemoView
          Left = 69.000000000000000000
          Top = 287.102350000000000000
          Width = 631.181510000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_SACADO"]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 69.000000000000000000
          Top = 306.102350000000000000
          Width = 158.740260000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_CNPJ_CPF_SACADO"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 69.000000000000000000
          Top = 325.102350000000000000
          Width = 439.929190000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_END_SACADO"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 515.000000000000000000
          Top = 325.102350000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Bairro:')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 560.000000000000000000
          Top = 325.102350000000000000
          Width = 139.842610000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_BAI_SACADO"]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 69.000000000000000000
          Top = 344.102350000000000000
          Width = 233.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_CID_SACADO"]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 307.000000000000000000
          Top = 344.102350000000000000
          Width = 26.456710000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'UF:')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 333.000000000000000000
          Top = 344.102350000000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_EST_SACADO"]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 373.000000000000000000
          Top = 344.102350000000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Cep:')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 407.000000000000000000
          Top = 344.102350000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_CEP_SACADO"]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 69.000000000000000000
          Top = 363.102350000000000000
          Width = 154.960730000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_TEL_SACADO"]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 69.000000000000000000
          Top = 382.102350000000000000
          Width = 443.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_VENDEDOR"]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 19.000000000000000000
          Top = 170.102350000000000000
          Width = 680.315075350000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'CNPJ: [frxDBDatasetPromissorias."PRO_EMPRESA_CNPJ"]')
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
      'PRO_VENDEDOR=PRO_VENDEDOR')
    DataSet = fdmPromissorias
    BCDToCurrency = False
    Left = 912
    Top = 339
  end
end
