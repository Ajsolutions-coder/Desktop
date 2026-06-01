object DMPagamento: TDMPagamento
  Height = 523
  Width = 1086
  object fdtrnsPagamento: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 94
    Top = 40
  end
  object fdqryLISTA_PAGAMENTO: TFDQuery
    OnCalcFields = fdqryLISTA_PAGAMENTOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPagamento
    SQL.Strings = (
      'select '
      
        '    --(coalesce(tb_pagamento.pag_valor, 0) - coalesce(tb_pagamen' +
        'to.pag_valor_desconto, 0) + coalesce(tb_pagamento.pag_valor_acre' +
        'scimo, 0) ) as VALOR_DOCUMENTO,'
      
        '    (coalesce(tb_pagamento.pag_valor, 0) - coalesce(tb_pagamento' +
        '.pag_valor_desconto, 0) + coalesce(tb_pagamento.pag_valor_acresc' +
        'imo, 0) + coalesce(tb_pagamento.pag_valor_juros, 0) ) as VALOR_D' +
        'OCUMENTO,'
      ''
      
        '    --(select coalesce(valor_aberto, 0) from sp_pagamento_aberto' +
        '(tb_pagamento.pag_empresa, tb_pagamento.pag_id, current_date)) a' +
        's VALOR_ABERTO,'
      
        '    case tb_pagamento.pag_aberto when '#39'S'#39' then (select coalesce(' +
        'valor_aberto, 0) from sp_pagamento_aberto(tb_pagamento.pag_empre' +
        'sa, tb_pagamento.pag_id, current_date))'
      '                                   else 0 end as VALOR_ABERTO,'
      ''
      
        '    case tb_pagamento.pag_aberto when '#39'S'#39' then (select coalesce(' +
        'valor_juros, 0) from sp_pag_juros_aberto(tb_pagamento.pag_empres' +
        'a, tb_pagamento.pag_id, current_date))'
      
        '                                   else 0 end as JUROS_ABERTO,  ' +
        ' '
      ''
      
        '    (coalesce(tb_pagamento.pag_valor_juros, 0) + (select coalesc' +
        'e(valor_juros, 0) from sp_pag_juros_aberto(tb_pagamento.pag_empr' +
        'esa, tb_pagamento.pag_id, current_date))) as JUROS_TOTAL,'
      ''
      
        '    coalesce(tb_pagamento.pag_valor_juros, 0) as pag_valor_juros' +
        ','
      
        '    coalesce(tb_pagamento.pag_valor_multa, 0) as pag_valor_multa' +
        ','
      ''
      
        '    case tb_pagamento.pag_aberto when '#39'S'#39' then (current_date - (' +
        'select(DATA) from SP_PROXIMO_DIA_UTIL(tb_pagamento.pag_dt_vencim' +
        'ento)))'
      
        '                                 when '#39'N'#39' then (tb_pagamento.pag' +
        '_dias_atraso)'
      '    end as pag_dias_atraso,'
      '    tb_pagamento.pag_id,'
      '    tb_pagamento.pag_empresa,'
      '    tb_pagamento.pag_tipo,'
      '    tb_pagamento.pag_status,'
      '    tb_pagamento.pag_fornecedor,'
      '    tb_pagamento.pag_dt_emissao,'
      '    tb_pagamento.pag_dt_vencimento,'
      '    tb_pagamento.pag_dt_lancamento,'
      '    tb_pagamento.pag_documento,'
      
        '    (tb_pagamento.pag_parcela || '#39'/'#39' || tb_pagamento.pag_nr_parc' +
        'elas) as PARCELA,'
      '    tb_pagamento.pag_valor,'
      '    tb_pagamento.pag_valor_desconto,'
      '    tb_pagamento.pag_valor_acrescimo,'
      
        '    ( coalesce(tb_pagamento.pag_valor, 0) - coalesce(tb_pagament' +
        'o.pag_valor_desconto, 0) + coalesce(tb_pagamento.pag_valor_acres' +
        'cimo, 0) ) -'
      
        '    (select coalesce(valor_aberto, 0) from sp_pagamento_aberto(t' +
        'b_pagamento.pag_empresa, tb_pagamento.pag_id, current_date)) as ' +
        'VALOR_PAGO,'
      '    tb_pagamento.pag_usuario,'
      '    tb_pagamento.pag_aberto,'
      '    tb_pagamento.pag_selecionado,'
      '    tb_pagamento.pag_observacao,'
      '    tb_pagamento.pag_origem,'
      
        '    coalesce(tb_pagamento.pag_status_duplicata, '#39'N'#39') as pag_stat' +
        'us_duplicata,'
      '    tb_pagamento.pag_plano_contas,'
      '    tb_pagamento.pag_conta_debito,'
      '    tb_pagamento.pag_conta_credito,'
      '    tb_pagamento.pag_id_origem,    '
      '    tb_pagamento.pag_cobrar_juros,'
      '    (select first 1 tb_pagamento_item.pit_dt_acao'
      '    from tb_pagamento_item'
      '    where '
      
        '          (tb_pagamento_item.pit_empresa = tb_pagamento.pag_empr' +
        'esa)'
      '       and '
      
        '          (tb_pagamento_item.pit_pagamento = tb_pagamento.pag_id' +
        ')'
      '       and'
      '          (tb_pagamento_item.pit_acao = '#39'PG'#39')'
      
        '     order by tb_pagamento_item.pit_sequencial desc) as Data_Ult' +
        '_Pag,'
      '    tb_fornecedor.for_rsocial_nome,'
      '    tb_fornecedor.for_cnpj_cpf,'
      '    tb_plano_conta.plc_codigo,'
      '    tb_plano_conta.plc_descricao'
      'from tb_pagamento'
      
        '   left outer join tb_plano_conta on (tb_pagamento.pag_empresa =' +
        ' tb_plano_conta.plc_empresa) and (tb_pagamento.pag_plano_contas ' +
        '= tb_plano_conta.plc_id)'
      
        '   left outer join tb_fornecedor on (tb_pagamento.pag_empresa = ' +
        'tb_fornecedor.for_empresa) and (tb_pagamento.pag_fornecedor = tb' +
        '_fornecedor.for_id)'
      'where'
      '      (tb_pagamento.pag_empresa = :pag_empresa)'
      '   and '
      '      (tb_pagamento.pag_dt_vencimento = :pag_dt_emissao)'
      'order by tb_pagamento.pag_id desc')
    Left = 94
    Top = 88
    ParamData = <
      item
        Name = 'PAG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PAG_DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_PAGAMENTOPAG_EMPRESA: TIntegerField
      FieldName = 'PAG_EMPRESA'
      Origin = 'PAG_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PAGAMENTOPAG_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PAG_STATUS'
      Origin = 'PAG_STATUS'
      Size = 2
    end
    object fdqryLISTA_PAGAMENTOPAG_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'PAG_TIPO'
      Origin = 'PAG_TIPO'
      Size = 2
    end
    object fdqryLISTA_PAGAMENTOPAG_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PAG_ID'
      Origin = 'PAG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PAGAMENTOPAG_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'PAG_DT_EMISSAO'
      Origin = 'PAG_DT_EMISSAO'
    end
    object fdqryLISTA_PAGAMENTOPAG_DOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'PAG_DOCUMENTO'
      Origin = 'PAG_DOCUMENTO'
    end
    object fdqryLISTA_PAGAMENTOPARCELA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Parcela'
      FieldName = 'PARCELA'
      Origin = 'PARCELA'
      ProviderFlags = []
      ReadOnly = True
      Size = 23
    end
    object fdqryLISTA_PAGAMENTOPAG_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Dt. Vencto'
      FieldName = 'PAG_DT_VENCIMENTO'
      Origin = 'PAG_DT_VENCIMENTO'
    end
    object fdqryLISTA_PAGAMENTOVALOR_DOCUMENTO: TBCDField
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
    object fdqryLISTA_PAGAMENTOVALOR_ABERTO: TBCDField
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
    object fdqryLISTA_PAGAMENTOPAG_FORNECEDOR: TIntegerField
      DisplayLabel = 'Fornecedor'
      FieldName = 'PAG_FORNECEDOR'
      Origin = 'PAG_FORNECEDOR'
    end
    object fdqryLISTA_PAGAMENTOFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PAGAMENTOPAG_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'PAG_DT_LANCAMENTO'
      Origin = 'PAG_DT_LANCAMENTO'
    end
    object fdqryLISTA_PAGAMENTOPAG_VALOR: TBCDField
      DisplayLabel = 'Valor Doc.'
      FieldName = 'PAG_VALOR'
      Origin = 'PAG_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PAGAMENTOPAG_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'PAG_VALOR_DESCONTO'
      Origin = 'PAG_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PAGAMENTOPAG_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Acr'#233'scimo'
      FieldName = 'PAG_VALOR_ACRESCIMO'
      Origin = 'PAG_VALOR_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PAGAMENTOPAG_USUARIO: TIntegerField
      FieldName = 'PAG_USUARIO'
      Origin = 'PAG_USUARIO'
    end
    object fdqryLISTA_PAGAMENTOPAG_ABERTO: TStringField
      FieldName = 'PAG_ABERTO'
      Origin = 'PAG_ABERTO'
      Size = 1
    end
    object fdqryLISTA_PAGAMENTOPAG_SELECIONADO: TStringField
      FieldName = 'PAG_SELECIONADO'
      Origin = 'PAG_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_PAGAMENTOPAG_OBSERVACAO: TBlobField
      FieldName = 'PAG_OBSERVACAO'
      Origin = 'PAG_OBSERVACAO'
    end
    object fdqryLISTA_PAGAMENTOPAG_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'PAG_ORIGEM'
      Origin = 'PAG_ORIGEM'
      Size = 30
    end
    object fdqryLISTA_PAGAMENTOPAG_ID_ORIGEM: TIntegerField
      DisplayLabel = 'C'#243'digo Origem'
      FieldName = 'PAG_ID_ORIGEM'
      Origin = 'PAG_ID_ORIGEM'
    end
    object fdqryLISTA_PAGAMENTOPAG_PLANO_CONTAS: TIntegerField
      FieldName = 'PAG_PLANO_CONTAS'
      Origin = 'PAG_PLANO_CONTAS'
    end
    object fdqryLISTA_PAGAMENTOPLC_CODIGO: TStringField
      Alignment = taRightJustify
      AutoGenerateValue = arDefault
      DisplayLabel = 'Plano Contas'
      FieldName = 'PLC_CODIGO'
      Origin = 'PLC_CODIGO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_PAGAMENTOPLC_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Plano Contas'
      FieldName = 'PLC_DESCRICAO'
      Origin = 'PLC_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_PAGAMENTODATA_ULT_PAG: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dt. Pag.'
      FieldName = 'DATA_ULT_PAG'
      Origin = 'DATA_ULT_PAG'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PAGAMENTOVALOR_PAGO: TBCDField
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
    object fdqryLISTA_PAGAMENTOPAG_CONTA_DEBITO: TIntegerField
      FieldName = 'PAG_CONTA_DEBITO'
      Origin = 'PAG_CONTA_DEBITO'
    end
    object fdqryLISTA_PAGAMENTOPAG_CONTA_CREDITO: TIntegerField
      FieldName = 'PAG_CONTA_CREDITO'
      Origin = 'PAG_CONTA_CREDITO'
    end
    object fdqryLISTA_PAGAMENTOFOR_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'CNPJ/CPF'
      FieldName = 'FOR_CNPJ_CPF'
      Origin = 'FOR_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Size = 14
    end
    object fdqryLISTA_PAGAMENTOPAG_STATUS_DUPLICATA: TStringField
      Alignment = taCenter
      DisplayLabel = 'Chegou?'
      FieldName = 'PAG_STATUS_DUPLICATA'
      Origin = 'PAG_STATUS_DUPLICATA'
      Size = 1
    end
    object fdqryLISTA_PAGAMENTOJUROS_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'JUROS_ABERTO'
      Origin = 'JUROS_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PAGAMENTOJUROS_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'JUROS_TOTAL'
      Origin = 'JUROS_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PAGAMENTOPAG_VALOR_JUROS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PAG_VALOR_JUROS'
      Origin = 'PAG_VALOR_JUROS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PAGAMENTOPAG_VALOR_MULTA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PAG_VALOR_MULTA'
      Origin = 'PAG_VALOR_MULTA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PAGAMENTOPAG_DIAS_ATRASO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PAG_DIAS_ATRASO'
      Origin = 'PAG_DIAS_ATRASO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PAGAMENTOPAG_COBRAR_JUROS: TStringField
      FieldName = 'PAG_COBRAR_JUROS'
      Origin = 'PAG_COBRAR_JUROS'
      Size = 1
    end
    object fdqryLISTA_PAGAMENTOFC_VALOR_ABERTO: TCurrencyField
      Tag = 1
      DisplayLabel = 'Valor Aberto'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_ABERTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryLISTA_PAGAMENTOFC_VALOR_TOTAL: TCurrencyField
      Tag = 1
      DisplayLabel = 'Valor Total'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryLISTA_PAGAMENTOFC_DIAS_ATRASO: TIntegerField
      Tag = 1
      Alignment = taCenter
      DisplayLabel = 'Dias Atraso'
      FieldKind = fkInternalCalc
      FieldName = 'FC_DIAS_ATRASO'
    end
  end
  object fdqryTB_PAGAMENTO: TFDQuery
    OnCalcFields = fdqryTB_PAGAMENTOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPagamento
    SQL.Strings = (
      'select '
      
        '    case tb_pagamento.pag_aberto when '#39'S'#39' then (current_date - (' +
        'select(DATA) from SP_PROXIMO_DIA_UTIL(tb_pagamento.pag_dt_vencim' +
        'ento))) '
      
        '                                   when '#39'N'#39' then (tb_pagamento.p' +
        'ag_dias_atraso) '
      '                                  end as pag_dias_atraso,   '
      ''
      
        '    case tb_pagamento.pag_aberto when '#39'S'#39' then (select coalesce(' +
        'valor_juros, 0) from sp_pag_juros_aberto(tb_pagamento.pag_empres' +
        'a, tb_pagamento.pag_id, current_date)) '
      
        '                                          else 0 end as VALOR_JU' +
        'ROS,'
      '    tb_pagamento.*,'
      
        '    ( coalesce(tb_pagamento.pag_valor, 0) - coalesce(tb_pagament' +
        'o.pag_valor_desconto, 0) + coalesce(tb_pagamento.pag_valor_acres' +
        'cimo, 0) ) as VALOR_DOCUMENTO,'
      
        '    (select coalesce(valor_aberto, 0) from sp_pagamento_aberto(t' +
        'b_pagamento.pag_empresa, tb_pagamento.pag_id, current_date)) as ' +
        'VALOR_ABERTO'
      ''
      'from tb_pagamento'
      'where '
      '   ('
      '      (tb_pagamento.pag_empresa = :pag_empresa)'
      '   and '
      '      (tb_pagamento.pag_id = :pag_id)'
      '   )')
    Left = 94
    Top = 184
    ParamData = <
      item
        Name = 'PAG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PAG_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_PAGAMENTOFC_VALOR_MULTA: TCurrencyField
      DisplayLabel = 'Valor Multa'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_MULTA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_PAGAMENTOPAG_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PAG_ID'
      Origin = 'PAG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PAGAMENTOPAG_EMPRESA: TIntegerField
      FieldName = 'PAG_EMPRESA'
      Origin = 'PAG_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PAGAMENTOPAG_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'PAG_TIPO'
      Origin = 'PAG_TIPO'
      Size = 2
    end
    object fdqryTB_PAGAMENTOPAG_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PAG_STATUS'
      Origin = 'PAG_STATUS'
      Size = 2
    end
    object fdqryTB_PAGAMENTOPAG_FORNECEDOR: TIntegerField
      DisplayLabel = 'Fornecedor'
      FieldName = 'PAG_FORNECEDOR'
      Origin = 'PAG_FORNECEDOR'
    end
    object fdqryTB_PAGAMENTOPAG_DT_EMISSAO: TDateField
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'PAG_DT_EMISSAO'
      Origin = 'PAG_DT_EMISSAO'
    end
    object fdqryTB_PAGAMENTOPAG_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Data Vencimento'
      FieldName = 'PAG_DT_VENCIMENTO'
      Origin = 'PAG_DT_VENCIMENTO'
    end
    object fdqryTB_PAGAMENTOPAG_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data Lan'#231'amento'
      FieldName = 'PAG_DT_LANCAMENTO'
      Origin = 'PAG_DT_LANCAMENTO'
    end
    object fdqryTB_PAGAMENTOPAG_DOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'PAG_DOCUMENTO'
      Origin = 'PAG_DOCUMENTO'
    end
    object fdqryTB_PAGAMENTOVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Documento'
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PAGAMENTOVALOR_ABERTO: TBCDField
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
    object fdqryTB_PAGAMENTOPAG_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'PAG_VALOR'
      Origin = 'PAG_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PAGAMENTOPAG_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'PAG_VALOR_DESCONTO'
      Origin = 'PAG_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PAGAMENTOPAG_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Valor Acr'#233'scimo'
      FieldName = 'PAG_VALOR_ACRESCIMO'
      Origin = 'PAG_VALOR_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PAGAMENTOPAG_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'PAG_USUARIO'
      Origin = 'PAG_USUARIO'
    end
    object fdqryTB_PAGAMENTOPAG_ABERTO: TStringField
      FieldName = 'PAG_ABERTO'
      Origin = 'PAG_ABERTO'
      Visible = False
      Size = 1
    end
    object fdqryTB_PAGAMENTOPAG_SELECIONADO: TStringField
      DisplayLabel = 'Selecionado'
      FieldName = 'PAG_SELECIONADO'
      Origin = 'PAG_SELECIONADO'
      Visible = False
      Size = 1
    end
    object fdqryTB_PAGAMENTOPAG_OBSERVACAO: TBlobField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'PAG_OBSERVACAO'
      Origin = 'PAG_OBSERVACAO'
    end
    object fdqryTB_PAGAMENTOPAG_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'PAG_ORIGEM'
      Origin = 'PAG_ORIGEM'
      Size = 30
    end
    object fdqryTB_PAGAMENTOPAG_ID_ORIGEM: TIntegerField
      DisplayLabel = 'C'#243'digo Origem'
      FieldName = 'PAG_ID_ORIGEM'
      Origin = 'PAG_ID_ORIGEM'
    end
    object fdqryTB_PAGAMENTOFC_VALOR_TOTAL: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_PAGAMENTOPAG_PLANO_CONTAS: TIntegerField
      DisplayLabel = 'Plano de Contas'
      FieldName = 'PAG_PLANO_CONTAS'
      Origin = 'PAG_PLANO_CONTAS'
    end
    object fdqryTB_PAGAMENTOPAG_CAIXA: TIntegerField
      DisplayLabel = 'Caixa'
      FieldName = 'PAG_CAIXA'
      Origin = 'PAG_CAIXA'
    end
    object fdqryTB_PAGAMENTOPAG_SISTEMA: TStringField
      DisplayLabel = 'Sistema'
      FieldName = 'PAG_SISTEMA'
      Origin = 'PAG_SISTEMA'
      Size = 1
    end
    object fdqryTB_PAGAMENTOPAG_CONTA_DEBITO: TIntegerField
      DisplayLabel = 'Conta D'#233'bito'
      FieldName = 'PAG_CONTA_DEBITO'
      Origin = 'PAG_CONTA_DEBITO'
    end
    object fdqryTB_PAGAMENTOPAG_CONTA_CREDITO: TIntegerField
      DisplayLabel = 'Conta Cr'#233'dito'
      FieldName = 'PAG_CONTA_CREDITO'
      Origin = 'PAG_CONTA_CREDITO'
    end
    object fdqryTB_PAGAMENTOPAG_INTERVALO_DIAS: TIntegerField
      DisplayLabel = 'Intervalor Dias'
      FieldName = 'PAG_INTERVALO_DIAS'
      Origin = 'PAG_INTERVALO_DIAS'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_PAGAMENTOPAG_QTDE_REPLICAR: TIntegerField
      DisplayLabel = 'Qtde Replicar'
      FieldName = 'PAG_QTDE_REPLICAR'
      Origin = 'PAG_QTDE_REPLICAR'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_PAGAMENTOPAG_PARCELA: TIntegerField
      DisplayLabel = 'Parcela'
      FieldName = 'PAG_PARCELA'
      Origin = 'PAG_PARCELA'
    end
    object fdqryTB_PAGAMENTOPAG_NR_PARCELAS: TIntegerField
      DisplayLabel = 'Nr. Parcelas'
      FieldName = 'PAG_NR_PARCELAS'
      Origin = 'PAG_NR_PARCELAS'
    end
    object fdqryTB_PAGAMENTOPAG_STATUS_DUPLICATA: TStringField
      Alignment = taCenter
      FieldName = 'PAG_STATUS_DUPLICATA'
      Origin = 'PAG_STATUS_DUPLICATA'
      Size = 1
    end
    object fdqryTB_PAGAMENTOPAG_COBRAR_JUROS: TStringField
      FieldName = 'PAG_COBRAR_JUROS'
      Origin = 'PAG_COBRAR_JUROS'
      Size = 1
    end
    object fdqryTB_PAGAMENTOPAG_VALOR_JUROS: TBCDField
      FieldName = 'PAG_VALOR_JUROS'
      Origin = 'PAG_VALOR_JUROS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PAGAMENTOPAG_TIPO_JUROS: TStringField
      FieldName = 'PAG_TIPO_JUROS'
      Origin = 'PAG_TIPO_JUROS'
      Size = 1
    end
    object fdqryTB_PAGAMENTOPAG_VALOR_MULTA: TBCDField
      FieldName = 'PAG_VALOR_MULTA'
      Origin = 'PAG_VALOR_MULTA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PAGAMENTOPAG_JUROS: TBCDField
      FieldName = 'PAG_JUROS'
      Origin = 'PAG_JUROS'
      Precision = 18
    end
    object fdqryTB_PAGAMENTOPAG_MULTA: TBCDField
      FieldName = 'PAG_MULTA'
      Origin = 'PAG_MULTA'
      Precision = 18
    end
    object fdqryTB_PAGAMENTOFC_DIAS_ATRASO: TIntegerField
      DisplayLabel = 'Dias Atraso'
      FieldKind = fkInternalCalc
      FieldName = 'FC_DIAS_ATRASO'
    end
    object fdqryTB_PAGAMENTOPAG_DIAS_ATRASO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PAG_DIAS_ATRASO'
      Origin = 'PAG_DIAS_ATRASO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryTB_PAGAMENTOVALOR_JUROS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_JUROS'
      Origin = 'VALOR_JUROS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_PAGAMENTOPAG_TIPO_MULTA: TStringField
      FieldName = 'PAG_TIPO_MULTA'
      Origin = 'PAG_TIPO_MULTA'
      Size = 1
    end
  end
  object fdqryLISTA_PAG_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPagamento
    SQL.Strings = (
      'select '
      '    tb_pagamento_item.pit_empresa,'
      '    tb_pagamento_item.pit_pagamento,'
      '    tb_pagamento_item.pit_sequencial,'
      '    tb_pagamento_item.pit_acao,'
      '    tb_pagamento_item.pit_dt_acao,'
      '    tb_pagamento_item.pit_valor,'
      '    tb_pagamento_item.pit_historico,'
      '    tb_pagamento_item.pit_dt_lancamento,'
      '    tb_pagamento_item.pit_origem_movimento,'
      '    tb_pagamento_item.pit_origem_numero,'
      '    tb_pagamento_item.pit_usuario,'
      '    tb_pagamento_item.pit_especie_moeda,'
      '    tb_usuario.usu_nome'
      'from tb_pagamento_item'
      
        '   left outer join tb_usuario on (tb_pagamento_item.pit_usuario ' +
        '= tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_pagamento_item.pit_empresa = :pit_empresa)'
      '   and '
      '      (tb_pagamento_item.pit_pagamento = :pit_pagamento)'
      '   )'
      'order by tb_pagamento_item.pit_sequencial desc')
    Left = 254
    Top = 40
    ParamData = <
      item
        Name = 'PIT_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PIT_PAGAMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PAG_ITEMPIT_EMPRESA: TIntegerField
      FieldName = 'PIT_EMPRESA'
      Origin = 'PIT_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PAG_ITEMPIT_PAGAMENTO: TIntegerField
      FieldName = 'PIT_PAGAMENTO'
      Origin = 'PIT_PAGAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PAG_ITEMPIT_SEQUENCIAL: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'PIT_SEQUENCIAL'
      Origin = 'PIT_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PAG_ITEMPIT_ACAO: TStringField
      DisplayLabel = 'A'#231#227'o'
      FieldName = 'PIT_ACAO'
      Origin = 'PIT_ACAO'
      Size = 2
    end
    object fdqryLISTA_PAG_ITEMPIT_DT_ACAO: TDateField
      DisplayLabel = 'Data A'#231#227'o'
      FieldName = 'PIT_DT_ACAO'
      Origin = 'PIT_DT_ACAO'
    end
    object fdqryLISTA_PAG_ITEMPIT_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'PIT_VALOR'
      Origin = 'PIT_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PAG_ITEMPIT_HISTORICO: TStringField
      DisplayLabel = 'Hist'#243'rico'
      FieldName = 'PIT_HISTORICO'
      Origin = 'PIT_HISTORICO'
      Size = 80
    end
    object fdqryLISTA_PAG_ITEMPIT_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data Hora Lan'#231'amento'
      FieldName = 'PIT_DT_LANCAMENTO'
      Origin = 'PIT_DT_LANCAMENTO'
    end
    object fdqryLISTA_PAG_ITEMPIT_ORIGEM_MOVIMENTO: TStringField
      DisplayLabel = 'Origem'
      DisplayWidth = 11
      FieldName = 'PIT_ORIGEM_MOVIMENTO'
      Origin = 'PIT_ORIGEM_MOVIMENTO'
      Size = 11
    end
    object fdqryLISTA_PAG_ITEMPIT_ORIGEM_NUMERO: TIntegerField
      DisplayLabel = 'C'#243'd. Origem'
      FieldName = 'PIT_ORIGEM_NUMERO'
      Origin = 'PIT_ORIGEM_NUMERO'
    end
    object fdqryLISTA_PAG_ITEMPIT_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'PIT_USUARIO'
      Origin = 'PIT_USUARIO'
    end
    object fdqryLISTA_PAG_ITEMUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_PAG_ITEMPIT_ESPECIE_MOEDA: TStringField
      Alignment = taCenter
      DisplayLabel = 'Esp'#233'cie de Moeda'
      FieldName = 'PIT_ESPECIE_MOEDA'
      Origin = 'PIT_ESPECIE_MOEDA'
      Size = 2
    end
  end
  object dsLISTA_PAGAMENTO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PAGAMENTO
    Left = 94
    Top = 135
  end
  object dsTB_PAGAMENTO: TDataSource
    DataSet = fdqryTB_PAGAMENTO
    Left = 94
    Top = 233
  end
  object dsLISTA_PAG_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PAG_ITEM
    Left = 254
    Top = 88
  end
  object fdqryRELATORIO_PGTO_SINTETICO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPagamento
    SQL.Strings = (
      'select '
      '    tb_empresa.emp_fantasia,'
      '    tb_fornecedor.for_id,'
      '    tb_fornecedor.for_rsocial_nome,'
      
        '    sum(coalesce(tb_pagamento.pag_valor, 0)) as pag_vlr_original' +
        ','
      
        '    sum(coalesce(tb_pagamento.pag_valor_desconto, 0)) as pag_val' +
        'or_desconto,'
      
        '    sum(coalesce(tb_pagamento.pag_valor_acrescimo, 0)) as pag_va' +
        'lor_acrescimo,'
      
        '    sum(coalesce(tb_pagamento.pag_valor, 0) - coalesce(tb_pagame' +
        'nto.pag_valor_desconto, 0) + coalesce(tb_pagamento.pag_valor_acr' +
        'escimo, 0)) as VALOR_DOCUMENTO,'
      
        '    sum((select coalesce(valor_aberto, 0) from sp_pagamento_aber' +
        'to(tb_pagamento.pag_empresa, tb_pagamento.pag_id, current_date))' +
        ') as VALOR_ABERTO,'
      
        '    sum(coalesce(tb_pagamento.pag_valor, 0) - coalesce(tb_pagame' +
        'nto.pag_valor_desconto, 0) + coalesce(tb_pagamento.pag_valor_acr' +
        'escimo, 0)'
      
        '      - (select coalesce(valor_aberto, 0) from sp_pagamento_aber' +
        'to(tb_pagamento.pag_empresa, tb_pagamento.pag_id, current_date))' +
        ') as VALOR_PAGO'
      'from tb_pagamento'
      
        '   left outer join tb_empresa on (tb_pagamento.pag_empresa = tb_' +
        'empresa.emp_id)'
      
        '   left outer join tb_fornecedor on (tb_pagamento.pag_empresa = ' +
        'tb_fornecedor.for_empresa) and (tb_pagamento.pag_fornecedor = tb' +
        '_fornecedor.for_id)'
      'where'
      '   (tb_pagamento.pag_empresa = :pag_empresa)'
      '   and'
      '   (tb_pagamento.pag_status <> '#39'CN'#39')'
      '   and'
      '   (tb_pagamento.pag_tipo <> '#39'CR'#39')'
      ''
      
        'group by tb_empresa.emp_fantasia, tb_fornecedor.for_id, tb_forne' +
        'cedor.for_rsocial_nome'
      'order by tb_empresa.emp_fantasia, tb_fornecedor.for_rsocial_nome')
    Left = 647
    Top = 39
    ParamData = <
      item
        Name = 'PAG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryRELATORIO_PGTO_SINTETICOFOR_ID: TIntegerField
      FieldName = 'FOR_ID'
      Origin = 'FOR_ID'
    end
    object fdqryRELATORIO_PGTO_SINTETICOFOR_RSOCIAL_NOME: TStringField
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryRELATORIO_PGTO_SINTETICOVALOR_DOCUMENTO: TBCDField
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      Precision = 18
      Size = 2
    end
    object fdqryRELATORIO_PGTO_SINTETICOVALOR_ABERTO: TBCDField
      FieldName = 'VALOR_ABERTO'
      Origin = 'VALOR_ABERTO'
      Precision = 18
      Size = 2
    end
    object fdqryRELATORIO_PGTO_SINTETICOVALOR_PAGO: TBCDField
      FieldName = 'VALOR_PAGO'
      Origin = 'VALOR_PAGO'
      Precision = 18
      Size = 2
    end
    object fdqryRELATORIO_PGTO_SINTETICOEMP_FANTASIA: TStringField
      FieldName = 'EMP_FANTASIA'
      Origin = 'EMP_FANTASIA'
      Size = 80
    end
    object fdqryRELATORIO_PGTO_SINTETICOPAG_VLR_ORIGINAL: TBCDField
      FieldName = 'PAG_VLR_ORIGINAL'
      Origin = 'PAG_VLR_ORIGINAL'
      Precision = 18
      Size = 2
    end
    object fdqryRELATORIO_PGTO_SINTETICOPAG_VALOR_DESCONTO: TBCDField
      FieldName = 'PAG_VALOR_DESCONTO'
      Origin = 'PAG_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryRELATORIO_PGTO_SINTETICOPAG_VALOR_ACRESCIMO: TBCDField
      FieldName = 'PAG_VALOR_ACRESCIMO'
      Origin = 'PAG_VALOR_ACRESCIMO'
      Precision = 18
      Size = 2
    end
  end
  object frxdbdtstRELATORIO_PGTO_SINTETICO: TfrxDBDataset
    UserName = 'frxDBDatasetRELATORIO_PGTO_SINTETICO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'FOR_ID=FOR_ID'
      'FOR_RSOCIAL_NOME=FOR_RSOCIAL_NOME'
      'VALOR_DOCUMENTO=VALOR_DOCUMENTO'
      'VALOR_ABERTO=VALOR_ABERTO'
      'VALOR_PAGO=VALOR_PAGO'
      'EMP_FANTASIA=EMP_FANTASIA'
      'PAG_VLR_ORIGINAL=PAG_VLR_ORIGINAL'
      'PAG_VALOR_DESCONTO=PAG_VALOR_DESCONTO'
      'PAG_VALOR_ACRESCIMO=PAG_VALOR_ACRESCIMO')
    DataSet = fdqryRELATORIO_PGTO_SINTETICO
    BCDToCurrency = False
    DataSetOptions = []
    Left = 647
    Top = 88
  end
  object frxrprtRELATORIO_PGTO_SINTETICO: TfrxReport
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 45310.401750046290000000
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
    Left = 647
    Top = 135
    Datasets = <
      item
        DataSet = frxdbdtstRELATORIO_PGTO_SINTETICO
        DataSetName = 'frxDBDatasetRELATORIO_PGTO_SINTETICO'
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
    object RelatorioContasPagarSintetico: TfrxReportPage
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
        DataSet = frxdbdtstRELATORIO_PGTO_SINTETICO
        DataSetName = 'frxDBDatasetRELATORIO_PGTO_SINTETICO'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          VAlign = vaCenter
        end
        object frxDBDatasetRelContasReceberSinteticoCLI_RSOCIAL_NOME: TfrxMemoView
          AllowVectorExport = True
          Left = 1.574830000000000000
          Top = 3.779530000000000000
          Width = 325.039580000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetRELATORIO_PGTO_SINTETICO."FOR_ID">] - [<frxDBDatas' +
              'etRELATORIO_PGTO_SINTETICO."FOR_RSOCIAL_NOME">]')
          ParentFont = False
          VAlign = vaCenter
        end
        object frxDBDatasetRelContasReceberSinteticoVALOR_DOCUMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 329.984540000000000000
          Top = 3.779530000000000000
          Width = 90.708720000000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_SINTETICO."VALOR_DOCUMENTO"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object frxDBDatasetRelContasReceberSinteticoVALOR_ABERTO: TfrxMemoView
          AllowVectorExport = True
          Left = 570.016080000000000000
          Top = 3.779530000000000000
          Width = 90.708720000000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Highlight.Font.Charset = DEFAULT_CHARSET
          Highlight.Font.Color = clRed
          Highlight.Font.Height = -11
          Highlight.Font.Name = 'Arial'
          Highlight.Font.Style = []
          Highlight.Condition = '<frxDBDatasetRELATORIO_PGTO_SINTETICO."VALOR_ABERTO"> > 0'
          Highlight.FillType = ftBrush
          Highlight.Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_SINTETICO."VALOR_ABERTO"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object frxDBDatasetRelContasReceberSinteticoVALOR_PAGO: TfrxMemoView
          AllowVectorExport = True
          Left = 662.842920000000000000
          Top = 3.779530000000000000
          Width = 90.708720000000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_SINTETICO."VALOR_PAGO"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 420.748300000000000000
          Top = 3.338590000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRELATORIO_PGTO_SINTETICO
          DataSetName = 'frxDBDatasetRELATORIO_PGTO_SINTETICO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_SINTETICO."PAG_VALOR_ACRESCIMO"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 494.000310000000000000
          Top = 3.338590000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRELATORIO_PGTO_SINTETICO
          DataSetName = 'frxDBDatasetRELATORIO_PGTO_SINTETICO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_SINTETICO."PAG_VALOR_DESCONTO"]')
          ParentFont = False
          VAlign = vaCenter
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
          Top = 2.000000000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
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
          Left = 329.984540000000000000
          Top = 3.779530000000000000
          Width = 90.708720000000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Sintetico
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
            
              '[SUM(<frxDBDatasetRELATORIO_PGTO_SINTETICO."VALOR_DOCUMENTO">,Ma' +
              'sterData1)]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 570.016080000000000000
          Top = 3.779530000000000000
          Width = 90.708720000000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Sintetico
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
            
              '[SUM(<frxDBDatasetRELATORIO_PGTO_SINTETICO."VALOR_ABERTO">,Maste' +
              'rData1)]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 662.842920000000000000
          Top = 3.779530000000000000
          Width = 90.708720000000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Sintetico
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
            
              '[SUM(<frxDBDatasetRELATORIO_PGTO_SINTETICO."VALOR_PAGO">,MasterD' +
              'ata1)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 233.157700000000000000
          Top = 3.779530000000000000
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
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 420.748300000000000000
          Top = 3.338590000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Sintetico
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
            
              '[SUM(<frxDBDatasetRELATORIO_PGTO_SINTETICO."PAG_VALOR_ACRESCIMO"' +
              '>,MasterData1)]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 495.795610000000000000
          Top = 3.338590000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Sintetico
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
            
              '[SUM(<frxDBDatasetRELATORIO_PGTO_SINTETICO."PAG_VALOR_DESCONTO">' +
              ',MasterData1)]')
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
        Height = 105.826840000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 84.826840000000000000
          Width = 752.126470000000000000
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
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 418.307294090000000000
          Top = 35.015745590000000000
          Width = 336.378170000000000000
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
          Left = 418.307294090000000000
          Top = 64.251966060000000000
          Width = 336.378170000000000000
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
          Left = 5.338590000000000000
          Top = 3.779530000000001000
          Width = 408.189240000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 5.338590000000000000
          Top = 38.015770000000010000
          Width = 408.189240000000000000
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
          Left = 5.338590000000000000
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
          Left = 157.299320000000000000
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
          Left = 70.370130000000000000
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
          Left = 418.307525980000000000
          Top = 7.779530000000001000
          Width = 336.377938110000000000
          Height = 18.897637800000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[vNomeEmpresa]')
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 198.094620000000000000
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
          Left = 1.574830000000000000
          Top = 88.370130000000000000
          Width = 325.039580000000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Fornecedor')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 329.984540000000000000
          Top = 88.370130000000000000
          Width = 90.708720000000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Documento')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 571.811380000000000000
          Top = 88.370130000000000000
          Width = 90.708720000000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Sintetico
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
          Left = 664.638220000000000000
          Top = 88.370130000000000000
          Width = 90.708720000000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Sintetico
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
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 420.748300000000000000
          Top = 87.929190000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Acr'#233'.')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 495.795610000000000000
          Top = 87.929190000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Desc.')
          ParentFont = False
        end
      end
    end
  end
  object fdqryRELATORIO_PGTO_ANALITICO: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_empresa.emp_fantasia,'
      '    tb_fornecedor.for_id,'
      '    tb_fornecedor.for_rsocial_nome,'
      '    tb_fornecedor.for_cnpj_cpf,'
      '    tb_pagamento.pag_id,'
      
        '    case :pQuebra when '#39'F'#39' then '#39'FORNECEDOR: '#39' || tb_fornecedor.' +
        'for_id || '#39' - '#39' || tb_fornecedor.for_rsocial_nome'
      
        '                  when '#39'E'#39' then '#39'DATA EMISS'#195'O: '#39' || tb_pagamento' +
        '.pag_dt_emissao'
      
        '                  when '#39'V'#39' then '#39'DATA VENCIMENTO: '#39' || tb_pagame' +
        'nto.pag_dt_vencimento'
      
        '                  when '#39'P'#39' then '#39'DATA PAGAMENTO: '#39' || tb_pagamen' +
        'to_item.pit_dt_acao'
      '    end as pag_tit_quebra,'
      '    case :pQuebra when '#39'F'#39' then tb_fornecedor.for_rsocial_nome'
      '                  when '#39'E'#39' then tb_pagamento.pag_dt_emissao'
      '                  when '#39'V'#39' then tb_pagamento.pag_dt_vencimento'
      '                  when '#39'P'#39' then tb_pagamento_item.pit_dt_acao'
      '    end as pag_quebra,'
      '    case tb_pagamento.pag_tipo when '#39'DP'#39' then '#39'D'#201'BITO'#39
      '                               when '#39'CR'#39' then '#39'CR'#201'DITO'#39
      '                               when '#39'JR'#39' then '#39'JUROS'#39
      '                               end as pag_tipo,'
      '    case tb_pagamento.pag_status when '#39'AB'#39' then '#39'ABERTO'#39
      '                                 when '#39'BX'#39' then '#39'BAIXADO'#39
      '                                 when '#39'PB'#39' then '#39'PARC.BX'#39
      '                                 when '#39'PC'#39' then '#39'PG.CC'#39
      '                                 when '#39'BL'#39' then '#39'BOLETO'#39
      '                                 end as pag_status,'
      '    tb_pagamento.pag_documento,'
      '    tb_pagamento.pag_dt_emissao,'
      '    tb_pagamento.pag_dt_vencimento,'
      '    tb_pagamento.pag_status_duplicata,'
      '    tb_pagamento_item.pit_dt_acao,'
      '    coalesce(tb_pagamento.pag_valor, 0) as pag_vlr_original,'
      
        '    coalesce(tb_pagamento.pag_valor_desconto, 0) as pag_valor_de' +
        'sconto,'
      
        '    coalesce(tb_pagamento.pag_valor_acrescimo, 0) as pag_valor_a' +
        'crescimo,'
      
        '    (coalesce(tb_pagamento.pag_valor, 0) - coalesce(tb_pagamento' +
        '.pag_valor_desconto, 0) + coalesce(tb_pagamento.pag_valor_acresc' +
        'imo, 0)) as VALOR_DOCUMENTO,'
      
        '    ((select coalesce(valor_aberto, 0) from sp_pagamento_aberto(' +
        'tb_pagamento.pag_empresa, tb_pagamento.pag_id, current_date))) a' +
        's VALOR_ABERTO,'
      
        '    (coalesce(tb_pagamento.pag_valor, 0) - coalesce(tb_pagamento' +
        '.pag_valor_desconto, 0) + coalesce(tb_pagamento.pag_valor_acresc' +
        'imo, 0)'
      
        '      - (select coalesce(valor_aberto, 0) from sp_pagamento_aber' +
        'to(tb_pagamento.pag_empresa, tb_pagamento.pag_id, current_date))' +
        ') as VALOR_PAGO'
      'from tb_pagamento'
      
        '   left outer join tb_empresa on (tb_pagamento.pag_empresa = tb_' +
        'empresa.emp_id)'
      
        '   left outer join tb_fornecedor on (tb_pagamento.pag_empresa = ' +
        'tb_fornecedor.for_empresa) and (tb_pagamento.pag_fornecedor = tb' +
        '_fornecedor.for_id)'
      
        '   left outer join tb_pagamento_item on (tb_pagamento.pag_empres' +
        'a = tb_pagamento_item.pit_empresa) and (tb_pagamento.pag_id = tb' +
        '_pagamento_item.pit_pagamento)'
      'where '
      '   ('
      '      (tb_pagamento.pag_empresa = :pag_empresa)'
      '   and '
      
        '      (tb_pagamento_item.pit_dt_acao between :pDataInicial and :' +
        'pDataFinal)'
      '   and'
      '       (tb_pagamento.pag_tipo <> '#39'CR'#39')'
      '   )'
      '')
    Left = 434
    Top = 40
    ParamData = <
      item
        Name = 'PQUEBRA'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 1
        Value = Null
      end
      item
        Name = 'PAG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PDATAINICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'PDATAFINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryRELATORIO_PGTO_ANALITICOFOR_ID: TIntegerField
      FieldName = 'FOR_ID'
      Origin = 'FOR_ID'
    end
    object fdqryRELATORIO_PGTO_ANALITICOFOR_RSOCIAL_NOME: TStringField
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryRELATORIO_PGTO_ANALITICOFOR_CNPJ_CPF: TStringField
      FieldName = 'FOR_CNPJ_CPF'
      Origin = 'FOR_CNPJ_CPF'
      Size = 14
    end
    object fdqryRELATORIO_PGTO_ANALITICOPAG_ID: TIntegerField
      FieldName = 'PAG_ID'
      Origin = 'PAG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRELATORIO_PGTO_ANALITICOPAG_TIPO: TStringField
      FieldName = 'PAG_TIPO'
      Origin = 'PAG_TIPO'
      FixedChar = True
      Size = 7
    end
    object fdqryRELATORIO_PGTO_ANALITICOPAG_STATUS: TStringField
      FieldName = 'PAG_STATUS'
      Origin = 'PAG_STATUS'
      FixedChar = True
      Size = 7
    end
    object fdqryRELATORIO_PGTO_ANALITICOPAG_DOCUMENTO: TStringField
      FieldName = 'PAG_DOCUMENTO'
      Origin = 'PAG_DOCUMENTO'
    end
    object fdqryRELATORIO_PGTO_ANALITICOPAG_DT_EMISSAO: TDateField
      FieldName = 'PAG_DT_EMISSAO'
      Origin = 'PAG_DT_EMISSAO'
    end
    object fdqryRELATORIO_PGTO_ANALITICOPAG_DT_VENCIMENTO: TDateField
      FieldName = 'PAG_DT_VENCIMENTO'
      Origin = 'PAG_DT_VENCIMENTO'
    end
    object fdqryRELATORIO_PGTO_ANALITICOVALOR_DOCUMENTO: TBCDField
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      Precision = 18
      Size = 2
    end
    object fdqryRELATORIO_PGTO_ANALITICOVALOR_ABERTO: TBCDField
      FieldName = 'VALOR_ABERTO'
      Origin = 'VALOR_ABERTO'
      Precision = 18
      Size = 2
    end
    object fdqryRELATORIO_PGTO_ANALITICOVALOR_PAGO: TBCDField
      FieldName = 'VALOR_PAGO'
      Origin = 'VALOR_PAGO'
      Precision = 18
      Size = 2
    end
    object fdqryRELATORIO_PGTO_ANALITICOPIT_DT_ACAO: TDateField
      FieldName = 'PIT_DT_ACAO'
      Origin = 'PIT_DT_ACAO'
    end
    object fdqryRELATORIO_PGTO_ANALITICOPAG_TIT_QUEBRA: TStringField
      FieldName = 'PAG_TIT_QUEBRA'
      Origin = 'PAG_TIT_QUEBRA'
      Size = 126
    end
    object fdqryRELATORIO_PGTO_ANALITICOPAG_QUEBRA: TStringField
      FieldName = 'PAG_QUEBRA'
      Origin = 'PAG_QUEBRA'
      Size = 100
    end
    object fdqryRELATORIO_PGTO_ANALITICOPAG_STATUS_DUPLICATA: TStringField
      FieldName = 'PAG_STATUS_DUPLICATA'
      Origin = 'PAG_STATUS_DUPLICATA'
      Size = 1
    end
    object fdqryRELATORIO_PGTO_ANALITICOEMP_FANTASIA: TStringField
      FieldName = 'EMP_FANTASIA'
      Origin = 'EMP_FANTASIA'
      Size = 80
    end
    object fdqryRELATORIO_PGTO_ANALITICOPAG_VLR_ORIGINAL: TBCDField
      FieldName = 'PAG_VLR_ORIGINAL'
      Origin = 'PAG_VLR_ORIGINAL'
      Precision = 18
      Size = 2
    end
    object fdqryRELATORIO_PGTO_ANALITICOPAG_VALOR_DESCONTO: TBCDField
      FieldName = 'PAG_VALOR_DESCONTO'
      Origin = 'PAG_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryRELATORIO_PGTO_ANALITICOPAG_VALOR_ACRESCIMO: TBCDField
      FieldName = 'PAG_VALOR_ACRESCIMO'
      Origin = 'PAG_VALOR_ACRESCIMO'
      Precision = 18
      Size = 2
    end
  end
  object frxdbdtstRELATORIO_PGTO_ANALITICO: TfrxDBDataset
    UserName = 'frxDBDatasetRELATORIO_PGTO_ANALITICO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'FOR_ID=FOR_ID'
      'FOR_RSOCIAL_NOME=FOR_RSOCIAL_NOME'
      'FOR_CNPJ_CPF=FOR_CNPJ_CPF'
      'PAG_ID=PAG_ID'
      'PAG_TIPO=PAG_TIPO'
      'PAG_STATUS=PAG_STATUS'
      'PAG_DOCUMENTO=PAG_DOCUMENTO'
      'PAG_DT_EMISSAO=PAG_DT_EMISSAO'
      'PAG_DT_VENCIMENTO=PAG_DT_VENCIMENTO'
      'VALOR_DOCUMENTO=VALOR_DOCUMENTO'
      'VALOR_ABERTO=VALOR_ABERTO'
      'VALOR_PAGO=VALOR_PAGO'
      'PIT_DT_ACAO=PIT_DT_ACAO'
      'PAG_TIT_QUEBRA=PAG_TIT_QUEBRA'
      'PAG_QUEBRA=PAG_QUEBRA'
      'PAG_STATUS_DUPLICATA=PAG_STATUS_DUPLICATA'
      'EMP_FANTASIA=EMP_FANTASIA'
      'PAG_VLR_ORIGINAL=PAG_VLR_ORIGINAL'
      'PAG_VALOR_DESCONTO=PAG_VALOR_DESCONTO'
      'PAG_VALOR_ACRESCIMO=PAG_VALOR_ACRESCIMO')
    DataSet = fdqryRELATORIO_PGTO_ANALITICO
    BCDToCurrency = False
    DataSetOptions = []
    Left = 434
    Top = 88
  end
  object frxrprtRELATORIO_PGTO_ANALITICO: TfrxReport
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 45310.390721192130000000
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
      
        '  if (<frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_DT_VENCIMENTO">' +
        ' < Date) And ((<frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_STATUS' +
        '"> = '#39'ABERTO'#39') Or (<frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_ST' +
        'ATUS"> = '#39'PARC.BX'#39'))then'
      '    begin                 '
      '      memoStatus.Font.Color := clRed;'
      '      memoTipo.Font.Color := clRed;'
      '      memoCodRecbto.Font.Color := clRed;  '
      '      memoCodDcto.Font.Color := clRed;  '
      '      memoDtEmissao.Font.Color := clRed;  '
      '      memoVencimento.Font.Color := clRed;  '
      '      memoVlrDcto.Font.Color := clRed;  '
      '      memoVlrAberto.Font.Color := clRed;  '
      '      memoVlrPago.Font.Color := clRed;'
      '      memoFornecedor.Font.Color := clRed;'
      '      memoDataPgto.Font.Color := clRed;'
      '//      memoCNPJ.Font.Color := clRed;'
      '      memoAcre.Font.Color := clRed;'
      '      memoDesc.Font.Color := clRed;          '
      '    end              '
      '    else'
      '    begin                '
      '      memoStatus.Font.Color := clBlack;'
      '      memoTipo.Font.Color := clBlack;'
      '      memoCodRecbto.Font.Color := clBlack;  '
      '      memoCodDcto.Font.Color := clBlack;  '
      '      memoDtEmissao.Font.Color := clBlack;  '
      '      memoVencimento.Font.Color := clBlack;  '
      '      memoVlrDcto.Font.Color := clBlack;  '
      '      memoVlrAberto.Font.Color := clBlack;  '
      '      memoVlrPago.Font.Color := clBlack;'
      '      memoFornecedor.Font.Color := clBlack;'
      '      memoDataPgto.Font.Color := clBlack;'
      '      //memoCNPJ.Font.Color := clBlack;'
      '      memoAcre.Font.Color := clBlack;'
      '      memoDesc.Font.Color := clBlack;          '
      '    end              '
      'end;'
      ''
      'procedure GroupHeader1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  if <frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_TIT_QUEBRA"> = '#39 +
        'Fornecedor'#39' Then'
      '  begin              '
      
        '    mmTitQuebra.Text := '#39'Fornecedor: '#39' + IntToStr(<frxDBDatasetR' +
        'ELATORIO_PGTO_ANALITICO."FOR_ID">) + '#39' - '#39' + <frxDBDatasetRELATO' +
        'RIO_PGTO_ANALITICO."FOR_RSOCIAL_NOME">;  '
      
        '    memoFornecedor.Visible := False;                            ' +
        '                                                  '
      '  end            '
      '  else                           '
      
        '  if <frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_TIT_QUEBRA"> = '#39 +
        'Data Emiss'#227'o'#39' Then'
      
        '    mmTitQuebra.Text := '#39'Data Emiss'#227'o: '#39' + DateToStr(<frxDBDatas' +
        'etRELATORIO_PGTO_ANALITICO."PAG_DT_EMISSAO">)  '
      '  else        '
      
        '  if <frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_TIT_QUEBRA"> = '#39 +
        'Data Vencimento'#39' Then'
      
        '    mmTitQuebra.Text := '#39'Data Vencimento: '#39' + DateToStr(<frxDBDa' +
        'tasetRELATORIO_PGTO_ANALITICO."PAG_DT_VENCIMENTO">)  '
      '  else          '
      
        '  if <frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_TIT_QUEBRA"> = '#39 +
        'Data Pagamento'#39' Then'
      
        '    mmTitQuebra.Text := '#39'Data Pagamento: '#39' + DateToStr(<frxDBDat' +
        'asetRELATORIO_PGTO_ANALITICO."PIT_DT_ACAO">);  '
      'end;'
      ''
      'procedure Memo34OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  if <frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_STATUS_DUPLICATA' +
        '"> = '#39'S'#39' then '
      '    memoStatusDuplicata.Text := '#39'SIM'#39'  '
      '  else                          '
      '    memoStatusDuplicata.Text := '#39'NAO'#39';      '
      'end;'
      ''
      'begin                    '
      'end.')
    Left = 434
    Top = 135
    Datasets = <
      item
        DataSet = frxdbdtstRELATORIO_PGTO_ANALITICO
        DataSetName = 'frxDBDatasetRELATORIO_PGTO_ANALITICO'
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
      end
      item
        Name = 'vTipoData'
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
    object RelContasPagarAnalitico: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 2.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 181.417440000000000000
        Width = 1077.166050000000000000
        OnBeforePrint = 'GroupHeader1OnBeforePrint'
        Condition = 'frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_QUEBRA"'
        object mmTitQuebra: TfrxMemoView
          AllowVectorExport = True
          Top = 1.439702860000010000
          Width = 753.535869050000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          ParentFont = False
          VAlign = vaCenter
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
        Top = 226.771800000000000000
        Width = 1077.166050000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRELATORIO_PGTO_ANALITICO
        DataSetName = 'frxDBDatasetRELATORIO_PGTO_ANALITICO'
        RowCount = 0
        Stretched = True
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1077.166050000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object memoTipo: TfrxMemoView
          AllowVectorExport = True
          Left = 56.252010000000000000
          Top = 1.889763779527560000
          Width = 40.818882990000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_TIPO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object memoCodRecbto: TfrxMemoView
          AllowVectorExport = True
          Left = 325.724490000000000000
          Top = 1.889763780000000000
          Width = 56.692908500000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_ID"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object memoCodDcto: TfrxMemoView
          AllowVectorExport = True
          Left = 384.874150000000000000
          Top = 1.889763780000000000
          Width = 62.362204720000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_DOCUMENTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object memoDtEmissao: TfrxMemoView
          AllowVectorExport = True
          Left = 449.023810000000000000
          Top = 1.889763780000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_DT_EMISSAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object memoVencimento: TfrxMemoView
          AllowVectorExport = True
          Left = 529.953000000000000000
          Top = 1.889763780000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_DT_VENCIMENTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object memoVlrDcto: TfrxMemoView
          AllowVectorExport = True
          Left = 685.323130000000000000
          Top = 1.889763780000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRELATORIO_PGTO_ANALITICO
          DataSetName = 'frxDBDatasetRELATORIO_PGTO_ANALITICO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_VLR_ORIGINAL"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object memoVlrAberto: TfrxMemoView
          AllowVectorExport = True
          Left = 867.472790000000000000
          Top = 1.889763780000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_ANALITICO."VALOR_ABERTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object memoVlrPago: TfrxMemoView
          AllowVectorExport = True
          Left = 944.961042440000000000
          Top = 1.889763779527560000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_ANALITICO."VALOR_PAGO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object memoDataPgto: TfrxMemoView
          AllowVectorExport = True
          Left = 607.527830000000000000
          Top = 1.889763780000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DataField = 'PIT_DT_ACAO'
          DataSet = frxdbdtstRELATORIO_PGTO_ANALITICO
          DataSetName = 'frxDBDatasetRELATORIO_PGTO_ANALITICO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_ANALITICO."PIT_DT_ACAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object memoFornecedor: TfrxMemoView
          AllowVectorExport = True
          Left = 98.761904760000000000
          Top = 1.889763780000000000
          Width = 224.881848270000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetRELATORIO_PGTO_ANALITICO."FOR_ID">] - [<frxDBDatas' +
              'etRELATORIO_PGTO_ANALITICO."FOR_RSOCIAL_NOME">]')
          ParentFont = False
          VAlign = vaCenter
        end
        object memoStatusDuplicata: TfrxMemoView
          AllowVectorExport = True
          Left = 1022.630490000000000000
          Top = 1.889763779527560000
          Width = 52.913368740000000000
          Height = 15.118120000000000000
          OnBeforePrint = 'Memo34OnBeforePrint'
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_STATUS_DUPLICATA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object memoStatus: TfrxMemoView
          AllowVectorExport = True
          Left = -3.000000000000000000
          Top = 1.889763780000010000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          OnBeforePrint = 'memoStatusOnBeforePrint'
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_STATUS"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object memoAcre: TfrxMemoView
          AllowVectorExport = True
          Left = 763.244590000000000000
          Top = 2.220526140000000000
          Width = 49.133841180000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRELATORIO_PGTO_ANALITICO
          DataSetName = 'frxDBDatasetRELATORIO_PGTO_ANALITICO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Highlight.Font.Charset = DEFAULT_CHARSET
          Highlight.Font.Color = clBlack
          Highlight.Font.Height = -9
          Highlight.Font.Name = 'Arial'
          Highlight.Font.Style = []
          Highlight.Condition = '<frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_VALOR_ACRESCIMO"> > 0'
          Highlight.FillType = ftBrush
          Highlight.Fill.BackColor = 14145535
          Highlight.Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_VALOR_ACRESCIMO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object memoDesc: TfrxMemoView
          AllowVectorExport = True
          Left = 815.378480000000000000
          Top = 2.220526140000000000
          Width = 49.133841180000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRELATORIO_PGTO_ANALITICO
          DataSetName = 'frxDBDatasetRELATORIO_PGTO_ANALITICO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Highlight.Font.Charset = DEFAULT_CHARSET
          Highlight.Font.Color = clBlack
          Highlight.Font.Height = -9
          Highlight.Font.Name = 'Arial'
          Highlight.Font.Style = []
          Highlight.Condition = '<frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_VALOR_DESCONTO"> > 0'
          Highlight.FillType = ftBrush
          Highlight.Fill.BackColor = 14024661
          Highlight.Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_VALOR_DESCONTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897637800000000000
        Top = 396.850650000000000000
        Width = 1077.166050000000000000
        object Memo3: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1077.166050000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 1.889763779527580000
          Width = 404.409710000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 1001.575450000000000000
          Top = 1.889763780000010000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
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
        Width = 1077.166050000000000000
        object Memo28: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1077.166050000000000000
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
          Left = 685.323130000000000000
          Top = 3.779530000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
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
            
              '[SUM(<frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_VLR_ORIGINAL">,M' +
              'asterData1)]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 867.472790000000000000
          Top = 3.779530000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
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
            
              '[SUM(<frxDBDatasetRELATORIO_PGTO_ANALITICO."VALOR_ABERTO">,Maste' +
              'rData1)]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 944.961042440000000000
          Top = 3.779530000000020000
          Width = 75.590551181102400000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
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
            
              '[SUM(<frxDBDatasetRELATORIO_PGTO_ANALITICO."VALOR_PAGO">,MasterD' +
              'ata1)]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 584.850650000000000000
          Top = 3.779530000000000000
          Width = 98.267780000000000000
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
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 763.244590000000000000
          Top = 3.779530000000000000
          Width = 49.133841180000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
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
            
              '[SUM(<frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_VALOR_ACRESCIMO"' +
              '>,MasterData1)]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 815.378480000000000000
          Top = 3.779530000000000000
          Width = 49.133841180000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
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
            
              '[SUM(<frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_VALOR_DESCONTO">' +
              ',MasterData1)]')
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
        Width = 1077.166050000000000000
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 685.323130000000000000
          Top = 3.779530000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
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
            
              '[SUM(<frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_VLR_ORIGINAL">,M' +
              'asterData1)]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 867.472790000000000000
          Top = 3.779530000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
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
            
              '[SUM(<frxDBDatasetRELATORIO_PGTO_ANALITICO."VALOR_ABERTO">,Maste' +
              'rData1)]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 944.961042440000000000
          Top = 3.779530000000020000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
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
            
              '[SUM(<frxDBDatasetRELATORIO_PGTO_ANALITICO."VALOR_PAGO">,MasterD' +
              'ata1)]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 584.850650000000000000
          Top = 3.779530000000000000
          Width = 98.267780000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 763.244590000000000000
          Top = 3.779530000000000000
          Width = 49.133841180000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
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
            
              '[SUM(<frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_VALOR_ACRESCIMO"' +
              '>,MasterData1)]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 815.378480000000000000
          Top = 3.779530000000000000
          Width = 49.133841180000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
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
            
              '[SUM(<frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_VALOR_DESCONTO">' +
              ',MasterData1)]')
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
        Height = 102.047244090000000000
        Top = 18.897650000000000000
        Width = 1077.166050000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Top = 83.149606300000000000
          Width = 1077.166050000000000000
          Height = 18.897650000000000000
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
          Left = 714.331170000000000000
          Top = 34.236215590000000000
          Width = 332.598640000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vEndEmpresa1]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 714.331170000000000000
          Top = 60.472436060000000000
          Width = 332.598640000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vEndEmpresa2]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 42.236215590000000000
          Width = 702.992580000000000000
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
          Left = 714.331401890000000000
          Top = 6.000000000000000000
          Width = 332.598408110000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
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
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 56.252010000000000000
          Top = 84.818897640000000000
          Width = 40.818882990000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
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
          Left = 325.724490000000000000
          Top = 84.818897640000000000
          Width = 56.692908500000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'C'#243'd. Pgto')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 384.874150000000000000
          Top = 84.818897640000000000
          Width = 62.362204720000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'C'#243'd. Dcto')
          ParentFont = False
        end
        object mmTitEmissao: TfrxMemoView
          AllowVectorExport = True
          Left = 449.023810000000000000
          Top = 84.818897640000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Emiss'#227'o')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 529.953000000000000000
          Top = 84.818897640000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Vencimento')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 685.323130000000000000
          Top = 84.818897640000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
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
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 867.472790000000000000
          Top = 84.818897640000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Vlr Aberto')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 944.961042440000000000
          Top = 84.818897640000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Vlr Pago')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 607.527830000000000000
          Top = 84.818897640000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Pgto')
          ParentFont = False
        end
        object mmTitFornecedor: TfrxMemoView
          AllowVectorExport = True
          Left = 98.761904760000000000
          Top = 84.818897640000000000
          Width = 224.881848270000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Fornecedor')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 1022.630490000000000000
          Top = 84.818897640000000000
          Width = 52.913368740000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Chegou?')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = -3.000000000000000000
          Top = 84.818897640000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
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
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 763.244590000000000000
          Top = 85.149660000000000000
          Width = 49.133841180000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'V. Acr'#233'.')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 815.378480000000000000
          Top = 85.149660000000000000
          Width = 49.133841180000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'V. Des.')
          ParentFont = False
        end
      end
      object Memo12: TfrxMemoView
        AllowVectorExport = True
        Left = 1.559060000000000000
        Top = 12.338590000000000000
        Width = 702.992580000000000000
        Height = 26.456710000000000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -19
        Font.Name = 'Microsoft Sans Serif'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[vTituloRelatorio]')
        ParentFont = False
      end
    end
  end
  object fdqryReciboLancamento: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_fornecedor.for_rsocial_nome,'
      '    case tb_pagamento.pag_tipo when '#39'CR'#39' then '#39'CREDITO'#39
      '                               when '#39'DP'#39' then '#39'DEBITO'#39
      '    end as tipo_pagamento,'
      '    tb_pagamento.pag_id,'
      '    tb_pagamento.pag_dt_emissao,'
      '    tb_pagamento.pag_fornecedor,'
      '    tb_pagamento.pag_dt_vencimento,'
      '    tb_pagamento.pag_documento,'
      '    tb_pagamento.pag_valor,'
      '    tb_pagamento.pag_observacao'
      'from tb_pagamento'
      
        '   left outer join tb_fornecedor on (tb_pagamento.pag_empresa = ' +
        'tb_fornecedor.for_empresa) and (tb_pagamento.pag_fornecedor = tb' +
        '_fornecedor.for_id)'
      'where '
      '   ('
      '      (tb_pagamento.pag_empresa = :pag_empresa)'
      '   and '
      '      (tb_pagamento.pag_id = :pag_id)'
      '   )')
    Left = 434
    Top = 184
    ParamData = <
      item
        Name = 'PAG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PAG_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryReciboLancamentoFOR_RSOCIAL_NOME: TStringField
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryReciboLancamentoPAG_DT_EMISSAO: TDateField
      FieldName = 'PAG_DT_EMISSAO'
      Origin = 'PAG_DT_EMISSAO'
    end
    object fdqryReciboLancamentoPAG_FORNECEDOR: TIntegerField
      FieldName = 'PAG_FORNECEDOR'
      Origin = 'PAG_FORNECEDOR'
    end
    object fdqryReciboLancamentoPAG_DT_VENCIMENTO: TDateField
      FieldName = 'PAG_DT_VENCIMENTO'
      Origin = 'PAG_DT_VENCIMENTO'
    end
    object fdqryReciboLancamentoPAG_DOCUMENTO: TStringField
      FieldName = 'PAG_DOCUMENTO'
      Origin = 'PAG_DOCUMENTO'
    end
    object fdqryReciboLancamentoPAG_VALOR: TBCDField
      FieldName = 'PAG_VALOR'
      Origin = 'PAG_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryReciboLancamentoTIPO_PAGAMENTO: TStringField
      FieldName = 'TIPO_PAGAMENTO'
      Origin = 'TIPO_PAGAMENTO'
      FixedChar = True
      Size = 7
    end
    object fdqryReciboLancamentoPAG_ID: TIntegerField
      FieldName = 'PAG_ID'
      Origin = 'PAG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryReciboLancamentoPAG_OBSERVACAO: TBlobField
      FieldName = 'PAG_OBSERVACAO'
      Origin = 'PAG_OBSERVACAO'
    end
  end
  object fdqryLISTA_PAGAMENTO_REPLICADOS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPagamento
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
      '    tb_pagamento.pag_status_duplicata,'
      '    tb_pagamento.pag_documento,'
      
        '    (tb_pagamento.pag_parcela || '#39'/'#39' || tb_pagamento.pag_nr_parc' +
        'elas) as PARCELA,'
      '    tb_pagamento.pag_valor,'
      '    tb_pagamento.pag_valor_desconto,'
      '    tb_pagamento.pag_valor_acrescimo,'
      '    ( coalesce(tb_pagamento.pag_valor, 0)) as VALOR_DOCUMENTO,'
      
        '    (select coalesce(valor_aberto, 0) from sp_pagamento_aberto(t' +
        'b_pagamento.pag_empresa, tb_pagamento.pag_id, current_date)) as ' +
        'VALOR_ABERTO,'
      '    tb_pagamento.pag_usuario,'
      '    tb_pagamento.pag_aberto,'
      '    tb_pagamento.pag_selecionado,'
      '    tb_pagamento.pag_observacao,'
      '    tb_pagamento.pag_origem,'
      '    tb_pagamento.pag_plano_contas,'
      '    tb_pagamento.pag_id_origem,'
      '    tb_pagamento.pag_conta_debito,'
      '    tb_pagamento.pag_conta_credito,'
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
      '      (tb_pagamento.pag_origem = :pag_origem)'
      '   and '
      '      (tb_pagamento.pag_id_origem = :pag_id_origem)'
      '   )'
      'order by tb_pagamento.pag_id ')
    Left = 94
    Top = 281
    ParamData = <
      item
        Name = 'PAG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PAG_ORIGEM'
        DataType = ftString
        ParamType = ptInput
        Size = 30
      end
      item
        Name = 'PAG_ID_ORIGEM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PAGAMENTO_REPLICADOSPAG_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PAG_ID'
      Origin = 'PAG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PAGAMENTO_REPLICADOSPAG_EMPRESA: TIntegerField
      FieldName = 'PAG_EMPRESA'
      Origin = 'PAG_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PAGAMENTO_REPLICADOSPAG_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'PAG_TIPO'
      Origin = 'PAG_TIPO'
      Size = 2
    end
    object fdqryLISTA_PAGAMENTO_REPLICADOSPAG_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PAG_STATUS'
      Origin = 'PAG_STATUS'
      Size = 2
    end
    object fdqryLISTA_PAGAMENTO_REPLICADOSPAG_FORNECEDOR: TIntegerField
      DisplayLabel = 'Fornecedor'
      FieldName = 'PAG_FORNECEDOR'
      Origin = 'PAG_FORNECEDOR'
    end
    object fdqryLISTA_PAGAMENTO_REPLICADOSPAG_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'PAG_DT_EMISSAO'
      Origin = 'PAG_DT_EMISSAO'
    end
    object fdqryLISTA_PAGAMENTO_REPLICADOSPAG_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Dt. Vencimento'
      FieldName = 'PAG_DT_VENCIMENTO'
      Origin = 'PAG_DT_VENCIMENTO'
    end
    object fdqryLISTA_PAGAMENTO_REPLICADOSPAG_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora Lan'#231'amento'
      FieldName = 'PAG_DT_LANCAMENTO'
      Origin = 'PAG_DT_LANCAMENTO'
      DisplayFormat = ',0.00'
      EditMask = ',0.00'
    end
    object fdqryLISTA_PAGAMENTO_REPLICADOSPAG_DOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'PAG_DOCUMENTO'
      Origin = 'PAG_DOCUMENTO'
    end
    object fdqryLISTA_PAGAMENTO_REPLICADOSPARCELA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Parcela'
      FieldName = 'PARCELA'
      Origin = 'PARCELA'
      ProviderFlags = []
      ReadOnly = True
      Size = 23
    end
    object fdqryLISTA_PAGAMENTO_REPLICADOSPAG_VALOR: TBCDField
      DisplayLabel = 'Valor '
      FieldName = 'PAG_VALOR'
      Origin = 'PAG_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PAGAMENTO_REPLICADOSPAG_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'PAG_VALOR_DESCONTO'
      Origin = 'PAG_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PAGAMENTO_REPLICADOSPAG_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Valor Acr'#233'scimo'
      FieldName = 'PAG_VALOR_ACRESCIMO'
      Origin = 'PAG_VALOR_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PAGAMENTO_REPLICADOSVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Documento'
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PAGAMENTO_REPLICADOSVALOR_ABERTO: TBCDField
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
    object fdqryLISTA_PAGAMENTO_REPLICADOSPAG_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'PAG_USUARIO'
      Origin = 'PAG_USUARIO'
    end
    object fdqryLISTA_PAGAMENTO_REPLICADOSPAG_ABERTO: TStringField
      DisplayLabel = 'Aberto'
      FieldName = 'PAG_ABERTO'
      Origin = 'PAG_ABERTO'
      Size = 1
    end
    object fdqryLISTA_PAGAMENTO_REPLICADOSPAG_SELECIONADO: TStringField
      FieldName = 'PAG_SELECIONADO'
      Origin = 'PAG_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_PAGAMENTO_REPLICADOSPAG_OBSERVACAO: TBlobField
      FieldName = 'PAG_OBSERVACAO'
      Origin = 'PAG_OBSERVACAO'
    end
    object fdqryLISTA_PAGAMENTO_REPLICADOSPAG_ORIGEM: TStringField
      FieldName = 'PAG_ORIGEM'
      Origin = 'PAG_ORIGEM'
      Required = True
      Size = 30
    end
    object fdqryLISTA_PAGAMENTO_REPLICADOSPAG_PLANO_CONTAS: TIntegerField
      FieldName = 'PAG_PLANO_CONTAS'
      Origin = 'PAG_PLANO_CONTAS'
    end
    object fdqryLISTA_PAGAMENTO_REPLICADOSPAG_ID_ORIGEM: TIntegerField
      FieldName = 'PAG_ID_ORIGEM'
      Origin = 'PAG_ID_ORIGEM'
    end
    object fdqryLISTA_PAGAMENTO_REPLICADOSFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PAGAMENTO_REPLICADOSPLC_CODIGO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PLC_CODIGO'
      Origin = 'PLC_CODIGO'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryLISTA_PAGAMENTO_REPLICADOSPLC_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PLC_DESCRICAO'
      Origin = 'PLC_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_PAGAMENTO_REPLICADOSPAG_CONTA_DEBITO: TIntegerField
      FieldName = 'PAG_CONTA_DEBITO'
      Origin = 'PAG_CONTA_DEBITO'
    end
    object fdqryLISTA_PAGAMENTO_REPLICADOSPAG_CONTA_CREDITO: TIntegerField
      FieldName = 'PAG_CONTA_CREDITO'
      Origin = 'PAG_CONTA_CREDITO'
    end
    object fdqryLISTA_PAGAMENTO_REPLICADOSPAG_STATUS_DUPLICATA: TStringField
      FieldName = 'PAG_STATUS_DUPLICATA'
      Origin = 'PAG_STATUS_DUPLICATA'
      Size = 1
    end
  end
  object dsLISTA_PAGAMENTO_REPLICADOS: TDataSource
    DataSet = fdqryLISTA_PAGAMENTO_REPLICADOS
    Left = 94
    Top = 329
  end
  object frxdbReciboLancamento: TfrxDBDataset
    UserName = 'frxDBDatasetReciboLancamento'
    CloseDataSource = False
    FieldAliases.Strings = (
      'FOR_RSOCIAL_NOME=FOR_RSOCIAL_NOME'
      'PAG_DT_EMISSAO=PAG_DT_EMISSAO'
      'PAG_FORNECEDOR=PAG_FORNECEDOR'
      'PAG_DT_VENCIMENTO=PAG_DT_VENCIMENTO'
      'PAG_DOCUMENTO=PAG_DOCUMENTO'
      'PAG_VALOR=PAG_VALOR'
      'TIPO_PAGAMENTO=TIPO_PAGAMENTO'
      'PAG_ID=PAG_ID'
      'PAG_OBSERVACAO=PAG_OBSERVACAO')
    DataSet = fdqryReciboLancamento
    BCDToCurrency = False
    DataSetOptions = []
    Left = 434
    Top = 233
  end
  object frxReciboLancamento: TfrxReport
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 45195.429873101850000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      '  '
      ''
      ''
      ''
      ''
      'begin'
      ''
      'end.')
    Left = 434
    Top = 281
    Datasets = <
      item
        DataSet = frxdbReciboLancamento
        DataSetName = 'frxDBDatasetReciboLancamento'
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
        Name = 'vMensalista'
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
    object ReImpressaoLancamentoPagamento: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 148.500000000000000000
      PaperSize = 256
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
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
        Height = 464.882190000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        DataSet = frxdbReciboLancamento
        DataSetName = 'frxDBDatasetReciboLancamento'
        RowCount = 0
        object Memo1: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Top = 65.708720000000000000
          Width = 755.906000000000000000
          Height = 0.102350000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 549.961040000000000000
          Top = 40.574830000000000000
          Width = 206.165430000000000000
          Height = 22.677165350000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Data Emiss'#227'o: [Date]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 0.220470000000000000
          Top = 40.574830000000000000
          Width = 544.252258980000000000
          Height = 22.677170240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Comprovante de lan'#231'amento de pagamento')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo47: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Top = 7.559059999999999000
          Width = 755.906000000000000000
          Height = 26.456700240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 2.897650000000000000
          Top = 341.779840000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Observa'#231#227'o:')
          ParentFont = False
          WordBreak = True
        end
        object Memo3: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Top = 360.897960000000000000
          Width = 755.906000000000000000
          Height = 102.047310000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetReciboLancamento."PAG_OBSERVACAO"]')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 2.220470000000000000
          Top = 77.960730000000000000
          Width = 151.181200000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'C'#243'digo do pagamento: ')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 2.220470000000000000
          Top = 111.637910000000000000
          Width = 170.078850000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Documento de refer'#234'ncia: ')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 2.220470000000000000
          Top = 146.354389290000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Fornecedor: ')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 2.220470000000000000
          Top = 181.236279060000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Valor R$: ')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 2.000000000000000000
          Top = 216.007932600000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Data: ')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 2.897650000000000000
          Top = 250.779586140000000000
          Width = 39.685039370000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Tipo: ')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 77.811070000000000000
          Top = 319.496290000000000000
          Width = 600.945270000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          HAlign = haCenter
          Memo.UTF8W = (
            'Assinatura')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 152.960730000000000000
          Top = 77.960730000000000000
          Width = 154.960730000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetReciboLancamento."PAG_ID"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 172.519790000000000000
          Top = 111.637910000000000000
          Width = 162.519790000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetReciboLancamento."PAG_DOCUMENTO"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 146.551330000000000000
          Width = 668.976810000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetReciboLancamento."PAG_FORNECEDOR"] - [frxDBDatasetR' +
              'eciboLancamento."FOR_RSOCIAL_NOME"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 66.472480000000000000
          Top = 181.236279060000000000
          Width = 257.008040000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetReciboLancamento."PAG_VALOR"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 40.015770000000000000
          Top = 216.007932600000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetReciboLancamento."PAG_DT_EMISSAO"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 42.574830000000000000
          Top = 250.779586140000000000
          Width = 257.008040000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetReciboLancamento."TIPO_PAGAMENTO"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 158.740260000000000000
          Top = 216.007932600000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Vencimento: ')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 244.669450000000000000
          Top = 216.007932600000000000
          Width = 257.008040000000000000
          Height = 18.897650000000000000
          DataField = 'PAG_DT_VENCIMENTO'
          DataSet = frxdbReciboLancamento
          DataSetName = 'frxDBDatasetReciboLancamento'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetReciboLancamento."PAG_DT_VENCIMENTO"]')
          ParentFont = False
        end
      end
    end
  end
  object frxRELATORIO_PGTO_ANAL_ME: TfrxReport
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 45225.558773391210000000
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
      
        '  if (<frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_DT_VENCIMENTO">' +
        ' < Date) And ((<frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_STATUS' +
        '"> = '#39'ABERTO'#39') Or (<frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_ST' +
        'ATUS"> = '#39'PARC.BX'#39'))then'
      '    begin                 '
      '      memoStatus.Font.Color := clRed;'
      '      memoTipo.Font.Color := clRed;'
      '      memoCodRecbto.Font.Color := clRed;  '
      '      memoCodDcto.Font.Color := clRed;  '
      '      memoDtEmissao.Font.Color := clRed;  '
      '      memoVencimento.Font.Color := clRed;  '
      '      memoVlrDcto.Font.Color := clRed;  '
      '      memoVlrAberto.Font.Color := clRed;  '
      '      memoVlrPago.Font.Color := clRed;'
      '      memoFornecedor.Font.Color := clRed;'
      '      memoDataPgto.Font.Color := clRed;'
      '      memoCNPJ.Font.Color := clRed;            '
      '    end              '
      '    else'
      '    begin                '
      '      memoStatus.Font.Color := clBlack;'
      '      memoTipo.Font.Color := clBlack;'
      '      memoCodRecbto.Font.Color := clBlack;  '
      '      memoCodDcto.Font.Color := clBlack;  '
      '      memoDtEmissao.Font.Color := clBlack;  '
      '      memoVencimento.Font.Color := clBlack;  '
      '      memoVlrDcto.Font.Color := clBlack;  '
      '      memoVlrAberto.Font.Color := clBlack;  '
      '      memoVlrPago.Font.Color := clBlack;'
      '      memoFornecedor.Font.Color := clBlack;'
      '      memoDataPgto.Font.Color := clBlack;'
      '      memoCNPJ.Font.Color := clBlack;          '
      '    end              '
      'end;'
      ''
      'procedure GroupHeader1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  if <frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_TIT_QUEBRA"> = '#39 +
        'Fornecedor'#39' Then'
      '  begin              '
      
        '    mmTitQuebra.Text := '#39'Fornecedor: '#39' + IntToStr(<frxDBDatasetR' +
        'ELATORIO_PGTO_ANALITICO."FOR_ID">) + '#39' - '#39' + <frxDBDatasetRELATO' +
        'RIO_PGTO_ANALITICO."FOR_RSOCIAL_NOME">;  '
      
        '    memoFornecedor.Visible := False;                            ' +
        '                                                  '
      '  end            '
      '  else                           '
      
        '  if <frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_TIT_QUEBRA"> = '#39 +
        'Data Emiss'#227'o'#39' Then'
      
        '    mmTitQuebra.Text := '#39'Data Emiss'#227'o: '#39' + DateToStr(<frxDBDatas' +
        'etRELATORIO_PGTO_ANALITICO."PAG_DT_EMISSAO">)  '
      '  else        '
      
        '  if <frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_TIT_QUEBRA"> = '#39 +
        'Data Vencimento'#39' Then'
      
        '    mmTitQuebra.Text := '#39'Data Vencimento: '#39' + DateToStr(<frxDBDa' +
        'tasetRELATORIO_PGTO_ANALITICO."PAG_DT_VENCIMENTO">)  '
      '  else          '
      
        '  if <frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_TIT_QUEBRA"> = '#39 +
        'Data Pagamento'#39' Then'
      
        '    mmTitQuebra.Text := '#39'Data Pagamento: '#39' + DateToStr(<frxDBDat' +
        'asetRELATORIO_PGTO_ANALITICO."PIT_DT_ACAO">);  '
      'end;'
      ''
      'procedure Memo34OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  if <frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_STATUS_DUPLICATA' +
        '"> = '#39'S'#39' then '
      '    memoStatusDuplicata.Text := '#39'SIM'#39'  '
      '  else                          '
      '    memoStatusDuplicata.Text := '#39'NAO'#39';      '
      'end;'
      ''
      'begin                    '
      'end.')
    Left = 647
    Top = 184
    Datasets = <
      item
        DataSet = frxdbdtstRELATORIO_PGTO_ANALITICO
        DataSetName = 'frxDBDatasetRELATORIO_PGTO_ANALITICO'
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
      end
      item
        Name = 'vTipoData'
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
    object RelContasPagarAnaliticoME: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 2.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 226.771800000000000000
        Width = 1077.166050000000000000
        OnBeforePrint = 'GroupHeader1OnBeforePrint'
        Condition = 'frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_QUEBRA"'
        object mmTitQuebra: TfrxMemoView
          AllowVectorExport = True
          Top = 1.439702860000011000
          Width = 753.535869050000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897637795275590000
        Top = 272.126160000000000000
        Width = 1077.166050000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRELATORIO_PGTO_ANALITICO
        DataSetName = 'frxDBDatasetRELATORIO_PGTO_ANALITICO'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1077.166050000000000000
          Height = 18.897637795275590000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object memoTipo: TfrxMemoView
          AllowVectorExport = True
          Left = 56.252010000000000000
          Top = 1.889763779527584000
          Width = 40.818882990000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_TIPO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object memoCodRecbto: TfrxMemoView
          AllowVectorExport = True
          Left = 426.724490000000000000
          Top = 1.889763779527584000
          Width = 56.692908500000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_ID"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object memoCodDcto: TfrxMemoView
          AllowVectorExport = True
          Left = 485.874150000000000000
          Top = 1.889763779527584000
          Width = 64.251958740000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_DOCUMENTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object memoDtEmissao: TfrxMemoView
          AllowVectorExport = True
          Left = 553.023810000000000000
          Top = 1.889763779527584000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_DT_EMISSAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object memoVencimento: TfrxMemoView
          AllowVectorExport = True
          Left = 633.953000000000000000
          Top = 1.889763779527584000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_DT_VENCIMENTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object memoVlrDcto: TfrxMemoView
          AllowVectorExport = True
          Left = 789.323130000000000000
          Top = 1.889763779527584000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_ANALITICO."VALOR_DOCUMENTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object memoVlrAberto: TfrxMemoView
          AllowVectorExport = True
          Left = 867.472790000000000000
          Top = 1.889763779527584000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_ANALITICO."VALOR_ABERTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object memoVlrPago: TfrxMemoView
          AllowVectorExport = True
          Left = 944.961042440000000000
          Top = 1.889763779527584000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_ANALITICO."VALOR_PAGO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object memoDataPgto: TfrxMemoView
          AllowVectorExport = True
          Left = 711.527830000000000000
          Top = 1.889763779527584000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DataField = 'PIT_DT_ACAO'
          DataSet = frxdbdtstRELATORIO_PGTO_ANALITICO
          DataSetName = 'frxDBDatasetRELATORIO_PGTO_ANALITICO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_ANALITICO."PIT_DT_ACAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object memoFornecedor: TfrxMemoView
          AllowVectorExport = True
          Left = 98.761904760000000000
          Top = 1.889763780000010000
          Width = 228.661378270000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetRELATORIO_PGTO_ANALITICO."FOR_ID">] - [<frxDBDatas' +
              'etRELATORIO_PGTO_ANALITICO."FOR_RSOCIAL_NOME">]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object memoStatusDuplicata: TfrxMemoView
          AllowVectorExport = True
          Left = 1022.630490000000000000
          Top = 1.889763779527584000
          Width = 52.913368740000000000
          Height = 15.118120000000000000
          OnBeforePrint = 'Memo34OnBeforePrint'
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_STATUS_DUPLICATA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object memoStatus: TfrxMemoView
          AllowVectorExport = True
          Left = -3.000000000000000000
          Top = 1.889763780000010000
          Width = 56.692950000000010000
          Height = 15.118120000000000000
          OnBeforePrint = 'memoStatusOnBeforePrint'
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_STATUS"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object memoCNPJ: TfrxMemoView
          AllowVectorExport = True
          Left = 329.700990000000000000
          Top = 1.889763780000010000
          Width = 94.488208500000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_ANALITICO."FOR_CNPJ_CPF"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897637800000000000
        Top = 487.559370000000000000
        Width = 1077.166050000000000000
        object Memo3: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1077.166050000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 1.889763779527584000
          Width = 404.409710000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 1001.575450000000000000
          Top = 1.889763780000010000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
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
        Width = 1077.166050000000000000
        object Memo28: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1077.166050000000000000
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
          Left = 789.323130000000000000
          Top = 3.779530000000022000
          Width = 75.590551181102400000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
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
            
              '[SUM(<frxDBDatasetRELATORIO_PGTO_ANALITICO."VALOR_DOCUMENTO">,Ma' +
              'sterData1)]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 867.472790000000000000
          Top = 3.779530000000022000
          Width = 75.590551181102400000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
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
            
              '[SUM(<frxDBDatasetRELATORIO_PGTO_ANALITICO."VALOR_ABERTO">,Maste' +
              'rData1)]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 944.961042440000000000
          Top = 3.779530000000022000
          Width = 75.590551181102400000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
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
            
              '[SUM(<frxDBDatasetRELATORIO_PGTO_ANALITICO."VALOR_PAGO">,MasterD' +
              'ata1)]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 688.850650000000000000
          Top = 3.779530000000022000
          Width = 98.267780000000000000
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
        Width = 1077.166050000000000000
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 789.323130000000000000
          Top = 3.779530000000022000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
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
            
              '[SUM(<frxDBDatasetRELATORIO_PGTO_ANALITICO."VALOR_DOCUMENTO">,Ma' +
              'sterData1)]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 867.472790000000000000
          Top = 3.779530000000022000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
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
            
              '[SUM(<frxDBDatasetRELATORIO_PGTO_ANALITICO."VALOR_ABERTO">,Maste' +
              'rData1)]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 944.961042440000000000
          Top = 3.779530000000022000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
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
            
              '[SUM(<frxDBDatasetRELATORIO_PGTO_ANALITICO."VALOR_PAGO">,MasterD' +
              'ata1)]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 688.850650000000000000
          Top = 3.779530000000022000
          Width = 98.267780000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total:')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 102.047244090000000000
        Top = 18.897650000000000000
        Width = 1077.166050000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Top = 83.149606300000000000
          Width = 1077.166050000000000000
          Height = 18.897650000000000000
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
          Left = 714.331170000000000000
          Top = 34.236215590000000000
          Width = 332.598640000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vEndEmpresa1]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 714.331170000000000000
          Top = 60.472436060000010000
          Width = 332.598640000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vEndEmpresa2]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 42.236215590000000000
          Width = 702.992580000000000000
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
          Left = 714.331401890000000000
          Top = 6.000000000000000000
          Width = 332.598408110000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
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
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 56.252010000000000000
          Top = 84.818897640000000000
          Width = 40.818882990000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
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
          Left = 426.724490000000000000
          Top = 84.818897640000000000
          Width = 56.692908500000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'C'#243'd. Pgto')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 485.874150000000000000
          Top = 84.818897640000000000
          Width = 64.251958740000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'C'#243'd. Dcto')
          ParentFont = False
        end
        object mmTitEmissao: TfrxMemoView
          AllowVectorExport = True
          Left = 553.023810000000000000
          Top = 84.818897640000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Emiss'#227'o')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 633.953000000000000000
          Top = 84.818897640000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Vencimento')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 789.323130000000000000
          Top = 84.818897640000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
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
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 867.472790000000000000
          Top = 84.818897640000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Vlr Aberto')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 944.961042440000000000
          Top = 84.818897640000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Vlr Pago')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 711.527830000000000000
          Top = 84.818897640000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Pgto')
          ParentFont = False
        end
        object mmTitFornecedor: TfrxMemoView
          AllowVectorExport = True
          Left = 98.761904760000000000
          Top = 84.818897640000000000
          Width = 228.661378270000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Fornecedor')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 1022.630490000000000000
          Top = 84.818897640000000000
          Width = 52.913368740000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Chegou?')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 329.700990000000000000
          Top = 84.818897640000000000
          Width = 94.488208500000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'CNPJ')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = -3.000000000000000000
          Top = 84.818897640000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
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
      end
      object Memo12: TfrxMemoView
        AllowVectorExport = True
        Left = 1.559060000000000000
        Top = 12.338590000000000000
        Width = 702.992580000000000000
        Height = 26.456710000000000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -19
        Font.Name = 'Microsoft Sans Serif'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[vTituloRelatorio]')
        ParentFont = False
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
        Width = 1077.166050000000000000
        Condition = '<frxDBDatasetRELATORIO_PGTO_ANALITICO."EMP_FANTASIA">'
        StartNewPage = True
        object frxDBDatasetRelContasReceberSinteticoEMP_FANTASIA: TfrxMemoView
          AllowVectorExport = True
          Top = 1.000000000000000000
          Width = 1077.166050000000000000
          Height = 18.897650000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Fill.BackColor = 15466455
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_ANALITICO."EMP_FANTASIA"]')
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
        Width = 1077.166050000000000000
        object Memo37: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1077.166050000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 692.630180000000000000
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
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 789.323130000000000000
          Top = 3.779530000000022000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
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
            
              '[SUM(<frxDBDatasetRELATORIO_PGTO_ANALITICO."VALOR_DOCUMENTO">,Ma' +
              'sterData1)]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 867.472790000000000000
          Top = 3.779530000000022000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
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
            
              '[SUM(<frxDBDatasetRELATORIO_PGTO_ANALITICO."VALOR_ABERTO">,Maste' +
              'rData1)]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 944.961042440000000000
          Top = 3.779530000000022000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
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
            
              '[SUM(<frxDBDatasetRELATORIO_PGTO_ANALITICO."VALOR_PAGO">,MasterD' +
              'ata1)]')
          ParentFont = False
        end
      end
    end
  end
  object frxRELATORIO_PGTO_SINT_ME: TfrxReport
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 45225.438141921290000000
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
    Left = 648
    Top = 232
    Datasets = <
      item
        DataSet = frxdbdtstRELATORIO_PGTO_SINTETICO
        DataSetName = 'frxDBDatasetRELATORIO_PGTO_SINTETICO'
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
    object RelContasPagarSinteticoME: TfrxReportPage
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
        Top = 230.551330000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRELATORIO_PGTO_SINTETICO
        DataSetName = 'frxDBDatasetRELATORIO_PGTO_SINTETICO'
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
        object frxDBDatasetRelContasReceberSinteticoCLI_RSOCIAL_NOME: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 3.779529999999994000
          Width = 430.866420000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetRELATORIO_PGTO_SINTETICO."FOR_ID">] - [<frxDBDatas' +
              'etRELATORIO_PGTO_SINTETICO."FOR_RSOCIAL_NOME">]')
          ParentFont = False
        end
        object frxDBDatasetRelContasReceberSinteticoVALOR_DOCUMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 439.189240000000000000
          Top = 3.779529999999994000
          Width = 102.047310000000000000
          Height = 15.118120000000000000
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
            '[frxDBDatasetRELATORIO_PGTO_SINTETICO."VALOR_DOCUMENTO"]')
          ParentFont = False
        end
        object frxDBDatasetRelContasReceberSinteticoVALOR_ABERTO: TfrxMemoView
          AllowVectorExport = True
          Left = 545.016080000000000000
          Top = 3.779529999999994000
          Width = 102.047244090000000000
          Height = 15.118120000000000000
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
          Highlight.Condition = '<frxDBDatasetRELATORIO_PGTO_SINTETICO."VALOR_ABERTO"> > 0'
          Highlight.FillType = ftBrush
          Highlight.Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_SINTETICO."VALOR_ABERTO"]')
          ParentFont = False
        end
        object frxDBDatasetRelContasReceberSinteticoVALOR_PAGO: TfrxMemoView
          AllowVectorExport = True
          Left = 650.842920000000000000
          Top = 3.779529999999994000
          Width = 102.047244090000000000
          Height = 15.118120000000000000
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
            '[frxDBDatasetRELATORIO_PGTO_SINTETICO."VALOR_PAGO"]')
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
        Top = 404.409710000000000000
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
          Top = 2.000000000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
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
        Top = 359.055350000000000000
        Width = 755.906000000000000000
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 439.189240000000000000
          Top = 3.779530000000022000
          Width = 102.047310000000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Sintetico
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
            
              '[SUM(<frxDBDatasetRELATORIO_PGTO_SINTETICO."VALOR_DOCUMENTO">,Ma' +
              'sterData1)]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 545.016080000000000000
          Top = 3.779530000000022000
          Width = 102.047244090000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Sintetico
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
            
              '[SUM(<frxDBDatasetRELATORIO_PGTO_SINTETICO."VALOR_ABERTO">,Maste' +
              'rData1)]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 650.842920000000000000
          Top = 3.779530000000022000
          Width = 102.047244090000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Sintetico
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
            
              '[SUM(<frxDBDatasetRELATORIO_PGTO_SINTETICO."VALOR_PAGO">,MasterD' +
              'ata1)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 340.157700000000000000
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
      end
      object PageHeader1: TfrxPageHeader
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
          Left = 3.779530000000000000
          Top = 84.826840000000000000
          Width = 752.126470000000000000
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
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 418.307294090000000000
          Top = 35.015745590000000000
          Width = 336.378170000000000000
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
          Left = 418.307294090000000000
          Top = 64.251966060000000000
          Width = 336.378170000000000000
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
          Left = 5.338590000000000000
          Top = 3.779530000000001000
          Width = 408.189240000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 5.338590000000000000
          Top = 38.015770000000010000
          Width = 408.189240000000000000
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
          Left = 5.338590000000000000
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
          Left = 157.299320000000000000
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
          Left = 70.370130000000000000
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
          Left = 418.307525980000000000
          Top = 7.779530000000001000
          Width = 336.377938110000000000
          Height = 18.897637800000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[vNomeEmpresa]')
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 198.094620000000000000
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
          Left = 5.574830000000000000
          Top = 88.370130000000000000
          Width = 430.866420000000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Fornecedor')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 440.984540000000000000
          Top = 88.370130000000000000
          Width = 102.047310000000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Documento')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 546.811380000000000000
          Top = 88.370130000000000000
          Width = 102.047244090000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Sintetico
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
          Left = 652.638220000000000000
          Top = 88.370130000000000000
          Width = 102.047244090000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Sintetico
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
      end
      object GroupEmpresa: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 20.787401574803150000
        Top = 185.196970000000000000
        Width = 755.906000000000000000
        Condition = '<frxDBDatasetRELATORIO_PGTO_SINTETICO."EMP_FANTASIA">'
        StartNewPage = True
        object frxDBDatasetRelContasReceberSinteticoEMP_FANTASIA: TfrxMemoView
          AllowVectorExport = True
          Top = 1.000000000000000000
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Sintetico
          DataSetName = 'frxDBDatasetRelContasReceberSintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Fill.BackColor = 15466455
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_SINTETICO."EMP_FANTASIA"]')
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
        Top = 275.905690000000000000
        Width = 755.906000000000000000
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 440.984540000000000000
          Top = 3.220469999999978000
          Width = 102.047310000000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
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
            
              '[SUM(<frxDBDatasetRELATORIO_PGTO_SINTETICO."VALOR_DOCUMENTO">,Ma' +
              'sterData1)]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 652.638220000000000000
          Top = 3.220469999999978000
          Width = 102.047244090000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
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
            
              '[SUM(<frxDBDatasetRELATORIO_PGTO_SINTETICO."VALOR_PAGO">,MasterD' +
              'ata1)]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 546.811380000000000000
          Top = 3.220469999999978000
          Width = 102.047244090000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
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
            
              '[SUM(<frxDBDatasetRELATORIO_PGTO_SINTETICO."VALOR_ABERTO">,Maste' +
              'rData1)]')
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
        object Memo22: TfrxMemoView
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
      end
    end
  end
  object fdqryPAGAMENTO_CONFIG: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPagamento
    SQL.Strings = (
      'select *'
      'from tb_pagamento_config'
      'where '
      '   ('
      '      (tb_pagamento_config.pgc_empresa = :pgc_empresa)'
      '   )')
    Left = 894
    Top = 371
    ParamData = <
      item
        Name = 'PGC_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
      end>
    object fdqryPAGAMENTO_CONFIGPGC_EMPRESA: TIntegerField
      FieldName = 'PGC_EMPRESA'
      Origin = 'PGC_EMPRESA'
    end
    object fdqryPAGAMENTO_CONFIGPGC_FORN_DIFERENTES: TStringField
      FieldName = 'PGC_FORN_DIFERENTES'
      Origin = 'PGC_FORN_DIFERENTES'
      Size = 1
    end
    object fdqryPAGAMENTO_CONFIGPGC_QUEBRAR: TIntegerField
      FieldName = 'PGC_QUEBRAR'
      Origin = 'PGC_QUEBRAR'
    end
    object fdqryPAGAMENTO_CONFIGPGC_EXPANDIR: TStringField
      FieldName = 'PGC_EXPANDIR'
      Origin = 'PGC_EXPANDIR'
      Size = 1
    end
    object fdqryPAGAMENTO_CONFIGPGC_FUNDO_QUEBRA_COR: TStringField
      FieldName = 'PGC_FUNDO_QUEBRA_COR'
      Origin = 'PGC_FUNDO_QUEBRA_COR'
    end
    object fdqryPAGAMENTO_CONFIGPGC_FONTE_QUEBRA_COR: TStringField
      FieldName = 'PGC_FONTE_QUEBRA_COR'
      Origin = 'PGC_FONTE_QUEBRA_COR'
    end
    object fdqryPAGAMENTO_CONFIGPGC_FONTE_DESTAQUE_COR: TStringField
      FieldName = 'PGC_FONTE_DESTAQUE_COR'
      Origin = 'PGC_FONTE_DESTAQUE_COR'
    end
  end
  object dsPAGAMENTO_CONFIG: TDataSource
    AutoEdit = False
    DataSet = fdqryPAGAMENTO_CONFIG
    Left = 894
    Top = 435
  end
  object fdmtbPAGAMENTO: TFDMemTable
    FieldOptions.UpdatePersistent = True
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 912
    Top = 48
    object fdmtbPAGAMENTOPAG_DT_EMISSAO: TDateField
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'PAG_DT_EMISSAO'
      Origin = 'PAG_DT_EMISSAO'
    end
    object fdmtbPAGAMENTOPAG_DOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'PAG_DOCUMENTO'
      Origin = 'PAG_DOCUMENTO'
    end
    object fdmtbPAGAMENTOPAG_OBSERVACAO: TBlobField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'PAG_OBSERVACAO'
      Origin = 'PAG_OBSERVACAO'
    end
    object fdmtbPAGAMENTOPAG_PLANO_CONTAS: TIntegerField
      DisplayLabel = 'Plano de Contas'
      FieldName = 'PAG_PLANO_CONTAS'
      Origin = 'PAG_PLANO_CONTAS'
    end
    object fdmtbPAGAMENTOPAG_SISTEMA: TStringField
      DisplayLabel = 'Sistema'
      FieldName = 'PAG_SISTEMA'
      Origin = 'PAG_SISTEMA'
      Size = 1
    end
    object fdmtbPAGAMENTOPAG_PESSOA: TIntegerField
      DisplayLabel = 'Favorecido'
      FieldName = 'PAG_PESSOA'
      Origin = 'PAG_PESSOA'
    end
    object fdmtbPAGAMENTOPAG_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'PAG_ORIGEM'
      Origin = 'PAG_ORIGEM'
      Size = 30
    end
    object fdmtbPAGAMENTOPAG_ID_ORIGEM: TIntegerField
      DisplayLabel = 'C'#243'digo Origem'
      FieldName = 'PAG_ID_ORIGEM'
      Origin = 'PAG_ID_ORIGEM'
    end
    object fdmtbPAGAMENTOPAG_ESPECIE_MOEDA: TIntegerField
      DisplayLabel = 'Tipo Documento'
      FieldName = 'PAG_ESPECIE_MOEDA'
      Origin = 'PAG_ESPECIE_MOEDA'
    end
    object fdmtbPAGAMENTOPAG_ORIGEM_ITEM: TIntegerField
      FieldName = 'PAG_ORIGEM_ITEM'
    end
    object fdmtbPAGAMENTOPAG_CENTRO_CUSTO: TIntegerField
      FieldName = 'PAG_CENTRO_CUSTO'
    end
  end
  object dsPAGAMENTO: TDataSource
    DataSet = fdmtbPAGAMENTO
    Left = 912
    Top = 96
  end
  object fdmtbPARCELAS: TFDMemTable
    FieldOptions.UpdatePersistent = True
    IndexFieldNames = 'PAG_PARCELA'
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 912
    Top = 144
    object fdmtbPARCELASPAG_DT_EMISSAO: TDateField
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'PAG_DT_EMISSAO'
      Origin = 'PAG_DT_EMISSAO'
    end
    object fdmtbPARCELASPAG_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Vencimento'
      FieldName = 'PAG_DT_VENCIMENTO'
      Origin = 'PAG_DT_VENCIMENTO'
    end
    object fdmtbPARCELASPAG_DOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'PAG_DOCUMENTO'
      Origin = 'PAG_DOCUMENTO'
    end
    object fdmtbPARCELASPAG_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'PAG_VALOR'
      Origin = 'PAG_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdmtbPARCELASPAG_PARCELA: TIntegerField
      DisplayLabel = 'Parcela'
      FieldName = 'PAG_PARCELA'
      Origin = 'PAG_PARCELA'
    end
    object fdmtbPARCELASPAG_NR_PARCELAS: TIntegerField
      DisplayLabel = 'Nr. Parcelas'
      FieldName = 'PAG_NR_PARCELAS'
      Origin = 'PAG_NR_PARCELAS'
    end
    object fdmtbPARCELASPAG_DIAS: TIntegerField
      DisplayLabel = 'Dias'
      FieldName = 'PAG_DIAS'
    end
  end
  object dsPARCELAS: TDataSource
    DataSet = fdmtbPARCELAS
    Left = 912
    Top = 192
  end
end
