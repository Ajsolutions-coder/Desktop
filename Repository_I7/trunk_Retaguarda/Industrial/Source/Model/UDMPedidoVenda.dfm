object DMPedidoVenda: TDMPedidoVenda
  Height = 930
  Width = 1365
  object fdtrnsPedidoVenda: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 88
    Top = 24
  end
  object fdqryLISTA_PEDIDO_JUNTAR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_pedido_venda.pev_empresa,'
      '    tb_pedido_venda.pev_selecionado, '
      '    tb_pedido_venda.pev_id,'
      '    tb_pedido_venda.pev_natureza_operacao,'
      '    tb_pedido_venda.pev_classificacao,'
      '    tb_pedido_venda.pev_dt_emissao,'
      '    tb_pedido_venda.pev_dt_cancelamento,'
      '    tb_pedido_venda.pev_cliente,'
      '    tb_pedido_venda.pev_endereco_entrega,'
      '    tb_pedido_venda.pev_endereco_cobranca,'
      '    tb_pedido_venda.pev_vendedor,'
      '    tb_pedido_venda.pev_supervisor,'
      '    tb_pedido_venda.pev_obs_nota,'
      '    tb_pedido_venda.pev_observacao,'
      '    tb_pedido_venda.pev_dt_lancamento,'
      '    tb_pedido_venda.pev_usuario,'
      '    tb_pedido_venda.pev_sub_total,'
      '    tb_pedido_venda.pev_saldo_flex,'
      '    tb_pedido_venda.pev_valor_total,'
      '    tb_pedido_venda.pev_total_geral,'
      '    tb_pedido_venda.pev_valor_ipi,'
      '    tb_pedido_venda.pev_valor_st,'
      '    tb_pedido_venda.pev_valor_desconto,'
      '    tb_pedido_venda.pev_valor_acrescimo,'
      '    tb_pedido_venda.pev_valor_imposto,'
      '    tb_pedido_venda.pev_status,'
      '    tb_pedido_venda.pev_forma_pagamento,'
      '    tb_pedido_venda.pev_qtde_itens,'
      '    tb_pedido_venda.pev_valor_comissao,'
      '    tb_pedido_venda.pev_cod_ped_cliente,'
      '    tb_pedido_venda.pev_cod_ped_vendedor,'
      '    tb_pedido_venda.pev_dt_faturamento,'
      '    tb_pedido_venda.pev_dt_saida,'
      '    tb_pedido_venda.pev_dt_entrega,'
      '    tb_pedido_venda.pev_ajuste,'
      '    tb_pedido_venda.pev_comissao,'
      '    tb_pedido_venda.pev_tipo_frete,'
      '    tb_pedido_venda.pev_transportador,'
      '    tb_pedido_venda.pev_destacar_transp,'
      '    tb_pedido_venda.pev_volume,'
      '    tb_pedido_venda.pev_mensagem_alerta,'
      '    tb_pedido_venda.pev_limite_credito,'
      '    tb_pedido_venda.pev_limite_disponivel,'
      '    tb_pedido_venda.pev_limite_utilizado,'
      '    tb_pedido_venda.pev_total_nota,'
      '    tb_pedido_venda.pev_nota_fiscal,'
      '    tb_pedido_venda.pev_recepcao_pedido,'
      '    tb_pedido_venda.pev_valor_receber_avista,'
      '    tb_pedido_venda.pev_valor_receber_aprazo,'
      '    tb_pedido_venda.pev_valor_recebido_dinheiro,'
      '    tb_pedido_venda.pev_valor_recebido_cartao,'
      '    tb_pedido_venda.pev_valor_recebido_cheque,'
      '    tb_pedido_venda.pev_valor_recebido_credito,'
      '    tb_pedido_venda.pev_valor_custo_medio,'
      '    tb_pedido_venda.pev_tabela_preco,'
      
        '    coalesce(tb_pedido_venda.pev_acresc_desc_nf, '#39'N'#39') as pev_acr' +
        'esc_desc_nf,'
      
        '    coalesce(tb_pedido_venda.pev_tipo_desconto, '#39'V'#39') as pev_tipo' +
        '_desconto,'
      '    coalesce(tb_pedido_venda.pev_desconto, 0) as pev_desconto,'
      '    tb_pedido_venda.pev_valor_desc_rat,    '
      '    tb_pedido_venda.pev_peso_bruto,'
      '    tb_pedido_venda.pev_peso_liquido,'
      '    tb_pedido_venda.pev_metragem_cubica,'
      '    tb_pedido_venda.pev_conferente,'
      '    tb_pedido_venda.pev_embalador,'
      '    tb_pedido_venda.pev_valor_total_recebido,'
      '    tb_pedido_venda.pev_pedido_tablet,'
      '    tb_pedido_venda.pev_carga,'
      '    tb_pedido_venda.pev_carga_ordem,'
      '    tb_pedido_venda.pev_placa,'
      '    tb_pedido_venda.pev_placa_uf,'
      '    tb_pedido_venda.pev_rntrc,'
      '    tb_pedido_venda.pev_caixa,'
      '    tb_pedido_venda.pev_ordem_servico,'
      '    tb_pedido_venda.pev_usuario_liberacao,'
      '    tb_pedido_venda.pev_dt_liberacao,'
      '    tb_pedido_venda.pev_senha_liberacao,'
      '    tb_pedido_venda.pev_desp_acessoria,'
      
        '    coalesce(tb_pedido_venda.pev_tipo_acrescimo, '#39'V'#39') as pev_tip' +
        'o_acrescimo,'
      '    coalesce(tb_pedido_venda.pev_acrescimo, 0) as pev_acrescimo,'
      '    tb_pedido_venda.pev_preco_venda_custo,'
      '    tb_pedido_venda.pev_calculo_dollar_net,'
      
        '    coalesce(tb_pedido_venda.pev_tributa_icms, '#39'S'#39') as pev_tribu' +
        'ta_icms,'
      
        '    coalesce(tb_pedido_venda.pev_tributa_ipi, '#39'S'#39') as pev_tribut' +
        'a_ipi,'
      '    tb_pedido_venda.pev_nr_parcelas,'
      '    tb_pedido_venda.pev_alterar_volume,'
      '    tb_pedido_venda.pev_redespacho,'
      '    tb_pedido_venda.pev_tipo_frete_red,'
      '    tb_pedido_venda.pev_plano_contas,'
      '    tb_pedido_venda.pev_dias_descarga,'
      '    tb_pedido_venda.pev_comissao_supervisor,'
      '    tb_pedido_venda.pev_valor_comissao_supervisor,'
      '    tb_pedido_venda.pev_pedidos_cliente,'
      '    tb_pedido_venda.pev_pedidos_vendedor,'
      '    tb_pedido_venda.pev_pedido_unificado,'
      '    tb_forma_pagto.fpg_descricao,'
      '    tb_vendedor.vdr_rsocial_nome,'
      '    supervisor.vdr_fantasia_apelido as sup_rsocial_nome,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_natureza_operacao.nop_descricao,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_regiao.reg_id, '
      '    tb_cidade.cid_nome,'
      '    tb_regiao.reg_descricao,'
      '    tb_classificacao.cla_descricao'
      'from tb_pedido_venda'
      
        '   left outer join tb_cliente on (tb_pedido_venda.pev_cliente = ' +
        'tb_cliente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regi' +
        'ao.reg_id)'
      
        '   left outer join tb_vendedor on (tb_pedido_venda.pev_vendedor ' +
        '= tb_vendedor.vdr_id)'
      
        '   left outer join tb_vendedor supervisor on (tb_pedido_venda.pe' +
        'v_supervisor = supervisor.vdr_id)'
      
        '   left outer join tb_forma_pagto on (tb_pedido_venda.pev_forma_' +
        'pagamento = tb_forma_pagto.fpg_id)'
      
        '   left outer join tb_natureza_operacao on (tb_pedido_venda.pev_' +
        'natureza_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_nota_fiscal on (tb_pedido_venda.pev_empres' +
        'a = tb_nota_fiscal.nf_empresa) and (tb_pedido_venda.pev_nota_fis' +
        'cal = tb_nota_fiscal.nf_id)'
      
        '   left outer join tb_classificacao on (tb_pedido_venda.pev_clas' +
        'sificacao = tb_classificacao.cla_id)'
      'where '
      '   ('
      '      (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '   and '
      '      (tb_pedido_venda.pev_cliente = :pev_cliente)'
      '   and '
      '      (tb_pedido_venda.pev_status = '#39'A'#39')'
      '   )'
      'order by tb_pedido_venda.pev_id desc')
    Left = 88
    Top = 703
    ParamData = <
      item
        Name = 'PEV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PEV_CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PEDIDO_JUNTARPEV_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'PEV_SELECIONADO'
      Origin = 'PEV_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_EMPRESA: TIntegerField
      FieldName = 'PEV_EMPRESA'
      Origin = 'PEV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PEV_STATUS'
      Origin = 'PEV_STATUS'
      Required = True
      Size = 1
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PEV_ID'
      Origin = 'PEV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_DT_EMISSAO: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'PEV_DT_EMISSAO'
      Origin = 'PEV_DT_EMISSAO'
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'PEV_CLIENTE'
      Origin = 'PEV_CLIENTE'
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_VENDEDOR: TIntegerField
      DisplayLabel = 'Vendedor'
      FieldName = 'PEV_VENDEDOR'
      Origin = 'PEV_VENDEDOR'
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'PEV_DT_LANCAMENTO'
      Origin = 'PEV_DT_LANCAMENTO'
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'PEV_USUARIO'
      Origin = 'PEV_USUARIO'
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'PEV_SUB_TOTAL'
      Origin = 'PEV_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Pedido'
      FieldName = 'PEV_VALOR_TOTAL'
      Origin = 'PEV_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'PEV_VALOR_DESCONTO'
      Origin = 'PEV_VALOR_DESCONTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Valor Acr'#233'scimo'
      FieldName = 'PEV_VALOR_ACRESCIMO'
      Origin = 'PEV_VALOR_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_FORMA_PAGAMENTO: TIntegerField
      DisplayLabel = 'Forma Pagto'
      FieldName = 'PEV_FORMA_PAGAMENTO'
      Origin = 'PEV_FORMA_PAGAMENTO'
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_QTDE_ITENS: TIntegerField
      DisplayLabel = 'Qtde Itens'
      FieldName = 'PEV_QTDE_ITENS'
      Origin = 'PEV_QTDE_ITENS'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_VALOR_COMISSAO: TBCDField
      DisplayLabel = 'Valor Comiss'#227'o'
      FieldName = 'PEV_VALOR_COMISSAO'
      Origin = 'PEV_VALOR_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_COD_PED_CLIENTE: TStringField
      DisplayLabel = 'C'#243'd. Pedido Cliente'
      FieldName = 'PEV_COD_PED_CLIENTE'
      Origin = 'PEV_COD_PED_CLIENTE'
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_COD_PED_VENDEDOR: TStringField
      DisplayLabel = 'C'#243'd. Pedido Vendedor'
      FieldName = 'PEV_COD_PED_VENDEDOR'
      Origin = 'PEV_COD_PED_VENDEDOR'
    end
    object fdqryLISTA_PEDIDO_JUNTARFPG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Forma Pagamento'
      FieldName = 'FPG_DESCRICAO'
      Origin = 'FPG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_JUNTARVDR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome Vendedor'
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_JUNTARCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome do Cliente'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_NATUREZA_OPERACAO: TIntegerField
      DisplayLabel = 'Nat.Op'
      FieldName = 'PEV_NATUREZA_OPERACAO'
      Origin = 'PEV_NATUREZA_OPERACAO'
    end
    object fdqryLISTA_PEDIDO_JUNTARNOP_DESCRICAO: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Natureza Opera'#231#227'o'
      FieldName = 'NOP_DESCRICAO'
      Origin = 'NOP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_NOTA_FISCAL: TIntegerField
      DisplayLabel = 'Nota Fiscal'
      FieldName = 'PEV_NOTA_FISCAL'
      Origin = 'PEV_NOTA_FISCAL'
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_CONFERENTE: TIntegerField
      FieldName = 'PEV_CONFERENTE'
      Origin = 'PEV_CONFERENTE'
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_EMBALADOR: TIntegerField
      FieldName = 'PEV_EMBALADOR'
      Origin = 'PEV_EMBALADOR'
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_PEDIDO_TABLET: TIntegerField
      DisplayLabel = 'Pedido Tablet'
      FieldName = 'PEV_PEDIDO_TABLET'
      Origin = 'PEV_PEDIDO_TABLET'
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_DT_ENTREGA: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Entrega'
      FieldName = 'PEV_DT_ENTREGA'
      Origin = 'PEV_DT_ENTREGA'
    end
    object fdqryLISTA_PEDIDO_JUNTARNF_NUMERO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nr Nota Fiscal'
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_DT_FATURAMENTO: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Faturamento'
      FieldName = 'PEV_DT_FATURAMENTO'
      Origin = 'PEV_DT_FATURAMENTO'
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_CAIXA: TIntegerField
      DisplayLabel = 'Caixa'
      FieldName = 'PEV_CAIXA'
      Origin = 'PEV_CAIXA'
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_CARGA: TIntegerField
      DisplayLabel = 'Carga'
      FieldName = 'PEV_CARGA'
      Origin = 'PEV_CARGA'
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_DT_CANCELAMENTO: TDateField
      DisplayLabel = 'Dt. Cancelamento'
      FieldName = 'PEV_DT_CANCELAMENTO'
      Origin = 'PEV_DT_CANCELAMENTO'
    end
    object fdqryLISTA_PEDIDO_JUNTARREG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Regi'#227'o'
      FieldName = 'REG_DESCRICAO'
      Origin = 'REG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_JUNTARREG_ID: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Regi'#227'o'
      FieldName = 'REG_ID'
      Origin = 'REG_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_TIPO_ACRESCIMO: TStringField
      DisplayLabel = 'Tipo de Acr'#233'scimo'
      FieldName = 'PEV_TIPO_ACRESCIMO'
      Origin = 'PEV_TIPO_ACRESCIMO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_ACRESCIMO: TBCDField
      DisplayLabel = 'Acr'#233'scimo'
      FieldName = 'PEV_ACRESCIMO'
      Origin = 'PEV_ACRESCIMO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_SALDO_FLEX: TBCDField
      DisplayLabel = 'Saldo Flex'
      FieldName = 'PEV_SALDO_FLEX'
      Origin = 'PEV_SALDO_FLEX'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_DESP_ACESSORIA: TBCDField
      DisplayLabel = 'Desp. Acess'#243'ria'
      FieldName = 'PEV_DESP_ACESSORIA'
      Origin = 'PEV_DESP_ACESSORIA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_JUNTARCID_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cidade'
      DisplayWidth = 40
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_AJUSTE: TBCDField
      DisplayLabel = 'Ajuste'
      FieldName = 'PEV_AJUSTE'
      Origin = 'PEV_AJUSTE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_COMISSAO: TBCDField
      DisplayLabel = 'Comiss'#227'o'
      FieldName = 'PEV_COMISSAO'
      Origin = 'PEV_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_TIPO_FRETE: TIntegerField
      DisplayLabel = 'Tipo Frete'
      FieldName = 'PEV_TIPO_FRETE'
      Origin = 'PEV_TIPO_FRETE'
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_TRANSPORTADOR: TIntegerField
      DisplayLabel = 'Transportador'
      FieldName = 'PEV_TRANSPORTADOR'
      Origin = 'PEV_TRANSPORTADOR'
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_DESTACAR_TRANSP: TStringField
      DisplayLabel = 'Destacar Transp.'
      FieldName = 'PEV_DESTACAR_TRANSP'
      Origin = 'PEV_DESTACAR_TRANSP'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_LIMITE_CREDITO: TBCDField
      DisplayLabel = 'Limite Cr'#233'dito'
      FieldName = 'PEV_LIMITE_CREDITO'
      Origin = 'PEV_LIMITE_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_LIMITE_DISPONIVEL: TBCDField
      DisplayLabel = 'Limite Dispon'#237'vel'
      FieldName = 'PEV_LIMITE_DISPONIVEL'
      Origin = 'PEV_LIMITE_DISPONIVEL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_LIMITE_UTILIZADO: TBCDField
      DisplayLabel = 'Limite Utilizado'
      FieldName = 'PEV_LIMITE_UTILIZADO'
      Origin = 'PEV_LIMITE_UTILIZADO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_DT_SAIDA: TDateField
      DisplayLabel = 'Dt Sa'#237'da'
      FieldName = 'PEV_DT_SAIDA'
      Origin = 'PEV_DT_SAIDA'
      DisplayFormat = ',0.00'
      EditMask = ',0.00'
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_PESO_LIQUIDO: TBCDField
      DisplayLabel = 'Peso L'#237'quido'
      FieldName = 'PEV_PESO_LIQUIDO'
      Origin = 'PEV_PESO_LIQUIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'PEV_PESO_BRUTO'
      Origin = 'PEV_PESO_BRUTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_METRAGEM_CUBICA: TBCDField
      DisplayLabel = 'Metragem C'#250'bica'
      FieldName = 'PEV_METRAGEM_CUBICA'
      Origin = 'PEV_METRAGEM_CUBICA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_VOLUME: TIntegerField
      DisplayLabel = 'Volume'
      FieldName = 'PEV_VOLUME'
      Origin = 'PEV_VOLUME'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_TOTAL_NOTA: TBCDField
      DisplayLabel = 'Total Nota'
      FieldName = 'PEV_TOTAL_NOTA'
      Origin = 'PEV_TOTAL_NOTA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_RECEPCAO_PEDIDO: TIntegerField
      DisplayLabel = 'Recep'#231#227'o Pedido'
      FieldName = 'PEV_RECEPCAO_PEDIDO'
      Origin = 'PEV_RECEPCAO_PEDIDO'
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_VALOR_RECEBER_AVISTA: TBCDField
      DisplayLabel = 'Valor '#224' Vista'
      FieldName = 'PEV_VALOR_RECEBER_AVISTA'
      Origin = 'PEV_VALOR_RECEBER_AVISTA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_VALOR_RECEBER_APRAZO: TBCDField
      DisplayLabel = 'Receber '#224' Prazo'
      FieldName = 'PEV_VALOR_RECEBER_APRAZO'
      Origin = 'PEV_VALOR_RECEBER_APRAZO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_VALOR_RECEBIDO_DINHEIRO: TBCDField
      DisplayLabel = 'Recebido Dinheiro'
      FieldName = 'PEV_VALOR_RECEBIDO_DINHEIRO'
      Origin = 'PEV_VALOR_RECEBIDO_DINHEIRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_VALOR_RECEBIDO_CARTAO: TBCDField
      DisplayLabel = 'Recebido Cart'#227'o'
      FieldName = 'PEV_VALOR_RECEBIDO_CARTAO'
      Origin = 'PEV_VALOR_RECEBIDO_CARTAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_VALOR_RECEBIDO_CHEQUE: TBCDField
      DisplayLabel = 'Recebido Cheque'
      FieldName = 'PEV_VALOR_RECEBIDO_CHEQUE'
      Origin = 'PEV_VALOR_RECEBIDO_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_VALOR_RECEBIDO_CREDITO: TBCDField
      DisplayLabel = 'Recebido Cr'#233'dito'
      FieldName = 'PEV_VALOR_RECEBIDO_CREDITO'
      Origin = 'PEV_VALOR_RECEBIDO_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_VALOR_TOTAL_RECEBIDO: TBCDField
      DisplayLabel = 'Total Recebido'
      FieldName = 'PEV_VALOR_TOTAL_RECEBIDO'
      Origin = 'PEV_VALOR_TOTAL_RECEBIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_VALOR_IMPOSTO: TBCDField
      DisplayLabel = 'Valor Imposto'
      FieldName = 'PEV_VALOR_IMPOSTO'
      Origin = 'PEV_VALOR_IMPOSTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_TABELA_PRECO: TIntegerField
      DisplayLabel = 'Tabela Pre'#231'o'
      FieldName = 'PEV_TABELA_PRECO'
      Origin = 'PEV_TABELA_PRECO'
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_ACRESC_DESC_NF: TStringField
      DisplayLabel = 'Acresc.Desc. NF'
      FieldName = 'PEV_ACRESC_DESC_NF'
      Origin = 'PEV_ACRESC_DESC_NF'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_VALOR_CUSTO_MEDIO: TBCDField
      DisplayLabel = 'Custo M'#233'dio'
      FieldName = 'PEV_VALOR_CUSTO_MEDIO'
      Origin = 'PEV_VALOR_CUSTO_MEDIO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_TIPO_DESCONTO: TStringField
      DisplayLabel = 'Tipo Desconto'
      FieldName = 'PEV_TIPO_DESCONTO'
      Origin = 'PEV_TIPO_DESCONTO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'PEV_DESCONTO'
      Origin = 'PEV_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_VALOR_DESC_RAT: TBCDField
      DisplayLabel = 'Valor Desc. Rat'
      FieldName = 'PEV_VALOR_DESC_RAT'
      Origin = 'PEV_VALOR_DESC_RAT'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_PLACA: TStringField
      DisplayLabel = 'Placa'
      FieldName = 'PEV_PLACA'
      Origin = 'PEV_PLACA'
      Size = 8
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_PLACA_UF: TStringField
      DisplayLabel = 'Placa UF'
      FieldName = 'PEV_PLACA_UF'
      Origin = 'PEV_PLACA_UF'
      Size = 2
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_RNTRC: TStringField
      DisplayLabel = 'RNTRC'
      FieldName = 'PEV_RNTRC'
      Origin = 'PEV_RNTRC'
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_CARGA_ORDEM: TIntegerField
      DisplayLabel = 'Ordem Carga'
      FieldName = 'PEV_CARGA_ORDEM'
      Origin = 'PEV_CARGA_ORDEM'
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_USUARIO_LIBERACAO: TIntegerField
      DisplayLabel = 'Usu'#225'rio Libera'#231#227'o'
      FieldName = 'PEV_USUARIO_LIBERACAO'
      Origin = 'PEV_USUARIO_LIBERACAO'
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_DT_LIBERACAO: TSQLTimeStampField
      DisplayLabel = 'Dt. Libera'#231#227'o'
      FieldName = 'PEV_DT_LIBERACAO'
      Origin = 'PEV_DT_LIBERACAO'
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_PRECO_VENDA_CUSTO: TStringField
      FieldName = 'PEV_PRECO_VENDA_CUSTO'
      Origin = 'PEV_PRECO_VENDA_CUSTO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_CALCULO_DOLLAR_NET: TStringField
      DisplayLabel = 'Dollar Net'
      FieldName = 'PEV_CALCULO_DOLLAR_NET'
      Origin = 'PEV_CALCULO_DOLLAR_NET'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'PEV_OBSERVACAO'
      Origin = 'PEV_OBSERVACAO'
      Size = 2000
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_TOTAL_GERAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'PEV_TOTAL_GERAL'
      Origin = 'PEV_TOTAL_GERAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_VALOR_IPI: TBCDField
      DisplayLabel = 'Valor IPI'
      FieldName = 'PEV_VALOR_IPI'
      Origin = 'PEV_VALOR_IPI'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_VALOR_ST: TBCDField
      DisplayLabel = 'Valor ST'
      FieldName = 'PEV_VALOR_ST'
      Origin = 'PEV_VALOR_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_ORDEM_SERVICO: TIntegerField
      FieldName = 'PEV_ORDEM_SERVICO'
      Origin = 'PEV_ORDEM_SERVICO'
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_SENHA_LIBERACAO: TIntegerField
      FieldName = 'PEV_SENHA_LIBERACAO'
      Origin = 'PEV_SENHA_LIBERACAO'
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_CLASSIFICACAO: TIntegerField
      DisplayLabel = 'C'#243'd. Classifica'#231#227'o'
      FieldName = 'PEV_CLASSIFICACAO'
      Origin = 'PEV_CLASSIFICACAO'
    end
    object fdqryLISTA_PEDIDO_JUNTARCLA_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Classifica'#231#227'o'
      FieldName = 'CLA_DESCRICAO'
      Origin = 'CLA_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_SUPERVISOR: TIntegerField
      DisplayLabel = 'Supervisor'
      FieldName = 'PEV_SUPERVISOR'
      Origin = 'PEV_SUPERVISOR'
    end
    object fdqryLISTA_PEDIDO_JUNTARSUP_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Supervisor'
      FieldName = 'SUP_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_PLANO_CONTAS: TIntegerField
      FieldName = 'PEV_PLANO_CONTAS'
      Origin = 'PEV_PLANO_CONTAS'
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_ENDERECO_ENTREGA: TIntegerField
      FieldName = 'PEV_ENDERECO_ENTREGA'
      Origin = 'PEV_ENDERECO_ENTREGA'
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_ENDERECO_COBRANCA: TIntegerField
      FieldName = 'PEV_ENDERECO_COBRANCA'
      Origin = 'PEV_ENDERECO_COBRANCA'
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_OBS_NOTA: TStringField
      FieldName = 'PEV_OBS_NOTA'
      Origin = 'PEV_OBS_NOTA'
      Size = 2000
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_MENSAGEM_ALERTA: TBlobField
      FieldName = 'PEV_MENSAGEM_ALERTA'
      Origin = 'PEV_MENSAGEM_ALERTA'
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_TRIBUTA_ICMS: TStringField
      FieldName = 'PEV_TRIBUTA_ICMS'
      Origin = 'PEV_TRIBUTA_ICMS'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_TRIBUTA_IPI: TStringField
      FieldName = 'PEV_TRIBUTA_IPI'
      Origin = 'PEV_TRIBUTA_IPI'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_NR_PARCELAS: TIntegerField
      FieldName = 'PEV_NR_PARCELAS'
      Origin = 'PEV_NR_PARCELAS'
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_ALTERAR_VOLUME: TStringField
      FieldName = 'PEV_ALTERAR_VOLUME'
      Origin = 'PEV_ALTERAR_VOLUME'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_PEDIDO_UNIFICADO: TIntegerField
      DisplayLabel = 'Pedido Unificado'
      FieldName = 'PEV_PEDIDO_UNIFICADO'
      Origin = 'PEV_PEDIDO_UNIFICADO'
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_REDESPACHO: TIntegerField
      FieldName = 'PEV_REDESPACHO'
      Origin = 'PEV_REDESPACHO'
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_TIPO_FRETE_RED: TIntegerField
      FieldName = 'PEV_TIPO_FRETE_RED'
      Origin = 'PEV_TIPO_FRETE_RED'
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_DIAS_DESCARGA: TIntegerField
      FieldName = 'PEV_DIAS_DESCARGA'
      Origin = 'PEV_DIAS_DESCARGA'
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_COMISSAO_SUPERVISOR: TBCDField
      FieldName = 'PEV_COMISSAO_SUPERVISOR'
      Origin = 'PEV_COMISSAO_SUPERVISOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_VALOR_COMISSAO_SUPERVISOR: TBCDField
      FieldName = 'PEV_VALOR_COMISSAO_SUPERVISOR'
      Origin = 'PEV_VALOR_COMISSAO_SUPERVISOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_PEDIDOS_CLIENTE: TStringField
      FieldName = 'PEV_PEDIDOS_CLIENTE'
      Origin = 'PEV_PEDIDOS_CLIENTE'
      Size = 200
    end
    object fdqryLISTA_PEDIDO_JUNTARPEV_PEDIDOS_VENDEDOR: TStringField
      FieldName = 'PEV_PEDIDOS_VENDEDOR'
      Origin = 'PEV_PEDIDOS_VENDEDOR'
      Size = 200
    end
  end
  object fdqryTB_PEDIDO_VENDA: TFDQuery
    OnCalcFields = fdqryTB_PEDIDO_VENDACalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_pedido_venda.pev_empresa,'
      '    tb_pedido_venda.pev_id,'
      '    tb_pedido_venda.pev_natureza_operacao,'
      '    tb_pedido_venda.pev_classificacao,'
      '    tb_pedido_venda.pev_dt_emissao,'
      '    tb_pedido_venda.pev_dt_cancelamento,'
      '    tb_pedido_venda.pev_dt_cotacao,'
      '    tb_pedido_venda.pev_cliente,'
      '    tb_pedido_venda.pev_endereco_entrega,'
      '    tb_pedido_venda.pev_endereco_cobranca,'
      '    tb_pedido_venda.pev_vendedor,'
      '    tb_pedido_venda.pev_supervisor,'
      '    tb_pedido_venda.pev_obs_nota,'
      '    tb_pedido_venda.pev_observacao,'
      '    tb_pedido_venda.pev_dt_lancamento,'
      '    tb_pedido_venda.pev_usuario,'
      '    tb_pedido_venda.pev_sub_total,'
      '    tb_pedido_venda.pev_saldo_flex,'
      '    tb_pedido_venda.pev_valor_total,'
      '    tb_pedido_venda.pev_total_geral,'
      '    tb_pedido_venda.pev_valor_ipi,'
      '    tb_pedido_venda.pev_valor_st,'
      '    tb_pedido_venda.pev_valor_desconto,'
      '    tb_pedido_venda.pev_valor_acrescimo,'
      '    tb_pedido_venda.pev_valor_imposto,'
      '    tb_pedido_venda.pev_status,'
      '    tb_pedido_venda.pev_forma_pagamento,'
      '    tb_pedido_venda.pev_qtde_itens,'
      '    tb_pedido_venda.pev_valor_comissao,'
      '    tb_pedido_venda.pev_cod_ped_cliente,'
      '    tb_pedido_venda.pev_cod_ped_vendedor,'
      '    tb_pedido_venda.pev_dt_faturamento,'
      '    tb_pedido_venda.pev_dt_saida,'
      '    tb_pedido_venda.pev_dt_entrega,'
      '    tb_pedido_venda.pev_ajuste,'
      '    tb_pedido_venda.pev_comissao,'
      '    tb_pedido_venda.pev_tipo_frete,'
      '    tb_pedido_venda.pev_transportador,'
      '    tb_pedido_venda.pev_destacar_transp,'
      '    tb_pedido_venda.pev_volume,'
      '    tb_pedido_venda.pev_mensagem_alerta,'
      '    tb_pedido_venda.pev_limite_credito,'
      '    tb_pedido_venda.pev_limite_disponivel,'
      '    tb_pedido_venda.pev_limite_utilizado,'
      '    tb_pedido_venda.pev_total_nota,'
      '    tb_pedido_venda.pev_nota_fiscal,'
      '    tb_pedido_venda.pev_recepcao_pedido,'
      '    tb_pedido_venda.pev_valor_receber_avista,'
      '    tb_pedido_venda.pev_valor_receber_aprazo,'
      '    tb_pedido_venda.pev_valor_recebido_dinheiro,'
      '    tb_pedido_venda.pev_valor_recebido_cartao,'
      '    tb_pedido_venda.pev_valor_recebido_cheque,'
      '    tb_pedido_venda.pev_valor_recebido_credito,'
      '    tb_pedido_venda.pev_valor_custo_medio,'
      '    tb_pedido_venda.pev_tabela_preco,'
      '    tb_pedido_venda.pev_acresc_desc_nf,'
      '    tb_pedido_venda.pev_tipo_desconto,'
      '    tb_pedido_venda.pev_desconto,'
      '    tb_pedido_venda.pev_valor_desc_rat,    '
      '    tb_pedido_venda.pev_peso_bruto,'
      '    tb_pedido_venda.pev_peso_liquido,'
      '    tb_pedido_venda.pev_metragem_cubica,'
      '    tb_pedido_venda.pev_conferente,'
      '    tb_pedido_venda.pev_embalador,'
      '    tb_pedido_venda.pev_valor_total_recebido,'
      '    tb_pedido_venda.pev_pedido_tablet,'
      '    tb_pedido_venda.pev_carga,'
      '    tb_pedido_venda.pev_carga_ordem,'
      '    tb_pedido_venda.pev_placa,'
      '    tb_pedido_venda.pev_placa_uf,'
      '    tb_pedido_venda.pev_rntrc,'
      '    tb_pedido_venda.pev_caixa,'
      '    tb_pedido_venda.pev_ordem_servico,'
      '    tb_pedido_venda.pev_usuario_liberacao,'
      '    tb_pedido_venda.pev_dt_liberacao,'
      '    tb_pedido_venda.pev_senha_liberacao,'
      '    tb_pedido_venda.pev_desp_acessoria,'
      '    tb_pedido_venda.pev_tipo_acrescimo,'
      '    tb_pedido_venda.pev_acrescimo,'
      '    tb_pedido_venda.pev_preco_venda_custo,'
      '    tb_pedido_venda.pev_calculo_dollar_net,'
      '    tb_pedido_venda.pev_tributa_icms,'
      '    tb_pedido_venda.pev_tributa_ipi,'
      '    tb_pedido_venda.pev_nr_parcelas,'
      '    tb_pedido_venda.pev_alterar_volume,'
      '    tb_pedido_venda.pev_redespacho,'
      '    tb_pedido_venda.pev_tipo_frete_red,'
      '    tb_pedido_venda.pev_plano_contas,'
      '    tb_pedido_venda.pev_dias_descarga,'
      '    tb_pedido_venda.pev_comissao_supervisor,'
      '    tb_pedido_venda.pev_valor_comissao_supervisor,'
      '    tb_pedido_venda.pev_pedidos_cliente,'
      '    tb_pedido_venda.pev_pedidos_vendedor,'
      '    tb_pedido_venda.pev_pedido_unificado,'
      '    tb_pedido_venda.pev_valor_desp_frete,'
      '    tb_pedido_venda.pev_despesas_frete,'
      '    tb_pedido_venda.pev_tipo_dollar_net,    '
      '    tb_pedido_venda.pev_valor_dollar_net'
      'from tb_pedido_venda'
      'where '
      '   ('
      '      (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '   and '
      '      (tb_pedido_venda.pev_id = :pev_id)'
      '   )')
    Left = 264
    Top = 71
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
    object fdqryTB_PEDIDO_VENDAFC_VALOR_TOTAL: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_TOTAL'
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
    object fdqryTB_PEDIDO_VENDAFC_VALOR_IPI: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_IPI'
    end
    object fdqryTB_PEDIDO_VENDAFC_VALOR_ST: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_ST'
    end
    object fdqryTB_PEDIDO_VENDAFC_TOTAL_GERAL: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_GERAL'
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
    object fdqryTB_PEDIDO_VENDAPEV_NATUREZA_OPERACAO: TIntegerField
      FieldName = 'PEV_NATUREZA_OPERACAO'
      Origin = 'PEV_NATUREZA_OPERACAO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_CLASSIFICACAO: TIntegerField
      FieldName = 'PEV_CLASSIFICACAO'
      Origin = 'PEV_CLASSIFICACAO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_DT_EMISSAO: TDateField
      FieldName = 'PEV_DT_EMISSAO'
      Origin = 'PEV_DT_EMISSAO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_DT_CANCELAMENTO: TDateField
      FieldName = 'PEV_DT_CANCELAMENTO'
      Origin = 'PEV_DT_CANCELAMENTO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_DT_COTACAO: TDateField
      Alignment = taCenter
      FieldName = 'PEV_DT_COTACAO'
      Origin = 'PEV_DT_COTACAO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_CLIENTE: TIntegerField
      FieldName = 'PEV_CLIENTE'
      Origin = 'PEV_CLIENTE'
    end
    object fdqryTB_PEDIDO_VENDAPEV_ENDERECO_ENTREGA: TIntegerField
      FieldName = 'PEV_ENDERECO_ENTREGA'
      Origin = 'PEV_ENDERECO_ENTREGA'
    end
    object fdqryTB_PEDIDO_VENDAPEV_ENDERECO_COBRANCA: TIntegerField
      FieldName = 'PEV_ENDERECO_COBRANCA'
      Origin = 'PEV_ENDERECO_COBRANCA'
    end
    object fdqryTB_PEDIDO_VENDAPEV_VENDEDOR: TIntegerField
      FieldName = 'PEV_VENDEDOR'
      Origin = 'PEV_VENDEDOR'
    end
    object fdqryTB_PEDIDO_VENDAPEV_SUPERVISOR: TIntegerField
      FieldName = 'PEV_SUPERVISOR'
      Origin = 'PEV_SUPERVISOR'
    end
    object fdqryTB_PEDIDO_VENDAPEV_OBS_NOTA: TStringField
      FieldName = 'PEV_OBS_NOTA'
      Origin = 'PEV_OBS_NOTA'
      Size = 2000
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
    object fdqryTB_PEDIDO_VENDAPEV_SALDO_FLEX: TBCDField
      FieldName = 'PEV_SALDO_FLEX'
      Origin = 'PEV_SALDO_FLEX'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL: TBCDField
      FieldName = 'PEV_VALOR_TOTAL'
      Origin = 'PEV_VALOR_TOTAL'
      Precision = 18
      Size = 2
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
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_IMPOSTO: TBCDField
      FieldName = 'PEV_VALOR_IMPOSTO'
      Origin = 'PEV_VALOR_IMPOSTO'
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
    object fdqryTB_PEDIDO_VENDAPEV_DT_SAIDA: TDateField
      FieldName = 'PEV_DT_SAIDA'
      Origin = 'PEV_DT_SAIDA'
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
    object fdqryTB_PEDIDO_VENDAPEV_DESTACAR_TRANSP: TStringField
      FieldName = 'PEV_DESTACAR_TRANSP'
      Origin = 'PEV_DESTACAR_TRANSP'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_VOLUME: TIntegerField
      FieldName = 'PEV_VOLUME'
      Origin = 'PEV_VOLUME'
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
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_CUSTO_MEDIO: TBCDField
      FieldName = 'PEV_VALOR_CUSTO_MEDIO'
      Origin = 'PEV_VALOR_CUSTO_MEDIO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_TABELA_PRECO: TIntegerField
      FieldName = 'PEV_TABELA_PRECO'
      Origin = 'PEV_TABELA_PRECO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_ACRESC_DESC_NF: TStringField
      FieldName = 'PEV_ACRESC_DESC_NF'
      Origin = 'PEV_ACRESC_DESC_NF'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_TIPO_DESCONTO: TStringField
      FieldName = 'PEV_TIPO_DESCONTO'
      Origin = 'PEV_TIPO_DESCONTO'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_DESCONTO: TBCDField
      FieldName = 'PEV_DESCONTO'
      Origin = 'PEV_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_DESC_RAT: TBCDField
      FieldName = 'PEV_VALOR_DESC_RAT'
      Origin = 'PEV_VALOR_DESC_RAT'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_PESO_BRUTO: TBCDField
      FieldName = 'PEV_PESO_BRUTO'
      Origin = 'PEV_PESO_BRUTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_PESO_LIQUIDO: TBCDField
      FieldName = 'PEV_PESO_LIQUIDO'
      Origin = 'PEV_PESO_LIQUIDO'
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
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL_RECEBIDO: TBCDField
      FieldName = 'PEV_VALOR_TOTAL_RECEBIDO'
      Origin = 'PEV_VALOR_TOTAL_RECEBIDO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_PEDIDO_TABLET: TIntegerField
      FieldName = 'PEV_PEDIDO_TABLET'
      Origin = 'PEV_PEDIDO_TABLET'
    end
    object fdqryTB_PEDIDO_VENDAPEV_CARGA: TIntegerField
      FieldName = 'PEV_CARGA'
      Origin = 'PEV_CARGA'
    end
    object fdqryTB_PEDIDO_VENDAPEV_CARGA_ORDEM: TIntegerField
      FieldName = 'PEV_CARGA_ORDEM'
      Origin = 'PEV_CARGA_ORDEM'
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
    object fdqryTB_PEDIDO_VENDAPEV_RNTRC: TStringField
      FieldName = 'PEV_RNTRC'
      Origin = 'PEV_RNTRC'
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
    object fdqryTB_PEDIDO_VENDAPEV_PRECO_VENDA_CUSTO: TStringField
      FieldName = 'PEV_PRECO_VENDA_CUSTO'
      Origin = 'PEV_PRECO_VENDA_CUSTO'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_CALCULO_DOLLAR_NET: TStringField
      FieldName = 'PEV_CALCULO_DOLLAR_NET'
      Origin = 'PEV_CALCULO_DOLLAR_NET'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_TRIBUTA_ICMS: TStringField
      FieldName = 'PEV_TRIBUTA_ICMS'
      Origin = 'PEV_TRIBUTA_ICMS'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_TRIBUTA_IPI: TStringField
      FieldName = 'PEV_TRIBUTA_IPI'
      Origin = 'PEV_TRIBUTA_IPI'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_NR_PARCELAS: TIntegerField
      FieldName = 'PEV_NR_PARCELAS'
      Origin = 'PEV_NR_PARCELAS'
    end
    object fdqryTB_PEDIDO_VENDAPEV_ALTERAR_VOLUME: TStringField
      FieldName = 'PEV_ALTERAR_VOLUME'
      Origin = 'PEV_ALTERAR_VOLUME'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_REDESPACHO: TIntegerField
      FieldName = 'PEV_REDESPACHO'
      Origin = 'PEV_REDESPACHO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_TIPO_FRETE_RED: TIntegerField
      FieldName = 'PEV_TIPO_FRETE_RED'
      Origin = 'PEV_TIPO_FRETE_RED'
    end
    object fdqryTB_PEDIDO_VENDAPEV_PLANO_CONTAS: TIntegerField
      FieldName = 'PEV_PLANO_CONTAS'
      Origin = 'PEV_PLANO_CONTAS'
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
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_DESP_FRETE: TBCDField
      FieldName = 'PEV_VALOR_DESP_FRETE'
      Origin = 'PEV_VALOR_DESP_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_DESPESAS_FRETE: TBCDField
      FieldName = 'PEV_DESPESAS_FRETE'
      Origin = 'PEV_DESPESAS_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_TIPO_DOLLAR_NET: TStringField
      FieldName = 'PEV_TIPO_DOLLAR_NET'
      Origin = 'PEV_TIPO_DOLLAR_NET'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_DOLLAR_NET: TBCDField
      FieldName = 'PEV_VALOR_DOLLAR_NET'
      Origin = 'PEV_VALOR_DOLLAR_NET'
      Precision = 18
    end
  end
  object dsLISTA_PEDIDO_JUNTAR: TDataSource
    DataSet = fdqryLISTA_PEDIDO_JUNTAR
    Left = 88
    Top = 749
  end
  object dsTB_PEDIDO_VENDA: TDataSource
    DataSet = fdqryTB_PEDIDO_VENDA
    Left = 264
    Top = 117
  end
  object fdqryLISTA_PEDIDO_VENDA_ITEM: TFDQuery
    OnCalcFields = fdqryLISTA_PEDIDO_VENDA_ITEMCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_qtde_caixa,'
      '    tb_produto.prd_referencia,'
      '    tb_pedido_venda_item.pevi_empresa,'
      '    tb_pedido_venda_item.pevi_pedido_venda,'
      '    tb_pedido_venda_item.pevi_sequencia,'
      '    tb_pedido_venda_item.pevi_produto,'
      '    tb_pedido_venda_item.pevi_quantidade,'
      '    tb_pedido_venda_item.pevi_un_venda,'
      '    tb_pedido_venda_item.pevi_valor_dollar_un,'
      '    tb_pedido_venda_item.pevi_valor_dollar,'
      '    tb_pedido_venda_item.pevi_dollar_atual,'
      '    tb_pedido_venda_item.pevi_tx_imp,'
      '    tb_pedido_venda_item.pevi_valor_unitario,'
      '    tb_pedido_venda_item.pevi_valor_desconto,'
      '    tb_pedido_venda_item.pevi_total_geral,'
      '    tb_pedido_venda_item.pevi_valor_total,'
      '    tb_pedido_venda_item.pevi_valor_acrescimo,'
      '    tb_pedido_venda_item.pevi_valor_frete,'
      '    tb_pedido_venda_item.pevi_qtde_estoque,'
      '    tb_pedido_venda_item.pevi_sub_total,'
      '    tb_pedido_venda_item.pevi_valor_comissao,'
      '    tb_pedido_venda_item.pevi_descricao,'
      '    tb_pedido_venda_item.pevi_desconto,'
      '    tb_pedido_venda_item.pevi_desc_rateado,'
      '    tb_pedido_venda_item.pevi_acrescimo,'
      '    tb_pedido_venda_item.pevi_acresc_rateado,'
      '    tb_pedido_venda_item.pevi_comissao,'
      '    tb_pedido_venda_item.pevi_ajuste,'
      '    tb_pedido_venda_item.pevi_frete,'
      '    tb_pedido_venda_item.pevi_fator_conversao,'
      '    tb_pedido_venda_item.pevi_qtde_conversao,'
      '    tb_pedido_venda_item.pevi_tipo_produto,'
      '    tb_pedido_venda_item.pevi_valor_unitario_nf,'
      '    tb_pedido_venda_item.pevi_valor_total_nf,'
      '    tb_pedido_venda_item.pevi_unitario_flex,'
      '    tb_pedido_venda_item.pevi_total_flex,'
      '    tb_pedido_venda_item.pevi_saldo_flex,'
      '    tb_pedido_venda_item.pevi_selecionado,'
      '    tb_pedido_venda_item.pevi_fator_volume,'
      '    tb_pedido_venda_item.pevi_volume,'
      '    tb_pedido_venda_item.pevi_volume_item,'
      '    tb_pedido_venda_item.pevi_peso_bruto,'
      '    tb_pedido_venda_item.pevi_peso_liquido,'
      '    tb_pedido_venda_item.pevi_metragem, '
      '    tb_pedido_venda_item.pevi_desp_acessoria,'
      '    tb_pedido_venda_item.pevi_quantidade_etiqueta,'
      '    tb_pedido_venda_item.pevi_quantidade_etiqueta_cx,'
      '    tb_pedido_venda_item.pevi_valor_comissao_supervisor,'
      '    tb_pedido_venda_item.pevi_pedido_origem,'
      '    tb_pedido_venda_item.pevi_pedido_cliente,'
      '    tb_pedido_venda_item.pevi_pedido_vendedor,'
      '    tb_prod_marca.pmar_descricao,'
      '    tb_prod_grupo.pgru_descricao,'
      
        '    (tb_produto.prd_estoque - cast(tb_pedido_venda_item.pevi_qtd' +
        'e_estoque as numeric(15, 4))) as estoque_reservado, '
      '    tb_produto.prd_estoque as estoque_produto,'
      '    tb_produto.prd_estoque_nf as estoque_nf,'
      '    tb_pedido_venda_item_nf.pvnf_descricao,'
      '    tb_pedido_venda_item_nf.pvnf_quantidade,'
      '    tb_pedido_venda_item_nf.pvnf_valor_unitario,'
      '    tb_pedido_venda_item_nf.pvnf_valor_sub_total,'
      '    tb_pedido_venda_item_nf.pvnf_valor_desconto,'
      '    tb_pedido_venda_item_nf.pvnf_valor_despesas,'
      '    tb_pedido_venda_item_nf.pvnf_valor_total,'
      '    tb_pedido_venda_item_nf.pvnf_cfop,'
      '    tb_pedido_venda_item_nf.pvnf_ncm,'
      '    tb_pedido_venda_item_nf.pvnf_valor_impostos,'
      '    tb_pedido_venda_item_nf.pvnf_icms_origem,'
      '    tb_pedido_venda_item_nf.pvnf_icms_csosn,'
      '    tb_pedido_venda_item_nf.pvnf_icms_cst,'
      '    tb_pedido_venda_item_nf.pvnf_icms_bc,'
      '    tb_pedido_venda_item_nf.pvnf_icms_valor,'
      '    tb_pedido_venda_item_nf.pvnf_icms_aliq,'
      '    tb_pedido_venda_item_nf.pvnf_icms_cred_aliq,'
      '    tb_pedido_venda_item_nf.pvnf_icms_cred_valor,'
      '    tb_pedido_venda_item_nf.pvnf_icms_st_bc,'
      '    tb_pedido_venda_item_nf.pvnf_icms_st_valor,'
      '    tb_pedido_venda_item_nf.pvnf_icms_st_aliq,'
      '    tb_pedido_venda_item_nf.pvnf_ipi_cst,'
      '    tb_pedido_venda_item_nf.pvnf_ipi_valor,'
      '    tb_pedido_venda_item_nf.pvnf_ipi_aliq,'
      '    tb_pedido_venda_item_nf.pvnf_ipi_enq,'
      '    tb_pedido_venda_item_nf.pvnf_pis_cst,'
      '    tb_pedido_venda_item_nf.pvnf_pis_bc,'
      '    tb_pedido_venda_item_nf.pvnf_pis_aliq,'
      '    tb_pedido_venda_item_nf.pvnf_pis_valor,'
      '    tb_pedido_venda_item_nf.pvnf_confins_cst,'
      '    tb_pedido_venda_item_nf.pvnf_confins_bc,'
      '    tb_pedido_venda_item_nf.pvnf_confins_aliq,'
      '    tb_pedido_venda_item_nf.pvnf_confins_valor,'
      '    tb_pedido_venda_item_nf.pvnf_icms_red_bc,'
      '    tb_pedido_venda_item_nf.pvnf_icms_mva,'
      '    tb_pedido_venda_item_nf.pvnf_icms_st_red_bc,'
      '    tb_pedido_venda_item_nf.pvnf_cest,'
      '    tb_pedido_venda_item_nf.pvnf_icms_aliq_uf_dest,'
      '    tb_pedido_venda_item_nf.pvnf_icms_partilha,'
      '    tb_pedido_venda_item_nf.pvnf_icms_valor_difal,'
      '    tb_pedido_venda_item_nf.pvnf_icms_valor_uf_dest,'
      '    tb_pedido_venda_item_nf.pvnf_icms_valor_uf_origem,'
      '    tb_pedido_venda_item_nf.pvnf_fcp_aliq,'
      '    tb_pedido_venda_item_nf.pvnf_fcp_valor,'
      '    tb_pedido_venda_item_nf.pvnf_icms_bc_uf_dest,'
      '    tb_pedido_venda_item_nf.pvnf_icms_aliq_inter,'
      '    tb_pedido_venda_item_nf.pvnf_confins_nat_rec,'
      '    tb_pedido_venda_item_nf.pvnf_pis_nat_rec,'
      '    tb_pedido_venda_item_nf.pvnf_ipi_bc,'
      '    tb_pedido_venda_item_nf.pvnf_codigo_fci,'
      '    tb_pedido_venda_item_nf.pvnf_conteudo_importacao'
      'from tb_pedido_venda_item'
      
        '   left outer join tb_produto on (tb_pedido_venda_item.pevi_empr' +
        'esa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_pro' +
        'duto = tb_produto.prd_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_marca = tb_p' +
        'rod_marca.pmar_id)'
      
        '   left outer join tb_prod_grupo on (tb_produto.prd_grupo = tb_p' +
        'rod_grupo.pgru_id)'
      
        '   left outer join tb_pedido_venda_item_nf on (tb_pedido_venda_i' +
        'tem.pevi_empresa = tb_pedido_venda_item_nf.pvnf_empresa) and (tb' +
        '_pedido_venda_item.pevi_pedido_venda = tb_pedido_venda_item_nf.p' +
        'vnf_pedido_venda) and (tb_pedido_venda_item.pevi_sequencia = tb_' +
        'pedido_venda_item_nf.pvnf_sequencia)'
      'where '
      '  ('
      '      (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)'
      '   and '
      
        '      (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_ven' +
        'da)'
      '   )'
      'order by tb_pedido_venda_item.pevi_sequencia desc')
    Left = 88
    Top = 165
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
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'PEVI_EMPRESA'
      Origin = 'PEVI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDA: TIntegerField
      DisplayLabel = 'Pedido de Venda'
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
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'PEVI_PRODUTO'
      Origin = 'PEVI_PRODUTO'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'PEVI_QUANTIDADE'
      Origin = 'PEVI_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_UN_VENDA: TStringField
      DisplayLabel = 'UN'
      FieldName = 'PEVI_UN_VENDA'
      Origin = 'PEVI_UN_VENDA'
      Size = 3
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO: TBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'PEVI_VALOR_UNITARIO'
      Origin = 'PEVI_VALOR_UNITARIO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'PEVI_VALOR_DESCONTO'
      Origin = 'PEVI_VALOR_DESCONTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_FRETE: TBCDField
      DisplayLabel = 'Valo Frete'
      FieldName = 'PEVI_VALOR_FRETE'
      Origin = 'PEVI_VALOR_FRETE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Pedido'
      FieldName = 'PEVI_VALOR_TOTAL'
      Origin = 'PEVI_VALOR_TOTAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_TOTAL_GERAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'PEVI_TOTAL_GERAL'
      Origin = 'PEVI_TOTAL_GERAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_AJUSTE: TBCDField
      DisplayLabel = 'Ajuste'
      FieldName = 'PEVI_AJUSTE'
      Origin = 'PEVI_AJUSTE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_QTDE_ESTOQUE: TFMTBCDField
      DisplayLabel = 'Qtde Mov. Estoque'
      FieldName = 'PEVI_QTDE_ESTOQUE'
      Origin = 'PEVI_QTDE_ESTOQUE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'PEVI_SUB_TOTAL'
      Origin = 'PEVI_SUB_TOTAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_COMISSAO: TBCDField
      DisplayLabel = 'Valor Comiss'#227'o'
      FieldName = 'PEVI_VALOR_COMISSAO'
      Origin = 'PEVI_VALOR_COMISSAO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o do Item'
      FieldName = 'PEVI_DESCRICAO'
      Origin = 'PEVI_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_DESCONTO: TBCDField
      DisplayLabel = 'Desconto(%)'
      FieldName = 'PEVI_DESCONTO'
      Origin = 'PEVI_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO: TBCDField
      DisplayLabel = 'Acr'#233'scimo(%)'
      FieldName = 'PEVI_ACRESCIMO'
      Origin = 'PEVI_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_FRETE: TBCDField
      DisplayLabel = 'Frete(%)'
      FieldName = 'PEVI_FRETE'
      Origin = 'PEVI_FRETE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Valor Acr'#233'scimo'
      FieldName = 'PEVI_VALOR_ACRESCIMO'
      Origin = 'PEVI_VALOR_ACRESCIMO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_COMISSAO: TBCDField
      DisplayLabel = 'Comiss'#227'o(%)'
      FieldName = 'PEVI_COMISSAO'
      Origin = 'PEVI_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_FATOR_CONVERSAO: TStringField
      DisplayLabel = 'Fator Convers'#227'o'
      FieldName = 'PEVI_FATOR_CONVERSAO'
      Origin = 'PEVI_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_QTDE_CONVERSAO: TBCDField
      DisplayLabel = 'Qtde Convers'#227'o'
      FieldName = 'PEVI_QTDE_CONVERSAO'
      Origin = 'PEVI_QTDE_CONVERSAO'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_PEDIDO_CLIENTE: TStringField
      DisplayLabel = 'Pedido do Cliente'
      FieldName = 'PEVI_PEDIDO_CLIENTE'
      Origin = 'PEVI_PEDIDO_CLIENTE'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDEDOR: TStringField
      DisplayLabel = 'Pedido do Vendedor'
      FieldName = 'PEVI_PEDIDO_VENDEDOR'
      Origin = 'PEVI_PEDIDO_VENDEDOR'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'PEVI_TIPO_PRODUTO'
      Origin = 'PEVI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO_NF: TBCDField
      DisplayLabel = 'Valor Un NF-e'
      FieldName = 'PEVI_VALOR_UNITARIO_NF'
      Origin = 'PEVI_VALOR_UNITARIO_NF'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL_NF: TBCDField
      DisplayLabel = 'Valor Total NF-e'
      FieldName = 'PEVI_VALOR_TOTAL_NF'
      Origin = 'PEVI_VALOR_TOTAL_NF'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_PEDIDO_ORIGEM: TIntegerField
      DisplayLabel = 'Pedido Origem'
      FieldName = 'PEVI_PEDIDO_ORIGEM'
      Origin = 'PEVI_PEDIDO_ORIGEM'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'PEVI_SELECIONADO'
      Origin = 'PEVI_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMESTOQUE_NF: TBCDField
      DisplayLabel = 'Estoque Loja'
      FieldName = 'ESTOQUE_NF'
      Origin = 'ESTOQUE_NF'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_DESC_RATEADO: TBCDField
      DisplayLabel = 'Desc Rat'
      FieldName = 'PEVI_DESC_RATEADO'
      Origin = 'PEVI_DESC_RATEADO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_ACRESC_RATEADO: TBCDField
      DisplayLabel = 'Acr'#233's Rat'
      FieldName = 'PEVI_ACRESC_RATEADO'
      Origin = 'PEVI_ACRESC_RATEADO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'PEVI_PESO_BRUTO'
      Origin = 'PEVI_PESO_BRUTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_PESO_LIQUIDO: TBCDField
      DisplayLabel = 'Peso L'#237'quido'
      FieldName = 'PEVI_PESO_LIQUIDO'
      Origin = 'PEVI_PESO_LIQUIDO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_METRAGEM: TBCDField
      DisplayLabel = 'Mt. C'#250'bica'
      FieldName = 'PEVI_METRAGEM'
      Origin = 'PEVI_METRAGEM'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMESTOQUE_RESERVADO: TBCDField
      DisplayLabel = 'Estoque Reservado'
      FieldName = 'ESTOQUE_RESERVADO'
      Origin = 'ESTOQUE_RESERVADO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMESTOQUE_PRODUTO: TBCDField
      DisplayLabel = 'Estoque Dep'#243'sito'
      FieldName = 'ESTOQUE_PRODUTO'
      Origin = 'ESTOQUE_PRODUTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPMAR_DESCRICAO: TStringField
      DisplayLabel = 'Marca'
      FieldName = 'PMAR_DESCRICAO'
      Origin = 'PMAR_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPGRU_DESCRICAO: TStringField
      DisplayLabel = 'Grupo'
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMFC_ESTOQUE_DISPONIVEL: TCurrencyField
      DisplayLabel = 'Estoque Dispon'#237'vel'
      FieldKind = fkInternalCalc
      FieldName = 'FC_ESTOQUE_DISPONIVEL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_DESP_ACESSORIA: TBCDField
      DisplayLabel = 'Despesa Acess'#243'ria'
      FieldName = 'PEVI_DESP_ACESSORIA'
      Origin = 'PEVI_DESP_ACESSORIA'
      DisplayFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_UNITARIO_FLEX: TBCDField
      DisplayLabel = 'Unit'#225'rio Flex'
      FieldName = 'PEVI_UNITARIO_FLEX'
      Origin = 'PEVI_UNITARIO_FLEX'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_TOTAL_FLEX: TBCDField
      DisplayLabel = 'Total Flex'
      FieldName = 'PEVI_TOTAL_FLEX'
      Origin = 'PEVI_TOTAL_FLEX'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_SALDO_FLEX: TBCDField
      DisplayLabel = 'Saldo Flex'
      FieldName = 'PEVI_SALDO_FLEX'
      Origin = 'PEVI_SALDO_FLEX'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_DOLLAR_UN: TBCDField
      DisplayLabel = 'Dollar Unit'#225'rio'
      FieldName = 'PEVI_VALOR_DOLLAR_UN'
      Origin = 'PEVI_VALOR_DOLLAR_UN'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_DOLLAR: TBCDField
      DisplayLabel = 'Valor Dollar'
      FieldName = 'PEVI_VALOR_DOLLAR'
      Origin = 'PEVI_VALOR_DOLLAR'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_DOLLAR_ATUAL: TBCDField
      DisplayLabel = 'Dollar Atual'
      FieldName = 'PEVI_DOLLAR_ATUAL'
      Origin = 'PEVI_DOLLAR_ATUAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_TX_IMP: TBCDField
      DisplayLabel = 'Tx. impostos'
      FieldName = 'PEVI_TX_IMP'
      Origin = 'PEVI_TX_IMP'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE_ETIQUETA: TIntegerField
      DisplayLabel = 'Etiquetas'
      FieldName = 'PEVI_QUANTIDADE_ETIQUETA'
      Origin = 'PEVI_QUANTIDADE_ETIQUETA'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE_ETIQUETA_CX: TIntegerField
      DisplayLabel = 'Etiqueta CX'
      FieldName = 'PEVI_QUANTIDADE_ETIQUETA_CX'
      Origin = 'PEVI_QUANTIDADE_ETIQUETA_CX'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_QTDE_CAIXA: TBCDField
      FieldName = 'PRD_QTDE_CAIXA'
      Origin = 'PRD_QTDE_CAIXA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o NF'
      FieldName = 'PVNF_DESCRICAO'
      Origin = 'PVNF_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantdade NF'
      FieldName = 'PVNF_QUANTIDADE'
      Origin = 'PVNF_QUANTIDADE'
      DisplayFormat = ',0.0000######'
      EditFormat = ',0.0000######'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_VALOR_UNITARIO: TFMTBCDField
      DisplayLabel = 'Valor Unit'#225'rio NF'
      FieldName = 'PVNF_VALOR_UNITARIO'
      Origin = 'PVNF_VALOR_UNITARIO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 10
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_VALOR_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total NF'
      FieldName = 'PVNF_VALOR_SUB_TOTAL'
      Origin = 'PVNF_VALOR_SUB_TOTAL'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Valor Desconto NF'
      FieldName = 'PVNF_VALOR_DESCONTO'
      Origin = 'PVNF_VALOR_DESCONTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_VALOR_DESPESAS: TBCDField
      DisplayLabel = 'Outras Despesas NF'
      FieldName = 'PVNF_VALOR_DESPESAS'
      Origin = 'PVNF_VALOR_DESPESAS'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Total NF'
      FieldName = 'PVNF_VALOR_TOTAL'
      Origin = 'PVNF_VALOR_TOTAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_CFOP: TStringField
      DisplayLabel = 'CFOP'
      FieldName = 'PVNF_CFOP'
      Origin = 'PVNF_CFOP'
      Size = 4
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_NCM: TStringField
      DisplayLabel = 'NCM'
      FieldName = 'PVNF_NCM'
      Origin = 'PVNF_NCM'
      Size = 8
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_VALOR_IMPOSTOS: TBCDField
      DisplayLabel = 'Valor Impostos'
      FieldName = 'PVNF_VALOR_IMPOSTOS'
      Origin = 'PVNF_VALOR_IMPOSTOS'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_ICMS_ORIGEM: TStringField
      DisplayLabel = 'ICMS Origem'
      FieldName = 'PVNF_ICMS_ORIGEM'
      Origin = 'PVNF_ICMS_ORIGEM'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_ICMS_CSOSN: TStringField
      DisplayLabel = 'CSOSN'
      FieldName = 'PVNF_ICMS_CSOSN'
      Origin = 'PVNF_ICMS_CSOSN'
      Size = 4
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_ICMS_CST: TStringField
      DisplayLabel = 'CST ICMS'
      FieldName = 'PVNF_ICMS_CST'
      Origin = 'PVNF_ICMS_CST'
      Size = 3
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_ICMS_BC: TBCDField
      DisplayLabel = 'BC ICMS'
      FieldName = 'PVNF_ICMS_BC'
      Origin = 'PVNF_ICMS_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_ICMS_VALOR: TBCDField
      DisplayLabel = 'Valor ICMS'
      FieldName = 'PVNF_ICMS_VALOR'
      Origin = 'PVNF_ICMS_VALOR'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_ICMS_ALIQ: TBCDField
      DisplayLabel = 'Aliq. ICMS'
      FieldName = 'PVNF_ICMS_ALIQ'
      Origin = 'PVNF_ICMS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_ICMS_CRED_ALIQ: TBCDField
      DisplayLabel = 'Aliq. Cred. ICMS'
      FieldName = 'PVNF_ICMS_CRED_ALIQ'
      Origin = 'PVNF_ICMS_CRED_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_ICMS_CRED_VALOR: TBCDField
      DisplayLabel = 'Valor Cred. ICMS'
      FieldName = 'PVNF_ICMS_CRED_VALOR'
      Origin = 'PVNF_ICMS_CRED_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_ICMS_ST_BC: TBCDField
      DisplayLabel = 'BC ICMS ST'
      FieldName = 'PVNF_ICMS_ST_BC'
      Origin = 'PVNF_ICMS_ST_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_ICMS_ST_VALOR: TBCDField
      DisplayLabel = 'Valor ST'
      FieldName = 'PVNF_ICMS_ST_VALOR'
      Origin = 'PVNF_ICMS_ST_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_ICMS_ST_ALIQ: TBCDField
      DisplayLabel = 'Aliq. ST'
      FieldName = 'PVNF_ICMS_ST_ALIQ'
      Origin = 'PVNF_ICMS_ST_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_IPI_CST: TStringField
      DisplayLabel = 'CST IPI'
      FieldName = 'PVNF_IPI_CST'
      Origin = 'PVNF_IPI_CST'
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_IPI_VALOR: TBCDField
      DisplayLabel = 'Valor IPI'
      FieldName = 'PVNF_IPI_VALOR'
      Origin = 'PVNF_IPI_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_IPI_ALIQ: TBCDField
      DisplayLabel = 'Aliq IPI'
      FieldName = 'PVNF_IPI_ALIQ'
      Origin = 'PVNF_IPI_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_IPI_ENQ: TStringField
      DisplayLabel = 'Enq. IPI'
      FieldName = 'PVNF_IPI_ENQ'
      Origin = 'PVNF_IPI_ENQ'
      Size = 3
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_PIS_CST: TStringField
      DisplayLabel = 'CST PIS'
      FieldName = 'PVNF_PIS_CST'
      Origin = 'PVNF_PIS_CST'
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_PIS_BC: TBCDField
      DisplayLabel = 'BC PIS'
      FieldName = 'PVNF_PIS_BC'
      Origin = 'PVNF_PIS_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_PIS_ALIQ: TBCDField
      DisplayLabel = 'Aliq. PIS'
      FieldName = 'PVNF_PIS_ALIQ'
      Origin = 'PVNF_PIS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_PIS_VALOR: TBCDField
      DisplayLabel = 'Valor PIS'
      FieldName = 'PVNF_PIS_VALOR'
      Origin = 'PVNF_PIS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_CONFINS_CST: TStringField
      DisplayLabel = 'CST COFINS'
      FieldName = 'PVNF_CONFINS_CST'
      Origin = 'PVNF_CONFINS_CST'
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_CONFINS_BC: TBCDField
      DisplayLabel = 'BC COFINS'
      FieldName = 'PVNF_CONFINS_BC'
      Origin = 'PVNF_CONFINS_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_CONFINS_ALIQ: TBCDField
      DisplayLabel = 'Aliq. COFINS'
      FieldName = 'PVNF_CONFINS_ALIQ'
      Origin = 'PVNF_CONFINS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_CONFINS_VALOR: TBCDField
      DisplayLabel = 'Valor COFINS'
      FieldName = 'PVNF_CONFINS_VALOR'
      Origin = 'PVNF_CONFINS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_ICMS_RED_BC: TBCDField
      DisplayLabel = 'Red. BC ICMS'
      FieldName = 'PVNF_ICMS_RED_BC'
      Origin = 'PVNF_ICMS_RED_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_ICMS_MVA: TBCDField
      DisplayLabel = 'Mva(%)'
      FieldName = 'PVNF_ICMS_MVA'
      Origin = 'PVNF_ICMS_MVA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_ICMS_ST_RED_BC: TBCDField
      DisplayLabel = 'Red. BC ST'
      FieldName = 'PVNF_ICMS_ST_RED_BC'
      Origin = 'PVNF_ICMS_ST_RED_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_CEST: TStringField
      DisplayLabel = 'CEST'
      FieldName = 'PVNF_CEST'
      Origin = 'PVNF_CEST'
      Size = 7
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_ICMS_ALIQ_UF_DEST: TBCDField
      DisplayLabel = 'Aliq. ICMS UF Destino'
      FieldName = 'PVNF_ICMS_ALIQ_UF_DEST'
      Origin = 'PVNF_ICMS_ALIQ_UF_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_ICMS_PARTILHA: TBCDField
      DisplayLabel = 'Partilha ICMS'
      FieldName = 'PVNF_ICMS_PARTILHA'
      Origin = 'PVNF_ICMS_PARTILHA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_ICMS_VALOR_DIFAL: TBCDField
      DisplayLabel = 'Valor Difal'
      FieldName = 'PVNF_ICMS_VALOR_DIFAL'
      Origin = 'PVNF_ICMS_VALOR_DIFAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_ICMS_VALOR_UF_DEST: TBCDField
      DisplayLabel = 'Valor ICMS UF Dest'
      FieldName = 'PVNF_ICMS_VALOR_UF_DEST'
      Origin = 'PVNF_ICMS_VALOR_UF_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_ICMS_VALOR_UF_ORIGEM: TBCDField
      DisplayLabel = 'Valor ICMS UF Origem'
      FieldName = 'PVNF_ICMS_VALOR_UF_ORIGEM'
      Origin = 'PVNF_ICMS_VALOR_UF_ORIGEM'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_FCP_ALIQ: TBCDField
      DisplayLabel = 'Aliq. FCP'
      FieldName = 'PVNF_FCP_ALIQ'
      Origin = 'PVNF_FCP_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_FCP_VALOR: TBCDField
      DisplayLabel = 'Valor FCP'
      FieldName = 'PVNF_FCP_VALOR'
      Origin = 'PVNF_FCP_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_ICMS_BC_UF_DEST: TBCDField
      DisplayLabel = 'BC ICMS UF Dest.'
      FieldName = 'PVNF_ICMS_BC_UF_DEST'
      Origin = 'PVNF_ICMS_BC_UF_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_ICMS_ALIQ_INTER: TBCDField
      DisplayLabel = 'Aliq. Inter. ICMS'
      FieldName = 'PVNF_ICMS_ALIQ_INTER'
      Origin = 'PVNF_ICMS_ALIQ_INTER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_CONFINS_NAT_REC: TStringField
      DisplayLabel = 'Nat COFINS'
      FieldName = 'PVNF_CONFINS_NAT_REC'
      Origin = 'PVNF_CONFINS_NAT_REC'
      Size = 3
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_PIS_NAT_REC: TStringField
      DisplayLabel = 'Nat PIS'
      FieldName = 'PVNF_PIS_NAT_REC'
      Origin = 'PVNF_PIS_NAT_REC'
      Size = 3
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_IPI_BC: TBCDField
      DisplayLabel = 'BC IPI'
      FieldName = 'PVNF_IPI_BC'
      Origin = 'PVNF_IPI_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_CODIGO_FCI: TStringField
      DisplayLabel = 'C'#243'digo FCI'
      FieldName = 'PVNF_CODIGO_FCI'
      Origin = 'PVNF_CODIGO_FCI'
      Size = 50
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPVNF_CONTEUDO_IMPORTACAO: TBCDField
      DisplayLabel = 'CI (%)'
      FieldName = 'PVNF_CONTEUDO_IMPORTACAO'
      Origin = 'PVNF_CONTEUDO_IMPORTACAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_REFERENCIA: TStringField
      DisplayLabel = 'Ref.'
      FieldName = 'PRD_REFERENCIA'
      Origin = 'PRD_REFERENCIA'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_FATOR_VOLUME: TStringField
      DisplayLabel = 'Fator Volume'
      FieldName = 'PEVI_FATOR_VOLUME'
      Origin = 'PEVI_FATOR_VOLUME'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VOLUME: TIntegerField
      DisplayLabel = 'Volume UN'
      FieldName = 'PEVI_VOLUME'
      Origin = 'PEVI_VOLUME'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VOLUME_ITEM: TIntegerField
      DisplayLabel = 'Volume'
      FieldName = 'PEVI_VOLUME_ITEM'
      Origin = 'PEVI_VOLUME_ITEM'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_COMISSAO_SUPERVISOR: TBCDField
      DisplayLabel = 'Comiss'#227'o Supervisor'
      FieldName = 'PEVI_VALOR_COMISSAO_SUPERVISOR'
      Origin = 'PEVI_VALOR_COMISSAO_SUPERVISOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
  end
  object fdqryJUNTAR_PEDIDO_VENDA_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_pedido_venda_item.pevi_empresa,'
      '    tb_pedido_venda_item.pevi_pedido_venda,'
      '    tb_pedido_venda_item.pevi_sequencia,'
      '    tb_pedido_venda_item.pevi_produto,'
      '    tb_pedido_venda_item.pevi_quantidade,'
      '    tb_pedido_venda_item.pevi_quantidade_etiqueta,'
      '    tb_pedido_venda_item.pevi_un_venda,'
      '    tb_pedido_venda_item.pevi_valor_unitario,'
      '    tb_pedido_venda_item.pevi_tipo_desconto,'
      '    tb_pedido_venda_item.pevi_valor_desconto,'
      '    tb_pedido_venda_item.pevi_desc_rateado,'
      '    tb_pedido_venda_item.pevi_tipo_acrescimo,'
      '    tb_pedido_venda_item.pevi_valor_acrescimo,'
      '    tb_pedido_venda_item.pevi_acresc_rateado,'
      '    tb_pedido_venda_item.pevi_valor_frete,'
      '    tb_pedido_venda_item.pevi_ajuste,'
      '    tb_pedido_venda_item.pevi_total_geral,'
      '    tb_pedido_venda_item.pevi_valor_total,'
      '    tb_pedido_venda_item.pevi_valor_dollar_un,'
      '    tb_pedido_venda_item.pevi_valor_dollar,'
      '    tb_pedido_venda_item.pevi_valor_total_nf,'
      '    tb_pedido_venda_item.pevi_dollar_atual,'
      '    tb_pedido_venda_item.pevi_tx_imp,'
      '    tb_pedido_venda_item.pevi_qtde_estoque,'
      '    tb_pedido_venda_item.pevi_grade,'
      '    tb_pedido_venda_item.pevi_sub_total,'
      '    tb_pedido_venda_item.pevi_valor_comissao,'
      '    tb_pedido_venda_item.pevi_unitario_flex,'
      '    tb_pedido_venda_item.pevi_total_flex,'
      '    tb_pedido_venda_item.pevi_saldo_flex,'
      '    tb_pedido_venda_item.pevi_descricao,'
      '    tb_pedido_venda_item.pevi_desconto,'
      '    tb_pedido_venda_item.pevi_acrescimo,'
      '    tb_pedido_venda_item.pevi_comissao,'
      '    tb_pedido_venda_item.pevi_frete,'
      '    tb_pedido_venda_item.pevi_fator_conversao,'
      '    tb_pedido_venda_item.pevi_qtde_conversao,'
      '    tb_pedido_venda_item.pevi_tipo_produto,'
      '    tb_pedido_venda_item.pevi_fator_volume,'
      '    tb_pedido_venda_item.pevi_volume,'
      '    tb_pedido_venda_item.pevi_volume_item,'
      '    tb_pedido_venda_item.pevi_metragem,'
      '    tb_pedido_venda_item.pevi_peso_bruto,'
      '    tb_pedido_venda_item.pevi_peso_liquido,'
      '    tb_pedido_venda_item.pevi_tabela_preco,'
      '    tb_pedido_venda_item.pevi_tipo_tabela_preco,'
      '    tb_pedido_venda_item.pevi_tabela_preco_desc_acre,'
      '    tb_pedido_venda_item.pevi_aplica_desconto,'
      '    tb_pedido_venda_item.pevi_desp_acessoria,'
      '    tb_pedido_venda_item.pevi_observacao,'
      '    tb_pedido_venda_item.pevi_utilizar_grade,'
      '    tb_pedido_venda_item.pevi_comissao_supervisor,'
      '    tb_pedido_venda_item.pevi_valor_comissao_supervisor,'
      '    tb_pedido_venda_item.pevi_pedido_origem,'
      '    tb_pedido_venda_item.pevi_pedido_cliente,'
      '    tb_pedido_venda_item.pevi_pedido_vendedor'
      'from tb_pedido_venda_item'
      'where '
      '   ('
      '      (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)'
      '   and '
      
        '      (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_ven' +
        'da)'
      '      '
      '   )'
      'order by tb_pedido_venda_item.pevi_sequencia ')
    Left = 440
    Top = 701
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
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_EMPRESA: TIntegerField
      FieldName = 'PEVI_EMPRESA'
      Origin = 'PEVI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDA: TIntegerField
      FieldName = 'PEVI_PEDIDO_VENDA'
      Origin = 'PEVI_PEDIDO_VENDA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA: TIntegerField
      FieldName = 'PEVI_SEQUENCIA'
      Origin = 'PEVI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_PRODUTO: TIntegerField
      FieldName = 'PEVI_PRODUTO'
      Origin = 'PEVI_PRODUTO'
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE: TFMTBCDField
      FieldName = 'PEVI_QUANTIDADE'
      Origin = 'PEVI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_UN_VENDA: TStringField
      Alignment = taCenter
      FieldName = 'PEVI_UN_VENDA'
      Origin = 'PEVI_UN_VENDA'
      Size = 3
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO: TBCDField
      FieldName = 'PEVI_VALOR_UNITARIO'
      Origin = 'PEVI_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO: TBCDField
      FieldName = 'PEVI_VALOR_DESCONTO'
      Origin = 'PEVI_VALOR_DESCONTO'
      Precision = 18
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Pedido'
      FieldName = 'PEVI_VALOR_TOTAL'
      Origin = 'PEVI_VALOR_TOTAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_QTDE_ESTOQUE: TFMTBCDField
      FieldName = 'PEVI_QTDE_ESTOQUE'
      Origin = 'PEVI_QTDE_ESTOQUE'
      Precision = 18
      Size = 6
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_FATOR_VOLUME: TStringField
      DisplayLabel = 'Fator Volume'
      FieldName = 'PEVI_FATOR_VOLUME'
      Origin = 'PEVI_FATOR_VOLUME'
      Size = 1
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_VOLUME: TIntegerField
      DisplayLabel = 'Volume UN'
      FieldName = 'PEVI_VOLUME'
      Origin = 'PEVI_VOLUME'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_VOLUME_ITEM: TIntegerField
      DisplayLabel = 'Volume'
      FieldName = 'PEVI_VOLUME_ITEM'
      Origin = 'PEVI_VOLUME_ITEM'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_GRADE: TIntegerField
      FieldName = 'PEVI_GRADE'
      Origin = 'PEVI_GRADE'
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'PEVI_SUB_TOTAL'
      Origin = 'PEVI_SUB_TOTAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_VALOR_COMISSAO: TBCDField
      FieldName = 'PEVI_VALOR_COMISSAO'
      Origin = 'PEVI_VALOR_COMISSAO'
      Precision = 18
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_VALOR_FRETE: TBCDField
      FieldName = 'PEVI_VALOR_FRETE'
      Origin = 'PEVI_VALOR_FRETE'
      Precision = 18
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_DESCRICAO: TStringField
      FieldName = 'PEVI_DESCRICAO'
      Origin = 'PEVI_DESCRICAO'
      Size = 100
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_DESCONTO: TBCDField
      FieldName = 'PEVI_DESCONTO'
      Origin = 'PEVI_DESCONTO'
      Precision = 18
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO: TBCDField
      FieldName = 'PEVI_ACRESCIMO'
      Origin = 'PEVI_ACRESCIMO'
      Precision = 18
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_FRETE: TBCDField
      FieldName = 'PEVI_FRETE'
      Origin = 'PEVI_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO: TBCDField
      FieldName = 'PEVI_VALOR_ACRESCIMO'
      Origin = 'PEVI_VALOR_ACRESCIMO'
      Precision = 18
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_COMISSAO: TBCDField
      FieldName = 'PEVI_COMISSAO'
      Origin = 'PEVI_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_FATOR_CONVERSAO: TStringField
      FieldName = 'PEVI_FATOR_CONVERSAO'
      Origin = 'PEVI_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_QTDE_CONVERSAO: TBCDField
      FieldName = 'PEVI_QTDE_CONVERSAO'
      Origin = 'PEVI_QTDE_CONVERSAO'
      Precision = 18
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO: TStringField
      FieldName = 'PEVI_TIPO_PRODUTO'
      Origin = 'PEVI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO: TStringField
      DisplayLabel = 'Tipo Desconto'
      FieldName = 'PEVI_TIPO_DESCONTO'
      Origin = 'PEVI_TIPO_DESCONTO'
      Size = 1
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_TIPO_ACRESCIMO: TStringField
      DisplayLabel = 'Tipo Acr'#233'scimo'
      FieldName = 'PEVI_TIPO_ACRESCIMO'
      Origin = 'PEVI_TIPO_ACRESCIMO'
      Size = 1
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_DESC_RATEADO: TBCDField
      DisplayLabel = 'Desc. Rateado'
      FieldName = 'PEVI_DESC_RATEADO'
      Origin = 'PEVI_DESC_RATEADO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_ACRESC_RATEADO: TBCDField
      DisplayLabel = 'Acres. Rateado'
      FieldName = 'PEVI_ACRESC_RATEADO'
      Origin = 'PEVI_ACRESC_RATEADO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_METRAGEM: TBCDField
      DisplayLabel = 'Mt. C'#250'bica'
      FieldName = 'PEVI_METRAGEM'
      Origin = 'PEVI_METRAGEM'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'PEVI_PESO_BRUTO'
      Origin = 'PEVI_PESO_BRUTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_PESO_LIQUIDO: TBCDField
      DisplayLabel = 'Peso L'#237'quido'
      FieldName = 'PEVI_PESO_LIQUIDO'
      Origin = 'PEVI_PESO_LIQUIDO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO: TIntegerField
      FieldName = 'PEVI_TABELA_PRECO'
      Origin = 'PEVI_TABELA_PRECO'
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_TIPO_TABELA_PRECO: TStringField
      FieldName = 'PEVI_TIPO_TABELA_PRECO'
      Origin = 'PEVI_TIPO_TABELA_PRECO'
      Size = 1
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO_DESC_ACRE: TBCDField
      FieldName = 'PEVI_TABELA_PRECO_DESC_ACRE'
      Origin = 'PEVI_TABELA_PRECO_DESC_ACRE'
      Precision = 18
      Size = 2
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_APLICA_DESCONTO: TStringField
      FieldName = 'PEVI_APLICA_DESCONTO'
      Origin = 'PEVI_APLICA_DESCONTO'
      Size = 1
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_DESP_ACESSORIA: TBCDField
      DisplayLabel = 'Despesa Acess'#243'ria'
      FieldName = 'PEVI_DESP_ACESSORIA'
      Origin = 'PEVI_DESP_ACESSORIA'
      DisplayFormat = ',0.00'
      Precision = 18
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'PEVI_OBSERVACAO'
      Origin = 'PEVI_OBSERVACAO'
      Size = 2000
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_TOTAL_FLEX: TBCDField
      DisplayLabel = 'Total Flex'
      FieldName = 'PEVI_TOTAL_FLEX'
      Origin = 'PEVI_TOTAL_FLEX'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_SALDO_FLEX: TBCDField
      DisplayLabel = 'Saldo Flex'
      FieldName = 'PEVI_SALDO_FLEX'
      Origin = 'PEVI_SALDO_FLEX'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_VALOR_DOLLAR_UN: TBCDField
      DisplayLabel = 'Unit'#225'rio Dollar'
      FieldName = 'PEVI_VALOR_DOLLAR_UN'
      Origin = 'PEVI_VALOR_DOLLAR_UN'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_VALOR_DOLLAR: TBCDField
      DisplayLabel = 'Valor Dollar'
      FieldName = 'PEVI_VALOR_DOLLAR'
      Origin = 'PEVI_VALOR_DOLLAR'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_DOLLAR_ATUAL: TBCDField
      DisplayLabel = 'Dollar Atual'
      FieldName = 'PEVI_DOLLAR_ATUAL'
      Origin = 'PEVI_DOLLAR_ATUAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_UNITARIO_FLEX: TBCDField
      DisplayLabel = 'Unit'#225'rio Flex'
      FieldName = 'PEVI_UNITARIO_FLEX'
      Origin = 'PEVI_UNITARIO_FLEX'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_TX_IMP: TBCDField
      DisplayLabel = 'Tx. Imp.'
      FieldName = 'PEVI_TX_IMP'
      Origin = 'PEVI_TX_IMP'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE_ETIQUETA: TIntegerField
      FieldName = 'PEVI_QUANTIDADE_ETIQUETA'
      Origin = 'PEVI_QUANTIDADE_ETIQUETA'
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL_NF: TBCDField
      DisplayLabel = 'Valor NF'
      FieldName = 'PEVI_VALOR_TOTAL_NF'
      Origin = 'PEVI_VALOR_TOTAL_NF'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_TOTAL_GERAL: TBCDField
      DisplayLabel = 'Valor Total '
      FieldName = 'PEVI_TOTAL_GERAL'
      Origin = 'PEVI_TOTAL_GERAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_AJUSTE: TBCDField
      DisplayLabel = 'Ajuste'
      FieldName = 'PEVI_AJUSTE'
      Origin = 'PEVI_AJUSTE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_UTILIZAR_GRADE: TStringField
      DisplayLabel = 'Utilizar Grade'
      FieldName = 'PEVI_UTILIZAR_GRADE'
      Origin = 'PEVI_UTILIZAR_GRADE'
      Size = 1
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_COMISSAO_SUPERVISOR: TBCDField
      FieldName = 'PEVI_COMISSAO_SUPERVISOR'
      Origin = 'PEVI_COMISSAO_SUPERVISOR'
      Precision = 18
      Size = 2
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_VALOR_COMISSAO_SUPERVISOR: TBCDField
      FieldName = 'PEVI_VALOR_COMISSAO_SUPERVISOR'
      Origin = 'PEVI_VALOR_COMISSAO_SUPERVISOR'
      Precision = 18
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_PEDIDO_CLIENTE: TStringField
      DisplayLabel = 'Pedido do Cliente'
      FieldName = 'PEVI_PEDIDO_CLIENTE'
      Origin = 'PEVI_PEDIDO_CLIENTE'
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDEDOR: TStringField
      DisplayLabel = 'Pedido do Vendedor'
      FieldName = 'PEVI_PEDIDO_VENDEDOR'
      Origin = 'PEVI_PEDIDO_VENDEDOR'
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_PEDIDO_ORIGEM: TIntegerField
      DisplayLabel = 'Pedido Origem'
      FieldName = 'PEVI_PEDIDO_ORIGEM'
      Origin = 'PEVI_PEDIDO_ORIGEM'
    end
  end
  object dsLISTA_PEDIDO_VENDA_ITEM: TDataSource
    DataSet = fdqryLISTA_PEDIDO_VENDA_ITEM
    Left = 88
    Top = 212
  end
  object dsTB_PEDIDO_VENDA_ITEM: TDataSource
    DataSet = fdqryTB_PEDIDO_VENDA_ITEM
    Left = 264
    Top = 212
  end
  object fdqryLISTA_RECEBIMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_empresa,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_tipo, '
      '    tb_recebimento.rec_cliente,'
      '    tb_recebimento.rec_avalista,'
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
    Left = 441
    Top = 117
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
    object fdqryLISTA_RECEBIMENTOREC_TIPO: TStringField
      FieldName = 'REC_TIPO'
      Origin = 'REC_TIPO'
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_AVALISTA: TIntegerField
      DisplayLabel = 'Avalista'
      FieldName = 'REC_AVALISTA'
      Origin = 'REC_AVALISTA'
    end
  end
  object dsLISTA_RECEBIMENTO: TDataSource
    DataSet = fdqryLISTA_RECEBIMENTO
    Left = 441
    Top = 165
  end
  object fdqryLISTA_RECEBIMENTO_2: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_empresa,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_tipo, '
      '    tb_recebimento.rec_cliente,'
      '    tb_recebimento.rec_avalista,'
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
    Left = 441
    Top = 212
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
    object fdqryLISTA_RECEBIMENTO_2REC_TIPO: TStringField
      FieldName = 'REC_TIPO'
      Origin = 'REC_TIPO'
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTO_2REC_AVALISTA: TIntegerField
      DisplayLabel = 'Avalista'
      FieldName = 'REC_AVALISTA'
      Origin = 'REC_AVALISTA'
    end
  end
  object dsLISTA_RECEBIMENTO_2: TDataSource
    DataSet = fdqryLISTA_RECEBIMENTO_2
    Left = 441
    Top = 259
  end
  object fdqryIMPRIME_PEDIDO: TFDQuery
    OnCalcFields = fdqryTB_PEDIDO_VENDACalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_pedido_venda.pev_empresa,'
      '    tb_pedido_venda.pev_id,'
      '    tb_pedido_venda.pev_dt_emissao,'
      '    tb_pedido_venda.pev_cliente,'
      '    tb_pedido_venda.pev_vendedor,'
      '    tb_pedido_venda.pev_observacao,'
      '    tb_pedido_venda.pev_dt_lancamento,'
      '    tb_pedido_venda.pev_usuario,'
      '    tb_pedido_venda.pev_sub_total,'
      '    tb_pedido_venda.pev_valor_total,'
      '    tb_pedido_venda.pev_valor_desconto,'
      '    tb_pedido_venda.pev_valor_acrescimo,'
      '    tb_pedido_venda.pev_status,'
      '    tb_pedido_venda.pev_forma_pagamento,'
      '    tb_pedido_venda.pev_dt_faturamento,'
      '    tb_pedido_venda.pev_dt_saida,'
      '    tb_pedido_venda.pev_dt_entrega,'
      '    tb_pedido_venda.pev_ajuste,'
      '    tb_pedido_venda.pev_volume,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_fantasia_apelido, '
      
        '    coalesce(tb_vendedor.vdr_fantasia_apelido, tb_vendedor.vdr_r' +
        'social_nome) as vdr_rsocial_nome,'
      '    tb_forma_pagto.fpg_descricao,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cliente.cli_endereco,'
      '    tb_cliente.cli_numero,'
      '    tb_cliente.cli_bairro,'
      '    tb_cidade.cid_nome,'
      '    tb_estado.est_sigla,'
      '    tb_cliente.cli_telefone,'
      '    tb_cliente.cli_cep,'
      '    tb_natureza_operacao.nop_descricao'
      'from tb_pedido_venda'
      
        '   left outer join tb_forma_pagto on (tb_pedido_venda.pev_forma_' +
        'pagamento = tb_forma_pagto.fpg_id)'
      
        '   left outer join tb_cliente on (tb_pedido_venda.pev_cliente = ' +
        'tb_cliente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_vendedor on (tb_pedido_venda.pev_vendedor ' +
        '= tb_vendedor.vdr_id)'
      
        '   left outer join tb_natureza_operacao on (tb_pedido_venda.pev_' +
        'natureza_operacao = tb_natureza_operacao.nop_id) '
      'where '
      ''
      '   ('
      '      (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '   and '
      
        '      (tb_pedido_venda.pev_id between :pev_id_inicio and :pev_id' +
        '_fim)'
      '   )'
      'order by tb_pedido_venda.pev_id')
    Left = 640
    Top = 65
    ParamData = <
      item
        Name = 'PEV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PEV_ID_INICIO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PEV_ID_FIM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMPRIME_PEDIDOPEV_EMPRESA: TIntegerField
      FieldName = 'PEV_EMPRESA'
      Origin = 'PEV_EMPRESA'
      Required = True
    end
    object fdqryIMPRIME_PEDIDOPEV_ID: TIntegerField
      FieldName = 'PEV_ID'
      Origin = 'PEV_ID'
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
    object fdqryIMPRIME_PEDIDOPEV_VENDEDOR: TIntegerField
      FieldName = 'PEV_VENDEDOR'
      Origin = 'PEV_VENDEDOR'
    end
    object fdqryIMPRIME_PEDIDOPEV_OBSERVACAO: TStringField
      FieldName = 'PEV_OBSERVACAO'
      Origin = 'PEV_OBSERVACAO'
      Size = 2000
    end
    object fdqryIMPRIME_PEDIDOPEV_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'PEV_DT_LANCAMENTO'
      Origin = 'PEV_DT_LANCAMENTO'
    end
    object fdqryIMPRIME_PEDIDOPEV_USUARIO: TIntegerField
      FieldName = 'PEV_USUARIO'
      Origin = 'PEV_USUARIO'
    end
    object fdqryIMPRIME_PEDIDOPEV_SUB_TOTAL: TBCDField
      FieldName = 'PEV_SUB_TOTAL'
      Origin = 'PEV_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIME_PEDIDOPEV_VALOR_TOTAL: TBCDField
      FieldName = 'PEV_VALOR_TOTAL'
      Origin = 'PEV_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIME_PEDIDOPEV_VALOR_DESCONTO: TBCDField
      FieldName = 'PEV_VALOR_DESCONTO'
      Origin = 'PEV_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIME_PEDIDOPEV_VALOR_ACRESCIMO: TBCDField
      FieldName = 'PEV_VALOR_ACRESCIMO'
      Origin = 'PEV_VALOR_ACRESCIMO'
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
    object fdqryIMPRIME_PEDIDOPEV_DT_FATURAMENTO: TDateField
      FieldName = 'PEV_DT_FATURAMENTO'
      Origin = 'PEV_DT_FATURAMENTO'
    end
    object fdqryIMPRIME_PEDIDOPEV_DT_SAIDA: TDateField
      FieldName = 'PEV_DT_SAIDA'
      Origin = 'PEV_DT_SAIDA'
    end
    object fdqryIMPRIME_PEDIDOPEV_DT_ENTREGA: TDateField
      FieldName = 'PEV_DT_ENTREGA'
      Origin = 'PEV_DT_ENTREGA'
    end
    object fdqryIMPRIME_PEDIDOPEV_AJUSTE: TBCDField
      FieldName = 'PEV_AJUSTE'
      Origin = 'PEV_AJUSTE'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIME_PEDIDOPEV_VOLUME: TIntegerField
      FieldName = 'PEV_VOLUME'
      Origin = 'PEV_VOLUME'
    end
    object fdqryIMPRIME_PEDIDOCLI_RSOCIAL_NOME: TStringField
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryIMPRIME_PEDIDOVDR_RSOCIAL_NOME: TStringField
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryIMPRIME_PEDIDOFPG_DESCRICAO: TStringField
      FieldName = 'FPG_DESCRICAO'
      Origin = 'FPG_DESCRICAO'
      Size = 100
    end
    object fdqryIMPRIME_PEDIDOCLI_CNPJ_CPF: TStringField
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      Size = 14
    end
    object fdqryIMPRIME_PEDIDOCLI_ENDERECO: TStringField
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      Size = 100
    end
    object fdqryIMPRIME_PEDIDOCLI_NUMERO: TStringField
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      Size = 10
    end
    object fdqryIMPRIME_PEDIDOCLI_BAIRRO: TStringField
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      Size = 50
    end
    object fdqryIMPRIME_PEDIDOCID_NOME: TStringField
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      Size = 80
    end
    object fdqryIMPRIME_PEDIDOEST_SIGLA: TStringField
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      Size = 2
    end
    object fdqryIMPRIME_PEDIDOCLI_TELEFONE: TStringField
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
    end
    object fdqryIMPRIME_PEDIDOCLI_CEP: TStringField
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      Size = 10
    end
    object fdqryIMPRIME_PEDIDONOP_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Natureza opera'#231#227'o'
      FieldName = 'NOP_DESCRICAO'
      Origin = 'NOP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIME_PEDIDOCLI_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_FANTASIA_APELIDO'
      Origin = 'CLI_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsPESQUISA_PEDIDO_VENDA: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_PEDIDO_VENDA
    Left = 88
    Top = 306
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
      
        '   left outer join tb_cliente on (tb_pedido_venda.pev_cliente = ' +
        'tb_cliente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_vendedor on (tb_pedido_venda.pev_vendedor ' +
        '= tb_vendedor.vdr_id)'
      'where'
      '   ('
      '      (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '   and '
      '      (tb_pedido_venda.pev_status <> '#39'C'#39')'
      '   )'
      'order by tb_pedido_venda.pev_id desc')
    Left = 88
    Top = 259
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
  object frxdbdtstRELATORIO_PEDIDO: TfrxDBDataset
    UserName = 'frxDBDatasetRELATORIO_PEDIDO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PEV_ID=PEV_ID'
      'PEV_DT_EMISSAO=PEV_DT_EMISSAO'
      'PEV_SUB_TOTAL=PEV_SUB_TOTAL'
      'PEV_VALOR_TOTAL=PEV_VALOR_TOTAL'
      'PEV_VALOR_COMISSAO=PEV_VALOR_COMISSAO'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'VDR_RSOCIAL_NOME=VDR_RSOCIAL_NOME'
      'FPG_DESCRICAO=FPG_DESCRICAO'
      'PEV_CLIENTE=PEV_CLIENTE'
      'PEV_VENDEDOR=PEV_VENDEDOR'
      'PEV_FORMA_PAGAMENTO=PEV_FORMA_PAGAMENTO'
      'PEV_DT_FATURAMENTO=PEV_DT_FATURAMENTO'
      'PEV_STATUS=PEV_STATUS'
      'NOP_DESCRICAO=NOP_DESCRICAO'
      'PEV_VALOR_DESCONTO=PEV_VALOR_DESCONTO'
      'PEV_VALOR_ACRESCIMO=PEV_VALOR_ACRESCIMO'
      'CLIG_DESCRICAO=CLIG_DESCRICAO'
      'PEV_NATUREZA_OPERACAO=PEV_NATUREZA_OPERACAO'
      'PEV_QUEBRA=PEV_QUEBRA'
      'PEV_TIT_QUEBRA=PEV_TIT_QUEBRA'
      'PEV_EMPRESA=PEV_EMPRESA'
      'PEV_SALDO_FLEX=PEV_SALDO_FLEX'
      'PEV_CLASSIFICACAO=PEV_CLASSIFICACAO'
      'PEV_NOTA_FISCAL=PEV_NOTA_FISCAL'
      'NF_NUMERO=NF_NUMERO')
    DataSet = fdqryIMPRIME_PEDIDO_VENDA
    BCDToCurrency = False
    DataSetOptions = []
    Left = 640
    Top = 211
  end
  object frxrprtRELATORIO_PEDIDO: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43237.566060057870000000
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
    Left = 640
    Top = 308
    Datasets = <
      item
        DataSet = frxdbdtstRELATORIO_PEDIDO
        DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
      end
      item
        DataSet = frxdbRELATORIO_PEDIDO_ITEM
        DataSetName = 'frxDBDatasetRELATORIO_PEDIDO_ITEM'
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
        Name = 'vDescFiltros2'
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
    object RelPedidosVenda: TfrxReportPage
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
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 393.071120000000000000
        Width = 1046.929810000000000000
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 1.000000000000000000
          Width = 638.740570000000000000
          Height = 15.118110236220500000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 971.339210000000000000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 15.118110236220500000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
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
        Height = 18.897650000000000000
        Top = 226.771800000000000000
        Width = 1046.929810000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRELATORIO_PEDIDO
        DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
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
        object frxDBDatasetRELATORIO_PEDIDOPEV_DT_EMISSAO: TfrxMemoView
          AllowVectorExport = True
          Left = 115.149660000000000000
          Top = 2.000000000000000000
          Width = 56.692950000000000000
          Height = 15.118110240000000000
          DataField = 'PEV_DT_EMISSAO'
          DataSet = frxdbdtstRELATORIO_PEDIDO
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PEDIDO."PEV_DT_EMISSAO"]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDOCLI_RSOCIAL_NOME: TfrxMemoView
          AllowVectorExport = True
          Left = 246.787570000000000000
          Top = 2.000000000000000000
          Width = 301.157451020000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRELATORIO_PEDIDO
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetRELATORIO_PEDIDO."PEV_CLIENTE">] - [<frxDBDatasetR' +
              'ELATORIO_PEDIDO."CLI_RSOCIAL_NOME">]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDOPEV_SUB_TOTAL: TfrxMemoView
          AllowVectorExport = True
          Left = 703.811380000000000000
          Top = 2.000000000000000000
          Width = 71.811021180000000000
          Height = 15.118110240000000000
          DataField = 'PEV_SUB_TOTAL'
          DataSet = frxdbdtstRELATORIO_PEDIDO
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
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
            '[frxDBDatasetRELATORIO_PEDIDO."PEV_SUB_TOTAL"]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDOPEV_VALOR_TOTAL: TfrxMemoView
          AllowVectorExport = True
          Left = 981.339258820000000000
          Top = 2.000000000000000000
          Width = 64.251961180000000000
          Height = 15.118110240000000000
          DataField = 'PEV_VALOR_TOTAL'
          DataSet = frxdbdtstRELATORIO_PEDIDO
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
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
            '[frxDBDatasetRELATORIO_PEDIDO."PEV_VALOR_TOTAL"]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDOPEV_ID: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 2.000000000000000000
          Width = 49.133890000000000000
          Height = 15.118110240000000000
          DataField = 'PEV_ID'
          DataSet = frxdbdtstRELATORIO_PEDIDO
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PEDIDO."PEV_ID"]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDOPEV_STATUS: TfrxMemoView
          AllowVectorExport = True
          Left = 173.606370000000000000
          Top = 2.000000000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          DataField = 'PEV_STATUS'
          DataSet = frxdbdtstRELATORIO_PEDIDO
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PEDIDO."PEV_STATUS"]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDOFPG_DESCRICAO: TfrxMemoView
          AllowVectorExport = True
          Left = 550.323130000000000000
          Top = 2.000000000000000000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          DataField = 'FPG_DESCRICAO'
          DataSet = frxdbdtstRELATORIO_PEDIDO
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PEDIDO."FPG_DESCRICAO"]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDOPEV_VALOR_DESCONTO: TfrxMemoView
          AllowVectorExport = True
          Left = 778.346940000000000000
          Top = 2.000000000000000000
          Width = 68.031491180000000000
          Height = 15.118110240000000000
          DataField = 'PEV_VALOR_DESCONTO'
          DataSet = frxdbdtstRELATORIO_PEDIDO
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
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
            '[frxDBDatasetRELATORIO_PEDIDO."PEV_VALOR_DESCONTO"]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDOPEV_VALOR_ACRESCIMO: TfrxMemoView
          AllowVectorExport = True
          Left = 848.055660000000000000
          Top = 2.000000000000000000
          Width = 68.031491180000000000
          Height = 15.118110240000000000
          DataField = 'PEV_VALOR_ACRESCIMO'
          DataSet = frxdbdtstRELATORIO_PEDIDO
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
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
            '[frxDBDatasetRELATORIO_PEDIDO."PEV_VALOR_ACRESCIMO"]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 918.425790000000000000
          Top = 2.000000000000000000
          Width = 60.472431180000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRELATORIO_PEDIDO
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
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
            '[frxDBDatasetRELATORIO_PEDIDO."PEV_SALDO_FLEX"]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          AllowVectorExport = True
          Left = 49.000000000000000000
          Top = 2.000000000000000000
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRELATORIO_PEDIDO
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PEDIDO."NF_NUMERO"]')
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
        Height = 102.047310000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Top = 83.826840000000000000
          Width = 1046.929810000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 687.874460000000000000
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
          Left = 687.874460000000000000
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
          Left = 1.559060000000000000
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
          Left = 1.559060000000000000
          Top = 36.015770000000010000
          Width = 684.094930000000000000
          Height = 30.236230240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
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
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 687.874691890000000000
          Top = 7.779530000000001000
          Width = 359.055118110000000000
          Height = 18.897637800000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[vNomeEmpresa]')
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
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 85.606370000000000000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Pedido')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 115.149660000000000000
          Top = 85.606370000000000000
          Width = 56.692950000000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Emiss'#227'o')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 246.787570000000000000
          Top = 85.606370000000000000
          Width = 301.157451020000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Cliente')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 703.811380000000000000
          Top = 85.606370000000000000
          Width = 71.811021180000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Sub-Total')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 981.339258820000000000
          Top = 85.606370000000000000
          Width = 64.251961180000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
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
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 173.606370000000000000
          Top = 85.606370000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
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
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 778.346940000000000000
          Top = 85.606370000000000000
          Width = 68.031491180000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Desconto')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 848.055660000000000000
          Top = 85.606370000000000000
          Width = 68.031491180000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Acr'#233'scimo')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 550.323130000000000000
          Top = 85.606370000000000000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Forma Pagamento')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 918.425790000000000000
          Top = 85.606370000000000000
          Width = 60.472431180000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Saldo Flex')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          AllowVectorExport = True
          Left = 49.000000000000000000
          Top = 86.102350000000000000
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Nota Fiscal')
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
        Width = 1046.929810000000000000
        Condition = 'frxDBDatasetRELATORIO_PEDIDO."PEV_QUEBRA"'
        object Memo31: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Top = 1.889763780000010000
          Width = 1033.100869720000000000
          Height = 18.897637800000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PEDIDO."PEV_TIT_QUEBRA"]')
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
        Height = 18.897637800000000000
        Top = 268.346630000000000000
        Width = 1046.929810000000000000
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 692.811380000000000000
          Top = 1.889763780000010000
          Width = 71.811021180000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRELATORIO_PEDIDO
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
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
            
              '[SUM(<frxDBDatasetRELATORIO_PEDIDO."PEV_SUB_TOTAL">,MasterData1)' +
              ']')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 981.339258820000000000
          Top = 1.889763780000010000
          Width = 64.251961180000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRELATORIO_PEDIDO
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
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
            
              '[SUM(<frxDBDatasetRELATORIO_PEDIDO."PEV_VALOR_TOTAL">,MasterData' +
              '1)]')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 639.094930000000000000
          Top = 1.889763780000010000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Totais: ')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 768.346940000000000000
          Top = 1.889763780000010000
          Width = 71.811021180000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRELATORIO_PEDIDO
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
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
            
              '[SUM(<frxDBDatasetRELATORIO_PEDIDO."PEV_VALOR_DESCONTO">,MasterD' +
              'ata1)]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 844.055660000000000000
          Top = 1.889763780000010000
          Width = 68.031491180000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRELATORIO_PEDIDO
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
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
            
              '[SUM(<frxDBDatasetRELATORIO_PEDIDO."PEV_VALOR_ACRESCIMO">,Master' +
              'Data1)]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 77.716450000000000000
          Top = 1.889763780000010000
          Width = 75.590551180000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRELATORIO_PEDIDO
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[COUNT(MasterData1)]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Top = 1.889763780000010000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Listado: ')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 916.425790000000000000
          Top = 1.889763780000010000
          Width = 60.472431180000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRELATORIO_PEDIDO
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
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
            
              '[SUM(<frxDBDatasetRELATORIO_PEDIDO."PEV_SALDO_FLEX">,MasterData1' +
              ')]')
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
        Top = 309.921460000000000000
        Width = 1046.929810000000000000
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 692.590910000000000000
          Top = 2.779530000000022000
          Width = 71.811021180000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRELATORIO_PEDIDO
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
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
            
              '[SUM(<frxDBDatasetRELATORIO_PEDIDO."PEV_SUB_TOTAL">,MasterData1)' +
              ']')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 981.339258820000000000
          Top = 2.779530000000022000
          Width = 64.251961180000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRELATORIO_PEDIDO
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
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
            
              '[SUM(<frxDBDatasetRELATORIO_PEDIDO."PEV_VALOR_TOTAL">,MasterData' +
              '1)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 544.386210000000000000
          Top = 2.779530000000022000
          Width = 143.622140000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Totais Geral:  ')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 768.126470000000000000
          Top = 2.779530000000022000
          Width = 71.811021180000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRELATORIO_PEDIDO
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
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
            
              '[SUM(<frxDBDatasetRELATORIO_PEDIDO."PEV_VALOR_DESCONTO">,MasterD' +
              'ata1)]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 843.835190000000000000
          Top = 2.779530000000022000
          Width = 68.031491180000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRELATORIO_PEDIDO
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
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
            
              '[SUM(<frxDBDatasetRELATORIO_PEDIDO."PEV_VALOR_ACRESCIMO">,Master' +
              'Data1)]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 77.495980000000000000
          Top = 2.779529999999966000
          Width = 75.590551180000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRELATORIO_PEDIDO
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[COUNT(MasterData1)]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = -0.220470000000000000
          Top = 2.779529999999966000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Listado: ')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Left = 916.425790000000000000
          Top = 2.779530000000022000
          Width = 60.472431180000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRELATORIO_PEDIDO
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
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
            
              '[SUM(<frxDBDatasetRELATORIO_PEDIDO."PEV_SALDO_FLEX">,MasterData1' +
              ')]')
          ParentFont = False
        end
      end
    end
  end
  object fdqryIMPRIME_PEDIDO_VENDA: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      
        'select                                                          ' +
        '                                             '
      '     tb_pedido_venda.pev_empresa,'
      
        '     tb_pedido_venda.pev_id,                                    ' +
        '                                              '
      
        '     tb_pedido_venda.pev_dt_emissao,                            ' +
        '                                              '
      
        '     tb_pedido_venda.pev_sub_total,                             ' +
        '                                              '
      
        '     coalesce(tb_pedido_venda.pev_saldo_flex, 0) as pev_saldo_fl' +
        'ex,        '
      
        '     tb_pedido_venda.pev_valor_total,                           ' +
        '                                              '
      
        '     tb_pedido_venda.pev_valor_desconto,                        ' +
        '                                              '
      
        '     tb_pedido_venda.pev_valor_acrescimo,                       ' +
        '                                              '
      '     case tb_pedido_venda.pev_status when '#39'A'#39' then '#39'ABERTO'#39
      '                                     when '#39'F'#39' then '#39'FATURADO'#39
      '                                     when '#39'C'#39' then '#39'CANCELADO'#39
      
        '     end as pev_status,                                         ' +
        '                                              '
      
        '     tb_pedido_venda.pev_valor_comissao,                        ' +
        '                                              '
      '     tb_cliente.cli_rsocial_nome,      '
      '     tb_cliente_grupo.clig_descricao,'
      
        '     tb_vendedor.vdr_rsocial_nome,                              ' +
        '                                              '
      
        '     tb_forma_pagto.fpg_descricao,                              ' +
        '                                              '
      
        '     tb_pedido_venda.pev_cliente,                               ' +
        '                                              '
      
        '     tb_pedido_venda.pev_vendedor,                              ' +
        '                                              '
      
        '     tb_pedido_venda.pev_forma_pagamento,                       ' +
        '                                              '
      
        '     tb_pedido_venda.pev_dt_faturamento,                        ' +
        '                                              '
      
        '     tb_pedido_venda.pev_natureza_operacao,                     ' +
        '                                              '
      '     tb_pedido_venda.pev_classificacao,'
      '     tb_natureza_operacao.nop_descricao,'
      
        '     case :pQuebra when '#39'C'#39' then '#39'CIDADE: '#39' || tb_cidade.cid_nom' +
        'e'
      
        '                   when '#39'E'#39' then '#39'DT. EMISS'#195'O: '#39' || tb_pedido_ve' +
        'nda.pev_dt_emissao'
      
        '                   when '#39'F'#39' then '#39'DT. FATURAMENTO: '#39' || tb_pedid' +
        'o_venda.pev_dt_faturamento'
      
        '                   when '#39'P'#39' then '#39'FORMA PGTO: '#39' || tb_pedido_ven' +
        'da.pev_forma_pagamento || '#39' - '#39' || tb_forma_pagto.fpg_descricao'
      
        '                   when '#39'N'#39' then '#39'NAT. OPERA'#199#195'O: '#39' || tb_naturez' +
        'a_operacao.nop_descricao || '#39' - '#39' || tb_pedido_venda.pev_naturez' +
        'a_operacao'
      
        '                   when '#39'R'#39' then '#39'REGI'#195'O: '#39' || tb_cliente.cli_re' +
        'giao || '#39' - '#39' || tb_regiao.reg_descricao'
      
        '                   when '#39'V'#39' then '#39'VENDEDOR: '#39' || tb_pedido_venda' +
        '.pev_vendedor || '#39' - '#39' || tb_vendedor.vdr_fantasia_apelido'
      
        '                   when '#39'S'#39' then '#39'CLASSIFICA'#199#195'O: '#39' || tb_pedido_' +
        'venda.pev_classificacao || '#39' - '#39' || tb_classificacao.cla_descric' +
        'ao'
      '     end as pev_tit_quebra,'
      '     case :pQuebra when '#39'C'#39' then tb_cidade.cid_nome'
      '                   when '#39'E'#39' then tb_pedido_venda.pev_dt_emissao'
      
        '                   when '#39'F'#39' then tb_pedido_venda.pev_dt_faturame' +
        'nto'
      '                   when '#39'P'#39' then tb_forma_pagto.fpg_descricao'
      
        '                   when '#39'N'#39' then tb_natureza_operacao.nop_descri' +
        'cao'
      '                   when '#39'R'#39' then tb_regiao.reg_descricao'
      
        '                   when '#39'V'#39' then tb_vendedor.vdr_fantasia_apelid' +
        'o'
      '                   when '#39'S'#39' then tb_classificacao.cla_descricao'
      '     end as pev_quebra,'
      '     tb_nota_fiscal.nf_numero,'
      '     tb_pedido_venda.pev_nota_fiscal'
      ' from tb_pedido_venda                     '
      
        '    left outer join tb_nota_fiscal on (tb_pedido_venda.pev_empre' +
        'sa = tb_nota_fiscal.nf_empresa) and (tb_pedido_venda.pev_nota_fi' +
        'scal = tb_nota_fiscal.nf_id)                                    ' +
        '                                '
      
        '    left outer join tb_cliente on (tb_pedido_venda.pev_cliente =' +
        ' tb_cliente.cli_id) '
      
        '    left outer join tb_vendedor on (tb_pedido_venda.pev_vendedor' +
        ' = tb_vendedor.vdr_id) '
      
        '    left outer join tb_forma_pagto on (tb_pedido_venda.pev_forma' +
        '_pagamento = tb_forma_pagto.fpg_id) '
      
        '    left outer join tb_natureza_operacao on (tb_pedido_venda.pev' +
        '_natureza_operacao = tb_natureza_operacao.nop_id) '
      
        '    left outer join tb_classificacao on (tb_pedido_venda.pev_cla' +
        'ssificacao = tb_classificacao.cla_id)'
      
        '    left outer join tb_cliente_grupo on (tb_cliente.cli_grupo = ' +
        'tb_cliente_grupo.clig_id)'
      
        '    left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cid' +
        'ade.cid_id)'
      
        '    left outer join tb_regiao on (tb_cliente.cli_regiao = tb_reg' +
        'iao.reg_id)'
      'where '
      '   ('
      '      (tb_pedido_venda.pev_empresa = :pdv_empresa)'
      '   )'
      
        'order by pev_quebra, tb_pedido_venda.pev_dt_emissao, tb_pedido_v' +
        'enda.pev_id')
    Left = 640
    Top = 163
    ParamData = <
      item
        Name = 'PQUEBRA'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 1
        Value = Null
      end
      item
        Name = 'PDV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryIMPRIME_PEDIDO_VENDAPEV_ID: TIntegerField
      FieldName = 'PEV_ID'
      Origin = 'PEV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIME_PEDIDO_VENDAPEV_DT_EMISSAO: TDateField
      FieldName = 'PEV_DT_EMISSAO'
      Origin = 'PEV_DT_EMISSAO'
    end
    object fdqryIMPRIME_PEDIDO_VENDAPEV_SUB_TOTAL: TBCDField
      FieldName = 'PEV_SUB_TOTAL'
      Origin = 'PEV_SUB_TOTAL'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIME_PEDIDO_VENDAPEV_VALOR_TOTAL: TBCDField
      FieldName = 'PEV_VALOR_TOTAL'
      Origin = 'PEV_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIME_PEDIDO_VENDAPEV_VALOR_COMISSAO: TBCDField
      FieldName = 'PEV_VALOR_COMISSAO'
      Origin = 'PEV_VALOR_COMISSAO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIME_PEDIDO_VENDACLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIME_PEDIDO_VENDAVDR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIME_PEDIDO_VENDAFPG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_DESCRICAO'
      Origin = 'FPG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIME_PEDIDO_VENDAPEV_CLIENTE: TIntegerField
      FieldName = 'PEV_CLIENTE'
      Origin = 'PEV_CLIENTE'
    end
    object fdqryIMPRIME_PEDIDO_VENDAPEV_VENDEDOR: TIntegerField
      FieldName = 'PEV_VENDEDOR'
      Origin = 'PEV_VENDEDOR'
    end
    object fdqryIMPRIME_PEDIDO_VENDAPEV_FORMA_PAGAMENTO: TIntegerField
      FieldName = 'PEV_FORMA_PAGAMENTO'
      Origin = 'PEV_FORMA_PAGAMENTO'
    end
    object fdqryIMPRIME_PEDIDO_VENDAPEV_DT_FATURAMENTO: TDateField
      FieldName = 'PEV_DT_FATURAMENTO'
      Origin = 'PEV_DT_FATURAMENTO'
    end
    object fdqryIMPRIME_PEDIDO_VENDAPEV_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_STATUS'
      Origin = 'PEV_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 9
    end
    object fdqryIMPRIME_PEDIDO_VENDANOP_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOP_DESCRICAO'
      Origin = 'NOP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIME_PEDIDO_VENDAPEV_VALOR_DESCONTO: TBCDField
      FieldName = 'PEV_VALOR_DESCONTO'
      Origin = 'PEV_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIME_PEDIDO_VENDAPEV_VALOR_ACRESCIMO: TBCDField
      FieldName = 'PEV_VALOR_ACRESCIMO'
      Origin = 'PEV_VALOR_ACRESCIMO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIME_PEDIDO_VENDACLIG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLIG_DESCRICAO'
      Origin = 'CLIG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIME_PEDIDO_VENDAPEV_NATUREZA_OPERACAO: TIntegerField
      FieldName = 'PEV_NATUREZA_OPERACAO'
      Origin = 'PEV_NATUREZA_OPERACAO'
    end
    object fdqryIMPRIME_PEDIDO_VENDAPEV_QUEBRA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_QUEBRA'
      Origin = 'PEV_QUEBRA'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIME_PEDIDO_VENDAPEV_TIT_QUEBRA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_TIT_QUEBRA'
      Origin = 'PEV_TIT_QUEBRA'
      ProviderFlags = []
      ReadOnly = True
      Size = 129
    end
    object fdqryIMPRIME_PEDIDO_VENDAPEV_EMPRESA: TIntegerField
      FieldName = 'PEV_EMPRESA'
      Origin = 'PEV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIME_PEDIDO_VENDAPEV_SALDO_FLEX: TBCDField
      DisplayLabel = 'Saldo Flex'
      FieldName = 'PEV_SALDO_FLEX'
      Origin = 'PEV_SALDO_FLEX'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIME_PEDIDO_VENDAPEV_CLASSIFICACAO: TIntegerField
      FieldName = 'PEV_CLASSIFICACAO'
      Origin = 'PEV_CLASSIFICACAO'
    end
    object fdqryIMPRIME_PEDIDO_VENDAPEV_NOTA_FISCAL: TIntegerField
      FieldName = 'PEV_NOTA_FISCAL'
      Origin = 'PEV_NOTA_FISCAL'
    end
    object fdqryIMPRIME_PEDIDO_VENDANF_NUMERO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object fdqryREL_VENDAS_PRODUTOS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select'
      '       sp_relatorio_produtos_vendidos.empresa as pevi_empresa,'
      
        '       sp_relatorio_produtos_vendidos.agrupar_codigo as prd_codi' +
        'go,'
      '       sum(sp_relatorio_produtos_vendidos.pis) as prd_pis,'
      '       sum(sp_relatorio_produtos_vendidos.cofins) as prd_cofins,'
      
        '       coalesce (sp_relatorio_produtos_vendidos.agrupar_descrica' +
        'o, '#39'SEM '#39' || :tipo) as prd_descricao,'
      
        '       sum(sp_relatorio_produtos_vendidos.custo_total) as pevi_c' +
        'usto_total,'
      
        '       sum(sp_relatorio_produtos_vendidos.quantidade) as pevi_qu' +
        'antidade,'
      
        '       sum(sp_relatorio_produtos_vendidos.venda_total) as pevi_i' +
        'tem_total,'
      
        '       sum(sp_relatorio_produtos_vendidos.vlr_devolvido) as pevi' +
        '_devolvido,'
      
        '       sum(sp_relatorio_produtos_vendidos.qtd_devolvido) as pevi' +
        '_qtde_dev,'
      
        '       sum(sp_relatorio_produtos_vendidos.custo_devolvido) as pe' +
        'vi_custo_dev,'
      
        '       case when sum(sp_relatorio_produtos_vendidos.custo_total)' +
        ' > 0 then ((sum(sp_relatorio_produtos_vendidos.venda_total) - su' +
        'm(sp_relatorio_produtos_vendidos.custo_total)) / sum(sp_relatori' +
        'o_produtos_vendidos.custo_total) * 100)'
      
        '                                                                ' +
        '     else 0'
      '       end as pevi_margem,'
      
        '       sum(sp_relatorio_produtos_vendidos.saldo_normal) as pevi_' +
        'saldo_normal,'
      
        '       sum(sp_relatorio_produtos_vendidos.saldo_previsto) as pev' +
        'i_saldo_previsto'
      'from sp_relatorio_produtos_vendidos(:sistema,'
      '                                    :localvenda,'
      '                                    :status,'
      '                                    :tipo,'
      '                                    :ordem,'
      '                                    :empresa,'
      '                                    :grupo,'
      '                                    :marca,'
      '                                    :produto,'
      '                                    :cliente,'
      '                                    :vendedor,'
      '                                    :cidade,'
      '                                    :estado,'
      '                                    :natop,'
      '                                    :classificacao,'
      '                                    :data_inicial,'
      '                                    :data_final)'
      'group by pevi_empresa,prd_codigo, prd_descricao')
    Left = 840
    Top = 117
    ParamData = <
      item
        Name = 'TIPO'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 5
        Value = Null
      end
      item
        Name = 'SISTEMA'
        DataType = ftString
        ParamType = ptInput
        Size = 1
      end
      item
        Name = 'LOCALVENDA'
        DataType = ftString
        ParamType = ptInput
        Size = 1
      end
      item
        Name = 'STATUS'
        DataType = ftString
        ParamType = ptInput
        Size = 1
      end
      item
        Name = 'ORDEM'
        DataType = ftString
        ParamType = ptInput
        Size = 10
      end
      item
        Name = 'EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'GRUPO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'MARCA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VENDEDOR'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CIDADE'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'ESTADO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'NATOP'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CLASSIFICACAO'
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
    object fdqryREL_VENDAS_PRODUTOSPEVI_EMPRESA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_EMPRESA'
      Origin = 'PEVI_EMPRESA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_VENDAS_PRODUTOSPRD_CODIGO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_CODIGO'
      Origin = 'PRD_CODIGO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_VENDAS_PRODUTOSPRD_PIS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PIS'
      Origin = 'PRD_PIS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_VENDAS_PRODUTOSPRD_COFINS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_COFINS'
      Origin = 'PRD_COFINS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_VENDAS_PRODUTOSPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_VENDAS_PRODUTOSPEVI_CUSTO_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_CUSTO_TOTAL'
      Origin = 'PEVI_CUSTO_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_VENDAS_PRODUTOSPEVI_QUANTIDADE: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_QUANTIDADE'
      Origin = 'PEVI_QUANTIDADE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryREL_VENDAS_PRODUTOSPEVI_ITEM_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_ITEM_TOTAL'
      Origin = 'PEVI_ITEM_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_VENDAS_PRODUTOSPEVI_DEVOLVIDO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_DEVOLVIDO'
      Origin = 'PEVI_DEVOLVIDO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_VENDAS_PRODUTOSPEVI_QTDE_DEV: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_QTDE_DEV'
      Origin = 'PEVI_QTDE_DEV'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryREL_VENDAS_PRODUTOSPEVI_CUSTO_DEV: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_CUSTO_DEV'
      Origin = 'PEVI_CUSTO_DEV'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_VENDAS_PRODUTOSPEVI_MARGEM: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_MARGEM'
      Origin = 'PEVI_MARGEM'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryREL_VENDAS_PRODUTOSPEVI_SALDO_NORMAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_SALDO_NORMAL'
      Origin = 'PEVI_SALDO_NORMAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryREL_VENDAS_PRODUTOSPEVI_SALDO_PREVISTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_SALDO_PREVISTO'
      Origin = 'PEVI_SALDO_PREVISTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
  end
  object frxdbdtstGRAFICO_VENDAS_PRODUTOS: TfrxDBDataset
    UserName = 'frxDBDatasetGRAFICO_VENDAS_NAYNA'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PRD_CODIGO=PRD_CODIGO'
      'PEVI_ITEM_TOTAL=PEVI_ITEM_TOTAL'
      'PRD_DESCRICAO=PRD_DESCRICAO')
    DataSet = fdqryREL_VENDAS_PRODUTOS
    BCDToCurrency = False
    DataSetOptions = []
    Left = 840
    Top = 165
  end
  object frxrprtGRAFICO_VENDAS_PRODUTOS: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42166.719471493050000000
    ReportOptions.LastChange = 42166.719471493050000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 840
    Top = 212
    Datasets = <>
    Variables = <>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
    end
  end
  object fdmtbPEDIDO_COMPRA_ITENS: TFDMemTable
    FieldDefs = <>
    IndexDefs = <
      item
        Name = 'fdmtbXML_ITENSIndex2'
        Fields = 'ITEM_SEQ'
        Options = [ixPrimary]
      end>
    IndexFieldNames = 'ITEM_SEQ'
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    FormatOptions.AssignedValues = [fvSortOptions]
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvUpdateMode, uvCheckRequired]
    UpdateOptions.CheckRequired = False
    StoreDefs = True
    Left = 264
    Top = 259
    object fdmtbPEDIDO_COMPRA_ITENSITEM_SEQ: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'ITEM_SEQ'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object fdmtbPEDIDO_COMPRA_ITENSITEM_COD_PROD: TIntegerField
      DisplayLabel = 'C'#243'd. Produto XML'
      FieldName = 'ITEM_COD_PROD'
    end
    object fdmtbPEDIDO_COMPRA_ITENSITEM_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o XML'
      FieldName = 'ITEM_DESCRICAO'
      Size = 80
    end
    object fdmtbPEDIDO_COMPRA_ITENSITEM_PROD_ID: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'ITEM_PROD_ID'
    end
    object fdmtbPEDIDO_COMPRA_ITENSITEM_PROD_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Produto'
      FieldName = 'ITEM_PROD_DESCRICAO'
      Size = 100
    end
    object fdmtbPEDIDO_COMPRA_ITENSITEM_UN: TStringField
      DisplayLabel = 'UN'
      FieldName = 'ITEM_UN'
      Size = 10
    end
    object fdmtbPEDIDO_COMPRA_ITENSITEM_QTDE: TCurrencyField
      DisplayLabel = 'Quantidade'
      FieldName = 'ITEM_QTDE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      currency = False
    end
    object fdmtbPEDIDO_COMPRA_ITENSITEM_VALOR_UNITARIO: TCurrencyField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'ITEM_VALOR_UNITARIO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = False
    end
    object fdmtbPEDIDO_COMPRA_ITENSITEM_VALOR_TOTAL: TCurrencyField
      DisplayLabel = 'Valor Total'
      FieldName = 'ITEM_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = False
    end
  end
  object dsPEDIDO_COMPRA_ITENS: TDataSource
    DataSet = fdmtbPEDIDO_COMPRA_ITENS
    Left = 264
    Top = 306
  end
  object fdqryIMPORTAR_PEDIDO_COMPRA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_pedido_compra.pdc_empresa,'
      '    tb_pedido_compra.pdc_id,'
      '    tb_pedido_compra.pdc_dt_emissao,'
      '    tb_pedido_compra.pdc_fornecedor,'
      '    tb_pedido_compra.pdc_valor_total,'
      '    tb_fornecedor.for_rsocial_nome'
      'from tb_pedido_compra'
      
        '   left outer join tb_fornecedor on (tb_pedido_compra.pdc_fornec' +
        'edor = tb_fornecedor.for_id)'
      'where '
      '   ('
      '      (tb_pedido_compra.pdc_empresa = :pdc_empresa)'
      '   and '
      '      (tb_pedido_compra.pdc_id = :pdc_id)'
      '   )'
      '')
    Left = 441
    Top = 306
    ParamData = <
      item
        Name = 'PDC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PDC_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMPORTAR_PEDIDO_COMPRAPDC_EMPRESA: TIntegerField
      FieldName = 'PDC_EMPRESA'
      Origin = 'PDC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPORTAR_PEDIDO_COMPRAPDC_ID: TIntegerField
      FieldName = 'PDC_ID'
      Origin = 'PDC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPORTAR_PEDIDO_COMPRAPDC_DT_EMISSAO: TDateField
      FieldName = 'PDC_DT_EMISSAO'
      Origin = 'PDC_DT_EMISSAO'
    end
    object fdqryIMPORTAR_PEDIDO_COMPRAPDC_FORNECEDOR: TIntegerField
      FieldName = 'PDC_FORNECEDOR'
      Origin = 'PDC_FORNECEDOR'
    end
    object fdqryIMPORTAR_PEDIDO_COMPRAPDC_VALOR_TOTAL: TBCDField
      FieldName = 'PDC_VALOR_TOTAL'
      Origin = 'PDC_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_PEDIDO_COMPRAFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsIMPORTAR_PEDIDO_COMPRA: TDataSource
    AutoEdit = False
    DataSet = fdqryIMPORTAR_PEDIDO_COMPRA
    Left = 441
    Top = 353
  end
  object fdqryIMPORTAR_PEDIDO_COMPRA_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_pedido_compra_item.pdci_empresa,'
      '    tb_pedido_compra_item.pdci_pedido_compra,'
      '    tb_pedido_compra_item.pdci_sequencia,'
      '    tb_pedido_compra_item.pdci_grade,'
      '    tb_pedido_compra_item.pdci_produto,'
      '    tb_pedido_compra_item.pdci_descricao,'
      '    tb_pedido_compra_item.pdci_quantidade,'
      '    tb_pedido_compra_item.pdci_valor_unitario,'
      '    tb_pedido_compra_item.pdci_valor_total,'
      '    tb_pedido_compra_item.pdci_unidade,'
      '    tb_pedido_compra_item.pdci_tipo_produto,'
      '    tb_pedido_compra_item.pdci_qtde_estoque,'
      '    tb_produto.prd_descricao,'
      '    tb_grade.gra_descricao'
      'from tb_pedido_compra_item'
      
        '   left outer join tb_produto on (tb_pedido_compra_item.pdci_emp' +
        'resa = tb_produto.prd_empresa) and (tb_pedido_compra_item.pdci_p' +
        'roduto = tb_produto.prd_id)'
      
        '   left outer join tb_grade on (tb_pedido_compra_item.pdci_grade' +
        ' = tb_grade.gra_id)'
      'where '
      '   ('
      '      (tb_pedido_compra_item.pdci_empresa = :pdci_empresa)'
      '   and '
      
        '      (tb_pedido_compra_item.pdci_pedido_compra = :pdci_pedido_c' +
        'ompra)'
      '   )'
      'order by tb_pedido_compra_item.pdci_sequencia')
    Left = 840
    Top = 306
    ParamData = <
      item
        Name = 'PDCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PDCI_PEDIDO_COMPRA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_EMPRESA: TIntegerField
      FieldName = 'PDCI_EMPRESA'
      Origin = 'PDCI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_PEDIDO_COMPRA: TIntegerField
      FieldName = 'PDCI_PEDIDO_COMPRA'
      Origin = 'PDCI_PEDIDO_COMPRA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_SEQUENCIA: TIntegerField
      FieldName = 'PDCI_SEQUENCIA'
      Origin = 'PDCI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_GRADE: TIntegerField
      FieldName = 'PDCI_GRADE'
      Origin = 'PDCI_GRADE'
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_PRODUTO: TIntegerField
      FieldName = 'PDCI_PRODUTO'
      Origin = 'PDCI_PRODUTO'
      Required = True
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_DESCRICAO: TStringField
      FieldName = 'PDCI_DESCRICAO'
      Origin = 'PDCI_DESCRICAO'
      Size = 100
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE: TFMTBCDField
      FieldName = 'PDCI_QUANTIDADE'
      Origin = 'PDCI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO: TFMTBCDField
      FieldName = 'PDCI_VALOR_UNITARIO'
      Origin = 'PDCI_VALOR_UNITARIO'
      Precision = 18
      Size = 10
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_VALOR_TOTAL: TBCDField
      FieldName = 'PDCI_VALOR_TOTAL'
      Origin = 'PDCI_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_UNIDADE: TStringField
      FieldName = 'PDCI_UNIDADE'
      Origin = 'PDCI_UNIDADE'
      Size = 3
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_TIPO_PRODUTO: TStringField
      FieldName = 'PDCI_TIPO_PRODUTO'
      Origin = 'PDCI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE: TFMTBCDField
      FieldName = 'PDCI_QTDE_ESTOQUE'
      Origin = 'PDCI_QTDE_ESTOQUE'
      Precision = 18
      Size = 6
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMGRA_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'GRA_DESCRICAO'
      Origin = 'GRA_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object fdqryREL_VENDAS_PRODUTOS_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select'
      '       sp_relatorio_produtos_vendidos.empresa as pevi_empresa,'
      '       sp_relatorio_produtos_vendidos.produto as pevi_produto,'
      
        '       sp_relatorio_produtos_vendidos.produto_descricao as prd_d' +
        'escricao,'
      '       sp_relatorio_produtos_vendidos.pis as prd_pis,'
      '       sp_relatorio_produtos_vendidos.cofins as prd_cofins,'
      
        '       sum(sp_relatorio_produtos_vendidos.custo_total) as pevi_c' +
        'usto_total,'
      
        '       sum(sp_relatorio_produtos_vendidos.quantidade) as pevi_qu' +
        'antidade,'
      
        '       sum(sp_relatorio_produtos_vendidos.venda_total) as pevi_v' +
        'alor_total,'
      
        '       sum(sp_relatorio_produtos_vendidos.vlr_devolvido) as pevi' +
        '_devolvido,'
      
        '       sum(sp_relatorio_produtos_vendidos.qtd_devolvido) as pevi' +
        '_qtde_dev,'
      
        '       case when sum(sp_relatorio_produtos_vendidos.custo_total)' +
        ' > 0 then ((sum(sp_relatorio_produtos_vendidos.venda_total) - su' +
        'm(sp_relatorio_produtos_vendidos.custo_total)) / sum(sp_relatori' +
        'o_produtos_vendidos.custo_total) * 100)'
      
        '                                                                ' +
        '     else 0'
      '       end as pevi_margem'
      
        'from sp_relatorio_produtos_vendidos(:sistema, :status, :tipo, :o' +
        'rdem, :empresa, :grupo, :marca, :produto, :cliente, :vendedor, :' +
        'cidade, :estado, :natop, :data_inicial, :data_final)'
      'where'
      
        '  (sp_relatorio_produtos_vendidos.agrupar_codigo = :agrupar_codi' +
        'go)'
      
        'group by pevi_empresa, pevi_produto, prd_descricao, prd_pis, prd' +
        '_cofins')
    Left = 840
    Top = 259
    ParamData = <
      item
        Name = 'SISTEMA'
        DataType = ftString
        ParamType = ptInput
        Size = 1
        Value = Null
      end
      item
        Name = 'STATUS'
        DataType = ftString
        ParamType = ptInput
        Size = 1
      end
      item
        Name = 'TIPO'
        DataType = ftString
        ParamType = ptInput
        Size = 10
        Value = Null
      end
      item
        Name = 'ORDEM'
        DataType = ftString
        ParamType = ptInput
        Size = 10
      end
      item
        Name = 'EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'GRUPO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'MARCA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VENDEDOR'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CIDADE'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'ESTADO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'NATOP'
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
      end
      item
        Name = 'AGRUPAR_CODIGO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryREL_VENDAS_PRODUTOS_ITEMPEVI_EMPRESA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_EMPRESA'
      Origin = 'PEVI_EMPRESA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_VENDAS_PRODUTOS_ITEMPEVI_PRODUTO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_PRODUTO'
      Origin = 'PEVI_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_VENDAS_PRODUTOS_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_VENDAS_PRODUTOS_ITEMPEVI_CUSTO_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_CUSTO_TOTAL'
      Origin = 'PEVI_CUSTO_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_VENDAS_PRODUTOS_ITEMPEVI_QUANTIDADE: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_QUANTIDADE'
      Origin = 'PEVI_QUANTIDADE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryREL_VENDAS_PRODUTOS_ITEMPEVI_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_VALOR_TOTAL'
      Origin = 'PEVI_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_VENDAS_PRODUTOS_ITEMPRD_PIS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PIS'
      Origin = 'PRD_PIS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_VENDAS_PRODUTOS_ITEMPRD_COFINS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_COFINS'
      Origin = 'PRD_COFINS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_VENDAS_PRODUTOS_ITEMPEVI_MARGEM: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_MARGEM'
      Origin = 'PEVI_MARGEM'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryREL_VENDAS_PRODUTOS_ITEMPEVI_DEVOLVIDO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_DEVOLVIDO'
      Origin = 'PEVI_DEVOLVIDO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_VENDAS_PRODUTOS_ITEMPEVI_QTDE_DEV: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_QTDE_DEV'
      Origin = 'PEVI_QTDE_DEV'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
  end
  object fdqryREL_GRUPO_CLIENTE: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      
        ' select                                                         ' +
        '                                              '
      '     tb_pedido_venda.pev_empresa,'
      '     Sum(tb_pedido_venda.pev_valor_total) as pev_valor_total,'
      '     tb_pedido_venda.pev_cliente,'
      
        '     tb_cliente.cli_rsocial_nome,                               ' +
        '                                              '
      
        '     tb_natureza_operacao.nop_descricao                         ' +
        '                                              '
      
        ' from tb_pedido_venda                                           ' +
        '                                              '
      
        '    left outer join tb_cliente on (tb_pedido_venda.pev_cliente =' +
        ' tb_cliente.cli_id) '
      
        '    left outer join tb_natureza_operacao on (tb_pedido_venda.pev' +
        '_natureza_operacao = tb_natureza_operacao.nop_id) '
      
        '    left outer join tb_cliente_grupo on (tb_cliente.cli_grupo = ' +
        'tb_cliente_grupo.clig_id) '
      'where '
      '   ('
      '      (tb_pedido_venda.pev_empresa = :pdv_empresa)'
      '   )'
      ''
      'group by tb_pedido_venda.pev_empresa,'
      '         tb_cliente.cli_rsocial_nome,'
      '         tb_pedido_venda.pev_cliente,'
      '         tb_natureza_operacao.nop_descricao'
      ''
      
        'order by tb_natureza_operacao.nop_descricao, tb_cliente.cli_rsoc' +
        'ial_nome')
    Left = 1038
    Top = 117
    ParamData = <
      item
        Name = 'PDV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryREL_GRUPO_CLIENTEPEV_EMPRESA: TIntegerField
      FieldName = 'PEV_EMPRESA'
      Origin = 'PEV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_GRUPO_CLIENTEPEV_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_VALOR_TOTAL'
      Origin = 'PEV_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_GRUPO_CLIENTECLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_GRUPO_CLIENTEPEV_CLIENTE: TIntegerField
      FieldName = 'PEV_CLIENTE'
      Origin = 'PEV_CLIENTE'
    end
    object fdqryREL_GRUPO_CLIENTENOP_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOP_DESCRICAO'
      Origin = 'NOP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object frxdbdtstREL_GRUPO_CLIENTE: TfrxDBDataset
    UserName = 'frxDBDatasetREL_GRUPO_CLIENTE'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PEV_EMPRESA=PEV_EMPRESA'
      'PEV_VALOR_TOTAL=PEV_VALOR_TOTAL'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'PEV_CLIENTE=PEV_CLIENTE'
      'NOP_DESCRICAO=NOP_DESCRICAO')
    DataSet = fdqryREL_GRUPO_CLIENTE
    BCDToCurrency = False
    DataSetOptions = []
    Left = 1038
    Top = 165
  end
  object frxrprtREL_GRUPO_CLIENTE: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 42182.408363587970000000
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
    Left = 1038
    Top = 212
    Datasets = <
      item
        DataSet = frxdbdtstREL_GRUPO_CLIENTE
        DataSetName = 'frxDBDatasetREL_GRUPO_CLIENTE'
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
        Name = 'vDescFiltros2'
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
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 362.834880000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 1.000000000000000000
          Width = 680.315400000000000000
          Height = 15.118110240000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 680.315400000000000000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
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
        Height = 18.897650000000000000
        Top = 226.771800000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstREL_GRUPO_CLIENTE
        DataSetName = 'frxDBDatasetREL_GRUPO_CLIENTE'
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
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDOCLI_RSOCIAL_NOME: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 2.000000000000000000
          Width = 651.212801020000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_GRUPO_CLIENTE
          DataSetName = 'frxDBDatasetREL_GRUPO_CLIENTE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetREL_GRUPO_CLIENTE."PEV_CLIENTE">] - [<frxDBDataset' +
              'REL_GRUPO_CLIENTE."CLI_RSOCIAL_NOME">]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object frxDBDatasetRELATORIO_PEDIDOPEV_VALOR_TOTAL: TfrxMemoView
          AllowVectorExport = True
          Left = 654.662078820000000000
          Top = 2.000000000000000000
          Width = 98.267731180000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_GRUPO_CLIENTE
          DataSetName = 'frxDBDatasetREL_GRUPO_CLIENTE'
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
            '[frxDBDatasetREL_GRUPO_CLIENTE."PEV_VALOR_TOTAL"]')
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
        Height = 102.047310000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Top = 83.826840000000000000
          Width = 1046.929810000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 473.244590000000000000
          Top = 35.015745590000000000
          Width = 279.685220000000000000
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
          Left = 473.244590000000000000
          Top = 64.251966060000000000
          Width = 279.685220000000000000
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
          Left = 1.559060000000000000
          Top = 3.779530000000001000
          Width = 468.661720000000000000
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
          Top = 36.015770000000010000
          Width = 468.661720000000000000
          Height = 30.236230240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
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
          Left = 61.590600000000000000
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
          Left = 473.244821890000000000
          Top = 7.779530000000001000
          Width = 279.684988110000000000
          Height = 18.897637800000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[vNomeEmpresa]')
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 191.315090000000000000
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
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 85.606370000000000000
          Width = 651.212598425197100000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Cliente')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 654.662078820000000000
          Top = 85.606370000000000000
          Width = 98.267731180000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Total')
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
        Condition = 'frxDBDatasetREL_GRUPO_CLIENTE."NOP_DESCRICAO"'
        object Memo31: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 150.779530000000000000
          Top = 1.889763780000010000
          Width = 549.921525910000000000
          Height = 18.897637800000000000
          DataSet = frxdbdtstREL_GRUPO_CLIENTE
          DataSetName = 'frxDBDatasetREL_GRUPO_CLIENTE'
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_GRUPO_CLIENTE."NOP_DESCRICAO"]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Top = 1.889763779527556000
          Width = 149.291345910000000000
          Height = 18.897637800000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Natureza de Opera'#231#227'o:')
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
        Height = 34.015757800000000000
        Top = 268.346630000000000000
        Width = 755.906000000000000000
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 658.441608820000000000
          Top = 1.889763780000010000
          Width = 98.267716540000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_GRUPO_CLIENTE
          DataSetName = 'frxDBDatasetREL_GRUPO_CLIENTE'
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
            
              '[SUM(<frxDBDatasetREL_GRUPO_CLIENTE."PEV_VALOR_TOTAL">,MasterDat' +
              'a1)]')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 606.094930000000000000
          Top = 1.889763780000010000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Totais: ')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 77.716450000000000000
          Top = 1.889763779527584000
          Width = 75.590551180000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_GRUPO_CLIENTE
          DataSetName = 'frxDBDatasetREL_GRUPO_CLIENTE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[COUNT(MasterData1)]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Top = 1.889763779527584000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Listado: ')
          ParentFont = False
        end
      end
    end
  end
  object fdqryREL_VENDAS_PRODUTOS_2: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select'
      '    tb_pedido_venda_item.pevi_empresa,'
      '    case :Tipo When '#39'GRUPO'#39' Then tb_produto.prd_grupo'
      '               When '#39'MARCA'#39' Then tb_produto.prd_marca'
      '               When '#39'CIDADE'#39' Then tb_cliente.cli_cidade'
      '               When '#39'VENDEDOR'#39' Then tb_pedido_venda.pev_vendedor'
      '    end as prd_codigo,'
      '    case :Tipo When '#39'GRUPO'#39' Then tb_prod_grupo.pgru_descricao'
      '               When '#39'MARCA'#39' Then tb_prod_marca.pmar_descricao'
      '               When '#39'CIDADE'#39' Then tb_cidade.cid_nome'
      
        '               When '#39'VENDEDOR'#39' Then tb_vendedor.vdr_fantasia_ape' +
        'lido'
      '    end as prd_descricao,'
      
        '    sum(tb_pedido_venda_item.pevi_quantidade * tb_produto.prd_pr' +
        'eco_custo) as pevi_custo_total,'
      
        '    sum(tb_pedido_venda_item.pevi_quantidade) as pevi_quantidade' +
        ','
      
        '    sum(tb_pedido_venda_item.pevi_valor_total) as pevi_item_tota' +
        'l,'
      
        '    (((sum(tb_pedido_venda_item.pevi_valor_total) - sum(tb_pedid' +
        'o_venda_item.pevi_quantidade * tb_produto.prd_preco_custo)) * 10' +
        '0) / sum(tb_pedido_venda_item.pevi_valor_total)) as pevi_margem'
      'from tb_pedido_venda_item'
      
        '   left outer join tb_pedido_venda on (tb_pedido_venda_item.pevi' +
        '_empresa = tb_pedido_venda.pev_empresa) and (tb_pedido_venda_ite' +
        'm.pevi_pedido_venda = tb_pedido_venda.pev_id)'
      
        '   left outer join tb_natureza_operacao on (tb_pedido_venda.pev_' +
        'natureza_operacao = tb_natureza_operacao.nop_id) '
      
        '   left outer join tb_cliente on (tb_pedido_venda.pev_cliente = ' +
        'tb_cliente.cli_id)'
      
        '   left outer join tb_vendedor on (tb_pedido_venda.pev_vendedor ' +
        '= tb_vendedor.vdr_id)'
      
        '   left outer join tb_produto on (tb_pedido_venda_item.pevi_empr' +
        'esa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_pro' +
        'duto = tb_produto.prd_id)'
      
        '   left outer join tb_prod_grupo on (tb_produto.prd_grupo = tb_p' +
        'rod_grupo.pgru_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_marca = tb_p' +
        'rod_marca.pmar_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      'where '
      '   ('
      '      (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)'
      '   and'
      '      (tb_natureza_operacao.nop_gera_financeiro = '#39'S'#39')'
      '   and'
      
        '      (tb_pedido_venda.pev_dt_faturamento between :data_inicial ' +
        'and :data_final)'
      '   )'
      
        'group by tb_pedido_venda_item.pevi_empresa, prd_codigo, prd_desc' +
        'ricao'
      'order by pevi_item_total DESC'
      '')
    Left = 441
    Top = 71
    ParamData = <
      item
        Name = 'TIPO'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 5
        Value = Null
      end
      item
        Name = 'PEVI_EMPRESA'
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
    object IntegerField1: TIntegerField
      FieldName = 'PEVI_EMPRESA'
      Origin = 'PEVI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object IntegerField2: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_CODIGO'
      Origin = 'PRD_CODIGO'
      ProviderFlags = []
      ReadOnly = True
    end
    object StringField1: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object FMTBCDField1: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_CUSTO_TOTAL'
      Origin = 'PEVI_CUSTO_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 12
    end
    object FMTBCDField2: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_QUANTIDADE'
      Origin = 'PEVI_QUANTIDADE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 6
    end
    object BCDField1: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_ITEM_TOTAL'
      Origin = 'PEVI_ITEM_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object FMTBCDField3: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_MARGEM'
      Origin = 'PEVI_MARGEM'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 14
    end
  end
  object fdqryREL_VENDAS_PRODUTOS_ITEM_2: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select'
      '    tb_pedido_venda_item.pevi_empresa,'
      '    tb_pedido_venda_item.pevi_produto,'
      '    tb_produto.prd_descricao,'
      
        '    Sum(tb_pedido_venda_item.pevi_quantidade) as pevi_quantidade' +
        ','
      
        '    Sum(tb_pedido_venda_item.pevi_valor_total) as pevi_valor_tot' +
        'al,'
      
        '    sum(tb_pedido_venda_item.pevi_quantidade * (tb_produto.prd_p' +
        'reco_custo / coalesce(tb_produto.prd_caixa_master, 1))) as pevi_' +
        'custo_total,'
      
        '    (((sum(tb_pedido_venda_item.pevi_valor_total) - sum(tb_pedid' +
        'o_venda_item.pevi_quantidade * tb_produto.prd_preco_custo)) * 10' +
        '0) / sum(tb_pedido_venda_item.pevi_valor_total)) as pevi_margem'
      'from tb_pedido_venda_item'
      
        '   left outer join tb_pedido_venda on (tb_pedido_venda_item.pevi' +
        '_empresa = tb_pedido_venda.pev_empresa) and (tb_pedido_venda_ite' +
        'm.pevi_pedido_venda = tb_pedido_venda.pev_id)'
      
        '   left outer join tb_natureza_operacao on (tb_pedido_venda.pev_' +
        'natureza_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_cliente on (tb_pedido_venda.pev_cliente = ' +
        'tb_cliente.cli_id)'
      
        '   left outer join tb_vendedor on (tb_pedido_venda.pev_vendedor ' +
        '= tb_vendedor.vdr_id)'
      
        '   left outer join tb_produto on (tb_pedido_venda_item.pevi_empr' +
        'esa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_pro' +
        'duto = tb_produto.prd_id)'
      
        '   left outer join tb_prod_grupo on (tb_produto.prd_grupo = tb_p' +
        'rod_grupo.pgru_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_marca = tb_p' +
        'rod_marca.pmar_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      'where '
      '   ('
      '      (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)'
      '   and'
      '      (tb_natureza_operacao.nop_gera_financeiro = '#39'S'#39')'
      '   and'
      '      (tb_pedido_venda_item.pevi_valor_total > 0)'
      '   and'
      
        '      (tb_pedido_venda.pev_dt_faturamento between :data_inicial ' +
        'and :data_final)'
      '   )'
      
        'group by tb_pedido_venda_item.pevi_empresa, tb_pedido_venda_item' +
        '.pevi_produto,  tb_produto.prd_descricao'
      'order by pevi_valor_total DESC')
    Left = 840
    Top = 15
    ParamData = <
      item
        Name = 'PEVI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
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
    object IntegerField3: TIntegerField
      FieldName = 'PEVI_EMPRESA'
      Origin = 'PEVI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object IntegerField4: TIntegerField
      FieldName = 'PEVI_PRODUTO'
      Origin = 'PEVI_PRODUTO'
    end
    object StringField2: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object FMTBCDField4: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_QUANTIDADE'
      Origin = 'PEVI_QUANTIDADE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 6
    end
    object BCDField2: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_VALOR_TOTAL'
      Origin = 'PEVI_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object FMTBCDField5: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_CUSTO_TOTAL'
      Origin = 'PEVI_CUSTO_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 12
    end
    object FMTBCDField6: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_MARGEM'
      Origin = 'PEVI_MARGEM'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 14
    end
  end
  object fdqryETQ_PEDIDO_VENDA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_pedido_venda.pev_empresa,'
      '    tb_pedido_venda.pev_id,'
      '    tb_pedido_venda.pev_volume,'
      '    tb_pedido_venda.pev_dt_emissao,'
      '    tb_pedido_venda.pev_cliente,'
      '    tb_pedido_venda.pev_vendedor,'
      '    tb_pedido_venda.pev_valor_total,'
      '    tb_vendedor.vdr_rsocial_nome, '
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_pedido_venda.pev_carga,'
      '    tb_cliente.cli_fantasia_apelido,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cliente.cli_endereco,'
      
        '    tb_cliente.cli_endereco || '#39', '#39' || tb_cliente.cli_numero as ' +
        'ENDERECO, '
      '    tb_cliente.cli_complemento,'
      '    tb_cliente.cli_numero,'
      '    tb_cliente.cli_bairro,'
      '    tb_cidade.cid_nome,'
      '    tb_estado.est_sigla,'
      '    tb_cliente.cli_telefone,'
      '    tb_cliente.cli_cidade,'
      
        '    tb_cidade.cid_nome || '#39' - '#39' || tb_estado.est_sigla as CIDADE' +
        ','
      '    tb_carga.carg_ajudante,'
      '    tb_carga.carg_transportador,'
      '    tb_transportador.transp_rsocial_nome,'
      '    tb_natureza_operacao.nop_descricao'
      'from tb_pedido_venda'
      
        '   left outer join tb_cliente on (tb_pedido_venda.pev_cliente = ' +
        'tb_cliente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_vendedor on (tb_pedido_venda.pev_vendedor ' +
        '= tb_vendedor.vdr_id)'
      
        '   left outer join tb_carga on (tb_pedido_venda.pev_empresa = tb' +
        '_carga.carg_empresa) and (tb_pedido_venda.pev_carga = tb_carga.c' +
        'arg_id)'
      
        '   left outer join tb_transportador on (tb_carga.carg_transporta' +
        'dor = tb_transportador.transp_id)'
      
        '   left outer join tb_natureza_operacao on (tb_pedido_venda.pev_' +
        'natureza_operacao = tb_natureza_operacao.nop_id)'
      'where '
      '   ('
      '      (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '   and '
      '      (tb_pedido_venda.pev_id = :pev_id)'
      '   )')
    Left = 1038
    Top = 259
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
    object fdqryETQ_PEDIDO_VENDAPEV_EMPRESA: TIntegerField
      FieldName = 'PEV_EMPRESA'
      Origin = 'PEV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryETQ_PEDIDO_VENDAPEV_ID: TIntegerField
      FieldName = 'PEV_ID'
      Origin = 'PEV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryETQ_PEDIDO_VENDAPEV_DT_EMISSAO: TDateField
      FieldName = 'PEV_DT_EMISSAO'
      Origin = 'PEV_DT_EMISSAO'
    end
    object fdqryETQ_PEDIDO_VENDAPEV_CLIENTE: TIntegerField
      FieldName = 'PEV_CLIENTE'
      Origin = 'PEV_CLIENTE'
    end
    object fdqryETQ_PEDIDO_VENDAPEV_VENDEDOR: TIntegerField
      FieldName = 'PEV_VENDEDOR'
      Origin = 'PEV_VENDEDOR'
    end
    object fdqryETQ_PEDIDO_VENDAVDR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryETQ_PEDIDO_VENDACLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryETQ_PEDIDO_VENDAPEV_CARGA: TIntegerField
      FieldName = 'PEV_CARGA'
      Origin = 'PEV_CARGA'
    end
    object fdqryETQ_PEDIDO_VENDACLI_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_FANTASIA_APELIDO'
      Origin = 'CLI_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryETQ_PEDIDO_VENDACLI_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryETQ_PEDIDO_VENDACLI_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryETQ_PEDIDO_VENDACLI_COMPLEMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_COMPLEMENTO'
      Origin = 'CLI_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryETQ_PEDIDO_VENDACLI_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryETQ_PEDIDO_VENDACLI_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryETQ_PEDIDO_VENDACID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryETQ_PEDIDO_VENDAEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryETQ_PEDIDO_VENDACLI_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryETQ_PEDIDO_VENDACLI_CIDADE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CIDADE'
      Origin = 'CLI_CIDADE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryETQ_PEDIDO_VENDAPEV_VALOR_TOTAL: TBCDField
      FieldName = 'PEV_VALOR_TOTAL'
      Origin = 'PEV_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryETQ_PEDIDO_VENDACARG_AJUDANTE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CARG_AJUDANTE'
      Origin = 'CARG_AJUDANTE'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryETQ_PEDIDO_VENDATRANSP_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_RSOCIAL_NOME'
      Origin = 'TRANSP_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 150
    end
    object fdqryETQ_PEDIDO_VENDANOP_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOP_DESCRICAO'
      Origin = 'NOP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryETQ_PEDIDO_VENDACARG_TRANSPORTADOR: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CARG_TRANSPORTADOR'
      Origin = 'CARG_TRANSPORTADOR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryETQ_PEDIDO_VENDAENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ENDERECO'
      Origin = 'ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 112
    end
    object fdqryETQ_PEDIDO_VENDACIDADE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CIDADE'
      Origin = 'CIDADE'
      ProviderFlags = []
      ReadOnly = True
      Size = 85
    end
    object fdqryETQ_PEDIDO_VENDAPEV_VOLUME: TIntegerField
      FieldName = 'PEV_VOLUME'
      Origin = 'PEV_VOLUME'
    end
  end
  object dsETQ_PEDIDO_VENDA: TDataSource
    AutoEdit = False
    DataSet = fdqryETQ_PEDIDO_VENDA
    Left = 1038
    Top = 306
  end
  object fdqryPEDIDO_VENDA_CONFIG: TFDQuery
    OnCalcFields = fdqryTB_PEDIDO_VENDACalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_pedido_venda_config.pvc_empresa,'
      '    tb_pedido_venda_config.pvc_id,'
      '    tb_pedido_venda_config.pvc_percentual_ajuste,'
      '    tb_pedido_venda_config.pvc_tipo_frete,'
      '    tb_pedido_venda_config.pvc_envia_desconto_nota,'
      '    tb_pedido_venda_config.pvc_destaca_transportador_nf,'
      '    tb_pedido_venda_config.pvc_altera_valor_item,'
      '    tb_pedido_venda_config.pvc_altera_descricao_item,'
      '    tb_pedido_venda_config.pvc_tipo_desconto_item,'
      '    tb_pedido_venda_config.pvc_tipo_acrescimo_item,'
      '    tb_pedido_venda_config.pvc_importar_itens,'
      '    tb_pedido_venda_config.pvc_entregar_parcial,'
      '    tb_pedido_venda_config.pvc_gerar_op,'
      '    tb_pedido_venda_config.pvc_bloquear_financeiro,'
      '    tb_pedido_venda_config.pvc_bloquear_estoque,'
      '    tb_pedido_venda_config.pvc_modelo_etiqueta,'
      '    tb_pedido_venda_config.pvc_tipo_impressao,'
      '    tb_pedido_venda_config.pvc_arquivo_impressao,'
      '    tb_pedido_venda_config.pvc_arquivo_espelho,'
      '    tb_pedido_venda_config.pvc_arquivo_cotacao,'
      '    tb_pedido_venda_config.pvc_recalcular_forma_pagto,'
      '    tb_pedido_venda_config.pvc_ordem_itens_imp,'
      '    tb_pedido_venda_config.pvc_recalcula_supervisor,'
      '    tb_pedido_venda_config.pvc_caminho_pdf'
      'from tb_pedido_venda_config'
      'where '
      '   ('
      '      (tb_pedido_venda_config.pvc_empresa = :pvc_empresa)'
      '   )')
    Left = 1038
    Top = 353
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
    object fdqryPEDIDO_VENDA_CONFIGPVC_RECALCULA_SUPERVISOR: TStringField
      FieldName = 'PVC_RECALCULA_SUPERVISOR'
      Origin = 'PVC_RECALCULA_SUPERVISOR'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_ESPELHO: TStringField
      FieldName = 'PVC_ARQUIVO_ESPELHO'
      Origin = 'PVC_ARQUIVO_ESPELHO'
      Size = 255
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_COTACAO: TStringField
      FieldName = 'PVC_ARQUIVO_COTACAO'
      Origin = 'PVC_ARQUIVO_COTACAO'
      Size = 255
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_CAMINHO_PDF: TStringField
      FieldName = 'PVC_CAMINHO_PDF'
      Origin = 'PVC_CAMINHO_PDF'
      Size = 255
    end
  end
  object dsPEDIDO_VENDA_CONFIG: TDataSource
    DataSet = fdqryPEDIDO_VENDA_CONFIG
    Left = 1038
    Top = 400
  end
  object fdqryREL_SEPARAR_PEDIDOS_SEL: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_pedido_venda.pev_empresa,'
      '    tb_pedido_venda.pev_status,'
      '    tb_pedido_venda.pev_id,'
      '    tb_pedido_venda.pev_carga,'
      '    tb_pedido_venda.pev_sel_impressao,'
      '    tb_pedido_venda.pev_carga_ordem,'
      '    tb_pedido_venda.pev_dt_emissao,'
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
      '    tb_regiao.reg_descricao'
      'from tb_pedido_venda'
      
        '   left outer join tb_cliente on (tb_pedido_venda.pev_cliente = ' +
        'tb_cliente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regi' +
        'ao.reg_id)'
      
        '   left outer join tb_vendedor on (tb_pedido_venda.pev_vendedor ' +
        '= tb_vendedor.vdr_id)'
      
        '   left outer join tb_forma_pagto on (tb_pedido_venda.pev_forma_' +
        'pagamento = tb_forma_pagto.fpg_id)'
      
        '   left outer join tb_natureza_operacao on (tb_pedido_venda.pev_' +
        'natureza_operacao = tb_natureza_operacao.nop_id)'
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
    Left = 840
    Top = 71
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
    object fdqryREL_SEPARAR_PEDIDOS_SELPEV_EMPRESA: TIntegerField
      FieldName = 'PEV_EMPRESA'
      Origin = 'PEV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_SEPARAR_PEDIDOS_SELPEV_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PEV_ID'
      Origin = 'PEV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_SEPARAR_PEDIDOS_SELPEV_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'PEV_DT_EMISSAO'
      Origin = 'PEV_DT_EMISSAO'
    end
    object fdqryREL_SEPARAR_PEDIDOS_SELPEV_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'PEV_CLIENTE'
      Origin = 'PEV_CLIENTE'
    end
    object fdqryREL_SEPARAR_PEDIDOS_SELPEV_AJUSTE: TBCDField
      DisplayLabel = 'Ajuste'
      FieldName = 'PEV_AJUSTE'
      Origin = 'PEV_AJUSTE'
      Precision = 18
      Size = 2
    end
    object fdqryREL_SEPARAR_PEDIDOS_SELCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_SEPARAR_PEDIDOS_SELEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'UF'
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryREL_SEPARAR_PEDIDOS_SELCID_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cidade'
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryREL_SEPARAR_PEDIDOS_SELPEV_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'PEV_VALOR_TOTAL'
      Origin = 'PEV_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryREL_SEPARAR_PEDIDOS_SELPEV_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'PEV_PESO_BRUTO'
      Origin = 'PEV_PESO_BRUTO'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
      Size = 2
    end
    object fdqryREL_SEPARAR_PEDIDOS_SELPEV_PESO_LIQUIDO: TBCDField
      DisplayLabel = 'Peso L'#237'quido'
      FieldName = 'PEV_PESO_LIQUIDO'
      Origin = 'PEV_PESO_LIQUIDO'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
      Size = 2
    end
    object fdqryREL_SEPARAR_PEDIDOS_SELPEV_METRAGEM_CUBICA: TBCDField
      DisplayLabel = 'Metragem C'#250'bica'
      FieldName = 'PEV_METRAGEM_CUBICA'
      Origin = 'PEV_METRAGEM_CUBICA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryREL_SEPARAR_PEDIDOS_SELPEV_VOLUME: TIntegerField
      DisplayLabel = 'Volumes'
      FieldName = 'PEV_VOLUME'
      Origin = 'PEV_VOLUME'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryREL_SEPARAR_PEDIDOS_SELCLI_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Endere'#231'o '
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_SEPARAR_PEDIDOS_SELCLI_NUMERO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'N'#250'mero'
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryREL_SEPARAR_PEDIDOS_SELCLI_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Bairro'
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryREL_SEPARAR_PEDIDOS_SELCLI_COMPLEMENTO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Complemento'
      FieldName = 'CLI_COMPLEMENTO'
      Origin = 'CLI_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_SEPARAR_PEDIDOS_SELCLI_REGIAO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Regi'#227'o'
      FieldName = 'CLI_REGIAO'
      Origin = 'CLI_REGIAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_SEPARAR_PEDIDOS_SELPEV_VENDEDOR: TIntegerField
      DisplayLabel = 'Vendedor'
      FieldName = 'PEV_VENDEDOR'
      Origin = 'PEV_VENDEDOR'
    end
    object fdqryREL_SEPARAR_PEDIDOS_SELVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Vendedor'
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_SEPARAR_PEDIDOS_SELFPG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Forma Pagto'
      FieldName = 'FPG_DESCRICAO'
      Origin = 'FPG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_SEPARAR_PEDIDOS_SELPEV_FORMA_PAGAMENTO: TIntegerField
      DisplayLabel = 'Forma Pagto'
      FieldName = 'PEV_FORMA_PAGAMENTO'
      Origin = 'PEV_FORMA_PAGAMENTO'
    end
    object fdqryREL_SEPARAR_PEDIDOS_SELREG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Regi'#227'o '
      FieldName = 'REG_DESCRICAO'
      Origin = 'REG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_SEPARAR_PEDIDOS_SELPEV_CARGA_ORDEM: TIntegerField
      DisplayLabel = 'Ordem'
      FieldName = 'PEV_CARGA_ORDEM'
      Origin = 'PEV_CARGA_ORDEM'
    end
    object fdqryREL_SEPARAR_PEDIDOS_SELPEV_CARGA: TIntegerField
      FieldName = 'PEV_CARGA'
      Origin = 'PEV_CARGA'
    end
    object fdqryREL_SEPARAR_PEDIDOS_SELNOP_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Natureza Opera'#231#227'o'
      FieldName = 'NOP_DESCRICAO'
      Origin = 'NOP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_SEPARAR_PEDIDOS_SELPEV_SEL_IMPRESSAO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'PEV_SEL_IMPRESSAO'
      Origin = 'PEV_SEL_IMPRESSAO'
      Size = 1
    end
    object fdqryREL_SEPARAR_PEDIDOS_SELPEV_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PEV_STATUS'
      Origin = 'PEV_STATUS'
      Required = True
      Size = 1
    end
  end
  object fdqryRel_Resumo_Itens_Imprimir: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    coalesce(tb_produto.prd_grupo , 0) as prd_grupo,'
      
        '    coalesce(tb_prod_grupo.pgru_descricao, '#39' SEM GRUPO'#39') as pgru' +
        '_descricao,'
      '    tb_produto.prd_local,'
      
        '    case tb_pedido_venda_item.pevi_utilizar_grade when '#39'S'#39' then ' +
        'tb_pedido_venda_item.pevi_produto || '#39'.'#39' || tb_pedido_venda_item' +
        '_grade.pevg_grade'
      
        '                                                  else tb_pedido' +
        '_venda_item.pevi_produto'
      '    end as pevi_produto,'
      '    tb_pedido_venda_item.pevi_un_venda,'
      
        '    case tb_pedido_venda_item.pevi_utilizar_grade when '#39'S'#39' then ' +
        'tb_pedido_venda_item.pevi_descricao || '#39' - '#39' || tb_grade.gra_des' +
        'cricao'
      
        '                                                  else tb_pedido' +
        '_venda_item.pevi_descricao'
      '    end as pevi_descricao,'
      
        '    case tb_pedido_venda_item.pevi_utilizar_grade when '#39'S'#39' then ' +
        'sum(tb_pedido_venda_item_grade.pevg_quantidade)'
      
        '                                                  else sum(tb_pe' +
        'dido_venda_item.pevi_quantidade)'
      '    end as Quantidade,'
      
        '    case tb_pedido_venda_item.pevi_utilizar_grade when '#39'S'#39' then ' +
        'tb_pedido_venda_item_grade.pevg_obs'
      
        '                                                           else ' +
        'tb_pedido_venda_item.pevi_observacao'
      '    end as pevi_observacao'
      'from tb_pedido_venda_item'
      
        '   left outer join tb_pedido_venda on (tb_pedido_venda_item.pevi' +
        '_empresa = tb_pedido_venda.pev_empresa) and (tb_pedido_venda_ite' +
        'm.pevi_pedido_venda = tb_pedido_venda.pev_id)'
      
        '   left outer join tb_produto on (tb_pedido_venda_item.pevi_empr' +
        'esa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_pro' +
        'duto = tb_produto.prd_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_marca = tb_p' +
        'rod_marca.pmar_id)'
      
        '   left outer join tb_prod_grupo on  (tb_produto.prd_grupo = tb_' +
        'prod_grupo.pgru_id)'
      
        '   left outer join tb_pedido_venda_item_grade on (tb_pedido_vend' +
        'a_item.pevi_empresa = tb_pedido_venda_item_grade.pevg_empresa) a' +
        'nd (tb_pedido_venda_item.pevi_pedido_venda = tb_pedido_venda_ite' +
        'm_grade.pevg_pedido_venda) and (tb_pedido_venda_item.pevi_sequen' +
        'cia = tb_pedido_venda_item_grade.pevg_pedido_venda_item)'
      
        '   left outer join tb_grade on (tb_pedido_venda_item_grade.pevg_' +
        'grade = tb_grade.gra_id)'
      'where '
      '   ('
      '      (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)'
      '   and'
      '      (coalesce(tb_pedido_venda.pev_sel_impressao, '#39'N'#39') = '#39'S'#39')'
      '   )'
      '   group by tb_pedido_venda_item.pevi_utilizar_grade,'
      '            tb_produto.prd_grupo,'
      '            tb_prod_grupo.pgru_descricao,'
      '            tb_produto.prd_local,'
      '            pevi_produto,'
      '            pevi_un_venda,'
      '            pevi_descricao,'
      '            pevi_observacao'
      '   order by tb_prod_grupo.pgru_descricao, pevi_descricao')
    Left = 1219
    Top = 71
    ParamData = <
      item
        Name = 'PEVI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryRel_Resumo_Itens_ImprimirPRD_GRUPO: TIntegerField
      FieldName = 'PRD_GRUPO'
      Origin = 'PRD_GRUPO'
    end
    object fdqryRel_Resumo_Itens_ImprimirPGRU_DESCRICAO: TStringField
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      Size = 100
    end
    object fdqryRel_Resumo_Itens_ImprimirPRD_LOCAL: TStringField
      FieldName = 'PRD_LOCAL'
      Origin = 'PRD_LOCAL'
      Size = 30
    end
    object fdqryRel_Resumo_Itens_ImprimirPEVI_PRODUTO: TStringField
      FieldName = 'PEVI_PRODUTO'
      Origin = 'PEVI_PRODUTO'
      Size = 23
    end
    object fdqryRel_Resumo_Itens_ImprimirPEVI_UN_VENDA: TStringField
      FieldName = 'PEVI_UN_VENDA'
      Origin = 'PEVI_UN_VENDA'
      Size = 3
    end
    object fdqryRel_Resumo_Itens_ImprimirPEVI_DESCRICAO: TStringField
      FieldName = 'PEVI_DESCRICAO'
      Origin = 'PEVI_DESCRICAO'
      Size = 181
    end
    object fdqryRel_Resumo_Itens_ImprimirQUANTIDADE: TFMTBCDField
      FieldName = 'QUANTIDADE'
      Origin = 'QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryRel_Resumo_Itens_ImprimirPEVI_OBSERVACAO: TStringField
      FieldName = 'PEVI_OBSERVACAO'
      Origin = 'PEVI_OBSERVACAO'
      Size = 2000
    end
  end
  object dsREL_SEPARAR_PEDIDOS_SEL: TDataSource
    DataSet = fdqryREL_SEPARAR_PEDIDOS_SEL
    Left = 1038
    Top = 71
  end
  object fdqryTB_PED_VENDA_ITEM_ENTREGUE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_pedido_venda_item_entregue.peve_empresa,'
      '    tb_pedido_venda_item_entregue.peve_pedido_venda,'
      '    tb_pedido_venda_item_entregue.peve_sequencia,    '
      '    tb_pedido_venda_item_entregue.peve_produto,'
      '    tb_pedido_venda_item_entregue.peve_sequencia_produto,'
      '    tb_pedido_venda_item_entregue.peve_grade,'
      '    tb_pedido_venda_item_entregue.peve_quantidade,'
      '    tb_pedido_venda_item_entregue.peve_data_entrega'
      'from tb_pedido_venda_item_entregue'
      'where '
      '   ('
      
        '      (tb_pedido_venda_item_entregue.peve_empresa = :peve_empres' +
        'a)'
      '   and '
      
        '      (tb_pedido_venda_item_entregue.peve_pedido_venda = :peve_p' +
        'edido_venda)'
      '   and '
      
        '      (tb_pedido_venda_item_entregue.peve_sequencia = :peve_sequ' +
        'encia)'
      '   )')
    Left = 264
    Top = 353
    ParamData = <
      item
        Name = 'PEVE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PEVE_PEDIDO_VENDA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PEVE_SEQUENCIA'
        ParamType = ptInput
      end>
    object fdqryTB_PED_VENDA_ITEM_ENTREGUEPEVE_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'PEVE_EMPRESA'
      Origin = 'PEVE_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PED_VENDA_ITEM_ENTREGUEPEVE_PEDIDO_VENDA: TIntegerField
      DisplayLabel = 'C'#243'digo Pedido'
      FieldName = 'PEVE_PEDIDO_VENDA'
      Origin = 'PEVE_PEDIDO_VENDA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PED_VENDA_ITEM_ENTREGUEPEVE_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'PEVE_SEQUENCIA'
      Origin = 'PEVE_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PED_VENDA_ITEM_ENTREGUEPEVE_PRODUTO: TIntegerField
      DisplayLabel = 'C'#243'd. Produto'
      FieldName = 'PEVE_PRODUTO'
      Origin = 'PEVE_PRODUTO'
    end
    object fdqryTB_PED_VENDA_ITEM_ENTREGUEPEVE_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Qtde Entregue'
      FieldName = 'PEVE_QUANTIDADE'
      Origin = 'PEVE_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PED_VENDA_ITEM_ENTREGUEPEVE_DATA_ENTREGA: TDateField
      DisplayLabel = 'Dt. Entrega'
      FieldName = 'PEVE_DATA_ENTREGA'
      Origin = 'PEVE_DATA_ENTREGA'
    end
    object fdqryTB_PED_VENDA_ITEM_ENTREGUEPEVE_SEQUENCIA_PRODUTO: TIntegerField
      FieldName = 'PEVE_SEQUENCIA_PRODUTO'
      Origin = 'PEVE_SEQUENCIA_PRODUTO'
    end
    object fdqryTB_PED_VENDA_ITEM_ENTREGUEPEVE_GRADE: TIntegerField
      FieldName = 'PEVE_GRADE'
      Origin = 'PEVE_GRADE'
    end
  end
  object dsTB_PED_VENDA_ITEM_ENTREGUE: TDataSource
    DataSet = fdqryTB_PED_VENDA_ITEM_ENTREGUE
    Left = 264
    Top = 400
  end
  object fdqryLISTA_PED_VENDA_ITEM_ENTREGUE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_produto.prd_descricao,'
      '    tb_grade.gra_descricao,'
      '    tb_pedido_venda_item_entregue.peve_empresa,'
      '    tb_pedido_venda_item_entregue.peve_pedido_venda,'
      '    tb_pedido_venda_item_entregue.peve_sequencia,    '
      '    tb_pedido_venda_item_entregue.peve_produto,'
      '    tb_pedido_venda_item_entregue.peve_sequencia_produto,'
      '    tb_pedido_venda_item_entregue.peve_grade,'
      '    tb_pedido_venda_item_entregue.peve_quantidade,'
      '    tb_pedido_venda_item_entregue.peve_data_entrega'
      'from tb_pedido_venda_item_entregue   '
      
        '   left outer join tb_produto on (tb_pedido_venda_item_entregue.' +
        'peve_empresa = tb_produto.prd_empresa) and (tb_pedido_venda_item' +
        '_entregue.peve_produto = tb_produto.prd_id)'
      
        '   left outer join tb_grade on (tb_pedido_venda_item_entregue.pe' +
        've_grade = tb_grade.gra_id)'
      'where '
      '   ('
      
        '      (tb_pedido_venda_item_entregue.peve_empresa = :peve_empres' +
        'a)'
      '   and '
      
        '      (tb_pedido_venda_item_entregue.peve_pedido_venda = :peve_p' +
        'edido_venda)'
      '   )'
      
        'order by tb_pedido_venda_item_entregue.peve_sequencia_produto de' +
        'sc, tb_pedido_venda_item_entregue.peve_sequencia desc')
    Left = 88
    Top = 353
    ParamData = <
      item
        Name = 'PEVE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PEVE_PEDIDO_VENDA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PED_VENDA_ITEM_ENTREGUEPRD_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_PED_VENDA_ITEM_ENTREGUEGRA_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Grade'
      FieldName = 'GRA_DESCRICAO'
      Origin = 'GRA_DESCRICAO'
      Size = 80
    end
    object fdqryLISTA_PED_VENDA_ITEM_ENTREGUEPEVE_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'PEVE_EMPRESA'
      Origin = 'PEVE_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PED_VENDA_ITEM_ENTREGUEPEVE_PEDIDO_VENDA: TIntegerField
      DisplayLabel = 'C'#243'd. Pedido'
      FieldName = 'PEVE_PEDIDO_VENDA'
      Origin = 'PEVE_PEDIDO_VENDA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PED_VENDA_ITEM_ENTREGUEPEVE_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'PEVE_SEQUENCIA'
      Origin = 'PEVE_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PED_VENDA_ITEM_ENTREGUEPEVE_PRODUTO: TIntegerField
      DisplayLabel = 'C'#243'd. Produto'
      FieldName = 'PEVE_PRODUTO'
      Origin = 'PEVE_PRODUTO'
    end
    object fdqryLISTA_PED_VENDA_ITEM_ENTREGUEPEVE_GRADE: TIntegerField
      DisplayLabel = 'C'#243'd. Grade'
      FieldName = 'PEVE_GRADE'
      Origin = 'PEVE_GRADE'
    end
    object fdqryLISTA_PED_VENDA_ITEM_ENTREGUEPEVE_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Qtde Entregue'
      FieldName = 'PEVE_QUANTIDADE'
      Origin = 'PEVE_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PED_VENDA_ITEM_ENTREGUEPEVE_DATA_ENTREGA: TDateField
      DisplayLabel = 'Dt. Entrega'
      FieldName = 'PEVE_DATA_ENTREGA'
      Origin = 'PEVE_DATA_ENTREGA'
    end
    object fdqryLISTA_PED_VENDA_ITEM_ENTREGUEPEVE_SEQUENCIA_PRODUTO: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'PEVE_SEQUENCIA_PRODUTO'
      Origin = 'PEVE_SEQUENCIA_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
  end
  object dsLISTA_PED_VENDA_ITEM_ENTREGUE: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PED_VENDA_ITEM_ENTREGUE
    Left = 88
    Top = 400
  end
  object dsLISTA_ORDEM_PRODUCAO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_ORDEM_PRODUCAO
    Left = 441
    Top = 446
  end
  object fdqryLISTA_ORDEM_PRODUCAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_ordem_producao.op_empresa,'
      '    tb_ordem_producao.op_id,'
      '    tb_ordem_producao.op_nr_controle,'
      '    tb_ordem_producao.op_produto,'
      '    tb_ordem_producao.op_dt_emissao,'
      '    tb_ordem_producao.op_quantidade,'
      '    tb_ordem_producao.op_status,'
      '    tb_ordem_producao.op_origem,'
      '    tb_ordem_producao.op_id_origem,'
      '    tb_ordem_producao.op_usuario,'
      '    tb_ordem_producao.op_colaborador,'
      '    tb_ordem_producao.op_dt_lancamento,'
      '    tb_ordem_producao.op_dt_producao,'
      '    tb_ordem_producao.op_unidade,'
      '    tb_ordem_producao.op_tipo_produto,'
      '    tb_colaborador.col_nome,'
      
        '    coalesce(tb_ordem_producao.op_descricao, tb_produto.prd_desc' +
        'ricao) as prd_descricao'
      'from tb_ordem_producao'
      
        '   left outer join tb_produto on (tb_ordem_producao.op_empresa =' +
        ' tb_produto.prd_empresa) and (tb_ordem_producao.op_produto = tb_' +
        'produto.prd_id)'
      
        '   left outer join tb_colaborador on (tb_ordem_producao.op_colab' +
        'orador = tb_colaborador.col_id)'
      'where '
      '   ('
      '      (tb_ordem_producao.op_empresa = :op_empresa)'
      '   and '
      '      (tb_ordem_producao.op_origem = '#39'PED.VENDA'#39')'
      '   and '
      '      (tb_ordem_producao.op_id_origem = :op_id_origem)'
      '   )'
      'order by tb_ordem_producao.op_id')
    Left = 441
    Top = 400
    ParamData = <
      item
        Name = 'OP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OP_ID_ORIGEM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_ORDEM_PRODUCAOOP_EMPRESA: TIntegerField
      FieldName = 'OP_EMPRESA'
      Origin = 'OP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'OP_ID'
      Origin = 'OP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'OP_PRODUTO'
      Origin = 'OP_PRODUTO'
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'OP_DT_EMISSAO'
      Origin = 'OP_DT_EMISSAO'
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'OP_QUANTIDADE'
      Origin = 'OP_QUANTIDADE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'OP_STATUS'
      Origin = 'OP_STATUS'
      Size = 1
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'OP_ORIGEM'
      Origin = 'OP_ORIGEM'
      Size = 10
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_ID_ORIGEM: TIntegerField
      DisplayLabel = 'C'#243'digo Origem'
      FieldName = 'OP_ID_ORIGEM'
      Origin = 'OP_ID_ORIGEM'
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'OP_USUARIO'
      Origin = 'OP_USUARIO'
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_COLABORADOR: TIntegerField
      DisplayLabel = 'Respons'#225'vel'
      FieldName = 'OP_COLABORADOR'
      Origin = 'OP_COLABORADOR'
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora Lan'#231'amento'
      FieldName = 'OP_DT_LANCAMENTO'
      Origin = 'OP_DT_LANCAMENTO'
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_DT_PRODUCAO: TDateField
      DisplayLabel = 'Dt. Produ'#231#227'o'
      FieldName = 'OP_DT_PRODUCAO'
      Origin = 'OP_DT_PRODUCAO'
    end
    object fdqryLISTA_ORDEM_PRODUCAOCOL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Respons'#225'vel'
      FieldName = 'COL_NOME'
      Origin = 'COL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ORDEM_PRODUCAOPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_UNIDADE: TStringField
      DisplayLabel = 'UN'
      FieldName = 'OP_UNIDADE'
      Origin = 'OP_UNIDADE'
      Size = 3
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'OP_TIPO_PRODUTO'
      Origin = 'OP_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_NR_CONTROLE: TStringField
      Alignment = taCenter
      DisplayLabel = 'Nr. Controle'
      FieldName = 'OP_NR_CONTROLE'
      Origin = 'OP_NR_CONTROLE'
    end
  end
  object fdqryLISTA_ORDEM_PRODUCAO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_ordem_producao_item.opi_empresa,'
      '    tb_ordem_producao_item.opi_ordem_producao,'
      '    tb_ordem_producao_item.opi_sequencia,'
      '    tb_ordem_producao_item.opi_quantidade,'
      '    tb_ordem_producao_item.opi_dt_emissao,'
      '    tb_ordem_producao_item.opi_colaborador,'
      '    tb_ordem_producao_item.opi_valor_unitario,'
      '    tb_ordem_producao_item.opi_valor_total,'
      '    tb_ordem_producao_item.opi_produto,'
      '    tb_produto.prd_descricao,'
      '    tb_ordem_producao_item.opi_unidade,'
      '    tb_ordem_producao_item.opi_tipo_produto,'
      '    tb_colaborador.col_nome'
      'from tb_ordem_producao_item'
      
        '   left outer join tb_produto on (tb_ordem_producao_item.opi_emp' +
        'resa = tb_produto.prd_empresa) and (tb_ordem_producao_item.opi_p' +
        'roduto = tb_produto.prd_id)'
      
        '   left outer join tb_colaborador on (tb_ordem_producao_item.opi' +
        '_colaborador = tb_colaborador.col_id)'
      
        '   left outer join tb_ordem_producao on (tb_ordem_producao_item.' +
        'opi_empresa = tb_ordem_producao.op_empresa) and (tb_ordem_produc' +
        'ao_item.opi_ordem_producao = tb_ordem_producao.op_id)'
      'where'
      '   ( '
      '      (tb_ordem_producao_item.opi_empresa = :opi_empresa)'
      '   and '
      '      (tb_ordem_producao.op_origem = '#39'PED.VENDA'#39')'
      '   and '
      '      (tb_ordem_producao.op_id_origem = :op_id_origem)'
      '   )'
      
        'order by tb_ordem_producao_item.opi_ordem_producao, tb_ordem_pro' +
        'ducao_item.opi_sequencia ')
    Left = 840
    Top = 400
    ParamData = <
      item
        Name = 'OPI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OP_ID_ORIGEM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_EMPRESA: TIntegerField
      FieldName = 'OPI_EMPRESA'
      Origin = 'OPI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_ORDEM_PRODUCAO: TIntegerField
      DisplayLabel = 'Ordem Produ'#231#227'o'
      FieldName = 'OPI_ORDEM_PRODUCAO'
      Origin = 'OPI_ORDEM_PRODUCAO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'OPI_SEQUENCIA'
      Origin = 'OPI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'OPI_QUANTIDADE'
      Origin = 'OPI_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'OPI_DT_EMISSAO'
      Origin = 'OPI_DT_EMISSAO'
    end
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_COLABORADOR: TIntegerField
      DisplayLabel = 'Colaborador'
      FieldName = 'OPI_COLABORADOR'
      Origin = 'OPI_COLABORADOR'
    end
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_VALOR_UNITARIO: TBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'OPI_VALOR_UNITARIO'
      Origin = 'OPI_VALOR_UNITARIO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'OPI_VALOR_TOTAL'
      Origin = 'OPI_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'OPI_PRODUTO'
      Origin = 'OPI_PRODUTO'
    end
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_UNIDADE: TStringField
      DisplayLabel = 'UN'
      FieldName = 'OPI_UNIDADE'
      Origin = 'OPI_UNIDADE'
      Size = 3
    end
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'OPI_TIPO_PRODUTO'
      Origin = 'OPI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMCOL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Colaborador'
      FieldName = 'COL_NOME'
      Origin = 'COL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsLISTA_ORDEM_PRODUCAO_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_ORDEM_PRODUCAO_ITEM
    Left = 840
    Top = 446
  end
  object fdqryREL_PRODUTOS_VENDIDOS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select'
      '       sp_relatorio_produtos_vendidos.empresa as pevi_empresa,'
      
        '       sp_relatorio_produtos_vendidos.agrupar_codigo as agrupar_' +
        'codigo,'
      
        '       coalesce (sp_relatorio_produtos_vendidos.agrupar_descrica' +
        'o, '#39'SEM '#39' || :tipo) as agrupar_descricao,'
      '       sp_relatorio_produtos_vendidos.produto as pevi_produto,'
      
        '       sp_relatorio_produtos_vendidos.produto_descricao as prd_d' +
        'escricao,'
      '       sp_relatorio_produtos_vendidos.pis as prd_pis,'
      '       sp_relatorio_produtos_vendidos.cofins as prd_cofins,'
      
        '       sum(sp_relatorio_produtos_vendidos.custo_total) as pevi_c' +
        'usto_total,'
      
        '       sum(sp_relatorio_produtos_vendidos.quantidade) as pevi_qu' +
        'antidade,'
      
        '       sum(sp_relatorio_produtos_vendidos.venda_total) as pevi_v' +
        'alor_total,'
      
        '       sum(sp_relatorio_produtos_vendidos.vlr_devolvido) as pevi' +
        '_devolvido,'
      
        '       sum(sp_relatorio_produtos_vendidos.qtd_devolvido) as pevi' +
        '_qtde_dev,'
      
        '       sum(sp_relatorio_produtos_vendidos.custo_devolvido) as pe' +
        'vi_custo_dev,'
      
        '       case when sum(sp_relatorio_produtos_vendidos.custo_total)' +
        ' > 0 then ((sum(sp_relatorio_produtos_vendidos.venda_total) - su' +
        'm(sp_relatorio_produtos_vendidos.custo_total)) / sum(sp_relatori' +
        'o_produtos_vendidos.custo_total) * 100)'
      
        '                                                                ' +
        '     else 0'
      '       end as pevi_margem,       '
      
        '       sum(sp_relatorio_produtos_vendidos.saldo_normal) as pevi_' +
        'saldo_normal,'
      
        '       sum(sp_relatorio_produtos_vendidos.saldo_previsto) as pev' +
        'i_saldo_previsto,'
      
        '       sum(sp_relatorio_produtos_vendidos.vlr_normal) as pevi_vl' +
        'r_normal,'
      
        '       sum(sp_relatorio_produtos_vendidos.vlr_previsto) as pevi_' +
        'vlr_previsto,'
      
        '       avg(sp_relatorio_produtos_vendidos.prazo_medio) as pevi_p' +
        'razo_medio'
      'from sp_relatorio_produtos_vendidos(:sistema,'
      '                                    :localvenda,'
      '                                    :status,'
      '                                    :tipo,'
      '                                    :ordem,'
      '                                    :empresa,'
      '                                    :grupo,'
      '                                    :marca,'
      '                                    :produto,'
      '                                    :cliente,'
      '                                    :vendedor,'
      '                                    :cidade,'
      '                                    :estado,'
      '                                    :natop,'
      '                                    :classificacao,'
      '                                    :data_inicial,'
      '                                    :data_final)'
      
        'group by pevi_empresa, agrupar_descricao, agrupar_codigo, pevi_p' +
        'roduto, prd_descricao, prd_pis, prd_cofins')
    Left = 840
    Top = 353
    ParamData = <
      item
        Name = 'TIPO'
        DataType = ftString
        ParamType = ptInput
        Size = 10
        Value = Null
      end
      item
        Name = 'SISTEMA'
        DataType = ftString
        ParamType = ptInput
        Size = 1
      end
      item
        Name = 'LOCALVENDA'
        DataType = ftString
        ParamType = ptInput
        Size = 1
      end
      item
        Name = 'STATUS'
        DataType = ftString
        ParamType = ptInput
        Size = 1
      end
      item
        Name = 'ORDEM'
        DataType = ftString
        ParamType = ptInput
        Size = 10
      end
      item
        Name = 'EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'GRUPO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'MARCA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VENDEDOR'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CIDADE'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'ESTADO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'NATOP'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CLASSIFICACAO'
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
    object fdqryREL_PRODUTOS_VENDIDOSPEVI_EMPRESA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_EMPRESA'
      Origin = 'PEVI_EMPRESA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_PRODUTOS_VENDIDOSAGRUPAR_CODIGO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'AGRUPAR_CODIGO'
      Origin = 'AGRUPAR_CODIGO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_PRODUTOS_VENDIDOSAGRUPAR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'AGRUPAR_DESCRICAO'
      Origin = 'AGRUPAR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_PRODUTOS_VENDIDOSPEVI_PRODUTO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_PRODUTO'
      Origin = 'PEVI_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_PRODUTOS_VENDIDOSPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_PRODUTOS_VENDIDOSPRD_PIS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PIS'
      Origin = 'PRD_PIS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_PRODUTOS_VENDIDOSPRD_COFINS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_COFINS'
      Origin = 'PRD_COFINS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_PRODUTOS_VENDIDOSPEVI_CUSTO_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_CUSTO_TOTAL'
      Origin = 'PEVI_CUSTO_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_PRODUTOS_VENDIDOSPEVI_QUANTIDADE: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_QUANTIDADE'
      Origin = 'PEVI_QUANTIDADE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryREL_PRODUTOS_VENDIDOSPEVI_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_VALOR_TOTAL'
      Origin = 'PEVI_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_PRODUTOS_VENDIDOSPEVI_MARGEM: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_MARGEM'
      Origin = 'PEVI_MARGEM'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryREL_PRODUTOS_VENDIDOSPEVI_DEVOLVIDO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_DEVOLVIDO'
      Origin = 'PEVI_DEVOLVIDO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_PRODUTOS_VENDIDOSPEVI_QTDE_DEV: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_QTDE_DEV'
      Origin = 'PEVI_QTDE_DEV'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryREL_PRODUTOS_VENDIDOSPEVI_CUSTO_DEV: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_CUSTO_DEV'
      Origin = 'PEVI_CUSTO_DEV'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_PRODUTOS_VENDIDOSPEVI_SALDO_NORMAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_SALDO_NORMAL'
      Origin = 'PEVI_SALDO_NORMAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryREL_PRODUTOS_VENDIDOSPEVI_SALDO_PREVISTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_SALDO_PREVISTO'
      Origin = 'PEVI_SALDO_PREVISTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryREL_PRODUTOS_VENDIDOSPEVI_VLR_NORMAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_VLR_NORMAL'
      Origin = 'PEVI_VLR_NORMAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_PRODUTOS_VENDIDOSPEVI_VLR_PREVISTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_VLR_PREVISTO'
      Origin = 'PEVI_VLR_PREVISTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_PRODUTOS_VENDIDOSPEVI_PRAZO_MEDIO: TLargeintField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_PRAZO_MEDIO'
      Origin = 'PEVI_PRAZO_MEDIO'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object frxrprtETQ_PEDIDO_VENDA: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42018.457478530100000000
    ReportOptions.LastChange = 42584.634191354170000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '                                                                ' +
        '  '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 1038
    Top = 446
    Datasets = <
      item
        DataSet = frxdbdtstETQ_PEDIDO_VENDA
        DataSetName = 'frxDBDataset1'
      end>
    Variables = <
      item
        Name = ' Variaves Padrao'
        Value = Null
      end
      item
        Name = 'QtdVolume'
        Value = ''
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -19
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      PaperWidth = 100.000000000000000000
      PaperHeight = 40.000000000000000000
      PaperSize = 256
      Columns = 2
      ColumnWidth = 105.000000000000000000
      ColumnPositions.Strings = (
        '0'
        '105')
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 377.952755910000000000
        Top = 18.897650000000000000
        Width = 396.850650000000000000
        DataSet = frxdbdtstETQ_PEDIDO_VENDA
        DataSetName = 'frxDBDataset1'
        RowCount = 0
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 11.000000000000000000
          Top = 19.897650000000000000
          Width = 75.590599999999970000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Fill.BackColor = clBtnHighlight
          Memo.UTF8W = (
            'Volumes:')
          ParentFont = False
        end
        object Picture1: TfrxPictureView
          AllowVectorExport = True
          Left = 260.126160000000000000
          Top = 7.559059999999999000
          Width = 105.826840000000000000
          Height = 37.795300000000000000
          Frame.Typ = []
          Picture.Data = {
            0A544A504547496D616765FE650000FFD8FFE000104A46494600010101006000
            600000FFDB004300080606070605080707070909080A0C140D0C0B0B0C191213
            0F141D1A1F1E1D1A1C1C20242E2720222C231C1C2837292C30313434341F2739
            3D38323C2E333432FFDB0043010909090C0B0C180D0D1832211C213232323232
            3232323232323232323232323232323232323232323232323232323232323232
            32323232323232323232323232FFC00011080151040003012200021101031101
            FFC4001F0000010501010101010100000000000000000102030405060708090A
            0BFFC400B5100002010303020403050504040000017D01020300041105122131
            410613516107227114328191A1082342B1C11552D1F02433627282090A161718
            191A25262728292A3435363738393A434445464748494A535455565758595A63
            6465666768696A737475767778797A838485868788898A92939495969798999A
            A2A3A4A5A6A7A8A9AAB2B3B4B5B6B7B8B9BAC2C3C4C5C6C7C8C9CAD2D3D4D5D6
            D7D8D9DAE1E2E3E4E5E6E7E8E9EAF1F2F3F4F5F6F7F8F9FAFFC4001F01000301
            01010101010101010000000000000102030405060708090A0BFFC400B5110002
            0102040403040705040400010277000102031104052131061241510761711322
            328108144291A1B1C109233352F0156272D10A162434E125F11718191A262728
            292A35363738393A434445464748494A535455565758595A636465666768696A
            737475767778797A82838485868788898A92939495969798999AA2A3A4A5A6A7
            A8A9AAB2B3B4B5B6B7B8B9BAC2C3C4C5C6C7C8C9CAD2D3D4D5D6D7D8D9DAE2E3
            E4E5E6E7E8E9EAF2F3F4F5F6F7F8F9FAFFDA000C03010002110311003F00F7FA
            28A338A002BCDFC6BF17F47F0C3C9656406A5A929C32236238CFA33773EC327D
            715C8FC54F8AB279B3F87FC3B70555494BABB8CF27B14423A63B91F41EFE2249
            24924927A9A4D8D23B2D73E28F8BB5D76F375492D2124910DA131281E9907247
            D49AE4A7BAB8B972F3CF2CCC7926472C4FE24D454522828A28A0028A28A0028A
            28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
            28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
            28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
            28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
            28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
            28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
            28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A009A0
            BBB9B570F6F3CB0B0E86372A47E20D75BA17C53F16E84EA135392EE118261BCC
            CAA47A024EE1F8115C651401F4F782FE2E68DE2968ECAEC7F676A4FC2C723652
            43DB6B7AFB1C1FAD7A357C3609041048239041E95EE3F0AFE2B492CB0F87BC45
            71B8B1096B78E7927B2393EBD01FC0FAD34C968F73A28A29882BCBBE3178E9BC
            37A40D234F976EA57C872EA79862E8587A13C807EA7B0AF48BEBD834EB0B8BDB
            A70905BC6D248C7B281926BE3AF136BD71E26F115E6AD724EE9E425509FB8838
            551F41814869192492724E49EF4514522828A28A0028A28A0028A28A0028A28A
            0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A
            0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A
            0028A28A0028A72C6EFF007519BE809AB9168DAA4E330E9B79203FDC818FF214
            01468AD4FF00846B5DC64E8BA8E3D7ECB27F85412E8DAAC1932E9B79181D4B40
            C31F98A00A54539A374FBC8CBF504536800A28A2800A28A2800A28A2800A28A2
            800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2
            800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2
            800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2
            800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2
            800A3241041208E411451401F4BFC20F1D1F12E8C74BBF9776A962A06E63CCD1
            740DEA48E01FC0F7AF4DAF8D3C2BE209FC2FE24B3D5ADF24C2E3CC407EFA1E19
            7F104FD0E0D7D8767770DF5941796CE1E09E3592361DD48C83F95325A3CCBE3A
            6BE74EF08C5A544E566D465C360E0F96B82DF992A3E99AF9C2BD2FE38EACD7FE
            3E3661BF77616E9163B6E6F989FAE081F80AF34A4C6B60A28A28185145140051
            4514005145140051451400514514005145140051451400514514005145140051
            4514005145140051451400514514005145140051451400514514005145140051
            455ED2B46D4B5CBB16BA5D8CF7731FE18909C0F527A01EE48140146800B10002
            49E000326BDA3C37F012EA7093F88AFC5BA1C136D6B867FA163C03F407EB5EB1
            A0F817C35E1B0A74DD2A05980C79F20F3243FF00023923F0C53B09B3E69D17E1
            BF8B75ED8D69A34E90B6089AE0794983DC16C123E80D7A0693FB3EDDBE1F57D6
            A288778ED632E7FEFA6C01F91AF79A5A62B9E6FA6FC11F07D8AFFA441737CFEB
            3CC40FC02E07E79AE9EC7C0FE17D3B1F65D034F423A3340ACDF9904D7434502B
            9045696D00021B78A303B2A01FCAA7C51450014628A2802096D2DE71FBE82293
            D9D01FE758D7DE08F0BEA39FB5681A7393D585BAAB7E60035D051401E71A97C1
            3F075F29FB3DBDCD8BFF007A09891F93647E58AE3755FD9F6E5017D235A8E4F4
            8EEA22A7FEFA5CE7F215EF34503B9F23EB5F0D7C5BA16E6BAD1E79615C9335B0
            F35703BE57240FA815CA105490C0820E08230457DC75CEEBDE07F0E789149D4F
            4A82497181322EC93FEFA1827E8722958133E3DA2BDABC4BF00EE610F3F876FC
            4EA0122DAEB0ADF40C383F881F5AF24D5B44D4F42BB36BAA58CF6930E8B22900
            8F507A11EE0914AC34EE50A28A28185145140051451400514514005145140051
            4514005145140051451400514514005145140051451400514514005145140051
            4514005145140051451400514514005145140051451400514514005145140051
            4514005145140051451400514514005145140051451400514514005145140051
            4514005145140051451400514514005145140057D27F03B5F3A9F835F4D95CB4
            DA74BB064E4F96D92BF91DC3E8057CD95E9DF02F556B2F1D35896FDDDF5BB26D
            EC597E607EA006FCCD084F638EF1A5EB6A1E37D6EE59B76EBD9403EC18803F00
            00AC2A9EF253717D3CC4E4C923313EA4926A0A06145145001451450014514500
            1451450014514500145145001451450014514500145145001451450014514500
            145145001451450014514500145145001451450014514500153DA595D6A1751D
            AD9C124F712101238D4B331F4005755E0AF873AC78CE70F0A1B6D395B125DC8A
            76F1D428FE23EC381DC8AFA3BC29E07D17C1F69E569B6C0CEC312DCCBCC927D4
            F61EC3029A42BD8F2BF07FC0A96511DE78A2631A7045942C371F6661C0FA0C9F
            715ED3A4E8BA6E8566B69A659436B00FE1897193EA4F527DCE4D5FE94B9A096C
            28A28A6014514500145151CB3450AEE965445F56603F9D00494560DDF8D3C316
            0DB6E75FD3518755FB4A96FC8126B2E5F8A9E0A88E0EBD013FEC23B7F21401D9
            515C47FC2DDF03E71FDB6BFF007E24FF00E26A58BE2A78265381AF400FFB68E3
            F98A02C76545605A78D7C317C76DB6BFA6BB1E8A6E5431FC0906B6E29A29D774
            52A48BEA8C08FD28024A28A2800A28A2800AA1AA68FA76B764D69A9594375037
            F04AB9E7D41EC7DC7357E8A00F09F187C0A64125E785E62C3963653B73F4473D
            7E87F335E337B6375A6DDC9697B6F25BDC4670F1C8A5581F706BEDCED5CE78AB
            C15A2F8BECFC9D4AD41994623B9418923FA1EE3D8E47B5034CF8FA8AECFC6FF0
            DB58F064E6575375A6B3612EE3538193C061FC27F43D8D719525051451400514
            5140051451400514514005145140051451400514514005145140051451400514
            5140051451400514514005145140051451400514514005145140051451400514
            5140051451400514514005145140051451400514514005145140051451400514
            514005145140051451400514514005145140051451400514514005743E04BD6B
            0F1DE8770AC571791A93ECC4291F8824573D562C2736DA8DB4E0E0C52AB83E98
            20FF004A0457A28A281851451400514514005145140051451400514514005145
            1400514514005145140051451400514514005145140051451400514514005145
            140051451400514500124000924E001C926800AF5FF873F07A5D5443AC788E37
            86C8E1A2B4390F28EA0B77553E9D4FB0EBB7F0BFE12ADA0875DF11C19B8387B6
            B371FEAFB8671DDBB81DBBF3C0F6A0314D225B20B6B686CEDE3B7B6892286350
            A91A280AA074000E953D14531051451400628AE3FC59F11BC3FE10431DDDCF9F
            7B8C8B4B7219FF001ECA3EBF8035E1FE28F8C7E24D799E1B297FB2ECC920476E
            C7CC23DDF839FA6052048FA035EF1A787BC34A46A9AA410C8067C9077487FE02
            327F1C62BCC75BFDA06150D1E87A43B9CE04D76E147D76AE49FCC5785BBB48E5
            DD999D8E4B31C927DCD368B9563B6D57E2D78CB546607556B58CF48ED10478FA
            11F37EB5C95DEA37D7F2192F6F2E2E243D5E6959C9FC49355A8A430A28A2800A
            28A2800AB16BA85ED84A25B3BB9EDE41D1A190A91F8822ABD1401DAE95F167C6
            5A5150BAB3DD463AA5DA8901FA92377E46BBFD13F6818C858F5CD2194F796CDB
            23FEF96231F99AF0BA28158FB0B41F1BF877C4B81A5EAB04929193031D920FF8
            09C13F51915D0E6BE1E576460CAC5581C820E083EC6BD03C2FF187C4BE1F648A
            EA6FED3B318063B9625C0FF65FA83F5C8F6A771347D454571BE12F895E1FF178
            58ADAE3ECD7C7ADA5C10AE7FDD3D187D39F502BB2CD310514514010DC5BC3756
            F24171124B0C8A55E375CAB03D883D6BC0FE23FC1E934FF3B57F0D46D25A0CB4
            D64325A2EE4A772BEDD476C8E9F41526281A67C38410482304515EFF00F143E1
            32EA0B36BBE1E842DE0CBDC5A28C097B96503A37723BFD7AF809528C55810C0E
            0823041F4A91A77128A28A061451450014514500145145001451450014514500
            1451450014514500145145001451450014514500145145001451450014514500
            1451450014514500145145001451450014514500145145001451450014514500
            1451450014514500145145001451450014514500145145001451450014514500
            14514500147BD145001451450014514500145145001451450014514500145145
            0014514500145145001451450014514500145145001451450014514500145145
            00145145001451450015EF3F093E180B7483C49AEC199DB0F676CE3EE0EA1D81
            EFDC0EDD7AE3183F07BE1D0D6AE57C43AB439D3E06FF0047898713C80FDE23BA
            83F9918E808AFA269A44B61451453105141E2B9AF18F8D34BF066986EAFE4DF3
            B64416C846F94FB0EC0772781EE78A00D7D4F55B2D1EC25BED42E63B7B68C65A
            490E07D07A9F6AF04F1BFC6BBFD51A4B1F0E6FB2B3395374789641EA3FBA0FB7
            3EE3A570FE2EF1A6AFE32D44DC6A12ED8549F26D90909103E83B9F52793F4E2B
            9CA4D9490E77691D9DD8B3B1249272493D49269B451486145145001451450014
            514500145145001457BB7873E08E83ABF86F4DD467D4352496EAD92575468F68
            2C01206509C7E35A9FF0CFFE1CFF00A09EABFF007D47FF00C453B0AE8F9D68AF
            41F8A3E03D3BC0D71A647A7DCDD4E2E964673705491B4A818C01EA7AD79F5218
            51451400AACC8C1958AB039041C107D8D7ABF823E34EA3A418EC7C41BEFAC461
            45C759A31EE7F880F7E7DCF4AF27A2813573ED5D2B56B1D6B4F8EFB4EBA8EE6D
            E419578CE7F03E87D8D5FAF8EFC27E31D5FC1DA88BAD3A6FDDB11E75BBE4A4A0
            7623B1F423915F4E7837C6FA5F8D34C17164FE5DCA01E7DB311BE33FD47A11FA
            1E2989A3A8A28A29880D78C7C5AF8602FA39BC47A2418BB5CBDDDBA0FF005A07
            25D40FE21DC77EBD7AFB3D25009D8F873A7068AF5FF8C5F0E46953BF89348871
            652B7FA542A3FD5393F780ECA4F5F427D0F1E415252770A28A28185145140051
            4514005145140051451400514514005145140051451400514514005145140051
            4514005145140051451400515DFF00C2EF0269DE38BAD4A2D42E6EA15B58D190
            DB950496241CE41F4ED5E97FF0CFFE1BFF00A09EABFF007D47FF00C451615D1F
            3AD15EF5AE7C0EF0FE97A06A57F16A3A93496B6B2CC8AED1E0955240384CE320
            5782D009DC28A28A06145745E05F0FDB78A7C6163A3DDCB2C705C6FDCF110186
            D46618C823A81DABDA3FE19FFC39FF00413D57FEFB8FFF0088A2C26EC7CEB457
            D15FF0A03C37FF00413D57FEFB8FFF0089AF04D6ECA3D335FD46C226668ED6E6
            48559F192158804E30338145813B9428A28A0614514500145145001451450014
            5145001451450014514500145145001451450014514500145145001451450014
            5145001451450014514500145145001451450014514500145145001451450014
            5145001451450014514500145145001451450014514500145145001451450015
            D5FC3FF06CFE34F11C769F32D943892EA51FC299E80FA9E83F13DAB94AEB7C2F
            F11B5BF0869F259E92966A923991DE4877331C6064E7A01D07F8D023EAFB3B48
            2C2D21B4B58962B78502471A8C0551C002AC57CCBFF0BCFC65FDEB0FFC07FF00
            EBD1FF000BCFC65FDEB0FF00C07FFEBD50ACCFA6A8AF997FE179F8CBFBD61FF8
            0FFF00D7A0FC73F189FE2B0FFC07FF00EBD01667B578F3C7763E09D2BCD976CD
            7F3022DAD81C163FDE3E8A3B9EFD2BE5CD735CD43C45AB4DA96A53B4D7129C92
            7A28ECA07603B0A35BD7350F116AD36A5A9CE66B994F27180A3B003A003B0ACE
            A96C695828A28A0614514500145145001451450014514500141A283401F62781
            BFE443D0BFEBC62FFD0457415CFF0081BFE443D0BFEBC62FFD0457415441E0DF
            B43FFC7EE81FF5CE7FE695E295ED7FB43FFC7EE81FF5CE7FE695E294994B60A2
            8A290C28A28A002AFE8DAD5FE81AA43A8E9B70D05CC4D90C3A11DC11D083D083
            5428A00FACBC01E3EB2F1B697BD7106A30802E2D89E87FBCBDCA9FD3A1F53D95
            7C55A2EB57FE1FD561D4B4D9CC37311CA91C823B823B83D08AEEFF00E179F8C4
            7F1587FE03FF00F5E9DC968FA6A8AF997FE179F8CBFBD61FF80FFF00D7A3FE17
            9F8CBFBD61FF0080FF00FD7A61667D27736D0DEDACB6D711ACB0CA852446E432
            91820FE15F287C44F05CBE0CF11BDBA866D3EE3325ACA79CAE79527D41E0FA8C
            1EF5B9FF000BCFC65FDEB0FF00C07FFEBD62789FE246B9E2ED356C7558EC9E35
            71223A43B5948E3839E32090477A43499C851451486145145001451450014514
            5001451450014514500145145001451450014514500145145001451450014514
            500141A283401ED3FB3CFF00C84B5DFF00AE317F36AF7BAF04FD9E7FE425AEFF
            00D718BF9B57BDD344BDCC6F177FC897AEFF00D83EE3FF0045B57C695F65F8BB
            FE44BD77FEC1F71FFA2DABE34A18D051451486771F07FF00E4A8693FF6D7FF00
            45357D595F29FC1FFF0092A1A4FF00DB5FFD14D5F565344B0AF8CFC5BFF2396B
            9FF6109FFF0046357D995F19F8B7FE472D73FEC213FF00E8C6A18231E8A28A45
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005068A0D007D89E06FF910F42FFAF18B
            FF004115D0573FE06FF910F42FFAF18BFF004115D055107837ED0FFF001FBA07
            FD739FF9A578A57B5FED0FFF001FBA07FD739FF9A578A52652D828A28A430A28
            A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28
            A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28
            A2800A0D141A00F69FD9E7FE425AEFFD718BF9B57BDD7827ECF3FF00212D77FE
            B8C5FCDABDEE9A25EE6378BBFE44BD77FEC1F71FFA2DABE34AFB2FC5DFF225EB
            BFF60FB8FF00D16D5F1A50C6828A28A433B8F83FFF00254349FF00B6BFFA29AB
            EACAF94FE0FF00FC950D27FEDAFF00E8A6AFAB29A25857C67E2DFF0091CB5CFF
            00B084FF00FA31ABECCAF8CFC5BFF2396B9FF6109FFF0046350C118F45145228
            28A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A00
            28A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2BA6F87DA059F
            89FC6D61A45F9905B4E242E6360ADF2C6CC30483DC0ED401CCD15F4B7FC288F0
            87FCF4D4BFF0207FF1347FC288F087F7F52FFBFE3FF89A7615D1F34D1562FA15
            B6D42E604CEC8E5645C9C9C0240CFE555E90C28A28A0028A28A0028A28A0028A
            28A0028ADDF06E916DAF78C34CD2AF0B8B7B9976398D806C609E09071D3D2BDE
            7FE144F843FBFA97FE040FFE268B09BB1F34D15F4B7FC289F087F7F52FFC081F
            FC4D78078AB4C8346F15EA9A6DA9736F6B72F1465CE5B00E064E064D1604EE64
            5145140C28ABDA2DA457FAEE9F65316115C5CC713ED383B5980383D8E09AFA23
            FE1447843FE7A6A5FF008103FF0089A2C26EC7CD3457D2DFF0A27C21FDFD4BFE
            FF008FFE26BC1BC67A45B683E30D4F4AB32E6DEDA5D9199082D8C03C90067AFA
            50D027730A8A5505982A824938000C926BD1BC2FF063C45AF2A5C5F2AE9768DC
            EE9C13211EC9C11F89140CF38A2BE9BD1BE09F84F4D4537714FA8CC392D3C842
            E7D9571C7B126BB2B3F0BE836000B4D16C21C0E0A5BA83F9E29D8573E3454773
            855663E80134323A1C32B03EE315F6FAC691A85440A3D00C50F1C722E244561E
            8C01A2C2B9F0F515F65DE7853C3FA8022EB44D3E6CF52D6EB9FCF19AE2F59F81
            FE15D4519AC56E34D98F20C52174CFBAB67F4228B0EE7CD1457A1F8A3E0EF893
            C3E24B8B58D753B35E7CCB607CC03D4A75FCB35E784104820820E083D4520DC2
            8A28A0614514500145140A0028AFA42D3E06F84A6B282567D4773C6AC7138EA4
            03FDDA9BFE1447843FBFA97FE040FF00E269D85747CD345777F14FC23A6F8375
            FB4B2D30CE6196D84AC6670C771661C10071802B84A430A0D141A00FB13C0DFF
            00221E85FF005E317FE822BA0AE7FC0DFF00221E85FF005E317FE822BA0AA20F
            06FDA1FF00E3F740FF00AE73FF0034AF14AF6BFDA1FF00E3F740FF00AE73FF00
            34AF14A4CA5B051456D787BC25ADF8A2E7CAD22C259C0386938544FAB1C01F4E
            BED48662D15EEDA07C00855525D7F54776C65A0B4000CFBBB024FE007D6BD0B4
            BF86DE10D2147D9F43B591FF00BF70BE6B7E6D9C7E14EC26D1F24AA33B055566
            27A00324D595D2B517195B0BA23D442C47F2AFB46DECAD6D136DB5B430AFA451
            85FE42AC607A51615CF8826B69E0389A09233E8E847F3A8ABEE178D1D0A3A865
            3D411906B16FFC1FE1CD4D596F343B097775630286FCC0047E068B0EE7C71457
            D1FADFC09F0EDFA97D2E6B9D365EC0379B1FE21B9FD6BCA3C4FF000A7C4DE195
            79DADBEDB64B926E2D72D803BB2F51C77C103D68B05D1C3D1474A290C28A28A0
            028A28A0028A28A0028A28A0028A2ADE9BA5DF6AF78967A75A4D7370DD23894B
            1C7A9C741EE78A00A9457B1F877E026A174A936BF7CB66A704DBDBE1DF1DC16F
            BA0FD335E9BA3FC2BF07E8C14C7A447732818F32ECF9A4FBE0FCA0FD00A7615D
            1F2A416D3DD4823B786499CF458D4B13F80E6B5A2F07789A700C5A06A4C0F4C5
            ABFF00857D856D676D67108ED6DE28231FC11A051F90A9E8B0AE7C787C09E2D0
            33FF0008E6A98FFAF66FF0AAD71E14F10DAA969F43D46303A96B67007E38AFB3
            28A6173E1D746462ACACAC0E0823047D69B5F6B5F68FA66A69B6FF004FB5BA1D
            31342AFF00CC1AE1B5CF82BE14D5519AD21974D9CF21ADD895CFBAB6463D8629
            58773E62A2BD0FC51F077C49E1F0F3DAC6353B35E7CCB707CC03DD3AFE59AF3C
            2082410410704114AC30A28A2800A28A2800A0D141A00F69FD9E7FE425AEFF00
            D718BF9B57BDD7827ECF3FF212D77FEB8C5FCDABDEE9A25EE6378BBFE44BD77F
            EC1F71FF00A2DABE34AFB2FC5DFF00225EBBFF0060FB8FFD16D5F1A50C6828A2
            8A433B8F83FF00F254349FFB6BFF00A29ABEACAF94FE0FFF00C950D27FEDAFFE
            8A6AFAB29A25857C67E2DFF91CB5CFFB084FFF00A31ABECCAF8CFC5BFF002396
            B9FF006109FF00F46350C118F4514522828A28A0028A28A0028A96DADA7BDB84
            B6B58649A690E1238D4B331F400726BD43C35F0335CD4D567D6274D320600F96
            479929F6201C0FC4E47A5023CAA9D1C524D2048919DC9C0540493F402BEA4D17
            E0FF008434808CF606FA55C7CF78DBC67FDD185FCC1AECECF4DB1D3E3F2ECACE
            DED97D218820FD053B05CF8FE0F09788EE4030E85A9383D08B67C1FD2AC7FC20
            7E2DC67FE11CD4F1FF005ECDFE15F61D14C573E359BC21E25B704CBA06A4A075
            26D5F8FD2B22586582429344F1B8EAAEA411F81AFB86AADDE9F677F179779690
            5CA7F7668C38FC8834AC173E25A2BEA7D6BE107843590CC9A79B09987FACB36D
            807FC04E57F4AF29F13FC0FD7B4957B8D2655D52DD724A28DB281FEE9383F81C
            9F4A2C34EE797514F9E096DA7786789E295095647521948EA083C834CA430A28
            A2800A28A2800A28A2800A28A2800A28A2800A28A2800AEEBE0E7FC952D23E93
            FF00E897AE16BBAF839FF254B48FA4FF00FA25E811F55514515449F13EAFFF00
            218BEFFAF893FF0042354EAE6AFF00F218BEFF00AF893FF42354EA4B0A28A280
            0A28A2800A28A2800A28A2803ACF865FF252742FFAF8FE86BEB8AF91FE197FC9
            49D0BFEBE3FA1AFAE2A89615F1FF00C41FF9285AFF00FD7F49FF00A11AFB02BE
            3FF883FF00250B5FFF00AFE93FF42340239BA28A2A4A35BC2FFF00236E8DFF00
            5FD07FE862BECEAF8C7C2FFF00236E8DFF005FD07FE862BECEA689615F2C78CB
            43D43C45F17758D3B4CB769EE24B9E00E028C0CB13D001DC9AFA9EB274DF0FE9
            FA5EA1A85FDBC23ED77F2992799B058F4C283D80C74F5CD0099CB7813E16E95E
            10852E6754BDD57196B875C88CFA460F4FAF53EDD2BBFC605155EF2F2DB4FB59
            2EAF2E23B782319792460AAA3DC9A622C515E4FE20F8EBA169CED0E916D36A72
            A9C7999F2E2FA824127F203DEB81D47E3AF8AEED88B44B2B24CF01222ED8F72C
            483F80140EC7D2D457CA87E2FF008DCB67FB648F610478FF00D06A683E3378DA
            1605B528A503B496E841FC8034058FA968AF9FF4BFDA07528CAAEABA3DB4EBD0
            B5B3B46D8F5C1C827F2FC2BD43C2FF00127C39E2B6586CEF0C3787FE5D6E3E47
            FC39C37E04D02B1D7E335E7DE3AF857A578B2192EAD552C756E4899570B29F47
            03AE7D4723DFA57A151405CF8AB59D1AFF0040D526D3B52B7682E62382A7A11D
            883D083D88EB542BEADF88DE03B7F19E88DE5AAA6A96EA5ADA6E067B946F63FA
            1C1F507E569E096DAE24827468E6898A3A30C156070411EA083536293B91D145
            140C2814502803EDAD3BFE41B69FF5C53FF41156AAAE9DFF0020CB4FFAE29FFA
            08AB554433E75FDA03FE471D3FFEBC07FE86D5E4B5EB5FB407FC8E3A7FFD780F
            FD0DABC96A594B60A0D141A067D89E06FF00910F42FF00AF18BFF4115D0573FE
            06FF00910F42FF00AF18BFF4115D055107837ED0FF00F1FBA07FD739FF009A57
            8B22348EA88ACCEC400A064927A003BD7B67ED010CB71A9F8761863692591665
            545049624A00001D49AE93E197C2C83C370C5ABEB1124DABB00C91900ADB03D8
            762DEA7B741EA5157B2397F017C146B958B52F14AB47190192C14E198763211C
            8FA0E7D48E95EE365636BA75A25AD95BC76F6F18C2C71285503D80AB34504DC2
            8AE4BC51F11BC39E13CC77D79E6DD8FF00975B7C3C9F88E8BF8915E4FAD7C7DD
            62E37C7A3E9B6D6719C8124E4CB263B103800FB1069858FA168AF92AF3E2878D
            2F4E64D7EE507A42163C7FDF201AA03C73E2C0DB8789355CFBDDB91F967140EC
            7D89457C9B67F15BC6B6580BAE4B2A839C4C8B267F1209FD6BB5D13E3FDF46C9
            1EB9A545347C0696D58A301EBB49209F604501667BED2100F5AE6FC33E3AF0FF
            008AE31FD997EA67C65ADA4F9255C7FB27AFD464574B408F38F1B7C23D1FC4C9
            25D582269DAA1C9F3235C24A7FDB51FCC73F5AF9DB5EF0FEA7E1AD4DF4FD52D9
            A19D7A13CAB8ECCA7A107D7F3C1E2BECFAC1F15F84B4BF17E92D63A945CF2629
            947CF137A83FD3A1A434CF8EA8ADEF16F84F51F07EB5269F7E991F7A19947CB2
            AF623FA8EA0D60D22828A28A0028A28A0028A2BD87E15FC2AFED610EBFAFC245
            8821ADAD5C63CEF4661FDDF41DFE9D4137630FC03F09F51F166CBFBF2F63A493
            91211F3CC3D101E83FDA3C7A66BE87D03C35A4F86AC45A693651DBC781B980CB
            B91DD9BA9AD448D234548D42AA8002818000F6A92989B0A2A86A9AC69DA1D93D
            E6A77915AC0BD5E56C67D80EE7D8735E4BE21F8FD6B0BB43E1FD35AE08C81717
            44AAE7D428E48FA907DA98AC7B4D15F286A5F167C67A9960DABBDB231CECB541
            1E3D810377EB5CFCBE27D7E762D2EB7A8B93D4BDD393FCE81D8FB3E8AF8BA3F1
            1EB91105359D4148E845CB8FEB5AD61F123C61A73030F882F5C7A4EFE70FC9B3
            8FC280B1F5DD18AF9E344F8F9ACDA948F58B0B7BD8C1C1922CC4E47A9EAA4FD0
            0AF58F0BFC46F0E78B36C56579E4DD9FF975B8C2487E9D9BF0268068EBEB80F1
            BFC2CD1FC591C9730A2D8EA98245C46BF2C87D1D475FA8E7DCF4AEFE8A047C63
            E21F0E6A7E17D51F4ED52D8C52AF2AC0E5645ECCA7B83FA743835935F62F8AFC
            25A6F8C3477B0D463E704C5328F9E26EC41FE63BD7CA9E29F0C6A1E12D6E5D33
            5041B97E68E551F2CA84F0C3DB8E9D8E454B452773168A28A06141A283401ED3
            FB3CFF00C84B5DFF00AE317F36AF7BAF04FD9E7FE425AEFF00D718BF9B57BDD3
            44BDCC6F177FC897AEFF00D83EE3FF0045B57C695F65F8BBFE44BD77FEC1F71F
            FA2DABE34A18D051451486771F07FF00E4A8693FF6D7FF0045357D595F29FC1F
            FF0092A1A4FF00DB5FFD14D5F565344B0AF8CFC5BFF2396B9FF6109FFF004635
            7D995F19F8B7FE472D73FEC213FF00E8C6A18231E8A28A450514514005763E07
            F873AB78D2E43C4A6DB4E46C4B76EB919EE147F11FD07735ABF0CBE19CDE2EBA
            1A8EA21E2D1A26C123869D81E554F61EA7F01CF23E96B3B3B6D3ECE2B4B48520
            B78942A46830140EC053484D987E16F04687E11B4F2B4DB55F388C3DD49F34AF
            F53D87B0C0AE8C0C52D57BBBCB6B0B592E6EE78E082319792460AAA3DC9E2992
            58A2BC8BC49F1DB48D3DDE0D0ED1F5195490669098E21EE38CB7E43EB5E6DAA7
            C63F196A6CFB2FD2CA36E896B105C0F66396FC7340ECCFA9A8AF8CA7F15F88AE
            58B4FAEEA5213DDAE9CFF5A897C43AD21CAEAF7EA7D45CB8FEB4AE163ED2A2BE
            3FB2F881E2DB070D0788750E3A2C931917F26C8FD2BAFD1BE3BF892C885D4ADE
            D7518F3C92BE53FE0578FD29858FA468AE0BC2FF00167C33E256480CE74FBD6C
            010DD10A189ECADD0FE87DABBD073408E4BC61F0FB44F18DB30BC8161BD03097
            9128122FA03FDE1EC7F0C57CD9E30F046ADE0CD47ECF7F16FB7727C9BA404A4A
            3D8F63EA0F3F51CD7D8159DAD68B61AFE99369DA95BACF6D28C153D41EC41EC4
            762290D33E2CA2BACF1EF816F7C13AC79126E96C6624DB5C8180C3FBA7B061DC
            7E238AE4E914145145001451450014514500145145001451450015DD7C1CFF00
            92A5A47D27FF00D12F5C2D775F073FE4A9691F49FF00F44BD023EAAA28A2A893
            E27D5FFE4317DFF5F127FE846A9D5CD5FF00E4317DFF005F127FE846A9D49414
            5145030A28A2800A28A2800A28A2803ACF865FF252742FFAF8FE86BEB8AF91FE
            197FC949D0BFEBE3FA1AFAE2A89615F1FF00C41FF9285AFF00FD7F49FF00A11A
            FB02BE3FF883FF00250B5FFF00AFE93FF42340239BA28A2A4A35BC2FFF00236E
            8DFF005FD07FE862BECEAF8C7C2FFF00236E8DFF005FD07FE862BECEA6896145
            155EEEEE1B1B39AEEE1D6382143248EC785503249FC2988C6F1778BB4EF07E8C
            D7F7EE4B13B61854FCD2B7A0FEA7B57CC1E2EF1BEB1E31BF336A1395B7524C56
            B192238C76C0EE7D49E7F952F8E7C5D75E32F11CD7F3165B65252DA12788E307
            8E3D4F527D4FA015CD526CA4828A28A430A28A2800A5576460C8C5594E410704
            1F506928A00F77F853F1526BDB887C3DE209B7CCD85B4BB63CB1C708E7B93D8F
            52783CE09F6DAF8715D9183A3156520820E0823A106BEB3F86DE293E2BF075B5
            E4AC1AF20FDC5CF3C97503E63F5041FC6992D1D857CEFF001D3C2ABA76B76FE2
            0B58B6C37D94B8C0E04A0707FE043F504D7D115C87C4DD1575CF006AB06DDD2C
            119B98881C864F9B8FA8047E34C47C9545145496140A281401F6D69DFF0020CB
            4FFAE29FFA08AB55574EFF009065A7FD714FFD0455AAA219F3AFED01FF00238E
            9FFF005E03FF00436AF25AF5AFDA03FE471D3FFEBC07FE86D5E4B52CA5B05068
            A0D033EC4F037FC887A17FD78C5FFA08AE82B9FF00037FC887A17FD78C5FFA08
            AE82A8832EEB42B1BDD6ECF57B8844975648E9016E426E23240F5C0C03DB26B5
            28A4240049E83A9A008A69A3B781E69A458A28D4B3BB900281DC9F4AF05F883F
            19EE2F1E5D2FC312B416C32B25E8FBF276213FBA3DFA9ED8EF9FF15FE253EBF7
            72689A44E574A89B12CA87FE3E181F5FEE83D0773CFA5795D26CA4873BB48ECE
            EC59D8924939249EA49EF4DA28A430A28A2800A28A2802486796DA749A095E29
            508657462ACA474208E41AF6AF87FF001A1C3C5A5F8AA4CA92162BFC743D0090
            0EDFED0FC7B9AF11A2813573EE18E459116446565600860720834FAF9DBE137C
            4D7D1AE22D035A9CB69D210B6F33927C8627804FF74FE87DB38FA201047078A6
            989AB1CE78CFC2165E32D064D3EE8049572D6F3E32627EC7DC1E84771EF823E4
            CD5F4ABBD1355B9D36FE231DCDBB94753D3D883DC11820F70457DAFD6BC87E36
            F831753D1C788ACE3FF4CB25C5C051CBC5EBF55273F427D050099F3CD145148A
            0A28ABDA369375AEEB369A659AEE9EE6411AF1C0CF527D80C93EC0D00773F09B
            E1FF00FC257AA9D47508C9D22CDC6E52389E4EA107B0E09F62077C8FA6911634
            54450AAA00000C003E959BE1ED0ED3C39A15A69564B886DD02E71CB37763EE4E
            4FE35AB4C96C4AE23C7DF1174FF04DA7978173A9CAB986D81C003FBCE4741FA9
            C71DF16BC7FE34B7F05F87DAE982C97B3131DAC24FDE6EE4F7DA3A9FC077AF94
            F51D46EF56D426BFBE9DE7B99D8B3C8E72493FC80E8076000140245DF10F8975
            6F146A0D79AADDBCD264ED4CE1231E8ABD00FE7DF26B228A2914145145001451
            450014E4768DD5D18ABA9043038208E841A6D1401ECDF0EFE32CD6B243A4F89E
            6696DC90B15FB7DE8FA0024F51EFD477CF51EF51C892C6B2230646008607208F
            635F0FD7B47C1AF888D6F3C5E17D5A6FDC39C594AEDF71BFE79927B1EDE878EE
            30D325A3DF2B92F881E0BB6F1A787DED8854BE8417B59B1F75BD09FEE9E87F3E
            D5D6D14C47C4377693D8DDCD697513453C2E63911872AC0E083F8D435ED9F1D7
            C1E22961F1459C636C84437814746FE173F50304FB0F5AF13A968A4EE141A283
            40CF69FD9E7FE425AEFF00D718BF9B57BDD7827ECF3FF212D77FEB8C5FCDABDE
            E9A25EE6378BBFE44BD77FEC1F71FF00A2DABE34AFB2FC5DFF00225EBBFF0060
            FB8FFD16D5F1A50C6828A28A433B8F83FF00F254349FFB6BFF00A29ABEACAF94
            FE0FFF00C950D27FEDAFFE8A6AFAB29A25857C67E2DFF91CB5CFFB084FFF00A3
            1ABECCAF8CFC5BFF002396B9FF006109FF00F46350C118F451452282BADF87BE
            0A9FC69E224B63B92C61C3DD4C0745CF0A0FA9E83D393DAB958A292799218919
            E49182AAA8C9249C003DF35F5BF803C271783FC2D6F60029BA7FDEDD38FE2908
            1919F403007D3DE9A426EC74363656DA6D94367690AC36F0A048E35180A076AB
            3456378A3C4567E15D06E355BE3FBB887C880E0C8C7A28F727F2193DA99253F1
            8F8CF4BF06695F6CBE7DF33E4416E846F95BD07A01DC9E07B9C03F32F8BBC71A
            CF8C6F4CB7F395B656262B58C911C63B71DCE3A93CFD071543C4BE23BFF14EB5
            36A7A8CA5A490E1501F9635CF0AA3B01FAF53CD64D26CA4828A28A430A28A280
            0A28A2800AF4EF007C5DD43C3B24761ACBC97BA59214331CC900F504F247B1F4
            E31D0F98D140AD73EDBB1BEB5D4ECA2BCB39926B7994347221C8606ACD7CC9F0
            A3E213F85F555D2F50989D1EE9C0258F1039E030F4078047E3DB9FA64306008E
            41EE2989A31FC4DE1CB1F1568571A5DFA65241947C7CD1B8E8C3DC7EA323BD7C
            8FAFE8779E1CD6EE74ABE8F6CF03632070C3A861EA08C115F695793FC6DF080D
            57411AFDAC79BCB01FBDDA397849E7FEF9273F4CD0099F39D145148A0A28A280
            0A28A2800A28A2800A28A2800AEEBE0E7FC952D23E93FF00E897AE16BBAF839F
            F254B48FA4FF00FA25E811F55514515449F13EAFFF00218BEFFAF893FF004235
            4EAE6AFF00F218BEFF00AF893FF42354EA4A0A28A28185145140051451400514
            51401D67C32FF9293A17FD7C7F435F5C57C8FF000CBFE4A4E85FF5F1FD0D7D71
            544B0AF8FF00E20FFC942D7FFEBFA4FF00D08D7D815F1FFC41FF009285AFFF00
            D7F49FFA11A011CDD14515251ADE17FF0091B746FF00AFE83FF4315F6757C63E
            17FF0091B746FF00AFE83FF4315F675344B0AF2BF8E9AFB69BE10834C85F6CBA
            94BB5803C98D705B1F52547D09AF54AF9BFE3D5F19FC6D6D681B2B6D66BC7A33
            3127F4C7E94C16E795D1451525051451400514514005145140057AF7C02D65AD
            BC477FA431FDDDDC025504F4643DBEA18FE42BC86BADF8657C6C3E23E8928240
            7B8F24FB87057FAD084F63EB7A8E48D6589E3600AB29041EE0D49455127C4BAA
            5A1B0D5AF2D1860C13BC647A6D623FA555AE97E215B7D93E216BD1E300DE4920
            1FEF1DDFD6B9AA9282814502819F6D69DFF20CB4FF00AE29FF00A08AB55574EF
            F9065A7FD714FF00D0455AAA219F3AFED01FF238E9FF00F5E03FF436AF25AF5A
            FDA03FE471D3FF00EBC07FE86D5E4B52CA5B05068A0D033EC4F037FC887A17FD
            78C5FF00A08AE82B9FF037FC887A17FD78C5FF00A08AE82A880AF28F8D3E366D
            13475D0EC65DB7B7EA4CACA798E1E87E858E40F606BD4A79A3B6B792795C2471
            A97763D001C93F90AF8EBC5BAFCBE27F145F6AD296C4F29F294FF0C63851F800
            3F1CD0348C5A28A2A4A0A28A2800A28A2800A28A2800A28A2800AFA43E0C78D9
            B5FD15B45BE98BEA160A36331E648BA039EE54F07D88F7AF9BEB73C1DE2197C2
            FE2AB1D56324AC52012A838DD19E187E4491EE05084D5CFB22A29E18EE609209
            903C722957523820F041A74722CB1AC88C1918065239C8A7D5127C73E32F0F3F
            85FC59A8694C1BCB8A4CC24FF14679539EFC100FB835835EDDFB40E88AB2E95A
            E469CB6EB5948EE46597F1C6EFCABC46A4A4F40AF6BF807E1A12DCDF788E74C8
            8BFD1ADC91C6E201723DC0207E26BC52BEBBF879A3AE85E03D22D02E246844D2
            E78259FE639FA671F85340DE87534C7758E36776015412C4F4029F5E7FF1835F
            3A1F80AE6389F6DC5FB0B54F500F2C47FC0411F8D324F06F885E2C97C5FE2BB9
            BD0CDF6388986D509E0460F071EA4E49FA81DAB94A28A92C28A28A0028A28A00
            28A28A0028A28A0029C8ED148AE8C55D482AC0E08239041F5A6D1401F5A7C38F
            167FC25FE11B7BC9581BC87F71720777007CD8F42083F89F4AEC0D7CD3F043C4
            274AF191D3257C5BEA486300F0048B92A7F11B87E22BE96A6434666BDA3C1AFE
            857BA55C81E55CC4D1938CED27A30F70707F0AF8DAFACE6D3AFEE2CAE176CD6F
            2346E3D194907F515F6E57CC3F1AF461A5F8FE4B98E30B16A112CF91C02DCAB7
            E39009FAFBD31A679CD068A0D4947B4FECF3FF00212D77FEB8C5FCDABDEEBC13
            F679FF009096BBFF005C62FE6D5EF74D12F731BC5DFF00225EBBFF0060FB8FFD
            16D5F1A57D97E2EFF912F5DFFB07DC7FE8B6AF8D28634145145219DC7C1FFF00
            92A1A4FF00DB5FFD14D5F5657CA7F07FFE4A8693FF006D7FF45357D594D12C2B
            E33F16FF00C8E5AE7FD8427FFD18D5F6657C67E2DFF91CB5CFFB084FFF00A31A
            8608C7A28A29147A5FC13F0D8D67C647509D035B698A26C11906439083F0E4FD
            40AFA62BCDBE0968C34DF00C776C9B65BF99A6248E7683B547E848FAD7A55510
            C2BE64F8C9E2F6F1078A5B4CB7909B0D358C6003C3CBD19BDF1D07D0FAD7BD78
            DB5E1E1BF07EA5A986C4B144445FF5D1BE55FD483F857C7CEECEECEEC59D8924
            939249EA4D263486D145148A0A28A2800A28A2800A28A2800A28A2800AFA5BE0
            C78BDB5FF0C9D2EEA4DD7BA68099279788FDD3F86083F41EB5F34D75BF0D7C44
            7C35E38B0BA772B6D3B7D9EE307828C40C9F60707F0A109AD0FADEA29E18EE20
            9209903C72295753D083C106A5073455127C6DE2ED09FC35E29D434970DB6094
            88C9EAD19E54FE208FC735895ECFFB4068C22D534BD6907FAF8DADE43DB2A72B
            F89048FC2BC62A594B60A28A28185145140051451400514514005775F073FE4A
            9691F49FFF0044BD70B5DD7C1CFF0092A5A47D27FF00D12F408FAAA8A28AA24F
            89F57FF90C5F7FD7C49FFA11AA757357FF0090C5F7FD7C49FF00A11AA7525051
            45140C28A28A0028A28A0028A28A00EB3E197FC949D0BFEBE3FA1AFAE2BE47F8
            65FF00252742FF00AF8FE86BEB8AA25857C7FF00107FE4A16BFF00F5FD27FE84
            6BEC0AF8FF00E20FFC942D7FFEBFA4FF00D08D008E6E8A28A928D6F0BFFC8DBA
            37FD7F41FF00A18AFB3ABE31F0BFFC8DBA37FD7F41FF00A18AFB3A9A25857CAB
            F1866F3BE27EAC33C208907E112E7F526BEAAAF92FE29BEFF899AE1F49947E48
            A3FA530471F4514549414514500145145001451450015ADE1694C1E2ED1A51FC
            37B09FC378AC9ABFA21235ED388EA2E6323FEFA1401F6AD14515441F27FC594D
            9F137591EAF19FCD16B8BAEE7E300C7C4ED57DFCA3FF0090D6B86A9296C140A2
            8140CFB6B4EFF9065A7FD714FF00D0455AAABA77FC832D3FEB8A7FE822AD5510
            CF9D7F680FF91C74FF00FAF01FFA1B5792D7AD7ED01FF238E9FF00F5E03FF436
            AF25A9652D82834506819F62781BFE443D0BFEBC62FF00D0457415CFF81BFE44
            3D0BFEBC62FF00D0457415441C3FC5AD5DF49F873A8B44DB65B9DB6CA7FDE386
            FF00C74357CA75EFBFB425E3268DA35883C4B70F2B0EC76A803FF4235E054994
            B60A28A290C28A28A0028A28A0028A28A0028A28A0028A28A00FAC7E16EADFDA
            FF000EF49959B7490C66DDF9C90509519FC0035D9D7937C01B932783AFE03FF2
            CAF4E3E8514FF306BD66A887B9C0FC62D3C5F7C36D4182EE7B668E75F518600F
            E84D7CB35F6478C60175E0AD6E123EF58CC07D761C57C6F49948BDA2D90D4F5D
            D3EC48245C5CC711C75C33007F9D7DA8AA1102A8000180076AF923E1A5B0BAF8
            8FA1467902E4498FF7416FE95F5CD3130AF9F3F681D4CCBAF697A5A9F96DEDCC
            CC3B65DB007D40507F1AFA0EB90D7BE1B786BC4BAABEA5AA59CB35CBAAA9613B
            A8C0180000462811F25515F51FFC296F047FD03A7FFC0A93FC68FF00852DE08F
            FA074FFF0081527F8D2B1573E5CA2BEA3FF852DE08FF00A074FF00F81527F8D1
            FF000A5BC11FF40E9FFF0002A4FF001A2C173E5CA2BEA3FF00852DE08FFA074F
            FF0081527F8D1FF0A5BC11FF0040E9FF00F02A4FF1A2C173E5CA2BEA3FF852DE
            08FF00A074FF00F81527F8D1FF000A5BC11FF40E9FFF0002A4FF001A2C173E5C
            A2BEA3FF00852DE08FFA074FFF0081527F8D1FF0A5BC11FF0040E9FF00F02A4F
            F1A2C173E5CA2BEA3FF852DE08FF00A074FF00F81527F8D1FF000A5BC11FF40E
            9FFF0002A4FF001A2C1747CCBA75ECBA66A76B7D01C4B6F2ACC873DD4823F957
            DA563771DFD85BDE427314F12C887D430047F3AE1FFE14B7823FE81D3FFE0549
            FE35DAE9BA7DBE95A75BD85AAB2DBDBC6238D598B10A060649EB42426CB95E33
            FB4169A64D1B48D4D4730CED031F665C8FFD00FE75ECD5E79F1AAD84FF000D6F
            1F1FEA268A41FF007D05FF00D9A9823E5EA0D141A928F69FD9E7FE425AEFFD71
            8BF9B57BDD7827ECF3FF00212D77FEB8C5FCDABDEE9A25EE6378BBFE44BD77FE
            C1F71FFA2DABE34AFB2FC5DFF225EBBFF60FB8FF00D16D5F1A50C6828A28A433
            B8F83FFF00254349FF00B6BFFA29ABEACAF94FE0FF00FC950D27FEDAFF00E8A6
            AFAB29A25857C67E2DFF0091CB5CFF00B084FF00FA31ABECCAF8CFC5BFF2396B
            9FF6109FFF0046350C118F4632401D68AB5A5C42E356B2848C89274523EAC052
            28FB1BC39A7FF65786B4CB0C60DBDAC7191EE1467F5AD4A403000A5AA20F1DF8
            FF00AAB41E1FD334B43817570D2BF3D420C01F4CB03F80AF9F6BEBEF12F81B41
            F16DC4136B16F24CF02958F6CCC9804F3D08F41F95627FC296F047FD03A7FF00
            C0A93FC693434EC7CB9457D47FF0A5BC11FF0040E9FF00F02A4FF1A3FE14B782
            3FE81D3FFE0549FE3458773E5CA2BEA3FF00852DE08FFA074FFF0081527F8D1F
            F0A5BC11FF0040E9FF00F02A4FF1A2C173E5CA2BEA3FF852DE08FF00A074FF00
            F81527F8D1FF000A5BC11FF40E9FFF0002A4FF001A2C173E5CA2BEA3FF00852D
            E08FFA074FFF0081527F8D1FF0A5BC11FF0040E9FF00F02A4FF1A2C173E5CA2B
            EA3FF852DE08FF00A074FF00F81527F8D1FF000A5BC11FF40E9FFF0002A4FF00
            1A2C173E5CA01208209047208AFA8FFE14B7823FE81D3FFE0549FE347FC296F0
            47FD03A7FF00C0A93FC68B05CE87C15AC1D7BC19A4EA4EC1A496DD44847775F9
            5BF506BA0AC9D0340B0F0D696BA6E991BC76A8CCCA8EE5C824E4E0924E33FCEB
            5A99279CFC6DD396F7E1D5C4FB72D693C7329F4C9DA7F4635F30D7D85E3CB45B
            DF016BB0119CD948C07BAA961FA815F1ED26520A28A290C28A28A0028A28A002
            8A28A002BBAF839FF254B48FA4FF00FA25EB85AEDFE10B6DF8A1A39F5328FCE2
            71408FAB68A28AA24F89F57FF90C5F7FD7C49FFA11AA757B5A5D9AF6A2B8C62E
            641F931AA3525851451400514514005145140051451401D6FC3119F893A17FD7
            C7FECA6BEB7AF92FE16297F897A20F4998FE48C7FA57D69544B0AF8FFE20FF00
            C942D7FF00EBFA4FFD08D7D815F1FF00C41FF9285AFF00FD7F49FF00A11A011C
            DD14515251ADE17FF91B746FFAFE83FF004315F6757C63E17FF91B746FFAFE83
            FF004315F675344B0AF923E271CFC49D73FEBE31FF008E8AFADFB57C8FF137FE
            4A4EBBFF005F1FD0530472745145494145145001451450014514500157746FF9
            0EE9FF00F5F31FFE842A955DD1BFE43BA7FF00D7CC7FFA10A00FB5E8A28AA20F
            957E317FC94ED57E917FE8B5AE16BBAF8C5FF253B54FA45FFA2D6B85A9296C14
            0A28140CFB6B4EFF009065A7FD714FFD0455AAABA77FC832D3FEB8A7FE822AD5
            510CF9D7F680FF0091C74FFF00AF01FF00A1B5792D7AD7ED01FF00238E9FFF00
            5E03FF00436AF25A9652D82834506819F62781BFE443D0BFEBC62FFD0457415C
            FF0081BFE443D0BFEBC62FFD0457415441E13FB4393F69D017B6C9CFE394AF11
            AF75FDA1ADD8C1A15C01F28696327D090A47F235E154994B60A28A290C28A28A
            0028A28A0028A28A0028A28A0028A28A00F7FF00D9EC37F61EB24FDD37298FAE
            D39FE95ECB5E53F00EDBCAF04DE5C11CCD7CD83EA02A8FE79AF56AA21EE66F88
            31FF0008DEA99E9F64973FF7C1AF8B6BEC9F184E2DBC19ADCC4E0258CC73FF00
            0035F1B526523B6F8478FF0085A1A37FBD2E3FEFD3D7D5D5F22FC35B9FB27C47
            D0A53D0DC88F3FEF02BFD6BEBAA62614515E03F117E24F8B7C39E38D434DB0D4
            123B48F61890DBC6C402809E4824F24F5A04B53DFA8AF967FE17378E7FE82B1F
            FE02C5FF00C4D1FF000B9BC73FF4158FFF000162FF00E2681D8FA9A8AF967FE1
            7378E7FE82B1FF00E02C5FFC4D1FF0B9BC73FF004158FF00F0162FFE2680B1F5
            3515F2CFFC2E6F1CFF00D0563FFC058BFF0089A3FE17378E7FE82B1FFE02C5FF
            00C4D0163EA6A2BE59FF0085CDE39FFA0AC7FF0080B17FF1347FC2E6F1CFFD05
            63FF00C058BFF89A02C7D4D457CB3FF0B9BC73FF004158FF00F0162FFE268FF8
            5CDE39FF00A0AC7FF80B17FF00134058FA9A8AF967FE17378E7FE82B1FFE02C5
            FF00C4D1FF000B9BC73FF4158FFF000162FF00E2680B1F53515F2CFF00C2E6F1
            CFFD0563FF00C058BFF89A3FE17378E7FE82B1FF00E02C5FFC4D0163EA6AE33E
            2B4624F865ADA9ED1237E5229FE95E19FF000B9BC73FF4158FFF000162FF00E2
            6A96ABF147C5BAD6973E9B7FA8472DADC2EC9145BC6A48C83D400472074A570B
            1C75068A0D228F69FD9E7FE425AEFF00D718BF9B57BDD7827ECF3FF212D77FEB
            8C5FCDABDEE9A25EE6378BBFE44BD77FEC1F71FF00A2DABE34AFB2FC5DFF0022
            5EBBFF0060FB8FFD16D5F1A50C6828A28A433B8F83FF00F254349FFB6BFF00A2
            9ABEACAF94FE0FFF00C950D27FEDAFFE8A6AFAB29A25857C67E2DFF91CB5CFFB
            084FFF00A31ABECCAF8CFC5BFF002396B9FF006109FF00F46350C118F5A5E1CC
            7FC24DA567A7DB22CFFDF62B36AD69930B7D5ACE62702399189F4C30348A3EDA
            A2901CA83EB4B5440515E31F16FC77E26F09789AD6DB49BD586D66B4126D6811
            FE6DCC0F2413D00AE03FE17378E7FE82B1FF00E02C5FFC4D03B1F53515F2CFFC
            2E6F1CFF00D0563FFC058BFF0089A3FE17378E7FE82B1FFE02C5FF00C4D0163E
            A6A2BE59FF0085CDE39FFA0AC7FF0080B17FF1347FC2E6F1CFFD0563FF00C058
            BFF89A02C7D4D457CB3FF0B9BC73FF004158FF00F0162FFE268FF85CDE39FF00
            A0AC7FF80B17FF00134058FA9A8AF967FE17378E7FE82B1FFE02C5FF00C4D1FF
            000B9BC73FF4158FFF000162FF00E2680B1F53515F2CFF00C2E6F1CFFD0563FF
            00C058BFF89A3FE17378E7FE82B1FF00E02C5FFC4D0163EA6A2BE59FF85CDE39
            FF00A0AC7FF80B17FF001347FC2E6F1CFF00D0563FFC058BFF0089A02C7D4D45
            7CB3FF000B9BC73FF4158FFF000162FF00E268FF0085CDE39FFA0AC7FF0080B1
            7FF134058FA575E412F87B538CF21AD651FF008E9AF8B2BBA9FE3078D6E6DE48
            25D4E231C8A5587D9A31904608FBBE86B85A4D8D2B0514514861451450014514
            5001451450015D77C2F9BC9F895A2374CCE53F3523FAD7235B7E0EBB163E34D1
            2E58E163BD88B1F405803FA13408FB268A28AA24F8DBC6307D9BC6BAE438C05B
            F9C0FA6F38FD2B12BB2F8AB666CFE256B29B702491651EE1941CFE64D71B5250
            5145140C28A28A0028A28A0028A28A00EEBE0F4465F8A1A49C7082573FF7E987
            F322BEAAAF9A7E04DA1B8F1F3CFB72B6F672313D812428FE66BE96AA25857C7F
            F107FE4A16BFFF005FD27FE846BEC0AF8FFE20FF00C942D7FF00EBFA4FFD08D0
            08E6E8A28A928D6F0BFF00C8DBA37FD7F41FFA18AFB3ABE31F0BFF00C8DBA37F
            D7F41FFA18AFB3A9A25857C8FF00137FE4A4EBBFF5F1FD057D715F23FC4DFF00
            9293AEFF00D7C7F414C11C9D1451525051451400514514005145140055DD1BFE
            43BA7FFD7CC7FF00A10AA557746FF90EE9FF00F5F31FFE842803ED7A28A2A883
            E55F8C5FF253B54FA45FFA2D6B85AEEBE317FC94ED53E917FE8B5AE16A4A5B05
            028A05033EDAD3BFE41969FF005C53FF0041156AAAE9DFF20CB4FF00AE29FF00
            A08AB554433E75FDA03FE471D3FF00EBC07FE86D5E4B5EB5FB407FC8E3A7FF00
            D780FF00D0DABC96A594B60A0D141A067D89E06FF910F42FFAF18BFF004115D0
            573FE06FF910F42FFAF18BFF004115D0551079BFC6DD2FFB43E1ECB70ABB9ECA
            78E718EB824A1FD1B3F857CC75F6CEA7610EA9A5DD585C0CC3731344E3D98107
            F9D7C69ACE9571A1EB379A65D2E26B595A36E300E0F047B11823D88A4CA451A2
            8A290C28A28A0028A28A0028A28A0028A28A0028A2BA0F04F879FC4FE2DB0D2D
            41F2DE40D31C7DD8D7963F90C0F722803E97F869A51D1BE1EE8F6ECA564787CF
            9011839725B9FA0207E15D6D3554228550028180076A7551070BF17EFC58FC35
            D4F0DB5E72902FBE58647E40D7CAB5EE7FB416B43CBD274447E496BB95476001
            5527F36FCABC32932917348BD3A6EB3637C0126DEE239703A9DAC0FF004AFB52
            391668964460CAEA1948EE0F435F0FD7D69F0C75B5D77C01A5CE48F3608FECD2
            8CE4864E39FA8C1FC684267615F39FC7CD30DB78BECB5055F92EED4293EAC848
            3FA15AFA32BCD3E36F87CEAFE0937D1465A7D36413703398CF0C3E9D09F614C1
            1F33514515250514514005145140051451400514514005145140051566CF4EBE
            BF2E2CACEE2E0A637793116DB9E99C038E86AD7FC239AE7FD01F50FF00C067FF
            000A00CCA2B4FF00E11CD73FE80FA87FE033FF008567CF04B6D33433C4F1C887
            0C8EA4107D083C8A0065068A0D007B4FECF3FF00212D77FEB8C5FCDABDEEBC13
            F679FF009096BBFF005C62FE6D5EF74D12F731BC5DFF00225EBBFF0060FB8FFD
            16D5F1A57D97E2EFF912F5DFFB07DC7FE8B6AF8D28634145145219DC7C1FFF00
            92A1A4FF00DB5FFD14D5F5657CA7F07FFE4A8693FF006D7FF45357D594D12C2B
            E33F16FF00C8E5AE7FD8427FFD18D5F6657C67E2DFF91CB5CFFB084FFF00A31A
            8608C7A28A29147D9BE17D43FB57C2BA55F920B4F6B1BB1FF68A8CFEB9AD7AF2
            EF817AD0BFF04BE9CCE0CDA7CCCA14F511B1DCA7F3DC3F0AF51AA219E27FB41E
            9ACF65A36A8A9958E4781D80E9B80651FF008EB5783D7D73F11B416F11F81752
            B28C66E153CE840192593E6007B9008FC6BE46C63834994B60A28A290C28A28A
            0028A28A0028A28A0028A28A0028A2A7B5B3BABE94C5696D35C480125228CB1C
            0EF8009C723F3A00828AD3FF0084735CFF00A03EA1FF0080CFFE147FC239AE7F
            D01F50FF00C067FF000A00CCA2A7BAB3B9B297C9BBB79A09300EC950A9C1E870
            4671505001451450014514500145145001451450014F8A4314A922F055830FA8
            39A651401F6C6977A9A8E93677D19CA5C4092A9F50CA0FF5AB95C17C1FD5D755
            F8756285B32D996B6707B6D395FF00C74AD77B5441F3DFC7FD25A0F10E9BAB2A
            E23B9B730B103F890E79FA861F9578FD7D59F153C32DE26F045D45026EBBB422
            E6003AB15072BEF952703D715F299041C1EB4994985145148614514500145145
            0014515A9E1ED06F3C4BAE5B6956285A69DB05B1C228E4B1F60327F4A00F6EF8
            05A23DAE85A86B12A60DDCA228891D5501C91EC4923F0AF62ACFD1349B6D0B45
            B4D2ED17105B44235E319C7527DC9C93EE6AFD510C5AF8FF00E20FFC942D7FFE
            BFA4FF00D08D7D815F1FFC41FF009285AFFF00D7F49FFA11A068E6E8A28A928D
            6F0BFF00C8DBA37FD7F41FFA18AFB3ABE31F0BFF00C8DBA37FD7F41FFA18AFB3
            A9A25857C8FF00137FE4A4EBBFF5F1FD057D715F23FC4DFF009293AEFF00D7C7
            F414C11C9D1451525051451400514514005145140055DD1BFE43BA7FFD7CC7FF
            00A10AA557746FF90EE9FF00F5F31FFE842803ED7A28A2A883E55F8C5FF253B5
            4FA45FFA2D6B85AEEBE317FC94ED53E917FE8B5AE16A4A5B05028A05033EDAD3
            BFE41969FF005C53FF0041156AAAE9DFF20CB4FF00AE29FF00A08AB554433E75
            FDA03FE471D3FF00EBC07FE86D5E4B5EB5FB407FC8E3A7FF00D780FF00D0DABC
            96A594B60A0D141A067D89E06FF910F42FFAF18BFF004115D0573FE06FF910F4
            2FFAF18BFF004115D0551015E27F1C7C12D710A78A2C22264894477AAA392A38
            57FC3A1F6C7606BDB2A29A18EE21786645922914ABAB0C8607A834023E20A2BD
            03E26FC3B9BC1FA91BCB38DE4D1AE18989F04F92C7F818FF00227A8F706BCFEA
            4A0A28A281851451400514514005145140057D21F05FC16DA1686DACDF4456FB
            5051B158731C3C103D8B1E4FB015C17C27F86CFE20BD8F5BD5A165D2A0606246
            18FB4383FAA83D4F73C7AE3E90000181D076A6912D8B4C79163467760AAA0924
            F40053EBCB7E33F8C8687E1EFEC6B49717FA8A956DA798E1E8C7EA7A0FC7D298
            91E23E3CF111F1478C6FF525626DCBF976E318C46BC29FC7193EE4D737451525
            857AF7C07F130B1D6EE7C3F3BE22BE1E6C193D2551C8C7BA8FFC745790D4F637
            B3E9D7D6F7B6B218EE2090491B8EA181C83FA5084D5CFB76A1B8822BBB696DE7
            8D64865528E8DC86523041FC2B17C1BE27B6F16F86ADB548085761B278C1FF00
            5720C6E5FEBF422BA0AA24F8F7C6FE169FC21E28B9D36556F277192DA439C491
            12769CFA8E87DC1AE76BEB0F88BE0687C6BA118902A6A36E0B5ACA78E7FBA4FA
            1FD0E0F6C1F95EFEC2EB4CBE9ACAF61786E6062AF1B8C1047F9EBDEA5A293B95
            E8A28A0614514500145145001451450014E4467754452CCC400A064927A0029B
            5ED7F073E1C3CB345E28D6212225C35942E3963DA420F61DBD4F3D00C884DD8F
            44F865E10FF8447C271433A817F7244D7271C82470B9F4038FA935DAD1455126
            4F8935CB7F0E787AF756B92365BC6580FEF374551EE4903F1AF8E6FAF67D46FE
            E2F6E5CBCF712349237AB12493F99AF56F8E1E321A96A89E1BB39736D66DBEE4
            A9FBD2E385FF008083F993E95E4349B2920A0D141A433DA7F679FF009096BBFF
            005C62FE6D5EF75E09FB3CFF00C84B5DFF00AE317F36AF7BA6897B98DE2EFF00
            912F5DFF00B07DC7FE8B6AF8D2BECBF177FC897AEFFD83EE3FF45B57C69431A0
            A28A290CEE3E0FFF00C950D27FEDAFFE8A6AFAB2BE53F83FFF00254349FF00B6
            BFFA29ABEACA689615F19F8B7FE472D73FEC213FFE8C6AFB32BE33F16FFC8E5A
            E7FD8427FF00D18D430463D145148A3BFF00843E265F0EF8D618A793659EA03E
            CF293D0367E43F81E33D8135F52D7C360904104820E411D41AFAABE1778C97C5
            BE178FCF933A8D9E21B952796E3E57FC40E7DC1A6992D753B9EA2BE5AF8B3E0F
            6F0BF8B25B8823234EBF2668481C2B13964F6C1391EC47BD7D4D583E2DF0BD97
            8BB409F4BBC1B777CD14A064C4E3A30FCC823B8245024CF8E68AD4F10681A878
            67589B4CD4A131CF19E08E55D4F4653DC1FF00EB1C1E2B2E9161451450014514
            500145145001451450015F487C15F06B687A0B6B579195BCD45418D4FF00CB38
            41C8FC58F27DB15E75F0ABE1D49E26D41356D4A12347B76E030FF8F8707EE8FF
            00641EA7F0F5C7D300000000000700534896C5A82EAE61B2B49AEAE1C470C286
            4918F4550324FE553D78CFC71F190B4D3D3C316727EFEE4092E883CAC60E42FD
            49193EC3DE9891E35E2BD7A5F13F89EFB56977013C84C6A4FDD8C70A3F0007E3
            9AC6A28A92C28A28A0028A28A0028A28A0028A28A0028A28A00F59F813E245D3
            BC4773A24F26D8B5050D1027812AF200F4CA93F52057D175F11595DCFA7DEC17
            96B218EE2090491B8EA181041FCC57D73E0AF15DB78C3C376FA9425566C04B88
            81CF9720EA3E9DC7B114D12CE90F4AF9CBE2D7C369746BF9B5FD220DFA64EC5A
            68D17FE3DD8F5381D149C9CF63C70315F46D47246B22323A86560410464107DA
            9893B1F0FD15F45F8B3E08695ABC925DE8737F665CB924C25730B1F60395E7D3
            23DABCAF55F84BE32D28B13A535DC6BFF2D2D18499FA01F37E95362934711456
            94FE1ED6AD4E27D22FA33FEDDBB0FE62A05D2F5076DA96372CDE822627F2C503
            2A515D0D87813C55A9C8AB6BA0DF367A33C4635FC4B600FCEBBFF0EFC04D52E9
            D65D7AF63B387209860224908EE33F747D79FA502BA3CB349D1EFF005DD462B0
            D36D9EE2E64385441D07724F4007727815F4F7C3BF87D6BE09D34972B3EAB70A
            3ED138190075D8B9E4007F33C9EC06EF873C27A3F856CBECDA4D9AC20E37C87E
            69243EACC793F4E9E8056E5313614555BABEB6B37816E2658DAE24114409E5D8
            E4803F004FE156A9882BE3FF00883FF250B5FF00FAFE93FF004235F6057C7FF1
            07FE4A16BFFF005FD27FE84681A39BA28A2A4A35BC2FFF00236E8DFF005FD07F
            E862BECEAF8C7C2FFF00236E8DFF005FD07FE862BECEA689615F23FC4DFF0092
            93AEFF00D7C7F415F5C57C8FF137FE4A4EBBFF005F1FD0530472745145494145
            145001451450014514500157746FF90EE9FF00F5F31FFE842A955DD1BFE43BA7
            FF00D7CC7FFA10A00FB5E8A28AA20F957E317FC94ED53E917FE8B5AE16BBAF8C
            5FF253B54FA45FFA2D6B85A9296C140A28140CFB6B4EFF009065A7FD714FFD04
            55AAABA77FC832D3FEB8A7FE822AD5510CF9D7F680FF0091C74FFF00AF01FF00
            A1B5792D7AD7ED01FF00238E9FFF005E03FF00436AF25A9652D82834506819F6
            2781BFE443D0BFEBC62FFD0457415CFF0081BFE443D0BFEBC62FFD0457415440
            99E71DE96BC8BE2D78AB50F0878A3C3BA9583FFCB399658493B654CA6548FE47
            B1E6BBFF000B78AB4CF16E909A869D283D04B093F3C4DDD587F5E8680352FEC6
            D753B19ACAF6049EDE652AF1B8C8606BE70F883F096FFC35249A8690925E6927
            2C40199201E8C07503D47E38EA7E99A423340D33E1CA2BE9DF167C1CD03C44EF
            75660E977CDC9781418DCFAB27033EE31EF9AF22D6BE0DF8BB49691A0B34D420
            5E4496AE09C7FBA70D9F600D4D877479FD157EEF43D5AC0E2EF4CBC80FFD3481
            97F98AA6B14AEDB563766F40A49A06328AD7B2F0AF883512BF64D16FE60C700A
            DBB60FE38C576FA1FC0EF13EA32A9D48C1A6407058BB891F1ECAA48CFD48A047
            98804900024938000C926BD77E1EFC1DB9D4E48B53F1244F6D620868ED0E4493
            7FBDDD57DBA9F61CD7A7F84FE16F87BC2863B88E03797EA33F69B800953EAABD
            17EBC9F7AEE29A426C860822B6812082358E28D42A220C0503B01E9535158FE2
            0F10E9DE18D2A4D4753B810C29C281CB48DD9547727FFD7C53111F8A3C4D61E1
            4D0E7D4EFDF0A8311C60FCD2BF651EE7D7B0E7B57C95E20D76F7C47ADDCEAB7E
            FBA799B38078551C0503B003815A7E36F1ADFF008D758377724C76D1E56DED83
            12B1AFAFBB1EE7FA002B99A4D9495828A28A430A28A2803B5F86DE3A97C17AF0
            698B3E997442DD46392076703D467A77191E95F545ADD417B6B15CDB4AB2C132
            078E45390CA7A115F1157A67C2FF0089CFE1599749D55DE4D1E46CABF25ADD8F
            52077527A81D3A8EE0B4C4D1F4C570BF103E1C69FE35B5F390ADB6AD1AE22B90
            3861D95C0EA3DFA8FD2BB4B7B886EEDA3B8B7952586450C922105581E8411535
            324F8C7C41E1BD5BC31A8B596AD68F04832558F2B20F556E847D3A77C564D7DA
            9AAE8FA7EB962F67A9D9C5756EE39491738F707A83EE2BC93C45F00ADA6669BC
            3DA89B724122DEE8165CFA061C81F507EB4AC526783515D9EA9F0A7C67A5EE67
            D1E4B88C1C6EB5612E7DF00E7F315CF5C787B5AB562B3E917D191FDFB761FCC5
            203368AB69A56A3236D4B0BA639C6042C4FF002AD6B1F0278AB52754B6D02FDB
            2700BC25147D4B600FC4D0339EA7C51493CA91448CF2390AA8809249E8001C93
            5EADA0FC06D72F1D5F59BBB7D3E1EE887CD90FB71F28FAE4FD2BD83C2FF0F7C3
            DE1150FA7D9EFBAC60DD4F8690FD0F41F80145857479AFC3AF834E648B56F14C
            3B5410D1581EE7820C9FFC4FE7E95EE6AAA8A1540000E00ED4EA2A89B85705F1
            37C791783B4268ADDD4EAD74A45BA75283A1723D076F53F435A5E37F1C69DE0B
            D28CF72C24BC901FB3DB03F3487D4FA28EE7F2C9E2BE57D775CBFF00116AF3EA
            7A94C65B894E4F60A074503B00380290D2284923CD2BCB2BB3C8E4B3331C9249
            C924F739A6D1452282834506803DA7F679FF009096BBFF005C62FE6D5EF75E09
            FB3CFF00C84B5DFF00AE317F36AF7BA6897B98DE2EFF00912F5DFF00B07DC7FE
            8B6AF8D2BECBF177FC897AEFFD83EE3FF45B57C69431A0A28A290CEE3E0FFF00
            C950D27FEDAFFE8A6AFAB2BE53F83FFF00254349FF00B6BFFA29ABEACA689615
            F19F8B7FE472D73FEC213FFE8C6AFB32BE33F16FFC8E5AE7FD8427FF00D18D43
            0463D145148A0ADFF07F8AAEFC1FE218753B5CB20F926873812C64F20FBF707B
            102B028A00FB4F45D66CBC41A4C1A969F3096DA65CA9EE3D411D883C115A35F2
            7FC3CF88379E09D4B6B6F9B4B9D879F6E3A8EDBD7B0603F02060F623EA1D2B56
            B1D6F4D8750D3AE52E2DA6195743F9823B11DC5325A31BC65E09D2FC69A61B6B
            D4F2EE23C9B7BA51F3444FF307B83D7D8F35F3378B3C13ACF83AF4C3A8C04C0C
            488AEA304C720ED83D8FB1C1AFB06ABDE59DB5FDABDB5DDBC73C120C34722865
            61EE0D0099F11D15F437893E046917EEF3E8776FA74A79F264CC911F61DC7E67
            E95E6BAAFC1FF19E985CAE9AB791AFF1DACA1B23D94E1BF4A561DD1C1D15AB71
            E19D7AD0E2E345D423C7F7ED9C7F4AA834CBF2DB458DC93E8226CFF2A0655A2B
            72CFC1BE26BF60B6DA0EA2E4F43F67603F1240007B9AECF44F819E27BF954EA4
            F6FA6C3FC5BDC48F8F655247E645023CC304900724F4AF56F87FF07AF75B922D
            4B5F8E4B4D3786580FCB2CE3B647555F73C91D3AE6BD57C29F0AFC39E1664B84
            80DEDF2E08B8B9018A9F555E8BFA9F7AEE69A426C82D2D2DEC6D62B5B58521B7
            8942A46830AA07602A7A2B17C49E25D37C2DA449A86A73EC8D78441CB48DD954
            773FA0EA6988A9E35F1759F837409750B921A66CA5B439E6593B0F603A93D87B
            E057C97A9EA575AC6A771A8DECA65B9B890C9239EE4F6F60380076000AD6F187
            8BF50F196B6D7F7ADB635CAC1003F2C4B9E83D49EE7B9FC00E7A93652560A28A
            290C28A28A0028A28A0096EA2305DCD11182923291F4245455B3E2EB4363E31D
            6AD8AE3CBBD9401EDB891FA1158D4005145140051451400574BE0AF19DFF0082
            F591796B9920930B716E4E1655CFE847383DB9EC48AE6A8A00FB23C35E29D2FC
            57A62DF69770244E924678789BD18763FA1ED5B95F1568FADEA5A05FADF69779
            2DB4EBFC487861E841E08F6208AF66F0CFC7B899520F1258323E00375683209F
            742723F027E829DC968F6FA315CFE93E36F0D6B8AA74FD66D2476E91B48124CF
            A6D6C1CFE15BE0823229885A303D28A2800A28CD64EABE25D174342DA9EA96B6
            B819DB2480311ECBD4FE028035AB0BC4DE2AD2BC29A635F6A770231C88E35E5E
            53E8A3BFD7A0EF8AF35F147C79B2B74783C3768D732E0817570A5514FA85EA7F
            1C7E35E25ACEB9A97883506BED56EE4B9B86EEE7851E800E00F618140D23D074
            6F1A6A3E35F8C1A25DDD9F2EDE3B92B6F6CA49589707F3278C9EFEC0015F49D7
            C75E09D56D744F19E97A9DEB32DB5BCDBA42AA5881823803AF5AFA07FE175F82
            FF00E7F2EBFF00019A90347A257C7FF107FE4A16BFFF005FD27FE846BDF3FE17
            6782FF00E7F2EBFF00019ABE78F176A36DABF8BB56D46D199ADEE6E5E48CB290
            4A9390483D28608C6A28A29146B785FF00E46DD1BFEBFA0FFD0C57D9D5F15687
            77158F8834EBB9C910C17514AE40C90AAC092077E01AFA47FE176782BFE7F2EB
            FF00019A9A259E895F23FC4DFF009293AEFF00D7C7F415EE9FF0BB3C17FF003F
            975FF80CD5F3F78DB55B5D6FC67AA6A564CCD6D7136F8CB29524600E41E9D286
            08C0A28A2914145145001451450014514500157746FF0090EE9FFF005F31FF00
            E842A955AD3674B6D52D2794911C5323B1032400C09E3E82803EDAA2BCEFFE17
            5F82F1FF001F975FF80CD47FC2ECF05FFCFE5D7FE03355116678CFC62FF929DA
            A7D22FFD16B5C2D753F1175CB1F11F8DEFB54D39D9ED6611846752A4E1003C1E
            4720D72D5252D82814502819F6D69DFF0020CB4FFAE29FFA08AB55E6967F1A3C
            190D94113DDDCEE48D54FF00A3B750054FFF000BAFC15FF3F975FF0080CD5445
            8F39FDA03FE471D3FF00EBC07FE86D5E4B5DFF00C5AF15E97E2DF115A5E6932C
            924315A8898BA15218331C60F5E08AE02A594B60A0D145033EC4F037FC887A17
            FD78C5FF00A08AE82BC93C2FF177C25A5F8574AB0BABAB859EDAD638A4020638
            60A01008EBC8AD7FF85D9E0BFF009FCBAFFC066A64D8E2BF687FF8FDD03FEB9C
            FF00CD2BCAFC39E25D53C2BAA26A1A5DC18E41C3A1C94907F758771FA8EA306B
            B4F8BFE33D1BC6173A53E9134922DB248242F195C162B8C67AF435E69431AD8F
            AABC11F13747F184490175B3D531F35AC8DF78FAA13F787B75F6AEEABE1D5764
            7574665752082A70411D083D8D7A57857E34EBDA22A5B6A8A354B45000323112
            A81E8DCE7F104FB8A04D1F4C515C2685F16FC23AD855FED0FB0CE7AC5783CBFF
            00C7B95FD6BB5B7B982EE059ADE68E6898655E360CA7E84714C44D8A4DA3D297
            3450014628CD53BED52C34C8BCDBEBDB7B54FEF4D28407F334017292BCEF5CF8
            CFE13D243A5B5C49A94EA3012D94EDCFBB9C0C7B8CD79378A3E32F88F5F5782C
            9974BB46E36DBB13230F77E0FE407E34058F65F1A7C4FD17C211BC1E60BCD487
            DDB489B953FED9E8A3F5F6AF9C3C4FE2CD5BC5BA91BCD52E0B6091142B909103
            D9476FAF53DCD623333B16662CCC49249C924F524D2549495828A28A06145145
            001451450014514500773E03F899A9F83655B67DD77A531CBDB16E53D4A13D0F
            B743EC791F47F873C57A3F8AAC45D69376B30C0DF19E1E33E8CBD47D7A1EC4D7
            C6F56B4FD4AF749BC4BBD3EEA6B5B84FBB244C548F6E3A8F63C534C4D1F6D525
            780F867E3D5E5B0483C45622E90706EADF0AE07A953C13F422BD5345F88FE13D
            7557ECBAC5BA48703CAB83E5303F46C67F0CD326C7578A314D560EA194820F42
            0D3A801318ED4B451400628AA97BA8D969B079D7D7705B443F8E69020FCCD707
            AFFC68F0AE901E3B49A4D4EE07016DD7099F773818F719A00F47AF34F1DFC5ED
            2FC3492D8E96D1DFEAA32B85398A13EAC47523D07E24579178AFE2D788FC4C1E
            08E51A758B71E4DB310587A33753F4181ED5C1D26C6917B58D66FF005ED4A5D4
            353B97B8B990F2EE7A0EC00E800EC0715468A291414514500141A28A00F68FD9
            E7FE425AEFFD7187F9B57BE57CC9F087C65A3F83EF75497579648D6E238D6329
            196C904939C74EA2BD5FFE176782FF00E7F2EBFF00019AA897B9D5F8BBFE44BD
            77FEC1F71FFA2DABE34AFA3BC41F183C21A8F86F54B2B7BAB833DC5A4B1460DB
            B01B9908009EDC915F38D2634145145219DC7C1FFF0092A1A4FF00DB5FFD14D5
            F5657C87F0F35BB2F0EF8E34FD5751764B583CCDEC8A588CA301C0E4F2457BC7
            FC2ECF05FF00CFE5D7FE0335344B3D12BE33F16FFC8E5AE7FD8427FF00D18D5F
            447FC2ECF05FFCFE5D7FE03357CE1E20BB8750F11EA97B6E4986E2EE59632460
            956724123B704714304675145148A0A28A2800AE9FC1BE3AD5BC177FE7593F9B
            6AE419AD24276483D47A37A11F8E4715CC51401F5D7843C7BA278C6D81B09C47
            760665B49481227AE07F10F71F8E0F15D566BE20B7B89AD2749EDA678668CE56
            48D8AB29F504720D7A97863E396B3A62A5BEB76EBA9C0303CD0764C07B9E8DF8
            804F734C968FA368C5715A27C55F086B6A026A896B31FF00965783CA23F13F29
            FC09AEC629A39E259219124461957460411EC45311252607A52D1400518A2A0B
            8BA82D2069AE668E1894659E460AA3EA4F028027A4C5709AE7C5DF08E88ACA2F
            FEDF381FEAECC6FF00CDBEE8FCF3ED5E47E29F8D5AFEB88F6DA6AAE9568D904C
            4C4CAC3DDF8C7E001F7A02C7B0F8D7E25E8DE0E89E16905DEA78F92D633C83D8
            B9E8A3F53D857CDBE26F156ABE2DD4CDF6A93972322389784897D14761EFD4F7
            26B19DDE5919DD99DD892CCC72493D4934DA9B9495828A28A061451450014514
            5001535A446E2F60840C99245503DC903FAD435BBE0AB437DE37D12DC2EE0D7B
            1123D83027F406803A8F8D7A5B69FF0010E7B80B88EFA18E752070481B4FE395
            CFE35E755F43FC7AD04DEF86ECF5A89497B194A498FF009E6F8193F46007E35F
            3C50C4B60A28A281851451400514514005145140055FB5D7757B1016D354BD80
            0E823B86503F006A851401D245F103C5F08017C47A91C74DD70CDFCC9A924F88
            DE319061BC457E3FDD971FCB15CBD1408D7B9F15F88AF41173AEEA5283D43DD3
            91F966B25999D8B33166272493924D25140C28A28A0028A28A0028A28A0028A2
            8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
            8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
            8A002AC5ADFDE58BEFB3BB9EDDBD6290A9FCC1155E8A00E860F1E78B2D801178
            8B5200740D70CC07E049AB2DF127C64C31FF000915EE3D9C03F9815CAD1401B7
            71E31F135DE44FAFEA6E0F506E9F1F967158F2CF2CF2179A5791CF5676249FC4
            D328A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A002
            8A28A00BF65ADEABA6802C752BCB603A08676503F00456DDBFC4AF19DB2E23F1
            0DE11DBCD6121FCD81AE568A00EC9BE2B78DD860EBF301ED1460FE616B3AEBC7
            9E2CBD27CEF116A241EA12E1941FC14815CF514012CF733DDC864B99E499CF56
            91CB13F89A8A8A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
            00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800AB567A
            9DFE9EDBACAFAE6D89392619597F9115568A00E9EDBE22F8C6D0011788AF881D
            3CD97CCFFD0B356CFC57F1C118FEDF971ED1460FE7B6B8DA2803A5B9F885E2FB
            B1FBDF116A001EA2398C60FE0B8AC2BBBFBCBF7DF77773DC375CCD2163FA9355
            E8A0028A28A0028A28A0028A28A0028A28A0028A28A002BD23E086966FFE20C7
            74572963049312470091B00FAFCC4FE1ED5E6F5F45FC07D04D8F85AEB5795712
            6A12E23CFF00CF34C807F162DF90A109EC7A56AFA65BEB3A45E69B743305CC4D
            13E3B023191EE3AFE15F1CEB7A45CE85AD5DE9776BB66B694C672300807823D8
            8C11EC457DAB5E3DF1B3C0CDA9D88F1269F0EEBAB55DB74A839788746F72BCE7
            D8FB550933E7CA28A2A4A0A28A2800A28A2800A28A2800A28A2800A28A2800A2
            8A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A2
            8A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A2
            8A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A2
            8A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A2
            8A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A2
            8A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A2
            8A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280347
            41D1AE7C41AE59E9568A4CD7320507190A3A963EC0024FB0AFB1B4AD3A0D274A
            B5D3ED576C16D12C483D80C64FB9AF2EF82BE066D274F3E22D4222B797698B64
            61CC711E777B16E3F003D4D7AF5325B0A6B28752AC0107A83DE9D45311F397C5
            3F85D2E87712EB9A240CFA5C84B4D0A0C9B727A903BA9FD3A1E315E515F70B20
            910AB00CA460823208AF21F1A7C10B4D4DE4BEF0E491D95C372D6AE0F94C7FD9
            23EE9FC08FA5268699F3E515B5AD784B5FF0F4A5354D2EE6DC03812142C87E8C
            320FE758B48A0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28
            A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28
            A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28
            A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28
            A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28
            A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28
            A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28
            A2800A28A2800A28A2800A28A2800A28ADBD13C21AFF0088A509A6695713A938
            326D2B18FAB1C01F9D006257AD7C2CF85D2EB1710EBBAE40534D421A1B79060D
            C11D0907F8475F7FA75EB3C15F04ACB4A923BEF11491DF5CA9056D90130A9F53
            9E58FB1007B1AF5C550AA1540007000ED4D225B1400AA0018007414B4514C414
            5145001451450056BFFF008F297FDD35F2C7C43FF90DCDFEF1FE745148A47174
            5145218514514005145140051451400514514005145140051451400514514005
            1451400514514005145140051451400514514005145140051451400514514005
            1451400514514005145140051451400514514005145140051451400514514005
            1451400514514005145140051451400514514005145140051451400514514005
            1451400514514005145140051451400514514005145140051451400514514005
            1451400514514005145140051451400514514005145140051451400514514005
            1451400514514005145140051451400514514005145140051451400514514005
            14514005068A2803B7F875FF0021A83FDE1FCEBEA3B2FF008F38BFDD14514D08
            B23A52D14532428A28A00FFFD9}
          HightQuality = False
          Transparent = False
          TransparentColor = clWhite
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 10.000000000000000000
          Top = 52.338590000000010000
          Width = 355.275820000000000000
          Height = 18.897650000000000000
          DataField = 'CLI_RSOCIAL_NOME'
          DataSet = frxdbdtstETQ_PEDIDO_VENDA
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -17
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Fill.BackColor = clBtnHighlight
          Memo.UTF8W = (
            '[frxDBDataset1."CLI_RSOCIAL_NOME"]')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 10.000000000000000000
          Top = 75.354360000000000000
          Width = 355.275820000000000000
          Height = 18.897650000000000000
          DataField = 'ENDERECO'
          DataSet = frxdbdtstETQ_PEDIDO_VENDA
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Fill.BackColor = clBtnHighlight
          Memo.UTF8W = (
            '[frxDBDataset1."ENDERECO"]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 10.779530000000000000
          Top = 97.031540000000010000
          Width = 355.275820000000000000
          Height = 18.897650000000000000
          DataField = 'CIDADE'
          DataSet = frxdbdtstETQ_PEDIDO_VENDA
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Fill.BackColor = clBtnHighlight
          Memo.UTF8W = (
            '[frxDBDataset1."CIDADE"]')
          ParentFont = False
        end
        object QtdVolume: TfrxMemoView
          AllowVectorExport = True
          Left = 88.708720000000000000
          Top = 19.118120000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[QtdVolume]')
          ParentFont = False
        end
      end
    end
  end
  object frxdbdtstETQ_PEDIDO_VENDA: TfrxDBDataset
    UserName = 'frxDBDataset1'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PEV_EMPRESA=PEV_EMPRESA'
      'PEV_ID=PEV_ID'
      'PEV_DT_EMISSAO=PEV_DT_EMISSAO'
      'PEV_CLIENTE=PEV_CLIENTE'
      'PEV_VENDEDOR=PEV_VENDEDOR'
      'VDR_RSOCIAL_NOME=VDR_RSOCIAL_NOME'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'PEV_CARGA=PEV_CARGA'
      'CLI_FANTASIA_APELIDO=CLI_FANTASIA_APELIDO'
      'CLI_CNPJ_CPF=CLI_CNPJ_CPF'
      'CLI_ENDERECO=CLI_ENDERECO'
      'CLI_COMPLEMENTO=CLI_COMPLEMENTO'
      'CLI_NUMERO=CLI_NUMERO'
      'CLI_BAIRRO=CLI_BAIRRO'
      'CID_NOME=CID_NOME'
      'EST_SIGLA=EST_SIGLA'
      'CLI_TELEFONE=CLI_TELEFONE'
      'CLI_CIDADE=CLI_CIDADE'
      'PEV_VALOR_TOTAL=PEV_VALOR_TOTAL'
      'CARG_AJUDANTE=CARG_AJUDANTE'
      'TRANSP_RSOCIAL_NOME=TRANSP_RSOCIAL_NOME'
      'NOP_DESCRICAO=NOP_DESCRICAO'
      'CARG_TRANSPORTADOR=CARG_TRANSPORTADOR'
      'ENDERECO=ENDERECO'
      'CIDADE=CIDADE'
      'PEV_VOLUME=PEV_VOLUME')
    DataSet = fdqryETQ_PEDIDO_VENDA
    BCDToCurrency = False
    DataSetOptions = []
    Left = 1038
    Top = 492
  end
  object fdmPedidoCapa: TFDMemTable
    Active = True
    FieldDefs = <
      item
        Name = 'PC_NUMERO'
        DataType = ftInteger
      end
      item
        Name = 'PC_DT_VENDA'
        DataType = ftDate
      end
      item
        Name = 'PC_DT_FATURADO'
        DataType = ftDate
      end
      item
        Name = 'PC_DT_PEDIDO'
        DataType = ftDate
      end
      item
        Name = 'PC_USUARIO'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'PC_CLIENTE'
        DataType = ftInteger
      end
      item
        Name = 'PC_NOME_CLIENTE'
        DataType = ftString
        Size = 255
      end
      item
        Name = 'PC_CNPJ_CPF'
        DataType = ftString
        Size = 30
      end
      item
        Name = 'PC_IE_CI'
        DataType = ftString
        Size = 25
      end
      item
        Name = 'PC_ENDERECO'
        DataType = ftString
        Size = 255
      end
      item
        Name = 'PC_BAIRRO'
        DataType = ftString
        Size = 30
      end
      item
        Name = 'PC_CIDADE'
        DataType = ftString
        Size = 40
      end
      item
        Name = 'PC_ESTADO'
        DataType = ftString
        Size = 2
      end
      item
        Name = 'PC_CEP'
        DataType = ftString
        Size = 10
      end
      item
        Name = 'PC_TELEFONE'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'PC_VENDEDOR'
        DataType = ftInteger
      end
      item
        Name = 'PC_NOME_VENDEDOR'
        DataType = ftString
        Size = 30
      end
      item
        Name = 'PC_NUMERO_PED_VEND'
        DataType = ftInteger
      end
      item
        Name = 'PC_CARGA'
        DataType = ftInteger
      end
      item
        Name = 'PC_TRANSPORTADOR'
        DataType = ftInteger
      end
      item
        Name = 'PC_NOME_TRANSPORTADOR'
        DataType = ftString
        Size = 100
      end
      item
        Name = 'PC_TIPO_FRETE'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'PC_FORMA_PGTO'
        DataType = ftInteger
      end
      item
        Name = 'PC_DESC_FORMA_PGTO'
        DataType = ftString
        Size = 100
      end
      item
        Name = 'PC_COND_PGTO'
        DataType = ftInteger
      end
      item
        Name = 'PC_DESC_COND_PGTO'
        DataType = ftString
        Size = 100
      end
      item
        Name = 'PC_AJUSTE'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'PC_PESO'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'PC_QTDE_ITENS'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'PC_VOLUME'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'PC_VLR_FRETE'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'PC_VLR_ACRESCIMO'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'PC_VLR_DESCONTO'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'PC_VLR_PRODUTOS'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'PC_VLR_TOTAL'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'PC_FILTRO'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'PC_OBSERVACAO'
        DataType = ftMemo
      end
      item
        Name = 'PC_FANTASIA'
        DataType = ftString
        Size = 100
      end
      item
        Name = 'PC_CARGA_ORDEM'
        DataType = ftInteger
      end
      item
        Name = 'PC_VALOR_IPI'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'PC_VALOR_ST'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'PC_TOTAL_GERAL'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'PC_PARCELAS'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'PC_ENTREGA_CNPJ'
        DataType = ftString
        Size = 30
      end
      item
        Name = 'PC_ENTREGA_CEP'
        DataType = ftString
        Size = 10
      end
      item
        Name = 'PC_ENTREGA_ESTADO'
        DataType = ftString
        Size = 2
      end
      item
        Name = 'PC_ENTREGA_CIDADE'
        DataType = ftString
        Size = 40
      end
      item
        Name = 'PC_ENTREGA_BAIRRO'
        DataType = ftString
        Size = 30
      end
      item
        Name = 'PC_ENTREGA_ENDERECO'
        DataType = ftString
        Size = 255
      end
      item
        Name = 'PC_ENTREGA_CODIGO'
        DataType = ftInteger
      end
      item
        Name = 'PC_PESO_LIQUIDO'
        DataType = ftFloat
      end
      item
        Name = 'PC_NUMERO_NOTA'
        DataType = ftInteger
      end>
    IndexDefs = <>
    IndexFieldNames = 'PC_FILTRO'
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Left = 1219
    Top = 259
    object fdqryPedidoCapaPC_NUMERO: TIntegerField
      FieldName = 'PC_NUMERO'
    end
    object fdqryPedidoCapaPC_DT_VENDA: TDateField
      FieldName = 'PC_DT_VENDA'
    end
    object fdqryPedidoCapaPC_DT_FATURADO: TDateField
      FieldName = 'PC_DT_FATURADO'
    end
    object fdqryPedidoCapaPC_DT_PEDIDO: TDateField
      FieldName = 'PC_DT_PEDIDO'
    end
    object fdqryPedidoCapaPC_USUARIO: TStringField
      FieldName = 'PC_USUARIO'
    end
    object fdqryPedidoCapaPC_CLIENTE: TIntegerField
      FieldName = 'PC_CLIENTE'
    end
    object fdqryPedidoCapaPC_NOME_CLIENTE: TStringField
      FieldName = 'PC_NOME_CLIENTE'
      Size = 255
    end
    object fdqryPedidoCapaPC_CNPJ_CPF: TStringField
      FieldName = 'PC_CNPJ_CPF'
      Size = 30
    end
    object fdqryPedidoCapaPC_IE_CI: TStringField
      FieldName = 'PC_IE_CI'
      Size = 25
    end
    object fdqryPedidoCapaPC_ENDERECO: TStringField
      FieldName = 'PC_ENDERECO'
      Size = 255
    end
    object fdqryPedidoCapaPC_BAIRRO: TStringField
      FieldName = 'PC_BAIRRO'
      Size = 30
    end
    object fdqryPedidoCapaPC_CIDADE: TStringField
      FieldName = 'PC_CIDADE'
      Size = 40
    end
    object fdqryPedidoCapaPC_ESTADO: TStringField
      FieldName = 'PC_ESTADO'
      Size = 2
    end
    object fdqryPedidoCapaPC_CEP: TStringField
      FieldName = 'PC_CEP'
      Size = 10
    end
    object fdqryPedidoCapaPC_TELEFONE: TStringField
      FieldName = 'PC_TELEFONE'
    end
    object fdqryPedidoCapaPC_VENDEDOR: TIntegerField
      FieldName = 'PC_VENDEDOR'
    end
    object fdqryPedidoCapaPC_NOME_VENDEDOR: TStringField
      FieldName = 'PC_NOME_VENDEDOR'
      Size = 30
    end
    object fdqryPedidoCapaPC_NUMERO_PED_VEND: TIntegerField
      FieldName = 'PC_NUMERO_PED_VEND'
    end
    object fdqryPedidoCapaPC_CARGA: TIntegerField
      FieldName = 'PC_CARGA'
    end
    object fdqryPedidoCapaPC_TRANSPORTADOR: TIntegerField
      FieldName = 'PC_TRANSPORTADOR'
    end
    object fdqryPedidoCapaPC_NOME_TRANSPORTADOR: TStringField
      FieldName = 'PC_NOME_TRANSPORTADOR'
      Size = 100
    end
    object fdqryPedidoCapaPC_TIPO_FRETE: TStringField
      FieldName = 'PC_TIPO_FRETE'
    end
    object fdqryPedidoCapaPC_FORMA_PGTO: TIntegerField
      FieldName = 'PC_FORMA_PGTO'
    end
    object fdqryPedidoCapaPC_DESC_FORMA_PGTO: TStringField
      FieldName = 'PC_DESC_FORMA_PGTO'
      Size = 100
    end
    object fdqryPedidoCapaPC_COND_PGTO: TIntegerField
      FieldName = 'PC_COND_PGTO'
    end
    object fdqryPedidoCapaPC_DESC_COND_PGTO: TStringField
      FieldName = 'PC_DESC_COND_PGTO'
      Size = 100
    end
    object fdqryPedidoCapaPC_AJUSTE: TCurrencyField
      FieldName = 'PC_AJUSTE'
    end
    object fdqryPedidoCapaPC_PESO: TCurrencyField
      FieldName = 'PC_PESO'
    end
    object fdqryPedidoCapaPC_QTDE_ITENS: TCurrencyField
      FieldName = 'PC_QTDE_ITENS'
    end
    object fdqryPedidoCapaPC_VOLUME: TCurrencyField
      FieldName = 'PC_VOLUME'
    end
    object fdqryPedidoCapaPC_VLR_FRETE: TCurrencyField
      FieldName = 'PC_VLR_FRETE'
      DisplayFormat = ',0.00'
    end
    object fdqryPedidoCapaPC_VLR_ACRESCIMO: TCurrencyField
      FieldName = 'PC_VLR_ACRESCIMO'
      DisplayFormat = ',0.00'
    end
    object fdqryPedidoCapaPC_VLR_DESCONTO: TCurrencyField
      FieldName = 'PC_VLR_DESCONTO'
      DisplayFormat = ',0.00'
    end
    object fdqryPedidoCapaPC_VLR_PRODUTOS: TCurrencyField
      FieldName = 'PC_VLR_PRODUTOS'
      DisplayFormat = ',0.00'
    end
    object fdqryPedidoCapaPC_VLR_TOTAL: TCurrencyField
      FieldName = 'PC_VLR_TOTAL'
      DisplayFormat = ',0.00'
    end
    object fdqryPedidoCapaPC_FILTRO: TStringField
      FieldName = 'PC_FILTRO'
      Size = 50
    end
    object fdqryPedidoCapaPC_OBSERVACAO: TMemoField
      FieldName = 'PC_OBSERVACAO'
      BlobType = ftMemo
    end
    object fdqryPedidoCapaPC_FANTASIA: TStringField
      DisplayLabel = 'Fantasia'
      FieldName = 'PC_FANTASIA'
      Size = 100
    end
    object fdmPedidoCapaPC_CARGA_ORDEM: TIntegerField
      FieldName = 'PC_CARGA_ORDEM'
    end
    object fdmPedidoCapaPC_VALOR_IPI: TCurrencyField
      FieldName = 'PC_VALOR_IPI'
    end
    object fdmPedidoCapaPC_VALOR_ST: TCurrencyField
      DisplayLabel = 'Valor ST'
      FieldName = 'PC_VALOR_ST'
    end
    object fdmPedidoCapaPC_TOTAL_GERAL: TCurrencyField
      DisplayLabel = 'Valor Total'
      FieldName = 'PC_TOTAL_GERAL'
    end
    object fdmPedidoCapaPC_PARCELAS: TStringField
      FieldName = 'PC_PARCELAS'
    end
    object fdmPedidoCapaPC_ENTREGA_CNPJ: TStringField
      FieldName = 'PC_ENTREGA_CNPJ'
      Size = 30
    end
    object fdmPedidoCapaPC_ENTREGA_CEP: TStringField
      FieldName = 'PC_ENTREGA_CEP'
      Size = 10
    end
    object fdmPedidoCapaPC_ENTREGA_ESTADO: TStringField
      FieldName = 'PC_ENTREGA_ESTADO'
      Size = 2
    end
    object fdmPedidoCapaPC_ENTREGA_CIDADE: TStringField
      FieldName = 'PC_ENTREGA_CIDADE'
      Size = 40
    end
    object fdmPedidoCapaPC_ENTREGA_BAIRRO: TStringField
      FieldName = 'PC_ENTREGA_BAIRRO'
      Size = 30
    end
    object fdmPedidoCapaPC_ENTREGA_ENDERECO: TStringField
      FieldName = 'PC_ENTREGA_ENDERECO'
      Size = 255
    end
    object fdmPedidoCapaPC_ENTREGA_CODIGO: TIntegerField
      FieldName = 'PC_ENTREGA_CODIGO'
    end
    object fdqryPedidoCapaPC_PESO_LIQUIDO: TFloatField
      FieldName = 'PC_PESO_LIQUIDO'
    end
    object fdqryPedidoCapaPC_NUMERO_NOTA: TIntegerField
      FieldName = 'PC_NUMERO_NOTA'
    end
  end
  object fdmPedidoFinanceiro: TFDMemTable
    FieldDefs = <>
    IndexDefs = <>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Left = 1219
    Top = 353
    object fdqryPedidoFinanceiroPF_DOCUMENTO: TStringField
      FieldName = 'PF_DOCUMENTO'
    end
    object fdqryPedidoFinanceiroPF_VLR_DOCUMENTO: TCurrencyField
      FieldName = 'PF_VLR_DOCUMENTO'
      DisplayFormat = ',0.00'
    end
    object fdqryPedidoFinanceiroPF_DT_VENCIMENTO: TDateField
      FieldName = 'PF_DT_VENCIMENTO'
    end
    object fdqryPedidoFinanceiroPF_FILTRO: TStringField
      FieldName = 'PF_FILTRO'
      Size = 50
    end
  end
  object frxdbdtstPedidoCapa: TfrxDBDataset
    UserName = 'frxDBDatasetPedidoCapa'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PC_NUMERO=PC_NUMERO'
      'PC_DT_VENDA=PC_DT_VENDA'
      'PC_DT_FATURADO=PC_DT_FATURADO'
      'PC_DT_PEDIDO=PC_DT_PEDIDO'
      'PC_USUARIO=PC_USUARIO'
      'PC_CLIENTE=PC_CLIENTE'
      'PC_NOME_CLIENTE=PC_NOME_CLIENTE'
      'PC_CNPJ_CPF=PC_CNPJ_CPF'
      'PC_IE_CI=PC_IE_CI'
      'PC_ENDERECO=PC_ENDERECO'
      'PC_BAIRRO=PC_BAIRRO'
      'PC_CIDADE=PC_CIDADE'
      'PC_ESTADO=PC_ESTADO'
      'PC_CEP=PC_CEP'
      'PC_TELEFONE=PC_TELEFONE'
      'PC_VENDEDOR=PC_VENDEDOR'
      'PC_NOME_VENDEDOR=PC_NOME_VENDEDOR'
      'PC_NUMERO_PED_VEND=PC_NUMERO_PED_VEND'
      'PC_CARGA=PC_CARGA'
      'PC_TRANSPORTADOR=PC_TRANSPORTADOR'
      'PC_NOME_TRANSPORTADOR=PC_NOME_TRANSPORTADOR'
      'PC_TIPO_FRETE=PC_TIPO_FRETE'
      'PC_FORMA_PGTO=PC_FORMA_PGTO'
      'PC_DESC_FORMA_PGTO=PC_DESC_FORMA_PGTO'
      'PC_COND_PGTO=PC_COND_PGTO'
      'PC_DESC_COND_PGTO=PC_DESC_COND_PGTO'
      'PC_AJUSTE=PC_AJUSTE'
      'PC_PESO=PC_PESO'
      'PC_QTDE_ITENS=PC_QTDE_ITENS'
      'PC_VOLUME=PC_VOLUME'
      'PC_VLR_FRETE=PC_VLR_FRETE'
      'PC_VLR_ACRESCIMO=PC_VLR_ACRESCIMO'
      'PC_VLR_DESCONTO=PC_VLR_DESCONTO'
      'PC_VLR_PRODUTOS=PC_VLR_PRODUTOS'
      'PC_VLR_TOTAL=PC_VLR_TOTAL'
      'PC_FILTRO=PC_FILTRO'
      'PC_OBSERVACAO=PC_OBSERVACAO'
      'PC_FANTASIA=PC_FANTASIA'
      'PC_CARGA_ORDEM=PC_CARGA_ORDEM'
      'PC_VALOR_IPI=PC_VALOR_IPI'
      'PC_VALOR_ST=PC_VALOR_ST'
      'PC_TOTAL_GERAL=PC_TOTAL_GERAL'
      'PC_PARCELAS=PC_PARCELAS'
      'PC_ENTREGA_CNPJ=PC_ENTREGA_CNPJ'
      'PC_ENTREGA_CEP=PC_ENTREGA_CEP'
      'PC_ENTREGA_ESTADO=PC_ENTREGA_ESTADO'
      'PC_ENTREGA_CIDADE=PC_ENTREGA_CIDADE'
      'PC_ENTREGA_BAIRRO=PC_ENTREGA_BAIRRO'
      'PC_ENTREGA_ENDERECO=PC_ENTREGA_ENDERECO'
      'PC_ENTREGA_CODIGO=PC_ENTREGA_CODIGO'
      'PC_PESO_LIQUIDO=PC_PESO_LIQUIDO'
      'PC_NUMERO_NOTA=PC_NUMERO_NOTA')
    DataSet = fdmPedidoCapa
    BCDToCurrency = False
    DataSetOptions = []
    Left = 1219
    Top = 401
  end
  object frxdbdtstPedidoItens: TfrxDBDataset
    UserName = 'frxDBDatasetPedidoItens'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PI_SEQUENCIA=PI_SEQUENCIA'
      'PI_PRODUTO=PI_PRODUTO'
      'PI_DESCRICAO=PI_DESCRICAO'
      'PI_UNIDADE=PI_UNIDADE'
      'PI_QTDE=PI_QTDE'
      'PI_UNITARIO=PI_UNITARIO'
      'PI_VLR_ITEM=PI_VLR_ITEM'
      'PI_FILTRO=PI_FILTRO'
      'PI_SUB_TOTAL=PI_SUB_TOTAL'
      'PI_VLR_DESCONTO=PI_VLR_DESCONTO'
      'PI_VLR_ACRESCIMO=PI_VLR_ACRESCIMO'
      'PI_DESC_UNIDADE=PI_DESC_UNIDADE'
      'PI_GRUPO=PI_GRUPO'
      'PI_MARCA=PI_MARCA'
      'PI_CARGA_ORDEM=PI_CARGA_ORDEM'
      'PI_TOTAL_GERAL=PI_TOTAL_GERAL'
      'PI_TOTAL_NF=PI_TOTAL_NF'
      'PI_VALOR_IPI=PI_VALOR_IPI'
      'PI_ALIQ_IPI=PI_ALIQ_IPI'
      'PI_VALOR_ST=PI_VALOR_ST'
      'PI_ALIQ_ICMS=PI_ALIQ_ICMS'
      'PI_VALOR_ICMS=PI_VALOR_ICMS'
      'PI_CODIGO=PI_CODIGO'
      'PI_GRADE=PI_GRADE'
      'PI_VOLUME=PI_VOLUME'
      'PI_OBSERVACAO=PI_OBSERVACAO'
      'PI_DOLAR_NET_UN=PI_DOLAR_NET_UN'
      'PI_ALIQ_COFINS=PI_ALIQ_COFINS'
      'PI_ALIQ_PIS=PI_ALIQ_PIS'
      'PI_DOLAR_NET_ATUAL=PI_DOLAR_NET_ATUAL')
    DataSet = fdmPedidoItens
    BCDToCurrency = False
    DataSetOptions = []
    Left = 1219
    Top = 445
  end
  object frxdbdtstPedidoFinanceiro: TfrxDBDataset
    UserName = 'frxDBDatasetPedidoFinanceiro'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PF_DOCUMENTO=PF_DOCUMENTO'
      'PF_VLR_DOCUMENTO=PF_VLR_DOCUMENTO'
      'PF_DT_VENCIMENTO=PF_DT_VENCIMENTO'
      'PF_FILTRO=PF_FILTRO')
    DataSet = fdmPedidoFinanceiro
    BCDToCurrency = False
    DataSetOptions = []
    Left = 1219
    Top = 494
  end
  object frxPedido: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43641.663945023140000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      ''
      'procedure CabecalhoOnAfterCalcHeight(Sender: TfrxComponent);'
      'begin'
      
        '  if <frxDBDatasetPedidoCapa."PC_OBSERVACAO"> = '#39#39' then         ' +
        '               '
      '    ReportObservacao.Visible := False'
      '  else'
      '    ReportObservacao.Visible := True;'
      ''
      '  //Observa'#231#227'o'
      '  ColumnHeaderEndEntrega.Visible := False;      '
      
        '  if <frxDBDatasetPedidoCapa."PC_ENTREGA_CODIGO"> > 0 then      ' +
        '                  '
      '    ColumnHeaderEndEntrega.Visible := True;            '
      'end;'
      ''
      'procedure ItensOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) <> 0.5 then'
      '   mmoLinha.Color := clBtnFace'
      '  else'
      '   mmoLinha.Color := clWhite;  '
      '  '
      '  if <frxDBDatasetPedidoItens."PI_OBSERVACAO"> = '#39#39' then'
      '  begin             '
      '    mmoObs.Visible := False;'
      
        '    Itens.Height := 17;                                         ' +
        '             '
      '  end'
      '  else'
      '  begin             '
      '    mmoObs.Visible := True;'
      '    Itens.Height := 30;    '
      '  end;         '
      'end;  '
      ''
      'procedure CabecalhoOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '            '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 1219
    Top = 589
    Datasets = <
      item
        DataSet = frxdbdtstPedidoCapa
        DataSetName = 'frxDBDatasetPedidoCapa'
      end
      item
        DataSet = frxdbdtstPedidoFinanceiro
        DataSetName = 'frxDBDatasetPedidoFinanceiro'
      end
      item
        DataSet = frxdbdtstPedidoItens
        DataSetName = 'frxDBDatasetPedidoItens'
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
        Name = 'vDataPedido'
        Value = Null
      end
      item
        Name = 'vEndereco'
        Value = Null
      end
      item
        Name = 'vBairro'
        Value = Null
      end
      item
        Name = 'vCidade'
        Value = Null
      end
      item
        Name = 'vCEP'
        Value = Null
      end
      item
        Name = 'vTelefone'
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
    object ImpressaoPedidoIndustrial: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      DataSet = frxdbdtstPedidoCapa
      DataSetName = 'frxDBDatasetPedidoCapa'
      Frame.Typ = []
      MirrorMode = []
      object Itens: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 32.125984250000000000
        Top = 438.425480000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'ItensOnBeforePrint'
        DataSet = frxdbdtstPedidoItens
        DataSetName = 'frxDBDatasetPedidoItens'
        Filter = 
          '<frxDBDatasetPedidoItens."PI_FILTRO"> = <frxDBDatasetPedidoCapa.' +
          '"PC_FILTRO">'
        PrintIfDetailEmpty = True
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 32.125984250000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          AllowVectorExport = True
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          OnBeforePrint = 'Memo48OnBeforePrint'
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoItens."PI_CODIGO"]')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          AllowVectorExport = True
          Left = 82.047619050000000000
          Width = 324.379716190000000000
          Height = 15.118110240000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoItens."PI_DESCRICAO"]')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          AllowVectorExport = True
          Left = 408.370078740000000000
          Width = 22.677180000000000000
          Height = 15.118110240000000000
          StretchMode = smMaxHeight
          DataField = 'PI_UNIDADE'
          DataSet = frxdbdtstPedidoItens
          DataSetName = 'frxDBDatasetPedidoItens'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPedidoItens."PI_UNIDADE"]')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          AllowVectorExport = True
          Left = 434.448818900000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          StretchMode = smMaxHeight
          DataSet = frxdbdtstPedidoItens
          DataSetName = 'frxDBDatasetPedidoItens'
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
            '[frxDBDatasetPedidoItens."PI_QTDE"]')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          AllowVectorExport = True
          Left = 515.761904760000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          StretchMode = smMaxHeight
          DataField = 'PI_UNITARIO'
          DataSet = frxdbdtstPedidoItens
          DataSetName = 'frxDBDatasetPedidoItens'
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
            '[frxDBDatasetPedidoItens."PI_UNITARIO"]')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          AllowVectorExport = True
          Left = 671.976810000000000000
          Width = 81.259840080000000000
          Height = 15.118110240000000000
          StretchMode = smMaxHeight
          DataField = 'PI_TOTAL_GERAL'
          DataSet = frxdbdtstPedidoItens
          DataSetName = 'frxDBDatasetPedidoItens'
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
            '[frxDBDatasetPedidoItens."PI_TOTAL_GERAL"]')
          ParentFont = False
        end
        object Memo90: TfrxMemoView
          AllowVectorExport = True
          Left = 593.929500000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          StretchMode = smMaxHeight
          DataField = 'PI_VALOR_IPI'
          DataSet = frxdbdtstPedidoItens
          DataSetName = 'frxDBDatasetPedidoItens'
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
            '[frxDBDatasetPedidoItens."PI_VALOR_IPI"]')
          ParentFont = False
        end
        object mmoObs: TfrxMemoView
          AllowVectorExport = True
          Left = 82.370130000000000000
          Top = 15.118119999999980000
          Width = 668.316946190000000000
          Height = 15.118110240000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'OBS: [frxDBDatasetPedidoItens."PI_OBSERVACAO"]')
          ParentFont = False
          WordWrap = False
        end
      end
      object Totais: TfrxFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 33.303339520000000000
        Top = 495.118430000000000000
        Width = 755.906000000000000000
        object Memo67: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 33.303339520000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          HAlign = haRight
          ParentFont = False
        end
        object Memo68: TfrxMemoView
          AllowVectorExport = True
          Width = 35.905511810000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'PESO:')
          ParentFont = False
        end
        object Memo69: TfrxMemoView
          AllowVectorExport = True
          Left = 35.952380950000000000
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_PESO"]')
          ParentFont = False
        end
        object Memo70: TfrxMemoView
          AllowVectorExport = True
          Left = 134.333333330000000000
          Width = 37.795275590000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'ITENS:')
          ParentFont = False
        end
        object Memo71: TfrxMemoView
          AllowVectorExport = True
          Left = 172.904761900000000000
          Width = 75.590551180000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_QTDE_ITENS"]')
          ParentFont = False
        end
        object Memo72: TfrxMemoView
          AllowVectorExport = True
          Left = 280.619047620000000000
          Width = 52.913385830000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'VOLUME:')
          ParentFont = False
        end
        object Memo73: TfrxMemoView
          AllowVectorExport = True
          Left = 333.476190470000000000
          Width = 60.472440940000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_VOLUME"]')
          ParentFont = False
        end
        object Memo74: TfrxMemoView
          AllowVectorExport = True
          Left = 451.029993810000000000
          Width = 19.653528660000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'IPI:')
          ParentFont = False
        end
        object Memo75: TfrxMemoView
          AllowVectorExport = True
          Left = 474.761904760000000000
          Width = 71.055118110000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_VALOR_IPI"]')
          ParentFont = False
        end
        object Memo76: TfrxMemoView
          AllowVectorExport = True
          Left = 583.047619050000000000
          Width = 85.795275590000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'MERCADORIAS:')
          ParentFont = False
        end
        object Memo77: TfrxMemoView
          AllowVectorExport = True
          Left = 668.220904490000000000
          Width = 85.795275590000000000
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
            '[frxDBDatasetPedidoCapa."PC_VLR_TOTAL"]')
          ParentFont = False
        end
        object Memo78: TfrxMemoView
          AllowVectorExport = True
          Top = 17.452380479999990000
          Width = 84.661407560000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'TOTAL BRUTO:')
          ParentFont = False
        end
        object Memo79: TfrxMemoView
          AllowVectorExport = True
          Left = 84.809523810000000000
          Top = 17.452380479999990000
          Width = 86.929190000000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_VLR_TOTAL"]')
          ParentFont = False
        end
        object Memo80: TfrxMemoView
          AllowVectorExport = True
          Left = 215.142857140000000000
          Top = 17.547618569999940000
          Width = 73.322817560000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'ACRESCIMO:')
          ParentFont = False
        end
        object Memo81: TfrxMemoView
          AllowVectorExport = True
          Left = 287.952380950000000000
          Top = 17.547618569999940000
          Width = 86.929190000000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '0,00')
          ParentFont = False
        end
        object Memo82: TfrxMemoView
          AllowVectorExport = True
          Left = 425.285714290000000000
          Top = 17.547618569999940000
          Width = 69.543287560000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'DESCONTO:')
          ParentFont = False
        end
        object Memo83: TfrxMemoView
          AllowVectorExport = True
          Left = 494.095238100000000000
          Top = 17.547618569999940000
          Width = 86.929190000000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '0,00')
          ParentFont = False
        end
        object Memo84: TfrxMemoView
          AllowVectorExport = True
          Left = 625.181487080000000000
          Top = 17.547618569999940000
          Width = 43.086577560000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'TOTAL:')
          ParentFont = False
        end
        object Memo85: TfrxMemoView
          AllowVectorExport = True
          Left = 668.220904490000000000
          Top = 17.547618569999940000
          Width = 85.795275590000000000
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
            '[frxDBDatasetPedidoCapa."PC_VLR_TOTAL"]')
          ParentFont = False
        end
      end
      object Financeiro: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 15.874015750000000000
        Top = 593.386210000000000000
        Width = 755.906000000000000000
        DataSet = frxdbdtstPedidoFinanceiro
        DataSetName = 'frxDBDatasetPedidoFinanceiro'
        Filter = 
          '<frxDBDatasetPedidoFinanceiro."PF_FILTRO"> = <frxDBDatasetPedido' +
          'Capa."PC_FILTRO">'
        RowCount = 0
        object Memo58: TfrxMemoView
          AllowVectorExport = True
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoFinanceiro."PF_DOCUMENTO"]')
          ParentFont = False
        end
        object Memo59: TfrxMemoView
          AllowVectorExport = True
          Left = 82.428571430000000000
          Width = 79.370130000000000000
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
            '[frxDBDatasetPedidoFinanceiro."PF_VLR_DOCUMENTO"]')
          ParentFont = False
        end
        object Memo60: TfrxMemoView
          AllowVectorExport = True
          Left = 165.274840640000000000
          Width = 86.929190000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstPedidoFinanceiro
          DataSetName = 'frxDBDatasetPedidoFinanceiro'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPedidoFinanceiro."PF_DT_VENCIMENTO"]')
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
        Height = 17.007874020000000000
        Top = 551.811380000000000000
        Width = 755.906000000000000000
        object Memo54: TfrxMemoView
          AllowVectorExport = True
          Left = -0.142857140000000000
          Top = 1.807049519999964000
          Width = 755.906000000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo55: TfrxMemoView
          AllowVectorExport = True
          Left = -0.142857140000000000
          Top = 1.807049519999964000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'DOCUMENTO')
          ParentFont = False
        end
        object Memo56: TfrxMemoView
          AllowVectorExport = True
          Left = 82.285714290000000000
          Top = 1.807049519999964000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'VALOR')
          ParentFont = False
        end
        object Memo57: TfrxMemoView
          AllowVectorExport = True
          Left = 165.131983500000000000
          Top = 1.807049519999964000
          Width = 86.929190000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstPedidoFinanceiro
          DataSetName = 'frxDBDatasetPedidoFinanceiro'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'VENCIMENTO')
          ParentFont = False
        end
      end
      object ReportObservacao: TfrxReportSummary
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 156.104986870000000000
        Top = 774.803650000000000000
        Width = 755.906000000000000000
        Stretched = True
        object Memo66: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 156.104986870000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          Memo.UTF8W = (
            '.'
            '[frxDBDatasetPedidoCapa."PC_OBSERVACAO"]')
          ParentFont = False
          WordBreak = True
        end
        object Memo88: TfrxMemoView
          AllowVectorExport = True
          Top = 1.889763779999953000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'OBSERVA'#199#195'O:')
          ParentFont = False
        end
      end
      object ColumnFooter: TfrxColumnFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 83.869511430000000000
        Top = 668.976810000000000000
        Width = 755.906000000000000000
        object Memo61: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 83.869511430000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          HAlign = haRight
          ParentFont = False
        end
        object Memo62: TfrxMemoView
          AllowVectorExport = True
          Top = 17.571734760000030000
          Width = 452.583488100000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              'ASS. DO CLIENTE: _______________________________________________' +
              '____________')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo63: TfrxMemoView
          AllowVectorExport = True
          Top = 50.286020470000040000
          Width = 377.952755910000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'SEPAROU: _____________________________________________________')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo64: TfrxMemoView
          AllowVectorExport = True
          Left = 378.095238100000000000
          Top = 50.286020470000040000
          Width = 377.952755910000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'LIBEROU: ______________________________________________________')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo65: TfrxMemoView
          AllowVectorExport = True
          Left = 567.285714280000000000
          Top = 17.571734760000030000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'DATA DO PEDIDO:')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object Cabecalho: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 120.834645670000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        OnAfterCalcHeight = 'CabecalhoOnAfterCalcHeight'
        OnBeforePrint = 'CabecalhoOnBeforePrint'
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Top = 0.102350000000001300
          Width = 755.905511810000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 21.102350000000000000
          Width = 78.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'PEDIDO:')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 79.095238100000000000
          Top = 21.204700000000000000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_NUMERO"]')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          AllowVectorExport = True
          Left = 534.523809520000000000
          Top = 21.204700000000000000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'USUARIO:')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          AllowVectorExport = True
          Left = 603.047619050000000000
          Top = 21.204700000000000000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_USUARIO"]')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          AllowVectorExport = True
          Left = 180.857142860000000000
          Top = 21.102350000000000000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'VENDA:')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          AllowVectorExport = True
          Left = 226.380952390000000000
          Top = 21.102350000000000000
          Width = 86.929190000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_DT_VENDA"]')
          ParentFont = False
        end
        object mmTituloFat: TfrxMemoView
          AllowVectorExport = True
          Left = 335.904761900000000000
          Top = 21.102350000000000000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'FATURAMENTO:')
          ParentFont = False
        end
        object mmDataFat: TfrxMemoView
          AllowVectorExport = True
          Left = 426.428571430000000000
          Top = 21.102350000000000000
          Width = 86.929190000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_DT_FATURADO"]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Top = 0.102350000000001300
          Width = 147.401670000000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] - [Time]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Top = 59.340445240000000000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'CLIENTE:')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Top = 74.197588100000000000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'ENDERECO:')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Top = 89.292826190000000000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'CIDADE:')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Top = 104.245207150000000000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'CNPJ/CPF:')
          ParentFont = False
          WordWrap = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 78.857142860000000000
          Top = 59.102350000000000000
          Width = 455.800505410000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetPedidoCapa."PC_CLIENTE"] - [frxDBDatasetPedidoCapa.' +
              '"PC_NOME_CLIENTE"]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 78.857142860000000000
          Top = 74.197588100000000000
          Width = 455.800505410000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_ENDERECO"]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 78.857142860000000000
          Top = 89.292826190000000000
          Width = 455.800505410000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetPedidoCapa."PC_CIDADE"] - [frxDBDatasetPedidoCapa."' +
              'PC_ESTADO"]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 78.857142860000000000
          Top = 104.245207150000000000
          Width = 456.608173980000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_CNPJ_CPF"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 534.523809520000000000
          Top = 59.102350000000000000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'TELEFONE:')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 534.571428570000000000
          Top = 74.197588100000000000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'BAIRRO:')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 534.523809520000000000
          Top = 89.292826190000000000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'CEP:')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 534.571428570000000000
          Top = 104.245207150000000000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'I.E./C.I.:')
          ParentFont = False
          WordWrap = False
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 603.047619050000000000
          Top = 59.102350000000000000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_TELEFONE"]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 603.047619050000000000
          Top = 74.197588100000000000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_BAIRRO"]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 603.047619050000000000
          Top = 89.292826190000000000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_CEP"]')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          AllowVectorExport = True
          Left = 603.047619050000000000
          Top = 104.245207150000000000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_IE_CI"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 38.102350000000000000
          Width = 755.906000000000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = clBtnFace
          HAlign = haCenter
          Memo.UTF8W = (
            'DADOS DO CLIENTE')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object ColumnHeaderEndEntrega: TfrxColumnHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 68.031496060000000000
        Top = 162.519790000000000000
        Width = 755.906000000000000000
        object Memo97: TfrxMemoView
          AllowVectorExport = True
          Top = 21.574642590000000000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'ENDERECO:')
          ParentFont = False
        end
        object Memo98: TfrxMemoView
          AllowVectorExport = True
          Top = 36.669880680000010000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'CIDADE:')
          ParentFont = False
        end
        object Memo99: TfrxMemoView
          AllowVectorExport = True
          Top = 51.622261640000010000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'CNPJ/CPF:')
          ParentFont = False
        end
        object Memo101: TfrxMemoView
          AllowVectorExport = True
          Left = 78.857142860000000000
          Top = 21.574642590000000000
          Width = 455.800505410000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_ENTREGA_ENDERECO"]')
          ParentFont = False
        end
        object Memo102: TfrxMemoView
          AllowVectorExport = True
          Left = 78.857142860000000000
          Top = 36.669880680000010000
          Width = 455.800505410000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetPedidoCapa."PC_ENTREGA_CIDADE"] - [frxDBDatasetPedi' +
              'doCapa."PC_ENTREGA_ESTADO"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo103: TfrxMemoView
          AllowVectorExport = True
          Left = 78.857142860000000000
          Top = 51.622261640000010000
          Width = 214.608173980000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_ENTREGA_CNPJ"]')
          ParentFont = False
        end
        object Memo105: TfrxMemoView
          AllowVectorExport = True
          Left = 534.571428570000000000
          Top = 21.574642590000000000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'BAIRRO:')
          ParentFont = False
        end
        object Memo106: TfrxMemoView
          AllowVectorExport = True
          Left = 534.523809520000000000
          Top = 36.669880680000010000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'CEP:')
          ParentFont = False
        end
        object Memo109: TfrxMemoView
          AllowVectorExport = True
          Left = 603.047619050000000000
          Top = 21.574642590000000000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_ENTREGA_BAIRRO"]')
          ParentFont = False
        end
        object Memo110: TfrxMemoView
          AllowVectorExport = True
          Left = 603.047619050000000000
          Top = 36.669880680000010000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_ENTREGA_CEP"]')
          ParentFont = False
        end
        object Memo96: TfrxMemoView
          AllowVectorExport = True
          Top = 0.157389999999992400
          Width = 755.906000000000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = clBtnFace
          HAlign = haCenter
          Memo.UTF8W = (
            'ENDERECO DE ENTREGA')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object HeaderDiversos: TfrxHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 122.653465200000000000
        Top = 291.023810000000000000
        Width = 755.906000000000000000
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Top = 100.976285200000000000
          Width = 755.906000000000000000
          Height = 19.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = clBtnFace
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Top = 101.755824960000000000
          Width = 79.370130000000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'CODIGO')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 82.047619050000000000
          Top = 101.755824960000000000
          Width = 294.143476190000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'DESCRI'#199#195'O DO PRODUTO')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 408.370078740000000000
          Top = 101.755824960000000000
          Width = 22.677180000000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'UN')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 434.448818900000000000
          Top = 101.755824960000000000
          Width = 79.370130000000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'QTDE')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 515.761904760000000000
          Top = 101.755824960000000000
          Width = 75.590600000000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'UNITARIO')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 671.976810000000000000
          Top = 101.755824960000000000
          Width = 81.259840080000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'TOTAL')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Top = 22.417129999999990000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'VENDEDOR:')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Top = 37.559987139999970000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'CARGA:')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Top = 53.226653810000020000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'TRANSPORT.:')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Top = 68.369510950000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'FORMA PGTO:')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Top = 83.512368090000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'AJUSTE:')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 78.857142860000000000
          Top = 22.417129999999990000
          Width = 410.800505410000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetPedidoCapa."PC_VENDEDOR"] - [frxDBDatasetPedidoCapa' +
              '."PC_NOME_VENDEDOR"]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 78.857142860000000000
          Top = 37.559987139999970000
          Width = 146.036796670000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_CARGA"]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 78.857142860000000000
          Top = 53.226653810000020000
          Width = 455.800505410000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetPedidoCapa."PC_TRANSPORTADOR"] - [frxDBDatasetPedid' +
              'oCapa."PC_NOME_TRANSPORTADOR"]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 78.857142860000000000
          Top = 83.512368090000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_AJUSTE"]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 534.571428570000000000
          Top = 53.226653810000020000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'FRETE:')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Left = 603.047619050000000000
          Top = 53.226653810000020000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_TIPO_FRETE"]')
          ParentFont = False
        end
        object Memo86: TfrxMemoView
          AllowVectorExport = True
          Left = 534.571428570000000000
          Top = 22.417129999999990000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'PEDIDO:')
          ParentFont = False
        end
        object Memo87: TfrxMemoView
          AllowVectorExport = True
          Left = 603.047619050000000000
          Top = 22.417129999999990000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_NUMERO_PED_VEND"]')
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          AllowVectorExport = True
          Top = 1.196660000000008000
          Width = 755.906000000000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = clBtnFace
          HAlign = haCenter
          Memo.UTF8W = (
            'OUTRAS INFORMA'#199#213'ES')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 79.370130000000000000
          Top = 68.031540000000010000
          Width = 675.401574800000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetPedidoCapa."PC_FORMA_PGTO"] - [frxDBDatasetPedidoCa' +
              'pa."PC_DESC_FORMA_PGTO"] - [frxDBDatasetPedidoCapa."PC_PARCELAS"' +
              ']')
          ParentFont = False
          Formats = <
            item
            end
            item
            end
            item
            end>
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 593.929500000000000000
          Top = 101.755824960000000000
          Width = 75.590600000000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'IPI   ')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
  object fdmPedidoItens: TFDMemTable
    FieldDefs = <>
    IndexDefs = <>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Left = 1219
    Top = 306
    object fdqryPedidoItensPI_SEQUENCIA: TIntegerField
      FieldName = 'PI_SEQUENCIA'
    end
    object fdqryPedidoItensPI_PRODUTO: TIntegerField
      FieldName = 'PI_PRODUTO'
    end
    object fdqryPedidoItensPI_DESCRICAO: TStringField
      FieldName = 'PI_DESCRICAO'
      Size = 255
    end
    object fdqryPedidoItensPI_UNIDADE: TStringField
      FieldName = 'PI_UNIDADE'
    end
    object fdqryPedidoItensPI_QTDE: TCurrencyField
      FieldName = 'PI_QTDE'
    end
    object fdqryPedidoItensPI_UNITARIO: TCurrencyField
      FieldName = 'PI_UNITARIO'
    end
    object fdqryPedidoItensPI_VLR_ITEM: TCurrencyField
      FieldName = 'PI_VLR_ITEM'
    end
    object fdqryPedidoItensPI_FILTRO: TStringField
      FieldName = 'PI_FILTRO'
      Size = 50
    end
    object fdqryPedidoItensPI_SUB_TOTAL: TCurrencyField
      FieldName = 'PI_SUB_TOTAL'
    end
    object fdqryPedidoItensPI_VLR_DESCONTO: TCurrencyField
      FieldName = 'PI_VLR_DESCONTO'
    end
    object fdqryPedidoItensPI_VLR_ACRESCIMO: TCurrencyField
      FieldName = 'PI_VLR_ACRESCIMO'
    end
    object fdqryPedidoItensPI_DESC_UNIDADE: TStringField
      FieldKind = fkInternalCalc
      FieldName = 'PI_DESC_UNIDADE'
    end
    object fdqryPedidoItensPI_GRUPO: TStringField
      FieldName = 'PI_GRUPO'
    end
    object fdqryPedidoItensPI_MARCA: TStringField
      FieldName = 'PI_MARCA'
      Size = 30
    end
    object fdmPedidoItensPI_CARGA_ORDEM: TIntegerField
      FieldName = 'PI_CARGA_ORDEM'
    end
    object fdmPedidoItensPI_TOTAL_GERAL: TCurrencyField
      FieldName = 'PI_TOTAL_GERAL'
    end
    object fdmPedidoItensPI_TOTAL_NF: TCurrencyField
      FieldName = 'PI_TOTAL_NF'
    end
    object fdmPedidoItensPI_VALOR_IPI: TCurrencyField
      FieldName = 'PI_VALOR_IPI'
    end
    object fdmPedidoItensPI_ALIQ_IPI: TCurrencyField
      FieldName = 'PI_ALIQ_IPI'
    end
    object fdmPedidoItensPI_VALOR_ST: TCurrencyField
      FieldName = 'PI_VALOR_ST'
    end
    object fdmPedidoItensPI_ALIQ_ICMS: TCurrencyField
      FieldName = 'PI_ALIQ_ICMS'
    end
    object fdmPedidoItensPI_VALOR_ICMS: TCurrencyField
      FieldName = 'PI_VALOR_ICMS'
    end
    object fdmPedidoItensPI_CODIGO: TStringField
      FieldName = 'PI_CODIGO'
      Size = 60
    end
    object fdmPedidoItensPI_GRADE: TIntegerField
      FieldName = 'PI_GRADE'
    end
    object fdqryPedidoItensPI_VOLUME: TIntegerField
      FieldName = 'PI_VOLUME'
    end
    object fdmPedidoItensPI_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'PI_OBSERVACAO'
      Size = 2000
    end
    object fdmPedidoItensPI_DOLAR_NET_UN: TFloatField
      FieldName = 'PI_DOLAR_NET_UN'
    end
    object fdmPedidoItensPI_ALIQ_COFINS: TFloatField
      FieldName = 'PI_ALIQ_COFINS'
    end
    object fdmPedidoItensPI_ALIQ_PIS: TFloatField
      FieldName = 'PI_ALIQ_PIS'
    end
    object fdqryPedidoItensPI_DOLAR_NET_ATUAL: TCurrencyField
      FieldName = 'PI_DOLAR_NET_ATUAL'
    end
  end
  object fdqryImprime_Pedido_Mestre: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select distinct'
      '    tb_pedido_venda.pev_empresa,'
      '    tb_pedido_venda.pev_id,'
      '    tb_pedido_venda.pev_dt_emissao,'
      '    tb_pedido_venda.pev_carga,'
      '    tb_pedido_venda.pev_carga_ordem,'
      '    tb_pedido_venda.pev_tipo_frete,'
      '    tb_pedido_venda.pev_dt_faturamento,'
      '    tb_pedido_venda.pev_ajuste,'
      '    tb_pedido_venda.pev_peso_bruto,'
      '    tb_pedido_venda.pev_peso_liquido,'
      '    tb_pedido_venda.pev_qtde_itens,'
      '    tb_pedido_venda.pev_volume,    '
      '    tb_pedido_venda.pev_transportador,'
      '    tb_transportador.transp_rsocial_nome,'
      '    tb_recepcao_pedido.recp_id,'
      '    tb_pedido_venda.pev_cliente,'
      '    tb_pedido_venda.pev_valor_desconto,'
      '    tb_pedido_venda.pev_valor_acrescimo,'
      '    tb_pedido_venda.pev_status,'
      '    tb_pedido_venda.pev_valor_total,'
      '    tb_pedido_venda.pev_total_geral,'
      '    tb_pedido_venda.pev_valor_ipi,'
      '    tb_pedido_venda.pev_valor_st,'
      '    tb_pedido_venda.pev_sub_total,'
      '    tb_pedido_venda.pev_volume,'
      '    tb_pedido_venda.pev_dt_emissao,'
      '    tb_pedido_venda.pev_dt_lancamento,'
      '    tb_pedido_venda.pev_observacao,'
      '    tb_pedido_venda.pev_ajuste,'
      '    tb_pedido_venda.pev_vendedor,'
      '    tb_pedido_venda.pev_nota_fiscal,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_fantasia_apelido,'
      
        '    coalesce(tb_vendedor.vdr_fantasia_apelido, tb_vendedor.vdr_r' +
        'social_nome) as vdr_rsocial_nome,'
      '    tb_forma_pagto.fpg_descricao,'
      '    tb_pedido_venda.pev_forma_pagamento,'
      '    tb_cliente.cli_tipo_pessoa,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cliente.cli_ie_rg,'
      '    tb_cliente.cli_endereco,'
      '    tb_cliente.cli_numero,'
      '    tb_cliente.cli_bairro,'
      '    tb_cidade.cid_nome,'
      '    tb_estado.est_sigla,'
      '    tb_cliente.cli_telefone,'
      '    tb_cliente.cli_cep,'
      '    tb_usuario.usu_nome,'
      '    tb_pedido_venda.pev_endereco_entrega,'
      '    tb_endereco.end_endereco,'
      '    tb_endereco.end_numero,'
      '    tb_endereco.end_complemento,'
      '    tb_endereco.end_bairro,'
      '    tb_endereco_cid.cid_nome as end_cid_nome,'
      '    tb_endereco_est.est_sigla as end_est_sigla,'
      '    tb_endereco.end_cep,'
      '    tb_endereco.end_cnpj'
      'from tb_pedido_venda'
      
        '   left outer join tb_recepcao_pedido on (tb_pedido_venda.pev_em' +
        'presa = tb_recepcao_pedido.recp_empresa) and (tb_pedido_venda.pe' +
        'v_pedido_tablet = tb_recepcao_pedido.recp_id and (tb_pedido_vend' +
        'a.pev_vendedor = tb_recepcao_pedido.recp_vendedor))'
      
        '   left outer join tb_cliente on (tb_pedido_venda.pev_cliente = ' +
        'tb_cliente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_vendedor on (tb_pedido_venda.pev_vendedor ' +
        '= tb_vendedor.vdr_id)'
      
        '   left outer join tb_transportador on (tb_pedido_venda.pev_tran' +
        'sportador = tb_transportador.transp_id)'
      
        '   left outer join tb_forma_pagto on (tb_pedido_venda.pev_forma_' +
        'pagamento = tb_forma_pagto.fpg_id)'
      
        '   left outer join tb_usuario on (tb_pedido_venda.pev_usuario = ' +
        'tb_usuario.usu_id)'
      
        '   left outer join tb_endereco on (tb_pedido_venda.pev_empresa =' +
        ' tb_endereco.end_empresa) and (tb_pedido_venda.pev_endereco_entr' +
        'ega = tb_endereco.end_id)'
      
        '   left outer join tb_cidade tb_endereco_cid on (tb_endereco.end' +
        '_cidade = tb_endereco_cid.cid_id)'
      
        '   left outer join tb_estado tb_endereco_est on (tb_cidade.cid_e' +
        'stado = tb_endereco_est.est_id)'
      'where '
      '   ('
      '      (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '   and'
      
        '      (tb_pedido_venda.pev_id between :pev_inicial and :pev_fina' +
        'l)'
      '   )'
      'order by tb_pedido_venda.pev_id')
    Left = 1219
    Top = 117
    ParamData = <
      item
        Name = 'PEV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PEV_INICIAL'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PEV_FINAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryImprime_Pedido_MestrePEV_ID: TIntegerField
      FieldName = 'PEV_ID'
      Origin = 'PEV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryImprime_Pedido_MestrePEV_DT_EMISSAO: TDateField
      FieldName = 'PEV_DT_EMISSAO'
      Origin = 'PEV_DT_EMISSAO'
    end
    object fdqryImprime_Pedido_MestrePEV_CARGA: TIntegerField
      FieldName = 'PEV_CARGA'
      Origin = 'PEV_CARGA'
    end
    object fdqryImprime_Pedido_MestrePEV_TIPO_FRETE: TIntegerField
      FieldName = 'PEV_TIPO_FRETE'
      Origin = 'PEV_TIPO_FRETE'
    end
    object fdqryImprime_Pedido_MestrePEV_DT_FATURAMENTO: TDateField
      FieldName = 'PEV_DT_FATURAMENTO'
      Origin = 'PEV_DT_FATURAMENTO'
    end
    object fdqryImprime_Pedido_MestrePEV_AJUSTE: TBCDField
      FieldName = 'PEV_AJUSTE'
      Origin = 'PEV_AJUSTE'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_PESO_BRUTO: TBCDField
      FieldName = 'PEV_PESO_BRUTO'
      Origin = 'PEV_PESO_BRUTO'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_QTDE_ITENS: TIntegerField
      FieldName = 'PEV_QTDE_ITENS'
      Origin = 'PEV_QTDE_ITENS'
    end
    object fdqryImprime_Pedido_MestrePEV_VOLUME: TIntegerField
      FieldName = 'PEV_VOLUME'
      Origin = 'PEV_VOLUME'
    end
    object fdqryImprime_Pedido_MestrePEV_TRANSPORTADOR: TIntegerField
      FieldName = 'PEV_TRANSPORTADOR'
      Origin = 'PEV_TRANSPORTADOR'
    end
    object fdqryImprime_Pedido_MestreTRANSP_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_RSOCIAL_NOME'
      Origin = 'TRANSP_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 150
    end
    object fdqryImprime_Pedido_MestreRECP_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'RECP_ID'
      Origin = 'RECP_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestrePEV_CLIENTE: TIntegerField
      FieldName = 'PEV_CLIENTE'
      Origin = 'PEV_CLIENTE'
    end
    object fdqryImprime_Pedido_MestrePEV_VALOR_DESCONTO: TBCDField
      FieldName = 'PEV_VALOR_DESCONTO'
      Origin = 'PEV_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_VALOR_ACRESCIMO: TBCDField
      FieldName = 'PEV_VALOR_ACRESCIMO'
      Origin = 'PEV_VALOR_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_STATUS: TStringField
      FieldName = 'PEV_STATUS'
      Origin = 'PEV_STATUS'
      Required = True
      Size = 1
    end
    object fdqryImprime_Pedido_MestrePEV_VALOR_TOTAL: TBCDField
      FieldName = 'PEV_VALOR_TOTAL'
      Origin = 'PEV_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_SUB_TOTAL: TBCDField
      FieldName = 'PEV_SUB_TOTAL'
      Origin = 'PEV_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_VOLUME_1: TIntegerField
      FieldName = 'PEV_VOLUME_1'
      Origin = 'PEV_VOLUME'
      ProviderFlags = []
    end
    object fdqryImprime_Pedido_MestrePEV_DT_EMISSAO_1: TDateField
      FieldName = 'PEV_DT_EMISSAO_1'
      Origin = 'PEV_DT_EMISSAO'
      ProviderFlags = []
    end
    object fdqryImprime_Pedido_MestrePEV_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'PEV_DT_LANCAMENTO'
      Origin = 'PEV_DT_LANCAMENTO'
    end
    object fdqryImprime_Pedido_MestrePEV_OBSERVACAO: TStringField
      FieldName = 'PEV_OBSERVACAO'
      Origin = 'PEV_OBSERVACAO'
      Size = 2000
    end
    object fdqryImprime_Pedido_MestrePEV_AJUSTE_1: TBCDField
      FieldName = 'PEV_AJUSTE_1'
      Origin = 'PEV_AJUSTE'
      ProviderFlags = []
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_VENDEDOR: TIntegerField
      FieldName = 'PEV_VENDEDOR'
      Origin = 'PEV_VENDEDOR'
    end
    object fdqryImprime_Pedido_MestreCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryImprime_Pedido_MestreVDR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryImprime_Pedido_MestreFPG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_DESCRICAO'
      Origin = 'FPG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryImprime_Pedido_MestrePEV_FORMA_PAGAMENTO: TIntegerField
      FieldName = 'PEV_FORMA_PAGAMENTO'
      Origin = 'PEV_FORMA_PAGAMENTO'
    end
    object fdqryImprime_Pedido_MestreCLI_TIPO_PESSOA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TIPO_PESSOA'
      Origin = 'CLI_TIPO_PESSOA'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_MestreCLI_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryImprime_Pedido_MestreCLI_IE_RG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_IE_RG'
      Origin = 'CLI_IE_RG'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryImprime_Pedido_MestreCLI_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryImprime_Pedido_MestreCLI_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryImprime_Pedido_MestreCLI_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryImprime_Pedido_MestreCID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryImprime_Pedido_MestreEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryImprime_Pedido_MestreCLI_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreCLI_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryImprime_Pedido_MestreUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryImprime_Pedido_MestrePEV_EMPRESA: TIntegerField
      FieldName = 'PEV_EMPRESA'
      Origin = 'PEV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryImprime_Pedido_MestreCLI_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Fantasia / Apelido'
      FieldName = 'CLI_FANTASIA_APELIDO'
      Origin = 'CLI_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryImprime_Pedido_MestrePEV_CARGA_ORDEM: TIntegerField
      FieldName = 'PEV_CARGA_ORDEM'
      Origin = 'PEV_CARGA_ORDEM'
    end
    object fdqryImprime_Pedido_MestrePEV_TOTAL_GERAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'PEV_TOTAL_GERAL'
      Origin = 'PEV_TOTAL_GERAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_VALOR_IPI: TBCDField
      FieldName = 'PEV_VALOR_IPI'
      Origin = 'PEV_VALOR_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_VALOR_ST: TBCDField
      FieldName = 'PEV_VALOR_ST'
      Origin = 'PEV_VALOR_ST'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_ENDERECO_ENTREGA: TIntegerField
      FieldName = 'PEV_ENDERECO_ENTREGA'
      Origin = 'PEV_ENDERECO_ENTREGA'
    end
    object fdqryImprime_Pedido_MestreEND_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'END_ENDERECO'
      Origin = 'END_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryImprime_Pedido_MestreEND_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'END_NUMERO'
      Origin = 'END_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryImprime_Pedido_MestreEND_COMPLEMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'END_COMPLEMENTO'
      Origin = 'END_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreEND_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'END_BAIRRO'
      Origin = 'END_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryImprime_Pedido_MestreEND_CID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'END_CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryImprime_Pedido_MestreEND_EST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'END_EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryImprime_Pedido_MestreEND_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'END_CEP'
      Origin = 'END_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryImprime_Pedido_MestreEND_CNPJ: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'END_CNPJ'
      Origin = 'END_CNPJ'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryImprime_Pedido_MestrePEV_PESO_LIQUIDO: TBCDField
      FieldName = 'PEV_PESO_LIQUIDO'
      Origin = 'PEV_PESO_LIQUIDO'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_NOTA_FISCAL: TIntegerField
      FieldName = 'PEV_NOTA_FISCAL'
      Origin = 'PEV_NOTA_FISCAL'
    end
  end
  object fdqryImprime_Pedido_Financeiro: TFDQuery
    Connection = DMBase.fdconBase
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
      'from tb_recebimento '
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_origem = '#39'VENDA'#39')'
      '   and '
      '      (tb_recebimento.rec_id_origem = :id_origem)'
      '   and '
      '      (tb_recebimento.rec_status <> '#39'CN'#39')'
      '   )'
      'order by tb_recebimento.rec_id')
    Left = 1219
    Top = 212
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
    object fdqryImprime_Pedido_FinanceiroREC_ID: TIntegerField
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryImprime_Pedido_FinanceiroREC_EMPRESA: TIntegerField
      FieldName = 'REC_EMPRESA'
      Origin = 'REC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryImprime_Pedido_FinanceiroREC_STATUS: TStringField
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      Size = 2
    end
    object fdqryImprime_Pedido_FinanceiroREC_CLIENTE: TIntegerField
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
    end
    object fdqryImprime_Pedido_FinanceiroREC_DT_EMISSAO: TDateField
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
    end
    object fdqryImprime_Pedido_FinanceiroREC_DT_VENCIMENTO: TDateField
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object fdqryImprime_Pedido_FinanceiroREC_DOCUMENTO: TStringField
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqryImprime_Pedido_FinanceiroVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_FinanceiroVALOR_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_ABERTO'
      Origin = 'VALOR_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_FinanceiroREC_VALOR: TBCDField
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_FinanceiroREC_ORIGEM: TStringField
      FieldName = 'REC_ORIGEM'
      Origin = 'REC_ORIGEM'
      Required = True
      Size = 30
    end
    object fdqryImprime_Pedido_FinanceiroREC_VALOR_DESCONTO: TBCDField
      FieldName = 'REC_VALOR_DESCONTO'
      Origin = 'REC_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_FinanceiroREC_ID_ORIGEM: TIntegerField
      FieldName = 'REC_ID_ORIGEM'
      Origin = 'REC_ID_ORIGEM'
    end
  end
  object fdqryLISTA_MOVIMENTO_CONTA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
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
        'ovimento_conta.mov_conta_debito = tb_plano_conta_debito.plc_id)'
      
        '   left outer join tb_plano_conta tb_plano_conta_credito on (tb_' +
        'movimento_conta.mov_conta_credito = tb_plano_conta_credito.plc_i' +
        'd)'
      'where'
      '   ('
      '     (tb_movimento_conta.mov_empresa = :mov_empresa)'
      '    and'
      '     (tb_movimento_conta.mov_origem = :mov_origem)'
      '    and'
      '     (tb_movimento_conta.mov_id_origem = :mov_id_origem)'
      '   '
      '   )'
      '   order by tb_movimento_conta.mov_id desc'
      '')
    Left = 88
    Top = 446
    ParamData = <
      item
        Name = 'MOV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MOV_ORIGEM'
        DataType = ftString
        ParamType = ptInput
        Size = 30
      end
      item
        Name = 'MOV_ID_ORIGEM'
        DataType = ftInteger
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
    Left = 88
    Top = 492
  end
  object frxrptFRAGIL: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42018.457478530100000000
    ReportOptions.LastChange = 42692.593542025460000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '                                                                ' +
        '  '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 840
    Top = 541
    Datasets = <>
    Variables = <
      item
        Name = ' Variaves Padrao'
        Value = Null
      end
      item
        Name = 'QtdVolume'
        Value = Null
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelEtiquetaFragil: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -19
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      PaperWidth = 100.000000000000000000
      PaperHeight = 40.000000000000000000
      PaperSize = 256
      Columns = 2
      ColumnWidth = 105.000000000000000000
      ColumnPositions.Strings = (
        '0'
        '105')
      Frame.Typ = []
      MirrorMode = []
      object Memo2: TfrxMemoView
        AllowVectorExport = True
        Left = 78.590600000000000000
        Top = 8.000000000000000000
        Width = 294.803340000000000000
        Height = 128.504020000000000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -77
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = clBtnHighlight
        HAlign = haRight
        Memo.UTF8W = (
          'FR'#193'GIL')
        ParentFont = False
        VAlign = vaCenter
      end
      object Picture1: TfrxPictureView
        AllowVectorExport = True
        Left = 3.000000000000000000
        Top = 34.456710000000000000
        Width = 68.031540000000000000
        Height = 113.385900000000000000
        Frame.Typ = []
        Picture.Data = {
          0A544A504547496D6167659A4C0000FFD8FFE000104A46494600010101000000
          000000FFE100AA4578696600004D4D002A000000080001876900040000000100
          00001A00000000000192860007000000740000002C0000000043005200450041
          0054004F0052003A002000670064002D006A007000650067002000760031002E
          003000200028007500730069006E006700200049004A00470020004A00500045
          004700200076003600320029002C0020007100750061006C0069007400790020
          003D002000390030000A0000000000FFDB004300030202030202030303030403
          0304050805050404050A070706080C0A0C0C0B0A0B0B0D0E12100D0E110E0B0B
          1016101113141515150C0F171816141812141514FFDB00430103040405040509
          050509140D0B0D14141414141414141414141414141414141414141414141414
          14141414141414141414141414141414141414141414141414FFC00011080272
          022203012200021101031101FFC4001F00000105010101010101000000000000
          00000102030405060708090A0BFFC400B5100002010303020403050504040000
          017D01020300041105122131410613516107227114328191A1082342B1C11552
          D1F02433627282090A161718191A25262728292A3435363738393A4344454647
          48494A535455565758595A636465666768696A737475767778797A8384858687
          88898A92939495969798999AA2A3A4A5A6A7A8A9AAB2B3B4B5B6B7B8B9BAC2C3
          C4C5C6C7C8C9CAD2D3D4D5D6D7D8D9DAE1E2E3E4E5E6E7E8E9EAF1F2F3F4F5F6
          F7F8F9FAFFC4001F010003010101010101010101000000000000010203040506
          0708090A0BFFC400B51100020102040403040705040400010277000102031104
          052131061241510761711322328108144291A1B1C109233352F0156272D10A16
          2434E125F11718191A262728292A35363738393A434445464748494A53545556
          5758595A636465666768696A737475767778797A82838485868788898A929394
          95969798999AA2A3A4A5A6A7A8A9AAB2B3B4B5B6B7B8B9BAC2C3C4C5C6C7C8C9
          CAD2D3D4D5D6D7D8D9DAE2E3E4E5E6E7E8E9EAF2F3F4F5F6F7F8F9FAFFDA000C
          03010002110311003F00FD52EF40347E7450019A33451F9D00145145001DE814
          5140052D20E68A005A4C514500145145002D14945001451450014518A2800A28
          A2800A0D14500140A314500028A28C714005068A314005145140051451400514
          5140051451400503A51450014514500145145002D276A28A003B519A28A0028A
          28A0028A28A0028A28C500145145001DE8A28A0028A28A000D14514005145140
          052D251400514514005145140094B49FE7A5140052D252FF009E94000A28A0D0
          01451450014503A52D002514B45002514B4500252D145002514B494005145140
          051451400514514005145140077A28A3B5001451450014514500145145001451
          4500145145001DA8A28A0028A28A0028A28A0005140A2800A283D28A0028A28A
          0028A28A0028345140051451400514514000A281450014514500145145001451
          413400518A28A0038F4A28CD140094519F7A3F1A0028A33EF467DE80145068A5
          A004A28A2800A28A5A008DDF0FB724645466478579F9BDEA49324E36E57AE735
          1A9472C11B053AF1400E0FFBD71B89C638EC29DBAA1B79D668964126E56E9C62
          A4DEBFDEA0761DBA8DFF005A6EF5FEF51BD7FBD405876FFAD1BA9BBD7FBD46F5
          FEF503B0EDD46EA6EF5FEF51BD7FBD40AC3B751BA9BBD7FBD46F5FEF503B0EDF
          F5A375377AFF007A8DEBFDEA0561DBA8DD4DDEBFDEA37AFF007A81D876EA3753
          77AFF7A8DEBFDEA0561DBA9778A66F5FEF50241FDEA01A1FBC51BC537CC1FDFA
          3CC5FEFD02B0EDE28DE29BE62FF7E8F317FBF40587EF146F14CF317FBF4798BF
          DFA02C3B78A0BD37CC1FDFA0BAFF007E930B0E0E291E5551CE79F414D0EA3F8E
          919B715C4BB79E98EBED42603B736DCAFCC7FDAE28F308C06E1BDA924F99800D
          83F4A247DBB55B95FEF7BD500331452589FC2889863EF337D452FCC80E3E73F9
          530B9565DEFB0B744C66825136F146E14CF307F7E8F307F7EA2E5D8797146F14
          CF307F7E8F317FBF542B0EDE29770A6798BFDFA3CC5FEFD0161DBC52EF14CF31
          7FBF4798BFDFA02C3B78C52EF14CF307F7E8F317FBF40585DD4A1C5337AFF7A9
          7CC51FC75370B0ECEEE87146EC71D69892A3BB206CB8C678A746A549C9CD500F
          1453636DC0FB1C53A800A0D19A2800A28A33400514506800A28A2800E3D68A33
          450027147E14514007AD147AD1400A28340A2800A28A28001D296905140087EF
          7BD79D7C77D69FC37F0C359BE59363A98C06233D5C0F43EB5E8721DA01EF5E11
          FB6E6A3FD93FB3BF886EB76DDB2DB0FCE741401F896DF193C5972ED2B6A80B3F
          53F668BFF89A3FE16F78AFFE8263FF0001E2FF00E26B8B44F2C6D1DA9F50DEA6
          A968763FF0B7BC57FF004131FF0080F17FF1347FC2DEF15FFD04C7FE03C5FF00
          C4D71D494AE3B1D97FC2DEF15FFD04C7FE03C5FF00C4D1FF000B7FC59FF4131F
          F80F17FF00135C6D14AE163B2FF85BFE2CFF00A098FF00C078BFF89A3FE16FF8
          B3FE8263FF0001E2FF00E26B8EA4A770B1D97FC2DFF15FFD04C7FE03C5FF00C4
          D1FF000B7FC59FF4131FF80F17FF00135C6D2D170B1D8FFC2DFF00167FD04C7F
          E03C5FFC4D1FF0B7FC57FF004131FF0080F17FF135C69A28B858ECBFE16FF8B3
          FE8263FF0001E2FF00E268FF0085BFE2BFFA098FFC078BFF0089AE3A928B858E
          CBFE16FF008AFF00E8263FF01E2FFE268FF85BFE2CFF00A098FF00C078BFF89A
          E368145C2C765FF0B7FC59FF004131FF0080F17FF1347FC2DFF15FFD04C7FE03
          C5FF00C4D71D45171DAE763FF0B7FC59FF004131FF0080F17FF1347FC2DFF167
          FD04C7FE03C5FF00C4D71D452B8F94EC7FE16FF8B3FE8263FF0001E2FF00E268
          1F17BC57FF004131FF0080F17FF135C75145C394EC7FE16F78AFFE8263FF0001
          E2FF00E268FF0085BDE2CFFA098FFC078BFF0089AE3A8A771729D8FF00C2DEF1
          5FFD04C7FE03C5FF00C4D28F8BDE2C27FE42631FF5EF17FF00135C653E223CE4
          07853D69363513AFFF0085C3E2A772EBA9AF95E9F678BFF89AF43FD9EBC53E2F
          F883F19FC19A38BF12C571ABDAC72816F10C234AAA7B0F5EC6BC220016DC29E9
          935F7FFF00C128BE101D5FC73AAF8BEFADD9ED2DAD8ADB390702649A161CFD29
          264C958FD49F0BE8FF00F08F786F4FB063978A08E263EE1029F5F4AD40863501
          4D35E416EAA7693BD87E04D3C9C371D4D697301B2811B79D9E141C8AFC73FF00
          8282FED0FAB6A7FB416B7A3687A82AE9FA5B45B08851B3E65ADBB1FBC99EA0F7
          35FAB1F18BC7F69F0BBC03AB7882FA5548230A9F31039721075F735FCF46B9AE
          DDF887549AF6F98C97B263CE90FF00160003F40286CB48E93FE16F78AFFE8263
          FF0001E2FF00E268FF0085BDE2BFFA098FFC078BFF0089AE345159DF53448ECB
          FE16F78AFF00E8263FF01E2FFE268FF85BDE2BFF00A098FF00C078BFF89AE3A8
          A771F29D8FFC2DEF167FD04C7FE03C5FFC4D1FF0B7BC59FF004131FF0080F17F
          F135C75145C394EC7FE16F78AFFE8263FF0001E2FF00E268FF0085BDE2BFFA09
          8FFC078BFF0089AE3A8A2E1CA763FF000B7BC578FF009098FF00C078BFF89A3F
          E16F78B3FE8263FF0001E2FF00E26B8EA28B8729D8FF00C2DEF15FFD04C7FE03
          C5FF00C4D1FF000B7BC57FF4131FF80F17FF00135C6D14AE3713F62BFE0983E3
          9BFF0018FC256B7D4EE45CCD65B99708A98DD7137F740EC057DA2B92858FDE15
          F9D1FF000482D485CE91E32B3273F6686D8E3D374B706BF4609CB14ED8AD1330
          63D79514A6917814B5420A0D1450014514500141A28A0028A28A005A2928A004
          A3F1A3F0A3D6800A28A28014514506800A28A2800A0F4A0507A50031FE61CFAD
          7CC5FF000522BD7B1FD92BC533C640916E2C40CF4E6EA315F4EB74AF94BFE0A7
          1214FD907C5407FCFCD87FE95C5499491F8A0E14390B4531725D89EF4FACD9AA
          128A28A06145068A0028A3345001451454B003450683400514519A100514502A
          8028A334668016928A33405C28A3340A02E2D1499A2905C291D498DB6901BB66
          96918720E4F1DBD680B8089EE42C76A37FB63249F6C57EE97EC19F0A53E177C0
          6D32DDA068E7BD7FB7169170E4491C47192A0E38AFC84FD967E1B1F8A1F1B7C2
          9A0A4465B396F556E8EDC80841EBF291D47715FBEDE18D322D1740D3F4F85024
          7670476E028007C8A17B7D29A339365F8AD963DE32CFB9CBFCE7383ED4E75001
          F534FA82FEE52CECE6B890858E14691893D001935A74216E7E7FFF00C157BE2F
          1D07C0BA6F81AD6E944FACAF9EE2371E62986689BB36471EC6BF29FCC1B1383B
          1F3E5B1EA71D726BE88FDBA3E2ABFC4CFDA1B5D93CF373A7E993BC563F396508
          E884E3E620723F8715F39C3BBECF1970369CECF6E79ACCDAC3C514514862D149
          46680B8B494519A02E2D149450170A5A4A280B8628A28A121367E8FF00FC11CE
          EC8D77E254191B7ECD61C7FC0EE2BF4F547CC5BBF4AFCB1FF823BC857C63F120
          7636F61FFA15C57EA71385AD1233648BD28A44E94B54405068A2800A5A4A2800
          E68E690E68E68014668A419A5CD002D1499A2801334668A2800CD19A28A00514
          514500145145000283D281D283D280236EB8AF94BFE0A6C85FF63EF15B639175
          61C7FDBDC55F569FBFF857CC7FF051DB537FFB26F8A211CE6E2C8FE57519A4CB
          47E1FE68A6A13920F6A7D66CD109452D25030A28A2900514B494C028A296A580
          868A28A4014514534014514550051452D0025145140051451400514B49480280
          3F78BC65BB29E868A55567914463337F00F5F5A6267E8BFF00C1263E122DD6AB
          ACF8C6EA00D079682D64603874958363D2BF50D032E0E0004F4FEB5E1BFB1AFC
          2B5F849F02747D10A049CBCB3B30C722472E3A311DFD6BDC94B18FAE4E69A336
          49BBE6C7B578FF00ED57F1423F855F05B5DD5E52AAD2A359AE49C8322380462B
          D7437CE07FB39AFCCDFF0082B77C56659F43F02433116B730A5ECE307024495D
          7FBBE9EF57D095B9F9B77BA8DC6A13CB7B73235C4929C99643963DB9A8DFFD6C
          91824C71E3667DFAD36501A4F297FD4AF4A09120564E83AD666E145145200A29
          68A0425145140C28A5A280128A2834C028C52D142133F43BFE08F09BBC5FF120
          8ED6F61FFA15C57EA6904AD7E617FC11CACCAEBBF12A723E56B6B0C1FA3DC57E
          9E231C9CF4AD119B2451C0A5A44E94B4C80A0D141A0028A28A0031463DE8A280
          003DE8A28A0031452D1400DA28CD19A0028A33450028A0D20A5A0028A28A003B
          5068ED4504DC691DABC17F6DED38EABFB37F88ED41C132DA9CFD27435EF4FC0C
          D79DFC7AD08F893E186B1A785DC64D8D8FF75C1FE94168FE7998EE919F18CF6A
          2937658AE318A5AC65B9B2D84A2969295C6068A0D145C028A31451700A28EF45
          200341A08A0D0014518A2800A0514014EE01451451700A28C50451700340E946
          281421A0A3A7D3D696936863827029898A8AC65884A3CA8DC13BCF38C7B57B37
          EC73F0D64F8AFF001D7C2FA649118ED5E5944EF9CF943C894AE70C09C94ED5E2
          EB9B8996198ED886707A7BD7E9CFFC124FE13B2D9F88BC757B6E4457CB6C6C1D
          948198DEEA2931D8D35AB336CFD1CB5B7FB1DA5BC09FC11AC7BBE800A9FA1CE7
          2318CD0C70EA3DE92305518119E49ABB588296B7ABC7A0689A8EA53FFA8B3B79
          2E5CF4F9514B1EC7B0AFC0EFDABBE223FC50F8EFE30D4CC827B25D4AE16D7000
          D9199090320027AF7AFD70FDBDBE2CA7C2CFD9F356916411CFAC1934851919FD
          F5B4F83CFBAD7E1AC92348D924BB373231E72D50DB2D2133FB958C718EA7D69B
          B76B1DBC29ED4B8A2A6E68145028A420A5A4A2800A3BD1477A6014514628B805
          145145C62E38A6938A5CD0466A9099FA89FF000483D38C1A3F8C6F3B5C436C07
          FC0659C57E8BB36030F4AF87FF00E094FA19B1F82A7522B817BBD437AECB99C5
          7DC5B4649F5AD1193DC7272A294D353914EC5324283D28A31C50014518A31400
          507A51462800A28C518A0039A28C5140099A3347F9E9450019A33451400BD68A
          28A0028A28A0028A28A0919273851D7AE6A86B502DD69D751BA6E5313F0471D0
          D5E9C1D836F5CD32E0092378CF3B948FD282D1FCDD7897469740D66E2C675C4D
          16DDDC11D5411D40EC6B2EBD9FF6C5F0B8F057ED1FE30D1522F2A1B56B5D802E
          07CD690B1EC07F17A578C5632DCD96C1D2933ED4B9C51B87A548C4CFB52D19CD
          14001A28A2800A28A2800A28345001474A28EB40051451400514514005145140
          05028A0534342D35D54FDE38FC6969B228201638008A6264B05B3DF5D471C714
          92B16C08E35CB8FA8AFE81BF65FF00856BF07BE0B787FC32CB10B8B3FB4798F1
          0C06DF732C83AAA93C3F715F8EFF00B107C28FF85B7FB4069161716E26D3196E
          1AE0B202AA45BC8C99CAB0EABDEBF76E2DA85A3450AABD0018154B73290E2A76
          9C63776341C8DBC673C1E29D581E3EF1445E0BF066B5AF4ECAB069B692DDB96F
          EEA2963DC7A7A8AB641F96BFF055FF008BEBE21F883A6F832CAE7CED3ECAD22B
          B996370C16E239AEE365386201008E08CD7C0E1C155D846D71B981EB9AEF3E39
          F8EA5F885F177C5FAC4F33DCC775AC5E3DB9762DB606B891D54649C01BBA038A
          E0555048E13A29C5646A87D14668CD496028A051400B4945140828A28CD030A2
          8A3340076A28A28010A9C8C73DF8A5539DA71907F4A432F90E33C86E94EC3293
          0A2EE77FBA319E9D6AD099FB85FF0004E6F0DBF877F652F0A453AA8BA32DEEF2
          0633FE99311D403D0D7D320303D462B83F817E125F037C31D27464411AC0656D
          A0018DD2337603D7D2BBEAD11931506052D22F4A5CD3242834519A00296928A0
          028A28A0028A3345002D1499A280131460D2D14009452D140001451450014514
          5001DA8A28A0561AEE16A362378E3E6A74F92A00EB9A474DA5587245033F1DBF
          E0A99E115D1BE397F6FAC41135A6386C72DE55B5AA7F5AF8B0B018F7AFD55FF8
          2BA7819752F05F84FC531C636E8BF6C6B86CF5F35ED235EFEDD81AFCAA8E3554
          C1392FC0AC9AD4D22F4004352E0509F73E8714B4AC68B5108145145218628C51
          45210628A2814005145140051451400628A28A0028A5A2801314628A2800A051
          45002D3244128DA4E3BD3AAF689A5CBADEB3A6D8423325CDDC50F51D19C03D7E
          B54267EA1FFC127FE14FF65784759F18DF5B2ACB76D03D9CB804EDC4C8FF004A
          FD09865C9C3AED90F5C74AF3AFD9F7E1DC7F097E13683E168E3025D3A1314A73
          D497761DC8FE2EC6BD113F77F2939D9FC5F5ABB193D494C8063DEBE43FF82957
          C5FF00F857DF01A6D3EDA6293EBF24DA53AA920ED92DE5E703B71DF8AFADDC0F
          9941DBB8715F8D7FF0532F8B67C75F1A868F69317D334FB68BE4C1004CAD2A31
          E541EFF4A1B048F8E5C9E1C7CD296F989F4EE694A8463B070DCB7D68A2B36689
          0514668A450014B49477A005A2928A0028A296801296928A003B514B49400AD1
          2CAA377DE1D2BB6F831E1293C71F12B46D1D235967984DF29E8710BB7F25AE23
          6969553A6E048AFACFFE09A1E031E28FDA4B44BE9504B6BA67DA04D93FF3D2CE
          E42F707A8ED9AB44B67ED3DB44B15BC6AA3680A38152E0D246DBD0114EAD1190
          28C0A2968A62128A5A2800A28A2800A28A280128A5A2800A28A2800A4A5A2800
          A4A28A0028A28A005A4A28A0028A28A00434C0ACB96EA7D2A4A2803C2FF6CFF8
          7CDF12FF00676F14E8E90996EA7480471838271730B1EE3B2FAD7E0AC90849AE
          573CC4C563F720E08AFE95751B28752B57B59D774526323E841FE95FCF67C7DF
          87737C33F8ADAB787A74313DB959F0C08E2450C3AFD6B365C4F3B3C3ED03B64F
          D68A488E6139FBDBCFE54B48D507A514507A54B1B1692814B484148296928016
          928A5A004A28A5A004A28A280168A28A002928A5A0029296928016BE9DFF0082
          7C7C241F13FE3CD81BC8CFF665A432CAD2E4E048A159470C0FF4AF98ABDF7F62
          FF008F9FF0A1FE2FD86A3749BB4DBA0D6D21F9461A4DA80E4FA552259FBBA1B6
          6E661807A9A451B1046DF30EE7A550B0D56CF53D3E0D42C2E12EACE71B91E339
          0E338C835A08021543C91D0D5991C67C62F1CA7C32F85DE21F124AFE52E9D6AD
          3EF3CE3047B1F5F435FCFAF8F75F93C53E36D6F5695F7B5DDE4D329C01956919
          87403D7D2BF7B3F68EF8612FC60F835E25F0C412186E2FED1E18793F7891D40E
          BD2BF037C67E18BEF07F89F52D1EFA16865B2B892DF0E30582395DDF438A4CA4
          63E28C8CE2807B526DF9B350CD10EA4A29690C292968A002928A2800A2969280
          0A28EF450014B494B400927CE50F465181F4AFD4EFF8248FC3F3A5F873C51E22
          B884AFDBDAD5AD6427EF85FB523F00FBF715F971616E6F752B680759184607B9
          38AFDE5FD8E7E1D7FC2ACF801E16D22688C7A82C52898302093E7CA4707D9AAD
          10CF73462CB92307D29D48060515A232168A28A60252D149400B451450014514
          500145252D00145145002514519A005A4A28A000D14519A0028A28A000514514
          0051451400D939017B9E95F947FF00055DF84674BF1D691E34B4B760BAC3FD9E
          531A1DAA2286319385C0FCCD7EAE3E3238E6BE73FDB9FE1445F143E01EBE22B7
          336ADA65B3CD624202448CC80E0ED24703F8706A6C5267E1628DAC57D0D2D4D7
          B68FA7DE4F6B32959A191A370460E41C1FD6A1A86689852D25152CA0A2969290
          0B483A52D250014514B400940A5A4A005A4A28A0028A5A280128A296800A28A4
          A602D234B244AAD19019583027A823B8A5A8AE07EEC60E3E61F953158FD67FF8
          2677ED3B1F8D7C289E00D72F636D634F558EC7CF9079932E269643F33966C003
          9038EF5F7B4679190707A67A8AFE75BE177C4CD5BE12F8EAD7C49A05C3C1716C
          59774723A101D0A1E5194F463DEBF7D7E11FC51D2BE2F7812C7C51A44E93C177
          E662356525364AF1F203363250F7AB5A90D58EC23DCA8667F9987555F4F6AFCB
          CFF829F7ECD4DA2EA16BF11743B091AD2E996DAEA1B6889F2B092C8F33854C05
          E99627EB5FA9238DAA0641EA2B8EF8BBF0EAC3E2BFC3FD6BC397B0C72A5F5A4D
          6F1B48AA7CB77428186E0D823775C53689BD8FE74D8EE2427CC475C738A6C6FB
          8E2BD07E3AFC2BD47E117C50D73C377309B76B7BE9CC0482A24B559E48D5BEEA
          E73B0F2060D7001B134AAA8A50B13B80E9ED593368EA3A8A28A402D251450014
          5145002D14525001451453B00B8233EC371F61EB483E6191C83DE984B4721663
          9475F2FF003A91530E3076C613D69D80F63FD933E1649F173E36E89A32C2F246
          1649D8AA923F76377653E9E95FBE51430D95BA88D02C69F7554018C9AFCDFF00
          F824EFC1830DBEA7E3BBEB7DB2AB84B391D064C7244C1B04AE71F438AFD25204
          995DBF2D5A462D92202179A75229C8CD2D59214514500145252D001451450014
          5145001451450014514500251451400514514001A29692800A3BD14500028A3B
          D140051451400C949C6075354AEACE2D4ADA4B4B8512C4E3122B0C822AEBE772
          E3A77A84B79716E51903B5033F07FF006CFF0083F2FC1DF8E1AB69FE5916F763
          EDA8C00DBFBC776C6471D057846735FAEFFF00053BF8127C6DF0BC78B74D8C0B
          CD1CBDE5D630330C70C871CB0EE7B026BF2216545C42502C87F799CF43D2B366
          883BD14816442DE69DCCC723E94A4D432C28A334669005028CD1DA800A28A334
          00514668CD0014519C519A0028A28CD0014519A33400668A33453402D21D9FC5
          4B49540360063F3110FF00ADC119F6AFBAFF00E0997FB4CBF81BC5A9E03D56E8
          FF00646A4552CCCCC76C3B45CCD27B2E59875EB5F0B54F67A94DA4DD47736DFE
          BD33B79C76C7F5A6B7133FA4E8A4C6E9776E42808C735295C2EE0485C6EE2BC7
          7F64DF881A97C4CF82FA3EBFAA02B7729920C160DC46DB47200EC3D2BD88C9E5
          40EF29C2AE49EFC55B3167E6C7FC15B3C01E1FB6D2B45F1643B21F114925BE9E
          C1546E6B76FB5C8589EBF7FF000AFCCB50918091B1607962477AFAC7FE0A37F1
          9DFE287C78BAB1B5908D2B44B77D3245E706686EAE41E0A83F75C74C8F7AF939
          10B28910ED8BA6DAC8DE3B0EA4A296A402928A5A002928A2800A5A4A280168A4
          A2A804C1689958E40258735AFE0EF0E5C78C7C51A3E8D6EAC5EEEEA184851D99
          C29FE758E9B007908FDD608DBFED7AD7DB5FF04C1F8207C7DF1227F18EA5087D
          1B4C592D63C907138F2644380C1BA1F4C5303F4EBF678F86907C26F847E1DF0F
          450AC735A5AA453B28037B0CF271D7AD7A53398D1B032569C830BC9CFBD3EB44
          60C6A021403D69D4525310B4514500145251400B45149400B45252D001452514
          00B4514500145251400514514005145140051451400514518A0028A28A008E62
          170C4E00EB4D5E3951B81A9B00F6A3140CC4F147876D3C57E1ED474ABF4DD697
          B03C12AEE232AC3079041EFD8D7E0BFED51F092FBE0A7C62F11E8F79118AD2FE
          F6E2FEC49C7FC7BC9712AC5FC4C4F119E49CFAD7EFFCC5B66107278CF615F177
          FC1487F671FF0085A9F0CFFE12AD2630FAD68844D72EAA5B75AC30DCC8EB81D0
          EE71CD4D86A47E3947F20D8C72C3A1F6A71A59A27B6BA96378CC4DB89DADD452
          566D1A2770A28A5A56284A052D25200A28A5A004A28A5A004A28A28016929692
          800A28A5A004A5A28A68028A28AA00A7451BC92288FF00D676A657A4FECE7E13
          1E37F8CDE1BD14A7986EA49405F5C43237FECB42DC4F63F767E09F8513C19F0D
          746D3F6ED091097193D5803EA7D6B97FDAD3E2AC1F09FE06F89F53770B793E9F
          730D9E7BCDE4BB2FF091FC3DF8AF5AD2E016BA659C00602428BF9015F961FF00
          0558F8DBFDBFE28D37C03653892CAC4C5A8334647DF2B346CA4F5EFD3A553665
          6B9F03EBBABBF88B5ED535ABD7C3DF5DCB7720C7591D8B9E807A9ED8AA582096
          7E379DD18F55A08E318E3AD1E9ED50D9AAD028A28A918B494B49400B494B4940
          0514B494005148772C524B10CAE3F763AF3DE96402DFECE07CD3CAE15D87445F
          522AC0D2F0DE8771E2CF10691A45AA937DA8DF4361127193E638553D40EAC3B8
          FAD7EEF7EC8FF0720F82DF05F43D21232B79756B05D5F649E2E3C8457EACC3F8
          7B1C57E7F7FC131BF66F3E32F194DF10B55B573A1E98ED15A1604037D14B6D32
          B67A11B49F96BF5A114084670B9E540E31ED55621B278C6D5C53E991E760DDD7
          BD3EACC828A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A00
          4A3B52D250014514500145145002D252D2500028A05140051451400B494B4940
          11CC4AA123903A81D71ED54B54D32DB5BD2AEF4FBB883D9DDC0F0CB1B28C9565
          2AD9CF1D09AD1C647349B41EC3A62803F10FF6F5FD9BAF3E09FC55BED46D20DD
          E1FD62596F60922462900795C2464EC55070BD066BE5CAFDFF00FDA83E04691F
          1D7E196A1A45E5A42D7D1219ADAE3CA432AB2AB9550CC8C40DC7A0AFC22F887E
          02D4FE18F8A751D075C864B696CA5F2A4765652C700FCA580C8E476A891AC763
          9EA299868DF67257B16EB4FA92C2929692A58052D145201281451400514B4940
          0514B4500251451400514B453402514B4D9092A1070490735402D7D73FF04CCF
          04B788FF0068AD2F5831799068D26E9095240F32DEE1467823A8EF8AF918E643
          24006189186EF5FA63FF000483F078F27C73AF4F08F2EE52C7ECEE57A6D7BB46
          C123F91A109EC7E827C4BF1DD9FC36F03EB3E24BF758ACB4DB733BB315500020
          7562077F5AFE7E7E2C78DEEFE2178FF5DD6AEE669C4F7B3985D893FBAF318A00
          493C60F638AFD31FF82A77C70FF8477C0B65E08D3AEDD2F3536921BF8239081E
          5322B26E0AE38FF78115F93C18BB654931818CB75DDDE9B3342D1452D4334425
          14B494861452D25001452D25001452D1400C691FCA2235C9FE14C7F4AEE7E0D7
          C2CD53E2DF8FF4AF0AE9703DD25FCF1C3717288CE215760092CAA76E09EB8AE2
          A18A5BD509047234CBD122526493D940E4D7EBEFFC13A3F6548BE18F8493C5DA
          F59447C417E0AC71CD129F29372BA3AEE8C32BFBE7E9564367D37F04FE1769FF
          00067E1C687E1BD3AD95638ADE1FB4EC5196B811223C870ABD760E48CFAD7A0A
          82721B1EDF4A930076A5C0F4AD119360BD066969052D3012968A2800A28A2800
          A28A28012968A2800A29296800A28A2800A28A2800A4A28A0028A28A0028A28A
          0033451450014668A2800A28A2800CD19A5A4A0028268EB45003640196BE12FF
          0082887EC811FC4CF0FCBE31F0FD9C675BB523CE855540BADD22E5DCF525541C
          57DDAFF77AE2AACE866470CB98882A533F781FE550CA4EC7F35B2C53432B4770
          AD1EDC6CDDC337AE476A4AFBDFFE0A1DFB1B0F04DFB78FBC256CABA45CE5AE2C
          54AAADAE3ECF0A619A42CFB9998F4E2BE076611348879318058FA66A1E86AB50
          A05202000D9DD2B7061EC8BD9B3DFE94B4B729AB0514514584145145200A28A2
          8016928A2800A28A28016928A29A0169243888E3EF678A334AA373E01C1C6734
          C060661E5B81F3F35FB4DFF04E0F0841E0DFD96B41D46E185BC97A2E04B2F03E
          E5F5C8193F8D7E2F40E774640DE6561B474DBCD7EBFF00ED27E328FF00662FD8
          F6D3C256B21B5D4EF1275B39101250ADEA4AF8E187497B9A7B099F9C9FB5B7C6
          6B8F8D9F17F54D6B79F2C6CB75424E0796BB3233F4AF18DE1FEE2EC8C7057A7C
          DDCD2CF726E2EE795BEF13BF3EE4F26918E1C29396C67349B2520A2834522901
          A28CD19A430A28CD04D002D25140E0D03B052D31A4512796ADBBCCE4B631E5E3
          B7BE6BDE3F64AFD98756FDA3BC7CFA6C64C3A4D910350BACA1F237C53347852E
          A5F73458E3A77AAB12D9ECDFF04F2FD9167F899E2E8FC73E24B40342B16592DE
          D640192620C91B82A467A8078AFD76821B6D3ED6DEDA18C4512011A05180A00C
          0ACDF05F82748F00F87AD745D0EC92C34FB7CEC811890093963C9279249EB5BC
          D1AB821803918357CA62C55E839CF1D6949C522A8400018006053AA913612969
          29698C2928A5A0028A28A0028A28A0028A28A0028A28A0028A4A280168A28A00
          28A292800A29692800A28A2800A28A3BD00145145001451450014518A2800A28
          145002300CA41E950321890346BBB6F0A33DAAC119047AD352258D703A7BD203
          3753D12C75BB6BCB4BA8BCF82E7679C9B9973B482BC839EA3B57E387EDB7FB17
          EA1F02B589BC4BE18B76B8F084DCB15E05BED44DC49924676CBB1EDC7D2BF679
          AD97E52B90CB9C1AC6F13786B4BF1A68B73A66AF6AB71A7CCBB5D4FA641EBF50
          2A1A2D3B1FCDD6CDA15827968C7A67393EB5257D7BFB677EC3BABFC12D66F7C4
          DA04125F786EE09793CB566108C33B12CDD8715F2088D9776E95738DDB71F747
          BD49ADEE2D14C467725761423A31E8E3FBC3DA9D4C05A2928A96014B49452016
          8A4A280168A4A280168A4A29A016931860C4E17A6696A3B85DF0ED6FF57B8310
          3AE6A80F44F809E0B7F197C51D334244321BCF3240071811C6CE7B8F4F5AF7EF
          F82977C688BE227C729FC3365389F47F0F153048060379F6B6CEDD54370CA7A9
          3F85799FEC9BE29B5F86BF1013C7F7C57EC7A5249132B63ACD0C910E4F1D5857
          8A6A5A8DC6AF74D2DEC866BBE3CC94F56E001FA0149815B76F8A551F7D970295
          40650E7EF01B69471207FE214D0A0313DCD480B4B494B400945141E9400B4869
          859B34EC9DA4D002F5A3079C72692405363160108193E95EB7FB3BFECE1E27FD
          A03C551596916D249A5A4A3ED17A91968D14152C848E41DAD9CD5A426C87F679
          FD9FFC43F1FF00C6B6DA2E876CD144BBBED97836B88C852D82A5D4F201E86BF7
          13E08FC18F0FFC0CF035B786742B6F26CEDC1064F3246F33323BF4766230643D
          EB2FE017C04D0BE007832DF46D1AD41B8655F3A624B3311919C9E7A1AF5503CA
          68A31C839CD696336C9C74A6B75A7518A6400E94B45140086968A4A005A4A5A2
          800A28A2800A28A2800A28A2800A28A28012968A2800A28A2800A4C52D250014
          52D2500145145002D251450014514500145145002D251466800028A0519A0028
          A28A004909084A8C9A832271B54AEDFE251D6A79137A15DC573DD4E0D34408A7
          2A029EFB4633480C9F11786B4CF15E8F75A6EAF6705E584D1B23A4F1AB8C1183
          F7811D2BF2BFF6CDFF00827BEA1E0FBABFF197C3FB49F50D2646792E34C8D249
          EE2327CE95DD523882AC402A28E782715FACCD16558677646307A554BBB282FE
          CA68A7B78EE216468DE291032BAE305483D411C62A5A2E2EC7F363796735ACD2
          58DDC72D9DCC4E7CC86605248D8705083C8C1ED51D7EB77ED6FF00F04EAD1FE2
          54775E27F045BDB691AE10D34B6912456F0C84991DBE58E12C5B2540E6BF2E3C
          7BF0D7C47F0D75C974AD7F4CB8B0B88C95F326864489B1FDD6651914ACCAE647
          314537255F63100FF7F3F28FA9A76E50D8C337FB6BCAFE752D58A4EE14518656
          E46E5F54E68FA67F1A91851451400514514EC0145145080293196F9B84C53A9B
          22F991ECCE0641C8EB5405983559ED345BAB7DE56CEE4A33A02472A78F6EB55D
          80595D0FDF18C9F5A4740F807941FC1FC3F9529E58B1E58F534980514B454809
          4514BF8818F5EF4009452070E372A3AA8FE075C3FE548EC40DCA5581ED9E47D6
          9D8052BCD382A953BC909DC8E38AB1A6E9D77AD5F476DA7595D5F4D21C2C36D1
          192427FDD5C9AFBEBF648FF826D5FF008B2E34FF0012FC435FB2E991C8B347A7
          21C34D8653B658A68482A54904679A1226E8F0AFD963F633F177C7FD7ADA5B9D
          3AE34CF08A3AC92EA1776F344B3461A2DC914BE5B29768E4257E84F4AFD87F83
          1F05BC31F057C2B67A0E816296C90C488F3C889E7CA5542EE2C154B6428C935D
          6F83BC0FA3780B41B6D1B43D3EDB4ED3E0550B15B40912E555541DA800CE140C
          E3B56D9850B0620160319239AD919B632350AA421DC4776E6910E06091E6FBD4
          A6318E3E5FA506305B76307D6A891D4B45148028A28A0028A4CD19A005A29296
          800A28A28012968A2800A28A28012968A2800A28A2800A28A280133451450014
          514500068A5A4A0028EF4B494000E94514500145145001452D250014514B4009
          DCD2D252D0014514500231DAA4D44579528719392B9A95812080707D698215EB
          FC58FBD40113C8A24DA0B2B75E0706BCA7E35FECDBE0AF8EFA44D6BAEE8F6AD7
          8DF7751F215E68CE738527D715EB8E85936EEC7A9F5A48E2F28601F97B2FA500
          7E2BFED27FF04F4F187C1B8EE2EB4647D7F40C8D933BAB4E46631CC683FBCE7F
          019AF93EE6DA5D357CBBA8A6B36FF9E0C8547EBF9D7F4B062C06DA76B1EAD5F3
          07C75FD82BE1C7C6281EE52CE2D0753C7CB7F14724CC0E147DD3201D171F8D44
          95CB8B3F10637774DA87CBCFF0E719A304707AD7D4DF1D3FE09E7F11BE144936
          A50D98D77428F2C35292E2DE16450327F77E696E057CBB77697167732C12C456
          489CA3027B8383FCAA6C5DC8E8A679C80EC27127F769E197904E1C76A2D61A16
          929D1C33B02CD1855F5DC2A26936A062383D28192514992B1EE61827B50338E4
          5002D14535C945DC47CB9009A005A5A0297B9F2D394E7E6FFEB520CB74E68105
          143E53EF71499CA165E428C9F6145842D054B740091CFCC6903A98C3E4ED2719
          033CD7B37C1AFD92FE217C7192093C3FA42CFA6BE0B5D35D4119504039DAEEA4
          F0734582E78DF9AD39DB1EF7B91FC4C31F91AF67F819FB2978DFE36EA30A68DA
          498AD5C9F3A7BC261CF126DC16183CC647E55FA19F027FE098BE13F06436D7BE
          3A9C789EEC0C9B2B880C62338618DF1CC73D41FC2BED8D0FC3D63E19D3A0D3B4
          CB65B4B18B3B2142485C92C7A927A9269D84D9F35FECDDFB057827E06C31DEDE
          5B45AFEB879FB55F4285E220920AB2FB1C7E15F4EDB98A375B78814F2D470060
          63A62ACBC6AE30DCE29369C81BB201A2C67724A28A2B41051451400514514005
          1451400D2B9EF46DF7A5C7BD18F7A0000C52D20E296800A28A2800A28A2800A2
          8A2800A28A2800A28A2800A28A2800A4A051400514B45002514668CD002D2514
          5001DA8A28A0028A28A0028A28A0028A28A002969296800A28A2800A28A2800A
          28A2800AA8B32441509F29CFF09E6ADD45E5104608DA3D473498C42A187CFC9E
          C2BCABE2CFECCFF0F7E36D9CA9E2AD0CEA7260AAC82F2E21F2CE180388E45CE3
          7B7E75EB0C9BB83D280985DBDA9582E7E6EFC52FF824A59DD79F77E0AF13A695
          6E1894D3BEC324E40CB103CC92E3D36AFE19AF957E207FC13F3E31F83E498DBF
          86EE359B188E16E124B7883AFAE0CA48AFDCC11ED185E01EB50CB671CEBB6440
          EA3A02293452763F9BCF13F80F57F095C18759B36D36E17830BB2B9EDDD49F51
          F9D65847E1DA12201D0EEFCEBFA45BEF06E8BA9C6C975A4D94A1BA96B7427F3C
          7B5784FC72FD977E1FDDF8235DD4BFB20C778238C868E42AA3E741D07B54D8BE
          647E17A11BCC8E729DA91777258632723E95735A8520D6F50810621599D1173D
          30C4554DCCC06EE71C71E948A169A63F35B6ECDC40CE73D29D4D271C8FA502B8
          45219E37696711AAF6299A9B4CD2E4D6A58ED6D2D4CCFCE30F8DDDFBFD2BF52B
          FE09DFFB3E7827C6FF000ABFB5F56D31AE6EF6C677190E396941E3F015F7568D
          F0EBC3BA14090D9E8D6488B9E5ADD18F527AE3DCD5244B67E18F82BF62EF8C1E
          349227D23C25702D1CFF00C7C09EDC803D706406BE9FF867FF000497D6B58920
          B9F1678916CD176BC962F6192DC8CAEF8EE063B8CD7EA6DAE9B6D64088208E21
          E8AA00A9F660E475E95445CF9BFE117EC2FF000A3E103DB5CD8E866E35C89558
          DD0BDBA5DCC36127634CCA32C80D7D071AAC10C51AAFD9B6285553F371578A82
          3A0CE319A6F92073DFDE810D8F3B7EF6E3EB8A11DD1D55BE6CF7E94A61DC30C7
          F2E29CA9B780781D2A84C75028C518E68245A28A282828A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0029052D20E940051DE9692800345068A0028A28EF4005140A334005145140
          0514514000A28145001DE969296800A28A2800A28A2800A28A2800A28A2800A2
          8A2800A28A28012B8AF8CDFF0024CF5EFF00AE49FF00A316BB6AE27E337FC933
          D7BFEB927FE8C5A96347F3C5AFFF00C8C3A87FD7D49FFA11AA23BD5ED7FF00E4
          61D43FEBEA4FFD08D511DEB366A8291FA7E34B9A47E9F8D0819FB31FF04C0FF9
          2183FDC8BFF439ABEC85EB5F1BFF00C1303FE4860FF722FF00D0E6AFB217AD68
          8CD8EA28A2A890A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A2
          8A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A2
          8A280128ED451400514B494005145140051DE8A3BD0014514500145145001451
          45001451450014B494B4005145140051451400514514005145140051494B4005
          14525002D713F19BFE499EBDFF005C93FF00462D76D5C4FC67E3E19EBDFF005C
          93FF00462D4B1A3F9E2D7FFE461D43FEBEA4FF00D08D511DEAF6BE7FE2A1D40F
          FD3D49FF00A11AA23BD66CD50B4D7E94B4D6E94203F667FE0981FF0024307FB9
          17FE87357D90BD6BE37FF82607FC90C1FEE45FFA1CD5F63AF5AD119B1F451455
          1214514500145145001494B45001451450014514500145149400B45145001451
          4500145145001451450014514500145145001451450014514500145145001494
          51400514514005141A2801693BD1450014514500145145002D251450014B4828
          A0029693BD2D0014514500145145001451450014514500145145001451450015
          C47C68FF009265AF7FD724FF00D18B5DBD711F19FF00E4996BDFF5C93FF46254
          B1A3F9E2D7FF00E460D43FEBE64FFD08D521DEAEEBFF00F2306A1FF5F327FE84
          6A90EF59B3542D35FA53A9ADC8FC6840CFD98FF82607FC90C1FEE45FFA1CD5F6
          42F5AF8DFF00E09803FE2C58FF00722FFD0E6AFB21460D688CD8EA28A2A890A2
          8A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A2
          8A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A4A5A4A005
          A4A5A4A000D18A28A00314639A28A0028A28A0028A28A0028A5A4A0028A28A00
          2969296800A28A2800A28A2800A28A2800A28A4C8A005A293345002D252D1400
          5713F19BFE499EBDFF005C93FF00462D76D5C4FC66FF009267AF7FD724FF00D1
          8B52C68FE78B5FFF00918750FF00AFA93FF42354477ABDAFFF00C8C3A87FD7D4
          9FFA11AA23BD66CD505068A0F6A101FB33FF0004C0FF009217FF00018BFF0043
          9ABEC8AF8DBFE0981FF242C7FB917FE87357D915A193168A28AA105145140051
          4514005145140051451400514514005145140051451400514514005145140051
          4514005145140051451400514514005145140051451400525145001451450014
          5068A0028A28A0028A28A0028A28A0028A28A0028A28A002969296800A28A280
          0A28A2800A28A2800A8EA4A6500253C74A6D3874A005A28A2800AE27E337FC93
          3D7BFEB927FE8C5AEDAB89F8CDFF0024CF5EFF00AE49FF00A316A58D1FCF16BF
          FF00230EA1FF005F527FE846A88ABDAFFF00C8C3A87FD7D49FFA11AA23BD66CD
          501A46E94B48DD2840CFD98FF82607FC90C1FEE45FFA1CD5F63AF5AF8E3FE098
          1FF24307FB917FE87357D90BD6B4466C75145154485145140051451400514514
          0051451400514514005145140051451400514514005145140051451400514514
          00514514005145140051494B40051451400525145002D2514500145068A0028E
          F4514005140A2800A28A3BD001451477A0005145140077A5A41D696800A28A28
          00A28A2800A28A2800A29296800A28A2800A28A2800AE27E337FC933D7BFEB92
          7FE8C5AED6B8AF8CDFF24CF5DFFAE49FFA316A58D1FCF16BFF00F230EA1FF5F5
          27FE846A88EF57B5FF00F918750FFAFA93FF0042354477ACD9AA0A47E94EA6BF
          4FC6840CFD98FF0082607FC90C1FEE45FF00A1CD5F642F5AF8DFFE0981FF0024
          307FB917FE87357D90BD6B4466C7514515448514514005145140051451400514
          5140051451400514514005145140051451400514514005145140051451400514
          514005145140051451400514514009452D25001452D25002D25145002D251450
          0145028A0028A28A005A4A28A00296928A002969296800A28A2800A28A2800A4
          A5A2800A28A2800A28A2800A4A5A2800AE27E337FC933D7BFEB927FE8C5AEDAB
          89F8CDFF0024CF5EFF00AE49FF00A316A58D1FCF16BFFF00230EA1FF005F527F
          E846A88EF57B5FFF00918750FF00AFA93FF42354477ACD9AA1690F6A283DA840
          CFD98FF82607FC90B1FEEC5FFA1CD5F6457C71FF0004C0FF009217FF00018BFF
          00439ABEC8AD0C98514515420A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A4A5A28
          00A28A2800A28A280128A5A4A0028CD14500145068A005A4A28EF4005140A280
          0A28A28016928A2800145028A0029693BD2D0014514500145145001451450014
          514500145145001451450025715F19BFE499EBDFF5C93FF462D76D5C4FC66FF9
          269AF7FD724FFD18B52C68FE78B5FF00F918750FFAFA93FF0042354477ABDAFF
          00FC8C3A87FD7D49FF00A11AA23BD66CD50B4D6E07E34B48DD2840CFD98FF826
          07FC90B1FEE45FFA1CD5F6429C9AF8DFFE0981FF00242C7FB917FE87357D90BD
          6B4466C751451544851451400514514005145140051451400514514005145140
          0514514005145140051451400514514005145140051451400514514005145250
          02D14514009452D25002D2514B400868A28A0028EF4514000A28A2800A28A280
          0A28A2800145145001DE969296800A28A2800A28A2800A28A2800A28A2800A28
          A2800A28A4A005AE27E337FC933D7BFEB927FE8C5AEDAB89F8CDFF0024CF5EFF
          00AE49FF00A316A58D1FCF16BFFF00230EA1FF005F527FE846A88EF57B5FFF00
          918750FF00AFA93FF423544566CD50523F4FC69691FA5080FD98FF0082607FC9
          0B1FEE45FF00A1CD5F642F5AF8DFFE0981FF0024307FB917FE87357D8E9D6B44
          66C7D14515448514514005145140051451400514514005145140051451400514
          514005145140051451400514514005145140051451400514525002D145140051
          4514009452D25001452D2500145145001452D250014514500145145001452D25
          001451450014B494B40051451400514514005145140051451400514514005145
          14005713F19BFE49A6BDFF005C93FF00462D76D5C4FC66FF009267AF7FD724FF
          00D18B52C68FE78B5FFF00918750FF00AFA93FF42354477ABDAFFF00C8C3A87F
          D7D49FFA11AA23BD66CD5052374A5A46E94203F663FE0981FF0024307FB917FE
          87357D90BD6BE37FF82607FC90B1FEE45FFA1CD5F642F5AD119B1D4514551214
          514500145145001494B450014514500145145001451450014514500145145001
          4514500145145001451450014514500145145001451450014514500251DA8A28
          00A28A2800A28A314007E3477A28A0005145140094BDE8A2800A3BD145001451
          450014B49450014B4945002D14525001452D2500149BA969B400BBA96994F1D2
          800A28A28016B89F8CDFF24CF5DFFAE49FFA316BB6AE27E337FC933D7BFEB927
          FE8C5A96347F3C5AFF00FC8C3A87FD7D49FF00A11AA23BD5ED7FFE461D43FEBE
          A4FF00D08D511DEB366A85A6B74FC69691BA50819FB31FF04C0FF92163FDC8BF
          F439ABEC85EB5F1BFF00C1303FE4858FF722FF00D0E6AFB217AD688CD8EA28A2
          A890A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A
          2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280128A2
          8A0028A29680128A28C5001477A28A0028A28A0028A28A0028A28A0007145145
          0014B494B4005145140051451400514514005376D3A8A006EDA5A5A2800A28A4
          A005AE23E32927E1A6BC31FF002C93FF00462D76F5C47C65DCDF0EB5A55E0796
          993FF6D16A58D1FCF1EBA57FE121D477B6C22E6424633FC46A88CF3918E78F71
          5735D1E6EBDAB9954876B89147FDF66A92B9703231B7E5ACD9AA1D4D38660BD3
          BD2D233E38032DD450819FB2FF00F04C027FE145A71C948B23D3E79ABEC8439C
          E783E95F1C7FC13115C7C0AB7931C3C71961E9F3CD5F62C2C241E6018DD5A233
          64B4514551214514500145145001451450014514500145145001451450014514
          5001451450014514500145145001451450014514500145145001451450014514
          5002514B482801692968A0043451466800A28A33CD00145028A0028A28EF4005
          14668A0028A28A002969296800A28A28012968A2800A28A2800A28A28012968A
          2800A619406C7534FAAF2128CCD8C9E8028EBF5A4C0904EACFB57E6F523B7D6B
          E63FDB9FF68DD07E11FC2CD4F4B7B859B5BBF8F6C70432C65E12AF137CEA5811
          956C8C5775FB42FED15E1CFD9E7C1771AAEAF750B6A6DB4C5A7C0E8D34DFBC44
          6DB197566C090138E839AFC42F8CDF1AFC45F1DBC5F7DAD6BF7B31498478804D
          218D711A21C2BBB633B01EB525451C36A77E6FB559E7033E73965DA3A1273CD4
          2A49CE719F6A45DA83728E9D0914AAA533939CF349A37B0B481FCB9436DC8C63
          38A7531DB60CB0F90FCBF427A549363F4ABFE0983FB4A685A0595F780B5BBA4D
          3EEE5318B4B8B99638E12112677E59B27A81C0EA6BF4D37EC4C85381FC20735F
          CD7E8BA95FF86F538EE2C2FE7B4D420CF953413326411F3659483D0E38AFD82F
          D887F6DDB1F8DDA0DBE89E22BD86C7C556F9C2DC4823139692661FEB25676DA8
          8BDB8CFA55264B89F677DA6331F981814EEC0F029EAC1864739E45548E38F2CC
          AA4C6C3E68F1F2FD40AB10602E0671EFDBDAAD191251477A05326E2D252D1414
          2514B45001494B4500145145001451450014514500252D1450014514500252D1
          45002514B45002514B4500252D14500252D145001451450025028A2801370A37
          5251400EEA28A074A28002C0526E1487AD19A0070E68A45E94B40084E28DC286
          A6D003C1CD148BD6968001451450014B494B40051451400514525002D1452500
          2D26E00E3BD2D57DC080CCA165F40734012ACA1B38CF14A1C31C0A85C98C8769
          485EEB8CD5792F61B25965918471A299581E817A96FF00EB5005C13A9DDDB69C
          73C5782FED35FB58F867F67EF0F4CF3DCA5CEB522E21B65F9C2F3B7E6DA72A41
          AF0AFDAEFF00E0A29A47C3D92FFC2BE0A3FDA9E208CBC724EDE6406D5D4C91B1
          05A32ADB5954F5E6BF2C3C7FF10759F891E23B9D6BC4DA849A9EA174E6596494
          005989EBF2802A65A151573A3F8DBF1CFC51F1DBC552EB1AFDFCF3B924DB40D2
          B3AD982AA18479E81B6026BCEF799573B0283D852C449BA3263647DB07DA80DB
          867AD45CD52B0633F2E30BED4A33DF9A28A2E55C5A6C83CC8FCB3F74906968A0
          436452AEA10EE03FE5A37DE15A7E1DF116A9E14D6ADB55D16F66D2B54809315C
          DB3946C952A72DDB8247E359D4364C6CB8DE87EF46780D480FD76FD8C3F6FDD3
          FE2A5B5BF873C6138D3B5D8F0A93E58A4C4B10017738E82BEE3B59E39A249236
          468E400AB2364367A57F35769752DA343776F70D1CB0B6E8A10BC237A83EF5F7
          D7EC9FFF000524B9F09DCE9FE15F88733DE588F2E38752937334209450024711
          CED50C793CD52666D1FABED2AA9C75EDC538302702B9BF06F8BF4AF1E787ACF5
          8D12E84F61751A4EB2ED2A58322B0CAB0046430ED5BB6EE0BB84F9941E4F4C1F
          4ABB99D8B145145300A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A4A28A
          006E0FA51834EA28001D28A28A00420E693069D450003A5145140087AD260FA5
          3A8A0045CD2D1450014B49450014B4945002D14945000485193D280C18641A6C
          9C46D82178EA6A3DE42024EE27F8874A4D8C9B228DC319ED5038253737CD8E72
          3B545737D0DA5A9B895C0880CB49D00A5702ED564C7DAE424FA607A57CE7F167
          F6EAF859F0B647862D72D759D501E6CEDEE36B8FBBD88FEEB67F0AFCFF00F8E9
          FF00052BF1C7C4A826B1F0C15D0B48946D7B69E18A4948C2F470323E6527E869
          36528DCFD1EF8E7FB5C780FE02E977536A9A8472EACA84A58912A9738C81B846
          C066BF2F3F699FDBEBC69F1E92E34AB198E89E1866656B02905C79CA44884F98
          61575DC8E075E31EB5F326AFAC5DEB57AF757F772BBB9CBACCE5B3EB8F4AA7C7
          F0F4ED4B9995CA84259F7AB7FAA6258A7BFAE688D18215126C55E1176E78A5A2
          9377292B09B0CA80CB2648ED8A538CFCABB47A75A28A9B157168A4A29885A292
          96980941008CB0DE83AC7D377E3DA8A5A4046CBBA4DCC374DFC3374DBF877A7A
          B3C69B11B0B9DC78EA7D6968A047AB7C04FDA53C63FB3DEB82FF00C397A62B47
          7CDCD9086163302D197F9E48DCAE446A38E9D6BF52BF673FF828B7827E2C5BDA
          69DE219D3C3FAFBA2E6DDDA49CBB6064E521551C9C57E2FD3A2B896D9C490C8D
          138FE253820555C97147F4AF6D7B0DE5AA5C42FBE171957C1E6A6240207735F8
          43F023F6DDF883F03B6DBD86A0B79A20E1A29A14918F0C0619F3DDABF443E0BF
          FC14CBE1D78FA1820F125CC5E11B86CE65D46E176B72E780ABD82AFF00DF42AA
          E6763ECD5915F3839C522CAAC480724561F87BC59A3F8C34F5BED23528350B36
          E9340720F38FE75B2594C791CAF42453B85897228DC0D440809F2FCC2900DE46
          54AD30B136451914DA2810FA29076A280168A4A280168A4A280168A4A280168A
          4A280168A4A280168A4A280168A4A280168A4A280168A4FC28A0028A5A4A0028
          A28A0028CD145001452D250014514500145145001452D25001451450014035E4
          DFB4E7C79B5FD9CBE18B78BEEED64BB885E4569E5C7179872E1B071BD3FBBEB5
          F106B9FF000578BC058691E1EB427B7DB6C5C7FE837352D8D2B9FA6FBD776091
          9F4A5C8033DABF203C43FF000568F8A7A82C90DAE87E14B68DB18952DEE9255E
          87822E7DBF2AF1BF17FEDD1F17FC592337FC257A9E920FF0E93A95E420703FE9
          B1F4FD4D2B8F94FDBDF107C4BF09785E390EB1E25D274B0832C6F2F238C28F7D
          C4578AFC45FDBD7E11FC3FB6765F12E9FE2291413E4E8DA85B4AE786E30641FD
          DC7FC0857E2CEB5F16BC6FE26766D5BC61AE6A41BEF457DA9CF2871E84339CD7
          2C7CCBB9DE695B2C73D4FE34AE5247E937C51FF82B64B39961F0268B25A60150
          DAC5B47203CB7F726F4DBFAD7C7FF143F6BAF89BF166E5E6D435E934B662498F
          4B9A6B68BAE7EE873E95E2C99F35837BD38D171D896EAEEE6FA7335E5C497570
          7ACD239627F13CF4A88ED9797057D93834514AE340A0A72DB5E3FEE9E5A8383C
          8181D81A28A450514514C028A28A0028A5A4A40145145300A28A2800A28A2800
          A3E6FE1DB9EFB876A28A0066CDE773FF00C7B77897873E9ED5246EDE60920DB1
          C6BF75661F38A4CD19A7722C77BF0FFE3BF8E3E1D5E25C693E21D43721CAC171
          772B41DFF80381DEBEB8F85BFF00055AF15E87F6687C6BA741A8D9C4C377F64D
          A01232823BBCBD700FE35F0551F97E345C2C7ED37C34FF008293FC2DF1D2A0BE
          B96F0D17C0CEAD736D0019DBFF004D4FF78FFDF26BDEBC35F1ABE1EF8BD637D1
          FC6BA26A05F184B6D4A290E4E38F958FA8AFE77990E324FCBEAB5B7A178DFC4B
          E1E03FB0FC45A8E97B79CDB5F49091F4D8C39E07E54EE2B1FD20453C730CC6EA
          E3D54E69E1831C03935F80DE14FDAFFE2C7848831F8EFC47A963F8751D62EE55
          3FF91457B2785FFE0AA1F17BC3B1853A7F86F51C7F16A297929EFF00F4F23D7F
          4145C2C7ECBEE18A4DE38E473C0F7AFCB7D13FE0AEDE23DA4EB5E1DD1CC7DFFB
          36CA627FF1EB9FA57D41FB25FEDAFA67ED39E21D5747B5D3A7B49EC6D45C9325
          B08C0CB85FF9EAFEBE956667D554500100034500145145001473451400514514
          005145140051CD145001451476A0028E68A2800E68A3F3A2800A29692800A28A
          5A004A314514005145140051451400514514005145140051451401F1D7FC1563
          1FF0CAAF9665FF0089E59F2BD7A495F8C4157CCE1D9BFDEAFD9EFF0082AB83FF
          000CAAF8C9FF0089E59F4FA495F8CACAE5FEEB7E5512348EC35F2AE310C6DFEF
          526D75F988541E88695A37DDF75BF2A363FF0075BF2A91881B710762923B9EB4
          B87CE73C7A668D8DFDD6FCA8D8FF00DD6FCA9587702C3D39A28D8FFDD6FCA8D8
          DFDD6FCA958770A28D8FFDD6FCA97CA93D1BF2A760B89452F9527A37E549B1FF
          00BADF9530B8B4946C6FEEB7E546C6FEEB7E5405C29693637F75BF2A363FF75B
          F2A02E2D251B1FFBADF951B1FF00BADF9520B85146C7FEEB7E546C6FEEB7E54C
          570A5A4D8DFDD6FCA9446E7A061F85017128A5F2A4FF006BF2A0C720EA18FE14
          0EE25068D8FF00DD6FCA8D8FFDD6FCA905C28A3637F75BF2A3637F75BF2A5615
          C28C0246EC85EF46C7FEEB7E546C7FEEB7E54582E296D9C28DE9E8D4D3F3F31C
          6887B914BB1FFBADF951B1FF00BADF9550EE3546173D4FBD202D21C045FC69FB
          1FFBADF951B1FF00BADF9502B86405FDC9C29EBDABEF9FF8240E17E3078D7248
          2DA24607D7ED095F02C9196B78B60684B921B009AFBEFF00E09096EFFF000B8B
          C6A194BA47A1C6C85B8F9BCF4AD4C4FD660300668A064819E28A0028A28A0028
          C51450014514500145145001451450014514500145145001C5147345002D252D
          25001451450014668A2800A28A2800A28A2800A28A2800A28A28003451462803
          03C6DE04D0FE22688748F10D8FF6869FE62CDE4F9AF17CEB9C1CA303DCF7AF3D
          FF00864BF8545BFE455FFCA8DDFF00F1DAF61A00A96AE34EC7901FD92BE157FD
          0ABFF951BBFF00E3B4DFF864BF857FF42AFF00E546EFFF008ED7B0D14AC17678
          F7FC3257C2BFFA157FF2A377FF00C768FF00864BF857FF0042AFFE546EFF00F8
          ED7B0D14582ECF1EFF00864BF855FF0042AFFE546EBFF8ED1FF0C97F0ABFE855
          FF00CA8DD7FF001DAF61A0D160BB3C7BFE192FE15FFD0ABFF951BBFF00E3B47F
          C3247C28FF00A15BFF002A377FFC76BD868C0A2C173C77FE1923E147FD0ADFF9
          51BBFF00E3B4A3F64AF855FF0042AFFE546EFF00F8ED7B08145160B9E3DFF0C9
          7F0AFF00E855FF00CA8DD7FF001DA3FE192FE15FFD0ABFF951BAFF00E3B5EC34
          5160BB3C7BFE192FE157FD0ABFF951BAFF00E3B47FC325FC2BFF00A157FF002A
          377FFC76BD868A2C17678F7FC325FC2BFF00A157FF002A375FFC768FF864BF85
          5FF42AFF00E546EBFF008ED7B0D14582ECF1EFF864BF857FF42AFF00E546EFFF
          008ED1FF000C97F0AFFE855FFCA8DD7FF1DAF61A28B05D9E3DFF000C97F0AFFE
          855FFCA8DD7FF1DA3FE1927E149EBE15FF00CA8DDFFF001DAF61A28B05D9E3BF
          F0C91F0A3FE856FF00CA8DDFFF001DA5FF008649F852BD3C2DFF00951BBFFE3B
          5EC38145160B9E3DFF000C95F0ABFE855FFCA8DDFF00F1DA3FE192FE15FF00D0
          ABFF00951BAFFE3B5EC345160BB3C7BFE192FE15FF00D0ABFF00951BBFFE3B47
          FC325FC2AFFA157FF2A375FF00C76BD868A2C17678F7FC325FC2AFFA157FF2A3
          77FF00C768FF00864BF855FF0042AFFE546EBFF8ED7B0D14582ECF1EFF00864B
          F857FF0042AFFE546EFF00F8ED1FF0C97F0AFF00E855FF00CA8DDFFF001DAF61
          A28B05D9E3DFF0C97F0AFF00E855FF00CA8DD7FF001DA3FE192FE1567FE455FF
          00CA8DDFFF001DAF61A28B05D9E35FF0C99F0ADA491BFE115DE8C00C7F68DD0F
          FDAB5D3781FE09F833E196A7717DE1CD23FB36E6EA21039FB4CD2E541CE3E776
          1D4577F81460558845180052D14500145145001451DE8A0028A28A0028A28A00
          28A28A0028ED45140051451FE7AD001F8D147F9EB450018A28A2800A28A2800C
          51451DA800A28A2800A28A2800A28A2800C514514005145140051451400B4945
          2D002514514005141A0D002D252D250014B494B4005251450014514500145145
          0014514500145145001451450014514500145145001451450014514500145145
          0014514500145145001451450014628A2800A28A2800A28A2800A28A2800A28A
          2800A28A2800FF003D68A28A005A4A28A0028A28A00334668A2800CD19A28A00
          281451400500D1450019A28A280034668A2800A28A2800A28A2800A28A2800CD
          145140051451400514628A0028A28A0028A28A00334668A2800A28A2800A28A2
          800A28A2800A28A2800A28A2800A28A2800CD145140051451400514514005145
          1400514514005145140051451400514514005145140051451400519A28A003FC
          F4A28E3D28A005A4A28A00051451400B45145001494514005028A28012945145
          002D277A28A000D14514000A5A28A0028A28A0028A28A004A0F4A28A005A28A2
          801074A5A28A00293BD145002D14514005251450018A5A28A004EF4B45140094
          B4514005145140051451400945145002D14514005145140052628A280168A28A
          002928A28016931451400B451450014514500149451400B487A5145002D2628A
          2800C51451401FFFD9}
        HightQuality = False
        Transparent = False
        TransparentColor = clWhite
      end
    end
  end
  object frxrptSETA: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42018.457478530100000000
    ReportOptions.LastChange = 42692.593219710640000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '                                                                ' +
        '  '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 840
    Top = 492
    Datasets = <>
    Variables = <
      item
        Name = ' Variaves Padrao'
        Value = Null
      end
      item
        Name = 'QtdVolume'
        Value = Null
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelEtiquetaSeta: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -19
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      PaperWidth = 100.000000000000000000
      PaperHeight = 40.000000000000000000
      PaperSize = 256
      Columns = 2
      ColumnWidth = 105.000000000000000000
      ColumnPositions.Strings = (
        '0'
        '105')
      Frame.Typ = []
      MirrorMode = []
      object Picture1: TfrxPictureView
        AllowVectorExport = True
        Left = 2.000000000000000000
        Top = 16.000000000000000000
        Width = 374.173470000000000000
        Height = 120.944960000000000000
        Frame.Typ = []
        Picture.Data = {
          0A54504E474F626A65637489504E470D0A1A0A0000000D494844520000018D00
          0000840802000000E3BDE0FA0000000467414D410000B18F0BFC610500000009
          7048597300000EC300000EC301C76FA864000003C74944415478DAEDDDD14EAC
          40144451F9FF8FD69B98B4C43BE33050C0E9EEB59E7C3675B6898EB07C7E7E7E
          0014B6E814509C4E01D5E914509D4E01D5E91449CBB27C7F615704E914312D52
          BFD81807E91431CF3AD5181BFBE814312F3BD5581D6FD12962B6776ACD027949
          A788D9D7A9C6147946A78839D8A9C626F945A7884975AA314EBEE91431F14EAD
          19EACC748A98533BD558EC84748A986B3AD598EE3C748A988B3BD5D8F0F0748A
          98BB3AB566CF43D229622A74AA31EC91E81431A53AD558F800748A989A9D6A4C
          BD5F3A454CF14EAD997D5F748A988E3AD5D87F17748A981E3BD53884CA748A98
          AE3BB5E628AAD1296286E954E33A8AD02962C6EB54E34CEEA553C40CDCA9C6BD
          DC42A78899A1536B6EE7323A45CC6C9D6A1CD1D9748A98693BD5B8A693E81431
          3AD538AB2C9D2246A71E7262C7E914313AF537B7B69B4E11A3531B39BA771916
          DC46B036D2292841B3FEA053508B60FD4FA7A028C16A740A3A3079B3740A7A32
          67B0740ABA3455B0740AFA3643B0740AC6316AB3740A063458B0740A463646B0
          740AA6D075B0740AA6D35DB3740AE6D54BB0740AA81E2C9D027ED40C964E018F
          D569964E012FDC1E2C9D02B6BA2B583A05EC7165B3740A38E48260E91490715E
          B0740A088B074BA78013459AA553C0158E044BA7804BED08964E01F7D81E2C9D
          02EEF777B3740A28E461B0740AA8681D2C9D024AFB172C9D02AAD329A03A9D02
          AAD329A034BF9F028AF2F73EA0289F9F028AF27974A022FFDF0714E579094051
          9E3F0554947A00B14E01619E8F0E14E57D334045D7BC6D54A780B75DFC02779D
          02B6BA384F8D4E012FDC95A746A780076E6FD39A4E013F4AE5A9D129A0689E1A
          9D8249156FD39A4EC15C3ACA53A35330851EF3D4E8140CABEB36ADE9148C6698
          3C353A0583182F4F8D4E41C7066ED39A4E417F26C953A353D08DD9F2D4E81494
          366D9BD6740A2A92A7359D8242E4E9219D829B69D34B8BEF1129CBE2C7DE1B9C
          DE763A458C4E6DE1E276D0296274EA195776904E11A353BF38AE149D2246A7BE
          B9A9389D2266E64EB9A353E914311376CAF95C43A78899A753AEE6623A45CCD8
          9D722937D2296286EC9403A940A78819A953EEA2149D22A6F74EB985B2748A98
          4E3BE504EAD32962FAEA94E57744A788E9A25306DF239D22A66CA78CBC773A45
          4CB54ED9F630748A98229D32E9F1E814313776CA8CC7A653C45CDF29EB9D844E
          117359A78C76363A45CCA99D32D499E914316774CA3EF9D02982829D324BD674
          8A98839D32459ED12962F675CA027949A78879AB5386C7763A45CCCB4E191BFB
          E81431CF3A65631CA45324AD53655AA4E814509D4E01D5E91450DD172F8E3620
          C779EF340000000049454E44AE426082}
        HightQuality = False
        Transparent = False
        TransparentColor = clWhite
      end
    end
  end
  object dsLOCALIZACAO_GEOGRAFICA: TDataSource
    AutoEdit = False
    DataSet = fdqryLOCALIZACAO_GEOGRAFICA
    Left = 264
    Top = 492
  end
  object fdqryLOCALIZACAO_GEOGRAFICA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_local_pedido.loc_pedido,'
      '    tb_local_pedido.loc_data_hora,'
      '    tb_local_pedido.loc_endereco,'
      '    tb_local_pedido.loc_longitude,'
      '    tb_local_pedido.loc_latitude'
      'from tb_local_pedido'
      'where '
      '   ('
      '      (tb_local_pedido.loc_empresa = :loc_empresa)'
      '   and '
      '      (tb_local_pedido.loc_pedido = :loc_pedido)'
      '   and '
      '      (tb_local_pedido.loc_vendedor = :loc_vendedor)'
      '   )')
    Left = 264
    Top = 446
    ParamData = <
      item
        Name = 'LOC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'LOC_PEDIDO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'LOC_VENDEDOR'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLOCALIZACAO_GEOGRAFICALOC_PEDIDO: TIntegerField
      DisplayLabel = 'C'#243'd. Pedido'
      FieldName = 'LOC_PEDIDO'
      Origin = 'LOC_PEDIDO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLOCALIZACAO_GEOGRAFICALOC_DATA_HORA: TSQLTimeStampField
      DisplayLabel = 'Data e Hora'
      FieldName = 'LOC_DATA_HORA'
      Origin = 'LOC_DATA_HORA'
    end
    object fdqryLOCALIZACAO_GEOGRAFICALOC_ENDERECO: TStringField
      DisplayLabel = 'Endere'#231'o'
      FieldName = 'LOC_ENDERECO'
      Origin = 'LOC_ENDERECO'
      Size = 100
    end
    object fdqryLOCALIZACAO_GEOGRAFICALOC_LONGITUDE: TStringField
      DisplayLabel = 'Longitude'
      FieldName = 'LOC_LONGITUDE'
      Origin = 'LOC_LONGITUDE'
    end
    object fdqryLOCALIZACAO_GEOGRAFICALOC_LATITUDE: TStringField
      DisplayLabel = 'Latitude'
      FieldName = 'LOC_LATITUDE'
      Origin = 'LOC_LATITUDE'
    end
  end
  object fdqryRelPedidoVendaEtiquetas: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_pedido_venda_item.pevi_pedido_venda,'
      '    tb_pedido_venda_item.pevi_produto,'
      
        '    coalesce(tb_pedido_venda.pev_cod_ped_cliente, 0) as pev_cod_' +
        'ped_cliente,'
      '    coalesce(tb_nota_fiscal.nf_numero, 0) as pev_nota_fiscal,'
      
        '    (tb_pedido_venda_item.pevi_quantidade * tb_produto.prd_volum' +
        'e) as pev_tot_etiq,'
      '    tb_pedido_venda_item.pevi_quantidade,'
      '    tb_pedido_venda_item.pevi_quantidade_etiqueta,'
      '    tb_pedido_venda_item.pevi_quantidade_etiqueta_cx,'
      '    tb_pedido_venda_item.pevi_fator_conversao,'
      '    tb_pedido_venda_item.pevi_volume,'
      '    tb_pedido_venda_item.pevi_volume_item,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cidade.cid_nome,'
      '    tb_estado.est_sigla,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_qtde_caixa,'
      '    tb_produto.prd_volume,'
      '    tb_produto.prd_fator_volume,'
      '    tb_pedido_venda.pev_dt_emissao,'
      
        '    coalesce(tb_colaborador.col_apelido, '#39'NAO IDENTIFICADO'#39') as ' +
        'col_apelido,'
      
        '    (select first 1 tb_prod_codigo_barras.prdc_cod_barras from t' +
        'b_prod_codigo_barras   '
      
        '        where (tb_prod_codigo_barras.prdc_empresa = :pevi_empres' +
        'a)                  '
      
        '           and (tb_prod_codigo_barras.prdc_produto = tb_pedido_v' +
        'enda_item.pevi_produto)'
      '           and (tb_prod_codigo_barras.prdc_principal =  '#39'S'#39')'
      '     ) as pevi_cod_barras,'
      '     tb_pedido_venda_item_grade.pevg_grade,'
      '     tb_pedido_venda_item_grade.pevg_quantidade,'
      '     tb_grade.gra_descricao'
      'from tb_pedido_venda_item'
      
        '   left outer join tb_pedido_venda on (tb_pedido_venda_item.pevi' +
        '_empresa = tb_pedido_venda.pev_empresa) and (tb_pedido_venda_ite' +
        'm.pevi_pedido_venda = tb_pedido_venda.pev_id)'
      
        '   left outer join tb_nota_fiscal on (tb_pedido_venda.pev_empres' +
        'a = tb_nota_fiscal.nf_empresa) and (tb_pedido_venda.pev_nota_fis' +
        'cal = tb_nota_fiscal.nf_id) and tb_nota_fiscal.nf_entrada_saida ' +
        '= '#39'S'#39
      
        '   left outer join tb_pedido_venda_item_grade on (tb_pedido_vend' +
        'a_item.pevi_empresa = tb_pedido_venda_item_grade.pevg_empresa) a' +
        'nd (tb_pedido_venda_item.pevi_pedido_venda = tb_pedido_venda_ite' +
        'm_grade.pevg_pedido_venda) and (tb_pedido_venda_item.pevi_sequen' +
        'cia = tb_pedido_venda_item_grade.pevg_pedido_venda_item)'
      
        '   left outer join tb_ordem_producao on (tb_pedido_venda_item.pe' +
        'vi_empresa = tb_ordem_producao.op_empresa) and (tb_pedido_venda_' +
        'item.pevi_pedido_venda = tb_ordem_producao.op_id_origem) and (tb' +
        '_pedido_venda_item.pevi_sequencia = tb_ordem_producao.op_seq_ori' +
        'gem)'
      
        '   left outer join tb_cliente on (tb_pedido_venda.pev_cliente = ' +
        'tb_cliente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_produto on (tb_pedido_venda_item.pevi_empr' +
        'esa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_pro' +
        'duto = tb_produto.prd_id)'
      
        '   left outer join tb_colaborador on (tb_ordem_producao.op_colab' +
        'orador = tb_colaborador.col_id)'
      
        '   left outer join tb_grade on (tb_pedido_venda_item_grade.pevg_' +
        'empresa = tb_grade.gra_empresa) and (tb_pedido_venda_item_grade.' +
        'pevg_grade = tb_grade.gra_id)'
      'where '
      '   ('
      '      (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)'
      '   and '
      
        '      (tb_pedido_venda_item.pevi_pedido_venda between :pevi_inic' +
        'ial and :pevi_final)'
      '   )'
      'order by tb_pedido_venda_item.pevi_sequencia')
    Left = 1038
    Top = 541
    ParamData = <
      item
        Name = 'PEVI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PEVI_INICIAL'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PEVI_FINAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryRelPedidoVendaEtiquetasPEVI_PEDIDO_VENDA: TIntegerField
      FieldName = 'PEVI_PEDIDO_VENDA'
      Origin = 'PEVI_PEDIDO_VENDA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRelPedidoVendaEtiquetasPEVI_QUANTIDADE: TFMTBCDField
      FieldName = 'PEVI_QUANTIDADE'
      Origin = 'PEVI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryRelPedidoVendaEtiquetasCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRelPedidoVendaEtiquetasPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRelPedidoVendaEtiquetasPEV_DT_EMISSAO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_DT_EMISSAO'
      Origin = 'PEV_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRelPedidoVendaEtiquetasCOL_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'COL_APELIDO'
      Origin = 'COL_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryRelPedidoVendaEtiquetasPEVI_QUANTIDADE_ETIQUETA: TIntegerField
      FieldName = 'PEVI_QUANTIDADE_ETIQUETA'
      Origin = 'PEVI_QUANTIDADE_ETIQUETA'
    end
    object fdqryRelPedidoVendaEtiquetasPEV_COD_PED_CLIENTE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_COD_PED_CLIENTE'
      Origin = 'PEV_COD_PED_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRelPedidoVendaEtiquetasPEVI_COD_BARRAS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_COD_BARRAS'
      Origin = 'PEVI_COD_BARRAS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRelPedidoVendaEtiquetasPRD_QTDE_CAIXA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_QTDE_CAIXA'
      Origin = 'PRD_QTDE_CAIXA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRelPedidoVendaEtiquetasPEVI_QUANTIDADE_ETIQUETA_CX: TIntegerField
      FieldName = 'PEVI_QUANTIDADE_ETIQUETA_CX'
      Origin = 'PEVI_QUANTIDADE_ETIQUETA_CX'
    end
    object fdqryRelPedidoVendaEtiquetasCID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryRelPedidoVendaEtiquetasEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryRelPedidoVendaEtiquetasPRD_VOLUME: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_VOLUME'
      Origin = 'PRD_VOLUME'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRelPedidoVendaEtiquetasPRD_FATOR_VOLUME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_FATOR_VOLUME'
      Origin = 'PRD_FATOR_VOLUME'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryRelPedidoVendaEtiquetasPEVI_FATOR_CONVERSAO: TStringField
      FieldName = 'PEVI_FATOR_CONVERSAO'
      Origin = 'PEVI_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryRelPedidoVendaEtiquetasPEVI_VOLUME: TIntegerField
      FieldName = 'PEVI_VOLUME'
      Origin = 'PEVI_VOLUME'
    end
    object fdqryRelPedidoVendaEtiquetasPEVI_VOLUME_ITEM: TIntegerField
      FieldName = 'PEVI_VOLUME_ITEM'
      Origin = 'PEVI_VOLUME_ITEM'
    end
    object fdqryRelPedidoVendaEtiquetasPEV_NOTA_FISCAL: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_NOTA_FISCAL'
      Origin = 'PEV_NOTA_FISCAL'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRelPedidoVendaEtiquetasPEVG_GRADE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PEVG_GRADE'
      Origin = 'PEVG_GRADE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRelPedidoVendaEtiquetasGRA_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'GRA_DESCRICAO'
      Origin = 'GRA_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryRelPedidoVendaEtiquetasPEVI_PRODUTO: TIntegerField
      FieldName = 'PEVI_PRODUTO'
      Origin = 'PEVI_PRODUTO'
    end
    object fdqryRelPedidoVendaEtiquetasPEVG_QUANTIDADE: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVG_QUANTIDADE'
      Origin = 'PEVG_QUANTIDADE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 6
    end
    object fdqryRelPedidoVendaEtiquetasPEV_TOT_ETIQ: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_TOT_ETIQ'
      Origin = 'PEV_TOT_ETIQ'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 6
    end
  end
  object dsLISTA_PEDIDO_VENDA_GRADE: TDataSource
    DataSet = fdqryLISTA_PEDIDO_VENDA_GRADE
    Left = 640
    Top = 400
  end
  object dsPRODUTO_GRADE: TDataSource
    DataSet = fdmtbPRODUTO_GRADE
    Left = 441
    Top = 544
  end
  object dsLISTA_PEDIDO_VENDA_ITEM_GRADE: TDataSource
    DataSet = fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE
    Left = 640
    Top = 496
  end
  object fdqryREL_PED_PRODUCAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      ''
      'select'
      '    tb_pedido_venda_item.pevi_produto,'
      '    tb_produto.prd_descricao,'
      '    tb_pedido_venda_item_grade.pevg_grade,'
      '    tb_grade.gra_descricao,'
      
        '    Sum(tb_pedido_venda_item_grade.pevg_quantidade) as pevg_quan' +
        'tidade'
      'from tb_pedido_venda_item_grade'
      
        '   left outer join tb_pedido_venda_item on (tb_pedido_venda_item' +
        '_grade.pevg_empresa = tb_pedido_venda_item.pevi_empresa) and'
      
        '                                           (tb_pedido_venda_item' +
        '_grade.pevg_pedido_venda = tb_pedido_venda_item.pevi_pedido_vend' +
        'a) and'
      
        '                                           (tb_pedido_venda_item' +
        '_grade.pevg_pedido_venda_item = tb_pedido_venda_item.pevi_sequen' +
        'cia)'
      ''
      
        '   left outer join tb_pedido_venda on (tb_pedido_venda_item.pevi' +
        '_empresa = tb_pedido_venda.pev_empresa) and'
      
        '                                      (tb_pedido_venda_item.pevi' +
        '_pedido_venda = tb_pedido_venda.pev_id)'
      ''
      
        '   left outer join tb_produto on (tb_pedido_venda_item.pevi_empr' +
        'esa = tb_produto.prd_empresa) and'
      
        '                                 (tb_pedido_venda_item.pevi_prod' +
        'uto = tb_produto.prd_id)'
      ''
      
        '   left outer join tb_grade on (tb_pedido_venda_item_grade.pevg_' +
        'grade = tb_grade.gra_id)'
      'where'
      '   ('
      '      (tb_pedido_venda_item_grade.pevg_empresa = :pevi_empresa)'
      '   and'
      '      (tb_pedido_venda.pev_selecionado = '#39'S'#39')'
      '   )'
      'group by tb_pedido_venda_item.pevi_produto,'
      '         tb_produto.prd_descricao,'
      '         tb_pedido_venda_item_grade.pevg_grade,'
      '         tb_grade.gra_descricao'
      'order by tb_produto.prd_descricao'
      '')
    Left = 640
    Top = 544
    ParamData = <
      item
        Name = 'PEVI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryREL_PED_PRODUCAOPEVI_PRODUTO: TIntegerField
      FieldName = 'PEVI_PRODUTO'
      Origin = 'PEVI_PRODUTO'
    end
    object fdqryREL_PED_PRODUCAOPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryREL_PED_PRODUCAOPEVG_GRADE: TIntegerField
      FieldName = 'PEVG_GRADE'
      Origin = 'PEVG_GRADE'
    end
    object fdqryREL_PED_PRODUCAOGRA_DESCRICAO: TStringField
      FieldName = 'GRA_DESCRICAO'
      Origin = 'GRA_DESCRICAO'
      Size = 80
    end
    object fdqryREL_PED_PRODUCAOPEVG_QUANTIDADE: TFMTBCDField
      FieldName = 'PEVG_QUANTIDADE'
      Origin = 'PEVG_QUANTIDADE'
      Precision = 18
      Size = 6
    end
  end
  object frxdbdtstREL_PED_PRODUCAO: TfrxDBDataset
    UserName = 'frxDBDatasetREL_PED_PRODUCAO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PEVI_PRODUTO=PEVI_PRODUTO'
      'PRD_DESCRICAO=PRD_DESCRICAO'
      'PEVG_GRADE=PEVG_GRADE'
      'GRA_DESCRICAO=GRA_DESCRICAO'
      'PEVG_QUANTIDADE=PEVG_QUANTIDADE')
    DataSet = fdqryREL_PED_PRODUCAO
    BCDToCurrency = False
    DataSetOptions = []
    Left = 640
    Top = 591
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
      
        '   left outer join tb_cliente on (tb_pedido_venda.pev_cliente = ' +
        'tb_cliente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regi' +
        'ao.reg_id)'
      
        '   left outer join tb_vendedor on (tb_pedido_venda.pev_vendedor ' +
        '= tb_vendedor.vdr_id)'
      
        '   left outer join tb_forma_pagto on (tb_pedido_venda.pev_forma_' +
        'pagamento = tb_forma_pagto.fpg_id)'
      
        '   left outer join tb_natureza_operacao on (tb_pedido_venda.pev_' +
        'natureza_operacao = tb_natureza_operacao.nop_id)'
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
    Left = 88
    Top = 591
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
    Left = 88
    Top = 638
  end
  object fdqrySEL_PEDIDO_VENDA_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_produto.prd_descricao,'
      '    tb_grade.gra_descricao,'
      '    tb_pedido_venda_item.pevi_empresa,'
      '    tb_pedido_venda_item.pevi_pedido_venda,'
      '    tb_pedido_venda_item.pevi_sequencia,'
      '    tb_pedido_venda_item.pevi_produto,'
      '    tb_pedido_venda_item.pevi_quantidade,'
      '    tb_pedido_venda_item.pevi_un_venda,'
      '    tb_pedido_venda_item.pevi_valor_unitario,'
      '    tb_pedido_venda_item.pevi_valor_desconto,'
      '    tb_pedido_venda_item.pevi_valor_total,'
      '    tb_pedido_venda_item.pevi_valor_acrescimo,'
      '    tb_pedido_venda_item.pevi_valor_frete,'
      '    tb_pedido_venda_item.pevi_qtde_estoque,'
      '    tb_pedido_venda_item.pevi_grade,'
      '    tb_pedido_venda_item.pevi_sub_total,'
      '    tb_pedido_venda_item.pevi_valor_comissao,'
      '    tb_pedido_venda_item.pevi_descricao,'
      '    tb_pedido_venda_item.pevi_desconto,'
      '    tb_pedido_venda_item.pevi_desc_rateado,'
      '    tb_pedido_venda_item.pevi_acrescimo,'
      '    tb_pedido_venda_item.pevi_acresc_rateado,'
      '    tb_pedido_venda_item.pevi_comissao,'
      '    tb_pedido_venda_item.pevi_frete,'
      '    tb_pedido_venda_item.pevi_fator_conversao,'
      '    tb_pedido_venda_item.pevi_qtde_conversao,'
      '    tb_pedido_venda_item.pevi_tipo_produto,'
      '    tb_pedido_venda_item.pevi_valor_unitario_nf,'
      '    tb_pedido_venda_item.pevi_valor_total_nf,'
      '    tb_pedido_venda_item.pevi_selecionado,'
      '    tb_pedido_venda_item.pevi_peso_bruto,'
      '    tb_pedido_venda_item.pevi_peso_liquido,'
      '    tb_pedido_venda_item.pevi_metragem,'
      
        '   (select coalesce (produto_estoque, 0) from sp_produto_estoque' +
        '_nf (tb_pedido_venda_item.pevi_empresa, tb_pedido_venda_item.pev' +
        'i_produto, current_date)) as estoque_nf'
      'from tb_pedido_venda_item'
      
        '   left outer join tb_produto on (tb_pedido_venda_item.pevi_empr' +
        'esa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_pro' +
        'duto = tb_produto.prd_id)'
      
        '   left outer join tb_grade on (tb_pedido_venda_item.pevi_grade ' +
        '= tb_grade.gra_id)'
      
        '   left outer join tb_pedido_venda on (tb_pedido_venda_item.pevi' +
        '_empresa = tb_pedido_venda.pev_empresa) and (tb_pedido_venda_ite' +
        'm.pevi_pedido_venda = tb_pedido_venda.pev_id)'
      
        '   left outer join tb_cliente on (tb_pedido_venda.pev_cliente = ' +
        'tb_cliente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regi' +
        'ao.reg_id)'
      
        '   left outer join tb_vendedor on (tb_pedido_venda.pev_vendedor ' +
        '= tb_vendedor.vdr_id)'
      'where '
      '   ('
      '      (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)'
      '     and '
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
      
        'order by tb_pedido_venda_item.pevi_pedido_venda, tb_pedido_venda' +
        '_item.pevi_sequencia ')
    Left = 264
    Top = 591
    ParamData = <
      item
        Name = 'PEVI_EMPRESA'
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
    object fdqrySEL_PEDIDO_VENDA_ITEMPRD_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMGRA_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Grade'
      FieldName = 'GRA_DESCRICAO'
      Origin = 'GRA_DESCRICAO'
      Size = 80
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'PEVI_EMPRESA'
      Origin = 'PEVI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDA: TIntegerField
      DisplayLabel = 'Pedido de Venda'
      FieldName = 'PEVI_PEDIDO_VENDA'
      Origin = 'PEVI_PEDIDO_VENDA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'PEVI_SEQUENCIA'
      Origin = 'PEVI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'PEVI_PRODUTO'
      Origin = 'PEVI_PRODUTO'
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'PEVI_QUANTIDADE'
      Origin = 'PEVI_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 6
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_UN_VENDA: TStringField
      DisplayLabel = 'UN'
      FieldName = 'PEVI_UN_VENDA'
      Origin = 'PEVI_UN_VENDA'
      Size = 3
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO: TBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'PEVI_VALOR_UNITARIO'
      Origin = 'PEVI_VALOR_UNITARIO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'PEVI_VALOR_DESCONTO'
      Origin = 'PEVI_VALOR_DESCONTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_VALOR_FRETE: TBCDField
      DisplayLabel = 'Valo Frete'
      FieldName = 'PEVI_VALOR_FRETE'
      Origin = 'PEVI_VALOR_FRETE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'PEVI_VALOR_TOTAL'
      Origin = 'PEVI_VALOR_TOTAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_QTDE_ESTOQUE: TFMTBCDField
      DisplayLabel = 'Qtde Mov. Estoque'
      FieldName = 'PEVI_QTDE_ESTOQUE'
      Origin = 'PEVI_QTDE_ESTOQUE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 6
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_GRADE: TIntegerField
      DisplayLabel = 'Grade'
      FieldName = 'PEVI_GRADE'
      Origin = 'PEVI_GRADE'
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'PEVI_SUB_TOTAL'
      Origin = 'PEVI_SUB_TOTAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_VALOR_COMISSAO: TBCDField
      DisplayLabel = 'Valor Comiss'#227'o'
      FieldName = 'PEVI_VALOR_COMISSAO'
      Origin = 'PEVI_VALOR_COMISSAO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o do Item'
      FieldName = 'PEVI_DESCRICAO'
      Origin = 'PEVI_DESCRICAO'
      Size = 100
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_DESCONTO: TBCDField
      DisplayLabel = 'Desconto(%)'
      FieldName = 'PEVI_DESCONTO'
      Origin = 'PEVI_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO: TBCDField
      DisplayLabel = 'Acr'#233'scimo(%)'
      FieldName = 'PEVI_ACRESCIMO'
      Origin = 'PEVI_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_FRETE: TBCDField
      DisplayLabel = 'Frete(%)'
      FieldName = 'PEVI_FRETE'
      Origin = 'PEVI_FRETE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Valor Acr'#233'scimo'
      FieldName = 'PEVI_VALOR_ACRESCIMO'
      Origin = 'PEVI_VALOR_ACRESCIMO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_COMISSAO: TBCDField
      DisplayLabel = 'Comiss'#227'o(%)'
      FieldName = 'PEVI_COMISSAO'
      Origin = 'PEVI_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_FATOR_CONVERSAO: TStringField
      DisplayLabel = 'Fator Convers'#227'o'
      FieldName = 'PEVI_FATOR_CONVERSAO'
      Origin = 'PEVI_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_QTDE_CONVERSAO: TBCDField
      DisplayLabel = 'Qtde Convers'#227'o'
      FieldName = 'PEVI_QTDE_CONVERSAO'
      Origin = 'PEVI_QTDE_CONVERSAO'
      Precision = 18
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'PEVI_TIPO_PRODUTO'
      Origin = 'PEVI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO_NF: TBCDField
      DisplayLabel = 'Valor Un NF-e'
      FieldName = 'PEVI_VALOR_UNITARIO_NF'
      Origin = 'PEVI_VALOR_UNITARIO_NF'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL_NF: TBCDField
      DisplayLabel = 'Valor Total NF-e'
      FieldName = 'PEVI_VALOR_TOTAL_NF'
      Origin = 'PEVI_VALOR_TOTAL_NF'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'PEVI_SELECIONADO'
      Origin = 'PEVI_SELECIONADO'
      Size = 1
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMESTOQUE_NF: TBCDField
      DisplayLabel = 'Estoque Loja'
      FieldName = 'ESTOQUE_NF'
      Origin = 'ESTOQUE_NF'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_DESC_RATEADO: TBCDField
      DisplayLabel = 'Desc Rat'
      FieldName = 'PEVI_DESC_RATEADO'
      Origin = 'PEVI_DESC_RATEADO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_ACRESC_RATEADO: TBCDField
      DisplayLabel = 'Acr'#233's Rat'
      FieldName = 'PEVI_ACRESC_RATEADO'
      Origin = 'PEVI_ACRESC_RATEADO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_PESO_BRUTO: TBCDField
      FieldName = 'PEVI_PESO_BRUTO'
      Origin = 'PEVI_PESO_BRUTO'
      DisplayFormat = ',0.0000'
      Precision = 18
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_PESO_LIQUIDO: TBCDField
      FieldName = 'PEVI_PESO_LIQUIDO'
      Origin = 'PEVI_PESO_LIQUIDO'
      DisplayFormat = ',0.0000'
      Precision = 18
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_METRAGEM: TBCDField
      DisplayLabel = 'Mt. C'#250'bica'
      FieldName = 'PEVI_METRAGEM'
      Origin = 'PEVI_METRAGEM'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
  end
  object dsSEL_PEDIDO_VENDA_ITEM: TDataSource
    DataSet = fdqrySEL_PEDIDO_VENDA_ITEM
    Left = 264
    Top = 638
  end
  object frxREL_PED_PRODUCAO: TfrxReport
    Version = '2022.1.3'
    ParentReport = 'Repositorio\Minas Rio\Source\View\Rel\RelatorioPadraoRetrato.fr3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42016.732355763900000000
    ReportOptions.LastChange = 42921.562231550920000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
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
    Left = 640
    Top = 638
    Datasets = <
      item
        DataSet = frxdbdtstREL_PED_PRODUCAO
        DataSetName = 'frxDBDatasetREL_PED_PRODUCAO'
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
        Name = 'vMostrarClientes'
        Value = Null
      end
      item
        Name = ' Variav'#233'is Internas'
        Value = Null
      end
      item
        Name = 'vAtendimento'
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
    object RelListagemPedidoProducao: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      OnBeforePrint = 'PageHeader1OnBeforePrint'
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 19.999987800000000000
        Top = 215.433210000000000000
        Width = 755.906000000000000000
        OnAfterPrint = 'MasterData1OnAfterPrint'
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstREL_PED_PRODUCAO
        DataSetName = 'frxDBDatasetREL_PED_PRODUCAO'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 19.999987800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          LineSpacing = 3.000000000000000000
          ParentFont = False
        end
        object frxDBDatasetREL_PED_ITEM_GRADEPEVG_GRADE: TfrxMemoView
          AllowVectorExport = True
          Top = 0.889763780000009700
          Width = 49.133850940000000000
          Height = 17.007874020000000000
          DataField = 'PEVG_GRADE'
          DataSet = frxdbdtstREL_PED_PRODUCAO
          DataSetName = 'frxDBDatasetREL_PED_PRODUCAO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_PED_PRODUCAO."PEVG_GRADE"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object frxDBDatasetREL_PED_ITEM_GRADEGRA_DESCRICAO: TfrxMemoView
          AllowVectorExport = True
          Left = 49.385454260000000000
          Top = 0.889763780000009700
          Width = 219.040198100000000000
          Height = 17.007874020000000000
          DataField = 'GRA_DESCRICAO'
          DataSet = frxdbdtstREL_PED_PRODUCAO
          DataSetName = 'frxDBDatasetREL_PED_PRODUCAO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Memo.UTF8W = (
            '[frxDBDatasetREL_PED_PRODUCAO."GRA_DESCRICAO"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object frxDBDatasetREL_PED_ITEM_GRADEPEVG_QUANTIDADE: TfrxMemoView
          AllowVectorExport = True
          Left = 267.803030950000000000
          Top = 0.889763780000009700
          Width = 71.473717140000000000
          Height = 17.007874020000000000
          DataField = 'PEVG_QUANTIDADE'
          DataSet = frxdbdtstREL_PED_PRODUCAO
          DataSetName = 'frxDBDatasetREL_PED_PRODUCAO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_PED_PRODUCAO."PEVG_QUANTIDADE"]')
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
        Height = 18.897632910000000000
        Top = 385.512060000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 1.889763780000010000
          Width = 419.527830000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 680.315400000000000000
          Top = 1.889763780000010000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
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
        Height = 92.220474880000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'PageHeader1OnBeforePrint'
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Width = 374.173470000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Listagem Pedidos Vendas Produ'#231#227'o')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Top = 30.236240000000000000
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
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Top = 52.913420000000000000
          Width = 147.401670000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: [Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 155.740260000000000000
          Top = 52.913420000000000000
          Width = 124.724490000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: [Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 391.850650000000000000
          Width = 359.055350000000000000
          Height = 68.031540000000000000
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
        object Memo12: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = -0.220470000000000000
          Top = 73.322824880000000000
          Width = 755.906000000000000000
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
        object Memo13: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 73.322834640000000000
          Width = 49.133850940000000000
          Height = 18.897640240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 49.385454260000000000
          Top = 73.322834640000000000
          Width = 219.040198099999000000
          Height = 18.897640240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Descri'#231#227'o')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 267.803030950000000000
          Top = 73.322834640000000000
          Width = 71.473717140000000000
          Height = 18.897640240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Quantidade')
          ParentFont = False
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
        Height = 22.677180000000000000
        Top = 170.078850000000000000
        Width = 755.906000000000000000
        Condition = '<frxDBDatasetREL_PED_PRODUCAO."PEVI_PRODUTO">'
        object frxDBClienteCLI_ID: TfrxMemoView
          AllowVectorExport = True
          Left = 3.000000000000000000
          Top = 2.921150000000012000
          Width = 49.133850940000000000
          Height = 15.118110240000000000
          DataSet = DMCliente.frxdbdtstREL_POSITIVACAO_SINTETICO
          DataSetName = 'frxDBPOSITIVACAO_SINTETICO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Produto:')
          ParentFont = False
        end
        object frxDBClienteCLI_RSOCIAL_NOME: TfrxMemoView
          AllowVectorExport = True
          Left = 51.653543310000000000
          Top = 2.921150000000012000
          Width = 686.473408100000000000
          Height = 15.118110240000000000
          DataSet = DMCliente.frxdbdtstREL_POSITIVACAO_SINTETICO
          DataSetName = 'frxDBPOSITIVACAO_SINTETICO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetREL_PED_PRODUCAO."PEVI_PRODUTO">] - [<frxDBDataset' +
              'REL_PED_PRODUCAO."PRD_DESCRICAO">]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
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
        Top = 257.008040000000000000
        Width = 755.906000000000000000
        object Memo3: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haRight
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 267.803030950000000000
          Top = 2.991960000000006000
          Width = 71.473717140000000000
          Height = 17.007874020000000000
          DataSet = frxdbdtstREL_PED_PRODUCAO
          DataSetName = 'frxDBDatasetREL_PED_PRODUCAO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetREL_PED_PRODUCAO."PEVG_QUANTIDADE">,MasterData' +
              '1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 173.370612360000000000
          Top = 2.991960000000006000
          Width = 94.488250000000000000
          Height = 17.007874020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total:')
          ParentFont = False
          VAlign = vaCenter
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
        Top = 340.157700000000000000
        Width = 755.906000000000000000
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 267.803030950000000000
          Top = 2.842300000000023000
          Width = 71.473717140000000000
          Height = 17.007874020000000000
          DataSet = frxdbdtstREL_PED_PRODUCAO
          DataSetName = 'frxDBDatasetREL_PED_PRODUCAO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetREL_PED_PRODUCAO."PEVG_QUANTIDADE">,MasterData' +
              '1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 173.370612360000000000
          Top = 2.842300000000023000
          Width = 94.488250000000000000
          Height = 17.007874020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
  object fdqryLISTA_PEDIDO_VENDA_PARCELAS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_pedido_venda_parcelas.pevp_empresa,'
      '    tb_pedido_venda_parcelas.pevp_pedido_venda,'
      '    tb_pedido_venda_parcelas.pevp_sequencia,'
      '    tb_pedido_venda_parcelas.pevp_dias,'
      '    tb_pedido_venda_parcelas.pevp_especie_moeda'
      'from tb_pedido_venda_parcelas'
      'where '
      '   ('
      '      (tb_pedido_venda_parcelas.pevp_empresa = :pevp_empresa)'
      '   and '
      
        '      (tb_pedido_venda_parcelas.pevp_pedido_venda = :pevp_pedido' +
        '_venda)'
      '   )'
      'order by tb_pedido_venda_parcelas.pevp_sequencia')
    Left = 840
    Top = 591
    ParamData = <
      item
        Name = 'PEVP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PEVP_PEDIDO_VENDA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PEDIDO_VENDA_PARCELASPEVP_EMPRESA: TIntegerField
      FieldName = 'PEVP_EMPRESA'
      Origin = 'PEVP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_VENDA_PARCELASPEVP_PEDIDO_VENDA: TIntegerField
      FieldName = 'PEVP_PEDIDO_VENDA'
      Origin = 'PEVP_PEDIDO_VENDA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_VENDA_PARCELASPEVP_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'PEVP_SEQUENCIA'
      Origin = 'PEVP_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_VENDA_PARCELASPEVP_DIAS: TIntegerField
      DisplayLabel = 'Dias'
      FieldName = 'PEVP_DIAS'
      Origin = 'PEVP_DIAS'
    end
    object fdqryLISTA_PEDIDO_VENDA_PARCELASPEVP_ESPECIE_MOEDA: TStringField
      DisplayLabel = 'Esp'#233'cie Moeda'
      FieldName = 'PEVP_ESPECIE_MOEDA'
      Origin = 'PEVP_ESPECIE_MOEDA'
      Size = 2
    end
  end
  object dsTB_PEDIDO_VENDA_ITEM_NF: TDataSource
    DataSet = fdqryTB_PEDIDO_VENDA_ITEM_NF
    Left = 443
    Top = 638
  end
  object fdmtbMSG_FISCAIS: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    Left = 1038
    Top = 589
    object fdmtbMSG_FISCAISMSG_ID: TIntegerField
      FieldName = 'MSG_ID'
    end
    object fdmtbMSG_FISCAISMSG_MENSAGEM: TStringField
      DisplayWidth = 2000
      FieldName = 'MSG_MENSAGEM'
      Size = 2000
    end
  end
  object dsLISTA_PEDIDO_VENDA_PARCELAS: TDataSource
    DataSet = fdqryLISTA_PEDIDO_VENDA_PARCELAS
    Left = 843
    Top = 637
  end
  object fdmEtiquetas: TFDMemTable
    FieldDefs = <>
    IndexDefs = <>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Left = 843
    Top = 697
    object fdqryEtiquetasCol01_Linha01: TStringField
      FieldName = 'Col01_Linha01'
      Size = 255
    end
    object fdqryEtiquetasCol01_Linha02: TStringField
      FieldName = 'Col01_Linha02'
      Size = 255
    end
    object fdqryEtiquetasCol01_Linha03: TStringField
      FieldName = 'Col01_Linha03'
      Size = 255
    end
    object fdqryEtiquetasCol01_Linha04: TStringField
      FieldName = 'Col01_Linha04'
      Size = 255
    end
    object fdqryEtiquetasCol01_Linha05: TStringField
      FieldName = 'Col01_Linha05'
      Size = 100
    end
    object fdqryEtiquetasCol02_Linha01: TStringField
      FieldName = 'Col02_Linha01'
      Size = 255
    end
    object fdqryEtiquetasCol02_Linha02: TStringField
      FieldName = 'Col02_Linha02'
      Size = 255
    end
    object fdqryEtiquetasCol02_Linha03: TStringField
      FieldName = 'Col02_Linha03'
      Size = 255
    end
    object fdqryEtiquetasCol02_Linha04: TStringField
      FieldName = 'Col02_Linha04'
      Size = 255
    end
    object fdqryEtiquetasETQ_CLIENTE: TStringField
      FieldName = 'ETQ_CLIENTE'
      Size = 255
    end
    object fdqryEtiquetasETQ_PRODUTO: TStringField
      FieldName = 'ETQ_PRODUTO'
      Size = 255
    end
    object fdqryEtiquetasETQ_PEDIDO: TStringField
      FieldName = 'ETQ_PEDIDO'
    end
    object fdqryEtiquetasETQ_VOLUME_DESCRICAO: TStringField
      FieldName = 'ETQ_VOLUME_DESCRICAO'
      Size = 255
    end
    object fdqryEtiquetasETQ_VOLUME: TStringField
      FieldName = 'ETQ_VOLUME'
    end
    object fdqryEtiquetasETQ_CARGA: TStringField
      FieldName = 'ETQ_CARGA'
    end
    object fdqryEtiquetasETQ_COR_ACABAMENTO: TStringField
      FieldName = 'ETQ_COR_ACABAMENTO'
      Size = 50
    end
    object fdqryEtiquetasETQ_SEQUENCIA: TStringField
      FieldName = 'ETQ_SEQUENCIA'
      Size = 3
    end
    object fdqryEtiquetasETQ_GRADE: TStringField
      FieldName = 'ETQ_GRADE'
      Size = 100
    end
    object fdqryEtiquetasETQ_CIDADE: TStringField
      FieldName = 'ETQ_CIDADE'
      Size = 100
    end
  end
  object frxdbdtstEtiqueta: TfrxDBDataset
    UserName = 'frxDBDatasetEtiqueta'
    CloseDataSource = False
    FieldAliases.Strings = (
      'Col01_Linha01=Col01_Linha01'
      'Col01_Linha02=Col01_Linha02'
      'Col01_Linha03=Col01_Linha03'
      'Col01_Linha04=Col01_Linha04'
      'Col01_Linha05=Col01_Linha05'
      'Col02_Linha01=Col02_Linha01'
      'Col02_Linha02=Col02_Linha02'
      'Col02_Linha03=Col02_Linha03'
      'Col02_Linha04=Col02_Linha04'
      'ETQ_CLIENTE=ETQ_CLIENTE'
      'ETQ_PRODUTO=ETQ_PRODUTO'
      'ETQ_PEDIDO=ETQ_PEDIDO'
      'ETQ_VOLUME_DESCRICAO=ETQ_VOLUME_DESCRICAO'
      'ETQ_VOLUME=ETQ_VOLUME'
      'ETQ_CARGA=ETQ_CARGA'
      'ETQ_COR_ACABAMENTO=ETQ_COR_ACABAMENTO'
      'ETQ_SEQUENCIA=ETQ_SEQUENCIA'
      'ETQ_GRADE=ETQ_GRADE'
      'ETQ_CIDADE=ETQ_CIDADE')
    DataSet = fdmEtiquetas
    BCDToCurrency = False
    DataSetOptions = []
    Left = 843
    Top = 796
  end
  object frxEtiqueta: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42970.689604062500000000
    ReportOptions.LastChange = 43812.449936342590000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 1034
    Top = 697
    Datasets = <
      item
        DataSet = frxdbdtstEtiqueta
        DataSetName = 'frxDBDatasetEtiqueta'
      end>
    Variables = <
      item
        Name = ' New Category1'
        Value = Null
      end
      item
        Name = 'vNomeEmpresa'
        Value = ''
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelEtiquetaPedidoVendaZebra100x40: TfrxReportPage
      PaperWidth = 100.000000000000000000
      PaperHeight = 40.000000000000000000
      PaperSize = 256
      LeftMargin = 2.000000000000000000
      RightMargin = 2.000000000000000000
      TopMargin = 2.000000000000000000
      BottomMargin = 5.000000000000000000
      Columns = 1
      ColumnWidth = 96.000000000000000000
      ColumnPositions.Strings = (
        '0')
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 120.944877010000000000
        Top = 18.897650000000000000
        Width = 362.834880000000000000
        Columns = 1
        ColumnWidth = 377.952755905512000000
        DataSet = frxdbdtstEtiqueta
        DataSetName = 'frxDBDatasetEtiqueta'
        RowCount = 0
        object frxDBDatasetEtiquetaCol01_Linha01: TfrxMemoView
          AllowVectorExport = True
          Left = 4.000000000000000000
          Top = 24.000000000000000000
          Width = 347.716760000000000000
          Height = 18.897650000000000000
          DataField = 'Col01_Linha01'
          DataSet = frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."Col01_Linha01"]')
          ParentFont = False
        end
        object frxDBDatasetEtiquetaCol01_Linha02: TfrxMemoView
          AllowVectorExport = True
          Left = 4.000000000000000000
          Top = 49.000000000000000000
          Width = 347.716760000000000000
          Height = 18.897650000000000000
          DataField = 'Col01_Linha02'
          DataSet = frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."Col01_Linha02"]')
          ParentFont = False
        end
        object frxDBDatasetEtiquetaCol01_Linha03: TfrxMemoView
          AllowVectorExport = True
          Left = 4.000000000000000000
          Top = 74.000000000000000000
          Width = 347.716760000000000000
          Height = 18.897650000000000000
          DataField = 'Col01_Linha03'
          DataSet = frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."Col01_Linha03"]')
          ParentFont = False
        end
        object frxDBDatasetEtiquetaCol01_Linha04: TfrxMemoView
          AllowVectorExport = True
          Left = 4.000000000000000000
          Top = 99.000000000000000000
          Width = 347.716760000000000000
          Height = 18.897650000000000000
          DataField = 'Col01_Linha04'
          DataSet = frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."Col01_Linha04"]')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 4.000000000000000000
          Top = 0.102350000000001300
          Width = 347.716760000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
        end
      end
    end
  end
  object frxRomaneio: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43161.695950833330000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      ''
      'procedure CabecalhoOnAfterCalcHeight(Sender: TfrxComponent);'
      'begin'
      
        '  if <frxDBDatasetPedidoCapa."PC_OBSERVACAO"> = '#39#39' then         ' +
        '               '
      '    ReportObservacao.Visible := False'
      '  else'
      '    ReportObservacao.Visible := True;'
      ''
      
        '  mmNotaFiscal.Text := '#39#39';                                      ' +
        '                  '
      '  mmDataFaturado.Text := '#39#39';             '
      '    '
      '  mmNotaFiscal.Visible := False;'
      '  mmDataFaturado.Visible := False;  '
      '    '
      '  if (<frxDBDatasetPedidoCapa."PC_NUMERO_NOTA"> > 0) then'
      '  begin              '
      '    mmNotaFiscal.Visible := True;'
      
        '    mmNotaFiscal.Text := '#39'NOTA FISCAL: '#39' + FormatFloat('#39'#####0'#39',' +
        ' <frxDBDatasetPedidoCapa."PC_NUMERO_NOTA">);        '
      '  end;              '
      ''
      '  if (<frxDBDatasetPedidoCapa."PC_DT_FATURADO"> > 0) then'
      '  begin              '
      '    mmDataFaturado.Visible := True;'
      
        '    mmDataFaturado.Text := '#39'FATURAMENTO: '#39' + FormatDateTime('#39'DD/' +
        'MM/YYYY'#39', <frxDBDatasetPedidoCapa."PC_DT_FATURADO">);        '
      '  end;              '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 1219
    Top = 688
    Datasets = <
      item
        DataSet = frxdbdtstPedidoCapa
        DataSetName = 'frxDBDatasetPedidoCapa'
      end
      item
        DataSet = frxdbdtstPedidoFinanceiro
        DataSetName = 'frxDBDatasetPedidoFinanceiro'
      end
      item
        DataSet = frxdbdtstPedidoItens
        DataSetName = 'frxDBDatasetPedidoItens'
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
        Name = 'vDataPedido'
        Value = Null
      end
      item
        Name = 'vEndereco'
        Value = Null
      end
      item
        Name = 'vBairro'
        Value = Null
      end
      item
        Name = 'vCidade'
        Value = Null
      end
      item
        Name = 'vCEP'
        Value = Null
      end
      item
        Name = 'vTelefone'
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
    object RelPedidoRomaneio: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      DataSet = frxdbdtstPedidoCapa
      DataSetName = 'frxDBDatasetPedidoCapa'
      Frame.Typ = [ftBottom]
      MirrorMode = []
      object Cabecalho: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 193.370792040000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        OnAfterCalcHeight = 'CabecalhoOnAfterCalcHeight'
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Width = 755.905511810000000000
          Height = 30.236230240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Top = 112.483302380000000000
          Width = 755.906000000000000000
          Height = 3.779520240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Top = 50.149969049999990000
          Width = 755.906000000000000000
          Height = 3.779520240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 178.252681800000000000
          Width = 755.906000000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Top = 32.102350000000000000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'PEDIDO:')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 52.292826190000000000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'CLIENTE:')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Top = 67.149969050000000000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'ENDERECO:')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Top = 82.245207140000000000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'CIDADE:')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Top = 97.197588100000000000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'CNPJ/CPF:')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Top = 115.530921430000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'VENDEDOR:')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Top = 130.673778570000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'CARGA:')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Top = 146.340445240000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'TRANSPORT.:')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Top = 161.483302380000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'FORMA PGTO:')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 178.252681800000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'CODIGO')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 82.047619050000000000
          Top = 178.252681800000000000
          Width = 324.379716190000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'DESCRI'#199#195'O DO PRODUTO')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 408.370078740000000000
          Top = 178.252681800000000000
          Width = 22.677180000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'UN')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 433.448818900000000000
          Top = 178.252681800000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'QUANTIDADE')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 514.761904760000000000
          Top = 178.252681800000000000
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
            'UNITARIO')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 669.976810000000000000
          Top = 178.252681800000000000
          Width = 85.039370080000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'TOTAL')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 79.095238100000000000
          Top = 32.102350000000000000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_NUMERO"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 78.857142860000000000
          Top = 52.054730950000010000
          Width = 455.800505410000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetPedidoCapa."PC_CLIENTE"] - [frxDBDatasetPedidoCapa.' +
              '"PC_NOME_CLIENTE"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 78.857142860000000000
          Top = 67.149969050000000000
          Width = 455.800505410000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_ENDERECO"]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 78.857142860000000000
          Top = 82.245207140000000000
          Width = 455.800505410000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetPedidoCapa."PC_CIDADE"] - [frxDBDatasetPedidoCapa."' +
              'PC_ESTADO"]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 78.857142860000000000
          Top = 97.197588100000000000
          Width = 214.608173980000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_CNPJ_CPF"]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 78.857142860000000000
          Top = 115.530921430000000000
          Width = 455.800505410000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetPedidoCapa."PC_VENDEDOR"] - [frxDBDatasetPedidoCapa' +
              '."PC_NOME_VENDEDOR"]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 78.857142860000000000
          Top = 130.673778570000000000
          Width = 146.036796670000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_CARGA"]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 78.857142860000000000
          Top = 146.340445240000000000
          Width = 455.800505410000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetPedidoCapa."PC_TRANSPORTADOR"] - [frxDBDatasetPedid' +
              'oCapa."PC_NOME_TRANSPORTADOR"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 78.857142860000000000
          Top = 161.483302380000000000
          Width = 675.401574800000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetPedidoCapa."PC_FORMA_PGTO"] - [frxDBDatasetPedidoCa' +
              'pa."PC_DESC_FORMA_PGTO"] - [frxDBDatasetPedidoCapa."PC_PARCELAS"' +
              ']')
          ParentFont = False
          Formats = <
            item
            end
            item
            end
            item
            end>
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 534.523809520000000000
          Top = 52.054730950000010000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'TELEFONE:')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 534.571428570000000000
          Top = 67.149969050000000000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'BAIRRO:')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 534.523809520000000000
          Top = 82.245207140000000000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'CEP:')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 534.571428570000000000
          Top = 97.197588100000000000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'I.E./C.I.:')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 603.047619050000000000
          Top = 52.054730950000010000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_TELEFONE"]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 603.047619050000000000
          Top = 67.149969050000000000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_BAIRRO"]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 603.047619050000000000
          Top = 82.245207140000000000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_CEP"]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 603.047619050000000000
          Top = 97.197588100000000000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_IE_CI"]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 534.571428570000000000
          Top = 146.340445240000000000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'FRETE:')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Left = 603.047619050000000000
          Top = 146.340445240000000000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_TIPO_FRETE"]')
          ParentFont = False
        end
        object mmDataFaturado: TfrxMemoView
          AllowVectorExport = True
          Left = 191.857142860000000000
          Top = 32.000000000000000000
          Width = 185.196867480000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'FATURAMENTO: [frxDBDatasetPedidoCapa."PC_DT_FATURADO"]')
          ParentFont = False
        end
        object Memo89: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 591.929500000000000000
          Top = 178.252681800000000000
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
            'Valor IPI')
          ParentFont = False
        end
        object mmNotaFiscal: TfrxMemoView
          AllowVectorExport = True
          Left = 412.523809530000000000
          Top = 33.102350000000000000
          Width = 185.196867480000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'NOTA FISCAL: [frxDBDatasetPedidoCapa."PC_NUMERO_NOTA"]')
          ParentFont = False
        end
      end
      object Itens: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 15.118110240000000000
        Top = 272.126160000000000000
        Width = 755.906000000000000000
        DataSet = frxdbdtstPedidoItens
        DataSetName = 'frxDBDatasetPedidoItens'
        Filter = 
          '<frxDBDatasetPedidoItens."PI_FILTRO"> = <frxDBDatasetPedidoCapa.' +
          '"PC_FILTRO">'
        PrintIfDetailEmpty = True
        RowCount = 0
        object Memo48: TfrxMemoView
          AllowVectorExport = True
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoItens."PI_PRODUTO"]')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          AllowVectorExport = True
          Left = 82.047619050000000000
          Width = 324.379716190000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoItens."PI_DESCRICAO"]')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          AllowVectorExport = True
          Left = 408.370078740000000000
          Width = 22.677180000000000000
          Height = 15.118110240000000000
          DataField = 'PI_UNIDADE'
          DataSet = frxdbdtstPedidoItens
          DataSetName = 'frxDBDatasetPedidoItens'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPedidoItens."PI_UNIDADE"]')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          AllowVectorExport = True
          Left = 433.448818900000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstPedidoItens
          DataSetName = 'frxDBDatasetPedidoItens'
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
            '[frxDBDatasetPedidoItens."PI_QTDE"]')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          AllowVectorExport = True
          Left = 514.761904760000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DataField = 'PI_UNITARIO'
          DataSet = frxdbdtstPedidoItens
          DataSetName = 'frxDBDatasetPedidoItens'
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
            '[frxDBDatasetPedidoItens."PI_UNITARIO"]')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          AllowVectorExport = True
          Left = 669.976810000000000000
          Width = 85.039370080000000000
          Height = 15.118110240000000000
          DataField = 'PI_TOTAL_GERAL'
          DataSet = frxdbdtstPedidoItens
          DataSetName = 'frxDBDatasetPedidoItens'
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
            '[frxDBDatasetPedidoItens."PI_TOTAL_GERAL"]')
          ParentFont = False
        end
        object Memo90: TfrxMemoView
          AllowVectorExport = True
          Left = 591.929500000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DataField = 'PI_VALOR_IPI'
          DataSet = frxdbdtstPedidoItens
          DataSetName = 'frxDBDatasetPedidoItens'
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
            '[frxDBDatasetPedidoItens."PI_VALOR_IPI"]')
          ParentFont = False
        end
      end
      object Totais: TfrxFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 66.098639520000000000
        Top = 309.921460000000000000
        Width = 755.906000000000000000
        object Memo67: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 66.098639520000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
        end
        object Memo68: TfrxMemoView
          AllowVectorExport = True
          Top = 6.000000000000000000
          Width = 81.259871810000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'PESO BRUTO:')
          ParentFont = False
        end
        object Memo69: TfrxMemoView
          AllowVectorExport = True
          Left = 81.306740950000000000
          Top = 6.000000000000000000
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_PESO"]')
          ParentFont = False
        end
        object Memo74: TfrxMemoView
          AllowVectorExport = True
          Left = 582.268090000000000000
          Top = 27.118119999999980000
          Width = 84.661407560000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'IPI:')
          ParentFont = False
        end
        object Memo75: TfrxMemoView
          AllowVectorExport = True
          Left = 667.441374490000000000
          Top = 27.118119999999980000
          Width = 85.795275590000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_VALOR_IPI"]')
          ParentFont = False
        end
        object Memo77: TfrxMemoView
          AllowVectorExport = True
          Left = 667.441374490000000000
          Top = 6.000000000000000000
          Width = 85.795275590000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_VLR_TOTAL"]')
          ParentFont = False
        end
        object Memo84: TfrxMemoView
          AllowVectorExport = True
          Left = 582.268090000000000000
          Top = 47.665738569999970000
          Width = 84.661407560000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'TOTAL:')
          ParentFont = False
        end
        object Memo85: TfrxMemoView
          AllowVectorExport = True
          Left = 667.441374490000000000
          Top = 47.665738569999970000
          Width = 85.795275590000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_TOTAL_GERAL"]')
          ParentFont = False
        end
        object Memo78: TfrxMemoView
          AllowVectorExport = True
          Left = 582.268090000000000000
          Top = 6.000000000000000000
          Width = 84.661407560000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'TOTAL BRUTO:')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 436.937230000000000000
          Top = 6.000000000000000000
          Width = 54.803161810000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Volume:')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 492.071120000000000000
          Top = 6.000000000000000000
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_VOLUME"]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 220.299320000000000000
          Top = 6.000000000000000000
          Width = 86.929133860000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'PESO LIQUIDO:')
          ParentFont = False
        end
        object Memo61: TfrxMemoView
          AllowVectorExport = True
          Left = 307.228510000000000000
          Top = 6.000000000000000000
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_PESO_LIQUIDO"]')
          ParentFont = False
        end
        object Memo62: TfrxMemoView
          AllowVectorExport = True
          Top = 47.665738569999970000
          Width = 452.583488100000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              'ASS. DO CLIENTE: _______________________________________________' +
              '____________')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object Financeiro: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 19.653545750000000000
        Top = 449.764070000000000000
        Width = 755.906000000000000000
        DataSet = frxdbdtstPedidoFinanceiro
        DataSetName = 'frxDBDatasetPedidoFinanceiro'
        Filter = 
          '<frxDBDatasetPedidoFinanceiro."PF_FILTRO"> = <frxDBDatasetPedido' +
          'Capa."PC_FILTRO">'
        RowCount = 0
        object Memo58: TfrxMemoView
          AllowVectorExport = True
          Top = 2.000000000000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoFinanceiro."PF_DOCUMENTO"]')
          ParentFont = False
        end
        object Memo59: TfrxMemoView
          AllowVectorExport = True
          Left = 82.428571430000000000
          Top = 2.000000000000000000
          Width = 79.370130000000000000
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
            '[frxDBDatasetPedidoFinanceiro."PF_VLR_DOCUMENTO"]')
          ParentFont = False
        end
        object Memo60: TfrxMemoView
          AllowVectorExport = True
          Left = 165.274840640000000000
          Top = 2.000000000000000000
          Width = 86.929190000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstPedidoFinanceiro
          DataSetName = 'frxDBDatasetPedidoFinanceiro'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPedidoFinanceiro."PF_DT_VENCIMENTO"]')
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
        Height = 24.566934020000000000
        Top = 400.630180000000000000
        Width = 755.906000000000000000
        object Memo54: TfrxMemoView
          AllowVectorExport = True
          Left = -0.142857140000000000
          Top = 5.807049520000020000
          Width = 755.906000000000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo55: TfrxMemoView
          AllowVectorExport = True
          Left = -0.142857140000000000
          Top = 5.807049520000020000
          Width = 79.370130000000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'DOCUMENTO')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo56: TfrxMemoView
          AllowVectorExport = True
          Left = 82.285714290000000000
          Top = 5.807049519999964000
          Width = 79.370130000000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'VALOR')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo57: TfrxMemoView
          AllowVectorExport = True
          Left = 165.131983500000000000
          Top = 5.807049520000020000
          Width = 86.929190000000000000
          Height = 18.897640240000000000
          DataSet = frxdbdtstPedidoFinanceiro
          DataSetName = 'frxDBDatasetPedidoFinanceiro'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'VENCIMENTO')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object ReportObservacao: TfrxReportSummary
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 363.104986870000000000
        Top = 529.134199999999900000
        Width = 755.906000000000000000
        Stretched = True
        object Memo66: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 363.104986870000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          Memo.UTF8W = (
            '.'
            '[frxDBDatasetPedidoCapa."PC_OBSERVACAO"]')
          ParentFont = False
          WordBreak = True
        end
        object Memo88: TfrxMemoView
          AllowVectorExport = True
          Top = 1.889763779999953000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'OBSERVA'#199#195'O:')
          ParentFont = False
        end
      end
    end
  end
  object frxEtiquetaA4: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42970.689604062500000000
    ReportOptions.LastChange = 43193.580681481500000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'var'
      '  vDir: string;                                        '
      'begin'
      '  vDir := <vLogoMarca>;'
      '  if (vDir <> '#39#39') then'
      '  begin              '
      '    LogoMarca.Picture.LoadFromFile(vDir);'
      '  end;              '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 1034
    Top = 749
    Datasets = <
      item
        DataSet = frxdbdtstEtiqueta
        DataSetName = 'frxDBDatasetEtiqueta'
      end>
    Variables = <
      item
        Name = ' New Category1'
        Value = Null
      end
      item
        Name = 'vNomeEmpresa'
        Value = Null
      end
      item
        Name = 'vLogoMarca'
        Value = Null
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelEtiquetaPedidoVendaA4: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 3.000000000000000000
      RightMargin = 3.000000000000000000
      TopMargin = 3.000000000000000000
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
        Height = 173.858267720000000000
        Top = 18.897650000000000000
        Width = 771.024120000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        Columns = 2
        ColumnWidth = 385.511811023622000000
        DataSet = frxdbdtstEtiqueta
        DataSetName = 'frxDBDatasetEtiqueta'
        RowCount = 0
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 0.377952760000000000
          Top = 2.377952759999999000
          Width = 378.488250000000000000
          Height = 167.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 313.000000000000000000
          Top = 112.102350000000000000
          Width = 65.488250000000000000
          Height = 38.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -32
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."ETQ_SEQUENCIA"]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 2.000000000000000000
          Top = 19.102350000000000000
          Width = 310.252010000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 15995723
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 2.000000000000000000
          Top = 38.102350000000000000
          Width = 49.267780000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            'Cliente:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 51.000000000000000000
          Top = 38.102350000000000000
          Width = 325.173470000000000000
          Height = 18.897650000000000000
          DataField = 'ETQ_CLIENTE'
          DataSet = frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."ETQ_CLIENTE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object LogoMarca: TfrxPictureView
          AllowVectorExport = True
          Left = 310.000000000000000000
          Top = 19.102350000000000000
          Width = 68.212600870000000000
          Height = 37.795275590000000000
          Center = True
          Frame.Typ = [ftBottom]
          KeepAspectRatio = False
          HightQuality = True
          Transparent = False
          TransparentColor = clWhite
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 2.000000000000000000
          Top = 74.102350000000000000
          Width = 49.267780000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Produto:')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 51.000000000000000000
          Top = 74.102350000000000000
          Width = 326.921460000000000000
          Height = 18.897650000000000000
          DataField = 'ETQ_PRODUTO'
          DataSet = frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."ETQ_PRODUTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 2.000000000000000000
          Top = 93.102350000000000000
          Width = 49.267780000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Volume:')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 51.000000000000000000
          Top = 93.102350000000000000
          Width = 326.921460000000000000
          Height = 18.897650000000000000
          DataField = 'ETQ_VOLUME_DESCRICAO'
          DataSet = frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."ETQ_VOLUME_DESCRICAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 2.000000000000000000
          Top = 112.102350000000000000
          Width = 49.267780000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Ped.:')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 51.000000000000000000
          Top = 112.102350000000000000
          Width = 99.921460000000000000
          Height = 18.897650000000000000
          DataField = 'ETQ_PEDIDO'
          DataSet = frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."ETQ_PEDIDO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 2.000000000000000000
          Top = 131.102350000000000000
          Width = 49.267780000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Carga:')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 51.000000000000000000
          Top = 131.102350000000000000
          Width = 99.921460000000000000
          Height = 18.897650000000000000
          DataField = 'ETQ_CARGA'
          DataSet = frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."ETQ_CARGA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 151.000000000000000000
          Top = 112.102350000000000000
          Width = 68.165430000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vol.:')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 219.000000000000000000
          Top = 112.102350000000000000
          Width = 94.362400000000000000
          Height = 18.897650000000000000
          DataField = 'ETQ_VOLUME'
          DataSet = frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."ETQ_VOLUME"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 151.000000000000000000
          Top = 131.102350000000000000
          Width = 68.165430000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Cor/Acab.:')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 219.000000000000000000
          Top = 131.102350000000000000
          Width = 90.582870000000000000
          Height = 18.897650000000000000
          DataField = 'ETQ_COR_ACABAMENTO'
          DataSet = frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."ETQ_COR_ACABAMENTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 313.000000000000000000
          Top = 112.102350000000000000
          Width = 65.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Seq. Faturamento')
          ParentFont = False
        end
      end
    end
  end
  object fdqryImprime_Pedido_Detalhe: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_pedido_venda_item.pevi_empresa,'
      '    tb_pedido_venda_item.pevi_pedido_venda,'
      '    tb_pedido_venda_item.pevi_sequencia,'
      '    tb_pedido_venda_item.pevi_produto,'
      '    tb_pedido_venda_item.pevi_un_venda,'
      '    tb_pedido_venda_item.pevi_quantidade,'
      '    tb_pedido_venda_item.pevi_valor_unitario,'
      '    tb_pedido_venda_item.pevi_valor_desconto,'
      '    tb_pedido_venda_item.pevi_valor_acrescimo,'
      '    tb_pedido_venda_item.pevi_sub_total,'
      '    tb_pedido_venda_item.pevi_valor_total,'
      '    tb_pedido_venda_item.pevi_total_geral,'
      '    tb_pedido_venda_item.pevi_volume_item,'
      '    tb_pedido_venda_item.pevi_observacao,'
      '    tb_pedido_venda_item.pevi_utilizar_grade,'
      '    tb_pedido_venda_item.pevi_valor_dollar_un,'
      '    tb_pedido_venda_item.pevi_dollar_atual,'
      '    tb_pedido_venda.pev_carga_ordem,'
      '    tb_produto.prd_descricao,'
      '    tb_prod_marca.pmar_descricao,'
      '    tb_prod_grupo.pgru_descricao,'
      '    tb_unidade_medida.un_descricao,'
      '    tb_pedido_venda_item_nf.pvnf_valor_total,'
      '    tb_pedido_venda_item_nf.pvnf_ipi_valor,'
      '    tb_pedido_venda_item_nf.pvnf_ipi_aliq,'
      '    tb_pedido_venda_item_nf.pvnf_icms_valor,'
      '    tb_pedido_venda_item_nf.pvnf_icms_aliq,'
      '    tb_pedido_venda_item_nf.pvnf_icms_st_valor,'
      '    tb_pedido_venda_item_nf.pvnf_pis_aliq,'
      '    tb_pedido_venda_item_nf.pvnf_confins_aliq,'
      '    tb_pedido_venda_item_grade.pevg_grade,'
      '    tb_pedido_venda_item_grade.pevg_quantidade,'
      '    tb_pedido_venda_item_grade.pevg_preco_venda,'
      '    tb_pedido_venda_item_grade.pevg_obs,'
      '    tb_grade.gra_descricao'
      'from tb_pedido_venda_item'
      
        '   left outer join tb_pedido_venda on (tb_pedido_venda_item.pevi' +
        '_empresa = tb_pedido_venda.pev_empresa) and (tb_pedido_venda_ite' +
        'm.pevi_pedido_venda = tb_pedido_venda.pev_id)'
      
        '   left outer join tb_produto on (tb_pedido_venda_item.pevi_empr' +
        'esa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_pro' +
        'duto = tb_produto.prd_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_marca = tb_p' +
        'rod_marca.pmar_id)'
      
        '   left outer join tb_prod_grupo on (tb_produto.prd_grupo = tb_p' +
        'rod_grupo.pgru_id)'
      
        '   left outer join tb_unidade_medida on (tb_pedido_venda_item.pe' +
        'vi_un_venda = tb_unidade_medida.un_sigla)'
      
        '   left outer join tb_pedido_venda_item_nf on (tb_pedido_venda_i' +
        'tem.pevi_empresa = tb_pedido_venda_item_nf.pvnf_empresa) and (tb' +
        '_pedido_venda_item.pevi_pedido_venda = tb_pedido_venda_item_nf.p' +
        'vnf_pedido_venda) and (tb_pedido_venda_item.pevi_sequencia = tb_' +
        'pedido_venda_item_nf.pvnf_sequencia)'
      
        '   left outer join tb_pedido_venda_item_grade on (tb_pedido_vend' +
        'a_item.pevi_empresa = tb_pedido_venda_item_grade.pevg_empresa) a' +
        'nd (tb_pedido_venda_item.pevi_pedido_venda = tb_pedido_venda_ite' +
        'm_grade.pevg_pedido_venda) and (tb_pedido_venda_item.pevi_sequen' +
        'cia = tb_pedido_venda_item_grade.pevg_pedido_venda_item)'
      
        '   left outer join tb_grade on (tb_pedido_venda_item_grade.pevg_' +
        'grade = tb_grade.gra_id)'
      'where '
      '   ('
      '      (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)'
      '   and '
      '      (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido)'
      '   )')
    Left = 1219
    Top = 165
    ParamData = <
      item
        Name = 'PEVI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PEVI_PEDIDO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryImprime_Pedido_DetalhePEVI_EMPRESA: TIntegerField
      FieldName = 'PEVI_EMPRESA'
      Origin = 'PEVI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryImprime_Pedido_DetalhePEVI_PEDIDO_VENDA: TIntegerField
      FieldName = 'PEVI_PEDIDO_VENDA'
      Origin = 'PEVI_PEDIDO_VENDA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryImprime_Pedido_DetalhePEVI_SEQUENCIA: TIntegerField
      FieldName = 'PEVI_SEQUENCIA'
      Origin = 'PEVI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryImprime_Pedido_DetalhePEVI_PRODUTO: TIntegerField
      FieldName = 'PEVI_PRODUTO'
      Origin = 'PEVI_PRODUTO'
    end
    object fdqryImprime_Pedido_DetalhePEVI_UN_VENDA: TStringField
      FieldName = 'PEVI_UN_VENDA'
      Origin = 'PEVI_UN_VENDA'
      Size = 3
    end
    object fdqryImprime_Pedido_DetalhePEVI_QUANTIDADE: TFMTBCDField
      FieldName = 'PEVI_QUANTIDADE'
      Origin = 'PEVI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryImprime_Pedido_DetalhePEVI_VALOR_UNITARIO: TBCDField
      FieldName = 'PEVI_VALOR_UNITARIO'
      Origin = 'PEVI_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePEVI_VALOR_DESCONTO: TBCDField
      FieldName = 'PEVI_VALOR_DESCONTO'
      Origin = 'PEVI_VALOR_DESCONTO'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePEVI_VALOR_ACRESCIMO: TBCDField
      FieldName = 'PEVI_VALOR_ACRESCIMO'
      Origin = 'PEVI_VALOR_ACRESCIMO'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePEVI_SUB_TOTAL: TBCDField
      FieldName = 'PEVI_SUB_TOTAL'
      Origin = 'PEVI_SUB_TOTAL'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePEVI_VALOR_TOTAL: TBCDField
      FieldName = 'PEVI_VALOR_TOTAL'
      Origin = 'PEVI_VALOR_TOTAL'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePEVI_OBSERVACAO: TStringField
      FieldName = 'PEVI_OBSERVACAO'
      Origin = 'PEVI_OBSERVACAO'
      Size = 2000
    end
    object fdqryImprime_Pedido_DetalhePRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryImprime_Pedido_DetalhePMAR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PMAR_DESCRICAO'
      Origin = 'PMAR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryImprime_Pedido_DetalheUN_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'UN_DESCRICAO'
      Origin = 'UN_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryImprime_Pedido_DetalhePGRU_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryImprime_Pedido_DetalhePEV_CARGA_ORDEM: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_CARGA_ORDEM'
      Origin = 'PEV_CARGA_ORDEM'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_DetalhePEVI_TOTAL_GERAL: TBCDField
      FieldName = 'PEVI_TOTAL_GERAL'
      Origin = 'PEVI_TOTAL_GERAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePVNF_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PVNF_VALOR_TOTAL'
      Origin = 'PVNF_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePVNF_IPI_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PVNF_IPI_VALOR'
      Origin = 'PVNF_IPI_VALOR'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_DetalhePVNF_IPI_ALIQ: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PVNF_IPI_ALIQ'
      Origin = 'PVNF_IPI_ALIQ'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_DetalhePVNF_ICMS_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PVNF_ICMS_VALOR'
      Origin = 'PVNF_ICMS_VALOR'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_DetalhePVNF_ICMS_ALIQ: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PVNF_ICMS_ALIQ'
      Origin = 'PVNF_ICMS_ALIQ'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_DetalhePVNF_ICMS_ST_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PVNF_ICMS_ST_VALOR'
      Origin = 'PVNF_ICMS_ST_VALOR'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_DetalhePEVI_VOLUME_ITEM: TIntegerField
      FieldName = 'PEVI_VOLUME_ITEM'
      Origin = 'PEVI_VOLUME_ITEM'
    end
    object fdqryImprime_Pedido_DetalhePEVI_UTILIZAR_GRADE: TStringField
      DisplayLabel = 'Utilizar Grade'
      FieldName = 'PEVI_UTILIZAR_GRADE'
      Origin = 'PEVI_UTILIZAR_GRADE'
      Size = 1
    end
    object fdqryImprime_Pedido_DetalhePEVG_GRADE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PEVG_GRADE'
      Origin = 'PEVG_GRADE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_DetalhePEVG_QUANTIDADE: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVG_QUANTIDADE'
      Origin = 'PEVG_QUANTIDADE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 6
    end
    object fdqryImprime_Pedido_DetalhePEVG_PRECO_VENDA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVG_PRECO_VENDA'
      Origin = 'PEVG_PRECO_VENDA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePEVG_OBS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PEVG_OBS'
      Origin = 'PEVG_OBS'
      ProviderFlags = []
      ReadOnly = True
      Size = 2000
    end
    object fdqryImprime_Pedido_DetalheGRA_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'GRA_DESCRICAO'
      Origin = 'GRA_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryImprime_Pedido_DetalhePEVI_VALOR_DOLLAR_UN: TBCDField
      FieldName = 'PEVI_VALOR_DOLLAR_UN'
      Origin = 'PEVI_VALOR_DOLLAR_UN'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePVNF_PIS_ALIQ: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PVNF_PIS_ALIQ'
      Origin = 'PVNF_PIS_ALIQ'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_DetalhePVNF_CONFINS_ALIQ: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PVNF_CONFINS_ALIQ'
      Origin = 'PVNF_CONFINS_ALIQ'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_DetalhePEVI_DOLLAR_ATUAL: TBCDField
      FieldName = 'PEVI_DOLLAR_ATUAL'
      Origin = 'PEVI_DOLLAR_ATUAL'
      Precision = 18
    end
  end
  object fdqryIMPRIME_PEDIDO_ITEM: TFDQuery
    IndexFieldNames = 'PGRU_DESCRICAO;PRD_DESCRICAO'
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_pedido_venda_item.pevi_empresa,'
      '    tb_pedido_venda_item.pevi_pedido_venda,'
      '    tb_pedido_venda_item.pevi_sequencia,'
      '    tb_pedido_venda_item.pevi_produto,'
      '    tb_pedido_venda_item.pevi_descricao,'
      '    tb_pedido_venda_item.pevi_un_venda,'
      '    tb_pedido_venda_item.pevi_quantidade,'
      '    tb_pedido_venda_item.pevi_valor_unitario,'
      '    tb_pedido_venda_item.pevi_valor_desconto,'
      '    tb_pedido_venda_item.pevi_valor_acrescimo,'
      '    tb_pedido_venda_item.pevi_sub_total,'
      '    tb_pedido_venda_item.pevi_valor_total,'
      '    tb_pedido_venda_item.pevi_total_geral,'
      '    tb_pedido_venda_item.pevi_volume_item,'
      '    tb_pedido_venda_item.pevi_utilizar_grade,'
      '     tb_pedido_venda_item.pevi_observacao,'
      '    tb_pedido_venda.pev_carga_ordem,'
      '    tb_produto.prd_descricao,'
      '    tb_prod_marca.pmar_descricao,'
      '    tb_prod_grupo.pgru_descricao,'
      '    tb_unidade_medida.un_descricao,'
      '    tb_pedido_venda_item_nf.pvnf_valor_total,'
      '    tb_pedido_venda_item_nf.pvnf_ipi_valor,'
      '    tb_pedido_venda_item_nf.pvnf_ipi_aliq,'
      '    tb_pedido_venda_item_nf.pvnf_icms_valor,'
      '    tb_pedido_venda_item_nf.pvnf_icms_aliq,'
      '    tb_pedido_venda_item_nf.pvnf_icms_st_valor,'
      '    tb_pedido_venda_item_grade.pevg_grade,'
      '    tb_pedido_venda_item_grade.pevg_quantidade,'
      '    tb_pedido_venda_item_grade.pevg_preco_venda,'
      '    tb_pedido_venda_item_grade.pevg_obs,'
      '    tb_grade.gra_descricao'
      'from tb_pedido_venda_item'
      
        '   left outer join tb_pedido_venda on (tb_pedido_venda_item.pevi' +
        '_empresa = tb_pedido_venda.pev_empresa) and (tb_pedido_venda_ite' +
        'm.pevi_pedido_venda = tb_pedido_venda.pev_id)'
      
        '   left outer join tb_produto on (tb_pedido_venda_item.pevi_empr' +
        'esa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_pro' +
        'duto = tb_produto.prd_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_marca = tb_p' +
        'rod_marca.pmar_id)'
      
        '   left outer join tb_prod_grupo on (tb_produto.prd_grupo = tb_p' +
        'rod_grupo.pgru_id)'
      
        '   left outer join tb_unidade_medida on (tb_pedido_venda_item.pe' +
        'vi_un_venda = tb_unidade_medida.un_sigla)'
      
        '   left outer join tb_pedido_venda_item_nf on (tb_pedido_venda_i' +
        'tem.pevi_empresa = tb_pedido_venda_item_nf.pvnf_empresa) and (tb' +
        '_pedido_venda_item.pevi_pedido_venda = tb_pedido_venda_item_nf.p' +
        'vnf_pedido_venda) and (tb_pedido_venda_item.pevi_sequencia = tb_' +
        'pedido_venda_item_nf.pvnf_sequencia)'
      
        '   left outer join tb_pedido_venda_item_grade on (tb_pedido_vend' +
        'a_item.pevi_empresa = tb_pedido_venda_item_grade.pevg_empresa) a' +
        'nd (tb_pedido_venda_item.pevi_pedido_venda = tb_pedido_venda_ite' +
        'm_grade.pevg_pedido_venda) and (tb_pedido_venda_item.pevi_sequen' +
        'cia = tb_pedido_venda_item_grade.pevg_pedido_venda_item)'
      
        '   left outer join tb_grade on (tb_pedido_venda_item_grade.pevg_' +
        'grade = tb_grade.gra_id)'
      'where '
      '   ('
      '      (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)'
      '   and '
      
        '      (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_ven' +
        'da)'
      '   )'
      'order by tb_prod_grupo.pgru_descricao, tb_produto.prd_descricao')
    Left = 640
    Top = 112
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
    object fdqryIMPRIME_PEDIDO_ITEMPEVI_EMPRESA: TIntegerField
      FieldName = 'PEVI_EMPRESA'
      Origin = 'PEVI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIME_PEDIDO_ITEMPEVI_PEDIDO_VENDA: TIntegerField
      FieldName = 'PEVI_PEDIDO_VENDA'
      Origin = 'PEVI_PEDIDO_VENDA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIME_PEDIDO_ITEMPEVI_SEQUENCIA: TIntegerField
      FieldName = 'PEVI_SEQUENCIA'
      Origin = 'PEVI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIME_PEDIDO_ITEMPEVI_PRODUTO: TIntegerField
      FieldName = 'PEVI_PRODUTO'
      Origin = 'PEVI_PRODUTO'
    end
    object fdqryIMPRIME_PEDIDO_ITEMPEVI_QUANTIDADE: TFMTBCDField
      FieldName = 'PEVI_QUANTIDADE'
      Origin = 'PEVI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryIMPRIME_PEDIDO_ITEMPEVI_VALOR_UNITARIO: TBCDField
      FieldName = 'PEVI_VALOR_UNITARIO'
      Origin = 'PEVI_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryIMPRIME_PEDIDO_ITEMPEVI_VALOR_DESCONTO: TBCDField
      FieldName = 'PEVI_VALOR_DESCONTO'
      Origin = 'PEVI_VALOR_DESCONTO'
      Precision = 18
    end
    object fdqryIMPRIME_PEDIDO_ITEMPEVI_VALOR_ACRESCIMO: TBCDField
      FieldName = 'PEVI_VALOR_ACRESCIMO'
      Origin = 'PEVI_VALOR_ACRESCIMO'
      Precision = 18
    end
    object fdqryIMPRIME_PEDIDO_ITEMPEVI_SUB_TOTAL: TBCDField
      FieldName = 'PEVI_SUB_TOTAL'
      Origin = 'PEVI_SUB_TOTAL'
      Precision = 18
    end
    object fdqryIMPRIME_PEDIDO_ITEMPEVI_VALOR_TOTAL: TBCDField
      FieldName = 'PEVI_VALOR_TOTAL'
      Origin = 'PEVI_VALOR_TOTAL'
      Precision = 18
    end
    object fdqryIMPRIME_PEDIDO_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIME_PEDIDO_ITEMPMAR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PMAR_DESCRICAO'
      Origin = 'PMAR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIME_PEDIDO_ITEMPEVI_DESCRICAO: TStringField
      FieldName = 'PEVI_DESCRICAO'
      Origin = 'PEVI_DESCRICAO'
      Size = 100
    end
    object fdqryIMPRIME_PEDIDO_ITEMPGRU_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIME_PEDIDO_ITEMPEVI_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'PEVI_OBSERVACAO'
      Origin = 'PEVI_OBSERVACAO'
      Size = 2000
    end
    object fdqryIMPRIME_PEDIDO_ITEMPEVI_UN_VENDA: TStringField
      FieldName = 'PEVI_UN_VENDA'
      Origin = 'PEVI_UN_VENDA'
      Size = 3
    end
    object fdqryIMPRIME_PEDIDO_ITEMPEVI_TOTAL_GERAL: TBCDField
      FieldName = 'PEVI_TOTAL_GERAL'
      Origin = 'PEVI_TOTAL_GERAL'
      Precision = 18
    end
    object fdqryIMPRIME_PEDIDO_ITEMPEVI_VOLUME_ITEM: TIntegerField
      FieldName = 'PEVI_VOLUME_ITEM'
      Origin = 'PEVI_VOLUME_ITEM'
    end
    object fdqryIMPRIME_PEDIDO_ITEMPEV_CARGA_ORDEM: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_CARGA_ORDEM'
      Origin = 'PEV_CARGA_ORDEM'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryIMPRIME_PEDIDO_ITEMUN_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'UN_DESCRICAO'
      Origin = 'UN_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryIMPRIME_PEDIDO_ITEMPVNF_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PVNF_VALOR_TOTAL'
      Origin = 'PVNF_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryIMPRIME_PEDIDO_ITEMPVNF_IPI_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PVNF_IPI_VALOR'
      Origin = 'PVNF_IPI_VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIME_PEDIDO_ITEMPVNF_IPI_ALIQ: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PVNF_IPI_ALIQ'
      Origin = 'PVNF_IPI_ALIQ'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIME_PEDIDO_ITEMPVNF_ICMS_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PVNF_ICMS_VALOR'
      Origin = 'PVNF_ICMS_VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIME_PEDIDO_ITEMPVNF_ICMS_ALIQ: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PVNF_ICMS_ALIQ'
      Origin = 'PVNF_ICMS_ALIQ'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIME_PEDIDO_ITEMPVNF_ICMS_ST_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PVNF_ICMS_ST_VALOR'
      Origin = 'PVNF_ICMS_ST_VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIME_PEDIDO_ITEMPEVG_GRADE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PEVG_GRADE'
      Origin = 'PEVG_GRADE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryIMPRIME_PEDIDO_ITEMPEVG_QUANTIDADE: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVG_QUANTIDADE'
      Origin = 'PEVG_QUANTIDADE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 6
    end
    object fdqryIMPRIME_PEDIDO_ITEMPEVG_PRECO_VENDA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVG_PRECO_VENDA'
      Origin = 'PEVG_PRECO_VENDA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryIMPRIME_PEDIDO_ITEMPEVG_OBS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PEVG_OBS'
      Origin = 'PEVG_OBS'
      ProviderFlags = []
      ReadOnly = True
      Size = 2000
    end
    object fdqryIMPRIME_PEDIDO_ITEMGRA_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'GRA_DESCRICAO'
      Origin = 'GRA_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryIMPRIME_PEDIDO_ITEMPEVI_UTILIZAR_GRADE: TStringField
      FieldName = 'PEVI_UTILIZAR_GRADE'
      Origin = 'PEVI_UTILIZAR_GRADE'
      Size = 1
    end
  end
  object fdqryLISTA_PEDIDO_VENDA_GRADE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_pedido_venda_item_grade.pevg_empresa,'
      '    tb_pedido_venda_item_grade.pevg_pedido_venda,'
      '    tb_pedido_venda_item_grade.pevg_pedido_venda_item,'
      '    tb_pedido_venda_item_grade.pevg_sequencia,'
      '    tb_pedido_venda_item_grade.pevg_grade,'
      '    tb_pedido_venda_item_grade.pevg_quantidade,'
      '    tb_pedido_venda_item_grade.pevg_preco_venda,'
      '    tb_pedido_venda_item_grade.pevg_obs,'
      '    tb_pedido_venda_item_grade.pevg_sub_total,'
      '    tb_pedido_venda_item_grade.pevg_valor_desconto,'
      '    tb_pedido_venda_item_grade.pevg_valor_acrescimo,'
      '    tb_pedido_venda_item_grade.pevg_valor_total,'
      '    tb_pedido_venda_item_grade.pevg_valor_imposto,'
      '    tb_pedido_venda_item_grade.pevg_total_geral,'
      '    tb_grade.gra_descricao'
      'from tb_pedido_venda_item_grade'
      
        '   left outer join tb_grade on (tb_pedido_venda_item_grade.pevg_' +
        'grade = tb_grade.gra_id)'
      'where '
      '   ('
      '      (tb_pedido_venda_item_grade.pevg_empresa = :pevg_empresa)'
      '   and '
      
        '      (tb_pedido_venda_item_grade.pevg_pedido_venda = :pevg_pedi' +
        'do)'
      '   )'
      
        'order by tb_pedido_venda_item_grade.pevg_pedido_venda_item desc,' +
        ' tb_grade.gra_descricao')
    Left = 640
    Top = 353
    ParamData = <
      item
        Name = 'PEVG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PEVG_PEDIDO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PEDIDO_VENDA_GRADEPEVG_EMPRESA: TIntegerField
      FieldName = 'PEVG_EMPRESA'
      Origin = 'PEVG_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_VENDA_GRADEPEVG_PEDIDO_VENDA: TIntegerField
      FieldName = 'PEVG_PEDIDO_VENDA'
      Origin = 'PEVG_PEDIDO_VENDA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_VENDA_GRADEPEVG_PEDIDO_VENDA_ITEM: TIntegerField
      FieldName = 'PEVG_PEDIDO_VENDA_ITEM'
      Origin = 'PEVG_PEDIDO_VENDA_ITEM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_VENDA_GRADEPEVG_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'PEVG_SEQUENCIA'
      Origin = 'PEVG_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_VENDA_GRADEPEVG_GRADE: TIntegerField
      DisplayLabel = 'Grade'
      FieldName = 'PEVG_GRADE'
      Origin = 'PEVG_GRADE'
    end
    object fdqryLISTA_PEDIDO_VENDA_GRADEPEVG_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Qtde'
      FieldName = 'PEVG_QUANTIDADE'
      Origin = 'PEVG_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PEDIDO_VENDA_GRADEGRA_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'GRA_DESCRICAO'
      Origin = 'GRA_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_PEDIDO_VENDA_GRADEPEVG_PRECO_VENDA: TBCDField
      DisplayLabel = 'Pre'#231'o Venda'
      FieldName = 'PEVG_PRECO_VENDA'
      Origin = 'PEVG_PRECO_VENDA'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_GRADEPEVG_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'PEVG_VALOR_DESCONTO'
      Origin = 'PEVG_VALOR_DESCONTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_GRADEPEVG_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Acr'#233'scimo'
      FieldName = 'PEVG_VALOR_ACRESCIMO'
      Origin = 'PEVG_VALOR_ACRESCIMO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_GRADEPEVG_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'PEVG_VALOR_TOTAL'
      Origin = 'PEVG_VALOR_TOTAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_GRADEPEVG_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'PEVG_SUB_TOTAL'
      Origin = 'PEVG_SUB_TOTAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_GRADEPEVG_VALOR_IMPOSTO: TBCDField
      DisplayLabel = 'Imposto'
      FieldName = 'PEVG_VALOR_IMPOSTO'
      Origin = 'PEVG_VALOR_IMPOSTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_GRADEPEVG_TOTAL_GERAL: TBCDField
      DisplayLabel = 'Total Geral'
      FieldName = 'PEVG_TOTAL_GERAL'
      Origin = 'PEVG_TOTAL_GERAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_GRADEPEVG_OBS: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'PEVG_OBS'
      Origin = 'PEVG_OBS'
      Size = 2000
    end
  end
  object fdqryJUNTAR_PEDIDO_VENDA_ITEM_GRADE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_pedido_venda_item_grade.pevg_empresa,'
      '    tb_pedido_venda_item_grade.pevg_pedido_venda,'
      '    tb_pedido_venda_item_grade.pevg_pedido_venda_item,'
      '    tb_pedido_venda_item_grade.pevg_sequencia,'
      '    tb_pedido_venda_item_grade.pevg_grade,'
      '    tb_pedido_venda_item_grade.pevg_preco_venda,'
      '    tb_pedido_venda_item_grade.pevg_sub_total,'
      '    tb_pedido_venda_item_grade.pevg_quantidade,'
      '    tb_pedido_venda_item_grade.pevg_obs,'
      '    tb_pedido_venda_item_grade.pevg_valor_desconto,'
      '    tb_pedido_venda_item_grade.pevg_valor_acrescimo,'
      '    tb_pedido_venda_item_grade.pevg_valor_total,    '
      '    tb_pedido_venda_item_grade.pevg_valor_imposto,'
      '    tb_pedido_venda_item_grade.pevg_total_geral,'
      '    tb_grade.gra_descricao'
      'from tb_pedido_venda_item_grade'
      
        '   left outer join tb_grade on (tb_pedido_venda_item_grade.pevg_' +
        'grade = tb_grade.gra_id)'
      'where '
      '   ('
      '      (tb_pedido_venda_item_grade.pevg_empresa = :pevg_empresa)'
      '   and '
      
        '      (tb_pedido_venda_item_grade.pevg_pedido_venda = :pevg_pedi' +
        'do)'
      '   and '
      
        '      (tb_pedido_venda_item_grade.pevg_pedido_venda_item = :pevg' +
        '_item)'
      '   )'
      'order by tb_grade.gra_descricao')
    Left = 640
    Top = 697
    ParamData = <
      item
        Name = 'PEVG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'PEVG_PEDIDO'
        DataType = ftInteger
        ParamType = ptInput
        Value = 10709
      end
      item
        Name = 'PEVG_ITEM'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_GRADEPEVG_EMPRESA: TIntegerField
      FieldName = 'PEVG_EMPRESA'
      Origin = 'PEVG_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_GRADEPEVG_PEDIDO_VENDA: TIntegerField
      FieldName = 'PEVG_PEDIDO_VENDA'
      Origin = 'PEVG_PEDIDO_VENDA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_GRADEPEVG_PEDIDO_VENDA_ITEM: TIntegerField
      FieldName = 'PEVG_PEDIDO_VENDA_ITEM'
      Origin = 'PEVG_PEDIDO_VENDA_ITEM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_GRADEPEVG_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'PEVG_SEQUENCIA'
      Origin = 'PEVG_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_GRADEPEVG_GRADE: TIntegerField
      DisplayLabel = 'Grade'
      FieldName = 'PEVG_GRADE'
      Origin = 'PEVG_GRADE'
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_GRADEPEVG_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Qtde'
      FieldName = 'PEVG_QUANTIDADE'
      Origin = 'PEVG_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 6
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_GRADEGRA_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'GRA_DESCRICAO'
      Origin = 'GRA_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_GRADEPEVG_PRECO_VENDA: TBCDField
      DisplayLabel = 'Pre'#231'o Venda'
      FieldName = 'PEVG_PRECO_VENDA'
      Origin = 'PEVG_PRECO_VENDA'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_GRADEPEVG_OBS: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'PEVG_OBS'
      Origin = 'PEVG_OBS'
      Size = 2000
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_GRADEPEVG_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'PEVG_VALOR_DESCONTO'
      Origin = 'PEVG_VALOR_DESCONTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_GRADEPEVG_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Acr'#233'scimo'
      FieldName = 'PEVG_VALOR_ACRESCIMO'
      Origin = 'PEVG_VALOR_ACRESCIMO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_GRADEPEVG_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'PEVG_VALOR_TOTAL'
      Origin = 'PEVG_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_GRADEPEVG_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'PEVG_SUB_TOTAL'
      Origin = 'PEVG_SUB_TOTAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_GRADEPEVG_VALOR_IMPOSTO: TBCDField
      DisplayLabel = 'Imposto'
      FieldName = 'PEVG_VALOR_IMPOSTO'
      Origin = 'PEVG_VALOR_IMPOSTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_GRADEPEVG_TOTAL_GERAL: TBCDField
      DisplayLabel = 'Total Geral'
      FieldName = 'PEVG_TOTAL_GERAL'
      Origin = 'PEVG_TOTAL_GERAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
  end
  object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_pedido_venda_item_nf.pvnf_empresa,'
      '    tb_pedido_venda_item_nf.pvnf_pedido_venda,'
      '    tb_pedido_venda_item_nf.pvnf_sequencia,'
      '    tb_pedido_venda_item_nf.pvnf_produto,'
      '    tb_pedido_venda_item_nf.pvnf_descricao,'
      '    tb_pedido_venda_item_nf.pvnf_quantidade,'
      '    tb_pedido_venda_item_nf.pvnf_valor_unitario,'
      '    tb_pedido_venda_item_nf.pvnf_valor_sub_total,'
      '    tb_pedido_venda_item_nf.pvnf_valor_desconto,'
      '    tb_pedido_venda_item_nf.pvnf_valor_despesas,'
      '    tb_pedido_venda_item_nf.pvnf_valor_total,'
      '    tb_pedido_venda_item_nf.pvnf_cfop,'
      '    tb_pedido_venda_item_nf.pvnf_ncm,'
      '    tb_pedido_venda_item_nf.pvnf_valor_impostos,'
      '    tb_pedido_venda_item_nf.pvnf_icms_origem,'
      '    tb_pedido_venda_item_nf.pvnf_icms_csosn,'
      '    tb_pedido_venda_item_nf.pvnf_icms_cst,'
      '    tb_pedido_venda_item_nf.pvnf_icms_bc,'
      '    tb_pedido_venda_item_nf.pvnf_icms_valor,'
      '    tb_pedido_venda_item_nf.pvnf_icms_aliq,'
      '    tb_pedido_venda_item_nf.pvnf_icms_cred_aliq,'
      '    tb_pedido_venda_item_nf.pvnf_icms_cred_valor,'
      '    tb_pedido_venda_item_nf.pvnf_icms_st_bc,'
      '    tb_pedido_venda_item_nf.pvnf_icms_st_valor,'
      '    tb_pedido_venda_item_nf.pvnf_icms_st_aliq,'
      '    tb_pedido_venda_item_nf.pvnf_ipi_cst,'
      '    tb_pedido_venda_item_nf.pvnf_ipi_valor,'
      '    tb_pedido_venda_item_nf.pvnf_ipi_aliq,'
      '    tb_pedido_venda_item_nf.pvnf_ipi_enq,'
      '    tb_pedido_venda_item_nf.pvnf_pis_cst,'
      '    tb_pedido_venda_item_nf.pvnf_pis_bc,'
      '    tb_pedido_venda_item_nf.pvnf_pis_aliq,'
      '    tb_pedido_venda_item_nf.pvnf_pis_valor,'
      '    tb_pedido_venda_item_nf.pvnf_confins_cst,'
      '    tb_pedido_venda_item_nf.pvnf_confins_bc,'
      '    tb_pedido_venda_item_nf.pvnf_confins_aliq,'
      '    tb_pedido_venda_item_nf.pvnf_confins_valor,'
      '    tb_pedido_venda_item_nf.pvnf_icms_red_bc,'
      '    tb_pedido_venda_item_nf.pvnf_icms_mva,'
      '    tb_pedido_venda_item_nf.pvnf_icms_st_red_bc,'
      '    tb_pedido_venda_item_nf.pvnf_cest,'
      '    tb_pedido_venda_item_nf.pvnf_icms_aliq_uf_dest,'
      '    tb_pedido_venda_item_nf.pvnf_icms_partilha,'
      '    tb_pedido_venda_item_nf.pvnf_icms_valor_difal,'
      '    tb_pedido_venda_item_nf.pvnf_icms_valor_uf_dest,'
      '    tb_pedido_venda_item_nf.pvnf_icms_valor_uf_origem,'
      '    tb_pedido_venda_item_nf.pvnf_fcp_aliq,'
      '    tb_pedido_venda_item_nf.pvnf_fcp_valor,'
      '    tb_pedido_venda_item_nf.pvnf_icms_bc_uf_dest,'
      '    tb_pedido_venda_item_nf.pvnf_icms_aliq_inter,'
      '    tb_pedido_venda_item_nf.pvnf_confins_nat_rec,'
      '    tb_pedido_venda_item_nf.pvnf_pis_nat_rec,'
      '    tb_pedido_venda_item_nf.pvnf_ipi_bc,'
      '    tb_pedido_venda_item_nf.pvnf_codigo_fci,'
      '    tb_pedido_venda_item_nf.pvnf_conteudo_importacao'
      'from tb_pedido_venda_item_nf'
      'where '
      '   ('
      '      (tb_pedido_venda_item_nf.pvnf_empresa = :pvnf_empresa)'
      '   and '
      
        '      (tb_pedido_venda_item_nf.pvnf_pedido_venda = :pvnf_pedido_' +
        'venda)'
      '   and '
      '      (tb_pedido_venda_item_nf.pvnf_sequencia = :pvnf_sequencia)'
      '   )')
    Left = 441
    Top = 749
    ParamData = <
      item
        Name = 'PVNF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PVNF_PEDIDO_VENDA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PVNF_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_EMPRESA: TIntegerField
      FieldName = 'PVNF_EMPRESA'
      Origin = 'PVNF_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_PEDIDO_VENDA: TIntegerField
      FieldName = 'PVNF_PEDIDO_VENDA'
      Origin = 'PVNF_PEDIDO_VENDA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_SEQUENCIA: TIntegerField
      FieldName = 'PVNF_SEQUENCIA'
      Origin = 'PVNF_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'PVNF_PRODUTO'
      Origin = 'PVNF_PRODUTO'
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o NF'
      FieldName = 'PVNF_DESCRICAO'
      Origin = 'PVNF_DESCRICAO'
      Size = 100
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantdade NF'
      FieldName = 'PVNF_QUANTIDADE'
      Origin = 'PVNF_QUANTIDADE'
      DisplayFormat = ',0.0000######'
      EditFormat = ',0.0000######'
      Precision = 18
      Size = 6
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_UNITARIO: TFMTBCDField
      DisplayLabel = 'Valor Unit'#225'rio NF'
      FieldName = 'PVNF_VALOR_UNITARIO'
      Origin = 'PVNF_VALOR_UNITARIO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 10
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total NF'
      FieldName = 'PVNF_VALOR_SUB_TOTAL'
      Origin = 'PVNF_VALOR_SUB_TOTAL'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Valor Desconto NF'
      FieldName = 'PVNF_VALOR_DESCONTO'
      Origin = 'PVNF_VALOR_DESCONTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_DESPESAS: TBCDField
      DisplayLabel = 'Outras Despesas NF'
      FieldName = 'PVNF_VALOR_DESPESAS'
      Origin = 'PVNF_VALOR_DESPESAS'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Total NF'
      FieldName = 'PVNF_VALOR_TOTAL'
      Origin = 'PVNF_VALOR_TOTAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_CFOP: TStringField
      DisplayLabel = 'CFOP'
      FieldName = 'PVNF_CFOP'
      Origin = 'PVNF_CFOP'
      Size = 4
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_NCM: TStringField
      DisplayLabel = 'NCM'
      FieldName = 'PVNF_NCM'
      Origin = 'PVNF_NCM'
      Size = 8
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_IMPOSTOS: TBCDField
      DisplayLabel = 'Valor Impostos'
      FieldName = 'PVNF_VALOR_IMPOSTOS'
      Origin = 'PVNF_VALOR_IMPOSTOS'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 2
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ORIGEM: TStringField
      DisplayLabel = 'ICMS Origem'
      FieldName = 'PVNF_ICMS_ORIGEM'
      Origin = 'PVNF_ICMS_ORIGEM'
      Size = 1
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CSOSN: TStringField
      DisplayLabel = 'CSOSN'
      FieldName = 'PVNF_ICMS_CSOSN'
      Origin = 'PVNF_ICMS_CSOSN'
      Size = 4
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CST: TStringField
      DisplayLabel = 'CST ICMS'
      FieldName = 'PVNF_ICMS_CST'
      Origin = 'PVNF_ICMS_CST'
      Size = 3
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_BC: TBCDField
      DisplayLabel = 'BC ICMS'
      FieldName = 'PVNF_ICMS_BC'
      Origin = 'PVNF_ICMS_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_VALOR: TBCDField
      DisplayLabel = 'Valor ICMS'
      FieldName = 'PVNF_ICMS_VALOR'
      Origin = 'PVNF_ICMS_VALOR'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 2
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ: TBCDField
      DisplayLabel = 'Aliq. ICMS'
      FieldName = 'PVNF_ICMS_ALIQ'
      Origin = 'PVNF_ICMS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CRED_ALIQ: TBCDField
      DisplayLabel = 'Aliq. Cred. ICMS'
      FieldName = 'PVNF_ICMS_CRED_ALIQ'
      Origin = 'PVNF_ICMS_CRED_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CRED_VALOR: TBCDField
      DisplayLabel = 'Valor Cred. ICMS'
      FieldName = 'PVNF_ICMS_CRED_VALOR'
      Origin = 'PVNF_ICMS_CRED_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_BC: TBCDField
      DisplayLabel = 'BC ICMS ST'
      FieldName = 'PVNF_ICMS_ST_BC'
      Origin = 'PVNF_ICMS_ST_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_VALOR: TBCDField
      DisplayLabel = 'Valor ST'
      FieldName = 'PVNF_ICMS_ST_VALOR'
      Origin = 'PVNF_ICMS_ST_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_ALIQ: TBCDField
      DisplayLabel = 'Aliq. ST'
      FieldName = 'PVNF_ICMS_ST_ALIQ'
      Origin = 'PVNF_ICMS_ST_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_IPI_CST: TStringField
      DisplayLabel = 'CST IPI'
      FieldName = 'PVNF_IPI_CST'
      Origin = 'PVNF_IPI_CST'
      Size = 2
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_IPI_VALOR: TBCDField
      DisplayLabel = 'Valor IPI'
      FieldName = 'PVNF_IPI_VALOR'
      Origin = 'PVNF_IPI_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_IPI_ALIQ: TBCDField
      DisplayLabel = 'Aliq IPI'
      FieldName = 'PVNF_IPI_ALIQ'
      Origin = 'PVNF_IPI_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_IPI_ENQ: TStringField
      DisplayLabel = 'Enq. IPI'
      FieldName = 'PVNF_IPI_ENQ'
      Origin = 'PVNF_IPI_ENQ'
      Size = 3
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_PIS_CST: TStringField
      DisplayLabel = 'CST PIS'
      FieldName = 'PVNF_PIS_CST'
      Origin = 'PVNF_PIS_CST'
      Size = 2
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_PIS_BC: TBCDField
      DisplayLabel = 'BC PIS'
      FieldName = 'PVNF_PIS_BC'
      Origin = 'PVNF_PIS_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_PIS_ALIQ: TBCDField
      DisplayLabel = 'Aliq. PIS'
      FieldName = 'PVNF_PIS_ALIQ'
      Origin = 'PVNF_PIS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_PIS_VALOR: TBCDField
      DisplayLabel = 'Valor PIS'
      FieldName = 'PVNF_PIS_VALOR'
      Origin = 'PVNF_PIS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_CONFINS_CST: TStringField
      DisplayLabel = 'CST COFINS'
      FieldName = 'PVNF_CONFINS_CST'
      Origin = 'PVNF_CONFINS_CST'
      Size = 2
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_CONFINS_BC: TBCDField
      DisplayLabel = 'BC COFINS'
      FieldName = 'PVNF_CONFINS_BC'
      Origin = 'PVNF_CONFINS_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_CONFINS_ALIQ: TBCDField
      DisplayLabel = 'Aliq. COFINS'
      FieldName = 'PVNF_CONFINS_ALIQ'
      Origin = 'PVNF_CONFINS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_CONFINS_VALOR: TBCDField
      DisplayLabel = 'Valor COFINS'
      FieldName = 'PVNF_CONFINS_VALOR'
      Origin = 'PVNF_CONFINS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_RED_BC: TBCDField
      DisplayLabel = 'Red. BC ICMS'
      FieldName = 'PVNF_ICMS_RED_BC'
      Origin = 'PVNF_ICMS_RED_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_MVA: TBCDField
      DisplayLabel = 'Mva(%)'
      FieldName = 'PVNF_ICMS_MVA'
      Origin = 'PVNF_ICMS_MVA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_RED_BC: TBCDField
      DisplayLabel = 'Red. BC ST'
      FieldName = 'PVNF_ICMS_ST_RED_BC'
      Origin = 'PVNF_ICMS_ST_RED_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_CEST: TStringField
      DisplayLabel = 'CEST'
      FieldName = 'PVNF_CEST'
      Origin = 'PVNF_CEST'
      Size = 7
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ_UF_DEST: TBCDField
      DisplayLabel = 'Aliq. ICMS UF Destino'
      FieldName = 'PVNF_ICMS_ALIQ_UF_DEST'
      Origin = 'PVNF_ICMS_ALIQ_UF_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_PARTILHA: TBCDField
      DisplayLabel = 'Partilha ICMS'
      FieldName = 'PVNF_ICMS_PARTILHA'
      Origin = 'PVNF_ICMS_PARTILHA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_VALOR_DIFAL: TBCDField
      DisplayLabel = 'Valor Difal'
      FieldName = 'PVNF_ICMS_VALOR_DIFAL'
      Origin = 'PVNF_ICMS_VALOR_DIFAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_VALOR_UF_DEST: TBCDField
      DisplayLabel = 'Valor ICMS UF Dest'
      FieldName = 'PVNF_ICMS_VALOR_UF_DEST'
      Origin = 'PVNF_ICMS_VALOR_UF_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_VALOR_UF_ORIGEM: TBCDField
      DisplayLabel = 'Valor ICMS UF Origem'
      FieldName = 'PVNF_ICMS_VALOR_UF_ORIGEM'
      Origin = 'PVNF_ICMS_VALOR_UF_ORIGEM'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ALIQ: TBCDField
      DisplayLabel = 'Aliq. FCP'
      FieldName = 'PVNF_FCP_ALIQ'
      Origin = 'PVNF_FCP_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_FCP_VALOR: TBCDField
      DisplayLabel = 'Valor FCP'
      FieldName = 'PVNF_FCP_VALOR'
      Origin = 'PVNF_FCP_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_BC_UF_DEST: TBCDField
      DisplayLabel = 'BC ICMS UF Dest.'
      FieldName = 'PVNF_ICMS_BC_UF_DEST'
      Origin = 'PVNF_ICMS_BC_UF_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ_INTER: TBCDField
      DisplayLabel = 'Aliq. Inter. ICMS'
      FieldName = 'PVNF_ICMS_ALIQ_INTER'
      Origin = 'PVNF_ICMS_ALIQ_INTER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_CONFINS_NAT_REC: TStringField
      DisplayLabel = 'Nat COFINS'
      FieldName = 'PVNF_CONFINS_NAT_REC'
      Origin = 'PVNF_CONFINS_NAT_REC'
      Size = 3
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_PIS_NAT_REC: TStringField
      DisplayLabel = 'Nat PIS'
      FieldName = 'PVNF_PIS_NAT_REC'
      Origin = 'PVNF_PIS_NAT_REC'
      Size = 3
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_IPI_BC: TBCDField
      DisplayLabel = 'BC IPI'
      FieldName = 'PVNF_IPI_BC'
      Origin = 'PVNF_IPI_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_CODIGO_FCI: TStringField
      DisplayLabel = 'C'#243'digo FCI'
      FieldName = 'PVNF_CODIGO_FCI'
      Origin = 'PVNF_CODIGO_FCI'
      Size = 50
    end
    object fdqryJUNTAR_PEDIDO_VENDA_ITEM_NFPVNF_CONTEUDO_IMPORTACAO: TBCDField
      DisplayLabel = 'CI (%)'
      FieldName = 'PVNF_CONTEUDO_IMPORTACAO'
      Origin = 'PVNF_CONTEUDO_IMPORTACAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object fdqryLISTA_PEDIDO_VENDA_ITEM_NF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_pedido_venda_item_nf.pvnf_empresa,'
      '    tb_pedido_venda_item_nf.pvnf_pedido_venda,'
      '    tb_pedido_venda_item_nf.pvnf_sequencia,'
      '    tb_pedido_venda_item_nf.pvnf_produto,'
      '    tb_pedido_venda_item_nf.pvnf_descricao,'
      '    tb_pedido_venda_item_nf.pvnf_quantidade,'
      '    tb_pedido_venda_item_nf.pvnf_valor_unitario,'
      '    tb_pedido_venda_item_nf.pvnf_valor_sub_total,'
      '    tb_pedido_venda_item_nf.pvnf_valor_desconto,'
      '    tb_pedido_venda_item_nf.pvnf_valor_despesas,'
      '    tb_pedido_venda_item_nf.pvnf_valor_total,'
      '    tb_pedido_venda_item_nf.pvnf_cfop,'
      '    tb_pedido_venda_item_nf.pvnf_ncm,'
      '    tb_pedido_venda_item_nf.pvnf_valor_impostos,'
      '    tb_pedido_venda_item_nf.pvnf_icms_origem,'
      '    tb_pedido_venda_item_nf.pvnf_icms_csosn,'
      '    tb_pedido_venda_item_nf.pvnf_icms_cst,'
      '    tb_pedido_venda_item_nf.pvnf_icms_bc,'
      '    tb_pedido_venda_item_nf.pvnf_icms_valor,'
      '    tb_pedido_venda_item_nf.pvnf_icms_aliq,'
      '    tb_pedido_venda_item_nf.pvnf_icms_cred_aliq,'
      '    tb_pedido_venda_item_nf.pvnf_icms_cred_valor,'
      '    tb_pedido_venda_item_nf.pvnf_icms_st_bc,'
      '    tb_pedido_venda_item_nf.pvnf_icms_st_valor,'
      '    tb_pedido_venda_item_nf.pvnf_icms_st_aliq,'
      '    tb_pedido_venda_item_nf.pvnf_ipi_cst,'
      '    tb_pedido_venda_item_nf.pvnf_ipi_valor,'
      '    tb_pedido_venda_item_nf.pvnf_ipi_aliq,'
      '    tb_pedido_venda_item_nf.pvnf_ipi_enq,'
      '    tb_pedido_venda_item_nf.pvnf_pis_cst,'
      '    tb_pedido_venda_item_nf.pvnf_pis_bc,'
      '    tb_pedido_venda_item_nf.pvnf_pis_aliq,'
      '    tb_pedido_venda_item_nf.pvnf_pis_valor,'
      '    tb_pedido_venda_item_nf.pvnf_confins_cst,'
      '    tb_pedido_venda_item_nf.pvnf_confins_bc,'
      '    tb_pedido_venda_item_nf.pvnf_confins_aliq,'
      '    tb_pedido_venda_item_nf.pvnf_confins_valor,'
      '    tb_pedido_venda_item_nf.pvnf_icms_red_bc,'
      '    tb_pedido_venda_item_nf.pvnf_icms_mva,'
      '    tb_pedido_venda_item_nf.pvnf_icms_st_red_bc,'
      '    tb_pedido_venda_item_nf.pvnf_cest,'
      '    tb_pedido_venda_item_nf.pvnf_icms_aliq_uf_dest,'
      '    tb_pedido_venda_item_nf.pvnf_icms_partilha,'
      '    tb_pedido_venda_item_nf.pvnf_icms_valor_difal,'
      '    tb_pedido_venda_item_nf.pvnf_icms_valor_uf_dest,'
      '    tb_pedido_venda_item_nf.pvnf_icms_valor_uf_origem,'
      '    tb_pedido_venda_item_nf.pvnf_fcp_aliq,'
      '    tb_pedido_venda_item_nf.pvnf_fcp_valor,'
      '    tb_pedido_venda_item_nf.pvnf_fcp_bc,'
      '    tb_pedido_venda_item_nf.pnnf_fcp_icms_bc,'
      '    tb_pedido_venda_item_nf.pvnf_fcp_icms_aliq,'
      '    tb_pedido_venda_item_nf.pvnf_fcp_icms_valor,'
      '    tb_pedido_venda_item_nf.pvnf_fcp_st_bc,'
      '    tb_pedido_venda_item_nf.pvnf_fcp_st_aliq,'
      '    tb_pedido_venda_item_nf.pvnf_fcp_st_valor,'
      '    tb_pedido_venda_item_nf.pvnf_fcp_st_ret_bc,'
      '    tb_pedido_venda_item_nf.pvnf_fcp_st_ret_aliq,'
      '    tb_pedido_venda_item_nf.pvnf_fcp_st_ret_valor,'
      '    tb_pedido_venda_item_nf.pvnf_perc_st,'
      '    tb_pedido_venda_item_nf.pvnf_icms_bc_uf_dest,'
      '    tb_pedido_venda_item_nf.pvnf_icms_aliq_inter,'
      '    tb_pedido_venda_item_nf.pvnf_confins_nat_rec,'
      '    tb_pedido_venda_item_nf.pvnf_pis_nat_rec,'
      '    tb_pedido_venda_item_nf.pvnf_ipi_bc,'
      '    tb_pedido_venda_item_nf.pvnf_codigo_fci,'
      '    tb_pedido_venda_item_nf.pvnf_conteudo_importacao,'
      '    tb_pedido_venda_item.pevi_utilizar_grade,'
      '    tb_pedido_venda_item.pevi_fator_conversao,'
      '    tb_pedido_venda_item.pevi_qtde_conversao,'
      '    tb_pedido_venda_item.pevi_tipo_produto,'
      '    tb_pedido_venda_item.pevi_metragem,'
      '    tb_pedido_venda_item.pevi_peso_bruto,'
      '    tb_pedido_venda_item.pevi_peso_liquido,'
      '    tb_pedido_venda_item.pevi_un_venda,'
      '    tb_pedido_venda_item.pevi_sub_total,'
      '    tb_pedido_venda_item.pevi_valor_desconto,'
      '    tb_pedido_venda_item.pevi_valor_acrescimo,'
      '    tb_pedido_venda_item.pevi_desc_rateado,'
      '    tb_pedido_venda_item.pevi_acresc_rateado'
      'from tb_pedido_venda_item_nf'
      
        '   left outer join tb_pedido_venda_item on (tb_pedido_venda_item' +
        '_nf.pvnf_empresa = tb_pedido_venda_item.pevi_empresa) and (tb_pe' +
        'dido_venda_item_nf.pvnf_pedido_venda = tb_pedido_venda_item.pevi' +
        '_pedido_venda) and (tb_pedido_venda_item_nf.pvnf_sequencia = tb_' +
        'pedido_venda_item.pevi_sequencia)'
      'where '
      '   ('
      '      (tb_pedido_venda_item_nf.pvnf_empresa = :pvnf_empresa)'
      '   and '
      
        '      (tb_pedido_venda_item_nf.pvnf_pedido_venda = :pvnf_pedido_' +
        'venda)'
      '   )'
      'order by tb_pedido_venda_item_nf.pvnf_sequencia')
    Left = 1038
    Top = 638
    ParamData = <
      item
        Name = 'PVNF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PVNF_PEDIDO_VENDA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_EMPRESA: TIntegerField
      FieldName = 'PVNF_EMPRESA'
      Origin = 'PVNF_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_PEDIDO_VENDA: TIntegerField
      FieldName = 'PVNF_PEDIDO_VENDA'
      Origin = 'PVNF_PEDIDO_VENDA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_SEQUENCIA: TIntegerField
      FieldName = 'PVNF_SEQUENCIA'
      Origin = 'PVNF_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'PVNF_PRODUTO'
      Origin = 'PVNF_PRODUTO'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o NF'
      FieldName = 'PVNF_DESCRICAO'
      Origin = 'PVNF_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantdade NF'
      FieldName = 'PVNF_QUANTIDADE'
      Origin = 'PVNF_QUANTIDADE'
      DisplayFormat = ',0.0000######'
      EditFormat = ',0.0000######'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_UNITARIO: TFMTBCDField
      DisplayLabel = 'Valor Unit'#225'rio NF'
      FieldName = 'PVNF_VALOR_UNITARIO'
      Origin = 'PVNF_VALOR_UNITARIO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 10
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total NF'
      FieldName = 'PVNF_VALOR_SUB_TOTAL'
      Origin = 'PVNF_VALOR_SUB_TOTAL'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Valor Desconto NF'
      FieldName = 'PVNF_VALOR_DESCONTO'
      Origin = 'PVNF_VALOR_DESCONTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_DESPESAS: TBCDField
      DisplayLabel = 'Outras Despesas NF'
      FieldName = 'PVNF_VALOR_DESPESAS'
      Origin = 'PVNF_VALOR_DESPESAS'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Total NF'
      FieldName = 'PVNF_VALOR_TOTAL'
      Origin = 'PVNF_VALOR_TOTAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_CFOP: TStringField
      DisplayLabel = 'CFOP'
      FieldName = 'PVNF_CFOP'
      Origin = 'PVNF_CFOP'
      Size = 4
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_NCM: TStringField
      DisplayLabel = 'NCM'
      FieldName = 'PVNF_NCM'
      Origin = 'PVNF_NCM'
      Size = 8
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_IMPOSTOS: TBCDField
      DisplayLabel = 'Valor Impostos'
      FieldName = 'PVNF_VALOR_IMPOSTOS'
      Origin = 'PVNF_VALOR_IMPOSTOS'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ORIGEM: TStringField
      DisplayLabel = 'ICMS Origem'
      FieldName = 'PVNF_ICMS_ORIGEM'
      Origin = 'PVNF_ICMS_ORIGEM'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CSOSN: TStringField
      DisplayLabel = 'CSOSN'
      FieldName = 'PVNF_ICMS_CSOSN'
      Origin = 'PVNF_ICMS_CSOSN'
      Size = 4
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CST: TStringField
      DisplayLabel = 'CST ICMS'
      FieldName = 'PVNF_ICMS_CST'
      Origin = 'PVNF_ICMS_CST'
      Size = 3
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_BC: TBCDField
      DisplayLabel = 'BC ICMS'
      FieldName = 'PVNF_ICMS_BC'
      Origin = 'PVNF_ICMS_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_VALOR: TBCDField
      DisplayLabel = 'Valor ICMS'
      FieldName = 'PVNF_ICMS_VALOR'
      Origin = 'PVNF_ICMS_VALOR'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ: TBCDField
      DisplayLabel = 'Aliq. ICMS'
      FieldName = 'PVNF_ICMS_ALIQ'
      Origin = 'PVNF_ICMS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CRED_ALIQ: TBCDField
      DisplayLabel = 'Aliq. Cred. ICMS'
      FieldName = 'PVNF_ICMS_CRED_ALIQ'
      Origin = 'PVNF_ICMS_CRED_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CRED_VALOR: TBCDField
      DisplayLabel = 'Valor Cred. ICMS'
      FieldName = 'PVNF_ICMS_CRED_VALOR'
      Origin = 'PVNF_ICMS_CRED_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_BC: TBCDField
      DisplayLabel = 'BC ICMS ST'
      FieldName = 'PVNF_ICMS_ST_BC'
      Origin = 'PVNF_ICMS_ST_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_VALOR: TBCDField
      DisplayLabel = 'Valor ST'
      FieldName = 'PVNF_ICMS_ST_VALOR'
      Origin = 'PVNF_ICMS_ST_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_ALIQ: TBCDField
      DisplayLabel = 'Aliq. ST'
      FieldName = 'PVNF_ICMS_ST_ALIQ'
      Origin = 'PVNF_ICMS_ST_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_IPI_CST: TStringField
      DisplayLabel = 'CST IPI'
      FieldName = 'PVNF_IPI_CST'
      Origin = 'PVNF_IPI_CST'
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_IPI_VALOR: TBCDField
      DisplayLabel = 'Valor IPI'
      FieldName = 'PVNF_IPI_VALOR'
      Origin = 'PVNF_IPI_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_IPI_ALIQ: TBCDField
      DisplayLabel = 'Aliq IPI'
      FieldName = 'PVNF_IPI_ALIQ'
      Origin = 'PVNF_IPI_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_IPI_ENQ: TStringField
      DisplayLabel = 'Enq. IPI'
      FieldName = 'PVNF_IPI_ENQ'
      Origin = 'PVNF_IPI_ENQ'
      Size = 3
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_PIS_CST: TStringField
      DisplayLabel = 'CST PIS'
      FieldName = 'PVNF_PIS_CST'
      Origin = 'PVNF_PIS_CST'
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_PIS_BC: TBCDField
      DisplayLabel = 'BC PIS'
      FieldName = 'PVNF_PIS_BC'
      Origin = 'PVNF_PIS_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_PIS_ALIQ: TBCDField
      DisplayLabel = 'Aliq. PIS'
      FieldName = 'PVNF_PIS_ALIQ'
      Origin = 'PVNF_PIS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_PIS_VALOR: TBCDField
      DisplayLabel = 'Valor PIS'
      FieldName = 'PVNF_PIS_VALOR'
      Origin = 'PVNF_PIS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_CONFINS_CST: TStringField
      DisplayLabel = 'CST COFINS'
      FieldName = 'PVNF_CONFINS_CST'
      Origin = 'PVNF_CONFINS_CST'
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_CONFINS_BC: TBCDField
      DisplayLabel = 'BC COFINS'
      FieldName = 'PVNF_CONFINS_BC'
      Origin = 'PVNF_CONFINS_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_CONFINS_ALIQ: TBCDField
      DisplayLabel = 'Aliq. COFINS'
      FieldName = 'PVNF_CONFINS_ALIQ'
      Origin = 'PVNF_CONFINS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_CONFINS_VALOR: TBCDField
      DisplayLabel = 'Valor COFINS'
      FieldName = 'PVNF_CONFINS_VALOR'
      Origin = 'PVNF_CONFINS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_RED_BC: TBCDField
      DisplayLabel = 'Red. BC ICMS'
      FieldName = 'PVNF_ICMS_RED_BC'
      Origin = 'PVNF_ICMS_RED_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_MVA: TBCDField
      DisplayLabel = 'Mva(%)'
      FieldName = 'PVNF_ICMS_MVA'
      Origin = 'PVNF_ICMS_MVA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_RED_BC: TBCDField
      DisplayLabel = 'Red. BC ST'
      FieldName = 'PVNF_ICMS_ST_RED_BC'
      Origin = 'PVNF_ICMS_ST_RED_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_CEST: TStringField
      DisplayLabel = 'CEST'
      FieldName = 'PVNF_CEST'
      Origin = 'PVNF_CEST'
      Size = 7
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ_UF_DEST: TBCDField
      DisplayLabel = 'Aliq. ICMS UF Destino'
      FieldName = 'PVNF_ICMS_ALIQ_UF_DEST'
      Origin = 'PVNF_ICMS_ALIQ_UF_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_PARTILHA: TBCDField
      DisplayLabel = 'Partilha ICMS'
      FieldName = 'PVNF_ICMS_PARTILHA'
      Origin = 'PVNF_ICMS_PARTILHA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_VALOR_DIFAL: TBCDField
      DisplayLabel = 'Valor Difal'
      FieldName = 'PVNF_ICMS_VALOR_DIFAL'
      Origin = 'PVNF_ICMS_VALOR_DIFAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_VALOR_UF_DEST: TBCDField
      DisplayLabel = 'Valor ICMS UF Dest'
      FieldName = 'PVNF_ICMS_VALOR_UF_DEST'
      Origin = 'PVNF_ICMS_VALOR_UF_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_VALOR_UF_ORIGEM: TBCDField
      DisplayLabel = 'Valor ICMS UF Origem'
      FieldName = 'PVNF_ICMS_VALOR_UF_ORIGEM'
      Origin = 'PVNF_ICMS_VALOR_UF_ORIGEM'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ALIQ: TBCDField
      DisplayLabel = 'Aliq. FCP'
      FieldName = 'PVNF_FCP_ALIQ'
      Origin = 'PVNF_FCP_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_FCP_VALOR: TBCDField
      DisplayLabel = 'Valor FCP'
      FieldName = 'PVNF_FCP_VALOR'
      Origin = 'PVNF_FCP_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_BC_UF_DEST: TBCDField
      DisplayLabel = 'BC ICMS UF Dest.'
      FieldName = 'PVNF_ICMS_BC_UF_DEST'
      Origin = 'PVNF_ICMS_BC_UF_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ_INTER: TBCDField
      DisplayLabel = 'Aliq. Inter. ICMS'
      FieldName = 'PVNF_ICMS_ALIQ_INTER'
      Origin = 'PVNF_ICMS_ALIQ_INTER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_CONFINS_NAT_REC: TStringField
      DisplayLabel = 'Nat COFINS'
      FieldName = 'PVNF_CONFINS_NAT_REC'
      Origin = 'PVNF_CONFINS_NAT_REC'
      Size = 3
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_PIS_NAT_REC: TStringField
      DisplayLabel = 'Nat PIS'
      FieldName = 'PVNF_PIS_NAT_REC'
      Origin = 'PVNF_PIS_NAT_REC'
      Size = 3
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_IPI_BC: TBCDField
      DisplayLabel = 'BC IPI'
      FieldName = 'PVNF_IPI_BC'
      Origin = 'PVNF_IPI_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_CODIGO_FCI: TStringField
      DisplayLabel = 'C'#243'digo FCI'
      FieldName = 'PVNF_CODIGO_FCI'
      Origin = 'PVNF_CODIGO_FCI'
      Size = 50
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_CONTEUDO_IMPORTACAO: TBCDField
      DisplayLabel = 'CI (%)'
      FieldName = 'PVNF_CONTEUDO_IMPORTACAO'
      Origin = 'PVNF_CONTEUDO_IMPORTACAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPEVI_FATOR_CONVERSAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_FATOR_CONVERSAO'
      Origin = 'PEVI_FATOR_CONVERSAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPEVI_QTDE_CONVERSAO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_QTDE_CONVERSAO'
      Origin = 'PEVI_QTDE_CONVERSAO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPEVI_TIPO_PRODUTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_TIPO_PRODUTO'
      Origin = 'PEVI_TIPO_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPEVI_METRAGEM: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_METRAGEM'
      Origin = 'PEVI_METRAGEM'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPEVI_PESO_BRUTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_PESO_BRUTO'
      Origin = 'PEVI_PESO_BRUTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPEVI_PESO_LIQUIDO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_PESO_LIQUIDO'
      Origin = 'PEVI_PESO_LIQUIDO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPEVI_UN_VENDA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_UN_VENDA'
      Origin = 'PEVI_UN_VENDA'
      ProviderFlags = []
      ReadOnly = True
      Size = 3
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPEVI_UTILIZAR_GRADE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_UTILIZAR_GRADE'
      Origin = 'PEVI_UTILIZAR_GRADE'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPEVI_VALOR_DESCONTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Desconto'
      FieldName = 'PEVI_VALOR_DESCONTO'
      Origin = 'PEVI_VALOR_DESCONTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPEVI_VALOR_ACRESCIMO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Acr'#233'scimo'
      FieldName = 'PEVI_VALOR_ACRESCIMO'
      Origin = 'PEVI_VALOR_ACRESCIMO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPEVI_DESC_RATEADO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Desconto Rateado'
      FieldName = 'PEVI_DESC_RATEADO'
      Origin = 'PEVI_DESC_RATEADO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPEVI_ACRESC_RATEADO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Acr'#233'scimo Rateado'
      FieldName = 'PEVI_ACRESC_RATEADO'
      Origin = 'PEVI_ACRESC_RATEADO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPEVI_SUB_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_SUB_TOTAL'
      Origin = 'PEVI_SUB_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_FCP_BC: TBCDField
      FieldName = 'PVNF_FCP_BC'
      Origin = 'PVNF_FCP_BC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPNNF_FCP_ICMS_BC: TBCDField
      FieldName = 'PNNF_FCP_ICMS_BC'
      Origin = 'PNNF_FCP_ICMS_BC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ICMS_ALIQ: TBCDField
      FieldName = 'PVNF_FCP_ICMS_ALIQ'
      Origin = 'PVNF_FCP_ICMS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ICMS_VALOR: TBCDField
      FieldName = 'PVNF_FCP_ICMS_VALOR'
      Origin = 'PVNF_FCP_ICMS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ST_BC: TBCDField
      FieldName = 'PVNF_FCP_ST_BC'
      Origin = 'PVNF_FCP_ST_BC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ST_ALIQ: TBCDField
      FieldName = 'PVNF_FCP_ST_ALIQ'
      Origin = 'PVNF_FCP_ST_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ST_VALOR: TBCDField
      FieldName = 'PVNF_FCP_ST_VALOR'
      Origin = 'PVNF_FCP_ST_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ST_RET_BC: TBCDField
      FieldName = 'PVNF_FCP_ST_RET_BC'
      Origin = 'PVNF_FCP_ST_RET_BC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ST_RET_ALIQ: TBCDField
      FieldName = 'PVNF_FCP_ST_RET_ALIQ'
      Origin = 'PVNF_FCP_ST_RET_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ST_RET_VALOR: TBCDField
      FieldName = 'PVNF_FCP_ST_RET_VALOR'
      Origin = 'PVNF_FCP_ST_RET_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_PERC_ST: TBCDField
      FieldName = 'PVNF_PERC_ST'
      Origin = 'PVNF_PERC_ST'
      Precision = 18
      Size = 2
    end
  end
  object fdmtbPRODUTO_GRADE: TFDMemTable
    IndexFieldNames = 'PRDG_DESCRICAO'
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 441
    Top = 496
    object fdmtbPRODUTO_GRADEPRDG_GRADE: TIntegerField
      DisplayLabel = 'Grade'
      FieldName = 'PRDG_GRADE'
    end
    object fdmtbPRODUTO_GRADEPRDG_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      DisplayWidth = 80
      FieldName = 'PRDG_DESCRICAO'
      Size = 80
    end
    object fdmtbPRODUTO_GRADEPRDG_REFERENCIA: TStringField
      DisplayLabel = 'Ref.'
      FieldName = 'PRDG_REFERENCIA'
    end
    object fdmtbPRODUTO_GRADEPRDG_QUANTIDADE: TCurrencyField
      DisplayLabel = 'Quantidade'
      FieldName = 'PRDG_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
    end
    object fdmtbPRODUTO_GRADEPRDG_PRECO_VENDA: TCurrencyField
      DisplayLabel = 'Pre'#231'o Venda'
      FieldName = 'PRDG_PRECO_VENDA'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
    end
    object fdmtbPRODUTO_GRADEPRDG_OBS: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'PRDG_OBS'
      Size = 2000
    end
  end
  object fdqryEtiquetasGrade: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select'
      '    tb_pedido_venda.pev_carga_ordem,'
      '    tb_pedido_venda.pev_id,'
      '    tb_pedido_venda.pev_cod_ped_cliente,'
      '    tb_pedido_venda_item.pevi_produto,'
      '    tb_pedido_venda_item_grade.pevg_grade,'
      '    tb_pedido_venda_item.pevi_descricao,'
      '    tb_grade.gra_descricao,'
      '    tb_produto_composicao.prdc_materia_prima,'
      '    tb_produto_volume.prd_descricao,'
      '    tb_produto_composicao.prdc_quantidade as qtde_composicao,'
      '    tb_pedido_venda_item_grade.pevg_quantidade,'
      '    tb_pedido_venda_item.pevi_utilizar_grade,'
      '    tb_pedido_venda_item.pevi_volume_item,'
      '    tb_pedido_venda_item.pevi_volume,'
      '    tb_pedido_venda_item.pevi_quantidade,'
      '    tb_pedido_venda_item.pevi_fator_volume,'
      '    tb_pedido_venda.pev_carga,'
      '    tb_pedido_venda.pev_cliente,'
      '    tb_cliente.cli_rsocial_nome'
      'from tb_pedido_venda_item'
      
        '   left outer join tb_pedido_venda on (tb_pedido_venda_item.pevi' +
        '_empresa = tb_pedido_venda.pev_empresa) and (tb_pedido_venda_ite' +
        'm.pevi_pedido_venda = tb_pedido_venda.pev_id)'
      
        '   left outer join tb_pedido_venda_item_grade on (tb_pedido_vend' +
        'a_item.pevi_empresa = tb_pedido_venda_item_grade.pevg_empresa) a' +
        'nd (tb_pedido_venda_item.pevi_pedido_venda = tb_pedido_venda_ite' +
        'm_grade.pevg_pedido_venda) and (tb_pedido_venda_item.pevi_sequen' +
        'cia = tb_pedido_venda_item_grade.pevg_pedido_venda_item)'
      
        '   left outer join tb_grade on (tb_pedido_venda_item_grade.pevg_' +
        'grade = tb_grade.gra_id)'
      
        '   left outer join tb_produto_composicao on (tb_pedido_venda_ite' +
        'm.pevi_empresa = tb_produto_composicao.prdc_empresa) and (tb_ped' +
        'ido_venda_item.pevi_produto = tb_produto_composicao.prdc_produto' +
        ') and (tb_produto_composicao.prdc_tipo_produto = '#39'V'#39')'
      
        '   left outer join tb_produto tb_produto_volume on (tb_produto_c' +
        'omposicao.prdc_empresa = tb_produto_volume.prd_empresa) and (tb_' +
        'produto_composicao.prdc_materia_prima = tb_produto_volume.prd_id' +
        ') and (tb_produto_composicao.prdc_empresa = tb_produto_volume.pr' +
        'd_empresa)'
      
        '   left outer join tb_produto on (tb_pedido_venda_item.pevi_empr' +
        'esa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_pro' +
        'duto = tb_produto.prd_id)'
      
        '   left outer join tb_cliente on (tb_pedido_venda.pev_cliente = ' +
        'tb_cliente.cli_id)'
      'where'
      '   ('
      '      (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)'
      '   and'
      '      (tb_pedido_venda.pev_carga = :pev_carga)'
      '   )'
      'order by tb_pedido_venda.pev_carga_ordem,'
      '         tb_pedido_venda.pev_id,'
      '         tb_pedido_venda_item.pevi_produto,'
      '         tb_pedido_venda_item_grade.pevg_grade,'
      '         tb_produto_composicao.prdc_materia_prima'
      ''
      ''
      '')
    Left = 843
    Top = 749
    ParamData = <
      item
        Name = 'PEVI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PEV_CARGA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryEtiquetasGradePEVI_PRODUTO: TIntegerField
      FieldName = 'PEVI_PRODUTO'
      Origin = 'PEVI_PRODUTO'
    end
    object fdqryEtiquetasGradePEVG_GRADE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PEVG_GRADE'
      Origin = 'PEVG_GRADE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryEtiquetasGradePEVI_DESCRICAO: TStringField
      FieldName = 'PEVI_DESCRICAO'
      Origin = 'PEVI_DESCRICAO'
      Size = 100
    end
    object fdqryEtiquetasGradeGRA_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'GRA_DESCRICAO'
      Origin = 'GRA_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryEtiquetasGradePRDC_MATERIA_PRIMA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRDC_MATERIA_PRIMA'
      Origin = 'PRDC_MATERIA_PRIMA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryEtiquetasGradePRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryEtiquetasGradeQTDE_COMPOSICAO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'QTDE_COMPOSICAO'
      Origin = 'PRDC_QUANTIDADE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryEtiquetasGradePEVG_QUANTIDADE: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVG_QUANTIDADE'
      Origin = 'PEVG_QUANTIDADE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 6
    end
    object fdqryEtiquetasGradePEVI_UTILIZAR_GRADE: TStringField
      FieldName = 'PEVI_UTILIZAR_GRADE'
      Origin = 'PEVI_UTILIZAR_GRADE'
      Size = 1
    end
    object fdqryEtiquetasGradePEVI_VOLUME_ITEM: TIntegerField
      FieldName = 'PEVI_VOLUME_ITEM'
      Origin = 'PEVI_VOLUME_ITEM'
    end
    object fdqryEtiquetasGradePEVI_VOLUME: TIntegerField
      FieldName = 'PEVI_VOLUME'
      Origin = 'PEVI_VOLUME'
    end
    object fdqryEtiquetasGradePEVI_FATOR_VOLUME: TStringField
      FieldName = 'PEVI_FATOR_VOLUME'
      Origin = 'PEVI_FATOR_VOLUME'
      Size = 1
    end
    object fdqryEtiquetasGradePEV_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_ID'
      Origin = 'PEV_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryEtiquetasGradePEV_CARGA_ORDEM: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_CARGA_ORDEM'
      Origin = 'PEV_CARGA_ORDEM'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryEtiquetasGradePEV_CARGA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_CARGA'
      Origin = 'PEV_CARGA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryEtiquetasGradePEV_CLIENTE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_CLIENTE'
      Origin = 'PEV_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryEtiquetasGradeCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryEtiquetasGradePEVI_QUANTIDADE: TFMTBCDField
      FieldName = 'PEVI_QUANTIDADE'
      Origin = 'PEVI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryEtiquetasGradePEV_COD_PED_CLIENTE: TStringField
      FieldName = 'PEV_COD_PED_CLIENTE'
      Origin = 'PEV_COD_PED_CLIENTE'
    end
  end
  object frxResumoItens: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 45362.454415567130000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      '   '
      'procedure Titulo_RelatorioOnBeforePrint(Sender: TfrxComponent);'
      'var'
      '  vDir: string;                                        '
      'begin'
      '{  vDir := <vLogoMarca>;'
      '  if (vDir <> '#39#39') then                          '
      '    LogoMarca.Picture.LoadFromFile(vDir)'
      '  else'
      '    LogoMarca.Clear;}'
      ''
      ' // ResumoSemGrade.Visible := False;          '
      ' // RelResumoItemPedido.Visible := False;      '
      '    '
      ' // if (<vQualRel> = '#39'S'#39') then'
      ' //   ResumoSemGrade.Visible := True      '
      ' // else'
      
        ' //   RelResumoItemPedido.Visible := True;                      ' +
        '                                     '
      'end;'
      ''
      'procedure PageHeader1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  //ResumoSemGrade.Visible := False;          '
      '  //RelResumoItemPedido.Visible := False;      '
      '    '
      '  //if (<vQualRel> = '#39'S'#39') then'
      '  //  ResumoSemGrade.Visible := True      '
      '  //else'
      
        '  //  RelResumoItemPedido.Visible := True;                      ' +
        '                                     '
      'end;'
      ''
      'procedure ItensOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := clBtnFace'
      '  else'
      '   mmoLinha.Color := clWhite;  '
      '  '
      '  if <ResumoItensImprimir."PEVI_OBSERVACAO"> = '#39#39' then'
      '  begin             '
      '    mmoObs.Visible := False;'
      
        '    Itens.Height := 17;                                         ' +
        '             '
      '  end'
      '  else'
      '  begin             '
      '    mmoObs.Visible := True;'
      '    Itens.Height := 30;    '
      '  end;  '
      'end;'
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha1.Color := clBtnFace'
      '  else'
      '   mmoLinha1.Color := clWhite;  '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 1219
    Top = 737
    Datasets = <
      item
        DataSet = frxdbResumo_Itens_Imprimir
        DataSetName = 'ResumoItensImprimir'
      end
      item
        DataSet = frxdbResumoSemGrade
        DataSetName = 'ResumoSemGrade'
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
        Name = 'vLogoMarca'
        Value = Null
      end
      item
        Name = 'vQualRel'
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
    object RelResumoItemPedido: TfrxReportPage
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
        Height = 21.897637800000000000
        Top = 393.071120000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 21.897637800000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 569.839209530000000000
          Top = 1.889763779999900000
          Width = 186.066790470000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
      end
      object Itens: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 32.125984250000000000
        Top = 204.094620000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'ItensOnBeforePrint'
        DataSet = frxdbResumo_Itens_Imprimir
        DataSetName = 'ResumoItensImprimir'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 32.125984250000000000
          Frame.Typ = []
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 677.425480000000000000
          Top = 0.755905509999991000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          DataField = 'QUANTIDADE'
          DataSet = frxdbResumo_Itens_Imprimir
          DataSetName = 'ResumoItensImprimir'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[ResumoItensImprimir."QUANTIDADE"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Top = 0.755905509999991000
          Width = 130.393700787402000000
          Height = 15.118120000000000000
          DataSet = frxdbResumo_Itens_Imprimir
          DataSetName = 'ResumoItensImprimir'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[ResumoItensImprimir."PEVI_PRODUTO"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 132.370130000000000000
          Top = 0.755905509999991000
          Width = 495.921460000000000000
          Height = 15.118120000000000000
          DataField = 'PEVI_DESCRICAO'
          DataSet = frxdbResumo_Itens_Imprimir
          DataSetName = 'ResumoItensImprimir'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[ResumoItensImprimir."PEVI_DESCRICAO"]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 630.071120000000000000
          Top = 0.755905509999991000
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          DataField = 'PEVI_UN_VENDA'
          DataSet = frxdbResumo_Itens_Imprimir
          DataSetName = 'ResumoItensImprimir'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[ResumoItensImprimir."PEVI_UN_VENDA"]')
          ParentFont = False
        end
        object mmoObs: TfrxMemoView
          AllowVectorExport = True
          Left = 132.370130000000000000
          Top = 15.905380000000000000
          Width = 621.183056190000000000
          Height = 15.118110240000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'OBS: [ResumoItensImprimir."PEVI_OBSERVACAO"]')
          ParentFont = False
          WordWrap = False
        end
      end
      object GrupoCabecalho: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 41.574830000000000000
        Top = 139.842610000000000000
        Width = 755.906000000000000000
        AllowSplit = True
        Condition = '<ResumoItensImprimir."PGRU_DESCRICAO">'
        object Memo30: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 41.574830000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 22.677180000000000000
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
        object Memo74: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 22.677180000000000000
          Width = 130.393700787402000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            ' C'#243'digo')
          ParentFont = False
        end
        object Memo75: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 132.370130000000000000
          Top = 22.677180000000000000
          Width = 495.921460000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Descri'#231#227'o do Item')
          ParentFont = False
        end
        object Memo73: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 677.425480000000000000
          Top = 22.677180000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Quantidade')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 630.071120000000000000
          Top = 22.677180000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Unid.')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 3.000000000000000000
          Top = 1.559059999999990000
          Width = 737.094930000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Grupo: [ResumoItensImprimir."PGRU_DESCRICAO"]')
          ParentFont = False
        end
      end
      object GrupoTotalizador: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.102350000000000000
        Top = 260.787570000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'GroupFooter1OnBeforePrint'
        AllowSplit = True
        Stretched = True
        object Memo24: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.102350000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          AllowVectorExport = True
          Left = 575.803340000000000000
          Top = 2.440319999999990000
          Width = 179.724490000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Quantidade: [SUM(<ResumoItensImprimir."QUANTIDADE">, Itens)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 24.677180000000000000
        Top = 343.937230000000000000
        Width = 755.906000000000000000
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 575.268090000000000000
          Top = 2.000000000000000000
          Width = 179.724490000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Quantidade: [SUM(<ResumoItensImprimir."QUANTIDADE">,itens)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object Titulo_Relatorio: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 59.168665450000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'Titulo_RelatorioOnBeforePrint'
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 5.000000000000000000
          Top = 0.911873810000000000
          Width = 638.871676670000000000
          Height = 26.133877800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Resumo Itens dos Pedidos Com Grade')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 5.000000000000000000
          Top = 28.911873810000000000
          Width = 639.291358110000000000
          Height = 21.133877800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
    object ResumoSemGrade: TfrxReportPage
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
        Height = 74.286785450000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'PageHeader1OnBeforePrint'
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 5.000000000000000000
          Top = 0.911873810000000000
          Width = 638.871676670000000000
          Height = 26.133877800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Resumo Itens dos Pedidos Sem Grade')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 5.000000000000000000
          Top = 28.911873810000000000
          Width = 639.291358110000000000
          Height = 21.133877800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 55.389135450000000000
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
        object Memo8: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 55.389135450000000000
          Width = 130.393700790000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            ' C'#243'digo')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 132.370130000000000000
          Top = 55.389135450000000000
          Width = 495.921460000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Descri'#231#227'o do Item')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 677.425480000000000000
          Top = 55.389135450000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Quantidade')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 630.071120000000000000
          Top = 55.389135450000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Unid.')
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
        Height = 18.897637800000000000
        Top = 154.960730000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbResumoSemGrade
        DataSetName = 'ResumoSemGrade'
        RowCount = 0
        object mmoLinha1: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897637800000000000
          Frame.Typ = []
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 677.425480000000000000
          Top = 0.755905509999991000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          DataField = 'QUANTIDADE'
          DataSet = frxdbResumoSemGrade
          DataSetName = 'ResumoSemGrade'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[ResumoSemGrade."QUANTIDADE"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Top = 0.755905510000000000
          Width = 130.393700790000000000
          Height = 15.118120000000000000
          DataField = 'PEVI_PRODUTO'
          DataSet = frxdbResumoSemGrade
          DataSetName = 'ResumoSemGrade'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[ResumoSemGrade."PEVI_PRODUTO"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 132.370130000000000000
          Top = 0.755905510000000000
          Width = 488.362400000000000000
          Height = 15.118120000000000000
          DataField = 'PEVI_DESCRICAO'
          DataSet = frxdbResumoSemGrade
          DataSetName = 'ResumoSemGrade'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[ResumoSemGrade."PEVI_DESCRICAO"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 630.071120000000000000
          Top = 0.755905509999991000
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          DataField = 'PEVI_UN_VENDA'
          DataSet = frxdbResumoSemGrade
          DataSetName = 'ResumoSemGrade'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[ResumoSemGrade."PEVI_UN_VENDA"]')
          ParentFont = False
        end
      end
      object PageFooter2: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 21.897637800000000000
        Top = 283.464750000000000000
        Width = 755.906000000000000000
        object Memo26: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 21.897637800000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo31: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 569.839209530000000000
          Top = 1.889763780000000000
          Width = 186.066790470000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
      end
      object ReportSummary2: TfrxReportSummary
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 24.677180000000000000
        Top = 234.330860000000000000
        Width = 755.906000000000000000
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 575.268090000000000000
          Top = 2.000000000000000000
          Width = 179.724490000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Quantidade: [SUM(<ResumoSemGrade."QUANTIDADE">,MasterData1)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
    end
  end
  object frxdbResumo_Itens_Imprimir: TfrxDBDataset
    UserName = 'ResumoItensImprimir'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PRD_GRUPO=PRD_GRUPO'
      'PGRU_DESCRICAO=PGRU_DESCRICAO'
      'PRD_LOCAL=PRD_LOCAL'
      'PEVI_PRODUTO=PEVI_PRODUTO'
      'PEVI_UN_VENDA=PEVI_UN_VENDA'
      'PEVI_DESCRICAO=PEVI_DESCRICAO'
      'QUANTIDADE=QUANTIDADE'
      'PEVI_OBSERVACAO=PEVI_OBSERVACAO')
    DataSet = fdqryRel_Resumo_Itens_Imprimir
    BCDToCurrency = False
    DataSetOptions = []
    Left = 1219
    Top = 541
  end
  object fdqryLISTA_PEDIDO_VENDA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select distinct'
      '    tb_pedido_venda.pev_empresa,'
      '    tb_pedido_venda.pev_id,'
      '    tb_pedido_venda.pev_classificacao,'
      '    tb_pedido_venda.pev_dt_emissao,'
      '    tb_pedido_venda.pev_cliente,'
      '    tb_pedido_venda.pev_vendedor,'
      '    tb_pedido_venda.pev_supervisor,'
      '    tb_pedido_venda.pev_dt_lancamento,'
      '    tb_pedido_venda.pev_dt_cotacao,'
      '    tb_pedido_venda.pev_observacao,'
      '    tb_pedido_venda.pev_usuario,'
      '    tb_pedido_venda.pev_sub_total,'
      '    tb_pedido_venda.pev_valor_total,'
      '    tb_pedido_venda.pev_total_geral,'
      '    tb_pedido_venda.pev_valor_ipi,'
      '    tb_pedido_venda.pev_valor_st,'
      '    tb_pedido_venda.pev_valor_desconto,'
      '    tb_pedido_venda.pev_valor_acrescimo,'
      '    tb_pedido_venda.pev_status,'
      '    tb_pedido_venda.pev_forma_pagamento,'
      '    tb_pedido_venda.pev_qtde_itens,'
      '    tb_pedido_venda.pev_valor_comissao,'
      '    tb_pedido_venda.pev_cod_ped_cliente,'
      '    tb_pedido_venda.pev_cod_ped_vendedor,'
      '    tb_pedido_venda.pev_dt_faturamento,'
      '    tb_pedido_venda.pev_dt_entrega,'
      '    tb_pedido_venda.pev_ajuste,'
      '    tb_pedido_venda.pev_comissao,'
      '    tb_pedido_venda.pev_tipo_frete,'
      '    tb_pedido_venda.pev_transportador,'
      '    tb_pedido_venda.pev_destacar_transp,'
      '    tb_pedido_venda.pev_limite_credito,'
      '    tb_pedido_venda.pev_limite_disponivel,'
      '    tb_pedido_venda.pev_limite_utilizado,'
      '    tb_pedido_venda.pev_dt_saida,'
      '    tb_pedido_venda.pev_peso_liquido,'
      '    tb_pedido_venda.pev_peso_bruto,'
      '    tb_pedido_venda.pev_metragem_cubica,'
      '    tb_pedido_venda.pev_volume,'
      '    tb_pedido_venda.pev_total_nota,'
      '    tb_pedido_venda.pev_nota_fiscal,'
      '    tb_pedido_venda.pev_recepcao_pedido,'
      '    tb_pedido_venda.pev_valor_receber_avista,'
      '    tb_pedido_venda.pev_valor_receber_aprazo,'
      '    tb_pedido_venda.pev_valor_recebido_dinheiro,'
      '    tb_pedido_venda.pev_valor_recebido_cartao,'
      '    tb_pedido_venda.pev_valor_recebido_cheque,'
      '    tb_pedido_venda.pev_valor_recebido_credito,'
      '    tb_pedido_venda.pev_valor_total_recebido,'
      '    tb_pedido_venda.pev_natureza_operacao,'
      '    tb_pedido_venda.pev_valor_imposto,'
      '    tb_pedido_venda.pev_tabela_preco,'
      '    tb_pedido_venda.pev_acresc_desc_nf,'
      '    tb_pedido_venda.pev_tipo_desconto,'
      '    tb_pedido_venda.pev_desconto,'
      '    tb_pedido_venda.pev_valor_desc_rat,'
      '    tb_pedido_venda.pev_conferente,'
      '    tb_pedido_venda.pev_embalador,'
      '    tb_pedido_venda.pev_pedido_tablet,'
      '    tb_pedido_venda.pev_carga,'
      '    tb_pedido_venda.pev_placa,'
      '    tb_pedido_venda.pev_placa_uf,'
      '    tb_pedido_venda.pev_rntrc,'
      '    tb_pedido_venda.pev_carga_ordem,'
      '    tb_pedido_venda.pev_caixa,'
      '    tb_pedido_venda.pev_ordem_servico,'
      '    tb_pedido_venda.pev_usuario_liberacao,'
      '    tb_pedido_venda.pev_dt_liberacao,'
      '    tb_pedido_venda.pev_senha_liberacao,'
      '    tb_pedido_venda.pev_dt_cancelamento,'
      '    tb_pedido_venda.pev_desp_acessoria,'
      '    tb_pedido_venda.pev_tipo_acrescimo,'
      '    tb_pedido_venda.pev_acrescimo,'
      '    tb_pedido_venda.pev_valor_custo_medio,'
      '    tb_pedido_venda.pev_saldo_flex,'
      '    tb_pedido_venda.pev_preco_venda_custo,'
      '    tb_pedido_venda.pev_calculo_dollar_net,'
      '    tb_pedido_venda.pev_pedidos_cliente,'
      '    tb_pedido_venda.pev_pedidos_vendedor,'
      '    tb_pedido_venda.pev_pedido_unificado,'
      '    tb_pedido_venda.pev_tipo_dollar_net,'
      '    tb_forma_pagto.fpg_descricao,'
      '    tb_vendedor.vdr_rsocial_nome,'
      '    supervisor.vdr_fantasia_apelido as sup_rsocial_nome,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_natureza_operacao.nop_descricao,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_regiao.reg_id, '
      '    tb_cidade.cid_nome,'
      '    tb_regiao.reg_descricao,'
      '    tb_classificacao.cla_descricao'
      'from tb_pedido_venda'
      
        '   left outer join tb_cliente on (tb_pedido_venda.pev_cliente = ' +
        'tb_cliente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regi' +
        'ao.reg_id)'
      
        '   left outer join tb_vendedor on (tb_pedido_venda.pev_vendedor ' +
        '= tb_vendedor.vdr_id)'
      
        '   left outer join tb_vendedor supervisor on (tb_pedido_venda.pe' +
        'v_supervisor = supervisor.vdr_id)'
      
        '   left outer join tb_forma_pagto on (tb_pedido_venda.pev_forma_' +
        'pagamento = tb_forma_pagto.fpg_id)'
      
        '   left outer join tb_natureza_operacao on (tb_pedido_venda.pev_' +
        'natureza_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_nota_fiscal on (tb_pedido_venda.pev_empres' +
        'a = tb_nota_fiscal.nf_empresa) and (tb_pedido_venda.pev_nota_fis' +
        'cal = tb_nota_fiscal.nf_id)'
      
        '   left outer join tb_classificacao on (tb_pedido_venda.pev_clas' +
        'sificacao = tb_classificacao.cla_id)'
      'where '
      '   ('
      '      (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '   and '
      '      (tb_pedido_venda.pev_status in ('#39'A'#39', '#39'O'#39'))'
      '   )'
      'order by tb_pedido_venda.pev_id desc')
    Left = 88
    Top = 71
    ParamData = <
      item
        Name = 'PEV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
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
      DisplayLabel = 'Valor Pedido'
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
      DisplayFormat = ',0.0000'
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
    object fdqryLISTA_PEDIDO_VENDAPEV_DT_COTACAO: TDateField
      DisplayLabel = 'Data Cota'#231#227'o'
      FieldName = 'PEV_DT_COTACAO'
      Origin = 'PEV_DT_COTACAO'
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
    object fdqryLISTA_PEDIDO_VENDAPEV_DT_CANCELAMENTO: TDateField
      DisplayLabel = 'Dt. Cancelamento'
      FieldName = 'PEV_DT_CANCELAMENTO'
      Origin = 'PEV_DT_CANCELAMENTO'
    end
    object fdqryLISTA_PEDIDO_VENDAREG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Regi'#227'o'
      FieldName = 'REG_DESCRICAO'
      Origin = 'REG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_VENDAREG_ID: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Regi'#227'o'
      FieldName = 'REG_ID'
      Origin = 'REG_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_TIPO_ACRESCIMO: TStringField
      DisplayLabel = 'Tipo de Acr'#233'scimo'
      FieldName = 'PEV_TIPO_ACRESCIMO'
      Origin = 'PEV_TIPO_ACRESCIMO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_ACRESCIMO: TBCDField
      DisplayLabel = 'Acr'#233'scimo'
      FieldName = 'PEV_ACRESCIMO'
      Origin = 'PEV_ACRESCIMO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_SALDO_FLEX: TBCDField
      DisplayLabel = 'Saldo Flex'
      FieldName = 'PEV_SALDO_FLEX'
      Origin = 'PEV_SALDO_FLEX'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_DESP_ACESSORIA: TBCDField
      DisplayLabel = 'Desp. Acess'#243'ria'
      FieldName = 'PEV_DESP_ACESSORIA'
      Origin = 'PEV_DESP_ACESSORIA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDACID_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cidade'
      DisplayWidth = 40
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_AJUSTE: TBCDField
      DisplayLabel = 'Ajuste'
      FieldName = 'PEV_AJUSTE'
      Origin = 'PEV_AJUSTE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_COMISSAO: TBCDField
      DisplayLabel = 'Comiss'#227'o'
      FieldName = 'PEV_COMISSAO'
      Origin = 'PEV_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_TIPO_FRETE: TIntegerField
      DisplayLabel = 'Tipo Frete'
      FieldName = 'PEV_TIPO_FRETE'
      Origin = 'PEV_TIPO_FRETE'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_TRANSPORTADOR: TIntegerField
      DisplayLabel = 'Transportador'
      FieldName = 'PEV_TRANSPORTADOR'
      Origin = 'PEV_TRANSPORTADOR'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_DESTACAR_TRANSP: TStringField
      DisplayLabel = 'Destacar Transp.'
      FieldName = 'PEV_DESTACAR_TRANSP'
      Origin = 'PEV_DESTACAR_TRANSP'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_LIMITE_CREDITO: TBCDField
      DisplayLabel = 'Limite Cr'#233'dito'
      FieldName = 'PEV_LIMITE_CREDITO'
      Origin = 'PEV_LIMITE_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_LIMITE_DISPONIVEL: TBCDField
      DisplayLabel = 'Limite Dispon'#237'vel'
      FieldName = 'PEV_LIMITE_DISPONIVEL'
      Origin = 'PEV_LIMITE_DISPONIVEL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_LIMITE_UTILIZADO: TBCDField
      DisplayLabel = 'Limite Utilizado'
      FieldName = 'PEV_LIMITE_UTILIZADO'
      Origin = 'PEV_LIMITE_UTILIZADO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_DT_SAIDA: TDateField
      DisplayLabel = 'Dt Sa'#237'da'
      FieldName = 'PEV_DT_SAIDA'
      Origin = 'PEV_DT_SAIDA'
      DisplayFormat = ',0.00'
      EditMask = ',0.00'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_PESO_LIQUIDO: TBCDField
      DisplayLabel = 'Peso L'#237'quido'
      FieldName = 'PEV_PESO_LIQUIDO'
      Origin = 'PEV_PESO_LIQUIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'PEV_PESO_BRUTO'
      Origin = 'PEV_PESO_BRUTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_METRAGEM_CUBICA: TBCDField
      DisplayLabel = 'Metragem C'#250'bica'
      FieldName = 'PEV_METRAGEM_CUBICA'
      Origin = 'PEV_METRAGEM_CUBICA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_VOLUME: TIntegerField
      DisplayLabel = 'Volume'
      FieldName = 'PEV_VOLUME'
      Origin = 'PEV_VOLUME'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_TOTAL_NOTA: TBCDField
      DisplayLabel = 'Total Nota'
      FieldName = 'PEV_TOTAL_NOTA'
      Origin = 'PEV_TOTAL_NOTA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_RECEPCAO_PEDIDO: TIntegerField
      DisplayLabel = 'Recep'#231#227'o Pedido'
      FieldName = 'PEV_RECEPCAO_PEDIDO'
      Origin = 'PEV_RECEPCAO_PEDIDO'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_VALOR_RECEBER_AVISTA: TBCDField
      DisplayLabel = 'Valor '#224' Vista'
      FieldName = 'PEV_VALOR_RECEBER_AVISTA'
      Origin = 'PEV_VALOR_RECEBER_AVISTA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_VALOR_RECEBER_APRAZO: TBCDField
      DisplayLabel = 'Receber '#224' Prazo'
      FieldName = 'PEV_VALOR_RECEBER_APRAZO'
      Origin = 'PEV_VALOR_RECEBER_APRAZO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_VALOR_RECEBIDO_DINHEIRO: TBCDField
      DisplayLabel = 'Recebido Dinheiro'
      FieldName = 'PEV_VALOR_RECEBIDO_DINHEIRO'
      Origin = 'PEV_VALOR_RECEBIDO_DINHEIRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CARTAO: TBCDField
      DisplayLabel = 'Recebido Cart'#227'o'
      FieldName = 'PEV_VALOR_RECEBIDO_CARTAO'
      Origin = 'PEV_VALOR_RECEBIDO_CARTAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CHEQUE: TBCDField
      DisplayLabel = 'Recebido Cheque'
      FieldName = 'PEV_VALOR_RECEBIDO_CHEQUE'
      Origin = 'PEV_VALOR_RECEBIDO_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CREDITO: TBCDField
      DisplayLabel = 'Recebido Cr'#233'dito'
      FieldName = 'PEV_VALOR_RECEBIDO_CREDITO'
      Origin = 'PEV_VALOR_RECEBIDO_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_VALOR_TOTAL_RECEBIDO: TBCDField
      DisplayLabel = 'Total Recebido'
      FieldName = 'PEV_VALOR_TOTAL_RECEBIDO'
      Origin = 'PEV_VALOR_TOTAL_RECEBIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_VALOR_IMPOSTO: TBCDField
      DisplayLabel = 'Valor Imposto'
      FieldName = 'PEV_VALOR_IMPOSTO'
      Origin = 'PEV_VALOR_IMPOSTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_TABELA_PRECO: TIntegerField
      DisplayLabel = 'Tabela Pre'#231'o'
      FieldName = 'PEV_TABELA_PRECO'
      Origin = 'PEV_TABELA_PRECO'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_ACRESC_DESC_NF: TStringField
      DisplayLabel = 'Acresc.Desc. NF'
      FieldName = 'PEV_ACRESC_DESC_NF'
      Origin = 'PEV_ACRESC_DESC_NF'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_TIPO_DESCONTO: TStringField
      DisplayLabel = 'Tipo Desconto'
      FieldName = 'PEV_TIPO_DESCONTO'
      Origin = 'PEV_TIPO_DESCONTO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'PEV_DESCONTO'
      Origin = 'PEV_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_VALOR_DESC_RAT: TBCDField
      DisplayLabel = 'Valor Desc. Rat'
      FieldName = 'PEV_VALOR_DESC_RAT'
      Origin = 'PEV_VALOR_DESC_RAT'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_PLACA: TStringField
      DisplayLabel = 'Placa'
      FieldName = 'PEV_PLACA'
      Origin = 'PEV_PLACA'
      Size = 8
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_PLACA_UF: TStringField
      DisplayLabel = 'Placa UF'
      FieldName = 'PEV_PLACA_UF'
      Origin = 'PEV_PLACA_UF'
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_RNTRC: TStringField
      DisplayLabel = 'RNTRC'
      FieldName = 'PEV_RNTRC'
      Origin = 'PEV_RNTRC'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_CARGA_ORDEM: TIntegerField
      DisplayLabel = 'Ordem Carga'
      FieldName = 'PEV_CARGA_ORDEM'
      Origin = 'PEV_CARGA_ORDEM'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_USUARIO_LIBERACAO: TIntegerField
      DisplayLabel = 'Usu'#225'rio Libera'#231#227'o'
      FieldName = 'PEV_USUARIO_LIBERACAO'
      Origin = 'PEV_USUARIO_LIBERACAO'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_DT_LIBERACAO: TSQLTimeStampField
      DisplayLabel = 'Dt. Libera'#231#227'o'
      FieldName = 'PEV_DT_LIBERACAO'
      Origin = 'PEV_DT_LIBERACAO'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_VALOR_CUSTO_MEDIO: TBCDField
      DisplayLabel = 'Custo M'#233'dio'
      FieldName = 'PEV_VALOR_CUSTO_MEDIO'
      Origin = 'PEV_VALOR_CUSTO_MEDIO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_PRECO_VENDA_CUSTO: TStringField
      FieldName = 'PEV_PRECO_VENDA_CUSTO'
      Origin = 'PEV_PRECO_VENDA_CUSTO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_CALCULO_DOLLAR_NET: TStringField
      DisplayLabel = 'Dollar Net'
      FieldName = 'PEV_CALCULO_DOLLAR_NET'
      Origin = 'PEV_CALCULO_DOLLAR_NET'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'PEV_OBSERVACAO'
      Origin = 'PEV_OBSERVACAO'
      Size = 2000
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_TOTAL_GERAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'PEV_TOTAL_GERAL'
      Origin = 'PEV_TOTAL_GERAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_VALOR_IPI: TBCDField
      DisplayLabel = 'Valor IPI'
      FieldName = 'PEV_VALOR_IPI'
      Origin = 'PEV_VALOR_IPI'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_VALOR_ST: TBCDField
      DisplayLabel = 'Valor ST'
      FieldName = 'PEV_VALOR_ST'
      Origin = 'PEV_VALOR_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_ORDEM_SERVICO: TIntegerField
      FieldName = 'PEV_ORDEM_SERVICO'
      Origin = 'PEV_ORDEM_SERVICO'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_SENHA_LIBERACAO: TIntegerField
      FieldName = 'PEV_SENHA_LIBERACAO'
      Origin = 'PEV_SENHA_LIBERACAO'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_CLASSIFICACAO: TIntegerField
      DisplayLabel = 'C'#243'd. Classifica'#231#227'o'
      FieldName = 'PEV_CLASSIFICACAO'
      Origin = 'PEV_CLASSIFICACAO'
    end
    object fdqryLISTA_PEDIDO_VENDACLA_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Classifica'#231#227'o'
      FieldName = 'CLA_DESCRICAO'
      Origin = 'CLA_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_PEDIDO_UNIFICADO: TIntegerField
      DisplayLabel = 'Pedido Unificado'
      FieldName = 'PEV_PEDIDO_UNIFICADO'
      Origin = 'PEV_PEDIDO_UNIFICADO'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_SUPERVISOR: TIntegerField
      DisplayLabel = 'Supervisor'
      FieldName = 'PEV_SUPERVISOR'
      Origin = 'PEV_SUPERVISOR'
    end
    object fdqryLISTA_PEDIDO_VENDASUP_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Supervisor'
      FieldName = 'SUP_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_PEDIDOS_CLIENTE: TStringField
      DisplayLabel = 'Pedidos Cliente'
      FieldName = 'PEV_PEDIDOS_CLIENTE'
      Origin = 'PEV_PEDIDOS_CLIENTE'
      Size = 200
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_PEDIDOS_VENDEDOR: TStringField
      DisplayLabel = 'Pedidos Vendedor'
      FieldName = 'PEV_PEDIDOS_VENDEDOR'
      Origin = 'PEV_PEDIDOS_VENDEDOR'
      Size = 200
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_TIPO_DOLLAR_NET: TStringField
      DisplayLabel = 'Tipo Dollar Net'
      FieldName = 'PEV_TIPO_DOLLAR_NET'
      Origin = 'PEV_TIPO_DOLLAR_NET'
      Size = 1
    end
  end
  object dsLISTA_PEDIDO_VENDA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PEDIDO_VENDA
    Left = 88
    Top = 117
  end
  object fdmtbPEDIDO_JUNTAR: TFDMemTable
    FieldDefs = <>
    IndexDefs = <>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Left = 264
    Top = 703
    object fdmtbPEDIDO_JUNTARPC_CARGA: TIntegerField
      FieldName = 'PC_CARGA'
    end
    object fdmtbPEDIDO_JUNTARPC_CARGA_ORDEM: TIntegerField
      FieldName = 'PC_CARGA_ORDEM'
    end
    object fdmtbPEDIDO_JUNTARPC_CLIENTE: TIntegerField
      FieldName = 'PC_CLIENTE'
    end
    object fdmtbPEDIDO_JUNTARPC_VENDEDOR: TIntegerField
      FieldName = 'PC_VENDEDOR'
    end
    object fdmtbPEDIDO_JUNTARPC_FORMA_PGTO: TIntegerField
      FieldName = 'PC_FORMA_PGTO'
    end
    object fdmtbPEDIDO_JUNTARPC_PRAZO_PARCELAS: TStringField
      FieldName = 'PC_PRAZO_PARCELAS'
      Size = 200
    end
    object fdmtbPEDIDO_JUNTARPC_CLASSIFICACAO: TIntegerField
      FieldName = 'PC_CLASSIFICACAO'
    end
    object fdmtbPEDIDO_JUNTARPC_SUPERVISOR: TIntegerField
      FieldName = 'PC_SUPERVISOR'
    end
    object fdmtbPEDIDO_JUNTARPC_PLANO_CONTAS: TIntegerField
      FieldName = 'PC_PLANO_CONTAS'
    end
    object fdmtbPEDIDO_JUNTARPC_AJUSTE: TCurrencyField
      FieldName = 'PC_AJUSTE'
    end
    object fdmtbPEDIDO_JUNTARPC_COMISSAO: TCurrencyField
      FieldName = 'PC_COMISSAO'
    end
    object fdmtbPEDIDO_JUNTARPC_TIPO_FRETE: TIntegerField
      FieldName = 'PC_TIPO_FRETE'
    end
    object fdmtbPEDIDO_JUNTARPC_TRANSPORTADOR: TIntegerField
      FieldName = 'PC_TRANSPORTADOR'
    end
    object fdmtbPEDIDO_JUNTARPC_NAT_OP: TIntegerField
      FieldName = 'PC_NAT_OP'
    end
    object fdmtbPEDIDO_JUNTARPC_TABELA_PRECO: TIntegerField
      FieldName = 'PC_TABELA_PRECO'
    end
    object fdmtbPEDIDO_JUNTARPC_ACRSC_DESC_NF: TStringField
      FieldName = 'PC_ACRSC_DESC_NF'
    end
    object fdmtbPEDIDO_JUNTARPC_TIPO_DESC: TStringField
      FieldName = 'PC_TIPO_DESC'
    end
    object fdmtbPEDIDO_JUNTARPC_DESCONTO: TCurrencyField
      FieldName = 'PC_DESCONTO'
    end
    object fdmtbPEDIDO_JUNTARPC_DESTACAR_TRANSP: TStringField
      FieldName = 'PC_DESTACAR_TRANSP'
    end
    object fdmtbPEDIDO_JUNTARPC_DESP_ACESSORIA: TCurrencyField
      FieldName = 'PC_DESP_ACESSORIA'
    end
    object fdmtbPEDIDO_JUNTARPC_TIPO_ACRESC: TStringField
      FieldName = 'PC_TIPO_ACRESC'
    end
    object fdmtbPEDIDO_JUNTARPC_ACRESCIMO: TCurrencyField
      FieldName = 'PC_ACRESCIMO'
    end
    object fdmtbPEDIDO_JUNTARPC_NR_PARCELAS: TIntegerField
      FieldName = 'PC_NR_PARCELAS'
    end
    object fdmtbPEDIDO_JUNTARPC_TRIBUTA_ICMS: TStringField
      FieldName = 'PC_TRIBUTA_ICMS'
    end
    object fdmtbPEDIDO_JUNTARPC_TRIBUTA_IPI: TStringField
      FieldName = 'PC_TRIBUTA_IPI'
    end
    object fdmtbPEDIDO_JUNTARPC_END_ENTREGA: TIntegerField
      FieldName = 'PC_END_ENTREGA'
    end
    object fdmtbPEDIDO_JUNTARPC_COMISSAO_SUP: TCurrencyField
      FieldName = 'PC_COMISSAO_SUP'
    end
    object fdmtbPEDIDO_JUNTARPC_OBS_NOTA: TStringField
      FieldName = 'PC_OBS_NOTA'
      Size = 2000
    end
    object fdmtbPEDIDO_JUNTARPC_OBSERVACAO: TStringField
      FieldName = 'PC_OBSERVACAO'
      Size = 2000
    end
  end
  object dsPEDIDO_JUNTAR: TDataSource
    DataSet = fdmtbPEDIDO_JUNTAR
    Left = 264
    Top = 749
  end
  object fdqryTB_PEDIDO_VENDA_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_pedido_venda_item.pevi_empresa,'
      '    tb_pedido_venda_item.pevi_pedido_venda,'
      '    tb_pedido_venda_item.pevi_sequencia,'
      '    tb_pedido_venda_item.pevi_produto,'
      '    tb_pedido_venda_item.pevi_quantidade,'
      '    tb_pedido_venda_item.pevi_quantidade_etiqueta,'
      '    tb_pedido_venda_item.pevi_un_venda,'
      '    tb_pedido_venda_item.pevi_valor_unitario,'
      '    tb_pedido_venda_item.pevi_tipo_desconto,'
      '    tb_pedido_venda_item.pevi_valor_desconto,'
      '    tb_pedido_venda_item.pevi_desc_rateado,'
      '    tb_pedido_venda_item.pevi_tipo_acrescimo,'
      '    tb_pedido_venda_item.pevi_valor_acrescimo,'
      '    tb_pedido_venda_item.pevi_acresc_rateado,'
      '    tb_pedido_venda_item.pevi_valor_frete,'
      '    tb_pedido_venda_item.pevi_ajuste,'
      '    tb_pedido_venda_item.pevi_total_geral,'
      '    tb_pedido_venda_item.pevi_valor_total,'
      '    tb_pedido_venda_item.pevi_valor_dollar_un,'
      '    tb_pedido_venda_item.pevi_valor_dollar,'
      '    tb_pedido_venda_item.pevi_valor_total_nf,'
      '    tb_pedido_venda_item.pevi_dollar_atual,'
      '    tb_pedido_venda_item.pevi_tx_imp,'
      '    tb_pedido_venda_item.pevi_qtde_estoque,'
      '    tb_pedido_venda_item.pevi_grade,'
      '    tb_pedido_venda_item.pevi_sub_total,'
      '    tb_pedido_venda_item.pevi_valor_comissao,'
      '    tb_pedido_venda_item.pevi_unitario_flex,'
      '    tb_pedido_venda_item.pevi_total_flex,'
      '    tb_pedido_venda_item.pevi_saldo_flex,'
      '    tb_pedido_venda_item.pevi_descricao,'
      '    tb_pedido_venda_item.pevi_desconto,'
      '    tb_pedido_venda_item.pevi_acrescimo,'
      '    tb_pedido_venda_item.pevi_comissao,'
      '    tb_pedido_venda_item.pevi_frete,'
      '    tb_pedido_venda_item.pevi_fator_conversao,'
      '    tb_pedido_venda_item.pevi_qtde_conversao,'
      '    tb_pedido_venda_item.pevi_tipo_produto,'
      '    tb_pedido_venda_item.pevi_fator_volume,'
      '    tb_pedido_venda_item.pevi_volume,'
      '    tb_pedido_venda_item.pevi_volume_item,'
      '    tb_pedido_venda_item.pevi_metragem,'
      '    tb_pedido_venda_item.pevi_peso_bruto,'
      '    tb_pedido_venda_item.pevi_peso_liquido,'
      '    tb_pedido_venda_item.pevi_tabela_preco,'
      '    tb_pedido_venda_item.pevi_tipo_tabela_preco,'
      '    tb_pedido_venda_item.pevi_tabela_preco_desc_acre,'
      '    tb_pedido_venda_item.pevi_aplica_desconto,'
      '    tb_pedido_venda_item.pevi_desp_acessoria,'
      '    tb_pedido_venda_item.pevi_observacao,'
      '    tb_pedido_venda_item.pevi_utilizar_grade,'
      '    tb_pedido_venda_item.pevi_comissao_supervisor,'
      '    tb_pedido_venda_item.pevi_valor_comissao_supervisor,'
      '    tb_pedido_venda_item.pevi_pedido_origem,'
      '    tb_pedido_venda_item.pevi_pedido_cliente,'
      '    tb_pedido_venda_item.pevi_pedido_vendedor'
      'from tb_pedido_venda_item'
      'where '
      '   ('
      '      (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)'
      '   and '
      
        '      (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_ven' +
        'da)'
      '   and '
      '      (tb_pedido_venda_item.pevi_sequencia = :pevi_sequencia)'
      '   )')
    Left = 264
    Top = 173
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
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO: TIntegerField
      FieldName = 'PEVI_PRODUTO'
      Origin = 'PEVI_PRODUTO'
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE: TFMTBCDField
      FieldName = 'PEVI_QUANTIDADE'
      Origin = 'PEVI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_UN_VENDA: TStringField
      Alignment = taCenter
      FieldName = 'PEVI_UN_VENDA'
      Origin = 'PEVI_UN_VENDA'
      Size = 3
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
      DisplayLabel = 'Valor Pedido'
      FieldName = 'PEVI_VALOR_TOTAL'
      Origin = 'PEVI_VALOR_TOTAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_ESTOQUE: TFMTBCDField
      FieldName = 'PEVI_QTDE_ESTOQUE'
      Origin = 'PEVI_QTDE_ESTOQUE'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_FATOR_VOLUME: TStringField
      DisplayLabel = 'Fator Volume'
      FieldName = 'PEVI_FATOR_VOLUME'
      Origin = 'PEVI_FATOR_VOLUME'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_VOLUME: TIntegerField
      DisplayLabel = 'Volume UN'
      FieldName = 'PEVI_VOLUME'
      Origin = 'PEVI_VOLUME'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_VOLUME_ITEM: TIntegerField
      DisplayLabel = 'Volume'
      FieldName = 'PEVI_VOLUME_ITEM'
      Origin = 'PEVI_VOLUME_ITEM'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_GRADE: TIntegerField
      FieldName = 'PEVI_GRADE'
      Origin = 'PEVI_GRADE'
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'PEVI_SUB_TOTAL'
      Origin = 'PEVI_SUB_TOTAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_COMISSAO: TBCDField
      FieldName = 'PEVI_VALOR_COMISSAO'
      Origin = 'PEVI_VALOR_COMISSAO'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_FRETE: TBCDField
      FieldName = 'PEVI_VALOR_FRETE'
      Origin = 'PEVI_VALOR_FRETE'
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
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_FRETE: TBCDField
      FieldName = 'PEVI_FRETE'
      Origin = 'PEVI_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO: TBCDField
      FieldName = 'PEVI_VALOR_ACRESCIMO'
      Origin = 'PEVI_VALOR_ACRESCIMO'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_COMISSAO: TBCDField
      FieldName = 'PEVI_COMISSAO'
      Origin = 'PEVI_COMISSAO'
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
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO: TStringField
      DisplayLabel = 'Tipo Desconto'
      FieldName = 'PEVI_TIPO_DESCONTO'
      Origin = 'PEVI_TIPO_DESCONTO'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_ACRESCIMO: TStringField
      DisplayLabel = 'Tipo Acr'#233'scimo'
      FieldName = 'PEVI_TIPO_ACRESCIMO'
      Origin = 'PEVI_TIPO_ACRESCIMO'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESC_RATEADO: TBCDField
      DisplayLabel = 'Desc. Rateado'
      FieldName = 'PEVI_DESC_RATEADO'
      Origin = 'PEVI_DESC_RATEADO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESC_RATEADO: TBCDField
      DisplayLabel = 'Acres. Rateado'
      FieldName = 'PEVI_ACRESC_RATEADO'
      Origin = 'PEVI_ACRESC_RATEADO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_METRAGEM: TBCDField
      DisplayLabel = 'Mt. C'#250'bica'
      FieldName = 'PEVI_METRAGEM'
      Origin = 'PEVI_METRAGEM'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'PEVI_PESO_BRUTO'
      Origin = 'PEVI_PESO_BRUTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_PESO_LIQUIDO: TBCDField
      DisplayLabel = 'Peso L'#237'quido'
      FieldName = 'PEVI_PESO_LIQUIDO'
      Origin = 'PEVI_PESO_LIQUIDO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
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
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_APLICA_DESCONTO: TStringField
      FieldName = 'PEVI_APLICA_DESCONTO'
      Origin = 'PEVI_APLICA_DESCONTO'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESP_ACESSORIA: TBCDField
      DisplayLabel = 'Despesa Acess'#243'ria'
      FieldName = 'PEVI_DESP_ACESSORIA'
      Origin = 'PEVI_DESP_ACESSORIA'
      DisplayFormat = ',0.00'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'PEVI_OBSERVACAO'
      Origin = 'PEVI_OBSERVACAO'
      Size = 2000
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_TOTAL_FLEX: TBCDField
      DisplayLabel = 'Total Flex'
      FieldName = 'PEVI_TOTAL_FLEX'
      Origin = 'PEVI_TOTAL_FLEX'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_SALDO_FLEX: TBCDField
      DisplayLabel = 'Saldo Flex'
      FieldName = 'PEVI_SALDO_FLEX'
      Origin = 'PEVI_SALDO_FLEX'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DOLLAR_UN: TBCDField
      DisplayLabel = 'Unit'#225'rio Dollar'
      FieldName = 'PEVI_VALOR_DOLLAR_UN'
      Origin = 'PEVI_VALOR_DOLLAR_UN'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DOLLAR: TBCDField
      DisplayLabel = 'Valor Dollar'
      FieldName = 'PEVI_VALOR_DOLLAR'
      Origin = 'PEVI_VALOR_DOLLAR'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_DOLLAR_ATUAL: TBCDField
      DisplayLabel = 'Dollar Atual'
      FieldName = 'PEVI_DOLLAR_ATUAL'
      Origin = 'PEVI_DOLLAR_ATUAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_UNITARIO_FLEX: TBCDField
      DisplayLabel = 'Unit'#225'rio Flex'
      FieldName = 'PEVI_UNITARIO_FLEX'
      Origin = 'PEVI_UNITARIO_FLEX'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_TX_IMP: TBCDField
      DisplayLabel = 'Tx. Imp.'
      FieldName = 'PEVI_TX_IMP'
      Origin = 'PEVI_TX_IMP'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE_ETIQUETA: TIntegerField
      FieldName = 'PEVI_QUANTIDADE_ETIQUETA'
      Origin = 'PEVI_QUANTIDADE_ETIQUETA'
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL_NF: TBCDField
      DisplayLabel = 'Valor NF'
      FieldName = 'PEVI_VALOR_TOTAL_NF'
      Origin = 'PEVI_VALOR_TOTAL_NF'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_TOTAL_GERAL: TBCDField
      DisplayLabel = 'Valor Total '
      FieldName = 'PEVI_TOTAL_GERAL'
      Origin = 'PEVI_TOTAL_GERAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_AJUSTE: TBCDField
      DisplayLabel = 'Ajuste'
      FieldName = 'PEVI_AJUSTE'
      Origin = 'PEVI_AJUSTE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_UTILIZAR_GRADE: TStringField
      DisplayLabel = 'Utilizar Grade'
      FieldName = 'PEVI_UTILIZAR_GRADE'
      Origin = 'PEVI_UTILIZAR_GRADE'
      Size = 1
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
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_PEDIDO_CLIENTE: TStringField
      DisplayLabel = 'Pedido do Cliente'
      FieldName = 'PEVI_PEDIDO_CLIENTE'
      Origin = 'PEVI_PEDIDO_CLIENTE'
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDEDOR: TStringField
      DisplayLabel = 'Pedido do Vendedor'
      FieldName = 'PEVI_PEDIDO_VENDEDOR'
      Origin = 'PEVI_PEDIDO_VENDEDOR'
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_PEDIDO_ORIGEM: TIntegerField
      DisplayLabel = 'Pedido Origem'
      FieldName = 'PEVI_PEDIDO_ORIGEM'
      Origin = 'PEVI_PEDIDO_ORIGEM'
    end
  end
  object fdqryTB_PEDIDO_VENDA_ITEM_NF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_pedido_venda_item_nf.pvnf_empresa,'
      '    tb_pedido_venda_item_nf.pvnf_pedido_venda,'
      '    tb_pedido_venda_item_nf.pvnf_sequencia,'
      '    tb_pedido_venda_item_nf.pvnf_produto,'
      '    tb_pedido_venda_item_nf.pvnf_descricao,'
      '    tb_pedido_venda_item_nf.pvnf_quantidade,'
      '    tb_pedido_venda_item_nf.pvnf_valor_unitario,'
      '    tb_pedido_venda_item_nf.pvnf_valor_sub_total,'
      '    tb_pedido_venda_item_nf.pvnf_valor_desconto,'
      '    tb_pedido_venda_item_nf.pvnf_valor_despesas,'
      '    tb_pedido_venda_item_nf.pvnf_valor_total,'
      '    tb_pedido_venda_item_nf.pvnf_cfop,'
      '    tb_pedido_venda_item_nf.pvnf_ncm,'
      '    tb_pedido_venda_item_nf.pvnf_valor_impostos,'
      '    tb_pedido_venda_item_nf.pvnf_icms_origem,'
      '    tb_pedido_venda_item_nf.pvnf_icms_csosn,'
      '    tb_pedido_venda_item_nf.pvnf_icms_cst,'
      '    tb_pedido_venda_item_nf.pvnf_icms_bc,'
      '    tb_pedido_venda_item_nf.pvnf_icms_valor,'
      '    tb_pedido_venda_item_nf.pvnf_icms_aliq,'
      '    tb_pedido_venda_item_nf.pvnf_icms_cred_aliq,'
      '    tb_pedido_venda_item_nf.pvnf_icms_cred_valor,'
      '    tb_pedido_venda_item_nf.pvnf_icms_st_bc,'
      '    tb_pedido_venda_item_nf.pvnf_icms_st_valor,'
      '    tb_pedido_venda_item_nf.pvnf_icms_st_aliq,'
      '    tb_pedido_venda_item_nf.pvnf_ipi_cst,'
      '    tb_pedido_venda_item_nf.pvnf_ipi_valor,'
      '    tb_pedido_venda_item_nf.pvnf_ipi_aliq,'
      '    tb_pedido_venda_item_nf.pvnf_ipi_enq,'
      '    tb_pedido_venda_item_nf.pvnf_pis_cst,'
      '    tb_pedido_venda_item_nf.pvnf_pis_bc,'
      '    tb_pedido_venda_item_nf.pvnf_pis_aliq,'
      '    tb_pedido_venda_item_nf.pvnf_pis_valor,'
      '    tb_pedido_venda_item_nf.pvnf_confins_cst,'
      '    tb_pedido_venda_item_nf.pvnf_confins_bc,'
      '    tb_pedido_venda_item_nf.pvnf_confins_aliq,'
      '    tb_pedido_venda_item_nf.pvnf_confins_valor,'
      '    tb_pedido_venda_item_nf.pvnf_icms_red_bc,'
      '    tb_pedido_venda_item_nf.pvnf_icms_mva,'
      '    tb_pedido_venda_item_nf.pvnf_icms_st_red_bc,'
      '    tb_pedido_venda_item_nf.pvnf_cest,'
      '    tb_pedido_venda_item_nf.pvnf_icms_aliq_uf_dest,'
      '    tb_pedido_venda_item_nf.pvnf_icms_partilha,'
      '    tb_pedido_venda_item_nf.pvnf_icms_valor_difal,'
      '    tb_pedido_venda_item_nf.pvnf_icms_valor_uf_dest,'
      '    tb_pedido_venda_item_nf.pvnf_icms_valor_uf_origem,'
      '    tb_pedido_venda_item_nf.pvnf_fcp_aliq,'
      '    tb_pedido_venda_item_nf.pvnf_fcp_valor,'
      '    tb_pedido_venda_item_nf.pvnf_icms_bc_uf_dest,'
      '    tb_pedido_venda_item_nf.pvnf_icms_aliq_inter,'
      '    tb_pedido_venda_item_nf.pvnf_confins_nat_rec,'
      '    tb_pedido_venda_item_nf.pvnf_pis_nat_rec,'
      '    tb_pedido_venda_item_nf.pvnf_ipi_bc,'
      '    tb_pedido_venda_item_nf.pvnf_codigo_fci,'
      '    tb_pedido_venda_item_nf.pvnf_conteudo_importacao,'
      '    tb_pedido_venda_item_nf.pvnf_fcp_bc,'
      '    tb_pedido_venda_item_nf.pnnf_fcp_icms_bc,'
      '    tb_pedido_venda_item_nf.pvnf_fcp_icms_aliq,'
      '    tb_pedido_venda_item_nf.pvnf_fcp_icms_valor,'
      '    tb_pedido_venda_item_nf.pvnf_fcp_st_bc,'
      '    tb_pedido_venda_item_nf.pvnf_fcp_st_aliq,'
      '    tb_pedido_venda_item_nf.pvnf_fcp_st_valor,'
      '    tb_pedido_venda_item_nf.pvnf_fcp_st_ret_bc,'
      '    tb_pedido_venda_item_nf.pvnf_fcp_st_ret_aliq,'
      '    tb_pedido_venda_item_nf.pvnf_fcp_st_ret_valor,'
      '    tb_pedido_venda_item_nf.pvnf_perc_st'
      'from tb_pedido_venda_item_nf'
      'where '
      '   ('
      '      (tb_pedido_venda_item_nf.pvnf_empresa = :pvnf_empresa)'
      '   and '
      
        '      (tb_pedido_venda_item_nf.pvnf_pedido_venda = :pvnf_pedido_' +
        'venda)'
      '   and '
      '      (tb_pedido_venda_item_nf.pvnf_sequencia = :pvnf_sequencia)'
      '   )')
    Left = 441
    Top = 590
    ParamData = <
      item
        Name = 'PVNF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PVNF_PEDIDO_VENDA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PVNF_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_EMPRESA: TIntegerField
      FieldName = 'PVNF_EMPRESA'
      Origin = 'PVNF_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_PEDIDO_VENDA: TIntegerField
      FieldName = 'PVNF_PEDIDO_VENDA'
      Origin = 'PVNF_PEDIDO_VENDA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_SEQUENCIA: TIntegerField
      FieldName = 'PVNF_SEQUENCIA'
      Origin = 'PVNF_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'PVNF_PRODUTO'
      Origin = 'PVNF_PRODUTO'
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o NF'
      FieldName = 'PVNF_DESCRICAO'
      Origin = 'PVNF_DESCRICAO'
      Size = 100
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantdade NF'
      FieldName = 'PVNF_QUANTIDADE'
      Origin = 'PVNF_QUANTIDADE'
      DisplayFormat = ',0.0000######'
      EditFormat = ',0.0000######'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_UNITARIO: TFMTBCDField
      DisplayLabel = 'Valor Unit'#225'rio NF'
      FieldName = 'PVNF_VALOR_UNITARIO'
      Origin = 'PVNF_VALOR_UNITARIO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 10
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total NF'
      FieldName = 'PVNF_VALOR_SUB_TOTAL'
      Origin = 'PVNF_VALOR_SUB_TOTAL'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Valor Desconto NF'
      FieldName = 'PVNF_VALOR_DESCONTO'
      Origin = 'PVNF_VALOR_DESCONTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_DESPESAS: TBCDField
      DisplayLabel = 'Outras Despesas NF'
      FieldName = 'PVNF_VALOR_DESPESAS'
      Origin = 'PVNF_VALOR_DESPESAS'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Total NF'
      FieldName = 'PVNF_VALOR_TOTAL'
      Origin = 'PVNF_VALOR_TOTAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_CFOP: TStringField
      DisplayLabel = 'CFOP'
      FieldName = 'PVNF_CFOP'
      Origin = 'PVNF_CFOP'
      Size = 4
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_NCM: TStringField
      DisplayLabel = 'NCM'
      FieldName = 'PVNF_NCM'
      Origin = 'PVNF_NCM'
      Size = 8
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_IMPOSTOS: TBCDField
      DisplayLabel = 'Valor Impostos'
      FieldName = 'PVNF_VALOR_IMPOSTOS'
      Origin = 'PVNF_VALOR_IMPOSTOS'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ORIGEM: TStringField
      DisplayLabel = 'ICMS Origem'
      FieldName = 'PVNF_ICMS_ORIGEM'
      Origin = 'PVNF_ICMS_ORIGEM'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CSOSN: TStringField
      DisplayLabel = 'CSOSN'
      FieldName = 'PVNF_ICMS_CSOSN'
      Origin = 'PVNF_ICMS_CSOSN'
      Size = 4
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CST: TStringField
      DisplayLabel = 'CST ICMS'
      FieldName = 'PVNF_ICMS_CST'
      Origin = 'PVNF_ICMS_CST'
      Size = 3
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_BC: TBCDField
      DisplayLabel = 'BC ICMS'
      FieldName = 'PVNF_ICMS_BC'
      Origin = 'PVNF_ICMS_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_VALOR: TBCDField
      DisplayLabel = 'Valor ICMS'
      FieldName = 'PVNF_ICMS_VALOR'
      Origin = 'PVNF_ICMS_VALOR'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ: TBCDField
      DisplayLabel = 'Aliq. ICMS'
      FieldName = 'PVNF_ICMS_ALIQ'
      Origin = 'PVNF_ICMS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CRED_ALIQ: TBCDField
      DisplayLabel = 'Aliq. Cred. ICMS'
      FieldName = 'PVNF_ICMS_CRED_ALIQ'
      Origin = 'PVNF_ICMS_CRED_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CRED_VALOR: TBCDField
      DisplayLabel = 'Valor Cred. ICMS'
      FieldName = 'PVNF_ICMS_CRED_VALOR'
      Origin = 'PVNF_ICMS_CRED_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_BC: TBCDField
      DisplayLabel = 'BC ICMS ST'
      FieldName = 'PVNF_ICMS_ST_BC'
      Origin = 'PVNF_ICMS_ST_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_VALOR: TBCDField
      DisplayLabel = 'Valor ST'
      FieldName = 'PVNF_ICMS_ST_VALOR'
      Origin = 'PVNF_ICMS_ST_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_ALIQ: TBCDField
      DisplayLabel = 'Aliq. ST'
      FieldName = 'PVNF_ICMS_ST_ALIQ'
      Origin = 'PVNF_ICMS_ST_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_IPI_CST: TStringField
      DisplayLabel = 'CST IPI'
      FieldName = 'PVNF_IPI_CST'
      Origin = 'PVNF_IPI_CST'
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_IPI_VALOR: TBCDField
      DisplayLabel = 'Valor IPI'
      FieldName = 'PVNF_IPI_VALOR'
      Origin = 'PVNF_IPI_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_IPI_ALIQ: TBCDField
      DisplayLabel = 'Aliq IPI'
      FieldName = 'PVNF_IPI_ALIQ'
      Origin = 'PVNF_IPI_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_IPI_ENQ: TStringField
      DisplayLabel = 'Enq. IPI'
      FieldName = 'PVNF_IPI_ENQ'
      Origin = 'PVNF_IPI_ENQ'
      Size = 3
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_PIS_CST: TStringField
      DisplayLabel = 'CST PIS'
      FieldName = 'PVNF_PIS_CST'
      Origin = 'PVNF_PIS_CST'
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_PIS_BC: TBCDField
      DisplayLabel = 'BC PIS'
      FieldName = 'PVNF_PIS_BC'
      Origin = 'PVNF_PIS_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_PIS_ALIQ: TBCDField
      DisplayLabel = 'Aliq. PIS'
      FieldName = 'PVNF_PIS_ALIQ'
      Origin = 'PVNF_PIS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_PIS_VALOR: TBCDField
      DisplayLabel = 'Valor PIS'
      FieldName = 'PVNF_PIS_VALOR'
      Origin = 'PVNF_PIS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_CONFINS_CST: TStringField
      DisplayLabel = 'CST COFINS'
      FieldName = 'PVNF_CONFINS_CST'
      Origin = 'PVNF_CONFINS_CST'
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_CONFINS_BC: TBCDField
      DisplayLabel = 'BC COFINS'
      FieldName = 'PVNF_CONFINS_BC'
      Origin = 'PVNF_CONFINS_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_CONFINS_ALIQ: TBCDField
      DisplayLabel = 'Aliq. COFINS'
      FieldName = 'PVNF_CONFINS_ALIQ'
      Origin = 'PVNF_CONFINS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_CONFINS_VALOR: TBCDField
      DisplayLabel = 'Valor COFINS'
      FieldName = 'PVNF_CONFINS_VALOR'
      Origin = 'PVNF_CONFINS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_RED_BC: TBCDField
      DisplayLabel = 'Red. BC ICMS'
      FieldName = 'PVNF_ICMS_RED_BC'
      Origin = 'PVNF_ICMS_RED_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_MVA: TBCDField
      DisplayLabel = 'Mva(%)'
      FieldName = 'PVNF_ICMS_MVA'
      Origin = 'PVNF_ICMS_MVA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_RED_BC: TBCDField
      DisplayLabel = 'Red. BC ST'
      FieldName = 'PVNF_ICMS_ST_RED_BC'
      Origin = 'PVNF_ICMS_ST_RED_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_CEST: TStringField
      DisplayLabel = 'CEST'
      FieldName = 'PVNF_CEST'
      Origin = 'PVNF_CEST'
      Size = 7
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ_UF_DEST: TBCDField
      DisplayLabel = 'Aliq. ICMS UF Destino'
      FieldName = 'PVNF_ICMS_ALIQ_UF_DEST'
      Origin = 'PVNF_ICMS_ALIQ_UF_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_PARTILHA: TBCDField
      DisplayLabel = 'Partilha ICMS'
      FieldName = 'PVNF_ICMS_PARTILHA'
      Origin = 'PVNF_ICMS_PARTILHA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_VALOR_DIFAL: TBCDField
      DisplayLabel = 'Valor Difal'
      FieldName = 'PVNF_ICMS_VALOR_DIFAL'
      Origin = 'PVNF_ICMS_VALOR_DIFAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_VALOR_UF_DEST: TBCDField
      DisplayLabel = 'Valor ICMS UF Dest'
      FieldName = 'PVNF_ICMS_VALOR_UF_DEST'
      Origin = 'PVNF_ICMS_VALOR_UF_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_VALOR_UF_ORIGEM: TBCDField
      DisplayLabel = 'Valor ICMS UF Origem'
      FieldName = 'PVNF_ICMS_VALOR_UF_ORIGEM'
      Origin = 'PVNF_ICMS_VALOR_UF_ORIGEM'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ALIQ: TBCDField
      DisplayLabel = 'Aliq. FCP'
      FieldName = 'PVNF_FCP_ALIQ'
      Origin = 'PVNF_FCP_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_VALOR: TBCDField
      DisplayLabel = 'Valor FCP'
      FieldName = 'PVNF_FCP_VALOR'
      Origin = 'PVNF_FCP_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_BC_UF_DEST: TBCDField
      DisplayLabel = 'BC ICMS UF Dest.'
      FieldName = 'PVNF_ICMS_BC_UF_DEST'
      Origin = 'PVNF_ICMS_BC_UF_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ_INTER: TBCDField
      DisplayLabel = 'Aliq. Inter. ICMS'
      FieldName = 'PVNF_ICMS_ALIQ_INTER'
      Origin = 'PVNF_ICMS_ALIQ_INTER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_CONFINS_NAT_REC: TStringField
      DisplayLabel = 'Nat COFINS'
      FieldName = 'PVNF_CONFINS_NAT_REC'
      Origin = 'PVNF_CONFINS_NAT_REC'
      Size = 3
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_PIS_NAT_REC: TStringField
      DisplayLabel = 'Nat PIS'
      FieldName = 'PVNF_PIS_NAT_REC'
      Origin = 'PVNF_PIS_NAT_REC'
      Size = 3
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_IPI_BC: TBCDField
      DisplayLabel = 'BC IPI'
      FieldName = 'PVNF_IPI_BC'
      Origin = 'PVNF_IPI_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_CODIGO_FCI: TStringField
      DisplayLabel = 'C'#243'digo FCI'
      FieldName = 'PVNF_CODIGO_FCI'
      Origin = 'PVNF_CODIGO_FCI'
      Size = 50
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_CONTEUDO_IMPORTACAO: TBCDField
      DisplayLabel = 'CI (%)'
      FieldName = 'PVNF_CONTEUDO_IMPORTACAO'
      Origin = 'PVNF_CONTEUDO_IMPORTACAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPNNF_FCP_ICMS_BC: TBCDField
      DisplayLabel = 'BC FCP ICMS'
      FieldName = 'PNNF_FCP_ICMS_BC'
      Origin = 'PNNF_FCP_ICMS_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ICMS_ALIQ: TBCDField
      DisplayLabel = 'Aliq. FCP ICMS'
      FieldName = 'PVNF_FCP_ICMS_ALIQ'
      Origin = 'PVNF_FCP_ICMS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ICMS_VALOR: TBCDField
      DisplayLabel = 'Valor FCP ICMS'
      FieldName = 'PVNF_FCP_ICMS_VALOR'
      Origin = 'PVNF_FCP_ICMS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ST_BC: TBCDField
      DisplayLabel = 'BC FCP ST'
      FieldName = 'PVNF_FCP_ST_BC'
      Origin = 'PVNF_FCP_ST_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ST_ALIQ: TBCDField
      DisplayLabel = 'Aliq. FCP ST'
      FieldName = 'PVNF_FCP_ST_ALIQ'
      Origin = 'PVNF_FCP_ST_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ST_VALOR: TBCDField
      DisplayLabel = 'Valor FCP ST'
      FieldName = 'PVNF_FCP_ST_VALOR'
      Origin = 'PVNF_FCP_ST_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ST_RET_BC: TBCDField
      DisplayLabel = 'BC FCP ST Retido'
      FieldName = 'PVNF_FCP_ST_RET_BC'
      Origin = 'PVNF_FCP_ST_RET_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ST_RET_ALIQ: TBCDField
      DisplayLabel = 'Aliq. FCP ST Retido'
      FieldName = 'PVNF_FCP_ST_RET_ALIQ'
      Origin = 'PVNF_FCP_ST_RET_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ST_RET_VALOR: TBCDField
      DisplayLabel = 'Valor FCP ST Retido'
      FieldName = 'PVNF_FCP_ST_RET_VALOR'
      Origin = 'PVNF_FCP_ST_RET_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_PERC_ST: TBCDField
      DisplayLabel = 'Percentual ST'
      FieldName = 'PVNF_PERC_ST'
      Origin = 'PVNF_PERC_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_BC: TBCDField
      DisplayLabel = 'BC FCP UF Destino'
      FieldName = 'PVNF_FCP_BC'
      Origin = 'PVNF_FCP_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_pedido_venda_item_grade.pevg_empresa,'
      '    tb_pedido_venda_item_grade.pevg_pedido_venda,'
      '    tb_pedido_venda_item_grade.pevg_pedido_venda_item,'
      '    tb_pedido_venda_item_grade.pevg_sequencia,'
      '    tb_pedido_venda_item_grade.pevg_grade,'
      '    tb_pedido_venda_item_grade.pevg_preco_venda,'
      '    tb_pedido_venda_item_grade.pevg_sub_total,'
      '    tb_pedido_venda_item_grade.pevg_quantidade,'
      '    tb_pedido_venda_item_grade.pevg_obs,'
      '    tb_pedido_venda_item_grade.pevg_valor_desconto,'
      '    tb_pedido_venda_item_grade.pevg_valor_acrescimo,'
      '    tb_pedido_venda_item_grade.pevg_valor_total,    '
      '    tb_pedido_venda_item_grade.pevg_valor_imposto,'
      '    tb_pedido_venda_item_grade.pevg_total_geral,'
      '    tb_grade.gra_descricao'
      'from tb_pedido_venda_item_grade'
      
        '   left outer join tb_grade on (tb_pedido_venda_item_grade.pevg_' +
        'grade = tb_grade.gra_id)'
      'where '
      '   ('
      '      (tb_pedido_venda_item_grade.pevg_empresa = :pevg_empresa)'
      '   and '
      
        '      (tb_pedido_venda_item_grade.pevg_pedido_venda = :pevg_pedi' +
        'do)'
      '   and '
      
        '      (tb_pedido_venda_item_grade.pevg_pedido_venda_item = :pevg' +
        '_item)'
      '   )'
      'order by tb_grade.gra_descricao')
    Left = 640
    Top = 449
    ParamData = <
      item
        Name = 'PEVG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'PEVG_PEDIDO'
        DataType = ftInteger
        ParamType = ptInput
        Value = 10709
      end
      item
        Name = 'PEVG_ITEM'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
    object fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_EMPRESA: TIntegerField
      FieldName = 'PEVG_EMPRESA'
      Origin = 'PEVG_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_PEDIDO_VENDA: TIntegerField
      FieldName = 'PEVG_PEDIDO_VENDA'
      Origin = 'PEVG_PEDIDO_VENDA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_PEDIDO_VENDA_ITEM: TIntegerField
      FieldName = 'PEVG_PEDIDO_VENDA_ITEM'
      Origin = 'PEVG_PEDIDO_VENDA_ITEM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'PEVG_SEQUENCIA'
      Origin = 'PEVG_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_GRADE: TIntegerField
      DisplayLabel = 'Grade'
      FieldName = 'PEVG_GRADE'
      Origin = 'PEVG_GRADE'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Qtde'
      FieldName = 'PEVG_QUANTIDADE'
      Origin = 'PEVG_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEGRA_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'GRA_DESCRICAO'
      Origin = 'GRA_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_PRECO_VENDA: TBCDField
      DisplayLabel = 'Pre'#231'o Venda'
      FieldName = 'PEVG_PRECO_VENDA'
      Origin = 'PEVG_PRECO_VENDA'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_OBS: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'PEVG_OBS'
      Origin = 'PEVG_OBS'
      Size = 2000
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'PEVG_VALOR_DESCONTO'
      Origin = 'PEVG_VALOR_DESCONTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Acr'#233'scimo'
      FieldName = 'PEVG_VALOR_ACRESCIMO'
      Origin = 'PEVG_VALOR_ACRESCIMO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'PEVG_VALOR_TOTAL'
      Origin = 'PEVG_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'PEVG_SUB_TOTAL'
      Origin = 'PEVG_SUB_TOTAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_VALOR_IMPOSTO: TBCDField
      DisplayLabel = 'Imposto'
      FieldName = 'PEVG_VALOR_IMPOSTO'
      Origin = 'PEVG_VALOR_IMPOSTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_TOTAL_GERAL: TBCDField
      DisplayLabel = 'Total Geral'
      FieldName = 'PEVG_TOTAL_GERAL'
      Origin = 'PEVG_TOTAL_GERAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
  end
  object fdmtbPEDIDO_JUNTAR_PARCELAS: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 80
    Top = 808
    object fdmtbPEDIDO_JUNTAR_PARCELASPEVP_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'PEVP_SEQUENCIA'
      Origin = 'PEVP_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdmtbPEDIDO_JUNTAR_PARCELASPEVP_DIAS: TIntegerField
      DisplayLabel = 'Dias'
      FieldName = 'PEVP_DIAS'
      Origin = 'PEVP_DIAS'
    end
    object fdmtbPEDIDO_JUNTAR_PARCELASPEVP_ESPECIE_MOEDA: TStringField
      DisplayLabel = 'Esp'#233'cie Moeda'
      FieldName = 'PEVP_ESPECIE_MOEDA'
      Origin = 'PEVP_ESPECIE_MOEDA'
      Size = 2
    end
  end
  object dsPEDIDO_JUNTAR_PARCELAS: TDataSource
    DataSet = fdmtbPEDIDO_JUNTAR_PARCELAS
    Left = 80
    Top = 856
  end
  object frxdbRELATORIO_PEDIDO_ITEM: TfrxDBDataset
    UserName = 'frxDBDatasetRELATORIO_PEDIDO_ITEM'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PEVI_EMPRESA=PEVI_EMPRESA'
      'PEVI_PEDIDO_VENDA=PEVI_PEDIDO_VENDA'
      'PEVI_SEQUENCIA=PEVI_SEQUENCIA'
      'PEVI_PRODUTO=PEVI_PRODUTO'
      'PEVI_QUANTIDADE=PEVI_QUANTIDADE'
      'PEVI_VALOR_UNITARIO=PEVI_VALOR_UNITARIO'
      'PEVI_VALOR_DESCONTO=PEVI_VALOR_DESCONTO'
      'PEVI_VALOR_ACRESCIMO=PEVI_VALOR_ACRESCIMO'
      'PEVI_SUB_TOTAL=PEVI_SUB_TOTAL'
      'PEVI_VALOR_TOTAL=PEVI_VALOR_TOTAL'
      'PRD_DESCRICAO=PRD_DESCRICAO'
      'PMAR_DESCRICAO=PMAR_DESCRICAO'
      'PEVI_DESCRICAO=PEVI_DESCRICAO'
      'PGRU_DESCRICAO=PGRU_DESCRICAO'
      'PEVI_OBSERVACAO=PEVI_OBSERVACAO'
      'PEVI_UN_VENDA=PEVI_UN_VENDA'
      'PEVI_TOTAL_GERAL=PEVI_TOTAL_GERAL'
      'PEVI_VOLUME_ITEM=PEVI_VOLUME_ITEM'
      'PEV_CARGA_ORDEM=PEV_CARGA_ORDEM'
      'UN_DESCRICAO=UN_DESCRICAO'
      'PVNF_VALOR_TOTAL=PVNF_VALOR_TOTAL'
      'PVNF_IPI_VALOR=PVNF_IPI_VALOR'
      'PVNF_IPI_ALIQ=PVNF_IPI_ALIQ'
      'PVNF_ICMS_VALOR=PVNF_ICMS_VALOR'
      'PVNF_ICMS_ALIQ=PVNF_ICMS_ALIQ'
      'PVNF_ICMS_ST_VALOR=PVNF_ICMS_ST_VALOR'
      'PEVG_GRADE=PEVG_GRADE'
      'PEVG_QUANTIDADE=PEVG_QUANTIDADE'
      'PEVG_PRECO_VENDA=PEVG_PRECO_VENDA'
      'PEVG_OBS=PEVG_OBS'
      'GRA_DESCRICAO=GRA_DESCRICAO'
      'PEVI_UTILIZAR_GRADE=PEVI_UTILIZAR_GRADE')
    DataSet = fdqryIMPRIME_PEDIDO_ITEM
    BCDToCurrency = False
    DataSetOptions = []
    Left = 640
    Top = 259
  end
  object frxrprtRELATORIO_PEDIDO_ITEM: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43773.628894513900000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure DetailData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '    mmDetalhe.Color := $00EBEBEB'
      '  else'
      '    mmDetalhe.Color := clWhite;'
      '  '
      '  if (<frxDBDatasetRELATORIO_PEDIDO_ITEM."PEVG_GRADE"> > 0) Then'
      '  begin              '
      
        '    mmDescricaoProduto.Text := <frxDBDatasetRELATORIO_PEDIDO_ITE' +
        'M."PRD_DESCRICAO"> + '#39' - '#39' +'
      
        '                               <frxDBDatasetRELATORIO_PEDIDO_ITE' +
        'M."GRA_DESCRICAO">;'
      
        '    mmQtdeGrade.Text := FormatFloat('#39'###,##0.00'#39', <frxDBDatasetR' +
        'ELATORIO_PEDIDO_ITEM."PEVG_QUANTIDADE">);'
      
        '    mmSubTotal.Text := FormatFloat('#39'###,##0.00'#39', <frxDBDatasetRE' +
        'LATORIO_PEDIDO_ITEM."PEVG_QUANTIDADE"> * <frxDBDatasetRELATORIO_' +
        'PEDIDO_ITEM."PEVG_PRECO_VENDA">);          '
      '  end                                       '
      '  else'
      '  begin              '
      
        '    mmDescricaoProduto.Text := <frxDBDatasetRELATORIO_PEDIDO_ITE' +
        'M."PRD_DESCRICAO">;'
      
        '    mmQtdeGrade.Text := FormatFloat('#39'###,##0.00'#39', <frxDBDatasetR' +
        'ELATORIO_PEDIDO_ITEM."PEVI_QUANTIDADE">);'
      
        '    mmSubTotal.Text := FormatFloat('#39'###,##0.00'#39', <frxDBDatasetRE' +
        'LATORIO_PEDIDO_ITEM."PEVI_SUB_TOTAL">);        '
      '  end            '
      'end;'
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if <vTipoData> = '#39'E'#39' then'
      '  begin              '
      '    mmTituloData.Text := '#39'Emiss'#227'o'#39';  '
      
        '    mmDadosData.Text := FormatDateTime('#39'DD/MM/YYYY'#39', <frxDBDatas' +
        'etRELATORIO_PEDIDO."PEV_DT_EMISSAO">);                       '
      '  end'
      '  else            '
      '  begin              '
      '    mmTituloData.Text := '#39'Faturado'#39';  '
      
        '    mmDadosData.Text := FormatDateTime('#39'DD/MM/YYYY'#39', <frxDBDatas' +
        'etRELATORIO_PEDIDO."PEV_DT_FATURAMENTO">);                      ' +
        ' '
      '  end'
      'end;'
      ''
      'begin'
      ''
      
        'end.                                                            ' +
        '     ')
    Left = 640
    Top = 20
    Datasets = <
      item
        DataSet = frxdbdtstRELATORIO_PEDIDO
        DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
      end
      item
        DataSet = frxdbRELATORIO_PEDIDO_ITEM
        DataSetName = 'frxDBDatasetRELATORIO_PEDIDO_ITEM'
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
        Name = 'vDescFiltros2'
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
    object RelPedidosVendaAnalitico: TfrxReportPage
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
        Height = 19.897650000000000000
        Top = 589.606680000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 1.000000000000000000
          Width = 638.740570000000000000
          Height = 15.118110236220500000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 680.315400000000000000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 15.118110236220500000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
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
        Height = 63.440940000000000000
        Top = 222.992270000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRELATORIO_PEDIDO
        DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
        RowCount = 0
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Top = 43.999999999999970000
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
        object mmoLinha: TfrxMemoView
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 23.811023622047200000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object mmDadosData: TfrxMemoView
          AllowVectorExport = True
          Left = 127.149660000000000000
          Top = 25.000000000000000000
          Width = 64.252010000000000000
          Height = 17.007874020000000000
          DataField = 'PEV_DT_FATURAMENTO'
          DataSet = frxdbdtstRELATORIO_PEDIDO
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PEDIDO."PEV_DT_FATURAMENTO"]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDOCLI_RSOCIAL_NOME: TfrxMemoView
          AllowVectorExport = True
          Left = 265.787570000000000000
          Top = 25.000000000000000000
          Width = 295.684971020000000000
          Height = 17.007874020000000000
          DataSet = frxdbdtstRELATORIO_PEDIDO
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetRELATORIO_PEDIDO."PEV_CLIENTE">] - [<frxDBDatasetR' +
              'ELATORIO_PEDIDO."CLI_RSOCIAL_NOME">]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDOPEV_ID: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 25.000000000000000000
          Width = 52.913420000000000000
          Height = 17.007874020000000000
          DataField = 'PEV_ID'
          DataSet = frxdbdtstRELATORIO_PEDIDO
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PEDIDO."PEV_ID"]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDOPEV_STATUS: TfrxMemoView
          AllowVectorExport = True
          Left = 192.606370000000000000
          Top = 25.000000000000000000
          Width = 71.811070000000000000
          Height = 17.007874020000000000
          DataField = 'PEV_STATUS'
          DataSet = frxdbdtstRELATORIO_PEDIDO
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PEDIDO."PEV_STATUS"]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDOFPG_DESCRICAO: TfrxMemoView
          AllowVectorExport = True
          Left = 562.724800000000000000
          Top = 25.000000000000000000
          Width = 124.724490000000000000
          Height = 17.007874015748000000
          DataField = 'FPG_DESCRICAO'
          DataSet = frxdbdtstRELATORIO_PEDIDO
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PEDIDO."FPG_DESCRICAO"]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          AllowVectorExport = True
          Left = 56.000000000000000000
          Top = 25.000000000000000000
          Width = 69.165354330000000000
          Height = 17.007874020000000000
          DataSet = frxdbdtstRELATORIO_PEDIDO
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PEDIDO."NF_NUMERO"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 44.889775979999990000
          Width = 79.370130000000000000
          Height = 17.007874020000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Produto')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 82.590600000000000000
          Top = 44.889775979999990000
          Width = 252.692950000000000000
          Height = 17.007874020000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Descri'#231#227'o Produto')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 581.228510000000000000
          Top = 44.889775979999990000
          Width = 86.929190000000000000
          Height = 17.007874020000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Unit'#225'rio')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 492.047310000000000000
          Top = 44.889775979999990000
          Width = 86.929190000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Quantidade')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 670.417750000000000000
          Top = 44.889775979999990000
          Width = 86.929190000000000000
          Height = 17.007874020000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Item')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 2.448669999999993000
          Width = 52.913420000000000000
          Height = 20.787404020000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Pedido')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmTituloData: TfrxMemoView
          AllowVectorExport = True
          Left = 127.149660000000000000
          Top = 2.448669999999993000
          Width = 64.252010000000000000
          Height = 20.787404020000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Faturado')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 265.787570000000000000
          Top = 2.448669999999993000
          Width = 295.684971020000000000
          Height = 20.787404020000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Cliente')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 192.606370000000000000
          Top = 2.448669999999993000
          Width = 71.811070000000000000
          Height = 20.787404020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Status')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 562.724800000000000000
          Top = 2.448669999999993000
          Width = 124.724490000000000000
          Height = 20.787404020000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Forma Pagamento')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo42: TfrxMemoView
          AllowVectorExport = True
          Left = 56.000000000000000000
          Top = 2.448669999999993000
          Width = 69.165354330000000000
          Height = 20.787404020000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'N'#186' NF')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 689.094981260000000000
          Top = 25.000000000000120000
          Width = 68.251958740000000000
          Height = 17.007874015748000000
          DataField = 'PEV_VALOR_TOTAL'
          DataSet = frxdbdtstRELATORIO_PEDIDO
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PEDIDO."PEV_VALOR_TOTAL"]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 689.094981260000000000
          Top = 2.448669999999993000
          Width = 68.251958740000000000
          Height = 20.787404020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Total ')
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
        Height = 86.047310000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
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
          Left = 1.559060000000000000
          Top = 36.015770000000010000
          Width = 525.354670000000000000
          Height = 30.236230240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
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
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 528.850881890000000000
          Top = 3.779530000000001000
          Width = 227.055118110000000000
          Height = 64.897637800000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[vNomeEmpresa]')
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
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 35.574830000000000000
        Top = 166.299320000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetRELATORIO_PEDIDO."PEV_QUEBRA"'
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 14.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 33.574830000000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PEDIDO."PEV_TIT_QUEBRA"]')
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
        Height = 74.897637800000000000
        Top = 351.496290000000000000
        Width = 755.906000000000000000
        object Memo37: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 74.897637800000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 650.535921260000000000
          Top = 2.826529999999991000
          Width = 106.370078740000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRELATORIO_PEDIDO
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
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
            
              '[SUM(<frxDBDatasetRELATORIO_PEDIDO."PEV_SUB_TOTAL">,MasterData1)' +
              ']')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 650.535921260000000000
          Top = 56.826529999999990000
          Width = 106.370078740000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRELATORIO_PEDIDO
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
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
            
              '[SUM(<frxDBDatasetRELATORIO_PEDIDO."PEV_VALOR_TOTAL">,MasterData' +
              '1)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 577.000000000000000000
          Top = 2.826529999999991000
          Width = 74.031540000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'SubTotal:')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 650.535921260000000000
          Top = 20.826529999999990000
          Width = 106.370078740000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRELATORIO_PEDIDO
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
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
            
              '[SUM(<frxDBDatasetRELATORIO_PEDIDO."PEV_VALOR_DESCONTO">,MasterD' +
              'ata1)]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 650.535921260000000000
          Top = 38.826529999999990000
          Width = 106.370078740000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRELATORIO_PEDIDO
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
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
            
              '[SUM(<frxDBDatasetRELATORIO_PEDIDO."PEV_VALOR_ACRESCIMO">,Master' +
              'Data1)]')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 577.000000000000000000
          Top = 20.826529999999990000
          Width = 74.031540000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Desconto:')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 577.000000000000000000
          Top = 38.826529999999990000
          Width = 74.031540000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Acr'#233'scimo:')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 577.000000000000000000
          Top = 56.826529999999990000
          Width = 74.031540000000000000
          Height = 15.118110240000000000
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
        end
      end
      object DetailData1: TfrxDetailData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897637800000000000
        Top = 309.921460000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'DetailData1OnBeforePrint'
        DataSet = frxdbRELATORIO_PEDIDO_ITEM
        DataSetName = 'frxDBDatasetRELATORIO_PEDIDO_ITEM'
        Filter = 
          '<frxDBDatasetRELATORIO_PEDIDO."PEV_ID"> = <frxDBDatasetRELATORIO' +
          '_PEDIDO_ITEM."PEVI_PEDIDO_VENDA">'
        RowCount = 0
        object mmDetalhe: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDO_ITEMPEVI_SEQUENCIA: TfrxMemoView
          AllowVectorExport = True
          Left = 0.559060000000000000
          Top = 2.000000000000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataField = 'PEVI_SEQUENCIA'
          DataSet = frxdbRELATORIO_PEDIDO_ITEM
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PEDIDO_ITEM."PEVI_SEQUENCIA"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmDescricaoProduto: TfrxMemoView
          AllowVectorExport = True
          Left = 82.149660000000000000
          Top = 2.000000000000000000
          Width = 406.692950000000000000
          Height = 15.118110240000000000
          DataSet = frxdbRELATORIO_PEDIDO_ITEM
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          ParentFont = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object mmQtdeGrade: TfrxMemoView
          AllowVectorExport = True
          Left = 491.606370000000000000
          Top = 2.000000000000000000
          Width = 86.929190000000000000
          Height = 15.118110240000000000
          DataSet = frxdbRELATORIO_PEDIDO_ITEM
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 580.787570000000000000
          Top = 2.000000000000000000
          Width = 86.929190000000000000
          Height = 15.118110240000000000
          DataField = 'PEVI_VALOR_UNITARIO'
          DataSet = frxdbRELATORIO_PEDIDO_ITEM
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO_ITEM'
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
            '[frxDBDatasetRELATORIO_PEDIDO_ITEM."PEVI_VALOR_UNITARIO"]')
          ParentFont = False
        end
        object mmSubTotal: TfrxMemoView
          AllowVectorExport = True
          Left = 669.976810000000000000
          Top = 2.000000000000000000
          Width = 86.929190000000000000
          Height = 15.118110240000000000
          DataSet = frxdbRELATORIO_PEDIDO_ITEM
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO_ITEM'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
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
        Height = 79.677180000000000000
        Top = 487.559370000000000000
        Width = 755.906000000000000000
        object Memo33: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 79.677180000000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 650.535921260000000000
          Top = 6.164810000000045000
          Width = 106.370078740000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRELATORIO_PEDIDO
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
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
            
              '[SUM(<frxDBDatasetRELATORIO_PEDIDO."PEV_SUB_TOTAL">,MasterData1)' +
              ']')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 650.535921260000000000
          Top = 60.164810000000150000
          Width = 106.370078740000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRELATORIO_PEDIDO
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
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
            
              '[SUM(<frxDBDatasetRELATORIO_PEDIDO."PEV_VALOR_TOTAL">,MasterData' +
              '1)]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 577.000000000000000000
          Top = 6.164810000000045000
          Width = 74.031540000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'SubTotal:')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 650.535921260000000000
          Top = 24.164809999999880000
          Width = 106.370078740000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRELATORIO_PEDIDO
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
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
            
              '[SUM(<frxDBDatasetRELATORIO_PEDIDO."PEV_VALOR_DESCONTO">,MasterD' +
              'ata1)]')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          AllowVectorExport = True
          Left = 650.535921260000000000
          Top = 42.164810000000160000
          Width = 106.370078740000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRELATORIO_PEDIDO
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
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
            
              '[SUM(<frxDBDatasetRELATORIO_PEDIDO."PEV_VALOR_ACRESCIMO">,Master' +
              'Data1)]')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          AllowVectorExport = True
          Left = 577.000000000000000000
          Top = 24.164809999999880000
          Width = 74.031540000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Desconto:')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          AllowVectorExport = True
          Left = 577.000000000000000000
          Top = 42.164810000000160000
          Width = 74.031540000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Acr'#233'scimo:')
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          AllowVectorExport = True
          Left = 577.000000000000000000
          Top = 60.164810000000150000
          Width = 74.031540000000000000
          Height = 15.118110240000000000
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
        end
      end
    end
  end
  object frxCarregamento: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43339.611339560190000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'var'
      '  vTmImpresso: double;'
      '    '
      'procedure GroupHeader1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  vTmImpresso := vTmImpresso + GroupHeader1.Height;           '
      'end;  '
      '             '
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  vTmImpresso := vTmImpresso + MasterData1.Height;'
      'end;'
      ''
      'procedure Titulo_RelatorioOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  vTmImpresso := Titulo_Relatorio.Height;  '
      'end;'
      ''
      'procedure GroupFooterOnBeforePrint(Sender: TfrxComponent);'
      'var'
      '  vTamanhoDetail: double;                              '
      'begin'
      '  vTmImpresso := vTmImpresso + GroupFooter1.Height;'
      ''
      
        '  vTamanhoDetail := (<frxDBDatasetPedidoCapa."PC_QTDE_ITENS"> * ' +
        'DetailData1.Height);'
      '        '
      
        '  if ((vTmImpresso + vTamanhoDetail + MasterData1.Height + Group' +
        'Footer1.Height) > 816)'
      '  then'
      '    GroupHeader1.StartNewPage := True'
      '  else'
      '    GroupHeader1.StartNewPage := False;'
      'end;'
      ''
      'begin'
      ''
      '  vTmImpresso := 0;                         '
      '                        '
      'end.')
    Left = 1217
    Top = 643
    Datasets = <
      item
        DataSet = frxdbdtstPedidoCapa
        DataSetName = 'frxDBDatasetPedidoCapa'
      end
      item
        DataSet = frxdbdtstPedidoItens
        DataSetName = 'frxDBDatasetPedidoItens'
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
        Name = 'vLogoMarca'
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
    object RelPedidoCarregamento: TfrxReportPage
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
        Height = 21.897637800000000000
        Top = 563.149970000000100000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 21.897637800000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 569.839209529999900000
          Top = 1.889763779999953000
          Width = 186.066790470000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 990.236860000000000000
          Top = 17.897650000000000000
          Width = 88.622140000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Data Emiss'#227'o:')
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
        Height = 179.559060000000000000
        Top = 154.960730000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        AllowSplit = True
        DataSet = frxdbdtstPedidoCapa
        DataSetName = 'frxDBDatasetPedidoCapa'
        PrintIfDetailEmpty = True
        RowCount = 0
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Top = 1.935361610000001000
          Width = 755.906000000000000000
          Height = 152.511811020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          WordWrap = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Top = 1.952227169999986000
          Width = 755.906000000000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Memo.UTF8W = (
            'PEDIDO: [frxDBDatasetPedidoCapa."PC_NUMERO"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Top = 135.190322410000000000
          Width = 756.190476180000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              'Transportador: [frxDBDatasetPedidoCapa."PC_TRANSPORTADOR"] - [fr' +
              'xDBDatasetPedidoCapa."PC_NOME_TRANSPORTADOR"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Top = 20.889610000000000000
          Width = 756.190476180000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            
              'Cliente: [frxDBDatasetPedidoCapa."PC_CLIENTE"] - [frxDBDatasetPe' +
              'didoCapa."PC_NOME_CLIENTE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Top = 39.889610000000010000
          Width = 756.190476180000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Endere'#231'o: [frxDBDatasetPedidoCapa."PC_ENDERECO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Top = 58.889610000000000000
          Width = 756.190476180000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Bairro: [frxDBDatasetPedidoCapa."PC_BAIRRO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Top = 77.889610000000000000
          Width = 756.190476180000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              'Cidade: [frxDBDatasetPedidoCapa."PC_CIDADE"]               Telef' +
              'one: [frxDBDatasetPedidoCapa."PC_TELEFONE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Top = 115.889610000000000000
          Width = 756.190476180000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              'Representante: [frxDBDatasetPedidoCapa."PC_VENDEDOR"] - [frxDBDa' +
              'tasetPedidoCapa."PC_NOME_VENDEDOR"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Top = 96.889610000000000000
          Width = 756.190476180000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'C.N.P.J: [frxDBDatasetPedidoCapa."PC_CNPJ_CPF"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Top = 157.889610000000000000
          Width = 98.042362380000000000
          Height = 17.007874020000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Quantidade')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 169.064935240000000000
          Top = 157.889610000000000000
          Width = 585.918985720000000000
          Height = 17.007874020000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Descri'#231#227'o do Produto')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 103.385900000000000000
          Top = 157.889610000000000000
          Width = 52.688002380000000000
          Height = 17.007874020000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Volume')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 341.302104290000000000
          Top = 1.480210000000000000
          Width = 101.312306660000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_DT_VENDA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 275.905690000000000000
          Top = 1.480210000000000000
          Width = 62.165430000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 538.617194290000000000
          Top = 1.480210000000000000
          Width = 101.312306660000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_DT_FATURADO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 450.205010000000000000
          Top = 1.480210000000000000
          Width = 84.842610000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Faturamento:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Top = 173.480210000000000000
          Width = 756.190476180000000000
          Height = 3.779530000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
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
        Top = 132.283550000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'GroupHeader1OnBeforePrint'
        Condition = '<frxDBDatasetPedidoCapa."PC_FILTRO">'
      end
      object DetailData1: TfrxDetailData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 17.007874020000000000
        Top = 359.055350000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'DetailData1OnBeforePrint'
        DataSet = frxdbdtstPedidoItens
        DataSetName = 'frxDBDatasetPedidoItens'
        Filter = 
          '<frxDBDatasetPedidoCapa."PC_FILTRO"> = <frxDBDatasetPedidoItens.' +
          '"PI_FILTRO">'
        RowCount = 0
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Top = 0.377952760000027800
          Width = 98.042362380000000000
          Height = 15.118120000000000000
          DataField = 'PI_QTDE'
          DataSet = frxdbdtstPedidoItens
          DataSetName = 'frxDBDatasetPedidoItens'
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetPedidoItens."PI_QTDE"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 103.000000000000000000
          Top = 0.377952760000027800
          Width = 52.688002380000000000
          Height = 15.118120000000000000
          DataField = 'PI_VOLUME'
          DataSet = frxdbdtstPedidoItens
          DataSetName = 'frxDBDatasetPedidoItens'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetPedidoItens."PI_VOLUME"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 169.064935240000000000
          Top = 0.377952760000027800
          Width = 585.918985720000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstPedidoItens
          DataSetName = 'frxDBDatasetPedidoItens'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetPedidoItens."PI_PRODUTO"] - [frxDBDatasetPedidoIten' +
              's."PI_DESCRICAO"]')
          ParentFont = False
          WordWrap = False
        end
      end
      object Titulo_Relatorio: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 51.538795450000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'Titulo_RelatorioOnBeforePrint'
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 1.133858270000000000
          Top = 0.911873809999999500
          Width = 638.871676670000000000
          Height = 26.133877800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Listagem de Carregamento')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 1.133858267716540000
          Top = 28.911873810000000000
          Width = 639.291358110000000000
          Height = 21.133877800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vNomeEmpresa]')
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
        Height = 100.055122990000000000
        Top = 400.630180000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'GroupFooterOnBeforePrint'
        object Memo6: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 100.055122990000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 2.000000000000000000
          Top = 5.589670000000012000
          Width = 156.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Volumes: [frxDBDatasetPedidoCapa."PC_VOLUME"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 319.351113090000000000
          Top = 5.589670000000012000
          Width = 127.488250000000000000
          Height = 18.897650000000000000
          Visible = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Mt. Cubico: 0,000')
          ParentFont = False
          WordWrap = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 162.064935240000000000
          Top = 5.589670000000012000
          Width = 156.488250000000000000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Peso: [frxDBDatasetPedidoCapa."PC_PESO"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 2.000000000000000000
          Top = 41.589670000000010000
          Width = 266.488250000000000000
          Height = 14.559060000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Recebi em _______/_______/___________________')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 313.000000000000000000
          Top = 41.589670000000010000
          Width = 443.488250000000000000
          Height = 14.559060000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              'Assinatura: ____________________________________________________' +
              '____________')
          ParentFont = False
          VAlign = vaBottom
        end
      end
    end
  end
  object AcBrMail: TACBrMail
    Host = '127.0.0.1'
    Port = '25'
    SetSSL = False
    SetTLS = False
    Attempts = 3
    DefaultCharset = UTF_8
    IDECharset = CP1252
    Left = 1034
    Top = 796
  end
  object frxPDFExport: TfrxPDFExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    EmbedFontsIfProtected = False
    InteractiveFormsFontSubset = 'A-Z,a-z,0-9,#43-#47 '
    OpenAfterExport = False
    PrintOptimized = False
    Outline = False
    Background = False
    HTMLTags = True
    Quality = 95
    Author = 'FastReport'
    Subject = 'FastReport PDF export'
    Creator = 'FastReport'
    ProtectionFlags = [ePrint, eModify, eCopy, eAnnot]
    HideToolbar = False
    HideMenubar = False
    HideWindowUI = False
    FitWindow = False
    CenterWindow = False
    PrintScaling = False
    PdfA = False
    PDFStandard = psNone
    PDFVersion = pv17
    Left = 1288
    Top = 589
  end
  object frxOrcamento: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43670.729631713000000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      ''
      'procedure CabecalhoOnAfterCalcHeight(Sender: TfrxComponent);'
      'begin'
      
        '  if <frxDBDatasetPedidoCapa."PC_OBSERVACAO"> = '#39#39' then         ' +
        '               '
      '    ReportObservacao.Visible := False'
      '  else'
      '    ReportObservacao.Visible := True;'
      'end;'
      ''
      'procedure ItensOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) <> 0.5 then'
      '   mmoLinha.Color := clBtnFace'
      '  else'
      '   mmoLinha.Color := clWhite;  '
      'end;'
      ''
      'procedure Memo48OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '       '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 1219
    Top = 784
    Datasets = <
      item
        DataSet = frxdbdtstPedidoCapa
        DataSetName = 'frxDBDatasetPedidoCapa'
      end
      item
        DataSet = frxdbdtstPedidoFinanceiro
        DataSetName = 'frxDBDatasetPedidoFinanceiro'
      end
      item
        DataSet = frxdbdtstPedidoItens
        DataSetName = 'frxDBDatasetPedidoItens'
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
        Name = 'vDataPedido'
        Value = Null
      end
      item
        Name = 'vValorDolar'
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
    object ImpressaoPedidoIndustrialCotacao: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      DataSet = frxdbdtstPedidoCapa
      DataSetName = 'frxDBDatasetPedidoCapa'
      Frame.Typ = []
      MirrorMode = []
      object Itens: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 17.125984250000000000
        Top = 260.787570000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'ItensOnBeforePrint'
        DataSet = frxdbdtstPedidoItens
        DataSetName = 'frxDBDatasetPedidoItens'
        Filter = 
          '<frxDBDatasetPedidoItens."PI_FILTRO"> = <frxDBDatasetPedidoCapa.' +
          '"PC_FILTRO">'
        PrintIfDetailEmpty = True
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 17.125984250000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Width = 365.954546190000000000
          Height = 15.118110240000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetPedidoItens."PI_PRODUTO"] - [frxDBDatasetPedidoIten' +
              's."PI_DESCRICAO"]')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          AllowVectorExport = True
          Left = 368.370078740000000000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          StretchMode = smMaxHeight
          DataField = 'PI_DOLAR_NET_UN'
          DataSet = frxdbdtstPedidoItens
          DataSetName = 'frxDBDatasetPedidoItens'
          DisplayFormat.FormatStr = '%2.4n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPedidoItens."PI_DOLAR_NET_UN"]')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          AllowVectorExport = True
          Left = 507.448818900000000000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          StretchMode = smMaxHeight
          DataField = 'PI_ALIQ_ICMS'
          DataSet = frxdbdtstPedidoItens
          DataSetName = 'frxDBDatasetPedidoItens'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPedidoItens."PI_ALIQ_ICMS"]')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          AllowVectorExport = True
          Left = 437.761904760000000000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          StretchMode = smMaxHeight
          DataField = 'PI_UNITARIO'
          DataSet = frxdbdtstPedidoItens
          DataSetName = 'frxDBDatasetPedidoItens'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPedidoItens."PI_UNITARIO"]')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          AllowVectorExport = True
          Left = 632.976810000000000000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          StretchMode = smMaxHeight
          DataField = 'PI_ALIQ_COFINS'
          DataSet = frxdbdtstPedidoItens
          DataSetName = 'frxDBDatasetPedidoItens'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPedidoItens."PI_ALIQ_COFINS"]')
          ParentFont = False
        end
        object Memo90: TfrxMemoView
          AllowVectorExport = True
          Left = 569.929500000000000000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          StretchMode = smMaxHeight
          DataField = 'PI_ALIQ_PIS'
          DataSet = frxdbdtstPedidoItens
          DataSetName = 'frxDBDatasetPedidoItens'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPedidoItens."PI_ALIQ_PIS"]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 695.000000000000000000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          StretchMode = smMaxHeight
          DataField = 'PI_ALIQ_IPI'
          DataSet = frxdbdtstPedidoItens
          DataSetName = 'frxDBDatasetPedidoItens'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPedidoItens."PI_ALIQ_IPI"]')
          ParentFont = False
        end
      end
      object ReportObservacao: TfrxReportSummary
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 156.104986870000000000
        Top = 340.157700000000000000
        Width = 755.906000000000000000
        Stretched = True
        object Memo66: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 156.104986870000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          Memo.UTF8W = (
            '.'
            '[frxDBDatasetPedidoCapa."PC_OBSERVACAO"]')
          ParentFont = False
          WordBreak = True
        end
        object Memo88: TfrxMemoView
          AllowVectorExport = True
          Top = 1.889763779999950000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'OBSERVA'#199#195'O:')
          ParentFont = False
        end
      end
      object Cabecalho: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 182.055115670000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        OnAfterCalcHeight = 'CabecalhoOnAfterCalcHeight'
        OnBeforePrint = 'CabecalhoOnBeforePrint'
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 46.102350000000000000
          Width = 752.126470000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Empresa: [vNomeEmpresa]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo39: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Top = 0.102350000000001000
          Width = 755.906000000000000000
          Height = 44.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -32
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Cota'#231#227'o de Qu'#237'micos')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 103.102350000000000000
          Width = 755.906000000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            
              'Cliente: [frxDBDatasetPedidoCapa."PC_CLIENTE"] - [frxDBDatasetPe' +
              'didoCapa."PC_NOME_CLIENTE"]')
          ParentFont = False
          WordWrap = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 122.102350000000000000
          Width = 755.906000000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            
              'Forma Pgto: [frxDBDatasetPedidoCapa."PC_FORMA_PGTO"] - [frxDBDat' +
              'asetPedidoCapa."PC_DESC_FORMA_PGTO"] - [frxDBDatasetPedidoCapa."' +
              'PC_PARCELAS"]')
          ParentFont = False
          WordWrap = False
          Formats = <
            item
            end
            item
            end
            item
            end>
        end
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 140.661410000000000000
          Width = 755.906000000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Frete: [frxDBDatasetPedidoCapa."PC_TIPO_FRETE"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 160.102350000000000000
          Width = 755.906000000000000000
          Height = 19.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = clBtnFace
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 160.881889760000000000
          Width = 365.954546190000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Descri'#231#227'o do Produto')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 368.370078740000000000
          Top = 160.881889760000000000
          Width = 68.031540000000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'U$ NET')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 508.448818900000000000
          Top = 159.881889760000000000
          Width = 60.472480000000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'ICMS(%)')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 437.761904760000000000
          Top = 160.881889760000000000
          Width = 68.031540000000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Unit'#225'rio')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 632.976810000000000000
          Top = 160.881889760000000000
          Width = 60.472480000000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Cofins(%)')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 570.929500000000000000
          Top = 160.881889760000000000
          Width = 60.472480000000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Pis(%)')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 695.000000000000000000
          Top = 161.102350000000000000
          Width = 60.472480000000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'IPI(%)')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 65.102350000000000000
          Width = 226.771800000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Data Emiss'#227'o: [frxDBDatasetPedidoCapa."PC_DT_VENDA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 84.102350000000000000
          Width = 128.504020000000000000
          Height = 18.897637800000000000
          DisplayFormat.FormatStr = '%2.4n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'D'#243'lar para esta cota'#231#227'o: ')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 130.063080000000000000
          Top = 84.149660000000000000
          Width = 102.047310000000000000
          Height = 18.897637800000000000
          DisplayFormat.FormatStr = '%2.4n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[vValorDolar]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
    end
  end
  object frxPedidoEspelho: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43663.422471643520000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      '   '
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := clBtnFace'
      '  else'
      '   mmoLinha.Color := clWhite;      '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 640
    Top = 844
    Datasets = <
      item
        DataSet = frxdbPedidoEspelho
        DataSetName = 'ResumoPedidoEspelho'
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
        Name = 'vLogoMarca'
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
    object ImpressaoPedidoVendaEspelho: TfrxReportPage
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
        Height = 21.897637800000000000
        Top = 366.614410000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 21.897637800000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 569.839209530000000000
          Top = 1.889763779999896000
          Width = 186.066790470000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
      end
      object Itens: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 17.007864250000000000
        Top = 287.244280000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbPedidoEspelho
        DataSetName = 'ResumoPedidoEspelho'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 17.007864250000000000
          Frame.Typ = []
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 677.425480000000000000
          Top = 0.755905509999990900
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          DataField = 'QUANTIDADE'
          DataSet = frxdbPedidoEspelho
          DataSetName = 'ResumoPedidoEspelho'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[ResumoPedidoEspelho."QUANTIDADE"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Top = 0.755905509999990900
          Width = 130.393700790000000000
          Height = 15.118120000000000000
          DataField = 'PEVI_PRODUTO'
          DataSet = frxdbPedidoEspelho
          DataSetName = 'ResumoPedidoEspelho'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[ResumoPedidoEspelho."PEVI_PRODUTO"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 132.370130000000000000
          Top = 0.755905509999990900
          Width = 495.921460000000000000
          Height = 15.118120000000000000
          DataField = 'PEVI_DESCRICAO'
          DataSet = frxdbPedidoEspelho
          DataSetName = 'ResumoPedidoEspelho'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[ResumoPedidoEspelho."PEVI_DESCRICAO"]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 630.071120000000000000
          Top = 0.755905509999990900
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          DataField = 'PEVI_UN_VENDA'
          DataSet = frxdbPedidoEspelho
          DataSetName = 'ResumoPedidoEspelho'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[ResumoPedidoEspelho."PEVI_UN_VENDA"]')
          ParentFont = False
        end
      end
      object GrupoCabecalho: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 132.283550000000000000
        Top = 132.283550000000000000
        Width = 755.906000000000000000
        AllowSplit = True
        Condition = '<ResumoPedidoEspelho."PEV_ID">'
        object Memo30: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 132.283550000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 113.385900000000000000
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
        object Memo74: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 113.385900000000000000
          Width = 130.393700787402000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            ' C'#243'digo')
          ParentFont = False
        end
        object Memo75: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 128.590600000000000000
          Top = 113.385900000000000000
          Width = 495.921460000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Descri'#231#227'o do Item')
          ParentFont = False
        end
        object Memo73: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 677.425480000000000000
          Top = 113.385900000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Quantidade')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 630.071120000000000000
          Top = 113.385900000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Unid.')
          ParentFont = False
        end
        object ResumoPedidoEspelhoCLI_RSOCIAL_NOME: TfrxMemoView
          AllowVectorExport = True
          Left = 2.000000000000000000
          Top = 24.456709999999990000
          Width = 752.126470000000000000
          Height = 18.897650000000000000
          DataSet = frxdbPedidoEspelho
          DataSetName = 'ResumoPedidoEspelho'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Clilente: [ResumoPedidoEspelho."CLI_RSOCIAL_NOME"]')
          ParentFont = False
        end
        object ResumoPedidoEspelhoPEV_ID: TfrxMemoView
          AllowVectorExport = True
          Left = 2.000000000000000000
          Top = 3.779529999999994000
          Width = 400.630180000000000000
          Height = 18.897650000000000000
          DataSet = frxdbPedidoEspelho
          DataSetName = 'ResumoPedidoEspelho'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Pedido: [ResumoPedidoEspelho."PEV_ID"]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 66.771612590000000000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'ENDERECO:')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 81.866850680000000000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'CIDADE:')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 79.857142860000000000
          Top = 66.771612590000000000
          Width = 455.800505410000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[ResumoPedidoEspelho."END_ENDERECO"] [ResumoPedidoEspelho."END_N' +
              'UMERO"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 79.857142860000000000
          Top = 81.866850680000000000
          Width = 675.013245410000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[ResumoPedidoEspelho."CID_NOME"] - [ResumoPedidoEspelho."EST_SIG' +
              'LA"] - [ResumoPedidoEspelho."END_CEP"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 535.571428570000000000
          Top = 66.771612590000000000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'BAIRRO:')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 604.047619050000000000
          Top = 66.771612590000000000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[ResumoPedidoEspelho."END_BAIRRO"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 45.354360000000000000
          Width = 755.906000000000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = clBtnFace
          HAlign = haCenter
          Memo.UTF8W = (
            'ENDERECO DE ENTREGA')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 96.267780000000000000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'COMPL.:')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 79.857142860000000000
          Top = 96.267780000000000000
          Width = 455.800505410000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[ResumoPedidoEspelho."END_COMPLEMENTO"]')
          ParentFont = False
        end
      end
      object Titulo_Relatorio: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 51.609605450000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'Titulo_RelatorioOnBeforePrint'
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 2.000000000000000000
          Top = 0.911873809999999500
          Width = 638.871676670000000000
          Height = 26.133877800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Espelho Pedido Venda')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 2.000000000000000000
          Top = 28.911873810000000000
          Width = 457.873918110000000000
          Height = 21.133877800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Date: TfrxMemoView
          AllowVectorExport = True
          Left = 463.000310000000000000
          Top = 28.911873810000000000
          Width = 177.637910000000000000
          Height = 21.133877800000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date]')
        end
      end
    end
  end
  object fdqryPedidoVendaEspelho: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_pedido_venda.pev_id,'
      '    coalesce(tb_produto.prd_grupo , 0) as prd_grupo,'
      '    tb_produto.prd_local,'
      
        '    case tb_pedido_venda_item.pevi_utilizar_grade when '#39'S'#39' then ' +
        'tb_pedido_venda_item.pevi_produto || '#39'.'#39' || tb_pedido_venda_item' +
        '_grade.pevg_grade'
      
        '                                                  else tb_pedido' +
        '_venda_item.pevi_produto'
      '    end as pevi_produto,'
      '    tb_pedido_venda_item.pevi_un_venda,'
      
        '    case tb_pedido_venda_item.pevi_utilizar_grade when '#39'S'#39' then ' +
        'tb_pedido_venda_item.pevi_descricao || '#39' - '#39' || tb_grade.gra_des' +
        'cricao'
      
        '                                                  else tb_pedido' +
        '_venda_item.pevi_descricao'
      '    end as pevi_descricao,'
      
        '    case tb_pedido_venda_item.pevi_utilizar_grade when '#39'S'#39' then ' +
        'tb_pedido_venda_item_grade.pevg_quantidade'
      
        '                                                  else tb_pedido' +
        '_venda_item.pevi_quantidade'
      '    end as Quantidade,'
      
        '    case tb_pedido_venda_item.pevi_utilizar_grade when '#39'S'#39' then ' +
        'tb_pedido_venda_item_grade.pevg_obs'
      
        '                                                           else ' +
        'tb_pedido_venda_item.pevi_observacao'
      '    end as pevi_observacao,'
      
        '    (tb_cliente.cli_id || '#39' - '#39' || tb_cliente.cli_rsocial_nome) ' +
        'as cli_rsocial_nome,'
      
        '    case when coalesce(tb_cliente.cli_endereco_entrega, 0) > 0 t' +
        'hen tb_endereco.end_endereco'
      
        '                                                               e' +
        'lse tb_cliente.cli_endereco'
      '    end as end_endereco,'
      
        '    case when coalesce(tb_cliente.cli_endereco_entrega, 0) > 0 t' +
        'hen tb_endereco.end_numero'
      
        '                                                               e' +
        'lse tb_cliente.cli_numero'
      '    end as end_numero,'
      
        '    case when coalesce(tb_cliente.cli_endereco_entrega, 0) > 0 t' +
        'hen tb_endereco.end_complemento'
      
        '                                                               e' +
        'lse tb_cliente.cli_complemento'
      '    end as end_complemento,'
      
        '    case when coalesce(tb_cliente.cli_endereco_entrega, 0) > 0 t' +
        'hen tb_endereco.end_bairro'
      
        '                                                               e' +
        'lse tb_cliente.cli_bairro'
      '    end as end_bairro,'
      
        '    case when coalesce(tb_cliente.cli_endereco_entrega, 0) > 0 t' +
        'hen tb_endereco.end_cep'
      
        '                                                               e' +
        'lse tb_cliente.cli_cep'
      '    end as end_cep,'
      
        '    case when coalesce(tb_cliente.cli_endereco_entrega, 0) > 0 t' +
        'hen tb_cid_entrega.cid_nome'
      
        '                                                               e' +
        'lse tb_cid_cliente.cid_nome'
      '    end as cid_nome,'
      
        '    case when coalesce(tb_cliente.cli_endereco_entrega, 0) > 0 t' +
        'hen tb_est_entrega.est_sigla'
      
        '                                                               e' +
        'lse tb_est_cliente.est_sigla'
      '    end as est_sigla'
      'from tb_pedido_venda_item'
      
        '   left outer join tb_pedido_venda on (tb_pedido_venda_item.pevi' +
        '_empresa = tb_pedido_venda.pev_empresa) and (tb_pedido_venda_ite' +
        'm.pevi_pedido_venda = tb_pedido_venda.pev_id)'
      
        '   left outer join tb_produto on (tb_pedido_venda_item.pevi_empr' +
        'esa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_pro' +
        'duto = tb_produto.prd_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_marca = tb_p' +
        'rod_marca.pmar_id)'
      
        '   left outer join tb_prod_grupo on  (tb_produto.prd_grupo = tb_' +
        'prod_grupo.pgru_id)'
      
        '   left outer join tb_pedido_venda_item_grade on (tb_pedido_vend' +
        'a_item.pevi_empresa = tb_pedido_venda_item_grade.pevg_empresa) a' +
        'nd (tb_pedido_venda_item.pevi_pedido_venda = tb_pedido_venda_ite' +
        'm_grade.pevg_pedido_venda) and (tb_pedido_venda_item.pevi_sequen' +
        'cia = tb_pedido_venda_item_grade.pevg_pedido_venda_item)'
      
        '   left outer join tb_grade on (tb_pedido_venda_item_grade.pevg_' +
        'grade = tb_grade.gra_id)'
      
        '   left outer join tb_cliente on (tb_pedido_venda.pev_cliente = ' +
        'tb_cliente.cli_id)'
      
        '   left outer join tb_cidade tb_cid_cliente on (tb_cliente.cli_c' +
        'idade = tb_cid_cliente.cid_id)'
      
        '   left outer join tb_estado tb_est_cliente on (tb_est_cliente.e' +
        'st_id = tb_cid_cliente.cid_estado)'
      
        '   left outer join tb_endereco on (tb_cliente.cli_endereco_entre' +
        'ga = tb_endereco.end_id)'
      
        '   left outer join tb_cidade tb_cid_entrega on (tb_endereco.end_' +
        'cidade = tb_cid_entrega.cid_id)'
      
        '   left outer join tb_estado tb_est_entrega on (tb_est_entrega.e' +
        'st_id = tb_cid_entrega.cid_estado)'
      'where'
      '   ('
      '      (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)'
      '   and '
      '      (tb_pedido_venda.pev_id between :pInicial and :pFinal)'
      '   )'
      '   order by tb_pedido_venda.pev_id, pevi_descricao')
    Left = 640
    Top = 749
    ParamData = <
      item
        Name = 'PEVI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PINICIAL'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PFINAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPedidoVendaEspelhoPEV_ID: TIntegerField
      FieldName = 'PEV_ID'
      Origin = 'PEV_ID'
    end
    object fdqryPedidoVendaEspelhoPRD_GRUPO: TIntegerField
      FieldName = 'PRD_GRUPO'
      Origin = 'PRD_GRUPO'
    end
    object fdqryPedidoVendaEspelhoPRD_LOCAL: TStringField
      FieldName = 'PRD_LOCAL'
      Origin = 'PRD_LOCAL'
      Size = 30
    end
    object fdqryPedidoVendaEspelhoPEVI_PRODUTO: TStringField
      FieldName = 'PEVI_PRODUTO'
      Origin = 'PEVI_PRODUTO'
      Size = 23
    end
    object fdqryPedidoVendaEspelhoPEVI_UN_VENDA: TStringField
      FieldName = 'PEVI_UN_VENDA'
      Origin = 'PEVI_UN_VENDA'
      Size = 3
    end
    object fdqryPedidoVendaEspelhoPEVI_DESCRICAO: TStringField
      FieldName = 'PEVI_DESCRICAO'
      Origin = 'PEVI_DESCRICAO'
      Size = 183
    end
    object fdqryPedidoVendaEspelhoQUANTIDADE: TFMTBCDField
      FieldName = 'QUANTIDADE'
      Origin = 'QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryPedidoVendaEspelhoPEVI_OBSERVACAO: TStringField
      FieldName = 'PEVI_OBSERVACAO'
      Origin = 'PEVI_OBSERVACAO'
      Size = 2000
    end
    object fdqryPedidoVendaEspelhoCLI_RSOCIAL_NOME: TStringField
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 114
    end
    object fdqryPedidoVendaEspelhoEND_ENDERECO: TStringField
      FieldName = 'END_ENDERECO'
      Origin = 'END_ENDERECO'
      Size = 100
    end
    object fdqryPedidoVendaEspelhoEND_NUMERO: TStringField
      FieldName = 'END_NUMERO'
      Origin = 'END_NUMERO'
      Size = 10
    end
    object fdqryPedidoVendaEspelhoEND_COMPLEMENTO: TStringField
      FieldName = 'END_COMPLEMENTO'
      Origin = 'END_COMPLEMENTO'
    end
    object fdqryPedidoVendaEspelhoEND_BAIRRO: TStringField
      FieldName = 'END_BAIRRO'
      Origin = 'END_BAIRRO'
      Size = 50
    end
    object fdqryPedidoVendaEspelhoEND_CEP: TStringField
      FieldName = 'END_CEP'
      Origin = 'END_CEP'
      Size = 10
    end
    object fdqryPedidoVendaEspelhoCID_NOME: TStringField
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      Size = 80
    end
    object fdqryPedidoVendaEspelhoEST_SIGLA: TStringField
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      Size = 2
    end
  end
  object frxdbPedidoEspelho: TfrxDBDataset
    UserName = 'ResumoPedidoEspelho'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PEV_ID=PEV_ID'
      'PRD_GRUPO=PRD_GRUPO'
      'PRD_LOCAL=PRD_LOCAL'
      'PEVI_PRODUTO=PEVI_PRODUTO'
      'PEVI_UN_VENDA=PEVI_UN_VENDA'
      'PEVI_DESCRICAO=PEVI_DESCRICAO'
      'QUANTIDADE=QUANTIDADE'
      'PEVI_OBSERVACAO=PEVI_OBSERVACAO'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'END_ENDERECO=END_ENDERECO'
      'END_NUMERO=END_NUMERO'
      'END_COMPLEMENTO=END_COMPLEMENTO'
      'END_BAIRRO=END_BAIRRO'
      'END_CEP=END_CEP'
      'CID_NOME=CID_NOME'
      'EST_SIGLA=EST_SIGLA')
    DataSet = fdqryPedidoVendaEspelho
    BCDToCurrency = False
    DataSetOptions = []
    Left = 640
    Top = 796
  end
  object frxEtiquetaGrade: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42970.689604062500000000
    ReportOptions.LastChange = 43789.681956493060000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'begin'
      ''
      'end.')
    Left = 1034
    Top = 844
    Datasets = <
      item
        DataSet = frxdbdtstEtiqueta
        DataSetName = 'frxDBDatasetEtiqueta'
      end>
    Variables = <
      item
        Name = ' New Category1'
        Value = Null
      end
      item
        Name = 'vNomeEmpresa'
        Value = Null
      end
      item
        Name = 'vLogoMarca'
        Value = Null
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelEtiquetaGrade: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 3.000000000000000000
      RightMargin = 3.000000000000000000
      TopMargin = 13.000000000000000000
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
        Height = 192.755905510000000000
        Top = 18.897650000000000000
        Width = 771.024120000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        Columns = 2
        ColumnWidth = 415.748031496063000000
        DataSet = frxdbdtstEtiqueta
        DataSetName = 'frxDBDatasetEtiqueta'
        RowCount = 0
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 25.779530000000000000
          Width = 359.590600000000000000
          Height = 167.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 5.401577240000000000
          Top = 41.503927240000000000
          Width = 310.252010000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 15995723
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 5.401577240000000000
          Top = 60.503927240000000000
          Width = 49.267780000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            'Cliente:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 55.401577240000000000
          Top = 60.503927240000000000
          Width = 306.275819999999900000
          Height = 18.897650000000000000
          DataField = 'ETQ_CLIENTE'
          DataSet = frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."ETQ_CLIENTE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 5.401577240000000000
          Top = 112.503927240000000000
          Width = 49.267780000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Produto:')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 55.401577240000000000
          Top = 112.503927240000000000
          Width = 308.023809999999900000
          Height = 18.897650000000000000
          DataField = 'ETQ_PRODUTO'
          DataSet = frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."ETQ_PRODUTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 5.401577240000000000
          Top = 131.503927240000000000
          Width = 49.267780000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Tecido:')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 55.401577240000000000
          Top = 131.503927240000000000
          Width = 179.519790000000000000
          Height = 18.897650000000000000
          DataField = 'ETQ_GRADE'
          DataSet = frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."ETQ_GRADE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 5.401577240000000000
          Top = 150.503927240000000000
          Width = 49.267780000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Pedido:')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 55.401577240000000000
          Top = 150.503927240000000000
          Width = 73.464750000000000000
          Height = 18.897650000000000000
          DataField = 'ETQ_PEDIDO'
          DataSet = frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."ETQ_PEDIDO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 239.732437240000000000
          Top = 131.503927240000000000
          Width = 49.267780000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vol.:')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 289.732437240000000000
          Top = 131.503927240000000000
          Width = 52.787570000000000000
          Height = 18.897650000000000000
          DataField = 'ETQ_VOLUME'
          DataSet = frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."ETQ_VOLUME"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 5.401577240000000000
          Top = 79.472480000000000000
          Width = 49.267780000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            'Cidade:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 55.401577240000000000
          Top = 79.472480000000000000
          Width = 306.275819999999900000
          Height = 18.897650000000000000
          DataSet = frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."ETQ_CIDADE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 240.299320000000000000
          Top = 150.503927240000000000
          Width = 49.267780000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'OC:')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 289.299320000000000000
          Top = 150.503927240000000000
          Width = 73.464750000000000000
          Height = 18.897650000000000000
          DataField = 'ETQ_CARGA'
          DataSet = frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."ETQ_CARGA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
    end
  end
  object frxEtiquetaGrade100x80: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42970.689604062500000000
    ReportOptions.LastChange = 45049.626640162040000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'begin'
      ''
      'end.')
    Left = 843
    Top = 844
    Datasets = <
      item
        DataSet = frxdbdtstEtiqueta
        DataSetName = 'frxDBDatasetEtiqueta'
      end>
    Variables = <
      item
        Name = ' New Category1'
        Value = Null
      end
      item
        Name = 'vNomeEmpresa'
        Value = Null
      end
      item
        Name = 'vLogoMarca'
        Value = Null
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelEtiquetaGrade100x80: TfrxReportPage
      PaperWidth = 100.000000000000000000
      PaperHeight = 80.000000000000000000
      PaperSize = 256
      LeftMargin = 3.000000000000000000
      RightMargin = 3.000000000000000000
      TopMargin = 5.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 272.125976930000000000
        Top = 18.897650000000000000
        Width = 355.275820000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        AllowSplit = True
        Columns = 1
        ColumnWidth = 377.952755905512000000
        ColumnGap = 22.677165354330700000
        DataSet = frxdbdtstEtiqueta
        DataSetName = 'frxDBDatasetEtiqueta'
        RowCount = 0
        object Memo2: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 355.275820000000000000
          Height = 272.125976930000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 15995723
          Font.Height = -35
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 5.401577240000000000
          Top = 133.826771650000000000
          Width = 60.606370000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Produto:')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 66.401577240000000000
          Top = 133.826771650000000000
          Width = 281.567100000000000000
          Height = 60.472480000000000000
          DataField = 'ETQ_PRODUTO'
          DataSet = frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."ETQ_PRODUTO"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 5.401577240000000000
          Top = 195.622047240000000000
          Width = 60.606370000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Tecido:')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 66.401577240000000000
          Top = 195.622047240000000000
          Width = 281.567100000000000000
          Height = 26.456710000000000000
          DataField = 'ETQ_GRADE'
          DataSet = frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."ETQ_GRADE"]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 5.401577240000000000
          Top = 93.251973390000000000
          Width = 60.606370000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Pedido:')
          ParentFont = False
          WordWrap = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 66.401577240000000000
          Top = 93.251973390000000000
          Width = 99.921460000000000000
          Height = 34.015770000000000000
          DataField = 'ETQ_PEDIDO'
          DataSet = frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."ETQ_PEDIDO"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 228.511967240000000000
          Top = 93.251973390000000000
          Width = 49.267780000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vol.:')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 277.511967240000000000
          Top = 93.251973390000000000
          Width = 71.685220000000000000
          Height = 34.015770000000000000
          DataField = 'ETQ_VOLUME'
          DataSet = frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."ETQ_VOLUME"]')
          ParentFont = False
          WordWrap = False
        end
        object frxDBDatasetEtiquetaETQ_CLIENTE: TfrxMemoView
          AllowVectorExport = True
          Left = 5.401577240000000000
          Top = 47.031540000000000000
          Width = 343.937230000000000000
          Height = 41.574830000000000000
          DataField = 'ETQ_CLIENTE'
          DataSet = frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."ETQ_CLIENTE"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 5.401577240000000000
          Top = 233.417347240000000000
          Width = 60.606370000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Ped Cli:')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 66.401577240000000000
          Top = 233.417347240000000000
          Width = 281.567100000000000000
          Height = 26.456710000000000000
          DataField = 'ETQ_CARGA'
          DataSet = frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."ETQ_CARGA"]')
          ParentFont = False
          WordWrap = False
        end
      end
    end
  end
  object fdqryRel_Resumo_Sem_Grade: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    cast(0 as integer) as prd_grupo,'
      '    ('#39' SEM GRUPO'#39') as pgru_descricao,'
      '    tb_produto.prd_local,'
      '    tb_pedido_venda_item.pevi_produto,'
      '    tb_pedido_venda_item.pevi_un_venda,'
      '    tb_pedido_venda_item.pevi_descricao,'
      
        '    sum(tb_pedido_venda_item_grade.pevg_quantidade) as Quantidad' +
        'e,'
      '    '#39#39' as pevi_observacao'
      'from tb_pedido_venda_item'
      
        '   left outer join tb_pedido_venda on (tb_pedido_venda_item.pevi' +
        '_empresa = tb_pedido_venda.pev_empresa) and (tb_pedido_venda_ite' +
        'm.pevi_pedido_venda = tb_pedido_venda.pev_id)'
      
        '   left outer join tb_produto on (tb_pedido_venda_item.pevi_empr' +
        'esa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_pro' +
        'duto = tb_produto.prd_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_marca = tb_p' +
        'rod_marca.pmar_id)'
      
        '   left outer join tb_prod_grupo on  (tb_produto.prd_grupo = tb_' +
        'prod_grupo.pgru_id)'
      
        '   left outer join tb_pedido_venda_item_grade on (tb_pedido_vend' +
        'a_item.pevi_empresa = tb_pedido_venda_item_grade.pevg_empresa) a' +
        'nd (tb_pedido_venda_item.pevi_pedido_venda = tb_pedido_venda_ite' +
        'm_grade.pevg_pedido_venda) and (tb_pedido_venda_item.pevi_sequen' +
        'cia = tb_pedido_venda_item_grade.pevg_pedido_venda_item)'
      
        '   left outer join tb_grade on (tb_pedido_venda_item_grade.pevg_' +
        'grade = tb_grade.gra_id)'
      'where '
      '   ('
      '      (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)'
      '   and'
      '      (coalesce(tb_pedido_venda.pev_sel_impressao, '#39'N'#39') = '#39'S'#39')'
      '   )'
      '   group by'
      '            tb_produto.prd_grupo,'
      '            tb_prod_grupo.pgru_descricao,'
      '            tb_produto.prd_local,'
      '            pevi_produto,'
      '            pevi_un_venda,'
      '            pevi_descricao,'
      '            pevi_observacao'
      '   order by tb_prod_grupo.pgru_descricao, pevi_descricao')
    Left = 264
    Top = 808
    ParamData = <
      item
        Name = 'PEVI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryRel_Resumo_Sem_GradePRD_GRUPO: TIntegerField
      FieldName = 'PRD_GRUPO'
      Origin = 'PRD_GRUPO'
      Required = True
    end
    object fdqryRel_Resumo_Sem_GradePGRU_DESCRICAO: TStringField
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      Required = True
      FixedChar = True
      Size = 10
    end
    object fdqryRel_Resumo_Sem_GradePRD_LOCAL: TStringField
      FieldName = 'PRD_LOCAL'
      Origin = 'PRD_LOCAL'
      Size = 30
    end
    object fdqryRel_Resumo_Sem_GradePEVI_PRODUTO: TIntegerField
      FieldName = 'PEVI_PRODUTO'
      Origin = 'PEVI_PRODUTO'
    end
    object fdqryRel_Resumo_Sem_GradePEVI_UN_VENDA: TStringField
      FieldName = 'PEVI_UN_VENDA'
      Origin = 'PEVI_UN_VENDA'
      Size = 3
    end
    object fdqryRel_Resumo_Sem_GradePEVI_DESCRICAO: TStringField
      FieldName = 'PEVI_DESCRICAO'
      Origin = 'PEVI_DESCRICAO'
      Size = 100
    end
    object fdqryRel_Resumo_Sem_GradeQUANTIDADE: TFMTBCDField
      FieldName = 'QUANTIDADE'
      Origin = 'QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryRel_Resumo_Sem_GradePEVI_OBSERVACAO: TStringField
      FieldName = 'PEVI_OBSERVACAO'
      Origin = 'PEVI_OBSERVACAO'
      Required = True
      FixedChar = True
      Size = 0
    end
  end
  object frxdbResumoSemGrade: TfrxDBDataset
    UserName = 'ResumoSemGrade'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PRD_GRUPO=PRD_GRUPO'
      'PGRU_DESCRICAO=PGRU_DESCRICAO'
      'PRD_LOCAL=PRD_LOCAL'
      'PEVI_PRODUTO=PEVI_PRODUTO'
      'PEVI_UN_VENDA=PEVI_UN_VENDA'
      'PEVI_DESCRICAO=PEVI_DESCRICAO'
      'QUANTIDADE=QUANTIDADE'
      'PEVI_OBSERVACAO=PEVI_OBSERVACAO')
    DataSet = fdqryRel_Resumo_Sem_Grade
    BCDToCurrency = False
    DataSetOptions = []
    Left = 259
    Top = 861
  end
end
