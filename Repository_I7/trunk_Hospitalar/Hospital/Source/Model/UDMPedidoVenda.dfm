object DMPedidoVenda: TDMPedidoVenda
  Height = 626
  Width = 1312
  object fdtrnsPedidoVenda: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 88
    Top = 5
  end
  object fdqryLISTA_PEDIDO_VENDA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_guias.pev_empresa,'
      '    tb_guias.pev_id,'
      '    tb_guias.pev_dt_emissao,'
      '    tb_guias.pev_cliente,'
      '    tb_guias.pev_dependente,'
      '    tb_guias.pev_dt_lancamento,'
      '    tb_guias.pev_valor_total,'
      '    tb_guias.pev_status,'
      '    tb_guias.pev_forma_pagamento,'
      '    tb_guias.pev_origem,'
      
        '    case when coalesce(tb_guias.pev_dependente, 0) = 0          ' +
        '             then tb_guias.pev_rsocial_nome'
      
        '         when tb_guias.pev_cliente = tb_guias.pev_dependente the' +
        'n tb_cliente.cli_rsocial_nome'
      
        '                                                             els' +
        'e tb_dependente.dep_nome'
      '    end as pev_rsocial_nome,'
      
        '    case when coalesce(tb_guias.pev_dependente, 0) = 0          ' +
        '          then tb_guias.pev_endereco'
      
        '         when tb_guias.pev_cliente = tb_guias.pev_dependente the' +
        'n tb_cliente.cli_endereco'
      
        '                                                             els' +
        'e tb_dependente.dep_endereco'
      '    end as pev_endereco,'
      
        '    case when coalesce(tb_guias.pev_dependente, 0) = 0          ' +
        '          then tb_guias.pev_numero'
      
        '         when tb_guias.pev_cliente = tb_guias.pev_dependente the' +
        'n tb_cliente.cli_numero'
      
        '                                                             els' +
        'e  tb_dependente.dep_numero'
      '    end as pev_numero,'
      
        '    case when coalesce(tb_guias.pev_dependente, 0) = 0          ' +
        '          then tb_guias.pev_bairro'
      
        '         when tb_guias.pev_cliente = tb_guias.pev_dependente the' +
        'n tb_cliente.cli_bairro'
      
        '                                                             els' +
        'e tb_dependente.dep_bairro'
      '    end as pev_bairro,'
      
        '    case when coalesce(tb_guias.pev_dependente, 0) = 0          ' +
        '          then tb_guias.pev_cidade'
      
        '         when tb_guias.pev_cliente = tb_guias.pev_dependente the' +
        'n tb_cidade.cid_nome'
      
        '                                                             els' +
        'e cidade_dep.cid_nome'
      '    end as pev_cidade,'
      
        '    case when coalesce(tb_guias.pev_dependente, 0) = 0          ' +
        '          then tb_guias.pev_cnpj_cpf'
      
        '         when tb_guias.pev_cliente = tb_guias.pev_dependente the' +
        'n tb_cliente.cli_cnpj_cpf'
      
        '                                                             els' +
        'e tb_dependente.dep_cpf'
      '    end as pev_cnpj_cpf,'
      
        '    case when coalesce(tb_guias.pev_dependente, 0) = 0          ' +
        '          then tb_guias.pev_ie_rg'
      
        '         when tb_guias.pev_cliente = tb_guias.pev_dependente the' +
        'n tb_cliente.cli_ie_rg'
      
        '                                                             els' +
        'e tb_dependente.dep_rg'
      '    end as pev_ie_rg,'
      ''
      
        '    case when coalesce(tb_guias.pev_dependente, 0) = 0          ' +
        '          then tb_guias.pev_telefone'
      
        '         when tb_guias.pev_cliente = tb_guias.pev_dependente the' +
        'n tb_cliente.cli_telefone'
      
        '                                                             els' +
        'e tb_dependente.dep_celular'
      '    end as pev_telefone,'
      ''
      
        '    case when coalesce(tb_guias.pev_dependente, 0) = 0          ' +
        '          then tb_guias.pev_uf'
      
        '         when tb_guias.pev_cliente = tb_guias.pev_dependente the' +
        'n tb_estado.est_sigla'
      
        '                                                             els' +
        'e estado_dep.est_sigla'
      '    end as pev_uf,'
      ''
      
        '    case when coalesce(tb_guias.pev_dependente, 0) = 0          ' +
        '          then tb_guias.pev_cep'
      
        '         when tb_guias.pev_cliente = tb_guias.pev_dependente the' +
        'n tb_cliente.cli_cep'
      
        '                                                             els' +
        'e tb_dependente.dep_cep'
      '    end as pev_cep,'
      '    tb_forma_pagto.fpg_descricao,'
      '    tb_tabela_preco.tbp_descricao, '
      '    tb_fornecedor.for_rsocial_nome,'
      '    tb_tipo_servico.tps_descricao,'
      
        '    case when tb_forma_pagto.fpg_especie_moeda = '#39'DN'#39' then tb_fo' +
        'rma_pagto.fpg_descricao'
      
        '         when tb_forma_pagto.fpg_especie_moeda = '#39'PX'#39' then tb_fo' +
        'rma_pagto.fpg_descricao'
      
        '         else tb_forma_pagto.fpg_descricao || '#39' '#39' || tb_guias.pe' +
        'v_parcelas || '#39'x'#39' || Cast(tb_guias.pev_valor_total / tb_guias.pe' +
        'v_parcelas as numeric(10,2))'
      '    end as pev_parcelamento,'
      
        '    coalesce(emp_titular.cli_rsocial_nome, '#39'SEM EMPRESA'#39') as pev' +
        '_nome_empresa'
      'from tb_guias'
      
        '   left outer join tb_cliente on (tb_guias.pev_empresa = tb_clie' +
        'nte.cli_empresa) and (tb_guias.pev_cliente = tb_cliente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      ''
      
        '   left outer join tb_dependente on (tb_guias.pev_empresa = tb_d' +
        'ependente.dep_empresa) and (tb_guias.pev_dependente = tb_depende' +
        'nte.dep_id)'
      
        '   left outer join tb_cidade cidade_dep on (tb_dependente.dep_ci' +
        'dade = cidade_dep.cid_id)'
      
        '   left outer join tb_estado estado_dep on (cidade_dep.cid_estad' +
        'o = estado_dep.est_id)'
      ''
      
        '   left outer join tb_forma_pagto on (tb_guias.pev_empresa = tb_' +
        'forma_pagto.fpg_empresa) and (tb_guias.pev_forma_pagamento = tb_' +
        'forma_pagto.fpg_id)'
      
        '   left outer join tb_fornecedor on (tb_guias.pev_empresa = tb_f' +
        'ornecedor.for_empresa) and (tb_guias.pev_fornecedor = tb_fornece' +
        'dor.for_id)'
      
        '   left outer join tb_tabela_preco on (tb_guias.pev_empresa = tb' +
        '_tabela_preco.tbp_empresa) and (tb_guias.pev_tabela_preco = tb_t' +
        'abela_preco.tbp_id)'
      
        '   left outer join tb_tipo_servico on (tb_guias.pev_tipo_guia = ' +
        'tb_tipo_servico.tps_id)'
      ''
      
        '   left outer join tb_cliente emp_titular on (tb_guias.pev_empre' +
        'sa = emp_titular.cli_empresa) and (tb_guias.pev_emp_titular = em' +
        'p_titular.cli_id)'
      'where '
      '   ('
      '      (tb_guias.pev_empresa = :pev_empresa)'
      '   and '
      '      (tb_guias.pev_dt_emissao = current_date)'
      '   and '
      '      (tb_guias.pev_status <> '#39'C'#39')'
      '   )'
      ''
      'order by tb_guias.pev_id desc')
    Left = 88
    Top = 52
    ParamData = <
      item
        Name = 'PEV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_PEDIDO_VENDAPEV_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PEV_STATUS'
      Origin = 'PEV_STATUS'
      Required = True
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_ID: TIntegerField
      DisplayLabel = 'C'#243'd. Guia'
      FieldName = 'PEV_ID'
      Origin = 'PEV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'PEV_DT_EMISSAO'
      Origin = 'PEV_DT_EMISSAO'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_CLIENTE: TIntegerField
      DisplayLabel = 'C'#243'd. Cliente'
      FieldName = 'PEV_CLIENTE'
      Origin = 'PEV_CLIENTE'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Dt. Lan'#231'amento'
      FieldName = 'PEV_DT_LANCAMENTO'
      Origin = 'PEV_DT_LANCAMENTO'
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
    object fdqryLISTA_PEDIDO_VENDAFPG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Forma de Pagamento'
      FieldName = 'FPG_DESCRICAO'
      Origin = 'FPG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Cliente'
      FieldName = 'PEV_RSOCIAL_NOME'
      Origin = 'PEV_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Endere'#231'o'
      FieldName = 'PEV_ENDERECO'
      Origin = 'PEV_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_NUMERO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'N'#250'mero'
      FieldName = 'PEV_NUMERO'
      Origin = 'PEV_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Bairro'
      FieldName = 'PEV_BAIRRO'
      Origin = 'PEV_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_CIDADE: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cidade'
      FieldName = 'PEV_CIDADE'
      Origin = 'PEV_CIDADE'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'CPF'
      FieldName = 'PEV_CNPJ_CPF'
      Origin = 'PEV_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_IE_RG: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'RG'
      FieldName = 'PEV_IE_RG'
      Origin = 'PEV_IE_RG'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Telefone'
      FieldName = 'PEV_TELEFONE'
      Origin = 'PEV_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_UF: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Estado'
      FieldName = 'PEV_UF'
      Origin = 'PEV_UF'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_CEP: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'CEP'
      FieldName = 'PEV_CEP'
      Origin = 'PEV_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_EMPRESA: TIntegerField
      FieldName = 'PEV_EMPRESA'
      Origin = 'PEV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_FORMA_PAGAMENTO: TIntegerField
      DisplayLabel = 'Pagamento'
      FieldName = 'PEV_FORMA_PAGAMENTO'
      Origin = 'PEV_FORMA_PAGAMENTO'
    end
    object fdqryLISTA_PEDIDO_VENDATBP_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo Plano'
      FieldName = 'TBP_DESCRICAO'
      Origin = 'TBP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_VENDAFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'M'#233'dico'
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_VENDATPS_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo Guia'
      FieldName = 'TPS_DESCRICAO'
      Origin = 'TPS_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_ORIGEM: TStringField
      DisplayLabel = 'Classifica'#231#227'o'
      DisplayWidth = 12
      FieldName = 'PEV_ORIGEM'
      Origin = 'PEV_ORIGEM'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_PARCELAMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_PARCELAMENTO'
      Origin = 'PEV_PARCELAMENTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 134
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_NOME_EMPRESA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Empresa'
      FieldName = 'PEV_NOME_EMPRESA'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object fdqryTB_PEDIDO_VENDA: TFDQuery
    OnCalcFields = fdqryTB_PEDIDO_VENDACalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select tb_guias.*'
      'from tb_guias'
      'where '
      '   ('
      '      (tb_guias.pev_empresa = :pev_empresa)'
      '   and '
      '      (tb_guias.pev_id = :pev_id)'
      '   )')
    Left = 276
    Top = 52
    ParamData = <
      item
        Name = 'PEV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PEV_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_PEDIDO_VENDAFC_PEDIDO_COMISSAO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_PEDIDO_COMISSAO'
    end
    object fdqryTB_PEDIDO_VENDAFC_PEDIDO_SUBTOTAL: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_PEDIDO_SUBTOTAL'
    end
    object fdqryTB_PEDIDO_VENDAFC_PEDIDO_DESCONTO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_PEDIDO_DESCONTO'
    end
    object fdqryTB_PEDIDO_VENDAFC_PEDIDO_ACRESCIMO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_PEDIDO_ACRESCIMO'
    end
    object fdqryTB_PEDIDO_VENDAFC_PEDIDO_TOTAL: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_PEDIDO_TOTAL'
    end
    object fdqryTB_PEDIDO_VENDAFC_TOTAL_NOTA: TCurrencyField
      DisplayLabel = 'Total Nota Fiscal'
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_NOTA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_PEDIDO_VENDAFC_VALOR_RECEBER_RESTANTE: TFloatField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_RECEBER_RESTANTE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
    end
    object fdqryTB_PEDIDO_VENDAFC_VALOR_DESC_RAT: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_DESC_RAT'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_PEDIDO_VENDAFC_VALOR_ACRES_RAT: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_ACRES_RAT'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_PEDIDO_VENDAPEV_ACRESC_DESC_NF: TStringField
      DisplayLabel = 'Destaca Acr'#233'sc/Desc NF'
      FieldName = 'PEV_ACRESC_DESC_NF'
      Origin = 'PEV_ACRESC_DESC_NF'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_TIPO_DESCONTO: TStringField
      DisplayLabel = 'Tipo Desconto'
      FieldName = 'PEV_TIPO_DESCONTO'
      Origin = 'PEV_TIPO_DESCONTO'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'PEV_DESCONTO'
      Origin = 'PEV_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_DESC_RAT: TBCDField
      DisplayLabel = 'Valor Desc. Rateado'
      FieldName = 'PEV_VALOR_DESC_RAT'
      Origin = 'PEV_VALOR_DESC_RAT'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAFC_VOLUME: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VOLUME'
      DisplayFormat = ',0.00'
    end
    object fdqryTB_PEDIDO_VENDAFC_PESO_BRUTO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_PESO_BRUTO'
      DisplayFormat = ',0.00'
    end
    object fdqryTB_PEDIDO_VENDAFC_PESO_LIQUIDO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_PESO_LIQUIDO'
      DisplayFormat = ',0.00'
    end
    object fdqryTB_PEDIDO_VENDAFC_METRAGEM_CUBICA: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_METRAGEM_CUBICA'
    end
    object fdqryTB_PEDIDO_VENDAFC_TOTAL_RECEBER: TCurrencyField
      DisplayLabel = 'Total '#224' Receber'
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_RECEBER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_PEDIDO_VENDAFC_SALDO_FLEX: TCurrencyField
      DisplayLabel = 'Saldo Flex'
      FieldKind = fkInternalCalc
      FieldName = 'FC_SALDO_FLEX'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_PEDIDO_VENDAFC_VALOR_DOLLAR: TCurrencyField
      DisplayLabel = 'Valor Dollar Net'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_DOLLAR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_PEDIDO_VENDAFC_PEDIDO_COMISSAO_SUPERVISOR: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_PEDIDO_COMISSAO_SUPERVISOR'
    end
    object fdqryTB_PEDIDO_VENDAPEV_EMPRESA: TIntegerField
      FieldName = 'PEV_EMPRESA'
      Origin = 'PEV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PEDIDO_VENDAPEV_ID: TIntegerField
      FieldName = 'PEV_ID'
      Origin = 'PEV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PEDIDO_VENDAPEV_DT_EMISSAO: TDateField
      FieldName = 'PEV_DT_EMISSAO'
      Origin = 'PEV_DT_EMISSAO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_CLIENTE: TIntegerField
      FieldName = 'PEV_CLIENTE'
      Origin = 'PEV_CLIENTE'
    end
    object fdqryTB_PEDIDO_VENDAPEV_VENDEDOR: TIntegerField
      FieldName = 'PEV_VENDEDOR'
      Origin = 'PEV_VENDEDOR'
    end
    object fdqryTB_PEDIDO_VENDAPEV_OBSERVACAO: TStringField
      FieldName = 'PEV_OBSERVACAO'
      Origin = 'PEV_OBSERVACAO'
      Size = 2000
    end
    object fdqryTB_PEDIDO_VENDAPEV_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'PEV_DT_LANCAMENTO'
      Origin = 'PEV_DT_LANCAMENTO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_USUARIO: TIntegerField
      FieldName = 'PEV_USUARIO'
      Origin = 'PEV_USUARIO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_SUB_TOTAL: TBCDField
      FieldName = 'PEV_SUB_TOTAL'
      Origin = 'PEV_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL: TBCDField
      FieldName = 'PEV_VALOR_TOTAL'
      Origin = 'PEV_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_DESCONTO: TBCDField
      FieldName = 'PEV_VALOR_DESCONTO'
      Origin = 'PEV_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_ACRESCIMO: TBCDField
      FieldName = 'PEV_VALOR_ACRESCIMO'
      Origin = 'PEV_VALOR_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_STATUS: TStringField
      FieldName = 'PEV_STATUS'
      Origin = 'PEV_STATUS'
      Required = True
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO: TIntegerField
      FieldName = 'PEV_FORMA_PAGAMENTO'
      Origin = 'PEV_FORMA_PAGAMENTO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_QTDE_ITENS: TIntegerField
      FieldName = 'PEV_QTDE_ITENS'
      Origin = 'PEV_QTDE_ITENS'
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_COMISSAO: TBCDField
      FieldName = 'PEV_VALOR_COMISSAO'
      Origin = 'PEV_VALOR_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_COD_PED_CLIENTE: TStringField
      FieldName = 'PEV_COD_PED_CLIENTE'
      Origin = 'PEV_COD_PED_CLIENTE'
    end
    object fdqryTB_PEDIDO_VENDAPEV_COD_PED_VENDEDOR: TStringField
      FieldName = 'PEV_COD_PED_VENDEDOR'
      Origin = 'PEV_COD_PED_VENDEDOR'
    end
    object fdqryTB_PEDIDO_VENDAPEV_DT_FATURAMENTO: TDateField
      FieldName = 'PEV_DT_FATURAMENTO'
      Origin = 'PEV_DT_FATURAMENTO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_DT_ENTREGA: TDateField
      FieldName = 'PEV_DT_ENTREGA'
      Origin = 'PEV_DT_ENTREGA'
    end
    object fdqryTB_PEDIDO_VENDAPEV_AJUSTE: TBCDField
      FieldName = 'PEV_AJUSTE'
      Origin = 'PEV_AJUSTE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_COMISSAO: TBCDField
      FieldName = 'PEV_COMISSAO'
      Origin = 'PEV_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_TIPO_FRETE: TIntegerField
      FieldName = 'PEV_TIPO_FRETE'
      Origin = 'PEV_TIPO_FRETE'
    end
    object fdqryTB_PEDIDO_VENDAPEV_TRANSPORTADOR: TIntegerField
      FieldName = 'PEV_TRANSPORTADOR'
      Origin = 'PEV_TRANSPORTADOR'
    end
    object fdqryTB_PEDIDO_VENDAPEV_MENSAGEM_ALERTA: TBlobField
      FieldName = 'PEV_MENSAGEM_ALERTA'
      Origin = 'PEV_MENSAGEM_ALERTA'
    end
    object fdqryTB_PEDIDO_VENDAPEV_LIMITE_CREDITO: TBCDField
      FieldName = 'PEV_LIMITE_CREDITO'
      Origin = 'PEV_LIMITE_CREDITO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_LIMITE_DISPONIVEL: TBCDField
      FieldName = 'PEV_LIMITE_DISPONIVEL'
      Origin = 'PEV_LIMITE_DISPONIVEL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_LIMITE_UTILIZADO: TBCDField
      FieldName = 'PEV_LIMITE_UTILIZADO'
      Origin = 'PEV_LIMITE_UTILIZADO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_DT_SAIDA: TDateField
      FieldName = 'PEV_DT_SAIDA'
      Origin = 'PEV_DT_SAIDA'
    end
    object fdqryTB_PEDIDO_VENDAPEV_VOLUME: TIntegerField
      FieldName = 'PEV_VOLUME'
      Origin = 'PEV_VOLUME'
    end
    object fdqryTB_PEDIDO_VENDAPEV_TOTAL_NOTA: TBCDField
      FieldName = 'PEV_TOTAL_NOTA'
      Origin = 'PEV_TOTAL_NOTA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL: TIntegerField
      FieldName = 'PEV_NOTA_FISCAL'
      Origin = 'PEV_NOTA_FISCAL'
    end
    object fdqryTB_PEDIDO_VENDAPEV_RECEPCAO_PEDIDO: TIntegerField
      FieldName = 'PEV_RECEPCAO_PEDIDO'
      Origin = 'PEV_RECEPCAO_PEDIDO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBER_AVISTA: TBCDField
      FieldName = 'PEV_VALOR_RECEBER_AVISTA'
      Origin = 'PEV_VALOR_RECEBER_AVISTA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBER_APRAZO: TBCDField
      FieldName = 'PEV_VALOR_RECEBER_APRAZO'
      Origin = 'PEV_VALOR_RECEBER_APRAZO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_DINHEIRO: TBCDField
      FieldName = 'PEV_VALOR_RECEBIDO_DINHEIRO'
      Origin = 'PEV_VALOR_RECEBIDO_DINHEIRO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CARTAO: TBCDField
      FieldName = 'PEV_VALOR_RECEBIDO_CARTAO'
      Origin = 'PEV_VALOR_RECEBIDO_CARTAO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CHEQUE: TBCDField
      FieldName = 'PEV_VALOR_RECEBIDO_CHEQUE'
      Origin = 'PEV_VALOR_RECEBIDO_CHEQUE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CREDITO: TBCDField
      FieldName = 'PEV_VALOR_RECEBIDO_CREDITO'
      Origin = 'PEV_VALOR_RECEBIDO_CREDITO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL_RECEBIDO: TBCDField
      FieldName = 'PEV_VALOR_TOTAL_RECEBIDO'
      Origin = 'PEV_VALOR_TOTAL_RECEBIDO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_NATUREZA_OPERACAO: TIntegerField
      FieldName = 'PEV_NATUREZA_OPERACAO'
      Origin = 'PEV_NATUREZA_OPERACAO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_IMPOSTO: TBCDField
      FieldName = 'PEV_VALOR_IMPOSTO'
      Origin = 'PEV_VALOR_IMPOSTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_TABELA_PRECO: TIntegerField
      FieldName = 'PEV_TABELA_PRECO'
      Origin = 'PEV_TABELA_PRECO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_PESO_LIQUIDO: TBCDField
      FieldName = 'PEV_PESO_LIQUIDO'
      Origin = 'PEV_PESO_LIQUIDO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_PESO_BRUTO: TBCDField
      FieldName = 'PEV_PESO_BRUTO'
      Origin = 'PEV_PESO_BRUTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_METRAGEM_CUBICA: TBCDField
      FieldName = 'PEV_METRAGEM_CUBICA'
      Origin = 'PEV_METRAGEM_CUBICA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_CONFERENTE: TIntegerField
      FieldName = 'PEV_CONFERENTE'
      Origin = 'PEV_CONFERENTE'
    end
    object fdqryTB_PEDIDO_VENDAPEV_EMBALADOR: TIntegerField
      FieldName = 'PEV_EMBALADOR'
      Origin = 'PEV_EMBALADOR'
    end
    object fdqryTB_PEDIDO_VENDAPEV_PEDIDO_TABLET: TIntegerField
      FieldName = 'PEV_PEDIDO_TABLET'
      Origin = 'PEV_PEDIDO_TABLET'
    end
    object fdqryTB_PEDIDO_VENDAPEV_CARGA: TIntegerField
      FieldName = 'PEV_CARGA'
      Origin = 'PEV_CARGA'
    end
    object fdqryTB_PEDIDO_VENDAPEV_PLACA: TStringField
      FieldName = 'PEV_PLACA'
      Origin = 'PEV_PLACA'
      Size = 8
    end
    object fdqryTB_PEDIDO_VENDAPEV_PLACA_UF: TStringField
      FieldName = 'PEV_PLACA_UF'
      Origin = 'PEV_PLACA_UF'
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_DESTACAR_TRANSP: TStringField
      FieldName = 'PEV_DESTACAR_TRANSP'
      Origin = 'PEV_DESTACAR_TRANSP'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_CARGA_ORDEM: TIntegerField
      FieldName = 'PEV_CARGA_ORDEM'
      Origin = 'PEV_CARGA_ORDEM'
    end
    object fdqryTB_PEDIDO_VENDAPEV_SELECIONADO: TStringField
      FieldName = 'PEV_SELECIONADO'
      Origin = 'PEV_SELECIONADO'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_SEL_IMPRESSAO: TStringField
      FieldName = 'PEV_SEL_IMPRESSAO'
      Origin = 'PEV_SEL_IMPRESSAO'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_CAIXA: TIntegerField
      FieldName = 'PEV_CAIXA'
      Origin = 'PEV_CAIXA'
    end
    object fdqryTB_PEDIDO_VENDAPEV_ORDEM_SERVICO: TIntegerField
      FieldName = 'PEV_ORDEM_SERVICO'
      Origin = 'PEV_ORDEM_SERVICO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_USUARIO_LIBERACAO: TIntegerField
      FieldName = 'PEV_USUARIO_LIBERACAO'
      Origin = 'PEV_USUARIO_LIBERACAO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_DT_LIBERACAO: TSQLTimeStampField
      FieldName = 'PEV_DT_LIBERACAO'
      Origin = 'PEV_DT_LIBERACAO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_SENHA_LIBERACAO: TIntegerField
      FieldName = 'PEV_SENHA_LIBERACAO'
      Origin = 'PEV_SENHA_LIBERACAO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_DT_CANCELAMENTO: TDateField
      FieldName = 'PEV_DT_CANCELAMENTO'
      Origin = 'PEV_DT_CANCELAMENTO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_DESP_ACESSORIA: TBCDField
      FieldName = 'PEV_DESP_ACESSORIA'
      Origin = 'PEV_DESP_ACESSORIA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_TIPO_ACRESCIMO: TStringField
      FieldName = 'PEV_TIPO_ACRESCIMO'
      Origin = 'PEV_TIPO_ACRESCIMO'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_ACRESCIMO: TBCDField
      FieldName = 'PEV_ACRESCIMO'
      Origin = 'PEV_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_CUSTO_MEDIO: TBCDField
      FieldName = 'PEV_VALOR_CUSTO_MEDIO'
      Origin = 'PEV_VALOR_CUSTO_MEDIO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_SALDO_FLEX: TBCDField
      FieldName = 'PEV_SALDO_FLEX'
      Origin = 'PEV_SALDO_FLEX'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_PRECO_VENDA_CUSTO: TStringField
      FieldName = 'PEV_PRECO_VENDA_CUSTO'
      Origin = 'PEV_PRECO_VENDA_CUSTO'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_RNTRC: TStringField
      FieldName = 'PEV_RNTRC'
      Origin = 'PEV_RNTRC'
    end
    object fdqryTB_PEDIDO_VENDAPEV_CALCULO_DOLLAR_NET: TStringField
      FieldName = 'PEV_CALCULO_DOLLAR_NET'
      Origin = 'PEV_CALCULO_DOLLAR_NET'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_OBS_NOTA: TStringField
      FieldName = 'PEV_OBS_NOTA'
      Origin = 'PEV_OBS_NOTA'
      Size = 2000
    end
    object fdqryTB_PEDIDO_VENDAPEV_ALTERAR_VOLUME: TStringField
      FieldName = 'PEV_ALTERAR_VOLUME'
      Origin = 'PEV_ALTERAR_VOLUME'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_ENDERECO_ENTREGA: TIntegerField
      FieldName = 'PEV_ENDERECO_ENTREGA'
      Origin = 'PEV_ENDERECO_ENTREGA'
    end
    object fdqryTB_PEDIDO_VENDAPEV_ENDERECO_COBRANCA: TIntegerField
      FieldName = 'PEV_ENDERECO_COBRANCA'
      Origin = 'PEV_ENDERECO_COBRANCA'
    end
    object fdqryTB_PEDIDO_VENDAPEV_ORIGEM: TStringField
      FieldName = 'PEV_ORIGEM'
      Origin = 'PEV_ORIGEM'
    end
    object fdqryTB_PEDIDO_VENDAPEV_ID_ORIGEM: TIntegerField
      FieldName = 'PEV_ID_ORIGEM'
      Origin = 'PEV_ID_ORIGEM'
    end
    object fdqryTB_PEDIDO_VENDAPEV_DESPESAS_FRETE: TBCDField
      FieldName = 'PEV_DESPESAS_FRETE'
      Origin = 'PEV_DESPESAS_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_DESP_FRETE: TBCDField
      FieldName = 'PEV_VALOR_DESP_FRETE'
      Origin = 'PEV_VALOR_DESP_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_SUPERVISOR: TIntegerField
      FieldName = 'PEV_SUPERVISOR'
      Origin = 'PEV_SUPERVISOR'
    end
    object fdqryTB_PEDIDO_VENDAPEV_CLASSIFICACAO: TIntegerField
      FieldName = 'PEV_CLASSIFICACAO'
      Origin = 'PEV_CLASSIFICACAO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_TOTAL_GERAL: TBCDField
      FieldName = 'PEV_TOTAL_GERAL'
      Origin = 'PEV_TOTAL_GERAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_IPI: TBCDField
      FieldName = 'PEV_VALOR_IPI'
      Origin = 'PEV_VALOR_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_ST: TBCDField
      FieldName = 'PEV_VALOR_ST'
      Origin = 'PEV_VALOR_ST'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_PEDIDOS_CLIENTE: TStringField
      FieldName = 'PEV_PEDIDOS_CLIENTE'
      Origin = 'PEV_PEDIDOS_CLIENTE'
      Size = 200
    end
    object fdqryTB_PEDIDO_VENDAPEV_PEDIDOS_VENDEDOR: TStringField
      FieldName = 'PEV_PEDIDOS_VENDEDOR'
      Origin = 'PEV_PEDIDOS_VENDEDOR'
      Size = 200
    end
    object fdqryTB_PEDIDO_VENDAPEV_PEDIDO_UNIFICADO: TIntegerField
      FieldName = 'PEV_PEDIDO_UNIFICADO'
      Origin = 'PEV_PEDIDO_UNIFICADO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_NUMERACAO: TStringField
      FieldName = 'PEV_NUMERACAO'
      Origin = 'PEV_NUMERACAO'
      Size = 60
    end
    object fdqryTB_PEDIDO_VENDAPEV_MARCA: TStringField
      FieldName = 'PEV_MARCA'
      Origin = 'PEV_MARCA'
      Size = 60
    end
    object fdqryTB_PEDIDO_VENDAPEV_ESPECIE: TStringField
      FieldName = 'PEV_ESPECIE'
      Origin = 'PEV_ESPECIE'
      Size = 60
    end
    object fdqryTB_PEDIDO_VENDAPEV_REDESPACHO: TIntegerField
      FieldName = 'PEV_REDESPACHO'
      Origin = 'PEV_REDESPACHO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_TIPO_FRETE_RED: TIntegerField
      FieldName = 'PEV_TIPO_FRETE_RED'
      Origin = 'PEV_TIPO_FRETE_RED'
    end
    object fdqryTB_PEDIDO_VENDAPEV_DIAS_DESCARGA: TIntegerField
      FieldName = 'PEV_DIAS_DESCARGA'
      Origin = 'PEV_DIAS_DESCARGA'
    end
    object fdqryTB_PEDIDO_VENDAPEV_COMISSAO_SUPERVISOR: TBCDField
      FieldName = 'PEV_COMISSAO_SUPERVISOR'
      Origin = 'PEV_COMISSAO_SUPERVISOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_COMISSAO_SUPERVISOR: TBCDField
      FieldName = 'PEV_VALOR_COMISSAO_SUPERVISOR'
      Origin = 'PEV_VALOR_COMISSAO_SUPERVISOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_IMPORTADO: TStringField
      FieldName = 'PEV_IMPORTADO'
      Origin = 'PEV_IMPORTADO'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_SEPARADOR: TIntegerField
      FieldName = 'PEV_SEPARADOR'
      Origin = 'PEV_SEPARADOR'
    end
    object fdqryTB_PEDIDO_VENDAPEV_RELATO_CLIENTE: TStringField
      FieldName = 'PEV_RELATO_CLIENTE'
      Origin = 'PEV_RELATO_CLIENTE'
      Size = 500
    end
    object fdqryTB_PEDIDO_VENDAPEV_RELATO_TECNICO: TStringField
      FieldName = 'PEV_RELATO_TECNICO'
      Origin = 'PEV_RELATO_TECNICO'
      Size = 500
    end
    object fdqryTB_PEDIDO_VENDAPEV_RSOCIAL_NOME: TStringField
      FieldName = 'PEV_RSOCIAL_NOME'
      Origin = 'PEV_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryTB_PEDIDO_VENDAPEV_FANTASIA_APELIDO: TStringField
      FieldName = 'PEV_FANTASIA_APELIDO'
      Origin = 'PEV_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryTB_PEDIDO_VENDAPEV_ENDERECO: TStringField
      FieldName = 'PEV_ENDERECO'
      Origin = 'PEV_ENDERECO'
      Size = 100
    end
    object fdqryTB_PEDIDO_VENDAPEV_NUMERO: TStringField
      FieldName = 'PEV_NUMERO'
      Origin = 'PEV_NUMERO'
      Size = 10
    end
    object fdqryTB_PEDIDO_VENDAPEV_BAIRRO: TStringField
      FieldName = 'PEV_BAIRRO'
      Origin = 'PEV_BAIRRO'
      Size = 50
    end
    object fdqryTB_PEDIDO_VENDAPEV_CIDADE: TStringField
      FieldName = 'PEV_CIDADE'
      Origin = 'PEV_CIDADE'
      Size = 30
    end
    object fdqryTB_PEDIDO_VENDAPEV_CNPJ_CPF: TStringField
      FieldName = 'PEV_CNPJ_CPF'
      Origin = 'PEV_CNPJ_CPF'
      Size = 14
    end
    object fdqryTB_PEDIDO_VENDAPEV_IE_RG: TStringField
      FieldName = 'PEV_IE_RG'
      Origin = 'PEV_IE_RG'
      Size = 18
    end
    object fdqryTB_PEDIDO_VENDAPEV_TELEFONE: TStringField
      FieldName = 'PEV_TELEFONE'
      Origin = 'PEV_TELEFONE'
    end
    object fdqryTB_PEDIDO_VENDAPEV_UF: TStringField
      FieldName = 'PEV_UF'
      Origin = 'PEV_UF'
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_CEP: TStringField
      FieldName = 'PEV_CEP'
      Origin = 'PEV_CEP'
      Size = 10
    end
    object fdqryTB_PEDIDO_VENDAPEV_DESCONTO_FORMA_PAG: TBCDField
      FieldName = 'PEV_DESCONTO_FORMA_PAG'
      Origin = 'PEV_DESCONTO_FORMA_PAG'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDAPEV_ACRESCIMO_FORMA_PAG: TBCDField
      FieldName = 'PEV_ACRESCIMO_FORMA_PAG'
      Origin = 'PEV_ACRESCIMO_FORMA_PAG'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDAPEV_INTERMEDIADOR: TIntegerField
      FieldName = 'PEV_INTERMEDIADOR'
      Origin = 'PEV_INTERMEDIADOR'
    end
    object fdqryTB_PEDIDO_VENDAPEV_SETOR_MOV: TIntegerField
      FieldName = 'PEV_SETOR_MOV'
      Origin = 'PEV_SETOR_MOV'
    end
    object fdqryTB_PEDIDO_VENDAPEV_DT_EMBALAGEM: TDateField
      FieldName = 'PEV_DT_EMBALAGEM'
      Origin = 'PEV_DT_EMBALAGEM'
    end
    object fdqryTB_PEDIDO_VENDAPEV_GERADO_NF: TStringField
      FieldName = 'PEV_GERADO_NF'
      Origin = 'PEV_GERADO_NF'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_COD_TECNICO: TIntegerField
      FieldName = 'PEV_COD_TECNICO'
      Origin = 'PEV_COD_TECNICO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_COMISSAO_TECNICO: TBCDField
      FieldName = 'PEV_COMISSAO_TECNICO'
      Origin = 'PEV_COMISSAO_TECNICO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_TIPO_GUIA: TIntegerField
      FieldName = 'PEV_TIPO_GUIA'
      Origin = 'PEV_TIPO_GUIA'
    end
    object fdqryTB_PEDIDO_VENDAPEV_FORNECEDOR: TIntegerField
      FieldName = 'PEV_FORNECEDOR'
      Origin = 'PEV_FORNECEDOR'
    end
    object fdqryTB_PEDIDO_VENDAPEV_PARCELAS: TIntegerField
      FieldName = 'PEV_PARCELAS'
      Origin = 'PEV_PARCELAS'
    end
    object fdqryTB_PEDIDO_VENDAPEV_TITULAR: TIntegerField
      FieldName = 'PEV_TITULAR'
      Origin = 'PEV_TITULAR'
    end
    object fdqryTB_PEDIDO_VENDAPEV_DEPENDENTE: TIntegerField
      FieldName = 'PEV_DEPENDENTE'
      Origin = 'PEV_DEPENDENTE'
    end
    object fdqryTB_PEDIDO_VENDAPEV_EMP_TITULAR: TIntegerField
      FieldName = 'PEV_EMP_TITULAR'
      Origin = 'PEV_EMP_TITULAR'
    end
  end
  object dsLISTA_PEDIDO_VENDA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PEDIDO_VENDA
    Left = 88
    Top = 98
  end
  object dsTB_PEDIDO_VENDA: TDataSource
    DataSet = fdqryTB_PEDIDO_VENDA
    Left = 276
    Top = 98
  end
  object fdqryLISTA_PEDIDO_VENDA_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_procedimento.*,'
      '    tb_guias_item.pevi_pedido_venda,'
      '    tb_guias_item.pevi_sequencia,'
      '    tb_guias_item.pevi_quantidade,'
      
        '    coalesce(tb_guias_item.pevi_valor_unitario, 0) as pevi_valor' +
        '_unitario,'
      
        '    coalesce(tb_guias_item.pevi_valor_total, 0) as pevi_valor_to' +
        'tal'
      'from tb_guias_item'
      
        '   left outer join tb_guias on (tb_guias_item.pevi_empresa = tb_' +
        'guias.pev_empresa) and (tb_guias_item.pevi_pedido_venda = tb_gui' +
        'as.pev_id)'
      
        '   left outer join tb_procedimento on (tb_guias_item.pevi_empres' +
        'a = tb_procedimento.pro_empresa) and (tb_guias_item.pevi_procedi' +
        'mento = tb_procedimento.pro_co_procedimento)'
      'where '
      '  ('
      '      (tb_guias_item.pevi_empresa = :pevi_empresa)'
      '   and '
      '      (tb_guias_item.pevi_pedido_venda = :pevi_pedido_venda)'
      '   )'
      'order by tb_guias_item.pevi_sequencia desc')
    Left = 88
    Top = 146
    ParamData = <
      item
        Name = 'PEVI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PEVI_PEDIDO_VENDA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRO_CO_PROCEDIMENTO: TStringField
      DisplayLabel = 'C'#243'digo Procedimento'
      FieldName = 'PRO_CO_PROCEDIMENTO'
      Origin = 'PRO_CO_PROCEDIMENTO'
      Size = 10
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRO_NO_PROCEDIMENTO: TStringField
      DisplayLabel = 'Nome Procedimento'
      FieldName = 'PRO_NO_PROCEDIMENTO'
      Origin = 'PRO_NO_PROCEDIMENTO'
      Size = 250
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRO_TP_COMPLEXIBILIDADE: TStringField
      DisplayLabel = 'Complexibilidade'
      FieldName = 'PRO_TP_COMPLEXIBILIDADE'
      Origin = 'PRO_TP_COMPLEXIBILIDADE'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRO_TP_SEXO: TStringField
      DisplayLabel = 'Sexo'
      FieldName = 'PRO_TP_SEXO'
      Origin = 'PRO_TP_SEXO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRO_DT_COMPETENCIA: TStringField
      DisplayLabel = 'Data Compet'#234'ncia'
      FieldName = 'PRO_DT_COMPETENCIA'
      Origin = 'PRO_DT_COMPETENCIA'
      Size = 6
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRO_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PRO_STATUS'
      Origin = 'PRO_STATUS'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDA: TIntegerField
      DisplayLabel = 'N'#186' Guia'
      FieldName = 'PEVI_PEDIDO_VENDA'
      Origin = 'PEVI_PEDIDO_VENDA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'PEVI_SEQUENCIA'
      Origin = 'PEVI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Qtde'
      FieldName = 'PEVI_QUANTIDADE'
      Origin = 'PEVI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO: TBCDField
      DisplayLabel = 'Vlr. Unit'#225'rio'
      FieldName = 'PEVI_VALOR_UNITARIO'
      Origin = 'PEVI_VALOR_UNITARIO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Vlr Total'
      FieldName = 'PEVI_VALOR_TOTAL'
      Origin = 'PEVI_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRO_EMPRESA: TIntegerField
      FieldName = 'PRO_EMPRESA'
      Origin = 'PRO_EMPRESA'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRO_QT_MAXIMA_EXECUCAO: TIntegerField
      FieldName = 'PRO_QT_MAXIMA_EXECUCAO'
      Origin = 'PRO_QT_MAXIMA_EXECUCAO'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRO_QT_DIAS_PERMANENCIA: TIntegerField
      FieldName = 'PRO_QT_DIAS_PERMANENCIA'
      Origin = 'PRO_QT_DIAS_PERMANENCIA'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRO_QT_PONTOS: TIntegerField
      FieldName = 'PRO_QT_PONTOS'
      Origin = 'PRO_QT_PONTOS'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRO_VL_IDADE_MINIMA: TIntegerField
      FieldName = 'PRO_VL_IDADE_MINIMA'
      Origin = 'PRO_VL_IDADE_MINIMA'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRO_VL_IDADE_MAXIMA: TIntegerField
      FieldName = 'PRO_VL_IDADE_MAXIMA'
      Origin = 'PRO_VL_IDADE_MAXIMA'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRO_VL_SH: TCurrencyField
      FieldName = 'PRO_VL_SH'
      Origin = 'PRO_VL_SH'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRO_VL_SA: TCurrencyField
      FieldName = 'PRO_VL_SA'
      Origin = 'PRO_VL_SA'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRO_VL_SP: TCurrencyField
      FieldName = 'PRO_VL_SP'
      Origin = 'PRO_VL_SP'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRO_CO_FINANCIAMENTO: TStringField
      FieldName = 'PRO_CO_FINANCIAMENTO'
      Origin = 'PRO_CO_FINANCIAMENTO'
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRO_CO_RUBRICA: TStringField
      FieldName = 'PRO_CO_RUBRICA'
      Origin = 'PRO_CO_RUBRICA'
      Size = 6
    end
  end
  object fdqryTB_PEDIDO_VENDA_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_guias_item.*'
      'from tb_guias_item'
      'where '
      '   ('
      '      (tb_guias_item.pevi_empresa = :pevi_empresa)'
      '   and '
      '      (tb_guias_item.pevi_pedido_venda = :pevi_pedido_venda)'
      '   and '
      '      (tb_guias_item.pevi_sequencia = :pevi_sequencia)'
      '   )')
    Left = 276
    Top = 146
    ParamData = <
      item
        Name = 'PEVI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PEVI_PEDIDO_VENDA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PEVI_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_EMPRESA: TIntegerField
      FieldName = 'PEVI_EMPRESA'
      Origin = 'PEVI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDA: TIntegerField
      FieldName = 'PEVI_PEDIDO_VENDA'
      Origin = 'PEVI_PEDIDO_VENDA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA: TIntegerField
      FieldName = 'PEVI_SEQUENCIA'
      Origin = 'PEVI_SEQUENCIA'
      Required = True
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE: TFMTBCDField
      FieldName = 'PEVI_QUANTIDADE'
      Origin = 'PEVI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_UN_VENDA: TStringField
      FieldName = 'PEVI_UN_VENDA'
      Origin = 'PEVI_UN_VENDA'
      Size = 4
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO: TBCDField
      FieldName = 'PEVI_VALOR_UNITARIO'
      Origin = 'PEVI_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO: TBCDField
      FieldName = 'PEVI_VALOR_DESCONTO'
      Origin = 'PEVI_VALOR_DESCONTO'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL: TBCDField
      FieldName = 'PEVI_VALOR_TOTAL'
      Origin = 'PEVI_VALOR_TOTAL'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO: TBCDField
      FieldName = 'PEVI_VALOR_ACRESCIMO'
      Origin = 'PEVI_VALOR_ACRESCIMO'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_FRETE: TBCDField
      FieldName = 'PEVI_VALOR_FRETE'
      Origin = 'PEVI_VALOR_FRETE'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_ESTOQUE: TFMTBCDField
      FieldName = 'PEVI_QTDE_ESTOQUE'
      Origin = 'PEVI_QTDE_ESTOQUE'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_GRADE: TIntegerField
      FieldName = 'PEVI_GRADE'
      Origin = 'PEVI_GRADE'
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_SUB_TOTAL: TBCDField
      FieldName = 'PEVI_SUB_TOTAL'
      Origin = 'PEVI_SUB_TOTAL'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_COMISSAO: TBCDField
      FieldName = 'PEVI_VALOR_COMISSAO'
      Origin = 'PEVI_VALOR_COMISSAO'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCRICAO: TStringField
      FieldName = 'PEVI_DESCRICAO'
      Origin = 'PEVI_DESCRICAO'
      Size = 100
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO: TBCDField
      FieldName = 'PEVI_DESCONTO'
      Origin = 'PEVI_DESCONTO'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO: TBCDField
      FieldName = 'PEVI_ACRESCIMO'
      Origin = 'PEVI_ACRESCIMO'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_COMISSAO: TBCDField
      FieldName = 'PEVI_COMISSAO'
      Origin = 'PEVI_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_FRETE: TBCDField
      FieldName = 'PEVI_FRETE'
      Origin = 'PEVI_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_FATOR_CONVERSAO: TStringField
      FieldName = 'PEVI_FATOR_CONVERSAO'
      Origin = 'PEVI_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_CONVERSAO: TBCDField
      FieldName = 'PEVI_QTDE_CONVERSAO'
      Origin = 'PEVI_QTDE_CONVERSAO'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO: TStringField
      FieldName = 'PEVI_TIPO_PRODUTO'
      Origin = 'PEVI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO_NF: TBCDField
      FieldName = 'PEVI_VALOR_UNITARIO_NF'
      Origin = 'PEVI_VALOR_UNITARIO_NF'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL_NF: TBCDField
      FieldName = 'PEVI_VALOR_TOTAL_NF'
      Origin = 'PEVI_VALOR_TOTAL_NF'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_SELECIONADO: TStringField
      FieldName = 'PEVI_SELECIONADO'
      Origin = 'PEVI_SELECIONADO'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESC_RATEADO: TBCDField
      FieldName = 'PEVI_DESC_RATEADO'
      Origin = 'PEVI_DESC_RATEADO'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESC_RATEADO: TBCDField
      FieldName = 'PEVI_ACRESC_RATEADO'
      Origin = 'PEVI_ACRESC_RATEADO'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO: TStringField
      FieldName = 'PEVI_TIPO_DESCONTO'
      Origin = 'PEVI_TIPO_DESCONTO'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_ACRESCIMO: TStringField
      FieldName = 'PEVI_TIPO_ACRESCIMO'
      Origin = 'PEVI_TIPO_ACRESCIMO'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_METRAGEM: TBCDField
      FieldName = 'PEVI_METRAGEM'
      Origin = 'PEVI_METRAGEM'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_PESO_BRUTO: TBCDField
      FieldName = 'PEVI_PESO_BRUTO'
      Origin = 'PEVI_PESO_BRUTO'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_PESO_LIQUIDO: TBCDField
      FieldName = 'PEVI_PESO_LIQUIDO'
      Origin = 'PEVI_PESO_LIQUIDO'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO: TIntegerField
      FieldName = 'PEVI_TABELA_PRECO'
      Origin = 'PEVI_TABELA_PRECO'
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_TABELA_PRECO: TStringField
      FieldName = 'PEVI_TIPO_TABELA_PRECO'
      Origin = 'PEVI_TIPO_TABELA_PRECO'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO_DESC_ACRE: TBCDField
      FieldName = 'PEVI_TABELA_PRECO_DESC_ACRE'
      Origin = 'PEVI_TABELA_PRECO_DESC_ACRE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE_ENTREGUE: TFMTBCDField
      FieldName = 'PEVI_QUANTIDADE_ENTREGUE'
      Origin = 'PEVI_QUANTIDADE_ENTREGUE'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_APLICA_DESCONTO: TStringField
      FieldName = 'PEVI_APLICA_DESCONTO'
      Origin = 'PEVI_APLICA_DESCONTO'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_OBSERVACAO: TStringField
      FieldName = 'PEVI_OBSERVACAO'
      Origin = 'PEVI_OBSERVACAO'
      Size = 2000
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESP_ACESSORIA: TBCDField
      FieldName = 'PEVI_DESP_ACESSORIA'
      Origin = 'PEVI_DESP_ACESSORIA'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_UNITARIO_FLEX: TBCDField
      FieldName = 'PEVI_UNITARIO_FLEX'
      Origin = 'PEVI_UNITARIO_FLEX'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_TOTAL_FLEX: TBCDField
      FieldName = 'PEVI_TOTAL_FLEX'
      Origin = 'PEVI_TOTAL_FLEX'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_SALDO_FLEX: TBCDField
      FieldName = 'PEVI_SALDO_FLEX'
      Origin = 'PEVI_SALDO_FLEX'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DOLLAR_UN: TBCDField
      FieldName = 'PEVI_VALOR_DOLLAR_UN'
      Origin = 'PEVI_VALOR_DOLLAR_UN'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DOLLAR: TBCDField
      FieldName = 'PEVI_VALOR_DOLLAR'
      Origin = 'PEVI_VALOR_DOLLAR'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_DOLLAR_ATUAL: TBCDField
      FieldName = 'PEVI_DOLLAR_ATUAL'
      Origin = 'PEVI_DOLLAR_ATUAL'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_TX_IMP: TBCDField
      FieldName = 'PEVI_TX_IMP'
      Origin = 'PEVI_TX_IMP'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE_ETIQUETA: TIntegerField
      FieldName = 'PEVI_QUANTIDADE_ETIQUETA'
      Origin = 'PEVI_QUANTIDADE_ETIQUETA'
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE_ETIQUETA_CX: TIntegerField
      FieldName = 'PEVI_QUANTIDADE_ETIQUETA_CX'
      Origin = 'PEVI_QUANTIDADE_ETIQUETA_CX'
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_FATOR_VOLUME: TStringField
      FieldName = 'PEVI_FATOR_VOLUME'
      Origin = 'PEVI_FATOR_VOLUME'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_VOLUME: TIntegerField
      FieldName = 'PEVI_VOLUME'
      Origin = 'PEVI_VOLUME'
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_VOLUME_ITEM: TIntegerField
      FieldName = 'PEVI_VOLUME_ITEM'
      Origin = 'PEVI_VOLUME_ITEM'
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_LIMITE_DESCONTO: TBCDField
      FieldName = 'PEVI_LIMITE_DESCONTO'
      Origin = 'PEVI_LIMITE_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_COMISSAO_SUPERVISOR: TBCDField
      FieldName = 'PEVI_COMISSAO_SUPERVISOR'
      Origin = 'PEVI_COMISSAO_SUPERVISOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_COMISSAO_SUPERVISOR: TBCDField
      FieldName = 'PEVI_VALOR_COMISSAO_SUPERVISOR'
      Origin = 'PEVI_VALOR_COMISSAO_SUPERVISOR'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_STATUS: TStringField
      FieldName = 'PEVI_STATUS'
      Origin = 'PEVI_STATUS'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_COD_DIGITADO: TStringField
      FieldName = 'PEVI_COD_DIGITADO'
      Origin = 'PEVI_COD_DIGITADO'
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_CUSTO: TBCDField
      FieldName = 'PEVI_CUSTO'
      Origin = 'PEVI_CUSTO'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO_FORMA_PAG: TBCDField
      FieldName = 'PEVI_DESCONTO_FORMA_PAG'
      Origin = 'PEVI_DESCONTO_FORMA_PAG'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO_FORMA_PAG: TBCDField
      FieldName = 'PEVI_ACRESCIMO_FORMA_PAG'
      Origin = 'PEVI_ACRESCIMO_FORMA_PAG'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_RECALCULAR_DESC: TStringField
      FieldName = 'PEVI_RECALCULAR_DESC'
      Origin = 'PEVI_RECALCULAR_DESC'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_RECALCULAR_ACRE: TStringField
      FieldName = 'PEVI_RECALCULAR_ACRE'
      Origin = 'PEVI_RECALCULAR_ACRE'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO_FORMA: TBCDField
      FieldName = 'PEVI_VALOR_DESCONTO_FORMA'
      Origin = 'PEVI_VALOR_DESCONTO_FORMA'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO_FORMA: TBCDField
      FieldName = 'PEVI_VALOR_ACRESCIMO_FORMA'
      Origin = 'PEVI_VALOR_ACRESCIMO_FORMA'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_SETOR_MOV: TIntegerField
      FieldName = 'PEVI_SETOR_MOV'
      Origin = 'PEVI_SETOR_MOV'
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_PROCEDIMENTO: TStringField
      FieldName = 'PEVI_PROCEDIMENTO'
      Origin = 'PEVI_PROCEDIMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
  end
  object dsLISTA_PEDIDO_VENDA_ITEM: TDataSource
    DataSet = fdqryLISTA_PEDIDO_VENDA_ITEM
    Left = 88
    Top = 193
  end
  object dsTB_PEDIDO_VENDA_ITEM: TDataSource
    DataSet = fdqryTB_PEDIDO_VENDA_ITEM
    Left = 276
    Top = 193
  end
  object fdqryLISTA_RECEBIMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_empresa,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_cliente,'
      '    tb_recebimento.rec_dt_vencimento,   '
      '    tb_recebimento.rec_dt_emissao,  '
      '    tb_recebimento.rec_documento,'
      
        '    ( coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_recebi' +
        'mento.rec_valor_desc_cartao, 0)- coalesce(tb_recebimento.rec_val' +
        'or_desconto, 0) + coalesce(tb_recebimento.rec_valor_acrescimo, 0' +
        ') ) as VALOR_DOCUMENTO,'
      
        '    (select coalesce(valor_aberto, 0) from sp_recebimento_aberto' +
        '(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date' +
        ')) as VALOR_ABERTO,'
      '    tb_recebimento.rec_valor, '
      '    tb_recebimento.rec_valor_desconto,'
      '    tb_recebimento.rec_boleto,   '
      '    tb_recebimento.rec_origem,'
      '    tb_recebimento.rec_id_origem'
      'from tb_recebimento'
      ' '
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_origem = '#39'VENDA'#39')'
      '   and '
      '      (tb_recebimento.rec_id_origem = :id_origem)'
      '   and '
      '      (tb_recebimento.rec_sistema = '#39'S'#39')'
      '   and '
      '      (tb_recebimento.rec_status <> '#39'CN'#39')'
      '   )'
      'order by tb_recebimento.rec_id')
    Left = 453
    Top = 52
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ID_ORIGEM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_RECEBIMENTOREC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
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
    object fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Vencimento'
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object fdqryLISTA_RECEBIMENTOREC_DOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqryLISTA_RECEBIMENTOVALOR_DOCUMENTO: TBCDField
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
    object fdqryLISTA_RECEBIMENTOREC_VALOR: TBCDField
      DisplayLabel = 'Valor Rec.'
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_ORIGEM: TStringField
      FieldName = 'REC_ORIGEM'
      Origin = 'REC_ORIGEM'
      Required = True
      Size = 30
    end
    object fdqryLISTA_RECEBIMENTOREC_ID_ORIGEM: TIntegerField
      FieldName = 'REC_ID_ORIGEM'
      Origin = 'REC_ID_ORIGEM'
    end
    object fdqryLISTA_RECEBIMENTOREC_BOLETO: TStringField
      DisplayLabel = 'Boleto'
      FieldName = 'REC_BOLETO'
      Origin = 'REC_BOLETO'
      Size = 1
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
    object fdqryLISTA_RECEBIMENTOREC_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
    end
    object fdqryLISTA_RECEBIMENTOREC_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
    end
  end
  object dsLISTA_RECEBIMENTO: TDataSource
    DataSet = fdqryLISTA_RECEBIMENTO
    Left = 453
    Top = 98
  end
  object fdqryLISTA_RECEBIMENTO_2: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_empresa,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_cliente,'
      '    tb_recebimento.rec_dt_emissao, '
      '    tb_recebimento.rec_dt_vencimento,   '
      '    tb_recebimento.rec_documento,'
      
        '    ( coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_recebi' +
        'mento.rec_valor_desc_cartao, 0)- coalesce(tb_recebimento.rec_val' +
        'or_desconto, 0) + coalesce(tb_recebimento.rec_valor_acrescimo, 0' +
        ') ) as VALOR_DOCUMENTO,'
      
        '    (select coalesce(valor_aberto, 0) from sp_recebimento_aberto' +
        '(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date' +
        ')) as VALOR_ABERTO,'
      '    tb_recebimento.rec_valor,    '
      '    tb_recebimento.rec_origem,'
      '    tb_recebimento.rec_valor_desconto,'
      '    tb_recebimento.rec_id_origem'
      'from tb_recebimento'
      ' '
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_origem = '#39'VENDA'#39')'
      '   and '
      '      (tb_recebimento.rec_id_origem = :id_origem)'
      '   and '
      '      (tb_recebimento.rec_sistema = '#39'N'#39')'
      '   and '
      '      (tb_recebimento.rec_status <> '#39'CN'#39')'
      '   )'
      'order by tb_recebimento.rec_id')
    Left = 453
    Top = 146
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ID_ORIGEM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_RECEBIMENTO_2REC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_RECEBIMENTO_2REC_EMPRESA: TIntegerField
      FieldName = 'REC_EMPRESA'
      Origin = 'REC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_RECEBIMENTO_2REC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTO_2REC_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Vencimento'
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object fdqryLISTA_RECEBIMENTO_2REC_DOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqryLISTA_RECEBIMENTO_2VALOR_DOCUMENTO: TBCDField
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
    object fdqryLISTA_RECEBIMENTO_2VALOR_ABERTO: TBCDField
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
    object fdqryLISTA_RECEBIMENTO_2REC_VALOR: TBCDField
      DisplayLabel = 'Valor Rec.'
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTO_2REC_ORIGEM: TStringField
      FieldName = 'REC_ORIGEM'
      Origin = 'REC_ORIGEM'
      Required = True
      Size = 30
    end
    object fdqryLISTA_RECEBIMENTO_2REC_ID_ORIGEM: TIntegerField
      FieldName = 'REC_ID_ORIGEM'
      Origin = 'REC_ID_ORIGEM'
    end
    object fdqryLISTA_RECEBIMENTO_2REC_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'REC_VALOR_DESCONTO'
      Origin = 'REC_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTO_2REC_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
    end
    object fdqryLISTA_RECEBIMENTO_2REC_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
    end
  end
  object dsLISTA_RECEBIMENTO_2: TDataSource
    DataSet = fdqryLISTA_RECEBIMENTO_2
    Left = 453
    Top = 193
  end
  object fdqryIMPRIME_PEDIDO: TFDQuery
    OnCalcFields = fdqryTB_PEDIDO_VENDACalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_guias.pev_empresa,'
      '    tb_guias.pev_id,'
      '    tb_guias.pev_dt_emissao,'
      '    tb_guias.pev_dt_lancamento,'
      '    tb_guias.pev_valor_total,'
      '    tb_guias.pev_status,'
      '    tb_guias.pev_forma_pagamento,'
      '    tb_guias.pev_origem,'
      '    tb_forma_pagto.fpg_descricao,'
      '    tb_tabela_preco.tbp_descricao, '
      '    medico.for_rsocial_nome as pev_prestador,'
      '    tb_guias.pev_fornecedor as pev_prestador_id,'
      '    tb_tipo_servico.tps_descricao,'
      '    tb_empresa.emp_razao_social,'
      '    tb_empresa.emp_cnpj,'
      
        '    case when coalesce(tb_guias.pev_dependente, 0) = 0         t' +
        'hen tb_guias.pev_rsocial_nome'
      
        '         when (tb_guias.pev_cliente = tb_guias.pev_dependente) t' +
        'hen tb_cliente.cli_rsocial_nome'
      
        '                                                               e' +
        'lse tb_dependente.dep_nome'
      '    end as pev_paciente,'
      ''
      
        '    case when coalesce(tb_guias.pev_dependente, 0) = 0         t' +
        'hen null'
      
        '                                                               e' +
        'lse tb_cliente.cli_rsocial_nome'
      '    end as pev_titular,'
      ''
      
        '    case when (tb_tabela_preco.tbp_tipo = '#39'N'#39') then tb_tabela_pr' +
        'eco.tbp_descricao'
      
        '         when (tb_guias.pev_cliente > 0)       then emp_titular.' +
        'cli_rsocial_nome'
      '    end as pev_emp_titular,'
      ''
      
        '    case when coalesce(tb_guias.pev_dependente, 0) = 0         t' +
        'hen tb_guias.pev_cliente'
      
        '         when (tb_guias.pev_cliente = tb_guias.pev_dependente) t' +
        'hen tb_cliente.cli_id'
      
        '                                                               e' +
        'lse tb_dependente.dep_id'
      '    end as pev_cliente,'
      ''
      
        '    case when coalesce(tb_guias.pev_dependente, 0) = 0         t' +
        'hen null'
      
        '                                                               e' +
        'lse tb_guias.pev_cliente'
      '    end as titular_id,'
      ''
      '    emp_titular.cli_id as emp_titular_id,'
      ''
      
        '    case when coalesce(tb_guias.pev_dependente, 0) = 0         t' +
        'hen null'
      
        '         when (tb_guias.pev_cliente = tb_guias.pev_dependente) t' +
        'hen tb_cliente.cli_carteira'
      
        '                                                               e' +
        'lse tb_dependente.dep_carteira'
      '    end as pev_cart_dep,'
      ''
      '    tb_cliente.cli_carteira as pev_cart_titular'
      ''
      'from tb_guias'
      
        '   left outer join tb_cliente on (tb_guias.pev_empresa = tb_clie' +
        'nte.cli_empresa) and (tb_guias.pev_cliente = tb_cliente.cli_id)'
      
        '   left outer join tb_dependente on (tb_guias.pev_empresa = tb_d' +
        'ependente.dep_empresa) and (tb_guias.pev_dependente = tb_depende' +
        'nte.dep_id)'
      
        '   left outer join tb_forma_pagto on (tb_guias.pev_empresa = tb_' +
        'forma_pagto.fpg_empresa) and (tb_guias.pev_forma_pagamento = tb_' +
        'forma_pagto.fpg_id)'
      
        '   left outer join tb_fornecedor medico on (tb_guias.pev_empresa' +
        ' = medico.for_empresa) and (tb_guias.pev_fornecedor = medico.for' +
        '_id)'
      
        '   left outer join tb_tabela_preco on (tb_guias.pev_empresa = tb' +
        '_tabela_preco.tbp_empresa) and (tb_guias.pev_tabela_preco = tb_t' +
        'abela_preco.tbp_id)'
      
        '   left outer join tb_tipo_servico on (tb_guias.pev_tipo_guia = ' +
        'tb_tipo_servico.tps_id)'
      
        '   left outer join tb_empresa on (tb_guias.pev_empresa = tb_empr' +
        'esa.emp_id)'
      
        '   left outer join tb_cliente emp_titular on (tb_guias.pev_empre' +
        'sa = emp_titular.cli_empresa) and (tb_guias.pev_emp_titular = em' +
        'p_titular.cli_id)'
      'where '
      '   ('
      '      (tb_guias.pev_empresa = :pev_empresa)'
      '   and '
      '      (tb_guias.pev_id = :pev_id)'
      '   )'
      '')
    Left = 908
    Top = 52
    ParamData = <
      item
        Name = 'PEV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PEV_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMPRIME_PEDIDOPEV_EMPRESA: TIntegerField
      FieldName = 'PEV_EMPRESA'
      Origin = 'PEV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIME_PEDIDOPEV_ID: TIntegerField
      FieldName = 'PEV_ID'
      Origin = 'PEV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIME_PEDIDOPEV_DT_EMISSAO: TDateField
      FieldName = 'PEV_DT_EMISSAO'
      Origin = 'PEV_DT_EMISSAO'
    end
    object fdqryIMPRIME_PEDIDOPEV_CLIENTE: TIntegerField
      FieldName = 'PEV_CLIENTE'
      Origin = 'PEV_CLIENTE'
    end
    object fdqryIMPRIME_PEDIDOPEV_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'PEV_DT_LANCAMENTO'
      Origin = 'PEV_DT_LANCAMENTO'
    end
    object fdqryIMPRIME_PEDIDOPEV_VALOR_TOTAL: TBCDField
      FieldName = 'PEV_VALOR_TOTAL'
      Origin = 'PEV_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIME_PEDIDOPEV_STATUS: TStringField
      FieldName = 'PEV_STATUS'
      Origin = 'PEV_STATUS'
      Required = True
      Size = 1
    end
    object fdqryIMPRIME_PEDIDOPEV_FORMA_PAGAMENTO: TIntegerField
      FieldName = 'PEV_FORMA_PAGAMENTO'
      Origin = 'PEV_FORMA_PAGAMENTO'
    end
    object fdqryIMPRIME_PEDIDOPEV_ORIGEM: TStringField
      FieldName = 'PEV_ORIGEM'
      Origin = 'PEV_ORIGEM'
    end
    object fdqryIMPRIME_PEDIDOFPG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_DESCRICAO'
      Origin = 'FPG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIME_PEDIDOTBP_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TBP_DESCRICAO'
      Origin = 'TBP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIME_PEDIDOPEV_PRESTADOR: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_PRESTADOR'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIME_PEDIDOPEV_PRESTADOR_ID: TIntegerField
      FieldName = 'PEV_PRESTADOR_ID'
      Origin = 'PEV_FORNECEDOR'
    end
    object fdqryIMPRIME_PEDIDOTPS_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TPS_DESCRICAO'
      Origin = 'TPS_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIME_PEDIDOEMP_RAZAO_SOCIAL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_RAZAO_SOCIAL'
      Origin = 'EMP_RAZAO_SOCIAL'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryIMPRIME_PEDIDOEMP_CNPJ: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_CNPJ'
      Origin = 'EMP_CNPJ'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryIMPRIME_PEDIDOPEV_PACIENTE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_PACIENTE'
      Origin = 'PEV_PACIENTE'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIME_PEDIDOPEV_TITULAR: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_TITULAR'
      Origin = 'PEV_TITULAR'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIME_PEDIDOPEV_EMP_TITULAR: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_EMP_TITULAR'
      Origin = 'PEV_EMP_TITULAR'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIME_PEDIDOTITULAR_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'TITULAR_ID'
      Origin = 'CLI_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryIMPRIME_PEDIDOEMP_TITULAR_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_TITULAR_ID'
      Origin = 'CLI_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryIMPRIME_PEDIDOPEV_CART_DEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_CART_DEP'
      Origin = 'PEV_CART_DEP'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryIMPRIME_PEDIDOPEV_CART_TITULAR: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_CART_TITULAR'
      Origin = 'CLI_CARTEIRA'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object dsPESQUISA_PEDIDO_VENDA: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_PEDIDO_VENDA
    Left = 88
    Top = 287
  end
  object fdqryPESQUISA_PEDIDO_VENDA: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_pedido_venda.pev_id,'
      '    tb_pedido_venda.pev_dt_emissao,'
      
        '   (tb_pedido_venda.pev_cliente || '#39' - '#39' || tb_cliente.cli_rsoci' +
        'al_nome) as pev_cliente,'
      '    tb_pedido_venda.pev_valor_total,'
      '    case tb_pedido_venda.pev_status when '#39'A'#39' then '#39'ABERTO'#39
      '                                    when '#39'F'#39' then '#39'FATURADO'#39
      '    end as pev_status,  '
      
        '    (tb_cidade.cid_nome || '#39' - '#39' || tb_estado.est_sigla) as pev_' +
        'Cidade,'
      '    tb_vendedor.vdr_fantasia_apelido,'
      '    tb_pedido_venda.pev_volume         '
      'from tb_pedido_venda'
      
        '   left outer join tb_cliente on (tb_pedido_venda.pev_empresa = ' +
        'tb_cliente.cli_empresa) and (tb_pedido_venda.pev_cliente = tb_cl' +
        'iente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_vendedor on (tb_pedido_venda.pev_empresa =' +
        ' tb_vendedor.vdr_empresa) and (tb_pedido_venda.pev_vendedor = tb' +
        '_vendedor.vdr_id)'
      'where'
      '   ('
      '      (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '   and '
      '      (tb_pedido_venda.pev_status <> '#39'C'#39')'
      '   and'
      '      (coalesce(tb_pedido_venda.pev_origem, '#39'NFE'#39') <> '#39'NFCE'#39')'
      '   )'
      'order by tb_pedido_venda.pev_id desc')
    Left = 88
    Top = 240
    ParamData = <
      item
        Name = 'PEV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_PEDIDO_VENDAPEV_STATUS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status Pedido'
      DisplayWidth = 13
      FieldName = 'PEV_STATUS'
      Origin = 'PEV_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 8
    end
    object fdqryPESQUISA_PEDIDO_VENDAPEV_ID: TIntegerField
      DisplayLabel = 'C'#243'd. Pedido'
      DisplayWidth = 12
      FieldName = 'PEV_ID'
      Origin = 'PEV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_PEDIDO_VENDAPEV_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      DisplayWidth = 12
      FieldName = 'PEV_DT_EMISSAO'
      Origin = 'PEV_DT_EMISSAO'
    end
    object fdqryPESQUISA_PEDIDO_VENDAPEV_CLIENTE: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cliente'
      DisplayWidth = 72
      FieldName = 'PEV_CLIENTE'
      Origin = 'PEV_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
      Size = 114
    end
    object fdqryPESQUISA_PEDIDO_VENDAPEV_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Pedido'
      DisplayWidth = 15
      FieldName = 'PEV_VALOR_TOTAL'
      Origin = 'PEV_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_PEDIDO_VENDAPEV_CIDADE: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cidade'
      DisplayWidth = 35
      FieldName = 'PEV_CIDADE'
      Origin = 'PEV_CIDADE'
      ProviderFlags = []
      ReadOnly = True
      Size = 85
    end
    object fdqryPESQUISA_PEDIDO_VENDAVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Vendedor'
      DisplayWidth = 25
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryPESQUISA_PEDIDO_VENDAPEV_VOLUME: TIntegerField
      DisplayLabel = 'Volume(s)'
      FieldName = 'PEV_VOLUME'
      Origin = 'PEV_VOLUME'
    end
  end
  object fdqrySELECIONAR_PEDIDOS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_pedido_venda.pev_empresa,'
      '    tb_pedido_venda.pev_id,'
      '    tb_pedido_venda.pev_carga,'
      '    tb_pedido_venda.pev_selecionado,'
      '    tb_pedido_venda.pev_carga_ordem,'
      '    tb_pedido_venda.pev_dt_emissao,'
      '    tb_pedido_venda.pev_dt_entrega,'
      '    tb_pedido_venda.pev_cliente,'
      '    tb_pedido_venda.pev_ajuste,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_estado.est_sigla,'
      '    tb_cidade.cid_nome,'
      '    tb_pedido_venda.pev_valor_total,'
      '    tb_pedido_venda.pev_peso_bruto,'
      '    tb_pedido_venda.pev_peso_liquido,'
      '    tb_pedido_venda.pev_metragem_cubica,'
      '    tb_pedido_venda.pev_volume,'
      '    tb_cliente.cli_endereco,'
      '    tb_cliente.cli_numero,'
      '    tb_cliente.cli_bairro,'
      '    tb_cliente.cli_complemento,'
      '    tb_cliente.cli_regiao,'
      '    tb_pedido_venda.pev_vendedor,'
      '    tb_vendedor.vdr_fantasia_apelido,'
      '    tb_forma_pagto.fpg_descricao,'
      '    tb_natureza_operacao.nop_descricao,'
      '    tb_pedido_venda.pev_forma_pagamento,'
      '    tb_regiao.reg_descricao,'
      '    (select first 1'
      '        coalesce(tb_pedido_venda_item.pevi_produto, 0)'
      '     from tb_pedido_venda_item'
      
        '     left outer join tb_produto on (tb_pedido_venda_item.pevi_em' +
        'presa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_p' +
        'roduto = tb_produto.prd_id)'
      '     where'
      '     ('
      
        '       (tb_pedido_venda_item.pevi_empresa = tb_pedido_venda.pev_' +
        'empresa)'
      '      and '
      
        '       (tb_pedido_venda_item.pevi_pedido_venda = tb_pedido_venda' +
        '.pev_id)'
      '      and'
      
        '       ((select coalesce (produto_estoque, 0) from sp_produto_es' +
        'toque_nf (tb_pedido_venda_item.pevi_empresa, tb_pedido_venda_ite' +
        'm.pevi_produto, current_date)) < tb_pedido_venda_item.pevi_qtde_' +
        'estoque )'
      
        '     ) order by tb_pedido_venda_item.pevi_sequencia) as produto_' +
        'negativo'
      'from tb_pedido_venda'
      
        '   left outer join tb_cliente on (tb_pedido_venda.pev_empresa = ' +
        'tb_cliente.cli_empresa) and (tb_pedido_venda.pev_cliente = tb_cl' +
        'iente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regi' +
        'ao.reg_id)'
      
        '   left outer join tb_vendedor on (tb_pedido_venda.pev_empresa =' +
        ' tb_vendedor.vdr_empresa) and (tb_pedido_venda.pev_vendedor = tb' +
        '_vendedor.vdr_id)'
      
        '   left outer join tb_forma_pagto on (tb_pedido_venda.pev_empres' +
        'a = tb_forma_pagto.fpg_empresa) and (tb_pedido_venda.pev_forma_p' +
        'agamento = tb_forma_pagto.fpg_id)'
      
        '   left outer join tb_natureza_operacao on (tb_pedido_venda.pev_' +
        'empresa = tb_natureza_operacao.nop_empresa) and (tb_pedido_venda' +
        '.pev_natureza_operacao = tb_natureza_operacao.nop_id)'
      ''
      'where '
      '   ('
      '      (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '   and '
      '     (                                           '
      '       ((tb_pedido_venda.pev_status = '#39'A'#39')     '
      '       and                                         '
      '       (tb_pedido_venda.pev_carga is null))     '
      '      )'
      '   and                                      '
      '     (tb_pedido_venda.pev_vendedor = :pev_vendedor)'
      '   and '
      '      (tb_cliente.cli_regiao = :cli_regiao)'
      '   and '
      '      (tb_cliente.cli_cidade = :cli_cidade)'
      '   and '
      
        '      (tb_pedido_venda.pev_dt_emissao between :data_inicial and ' +
        ':data_final)'
      '   )'
      '  order by tb_pedido_venda.pev_id')
    Left = 672
    Top = 52
    ParamData = <
      item
        Name = 'PEV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PEV_VENDEDOR'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CLI_REGIAO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CLI_CIDADE'
        DataType = ftInteger
        ParamType = ptInput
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
    object fdqrySELECIONAR_PEDIDOSPEV_EMPRESA: TIntegerField
      FieldName = 'PEV_EMPRESA'
      Origin = 'PEV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqrySELECIONAR_PEDIDOSPEV_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PEV_ID'
      Origin = 'PEV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqrySELECIONAR_PEDIDOSPEV_DT_EMISSAO: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'PEV_DT_EMISSAO'
      Origin = 'PEV_DT_EMISSAO'
    end
    object fdqrySELECIONAR_PEDIDOSPEV_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'PEV_CLIENTE'
      Origin = 'PEV_CLIENTE'
    end
    object fdqrySELECIONAR_PEDIDOSPEV_AJUSTE: TBCDField
      DisplayLabel = 'Ajuste'
      FieldName = 'PEV_AJUSTE'
      Origin = 'PEV_AJUSTE'
      Precision = 18
      Size = 2
    end
    object fdqrySELECIONAR_PEDIDOSCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySELECIONAR_PEDIDOSEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'UF'
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqrySELECIONAR_PEDIDOSCID_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cidade'
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqrySELECIONAR_PEDIDOSPEV_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'PEV_VALOR_TOTAL'
      Origin = 'PEV_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySELECIONAR_PEDIDOSPEV_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'PEV_PESO_BRUTO'
      Origin = 'PEV_PESO_BRUTO'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
      Size = 2
    end
    object fdqrySELECIONAR_PEDIDOSPEV_PESO_LIQUIDO: TBCDField
      DisplayLabel = 'Peso L'#237'quido'
      FieldName = 'PEV_PESO_LIQUIDO'
      Origin = 'PEV_PESO_LIQUIDO'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
      Size = 2
    end
    object fdqrySELECIONAR_PEDIDOSPEV_METRAGEM_CUBICA: TBCDField
      DisplayLabel = 'Metragem C'#250'bica'
      FieldName = 'PEV_METRAGEM_CUBICA'
      Origin = 'PEV_METRAGEM_CUBICA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySELECIONAR_PEDIDOSPEV_VOLUME: TIntegerField
      DisplayLabel = 'Volumes'
      FieldName = 'PEV_VOLUME'
      Origin = 'PEV_VOLUME'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqrySELECIONAR_PEDIDOSCLI_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Endere'#231'o '
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySELECIONAR_PEDIDOSCLI_NUMERO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'N'#250'mero'
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqrySELECIONAR_PEDIDOSCLI_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Bairro'
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqrySELECIONAR_PEDIDOSCLI_COMPLEMENTO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Complemento'
      FieldName = 'CLI_COMPLEMENTO'
      Origin = 'CLI_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqrySELECIONAR_PEDIDOSCLI_REGIAO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Regi'#227'o'
      FieldName = 'CLI_REGIAO'
      Origin = 'CLI_REGIAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqrySELECIONAR_PEDIDOSPEV_VENDEDOR: TIntegerField
      DisplayLabel = 'Vendedor'
      FieldName = 'PEV_VENDEDOR'
      Origin = 'PEV_VENDEDOR'
    end
    object fdqrySELECIONAR_PEDIDOSVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Vendedor'
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySELECIONAR_PEDIDOSFPG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Forma Pagto'
      FieldName = 'FPG_DESCRICAO'
      Origin = 'FPG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySELECIONAR_PEDIDOSPEV_FORMA_PAGAMENTO: TIntegerField
      DisplayLabel = 'Forma Pagto'
      FieldName = 'PEV_FORMA_PAGAMENTO'
      Origin = 'PEV_FORMA_PAGAMENTO'
    end
    object fdqrySELECIONAR_PEDIDOSREG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Regi'#227'o '
      FieldName = 'REG_DESCRICAO'
      Origin = 'REG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySELECIONAR_PEDIDOSPEV_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'PEV_SELECIONADO'
      Origin = 'PEV_SELECIONADO'
      Size = 1
    end
    object fdqrySELECIONAR_PEDIDOSPEV_CARGA_ORDEM: TIntegerField
      DisplayLabel = 'Ordem'
      FieldName = 'PEV_CARGA_ORDEM'
      Origin = 'PEV_CARGA_ORDEM'
    end
    object fdqrySELECIONAR_PEDIDOSPEV_CARGA: TIntegerField
      FieldName = 'PEV_CARGA'
      Origin = 'PEV_CARGA'
    end
    object fdqrySELECIONAR_PEDIDOSPRODUTO_NEGATIVO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Produto Negativo'
      FieldName = 'PRODUTO_NEGATIVO'
      Origin = 'PRODUTO_NEGATIVO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqrySELECIONAR_PEDIDOSNOP_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Natureza Opera'#231#227'o'
      FieldName = 'NOP_DESCRICAO'
      Origin = 'NOP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySELECIONAR_PEDIDOSPEV_DT_ENTREGA: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Entrega'
      FieldName = 'PEV_DT_ENTREGA'
      Origin = 'PEV_DT_ENTREGA'
    end
  end
  object dsSELECIONAR_PEDIDOS: TDataSource
    DataSet = fdqrySELECIONAR_PEDIDOS
    Left = 672
    Top = 98
  end
  object fdqryPEDIDO_VENDA_CONFIG: TFDQuery
    OnCalcFields = fdqryTB_PEDIDO_VENDACalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select *'
      'from tb_pedido_venda_config'
      'where '
      '   ('
      '      (tb_pedido_venda_config.pvc_empresa = :pvc_empresa)'
      '   )')
    Left = 669
    Top = 146
    ParamData = <
      item
        Name = 'PVC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPEDIDO_VENDA_CONFIGPVC_EMPRESA: TIntegerField
      FieldName = 'PVC_EMPRESA'
      Origin = 'PVC_EMPRESA'
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_ID: TIntegerField
      FieldName = 'PVC_ID'
      Origin = 'PVC_ID'
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_PERCENTUAL_AJUSTE: TBCDField
      FieldName = 'PVC_PERCENTUAL_AJUSTE'
      Origin = 'PVC_PERCENTUAL_AJUSTE'
      Precision = 18
      Size = 2
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_TIPO_FRETE: TStringField
      FieldName = 'PVC_TIPO_FRETE'
      Origin = 'PVC_TIPO_FRETE'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_ENVIA_DESCONTO_NOTA: TStringField
      FieldName = 'PVC_ENVIA_DESCONTO_NOTA'
      Origin = 'PVC_ENVIA_DESCONTO_NOTA'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_DESTACA_TRANSPORTADOR_NF: TStringField
      FieldName = 'PVC_DESTACA_TRANSPORTADOR_NF'
      Origin = 'PVC_DESTACA_TRANSPORTADOR_NF'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_ALTERA_VALOR_ITEM: TStringField
      FieldName = 'PVC_ALTERA_VALOR_ITEM'
      Origin = 'PVC_ALTERA_VALOR_ITEM'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_ALTERA_DESCRICAO_ITEM: TStringField
      FieldName = 'PVC_ALTERA_DESCRICAO_ITEM'
      Origin = 'PVC_ALTERA_DESCRICAO_ITEM'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_TIPO_DESCONTO_ITEM: TStringField
      FieldName = 'PVC_TIPO_DESCONTO_ITEM'
      Origin = 'PVC_TIPO_DESCONTO_ITEM'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_TIPO_ACRESCIMO_ITEM: TStringField
      FieldName = 'PVC_TIPO_ACRESCIMO_ITEM'
      Origin = 'PVC_TIPO_ACRESCIMO_ITEM'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_IMPORTAR_ITENS: TStringField
      DisplayLabel = 'Importar Itens'
      FieldName = 'PVC_IMPORTAR_ITENS'
      Origin = 'PVC_IMPORTAR_ITENS'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_ENTREGAR_PARCIAL: TStringField
      DisplayLabel = 'Entregar Parcial'
      FieldName = 'PVC_ENTREGAR_PARCIAL'
      Origin = 'PVC_ENTREGAR_PARCIAL'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_GERAR_OP: TStringField
      DisplayLabel = 'Gerar Ordem Produ'#231#227'o'
      FieldName = 'PVC_GERAR_OP'
      Origin = 'PVC_GERAR_OP'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_BLOQUEAR_FINANCEIRO: TStringField
      DisplayLabel = 'Bloquear Financeiro'
      FieldName = 'PVC_BLOQUEAR_FINANCEIRO'
      Origin = 'PVC_BLOQUEAR_FINANCEIRO'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_BLOQUEAR_ESTOQUE: TStringField
      DisplayLabel = 'Bloquear Estoque'
      FieldName = 'PVC_BLOQUEAR_ESTOQUE'
      Origin = 'PVC_BLOQUEAR_ESTOQUE'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_MODELO_ETIQUETA: TStringField
      FieldName = 'PVC_MODELO_ETIQUETA'
      Origin = 'PVC_MODELO_ETIQUETA'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_TIPO_IMPRESSAO: TStringField
      FieldName = 'PVC_TIPO_IMPRESSAO'
      Origin = 'PVC_TIPO_IMPRESSAO'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_IMPRESSAO: TStringField
      FieldName = 'PVC_ARQUIVO_IMPRESSAO'
      Origin = 'PVC_ARQUIVO_IMPRESSAO'
      Size = 255
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_RECALCULAR_FORMA_PAGTO: TStringField
      DisplayLabel = 'Recalcular Forma Pagto'
      FieldName = 'PVC_RECALCULAR_FORMA_PAGTO'
      Origin = 'PVC_RECALCULAR_FORMA_PAGTO'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_ORDEM_ITENS_IMP: TStringField
      DisplayLabel = 'Ordem Itens Impress'#227'o'
      FieldName = 'PVC_ORDEM_ITENS_IMP'
      Origin = 'PVC_ORDEM_ITENS_IMP'
      Size = 10
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_OCULTAR_EMPRESA: TStringField
      DisplayLabel = 'N'#227'o mostrar dados Empresa'
      FieldName = 'PVC_OCULTAR_EMPRESA'
      Origin = 'PVC_OCULTAR_EMPRESA'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_MARCA: TStringField
      DisplayLabel = 'Marca'
      FieldName = 'PVC_MARCA'
      Origin = 'PVC_MARCA'
      Size = 60
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_ESPECIE: TStringField
      DisplayLabel = 'Esp'#233'cie'
      FieldName = 'PVC_ESPECIE'
      Origin = 'PVC_ESPECIE'
      Size = 60
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_NUMERACAO: TStringField
      DisplayLabel = 'Numera'#231#227'o'
      FieldName = 'PVC_NUMERACAO'
      Origin = 'PVC_NUMERACAO'
      Size = 60
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_MOSTRAR_IMPRESSAO: TStringField
      FieldName = 'PVC_MOSTRAR_IMPRESSAO'
      Origin = 'PVC_MOSTRAR_IMPRESSAO'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_STATUS: TStringField
      FieldName = 'PVC_STATUS'
      Origin = 'PVC_STATUS'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_SERIE_NFCE: TStringField
      FieldName = 'PVC_SERIE_NFCE'
      Origin = 'PVC_SERIE_NFCE'
      Size = 10
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_CONSUMIDOR_FINAL: TIntegerField
      FieldName = 'PVC_CONSUMIDOR_FINAL'
      Origin = 'PVC_CONSUMIDOR_FINAL'
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_COPIAS: TIntegerField
      FieldName = 'PVC_COPIAS'
      Origin = 'PVC_COPIAS'
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_TIPO_FOLHA: TStringField
      FieldName = 'PVC_TIPO_FOLHA'
      Origin = 'PVC_TIPO_FOLHA'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_ESTOQUE_NEGATIVO: TStringField
      FieldName = 'PVC_ESTOQUE_NEGATIVO'
      Origin = 'PVC_ESTOQUE_NEGATIVO'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_INCLUIR_TABELA_SEM_ITEM: TStringField
      FieldName = 'PVC_INCLUIR_TABELA_SEM_ITEM'
      Origin = 'PVC_INCLUIR_TABELA_SEM_ITEM'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_ALTERAR_TABELA_NO_ITEM: TStringField
      FieldName = 'PVC_ALTERAR_TABELA_NO_ITEM'
      Origin = 'PVC_ALTERAR_TABELA_NO_ITEM'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_VENDA_MENOR_CUSTO: TStringField
      FieldName = 'PVC_VENDA_MENOR_CUSTO'
      Origin = 'PVC_VENDA_MENOR_CUSTO'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_BOTAO_IMPRESSAO_OS: TStringField
      FieldName = 'PVC_BOTAO_IMPRESSAO_OS'
      Origin = 'PVC_BOTAO_IMPRESSAO_OS'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_VALIDAR_FINANCA_GRAVAR: TStringField
      FieldName = 'PVC_VALIDAR_FINANCA_GRAVAR'
      Origin = 'PVC_VALIDAR_FINANCA_GRAVAR'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_VERSAO_TABLET: TStringField
      FieldName = 'PVC_VERSAO_TABLET'
      Origin = 'PVC_VERSAO_TABLET'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_DESCONTO_PROMOCAO: TStringField
      FieldName = 'PVC_DESCONTO_PROMOCAO'
      Origin = 'PVC_DESCONTO_PROMOCAO'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_TEMPO_ATUALIZACAO: TIntegerField
      Alignment = taCenter
      FieldName = 'PVC_TEMPO_ATUALIZACAO'
      Origin = 'PVC_TEMPO_ATUALIZACAO'
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_DESCONTO_CAPA_ITEM: TStringField
      FieldName = 'PVC_DESCONTO_CAPA_ITEM'
      Origin = 'PVC_DESCONTO_CAPA_ITEM'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM: TStringField
      FieldName = 'PVC_OPCAO_DESCONTO_ITEM'
      Origin = 'PVC_OPCAO_DESCONTO_ITEM'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_GERAR_NOTA_DEPOIS: TStringField
      FieldName = 'PVC_GERAR_NOTA_DEPOIS'
      Origin = 'PVC_GERAR_NOTA_DEPOIS'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_REPETIR_PRODUTO: TStringField
      FieldName = 'PVC_REPETIR_PRODUTO'
      Origin = 'PVC_REPETIR_PRODUTO'
      Size = 1
    end
  end
  object dsPEDIDO_VENDA_CONFIG: TDataSource
    DataSet = fdqryPEDIDO_VENDA_CONFIG
    Left = 669
    Top = 193
  end
  object frxdbdtstPedidoCapa: TfrxDBDataset
    UserName = 'frxDBDatasetPedidoCapa'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PEV_EMPRESA=PEV_EMPRESA'
      'PEV_ID=PEV_ID'
      'PEV_DT_EMISSAO=PEV_DT_EMISSAO'
      'PEV_CLIENTE=PEV_CLIENTE'
      'PEV_DT_LANCAMENTO=PEV_DT_LANCAMENTO'
      'PEV_VALOR_TOTAL=PEV_VALOR_TOTAL'
      'PEV_STATUS=PEV_STATUS'
      'PEV_FORMA_PAGAMENTO=PEV_FORMA_PAGAMENTO'
      'PEV_ORIGEM=PEV_ORIGEM'
      'FPG_DESCRICAO=FPG_DESCRICAO'
      'TBP_DESCRICAO=TBP_DESCRICAO'
      'PEV_PRESTADOR=PEV_PRESTADOR'
      'PEV_PRESTADOR_ID=PEV_PRESTADOR_ID'
      'TPS_DESCRICAO=TPS_DESCRICAO'
      'EMP_RAZAO_SOCIAL=EMP_RAZAO_SOCIAL'
      'EMP_CNPJ=EMP_CNPJ'
      'PEV_PACIENTE=PEV_PACIENTE'
      'PEV_TITULAR=PEV_TITULAR'
      'PEV_EMP_TITULAR=PEV_EMP_TITULAR'
      'TITULAR_ID=TITULAR_ID'
      'EMP_TITULAR_ID=EMP_TITULAR_ID'
      'PEV_CART_DEP=PEV_CART_DEP'
      'PEV_CART_TITULAR=PEV_CART_TITULAR')
    DataSet = fdqryIMPRIME_PEDIDO
    BCDToCurrency = False
    DataSetOptions = []
    Left = 908
    Top = 146
  end
  object frxdbdtstPedidoItens: TfrxDBDataset
    UserName = 'frxDBDatasetPedidoItens'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PEVI_EMPRESA=PEVI_EMPRESA'
      'PEVI_PEDIDO_VENDA=PEVI_PEDIDO_VENDA'
      'PEVI_SEQUENCIA=PEVI_SEQUENCIA'
      'PEVI_PROCEDIMENTO=PEVI_PROCEDIMENTO'
      'PEVI_QUANTIDADE=PEVI_QUANTIDADE'
      'PEVI_VALOR_UNITARIO=PEVI_VALOR_UNITARIO'
      'PEVI_VALOR_DESCONTO=PEVI_VALOR_DESCONTO'
      'PEVI_VALOR_ACRESCIMO=PEVI_VALOR_ACRESCIMO'
      'PEVI_SUB_TOTAL=PEVI_SUB_TOTAL'
      'PEVI_VALOR_TOTAL=PEVI_VALOR_TOTAL'
      'PEVI_DESCRICAO=PEVI_DESCRICAO'
      'PEVI_OBSERVACAO=PEVI_OBSERVACAO'
      'PRO_NO_PROCEDIMENTO=PRO_NO_PROCEDIMENTO')
    DataSet = fdqryIMPRIME_PROCEDIMENTOS
    BCDToCurrency = False
    DataSetOptions = []
    Left = 908
    Top = 193
  end
  object frxIMPRIME_GUIA: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 45523.427896423600000000
    ReportOptions.LastChange = 45699.387733229200000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 908
    Top = 240
    Datasets = <
      item
        DataSet = frxdbdtstPedidoCapa
        DataSetName = 'frxDBDatasetPedidoCapa'
      end
      item
        DataSet = frxdbdtstPedidoItens
        DataSetName = 'frxDBDatasetPedidoItens'
      end>
    Variables = <>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object ImpressaoGuia: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 294.047244094488000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Width = 570.709030000000000000
          Height = 64.252010000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            
              '[frxDBDatasetPedidoCapa."TBP_DESCRICAO"] - [frxDBDatasetPedidoCa' +
              'pa."EMP_RAZAO_SOCIAL"]'
            'GUIA AUTORIZA'#199#195'O')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 574.488560000000000000
          Width = 143.622140000000000000
          Height = 64.252010000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'N'#186' Guia'
            '[frxDBDatasetPedidoCapa."PEV_ID"] ')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Top = 64.488250000000000000
          Width = 570.709030000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '(V'#225'lida somente com a apresenta'#231#227'o da carteira)')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 88.724490000000000000
          Width = 64.252010000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            'Paciente')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Top = 119.283550000000000000
          Width = 64.252010000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            'Titular')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Top = 149.519790000000000000
          Width = 64.252010000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            'Empresa')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Top = 179.960730000000000000
          Width = 64.252010000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            'Prestador')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 63.929190000000000000
          Top = 88.724490000000000000
          Width = 79.370130000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PEV_CLIENTE"] ')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 63.929190000000000000
          Top = 119.283550000000000000
          Width = 79.370130000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            
              '[IIF(<frxDBDatasetPedidoCapa."TITULAR_ID"> > 0,<frxDBDatasetPedi' +
              'doCapa."TITULAR_ID">,'#39#39')]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 63.929190000000000000
          Top = 149.519790000000000000
          Width = 79.370130000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            
              '[IIF(<frxDBDatasetPedidoCapa."EMP_TITULAR_ID"> > 0,<frxDBDataset' +
              'PedidoCapa."EMP_TITULAR_ID">,'#39#39')]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 63.929190000000000000
          Top = 179.960730000000000000
          Width = 79.370130000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PEV_PRESTADOR_ID"] ')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 142.858380000000000000
          Top = 88.724490000000000000
          Width = 427.086890000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            ' [frxDBDatasetPedidoCapa."PEV_PACIENTE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 142.858380000000000000
          Top = 119.283550000000000000
          Width = 427.086890000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            ' [frxDBDatasetPedidoCapa."PEV_TITULAR"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 142.858380000000000000
          Top = 149.519790000000000000
          Width = 427.086890000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            ' [frxDBDatasetPedidoCapa."PEV_EMP_TITULAR"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 142.858380000000000000
          Top = 179.960730000000000000
          Width = 427.086890000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            ' [frxDBDatasetPedidoCapa."PEV_PRESTADOR"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 569.945270000000000000
          Top = 88.724490000000000000
          Width = 147.401670000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            'Carteira: [frxDBDatasetPedidoCapa."PEV_CART_DEP"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 569.945270000000000000
          Top = 119.283550000000000000
          Width = 147.401670000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            
              '[IIF(<frxDBDatasetPedidoCapa."TITULAR_ID"> > 0,'#39'Carteira: '#39' + <f' +
              'rxDBDatasetPedidoCapa."PEV_CART_TITULAR">,'#39#39')]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 569.945270000000000000
          Top = 149.519790000000000000
          Width = 147.401670000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 569.945270000000000000
          Top = 179.960730000000000000
          Width = 147.401670000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Top = 234.330860000000000000
          Width = 718.110236220000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop]
          HAlign = haCenter
          Memo.UTF8W = (
            'PROCEDIMENTOS AUTORIZADOS')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Top = 263.685220000000000000
          Width = 151.180736220000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 151.181200000000000000
          Top = 263.685220000000000000
          Width = 449.763606220000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          Memo.UTF8W = (
            'Procedimento')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 600.945270000000000000
          Top = 263.685220000000000000
          Width = 117.164966220000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Qtde')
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
        Height = 30.236240000000000000
        Top = 374.173470000000000000
        Width = 718.110700000000000000
        DataSet = frxdbdtstPedidoItens
        DataSetName = 'frxDBDatasetPedidoItens'
        RowCount = 0
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Width = 151.180736220000000000
          Height = 30.236240000000000000
          DataSet = frxdbdtstPedidoItens
          DataSetName = 'frxDBDatasetPedidoItens'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            
              '[Copy(<frxDBDatasetPedidoItens."PEVI_PROCEDIMENTO">,1,2)].[Copy(' +
              '<frxDBDatasetPedidoItens."PEVI_PROCEDIMENTO">,3,2)].[Copy(<frxDB' +
              'DatasetPedidoItens."PEVI_PROCEDIMENTO">,5,10)]')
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
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 151.181200000000000000
          Width = 449.763606220000000000
          Height = 30.236240000000000000
          DataSet = frxdbdtstPedidoItens
          DataSetName = 'frxDBDatasetPedidoItens'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          Memo.UTF8W = (
            ' [frxDBDatasetPedidoItens."PRO_NO_PROCEDIMENTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 600.945270000000000000
          Width = 117.164966220000000000
          Height = 30.236240000000000000
          DataField = 'PEVI_QUANTIDADE'
          DataSet = frxdbdtstPedidoItens
          DataSetName = 'frxDBDatasetPedidoItens'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPedidoItens."PEVI_QUANTIDADE"]')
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
        Height = 166.299320000000000000
        Top = 427.086890000000000000
        Width = 718.110700000000000000
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Top = 89.826840000000000000
          Width = 283.464750000000000000
          Height = 56.692950000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Memo.UTF8W = (
            ' [frxDBDatasetPedidoCapa."TBP_DESCRICAO"] '
            ' [frxDBDatasetPedidoCapa."EMP_RAZAO_SOCIAL"] '
            ' CNPJ: [frxDBDatasetPedidoCapa."EMP_CNPJ"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end
            item
            end>
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Top = 25.000000000000000000
          Width = 283.464750000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop]
          Memo.UTF8W = (
            ' DATA')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Top = 43.913420000000000000
          Width = 283.464750000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PEV_DT_EMISSAO"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Top = 71.370130000000000000
          Width = 283.464750000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop]
          Memo.UTF8W = (
            ' EMITENTE')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 283.464566930000000000
          Top = 25.000000000000000000
          Width = 434.645669290000000000
          Height = 121.700787401575000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            ' ASSINATURA')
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
        Top = 653.858690000000000000
        Width = 718.110700000000000000
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 620.063390000000000000
          Top = 2.000000000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'g: [Page]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
  object fdqryIMPRIME_PROCEDIMENTOS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_guias_item.pevi_empresa,'
      '    tb_guias_item.pevi_pedido_venda,'
      '    tb_guias_item.pevi_sequencia,'
      '    tb_guias_item.pevi_procedimento,'
      '    tb_guias_item.pevi_quantidade,'
      '    tb_guias_item.pevi_valor_unitario,'
      '    tb_guias_item.pevi_valor_desconto,'
      '    tb_guias_item.pevi_valor_acrescimo,'
      '    tb_guias_item.pevi_sub_total,'
      '    tb_guias_item.pevi_valor_total,'
      '    tb_guias_item.pevi_descricao,'
      '    tb_guias_item.pevi_observacao,'
      '    tb_procedimento.pro_no_procedimento'
      'from tb_guias_item'
      
        '   left outer join tb_procedimento on (tb_guias_item.pevi_empres' +
        'a = tb_procedimento.pro_empresa) and'
      
        '                                      (tb_guias_item.pevi_proced' +
        'imento = tb_procedimento.pro_co_procedimento)'
      'where'
      '   ('
      '      (tb_guias_item.pevi_empresa = :pevi_empresa)'
      '   and '
      '      (tb_guias_item.pevi_pedido_venda = :pevi_pedido_venda)'
      '   )'
      'order by tb_procedimento.pro_no_procedimento')
    Left = 908
    Top = 98
    ParamData = <
      item
        Name = 'PEVI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PEVI_PEDIDO_VENDA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMPRIME_PROCEDIMENTOSPEVI_EMPRESA: TIntegerField
      FieldName = 'PEVI_EMPRESA'
      Origin = 'PEVI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIME_PROCEDIMENTOSPEVI_PEDIDO_VENDA: TIntegerField
      FieldName = 'PEVI_PEDIDO_VENDA'
      Origin = 'PEVI_PEDIDO_VENDA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIME_PROCEDIMENTOSPEVI_SEQUENCIA: TIntegerField
      FieldName = 'PEVI_SEQUENCIA'
      Origin = 'PEVI_SEQUENCIA'
      Required = True
    end
    object fdqryIMPRIME_PROCEDIMENTOSPEVI_PROCEDIMENTO: TStringField
      FieldName = 'PEVI_PROCEDIMENTO'
      Origin = 'PEVI_PROCEDIMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIME_PROCEDIMENTOSPEVI_QUANTIDADE: TFMTBCDField
      FieldName = 'PEVI_QUANTIDADE'
      Origin = 'PEVI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryIMPRIME_PROCEDIMENTOSPEVI_VALOR_UNITARIO: TBCDField
      FieldName = 'PEVI_VALOR_UNITARIO'
      Origin = 'PEVI_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryIMPRIME_PROCEDIMENTOSPEVI_VALOR_DESCONTO: TBCDField
      FieldName = 'PEVI_VALOR_DESCONTO'
      Origin = 'PEVI_VALOR_DESCONTO'
      Precision = 18
    end
    object fdqryIMPRIME_PROCEDIMENTOSPEVI_VALOR_ACRESCIMO: TBCDField
      FieldName = 'PEVI_VALOR_ACRESCIMO'
      Origin = 'PEVI_VALOR_ACRESCIMO'
      Precision = 18
    end
    object fdqryIMPRIME_PROCEDIMENTOSPEVI_SUB_TOTAL: TBCDField
      FieldName = 'PEVI_SUB_TOTAL'
      Origin = 'PEVI_SUB_TOTAL'
      Precision = 18
    end
    object fdqryIMPRIME_PROCEDIMENTOSPEVI_VALOR_TOTAL: TBCDField
      FieldName = 'PEVI_VALOR_TOTAL'
      Origin = 'PEVI_VALOR_TOTAL'
      Precision = 18
    end
    object fdqryIMPRIME_PROCEDIMENTOSPEVI_DESCRICAO: TStringField
      FieldName = 'PEVI_DESCRICAO'
      Origin = 'PEVI_DESCRICAO'
      Size = 100
    end
    object fdqryIMPRIME_PROCEDIMENTOSPEVI_OBSERVACAO: TStringField
      FieldName = 'PEVI_OBSERVACAO'
      Origin = 'PEVI_OBSERVACAO'
      Size = 2000
    end
    object fdqryIMPRIME_PROCEDIMENTOSPRO_NO_PROCEDIMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRO_NO_PROCEDIMENTO'
      Origin = 'PRO_NO_PROCEDIMENTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 250
    end
  end
  object fdqryGERAR_RECEBIMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select'
      '    tb_guias.*,'
      '    tb_forma_pagto.fpg_especie_moeda,'
      '    tb_forma_pagto.fpg_intervalo'
      'from tb_guias'
      
        '   left outer join tb_forma_pagto on (tb_forma_pagto.fpg_empresa' +
        ' = tb_guias.pev_empresa) and'
      
        '                                     (tb_forma_pagto.fpg_id = tb' +
        '_guias.pev_forma_pagamento)'
      'where '
      '   ('
      '      (tb_guias.pev_empresa = :pev_empresa)'
      '   and '
      '      (tb_guias.pev_id = :pev_id)'
      '   )'
      '')
    Left = 276
    Top = 240
    ParamData = <
      item
        Name = 'PEV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PEV_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryGERAR_RECEBIMENTOPEV_EMPRESA: TIntegerField
      FieldName = 'PEV_EMPRESA'
      Origin = 'PEV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryGERAR_RECEBIMENTOPEV_ID: TIntegerField
      FieldName = 'PEV_ID'
      Origin = 'PEV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryGERAR_RECEBIMENTOPEV_DT_EMISSAO: TDateField
      FieldName = 'PEV_DT_EMISSAO'
      Origin = 'PEV_DT_EMISSAO'
    end
    object fdqryGERAR_RECEBIMENTOPEV_CLIENTE: TIntegerField
      FieldName = 'PEV_CLIENTE'
      Origin = 'PEV_CLIENTE'
    end
    object fdqryGERAR_RECEBIMENTOPEV_VENDEDOR: TIntegerField
      FieldName = 'PEV_VENDEDOR'
      Origin = 'PEV_VENDEDOR'
    end
    object fdqryGERAR_RECEBIMENTOPEV_OBSERVACAO: TStringField
      FieldName = 'PEV_OBSERVACAO'
      Origin = 'PEV_OBSERVACAO'
      Size = 2000
    end
    object fdqryGERAR_RECEBIMENTOPEV_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'PEV_DT_LANCAMENTO'
      Origin = 'PEV_DT_LANCAMENTO'
    end
    object fdqryGERAR_RECEBIMENTOPEV_USUARIO: TIntegerField
      FieldName = 'PEV_USUARIO'
      Origin = 'PEV_USUARIO'
    end
    object fdqryGERAR_RECEBIMENTOPEV_SUB_TOTAL: TBCDField
      FieldName = 'PEV_SUB_TOTAL'
      Origin = 'PEV_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryGERAR_RECEBIMENTOPEV_VALOR_TOTAL: TBCDField
      FieldName = 'PEV_VALOR_TOTAL'
      Origin = 'PEV_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryGERAR_RECEBIMENTOPEV_VALOR_DESCONTO: TBCDField
      FieldName = 'PEV_VALOR_DESCONTO'
      Origin = 'PEV_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryGERAR_RECEBIMENTOPEV_VALOR_ACRESCIMO: TBCDField
      FieldName = 'PEV_VALOR_ACRESCIMO'
      Origin = 'PEV_VALOR_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqryGERAR_RECEBIMENTOPEV_STATUS: TStringField
      FieldName = 'PEV_STATUS'
      Origin = 'PEV_STATUS'
      Required = True
      Size = 1
    end
    object fdqryGERAR_RECEBIMENTOPEV_FORMA_PAGAMENTO: TIntegerField
      FieldName = 'PEV_FORMA_PAGAMENTO'
      Origin = 'PEV_FORMA_PAGAMENTO'
    end
    object fdqryGERAR_RECEBIMENTOPEV_QTDE_ITENS: TIntegerField
      FieldName = 'PEV_QTDE_ITENS'
      Origin = 'PEV_QTDE_ITENS'
    end
    object fdqryGERAR_RECEBIMENTOPEV_VALOR_COMISSAO: TBCDField
      FieldName = 'PEV_VALOR_COMISSAO'
      Origin = 'PEV_VALOR_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqryGERAR_RECEBIMENTOPEV_COD_PED_CLIENTE: TStringField
      FieldName = 'PEV_COD_PED_CLIENTE'
      Origin = 'PEV_COD_PED_CLIENTE'
    end
    object fdqryGERAR_RECEBIMENTOPEV_COD_PED_VENDEDOR: TStringField
      FieldName = 'PEV_COD_PED_VENDEDOR'
      Origin = 'PEV_COD_PED_VENDEDOR'
    end
    object fdqryGERAR_RECEBIMENTOPEV_DT_FATURAMENTO: TDateField
      FieldName = 'PEV_DT_FATURAMENTO'
      Origin = 'PEV_DT_FATURAMENTO'
    end
    object fdqryGERAR_RECEBIMENTOPEV_DT_ENTREGA: TDateField
      FieldName = 'PEV_DT_ENTREGA'
      Origin = 'PEV_DT_ENTREGA'
    end
    object fdqryGERAR_RECEBIMENTOPEV_AJUSTE: TBCDField
      FieldName = 'PEV_AJUSTE'
      Origin = 'PEV_AJUSTE'
      Precision = 18
      Size = 2
    end
    object fdqryGERAR_RECEBIMENTOPEV_COMISSAO: TBCDField
      FieldName = 'PEV_COMISSAO'
      Origin = 'PEV_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqryGERAR_RECEBIMENTOPEV_TIPO_FRETE: TIntegerField
      FieldName = 'PEV_TIPO_FRETE'
      Origin = 'PEV_TIPO_FRETE'
    end
    object fdqryGERAR_RECEBIMENTOPEV_TRANSPORTADOR: TIntegerField
      FieldName = 'PEV_TRANSPORTADOR'
      Origin = 'PEV_TRANSPORTADOR'
    end
    object fdqryGERAR_RECEBIMENTOPEV_MENSAGEM_ALERTA: TBlobField
      FieldName = 'PEV_MENSAGEM_ALERTA'
      Origin = 'PEV_MENSAGEM_ALERTA'
    end
    object fdqryGERAR_RECEBIMENTOPEV_LIMITE_CREDITO: TBCDField
      FieldName = 'PEV_LIMITE_CREDITO'
      Origin = 'PEV_LIMITE_CREDITO'
      Precision = 18
      Size = 2
    end
    object fdqryGERAR_RECEBIMENTOPEV_LIMITE_DISPONIVEL: TBCDField
      FieldName = 'PEV_LIMITE_DISPONIVEL'
      Origin = 'PEV_LIMITE_DISPONIVEL'
      Precision = 18
      Size = 2
    end
    object fdqryGERAR_RECEBIMENTOPEV_LIMITE_UTILIZADO: TBCDField
      FieldName = 'PEV_LIMITE_UTILIZADO'
      Origin = 'PEV_LIMITE_UTILIZADO'
      Precision = 18
      Size = 2
    end
    object fdqryGERAR_RECEBIMENTOPEV_DT_SAIDA: TDateField
      FieldName = 'PEV_DT_SAIDA'
      Origin = 'PEV_DT_SAIDA'
    end
    object fdqryGERAR_RECEBIMENTOPEV_VOLUME: TIntegerField
      FieldName = 'PEV_VOLUME'
      Origin = 'PEV_VOLUME'
    end
    object fdqryGERAR_RECEBIMENTOPEV_TOTAL_NOTA: TBCDField
      FieldName = 'PEV_TOTAL_NOTA'
      Origin = 'PEV_TOTAL_NOTA'
      Precision = 18
      Size = 2
    end
    object fdqryGERAR_RECEBIMENTOPEV_NOTA_FISCAL: TIntegerField
      FieldName = 'PEV_NOTA_FISCAL'
      Origin = 'PEV_NOTA_FISCAL'
    end
    object fdqryGERAR_RECEBIMENTOPEV_RECEPCAO_PEDIDO: TIntegerField
      FieldName = 'PEV_RECEPCAO_PEDIDO'
      Origin = 'PEV_RECEPCAO_PEDIDO'
    end
    object fdqryGERAR_RECEBIMENTOPEV_VALOR_RECEBER_AVISTA: TBCDField
      FieldName = 'PEV_VALOR_RECEBER_AVISTA'
      Origin = 'PEV_VALOR_RECEBER_AVISTA'
      Precision = 18
      Size = 2
    end
    object fdqryGERAR_RECEBIMENTOPEV_VALOR_RECEBER_APRAZO: TBCDField
      FieldName = 'PEV_VALOR_RECEBER_APRAZO'
      Origin = 'PEV_VALOR_RECEBER_APRAZO'
      Precision = 18
      Size = 2
    end
    object fdqryGERAR_RECEBIMENTOPEV_VALOR_RECEBIDO_DINHEIRO: TBCDField
      FieldName = 'PEV_VALOR_RECEBIDO_DINHEIRO'
      Origin = 'PEV_VALOR_RECEBIDO_DINHEIRO'
      Precision = 18
      Size = 2
    end
    object fdqryGERAR_RECEBIMENTOPEV_VALOR_RECEBIDO_CARTAO: TBCDField
      FieldName = 'PEV_VALOR_RECEBIDO_CARTAO'
      Origin = 'PEV_VALOR_RECEBIDO_CARTAO'
      Precision = 18
      Size = 2
    end
    object fdqryGERAR_RECEBIMENTOPEV_VALOR_RECEBIDO_CHEQUE: TBCDField
      FieldName = 'PEV_VALOR_RECEBIDO_CHEQUE'
      Origin = 'PEV_VALOR_RECEBIDO_CHEQUE'
      Precision = 18
      Size = 2
    end
    object fdqryGERAR_RECEBIMENTOPEV_VALOR_RECEBIDO_CREDITO: TBCDField
      FieldName = 'PEV_VALOR_RECEBIDO_CREDITO'
      Origin = 'PEV_VALOR_RECEBIDO_CREDITO'
      Precision = 18
      Size = 2
    end
    object fdqryGERAR_RECEBIMENTOPEV_VALOR_TOTAL_RECEBIDO: TBCDField
      FieldName = 'PEV_VALOR_TOTAL_RECEBIDO'
      Origin = 'PEV_VALOR_TOTAL_RECEBIDO'
      Precision = 18
      Size = 2
    end
    object fdqryGERAR_RECEBIMENTOPEV_NATUREZA_OPERACAO: TIntegerField
      FieldName = 'PEV_NATUREZA_OPERACAO'
      Origin = 'PEV_NATUREZA_OPERACAO'
    end
    object fdqryGERAR_RECEBIMENTOPEV_VALOR_IMPOSTO: TBCDField
      FieldName = 'PEV_VALOR_IMPOSTO'
      Origin = 'PEV_VALOR_IMPOSTO'
      Precision = 18
      Size = 2
    end
    object fdqryGERAR_RECEBIMENTOPEV_TABELA_PRECO: TIntegerField
      FieldName = 'PEV_TABELA_PRECO'
      Origin = 'PEV_TABELA_PRECO'
    end
    object fdqryGERAR_RECEBIMENTOPEV_PESO_LIQUIDO: TBCDField
      FieldName = 'PEV_PESO_LIQUIDO'
      Origin = 'PEV_PESO_LIQUIDO'
      Precision = 18
      Size = 2
    end
    object fdqryGERAR_RECEBIMENTOPEV_PESO_BRUTO: TBCDField
      FieldName = 'PEV_PESO_BRUTO'
      Origin = 'PEV_PESO_BRUTO'
      Precision = 18
      Size = 2
    end
    object fdqryGERAR_RECEBIMENTOPEV_METRAGEM_CUBICA: TBCDField
      FieldName = 'PEV_METRAGEM_CUBICA'
      Origin = 'PEV_METRAGEM_CUBICA'
      Precision = 18
      Size = 2
    end
    object fdqryGERAR_RECEBIMENTOPEV_ACRESC_DESC_NF: TStringField
      FieldName = 'PEV_ACRESC_DESC_NF'
      Origin = 'PEV_ACRESC_DESC_NF'
      Size = 1
    end
    object fdqryGERAR_RECEBIMENTOPEV_TIPO_DESCONTO: TStringField
      FieldName = 'PEV_TIPO_DESCONTO'
      Origin = 'PEV_TIPO_DESCONTO'
      Size = 1
    end
    object fdqryGERAR_RECEBIMENTOPEV_DESCONTO: TBCDField
      FieldName = 'PEV_DESCONTO'
      Origin = 'PEV_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryGERAR_RECEBIMENTOPEV_VALOR_DESC_RAT: TBCDField
      FieldName = 'PEV_VALOR_DESC_RAT'
      Origin = 'PEV_VALOR_DESC_RAT'
      Precision = 18
      Size = 2
    end
    object fdqryGERAR_RECEBIMENTOPEV_CONFERENTE: TIntegerField
      FieldName = 'PEV_CONFERENTE'
      Origin = 'PEV_CONFERENTE'
    end
    object fdqryGERAR_RECEBIMENTOPEV_EMBALADOR: TIntegerField
      FieldName = 'PEV_EMBALADOR'
      Origin = 'PEV_EMBALADOR'
    end
    object fdqryGERAR_RECEBIMENTOPEV_PEDIDO_TABLET: TIntegerField
      FieldName = 'PEV_PEDIDO_TABLET'
      Origin = 'PEV_PEDIDO_TABLET'
    end
    object fdqryGERAR_RECEBIMENTOPEV_CARGA: TIntegerField
      FieldName = 'PEV_CARGA'
      Origin = 'PEV_CARGA'
    end
    object fdqryGERAR_RECEBIMENTOPEV_PLACA: TStringField
      FieldName = 'PEV_PLACA'
      Origin = 'PEV_PLACA'
      Size = 8
    end
    object fdqryGERAR_RECEBIMENTOPEV_PLACA_UF: TStringField
      FieldName = 'PEV_PLACA_UF'
      Origin = 'PEV_PLACA_UF'
      Size = 2
    end
    object fdqryGERAR_RECEBIMENTOPEV_DESTACAR_TRANSP: TStringField
      FieldName = 'PEV_DESTACAR_TRANSP'
      Origin = 'PEV_DESTACAR_TRANSP'
      Size = 1
    end
    object fdqryGERAR_RECEBIMENTOPEV_CARGA_ORDEM: TIntegerField
      FieldName = 'PEV_CARGA_ORDEM'
      Origin = 'PEV_CARGA_ORDEM'
    end
    object fdqryGERAR_RECEBIMENTOPEV_SELECIONADO: TStringField
      FieldName = 'PEV_SELECIONADO'
      Origin = 'PEV_SELECIONADO'
      Size = 1
    end
    object fdqryGERAR_RECEBIMENTOPEV_SEL_IMPRESSAO: TStringField
      FieldName = 'PEV_SEL_IMPRESSAO'
      Origin = 'PEV_SEL_IMPRESSAO'
      Size = 1
    end
    object fdqryGERAR_RECEBIMENTOPEV_CAIXA: TIntegerField
      FieldName = 'PEV_CAIXA'
      Origin = 'PEV_CAIXA'
    end
    object fdqryGERAR_RECEBIMENTOPEV_ORDEM_SERVICO: TIntegerField
      FieldName = 'PEV_ORDEM_SERVICO'
      Origin = 'PEV_ORDEM_SERVICO'
    end
    object fdqryGERAR_RECEBIMENTOPEV_USUARIO_LIBERACAO: TIntegerField
      FieldName = 'PEV_USUARIO_LIBERACAO'
      Origin = 'PEV_USUARIO_LIBERACAO'
    end
    object fdqryGERAR_RECEBIMENTOPEV_DT_LIBERACAO: TSQLTimeStampField
      FieldName = 'PEV_DT_LIBERACAO'
      Origin = 'PEV_DT_LIBERACAO'
    end
    object fdqryGERAR_RECEBIMENTOPEV_SENHA_LIBERACAO: TIntegerField
      FieldName = 'PEV_SENHA_LIBERACAO'
      Origin = 'PEV_SENHA_LIBERACAO'
    end
    object fdqryGERAR_RECEBIMENTOPEV_DT_CANCELAMENTO: TDateField
      FieldName = 'PEV_DT_CANCELAMENTO'
      Origin = 'PEV_DT_CANCELAMENTO'
    end
    object fdqryGERAR_RECEBIMENTOPEV_DESP_ACESSORIA: TBCDField
      FieldName = 'PEV_DESP_ACESSORIA'
      Origin = 'PEV_DESP_ACESSORIA'
      Precision = 18
      Size = 2
    end
    object fdqryGERAR_RECEBIMENTOPEV_TIPO_ACRESCIMO: TStringField
      FieldName = 'PEV_TIPO_ACRESCIMO'
      Origin = 'PEV_TIPO_ACRESCIMO'
      Size = 1
    end
    object fdqryGERAR_RECEBIMENTOPEV_ACRESCIMO: TBCDField
      FieldName = 'PEV_ACRESCIMO'
      Origin = 'PEV_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqryGERAR_RECEBIMENTOPEV_VALOR_CUSTO_MEDIO: TBCDField
      FieldName = 'PEV_VALOR_CUSTO_MEDIO'
      Origin = 'PEV_VALOR_CUSTO_MEDIO'
      Precision = 18
      Size = 2
    end
    object fdqryGERAR_RECEBIMENTOPEV_SALDO_FLEX: TBCDField
      FieldName = 'PEV_SALDO_FLEX'
      Origin = 'PEV_SALDO_FLEX'
      Precision = 18
      Size = 2
    end
    object fdqryGERAR_RECEBIMENTOPEV_PRECO_VENDA_CUSTO: TStringField
      FieldName = 'PEV_PRECO_VENDA_CUSTO'
      Origin = 'PEV_PRECO_VENDA_CUSTO'
      Size = 1
    end
    object fdqryGERAR_RECEBIMENTOPEV_RNTRC: TStringField
      FieldName = 'PEV_RNTRC'
      Origin = 'PEV_RNTRC'
    end
    object fdqryGERAR_RECEBIMENTOPEV_CALCULO_DOLLAR_NET: TStringField
      FieldName = 'PEV_CALCULO_DOLLAR_NET'
      Origin = 'PEV_CALCULO_DOLLAR_NET'
      Size = 1
    end
    object fdqryGERAR_RECEBIMENTOPEV_OBS_NOTA: TStringField
      FieldName = 'PEV_OBS_NOTA'
      Origin = 'PEV_OBS_NOTA'
      Size = 2000
    end
    object fdqryGERAR_RECEBIMENTOPEV_ALTERAR_VOLUME: TStringField
      FieldName = 'PEV_ALTERAR_VOLUME'
      Origin = 'PEV_ALTERAR_VOLUME'
      Size = 1
    end
    object fdqryGERAR_RECEBIMENTOPEV_ENDERECO_ENTREGA: TIntegerField
      FieldName = 'PEV_ENDERECO_ENTREGA'
      Origin = 'PEV_ENDERECO_ENTREGA'
    end
    object fdqryGERAR_RECEBIMENTOPEV_ENDERECO_COBRANCA: TIntegerField
      FieldName = 'PEV_ENDERECO_COBRANCA'
      Origin = 'PEV_ENDERECO_COBRANCA'
    end
    object fdqryGERAR_RECEBIMENTOPEV_ORIGEM: TStringField
      FieldName = 'PEV_ORIGEM'
      Origin = 'PEV_ORIGEM'
    end
    object fdqryGERAR_RECEBIMENTOPEV_ID_ORIGEM: TIntegerField
      FieldName = 'PEV_ID_ORIGEM'
      Origin = 'PEV_ID_ORIGEM'
    end
    object fdqryGERAR_RECEBIMENTOPEV_DESPESAS_FRETE: TBCDField
      FieldName = 'PEV_DESPESAS_FRETE'
      Origin = 'PEV_DESPESAS_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryGERAR_RECEBIMENTOPEV_VALOR_DESP_FRETE: TBCDField
      FieldName = 'PEV_VALOR_DESP_FRETE'
      Origin = 'PEV_VALOR_DESP_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryGERAR_RECEBIMENTOPEV_SUPERVISOR: TIntegerField
      FieldName = 'PEV_SUPERVISOR'
      Origin = 'PEV_SUPERVISOR'
    end
    object fdqryGERAR_RECEBIMENTOPEV_CLASSIFICACAO: TIntegerField
      FieldName = 'PEV_CLASSIFICACAO'
      Origin = 'PEV_CLASSIFICACAO'
    end
    object fdqryGERAR_RECEBIMENTOPEV_TOTAL_GERAL: TBCDField
      FieldName = 'PEV_TOTAL_GERAL'
      Origin = 'PEV_TOTAL_GERAL'
      Precision = 18
      Size = 2
    end
    object fdqryGERAR_RECEBIMENTOPEV_VALOR_IPI: TBCDField
      FieldName = 'PEV_VALOR_IPI'
      Origin = 'PEV_VALOR_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryGERAR_RECEBIMENTOPEV_VALOR_ST: TBCDField
      FieldName = 'PEV_VALOR_ST'
      Origin = 'PEV_VALOR_ST'
      Precision = 18
      Size = 2
    end
    object fdqryGERAR_RECEBIMENTOPEV_PEDIDOS_CLIENTE: TStringField
      FieldName = 'PEV_PEDIDOS_CLIENTE'
      Origin = 'PEV_PEDIDOS_CLIENTE'
      Size = 200
    end
    object fdqryGERAR_RECEBIMENTOPEV_PEDIDOS_VENDEDOR: TStringField
      FieldName = 'PEV_PEDIDOS_VENDEDOR'
      Origin = 'PEV_PEDIDOS_VENDEDOR'
      Size = 200
    end
    object fdqryGERAR_RECEBIMENTOPEV_PEDIDO_UNIFICADO: TIntegerField
      FieldName = 'PEV_PEDIDO_UNIFICADO'
      Origin = 'PEV_PEDIDO_UNIFICADO'
    end
    object fdqryGERAR_RECEBIMENTOPEV_NUMERACAO: TStringField
      FieldName = 'PEV_NUMERACAO'
      Origin = 'PEV_NUMERACAO'
      Size = 60
    end
    object fdqryGERAR_RECEBIMENTOPEV_MARCA: TStringField
      FieldName = 'PEV_MARCA'
      Origin = 'PEV_MARCA'
      Size = 60
    end
    object fdqryGERAR_RECEBIMENTOPEV_ESPECIE: TStringField
      FieldName = 'PEV_ESPECIE'
      Origin = 'PEV_ESPECIE'
      Size = 60
    end
    object fdqryGERAR_RECEBIMENTOPEV_REDESPACHO: TIntegerField
      FieldName = 'PEV_REDESPACHO'
      Origin = 'PEV_REDESPACHO'
    end
    object fdqryGERAR_RECEBIMENTOPEV_TIPO_FRETE_RED: TIntegerField
      FieldName = 'PEV_TIPO_FRETE_RED'
      Origin = 'PEV_TIPO_FRETE_RED'
    end
    object fdqryGERAR_RECEBIMENTOPEV_DIAS_DESCARGA: TIntegerField
      FieldName = 'PEV_DIAS_DESCARGA'
      Origin = 'PEV_DIAS_DESCARGA'
    end
    object fdqryGERAR_RECEBIMENTOPEV_COMISSAO_SUPERVISOR: TBCDField
      FieldName = 'PEV_COMISSAO_SUPERVISOR'
      Origin = 'PEV_COMISSAO_SUPERVISOR'
      Precision = 18
      Size = 2
    end
    object fdqryGERAR_RECEBIMENTOPEV_VALOR_COMISSAO_SUPERVISOR: TBCDField
      FieldName = 'PEV_VALOR_COMISSAO_SUPERVISOR'
      Origin = 'PEV_VALOR_COMISSAO_SUPERVISOR'
      Precision = 18
      Size = 2
    end
    object fdqryGERAR_RECEBIMENTOPEV_IMPORTADO: TStringField
      FieldName = 'PEV_IMPORTADO'
      Origin = 'PEV_IMPORTADO'
      Size = 1
    end
    object fdqryGERAR_RECEBIMENTOPEV_SEPARADOR: TIntegerField
      FieldName = 'PEV_SEPARADOR'
      Origin = 'PEV_SEPARADOR'
    end
    object fdqryGERAR_RECEBIMENTOPEV_RELATO_CLIENTE: TStringField
      FieldName = 'PEV_RELATO_CLIENTE'
      Origin = 'PEV_RELATO_CLIENTE'
      Size = 500
    end
    object fdqryGERAR_RECEBIMENTOPEV_RELATO_TECNICO: TStringField
      FieldName = 'PEV_RELATO_TECNICO'
      Origin = 'PEV_RELATO_TECNICO'
      Size = 500
    end
    object fdqryGERAR_RECEBIMENTOPEV_RSOCIAL_NOME: TStringField
      FieldName = 'PEV_RSOCIAL_NOME'
      Origin = 'PEV_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryGERAR_RECEBIMENTOPEV_FANTASIA_APELIDO: TStringField
      FieldName = 'PEV_FANTASIA_APELIDO'
      Origin = 'PEV_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryGERAR_RECEBIMENTOPEV_ENDERECO: TStringField
      FieldName = 'PEV_ENDERECO'
      Origin = 'PEV_ENDERECO'
      Size = 100
    end
    object fdqryGERAR_RECEBIMENTOPEV_NUMERO: TStringField
      FieldName = 'PEV_NUMERO'
      Origin = 'PEV_NUMERO'
      Size = 10
    end
    object fdqryGERAR_RECEBIMENTOPEV_BAIRRO: TStringField
      FieldName = 'PEV_BAIRRO'
      Origin = 'PEV_BAIRRO'
      Size = 50
    end
    object fdqryGERAR_RECEBIMENTOPEV_CIDADE: TStringField
      FieldName = 'PEV_CIDADE'
      Origin = 'PEV_CIDADE'
      Size = 30
    end
    object fdqryGERAR_RECEBIMENTOPEV_CNPJ_CPF: TStringField
      FieldName = 'PEV_CNPJ_CPF'
      Origin = 'PEV_CNPJ_CPF'
      Size = 14
    end
    object fdqryGERAR_RECEBIMENTOPEV_IE_RG: TStringField
      FieldName = 'PEV_IE_RG'
      Origin = 'PEV_IE_RG'
      Size = 18
    end
    object fdqryGERAR_RECEBIMENTOPEV_TELEFONE: TStringField
      FieldName = 'PEV_TELEFONE'
      Origin = 'PEV_TELEFONE'
    end
    object fdqryGERAR_RECEBIMENTOPEV_UF: TStringField
      FieldName = 'PEV_UF'
      Origin = 'PEV_UF'
      Size = 2
    end
    object fdqryGERAR_RECEBIMENTOPEV_CEP: TStringField
      FieldName = 'PEV_CEP'
      Origin = 'PEV_CEP'
      Size = 10
    end
    object fdqryGERAR_RECEBIMENTOPEV_DESCONTO_FORMA_PAG: TBCDField
      FieldName = 'PEV_DESCONTO_FORMA_PAG'
      Origin = 'PEV_DESCONTO_FORMA_PAG'
      Precision = 18
    end
    object fdqryGERAR_RECEBIMENTOPEV_ACRESCIMO_FORMA_PAG: TBCDField
      FieldName = 'PEV_ACRESCIMO_FORMA_PAG'
      Origin = 'PEV_ACRESCIMO_FORMA_PAG'
      Precision = 18
    end
    object fdqryGERAR_RECEBIMENTOPEV_INTERMEDIADOR: TIntegerField
      FieldName = 'PEV_INTERMEDIADOR'
      Origin = 'PEV_INTERMEDIADOR'
    end
    object fdqryGERAR_RECEBIMENTOPEV_SETOR_MOV: TIntegerField
      FieldName = 'PEV_SETOR_MOV'
      Origin = 'PEV_SETOR_MOV'
    end
    object fdqryGERAR_RECEBIMENTOPEV_DT_EMBALAGEM: TDateField
      FieldName = 'PEV_DT_EMBALAGEM'
      Origin = 'PEV_DT_EMBALAGEM'
    end
    object fdqryGERAR_RECEBIMENTOPEV_GERADO_NF: TStringField
      FieldName = 'PEV_GERADO_NF'
      Origin = 'PEV_GERADO_NF'
      Size = 1
    end
    object fdqryGERAR_RECEBIMENTOPEV_COD_TECNICO: TIntegerField
      FieldName = 'PEV_COD_TECNICO'
      Origin = 'PEV_COD_TECNICO'
    end
    object fdqryGERAR_RECEBIMENTOPEV_COMISSAO_TECNICO: TBCDField
      FieldName = 'PEV_COMISSAO_TECNICO'
      Origin = 'PEV_COMISSAO_TECNICO'
      Precision = 18
      Size = 2
    end
    object fdqryGERAR_RECEBIMENTOPEV_TIPO_GUIA: TIntegerField
      FieldName = 'PEV_TIPO_GUIA'
      Origin = 'PEV_TIPO_GUIA'
    end
    object fdqryGERAR_RECEBIMENTOPEV_FORNECEDOR: TIntegerField
      FieldName = 'PEV_FORNECEDOR'
      Origin = 'PEV_FORNECEDOR'
    end
    object fdqryGERAR_RECEBIMENTOPEV_PARCELAS: TIntegerField
      FieldName = 'PEV_PARCELAS'
      Origin = 'PEV_PARCELAS'
    end
    object fdqryGERAR_RECEBIMENTOPEV_TITULAR: TIntegerField
      FieldName = 'PEV_TITULAR'
      Origin = 'PEV_TITULAR'
    end
    object fdqryGERAR_RECEBIMENTOPEV_DEPENDENTE: TIntegerField
      FieldName = 'PEV_DEPENDENTE'
      Origin = 'PEV_DEPENDENTE'
    end
    object fdqryGERAR_RECEBIMENTOPEV_EMP_TITULAR: TIntegerField
      FieldName = 'PEV_EMP_TITULAR'
      Origin = 'PEV_EMP_TITULAR'
    end
    object fdqryGERAR_RECEBIMENTOFPG_ESPECIE_MOEDA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_ESPECIE_MOEDA'
      Origin = 'FPG_ESPECIE_MOEDA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryGERAR_RECEBIMENTOFPG_INTERVALO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_INTERVALO'
      Origin = 'FPG_INTERVALO'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object dsGERAR_RECEBIMENTO: TDataSource
    AutoEdit = False
    DataSet = fdqryGERAR_RECEBIMENTO
    Left = 276
    Top = 287
  end
  object fdqryLISTA_CLIENTE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_cliente.cli_id,'
      '    tb_cliente.cli_tipo_pessoa,'
      '    tb_cliente.cli_rsocial_nome'
      'from tb_cliente'
      'where'
      '   ('
      '      (tb_cliente.cli_empresa = :cli_empresa)  '
      '    and'
      '      (tb_cliente.cli_tipo_pessoa <> '#39'J'#39')'
      '   )'
      'order by tb_cliente.cli_rsocial_nome')
    Left = 459
    Top = 240
    ParamData = <
      item
        Name = 'CLI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_CLIENTECLI_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CLI_ID'
      Origin = 'CLI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CLIENTECLI_TIPO_PESSOA: TStringField
      DisplayLabel = 'Tipo Pessoa'
      FieldName = 'CLI_TIPO_PESSOA'
      Origin = 'CLI_TIPO_PESSOA'
      Size = 1
    end
    object fdqryLISTA_CLIENTECLI_RSOCIAL_NOME: TStringField
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
  end
  object dsLISTA_CLIENTE: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CLIENTE
    Left = 459
    Top = 287
  end
  object fdqryLISTA_DEPENDENTE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      ' select                                             '
      '    tb_cliente.cli_id,                              '
      '    tb_cliente.cli_rsocial_nome,                    '
      '    tb_cliente.cli_cnpj_cpf,                        '
      '    tb_cliente.cli_ie_rg,                           '
      '    tb_cidade.cid_nome                              '
      'from tb_cliente                                     '
      
        '  left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cidad' +
        'e.cid_id)'
      'where                                               '
      '   (                                                '
      '      (tb_cliente.cli_empresa = :cli_empresa)        '
      '   and                                              '
      '      (tb_cliente.cli_tipo_pessoa = '#39'F'#39')'
      '   and                                              '
      '      (tb_cliente.cli_id = :cli_id)'
      '   )                                                '
      'union all                                           '
      'select                                              '
      '   tb_dependente.dep_id as cli_id,                  '
      '   tb_dependente.dep_nome as cli_rsocial_nome,      '
      '   tb_dependente.dep_cpf as cli_cnpj_cpf,           '
      '   tb_dependente.dep_rg as cli_ie_rg,               '
      '   tb_cidade.cid_nome                               '
      'from tb_dependente                                  '
      
        '  left outer join tb_cidade on (tb_dependente.dep_cidade = tb_ci' +
        'dade.cid_id)'
      'where                                               '
      '   (                                                '
      '      (tb_dependente.dep_empresa = :cli_empresa)    '
      '   and                                              '
      '      (tb_dependente.dep_cliente = :cli_id)         '
      '   )                                                '
      '                                                    '
      'order by 2                                      ')
    Left = 672
    Top = 240
    ParamData = <
      item
        Name = 'CLI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CLI_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_DEPENDENTECLI_ID: TIntegerField
      FieldName = 'CLI_ID'
      Origin = 'CLI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_DEPENDENTECLI_RSOCIAL_NOME: TStringField
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryLISTA_DEPENDENTECLI_CNPJ_CPF: TStringField
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      Size = 14
    end
    object fdqryLISTA_DEPENDENTECLI_IE_RG: TStringField
      FieldName = 'CLI_IE_RG'
      Origin = 'CLI_IE_RG'
      Size = 18
    end
    object fdqryLISTA_DEPENDENTECID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dsLISTA_DEPENDENTE: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_DEPENDENTE
    Left = 672
    Top = 287
  end
  object fdqryLISTAGEM_FECHA_EMPRESA: TFDQuery
    OnCalcFields = fdqryTB_PEDIDO_VENDACalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select'
      '    emp_titular.cli_id as pev_id_empresa,'
      
        '    coalesce(emp_titular.cli_rsocial_nome, '#39'SEM EMPRESA'#39') as pev' +
        '_nome_empresa,'
      '    tb_guias.pev_cliente,'
      '    tb_cliente.cli_rsocial_nome,'
      
        '    case when (tb_guias.pev_cliente = tb_guias.pev_dependente) t' +
        'hen tb_cliente.cli_rsocial_nome'
      
        '                                                               e' +
        'lse tb_dependente.dep_nome'
      '    end as pev_paciente,'
      '    tb_procedimento.pro_co_procedimento,'
      '    tb_procedimento.pro_no_procedimento,'
      '    SUM(tb_guias_item.pevi_quantidade) AS pevi_quantidade,'
      '    SUM(tb_guias_item.pevi_valor_total) AS pevi_valor_total'
      'from tb_guias_item'
      
        '   left outer join tb_guias on (tb_guias.pev_empresa = tb_guias_' +
        'item.pevi_empresa) and (tb_guias.pev_id = tb_guias_item.pevi_ped' +
        'ido_venda)'
      
        '   left outer join tb_cliente on (tb_guias.pev_empresa = tb_clie' +
        'nte.cli_empresa) and (tb_guias.pev_cliente = tb_cliente.cli_id)'
      
        '   left outer join tb_dependente on (tb_guias.pev_empresa = tb_d' +
        'ependente.dep_empresa) and (tb_guias.pev_dependente = tb_depende' +
        'nte.dep_id)'
      
        '   left outer join tb_cliente emp_titular on (tb_guias.pev_empre' +
        'sa = emp_titular.cli_empresa) and (tb_guias.pev_emp_titular = em' +
        'p_titular.cli_id)'
      
        '   left outer join tb_procedimento on (tb_guias_item.pevi_empres' +
        'a = tb_procedimento.pro_empresa) and (tb_guias_item.pevi_procedi' +
        'mento = tb_procedimento.pro_co_procedimento)'
      'where '
      '   ('
      '      (tb_guias_item.pevi_empresa = :pev_empresa)'
      '   and '
      '      (tb_guias.pev_dt_emissao between :data1 and :data2)'
      '   and'
      '      (:pEmpresa = 0 OR tb_guias.pev_emp_titular = :pEmpresa)'
      '   and'
      '      (tb_guias.pev_emp_titular <> 23888)'
      '   and'
      
        '      (coalesce(emp_titular.cli_rsocial_nome, '#39'SEM EMPRESA'#39') <> ' +
        #39'SEM EMPRESA'#39')'
      ''
      '   )'
      'group by 1,2,3,4,5,6,7'
      'order by coalesce(emp_titular.cli_rsocial_nome, '#39'SEM EMPRESA'#39'),'
      '         tb_cliente.cli_rsocial_nome,'
      
        '         case when (tb_guias.pev_cliente = tb_guias.pev_dependen' +
        'te) then tb_cliente.cli_rsocial_nome'
      
        '                                                               e' +
        'lse tb_dependente.dep_nome'
      '         end'
      ''
      ''
      ''
      '')
    Left = 1108
    Top = 52
    ParamData = <
      item
        Name = 'PEV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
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
      end
      item
        Name = 'PEMPRESA'
        DataType = ftFixedChar
        ParamType = ptInput
      end>
    object fdqryLISTAGEM_FECHA_EMPRESAPEV_ID_EMPRESA: TIntegerField
      FieldName = 'PEV_ID_EMPRESA'
      Origin = 'PEV_ID_EMPRESA'
    end
    object fdqryLISTAGEM_FECHA_EMPRESAPEV_NOME_EMPRESA: TStringField
      FieldName = 'PEV_NOME_EMPRESA'
      Origin = 'PEV_NOME_EMPRESA'
      Size = 100
    end
    object fdqryLISTAGEM_FECHA_EMPRESAPEV_CLIENTE: TIntegerField
      FieldName = 'PEV_CLIENTE'
      Origin = 'PEV_CLIENTE'
    end
    object fdqryLISTAGEM_FECHA_EMPRESACLI_RSOCIAL_NOME: TStringField
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryLISTAGEM_FECHA_EMPRESAPEV_PACIENTE: TStringField
      FieldName = 'PEV_PACIENTE'
      Origin = 'PEV_PACIENTE'
      Size = 100
    end
    object fdqryLISTAGEM_FECHA_EMPRESAPRO_CO_PROCEDIMENTO: TStringField
      FieldName = 'PRO_CO_PROCEDIMENTO'
      Origin = 'PRO_CO_PROCEDIMENTO'
      Size = 10
    end
    object fdqryLISTAGEM_FECHA_EMPRESAPRO_NO_PROCEDIMENTO: TStringField
      FieldName = 'PRO_NO_PROCEDIMENTO'
      Origin = 'PRO_NO_PROCEDIMENTO'
      Size = 250
    end
    object fdqryLISTAGEM_FECHA_EMPRESAPEVI_QUANTIDADE: TFMTBCDField
      FieldName = 'PEVI_QUANTIDADE'
      Origin = 'PEVI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryLISTAGEM_FECHA_EMPRESAPEVI_VALOR_TOTAL: TBCDField
      FieldName = 'PEVI_VALOR_TOTAL'
      Origin = 'PEVI_VALOR_TOTAL'
      Precision = 18
    end
  end
  object frxDBLISTAGEM_FECHA_EMPRESA: TfrxDBDataset
    UserName = 'frxDBDatasetListagemFechaEmpresa'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PEV_ID_EMPRESA=PEV_ID_EMPRESA'
      'PEV_NOME_EMPRESA=PEV_NOME_EMPRESA'
      'PEV_CLIENTE=PEV_CLIENTE'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'PEV_PACIENTE=PEV_PACIENTE'
      'PRO_CO_PROCEDIMENTO=PRO_CO_PROCEDIMENTO'
      'PRO_NO_PROCEDIMENTO=PRO_NO_PROCEDIMENTO'
      'PEVI_QUANTIDADE=PEVI_QUANTIDADE'
      'PEVI_VALOR_TOTAL=PEVI_VALOR_TOTAL')
    DataSet = fdqryLISTAGEM_FECHA_EMPRESA
    BCDToCurrency = False
    DataSetOptions = []
    Left = 1108
    Top = 98
  end
  object frxLISTAGEM_FECHA_EMPRESA: TfrxReport
    Version = '2022.1.3'
    ParentReport = 'Repositorio\Minas Rio\Source\View\Rel\RelatorioPadraoRetrato.fr3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42016.732355763900000000
    ReportOptions.LastChange = 45612.729612789350000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'var'
      '  vTotLinha: integer;'
      
        '  vTotEmpresa: currency;                                        ' +
        '      '
      '                          '
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  vTotEmpresa := vTotEmpresa + <frxDBDatasetListagemFechaEmpresa' +
        '."PEVI_VALOR_TOTAL">;                              '
      'end;'
      ''
      
        'procedure frxDBClienteCLI_IDOnBeforePrint(Sender: TfrxComponent)' +
        ';'
      'begin'
      '  '
      'end;'
      ''
      'procedure PageHeader1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      'end;'
      '                            '
      'procedure DateEdit1OnClick(Sender: TfrxComponent);'
      'begin'
      ''
      'end;'
      ''
      'procedure MasterData2OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      ' if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB  '
      '  else'
      '   mmoLinha.Color := clWhite;  '
      'end;'
      ''
      'procedure GroupFooter2OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '   vTotLinha := vTotLinha + 1;'
      '     '
      '   if Frac(vTotLinha / 2) = 0.5 then'
      '   mmoLinha2.Color := $00EBEBEB  '
      '  else'
      '   mmoLinha2.Color := clWhite;'
      ''
      
        '  mmoTotal.Text := FormatFloat('#39'##,##0.00'#39',vTotEmpresa);        ' +
        '                       '
      'end;'
      ''
      
        'procedure RelListagemFechaEmpresaOnBeforePrint(Sender: TfrxCompo' +
        'nent);'
      'begin'
      'end;'
      ''
      'procedure GroupHeader4OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  vTotEmpresa := 0;         '
      'end;'
      ''
      'procedure Header1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '                  '
      'end;'
      ''
      'begin'
      '  vTotLinha := 0;'
      '  vTotEmpresa := 0;                    '
      'end.')
    Left = 1108
    Top = 146
    Datasets = <
      item
        DataSet = frxDBLISTAGEM_FECHA_EMPRESA
        DataSetName = 'frxDBDatasetListagemFechaEmpresa'
      end>
    Variables = <
      item
        Name = ' Variav'#233'is Externas'
        Value = Null
      end
      item
        Name = 'vDescFiltros'
        Value = Null
      end
      item
        Name = 'vTipo'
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
    object RelListagemFechaEmpresa: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      TitleBeforeHeader = False
      OnBeforePrint = 'RelListagemFechaEmpresaOnBeforePrint'
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 82.677175120000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'PageHeader1OnBeforePrint'
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 108.826840000000000000
          Top = 7.559059999999999000
          Width = 646.299630000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Listagem Fechamento por Empresa')
          ParentFont = False
        end
        object vDescFiltro: TfrxMemoView
          AllowVectorExport = True
          Left = 108.826840000000000000
          Top = 35.133890000000000000
          Width = 646.299630000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 108.826840000000000000
          Top = 60.267780000000000000
          Width = 646.299630000000000000
          Height = 18.897650000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Color = clMaroon
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Emiss'#227'o: [Date] [Time] Pag: [Page]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Picture1: TfrxPictureView
          AllowVectorExport = True
          Left = 7.559060000000000000
          Top = 7.559059999999999000
          Width = 98.267780000000000000
          Height = 71.811070000000000000
          Center = True
          Frame.Typ = []
          Picture.Data = {
            0A54504E474F626A65637489504E470D0A1A0A0000000D49484452000000C800
            00002F0806000000A61985A400000006624B474400FF00FF00FFA0BDA7930000
            00097048597300002E2300002E230178A53F760000000774494D4507E80B1012
            2B08760357840000357C4944415478DAEDBD05601447F43FFE76CF7277717777
            77C1DDDDDD3DB8BBB640F14081427128DA0402C1130831128887244012E22E97
            E42E7739DBFDCD5E089EB6FFEF9796FEFBE5B543EE7667676667E6334FE6CD3B
            0CBE22BD96CB801D731FA0A10E489C06B22E3D80C4E480932458281B7E963F23
            3A1858F53CA01172A0E91981B9FF80AFD99CEFF49DFED7847DCDC282101086A7
            27314120E04831BA50EE6E2FC348298900427E0A90B328AF736A38C6692694E8
            0441C3B5B48496763E04867DD5267DA7EFF4BFA23F9D8D45792FA1B6B4029A1A
            052097A295FEED046EF99744FF61809134C4310830F5716310F7CF0DA4E524F6
            A4EB9B3C26862F0B6B566789DA0248C0DDD3C68CF4C82934914099E6D1E5FC33
            B64FA6BAA812E8A84CFCA3A6A17A4802700603D8FAFAA0ACAA0636B636DFBAEF
            BED3FF01FA5380A0B90D931028CAD1671C253A4AF24FF23050E2A2749414729B
            8FAEFE9199FE701E6EEE78563272FDCA267D7DDE97442C0A205D428EB8739FFF
            7E862E1268C9FD86046E1EB7EE661EBA4750F57E9057FAF66F264A15E8B9136C
            06CC6C967DEBBEFB4EFF07E84F01525D5B8565DDBE63545B54644AF08538ED33
            1188FA4E418720B9FA3A1A1682D4D99A8551FDC1CAEDAC64F8FAE50636DEB55F
            2A970248D790A3EE2A0997CE610D757A85265D7767366BC4D2E5521A5DC195DE
            E76DFD88E138CED4D7939AB8B8BE70EDDA85FFAD3BEF3BFDF7E94F01229288E9
            77D7AC9E589992BA84A8AB67530021BF580412B6E838DD4E4762E0AA5DC3C49C
            FDCF360F5EBDCCD0CEB7EE8B052380145E3FEAAEF6FCF2197E4EAE634C857655
            B5902644A2158693F08980F5BE329A9E6E9EC7E8916B7DA74E4FFAD69DF79DFE
            FBF457442CFA856143E756C6C56F27780DCA388E7DE1B196294C203DC1C1820E
            BE1E4A24DDB3D359C9A035CB0CEC7CDA0448FECD031E6ACF82CFD4A7BC708D4C
            91430D4F0E1F978E7D543EAA00E84606AFFDE6CD9E19B06255D4B7EEBCEFF4DF
            A7BF0690A10820B1B13F128D4D2A743AD23830F28BC5103209389AD1C1070184
            E6D9F1AC187110833FE02079617B3C54E26F9CE1A764BBC6A4130820047CC988
            D55A1D491040D7D77DE533170164E5AAE86FDD79DFE9BF4F7F1920E531B13FCA
            EB1B54982C25C0B10F9E2615C295E20B299781B3790B07213DDA9F150D5AB9CC
            C8CEAF6D0E12BAD743E5D9F5338DA9D9AED1EF00827D0012B28577502217412A
            0C067403DD57BE0820FE2BBE03E43BFDFDF49700F21B0248D5D3F81F8906BE0A
            4EA7EC582D9050CC64F2DD345614E784442C1F572609EE082003572C33B26F1B
            20A5BF1F70574EFEFD0C2F3DCBED492A0935F59F02449191CADA427202187A7A
            AFBCE6CC9BD96EF5B2EF00F94E7F3BFD25805C6C0548A34005A7D13E10B1DEEB
            082D931807274B041017C69F030451C9EF07DD5592AE2180642280106D00E4AD
            064255F00E208108204BFF7500297B950DA4540EA40C25F40E225123D8FA7754
            DC2B4E4D038AF512E81E21918185BFCF47CF3695E74265592DF06BEB818B11A0
            A4AA0AA0A507C6D6D65FACABBABC163D930DB2063E08C400326555C0381CF0F2
            F47897A7A6BC18C4FC26549F146590BF5FD4D018CA69389839387E546651721A
            BA8D163F1A1A03B410D2D86CD0B7B084A2B4B49667294E8E7DA017B6FC4F1967
            00E7B0C0D0D2F65D59C5191948E6265A66098E83B18BCB17DF43505888B21120
            436DD4B4B3857F1BFDCF0002AD66A6B600426F01C81F8958D480041F71574DBA
            72A63E2DE30F01F2B61DFF7A8090E47BDD8C7A8FF84B97C07FEC5848894F000F
            7FBF77F76E9E3E0983A64E7FF7FDC64F3F4143D60B9874E61CF595FEF6B2EC68
            CF7E603D7218F49C35033EF43078F6E001BC3C7D11265E3CFD51FEC33DBB816E
            F71E306ACD3AC58594E807E0DEA1E767EDA4CADAE5E802D683FA83BEAF0FB41B
            365C71FDF73D413062F9A28FDE233F26062C3B76FCE85A5BD4DAC6EC8C17E0E0
            E2FCEE9983DDDAC3A2C7719FF555D88E9D107FE4386495E48325CABF173DF76F
            A3BF0720CE08201EED1040562380F8B60D9090A3EE6A8957CEF0D2D2FF130079
            72FE3CAD312BD743505262A864A45368E4ED95E53B62A43425FE1923FBDC657B
            714D8D31A6A65AA4D9DEF3D5A029D3143B9DA9F7C3C1AD5777B8BA6A853E59DF
            E88011727B2621C7247228A01B18677BAD5B531CBF79936CCCDE3DEFFB0175FC
            BD6DBB751A8B5FBBD349999584C068CD32793E5B5F27A3DD4FBB8AE50F9E9016
            BDBB81A849008F8E9FD2E765BE74C1C4620E0D7106C438101793350824924AE3
            8EEDAB7A0706D696D7D58281A616449CBBC8AE8C8E732740AAC33637CF31E93D
            E0958EB8014B0ABB632BACACB466C88186D80B4971474C3105E48A7167E8E896
            98760BC8F0ED37484235AEA4B696FEF4F0115B417191158341175A78B9A5B49B
            36BBEE43902B00B27B0FF74D78A48996811E4BCC61154E3F7AB4FE5B8FE1A7F4
            550182A636385A305A38C85F06C8650490FF0607B9BD6F1FB7E27EC49E9AA4A4
            415A3E9E0F9C274C5CED3F7E6C654A6CAC7ECCFACD9B1B32B3FA69383B85394E
            9FBAAEEBF8B1BC26F44EC5CF925851FB76FB895E664F975556FB49C5623D52D1
            05781DD7C0208B65637546D3D9F576BFCDEB451C3A53D10F17172CB2AF4D78BE
            4058F0A62749C8745B7A9EACA31B1926B3AC6D83C6ADDE10A7E5EB2E4779B10B
            3367F7AE8A8EFB495E5BA747809C44F20C894022A0B3D93C96A949BC8AA7C7CF
            130E1ECAA1FAFDE1F15F1D328F9D38D0545DE9A0ECE57DD87AC5BA201B513D3B
            EAC0C1CD15CF9F8D64A04715F210D6522312A07002C748153BFB109729933676
            9936A5866ADFBDE3270D732F5FDAC47F99D59FC664F2F4DB75D831E9E2854B18
            F6DEFCA900C8BAB5FE59172EFDC8E472E8A485E9B6A577EE857FEB31FC94BE08
            90CAD7C94093D380CEE4829AA5D5670021E1CBEC16272980D0C1DB95F1BFE020
            7FD0DA5680CC9E37D3615CBF68595383C22D05E7EA808E99D5B7EE4BB87F609F
            4AE98DD06315D13163B50202EEBA05CE9FF9F2CC8D528FCD0B8C9E2E5D7E8897
            963A44D7D327D865E1D2B9BEA386D4D4D6D763F7D76DE85011FE606B5361517B
            4D1B3B869E9F0F606C0EF05292A136358D0435950C1D3FDF6D434E9D0CD554D7
            94866EDFCD2EBC11BC44F0327B8DAAA989B2718F5E683527C98AC84764ED9B3C
            39CDC2F2865E87AE4BA71C092AA1007265C28421158F238F4A1BF97A5A7E7EC0
            D2D405497D1DF0D29240D224E273DBF907190C19FAC388C079E288A3473C320F
            FD7CAEA9B8D84ED5D76F97F9E62D3FDA48493CEEC0A1E9D5A9295D4026168354
            E827AFADB56068E9944A94B81972392152B7B18A701E3DE95C977993F9128904
            BB367B6EEFEAF088205959A9AD9C4627D8D60E179CE72D58999B965139EBD77D
            8ABEA200723D30B07BF6A95397581C0E863B38CC5A1A1B7BFD5B8FE1A7F4D974
            AC4C4A048997377050E7B2D177946817868F985B1513FB23890082D15AAC58EF
            E9BDC24EED803B5222961BE32FE920C5BF1F463AC855A4A467B845A67EB80FF2
            C906E1DBF2298745869EEE4B9FF9CB66792C9D1B53DFC2E9C9456865BAF6AD7B
            12D183FD0820376FFE5211F774AC96AFEF03BBD113965624E5151B75F732CA3A
            7CE0A7BAB4B4FE3A5EDEC12E8B9705FA0E1F5C1373E6B46AEAD15FB6F29353E6
            AA393B337D376D037D1F6FA455D0819FFB0A9EEFD80EA5E11104C7CA26C470C0
            E065237FDA5614B2658B66C1E5CBFBC4796F269BF61F00EE0B16014B4FBF26F7
            CECD47D917CF61328E6A396662BA7FF9E58B051440AE8D9B30B8E4F1A3A33897
            ABDF25E81068A3B16DAEAD81842D9BA0E4FA0D5262621A2272709ABAFD4E281F
            01C43DFBE7C36745C525762ABEDEBBCDD6AEDDE1A26D2A4CBB7A5DA5A1A28CA3
            6AA4A55C1D1DB9BF2A2E6E80AA83E36DB6B7FFEAC6B2EA2A35036D91814BFBA6
            6E0BC79109177E537D79EAF4A6BAA4A4795C2323A5661E8FDABFCA35ECDD6FD9
            A063C76F51CC4231B20820A1731677CD3E73FA129343079AA3D39CC5B1D137BE
            F5187E4A9F01A436E939262B7966800B6ADD689266168D4597663C4EED5F10F9
            6C12343573711CFFAC0402BD2CE2E7806338581BD1C0C18646126EEDCF360F5C
            B9DCD0DEAFB6ADCACBAE1D70E7265D3B2BC8CA764DCDC1A19E4F28AC280A1350
            ABD9A4B512B2A553E9BA5A85DE13871E56D765E4216981452A29F34923A778BD
            F6436ABE7567DEDFBF57A5F456D82FB54F13C6B2B4748B995A3ACFE5125288DE
            8ADD5C5FE625ABAB35D5F6F30B765BB234D077E8E09A87BB7759E4FE76F15C7D
            567607A7850BC163F94A60B0B9E845E58A8522F3D42978BE7E3DD0D4345F5B8D
            1C153834687778F895F34AB9A7CECE6B4C4A5D450AC53A1AB6B618DBC2AC4142
            CA42696C6E2418183C36EBDCA9B8EBE0210A11EB2A0248190208C664E9FBAC5E
            035A8E8ED058590E19477E86DAA7CF489A83FD6FDC4E9DE7CC3914D4D40A1021
            0288AA8FCF6EB3756B76D873B584A10B5641594A124CB97759F3F9AE5D272A9F
            440F5573740AD11B30686EC2F133552A06BAE0372D10BACD9F00BF2F59E65D16
            16F6ABB4AEC1CD73E52AAC24211ECA1FDE976879789CB49E3C6963E7E9536B28
            718E1ACB5B7357747D79EEEC253A0730DCCE6EF6E2D8987F3F40F21253584AB1
            2727B30A1317D1853C55C071B94CD8AC2CAC6DD4C04902A7BDDD1C6C25EA2301
            6F01027460333160A8E02076E978463E6855DB3BE9880A820FBA7312AF9D63E4
            A5B948250C90CB2914108A66916FCBFEC8A08CEAC0582C0957479387318040D9
            69520DC352A967FF1546C396467CEBCEA400528200C28B7F3E06A33384323ADE
            404809422A2371062657A713045BCDC7E7778F058B037D9088756DD1229BEA07
            F72F3516157B79ACDF04CE3367A1994257F0451C290A39376E40C2E2858071D8
            A5562347060ED9BF3FF4F735AB80A3C431A97A963451C6E7CF1716171A34D754
            A3F9468869CA2A55341393DF0CFC7D0E8E3E78B882EAB62BE3C60FAE8C8A3E2A
            E1F1F499BA3A24438985C99AC5D0DCC893E2CAAA05869D3AEEE8BC62D9792337
            4F190590AC9F7F3EDB8400A2EEE3B3C77CEDDAED7DBA7717B65AA3326E8769A5
            1C3CF46B4554F450550787EBDABD7BCF1BB1637B45EBFBC70707335F9C3EB3A4
            2EF2C95A3D675755BFEDDBA12229059E6FDF0A7455D52CBD8E1DE78CBB702EFA
            4380BCBA70010184C4306B9BD98BE3FE7F0090F4B45C964AFCF949ECB2F4B974
            71039B0288E270065ADA2970E018819118F9813982727F6F99D0480741EA0946
            4A680C9098385C22BB4F0F32337714B45579CEFDCBB6CCD7513B95AA731C5854
            C140600AB8BD4585A25CF27D4329EE42208CE0440B8BA1D659998A76A9D4A1EB
            66D34173BEB96F562B406A100751B7B78B2535D5F7D764BEAE54B377D0236B2A
            1736E71774D0F4F40C765BB824D067E4909AFB7B765BE65FBC749E9799D5CE61
            DE5CF05AB90A681C1585D70086168ACC93BF42CAA68D806969BD36470019BE6F
            6FF8A579F394856F4A5DE81AEA6EAED3262D43E28BB5302F070A9F3C81E27BF7
            80A4D34B8CFAF65E31F1FC6F57A8D1B93A6EFC908AA8A8A3D28646355C43FD39
            BF995FCA565693AA9B5BD671ACCC62CD03DA3DD4B3346FB0E9DA135A0122A038
            88AFDF6E8B751B76F4EBDA49F86E6E8421800405FD5AFE246AA89A93D375BD3E
            FDE70DDBB14D01907DAEDE603DA8B7EDEB4B578E92C5655DB9268618D7D901A4
            F502A84F4905994C22D40AF00FB29F3271DBB029534455B2560E728EE22080DB
            DACED631340A15D7D629164952850D261D3B42CF152BE15B1EA2FBACE6B4FC06
            8C53F25C8725AA36C3E5521A0208F19173AD0220C4477296C2EEF7F6E8144652
            F9D15467AB94CA5CDB975AAB6BB76940CF4B4B60E38D6536F4E646650A581885
            1150F8242AF69FC82F36915438D7B72A2B248325C4D48DF24CDC3B367EB35E7C
            4BAD2256655CFC385D7FBF30FFB56B665C9F30B57254E253FDC763C71DAA4F4D
            1DAAEDE115ECB2088958082089376E683C3B7870475D5CFC542D6707A6DFC64D
            A0E3ED4BEDBC211DE43524FEB0054A239FC8E90E0E21E623472D1FB96E4DD1E5
            65CBED6A1F3F09AACFCDF5F259B75ACD7EC224061DE92CC53151F06CCD5A1056
            540AF47AF7DC38F9EAD520AA2BAF4E9C38B8ECD1A36332998C66336CE89A82AA
            D2EB18932BF71A365AD67EE450E1E5B9F38831478F2826E17B8094DA29FB05EC
            36DEB47DC7D00E9EEF009216764B2B55C1416286AA39385D37E83560DEE09F36
            2900521897428B58BB665AF5F3A73B11B839A0A2C243C32843CB19D0E58492AC
            BE56836EA89F663771C26CB6A96152B79981703370598FEC53272F30D9348CED
            EBB7D2B9FFC03B74260B892C5290D30852C3DCB4D1A54FFFE67F154022235241
            B7BB3B38B4F5005AD2A9AD2711B4883F6A2875454907A529D4B5B72F1389925E
            561A383ABAB559F923EA59545E08FA4B6D550D8396C357D4D2E789D2549454DF
            E62D44898792294A942D301BA54E289D46F55107A99CBF5917BEA7077BF7200E
            72EB1802C8586D7FBFBBCE3367CC0C9838A934E5C963E3B8556B0E36A6A50DD1
            F6F40E765AB8646EBBD1C36A1A6B6BB15B9B3675AC78F0609BA4AC2240C5CA82
            4129E9388B0DBCD474A8CDCC20304D8D571A1D3B6F1EBA675788968E8EECE1E1
            233A79972E6DE125274D65696A2999F5E8094C3565A84847F91393494C55E5B9
            61A7CE4B275CFC2D961AAE8B0820951111C7083941B79D307ED1C0BD7B7F3BD0
            BD1B69E9DF1E4CFD3CC0B56F37A031351422CF9363C7DCD3820E52562C7B153F
            FF5DE61BB66C1FD8A5DD071CE49656F281A013654FA286A83BBADC30E83B70EE
            D09D9B1500B9B36EA3715E48F061416E6E3F657B87FBE603061EC309190FA3D1
            A0A1A0C0B1EC51F84A5943BD21D3D373AB5BE0ECFD5DC74E12DF5BB2B6FF8BE3
            47CF6044B38A9285E50B25758DEA16B99AC0092E5B68DCB5CBC9BEEB37DC4100
            21BED5987E0690373CC4DE1A4B81266E5058A5A8D5EC436F2B12299024C85ABD
            B1DEB9A7638A3CD4690E066072249551CABC951918D3B96D565E50FC0630B100
            3125195026764CB199D2AA7F2838D217ED591451AEF594D3246576C695B8606C
            FCEDCDBC8F8E1C51AE887CB2AB3A29A99F86ABCB03FB7163D7F98E1C559D1C11
            6E9874E8E7AD82ECECEE6A2EAEF7ADC64F5CDB79E8A03AA94402F76E84306AEE
            DCEFDC909D3D0D6A6ABCA4FC46156AB232D86C21A8AAA56B7B7B84D8F5ED1BE6
            3174783D83D9B20F12BA68B16B5174F46C596D4D577973B31A4120DD90A524A1
            ABA8E6B3AD2C7E510F08081DB56E1DB58661D717ADE8531917B35D269781C5E0
            815BFA6FDA78F34B138E2AF7E9F94B4E19E74FEF6F2A2BB55471F738E13073F6
            C10E5DDE8B5869F7EF6BBE387B7677E5D3F81EEA8E4E0FF53B775FDB6FE5E22A
            EA5ED8D66D3D0B6FDDDA88DAAFA9EEE07C6048C8B5D3893FED96510091D2305D
            746F7D7349F1009A99598CF1E081EB06CF5F547C67FDC680DCE0E020BC59A823
            6F11435AFC5F29A38FAA8AD07CE0C03D83B7EF384BC730F95F1D83AF4DDF2324
            7C458AB974915E9F9BE7DCF0265F4BD9D8A8C2B27BB7D72E5DBA4A53A36395DE
            3C8AB01795146BB1CD2DAA8D3B76CCF6EDD451719238F4DC19183471327EF7D0
            CF464D5999E6753939CA72420E2A2666CD5C13B3823EEB5795A45CB92A6D3F65
            AAA28ED69DF4B02D5BB485C5C536BCA26255A94888AB1A9948B4AD6D2A0D3C5C
            5FBFCAC8108FDDB205640201C49CB8A85F9393632F2564849E9FD7ABCE93C757
            D2BE20B250E52684DD532D8E8B7212D5D570381696C5161D7BE479B5F7793739
            9323A39865D1514E0DB9B95AE87E8DA6837376E7D1C3C4D4BD881327CDEAD252
            2C6548FE56B37578E5337F4E85A4A616AAEAEAC1DDD8080FDBB3DBA2A9B4C48C
            54E68A485DDD8C716BD60A1E9FFC55A324E19913532A63CA41E10246B6CAEE12
            1683D0F2F4CAEB3863560917C3FEDCCFE56FA2EF00F98AF478E76EC8D8B60DCA
            9B1A41D7D61A5C57AC80EE336743CCA963706BDA6CA09424350E1B5CF7EE8371
            73E7BE7B2EFED62D88DE7F001088142224E5AB40C92DEAA616D077F78FE03D6A
            EC478A6AF6CDDB1079E467C8BD771734D077659472A06530BB2E5E0CC3F6EF87
            564BD16E472F28CB4E566CA8064C9A0863CE9EFBA2D24BE58DDA7704EE2C0B04
            8A25E8AA6B42F7CBE7A0579FF7A19832AE5C84DB0B17C39BCA2A3041DFEDC6CC
            8651978F29EE5D193716222E5E5288C44AC696F0AAE40DB877EA0423F6EC40D7
            98706DEC38C8C9CB51388EB9AD5E0853761E845F7BF684A70F1F2A9EF9F0A01C
            D5D66694BCBAF78019E10FFF5D4AFA77FA9F516563253CDD7B04928E9F823DE5
            C5B088A10C3A4E4EA0E3E10C6E1347035F4C82542400255575D03331034BBB8F
            BD74C54804CA8A7C022961B74022958045BB0E60E7E7076696965F9C20F59515
            9013FF0C32A2A241D05007B6DEFEE0D5A70F689B19BFCB5F1F170F853502E00B
            A540D070E0186A81793B2FD06E63C225C6C641535D0DC8C442A029B1415BCF0A
            9C7DDE6B77494F13A0B9B414242221E0DA5A807406F00BF057DC8BBE1E0A48E7
            0019AE44E3E7BD36913609B4D5ACAD6AB49C9D8A5C5D5D89A7E1E188A33582B8
            51007588AB8C5EB20852A3A3A0A1BA1A28EBA89820804129F46F812D26A5C0D2
            D103B38E5DC0F8DF06903AF2AD190925CAA38EFACC789BDA6A2AF9C1DFD6300E
            DC3F79311E256BBEFDCC7CFBCC1F11F9417BE81FE4A7BEABFC8D9D48D68920E5
            6118A4A2D5AC01890D9A5696E03DB01F3876EAF26E3256365442FCBE237A8511
            51D6AA1A6A6CB140246EAA6F2074DC9D6B5CC60FCB71EFD1EF23B93F0B4D98DC
            274F213F23119435B5C1B15B57B04749C3D0E84FDB93F63C05F8196920AEAD06
            AE9A3AB88D1A096C75F577F7E38E9D0231E26218D259585C5508983AE1DDBDA4
            E0BB505F5208B85C0CC6B67660DDB337602C0C62826F40735109EA581A703439
            80F3D9D02CAB0721D211E95C2530353702CBDE83203DF83634951681A8B10964
            181306AC5FF4AEECEACA1A88FA69B7495962C22689446C69DABBD7719FA953AE
            999B5BC879459590FFEC1954E7E721208901971140D0716069AA8186991568DA
            58829185558B2E74EE2A345595034B9503CAA88D1E5D3A29FAB90EB53B27260E
            5EA3545B5A060656D6E0D2BB3FEAB70E8A7DA3BF833E9B552F92E241293614D8
            998F80C4A408D1A862211FC45C0E601C7578BF7DF7B9F9956CE401A3AA141A31
            16C83A8D06D521D3C1D4E2CBF6A569A82396869D006E5430B0EA4A40AAA60118
            4EFBF306B3B82DF5A35596723D916B1802E1D11BACFA4EFC5B3A881AB0F16870
            7E437FC31B1AB1ECC731E039A41FD9015DBBB460058C39B84B3178857C1E446D
            DBDEFD75F08D199850A84C22C552262708F3AE9D9E740C9CF58B63C76EE2D6F2
            6EEEDC0983D7AC517CFEE5C60DCCC4CB1BFA9B18936BD47460DCB5F3E0DABBEF
            1FB629BB820FF67ACA1FF7CB5BA036570B80A5FDDE30B267D470587E35F8DDFD
            4FDDD657F6EC05BB11F0F9E8BAF227E5B5E655F8BB114D20C2B994EBD117EBA5
            F2D63734D1EEAE5F3DBE24F2C92A1693755FAF73A703A3F7ED2DA2F2D4D75682
            9AA66E9BEF341FCDAF4957AE80EF80811F5DAF86160BA9B8AC1E6E6DDF04237E
            0E8214546D42D87DE835008D3BD24F8E0E1D057342AEFC2DA2D86725663D8F07
            E5C61A0E4350A12617F369940322E03826236548469020D8CB5B7BE6ED0C7A37
            950067B2690C168726C199F266AE168F6165D7646E6EFF45056B3EEAD0B9D1D7
            E92ACDCDEAB4C61A25B958402A7C565A9BF425F315B581249590D4011C8CC1C4
            A8BF84922A2A41976FDB6D8414FE06BAB27A03183ADA73EA33D29C4AD3D34D84
            8D8D34156303B1A1BB678E51C7DEB9D237E9529F29D3E08DA001C2D76D50A9CF
            CAB6D754530D904B651C89549E8E73D9493D96CCAFB26BD759F126777FD80EEA
            3DBAD1CBEEDE3515BECAB3AF2DC85556525595EB383856E9383967779A35A346
            505001CAE6FA6DB62925268E5D1A11EEDA545CACA3A2A797D379C992D75C6DAD
            773E4E77D66F36135655380193295273724E143537F3072F6D59E91F1D3BC3AE
            C9CA7003A1405BDBC6EEB5FF8A25391C34C9EE1D3B6EC2CFCC76C6980C3EC758
            3BB1B11A13D3C575EE92A67A6396A67ABE898773A6C7F07164F42FA78C1A5E65
            B909780D02BAA66ED2D8FDDB9B5AEBCDB8775FBD2C25656B733DCF9DA3A2B1A9
            E7FAD58FA9D942894DF5E595901A7CC3AC3C2DD5119736D330991C23D07AC850
            E61274752D1EDD50FF65BF79810AAF8B3B3BF61AD6BFC975E1686B4AF503FC93
            FD070DAC9F86CA98177A935D14FDC4BEF6558EB9A0A686AE616028D1737029D4
            F4F17A15BE658D687D4AC6571FFFCF370A93E399AACF43072A17A78FC3A48D9A
            0A545220A12BB6CF096A97F7537AB7AF8EA62C8DC46922603449CCDD4269DDC6
            5C30B2F66CFA52C5BD50871EBE7DCA42F975DC0256D51B176A03F21D36BE1013
            A2E512E25204E555416D2862D4CE222955D1CD933875FBD57C6860E257EF1D44
            37B6EE6455C53D19257CFD7ABE9CCFB7203092863369129A9A76BAA19FFFA176
            7366DE33F6F593E5F3EBC148C8C64256CD1F509398F08354D0A8A1666B7FCE6B
            F28C9F3836067C1BDFF62041EFFCEAF61D56CAE5CBFD2B9393271375751E68D1
            51A6E1B81C53E25473CCCC1E1A75ED7478E0D66DAFFF68354C8A08374A3970E0
            C7BACCACEE6A969641A3CF9D0B5237349452933425E4A672F2B1A32BF8AF5F4D
            4500A937E8D96BFDE89F0FDE6C2DEFDADA752685F7EFEF212B2B3BB2CD2C6E9A
            F51FB8D97ACEAC8AB4ED9B8754843FFE81E4B05EB19C6C0245A46635FE3A7D27
            54968F6298989CD01D3E64C7883981B22B0B96F6AF7E1ABD5BC0ABABD0F60B98
            3FEBD26F5954B9F26A095C5A3BA753FDF3A443D0D46CCA32323967D4B3E7D6BE
            6B57D62A384845051EB96BD7DCDC1BA1CBA1B999453D436D372309852468741E
            CBCCF48E798F3E4706AC5F5DF8EBF889C3AA12E2B7AA1B19D53A8E1933DFA457
            E7F4C6C814ADCC5B21E36A5EA48E9636F26D8020E8343A4DCA50517FC3B5B7FB
            CDBC57D78B9A2E6E3CCFAEDDBEEAF87F360A292F1295D41F9D0D54C94F594217
            D7B2491A9A8E023153D62850464B3CFE2583DB078E2748D1429C844D23E52E5D
            4FCB87AE5EA167E3D9E699F4E2D05FDCD9CFAF9D61BC4976134B69407CE056F2
            91BFD787AD6430A42C4D553E8222412084C8B48C8A651E8356180E5DF0D5CF12
            5013EEE8C4294E8D514F8E3125E276C6DDBB635C433D287E1A07D5CF93E4AA4E
            2E37F5BA759B3566CFEE9AD2E222C80ABBCB290E0ED955131D3313974B192C4B
            8B24F311C3660FF8717B32354910B6B190652B7CCBEEDCDE272C2EF6D7F4F4C4
            B5DC5C000D385422855A585529D0F6F63EED3E71EA8FDE53C657B60592A447E1
            C6896BD71DAC4E4DEBC7B5B5DD39F9F6EDED9A262612AABDC1ABD67914845C3B
            2C2F2C0AA0A1BE52F6F43CEEBF66C506B77E0378547997E7CEB628B87DF71851
            5ADE93A9A155A1DDA1EB864ED72F9E4A9C397D58D1CDB0C3322E2783EEE93611
            D7D2AF22E262828882C269B885E501CE8C591BE72E0C945D183F69487564C431
            4103AFD6A04FDF49338343140BD38B27314A8FD7AF59C14F4A5E4D1735731826
            C6593A5DBACC187FF6CCD3168094E38F366C5CFBF2FCF9F56C6D1D9661A7CE40
            535501695515544447538B47B541F79E6B265EFEEDDCD1BEFD46D74445EF5337
            31A972993A7DA2D9D8211951F3578CA97B9EB00D6452335DFF004C15E92B0D45
            855011174BD9860B35DBF96FF55EBCE4825BA7CE92AF296A7D565266711EAEF2
            ECA1BD526DA93B4E0818C062907931D99D8BA2E247C9450265C591B4779B842D
            8792094AECC25BAE9BE9D2C1D69A4ED03C3A9F920DDFBA52C7DA99D716404A83
            7F76E7245E39D39499E696FE86F2E6452A3815E91DC73F6A9AC2219212AFE472
            92A16F58EC337EC8496535461EB557082A6A7C30777BAA1B30B0F2EF00C8E9F1
            137A9786861ED3303236F3DDB419F4DBFB4171E2F3CA8C9F8F16C8984AAF6826
            C62BE69EFCB52A23EC269427253AA69F39FB2BBD5110406773B0A666518376C7
            F65BBAFEF4D3CF96B6F6D25B274E328B2E5F59CA7F1AB75EC3D9891B80C42D4D
            1704104933E4078740FAAE5D5498D557BA7DFA2C9C74EAE483B6063A31E28171
            F2BA0D07AB2880D8D9ED9C1C16A600C8B3A8585AFA9E3D53EB9EC6EE6470385A
            845048D2B9DC34CB1123160CD8BD2B862AEFEAB4696625E111C7E555D5BD10C3
            277053D3C766FD062C20053C87A2D09B87E5CACA194C4FEFC9A0A35A258F7D1A
            24CF6F010877E6DC8DB3E7CF965D9E3469704544C4B1065E7DAD41DF3E936787
            842456BD7E0109C1A10E39172E1D264BCBBB70D4D53101AF56A0E1E3B3D361EA
            B4DDD9163E92E1161C3C72D3A6352F2F5C5C6FD0A183527BF4AE1C6363109614
            43F4CAD550151525D2EDD071D7D487F776FED2A3C7E0FAA70941EAA6A6354ED3
            678E2F2E29ACADBC7B6F9FACA46CB8E5D8D1B8C7A285A0A4A307CDB5B5908E74
            92DCF31748CCD030D464F0E045A376EF2AFA5B01B20D6961EB852434517A19FA
            CE415CF0F2889173AAA263B6910D0255501C987A6BB7265B26BA5CE172835387
            D5C0D582017E1E4A2478B43FD33C78F5F23603C7212ABD1AE4AE927CED4C6D7A
            BA5B641A0635B58442CFA06134F8E8E41446C51C90008114738689E9CB80C52B
            67BB2E9E134369BD945A2F41F8D1FD1B14340A20E767CCB4AB8E8C3C46949577
            543233C3B5DCDD404957274D2A969DD4B073885532314CEB3472B8BCF05516ED
            D19A75336A221EEFD0F3F5D560DB5843EEA5CB04534F2FCC69CAB479BD572D2F
            4DB916AC1FBD654B90E84DDE0897450B70B7A52B81CEE22876C704856F206AE1
            02C49912F9FADDBBFF30E67AC87E250CFBA25E951C156994B46ACDC18A9494FE
            1440A62080C8708624F5C645BDAC5FCFFC2C2E2C1EE2386326BD26EB25D4C43C
            E1EB7568BFA3D7A143FBF42DADC45728803C0C3F4EF21A7BB1D00ADE2C6C6EE2
            3A3804E9F979BE29B878711BA1ACF2820208A9A35245C4C607C9DE024465C6DC
            8DB31650009938B83CE2F1B18686FA3AE301FDA7CCBC72F519E5567F6EDCD829
            950FC27FD2B4B5D731EEDE15B24E9F22D1B8445A4F98326BF89655B93C9E4001
            909CDFAEACD7717654B29D360D181A5AD08C00927CFC38882A2B78061DBAAC9D
            7233F80402C8705EFCB320C4416ADCE6068E4B3876862629787D82A9AEEAD9E1
            E04130EDD31364840C8D3D1DCA23222006F59B1423732D478F9E3D64D7EE477F
            2B400AD0A4E0BC48049AA801DD9481864F6F455CACEAA7092D07A6BE6469C2DE
            7B175271B1A8035364CB89C2E54676BE6D9E0729BE76C85D35998A6AF2A225EC
            CFDBB8585F26CA3E80B88BBEDE2B9FD981331D07044423451821840E24471D74
            6D1CE16BD3DA855361E89859ACBC0B172636BD7CB9495050602CAAAE02B4324B
            700DAD521D1FFF8B8E2386EEF39F36A52EE2E811C3CCE3C70F880B4B86B9AF58
            49D3F57083C8C58B41545559643264D892F1A74E84C45FBE6697B075D3296979
            7980F7E62D98EDC4290ACB1DF5CACD355510B3643154444589F5BA743AD0E746
            E816047A91021048FC4ABE750BEAF30BC1CACE018C02DC8D53376D39589596FE
            8E8368181B4B4E4F18D7BE3A3CFCB4B2B69E355AA1B1CA171990B16327C13636
            BA633376ECE29E6BD7E65D9C31DDACF4DE83637489BC8745EF5E15058F1E2BCB
            E5D272E33E3DD22BC223BA4B984AC92C2F9F1680C42080BC15B194DF72904B08
            20958F2211401A7946FDFB4E9971F97242C6CD10EDC82DDB778A5EBF9EE41C38
            8F61D6A72FC46F580795192F6A54FDDB2F997FEFF6C5BAB25278BC65CB9AFCCB
            D7D66304B0C4343A469D10C5D1C2872B2935B0CC2DAE9BF6EBFFD3D01F36BD44
            00198300720001A4DA73E1E2F16921C1DAF50909C7D87ABAD69D8EFE02FAFE3E
            68C124147DC74B4E8127B3668058242C351F3278CED08387C2FE56807C4AAD71
            B1AA3F3D93FE693E05405A823678FFD533E9C147DDD5923E3D93FEE5B8BC94F7
            10C5D1687A3AAF7C67FF3371B1FA06D8C108EB8EDAE6EDFDC7AA191BAC920945
            468DB939509E9000E5919180C4987C87A953E6F7FDF1C73B57A64CEB5D76FFFE
            411035DBEA75EC082C5D1D280A7F0492CA32B1B29BFB71FF152B3789C4126EE2
            966DBFC8CA8BFBB92E5B8139CF9B0FC0622AA4531192A79F2C5A8438C833A161
            F76E3B878484EC52C630F15B80D093C36EAB35E417AA228034EA7BDA71D27FD8
            71B02A3DA3AF8283DCB9B3BD28EE39FEFC97C36BEBE29F2E65EB1A72F5918C2F
            A9AF86B2F0874057552BD6681FB070F2B5DF6FFC3667B679E9EDBBC771BE20C0
            75D6CCA0C29858435EE68B11AAA626B8B8B24A49AAA2128138C814D056AD9221
            118B020803014475D6BC8DD30367B588588F1007E13554EA76EF3A79EECDD0D4
            5BCB97772CB81E7AA8B9A2D24DBF5300281B9B40454C1CF0F30B245C17E7F3AE
            B3E6ACF61C39ACF6FEAA956B732F5FDDA0A4AECE53B6B47C2E2829351797143B
            A9585ABF31EA3770C9C0DD3FDEA686FC688F5E63EAE3E32980D4B8072E1C177D
            E21725796EDEAF4A5A9AAE1D0E1E0233A4885300A19CF1AAA2A2217A41204808
            5981E5C8117386EEDD77FF1F0748DB71B13ECC47C96498E2C8EDFFF64CFA87EF
            D71A59119723510EDDA0EBE9220E32F71F01C8DDAB97E8C517AE4D6EC87CB1DE
            BC6737339FA52B30A4604259D27378BA7C19D4E7E6F01D66CE5C6E3372C485E8
            356BD7F1935396A05591010C864CAED8D524315C2A66D28DF4130DFAF599DF6E
            FADCB47BF3E76D6A484B5DA6D3BE0BB3FD8EEDA082443140AB68C19DDBF074DD
            5A209B4485FABDFB2E19FFDBD91BAD410E729EC6E93FD9B92BB03C2DA39DA99F
            FF0DF3A1FDEF67EDDEBBB72EFB654F8685C5B62549893B630E9F704839127454
            5E52D20E586CA99CB26D5056018998462226ABECE971CC75E3BA8D350F1E6AE5
            5F0B3E21AFE579398D9FB4A80123722BEEDD3B222BAB70A1A3159934D2BF8F7B
            784DD5F3F2A8AABA7163AF2823638EB2B1F56FAE0B16AEE1FAD8D4BFDC75705C
            6574F43E898C4857B2779ADC3FF84279D4F4194B1A129EAF2544125C4603296A
            B4124EADEF12319DA6A3F3CA62D8C8F9830FEE8BBC3E6BD6DAD7172F6D523537
            7BE1B164D1D2FCD838EDF2BBF7B6CA0522133537CF13DA7D7B6E1DB66E0DEF48
            BF01136BA29FECD53036A9729F3167FCABC4783EFFE9D3C3E2DA9ADE0E33E762
            1E682161A8AA815CD0082F8E1E8617470E91A0AA1E61327060E0E8C3875F7F7B
            80B419D50457046DF89A514D5A83C6515385DA26A1823678FF430029CD7F83DD
            5FBB7E60E9DDBB414C9C6E6E3E7A34E8BB3A43557A1A6A7B285AB5E4B9F69326
            4C9733F0BAA26B21BF3497577A69797A5E65696A251072991C6498566D5AF244
            99906FA8E9E1BDB9DF9E3D47628FFEDCBDE4FEC343727EA3A571F7EE60D8A533
            88EA78907F2B14EAB2B3656A36B6D73D66CE59D961FE9C82D6812ECBCE50BB36
            75CED6A64C34598D0C5FA8DBD82456A5A67697340A34E546260B475F397FE9DE
            B2D5A304CFE2F73359CC260D17F733340EA74A2612CB24753C77416ED66486BA
            5A9E395A61A58D8D654537C34E104D4D1DECC64D58613176EC85F84D9B17F053
            529613824675CCCCEC01DDD373CAA4C3872BEE2C5DBEA430ECE61606C6ACD7F4
            727FC0D056ADAD4F4E0B109795FBABD8395CB71A366A3EC864AAAF2E5F3CDC54
            F4A60BD7D6E6024353FB219DC1E0A01153E665664C817A9EADAA87C78E1EBB76
            EE4B3F7166E9EBDFCE6F56B6B0C8705BB470AA1827B3B24E9F5D28CCCCDE88D1
            1975EADE7EEB469E3D79EDD294A9A3AB63A2F7A9199B54BB4D9B31C1B473C7CC
            3BAB56CF16A5A76E6470B8DA164386819A9D3DF072B2A1E8462834F31BAAB98E
            4E5BFDD66EF8D577405FF1BF1620FFB3B8587F12F687FC2086CA3F1CF68752D2
            2FAF58AF5E1BF568BEB0287FBA5C2AD5C329224839CE6297719D9DCEF92C5B76
            30E9F4C93EFC84841D748E8AC0B857EF395683073E153436425D5E2EA738ECD6
            367E46E674351BFBFB76A3472DE19A190B334F9D1ACF4B4D194F08040EE86595
            A8572431B216E957F1869D3AEDEFB771739CBABEFEBBD76EAC2A85DF57ACEB56
            1F13BB495E57EB8153E1ADE84C11535FFFB67680FF16D58E1D1BDE9C3DB3AD29
            3B7BAC92A95958FB798B568AD4D52A584C06E4FD7ED5B3E2C9A38384546AADEC
            E3BB916B6CF4A0ECDEBD20E00BFCEC868E5A33F0C0EED397162CB2AD79FC6887
            B4BAAA07C3D8388AE9EC3C73F6D9B3E50F7EDAE998131ABAAE29F74D37422E55
            C55B36A4E47475B51C83F60107869F3C117C7DE9B2EE158F9F1C900A458469AF
            5E2B3A6DDA74EBD5B34482D92461BD38776A6D7D7AF27CB69969ACF99831CB88
            FC8201B9BFFFBE816B629CE13C6346A0BCA824A352D4645772FFC1167179452F
            B6B56D8CEB92C5CBF22E5D72AB7E96B05BD5C4B8CE6EFCD8E93D172E4E8D0ADA
            6FF1FAC6CD79BC972F07834462485267934982C0994A954A5656D7F403DA050D
            DFB5A3F46BEFA6FFAB01F29E7BB49C0E51FCFC81BE2EE220FF5C5CAC4B2B3702
            9D6CD611559476ADCF2F309735F2E96C0D4D899685558EB1A747ACCBF4A90D11
            3FEDF7AB4B4FF6621BEAD7E878FBDEEE3E75B222005A467A069EF3FB35EFDAB4
            B4007533F3065D1FDFDB5C1DED6A1681B15FDEBAE9DE9897EBCDAFAA5461B058
            04535FAF50DDD1F6D9C81DBBF39BF88D04F533731F52E49933ACA2FB0FBD04A5
            4501123E9FA56E64C6432BF1A3DB870EBCF2DFB04D995652D00BE7D599615A5A
            896336FCF0946DAE2FA300FEFBCA151C4979790FB148644533314BD4B6B5C9AC
            888BEB4A0885FA96019D22BA2D5FF4B2E4591A3DE1C42FBEC29A4A6F86B65605
            DBCCECCE90F51B04E29237B4FB478E5B9665BC682F282F35C42404C6D2D4146A
            D9D9A71A77EBF4CCA953D7A6C85F0E7BD4BFC8ECA8C455A9D7B477BCD37BCD4A
            455086463E1FC2366C74682A2CE84157566EC42D2C1EE8A86B18954747B5E76A
            6A54D8F4EBF7D06BF888BAC85F4F63B9D191AE189FD70153D5901BF4ECF3A829
            3B13AF7E91D195ABAF2FB6E8D6ED4E8751A31487B2620F1FD67993F0DC1FE96B
            76421E8FC95053956A5B58E7E9FBF8C4A6DFBD57B9F0CECDAF3EFEFF2380901F
            C4E66D3DE0D2425F23B2E25B1DE46D70130516C916C3B2C26D41574761C56AFF
            0F068EA38286C6A335FE564A323D2F32069C070F851E9626B2639DBB91268BE6
            818D83178DE3604119A7493DC4E7F0B708B7D3D1819755555821004D54570F0D
            2FB2E4FE9DDB93B1274E43FB1953E19594A43FFAE528A6636E0CC3070C946FB6
            3225C69C3A0B0E5D3EDF0DBEBB6F1FF459B204C2939F335EA724C3A0E9B34913
            0C93259C3B0699851270ECDB8966E6E58AA9A2FA59055524DD42AF75FC140353
            4FA5B262524B4595C055D47021EA5011CA6B8AB2BCBC1B01F67DBB6312D4CE46
            693309E545721D333BA84A8E8783BEFE30474AD2422F9CC265B542701F359EEC
            64A021BBBB7F2F98FAFA015D5903E7D85AE3266C165591FC9D4F587925B0F475
            A1010D59755525BC897C22B71C358A7232A531519D866FF3DEDBBB1F7A2F5D0C
            A87DB482FC425C545442D8750E201A00A7295A5ED328B7D4562549990C6E2E5C
            00838F1CC59EE714D213EE8629CEAC0FF670951DEAD1875C107EEF9FF1C5FA94
            DAE4201F1641B63A82804207F1A5A2BBFF7FE2200820691F9B793FDA26FC0020
            B4B700E9F00F02A406D55F10190E19771F00AFA008F46CEDA1FD901160E6E50C
            29CF9F8130BF1C847555C0D052074D2B6B70F3F26CED3B48BA770FCAF3F381CD
            550625350DE830A4C5192F273605B2A323A0202D1994D5D5C0AA4307306B1700
            E616966D8D03A4068742E6B358A82B2F035BFF2E60D7B91758389BC1892DBB41
            4B85091CAE12C8396C9030593004E94B14BDCECA8486BC3C68ACAC048CCB052D
            0343A879930752A90CD48DCCC1AF7F2F459F3FBB120CCD026A9A62C0E42881FF
            A8718AE773B3B3E145542414243C05B2490ABAE8DD7DFAF4059B763EF0262D15
            4A3232A1B9A11E54F57481ADAB0DEE9D5BC07D3E3C1C342B2A80D1DC0C727133
            089178AC87F486C6FC37C0642B81A5AB3B587AB82BF2DEBA700E58D266100B65
            A0626E0574311FEA2AAA80A5AC02DAA83F3C3BB453B4B1514E42717402643FBC
            0B25B9AF41CDCC0C7C7BF501C7AE9D00FBA7BC793F253965E61D32685E751C02
            487DA3B2C26EFF6920E3D61F804253D8C90A75AE27D2D13C3A2080ACF8E3E0D5
            2147143FC156979AECF698DA07A9235B00F2762792FAF14F850E427996622D93
            0437D07FED3F8702C8F26F1EC5E43BFDF7E9CF7FC453D8407FB47CF5A4BAE4D4
            C5325E039B323D629F14F04EE042A297A301A1E16A2CD402679FB3CD83572E33
            FC038014861C7257797EE56C73CE2B87D852EDCA8A7A9A0887D6B3282D9C4951
            7E4BCC1F852F13A6AF9BEF3D6ECC3AFF99B39F7FEBCEFB4EFF7DFA5380E49615
            6085B71F1935151499CA05028506DD96A8C754E1B2EC190533D48A63478385D3
            39E9F0F5CBF56DBDDBDE49BF7AD05D29F1EA39BAA05EBFC2ACFBDEAC6A95289A
            AC196F0D3FFAE9AF9050665E991AB7D9AE9D6F8E6BEFFEDF3CCCCF77FAEFD35F
            FA9DF44E68C652713DA9537C9406429DEAC3E1FD893EE2EDBD189264F38F2EFA
            8191F1703198399E170F5FBBD4C0C6EB0F77D2D9CF7EBF40457094FBF69E3971
            E28EFB149AC46D348CD241283FE965DDDAC3D847B1DFBAEFBED3FF01FA538064
            BE7C05F25A3E90A266A02C09AD6173BFF43BB7EADE560CC68373231905995330
            3DD370719771478C2D5DDB8CAC58107ECD92F1327623BDA99E21B373FFA9DC74
            503ABDAAB04D6B849C24A09994828E893ED838B71D6FEB3B7DA7AF455FD52EF6
            06711B76F2235510090CE52C2E4F66EC50656E60D466C896A257A94CBCBECA10
            93C970B98A76A9A9ABAFF85B77C877FA4E1FD25705483E0208EB691860D4EF76
            28A980D4D203CC8D4CDBCC5FF8E219D06A4B01974A41AEAE0326DE5DBF757F7C
            A7EFF411FD3FA2EB14B6EB9E44980000002574455874646174653A6372656174
            6500323032342D31312D31365431383A34333A30382B30303A3030998258B600
            00002574455874646174653A6D6F6469667900323032342D31312D3136543138
            3A34333A30382B30303A3030E8DFE00A0000002874455874646174653A74696D
            657374616D7000323032342D31312D31365431383A34333A30382B30303A3030
            BFCAC1D50000000049454E44AE426082}
          HightQuality = False
          Transparent = True
          TransparentColor = clWhite
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677165350000000000
        Top = 472.441250000000000000
        Width = 755.906000000000000000
        object COUNT: TfrxMemoView
          AllowVectorExport = True
          Left = 63.559060000000000000
          Top = 3.779527559055112000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          DataSet = DMCliente.frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[COUNT(MasterData2)]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 1.779530000000000000
          Top = 3.779527559055112000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Total Reg.:')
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
        Top = 162.519790000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetListagemFechaEmpresa."PEV_NOME_EMPRESA"'
        StartNewPage = True
        object Memo7: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          DataSet = DMCliente.frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            '  Empresa: [frxDBDatasetListagemFechaEmpresa."PEV_NOME_EMPRESA"]')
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
        Top = 389.291590000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 64.559060000000000000
          Top = 3.779530000000022000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          DataSet = DMCliente.frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[COUNT(MasterData2)]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 2.779530000000000000
          Top = 3.779530000000022000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Total Reg.:')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 621.732771650000000000
          Top = 1.133858267716562000
          Width = 134.173228350000000000
          Height = 18.897635350000000000
          DataSet = DMCliente.frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Fill.BackColor = 15461355
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetListagemFechaEmpresa."PEVI_VALOR_TOTAL">,Maste' +
              'rData2)]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupHeader2: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 34.015770000000000000
        Top = 207.874150000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetListagemFechaEmpresa."CLI_RSOCIAL_NOME"'
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Top = 12.000000000000000000
          Width = 755.906000000000000000
          Height = 22.677165350000000000
          DataSet = DMCliente.frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            '  Cliente: [frxDBDatasetListagemFechaEmpresa."CLI_RSOCIAL_NOME"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupHeader3: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 56.692950000000000000
        Top = 264.567100000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetListagemFechaEmpresa."PEV_PACIENTE"'
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Top = 12.000000000000000000
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          DataSet = DMCliente.frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            '  Paciente: [frxDBDatasetListagemFechaEmpresa."PEV_PACIENTE"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Top = 34.606370000000030000
          Width = 90.708256220000000000
          Height = 22.677180000000000000
          DataSet = frxDBLISTAGEM_FECHA_EMPRESA
          DataSetName = 'frxDBDatasetListagemFechaEmpresa'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Procedimento')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 89.929190000000000000
          Top = 35.433070869999990000
          Width = 452.787401570000000000
          Height = 22.677180000000000000
          DataSet = frxDBLISTAGEM_FECHA_EMPRESA
          DataSetName = 'frxDBDatasetListagemFechaEmpresa'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftBottom]
          Memo.UTF8W = (
            'Descri'#231#227'o do Procedimento')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 621.732771650000000000
          Top = 35.433070869999990000
          Width = 134.173228350000000000
          Height = 22.677180000000000000
          DataSet = frxDBLISTAGEM_FECHA_EMPRESA
          DataSetName = 'frxDBDatasetListagemFechaEmpresa'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Total')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 542.472790000000000000
          Top = 35.433070866141690000
          Width = 79.369666220000000000
          Height = 22.677180000000000000
          DataSet = frxDBLISTAGEM_FECHA_EMPRESA
          DataSetName = 'frxDBDatasetListagemFechaEmpresa'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Quantidade')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object MasterData2: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 343.937230000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData2OnBeforePrint'
        DataSet = frxDBLISTAGEM_FECHA_EMPRESA
        DataSetName = 'frxDBDatasetListagemFechaEmpresa'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Width = 90.708256220000000000
          Height = 22.677180000000000000
          DataField = 'PRO_CO_PROCEDIMENTO'
          DataSet = frxDBLISTAGEM_FECHA_EMPRESA
          DataSetName = 'frxDBDatasetListagemFechaEmpresa'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetListagemFechaEmpresa."PRO_CO_PROCEDIMENTO"]')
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
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 90.708720000000000000
          Width = 452.787401570000000000
          Height = 22.677180000000000000
          DataField = 'PRO_NO_PROCEDIMENTO'
          DataSet = frxDBLISTAGEM_FECHA_EMPRESA
          DataSetName = 'frxDBDatasetListagemFechaEmpresa'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            '[frxDBDatasetListagemFechaEmpresa."PRO_NO_PROCEDIMENTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 542.575140000000000000
          Width = 79.369666220000000000
          Height = 22.677180000000000000
          DataField = 'PEVI_QUANTIDADE'
          DataSet = frxDBLISTAGEM_FECHA_EMPRESA
          DataSetName = 'frxDBDatasetListagemFechaEmpresa'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetListagemFechaEmpresa."PEVI_QUANTIDADE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 621.732771650000000000
          Width = 134.173228350000000000
          Height = 22.677180000000000000
          DataField = 'PEVI_VALOR_TOTAL'
          DataSet = frxDBLISTAGEM_FECHA_EMPRESA
          DataSetName = 'frxDBDatasetListagemFechaEmpresa'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetListagemFechaEmpresa."PEVI_VALOR_TOTAL"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
    end
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object PageHeader2: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 82.677175120000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'PageHeader1OnBeforePrint'
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 108.826840000000000000
          Top = 7.559059999999999000
          Width = 646.299630000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Listagem Fechamento por Empresa')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 108.826840000000000000
          Top = 35.133890000000000000
          Width = 646.299630000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 108.826840000000000000
          Top = 60.267780000000000000
          Width = 646.299630000000000000
          Height = 18.897650000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Color = clMaroon
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Emiss'#227'o: [Date] [Time] Pag: [Page]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Picture2: TfrxPictureView
          AllowVectorExport = True
          Left = 7.559060000000000000
          Top = 7.559059999999999000
          Width = 98.267780000000000000
          Height = 71.811070000000000000
          Center = True
          Frame.Typ = []
          Picture.Data = {
            0A54504E474F626A65637489504E470D0A1A0A0000000D49484452000000C800
            00002F0806000000A61985A400000006624B474400FF00FF00FFA0BDA7930000
            00097048597300002E2300002E230178A53F760000000774494D4507E80B1012
            2B08760357840000357C4944415478DAEDBD05601447F43FFE76CF7277717777
            77C1DDDDDD3DB8BBB640F14081427128DA0402C1130831128887244012E22E97
            E42E7739DBFDCD5E089EB6FFEF9796FEFBE5B543EE7667676667E6334FE6CD3B
            0CBE22BD96CB801D731FA0A10E489C06B22E3D80C4E480932458281B7E963F23
            3A1858F53CA01172A0E91981B9FF80AFD99CEFF49DFED7847DCDC282101086A7
            27314120E04831BA50EE6E2FC348298900427E0A90B328AF736A38C6692694E8
            0441C3B5B48496763E04867DD5267DA7EFF4BFA23F9D8D45792FA1B6B4029A1A
            052097A295FEED046EF99744FF61809134C4310830F5716310F7CF0DA4E524F6
            A4EB9B3C26862F0B6B566789DA0248C0DDD3C68CF4C82934914099E6D1E5FC33
            B64FA6BAA812E8A84CFCA3A6A17A4802700603D8FAFAA0ACAA0636B636DFBAEF
            BED3FF01FA5380A0B90D931028CAD1671C253A4AF24FF23050E2A2749414729B
            8FAEFE9199FE701E6EEE78563272FDCA267D7DDE97442C0A205D428EB8739FFF
            7E862E1268C9FD86046E1EB7EE661EBA4750F57E9057FAF66F264A15E8B9136C
            06CC6C967DEBBEFB4EFF07E84F01525D5B8565DDBE63545B54644AF08538ED33
            1188FA4E418720B9FA3A1A1682D4D99A8551FDC1CAEDAC64F8FAE50636DEB55F
            2A970248D790A3EE2A0997CE610D757A85265D7767366BC4D2E5521A5DC195DE
            E76DFD88E138CED4D7939AB8B8BE70EDDA85FFAD3BEF3BFDF7E94F01229288E9
            77D7AC9E589992BA84A8AB67530021BF580412B6E838DD4E4762E0AA5DC3C49C
            FDCF360F5EBDCCD0CEB7EE8B052380145E3FEAAEF6FCF2197E4EAE634C857655
            B5902644A2158693F08980F5BE329A9E6E9EC7E8916B7DA74E4FFAD69DF79DFE
            FBF457442CFA856143E756C6C56F27780DCA388E7DE1B196294C203DC1C1820E
            BE1E4A24DDB3D359C9A035CB0CEC7CDA0448FECD031E6ACF82CFD4A7BC708D4C
            91430D4F0E1F978E7D543EAA00E84606AFFDE6CD9E19B06255D4B7EEBCEFF4DF
            A7BF0690A10820B1B13F128D4D2A743AD23830F28BC5103209389AD1C1070184
            E6D9F1AC187110833FE02079617B3C54E26F9CE1A764BBC6A4130820047CC988
            D55A1D491040D7D77DE533170164E5AAE86FDD79DFE9BF4F7F1920E531B13FCA
            EB1B54982C25C0B10F9E2615C295E20B299781B3790B07213DDA9F150D5AB9CC
            C8CEAF6D0E12BAD743E5D9F5338DA9D9AED1EF00827D0012B28577502217412A
            0C067403DD57BE0820FE2BBE03E43BFDFDF49700F21B0248D5D3F81F8906BE0A
            4EA7EC582D9050CC64F2DD345614E784442C1F572609EE082003572C33B26F1B
            20A5BF1F70574EFEFD0C2F3DCBED492A0935F59F02449191CADA427202187A7A
            AFBCE6CC9BD96EF5B2EF00F94E7F3BFD25805C6C0548A34005A7D13E10B1DEEB
            082D931807274B041017C69F030451C9EF07DD5592AE2180642280106D00E4AD
            064255F00E208108204BFF7500297B950DA4540EA40C25F40E225123D8FA7754
            DC2B4E4D038AF512E81E21918185BFCF47CF3695E74265592DF06BEB818B11A0
            A4AA0AA0A507C6D6D65FACABBABC163D930DB2063E08C400326555C0381CF0F2
            F47897A7A6BC18C4FC26549F146590BF5FD4D018CA69389839387E546651721A
            BA8D163F1A1A03B410D2D86CD0B7B084A2B4B49667294E8E7DA017B6FC4F1967
            00E7B0C0D0D2F65D59C5191948E6265A66098E83B18BCB17DF43505888B21120
            436DD4B4B3857F1BFDCF0002AD66A6B600426F01C81F8958D480041F71574DBA
            72A63E2DE30F01F2B61DFF7A8090E47BDD8C7A8FF84B97C07FEC5848894F000F
            7FBF77F76E9E3E0983A64E7FF7FDC64F3F4143D60B9874E61CF595FEF6B2EC68
            CF7E603D7218F49C35033EF43078F6E001BC3C7D11265E3CFD51FEC33DBB816E
            F71E306ACD3AC58594E807E0DEA1E767EDA4CADAE5E802D683FA83BEAF0FB41B
            365C71FDF73D413062F9A28FDE233F26062C3B76FCE85A5BD4DAC6EC8C17E0E0
            E2FCEE9983DDDAC3A2C7719FF555D88E9D107FE4386495E48325CABF173DF76F
            A3BF0720CE08201EED1040562380F8B60D9090A3EE6A8957CEF0D2D2FF130079
            72FE3CAD312BD743505262A864A45368E4ED95E53B62A43425FE1923FBDC657B
            714D8D31A6A65AA4D9DEF3D5A029D3143B9DA9F7C3C1AD5777B8BA6A853E59DF
            E88011727B2621C7247228A01B18677BAD5B531CBF79936CCCDE3DEFFB0175FC
            BD6DBB751A8B5FBBD349999584C068CD32793E5B5F27A3DD4FBB8AE50F9E9016
            BDBB81A849008F8E9FD2E765BE74C1C4620E0D7106C438101793350824924AE3
            8EEDAB7A0706D696D7D58281A616449CBBC8AE8C8E732740AAC33637CF31E93D
            E0958EB8014B0ABB632BACACB466C88186D80B4971474C3105E48A7167E8E896
            98760BC8F0ED37484235AEA4B696FEF4F0115B417191158341175A78B9A5B49B
            36BBEE43902B00B27B0FF74D78A48996811E4BCC61154E3F7AB4FE5B8FE1A7F4
            550182A636385A305A38C85F06C8650490FF0607B9BD6F1FB7E27EC49E9AA4A4
            415A3E9E0F9C274C5CED3F7E6C654A6CAC7ECCFACD9B1B32B3FA69383B85394E
            9FBAAEEBF8B1BC26F44EC5CF925851FB76FB895E664F975556FB49C5623D52D1
            05781DD7C0208B65637546D3D9F576BFCDEB451C3A53D10F17172CB2AF4D78BE
            4058F0A62749C8745B7A9EACA31B1926B3AC6D83C6ADDE10A7E5EB2E4779B10B
            3367F7AE8A8EFB495E5BA747809C44F20C894022A0B3D93C96A949BC8AA7C7CF
            130E1ECAA1FAFDE1F15F1D328F9D38D0545DE9A0ECE57DD87AC5BA201B513D3B
            EAC0C1CD15CF9F8D64A04715F210D6522312A07002C748153BFB109729933676
            9936A5866ADFBDE3270D732F5FDAC47F99D59FC664F2F4DB75D831E9E2854B18
            F6DEFCA900C8BAB5FE59172EFDC8E472E8A485E9B6A577EE857FEB31FC94BE08
            90CAD7C94093D380CEE4829AA5D5670021E1CBEC16272980D0C1DB95F1BFE020
            7FD0DA5680CC9E37D3615CBF68595383C22D05E7EA808E99D5B7EE4BB87F609F
            4AE98DD06315D13163B50202EEBA05CE9FF9F2CC8D528FCD0B8C9E2E5D7E8897
            963A44D7D327D865E1D2B9BEA386D4D4D6D763F7D76DE85011FE606B5361517B
            4D1B3B869E9F0F606C0EF05292A136358D0435950C1D3FDF6D434E9D0CD554D7
            94866EDFCD2EBC11BC44F0327B8DAAA989B2718F5E683527C98AC84764ED9B3C
            39CDC2F2865E87AE4BA71C092AA1007265C28421158F238F4A1BF97A5A7E7EC0
            D2D405497D1DF0D29240D224E273DBF907190C19FAC388C079E288A3473C320F
            FD7CAEA9B8D84ED5D76F97F9E62D3FDA48493CEEC0A1E9D5A9295D4026168354
            E827AFADB56068E9944A94B81972392152B7B18A701E3DE95C977993F9128904
            BB367B6EEFEAF088205959A9AD9C4627D8D60E179CE72D58999B965139EBD77D
            8ABEA200723D30B07BF6A95397581C0E863B38CC5A1A1B7BFD5B8FE1A7F4D974
            AC4C4A048997377050E7B2D177946817868F985B1513FB23890082D15AAC58EF
            E9BDC24EED803B5222961BE32FE920C5BF1F463AC855A4A467B845A67EB80FF2
            C906E1DBF2298745869EEE4B9FF9CB66792C9D1B53DFC2E9C9456865BAF6AD7B
            12D183FD0820376FFE5211F774AC96AFEF03BBD113965624E5151B75F732CA3A
            7CE0A7BAB4B4FE3A5EDEC12E8B9705FA0E1F5C1373E6B46AEAD15FB6F29353E6
            AA393B337D376D037D1F6FA455D0819FFB0A9EEFD80EA5E11104C7CA26C470C0
            E065237FDA5614B2658B66C1E5CBFBC4796F269BF61F00EE0B16014B4FBF26F7
            CECD47D917CF61328E6A396662BA7FF9E58B051440AE8D9B30B8E4F1A3A33897
            ABDF25E81068A3B16DAEAD81842D9BA0E4FA0D5262621A2272709ABAFD4E281F
            01C43DFBE7C36745C525762ABEDEBBCDD6AEDDE1A26D2A4CBB7A5DA5A1A28CA3
            6AA4A55C1D1DB9BF2A2E6E80AA83E36DB6B7FFEAC6B2EA2A35036D91814BFBA6
            6E0BC79109177E537D79EAF4A6BAA4A4795C2323A5661E8FDABFCA35ECDD6FD9
            A063C76F51CC4231B20820A1731677CD3E73FA129343079AA3D39CC5B1D137BE
            F5187E4A9F01A436E939262B7966800B6ADD689266168D4597663C4EED5F10F9
            6C12343573711CFFAC0402BD2CE2E7806338581BD1C0C18646126EEDCF360F5C
            B9DCD0DEAFB6ADCACBAE1D70E7265D3B2BC8CA764DCDC1A19E4F28AC280A1350
            ABD9A4B512B2A553E9BA5A85DE13871E56D765E4216981452A29F34923A778BD
            F6436ABE7567DEDFBF57A5F456D82FB54F13C6B2B4748B995A3ACFE5125288DE
            8ADD5C5FE625ABAB35D5F6F30B765BB234D077E8E09A87BB7759E4FE76F15C7D
            567607A7850BC163F94A60B0B9E845E58A8522F3D42978BE7E3DD0D4345F5B8D
            1C153834687778F895F34AB9A7CECE6B4C4A5D450AC53A1AB6B618DBC2AC4142
            CA42696C6E2418183C36EBDCA9B8EBE0210A11EB2A0248190208C664E9FBAC5E
            035A8E8ED058590E19477E86DAA7CF489A83FD6FDC4E9DE7CC3914D4D40A1021
            0288AA8FCF6EB3756B76D873B584A10B5641594A124CB97759F3F9AE5D272A9F
            440F5573740AD11B30686EC2F133552A06BAE0372D10BACD9F00BF2F59E65D16
            16F6ABB4AEC1CD73E52AAC24211ECA1FDE976879789CB49E3C6963E7E9536B28
            718E1ACB5B7357747D79EEEC253A0730DCCE6EF6E2D8987F3F40F21253584AB1
            2727B30A1317D1853C55C071B94CD8AC2CAC6DD4C04902A7BDDD1C6C25EA2301
            6F01027460333160A8E02076E978463E6855DB3BE9880A820FBA7312AF9D63E4
            A5B948250C90CB2914108A66916FCBFEC8A08CEAC0582C0957479387318040D9
            69520DC352A967FF1546C396467CEBCEA400528200C28B7F3E06A33384323ADE
            404809422A2371062657A713045BCDC7E7778F058B037D9088756DD1229BEA07
            F72F3516157B79ACDF04CE3367A1994257F0451C290A39376E40C2E2858071D8
            A5562347060ED9BF3FF4F735AB80A3C431A97A963451C6E7CF1716171A34D754
            A3F9468869CA2A55341393DF0CFC7D0E8E3E78B882EAB62BE3C60FAE8C8A3E2A
            E1F1F499BA3A24438985C99AC5D0DCC893E2CAAA05869D3AEEE8BC62D9792337
            4F190590AC9F7F3EDB8400A2EEE3B3C77CEDDAED7DBA7717B65AA3326E8769A5
            1C3CF46B4554F450550787EBDABD7BCF1BB1637B45EBFBC70707335F9C3EB3A4
            2EF2C95A3D675755BFEDDBA12229059E6FDF0A7455D52CBD8E1DE78CBB702EFA
            4380BCBA70010184C4306B9BD98BE3FE7F0090F4B45C964AFCF949ECB2F4B974
            71039B0288E270065ADA2970E018819118F9813982727F6F99D0480741EA0946
            4A680C9098385C22BB4F0F32337714B45579CEFDCBB6CCD7513B95AA731C5854
            C140600AB8BD4585A25CF27D4329EE42208CE0440B8BA1D659998A76A9D4A1EB
            66D34173BEB96F562B406A100751B7B78B2535D5F7D764BEAE54B377D0236B2A
            1736E71774D0F4F40C765BB824D067E4909AFB7B765BE65FBC749E9799D5CE61
            DE5CF05AB90A681C1585D70086168ACC93BF42CAA68D806969BD36470019BE6F
            6FF8A579F394856F4A5DE81AEA6EAED3262D43E28BB5302F070A9F3C81E27BF7
            80A4D34B8CFAF65E31F1FC6F57A8D1B93A6EFC908AA8A8A3D28646355C43FD39
            BF995FCA565693AA9B5BD671ACCC62CD03DA3DD4B3346FB0E9DA135A0122A038
            88AFDF6E8B751B76F4EBDA49F86E6E8421800405FD5AFE246AA89A93D375BD3E
            FDE70DDBB14D01907DAEDE603DA8B7EDEB4B578E92C5655DB9268618D7D901A4
            F502A84F4905994C22D40AF00FB29F3271DBB029534455B2560E728EE22080DB
            DACED631340A15D7D629164952850D261D3B42CF152BE15B1EA2FBACE6B4FC06
            8C53F25C8725AA36C3E5521A0208F19173AD0220C4477296C2EEF7F6E8144652
            F9D15467AB94CA5CDB975AAB6BB76940CF4B4B60E38D6536F4E646650A581885
            1150F8242AF69FC82F36915438D7B72A2B248325C4D48DF24CDC3B367EB35E7C
            4BAD2256655CFC385D7FBF30FFB56B665C9F30B57254E253FDC763C71DAA4F4D
            1DAAEDE115ECB2088958082089376E683C3B7870475D5CFC542D6707A6DFC64D
            A0E3ED4BEDBC211DE43524FEB0054A239FC8E90E0E21E623472D1FB96E4DD1E5
            65CBED6A1F3F09AACFCDF5F259B75ACD7EC224061DE92CC53151F06CCD5A1056
            540AF47AF7DC38F9EAD520AA2BAF4E9C38B8ECD1A36332998C66336CE89A82AA
            D2EB18932BF71A365AD67EE450E1E5B9F38831478F2826E17B8094DA29FB05EC
            36DEB47DC7D00E9EEF009216764B2B55C1416286AA39385D37E83560DEE09F36
            2900521897428B58BB665AF5F3A73B11B839A0A2C243C32843CB19D0E58492AC
            BE56836EA89F663771C26CB6A96152B79981703370598FEC53272F30D9348CED
            EBB7D2B9FFC03B74260B892C5290D30852C3DCB4D1A54FFFE67F154022235241
            B7BB3B38B4F5005AD2A9AD2711B4883F6A2875454907A529D4B5B72F1389925E
            561A383ABAB559F923EA59545E08FA4B6D550D8396C357D4D2E789D2549454DF
            E62D44898792294A942D301BA54E289D46F55107A99CBF5917BEA7077BF7200E
            72EB1802C8586D7FBFBBCE3367CC0C9838A934E5C963E3B8556B0E36A6A50DD1
            F6F40E765AB8646EBBD1C36A1A6B6BB15B9B3675AC78F0609BA4AC2240C5CA82
            4129E9388B0DBCD474A8CDCC20304D8D571A1D3B6F1EBA675788968E8EECE1E1
            233A79972E6DE125274D65696A2999F5E8094C3565A84847F91393494C55E5B9
            61A7CE4B275CFC2D961AAE8B0820951111C7083941B79D307ED1C0BD7B7F3BD0
            BD1B69E9DF1E4CFD3CC0B56F37A031351422CF9363C7DCD3820E52562C7B153F
            FF5DE61BB66C1FD8A5DD071CE49656F281A013654FA286A83BBADC30E83B70EE
            D09D9B1500B9B36EA3715E48F061416E6E3F657B87FBE603061EC309190FA3D1
            A0A1A0C0B1EC51F84A5943BD21D3D373AB5BE0ECFD5DC74E12DF5BB2B6FF8BE3
            47CF6044B38A9285E50B25758DEA16B99AC0092E5B68DCB5CBC9BEEB37DC4100
            21BED5987E0690373CC4DE1A4B81266E5058A5A8D5EC436F2B12299024C85ABD
            B1DEB9A7638A3CD4690E066072249551CABC951918D3B96D565E50FC0630B100
            3125195026764CB199D2AA7F2838D217ED591451AEF594D3246576C695B8606C
            FCEDCDBC8F8E1C51AE887CB2AB3A29A99F86ABCB03FB7163D7F98E1C559D1C11
            6E9874E8E7AD82ECECEE6A2EAEF7ADC64F5CDB79E8A03AA94402F76E84306AEE
            DCEFDC909D3D0D6A6ABCA4FC46156AB232D86C21A8AAA56B7B7B84D8F5ED1BE6
            3174783D83D9B20F12BA68B16B5174F46C596D4D577973B31A4120DD90A524A1
            ABA8E6B3AD2C7E510F08081DB56E1DB58661D717ADE8531917B35D269781C5E0
            815BFA6FDA78F34B138E2AF7E9F94B4E19E74FEF6F2A2BB55471F738E13073F6
            C10E5DDE8B5869F7EF6BBE387B7677E5D3F81EEA8E4E0FF53B775FDB6FE5E22A
            EA5ED8D66D3D0B6FDDDA88DAAFA9EEE07C6048C8B5D3893FED96510091D2305D
            746F7D7349F1009A99598CF1E081EB06CF5F547C67FDC680DCE0E020BC59A823
            6F11435AFC5F29A38FAA8AD07CE0C03D83B7EF384BC730F95F1D83AF4DDF2324
            7C458AB974915E9F9BE7DCF0265F4BD9D8A8C2B27BB7D72E5DBA4A53A36395DE
            3C8AB01795146BB1CD2DAA8D3B76CCF6EDD451719238F4DC19183471327EF7D0
            CF464D5999E6753939CA72420E2A2666CD5C13B3823EEB5795A45CB92A6D3F65
            AAA28ED69DF4B02D5BB485C5C536BCA26255A94888AB1A9948B4AD6D2A0D3C5C
            5FBFCAC8108FDDB205640201C49CB8A85F9393632F2564849E9FD7ABCE93C757
            D2BE20B250E52684DD532D8E8B7212D5D570381696C5161D7BE479B5F7793739
            9323A39865D1514E0DB9B95AE87E8DA6837376E7D1C3C4D4BD881327CDEAD252
            2C6548FE56B37578E5337F4E85A4A616AAEAEAC1DDD8080FDBB3DBA2A9B4C48C
            54E68A485DDD8C716BD60A1E9FFC55A324E19913532A63CA41E10246B6CAEE12
            1683D0F2F4CAEB3863560917C3FEDCCFE56FA2EF00F98AF478E76EC8D8B60DCA
            9B1A41D7D61A5C57AC80EE336743CCA963706BDA6CA09424350E1B5CF7EE8371
            73E7BE7B2EFED62D88DE7F001088142224E5AB40C92DEAA616D077F78FE03D6A
            EC478A6AF6CDDB1079E467C8BD771734D077659472A06530BB2E5E0CC3F6EF87
            564BD16E472F28CB4E566CA8064C9A0863CE9EFBA2D24BE58DDA7704EE2C0B04
            8A25E8AA6B42F7CBE7A0579FF7A19832AE5C84DB0B17C39BCA2A3041DFEDC6CC
            8651978F29EE5D193716222E5E5288C44AC696F0AAE40DB877EA0423F6EC40D7
            98706DEC38C8C9CB51388EB9AD5E0853761E845F7BF684A70F1F2A9EF9F0A01C
            D5D66694BCBAF78019E10FFF5D4AFA77FA9F516563253CDD7B04928E9F823DE5
            C5B088A10C3A4E4EA0E3E10C6E1347035F4C82542400255575D03331034BBB8F
            BD74C54804CA8A7C022961B74022958045BB0E60E7E7076696965F9C20F59515
            9013FF0C32A2A241D05007B6DEFEE0D5A70F689B19BFCB5F1F170F853502E00B
            A540D070E0186A81793B2FD06E63C225C6C641535D0DC8C442A029B1415BCF0A
            9C7DDE6B77494F13A0B9B414242221E0DA5A807406F00BF057DC8BBE1E0A48E7
            0019AE44E3E7BD36913609B4D5ACAD6AB49C9D8A5C5D5D89A7E1E188A33582B8
            51007588AB8C5EB20852A3A3A0A1BA1A28EBA89820804129F46F812D26A5C0D2
            D103B38E5DC0F8DF06903AF2AD190925CAA38EFACC789BDA6A2AF9C1DFD6300E
            DC3F79311E256BBEFDCC7CFBCC1F11F9417BE81FE4A7BEABFC8D9D48D68920E5
            6118A4A2D5AC01890D9A5696E03DB01F3876EAF26E3256365442FCBE237A8511
            51D6AA1A6A6CB140246EAA6F2074DC9D6B5CC60FCB71EFD1EF23B93F0B4D98DC
            274F213F23119435B5C1B15B57B04749C3D0E84FDB93F63C05F8196920AEAD06
            AE9A3AB88D1A096C75F577F7E38E9D0231E26218D259585C5508983AE1DDBDA4
            E0BB505F5208B85C0CC6B67660DDB337602C0C62826F40735109EA581A703439
            80F3D9D02CAB0721D211E95C2530353702CBDE83203DF83634951681A8B10964
            181306AC5FF4AEECEACA1A88FA69B7495962C22689446C69DABBD7719FA953AE
            999B5BC879459590FFEC1954E7E721208901971140D0716069AA8186991568DA
            58829185558B2E74EE2A345595034B9503CAA88D1E5D3A29FAB90EB53B27260E
            5EA3545B5A060656D6E0D2BB3FEAB70E8A7DA3BF833E9B552F92E241293614D8
            998F80C4A408D1A862211FC45C0E601C7578BF7DF7B9F9956CE401A3AA141A31
            16C83A8D06D521D3C1D4E2CBF6A569A82396869D006E5430B0EA4A40AAA60118
            4EFBF306B3B82DF5A35596723D916B1802E1D11BACFA4EFC5B3A881AB0F16870
            7E437FC31B1AB1ECC731E039A41FD9015DBBB460058C39B84B3178857C1E446D
            DBDEFD75F08D199850A84C22C552262708F3AE9D9E740C9CF58B63C76EE2D6F2
            6EEEDC0983D7AC517CFEE5C60DCCC4CB1BFA9B18936BD47460DCB5F3E0DABBEF
            1FB629BB820FF67ACA1FF7CB5BA036570B80A5FDDE30B267D470587E35F8DDFD
            4FDDD657F6EC05BB11F0F9E8BAF227E5B5E655F8BB114D20C2B994EBD117EBA5
            F2D63734D1EEAE5F3DBE24F2C92A1693755FAF73A703A3F7ED2DA2F2D4D75682
            9AA66E9BEF341FCDAF4957AE80EF80811F5DAF86160BA9B8AC1E6E6DDF04237E
            0E8214546D42D87DE835008D3BD24F8E0E1D057342AEFC2DA2D86725663D8F07
            E5C61A0E4350A12617F369940322E03826236548469020D8CB5B7BE6ED0C7A37
            950067B2690C168726C199F266AE168F6165D7646E6EFF45056B3EEAD0B9D1D7
            E92ACDCDEAB4C61A25B958402A7C565A9BF425F315B581249590D4011C8CC1C4
            A8BF84922A2A41976FDB6D8414FE06BAB27A03183ADA73EA33D29C4AD3D34D84
            8D8D34156303B1A1BB678E51C7DEB9D237E9529F29D3E08DA001C2D76D50A9CF
            CAB6D754530D904B651C89549E8E73D9493D96CCAFB26BD759F126777FD80EEA
            3DBAD1CBEEDE3515BECAB3AF2DC85556525595EB383856E9383967779A35A346
            505001CAE6FA6DB62925268E5D1A11EEDA545CACA3A2A797D379C992D75C6DAD
            773E4E77D66F36135655380193295273724E143537F3072F6D59E91F1D3BC3AE
            C9CA7003A1405BDBC6EEB5FF8A25391C34C9EE1D3B6EC2CFCC76C6980C3EC758
            3BB1B11A13D3C575EE92A67A6396A67ABE898773A6C7F07164F42FA78C1A5E65
            B909780D02BAA66ED2D8FDDB9B5AEBCDB8775FBD2C25656B733DCF9DA3A2B1A9
            E7FAD58FA9D942894DF5E595901A7CC3AC3C2DD5119736D330991C23D07AC850
            E61274752D1EDD50FF65BF79810AAF8B3B3BF61AD6BFC975E1686B4AF503FC93
            FD070DAC9F86CA98177A935D14FDC4BEF6558EB9A0A686AE616028D1737029D4
            F4F17A15BE658D687D4AC6571FFFCF370A93E399AACF43072A17A78FC3A48D9A
            0A545220A12BB6CF096A97F7537AB7AF8EA62C8DC46922603449CCDD4269DDC6
            5C30B2F66CFA52C5BD50871EBE7DCA42F975DC0256D51B176A03F21D36BE1013
            A2E512E25204E555416D2862D4CE222955D1CD933875FBD57C6860E257EF1D44
            37B6EE6455C53D19257CFD7ABE9CCFB7203092863369129A9A76BAA19FFFA176
            7366DE33F6F593E5F3EBC148C8C64256CD1F509398F08354D0A8A1666B7FCE6B
            F28C9F3836067C1BDFF62041EFFCEAF61D56CAE5CBFD2B9393271375751E68D1
            51A6E1B81C53E25473CCCC1E1A75ED7478E0D66DAFFF68354C8A08374A3970E0
            C7BACCACEE6A969641A3CF9D0B5237349452933425E4A672F2B1A32BF8AF5F4D
            4500A937E8D96BFDE89F0FDE6C2DEFDADA752685F7EFEF212B2B3BB2CD2C6E9A
            F51FB8D97ACEAC8AB4ED9B8754843FFE81E4B05EB19C6C0245A46635FE3A7D27
            54968F6298989CD01D3E64C7883981B22B0B96F6AF7E1ABD5BC0ABABD0F60B98
            3FEBD26F5954B9F26A095C5A3BA753FDF3A443D0D46CCA32323967D4B3E7D6BE
            6B57D62A384845051EB96BD7DCDC1BA1CBA1B999453D436D372309852468741E
            CBCCF48E798F3E4706AC5F5DF8EBF889C3AA12E2B7AA1B19D53A8E1933DFA457
            E7F4C6C814ADCC5B21E36A5EA48E9636F26D8020E8343A4DCA50517FC3B5B7FB
            CDBC57D78B9A2E6E3CCFAEDDBEEAF87F360A292F1295D41F9D0D54C94F594217
            D7B2491A9A8E023153D62850464B3CFE2583DB078E2748D1429C844D23E52E5D
            4FCB87AE5EA167E3D9E699F4E2D05FDCD9CFAF9D61BC4976134B69407CE056F2
            91BFD787AD6430A42C4D553E8222412084C8B48C8A651E8356180E5DF0D5CF12
            5013EEE8C4294E8D514F8E3125E276C6DDBB635C433D287E1A07D5CF93E4AA4E
            2E37F5BA759B3566CFEE9AD2E222C80ABBCB290E0ED955131D3313974B192C4B
            8B24F311C3660FF8717B32354910B6B190652B7CCBEEDCDE272C2EF6D7F4F4C4
            B5DC5C000D385422855A585529D0F6F63EED3E71EA8FDE53C657B60592A447E1
            C6896BD71DAC4E4DEBC7B5B5DD39F9F6EDED9A262612AABDC1ABD67914845C3B
            2C2F2C0AA0A1BE52F6F43CEEBF66C506B77E0378547997E7CEB628B87DF71851
            5ADE93A9A155A1DDA1EB864ED72F9E4A9C397D58D1CDB0C3322E2783EEE93611
            D7D2AF22E262828882C269B885E501CE8C591BE72E0C945D183F69487564C431
            4103AFD6A04FDF49338343140BD38B27314A8FD7AF59C14F4A5E4D1735731826
            C6593A5DBACC187FF6CCD3168094E38F366C5CFBF2FCF9F56C6D1D9661A7CE40
            535501695515544447538B47B541F79E6B265EFEEDDCD1BEFD46D74445EF5337
            31A972993A7DA2D9D8211951F3578CA97B9EB00D6452335DFF004C15E92B0D45
            855011174BD9860B35DBF96FF55EBCE4825BA7CE92AF296A7D565266711EAEF2
            ECA1BD526DA93B4E0818C062907931D99D8BA2E247C9450265C591B4779B842D
            8792094AECC25BAE9BE9D2C1D69A4ED03C3A9F920DDFBA52C7DA99D716404A83
            7F76E7245E39D39499E696FE86F2E6452A3815E91DC73F6A9AC2219212AFE472
            92A16F58EC337EC8496535461EB557082A6A7C30777BAA1B30B0F2EF00C8E9F1
            137A9786861ED3303236F3DDB419F4DBFB4171E2F3CA8C9F8F16C8984AAF6826
            C62BE69EFCB52A23EC269427253AA69F39FB2BBD5110406773B0A666518376C7
            F65BBAFEF4D3CF96B6F6D25B274E328B2E5F59CA7F1AB75EC3D9891B80C42D4D
            1704104933E4078740FAAE5D5498D557BA7DFA2C9C74EAE483B6063A31E28171
            F2BA0D07AB2880D8D9ED9C1C16A600C8B3A8585AFA9E3D53EB9EC6EE6470385A
            845048D2B9DC34CB1123160CD8BD2B862AEFEAB4696625E111C7E555D5BD10C3
            277053D3C766FD062C20053C87A2D09B87E5CACA194C4FEFC9A0A35A258F7D1A
            24CF6F010877E6DC8DB3E7CF965D9E3469704544C4B1065E7DAD41DF3E936787
            842456BD7E0109C1A10E39172E1D264BCBBB70D4D53101AF56A0E1E3B3D361EA
            B4DDD9163E92E1161C3C72D3A6352F2F5C5C6FD0A183527BF4AE1C6363109614
            43F4CAD550151525D2EDD071D7D487F776FED2A3C7E0FAA70941EAA6A6354ED3
            678E2F2E29ACADBC7B6F9FACA46CB8E5D8D1B8C7A285A0A4A307CDB5B5908E74
            92DCF31748CCD030D464F0E045A376EF2AFA5B01B20D6961EB852434517A19FA
            CE415CF0F2889173AAA263B6910D0255501C987A6BB7265B26BA5CE172835387
            D5C0D582017E1E4A2478B43FD33C78F5F23603C7212ABD1AE4AE927CED4C6D7A
            BA5B641A0635B58442CFA06134F8E8E41446C51C90008114738689E9CB80C52B
            67BB2E9E134369BD945A2F41F8D1FD1B14340A20E767CCB4AB8E8C3C46949577
            543233C3B5DCDD404957274D2A969DD4B073885532314CEB3472B8BCF05516ED
            D19A75336A221EEFD0F3F5D560DB5843EEA5CB04534F2FCC69CAB479BD572D2F
            4DB916AC1FBD654B90E84DDE0897450B70B7A52B81CEE22876C704856F206AE1
            02C49912F9FADDBBFF30E67AC87E250CFBA25E951C156994B46ACDC18A9494FE
            1440A62080C8708624F5C645BDAC5FCFFC2C2E2C1EE2386326BD26EB25D4C43C
            E1EB7568BFA3D7A143FBF42DADC45728803C0C3F4EF21A7BB1D00ADE2C6C6EE2
            3A3804E9F979BE29B878711BA1ACF2820208A9A35245C4C607C9DE024465C6DC
            8DB31650009938B83CE2F1B18686FA3AE301FDA7CCBC72F519E5567F6EDCD829
            950FC27FD2B4B5D731EEDE15B24E9F22D1B8445A4F98326BF89655B93C9E4001
            909CDFAEACD7717654B29D360D181A5AD08C00927CFC38882A2B78061DBAAC9D
            7233F80402C8705EFCB320C4416ADCE6068E4B3876862629787D82A9AEEAD9E1
            E04130EDD31364840C8D3D1DCA23222006F59B1423732D478F9E3D64D7EE477F
            2B400AD0A4E0BC48049AA801DD9481864F6F455CACEAA7092D07A6BE6469C2DE
            7B175271B1A8035364CB89C2E54676BE6D9E0729BE76C85D35998A6AF2A225EC
            CFDBB8585F26CA3E80B88BBEDE2B9FD981331D07044423451821840E24471D74
            6D1CE16BD3DA855361E89859ACBC0B172636BD7CB9495050602CAAAE02B4324B
            700DAD521D1FFF8B8E2386EEF39F36A52EE2E811C3CCE3C70F880B4B86B9AF58
            49D3F57083C8C58B41545559643264D892F1A74E84C45FBE6697B075D3296979
            7980F7E62D98EDC4290ACB1DF5CACD355510B3643154444589F5BA743AD0E746
            E816047A91021048FC4ABE750BEAF30BC1CACE018C02DC8D53376D39589596FE
            8E8368181B4B4E4F18D7BE3A3CFCB4B2B69E355AA1B1CA171990B16327C13636
            BA633376ECE29E6BD7E65D9C31DDACF4DE83637489BC8745EF5E15058F1E2BCB
            E5D272E33E3DD22BC223BA4B984AC92C2F9F1680C42080BC15B194DF72904B08
            20958F2211401A7946FDFB4E9971F97242C6CD10EDC82DDB778A5EBF9EE41C38
            8F61D6A72FC46F580795192F6A54FDDB2F997FEFF6C5BAB25278BC65CB9AFCCB
            D7D66304B0C4343A469D10C5D1C2872B2935B0CC2DAE9BF6EBFFD3D01F36BD44
            00198300720001A4DA73E1E2F16921C1DAF50909C7D87ABAD69D8EFE02FAFE3E
            68C124147DC74B4E8127B3668058242C351F3278CED08387C2FE56807C4AAD71
            B1AA3F3D93FE693E05405A823678FFD533E9C147DDD5923E3D93FEE5B8BC94F7
            10C5D1687A3AAF7C67FF3371B1FA06D8C108EB8EDAE6EDFDC7AA191BAC920945
            468DB939509E9000E5919180C4987C87A953E6F7FDF1C73B57A64CEB5D76FFFE
            411035DBEA75EC082C5D1D280A7F0492CA32B1B29BFB71FF152B3789C4126EE2
            966DBFC8CA8BFBB92E5B8139CF9B0FC0622AA4531192A79F2C5A8438C833A161
            F76E3B878484EC52C630F15B80D093C36EAB35E417AA228034EA7BDA71D27FD8
            71B02A3DA3AF8283DCB9B3BD28EE39FEFC97C36BEBE29F2E65EB1A72F5918C2F
            A9AF86B2F0874057552BD6681FB070F2B5DF6FFC3667B679E9EDBBC771BE20C0
            75D6CCA0C29858435EE68B11AAA626B8B8B24A49AAA2128138C814D056AD9221
            118B020803014475D6BC8DD30367B588588F1007E13554EA76EF3A79EECDD0D4
            5BCB97772CB81E7AA8B9A2D24DBF5300281B9B40454C1CF0F30B245C17E7F3AE
            B3E6ACF61C39ACF6FEAA956B732F5FDDA0A4AECE53B6B47C2E2829351797143B
            A9585ABF31EA3770C9C0DD3FDEA686FC688F5E63EAE3E32980D4B8072E1C177D
            E21725796EDEAF4A5A9AAE1D0E1E0233A4885300A19CF1AAA2A2217A41204808
            5981E5C8117386EEDD77FF1F0748DB71B13ECC47C96498E2C8EDFFF64CFA87EF
            D71A59119723510EDDA0EBE9220E32F71F01C8DDAB97E8C517AE4D6EC87CB1DE
            BC6737339FA52B30A4604259D27378BA7C19D4E7E6F01D66CE5C6E3372C485E8
            356BD7F1935396A05591010C864CAED8D524315C2A66D28DF4130DFAF599DF6E
            FADCB47BF3E76D6A484B5DA6D3BE0BB3FD8EEDA082443140AB68C19DDBF074DD
            5A209B4485FABDFB2E19FFDBD91BAD410E729EC6E93FD9B92BB03C2DA39DA99F
            FF0DF3A1FDEF67EDDEBBB72EFB654F8685C5B62549893B630E9F704839127454
            5E52D20E586CA99CB26D5056018998462226ABECE971CC75E3BA8D350F1E6AE5
            5F0B3E21AFE579398D9FB4A80123722BEEDD3B222BAB70A1A3159934D2BF8F7B
            784DD5F3F2A8AABA7163AF2823638EB2B1F56FAE0B16AEE1FAD8D4BFDC75705C
            6574F43E898C4857B2779ADC3FF84279D4F4194B1A129EAF2544125C4603296A
            B4124EADEF12319DA6A3F3CA62D8C8F9830FEE8BBC3E6BD6DAD7172F6D523537
            7BE1B164D1D2FCD838EDF2BBF7B6CA0522133537CF13DA7D7B6E1DB66E0DEF48
            BF01136BA29FECD53036A9729F3167FCABC4783EFFE9D3C3E2DA9ADE0E33E762
            1E682161A8AA815CD0082F8E1E8617470E91A0AA1E61327060E0E8C3875F7F7B
            80B419D50457046DF89A514D5A83C6515385DA26A1823678FF430029CD7F83DD
            5FBB7E60E9DDBB414C9C6E6E3E7A34E8BB3A43557A1A6A7B285AB5E4B9F69326
            4C9733F0BAA26B21BF3497577A69797A5E65696A251072991C6498566D5AF244
            99906FA8E9E1BDB9DF9E3D47628FFEDCBDE4FEC343727EA3A571F7EE60D8A533
            88EA78907F2B14EAB2B3656A36B6D73D66CE59D961FE9C82D6812ECBCE50BB36
            75CED6A64C34598D0C5FA8DBD82456A5A67697340A34E546260B475F397FE9DE
            B2D5A304CFE2F73359CC260D17F733340EA74A2612CB24753C77416ED66486BA
            5A9E395A61A58D8D654537C34E104D4D1DECC64D58613176EC85F84D9B17F053
            529613824675CCCCEC01DDD373CAA4C3872BEE2C5DBEA430ECE61606C6ACD7F4
            727FC0D056ADAD4F4E0B109795FBABD8395CB71A366A3EC864AAAF2E5F3CDC54
            F4A60BD7D6E6024353FB219DC1E0A01153E665664C817A9EADAA87C78E1EBB76
            EE4B3F7166E9EBDFCE6F56B6B0C8705BB470AA1827B3B24E9F5D28CCCCDE88D1
            1975EADE7EEB469E3D79EDD294A9A3AB63A2F7A9199B54BB4D9B31C1B473C7CC
            3BAB56CF16A5A76E6470B8DA164386819A9D3DF072B2A1E8462834F31BAAB98E
            4E5BFDD66EF8D577405FF1BF1620FFB3B8587F12F687FC2086CA3F1CF68752D2
            2FAF58AF5E1BF568BEB0287FBA5C2AD5C329224839CE6297719D9DCEF92C5B76
            30E9F4C93EFC84841D748E8AC0B857EF395683073E153436425D5E2EA738ECD6
            367E46E674351BFBFB76A3472DE19A190B334F9D1ACF4B4D194F08040EE86595
            A8572431B216E957F1869D3AEDEFB771739CBABEFEBBD76EAC2A85DF57ACEB56
            1F13BB495E57EB8153E1ADE84C11535FFFB67680FF16D58E1D1BDE9C3DB3AD29
            3B7BAC92A95958FB798B568AD4D52A584C06E4FD7ED5B3E2C9A38384546AADEC
            E3BB916B6CF4A0ECDEBD20E00BFCEC868E5A33F0C0EED397162CB2AD79FC6887
            B4BAAA07C3D8388AE9EC3C73F6D9B3E50F7EDAE998131ABAAE29F74D37422E55
            C55B36A4E47475B51C83F60107869F3C117C7DE9B2EE158F9F1C900A458469AF
            5E2B3A6DDA74EBD5B34482D92461BD38776A6D7D7AF27CB69969ACF99831CB88
            FC8201B9BFFFBE816B629CE13C6346A0BCA824A352D4645772FFC1167179452F
            B6B56D8CEB92C5CBF22E5D72AB7E96B05BD5C4B8CE6EFCD8E93D172E4E8D0ADA
            6FF1FAC6CD79BC972F07834462485267934982C0994A954A5656D7F403DA050D
            DFB5A3F46BEFA6FFAB01F29E7BB49C0E51FCFC81BE2EE220FF5C5CAC4B2B3702
            9D6CD611559476ADCF2F309735F2E96C0D4D899685558EB1A747ACCBF4A90D11
            3FEDF7AB4B4FF6621BEAD7E878FBDEEE3E75B222005A467A069EF3FB35EFDAB4
            B4007533F3065D1FDFDB5C1DED6A1681B15FDEBAE9DE9897EBCDAFAA5461B058
            04535FAF50DDD1F6D9C81DBBF39BF88D04F533731F52E49933ACA2FB0FBD04A5
            4501123E9FA56E64C6432BF1A3DB870EBCF2DFB04D995652D00BE7D599615A5A
            896336FCF0946DAE2FA300FEFBCA151C4979790FB148644533314BD4B6B5C9AC
            888BEB4A0885FA96019D22BA2D5FF4B2E4591A3DE1C42FBEC29A4A6F86B65605
            DBCCECCE90F51B04E29237B4FB478E5B9665BC682F282F35C42404C6D2D4146A
            D9D9A71A77EBF4CCA953D7A6C85F0E7BD4BFC8ECA8C455A9D7B477BCD37BCD4A
            455086463E1FC2366C74682A2CE84157566EC42D2C1EE8A86B18954747B5E76A
            6A54D8F4EBF7D06BF888BAC85F4F63B9D191AE189FD70153D5901BF4ECF3A829
            3B13AF7E91D195ABAF2FB6E8D6ED4E8751A31487B2620F1FD67993F0DC1FE96B
            76421E8FC95053956A5B58E7E9FBF8C4A6DFBD57B9F0CECDAF3EFEFF2380901F
            C4E66D3DE0D2425F23B2E25B1DE46D70130516C916C3B2C26D41574761C56AFF
            0F068EA38286C6A335FE564A323D2F32069C070F851E9626B2639DBB91268BE6
            818D83178DE3604119A7493DC4E7F0B708B7D3D1819755555821004D54570F0D
            2FB2E4FE9DDB93B1274E43FB1953E19594A43FFAE528A6636E0CC3070C946FB6
            3225C69C3A0B0E5D3EDF0DBEBB6F1FF459B204C2939F335EA724C3A0E9B34913
            0C93259C3B0699851270ECDB8966E6E58AA9A2FA59055524DD42AF75FC140353
            4FA5B262524B4595C055D47021EA5011CA6B8AB2BCBC1B01F67DBB6312D4CE46
            693309E545721D333BA84A8E8783BEFE30474AD2422F9CC265B542701F359EEC
            64A021BBBB7F2F98FAFA015D5903E7D85AE3266C165591FC9D4F587925B0F475
            A1010D59755525BC897C22B71C358A7232A531519D866FF3DEDBBB1F7A2F5D0C
            A87DB482FC425C545442D8750E201A00A7295A5ED328B7D4562549990C6E2E5C
            00838F1CC59EE714D213EE8629CEAC0FF670951DEAD1875C107EEF9FF1C5FA94
            DAE4201F1641B63A82804207F1A5A2BBFF7FE2200820691F9B793FDA26FC0020
            B4B700E9F00F02A406D55F10190E19771F00AFA008F46CEDA1FD901160E6E50C
            29CF9F8130BF1C847555C0D052074D2B6B70F3F26CED3B48BA770FCAF3F381CD
            550625350DE830A4C5192F273605B2A323A0202D1994D5D5C0AA4307306B1700
            E616966D8D03A4068742E6B358A82B2F035BFF2E60D7B91758389BC1892DBB41
            4B85091CAE12C8396C9030593004E94B14BDCECA8486BC3C68ACAC048CCB052D
            0343A879930752A90CD48DCCC1AF7F2F459F3FBB120CCD026A9A62C0E42881FF
            A8718AE773B3B3E145542414243C05B2490ABAE8DD7DFAF4059B763EF0262D15
            4A3232A1B9A11E54F57481ADAB0DEE9D5BC07D3E3C1C342B2A80D1DC0C727133
            089178AC87F486C6FC37C0642B81A5AB3B587AB82BF2DEBA700E58D266100B65
            A0626E0574311FEA2AAA80A5AC02DAA83F3C3BB453B4B1514E42717402643FBC
            0B25B9AF41CDCC0C7C7BF501C7AE9D00FBA7BC793F253965E61D32685E751C02
            487DA3B2C26EFF6920E3D61F804253D8C90A75AE27D2D13C3A2080ACF8E3E0D5
            2147143FC156979AECF698DA07A9235B00F2762792FAF14F850E427996622D93
            0437D07FED3F8702C8F26F1EC5E43BFDF7E9CF7FC453D8407FB47CF5A4BAE4D4
            C5325E039B323D629F14F04EE042A297A301A1E16A2CD402679FB3CD83572E33
            FC038014861C7257797EE56C73CE2B87D852EDCA8A7A9A0887D6B3282D9C4951
            7E4BCC1F852F13A6AF9BEF3D6ECC3AFF99B39F7FEBCEFB4EFF7DFA5380E49615
            6085B71F1935151499CA05028506DD96A8C754E1B2EC190533D48A63478385D3
            39E9F0F5CBF56DBDDBDE49BF7AD05D29F1EA39BAA05EBFC2ACFBDEAC6A95289A
            AC196F0D3FFAE9AF9050665E991AB7D9AE9D6F8E6BEFFEDF3CCCCF77FAEFD35F
            FA9DF44E68C652713DA9537C9406429DEAC3E1FD893EE2EDBD189264F38F2EFA
            8191F1703198399E170F5FBBD4C0C6EB0F77D2D9CF7EBF40457094FBF69E3971
            E28EFB149AC46D348CD241283FE965DDDAC3D847B1DFBAEFBED3FF01FA538064
            BE7C05F25A3E90A266A02C09AD6173BFF43BB7EADE560CC68373231905995330
            3DD370719771478C2D5DDB8CAC58107ECD92F1327623BDA99E21B373FFA9DC74
            503ABDAAB04D6B849C24A09994828E893ED838B71D6FEB3B7DA7AF455FD52EF6
            06711B76F2235510090CE52C2E4F66EC50656E60D466C896A257A94CBCBECA10
            93C970B98A76A9A9ABAFF85B77C877FA4E1FD25705483E0208EB691860D4EF76
            28A980D4D203CC8D4CDBCC5FF8E219D06A4B01974A41AEAE0326DE5DBF757F7C
            A7EFF411FD3FA2EB14B6EB9E44980000002574455874646174653A6372656174
            6500323032342D31312D31365431383A34333A30382B30303A3030998258B600
            00002574455874646174653A6D6F6469667900323032342D31312D3136543138
            3A34333A30382B30303A3030E8DFE00A0000002874455874646174653A74696D
            657374616D7000323032342D31312D31365431383A34333A30382B30303A3030
            BFCAC1D50000000049454E44AE426082}
          HightQuality = False
          Transparent = True
          TransparentColor = clWhite
        end
      end
      object GroupHeader4: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Top = 207.874150000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'GroupHeader4OnBeforePrint'
        Condition = 'frxDBDatasetListagemFechaEmpresa."PEV_NOME_EMPRESA"'
      end
      object GroupFooter2: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 253.228510000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'GroupFooter2OnBeforePrint'
        object mmoLinha2: TfrxMemoView
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 21.921259842519700000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haRight
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 102.267780000000000000
          Top = 1.779529999999994000
          Width = 483.779840000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetListagemFechaEmpresa."PEV_NOME_EMPRESA"]')
          ParentFont = False
        end
        object mmoTotal: TfrxMemoView
          AllowVectorExport = True
          Left = 619.866661650000000000
          Top = 1.779529999999994000
          Width = 134.173228350000000000
          Height = 18.897637800000000000
          DataSet = DMCliente.frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetListagemFechaEmpresa."PEVI_VALOR_TOTAL">,Maste' +
              'rData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 2.779530000000000000
          Top = 1.779529999999994000
          Width = 94.488250000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetListagemFechaEmpresa."PEV_ID_EMPRESA"]')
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
        Top = 230.551330000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxDBLISTAGEM_FECHA_EMPRESA
        DataSetName = 'frxDBDatasetListagemFechaEmpresa'
        RowCount = 0
      end
      object Header1: TfrxHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 162.519790000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'Header1OnBeforePrint'
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 21.921259842519700000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 102.425196850394000000
          Top = 3.779529999999994000
          Width = 453.543600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Nome Empresa')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 619.866661650000000000
          Top = 3.779529999999994000
          Width = 134.173228350000000000
          Height = 15.118120000000000000
          DataSet = DMCliente.frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Total')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 2.779530000000000000
          Top = 3.779529999999994000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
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
        Top = 298.582870000000000000
        Width = 755.906000000000000000
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 619.842920000000000000
          Top = 1.889763780000010000
          Width = 134.173228350000000000
          Height = 18.897637800000000000
          DataSet = DMCliente.frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetListagemFechaEmpresa."PEVI_VALOR_TOTAL">,Maste' +
              'rData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 486.000310000000000000
          Top = 1.889763780000010000
          Width = 134.173228350000000000
          Height = 18.897637800000000000
          DataSet = DMCliente.frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Total: ')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
  object fdqryREL_FECHAMENTO_EMPRESA: TFDQuery
    OnCalcFields = fdqryTB_PEDIDO_VENDACalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'WITH RESULTADO AS ('
      '    SELECT  '
      '        C.CLI_ID AS CLI_ID_CLIENTE,'
      '        C.CLI_RSOCIAL_NOME AS CLI_NOME_CLIENTE,'
      '        E.CLI_RSOCIAL_NOME AS CLI_NOME_EMPRESA,'
      '        C.CLI_STATUS AS CLI_STATUS,'
      '        C.CLI_DT_CADASTRO AS CLI_DT_CADASTRO,'
      
        '        COALESCE(CASE WHEN C.CLI_DT_CADASTRO BETWEEN :DATAC1 AND' +
        ' :DATAC2 THEN E.CLI_PORCENTAGEM_MENSALIDADE'
      
        '                                                                ' +
        'ELSE 0'
      '                 END, 0)'
      '        AS CLI_ADESAO,'
      '        COALESCE('
      '                 CASE'
      '                     WHEN C.CLI_FIM_CONTRATO = '#39'S'#39' THEN 0'
      '                     ELSE E.CLI_VALOR_MENSALIDADE'
      '                 END, 0'
      '         ) AS CLI_VALOR_MENSALIDADE,'
      '        (SELECT COALESCE(SUM(R.REC_VALOR), 0)'
      '         FROM TB_RECEBIMENTO R'
      
        '         LEFT OUTER JOIN TB_GUIAS G ON (G.PEV_EMPRESA = R.REC_EM' +
        'PRESA AND G.PEV_ID = R.REC_ID_ORIGEM)'
      
        '         LEFT OUTER JOIN TB_FORMA_PAGTO F ON (G.PEV_EMPRESA = F.' +
        'FPG_EMPRESA AND G.PEV_FORMA_PAGAMENTO = F.FPG_ID)'
      '         WHERE'
      '             R.REC_EMPRESA = :PEV_EMPRESA'
      '             AND R.REC_DT_VENCIMENTO BETWEEN :DATA1 AND :DATA2'
      '             AND R.REC_ORIGEM = '#39'GUIA'#39
      '             AND R.REC_CLIENTE = C.CLI_ID'
      '             AND R.REC_STATUS <> '#39'CN'#39
      '             AND G.PEV_TIPO_GUIA = 1'
      '             AND G.PEV_STATUS <> '#39'C'#39
      '             AND F.FPG_ESPECIE_MOEDA = '#39'BL'#39
      '        ) CLI_CONSULTA,'
      '        (SELECT COALESCE(SUM(R.REC_VALOR), 0)'
      '         FROM TB_RECEBIMENTO R'
      
        '         LEFT OUTER JOIN TB_GUIAS G ON (G.PEV_EMPRESA = R.REC_EM' +
        'PRESA AND G.PEV_ID = R.REC_ID_ORIGEM)'
      
        '         LEFT OUTER JOIN TB_FORMA_PAGTO F ON (G.PEV_EMPRESA = F.' +
        'FPG_EMPRESA AND G.PEV_FORMA_PAGAMENTO = F.FPG_ID)'
      '         WHERE'
      '             R.REC_EMPRESA = :PEV_EMPRESA'
      '             AND R.REC_DT_VENCIMENTO BETWEEN :DATA1 AND :DATA2'
      '             AND R.REC_ORIGEM = '#39'GUIA'#39
      '             AND R.REC_CLIENTE = C.CLI_ID'
      '             AND R.REC_STATUS <> '#39'CN'#39
      '             AND (G.PEV_TIPO_GUIA = 2 OR G.PEV_TIPO_GUIA = 3)'
      '             AND G.PEV_STATUS <> '#39'C'#39
      '             AND F.FPG_ESPECIE_MOEDA = '#39'BL'#39
      '        ) CLI_EXAME,'
      '        (SELECT COALESCE(SUM(R.REC_VALOR), 0)'
      '         FROM TB_RECEBIMENTO R'
      '         WHERE'
      '             R.REC_EMPRESA = :PEV_EMPRESA'
      '             AND R.REC_DT_VENCIMENTO BETWEEN :DATA1 AND :DATA2'
      '             AND R.REC_ORIGEM = '#39'IMPORTACAO'#39
      '             AND R.REC_CLIENTE = C.CLI_ID'
      '             AND R.REC_STATUS <> '#39'CN'#39
      '        ) CLI_IMPORTADO,'
      '        (SELECT LIST(PEV_ID, '#39', '#39')'
      '         FROM (SELECT G.PEV_ID'
      '               FROM TB_RECEBIMENTO R'
      
        '               LEFT OUTER JOIN TB_GUIAS G ON (G.PEV_EMPRESA = R.' +
        'REC_EMPRESA AND G.PEV_ID = R.REC_ID_ORIGEM)'
      
        '               LEFT OUTER JOIN TB_FORMA_PAGTO F ON (G.PEV_EMPRES' +
        'A = F.FPG_EMPRESA AND G.PEV_FORMA_PAGAMENTO = F.FPG_ID)'
      '               WHERE'
      '                   R.REC_EMPRESA = :PEV_EMPRESA'
      
        '                   AND R.REC_DT_VENCIMENTO BETWEEN :DATA1 AND :D' +
        'ATA2'
      '                   AND R.REC_ORIGEM = '#39'GUIA'#39
      '                   AND R.REC_CLIENTE = C.CLI_ID'
      '                   AND R.REC_STATUS <> '#39'CN'#39
      '                   AND F.FPG_ESPECIE_MOEDA = '#39'BL'#39
      '                   AND G.PEV_STATUS <> '#39'C'#39
      '               ORDER BY 1)'
      '        ) AS PEV_LISTA_GUIAS'
      '    FROM'
      '        TB_CLIENTE E'
      '    LEFT OUTER JOIN '
      '        TB_CLIENTE C '
      '        ON E.CLI_EMPRESA = C.CLI_EMPRESA '
      '        AND E.CLI_ID = C.CLI_GRUPO'
      '    WHERE'
      '        E.CLI_EMPRESA = :PEV_EMPRESA'
      '        AND E.CLI_TIPO_PESSOA = '#39'J'#39
      '        AND E.CLI_RSOCIAL_NOME <> '#39#39
      '        AND C.CLI_GRUPO <> 23888'
      '        AND E.CLI_ID = :PEMPRESA'
      ')'
      'SELECT *'
      'FROM RESULTADO'
      'WHERE '
      
        '    (:PTODOS = '#39'N'#39' AND ((CLI_ADESAO > 0 OR CLI_CONSULTA > 0 OR C' +
        'LI_EXAME > 0 OR CLI_IMPORTADO > 0)) AND CLI_STATUS <> '#39'I'#39') OR (:' +
        'PTODOS = '#39'S'#39' AND CLI_STATUS <> '#39'I'#39')'
      'ORDER BY CLI_NOME_CLIENTE;')
    Left = 908
    Top = 308
    ParamData = <
      item
        Name = 'DATAC1'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATAC2'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'PEV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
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
      end
      item
        Name = 'PEMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PTODOS'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 1
      end>
    object fdqryREL_FECHAMENTO_EMPRESACLI_ID_CLIENTE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ID_CLIENTE'
      Origin = 'CLI_ID_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_FECHAMENTO_EMPRESACLI_NOME_CLIENTE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_NOME_CLIENTE'
      Origin = 'CLI_NOME_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_FECHAMENTO_EMPRESACLI_NOME_EMPRESA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_NOME_EMPRESA'
      Origin = 'CLI_NOME_EMPRESA'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_FECHAMENTO_EMPRESACLI_VALOR_MENSALIDADE: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_VALOR_MENSALIDADE'
      Origin = 'CLI_VALOR_MENSALIDADE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_FECHAMENTO_EMPRESACLI_ADESAO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ADESAO'
      Origin = 'CLI_ADESAO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_FECHAMENTO_EMPRESACLI_CONSULTA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CONSULTA'
      Origin = 'CLI_CONSULTA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_FECHAMENTO_EMPRESACLI_EXAME: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_EXAME'
      Origin = 'CLI_EXAME'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_FECHAMENTO_EMPRESACLI_IMPORTADO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_IMPORTADO'
      Origin = 'CLI_IMPORTADO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_FECHAMENTO_EMPRESAPEV_LISTA_GUIAS: TMemoField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_LISTA_GUIAS'
      Origin = 'PEV_LISTA_GUIAS'
      ProviderFlags = []
      ReadOnly = True
      BlobType = ftMemo
    end
    object fdqryREL_FECHAMENTO_EMPRESACLI_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_STATUS'
      Origin = 'CLI_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryREL_FECHAMENTO_EMPRESACLI_DT_CADASTRO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_DT_CADASTRO'
      Origin = 'CLI_DT_CADASTRO'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object frxDBREL_FECHAMENTO_EMPRESA: TfrxDBDataset
    UserName = 'frxDBDatasetFechamentoFechaEmpresa'
    CloseDataSource = False
    FieldAliases.Strings = (
      'CLI_ID_CLIENTE=CLI_ID_CLIENTE'
      'CLI_NOME_CLIENTE=CLI_NOME_CLIENTE'
      'CLI_NOME_EMPRESA=CLI_NOME_EMPRESA'
      'CLI_VALOR_MENSALIDADE=CLI_VALOR_MENSALIDADE'
      'CLI_ADESAO=CLI_ADESAO'
      'CLI_CONSULTA=CLI_CONSULTA'
      'CLI_EXAME=CLI_EXAME'
      'CLI_IMPORTADO=CLI_IMPORTADO'
      'PEV_LISTA_GUIAS=PEV_LISTA_GUIAS'
      'CLI_STATUS=CLI_STATUS'
      'CLI_DT_CADASTRO=CLI_DT_CADASTRO')
    DataSet = fdqryREL_FECHAMENTO_EMPRESA
    BCDToCurrency = False
    DataSetOptions = []
    Left = 908
    Top = 354
  end
  object frxREL_FECHAMENTO_EMPRESA: TfrxReport
    Version = '2022.1.3'
    ParentReport = 'Repositorio\Minas Rio\Source\View\Rel\RelatorioPadraoRetrato.fr3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42016.732355763900000000
    ReportOptions.LastChange = 45643.675266435190000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'var'
      '  vTotLinha: integer;'
      
        '  vTotEmpresa: currency;                                        ' +
        '      '
      '                          '
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        ' // vTotEmpresa := vTotEmpresa + <frxDBDatasetListagemFechaEmpre' +
        'sa."PEVI_VALOR_TOTAL">;'
      ' if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB  '
      '  else'
      '   mmoLinha.Color := clWhite;  '
      '     '
      'end;'
      ''
      
        'procedure frxDBClienteCLI_IDOnBeforePrint(Sender: TfrxComponent)' +
        ';'
      'begin'
      '  '
      'end;'
      ''
      'procedure PageHeader1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      'end;'
      '                            '
      'procedure DateEdit1OnClick(Sender: TfrxComponent);'
      'begin'
      ''
      'end;'
      ''
      'procedure MasterData2OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      'end;'
      ''
      'procedure GroupFooter2OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      'end;'
      ''
      
        'procedure RelListagemFechaEmpresaOnBeforePrint(Sender: TfrxCompo' +
        'nent);'
      'begin'
      'end;'
      ''
      'procedure GroupHeader4OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  vTotEmpresa := 0;         '
      'end;'
      ''
      'procedure Header1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '                  '
      'end;'
      ''
      'begin'
      '  vTotLinha := 0;'
      '  vTotEmpresa := 0;                    '
      'end.')
    Left = 908
    Top = 400
    Datasets = <
      item
        DataSet = frxDBREL_FECHAMENTO_EMPRESA
        DataSetName = 'frxDBDatasetFechamentoFechaEmpresa'
      end>
    Variables = <
      item
        Name = ' Variav'#233'is Externas'
        Value = Null
      end
      item
        Name = 'vDescFiltros'
        Value = Null
      end
      item
        Name = 'vTipo'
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
    object RelFechamentoEmpresa: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object PageHeader2: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 105.354355120000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'PageHeader1OnBeforePrint'
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 108.826840000000000000
          Top = 7.559060000000000000
          Width = 646.299630000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Listagem Fechamento por Empresa')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 108.826840000000000000
          Top = 35.133890000000000000
          Width = 646.299630000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 108.826840000000000000
          Top = 60.267780000000000000
          Width = 646.299630000000000000
          Height = 18.897650000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Color = clMaroon
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Emiss'#227'o: [Date] [Time] Pag: [Page]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Picture2: TfrxPictureView
          AllowVectorExport = True
          Left = 7.559060000000000000
          Top = 7.559060000000000000
          Width = 98.267780000000000000
          Height = 71.811070000000000000
          Center = True
          Frame.Typ = []
          Picture.Data = {
            0A54504E474F626A65637489504E470D0A1A0A0000000D49484452000000C800
            00002F0806000000A61985A400000006624B474400FF00FF00FFA0BDA7930000
            00097048597300002E2300002E230178A53F760000000774494D4507E80B1012
            2B08760357840000357C4944415478DAEDBD05601447F43FFE76CF7277717777
            77C1DDDDDD3DB8BBB640F14081427128DA0402C1130831128887244012E22E97
            E42E7739DBFDCD5E089EB6FFEF9796FEFBE5B543EE7667676667E6334FE6CD3B
            0CBE22BD96CB801D731FA0A10E489C06B22E3D80C4E480932458281B7E963F23
            3A1858F53CA01172A0E91981B9FF80AFD99CEFF49DFED7847DCDC282101086A7
            27314120E04831BA50EE6E2FC348298900427E0A90B328AF736A38C6692694E8
            0441C3B5B48496763E04867DD5267DA7EFF4BFA23F9D8D45792FA1B6B4029A1A
            052097A295FEED046EF99744FF61809134C4310830F5716310F7CF0DA4E524F6
            A4EB9B3C26862F0B6B566789DA0248C0DDD3C68CF4C82934914099E6D1E5FC33
            B64FA6BAA812E8A84CFCA3A6A17A4802700603D8FAFAA0ACAA0636B636DFBAEF
            BED3FF01FA5380A0B90D931028CAD1671C253A4AF24FF23050E2A2749414729B
            8FAEFE9199FE701E6EEE78563272FDCA267D7DDE97442C0A205D428EB8739FFF
            7E862E1268C9FD86046E1EB7EE661EBA4750F57E9057FAF66F264A15E8B9136C
            06CC6C967DEBBEFB4EFF07E84F01525D5B8565DDBE63545B54644AF08538ED33
            1188FA4E418720B9FA3A1A1682D4D99A8551FDC1CAEDAC64F8FAE50636DEB55F
            2A970248D790A3EE2A0997CE610D757A85265D7767366BC4D2E5521A5DC195DE
            E76DFD88E138CED4D7939AB8B8BE70EDDA85FFAD3BEF3BFDF7E94F01229288E9
            77D7AC9E589992BA84A8AB67530021BF580412B6E838DD4E4762E0AA5DC3C49C
            FDCF360F5EBDCCD0CEB7EE8B052380145E3FEAAEF6FCF2197E4EAE634C857655
            B5902644A2158693F08980F5BE329A9E6E9EC7E8916B7DA74E4FFAD69DF79DFE
            FBF457442CFA856143E756C6C56F27780DCA388E7DE1B196294C203DC1C1820E
            BE1E4A24DDB3D359C9A035CB0CEC7CDA0448FECD031E6ACF82CFD4A7BC708D4C
            91430D4F0E1F978E7D543EAA00E84606AFFDE6CD9E19B06255D4B7EEBCEFF4DF
            A7BF0690A10820B1B13F128D4D2A743AD23830F28BC5103209389AD1C1070184
            E6D9F1AC187110833FE02079617B3C54E26F9CE1A764BBC6A4130820047CC988
            D55A1D491040D7D77DE533170164E5AAE86FDD79DFE9BF4F7F1920E531B13FCA
            EB1B54982C25C0B10F9E2615C295E20B299781B3790B07213DDA9F150D5AB9CC
            C8CEAF6D0E12BAD743E5D9F5338DA9D9AED1EF00827D0012B28577502217412A
            0C067403DD57BE0820FE2BBE03E43BFDFDF49700F21B0248D5D3F81F8906BE0A
            4EA7EC582D9050CC64F2DD345614E784442C1F572609EE082003572C33B26F1B
            20A5BF1F70574EFEFD0C2F3DCBED492A0935F59F02449191CADA427202187A7A
            AFBCE6CC9BD96EF5B2EF00F94E7F3BFD25805C6C0548A34005A7D13E10B1DEEB
            082D931807274B041017C69F030451C9EF07DD5592AE2180642280106D00E4AD
            064255F00E208108204BFF7500297B950DA4540EA40C25F40E225123D8FA7754
            DC2B4E4D038AF512E81E21918185BFCF47CF3695E74265592DF06BEB818B11A0
            A4AA0AA0A507C6D6D65FACABBABC163D930DB2063E08C400326555C0381CF0F2
            F47897A7A6BC18C4FC26549F146590BF5FD4D018CA69389839387E546651721A
            BA8D163F1A1A03B410D2D86CD0B7B084A2B4B49667294E8E7DA017B6FC4F1967
            00E7B0C0D0D2F65D59C5191948E6265A66098E83B18BCB17DF43505888B21120
            436DD4B4B3857F1BFDCF0002AD66A6B600426F01C81F8958D480041F71574DBA
            72A63E2DE30F01F2B61DFF7A8090E47BDD8C7A8FF84B97C07FEC5848894F000F
            7FBF77F76E9E3E0983A64E7FF7FDC64F3F4143D60B9874E61CF595FEF6B2EC68
            CF7E603D7218F49C35033EF43078F6E001BC3C7D11265E3CFD51FEC33DBB816E
            F71E306ACD3AC58594E807E0DEA1E767EDA4CADAE5E802D683FA83BEAF0FB41B
            365C71FDF73D413062F9A28FDE233F26062C3B76FCE85A5BD4DAC6EC8C17E0E0
            E2FCEE9983DDDAC3A2C7719FF555D88E9D107FE4386495E48325CABF173DF76F
            A3BF0720CE08201EED1040562380F8B60D9090A3EE6A8957CEF0D2D2FF130079
            72FE3CAD312BD743505262A864A45368E4ED95E53B62A43425FE1923FBDC657B
            714D8D31A6A65AA4D9DEF3D5A029D3143B9DA9F7C3C1AD5777B8BA6A853E59DF
            E88011727B2621C7247228A01B18677BAD5B531CBF79936CCCDE3DEFFB0175FC
            BD6DBB751A8B5FBBD349999584C068CD32793E5B5F27A3DD4FBB8AE50F9E9016
            BDBB81A849008F8E9FD2E765BE74C1C4620E0D7106C438101793350824924AE3
            8EEDAB7A0706D696D7D58281A616449CBBC8AE8C8E732740AAC33637CF31E93D
            E0958EB8014B0ABB632BACACB466C88186D80B4971474C3105E48A7167E8E896
            98760BC8F0ED37484235AEA4B696FEF4F0115B417191158341175A78B9A5B49B
            36BBEE43902B00B27B0FF74D78A48996811E4BCC61154E3F7AB4FE5B8FE1A7F4
            550182A636385A305A38C85F06C8650490FF0607B9BD6F1FB7E27EC49E9AA4A4
            415A3E9E0F9C274C5CED3F7E6C654A6CAC7ECCFACD9B1B32B3FA69383B85394E
            9FBAAEEBF8B1BC26F44EC5CF925851FB76FB895E664F975556FB49C5623D52D1
            05781DD7C0208B65637546D3D9F576BFCDEB451C3A53D10F17172CB2AF4D78BE
            4058F0A62749C8745B7A9EACA31B1926B3AC6D83C6ADDE10A7E5EB2E4779B10B
            3367F7AE8A8EFB495E5BA747809C44F20C894022A0B3D93C96A949BC8AA7C7CF
            130E1ECAA1FAFDE1F15F1D328F9D38D0545DE9A0ECE57DD87AC5BA201B513D3B
            EAC0C1CD15CF9F8D64A04715F210D6522312A07002C748153BFB109729933676
            9936A5866ADFBDE3270D732F5FDAC47F99D59FC664F2F4DB75D831E9E2854B18
            F6DEFCA900C8BAB5FE59172EFDC8E472E8A485E9B6A577EE857FEB31FC94BE08
            90CAD7C94093D380CEE4829AA5D5670021E1CBEC16272980D0C1DB95F1BFE020
            7FD0DA5680CC9E37D3615CBF68595383C22D05E7EA808E99D5B7EE4BB87F609F
            4AE98DD06315D13163B50202EEBA05CE9FF9F2CC8D528FCD0B8C9E2E5D7E8897
            963A44D7D327D865E1D2B9BEA386D4D4D6D763F7D76DE85011FE606B5361517B
            4D1B3B869E9F0F606C0EF05292A136358D0435950C1D3FDF6D434E9D0CD554D7
            94866EDFCD2EBC11BC44F0327B8DAAA989B2718F5E683527C98AC84764ED9B3C
            39CDC2F2865E87AE4BA71C092AA1007265C28421158F238F4A1BF97A5A7E7EC0
            D2D405497D1DF0D29240D224E273DBF907190C19FAC388C079E288A3473C320F
            FD7CAEA9B8D84ED5D76F97F9E62D3FDA48493CEEC0A1E9D5A9295D4026168354
            E827AFADB56068E9944A94B81972392152B7B18A701E3DE95C977993F9128904
            BB367B6EEFEAF088205959A9AD9C4627D8D60E179CE72D58999B965139EBD77D
            8ABEA200723D30B07BF6A95397581C0E863B38CC5A1A1B7BFD5B8FE1A7F4D974
            AC4C4A048997377050E7B2D177946817868F985B1513FB23890082D15AAC58EF
            E9BDC24EED803B5222961BE32FE920C5BF1F463AC855A4A467B845A67EB80FF2
            C906E1DBF2298745869EEE4B9FF9CB66792C9D1B53DFC2E9C9456865BAF6AD7B
            12D183FD0820376FFE5211F774AC96AFEF03BBD113965624E5151B75F732CA3A
            7CE0A7BAB4B4FE3A5EDEC12E8B9705FA0E1F5C1373E6B46AEAD15FB6F29353E6
            AA393B337D376D037D1F6FA455D0819FFB0A9EEFD80EA5E11104C7CA26C470C0
            E065237FDA5614B2658B66C1E5CBFBC4796F269BF61F00EE0B16014B4FBF26F7
            CECD47D917CF61328E6A396662BA7FF9E58B051440AE8D9B30B8E4F1A3A33897
            ABDF25E81068A3B16DAEAD81842D9BA0E4FA0D5262621A2272709ABAFD4E281F
            01C43DFBE7C36745C525762ABEDEBBCDD6AEDDE1A26D2A4CBB7A5DA5A1A28CA3
            6AA4A55C1D1DB9BF2A2E6E80AA83E36DB6B7FFEAC6B2EA2A35036D91814BFBA6
            6E0BC79109177E537D79EAF4A6BAA4A4795C2323A5661E8FDABFCA35ECDD6FD9
            A063C76F51CC4231B20820A1731677CD3E73FA129343079AA3D39CC5B1D137BE
            F5187E4A9F01A436E939262B7966800B6ADD689266168D4597663C4EED5F10F9
            6C12343573711CFFAC0402BD2CE2E7806338581BD1C0C18646126EEDCF360F5C
            B9DCD0DEAFB6ADCACBAE1D70E7265D3B2BC8CA764DCDC1A19E4F28AC280A1350
            ABD9A4B512B2A553E9BA5A85DE13871E56D765E4216981452A29F34923A778BD
            F6436ABE7567DEDFBF57A5F456D82FB54F13C6B2B4748B995A3ACFE5125288DE
            8ADD5C5FE625ABAB35D5F6F30B765BB234D077E8E09A87BB7759E4FE76F15C7D
            567607A7850BC163F94A60B0B9E845E58A8522F3D42978BE7E3DD0D4345F5B8D
            1C153834687778F895F34AB9A7CECE6B4C4A5D450AC53A1AB6B618DBC2AC4142
            CA42696C6E2418183C36EBDCA9B8EBE0210A11EB2A0248190208C664E9FBAC5E
            035A8E8ED058590E19477E86DAA7CF489A83FD6FDC4E9DE7CC3914D4D40A1021
            0288AA8FCF6EB3756B76D873B584A10B5641594A124CB97759F3F9AE5D272A9F
            440F5573740AD11B30686EC2F133552A06BAE0372D10BACD9F00BF2F59E65D16
            16F6ABB4AEC1CD73E52AAC24211ECA1FDE976879789CB49E3C6963E7E9536B28
            718E1ACB5B7357747D79EEEC253A0730DCCE6EF6E2D8987F3F40F21253584AB1
            2727B30A1317D1853C55C071B94CD8AC2CAC6DD4C04902A7BDDD1C6C25EA2301
            6F01027460333160A8E02076E978463E6855DB3BE9880A820FBA7312AF9D63E4
            A5B948250C90CB2914108A66916FCBFEC8A08CEAC0582C0957479387318040D9
            69520DC352A967FF1546C396467CEBCEA400528200C28B7F3E06A33384323ADE
            404809422A2371062657A713045BCDC7E7778F058B037D9088756DD1229BEA07
            F72F3516157B79ACDF04CE3367A1994257F0451C290A39376E40C2E2858071D8
            A5562347060ED9BF3FF4F735AB80A3C431A97A963451C6E7CF1716171A34D754
            A3F9468869CA2A55341393DF0CFC7D0E8E3E78B882EAB62BE3C60FAE8C8A3E2A
            E1F1F499BA3A24438985C99AC5D0DCC893E2CAAA05869D3AEEE8BC62D9792337
            4F190590AC9F7F3EDB8400A2EEE3B3C77CEDDAED7DBA7717B65AA3326E8769A5
            1C3CF46B4554F450550787EBDABD7BCF1BB1637B45EBFBC70707335F9C3EB3A4
            2EF2C95A3D675755BFEDDBA12229059E6FDF0A7455D52CBD8E1DE78CBB702EFA
            4380BCBA70010184C4306B9BD98BE3FE7F0090F4B45C964AFCF949ECB2F4B974
            71039B0288E270065ADA2970E018819118F9813982727F6F99D0480741EA0946
            4A680C9098385C22BB4F0F32337714B45579CEFDCBB6CCD7513B95AA731C5854
            C140600AB8BD4585A25CF27D4329EE42208CE0440B8BA1D659998A76A9D4A1EB
            66D34173BEB96F562B406A100751B7B78B2535D5F7D764BEAE54B377D0236B2A
            1736E71774D0F4F40C765BB824D067E4909AFB7B765BE65FBC749E9799D5CE61
            DE5CF05AB90A681C1585D70086168ACC93BF42CAA68D806969BD36470019BE6F
            6FF8A579F394856F4A5DE81AEA6EAED3262D43E28BB5302F070A9F3C81E27BF7
            80A4D34B8CFAF65E31F1FC6F57A8D1B93A6EFC908AA8A8A3D28646355C43FD39
            BF995FCA565693AA9B5BD671ACCC62CD03DA3DD4B3346FB0E9DA135A0122A038
            88AFDF6E8B751B76F4EBDA49F86E6E8421800405FD5AFE246AA89A93D375BD3E
            FDE70DDBB14D01907DAEDE603DA8B7EDEB4B578E92C5655DB9268618D7D901A4
            F502A84F4905994C22D40AF00FB29F3271DBB029534455B2560E728EE22080DB
            DACED631340A15D7D629164952850D261D3B42CF152BE15B1EA2FBACE6B4FC06
            8C53F25C8725AA36C3E5521A0208F19173AD0220C4477296C2EEF7F6E8144652
            F9D15467AB94CA5CDB975AAB6BB76940CF4B4B60E38D6536F4E646650A581885
            1150F8242AF69FC82F36915438D7B72A2B248325C4D48DF24CDC3B367EB35E7C
            4BAD2256655CFC385D7FBF30FFB56B665C9F30B57254E253FDC763C71DAA4F4D
            1DAAEDE115ECB2088958082089376E683C3B7870475D5CFC542D6707A6DFC64D
            A0E3ED4BEDBC211DE43524FEB0054A239FC8E90E0E21E623472D1FB96E4DD1E5
            65CBED6A1F3F09AACFCDF5F259B75ACD7EC224061DE92CC53151F06CCD5A1056
            540AF47AF7DC38F9EAD520AA2BAF4E9C38B8ECD1A36332998C66336CE89A82AA
            D2EB18932BF71A365AD67EE450E1E5B9F38831478F2826E17B8094DA29FB05EC
            36DEB47DC7D00E9EEF009216764B2B55C1416286AA39385D37E83560DEE09F36
            2900521897428B58BB665AF5F3A73B11B839A0A2C243C32843CB19D0E58492AC
            BE56836EA89F663771C26CB6A96152B79981703370598FEC53272F30D9348CED
            EBB7D2B9FFC03B74260B892C5290D30852C3DCB4D1A54FFFE67F154022235241
            B7BB3B38B4F5005AD2A9AD2711B4883F6A2875454907A529D4B5B72F1389925E
            561A383ABAB559F923EA59545E08FA4B6D550D8396C357D4D2E789D2549454DF
            E62D44898792294A942D301BA54E289D46F55107A99CBF5917BEA7077BF7200E
            72EB1802C8586D7FBFBBCE3367CC0C9838A934E5C963E3B8556B0E36A6A50DD1
            F6F40E765AB8646EBBD1C36A1A6B6BB15B9B3675AC78F0609BA4AC2240C5CA82
            4129E9388B0DBCD474A8CDCC20304D8D571A1D3B6F1EBA675788968E8EECE1E1
            233A79972E6DE125274D65696A2999F5E8094C3565A84847F91393494C55E5B9
            61A7CE4B275CFC2D961AAE8B0820951111C7083941B79D307ED1C0BD7B7F3BD0
            BD1B69E9DF1E4CFD3CC0B56F37A031351422CF9363C7DCD3820E52562C7B153F
            FF5DE61BB66C1FD8A5DD071CE49656F281A013654FA286A83BBADC30E83B70EE
            D09D9B1500B9B36EA3715E48F061416E6E3F657B87FBE603061EC309190FA3D1
            A0A1A0C0B1EC51F84A5943BD21D3D373AB5BE0ECFD5DC74E12DF5BB2B6FF8BE3
            47CF6044B38A9285E50B25758DEA16B99AC0092E5B68DCB5CBC9BEEB37DC4100
            21BED5987E0690373CC4DE1A4B81266E5058A5A8D5EC436F2B12299024C85ABD
            B1DEB9A7638A3CD4690E066072249551CABC951918D3B96D565E50FC0630B100
            3125195026764CB199D2AA7F2838D217ED591451AEF594D3246576C695B8606C
            FCEDCDBC8F8E1C51AE887CB2AB3A29A99F86ABCB03FB7163D7F98E1C559D1C11
            6E9874E8E7AD82ECECEE6A2EAEF7ADC64F5CDB79E8A03AA94402F76E84306AEE
            DCEFDC909D3D0D6A6ABCA4FC46156AB232D86C21A8AAA56B7B7B84D8F5ED1BE6
            3174783D83D9B20F12BA68B16B5174F46C596D4D577973B31A4120DD90A524A1
            ABA8E6B3AD2C7E510F08081DB56E1DB58661D717ADE8531917B35D269781C5E0
            815BFA6FDA78F34B138E2AF7E9F94B4E19E74FEF6F2A2BB55471F738E13073F6
            C10E5DDE8B5869F7EF6BBE387B7677E5D3F81EEA8E4E0FF53B775FDB6FE5E22A
            EA5ED8D66D3D0B6FDDDA88DAAFA9EEE07C6048C8B5D3893FED96510091D2305D
            746F7D7349F1009A99598CF1E081EB06CF5F547C67FDC680DCE0E020BC59A823
            6F11435AFC5F29A38FAA8AD07CE0C03D83B7EF384BC730F95F1D83AF4DDF2324
            7C458AB974915E9F9BE7DCF0265F4BD9D8A8C2B27BB7D72E5DBA4A53A36395DE
            3C8AB01795146BB1CD2DAA8D3B76CCF6EDD451719238F4DC19183471327EF7D0
            CF464D5999E6753939CA72420E2A2666CD5C13B3823EEB5795A45CB92A6D3F65
            AAA28ED69DF4B02D5BB485C5C536BCA26255A94888AB1A9948B4AD6D2A0D3C5C
            5FBFCAC8108FDDB205640201C49CB8A85F9393632F2564849E9FD7ABCE93C757
            D2BE20B250E52684DD532D8E8B7212D5D570381696C5161D7BE479B5F7793739
            9323A39865D1514E0DB9B95AE87E8DA6837376E7D1C3C4D4BD881327CDEAD252
            2C6548FE56B37578E5337F4E85A4A616AAEAEAC1DDD8080FDBB3DBA2A9B4C48C
            54E68A485DDD8C716BD60A1E9FFC55A324E19913532A63CA41E10246B6CAEE12
            1683D0F2F4CAEB3863560917C3FEDCCFE56FA2EF00F98AF478E76EC8D8B60DCA
            9B1A41D7D61A5C57AC80EE336743CCA963706BDA6CA09424350E1B5CF7EE8371
            73E7BE7B2EFED62D88DE7F001088142224E5AB40C92DEAA616D077F78FE03D6A
            EC478A6AF6CDDB1079E467C8BD771734D077659472A06530BB2E5E0CC3F6EF87
            564BD16E472F28CB4E566CA8064C9A0863CE9EFBA2D24BE58DDA7704EE2C0B04
            8A25E8AA6B42F7CBE7A0579FF7A19832AE5C84DB0B17C39BCA2A3041DFEDC6CC
            8651978F29EE5D193716222E5E5288C44AC696F0AAE40DB877EA0423F6EC40D7
            98706DEC38C8C9CB51388EB9AD5E0853761E845F7BF684A70F1F2A9EF9F0A01C
            D5D66694BCBAF78019E10FFF5D4AFA77FA9F516563253CDD7B04928E9F823DE5
            C5B088A10C3A4E4EA0E3E10C6E1347035F4C82542400255575D03331034BBB8F
            BD74C54804CA8A7C022961B74022958045BB0E60E7E7076696965F9C20F59515
            9013FF0C32A2A241D05007B6DEFEE0D5A70F689B19BFCB5F1F170F853502E00B
            A540D070E0186A81793B2FD06E63C225C6C641535D0DC8C442A029B1415BCF0A
            9C7DDE6B77494F13A0B9B414242221E0DA5A807406F00BF057DC8BBE1E0A48E7
            0019AE44E3E7BD36913609B4D5ACAD6AB49C9D8A5C5D5D89A7E1E188A33582B8
            51007588AB8C5EB20852A3A3A0A1BA1A28EBA89820804129F46F812D26A5C0D2
            D103B38E5DC0F8DF06903AF2AD190925CAA38EFACC789BDA6A2AF9C1DFD6300E
            DC3F79311E256BBEFDCC7CFBCC1F11F9417BE81FE4A7BEABFC8D9D48D68920E5
            6118A4A2D5AC01890D9A5696E03DB01F3876EAF26E3256365442FCBE237A8511
            51D6AA1A6A6CB140246EAA6F2074DC9D6B5CC60FCB71EFD1EF23B93F0B4D98DC
            274F213F23119435B5C1B15B57B04749C3D0E84FDB93F63C05F8196920AEAD06
            AE9A3AB88D1A096C75F577F7E38E9D0231E26218D259585C5508983AE1DDBDA4
            E0BB505F5208B85C0CC6B67660DDB337602C0C62826F40735109EA581A703439
            80F3D9D02CAB0721D211E95C2530353702CBDE83203DF83634951681A8B10964
            181306AC5FF4AEECEACA1A88FA69B7495962C22689446C69DABBD7719FA953AE
            999B5BC879459590FFEC1954E7E721208901971140D0716069AA8186991568DA
            58829185558B2E74EE2A345595034B9503CAA88D1E5D3A29FAB90EB53B27260E
            5EA3545B5A060656D6E0D2BB3FEAB70E8A7DA3BF833E9B552F92E241293614D8
            998F80C4A408D1A862211FC45C0E601C7578BF7DF7B9F9956CE401A3AA141A31
            16C83A8D06D521D3C1D4E2CBF6A569A82396869D006E5430B0EA4A40AAA60118
            4EFBF306B3B82DF5A35596723D916B1802E1D11BACFA4EFC5B3A881AB0F16870
            7E437FC31B1AB1ECC731E039A41FD9015DBBB460058C39B84B3178857C1E446D
            DBDEFD75F08D199850A84C22C552262708F3AE9D9E740C9CF58B63C76EE2D6F2
            6EEEDC0983D7AC517CFEE5C60DCCC4CB1BFA9B18936BD47460DCB5F3E0DABBEF
            1FB629BB820FF67ACA1FF7CB5BA036570B80A5FDDE30B267D470587E35F8DDFD
            4FDDD657F6EC05BB11F0F9E8BAF227E5B5E655F8BB114D20C2B994EBD117EBA5
            F2D63734D1EEAE5F3DBE24F2C92A1693755FAF73A703A3F7ED2DA2F2D4D75682
            9AA66E9BEF341FCDAF4957AE80EF80811F5DAF86160BA9B8AC1E6E6DDF04237E
            0E8214546D42D87DE835008D3BD24F8E0E1D057342AEFC2DA2D86725663D8F07
            E5C61A0E4350A12617F369940322E03826236548469020D8CB5B7BE6ED0C7A37
            950067B2690C168726C199F266AE168F6165D7646E6EFF45056B3EEAD0B9D1D7
            E92ACDCDEAB4C61A25B958402A7C565A9BF425F315B581249590D4011C8CC1C4
            A8BF84922A2A41976FDB6D8414FE06BAB27A03183ADA73EA33D29C4AD3D34D84
            8D8D34156303B1A1BB678E51C7DEB9D237E9529F29D3E08DA001C2D76D50A9CF
            CAB6D754530D904B651C89549E8E73D9493D96CCAFB26BD759F126777FD80EEA
            3DBAD1CBEEDE3515BECAB3AF2DC85556525595EB383856E9383967779A35A346
            505001CAE6FA6DB62925268E5D1A11EEDA545CACA3A2A797D379C992D75C6DAD
            773E4E77D66F36135655380193295273724E143537F3072F6D59E91F1D3BC3AE
            C9CA7003A1405BDBC6EEB5FF8A25391C34C9EE1D3B6EC2CFCC76C6980C3EC758
            3BB1B11A13D3C575EE92A67A6396A67ABE898773A6C7F07164F42FA78C1A5E65
            B909780D02BAA66ED2D8FDDB9B5AEBCDB8775FBD2C25656B733DCF9DA3A2B1A9
            E7FAD58FA9D942894DF5E595901A7CC3AC3C2DD5119736D330991C23D07AC850
            E61274752D1EDD50FF65BF79810AAF8B3B3BF61AD6BFC975E1686B4AF503FC93
            FD070DAC9F86CA98177A935D14FDC4BEF6558EB9A0A686AE616028D1737029D4
            F4F17A15BE658D687D4AC6571FFFCF370A93E399AACF43072A17A78FC3A48D9A
            0A545220A12BB6CF096A97F7537AB7AF8EA62C8DC46922603449CCDD4269DDC6
            5C30B2F66CFA52C5BD50871EBE7DCA42F975DC0256D51B176A03F21D36BE1013
            A2E512E25204E555416D2862D4CE222955D1CD933875FBD57C6860E257EF1D44
            37B6EE6455C53D19257CFD7ABE9CCFB7203092863369129A9A76BAA19FFFA176
            7366DE33F6F593E5F3EBC148C8C64256CD1F509398F08354D0A8A1666B7FCE6B
            F28C9F3836067C1BDFF62041EFFCEAF61D56CAE5CBFD2B9393271375751E68D1
            51A6E1B81C53E25473CCCC1E1A75ED7478E0D66DAFFF68354C8A08374A3970E0
            C7BACCACEE6A969641A3CF9D0B5237349452933425E4A672F2B1A32BF8AF5F4D
            4500A937E8D96BFDE89F0FDE6C2DEFDADA752685F7EFEF212B2B3BB2CD2C6E9A
            F51FB8D97ACEAC8AB4ED9B8754843FFE81E4B05EB19C6C0245A46635FE3A7D27
            54968F6298989CD01D3E64C7883981B22B0B96F6AF7E1ABD5BC0ABABD0F60B98
            3FEBD26F5954B9F26A095C5A3BA753FDF3A443D0D46CCA32323967D4B3E7D6BE
            6B57D62A384845051EB96BD7DCDC1BA1CBA1B999453D436D372309852468741E
            CBCCF48E798F3E4706AC5F5DF8EBF889C3AA12E2B7AA1B19D53A8E1933DFA457
            E7F4C6C814ADCC5B21E36A5EA48E9636F26D8020E8343A4DCA50517FC3B5B7FB
            CDBC57D78B9A2E6E3CCFAEDDBEEAF87F360A292F1295D41F9D0D54C94F594217
            D7B2491A9A8E023153D62850464B3CFE2583DB078E2748D1429C844D23E52E5D
            4FCB87AE5EA167E3D9E699F4E2D05FDCD9CFAF9D61BC4976134B69407CE056F2
            91BFD787AD6430A42C4D553E8222412084C8B48C8A651E8356180E5DF0D5CF12
            5013EEE8C4294E8D514F8E3125E276C6DDBB635C433D287E1A07D5CF93E4AA4E
            2E37F5BA759B3566CFEE9AD2E222C80ABBCB290E0ED955131D3313974B192C4B
            8B24F311C3660FF8717B32354910B6B190652B7CCBEEDCDE272C2EF6D7F4F4C4
            B5DC5C000D385422855A585529D0F6F63EED3E71EA8FDE53C657B60592A447E1
            C6896BD71DAC4E4DEBC7B5B5DD39F9F6EDED9A262612AABDC1ABD67914845C3B
            2C2F2C0AA0A1BE52F6F43CEEBF66C506B77E0378547997E7CEB628B87DF71851
            5ADE93A9A155A1DDA1EB864ED72F9E4A9C397D58D1CDB0C3322E2783EEE93611
            D7D2AF22E262828882C269B885E501CE8C591BE72E0C945D183F69487564C431
            4103AFD6A04FDF49338343140BD38B27314A8FD7AF59C14F4A5E4D1735731826
            C6593A5DBACC187FF6CCD3168094E38F366C5CFBF2FCF9F56C6D1D9661A7CE40
            535501695515544447538B47B541F79E6B265EFEEDDCD1BEFD46D74445EF5337
            31A972993A7DA2D9D8211951F3578CA97B9EB00D6452335DFF004C15E92B0D45
            855011174BD9860B35DBF96FF55EBCE4825BA7CE92AF296A7D565266711EAEF2
            ECA1BD526DA93B4E0818C062907931D99D8BA2E247C9450265C591B4779B842D
            8792094AECC25BAE9BE9D2C1D69A4ED03C3A9F920DDFBA52C7DA99D716404A83
            7F76E7245E39D39499E696FE86F2E6452A3815E91DC73F6A9AC2219212AFE472
            92A16F58EC337EC8496535461EB557082A6A7C30777BAA1B30B0F2EF00C8E9F1
            137A9786861ED3303236F3DDB419F4DBFB4171E2F3CA8C9F8F16C8984AAF6826
            C62BE69EFCB52A23EC269427253AA69F39FB2BBD5110406773B0A666518376C7
            F65BBAFEF4D3CF96B6F6D25B274E328B2E5F59CA7F1AB75EC3D9891B80C42D4D
            1704104933E4078740FAAE5D5498D557BA7DFA2C9C74EAE483B6063A31E28171
            F2BA0D07AB2880D8D9ED9C1C16A600C8B3A8585AFA9E3D53EB9EC6EE6470385A
            845048D2B9DC34CB1123160CD8BD2B862AEFEAB4696625E111C7E555D5BD10C3
            277053D3C766FD062C20053C87A2D09B87E5CACA194C4FEFC9A0A35A258F7D1A
            24CF6F010877E6DC8DB3E7CF965D9E3469704544C4B1065E7DAD41DF3E936787
            842456BD7E0109C1A10E39172E1D264BCBBB70D4D53101AF56A0E1E3B3D361EA
            B4DDD9163E92E1161C3C72D3A6352F2F5C5C6FD0A183527BF4AE1C6363109614
            43F4CAD550151525D2EDD071D7D487F776FED2A3C7E0FAA70941EAA6A6354ED3
            678E2F2E29ACADBC7B6F9FACA46CB8E5D8D1B8C7A285A0A4A307CDB5B5908E74
            92DCF31748CCD030D464F0E045A376EF2AFA5B01B20D6961EB852434517A19FA
            CE415CF0F2889173AAA263B6910D0255501C987A6BB7265B26BA5CE172835387
            D5C0D582017E1E4A2478B43FD33C78F5F23603C7212ABD1AE4AE927CED4C6D7A
            BA5B641A0635B58442CFA06134F8E8E41446C51C90008114738689E9CB80C52B
            67BB2E9E134369BD945A2F41F8D1FD1B14340A20E767CCB4AB8E8C3C46949577
            543233C3B5DCDD404957274D2A969DD4B073885532314CEB3472B8BCF05516ED
            D19A75336A221EEFD0F3F5D560DB5843EEA5CB04534F2FCC69CAB479BD572D2F
            4DB916AC1FBD654B90E84DDE0897450B70B7A52B81CEE22876C704856F206AE1
            02C49912F9FADDBBFF30E67AC87E250CFBA25E951C156994B46ACDC18A9494FE
            1440A62080C8708624F5C645BDAC5FCFFC2C2E2C1EE2386326BD26EB25D4C43C
            E1EB7568BFA3D7A143FBF42DADC45728803C0C3F4EF21A7BB1D00ADE2C6C6EE2
            3A3804E9F979BE29B878711BA1ACF2820208A9A35245C4C607C9DE024465C6DC
            8DB31650009938B83CE2F1B18686FA3AE301FDA7CCBC72F519E5567F6EDCD829
            950FC27FD2B4B5D731EEDE15B24E9F22D1B8445A4F98326BF89655B93C9E4001
            909CDFAEACD7717654B29D360D181A5AD08C00927CFC38882A2B78061DBAAC9D
            7233F80402C8705EFCB320C4416ADCE6068E4B3876862629787D82A9AEEAD9E1
            E04130EDD31364840C8D3D1DCA23222006F59B1423732D478F9E3D64D7EE477F
            2B400AD0A4E0BC48049AA801DD9481864F6F455CACEAA7092D07A6BE6469C2DE
            7B175271B1A8035364CB89C2E54676BE6D9E0729BE76C85D35998A6AF2A225EC
            CFDBB8585F26CA3E80B88BBEDE2B9FD981331D07044423451821840E24471D74
            6D1CE16BD3DA855361E89859ACBC0B172636BD7CB9495050602CAAAE02B4324B
            700DAD521D1FFF8B8E2386EEF39F36A52EE2E811C3CCE3C70F880B4B86B9AF58
            49D3F57083C8C58B41545559643264D892F1A74E84C45FBE6697B075D3296979
            7980F7E62D98EDC4290ACB1DF5CACD355510B3643154444589F5BA743AD0E746
            E816047A91021048FC4ABE750BEAF30BC1CACE018C02DC8D53376D39589596FE
            8E8368181B4B4E4F18D7BE3A3CFCB4B2B69E355AA1B1CA171990B16327C13636
            BA633376ECE29E6BD7E65D9C31DDACF4DE83637489BC8745EF5E15058F1E2BCB
            E5D272E33E3DD22BC223BA4B984AC92C2F9F1680C42080BC15B194DF72904B08
            20958F2211401A7946FDFB4E9971F97242C6CD10EDC82DDB778A5EBF9EE41C38
            8F61D6A72FC46F580795192F6A54FDDB2F997FEFF6C5BAB25278BC65CB9AFCCB
            D7D66304B0C4343A469D10C5D1C2872B2935B0CC2DAE9BF6EBFFD3D01F36BD44
            00198300720001A4DA73E1E2F16921C1DAF50909C7D87ABAD69D8EFE02FAFE3E
            68C124147DC74B4E8127B3668058242C351F3278CED08387C2FE56807C4AAD71
            B1AA3F3D93FE693E05405A823678FFD533E9C147DDD5923E3D93FEE5B8BC94F7
            10C5D1687A3AAF7C67FF3371B1FA06D8C108EB8EDAE6EDFDC7AA191BAC920945
            468DB939509E9000E5919180C4987C87A953E6F7FDF1C73B57A64CEB5D76FFFE
            411035DBEA75EC082C5D1D280A7F0492CA32B1B29BFB71FF152B3789C4126EE2
            966DBFC8CA8BFBB92E5B8139CF9B0FC0622AA4531192A79F2C5A8438C833A161
            F76E3B878484EC52C630F15B80D093C36EAB35E417AA228034EA7BDA71D27FD8
            71B02A3DA3AF8283DCB9B3BD28EE39FEFC97C36BEBE29F2E65EB1A72F5918C2F
            A9AF86B2F0874057552BD6681FB070F2B5DF6FFC3667B679E9EDBBC771BE20C0
            75D6CCA0C29858435EE68B11AAA626B8B8B24A49AAA2128138C814D056AD9221
            118B020803014475D6BC8DD30367B588588F1007E13554EA76EF3A79EECDD0D4
            5BCB97772CB81E7AA8B9A2D24DBF5300281B9B40454C1CF0F30B245C17E7F3AE
            B3E6ACF61C39ACF6FEAA956B732F5FDDA0A4AECE53B6B47C2E2829351797143B
            A9585ABF31EA3770C9C0DD3FDEA686FC688F5E63EAE3E32980D4B8072E1C177D
            E21725796EDEAF4A5A9AAE1D0E1E0233A4885300A19CF1AAA2A2217A41204808
            5981E5C8117386EEDD77FF1F0748DB71B13ECC47C96498E2C8EDFFF64CFA87EF
            D71A59119723510EDDA0EBE9220E32F71F01C8DDAB97E8C517AE4D6EC87CB1DE
            BC6737339FA52B30A4604259D27378BA7C19D4E7E6F01D66CE5C6E3372C485E8
            356BD7F1935396A05591010C864CAED8D524315C2A66D28DF4130DFAF599DF6E
            FADCB47BF3E76D6A484B5DA6D3BE0BB3FD8EEDA082443140AB68C19DDBF074DD
            5A209B4485FABDFB2E19FFDBD91BAD410E729EC6E93FD9B92BB03C2DA39DA99F
            FF0DF3A1FDEF67EDDEBBB72EFB654F8685C5B62549893B630E9F704839127454
            5E52D20E586CA99CB26D5056018998462226ABECE971CC75E3BA8D350F1E6AE5
            5F0B3E21AFE579398D9FB4A80123722BEEDD3B222BAB70A1A3159934D2BF8F7B
            784DD5F3F2A8AABA7163AF2823638EB2B1F56FAE0B16AEE1FAD8D4BFDC75705C
            6574F43E898C4857B2779ADC3FF84279D4F4194B1A129EAF2544125C4603296A
            B4124EADEF12319DA6A3F3CA62D8C8F9830FEE8BBC3E6BD6DAD7172F6D523537
            7BE1B164D1D2FCD838EDF2BBF7B6CA0522133537CF13DA7D7B6E1DB66E0DEF48
            BF01136BA29FECD53036A9729F3167FCABC4783EFFE9D3C3E2DA9ADE0E33E762
            1E682161A8AA815CD0082F8E1E8617470E91A0AA1E61327060E0E8C3875F7F7B
            80B419D50457046DF89A514D5A83C6515385DA26A1823678FF430029CD7F83DD
            5FBB7E60E9DDBB414C9C6E6E3E7A34E8BB3A43557A1A6A7B285AB5E4B9F69326
            4C9733F0BAA26B21BF3497577A69797A5E65696A251072991C6498566D5AF244
            99906FA8E9E1BDB9DF9E3D47628FFEDCBDE4FEC343727EA3A571F7EE60D8A533
            88EA78907F2B14EAB2B3656A36B6D73D66CE59D961FE9C82D6812ECBCE50BB36
            75CED6A64C34598D0C5FA8DBD82456A5A67697340A34E546260B475F397FE9DE
            B2D5A304CFE2F73359CC260D17F733340EA74A2612CB24753C77416ED66486BA
            5A9E395A61A58D8D654537C34E104D4D1DECC64D58613176EC85F84D9B17F053
            529613824675CCCCEC01DDD373CAA4C3872BEE2C5DBEA430ECE61606C6ACD7F4
            727FC0D056ADAD4F4E0B109795FBABD8395CB71A366A3EC864AAAF2E5F3CDC54
            F4A60BD7D6E6024353FB219DC1E0A01153E665664C817A9EADAA87C78E1EBB76
            EE4B3F7166E9EBDFCE6F56B6B0C8705BB470AA1827B3B24E9F5D28CCCCDE88D1
            1975EADE7EEB469E3D79EDD294A9A3AB63A2F7A9199B54BB4D9B31C1B473C7CC
            3BAB56CF16A5A76E6470B8DA164386819A9D3DF072B2A1E8462834F31BAAB98E
            4E5BFDD66EF8D577405FF1BF1620FFB3B8587F12F687FC2086CA3F1CF68752D2
            2FAF58AF5E1BF568BEB0287FBA5C2AD5C329224839CE6297719D9DCEF92C5B76
            30E9F4C93EFC84841D748E8AC0B857EF395683073E153436425D5E2EA738ECD6
            367E46E674351BFBFB76A3472DE19A190B334F9D1ACF4B4D194F08040EE86595
            A8572431B216E957F1869D3AEDEFB771739CBABEFEBBD76EAC2A85DF57ACEB56
            1F13BB495E57EB8153E1ADE84C11535FFFB67680FF16D58E1D1BDE9C3DB3AD29
            3B7BAC92A95958FB798B568AD4D52A584C06E4FD7ED5B3E2C9A38384546AADEC
            E3BB916B6CF4A0ECDEBD20E00BFCEC868E5A33F0C0EED397162CB2AD79FC6887
            B4BAAA07C3D8388AE9EC3C73F6D9B3E50F7EDAE998131ABAAE29F74D37422E55
            C55B36A4E47475B51C83F60107869F3C117C7DE9B2EE158F9F1C900A458469AF
            5E2B3A6DDA74EBD5B34482D92461BD38776A6D7D7AF27CB69969ACF99831CB88
            FC8201B9BFFFBE816B629CE13C6346A0BCA824A352D4645772FFC1167179452F
            B6B56D8CEB92C5CBF22E5D72AB7E96B05BD5C4B8CE6EFCD8E93D172E4E8D0ADA
            6FF1FAC6CD79BC972F07834462485267934982C0994A954A5656D7F403DA050D
            DFB5A3F46BEFA6FFAB01F29E7BB49C0E51FCFC81BE2EE220FF5C5CAC4B2B3702
            9D6CD611559476ADCF2F309735F2E96C0D4D899685558EB1A747ACCBF4A90D11
            3FEDF7AB4B4FF6621BEAD7E878FBDEEE3E75B222005A467A069EF3FB35EFDAB4
            B4007533F3065D1FDFDB5C1DED6A1681B15FDEBAE9DE9897EBCDAFAA5461B058
            04535FAF50DDD1F6D9C81DBBF39BF88D04F533731F52E49933ACA2FB0FBD04A5
            4501123E9FA56E64C6432BF1A3DB870EBCF2DFB04D995652D00BE7D599615A5A
            896336FCF0946DAE2FA300FEFBCA151C4979790FB148644533314BD4B6B5C9AC
            888BEB4A0885FA96019D22BA2D5FF4B2E4591A3DE1C42FBEC29A4A6F86B65605
            DBCCECCE90F51B04E29237B4FB478E5B9665BC682F282F35C42404C6D2D4146A
            D9D9A71A77EBF4CCA953D7A6C85F0E7BD4BFC8ECA8C455A9D7B477BCD37BCD4A
            455086463E1FC2366C74682A2CE84157566EC42D2C1EE8A86B18954747B5E76A
            6A54D8F4EBF7D06BF888BAC85F4F63B9D191AE189FD70153D5901BF4ECF3A829
            3B13AF7E91D195ABAF2FB6E8D6ED4E8751A31487B2620F1FD67993F0DC1FE96B
            76421E8FC95053956A5B58E7E9FBF8C4A6DFBD57B9F0CECDAF3EFEFF2380901F
            C4E66D3DE0D2425F23B2E25B1DE46D70130516C916C3B2C26D41574761C56AFF
            0F068EA38286C6A335FE564A323D2F32069C070F851E9626B2639DBB91268BE6
            818D83178DE3604119A7493DC4E7F0B708B7D3D1819755555821004D54570F0D
            2FB2E4FE9DDB93B1274E43FB1953E19594A43FFAE528A6636E0CC3070C946FB6
            3225C69C3A0B0E5D3EDF0DBEBB6F1FF459B204C2939F335EA724C3A0E9B34913
            0C93259C3B0699851270ECDB8966E6E58AA9A2FA59055524DD42AF75FC140353
            4FA5B262524B4595C055D47021EA5011CA6B8AB2BCBC1B01F67DBB6312D4CE46
            693309E545721D333BA84A8E8783BEFE30474AD2422F9CC265B542701F359EEC
            64A021BBBB7F2F98FAFA015D5903E7D85AE3266C165591FC9D4F587925B0F475
            A1010D59755525BC897C22B71C358A7232A531519D866FF3DEDBBB1F7A2F5D0C
            A87DB482FC425C545442D8750E201A00A7295A5ED328B7D4562549990C6E2E5C
            00838F1CC59EE714D213EE8629CEAC0FF670951DEAD1875C107EEF9FF1C5FA94
            DAE4201F1641B63A82804207F1A5A2BBFF7FE2200820691F9B793FDA26FC0020
            B4B700E9F00F02A406D55F10190E19771F00AFA008F46CEDA1FD901160E6E50C
            29CF9F8130BF1C847555C0D052074D2B6B70F3F26CED3B48BA770FCAF3F381CD
            550625350DE830A4C5192F273605B2A323A0202D1994D5D5C0AA4307306B1700
            E616966D8D03A4068742E6B358A82B2F035BFF2E60D7B91758389BC1892DBB41
            4B85091CAE12C8396C9030593004E94B14BDCECA8486BC3C68ACAC048CCB052D
            0343A879930752A90CD48DCCC1AF7F2F459F3FBB120CCD026A9A62C0E42881FF
            A8718AE773B3B3E145542414243C05B2490ABAE8DD7DFAF4059B763EF0262D15
            4A3232A1B9A11E54F57481ADAB0DEE9D5BC07D3E3C1C342B2A80D1DC0C727133
            089178AC87F486C6FC37C0642B81A5AB3B587AB82BF2DEBA700E58D266100B65
            A0626E0574311FEA2AAA80A5AC02DAA83F3C3BB453B4B1514E42717402643FBC
            0B25B9AF41CDCC0C7C7BF501C7AE9D00FBA7BC793F253965E61D32685E751C02
            487DA3B2C26EFF6920E3D61F804253D8C90A75AE27D2D13C3A2080ACF8E3E0D5
            2147143FC156979AECF698DA07A9235B00F2762792FAF14F850E427996622D93
            0437D07FED3F8702C8F26F1EC5E43BFDF7E9CF7FC453D8407FB47CF5A4BAE4D4
            C5325E039B323D629F14F04EE042A297A301A1E16A2CD402679FB3CD83572E33
            FC038014861C7257797EE56C73CE2B87D852EDCA8A7A9A0887D6B3282D9C4951
            7E4BCC1F852F13A6AF9BEF3D6ECC3AFF99B39F7FEBCEFB4EFF7DFA5380E49615
            6085B71F1935151499CA05028506DD96A8C754E1B2EC190533D48A63478385D3
            39E9F0F5CBF56DBDDBDE49BF7AD05D29F1EA39BAA05EBFC2ACFBDEAC6A95289A
            AC196F0D3FFAE9AF9050665E991AB7D9AE9D6F8E6BEFFEDF3CCCCF77FAEFD35F
            FA9DF44E68C652713DA9537C9406429DEAC3E1FD893EE2EDBD189264F38F2EFA
            8191F1703198399E170F5FBBD4C0C6EB0F77D2D9CF7EBF40457094FBF69E3971
            E28EFB149AC46D348CD241283FE965DDDAC3D847B1DFBAEFBED3FF01FA538064
            BE7C05F25A3E90A266A02C09AD6173BFF43BB7EADE560CC68373231905995330
            3DD370719771478C2D5DDB8CAC58107ECD92F1327623BDA99E21B373FFA9DC74
            503ABDAAB04D6B849C24A09994828E893ED838B71D6FEB3B7DA7AF455FD52EF6
            06711B76F2235510090CE52C2E4F66EC50656E60D466C896A257A94CBCBECA10
            93C970B98A76A9A9ABAFF85B77C877FA4E1FD25705483E0208EB691860D4EF76
            28A980D4D203CC8D4CDBCC5FF8E219D06A4B01974A41AEAE0326DE5DBF757F7C
            A7EFF411FD3FA2EB14B6EB9E44980000002574455874646174653A6372656174
            6500323032342D31312D31365431383A34333A30382B30303A3030998258B600
            00002574455874646174653A6D6F6469667900323032342D31312D3136543138
            3A34333A30382B30303A3030E8DFE00A0000002874455874646174653A74696D
            657374616D7000323032342D31312D31365431383A34333A30382B30303A3030
            BFCAC1D50000000049454E44AE426082}
          HightQuality = False
          Transparent = True
          TransparentColor = clWhite
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Top = 81.299320000000000000
          Width = 755.906000000000000000
          Height = 21.921259840000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 94.629896850000000000
          Top = 85.078850000000000000
          Width = 272.126160000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Nome Cliente')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 369.866661650000000000
          Top = 85.078850000000000000
          Width = 62.362158350000000000
          Height = 15.118120000000000000
          DataSet = DMCliente.frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Mensal')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 433.897960000000000000
          Top = 85.078850000000000000
          Width = 62.362158350000000000
          Height = 15.118120000000000000
          DataSet = DMCliente.frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Ades'#227'o')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 497.929500000000000000
          Top = 85.078850000000000000
          Width = 62.362158350000000000
          Height = 15.118120000000000000
          DataSet = DMCliente.frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Consulta')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 562.181510000000000000
          Top = 85.078850000000000000
          Width = 62.362158350000000000
          Height = 15.118120000000000000
          DataSet = DMCliente.frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Exame')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 692.653990000000000000
          Top = 85.078850000000000000
          Width = 62.362158350000000000
          Height = 15.118120000000000000
          DataSet = DMCliente.frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Total')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 628.401980000000000000
          Top = 85.149660000000000000
          Width = 62.362158350000000000
          Height = 15.118120000000000000
          DataSet = DMCliente.frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Outros')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 1.629896850000000000
          Top = 85.078850000000000000
          Width = 90.708651650000000000
          Height = 15.118120000000000000
          DataSet = DMCliente.frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Lista de Guias')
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
        Top = 207.874150000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxDBREL_FECHAMENTO_EMPRESA
        DataSetName = 'frxDBDatasetFechamentoFechaEmpresa'
        RowCount = 0
        Stretched = True
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897637800000000000
          Frame.Typ = []
          WordWrap = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 94.629896850000000000
          Top = 1.590600000000000000
          Width = 272.126160000000000000
          Height = 15.118107800000000000
          StretchMode = smMaxHeight
          DataSet = frxDBREL_FECHAMENTO_EMPRESA
          DataSetName = 'frxDBDatasetFechamentoFechaEmpresa'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetFechamentoFechaEmpresa."CLI_ID_CLIENTE"] - [frxDBDa' +
              'tasetFechamentoFechaEmpresa."CLI_NOME_CLIENTE"]')
          ParentFont = False
        end
        object mmoTotal: TfrxMemoView
          AllowVectorExport = True
          Left = 369.866661650000000000
          Top = 1.590600000000000000
          Width = 62.362158350000000000
          Height = 15.118107800000000000
          DataField = 'CLI_VALOR_MENSALIDADE'
          DataSet = frxDBREL_FECHAMENTO_EMPRESA
          DataSetName = 'frxDBDatasetFechamentoFechaEmpresa'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetFechamentoFechaEmpresa."CLI_VALOR_MENSALIDADE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 433.897960000000000000
          Top = 1.590600000000000000
          Width = 62.362158350000000000
          Height = 15.118107800000000000
          DataField = 'CLI_ADESAO'
          DataSet = frxDBREL_FECHAMENTO_EMPRESA
          DataSetName = 'frxDBDatasetFechamentoFechaEmpresa'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetFechamentoFechaEmpresa."CLI_ADESAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 497.929500000000000000
          Top = 1.590600000000000000
          Width = 62.362158350000000000
          Height = 15.118107800000000000
          DataField = 'CLI_CONSULTA'
          DataSet = frxDBREL_FECHAMENTO_EMPRESA
          DataSetName = 'frxDBDatasetFechamentoFechaEmpresa'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetFechamentoFechaEmpresa."CLI_CONSULTA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 562.181510000000000000
          Top = 1.590600000000000000
          Width = 62.362158350000000000
          Height = 15.118107800000000000
          DataField = 'CLI_EXAME'
          DataSet = frxDBREL_FECHAMENTO_EMPRESA
          DataSetName = 'frxDBDatasetFechamentoFechaEmpresa'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetFechamentoFechaEmpresa."CLI_EXAME"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 692.653990000000000000
          Top = 1.590600000000000000
          Width = 62.362158350000000000
          Height = 15.118107800000000000
          DataSet = frxDBREL_FECHAMENTO_EMPRESA
          DataSetName = 'frxDBDatasetFechamentoFechaEmpresa'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[<frxDBDatasetFechamentoFechaEmpresa."CLI_VALOR_MENSALIDADE">+'
            ' <frxDBDatasetFechamentoFechaEmpresa."CLI_ADESAO">+'
            '<frxDBDatasetFechamentoFechaEmpresa."CLI_CONSULTA">+'
            '<frxDBDatasetFechamentoFechaEmpresa."CLI_EXAME">+'
            '<frxDBDatasetFechamentoFechaEmpresa."CLI_IMPORTADO">]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 628.401980000000000000
          Top = 1.590600000000000000
          Width = 62.362158350000000000
          Height = 15.118107800000000000
          DataField = 'CLI_IMPORTADO'
          DataSet = frxDBREL_FECHAMENTO_EMPRESA
          DataSetName = 'frxDBDatasetFechamentoFechaEmpresa'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetFechamentoFechaEmpresa."CLI_IMPORTADO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 1.629896850000000000
          Top = 1.590600000000000000
          Width = 90.708651650000000000
          Height = 15.118107800000000000
          StretchMode = smMaxHeight
          DataField = 'PEV_LISTA_GUIAS'
          DataSet = frxDBREL_FECHAMENTO_EMPRESA
          DataSetName = 'frxDBDatasetFechamentoFechaEmpresa'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetFechamentoFechaEmpresa."PEV_LISTA_GUIAS"]')
          ParentFont = False
          WordBreak = True
        end
      end
      object Header1: TfrxHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Top = 185.196970000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'Header1OnBeforePrint'
      end
      object Footer1: TfrxFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 249.448980000000000000
        Width = 755.906000000000000000
        object Memo23: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 232.362358500000000000
          Top = 1.889763780000000000
          Width = 134.173228350000000000
          Height = 18.897637800000000000
          DataSet = DMCliente.frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Total: ')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 369.866661650000000000
          Top = 3.779530000000000000
          Width = 62.362158350000000000
          Height = 15.118107800000000000
          DataSet = frxDBREL_FECHAMENTO_EMPRESA
          DataSetName = 'frxDBDatasetFechamentoFechaEmpresa'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetFechamentoFechaEmpresa."CLI_VALOR_MENSALIDADE"' +
              '>,MasterData1)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 433.897960000000000000
          Top = 3.779530000000000000
          Width = 62.362158350000000000
          Height = 15.118107800000000000
          DataSet = frxDBREL_FECHAMENTO_EMPRESA
          DataSetName = 'frxDBDatasetFechamentoFechaEmpresa'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetFechamentoFechaEmpresa."CLI_ADESAO">,MasterDat' +
              'a1)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 497.929500000000000000
          Top = 3.779530000000000000
          Width = 62.362158350000000000
          Height = 15.118107800000000000
          DataSet = frxDBREL_FECHAMENTO_EMPRESA
          DataSetName = 'frxDBDatasetFechamentoFechaEmpresa'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetFechamentoFechaEmpresa."CLI_CONSULTA">,MasterD' +
              'ata1)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 562.181510000000000000
          Top = 3.779530000000000000
          Width = 62.362158350000000000
          Height = 15.118107800000000000
          DataSet = frxDBREL_FECHAMENTO_EMPRESA
          DataSetName = 'frxDBDatasetFechamentoFechaEmpresa'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetFechamentoFechaEmpresa."CLI_EXAME">,MasterData' +
              '1)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 692.653990000000000000
          Top = 3.779530000000000000
          Width = 62.362158350000000000
          Height = 15.118107800000000000
          DataSet = frxDBREL_FECHAMENTO_EMPRESA
          DataSetName = 'frxDBDatasetFechamentoFechaEmpresa'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetFechamentoFechaEmpresa."CLI_VALOR_MENSALIDADE"' +
              '>+'
            '<frxDBDatasetFechamentoFechaEmpresa."CLI_ADESAO">+'
            '<frxDBDatasetFechamentoFechaEmpresa."CLI_CONSULTA">+'
            '<frxDBDatasetFechamentoFechaEmpresa."CLI_EXAME">+'
            
              '<frxDBDatasetFechamentoFechaEmpresa."CLI_IMPORTADO">,MasterData1' +
              ')]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 628.401980000000000000
          Top = 3.779530000000000000
          Width = 62.362158350000000000
          Height = 15.118107800000000000
          DataSet = frxDBREL_FECHAMENTO_EMPRESA
          DataSetName = 'frxDBDatasetFechamentoFechaEmpresa'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetFechamentoFechaEmpresa."CLI_IMPORTADO">,Master' +
              'Data1)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
    end
  end
  object fdqryPESQUISA_PV_NOME: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select'
      
        '    case when coalesce(tb_guias.pev_dependente, 0) = 0         t' +
        'hen tb_guias.pev_rsocial_nome'
      
        '         when (tb_guias.pev_cliente = tb_guias.pev_dependente) t' +
        'hen tb_cliente.cli_rsocial_nome'
      
        '                                                               e' +
        'lse tb_dependente.dep_nome'
      '    end as pev_paciente'
      'from tb_guias'
      
        '   left outer join tb_cliente on (tb_guias.pev_empresa = tb_clie' +
        'nte.cli_empresa) and (tb_guias.pev_cliente = tb_cliente.cli_id)'
      
        '   left outer join tb_dependente on (tb_guias.pev_empresa = tb_d' +
        'ependente.dep_empresa) and (tb_guias.pev_dependente = tb_depende' +
        'nte.dep_id)'
      
        '   left outer join tb_cliente emp_titular on (tb_guias.pev_empre' +
        'sa = emp_titular.cli_empresa) and (tb_guias.pev_emp_titular = em' +
        'p_titular.cli_id)'
      'where '
      '   ('
      '      (tb_guias.pev_empresa = :pev_empresa)'
      '   )'
      'group by'
      
        '    case when coalesce(tb_guias.pev_dependente, 0) = 0         t' +
        'hen tb_guias.pev_rsocial_nome'
      
        '         when (tb_guias.pev_cliente = tb_guias.pev_dependente) t' +
        'hen tb_cliente.cli_rsocial_nome'
      
        '                                                               e' +
        'lse tb_dependente.dep_nome'
      '    end'
      'order by 1'
      '')
    Left = 88
    Top = 344
    ParamData = <
      item
        Name = 'PEV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_PV_NOMEPEV_PACIENTE: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Paciente'
      FieldName = 'PEV_PACIENTE'
      Origin = 'PEV_PACIENTE'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsPESQUISA_PV_NOME: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_PV_NOME
    Left = 88
    Top = 391
  end
end
