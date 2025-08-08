object DMPedidoVenda: TDMPedidoVenda
  OldCreateOrder = False
  Height = 673
  Width = 1319
  object fdtrnsPedidoVenda: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 88
    Top = 24
  end
  object fdqryLISTA_PEDIDO_VENDA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_pedido_venda.pev_empresa,'
      '    tb_pedido_venda.pev_id,'
      '    tb_pedido_venda.pev_natureza_operacao,'
      '    tb_pedido_venda.pev_dt_emissao,'
      '    tb_pedido_venda.pev_dt_cancelamento,'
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
      '    tb_pedido_venda.pev_saldo_flex,'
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
      '    tb_pedido_venda.pev_tipo_acrescimo,'
      '    tb_pedido_venda.pev_acrescimo,'
      '    tb_pedido_venda.pev_desp_acessoria,'
      '    tb_forma_pagto.fpg_descricao,'
      '    tb_vendedor.vdr_rsocial_nome,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_natureza_operacao.nop_descricao,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_regiao.reg_id, '
      '    tb_cidade.cid_nome,'
      '    tb_regiao.reg_descricao    '
      'from tb_pedido_venda'
      
        '   left outer join tb_cliente on (tb_pedido_venda.pev_empresa = ' +
        'tb_cliente.cli_empresa) and (tb_pedido_venda.pev_cliente = tb_cl' +
        'iente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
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
      
        '   left outer join tb_nota_fiscal on (tb_pedido_venda.pev_empres' +
        'a = tb_nota_fiscal.nf_empresa) and (tb_pedido_venda.pev_nota_fis' +
        'cal = tb_nota_fiscal.nf_id)'
      'where '
      '   ('
      '      (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '   and '
      '      (tb_pedido_venda.pev_status in ('#39'A'#39', '#39'O'#39'))'
      '   and '
      '      (coalesce(tb_pedido_venda.pev_origem, '#39'NFE'#39') <> '#39'NFCE'#39')'
      '   )'
      'order by tb_pedido_venda.pev_id desc')
    Left = 88
    Top = 75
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
      '    tb_pedido_venda.pev_dt_emissao,'
      '    tb_pedido_venda.pev_dt_cancelamento,'
      '    tb_pedido_venda.pev_cliente,'
      '    tb_pedido_venda.pev_vendedor,'
      '    tb_pedido_venda.pev_observacao,'
      '    tb_pedido_venda.pev_dt_lancamento,'
      '    tb_pedido_venda.pev_usuario,'
      '    tb_pedido_venda.pev_sub_total,'
      '    tb_pedido_venda.pev_saldo_flex,'
      '    tb_pedido_venda.pev_valor_total,'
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
      '    tb_pedido_venda.pev_origem,'
      '    tb_pedido_venda.pev_id_origem,'
      '    tb_pedido_venda.pev_importado'
      'from tb_pedido_venda'
      'where '
      '   ('
      '      (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '   and '
      '      (tb_pedido_venda.pev_id = :pev_id)'
      '   )')
    Left = 275
    Top = 22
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
    object fdqryTB_PEDIDO_VENDAPEV_EMPRESA: TIntegerField
      FieldName = 'PEV_EMPRESA'
      Origin = 'PEV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PEDIDO_VENDAPEV_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PEV_ID'
      Origin = 'PEV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PEDIDO_VENDAPEV_DT_EMISSAO: TDateField
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'PEV_DT_EMISSAO'
      Origin = 'PEV_DT_EMISSAO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'PEV_CLIENTE'
      Origin = 'PEV_CLIENTE'
    end
    object fdqryTB_PEDIDO_VENDAPEV_VENDEDOR: TIntegerField
      DisplayLabel = 'Vendedor'
      FieldName = 'PEV_VENDEDOR'
      Origin = 'PEV_VENDEDOR'
    end
    object fdqryTB_PEDIDO_VENDAPEV_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'PEV_OBSERVACAO'
      Origin = 'PEV_OBSERVACAO'
      Size = 2000
    end
    object fdqryTB_PEDIDO_VENDAPEV_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'PEV_DT_LANCAMENTO'
      Origin = 'PEV_DT_LANCAMENTO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'PEV_USUARIO'
      Origin = 'PEV_USUARIO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'PEV_SUB_TOTAL'
      Origin = 'PEV_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'PEV_VALOR_TOTAL'
      Origin = 'PEV_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Total Desconto'
      FieldName = 'PEV_VALOR_DESCONTO'
      Origin = 'PEV_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Total Acr'#233'scimo'
      FieldName = 'PEV_VALOR_ACRESCIMO'
      Origin = 'PEV_VALOR_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PEV_STATUS'
      Origin = 'PEV_STATUS'
      Required = True
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO: TIntegerField
      DisplayLabel = 'Forma Pagto'
      FieldName = 'PEV_FORMA_PAGAMENTO'
      Origin = 'PEV_FORMA_PAGAMENTO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_QTDE_ITENS: TIntegerField
      DisplayLabel = 'Qtde Itens'
      FieldName = 'PEV_QTDE_ITENS'
      Origin = 'PEV_QTDE_ITENS'
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_COMISSAO: TBCDField
      DisplayLabel = 'Valor Comiss'#227'o'
      FieldName = 'PEV_VALOR_COMISSAO'
      Origin = 'PEV_VALOR_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_COD_PED_CLIENTE: TStringField
      DisplayLabel = 'C'#243'd.Ped. Cliente'
      FieldName = 'PEV_COD_PED_CLIENTE'
      Origin = 'PEV_COD_PED_CLIENTE'
    end
    object fdqryTB_PEDIDO_VENDAPEV_COD_PED_VENDEDOR: TStringField
      DisplayLabel = 'C'#243'd.Ped. Vendedor'
      FieldName = 'PEV_COD_PED_VENDEDOR'
      Origin = 'PEV_COD_PED_VENDEDOR'
    end
    object fdqryTB_PEDIDO_VENDAPEV_DT_FATURAMENTO: TDateField
      DisplayLabel = 'Data Faturamento'
      FieldName = 'PEV_DT_FATURAMENTO'
      Origin = 'PEV_DT_FATURAMENTO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_DT_ENTREGA: TDateField
      DisplayLabel = 'Data Entrega'
      FieldName = 'PEV_DT_ENTREGA'
      Origin = 'PEV_DT_ENTREGA'
    end
    object fdqryTB_PEDIDO_VENDAPEV_AJUSTE: TBCDField
      DisplayLabel = 'Ajuste (%)'
      FieldName = 'PEV_AJUSTE'
      Origin = 'PEV_AJUSTE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_COMISSAO: TBCDField
      DisplayLabel = 'Comiss'#227'o (%)'
      FieldName = 'PEV_COMISSAO'
      Origin = 'PEV_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_TIPO_FRETE: TIntegerField
      DisplayLabel = 'Tipo Frete'
      FieldName = 'PEV_TIPO_FRETE'
      Origin = 'PEV_TIPO_FRETE'
    end
    object fdqryTB_PEDIDO_VENDAPEV_TRANSPORTADOR: TIntegerField
      DisplayLabel = 'Transportador'
      FieldName = 'PEV_TRANSPORTADOR'
      Origin = 'PEV_TRANSPORTADOR'
    end
    object fdqryTB_PEDIDO_VENDAPEV_MENSAGEM_ALERTA: TBlobField
      DisplayLabel = 'Mensagem Alerta'
      FieldName = 'PEV_MENSAGEM_ALERTA'
      Origin = 'PEV_MENSAGEM_ALERTA'
    end
    object fdqryTB_PEDIDO_VENDAPEV_LIMITE_CREDITO: TBCDField
      DisplayLabel = 'Limite de Cr'#233'dito'
      FieldName = 'PEV_LIMITE_CREDITO'
      Origin = 'PEV_LIMITE_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_LIMITE_DISPONIVEL: TBCDField
      DisplayLabel = 'Limite Dispon'#237'vel'
      FieldName = 'PEV_LIMITE_DISPONIVEL'
      Origin = 'PEV_LIMITE_DISPONIVEL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_LIMITE_UTILIZADO: TBCDField
      DisplayLabel = 'Limite Utilizado'
      FieldName = 'PEV_LIMITE_UTILIZADO'
      Origin = 'PEV_LIMITE_UTILIZADO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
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
    object fdqryTB_PEDIDO_VENDAPEV_DT_SAIDA: TDateField
      DisplayLabel = 'Data Sa'#237'da'
      FieldName = 'PEV_DT_SAIDA'
      Origin = 'PEV_DT_SAIDA'
    end
    object fdqryTB_PEDIDO_VENDAFC_VALOR_RECEBER_RESTANTE: TFloatField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_RECEBER_RESTANTE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
    end
    object fdqryTB_PEDIDO_VENDAPEV_TOTAL_NOTA: TBCDField
      DisplayLabel = 'Total Nota'
      FieldName = 'PEV_TOTAL_NOTA'
      Origin = 'PEV_TOTAL_NOTA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL: TIntegerField
      DisplayLabel = 'Nota Fiscal'
      FieldName = 'PEV_NOTA_FISCAL'
      Origin = 'PEV_NOTA_FISCAL'
    end
    object fdqryTB_PEDIDO_VENDAPEV_RECEPCAO_PEDIDO: TIntegerField
      DisplayLabel = 'Rec. Pedido'
      FieldName = 'PEV_RECEPCAO_PEDIDO'
      Origin = 'PEV_RECEPCAO_PEDIDO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_VOLUME: TIntegerField
      DisplayLabel = 'Volume'
      FieldName = 'PEV_VOLUME'
      Origin = 'PEV_VOLUME'
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBER_AVISTA: TBCDField
      DisplayLabel = 'Valor Receber '#224' Vista'
      FieldName = 'PEV_VALOR_RECEBER_AVISTA'
      Origin = 'PEV_VALOR_RECEBER_AVISTA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBER_APRAZO: TBCDField
      DisplayLabel = 'Valor Receber '#224' Prazo'
      FieldName = 'PEV_VALOR_RECEBER_APRAZO'
      Origin = 'PEV_VALOR_RECEBER_APRAZO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_DINHEIRO: TBCDField
      DisplayLabel = 'Valor Recebido Dinheiro'
      FieldName = 'PEV_VALOR_RECEBIDO_DINHEIRO'
      Origin = 'PEV_VALOR_RECEBIDO_DINHEIRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CARTAO: TBCDField
      DisplayLabel = 'Valor Recebido Cart'#227'o'
      FieldName = 'PEV_VALOR_RECEBIDO_CARTAO'
      Origin = 'PEV_VALOR_RECEBIDO_CARTAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CHEQUE: TBCDField
      DisplayLabel = 'Valor Recebido Cheque'
      FieldName = 'PEV_VALOR_RECEBIDO_CHEQUE'
      Origin = 'PEV_VALOR_RECEBIDO_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CREDITO: TBCDField
      DisplayLabel = 'Valor Recebido Cr'#233'dito'
      FieldName = 'PEV_VALOR_RECEBIDO_CREDITO'
      Origin = 'PEV_VALOR_RECEBIDO_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL_RECEBIDO: TBCDField
      DisplayLabel = 'Valor Total Recebido'
      FieldName = 'PEV_VALOR_TOTAL_RECEBIDO'
      Origin = 'PEV_VALOR_TOTAL_RECEBIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_NATUREZA_OPERACAO: TIntegerField
      DisplayLabel = 'Natureza Opera'#231#227'o'
      FieldName = 'PEV_NATUREZA_OPERACAO'
      Origin = 'PEV_NATUREZA_OPERACAO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_IMPOSTO: TBCDField
      DisplayLabel = 'Valor Imposto'
      FieldName = 'PEV_VALOR_IMPOSTO'
      Origin = 'PEV_VALOR_IMPOSTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_TABELA_PRECO: TIntegerField
      FieldName = 'PEV_TABELA_PRECO'
      Origin = 'PEV_TABELA_PRECO'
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
    object fdqryTB_PEDIDO_VENDAPEV_PESO_BRUTO: TBCDField
      FieldName = 'PEV_PESO_BRUTO'
      Origin = 'PEV_PESO_BRUTO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_PESO_LIQUIDO: TBCDField
      FieldName = 'PEV_PESO_LIQUIDO'
      Origin = 'PEV_PESO_LIQUIDO'
      DisplayFormat = ',0.00'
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
      DisplayLabel = 'Carga'
      FieldName = 'PEV_CARGA'
      Origin = 'PEV_CARGA'
    end
    object fdqryTB_PEDIDO_VENDAPEV_PLACA: TStringField
      DisplayLabel = 'Placa'
      FieldName = 'PEV_PLACA'
      Origin = 'PEV_PLACA'
      Size = 8
    end
    object fdqryTB_PEDIDO_VENDAPEV_PLACA_UF: TStringField
      DisplayLabel = 'Placa UF'
      FieldName = 'PEV_PLACA_UF'
      Origin = 'PEV_PLACA_UF'
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAFC_METRAGEM_CUBICA: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_METRAGEM_CUBICA'
    end
    object fdqryTB_PEDIDO_VENDAPEV_METRAGEM_CUBICA: TBCDField
      DisplayLabel = 'Metragem C'#250'bica'
      FieldName = 'PEV_METRAGEM_CUBICA'
      Origin = 'PEV_METRAGEM_CUBICA'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_DESTACAR_TRANSP: TStringField
      DisplayLabel = 'Dest. Transp.'
      FieldName = 'PEV_DESTACAR_TRANSP'
      Origin = 'PEV_DESTACAR_TRANSP'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_CAIXA: TIntegerField
      DisplayLabel = 'Caixa'
      FieldName = 'PEV_CAIXA'
      Origin = 'PEV_CAIXA'
    end
    object fdqryTB_PEDIDO_VENDAPEV_USUARIO_LIBERACAO: TIntegerField
      DisplayLabel = 'Usu'#225'rio Libera'#231#227'o'
      FieldName = 'PEV_USUARIO_LIBERACAO'
      Origin = 'PEV_USUARIO_LIBERACAO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_ORDEM_SERVICO: TIntegerField
      DisplayLabel = 'Ordem Servi'#231'o'
      FieldName = 'PEV_ORDEM_SERVICO'
      Origin = 'PEV_ORDEM_SERVICO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_DT_LIBERACAO: TSQLTimeStampField
      DisplayLabel = 'Data e Hora Libera'#231#227'o'
      FieldName = 'PEV_DT_LIBERACAO'
      Origin = 'PEV_DT_LIBERACAO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_SENHA_LIBERACAO: TIntegerField
      DisplayLabel = 'Id Senha Libera'#231#227'o'
      FieldName = 'PEV_SENHA_LIBERACAO'
      Origin = 'PEV_SENHA_LIBERACAO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_DT_CANCELAMENTO: TDateField
      DisplayLabel = 'Dt. Cancelamento'
      FieldName = 'PEV_DT_CANCELAMENTO'
      Origin = 'PEV_DT_CANCELAMENTO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_DESP_ACESSORIA: TBCDField
      DisplayLabel = 'Despesas Acess'#243'rias'
      FieldName = 'PEV_DESP_ACESSORIA'
      Origin = 'PEV_DESP_ACESSORIA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAFC_TOTAL_RECEBER: TCurrencyField
      DisplayLabel = 'Total '#224' Receber'
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_RECEBER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_PEDIDO_VENDAPEV_TIPO_ACRESCIMO: TStringField
      DisplayLabel = 'Tipo de Acr'#233'scimo'
      FieldName = 'PEV_TIPO_ACRESCIMO'
      Origin = 'PEV_TIPO_ACRESCIMO'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_ACRESCIMO: TBCDField
      DisplayLabel = 'Acr'#233'scimo'
      FieldName = 'PEV_ACRESCIMO'
      Origin = 'PEV_ACRESCIMO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_CUSTO_MEDIO: TBCDField
      DisplayLabel = 'Custo M'#233'dio'
      FieldName = 'PEV_VALOR_CUSTO_MEDIO'
      Origin = 'PEV_VALOR_CUSTO_MEDIO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAFC_SALDO_FLEX: TCurrencyField
      DisplayLabel = 'Saldo Flex'
      FieldKind = fkInternalCalc
      FieldName = 'FC_SALDO_FLEX'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_PEDIDO_VENDAPEV_SALDO_FLEX: TBCDField
      DisplayLabel = 'Saldo Flex'
      FieldName = 'PEV_SALDO_FLEX'
      Origin = 'PEV_SALDO_FLEX'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_PRECO_VENDA_CUSTO: TStringField
      DisplayLabel = 'Pre'#231'o Venda ou Custo'
      FieldName = 'PEV_PRECO_VENDA_CUSTO'
      Origin = 'PEV_PRECO_VENDA_CUSTO'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_RNTRC: TStringField
      DisplayLabel = 'RNTRC'
      FieldName = 'PEV_RNTRC'
      Origin = 'PEV_RNTRC'
    end
    object fdqryTB_PEDIDO_VENDAPEV_ORIGEM: TStringField
      FieldName = 'PEV_ORIGEM'
      Origin = 'PEV_ORIGEM'
    end
    object fdqryTB_PEDIDO_VENDAFC_VALOR_FALTA: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_FALTA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_PEDIDO_VENDAFC_VALOR_TROCO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_TROCO'
    end
    object fdqryTB_PEDIDO_VENDAFC_TOTAL_PAGO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_PAGO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_ID_ORIGEM: TIntegerField
      FieldName = 'PEV_ID_ORIGEM'
      Origin = 'PEV_ID_ORIGEM'
    end
    object fdqryTB_PEDIDO_VENDAPEV_IMPORTADO: TStringField
      FieldName = 'PEV_IMPORTADO'
      Origin = 'PEV_IMPORTADO'
      Size = 1
    end
  end
  object dsLISTA_PEDIDO_VENDA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PEDIDO_VENDA
    Left = 88
    Top = 121
  end
  object dsTB_PEDIDO_VENDA: TDataSource
    DataSet = fdqryTB_PEDIDO_VENDA
    Left = 275
    Top = 68
  end
  object fdqryLISTA_PEDIDO_VENDA_ITEM: TFDQuery
    OnCalcFields = fdqryLISTA_PEDIDO_VENDA_ITEMCalcFields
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
      '    tb_pedido_venda_item.pevi_unitario_flex,'
      '    tb_pedido_venda_item.pevi_total_flex,'
      '    tb_pedido_venda_item.pevi_saldo_flex,'
      '    tb_pedido_venda_item.pevi_selecionado,'
      '    tb_pedido_venda_item.pevi_peso_bruto,'
      '    tb_pedido_venda_item.pevi_peso_liquido,'
      '    tb_pedido_venda_item.pevi_metragem, '
      '    tb_pedido_venda_item.pevi_desp_acessoria,'
      '    tb_prod_marca.pmar_descricao,'
      '    tb_prod_grupo.pgru_descricao,'
      
        '    (tb_produto.prd_estoque - cast(tb_pedido_venda_item.pevi_qtd' +
        'e_estoque as numeric(15, 4))) as estoque_reservado, '
      '    tb_produto.prd_estoque as estoque_produto,'
      '    tb_produto.prd_estoque_nf as estoque_nf,'
      '    tb_pedido_venda_item.pevi_status,'
      '    tb_pedido_venda_item.pevi_cod_digitado'
      'from tb_pedido_venda_item'
      
        '   left outer join tb_produto on (tb_pedido_venda_item.pevi_empr' +
        'esa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_pro' +
        'duto = tb_produto.prd_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_empresa = tb' +
        '_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_ma' +
        'rca.pmar_id)'
      
        '   left outer join tb_prod_grupo on (tb_produto.prd_empresa = tb' +
        '_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_gr' +
        'upo.pgru_id)'
      
        '   left outer join tb_grade on (tb_pedido_venda_item.pevi_empres' +
        'a = tb_grade.gra_empresa) and (tb_pedido_venda_item.pevi_grade =' +
        ' tb_grade.gra_id)'
      'where '
      '  ('
      '      (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)'
      '   and '
      
        '      (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_ven' +
        'da)'
      '   )'
      'order by tb_pedido_venda_item.pevi_sequencia desc')
    Left = 88
    Top = 168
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
    object fdqryLISTA_PEDIDO_VENDA_ITEMGRA_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Grade'
      FieldName = 'GRA_DESCRICAO'
      Origin = 'GRA_DESCRICAO'
      Size = 80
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
      DisplayWidth = 4
      FieldName = 'PEVI_UN_VENDA'
      Origin = 'PEVI_UN_VENDA'
      Size = 4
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
      DisplayLabel = 'Valor Total'
      FieldName = 'PEVI_VALOR_TOTAL'
      Origin = 'PEVI_VALOR_TOTAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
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
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_GRADE: TIntegerField
      DisplayLabel = 'Grade'
      FieldName = 'PEVI_GRADE'
      Origin = 'PEVI_GRADE'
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
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PEVI_STATUS'
      Origin = 'PEVI_STATUS'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_COD_DIGITADO: TStringField
      DisplayLabel = 'C'#243'd. Digitado'
      FieldName = 'PEVI_COD_DIGITADO'
      Origin = 'PEVI_COD_DIGITADO'
    end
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
      '    tb_pedido_venda_item.pevi_un_venda,'
      '    tb_pedido_venda_item.pevi_valor_unitario,'
      '    tb_pedido_venda_item.pevi_tipo_desconto,'
      '    tb_pedido_venda_item.pevi_valor_desconto,'
      '    tb_pedido_venda_item.pevi_desc_rateado,'
      '    tb_pedido_venda_item.pevi_tipo_acrescimo,'
      '    tb_pedido_venda_item.pevi_valor_acrescimo,'
      '    tb_pedido_venda_item.pevi_acresc_rateado,'
      '    tb_pedido_venda_item.pevi_valor_frete,'
      '    tb_pedido_venda_item.pevi_valor_total,'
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
      '    tb_pedido_venda_item.pevi_metragem,'
      '    tb_pedido_venda_item.pevi_peso_bruto,'
      '    tb_pedido_venda_item.pevi_peso_liquido,'
      '    tb_pedido_venda_item.pevi_tabela_preco,'
      '    tb_pedido_venda_item.pevi_tipo_tabela_preco,'
      '    tb_pedido_venda_item.pevi_tabela_preco_desc_acre,'
      '    tb_pedido_venda_item.pevi_aplica_desconto,'
      '    tb_pedido_venda_item.pevi_observacao,'
      '    tb_pedido_venda_item.pevi_desp_acessoria,    '
      '    tb_pedido_venda_item.pevi_status,'
      '    tb_pedido_venda_item.pevi_cod_digitado'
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
    Left = 275
    Top = 115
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
      DisplayWidth = 4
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
      DisplayLabel = 'Valor Total'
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
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_UNITARIO_FLEX: TBCDField
      DisplayLabel = 'Unit'#225'rio Flex'
      FieldName = 'PEVI_UNITARIO_FLEX'
      Origin = 'PEVI_UNITARIO_FLEX'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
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
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_STATUS: TStringField
      FieldName = 'PEVI_STATUS'
      Origin = 'PEVI_STATUS'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDA_ITEMPEVI_COD_DIGITADO: TStringField
      FieldName = 'PEVI_COD_DIGITADO'
      Origin = 'PEVI_COD_DIGITADO'
    end
  end
  object dsLISTA_PEDIDO_VENDA_ITEM: TDataSource
    DataSet = fdqryLISTA_PEDIDO_VENDA_ITEM
    Left = 87
    Top = 216
  end
  object dsTB_PEDIDO_VENDA_ITEM: TDataSource
    DataSet = fdqryTB_PEDIDO_VENDA_ITEM
    Left = 283
    Top = 163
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
    Left = 451
    Top = 75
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
    Left = 451
    Top = 121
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
    Left = 451
    Top = 168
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
    Left = 451
    Top = 216
  end
  object rdprntPedido: TRDprint
    ImpressoraPersonalizada.NomeImpressora = 'Modelo Personalizado - (Epson)'
    ImpressoraPersonalizada.AvancaOitavos = '27 48'
    ImpressoraPersonalizada.AvancaSextos = '27 50'
    ImpressoraPersonalizada.SaltoPagina = '12'
    ImpressoraPersonalizada.TamanhoPagina = '27 67 66'
    ImpressoraPersonalizada.Negrito = '27 69'
    ImpressoraPersonalizada.Italico = '27 52'
    ImpressoraPersonalizada.Sublinhado = '27 45 49'
    ImpressoraPersonalizada.Expandido = '27 14'
    ImpressoraPersonalizada.Normal10 = '18 27 80'
    ImpressoraPersonalizada.Comprimir12 = '18 27 77'
    ImpressoraPersonalizada.Comprimir17 = '27 80 27 15'
    ImpressoraPersonalizada.Comprimir20 = '27 77 27 15'
    ImpressoraPersonalizada.Reset = '27 80 18 20 27 53 27 70 27 45 48'
    ImpressoraPersonalizada.Inicializar = '27 64'
    OpcoesPreview.PaginaZebrada = True
    OpcoesPreview.Remalina = False
    OpcoesPreview.CaptionPreview = 'Impress'#227'o de Romaneio'
    OpcoesPreview.PreviewZoom = -1
    OpcoesPreview.CorPapelPreview = clWhite
    OpcoesPreview.CorLetraPreview = clBlack
    OpcoesPreview.Preview = True
    OpcoesPreview.BotaoSetup = Ativo
    OpcoesPreview.BotaoImprimir = Ativo
    OpcoesPreview.BotaoGravar = Ativo
    OpcoesPreview.BotaoLer = Ativo
    OpcoesPreview.BotaoProcurar = Ativo
    OpcoesPreview.BotaoPDF = Ativo
    OpcoesPreview.BotaoEMAIL = Ativo
    Margens.Left = 10
    Margens.Right = 10
    Margens.Top = 10
    Margens.Bottom = 10
    Autor = Deltress
    RegistroUsuario.NomeRegistro = 'PARMASOFT LTDA'
    RegistroUsuario.SerieProduto = 'SITE-0216/02017'
    RegistroUsuario.AutorizacaoKey = '5HU0-11WS-U4HH-XZSX-FGI3'
    About = 'RDprint 6.0 - Registrado'
    Acentuacao = Transliterate
    CaptionSetup = 'Impress'#227'o de Romaneio'
    TitulodoRelatorio = 'Impress'#227'o de Romaneio'
    UsaGerenciadorImpr = True
    CorForm = clBtnFace
    CorFonte = clBlack
    Impressora = Epson
    Mapeamento.Strings = (
      '//--- Grafico Compativel com Windows/USB ---//'
      '//'
      'GRAFICO=GRAFICO'
      'HP=GRAFICO'
      'DESKJET=GRAFICO'
      'LASERJET=GRAFICO'
      'INKJET=GRAFICO'
      'STYLUS=GRAFICO'
      'EPL=GRAFICO'
      'USB=GRAFICO'
      '//'
      '//--- Linha Epson Matricial 9 e 24 agulhas ---//'
      '//'
      'EPSON=EPSON'
      'GENERIC=EPSON'
      'TEXT=EPSON'
      'LX-300=EPSON'
      'LX-810=EPSON'
      'FX-2170=EPSON'
      'FX-1170=EPSON'
      'LQ-1170=EPSON'
      'LQ-2170=EPSON'
      'OKIDATA=EPSON'
      '//'
      '//--- Rima e Emilia ---//'
      '//'
      'RIMA=RIMA'
      'EMILIA=RIMA'
      '//'
      '//--- Linha HP/Xerox padr'#227'o PCL ---//'
      '//'
      'PCL=HP'
      '//'
      '//--- Impressoras 40 Colunas ---//'
      '//'
      'DARUMA=BOBINA'
      'SIGTRON=BOBINA'
      'SWEDA=BOBINA'
      'BEMATECH=BOBINA')
    MostrarProgresso = True
    TamanhoQteLinhas = 33
    TamanhoQteColunas = 96
    TamanhoQteLPP = Seis
    NumerodeCopias = 1
    FonteTamanhoPadrao = S12cpp
    FonteEstiloPadrao = []
    Orientacao = poPortrait
    FonteGrafica = sCourierNew
    ReduzParaCaber = True
    OnNewPage = rdprntPedidoNewPage
    Left = 88
    Top = 556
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
      
        '   left outer join tb_forma_pagto on (tb_pedido_venda.pev_empres' +
        'a = tb_forma_pagto.fpg_empresa) and (tb_pedido_venda.pev_forma_p' +
        'agamento = tb_forma_pagto.fpg_id)'
      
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
      
        '   left outer join tb_natureza_operacao on (tb_pedido_venda.pev_' +
        'natureza_operacao = tb_natureza_operacao.nop_id) and (tb_pedido_' +
        'venda.pev_empresa = tb_natureza_operacao.nop_empresa)'
      'where '
      ''
      '   ('
      '      (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '   and '
      
        '      (tb_pedido_venda.pev_id between :pev_id_inicio and :pev_id' +
        '_fim)'
      '   )'
      'order by tb_pedido_venda.pev_id')
    Left = 275
    Top = 211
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
  object fdqryIMPRIME_PEDIDO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_pedido_venda_item.pevi_empresa,'
      '    tb_pedido_venda_item.pevi_pedido_venda,'
      '    tb_pedido_venda_item.pevi_sequencia,'
      '    tb_pedido_venda_item.pevi_produto,'
      '    tb_pedido_venda_item.pevi_quantidade,'
      '    tb_pedido_venda_item.pevi_valor_unitario,'
      '    tb_pedido_venda_item.pevi_valor_desconto,'
      '    tb_pedido_venda_item.pevi_valor_acrescimo,'
      '    tb_pedido_venda_item.pevi_sub_total,'
      '    tb_pedido_venda_item.pevi_valor_total,'
      '    tb_pedido_venda_item.pevi_descricao,'
      '    tb_pedido_venda_item.pevi_observacao,'
      '    tb_produto.prd_descricao,'
      '    tb_prod_marca.pmar_descricao,'
      '    tb_prod_grupo.pgru_descricao'
      'from tb_pedido_venda_item'
      
        '   left outer join tb_produto on (tb_pedido_venda_item.pevi_prod' +
        'uto = tb_produto.prd_id) and (tb_pedido_venda_item.pevi_empresa ' +
        '= tb_produto.prd_empresa)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_marca = tb_p' +
        'rod_marca.pmar_id) and (tb_produto.prd_empresa = tb_prod_marca.p' +
        'mar_empresa)'
      
        '   left outer join tb_prod_grupo on (tb_produto.prd_grupo = tb_p' +
        'rod_grupo.pgru_id) and (tb_produto.prd_empresa = tb_prod_grupo.p' +
        'gru_empresa)'
      'where '
      '   ('
      '      (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)'
      '   and '
      
        '      (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_ven' +
        'da)'
      '   )'
      'order by tb_prod_grupo.pgru_descricao, tb_produto.prd_descricao')
    Left = 275
    Top = 258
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
  end
  object dsPESQUISA_PEDIDO_VENDA: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_PEDIDO_VENDA
    Left = 88
    Top = 311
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
      '   )'
      'order by tb_pedido_venda.pev_id desc')
    Left = 88
    Top = 264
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
      'PEV_SALDO_FLEX=PEV_SALDO_FLEX')
    DataSet = fdqryIMPRIME_PEDIDO_VENDA
    BCDToCurrency = False
    Left = 608
    Top = 121
  end
  object frxrprtRELATORIO_PEDIDO: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 42597.706090046300000000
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
    Left = 608
    Top = 168
    Datasets = <
      item
        DataSet = frxdbdtstRELATORIO_PEDIDO
        DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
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
    object RelPedidosVenda: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 393.071120000000000000
        Width = 1046.929810000000000000
        object Memo4: TfrxMemoView
          Top = 1.000000000000000000
          Width = 638.740570000000000000
          Height = 15.118110236220500000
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
          Left = 971.339210000000100000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 15.118110236220500000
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
        Height = 18.897650000000000000
        Top = 226.771800000000000000
        Width = 1046.929810000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRELATORIO_PEDIDO
        DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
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
        object frxDBDatasetRELATORIO_PEDIDOPEV_DT_EMISSAO: TfrxMemoView
          Left = 49.149660000000000000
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
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PEDIDO."PEV_DT_EMISSAO"]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDOCLI_RSOCIAL_NOME: TfrxMemoView
          Left = 180.787570000000000000
          Top = 2.000000000000000000
          Width = 337.511811023622000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRELATORIO_PEDIDO
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetRELATORIO_PEDIDO."PEV_CLIENTE">] - [<frxDBDatasetR' +
              'ELATORIO_PEDIDO."CLI_RSOCIAL_NOME">]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDOPEV_SUB_TOTAL: TfrxMemoView
          Left = 692.811380000000000000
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PEDIDO."PEV_SUB_TOTAL"]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDOPEV_VALOR_TOTAL: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PEDIDO."PEV_VALOR_TOTAL"]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDOPEV_ID: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PEDIDO."PEV_ID"]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDOPEV_STATUS: TfrxMemoView
          Left = 107.606370000000000000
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
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PEDIDO."PEV_STATUS"]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDOFPG_DESCRICAO: TfrxMemoView
          Left = 520.323130000000000000
          Top = 2.000000000000000000
          Width = 166.299320000000000000
          Height = 15.118110240000000000
          DataField = 'FPG_DESCRICAO'
          DataSet = frxdbdtstRELATORIO_PEDIDO
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PEDIDO."FPG_DESCRICAO"]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDOPEV_VALOR_DESCONTO: TfrxMemoView
          Left = 768.346940000000000000
          Top = 2.000000000000000000
          Width = 71.811021180000000000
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PEDIDO."PEV_VALOR_DESCONTO"]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDOPEV_VALOR_ACRESCIMO: TfrxMemoView
          Left = 844.055660000000000000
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PEDIDO."PEV_VALOR_ACRESCIMO"]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 916.425790000000000000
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PEDIDO."PEV_SALDO_FLEX"]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 102.047310000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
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
          Left = 687.874460000000000000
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
          Left = 687.874460000000000000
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
          Left = 1.559060000000000000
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
          Left = 1.559060000000000000
          Top = 36.015770000000010000
          Width = 684.094930000000000000
          Height = 30.236230240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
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
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo15: TfrxMemoView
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
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo16: TfrxMemoView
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
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo18: TfrxMemoView
          Left = 687.874691890000000000
          Top = 7.779530000000001000
          Width = 359.055118110000000000
          Height = 18.897637800000000000
          Memo.UTF8W = (
            '[vNomeEmpresa]')
        end
        object Memo17: TfrxMemoView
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
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo6: TfrxMemoView
          Left = 1.559060000000000000
          Top = 85.606370000000000000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Pedido')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 49.149660000000000000
          Top = 85.606370000000000000
          Width = 56.692950000000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Emiss'#227'o')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 180.787570000000000000
          Top = 85.606370000000000000
          Width = 337.511811023622000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Cliente')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 692.811380000000000000
          Top = 85.606370000000000000
          Width = 71.811021180000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Sub-Total')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 981.339258820000000000
          Top = 85.606370000000000000
          Width = 64.251961180000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Total')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 107.606370000000000000
          Top = 85.606370000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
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
        object Memo24: TfrxMemoView
          Left = 769.346940000000000000
          Top = 85.606370000000000000
          Width = 68.031491180000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Desconto')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 844.055660000000000000
          Top = 85.606370000000000000
          Width = 68.031491180000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Acr'#233'scimo')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 520.323130000000000000
          Top = 85.606370000000000000
          Width = 166.299320000000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Forma Pagamento')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 916.425790000000000000
          Top = 85.606370000000000000
          Width = 60.472431180000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Saldo Flex')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 181.417440000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBDatasetRELATORIO_PEDIDO."PEV_QUEBRA"'
        object Memo31: TfrxMemoView
          Align = baClient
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
          Top = 1.889763780000010000
          Width = 1033.100869720000000000
          Height = 18.897637800000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PEDIDO."PEV_TIT_QUEBRA"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        Height = 18.897637800000000000
        Top = 268.346630000000000000
        Width = 1046.929810000000000000
        object Memo32: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRELATORIO_PEDIDO."PEV_SUB_TOTAL">,MasterData1)' +
              ']')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRELATORIO_PEDIDO."PEV_VALOR_TOTAL">,MasterData' +
              '1)]')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 639.094930000000000000
          Top = 1.889763780000010000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Totais: ')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRELATORIO_PEDIDO."PEV_VALOR_DESCONTO">,MasterD' +
              'ata1)]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRELATORIO_PEDIDO."PEV_VALOR_ACRESCIMO">,Master' +
              'Data1)]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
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
          Memo.UTF8W = (
            '[COUNT(MasterData1)]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Top = 1.889763780000010000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Listado: ')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRELATORIO_PEDIDO."PEV_SALDO_FLEX">,MasterData1' +
              ')]')
          ParentFont = False
        end
      end
      object Footer1: TfrxFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 309.921460000000000000
        Width = 1046.929810000000000000
        object Memo2: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRELATORIO_PEDIDO."PEV_SUB_TOTAL">,MasterData1)' +
              ']')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRELATORIO_PEDIDO."PEV_VALOR_TOTAL">,MasterData' +
              '1)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 544.386210000000000000
          Top = 2.779530000000022000
          Width = 143.622140000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Totais Geral:  ')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRELATORIO_PEDIDO."PEV_VALOR_DESCONTO">,MasterD' +
              'ata1)]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRELATORIO_PEDIDO."PEV_VALOR_ACRESCIMO">,Master' +
              'Data1)]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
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
          Memo.UTF8W = (
            '[COUNT(MasterData1)]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = -0.220470000000000000
          Top = 2.779529999999966000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Listado: ')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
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
      
        ' select                                                         ' +
        '                                              '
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
      '     end as pev_quebra'
      
        ' from tb_pedido_venda                                           ' +
        '                                              '
      
        '    left outer join tb_cliente on (tb_pedido_venda.pev_cliente =' +
        ' tb_cliente.cli_id) and (tb_pedido_venda.pev_empresa = tb_client' +
        'e.cli_empresa) '
      
        '    left outer join tb_vendedor on (tb_pedido_venda.pev_vendedor' +
        ' = tb_vendedor.vdr_id) and (tb_pedido_venda.pev_empresa = tb_ven' +
        'dedor.vdr_empresa) '
      
        '    left outer join tb_forma_pagto on (tb_pedido_venda.pev_forma' +
        '_pagamento = tb_forma_pagto.fpg_id) and (tb_pedido_venda.pev_emp' +
        'resa = tb_forma_pagto.fpg_empresa) '
      
        '    left outer join tb_natureza_operacao on (tb_pedido_venda.pev' +
        '_empresa = tb_natureza_operacao.nop_empresa) and (tb_pedido_vend' +
        'a.pev_natureza_operacao = tb_natureza_operacao.nop_id) '
      
        '    left outer join tb_cliente_grupo on (tb_cliente.cli_grupo = ' +
        'tb_cliente_grupo.clig_id) and (tb_cliente.cli_empresa = tb_clien' +
        'te_grupo.clig_empresa)'
      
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
    Left = 608
    Top = 75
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
      '       end as pevi_margem'
      
        'from sp_relatorio_produtos_vendidos(:sistema, :localvenda, :stat' +
        'us, :tipo, :ordem, :empresa, :grupo, :subgrupo, :marca, :produto' +
        ', :cliente, :vendedor, :cidade, :estado, :natop, :grupocliente, ' +
        ':data_inicial, :data_final)'
      'group by pevi_empresa,prd_codigo, prd_descricao')
    Left = 795
    Top = 75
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
        Name = 'SUBGRUPO'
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
        Name = 'GRUPOCLIENTE'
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
    object fdqryREL_VENDAS_PRODUTOSPEVI_MARGEM: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_MARGEM'
      Origin = 'PEVI_MARGEM'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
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
    Left = 795
    Top = 121
  end
  object frxrprtGRAFICO_VENDAS_PRODUTOS: TfrxReport
    Version = '5.3.16'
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
    Left = 795
    Top = 168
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
    Left = 608
    Top = 216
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
    Left = 608
    Top = 264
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
      
        '   left outer join tb_fornecedor on (tb_pedido_compra.pdc_empres' +
        'a = tb_fornecedor.for_empresa) and (tb_pedido_compra.pdc_fornece' +
        'dor = tb_fornecedor.for_id)'
      'where '
      '   ('
      '      (tb_pedido_compra.pdc_empresa = :pdc_empresa)'
      '   and '
      '      (tb_pedido_compra.pdc_id = :pdc_id)'
      '   )'
      '')
    Left = 451
    Top = 264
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
    Left = 451
    Top = 311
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
      
        '   left outer join tb_grade on (tb_pedido_compra_item.pdci_empre' +
        'sa = tb_grade.gra_empresa) and (tb_pedido_compra_item.pdci_grade' +
        ' = tb_grade.gra_id)'
      'where '
      '   ('
      '      (tb_pedido_compra_item.pdci_empresa = :pdci_empresa)'
      '   and '
      
        '      (tb_pedido_compra_item.pdci_pedido_compra = :pdci_pedido_c' +
        'ompra)'
      '   )'
      'order by tb_pedido_compra_item.pdci_sequencia')
    Left = 795
    Top = 264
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
      DisplayWidth = 4
      FieldName = 'PDCI_UNIDADE'
      Origin = 'PDCI_UNIDADE'
      Size = 4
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
      
        'from sp_relatorio_produtos_vendidos(:sistema, :localvenda, :stat' +
        'us, :tipo, :ordem, :empresa, :grupo, :marca, :produto, :cliente,' +
        ' :vendedor, :cidade, :estado, :natop, :data_inicial, :data_final' +
        ')'
      'where'
      
        '  (sp_relatorio_produtos_vendidos.agrupar_codigo = :agrupar_codi' +
        'go)'
      
        'group by pevi_empresa, pevi_produto, prd_descricao, prd_pis, prd' +
        '_cofins')
    Left = 795
    Top = 216
    ParamData = <
      item
        Name = 'SISTEMA'
        DataType = ftString
        ParamType = ptInput
        Size = 1
        Value = Null
      end
      item
        Name = 'LOCALVENDA'
        ParamType = ptInput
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
    object fdqryREL_VENDAS_PRODUTOS_ITEMPEVI_MARGEM: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_MARGEM'
      Origin = 'PEVI_MARGEM'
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
        ' tb_cliente.cli_id) and (tb_pedido_venda.pev_empresa = tb_client' +
        'e.cli_empresa)'
      
        '    left outer join tb_natureza_operacao on (tb_pedido_venda.pev' +
        '_empresa = tb_natureza_operacao.nop_empresa) and (tb_pedido_vend' +
        'a.pev_natureza_operacao = tb_natureza_operacao.nop_id) '
      
        '    left outer join tb_cliente_grupo on (tb_cliente.cli_grupo = ' +
        'tb_cliente_grupo.clig_id) and (tb_cliente.cli_empresa = tb_clien' +
        'te_grupo.clig_empresa)'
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
    Left = 1008
    Top = 75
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
    Left = 1008
    Top = 121
  end
  object frxrprtREL_GRUPO_CLIENTE: TfrxReport
    Version = '5.3.16'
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
    Left = 1008
    Top = 168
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
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 362.834880000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          Top = 1.000000000000000000
          Width = 680.315400000000000000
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
          Left = 680.315400000000000000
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
        Height = 18.897650000000000000
        Top = 226.771800000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstREL_GRUPO_CLIENTE
        DataSetName = 'frxDBDatasetREL_GRUPO_CLIENTE'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_GRUPO_CLIENTE."PEV_VALOR_TOTAL"]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 102.047310000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo1: TfrxMemoView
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
          Left = 473.244590000000000000
          Top = 35.015745590000000000
          Width = 279.685220000000000000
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
          Left = 473.244590000000000000
          Top = 64.251966060000000000
          Width = 279.685220000000000000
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
          Left = 1.559060000000000000
          Top = 3.779530000000000000
          Width = 468.661720000000000000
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
          Top = 36.015770000000000000
          Width = 468.661720000000000000
          Height = 30.236230240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          Left = 1.559060000000000000
          Top = 68.031540000000000000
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
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo18: TfrxMemoView
          Left = 473.244821890000000000
          Top = 7.779530000000000000
          Width = 279.684988110000000000
          Height = 18.897637800000000000
          Memo.UTF8W = (
            '[vNomeEmpresa]')
        end
        object Memo17: TfrxMemoView
          Left = 191.315090000000000000
          Top = 68.031540000000000000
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
        object Memo9: TfrxMemoView
          Left = 1.559060000000000000
          Top = 85.606370000000000000
          Width = 651.212598425197100000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Cliente')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 654.662078820000000000
          Top = 85.606370000000000000
          Width = 98.267731180000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Total')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 181.417440000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetREL_GRUPO_CLIENTE."NOP_DESCRICAO"'
        object Memo31: TfrxMemoView
          Align = baClient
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
          Left = 150.779530000000000000
          Top = 1.889763780000000000
          Width = 549.921525910000000000
          Height = 18.897637800000000000
          DataSet = frxdbdtstREL_GRUPO_CLIENTE
          DataSetName = 'frxDBDatasetREL_GRUPO_CLIENTE'
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetREL_GRUPO_CLIENTE."NOP_DESCRICAO"]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Top = 1.889763779527560000
          Width = 149.291345910000000000
          Height = 18.897637800000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Natureza de Opera'#231#227'o:')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        Height = 34.015757800000000000
        Top = 268.346630000000000000
        Width = 755.906000000000000000
        object Memo33: TfrxMemoView
          Left = 658.441608820000000000
          Top = 1.889763780000000000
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
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetREL_GRUPO_CLIENTE."PEV_VALOR_TOTAL">,MasterDat' +
              'a1)]')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 606.094930000000000000
          Top = 1.889763780000000000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Totais: ')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          Left = 77.716450000000000000
          Top = 1.889763779527560000
          Width = 75.590551180000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_GRUPO_CLIENTE
          DataSetName = 'frxDBDatasetREL_GRUPO_CLIENTE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[COUNT(MasterData1)]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Top = 1.889763779527560000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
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
        'natureza_operacao = tb_natureza_operacao.nop_id) and (tb_pedido_' +
        'venda.pev_empresa = tb_natureza_operacao.nop_empresa)'
      
        '   left outer join tb_cliente on (tb_pedido_venda.pev_empresa = ' +
        'tb_cliente.cli_empresa) and (tb_pedido_venda.pev_cliente = tb_cl' +
        'iente.cli_id)'
      
        '   left outer join tb_vendedor on (tb_pedido_venda.pev_empresa =' +
        ' tb_vendedor.vdr_empresa) and (tb_pedido_venda.pev_vendedor = tb' +
        '_vendedor.vdr_id)'
      
        '   left outer join tb_produto on (tb_pedido_venda_item.pevi_empr' +
        'esa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_pro' +
        'duto = tb_produto.prd_id)'
      
        '   left outer join tb_prod_grupo on (tb_produto.prd_empresa = tb' +
        '_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_gr' +
        'upo.pgru_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_empresa = tb' +
        '_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_ma' +
        'rca.pmar_id)'
      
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
    Left = 451
    Top = 24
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
        'natureza_operacao = tb_natureza_operacao.nop_id) and (tb_pedido_' +
        'venda.pev_empresa = tb_natureza_operacao.nop_empresa)'
      
        '   left outer join tb_cliente on (tb_pedido_venda.pev_empresa = ' +
        'tb_cliente.cli_empresa) and (tb_pedido_venda.pev_cliente = tb_cl' +
        'iente.cli_id)'
      
        '   left outer join tb_vendedor on (tb_pedido_venda.pev_empresa =' +
        ' tb_vendedor.vdr_empresa) and (tb_pedido_venda.pev_vendedor = tb' +
        '_vendedor.vdr_id)'
      
        '   left outer join tb_produto on (tb_pedido_venda_item.pevi_empr' +
        'esa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_pro' +
        'duto = tb_produto.prd_id)'
      
        '   left outer join tb_prod_grupo on (tb_produto.prd_empresa = tb' +
        '_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_gr' +
        'upo.pgru_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_empresa = tb' +
        '_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_ma' +
        'rca.pmar_id)'
      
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
    Left = 608
    Top = 24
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
      
        '   left outer join tb_carga on (tb_pedido_venda.pev_empresa = tb' +
        '_carga.carg_empresa) and (tb_pedido_venda.pev_carga = tb_carga.c' +
        'arg_id)'
      
        '   left outer join tb_transportador on (tb_carga.carg_empresa = ' +
        'tb_transportador.transp_empresa) and (tb_carga.carg_transportado' +
        'r = tb_transportador.transp_id)'
      
        '   left outer join tb_natureza_operacao on (tb_pedido_venda.pev_' +
        'empresa = tb_natureza_operacao.nop_empresa) and (tb_pedido_venda' +
        '.pev_natureza_operacao = tb_natureza_operacao.nop_id)'
      'where '
      '   ('
      '      (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '   and '
      '      (tb_pedido_venda.pev_id = :pev_id)'
      '   )')
    Left = 1008
    Top = 216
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
    Left = 1008
    Top = 264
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
      '    tb_pedido_venda_config.pvc_recalcular_forma_pagto'
      'from tb_pedido_venda_config'
      'where '
      '   ('
      '      (tb_pedido_venda_config.pvc_empresa = :pvc_empresa)'
      '   )')
    Left = 1008
    Top = 311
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
  end
  object dsPEDIDO_VENDA_CONFIG: TDataSource
    DataSet = fdqryPEDIDO_VENDA_CONFIG
    Left = 1008
    Top = 360
  end
  object fdqryREL_SEPARAR_PEDIDOS_SEL: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_pedido_venda.pev_empresa,'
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
    Left = 795
    Top = 24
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
  end
  object fdqryREL_SEPARAR_PEDIDOS_IMPRIMIR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_pedido_venda_item.pevi_produto,'
      '    tb_pedido_venda_item.pevi_un_venda,'
      '    tb_pedido_venda_item.pevi_descricao,'
      '    tb_prod_marca.pmar_descricao,'
      '    tb_prod_grupo.pgru_descricao,'
      '    sum(tb_pedido_venda_item.pevi_quantidade) as Quantidade,'
      
        '    sum(tb_pedido_venda_item.pevi_peso_bruto * tb_pedido_venda_i' +
        'tem.pevi_quantidade) as Peso_Bruto,'
      
        '    sum(tb_pedido_venda_item.pevi_peso_liquido * tb_pedido_venda' +
        '_item.pevi_quantidade) as Peso_Liquido,'
      
        '    sum(tb_pedido_venda_item.pevi_metragem * tb_pedido_venda_ite' +
        'm.pevi_quantidade) as Metragem'
      'from tb_pedido_venda_item'
      
        '   left outer join tb_pedido_venda on (tb_pedido_venda_item.pevi' +
        '_empresa = tb_pedido_venda.pev_empresa) and (tb_pedido_venda_ite' +
        'm.pevi_pedido_venda = tb_pedido_venda.pev_id)'
      
        '   left outer join tb_produto on (tb_pedido_venda_item.pevi_empr' +
        'esa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_pro' +
        'duto = tb_produto.prd_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_empresa = tb' +
        '_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_ma' +
        'rca.pmar_id)'
      
        '   left outer join tb_prod_grupo on (tb_produto.prd_empresa = tb' +
        '_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_gr' +
        'upo.pgru_id)'
      'where '
      '   ('
      '      (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)'
      '   and '
      '      (tb_pedido_venda.pev_sel_impressao = '#39'S'#39')'
      '   )'
      '   group by'
      '    tb_pedido_venda_item.pevi_produto,'
      '    tb_pedido_venda_item.pevi_un_venda,'
      '    tb_pedido_venda_item.pevi_descricao,'
      '    tb_prod_marca.pmar_descricao,'
      '    tb_prod_grupo.pgru_descricao'
      
        '   order by tb_prod_grupo.pgru_descricao, tb_pedido_venda_item.p' +
        'evi_descricao')
    Left = 1192
    Top = 16
    ParamData = <
      item
        Name = 'PEVI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryREL_SEPARAR_PEDIDOS_IMPRIMIRPEVI_PRODUTO: TIntegerField
      FieldName = 'PEVI_PRODUTO'
      Origin = 'PEVI_PRODUTO'
    end
    object fdqryREL_SEPARAR_PEDIDOS_IMPRIMIRPEVI_UN_VENDA: TStringField
      DisplayWidth = 4
      FieldName = 'PEVI_UN_VENDA'
      Origin = 'PEVI_UN_VENDA'
      Size = 4
    end
    object fdqryREL_SEPARAR_PEDIDOS_IMPRIMIRPEVI_DESCRICAO: TStringField
      FieldName = 'PEVI_DESCRICAO'
      Origin = 'PEVI_DESCRICAO'
      Size = 100
    end
    object fdqryREL_SEPARAR_PEDIDOS_IMPRIMIRPMAR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PMAR_DESCRICAO'
      Origin = 'PMAR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_SEPARAR_PEDIDOS_IMPRIMIRPGRU_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_SEPARAR_PEDIDOS_IMPRIMIRQUANTIDADE: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'QUANTIDADE'
      Origin = 'QUANTIDADE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 6
    end
    object fdqryREL_SEPARAR_PEDIDOS_IMPRIMIRPESO_BRUTO: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PESO_BRUTO'
      Origin = 'PESO_BRUTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryREL_SEPARAR_PEDIDOS_IMPRIMIRPESO_LIQUIDO: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PESO_LIQUIDO'
      Origin = 'PESO_LIQUIDO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryREL_SEPARAR_PEDIDOS_IMPRIMIRMETRAGEM: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'METRAGEM'
      Origin = 'METRAGEM'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
  end
  object dsREL_SEPARAR_PEDIDOS_SEL: TDataSource
    DataSet = fdqryREL_SEPARAR_PEDIDOS_SEL
    Left = 1008
    Top = 24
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
    Left = 275
    Top = 307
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
    Left = 275
    Top = 356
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
        've_empresa = tb_grade.gra_empresa) and (tb_pedido_venda_item_ent' +
        'regue.peve_grade = tb_grade.gra_id)'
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
    Top = 360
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
    Top = 409
  end
  object dsLISTA_ORDEM_PRODUCAO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_ORDEM_PRODUCAO
    Left = 451
    Top = 409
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
      
        '   left outer join tb_colaborador on (tb_ordem_producao.op_empre' +
        'sa = tb_colaborador.col_empresa) and (tb_ordem_producao.op_colab' +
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
    Left = 451
    Top = 360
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
      DisplayWidth = 4
      FieldName = 'OP_UNIDADE'
      Origin = 'OP_UNIDADE'
      Size = 4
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
        '_empresa = tb_colaborador.col_empresa) and (tb_ordem_producao_it' +
        'em.opi_colaborador = tb_colaborador.col_id)'
      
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
    Left = 795
    Top = 360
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
      DisplayWidth = 4
      FieldName = 'OPI_UNIDADE'
      Origin = 'OPI_UNIDADE'
      Size = 4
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
    Left = 795
    Top = 409
  end
  object rdprtOrdemProducao: TRDprint
    ImpressoraPersonalizada.NomeImpressora = 'Modelo Personalizado - (Epson)'
    ImpressoraPersonalizada.AvancaOitavos = '27 48'
    ImpressoraPersonalizada.AvancaSextos = '27 50'
    ImpressoraPersonalizada.SaltoPagina = '12'
    ImpressoraPersonalizada.TamanhoPagina = '27 67 66'
    ImpressoraPersonalizada.Negrito = '27 69'
    ImpressoraPersonalizada.Italico = '27 52'
    ImpressoraPersonalizada.Sublinhado = '27 45 49'
    ImpressoraPersonalizada.Expandido = '27 14'
    ImpressoraPersonalizada.Normal10 = '18 27 80'
    ImpressoraPersonalizada.Comprimir12 = '18 27 77'
    ImpressoraPersonalizada.Comprimir17 = '27 80 27 15'
    ImpressoraPersonalizada.Comprimir20 = '27 77 27 15'
    ImpressoraPersonalizada.Reset = '27 80 18 20 27 53 27 70 27 45 48'
    ImpressoraPersonalizada.Inicializar = '27 64'
    OpcoesPreview.PaginaZebrada = True
    OpcoesPreview.Remalina = False
    OpcoesPreview.CaptionPreview = 'Impress'#227'o de Romaneio'
    OpcoesPreview.PreviewZoom = -1
    OpcoesPreview.CorPapelPreview = clWhite
    OpcoesPreview.CorLetraPreview = clBlack
    OpcoesPreview.Preview = True
    OpcoesPreview.BotaoSetup = Ativo
    OpcoesPreview.BotaoImprimir = Ativo
    OpcoesPreview.BotaoGravar = Ativo
    OpcoesPreview.BotaoLer = Ativo
    OpcoesPreview.BotaoProcurar = Ativo
    OpcoesPreview.BotaoPDF = Ativo
    OpcoesPreview.BotaoEMAIL = Ativo
    Margens.Left = 10
    Margens.Right = 10
    Margens.Top = 10
    Margens.Bottom = 10
    Autor = Deltress
    RegistroUsuario.NomeRegistro = 'PARMASOFT LTDA'
    RegistroUsuario.SerieProduto = 'SITE-0216/02017'
    RegistroUsuario.AutorizacaoKey = '5HU0-11WS-U4HH-XZSX-FGI3'
    About = 'RDprint 6.0 - Registrado'
    Acentuacao = Transliterate
    CaptionSetup = 'Impress'#227'o de Romaneio'
    TitulodoRelatorio = 'Impress'#227'o de Romaneio'
    UsaGerenciadorImpr = True
    CorForm = clBtnFace
    CorFonte = clBlack
    Impressora = Epson
    Mapeamento.Strings = (
      '//--- Grafico Compativel com Windows/USB ---//'
      '//'
      'GRAFICO=GRAFICO'
      'HP=GRAFICO'
      'DESKJET=GRAFICO'
      'LASERJET=GRAFICO'
      'INKJET=GRAFICO'
      'STYLUS=GRAFICO'
      'EPL=GRAFICO'
      'USB=GRAFICO'
      '//'
      '//--- Linha Epson Matricial 9 e 24 agulhas ---//'
      '//'
      'EPSON=EPSON'
      'GENERIC=EPSON'
      'TEXT=EPSON'
      'LX-300=EPSON'
      'LX-810=EPSON'
      'FX-2170=EPSON'
      'FX-1170=EPSON'
      'LQ-1170=EPSON'
      'LQ-2170=EPSON'
      'OKIDATA=EPSON'
      '//'
      '//--- Rima e Emilia ---//'
      '//'
      'RIMA=RIMA'
      'EMILIA=RIMA'
      '//'
      '//--- Linha HP/Xerox padr'#227'o PCL ---//'
      '//'
      'PCL=HP'
      '//'
      '//--- Impressoras 40 Colunas ---//'
      '//'
      'DARUMA=BOBINA'
      'SIGTRON=BOBINA'
      'SWEDA=BOBINA'
      'BEMATECH=BOBINA')
    MostrarProgresso = True
    TamanhoQteLinhas = 66
    TamanhoQteColunas = 96
    TamanhoQteLPP = Seis
    NumerodeCopias = 1
    FonteTamanhoPadrao = S12cpp
    FonteEstiloPadrao = []
    Orientacao = poPortrait
    FonteGrafica = sCourierNew
    ReduzParaCaber = True
    OnNewPage = rdprtOrdemProducaoNewPage
    Left = 88
    Top = 605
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
      '       end as pevi_margem       '
      
        'from sp_relatorio_produtos_vendidos(:sistema, :localvenda, :stat' +
        'us, :tipo, :ordem, :empresa, :grupo, :subgrupo, :marca, :produto' +
        ', :cliente, :vendedor, :cidade, :estado, :natop, :data_inicial, ' +
        ':data_final)'
      
        'group by pevi_empresa, agrupar_descricao, agrupar_codigo, pevi_p' +
        'roduto, prd_descricao, prd_pis, prd_cofins')
    Left = 795
    Top = 311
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
        ParamType = ptInput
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
        Name = 'SUBGRUPO'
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
    object fdqryREL_PRODUTOS_VENDIDOSPEVI_CUSTO_DEV: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_CUSTO_DEV'
      Origin = 'PEVI_CUSTO_DEV'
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
  end
  object frxrprtETQ_PEDIDO_VENDA: TfrxReport
    Version = '5.3.16'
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
    Left = 1008
    Top = 409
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
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 377.952755910000000000
        Top = 18.897650000000000000
        Width = 396.850650000000000000
        DataSet = frxdbdtstETQ_PEDIDO_VENDA
        DataSetName = 'frxDBDataset1'
        RowCount = 0
        object Memo1: TfrxMemoView
          Left = 11.000000000000000000
          Top = 19.897650000000000000
          Width = 75.590599999999970000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Fill.BackColor = clBtnHighlight
          Memo.UTF8W = (
            'Volumes:')
          ParentFont = False
        end
        object Picture1: TfrxPictureView
          Left = 260.126160000000000000
          Top = 7.559059999999999000
          Width = 105.826840000000000000
          Height = 37.795300000000000000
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
          Fill.BackColor = clBtnHighlight
          Memo.UTF8W = (
            '[frxDBDataset1."CLI_RSOCIAL_NOME"]')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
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
          Fill.BackColor = clBtnHighlight
          Memo.UTF8W = (
            '[frxDBDataset1."ENDERECO"]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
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
          Fill.BackColor = clBtnHighlight
          Memo.UTF8W = (
            '[frxDBDataset1."CIDADE"]')
          ParentFont = False
        end
        object QtdVolume: TfrxMemoView
          Left = 88.708720000000000000
          Top = 19.118120000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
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
    Left = 1008
    Top = 457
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
        Name = 'PC_CELULAR'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'PC_COMPLEMENTO'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'PC_DEBITO_CLIENTE'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'PC_LIMITE_DISPONIVEL'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'PC_LIMITE_UTILIZADO'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'PC_VLR_ABERTO'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'PC_DT_LANCAMENTO'
        DataType = ftDateTime
      end>
    IndexDefs = <>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Left = 1192
    Top = 247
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
    object fdqryPedidoCapaPC_CELULAR: TStringField
      FieldName = 'PC_CELULAR'
    end
    object fdqryPedidoCapaPC_COMPLEMENTO: TStringField
      FieldName = 'PC_COMPLEMENTO'
      Size = 50
    end
    object fdqryPedidoCapaPC_DEBITO_CLIENTE: TCurrencyField
      FieldName = 'PC_DEBITO_CLIENTE'
    end
    object fdqryPedidoCapaPC_LIMITE_DISPONIVEL: TCurrencyField
      FieldName = 'PC_LIMITE_DISPONIVEL'
    end
    object fdqryPedidoCapaPC_LIMITE_UTILIZADO: TCurrencyField
      FieldName = 'PC_LIMITE_UTILIZADO'
    end
    object fdqryPedidoCapaPC_VLR_ABERTO: TCurrencyField
      FieldName = 'PC_VLR_ABERTO'
    end
    object fdqryPedidoCapaPC_DT_LANCAMENTO: TDateTimeField
      FieldName = 'PC_DT_LANCAMENTO'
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
    Left = 1192
    Top = 345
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
      'PC_CELULAR=PC_CELULAR'
      'PC_COMPLEMENTO=PC_COMPLEMENTO'
      'PC_DEBITO_CLIENTE=PC_DEBITO_CLIENTE'
      'PC_LIMITE_DISPONIVEL=PC_LIMITE_DISPONIVEL'
      'PC_LIMITE_UTILIZADO=PC_LIMITE_UTILIZADO'
      'PC_VLR_ABERTO=PC_VLR_ABERTO'
      'PC_DT_LANCAMENTO=PC_DT_LANCAMENTO')
    DataSet = fdmPedidoCapa
    BCDToCurrency = False
    Left = 1192
    Top = 398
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
      'PI_MARCA=PI_MARCA'
      'PI_GRUPO=PI_GRUPO')
    DataSet = fdmPedidoItens
    BCDToCurrency = False
    Left = 1192
    Top = 446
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
    Left = 1192
    Top = 497
  end
  object frxPedido: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43550.737076377310000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      ''
      'procedure CabecalhoOnAfterCalcHeight(Sender: TfrxComponent);'
      'begin'
      
        '{  if <frxDBDatasetPedidoCapa."PC_OBSERVACAO"> = '#39#39' then        ' +
        '                '
      '    ReportObservacao.Visible := False'
      '  else'
      
        '    ReportObservacao.Visible := True;}                          ' +
        '                             '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 1192
    Top = 548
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
    object ImpressaoPedidoRazaoDNA: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 148.500000000000000000
      PaperSize = 256
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      DataSet = frxdbdtstPedidoCapa
      DataSetName = 'frxDBDatasetPedidoCapa'
      object Cabecalho: TfrxPageHeader
        FillType = ftBrush
        Height = 231.166092040000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        OnAfterCalcHeight = 'CabecalhoOnAfterCalcHeight'
        object Memo3: TfrxMemoView
          Top = 106.149969050000000000
          Width = 755.906000000000000000
          Height = 3.779520240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Align = baBottom
          Top = 204.709391800000000000
          Width = 755.906000000000000000
          Height = 26.456700240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Top = 108.292826190000000000
          Width = 94.488198740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'CLIENTE .......:')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Top = 145.245207140000000000
          Width = 94.488198740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'ENDERECO ..:')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Top = 164.197588100000000000
          Width = 98.267728740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'CIDADE .........:')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Top = 184.530921430000000000
          Width = 102.047258740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'CNPJ/CPF .....:')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 513.571428570000000000
          Top = 164.197588100000000000
          Width = 109.606370000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'VENDEDOR.:')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Top = 207.827511800000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'CODIGO')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 82.047619050000000000
          Top = 207.827511800000000000
          Width = 180.757576190000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'DESCRI'#199#195'O DO PRODUTO')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 463.370078740000000000
          Top = 207.827511800000000000
          Width = 22.677180000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'UN')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 531.023648900000000000
          Top = 207.827511800000000000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'QTDE')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 627.895794760000000000
          Top = 207.827511800000000000
          Width = 37.795300000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'UNIT')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 699.213050000000000000
          Top = 207.827511800000000000
          Width = 54.803130080000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'TOTAL')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 97.857142860000000000
          Top = 108.054730950000000000
          Width = 395.328025410000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              '[frxDBDatasetPedidoCapa."PC_CLIENTE"] - [frxDBDatasetPedidoCapa.' +
              '"PC_NOME_CLIENTE"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 97.857142860000000000
          Top = 145.245207140000000000
          Width = 395.328025410000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_ENDERECO"]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 97.857142860000000000
          Top = 164.197588100000000000
          Width = 395.328025410000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              '[frxDBDatasetPedidoCapa."PC_CIDADE"] - [frxDBDatasetPedidoCapa."' +
              'PC_ESTADO"]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 97.857142860000000000
          Top = 184.530921430000000000
          Width = 154.135693980000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_CNPJ_CPF"]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 603.047619050000000000
          Top = 164.197588100000000000
          Width = 153.438105410000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            
              '[frxDBDatasetPedidoCapa."PC_VENDEDOR"] - [frxDBDatasetPedidoCapa' +
              '."PC_NOME_VENDEDOR"]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 513.523809520000000000
          Top = 108.054730950000000000
          Width = 83.149660000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'TELEFONE :')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 513.571428570000000000
          Top = 126.149969050000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'BAIRRO .....:')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 513.523809520000000000
          Top = 145.245207140000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'CEP ............:')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 513.571428570000000000
          Top = 184.530921430000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'I.E./C.I. ........:')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 603.047619050000000000
          Top = 108.054730950000000000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_TELEFONE"]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 603.047619050000000000
          Top = 126.149969050000000000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_BAIRRO"]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Left = 603.047619050000000000
          Top = 145.245207140000000000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_CEP"]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          Left = 603.047619050000000000
          Top = 184.530921430000000000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_IE_CI"]')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          Left = 518.031824370000000000
          Top = 29.086580000000000000
          Width = 94.488188980000000000
          Height = 22.677170240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'EMISS'#195'O .:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo45: TfrxMemoView
          Left = 626.026902390000000000
          Top = 29.086580000000000000
          Width = 120.944960000000000000
          Height = 22.677170240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_DT_VENDA"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo89: TfrxMemoView
          Left = 383.000000000000000000
          Top = 207.827511800000000000
          Width = 56.692950000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'MARCA')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 300.472635000000000000
          Top = 36.677180000000000000
          Width = 154.960730000000000000
          Height = 19.512412040000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'TEL: (32) 3531-2356')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Top = 64.472480000000000000
          Width = 132.283550000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'DNA DIGITAL LTDA - ME')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 458.882190000000000000
          Top = 64.472480000000000000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'CNPJ ..:')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = -3.000000000000000000
          Top = 82.590600000000000000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'CIDADE:')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 512.677490000000000000
          Top = 64.472480000000000000
          Width = 132.283550000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '11.176.425/0001-72')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 65.913420000000000000
          Top = 82.590600000000000000
          Width = 37.795300000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'UB'#193)
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 458.882190000000000000
          Top = 82.590600000000000000
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'EMAIL :')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 512.677490000000000000
          Top = 82.590600000000000000
          Width = 192.756030000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'atendimento@dnadigital.art.br')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Top = 60.472480000000000000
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
        object Memo2: TfrxMemoView
          Left = 519.031824370000000000
          Top = 2.850339999999999000
          Width = 94.488188980000000000
          Height = 22.677170240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'PEDIDO ...:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Left = 627.142858100000000000
          Top = 2.850339999999999000
          Width = 113.385848740000000000
          Height = 22.677170240000000000
          DisplayFormat.DecimalSeparator = '0'
          DisplayFormat.FormatStr = '000000'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_NUMERO"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Picture1: TfrxPictureView
          Left = 6.338590000000000000
          Width = 267.085960000000000000
          Height = 57.653370000000000000
          Picture.Data = {
            0A544A504547496D616765A2C90000FFD8FFE000104A46494600010101000000
            000000FFDB004300030202020202030202020303030304060404040404080606
            050609080A0A090809090A0C0F0C0A0B0E0B09090D110D0E0F101011100A0C12
            131210130F101010FFDB00430103030304030408040408100B090B1010101010
            1010101010101010101010101010101010101010101010101010101010101010
            10101010101010101010101010FFC00011080146050003011100021101031101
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
            E4E5E6E7E8E9EAF2F3F4F5F6F7F8F9FAFFDA000C03010002110311003F00FD50
            A002800A002800A002800A002800A002800A002800A002800A002800A002800A
            002800A002800A002800A002800A002800A002800A002800A002800A002800A0
            02800A002800A002800A002800A002800A002800A002800A002800A002800A00
            2800A002800A002800A002800A002800A002800A002800A002800A002800A002
            800A002800A002800A002800A002800A002800A002800A002800A002800A0028
            00A002800A002800A002800A002800A002800A002800A002800A002800A00280
            0A002800A002800A002800A002800A002800A002800A002800A002800A002800
            A002800A002800A002800A002800A002800A002800A002800A002800A002800A
            002800A002800A002800A002800A002800A002800A002800A002800A002800A0
            02800A002800A002800A002800A002800A002800A002800A002800A002800A00
            2800A002800A002800A002800A002800A002800A002800A002800A002800A002
            800A002800A002800A002800A002800A002800A002800A002800A002800A0028
            00A002800A002800A002800A002800A002800A002800A002800A002800A00280
            0A002800A002800A002800A002800A002800A002800A002800A002800A002800
            A002800A002800A002800A002800A002800A002800A002800A002800A002800A
            002800A002800A002800A002800A002800A002800A002800A002800A002800A0
            02800A002800A002800A002800A002800A002800A002800A002800A002800A00
            2800A002800A002800A002800A002800A002800A002800A002800A002800A002
            800A002800A002800A002800A002800A002800A002800A002800A002800A0028
            00A002800A002800A002800A002800A002800A002800A002800A002800A00280
            0A002800A002800A002800A002800A002800A002800A002800A002800A002800
            A002800A002800A002800A002800A002800A002800A002800A002800A002800A
            002800A002800A002800A002800A002800A002800A002800A002800A002800A0
            02800A002800A002800A002800A002800A002800A002800A002800A002800A00
            2800A002800A002800A002800A002800A002800A002800A002800A002800A002
            800A002800A002800A002800A002800A002800A002800A002800A002800A0028
            00A002800A002800A002800A002800A002800A002800A002800A002800A00280
            0A002800A002800A002800A002800A002800A002800A002800A002800A002800
            A002800A002800A002800A002800A002800A002800A002800A002800A002800A
            002800A002800A002800A002800A002800A002800A002800A002800A002800A0
            02800A002800A002800A002800A002800A002800A002800A002800A002800A00
            2800A002800A002800A002800A002800A002800A002800A002800A002800A002
            800A002800A002800A002800A002800A002800A002800A002800A002800A0028
            00A002800A002800A002800A002800A002800A002800A002800A002800A00280
            0A002800A002800A002800A002800A002800A002800A002800A002800A002800
            A002800A002800A002800A002800A002800A002800A002800A002800A002800A
            002800A002800A002800A002800A002800A002800A002800A002800A002800A0
            02800A002800A002800A002800A002800A002800A002800A002800A002800A00
            2800A002800A002800A002800A002800A002800A002800A002800A002800A002
            800A002800A002800A002800A002800A002800A002800A002800A002800A0028
            00A002800A002800A002800A002800A002800A002800A002800A002800A00280
            0A002800A002800A002800A002800A002800A002800A002800A002800A002800
            A002800A002800A002800A002800A002800A002800A002800A002800A002800A
            002800A002800A002800A002800A002800A002800A002800A002800A002800A0
            02800A002800A002800A002800A002800A002800A002800A002800A002800A00
            2800A002800A002800A002800A002800A002800A002800A002800A002800A002
            800A002800A002800A002800A002800A002800A002800A002800A002800A0028
            00A002800A002800A002800A002800A002800A002800A002800A002800A00280
            0A002800A002800A002800A002800A002800A002800A002800A002800A002800
            A002800A002800A002800A002800A002800A002800A002800A002800A002800A
            002800A002800A002800A002800A002800A002800A002800A002800A002800A0
            02800A002800A002800A002800A002800A002800A002800A002800A002800A00
            2800A002800A002800A002800A002800A002800A002800A002800A002800A002
            800A002800A0028029DD6B1A4D8CBE45E6A76B0498CED9265538F5C1349C92DC
            B8D29CD5E316C8BFE123F0FF00FD0734FF00FC094FF1A5CD1EE57D5EAFF2B0FF
            00848FC3FF00F41CD3FF00F0253FC68E68F70F6157F9587FC247E1EFFA0EE9FF
            00F8129FE347347B8FD855FE561FF091F87FFE839A7FFE04A7F8D1CD1EE2F615
            7F9587FC247E1EFF00A0EE9FFF008129FE347347B8FD855FE561FF00091F87FF
            00E839A7FF00E04A7F8D1CD1EE2F6157F9587FC247E1EFFA0E69FF00F8129FE3
            47347B8FD855FE561FF092787FFE83961FF8129FE347347B8BD855FE562AF887
            417FBBAD589FA5C27F8D1CD1EE1EC2AFF2B2CC37D6771FEA2EE193FDC707F953
            E64274E6B74C9B23B1A666F41686082800A002800A002800A00A571ADE8D6B2B
            4173AB59C52A70C8F3AAB0FA826A79977348D1A92578C5B23FF848FC3FFF0041
            CD3FFF000253FC68E68F71FB0ABFCAC3FE123F0F7FD0734FFF00C094FF001A39
            A3DC3D855FE561FF00091F87FF00E839A7FF00E04A7F8D1CD1EE1EC2AFF2B0FF
            008493C3FF00F41CD3FF00F0253FC68E68F71FB0ABFCAC4FF8493C3FFF0041CB
            0FFC094FF1A39D7717D5EAFF002B2CDA6A7A6DF965B1BFB7B82A32C22955F1F5
            C1A6A49932A7387C49A2CD3202800A002800A002802B5E6A5A7E9FB4DF5F5BDB
            EFFBBE6C8A99FA64D26D2DCA8D39CFE1572BFF00C247E1FF00FA0E69FF00F812
            9FE34B9A3DCBF6157F9587FC247E1EFF00A0E69FFF008129FE347347B8FD855F
            E561FF00091F87FF00E839A7FF00E04A7F8D1CD1EE2F6157F9587FC247E1EFFA
            0EE9FF00F8129FE347347B8FD855FE561FF091F87FFE839A7FFE04A7F8D1CD1E
            E2F6157F958F8B5ED0E791628758B291DCE1556E10927D8668E65DC1D1A895DC
            597AA8C4281850014005003649238636965754441966638007A9345C69393B22
            81F11F87C7FCC72C3FF0253FC6A79D7734FABD5FE561FF00091F87FF00E839A7
            FF00E04A7F8D1CEBB8FD855FE561FF00091F87FF00E839A7FF00E04A7F8D1CD1
            EE2F6157F9587FC247E1EFFA0EE9FF00F8129FE347347B8FD855FE561FF091F8
            7FFE839A7FFE04A7F8D1CD1EE2F6157F9589FF00092787FF00E839A7FF00E04A
            7F8D1CEBB87D5EAFF2B26B6D6748BC944169AA5A4D21E42473AB31FC01A39977
            14A9548ABCA2D172A8CC2800A00A779AC691A74821D4355B3B591977059A7542
            47AE09E9C50041FF000947867FE862D33FF02E3FF1A003FE128F0CFF00D0C5A6
            7FE05C7FE34007FC251E19FF00A18B4CFF00C0B8FF00C6800FF84A3C33FF0043
            1699FF008171FF008D001FF0947867FE862D33FF0002E3FF001A003FE128F0CF
            FD0C5A67FE05C7FE3401345AE68939C41AC58C87D12E10FF00234017010C0152
            083D08A005A002800A002800A002800A002800A00CE97C47E1E8246867D7B4E8
            E4438656BA4041F4209A00B5677F61A8C666D3EF60B98D5B6978640E01F4C83D
            7914013D001400500140050014005003269E1B689A7B899228D0659DD82AA8F5
            24F4A00F33F1A7ED39F007E1F33C7E2CF8B1E1CB2993AC3F6D4790FB055249A0
            0F23D6FF00E0A69FB27690ED141E2FD4B5175ED6BA54ECA7E8C5403F9D03B1CD
            BFFC1573F66A56C2D978A1C7A8D3C0FE6D4058BFA77FC1533F65ABB60B79A878
            82C41EA64D2A47C7FDF19A0477DE1BFDBDBF651F13B225AFC5BD3ACD9F803508
            E4B5FF00D1805007B0F86BE21F813C650A5C7857C61A3EAA927DD36B791C84FE
            00E6803A1A002800A002800A0028033D3C43A04B38B68B5CD3DE62DB446B7285
            89F4C6739A0075D6BBA258CC6DAF758B1B795704C72DC2230CF4E09CD0045FF0
            947867FE862D33FF0002E3FF001A003FE128F0CFFD0C5A67FE05C7FE34007FC2
            51E19FFA18B4CFFC0B8FFC6800FF0084A3C33FF431699FF8171FF8D001FF0009
            47867FE862D33FF02E3FF1A003FE128F0CFF00D0C5A67FE05C7FE34007FC251E
            19FF00A18B4CFF00C0B8FF00C6800FF84A3C33FF00431699FF008171FF008D00
            1FF0947867FE862D33FF0002E3FF001A003FE128F0CFFD0C5A67FE05C7FE3400
            7FC251E19FFA18B4CFFC0B8FFC6800FF0084A3C33FF431699FF8171FF8D001FF
            000947867FE862D33FF02E3FF1A003FE128F0CFF00D0C5A67FE05C7FE34007FC
            251E19FF00A18B4CFF00C0B8FF00C6802F5ADDDADEC22E2CAE62B889BA3C4E1D
            4FE238A0096800A00AB7BAAE99A6EC1A8EA36B6BE667679F32A6EC75C64F3D45
            00430F88BC3F712AC16FAEE9F2C8E76AA25D23331F4001E680342800A002800A
            002800A00280295DEB9A2D84DF67BED62CADE5001D92DC22363D704E6801D65A
            BE95A933269DA9DA5D320CB0866572A3D4E0F14016E800A002800A002800A002
            800A002800A002800A002800A002800A002800A002800A002800A002800A0028
            00A002800A002800A002800A002800A00FCA5FDB47C677FAD7ED19E284B4D4AE
            12DB4C36FA7C4A9290018E15DE383FF3D0BD7CDE3EAB75DA4CFDB784B034E9E5
            70738A6DEBF79E1FFDB1AB7FD052EFFEFF00B7F8D7173CBB9F4FF55A1FC8BEE0
            FED8D5BFE82977FF007FDBFC68E79770FAAD0FE45F707F6C6ADFF414BBFF00BF
            EDFE3473CBB87D5687F22FB83FB6356FFA0A5DFF00DFF6FF001A39E5DC3EAB43
            F917DC1FDB1AB7FD052EFF00EFFB7F8D1CF2EE1F55A1FC8BEE0FED8D5BFE8297
            7FF7FDBFC68E79770FAAD0FE45F707F6C6ADFF00414BBFFBFEDFE3473CBB87D5
            687F22FB83FB6356FF00A0A5DFFDFF006FF1A39E5DC5F55A1FC8BEE1CBAE6B49
            CA6AF7ABF4B871FD69FB49770FAAD0FE45F716EDFC65E2FB420DAF8AB58871FF
            003CEFA55FE4D4D559AEA672C06167A3A6BEE3A7D1BE3FFC68F0F953A4FC4AD7
            A1DBD8DD338FFC7B35A4715562EEA47155C832FACAD2A68F4DF0B7EDE9F1FBC3
            CC897FABD8EB502F54BCB55DCDF575C1AE986655A3B9E36278272DADF026BE67
            BAF80BFE0A4DE1ABD68ED7E21F82AEB4E6380D75A749E7463FED9B6180FC4D76
            53CD22F49AB1F318DE01C4535CD85973791F4F7C3CF8D1F0C3E2A5BF9DE06F18
            E9FA9481773DB2C9B2E107AB44D8703DF18F7AF429D7A7555E2CF8EC6E558BCB
            E56C441A3B6AD8F382800A004620024F619A016A7E3AFC7EF1AEA7E24F8D3E33
            D5A1D4EE444FAC5C4316C9982EC89BCB52307D1057CB626A4A5564D33F7CC8B0
            14E8E5F4A338ABDB5380FED8D5BFE82977FF007FDBFC6B9F9E5DCF63EAB43F91
            7DC1FDB1AB7FD052EFFEFF00B7F8D1CF2EE1F55A1FC8BEE0FED8D5BFE82977FF
            007FDBFC68E79770FAAD0FE45F707F6C6ADFF414BBFF00BFEDFE3473CBB87D56
            87F22FB83FB6356FFA0A5DFF00DFF6FF001A7CF2EE2FAAD0FE45F71ED5FB247C
            69BEF863F1834D9B56D4E76D2359234EBE12C85954391B5F9F46C1AECC0E21D3
            AAAEF467CD714E4D4F1B8193A51B4A3AAB1FABE8CB22074605586411DC57D21F
            893567662D020A002800A002803F3D7FE0A41E2FBB6F883E1CF0D58DF4B1258E
            9CD3CAB1C857E791CE338FF640AF1334A8D49451FA9F01E0E12C3D4AD349DD9F
            1FFF006C6ADFF414BBFF00BFEDFE35E4F3CBB9FA07D5687F22FB83FB6356FF00
            A0A5DFFDFF006FF1A39E5DC7F55A1FC8BEE0FED8D5BFE82977FF007FDBFC68E7
            9770FAAD0FE45F707F6C6ADFF414BBFF00BFEDFE3473CBB87D5687F22FB83FB6
            356FFA0A5DFF00DFF6FF001A39E5DC5F55A3FC8BEE3DA7F639B1D53C51FB4378
            5ADE6BDBA960B2925BE991A5620AA4671919FEF15AECC0734EBABB3E6F8AD52C
            36573718A4DE9B1FAC35F4A7E20140050014005007CA5FB7C7C6D6F0378122F8
            79A15E98B58F1203E7346D8786D14FCC78E9B8F1F4CD79D98E23D943916ECFB5
            E0CC9FEBD8AFAC545EEC7F33F38BFB6356FF00A0A5DFFDFF006FF1AF039E5DCF
            D7BEAD43F917DC1FDB1AB7FD052EFF00EFFB7F8D2E79771FD5687F22FB83FB63
            56FF00A0A5DFFDFF006FF1A39E5DC3EAB43F917DC1FDB1AB7FD052EFFEFF00B7
            F8D1CF2EE1F55A1FC8BEE0FED8D5BFE82977FF007FDBFC68E79770FAAD0FE45F
            707F6C6ADFF414BBFF00BFEDFE3473CBB8BEAB43F917DC7ACFECA5E35D43C3BF
            B427826F2E752B8786E751FB048AF2B1522E11A11904FAC80FE15D782A8D568D
            D9F3FC5181A5532BABCB157567A23F5C4722BE98FC302800A00FCA0FF82B96A5
            A8D9FC77F09C7677F73021F08C4C563959413F6CBAE700D0523E19FEDDD6FF00
            E8337DFF00810FFE34007F6EEB7FF419BEFF00C087FF001A003FB775BFFA0CDF
            7FE043FF008D001FDBBADFFD066FBFF021FF00C6800FEDDD6FFE8337DFF810FF
            00E3400BFDBBAE76D66FBFF021FF00C6802783C5BE2BB53BADBC4DAB427D63BD
            917F9350074FA07C7CF8D7E17904BA17C53F13DAB2F4C6A52B81F83134058F64
            F057FC1487F6A8F083C6B75E34875F8171BA3D56D525661FEF8008FC280B1F4E
            7C2FFF0082BC6817924565F173E1C5C586701EFB4597CD41EFE54841FC9BF0A0
            563ED3F84FFB41FC1CF8DD65F6BF869E3CD3757942EF96CC49E5DDC43BEF85F0
            E00F5C63DE811E87400500140050014005007E01FED23AD6B117C7BF1EC71EAD
            7888BAEDD00AB3B0006F3D39A0A47E907FC1252EEEEF3F679F11CB79732CEE3C
            6172A1A472C40FB1DA71934099F6E5020A002800A0028039CF1F7C46F037C2EF
            0F4DE2AF881E28B0D0F4B87833DDCA1373633B517ABB1ECAA093E9401F017C71
            FF0082B4DA5B4971A2FC07F09FDA76E506B1ABAE14FF00B51C03FF00663F80A0
            763E1FF897FB507C78F8B77324DE35F893AC5C42E4E2D609CC16EA0F6089818F
            639A0763CBD5659E50A8AF24921E0004B313FCCD033B8D07E037C6EF1422CBE1
            EF843E32D42271912C1A25CB467FE07B36FEB40AE74F1FEC79FB50489BD7E07F
            8AB1D79B320FE44E680B999AA7ECC1FB4668C864BFF81FE36545EAD1E8B3CA07
            D4A29A06701AC787F5FF000F5C7D93C41A1EA1A64FFF003CAF2D9E17FC9C0340
            0CD2B5BD6742B9179A26AD79A7DC2F225B59DA27FCD483408FA0FE16FF00C140
            BF698F860F0C31F8D9FC41A7C5806CF595F3D4AFA07FBCBF50680B1F6FFC12FF
            0082AAFC25F1A49068FF0016347B8F066A12617EDA99B8B066F5240DF18FA861
            EA4502B1F6A683E20D0BC53A4DBEBBE1AD66CB55D3AED77C177673ACD148BEAA
            CA483408D0A0028023B8FF008F797FDC6FE5401F85DF05758D5E4FDB034085F5
            4BC68CF8C9D4A19D8823CF7E319A07D0EDFF00E0A61AAEA96BFB5BF8921B6D4A
            EA18C5869A424733281FE891F6068047CB1FDBBAE7FD066FBFF021FF00C68187
            F6EEB7FF00419BEFFC087FF1A003FB775BFF00A0CDF7FE043FF8D001FDBBADFF
            00D066FBFF00021FFC6800FEDDD6FF00E8337DFF00810FFE34007F6EEB7FF419
            BEFF00C087FF001A003FB775CFFA0CDF7FE043FF008D001FDBBAE7FD066FBFF0
            21FF00C6800FEDDD6FFE8337DFF810FF00E34007F6EEB7FF00419BEFFC087FF1
            A003FB775BFF00A0CDF7FE043FF8D001FDBBADFF00D066FBFF00021FFC6800FE
            DDD6FF00E8337DFF00810FFE34007F6EEB7FF419BEFF00C087FF001A003FB775
            CFFA0CDF7FE043FF008D007ED3FF00C137AE2E2EBF650F0DCD733C93486EAF32
            EEC589FDE9EE68133E9EA041401F8DBFF052DF8DF7BE3CFDA2EEFC27A16AD3A6
            93E06B71A4288662AAF787E7B96E0F50E4467FEB9505247CC1E17F1FF8B3C23E
            25D2BC53A56B7782F748BC86F60DD3B95DF1B86008CF232391E94058FE82FE19
            F8E74AF899F0F7C3BF10345903D978834D82FE2E72577A0250FBA9CA91D88341
            274D400500140050014005007E377FC14FB55D4ED3F6A9BE86D751BA8631A2D8
            1D91CCCA3387EC0D0347A67FC120F50BFBDF88BF1056F2FAE270BA2DA9512CAC
            C01F3CF4C9A019FA8B4082800A002800A002800A002800A002800A002800A002
            800A002800A002800A002800A002800A002800A002800A002800A002800A0028
            00A0064B22C513C8EC15514B127A0149BB1518B949247E27FC47F10378AFE20F
            893C4CC493AAEAB7579CFA3CACDFD6BE4ABCB9AA49F99FD139551587C152A6BA
            451CED647A0140050014005001400500140050014005001400530B5CB1A7EA37
            FA4DE43A8E977D7167756EE2486782431C91B0E85594820FB8A71938BBA32AB4
            69D78F2545747D81F003F6FEF11E8135B7867E32B3EB1A692B1C7ABA2FFA5403
            A665038907FB5F7BD735EAE1B3271F76AFDE7E7D9E704D3A89D6C068FB1F7DF8
            7BC45A278AF47B5D7FC3BA9417F617882486785C32B29F7AF6A32535789F9857
            C3D4C34DD3AAACD1A554626478BF5B83C35E14D67C45738F2B4BD3EE2F24CFF7
            638D9CFE82A2A4B962D9BE169FB6AF0A7DDAFCCFC45B9B99AF2E65BBB972F2CE
            ED248C7AB313927F3AF9193BB6CFE8EA10F674E315D111D49B05001400500140
            02B32306562194E4107041A69DB5264949599FAC7FB1EFC5D5F8B1F07F4F92F6
            E449AC686069D7E09F98B201B1CFFBCB835F4D82AFEDA92BEE8FC2B8A32C796E
            3A492F765AA3DCABB0F9B0A002800A002803F273F6D4F118F117ED11E252AFB9
            74E31580E781E5A007F9D7CCE3E7CD5D9FB8F07E1FD865707DF53C36B88FAA0A
            002800A002803EBDFF00826E786C5FFC4DF107895E3E34BD2C428C47795F91FF
            008E0AF5B2A8FBEE47E7BC7F5F970D4E97767E8C57BA7E4C14005001401475DD
            6B4FF0EE8D7BAF6AD709059D840F713C8E7015146493F954CA4A2AECD68D1957
            A8A9C377B1F8E9F1C3E28EA1F183E25EB1E36BD6610DCCA63B3898FF00AAB65E
            235F6E393EE4D7CB626B3AD51C8FDFB24CB6195E0E3452D7A9C1D739EC050014
            005001400502347C37AADC685E21D335AB56DB3585E437319F46470C3F51574D
            F2CD339F1B4956C3CE0FAA3F6EB4AD42DF55D2ED354B56DD0DDC11CF19F55650
            41FC8D7D7C5DD267F38D683A752507D1D8B54CCC2803F25FFE0AF5FF0025EBC2
            3FF62845FF00A5B754148E1BFE09AFF0FF00C11F11FE3DDCE85E3EF09E95E21D
            39747B8985AEA56A93C41C1186DAC08C8F5A019FA91FF0C95FB30FFD102F01FF
            00E08ADFFF0089A09B87FC3257ECC3FF00440BC07FF822B7FF00E2681DC3FE19
            2BF661FF00A205E03FFC115BFF00F13405C3FE192BF661FF00A205E03FFC115B
            FF00F13405C46FD923F6606183F00BC0BF868900FE4B405CC9D4FF00623FD93F
            56464BAF817E1A40DD7ECD13DB1FC0C4CA450173CEFC51FF0004BEFD937C408E
            34BF0F6BDE1C76E8DA66B32BE0FD2E7CD1405CF04F885FF047FBA8E396EBE16F
            C598E76E4A59EB767E5FE1E7459C9FF800A0773E43F8B9FB1EFED05F058C971E
            31F87F7AFA7C67FE421603ED56C47625D33B7E870680B9E47A4EB1ABF87F5283
            57D0F53BBD36FED1C490DCDACCD14B138E85594820FD2803EF0FD9A7FE0A97E3
            1F0A4B69E14F8FF0C9E23D20158975C8100BFB75E9995471381DC8C3FF00BC68
            068FD37F02F8FBC1DF12FC3769E2EF037882CF58D2AF503C5716D2061FEEB0EA
            AC3B83C8A093A0A002800A002803CC756FD987F675D7B53B9D6B5AF825E0BBEB
            FBD91A6B8B99F4681E49643C96662B924FAD00759E07F877E03F869A54BA1FC3
            DF08691E1CD3E79CDD4B6BA65A25BC4F315552E5500058AA28CFA28A00E8A800
            A002800A00F93FF6B6FDBF3C0BFB3DC571E14F09A5BF897C6E5085B459336D64
            4F46B865E73FEC0E4FA8EB40D2B9F927F16BE34FC4BF8E3E2897C59F12FC5577
            ABDE312218DDB6DBDAA13FEAE1887CB1AFB01C9E4E4E4D033B2F817FB21FC6FF
            00DA06E51FC17E1792DF49DC049ABDFE60B441EA188CB9F6504D0173F407E10F
            FC127BE0F785E38350F8B5AFEA3E31BF1867B4B791ACAC41EEA761F35FEBBD7F
            DDA0573EB6F02FC17F84BF0C6DD2DFE1FF00C38F0EE83B176F9B65A7C69330FF
            006A5C6F73EEC49A0476400030001F4A005A00280296ABA268BAEDA3E9FADE91
            65A85AC830F05D5BA4B1B7D558106803C1BE247EC0BFB2BFC4A5965BCF86167A
            0DEC80E2F3C3EC74F6427BF971FEE58FFBD19A00F8F7E307FC1243C5BA3C736A
            7F063C710EBB0AE5974DD5945BDCE3B2ACABFBB73F50941573E1FF00885F0B3E
            217C29D65F40F885E11D4B44BC4380B7501557F756E8C3DC1A02E751F033F697
            F8BDFB3CEB6BAA7C3BF13CD0DA48E1AEF4AB8265B2BA1DC3C44E01C7F12E187A
            D0163F5CBF64EFDB5FE1FF00ED3D627478A03A1F8C6CE0F3AF34795B7074180D
            2C2FFC69923D08C8C8E4641347D1D40842030208C82306803CE34FFD9B7F67FD
            275D8BC51A67C1AF07DAEAF0DC1BA8EFA1D22159D26CE7CC0E1721B249CD0059
            F17FECFF00F03FC7FAE4DE26F1BFC26F0A6BBAB5C2A24B7BA86970CF33AA2855
            05D949200000F614018BFF000C95FB30FF00D102F01FFE08ADFF00F89A0770FF
            00864AFD987FE881780FFF000456FF00FC4D0170FF00864AFD987FE881780FFF
            000456FF00FC4D0170FF00864AFD987FE881780FFF000456FF00FC4D0170FF00
            864AFD987FE881780FFF000456FF00FC4D0170FF00864AFD987FE881780FFF00
            0456FF00FC4D0173F397FE0A93F0BFE1CFC31F1B781ECBE1DF82345F0DDBDEE9
            B7725CC7A659476EB332C91852C100C9009EBEB40D1E7BFF0004E8F03783BE21
            7ED2569E1CF1D78634CD7F4B7D1EF666B3D46D96784BA84DADB5811919383403
            67EAE7FC3257ECC3FF00440BC07FF822B7FF00E26815C3FE192BF661FF00A205
            E03FFC115BFF00F13405C3FE192BF661FF00A205E03FFC115BFF00F13405C3FE
            192BF661FF00A205E03FFC115BFF00F13405C3FE192BF661FF00A205E03FFC11
            5BFF00F13405C3FE192BF661FF00A205E03FFC115BFF00F13405C3FE192BF661
            FF00A205E03FFC115BFF00F13405CF41F09F83BC29E03D121F0DF82FC3BA7E87
            A55BB334565616EB0C2858E4908A00193408D8A00E2BE347C49B0F843F0AFC4F
            F12351285342D3A5B9891CF12CF8DB147FF0290A2FE3401FCF8EA7A86A9E28D7
            AEB55BE9A4BAD4756BB7B89A4639696695CB313EE598FE741676BF1DBE0CEB5F
            033C690F83B5B91A5967D32CF524729B789E20E57EAA4907E94091FA39FF0004
            99F8C27C4BF0AF5BF83FA9DD6EBCF085E1BCD3D58F26C6E58B3281E8B37984FF
            00D755A04CFBCA810500140050014005007E327FC151BFE4EB6FFF00EC0961FC
            9E8291E9DFF047AFF928FF0010BFEC096BFF00A3CD0267EA6D020A002800A002
            800A002800A002800A002800A002800A002800A002800A002800A002800A0028
            00A002800A002800A002800A002800A0028038BF8D1E211E15F84FE2DD7CC9B1
            AD348BA31B67A48632A9FF008F1159577CB4E4CF432AA3EDF1B4A9F9A3F17DD8
            BBB3B756249AF926EEEE7F44C23C9151EDA0948A0A002800A002800A002800A0
            02800A002800A002800A002803DE7F65CFDA7B5DF819E238B4CD5669AF7C237F
            285BDB3CE4DB93C79D167A11DD7A30F7E6BBF078C7425CAF63E4F8938769E6D4
            5D4A6AD516DE7E47EA7E8BACE99E21D2AD35CD16F62BBB1BE8567B79E2395923
            619047E15F4519292BA3F14AD4A7426E9D45668F25FDB17C4BFF0008BFECE5E3
            3BA47DB2DEDA269A833CB7DA2558987FDF0EC7F0AE7C64B928C99EDF0C61FEB1
            9A528F44FF0043F246BE58FDF02800A002800A002800A00FA17F624F8BFF00F0
            AC7E305A691A95D797A378A4AE9D73B8E163989FDCC87FE047693E8F9ED5DF97
            D7F655395ECCF8FE31CAFEBF817560BDE86A7EA8039AFA43F140A002800A008A
            EE74B5B59AE643848919D8FA003269376572A11E7928F99F8A9F12F5C93C4BF1
            0BC47AECAFBCDE6A771206F55DE40FD00AF93AF2E6A8D9FD139551F6183A74FB
            239AAC4F402800A002800A6268FD0FFF00826C7870D9FC3FF11F89648F9D4751
            58637C7548D3047E66BDECAE36A6E47E49C7D88E7C5C292D923EC6AF50F800A0
            02800A00F8CBFE0A1DF1B4687E1EB4F839A0DE62FB595177AB143CC7680FC919
            F7760491FDD5F46AF2B32C47247D9C7767E81C0F947D62B3C6D55EEC763F3DEB
            C13F5B0A002800A002800A002800A68992BA68FD86FD99BC463C55F01FC17AB6
            FDCE34B8ED9FD730E62E7FEF8AFAAC2CB9E8C59FCFD9FE1FEAF98D58799E9F5D
            078E1401F92FFF00057AFF0092F5E11FFB1422FF00D2DBAA0A462FFC128BFE4E
            42EBFEC0573FCC500CFD82A090A002800A002800A002800A0064B1453C4F04F1
            2491C8A55D1D415607A820F51401F2AFED15FF0004EEF831F1AA1B9D67C35631
            F83FC4EE0BADE69F1058267FFA6B08C291EE30681DCFCA7F8EFF00B3A7C4FF00
            D9DFC4C7C3BF10B4468A198B7D8B518416B5BC41DE37F5E99538233D281A66A7
            ECDDFB4FFC45FD9B3C591EB5E14BF7B8D26E1D7FB4B4899C9B7BA4EFC7F0BE3A
            30E6806AE7ED6FC0AF8E9E05FDA0BC0769E3AF03DF89229311DDDA3B0F3ACE7C
            7CD1483B1F43D08E45049E894005001401F8E7F1CBF6E9FDA6FC27F183C5FE1A
            D07E22CD6DA7699ABDC5B5B422DE33B2356200C9141491F70FFC1393E32FC43F
            8DFF0005B5BF14FC4AD79B56D4AD3C4B3D8453322A15816DAD9C2E07FB5239FC
            68133EABA0414005007C19FB7B7EDED17C33FB6FC1AF83BA947378A8A98757D5
            2221934B04730A1E867C75FEE74FBD9001A47E57C30EBDE2DD7520B78AF356D5
            F55B80AA881A69EE6673D00E4B3126819FA65FB247FC13274CD1A0B2F1FF00ED
            0F6E97BA8B859EDBC38AD986DFB8FB430FBEDFEC8F947A9A04D9FA11A6E9BA76
            8F630E99A4D8C167696E8238A08230888A3A00A381408B340050014005001400
            5001400500737E3DF86FE05F8A1A14DE1BF1F7862C35AD3E652A62BA84315CF7
            56EAA7DC11401F9A9FB51FFC12F75FF0B8B9F18FECFA6E35AD3812F2E832B66E
            A11FF4C58FFAC03FBA79FAD034CFAAFF00613FD91EC7F672F020D77C496B14BE
            39F10C2AFA8CD804D9C4795B643D80EAC7BB7B01403773EA4A0432762B0C8CA7
            042923F2A00FC54F177EDFBFB54E9BE2BD6B4EB3F8973476F6BA8DCC1127D9A3
            F9516460A3A7A0141563F4B3F612F89BE33F8BBFB38E87E38F1F6AEDA96B3777
            97D14B70C814B2C770E883038E14014099F415020A002800A002800A00FCB3FF
            0082C1FF00C940F87BFF0060ABDFFD1B1D0347997FC12DFF00E4EB2CBFEC077F
            FC928067ECCD020A002800A002800A002800A002803F3E3FE0AD9F17FF00B23C
            19E1CF837A6DD627D6E73AA6A0AA79F222CAC6A7D8B9638FF6450347C2FF00B2
            07C346F8B1FB45782FC2524065B4FED05BDBD18E3ECF07EF24CFE0B40D9F657F
            C15E3E1966DFC19F162CADB0233268B78EAB803F8E227EBF381F4A048F94FF00
            614F8BFF00F0A73F68FF000D6AF7775E4E95ACC8746D489385F26720063ECAFB
            1BFE0340D9FBA3412140050014005001401F8C9FF0546FF93ADBFF00FB02587F
            27A0A47A77FC11EBFE4A3FC42FFB025AFF00E8F34099FA9B4082800A002800A0
            02800A002800A002800A002800A002800A002800A002800A002800A002800A00
            2800A002800A002800A002800A002800A00F9EBF6EDF118D07F678D5ED43ED7D
            5EE6DEC060F382FBCFFE8BAE2CC27CB459F51C2187F6F99C1B5B6A7E57D7CC9F
            B905030A002800A002800A002800A002800A002800A002800A002800A00FB9FF
            00E09E9F1D67F3AE3E0AF88AF4BC586BAD15A46CEC3D648467B7F101EB9F5AF6
            B2CC47FCBA91F97F1C64CA36C7D25EBFE6767FF0525F11FD83E15681E1A4936B
            EADAC89D803F7A38226C8FFBEA48CFE15B6693B5251EE79DC0543DA63E559FD9
            5F99F9CB5F3E7EC0140C2800A002800A00280155DA360E8C5594E4107041A6B4
            77444A0A517196C7EBB7ECAFF1797E327C20D275DBCB9126B360834FD5413F31
            B88C01E61FF7D76BFD588ED5F5184ADEDE927D4FC1388B2C79563A74D2F75EA8
            F5EAEA3C20A0028038CF8CDE225F09FC2AF15F8859B1F62D2AE2407DF611FD6B
            2AD2E5A6D9DF95D2F6F8DA74FBB47E2EB31662CC4924E493DCD7C93D5DCFE8A8
            2E58A5D82914140050014005007EB17EC55E1C1E1DFD9E3C36A63D8FA8896FDC
            11CE6473FE15F51828F25147E0FC5588FAC66951AE9A7DC7B9D759F381400500
            6278D7C5BA47813C29AA78BF5D9C4563A5DB3DC4A73C9C0E147B93803DCD4549
            AA7172674E130D3C6568D1A7BB67E367C4CF1EEAFF0013BC77ACF8E75C90B5D6
            AD72D2EDCE4471F48E31ECAA1547B0AF94AF55D69B933FA0B2BC0C32EC2C2841
            6C8E62B23D00A002800A002800A002800A00FD31FF008278F893FB5BE094FA2C
            92EE9347D5258F1FDD8DC0651F9EEAFA2CB67CD46DD8FC5B8DF0FECB31F69FCC
            8FA92BD13E342803F25FFE0AF5FF0025EBC23FF62845FF00A5B754148C5FF825
            17FC9C85D7FD80AE7F98A019FB0541214005001400500140050014005001401C
            AFC4CF85FE06F8C1E10BDF037C42D02DF55D26F930C920C3C4F8F96489FAC6EB
            D9873F8122803F15BF6BBFD91BC57FB2FF008C7ECECF36A9E12D4E466D235629
            82CBD7C99B1C2CAA3F06EA3B80157B98BFB2C7ED2BE29FD99FE24DB78AF4A925
            BAD12F196DF5BD2C3FC9776D9E4807812264B29F5C8E84D00CFDD2F04F8CFC39
            F10FC27A578DBC25A9477FA46B36C975693A1E191867047661D083C820834126
            DD001401FCFBFED2BFF25FBC7DFF0061EBAFFD0CD0523F49FF00E0917FF26EBE
            24FF00B1C6E7FF0048ED28133EE1A041401F267EDF7FB5DA7ECF9E07FF008447
            C197C9FF0009CF88A164B565393A7DB9E1AE08ECDD93DF9EDC8347E36430EADE
            23D5D20852E2FF0052D467DAA066496799DBF36624D033F607F614FD87F48F81
            5A2DB7C46F883A7C379E3DD4610C8B22865D26261FEAD33FF2D08FBCDD4741DE
            815CFB168105001400500140050014005001400500140050014005004771FF00
            1EF2FF00B8DFCA803F9CDF1E7FC8F3E22FFB0B5DFF00E8E6A0A47EC5FF00C132
            3FE4D13C35FF005FFA9FFE95C94099F55D020A002800A002800A00FCB3FF0082
            C1FF00C940F87BFF0060ABDFFD1B1D0347997FC12DFF00E4EB2CBFEC077FFC92
            8067ECCD020A002800A002800A002800A006C922448D2C8C151016663D001D4D
            007E0F7ED9DF171FE32FED0FE29F13437064D3ED2E4E99A78CF02083E40476E4
            827DE8291F587FC121BE1499AFFC63F19EFEDBF776C89A069CEC383236D96761
            EE144433E921A04CFB27F6C8F857FF000B83F673F18F856DEDFCED420B33A9E9
            E3193F68B7FDE00A3D5943A0FF007A811F8351493DA5C2CD1318E681C32B0EAA
            C0F07F034167EF7FEC95F1662F8CFF0000BC29E32698497BF635B2D439C91730
            8D8F9F73807F1A0867B0500140050014005007E327FC151BFE4EB6FF00FEC096
            1FC9E8291E9DFF00047AFF00928FF10BFEC096BFFA3CD0267EA6D020A002800A
            002800A002800A002800A002800A002800A002800A002800A002800A002800A0
            02800A002800A002800A002800A002800A002803E28FF8297788CC3E1DF09785
            A39306E6EA6BC9533D55542A9FCC9AF273595A0A27E89E1FE1F9ABD4ACFA2B1F
            00D7847EAEB60A002800A002800A00F70F0B7EC6BF1DBC63E1CD37C55A2787EC
            DF4FD56DA3BBB677BC55668DC654907A641AED8602B4E2A491F2F88E2ECB70D5
            654A72D51A4FFB097ED188323C3162DECB7E955FD9D5BB18AE35CAFF009BF066
            2EA9FB1C7ED1DA521924F86B753A2F56B7B9824FD03E4FE5532C0578F43A2971
            6E5555D954B1E6BE25F0078E3C18FB3C59E10D6348E7686BCB3922463ECCC307
            F035CF3A33A7F123D8C366584C5EB46A2660D64CEE0A002800A002800A002803
            7BC07E2DBFF0278CB47F17E992325C695771DC0DA79201F987E2323F1AD69547
            4E6A48E1CC7091C6E167465D51F4BFFC1417C7F6BE31D7BC0B6FA7CEB25A8D0F
            FB4D769C80D70DD3F28D6BD0CCAA29B8A47C770460A5868D7725AA76FB8F92AB
            CB3EFF00A85200A002800A002800A002811F4C7EC21F17FF00E15F7C541E13D4
            EEBCBD23C5416D5B71C2A5C8FF0054DF8E4AFF00C0ABD1CBABFB3A9CAF667C57
            1A655F5DC27B782F7A3F91FA7BD6BE88FC682800A00F9EBF6ECF127F607ECF3A
            CDBC726D97559EDEC9467EF2B382E3FEF906B8B30972D167D4F07D0F6F9A43CA
            E7E57D7CC9FB905001400500140125AC0F757315AC7F7A6758D7EA4E29C55DA4
            655A5ECE9B93E88FDACF869A1A786BE1F78734158F61B1D32DA165F46118DDFA
            E6BEBA94796091FCEB985575B15526FAB674B5A1C614005007C23FF0511F8D7B
            DECBE0D68777C2EDBDD58A377FF96711FF00D088FA578D99E23FE5D23F4BE05C
            9EEDE3AAAF43E17AF14FD41316800A002800A002800A002800A00FB73FE09A1E
            24F2B59F17F84D9F027820BE504F52A4A1FD1ABDACAA7F144FCCBC41C3FBB4AB
            A5E47DF35EC9F9885007E4BFFC15EBFE4BD7847FEC508BFF004B6EA82918BFF0
            4A2FF9390BAFFB015CFF00314033F60A8242800A002800A002800A002800A002
            800A00E2FE30FC26F09FC6BF87FAA7C3EF18D924F65A8C4551C8F9EDE503E495
            0F6653CD007E0D7C6DF847E24F81DF12B58F871E278585C69B3110CD8C2DC407
            98E55F665C1A0B3ECEFF008257FED272E81E24B8FD9F7C53A87FC4B75967BBD0
            9A56E21BBC65E119E82403207F787FB468259FA974082803F9F7FDA57FE4BF78
            FBFEC3D75FFA19A0A47E93FF00C122FF00E4DD7C49FF00638DCFFE91DA50267D
            C3408E5FE27FC43D03E14F8075BF883E26B858B4FD12D1EE64C9E5C81F2A0F52
            C7000F53401F815F197E2B788FE357C46D67E2278A2E19EEB54B8678E32D9582
            107E4897D95702828FBCBFE0981FB26453C11FED1FE3FD30306668FC2F6B3270
            769DAF7841F70553E85BFBA681367E95D020A002800A002800A002800A002800
            A002800A002800A0028023B8FF008F797FDC6FE5401FCE6F8F3FE479F117FD85
            AEFF00F47350523F62FF00E0991FF2689E1AFF00AFFD4FFF004AE4A04CFAAE81
            0500140050014005007E59FF00C160FF00E4A07C3DFF00B055EFFE8D8E81A3CC
            BFE096FF00F275965FF603BFFE494033F6668105001400500140050014005007
            86FEDA7F1717E0CFECEFE29F13417022D4AF2DFF00B334E19F98DC4FF2023D76
            8258FB034023F089166B99C222BCB2CAD80002CCEC4FE64934167EFAFECA7F08
            A2F81FF00FC23E0068552FE0B25BBD508EAD7B3FEF26C9EFB59B603FDD45A086
            7AD1008208C83401F839FB68FC1F6F827FB45F8AFC276D6A61D2AF2E3FB5F49E
            30A6CEE32EAABEC8DE647F58CD0523EA8FF8247FC5FF00B26B7E26F82DA9DD61
            2FA31AC69A8CDFC69859547E054E3EB4099FA774082800A002800A00FC64FF00
            82A37FC9D6DFFF00D812C3F93D0523D3BFE08F5FF251FE217FD812D7FF00479A
            04CFD4DA04140050014005001400500140050014005001400500140050014005
            00140050014005001400500140050014005001400500140050014005007E6AFF
            00C145BC49FDABF196C34257CAE8FA546A403C032316AF033495EA289FAFF015
            0E4C14EADB767CA95E59F78140050014005004B676935FDE41636CBBA6B89162
            8D7D598E00FCCD5455E4918D79AA74E53EC8FDB6F0568D07877C21A2E856EBB6
            2B0B082DD07A05403FA57D7538F2C123F9CF1951D6C44EA776CDAAB399B0A00A
            F7DA769FA9DB4967A958C17504AA55E29A30EAC3D083C1149A4F465C2A4E93E6
            83699F29FED09FB087827C63A75DF897E13D943E1EF1046A65FB045F2D95E11C
            9509D2263D8AE17D47391E6E272F854F7A1A33ED722E31C4E0E4A962DF343BF5
            47E746ABA5EA3A26A575A3EAD6925ADE59CAD04F0C8B868DD4E0823EB5E0CA2E
            0ECCFD7A85686229AA94DDD32AD49A8500140050014005313D8D1D6BC5F79E2F
            7B46BC94BFF64DA45A54609CED485768FF001FC6B4AAE4EDCC79F81851829FB2
            EFA99D591E8F50A002800A002800A002800A0096CEEEE2C2EE1BEB395A29EDE4
            596275EAACA7208FC453527177467569C6B41C25B33F60FF00674F8AB6DF17FE
            1468DE2A1286BD110B6BF4CE4ADC20C367EBD7F1AFAAC356F6D4D48FC033CCBA
            596636745ED7BAF43D36BA0F1C2803E28FF8298F88C41E1AF0778515F0D797B3
            DFB007AAC49B39FC651F957939ACED0513F44F0FF0FCD88A95DF4FD4F806BC33
            F570A4014005001401D9FC18F0EFFC259F15FC27E1D29B96FB56B689C63A2EF1
            93F956F868F3D58A3CACEEBAC3E02AD4F23F6851762851D00C57D61FCF4DDDDC
            5A041401CA7C52F881A47C2FF01EB1E38D6A50B06996ED22A93CC9274441EA59
            881F8D655AA2A507367765D829E6189861E1D5FE07E36F8C7C57AB78E3C51A9F
            8B75D9CCB7DAADCBDCCCC4E7058F0A3D80C01EC2BE56A547524E4CFE82C0E121
            82A11A14D68918F599D614005001400500140050014005007D0FFB07F897FB03
            F682D32D24976C5AB5ACF64573F79CAE57F506BD0CB65CB5ADDCF8FE36C3FB6C
            B5C97D967EA757D19F8A20A00FC97FF82BD7FC97AF08FF00D8A117FE96DD5052
            317FE0945FF272175FF602B9FE628067EC150485001400500140050014005001
            40050014005007C33FF054BFD9FE2F1C7C30B7F8CDA15886D67C1D88EFCA2FCD
            369EED824FAF96E41FA337A50347E53785BC49AAF83BC49A678A743B87B7BFD2
            6EA3BBB7910E0ABA30239FC2828FE82BE0BFC48D3BE2EFC2EF0DFC44D35D4C7A
            D58453C8ABFC12E3122E3B6181A083B5A00FE7DFF695FF0092FDE3EFFB0F5D7F
            E8668291FA4FFF00048BFF009375F127FD8E373FFA47694099F70D023F347FE0
            AD5F1DA4371A17ECFDA1DE6115135BD7423752722DA16FC9A420FF00D33340D1
            F14FECD7F05F50F8F9F18FC3FF000E6D44896977389B529D3FE58D9A7CD2B67B
            123E51FED30A06CFDF5D0743D2BC33A258787743B28ACF4ED32DA3B4B5B78976
            A45146A15540EC000050497E800A002800A002800A002800A002800A002800A0
            02800A0028023B8FF8F797FDC6FE5401FCE6F8F3FE479F117FD85AEFFF004735
            0523F62FFE0991FF002689E1AFFAFF00D4FF00F4AE4A04CFAAE8105001400500
            14005007E59FFC160FFE4A07C3DFFB055EFF00E8D8E81A3CCBFE096FFF002759
            65FF00603BFF00E494033F6668105001400500140050014005007E587FC15BFE
            2FFF006CF8EFC37F05F4DBADD6FE1EB6FED6D4914F1F6A9C622523D562CB7D26
            141491E0BFB047C20FF85BDFB48F872D6F2D7CDD27C3B27F6E5FE4654AC0418D
            4F6E65D9C7701A8067EE48000C0E828242803F3F7FE0ADDF083FB6FC09E1BF8C
            BA6DAE6EBC397074BD45D4726D27398D98FA24A303FEBB1A068FCEFF00801F14
            2EBE0D7C63F0A7C46B791D63D23508DAED57F8ED58EC9971DFE466C7B8140D9F
            D0569D7F6BAAE9F6DA9D8CCB35BDDC293C3221CABA3004107B820D04962800A0
            02800A00FC64FF0082A37FC9D6DFFF00D812C3F93D0523D3BFE08F5FF251FE21
            7FD812D7FF00479A04CFD4DA0414005001400500140050014005001400500140
            0500140050014005001400500140050014005001400500140050014005001400
            5001400138A00FC83FDAB3C47FF0947C7EF17DFA49BE286F4DAC47D16350B8FC
            F35F2F8D973D667EF5C3187FABE594D77573C9AB90FA10A002800A002803BFF8
            01E1D3E2BF8D1E0DD0C26E136AD048C31D5633E61FD12BA7091E7AD1478D9FD7
            FABE5D5677E87ECAAA8450A06001815F547F3F3D58B4082800A002803F39BFE0
            A29F0C6D3C39E3CD2BE20E996CB145E2189A1BBDA300DC46386FA95EBF415E0E
            674B964A6BA9FACF026632AD425859BF8763E43AF28FD082800A002800A00466
            0A0B31E00C9A71577633AB2E5836FB1CCF81AF1AF6DF52958F26F9C8FA102BBB
            1B0E47147CB70C625E2635A4FBFEA74F5C27D6F50A4014005001400500140050
            01401F57FF00C13EFE2F9F087C459FE1C6AB75B34DF140FF0046DC7E54BC4190
            3FE06A08FA851DEBD4CB2BF24FD9BD99F05C7194FD670CB1705EF477F43F49AB
            DF3F210A00FCD8FF00828E6BCF7FF19F4BD083E62D2B448DB1E924B2C85BFF00
            1D54AF03359DEA28F63F5EE01A0E1829D5EECF946BCB3EF42800A002800A00FA
            13F611F0E1D7BF687D22E5E3DD16916D737CFC74C21553FF007D3AD77E5D1E6A
            D73E438D711EC72C715D5D8FD51AFA33F120A630A047E78FFC1433E36FFC241E
            27B5F83DA15DEEB1D0C8B9D54A37125DB0F9233EA114E4FF00B4D8EAB5E1E678
            8E67ECA27EADC0B93FB2A6F1D516AF45E87C715E41FA3050014005006E781BC2
            3A9F8F7C5FA4F83B478CBDDEAD7496C9819DA09F998FB0193F856B4A9BAB3515
            D4E2C7E32181C3CEBCF648ED7F698F87FA7FC30F8C5AC782B4987CBB3B086CC4
            3FED06B68D89FC493F8D698BA4A8D57047070F63E5996096225BB6FF0033CBAB
            98F702800A002803B4F82BE216F0AFC5AF096BCADB7ECBAB5BE4FA2B38427F26
            35BE1A5C9562CF2B3AA1F58C0D587933F67E3759635910E5580607D41AFAB47F
            3D35CAEC3A988FC97FF82BD7FC97AF08FF00D8A117FE96DD5052317FE0945FF2
            72175FF602B9FE628067EC150485001400500140050014005001400500140050
            067788B40D2FC55E1FD4BC31ADDB2DC69DAB5A4B6575137478A4428E3F226803
            F9E7F8A9E02D43E177C49F137C3BD532D71E1DD52E34F2E463CC58DC84907B32
            ED61ECC282CFD31FF82497C4D935DF865E24F8657B725E6F0DDF2DDDB213F76D
            E707FF006756A0967DF1408FE7DFF695FF0092FDE3EFFB0F5D7FE8668291FA4F
            FF00048BFF009375F127FD8E373FFA47694099F6D6A17D69A5D85CEA77F3AC36
            B690BCF3CAC70123452CCC7D8004D023F9EEF8E7F12AFF00E307C5EF167C48D4
            198B6B9A9CB3C2AC7262B7076431FF00C063545FC28291FA1FFF000494F83F1E
            95E0EF10FC65D46D7FD27599FF00B334F761CADBC5CC847D5CE3DF028133F426
            81050014005001400500140050014005001400500140050014005004771FF1EF
            2FFB8DFCA803F9CDF1E7FC8F3E22FF00B0B5DFFE8E6A0A47EC5FFC1323FE4D13
            C35FF5FF00A9FF00E95C94099F55D020A002800A002800A00FCB3FF82C1FFC94
            0F87BFF60ABDFF00D1B1D0347997FC12DFFE4EB2CBFEC077FF00C928067ECCD0
            20A002800A002800A00280286BFAE69BE19D0B51F11EB370B6F61A55ACB7B752
            B748E18D0BBB7E001A00FE7AFE307C45D4FE2D7C50F13FC48D5D98DC7883529A
            F02139F2A22D88A31EC918441ECA2828FD3AFF008251FC1FFF008453E136ABF1
            4F51B5D97DE2DBAF2AD9997E61690E40C7B162C68133EE9A041401C5FC66F877
            A7FC57F85BE26F87BA9461E2D6B4E9AD949192921525187B86008FA5007F3DFA
            FE89A8786B5CD43C3DAAC262BCD32EA5B4B8423EEC91B156FD45051FB3BFF04D
            EF8C23E2A7ECD9A56937F75E6EB1E0A94E837619B2CD0A00D6CFF43132A67B98
            9A8133EA7A0414005001401F8C9FF0546FF93ADBFF00FB02587F27A0A47A77FC
            11EBFE4A3FC42FFB025AFF00E8F34099FA9B4082800A002800A002800A002800
            A002800A002800A002800A002800A002800A002800A002800A002800A002800A
            002800A002800A0028029EB57A9A6E917BA8BB055B5B792624FF00B2A4FF004A
            993E58DD9AD187B4AB18F768FC48F136ACDAF788F55D6D892750BD9EEB9FF6DC
            B7F5AF92A92E69367F4660A92A1878535D119B599D4140050014005007D23FB0
            27873FB6FE3EDAEA1245BA3D22C27B9DDFDD7202AFF335E96590E6AD7EC7C5F1
            C623D8E5DC8BED33F512BE84FC602800A002800A00F93BFE0A37A6C573F07B4C
            D45D417B3D5A3D87D37A906BCCCD15E8A3EDF8126E39835DD1F9B75F3E7EC814
            00500140050052D6AE45A69177704E3642DFCB15B61E3CD5523CCCE2B7B0C0D5
            9F91CCFC3053FD9377237F15C9FF00D04577665A4D23E5F81EF2C3549F77FA9D
            9D7967DDDC2800A002800A002800A002800A00B3A5EA77FA2EA569AC69774F6D
            7B633A5CDBCC870D1C88C19587B8201AA8C9C249AE8635E8C7134DD296CF43F6
            47E07FC4FB1F8C1F0C343F1D5A6C49AF6DC2DEC2A7FD45D27CB2A7AE03038CF5
            041EF5F5787AAAB53523F9F337C04B2DC64E84BA3D3D3A1DDD6C79A7E4D7EDA9
            AC8D6BF694F17BA3EE8ACDEDACE3F6D96D1861FF007DEEAF99CC25CD5D9FB9F0
            7D1F6394D3BF5BBFC4F0FAE23EA02800A002800A00FB5FFE099BE1C13F893C67
            E2C78FFE3CECADB4F4623AF9AECEC07FDF95FCC57B19543594CFCD3C42C45A34
            A879DCFBFABDB3F2F0A00F3FF8EBF1534FF839F0D357F1A5E3235C41118AC616
            3FEBAE586235C7719E4FB0358622B2A14DC99EA64F974B33C5C28C76BEBE87E3
            AEB1AB6A1AFEAD79AE6AD74F717B7F3BDCDC4AE72CF23B166627D4935F2B3939
            C9C9F53FA070F42386A51A50D96854A9360A002800A00FB63FE09D1F08BEDDAB
            EA7F17756B5262B106C34C2CBC194F3238FA0C0FC6BD8CB28EF519F9A71DE696
            8C70507BEE70FF00F0512D2469FF001EA0BE55C0D4F43B5B8271D4ABCB1FF28C
            5639A46D5933D2E02ACAA65D287667CBF5E69F7214005001400F86692DE64B88
            5CAC91307461D410720D38BB34CCEB439E9B8F74CFDACF865AFC5E28F879E1CF
            10C2DB9350D32DE7073EB18AFAEA52E78267F3A66147EAF8AA94FB3674D5A1C6
            7E4BFF00C15EBFE4BD7847FEC508BFF4B6EA82918BFF0004A2FF009390BAFF00
            B015CFF314033F60A8242800A002800A002800A002800A002800A002800A00FC
            74FF0082A978113C31FB4B0F13DB43B61F16E8D6D7B2301806E22CC0FF00F8E4
            711FC681A19FF04B1F1A3F873F6981E1D9262B6FE26D22E6D3667EF4D1E2543F
            82AC9F9D0367EC75049FCFBFED2BFF0025FBC7DFF61EBAFF00D0CD0523F49FFE
            0917FF0026EBE24FFB1C6E7FF48ED28133D9BF6E9F1EBFC3DFD96FC73AA5BCFE
            55D6A364348B739C64DCB08DC7FDFB327E54091F85514724D2A431A9679182A8
            1DC93C5059FD017ECCDE0283E19FC06F04F84218846F6BA4412CF818265917CC
            727DF2D8FC2820F4EA002800A002800A002800A002800A002800A002800A0028
            00A0028023B8FF008F797FDC6FE5401FCE6F8F3FE479F117FD85AEFF00F47350
            523F62FF00E0991FF2689E1AFF00AFFD4FFF004AE4A04CFAAE81050014005001
            4005007E59FF00C160FF00E4A07C3DFF00B055EFFE8D8E81A3CCBFE096FF00F2
            75965FF603BFFE494033F666810500140050014005001401F20FFC14EBE2FF00
            FC2BBFD9EE6F07E9F75E5EA9E37B81A72856C30B44C3CE47D7089EE1DA81A3F2
            13C15E15D4BC71E2ED1FC1FA3C2F2DEEB37B159C2AA324B3B01FD7340CFE857E
            1BF8274DF871E02D03C09A446896BA1D843669B46012AA0337E2D93F8D049D25
            0014005007E32FFC14CFE107FC2B9FDA16E7C51616BE5E99E33817528CAAE145
            C0F9651E83900E3DE8291A5FF04B7F8BFF00F0807C7D93C0BA85D797A678EAD3
            EC5B58E145EC597B76FA9CC883FEBA500CFD88A090A002800A00FC64FF0082A3
            7FC9D6DFFF00D812C3F93D0523D3BFE08F5FF251FE217FD812D7FF00479A04CF
            D4DA041400500140050014005001400500140050014005001400500140050014
            005001400500140050014005001400500140050014005001401E65FB4B788CF8
            57E05F8CB57493CB9174B9A289BFE9A38DABFA915862A7C94A4CF5F21C3BC4E6
            34A1E7F96A7E3BD7CA33FA0D2B248290C2800A002800A00FB93FE099DE1CDD77
            E31F15B267624160A48E84E5CE2BDACAA1F148FCC3C41C46B4E85FCCFBC6BD93
            F330A002800A002803E51FF828CDE2C3F06B4FB4279B8D5A2C7FC0549AF37337
            6A27DBF02C5CB306FB23F362BE78FD8C28185001400500739E3EBAFB3F86E750
            7066658FF335DD97C39AB267CAF17E23D8E5D25DF42BFC3788A787B7E3FD64CC
            DF971FD2AF3377AD63978220E397733EA7575E71F69D42800A002800A002800A
            002800A002803EC3FF0082787C5FFF00847BC617DF0AF56BADB63AF8FB4D8866
            E12ED07207FBEA3F12A2BD7CB2BF2CBD9BEA7E75C77957B5A4B1B4D6B1DFD0FD
            116E149AF70FCA773F17BE34EB1FF0907C5FF1AEB21F7A5D6BF7EF19FF00A67E
            7B84FF00C740AF93C4CB9EAB67F4364B47EAF80A74FB24719581EA8500140050
            01401FA57FF04E6F0D7F657C12BFD7E48F126B7AD4F22363AC5122463F27593F
            3AFA1CB23CB46FDD9F8CF1DE23DAE62A1D228FAAABD23E28338E6803F347F6F6
            F8D5FF0009DFC424F0068D77BF48F0C1292EC6CACB767EF1F7DA38FCEBE7F31A
            FED27C8B647EC1C15947D570FF005AA8BDE96DE87CB15E61F76140050014017B
            41D1750F11EB763A06956ED3DE6A3711DB411A8C967760A00FC4D5422E725147
            3E2B111C2D19569BD22AE7ECB7C21F879A7FC2CF875A278274F55C69F6CAB3B8
            1FEB2623323FE2C4FE18AFACA34952828A3F9EF33C6CB1F8A9D79757F81F18FF
            00C14D74810F89FC0DAE85FF008FBB1BDB427FEB93C6C3FF00471AF27368EB19
            1FA1787B57DCAB4BD19F14D78E7E94140050014005023F577F623F121F11FECE
            BE1BDF26E974DF3B4F719FBA2291828FFBE769FC6BE9F033E7A08FC278B30EF0
            F9A4FB3D4F78AEC3E6CFC97FF82BD7FC97AF08FF00D8A117FE96DD5052317FE0
            945FF272175FF602B9FE628067EC150485001400500140050014005001400500
            14005001401F9BFF00F0588F0F249A67C38F15AA61A09EFB4F6603A89163700F
            FDFA3F99A068F8CBF636D79FC37FB51FC35D4D24D85F5E86CF3ED700C247E3E6
            6281B3F7B6824FE7DFF695FF0092FDE3EFFB0F5D7FE8668291FA4FFF00048BFF
            009375F127FD8E373FFA4769409953FE0AE5E247D3FE0A785FC32B2606AFAE99
            9867AF9111FF00E3B4023F327E0DF874F8BBE2C7843C32067FB4B5AB4B7C7AEE
            956819FD104514704490C48152350AAA3A003802824750014005001400500140
            0500140050014005001400500140050014011DC7FC7BCBFEE37F2A00FE737C79
            FF0023CF88BFEC2D77FF00A39A8291FB17FF0004C8FF009344F0D7FD7FEA7FFA
            57250267D574082800A002800A002803F2CFFE0B07FF002503E1EFFD82AF7FF4
            6C740D1E65FF0004B7FF0093ACB2FF00B01DFF00F24A019FB334082800A00280
            0A002800A00FC62FF8297FC5FF00F8593FB435D786EC2EBCDD2FC1B00D3220A7
            2A67FBD337A1F98E33ED40D1D0FF00C12BFE0FFF00C271F1BEEFE22EA36BBF4D
            F045AF9D1B30CA9BD9B2B10FA85123FD5450367EBE504850014005007C87FF00
            0536F841FF000B17F67B9FC59A7DAF9BAA782AE06A285572C6D9B0930FC0156F
            A29A068FC7EF09F88F51F07F89F4AF156913B437BA4DE457903A9C1578D830C7
            E540CFE853E1678F34EF89FF000EBC3BE3FD29D5ADF5CD3E1BB1B4F0AECBF3AF
            E0DB87E14127534005001401F8C9FF000546FF0093ADBFFF00B02587F27A0A47
            A77FC11EBFE4A3FC42FF00B025AFFE8F34099FA9B4082800A002800A002800A0
            02800A002800A002800A002800A002800A002800A002800A002800A002800A00
            2800A002800A002800A002803E60FF008286F893FB1FE038D1D5F0DAE6AB6D6B
            81D484CCC7FF0045FEB5E7E652E5A36EE7D8F0461FDB667CD6F851F9935F387E
            D4140050014005001401FA6FFF0004F6F0DFF647C0C6D5E48F6CBABEA534D9FE
            F22E154FF3AFA3CB61CB46FDCFC578DF10AB665CABECA47D3D5E81F1C1400500
            14005007C49FF0531D655341F07787D5F0F25DCF76467AA84DBFCCD7919ACBDC
            513F45F0FE8DEBD4ABDB43E05AF10FD5829005001400502386F8A375B6D2CED0
            1C17919CFD00C7F5AF5F2B85E4E47E79C7B5F96953A3E66EF82EDCDB786AC948
            C6F4F33FEFA39AE2C6CB9AB33E8B85A8BA396D35DCDCAE53E8428185001401E9
            7F003E139F8C9E34BAF0886747FECABCB985D4FDD9D23263CFB16C0FC6BA70B4
            3DBC9A3C4CF734FECAA11ACBBA5F23CF352D3EEF49D42E74BBF85A2B9B495A19
            636EAAEA7047E62B0945C1D99EB51AB1C4535561B3D4AF526A14005001401A3E
            1BD7F51F0AEBFA7F88F489DA1BCD36E23B985D4E0865208ABA7374E4A48E6C5E
            1E38AA32A33D9AB1FB11E04F8A7A4F8E3E12DA7C4DB3910C1269AD773A83FEAE
            44426453E9820D7D4D3AAA74B9D763F01C565F2C2E3DE165DFF53F1AAEA796EA
            EA6BA9DCB49348D23B1EEC4E49AF959BBC9B3FA070F1E4A515E488EA4D82800A
            002800A057B6A7EBFF00ECAFE1AFF8453F67CF03E96536349A525F3AE390F704
            CEC0FBE6435F5785872518A3F9FB882BFD6332AB3F36BEE3D5ABA0F14F27FDA6
            FE305B7C17F853A9F88D254FED4BA5365A5C44F2F72E08071E8A32C7D96B9B15
            5D50A6E47B9C3F95CB35C6C69745AB3F21EEEEAE6FEEA6BEBC99E6B8B891A596
            47396776392C4FA926BE59B727767EF94E9C6941423B222A46814005001408FA
            E3FE09E5F080F8A7C7D7BF14356B5DDA778617C9B22C3E592FA41D47AEC424FB
            1743DABD5CB2873CFDA3D91F9FF1D66DEC30EB0707ACB7F43F476BDE3F253E37
            FF00829869026F879E11D7B6E4D9EB325A67D04D0337FED115E566B1FDDA67E8
            1C01594719529F74BF0FF873F3CABC13F5B0A002800A002803F423FE09A3E251
            75E08F16F84DE4CBE9DA9457AA09E89347B7F2CC2C7F1AF7B2A9DE0E27E49E20
            5050C553ACBAA3ECDAF54FCFCFC97FF82BD7FC97AF08FF00D8A117FE96DD5052
            317FE0945FF272175FF602B9FE628067EC150485001400500140050014005001
            40050014005001401F0A7FC15DACD26F815E15BAC7CD6FE27420FB35B4C31FCA
            81A3F33BE06DDBD87C6BF87F7D19C35BF8A74A941F75BB8CFF004A06CFE86C1C
            806824FE7E3F695FF92FDE3EFF00B0F5D7FE8668291FA4FF00F048BFF9375F12
            7FD8E373FF00A47694099E73FF000587BE7317C39D373F22B5ECF8F72107F4A0
            11F20FEC53609A87ED51F0DA2900223D7609F07D50EEFE940CFDE5A090A00280
            0A002800A002800A002800A002800A002800A002800A0028023B8FF8F797FDC6
            FE5401FCE6F8F3FE479F117FD85AEFFF0047350523F62FFE0991FF002689E1AF
            FAFF00D4FF00F4AE4A04CFAAE810500140050014005007E59FFC160FFE4A07C3
            DFFB055EFF00E8D8E81A3CCBFE096FFF00275965FF00603BFF00E494033F6668
            1050014005001400500713F1AFE23587C25F855E27F885A84811346D3A59E319
            C16976E1147A92C471401FCF86BBACDFF88B5ABFD7F5498CB79A8DCC9753B939
            DCEEC59BF534167ED57FC13BBE0E9F84BFB34E8571A85AF95AC78BC9F10DF6E1
            F32A4C07D9D0F7C0844671D99DA8259F4DD020A002800A00A3AF689A6F89B43D
            43C39ACDB89EC354B596CEEA23D1E2910ABAFE209A00FE7AFE317C3BD4BE137C
            51F13FC38D59489F40D4A6B40C463CC8C3663907B321561ECC2828FD2FFF0082
            4EFC5FFF008493E18EB5F09B52BADD79E17BAFB559AB3649B49BB0F60E08C7BD
            0267DE74082800A00FC64FF82A37FC9D6DFF00FD812C3F93D0523D3BFE08F5FF
            00251FE217FD812D7FF479A04CFD4DA041400500140050014005001400500140
            0500140050014005001400500140050014005001400500140050014005001400
            50014005001401F06FFC14D3C49BAF7C11E128E4FB91DDEA33267D4A2467F496
            BC6CDA7F0C4FD37C3DA1FC5AFE88F872BC53F4E0A002800A002800A626ECAE7E
            C4FECD7E1BFF008457E05F837482BB5869715C37B997F79CFF00DF55F55868F2
            D28A3F9EF3DADF58CC2ACEFD4F4CAE83C90A002800A002803F347FE0A23E2D5D
            6FE3359F876294347A169A88D83F76494EE61F5C05FCEBC0CD27CD5395743F60
            E03C2BA5819567F699F2C57967DD850014005001401E67F11656BCF10DB5821C
            948D547B163FFEAAF7B2F5ECE8B9B3F25E319BC56654F0EBC8F45B2805ADA436
            EA3023455C7D0578B564E536CFD3F034950C3C20BA227ACCEB0A002800A013D4
            FAF7FE09B5A47DABE2878875674CAD9E91B55BD19E551FCB35EB6571BCE4CFCF
            38FEB38E1A9D3EE63FEDF7F083FE107F8971F8EB4AB5D9A5F8A834AE557E58EE
            D71E60FC410DF89F4A8CC68724F9D6CCE8E08CD7EB5867859BF7A1F91F2D5798
            7DD850014005001401F4B7ECDFF1DBFE115F845F12FE18EAD79B12F342BCBAD2
            4B37DD99E331BA2FB9DC180F66AF4B0989E4A52A723E2388323FACE3A862E9AE
            BAFC8F9A6BCD3ED92B248281850014005005CD1B4C9F5AD5EC746B5199AFEE62
            B68C7FB4EC147EA6AE9C79A491CD8BA9ECA84E6FA23F6EB41D3A1D2344B0D2AD
            D0245676D1408A3B2AA8007E95F5D05CB148FE72C4D475AB4EA3EAEE5F270326
            9996E7E58FEDB5F1B3FE16B7C549744D22EFCCF0FF00858BD8DA6D6CA4D3E7F7
            D37BE480A0FA2E7BD7CEE6188F6B53956C8FDAB83F27FECFC1FB5A8BDF99F3C5
            79E7D8850014005004D656575A8DEC1A7D8C0D35CDD4AB0C31A8CB3BB101547B
            9240AA8A727646756AC68C1D496CB53F627F67CF85D6BF083E14687E0D89145D
            4708B8BF900FF597527CD237E7C0F6515F5586A4A8D3513F9FB3BCC259963675
            DED7B2F43D1AB73C8E87CD9FF0503D206A3FB3BDEDF6DCFF0065EA965759F4DC
            FE567FF22D706631BD067D770554F679AC7CD33F2F6BE6CFDB42818500140050
            07D65FF04E0F12FF00667C61D67C392C9B62D6B457755CFDE9A191197FF1C796
            BD4CAA76A8E27C0F1F61FDA60E157B33F48EBDF3F223F25FFE0AF5FF0025EBC2
            3FF62845FF00A5B754148C5FF82517FC9C85D7FD80AE7F98A019FB0541214005
            00140050014005001400500140050014005007C35FF05729D62F807E1B898F33
            789E251EF8B798FF004A068FCC3F8310B5CFC61F02DBA0CB4BE25D3100F526EA
            314147F440BF747D2820FE7E3F695FF92FDE3EFF00B0F5D7FE8668291FA4FF00
            F048BFF9375F127FD8E373FF00A47694099E67FF000586B77171F0EEEF07694B
            C8F3EE0A9FEB4023E4EFD872E12DBF6ACF872CE701F588E31F56040FE740D9FB
            BD41214005001400500140050014005001400500140050014005001400500477
            1FF1EF2FFB8DFCA803F9CDF1E7FC8F3E22FF00B0B5DFFE8E6A0A47EC5FFC1323
            FE4D13C35FF5FF00A9FF00E95C94099F55D020A002800A002800A00FCB3FF82C
            1FFC940F87BFF60ABDFF00D1B1D0347997FC12DFFE4EB2CBFEC077FF00C92806
            7ECCD020A002800A002800A00FCF8FF82B77C5FF00EC7F05F86FE0CE9B758B9D
            7A73AA6A28ADC8B584E23523D1A4E47FD73340D1F007ECD7F0A27F8D7F1BBC27
            F0ED6267B5D42FD1EFC8FE0B38FE798E7B6514A83EAC281B3FA01B5B682CEDA2
            B3B58962860458A345180AAA30001D800282496800A002800A002803F2C3FE0A
            DFF07C68BE3AF0DFC6AD32D76DB788ADBFB2753755E3ED700CC4C4FABC395FA4
            140D1F3F7EC27F178FC1FF00DA3FC35A95D5C98B4BD6E5FEC5BFC9C2EC9C8546
            3F493673D86681B3F73C10C0329C82320D048B4005007E327FC151BFE4EB6FFF
            00EC0961FC9E8291E9DFF047AFF928FF0010BFEC096BFF00A3CD0267EA6D020A
            002800A002800A002800A002800A002800A002800A002800A002800A002800A0
            02800A002800A002800A002800A002800A002800A00FCB9FDBFBC4BFDBBFB445
            F69AAF95D074DB3D3C73C64A99CFFE8FC7E15F3B99CF9AB5BB1FB4703E1BD8E5
            8A76D64CF9C2BCE3ECC2800A002800A00D2F0CE993EB5E22D2F48B64DF2DEDE4
            3022FA967031FAD694E3CD348E4C755F63879D4EC8FDB8D22C21D274AB3D2EDD
            71159C11C118F45550A3F415F5D15CB148FE74AD51D5AB29BEAD96E999050014
            00500417D79069D653DFDD48B1C36F1B4B2331C05551924FE549BB2B974E0EA4
            9423BB3F17FE2E78DA5F88BF12FC47E3491CB2EA97F2CB093D7C9076C63FEF85
            5AF93C454F6B51C8FE85C9F06B0382A747B2391AC4F4C2800A002800A036D4F3
            68A1FEDAF8892B11BA3825C9F4C20C63F315EECA5EC7076EE7E514A93CCB889B
            E9167A4D7847EAC972AB20A0614005001406C7DE7FF04CBD231A778DB5C74C13
            35A5B46DEA30ECC3FF0041AF732A8FBB291F95F88157F7B4A9764CFA43F695F8
            4B17C65F847ACF8522890EA7147F6DD29CFF000DDC609419EC186509EC1C9ED5
            DF8AA3EDA9389F2590E64F2CC742ADFDD7A3F43F1FE7826B59E4B6B989E29627
            31C88E30CAC0E0823B106BE55A717667EFD4EA46AC14E3B31948B0A002800A00
            01239071DA98AD70A430A002800A002988F50FD98BC383C53F1EFC15A5B26E44
            D4D2EDF8E008419413F8A0AE9C1439EB44F0B89B11F56CB2ACBBAB7DE7EC28E2
            BEA4FC0D9E15FB617C685F841F09EF069D7223D775E56B0D3F6B61A3DC3F7928
            FF00754F07D48AE3C6E23D8D3D3767D1F0C652F34C6AE65EE47567E503333B17
            762598E493DCD7CCDEE7EEB18A8AE55B0948A0A002800A00FA6BF60DF845FF00
            09F7C551E2FD4EDB7E95E155173F30CABDD1E235F438E5BF2AF4B2EA1ED2A73B
            D91F11C6B9AFD4F09F5783F7A7F91FA77D2BE84FC6C2803C87F6B6D206B5FB3A
            F8E2D4AE7C9D34DDE3FEB8B2CBFF00B25736323CD4648F7386EB7B2CCE8CBCCF
            C88AF9667EFE14802800A002981EB5FB27F893FE115FDA1FC11A9349B527D446
            9EFCF045CA341CFE3203F857560A5C95D1F3DC5386589CAEA2B6DAFDC7EBDD7D
            41F829F92FFF00057AFF0092F5E11FFB1422FF00D2DBAA0A462FFC128BFE4E42
            EBFEC0573FCC500CFD82A090A002800A002800A002800A002800A002800A0028
            03F3CBFE0B0BAE245E07F87FE1B2E035CEAD737C17D4450ECCFF00E461F9D034
            7C1DFB2AE8EDAEFED27F0CF4F452C4789EC2E481E90CCB29FD10D051FBFD4107
            F3EFFB4AFF00C97EF1F7FD87AEBFF4334148FD27FF008245FF00C9BAF893FEC7
            1B9FFD23B4A04CE7FF00E0AFDA13DD7C37F02F8852338B0D5AE609187FD35897
            68FF00C70D008FCF4FD9C7C409E15F8F5E00F10CB26C4B0F10594CC7D84AB40D
            9FD06504850014005001400500140050014005001401E0DFB754D35BFEC9DF11
            6682578A45D350ABA31047EFA3E8450347E1A7F6F6B9FF00419BEFFC087FF1A0
            61FDBDAE7FD066FBFF00021FFC6800FEDED73FE8337DFF00810FFE34007F6F6B
            9FF419BEFF00C087FF001A02C7D7FF00F04B6D5753BBFDA7E286EF51B99D3FB1
            2F4ED9256619DA3B134099FB0371FF001EF2FF00B8DFCA811FCE6F8F3FE479F1
            17FD85AEFF00F47350523F62FF00E0991FF2689E1AFF00AFFD4FFF004AE4A04C
            FAAE810500140050014005007E59FF00C160FF00E4A07C3DFF00B055EFFE8D8E
            81A3CCBFE096FF00F275965FF603BFFE494033F666810500140050014001200C
            93803A9A00FC19FDB2FE301F8DDFB4578B7C5F6B73E76936D75FD93A460E57EC
            76F98D5D7D9D83CBFF006D0D0523EBBFF8246FC1FF009FC51F1B353B5E70345D
            31D876C879D87B12117FE0268133F4AE810500140050014005007877EDA5F089
            7E347ECEBE2AF0B5BDB09753B4B7FED4D338CB0B983E7503D3700C87D98D007E
            102B4B04A1D19A39236C823865607F439A0B3F7C7F64BF8B91FC6DFD9FFC23E3
            B9275935092C8596A601E56F60FDDCB91DB715DE07F75D68219EBF4005007E32
            7FC151BFE4EB6FFF00EC0961FC9E8291E9DFF047AFF928FF0010BFEC096BFF00
            A3CD0267EA6D020A002800A002800A002800A002800A002800A002800A002800
            A002800A002800A002800A002800A002800A002800A002800A00280109C027D2
            80B5CFC66F8F1E223E2CF8CDE34D7C49E625D6B574226CF58924291FFE38AB5F
            298A9F3D6933FA1321A1F55CBA953F2384AE73D70A002800A002803D6BF650F0
            E7FC251FB42782B4E29BD61D405F38C71B605329CFFDF15D782873D748F9EE29
            C47D5F2BA92BEFA1FAF75F507E0A140050014005007CD3FB76FC628BE1E7C269
            7C23A75D05D6FC5C1ACA3556F9A2B5FF0096F27B641083DDF3DAB8330AFECA9F
            2ADD9F5DC1F953CC31CAAC97B90D5FAF43F2FEBE70FDB341690C2800A002801B
            23AC71B48C7014127E95505CD248C71353D9D19CDF44719F0EECDE5FB76BD32F
            CD752954CFA6727F535E966152CA34D1F13C218472A9571B2FB4DD8ED6BCB3EF
            02800A002800A3A83D8FD29FF8273693F63F829A8EA8C986BFD6E6C1F5448E30
            3F52D5F439646D46E7E33C775B9F32F67D91F5657A47C51F97DFB76FC20FF857
            9F1664F15E996BE5E91E2DDD78BB57E58EEBFE5B2FB6490FFF00026F4AF9ECC6
            87B3A9CEB667ECDC179AFD7709EC26FDE869F23E6BAF34FB50A002800A002800
            A002800A002800A00FA8FF00E09E1E1CFED6F8DF71AD491EE8B47D2A57CE3EEC
            9232AA9FC8357A59646F56E7C371DE23D9E01535D59FA5F34D15BC4F3CCE1238
            D4B33138000EA6BE82F63F1E49C9D91F92FF00B5A7C6593E317C57BEBBB3B82D
            A2E8ECD63A7283F2B2A9F9A41FEF364FD315F358EAFEDAA69B23F73E16CA5659
            825CCBDE96ACF15AE23E9C2800A002810E8E3796458A352CEE42A81D493D0509
            5DD853928C5C99FAE1FB297C264F847F07F4AD2AE6DC26ABA920D43512570C25
            719087FDD5C0FAE6BEA70747D8D248FC178933279963E7517C2B447B1D751E06
            A1401CB7C54D1FFE120F86BE28D136EEFB769175063D7744C2B3ACAF4E47665D
            2F678BA52ECD7E67E29D7C8BDCFE8C83E6827E4148B0A002800A00D0F0F6A971
            A26BFA6EB36ADB66B0BB86E633E8C8E181FCC5694E5CB34CE5C6D3F6D879D3EE
            8FDB9D1F508356D26CF55B66DD0DE5BC77119F55750C3F435F5B16A4933F9CEB
            D374AACA9BE8DA3F28FF00E0AF5FF25EBC23FF0062845FFA5B7554668C5FF825
            17FC9C85D7FD80AE7F98A06CFD82A090A002800A002800A002800A002800A002
            800A002803F25FFE0AE1E334D63E36F867C170CC1D3C3BA179F2007EE4D73292
            54FBEC8A33FF0002140D1E77FF0004D3F093F89FF6B0F0F5F797BA3F0FD9DE6A
            8F91C0C44621FACC0FE140D9FB594127F3EFFB4AFF00C97EF1F7FD87AEBFF433
            4148FD27FF008245FF00C9BAF893FEC71B9FFD23B4A04CF40FF82927829FC61F
            B29F88AE2088C93787EE6D75740064E11FCB6FC96524FD28047E2B69B7B269BA
            85AEA30FDFB599265FAAB023F95033FA21F857E2C83C77F0D7C31E30B7984ABA
            BE956D74CC0E72ED18DFFF008F66824EA6800A002800A002800A002800A00280
            0A00C8F16F84BC37E3BF0EDEF84BC5DA441AA691A94622BAB49F3B255C838382
            0F500D00793FFC3127ECA5FF004443C3DFF7CCBFFC5D03B87FC3127ECA5FF444
            3C3DFF007CCBFF00C5D0170FF8624FD94BFE888787BF297FF8BA02E7E737FC14
            E3E11FC36F843F137C25A47C35F08D8F87ECEFB416B9B886D036D925FB448BB8
            EE279C003F0A06883FE095DFF274717FD80EFBFF00415A019FB1771FF1EF2FFB
            8DFCA824FE737C79FF0023CF88BFEC2D77FF00A39A8291FB17FF0004C8FF0093
            44F0D7FD7FEA7FFA57250267D574082800A002800A002803F2CFFE0B07FF0025
            03E1EFFD82AF7FF46C740D1E65FF0004B7FF0093ACB2FF00B01DFF00F24A019F
            B334082800A002800A00F09FDB67E2F7FC298FD9CFC53E22B4BAF2755D4A03A3
            E98436185C5C02BB97DD537B83EAA281A3F08F2739A0A3A9F0FF00C55F899E13
            D35747F0C78FB5FD2AC5199D6DACF509618C31E49DAA40C9A04697FC2FAF8DBF
            F4567C5BFF008379FF00F8AA003FE17D7C6DFF00A2B3E2DFFC1BCFFF00C55001
            FF000BEBE36FFD159F16FF00E0DE7FFE2A800FF85F5F1B7FE8ACF8B7FF0006F3
            FF00F154007FC2FAF8DBFF004567C5BFF8379FFF008AA003FE17D7C6DFFA2B3E
            2DFF00C1BCFF00FC550023FC77F8D522323FC57F1632B02083ABCE411E9F7A80
            3869247964696572CEE4B33139249EA6819FA25FF048BF8C074FF10F8A7E086A
            775887558C6B9A5A31E05C46024E8BEED1F96DF488D04B3F4FE8105007E327FC
            151BFE4EB6FF00FEC0961FC9E8291E9DFF00047AFF00928FF10BFEC096BFFA3C
            D0267EA6D020A002800A002800A002800A002800A002800A002800A002800A00
            2800A002800A002800A002800A002800A002800A002800A0028030FC75AF2F85
            BC17AF7891980FECBD36E6F39F58E3661FCAA2A4B960D9D183A5EDB110A7DDA3
            F12AE666B8B8967724991D9C93D492735F21277773FA3A843D9D351EC911D235
            0A002800A002811F56FF00C1393C37FDA9F1A354D7A58F31E8BA2CACADFDD965
            91117F34F36BD4CAE17A8E5E47C271F623D9E0A14BBC8FD28AF7CFC802800A00
            28030BC6DE34F0F7C3EF0CDF78B7C517E969A7E9F11964763CB63A2A8EEC4F00
            5454A91A71E691D384C255C6D55468ABB67E447C76F8BFACFC6DF88BA878D354
            DD1C0E7C8D3ED8B645B5AA93B107BF2493DC926BE5F135DE226E4CFDE723CA69
            E51848D18EFD59E7D5CE7B21400500140050067F881A55D16F16052D2C911863
            03AEE7F947EA456D42DED137D0F3736E69612708EF2D09349D3E3D2B4DB7D3E2
            C62140A4FA9EE7F3CD2AD51D49B9179661160B0B0A4BB7E25CAC8EF0A002800A
            002807A9FAC3FB12E8E748FD9BBC2A5E3D925E8B9BB70475DD3B853FF7C85AFA
            7C04796844FC1F8B2B7B6CD6A79687BA5761F3878E7ED5DF0923F8BBF08355D2
            ADE057D574D53A869CD8E44B1824A8FF0079723F1AE5C651F6D4DA3DEE1CCC9E
            598E8CEFEEBD19F91F2C52432BC33232491B15656182A47506BE61AB3B33F7A8
            4D4E2A51D86D22C29005001400500140050014005007DEBFF04CFF000D84D2FC
            61E2C64C196782C5588EA154BF1F8B57B99547DD948FCABC40AFCD569D1EC8F4
            EFDB97E357FC2B1F85EDE18D22EFCBD7BC541ED20DAD8686DC0FDF4BEDC10A0F
            AB0F435D18FC47B2A765BB3C7E10CA5E638C5566BDC86BF33F2F2BE6CFDB1251
            564140C2800A00280347C37AE4DE19D7F4FF0010DB59DA5DCDA75CC7731C1768
            5E19190E40750412B91C8C8AA84B924A5D8C3134162694A9376B9F490FF828B7
            C7B03034EF08FF00E0BA6FFE3D5E87F6A563E3BFD44CBDF7FBD87FC3C5FE3E7F
            D03BC25FF82F9BFF008F51FDA9583FD43CBFFAB87FC3C5FE3E7FD03BC23FF82F
            9BFF008F51FDA7583FD43CBFCFF123B9FF0082887C78BAB796DA5D3BC25B2542
            8D8D3E6E8460FF00CB6A1E6759AB151E05CBE12525F9B3E6291FCC91A4DAABB9
            8B617A0CF615E7377773ED211508A8AE836914140050014005026AFA1FB09FB3
            0F897FE12AF80BE0BD54BEE65D323B46F5CC398B9FFBE2BEAF0B2E7A3167F3E6
            7F43EAF98D585BADCFCE8FF82BD7FC97AF08FF00D8A117FE96DD5741E52317FE
            0945FF00272175FF00602B9FE628067EC1504850014005001400500140050014
            00500140050023BA468D248C15141666270001D49A00FE7FBF69FF0089EBF18F
            E3EF8DBE21413196CB51D5248F4F63DECE1C436E71DB31C684FB934148FB73FE
            0905F0E5D22F1BFC53BB83E594C3A359B91FDDFDE4A47B1DC83FE034099FA4D4
            08FE7DFF00695FF92FDE3EFF00B0F5D7FE8668291FA4FF00F048BFF9375F127F
            D8E373FF00A47694099F6278EFC2763E3CF056BDE09D4F1F65D7B4DB8D3A538C
            ED596364DC3DC6723DC5023F9DDF15787752F08F89B56F0AEB36ED05FE8F7B3D
            85CC4DD52589CA30FCD4D059FAF1FF0004BBF8AD1F8E3F67D1E0BBBB90FA8783
            6EDECCA13CFD99FE78881E832467D68259F63D020A002800A002800A002800A0
            02800A002800A002800A00FCA5FF0082BFFF00C95FF047FD8B6DFF00A552D052
            38AFF82577FC9D1C5FF603BEFF00D0568067EC5DC7FC7BCBFEE37F2A093F9CDF
            1E7FC8F3E22FFB0B5DFF00E8E6A0A47EC5FF00C1323FE4D13C35FF005FFA9FFE
            95C94099F55D020A002800A002800A00FCB3FF0082C1FF00C940F87BFF0060AB
            DFFD1B1D0347997FC12DFF00E4EB2CBFEC077FFC928067ECCD020A002800A002
            803F2AFF00E0AD3F17FF00B77C7FE1FF0083FA6DD6EB5F0EDB9BFBE556E0DD4C
            3E507D76A01F42C681A3C0FF0061BF805A5FED09F1D6C3C31E28D3E4BCF0D69B
            6F26A3AC46B2BC5BE14E1632E8432EE7655CA9079A06DD8FD39FF876F7EC67FF
            004481BFF0A1D53FF926815C3FE1DBDFB19FFD11F6FF00C28754FF00E49A02E1
            FF000EDEFD8CFF00E88FB7FE143AA7FF0024D0170FF876F7EC67FF00447DBFF0
            A1D53FF92680B87FC3B7BF633FFA23EDFF00850EA9FF00C93405C3FE1DBDFB19
            FF00D11F6FFC28754FFE49A02E1FF0EDEFD8CFFE88FB7FE143AA7FF24D0170FF
            00876F7EC67FF447DBFF000A1D53FF0092680B9F28FF00C142FF00627F859F07
            7E1AE95F11FE0BF8464D1A0B3BEFB2EB11FDBEEAE832483F76FF00BF91CAE181
            07181C8A0133E30F809F132F7E0F7C61F0AFC45B1761FD8FA8C52CCA0E3CC809
            DB2A1F6642C0FD681B3FA0AD2B53B2D6B4CB4D634C9D66B4BE823B98245E8F1B
            A86561F50450496A803F193FE0A8DFF275B7FF00F604B0FE4F4148F4EFF823D7
            FC947F885FF604B5FF00D1E68133F53681050014005001400500140050014005
            0014005001400500140050014005001400500140050014005001400500140050
            014005001401E2BFB63F893FE11AFD9E3C573249B26BD863B188E7A992450C3F
            EF9DD5C98D972516CFA0E17A1F58CD29C7B3B9F9295F2E7EF482818500140050
            025023F40BFE099BE1AFB3F84BC67E3074FF008FFD46DF4E427D208CB9C7FE04
            0FCABDDCAA368391F93F88188E7C4D3A2BA2B9F6A57AD63F3C0A0682901C0FC5
            6F8E1F0E7E0DE90FA978CF5F82198A1682C6360F7339EC1631CE3DCE07BD635B
            114E8ABC99EA65D93E2F339A8D18BB77E87E67FED17FB4D78B7E3DEB0239F7E9
            DE1DB4726CF4D47C827B3C87F89BF415F3F8AC5CB10ECB63F62C838768E4F4EE
            F59BDD9E315C67D28500140050014005007610F802E21F85577F12B5480ADADC
            EA90E91A60618F32501A59651EA1046A9F590FA56EA9B54FDA33C99E361531AB
            071D5A577E471F581EB050014005001400534AEC89CB922E4FA267ED57C28F0D
            9F087C32F0AF8619363E99A45A5B48318FDE2C4A1CFE2D935F5D462A14D247F3
            A66359E231752A3EAD9D5D687108402082320D017B1F957FB6AFC203F0BFE2F5
            D5FE9F6DE5E8FE24CEA1685570A8E4FEF13F06E71E8457CDE6143D954BAD99FB
            6F07E6BFDA18254E4FDE8687CFF5C07D705001400500140050014005001401FA
            81FB0C6956BE0FFD9CA0D7F53912DA2BC9AE7519E673855854FDE27D02A9AFA3
            CBD2850BB3F12E2FA92C5E6CE9475B688F837F68DF8BD79F1ABE2A6ABE2D691C
            69D1B7D8F4B858FF00AAB54276F1EAC4973EEDED5E362EB7B6A8E5D0FD3F8772
            B8E55828D3FB4F57EA798D729EF0500140050014005001400500140050014005
            00140050014005007E97FF00C13BBC49FDADF04EE744924DD268FAA4A8067EEC
            722AB28FCF757D165B3E6A36EC7E2FC7187F6598F3AFB48F8F7FE0AF5FF25EBC
            23FF0062845FFA5B755E89F1C8C5FF0082517FC9C85D7FD80AE7F98A019FB054
            12140050014005001400500140050014005001401F33FF00C140FE3A45F05FF6
            7ED5AD74FBC116BFE2D47D1B4D556C3AAC8B89E51DFE58C919ECCCB40D1F8910
            4135D4F1DB5BC6D24B3384445E4B3138007E34147EF57EC85F08D7E0B7C00F0B
            783A68447A83DA8BED438C137137CEC0FD3207E14107B2D007F3EFFB4AFF00C9
            7EF1F7FD87AEBFF4334148FD27FF008245FF00C9BAF893FEC71B9FFD23B4A04C
            FB86811F8FDFF0549F826FE00F8E117C4DD2ED0A68FE3C87ED12B2AFCB1EA110
            0932FB6F5D927B967F4A0A4CE33FE09E9F1D53E0BFC7DB0B3D5EF3C9D07C5A17
            48BE2C7091C8CDFB890FD1CE09F4627B500CFDB40430054820F208A090A00280
            0A002800A002800A002800A002800A002800A00FCA5FF82BFF00FC95FF00047F
            D8B6DFFA552D05238AFF0082577FC9D1C5FF00603BEFFD0568067EC5DC7FC7BC
            BFEE37F2A093F9CDF1E7FC8F3E22FF00B0B5DFFE8E6A0A47EC5FFC1323FE4D13
            C35FF5FF00A9FF00E95C94099F55D020A002800A002800A00FCB3FF82C1FFC94
            0F87BFF60ABDFF00D1B1D0347997FC12DFFE4EB2CBFEC077FF00C928067ECCD0
            20A002800A00CEF11EBB61E17D0351F11EA932C569A65AC97533B1C0088A58FF
            002A00FE7BFE30FC42BFF8ABF13FC4BF10351919E4D6B509AE533FC31963B17D
            B0A050523F4FFF00E0949F083FE111F831A97C52D4AD765FF8D2F0A5AB32FCC2
            C6DD8A291E9BA5F30FB85534099F715020A002800A002800A002800A00E2FE33
            FC38B0F8B9F0B3C4DF0EB505429AE69F2DBC6CC388E6C6627FC1C29FC2803F9E
            ED7746BFF0EEB57FA06A96EF05E69B7325A5C44E30C9223156047A820D059FB3
            7FF04DEF8BFF00F0B3FF00675D3B47BFBAF3754F084A749B8DC72C621F342C7F
            E0271F850433EAAA00FC64FF0082A37FC9D6DFFF00D812C3F93D0523D3BFE08F
            5FF251FE217FD812D7FF00479A04CFD4DA041400500140050014005001400500
            1400500140050014005001400500140050014005001400500140050014005001
            40050014005007C85FF0523F118B1F863A0786D5F0DAA6A866207A4287FF008B
            AF2F339DA9A8F73EEF80B0EA78E9556BE147E73D7807EBE140C2800A002800A0
            47D5FF00B39FEDA1E19F815F0D2DFC0D37806FF52B91753DDDC5D457691AC8EE
            DC60152784083F0AF530B8F8E1E9F2347C167DC255F37C5BC446A24AD6B1E9E7
            FE0A6BE18C71F0B354CFBEA11FFF00135D3FDAD0FE53C5FF00887D88FF009FAB
            FAF9993AAFFC14E1F632E89F0886F23E57BAD63807DD562E7FEFA1532CDBF962
            6F47C3D95EF56AE9E5FF000E792F8EBF6F6F8F7E308A4B4D2F51D3BC336CE0AE
            34BB7226DA7D6590B303EEBB6B92A6655A7A2D0F7F07C1397619F354BC9F99F3
            EEAFACEAFAFDFCBAA6B9A9DD6A1793B16927B995A491CFA9663935C329CA6EF2
            773EB28E1E961A3C94A292F229D49B050014005001400500763F097E186BFF00
            17BC73A7782BC3F0B192EE40679B6E56DE11F7E46FA0FD715BD0A32AF3514797
            9B6654F2BC34ABCDFA7A9F47FEDE9A5687F0EF40F86DF07FC351086CB46B2B8B
            A641D642C5115DBD492921CFFB46BBF314A9423491F21C1539E3B115F1D5777A
            1F1FD7927E8614005001400500759F097C363C61F143C27E1768FCC8F53D66CE
            DA51FF004C9A55DE7F05DC7F0ADB0F0E7AB189E6E7188585C0D5ABD91FB50A30
            A07A0AFAD47F3BB7777168105007857ED91F07FF00E16CFC1DD43FB3AD7CDD6F
            C3E1B53D3F6AE59F60FDE443BFCC99C0EECAB5C78DA3EDA93EE8FA4E16CD3FB3
            31F1727EECB467E4FF004AF996AC7EED16A4AE8290C2800A002800A002800A00
            154B30551924E00A6899CB962DF91F72FED13F1253E127ECC7E0BF82DA15CF95
            AA6BBA4C0F79B1B0D15A11BD81F42EC71F407D6BD9C556F63423496ECFCC322C
            BBFB5337AB8EA8AF18BD3D4F86ABC53F510A002800A002800A002800A002800A
            002800A002800A002800A002811F6D7FC1343C49E4EBBE2FF09BBE05C5BC17CA
            09EACAC538FC1ABD9CAA7ACA27E6BE2061EF1A75EDE47897FC15EBFE4BD7847F
            EC508BFF004B6EABDA3F30462FFC128BFE4E42EBFEC0573FCC50367EC1504850
            0140050014005001400500140050014015356D574ED0B4CBAD6757BC8AD6CACA
            269EE2795B0B1C6A32589F602803F0DBF6D3FDA42EBF68FF008C179AD58CD22F
            86B47DD61A2424F1E4AB73291FDE73F37D314148EC3FE09D3FB3CCDF1A3E35DB
            F89F59B1327863C18C9A85EB3AE526B8CFEE20F7CB0DC47F754D00D9FB483038
            14121401FCFBFED2BFF25FBC7DFF0061EBAFFD0CD0523F49FF00E0917FF26EBE
            24FF00B1C6E7FF0048ED28133EE1A0478AFED7BF01AD3F686F825ACF82D6341A
            C5B2FF006868D330E63BC8C12A33D8302C87D98D007E10EA5A76A3A1EA773A56
            A76D2DA5F58CCD04F138DAF14887041F4208A0B3F67FFE09F7FB50DBFC7CF84F
            0786FC477EADE35F08451D9EA2AEFF003DEDB8188AEC0EF9002BFF00B6A4F018
            504B3EA9A041400500140050014005001400500140050014005007E52FFC1603
            FE4AFF00823FEC5B6FFD2A968291C57FC12BBFE4E8E2FF00B01DF7FE82B4033F
            62EE3FE3DE5FF71BF95049FCE6F8F3FE479F117FD85AEFFF0047350523F62FFE
            0991FF002689E1AFFAFF00D4FF00F4AE4A04CFAAE810500140050014005007E5
            9FFC160FFE4A07C3DFFB055EFF00E8D8E81A3CCBFE096FFF00275965FF00603B
            FF00E494033F66681050014005007C83FF000539F8BFFF000AEBF67C9BC25617
            5E5EA9E36B81A6A056F985B0F9A76C7A6D0173EAE281A3F21BC0DE10D5FE2078
            CB44F046831EFD435DBF834FB718C80F23850C7D86724F600D051FD0D7813C1D
            A3FC3DF05685E05D022F2F4ED034F834EB6181929120404FAB1C649EE4934106
            ED0014005001400500140050014005007E33FF00C14E7E0E9F86DFB455C78B74
            FB5F2F48F1E5B0D5A22A30AB78B84BA4FA960B29FF00AED4148D0FF825D7C5FF
            00F840BE3CBF81750BAF2F4DF1ADA9B550C7E51771E5E33E832370CFD0500CFD
            88A093F193FE0A8DFF00275B7FFF00604B0FE4F4148F4EFF00823D7FC947F885
            FF00604B5FFD1E68133F53681050014005001400500140050014005001400500
            1400500140050014005001400500140050014005001400500140050014005001
            401F9DFF00F0527F119BBF1FF86FC351C994B0D39E79173D1E47E3FF001D02BC
            3CD67EF289FAAF0061F96854ACFA9F1D57907E8DB05001400500140050014005
            0014005001400500140050014005005ED0F43D5FC4DAC59E81A0D84D7BA85FCA
            B0DBDBC2BB9E473D001FD7B0E6AE10737CB1DCC31388A785A6EAD57648FD54FD
            95BF671D3FE04F8404BA8AC571E27D5515F51B85E4463A8850FF0074773DCD7D
            26130AB0F1D773F0FE23CF679C621F2BF716C8F8B3F6FCF119D73F682BDB057D
            D1E8B616D64BE8095F3187FDF521AF273292956B1FA2703E1FD965BCEFED33E7
            0AF38FB20A0614005001401F40FEC29E1BFF008483F68DD0EE5A3DD1E8D6D75A
            8B8238E2331A9FC1A553F857A197439ABA7D8F91E34C47B0CAE51BEB2B1FAA95
            F467E24140050004020823834B705A3D0FC99FDB03E0FF00FC2A3F8C3A8C1A7D
            AF95A26BA5B52D37030A81CFEF221FEE39381D94AD7CD63A8FB1AAEDB33F72E1
            3CD7FB4B031527EF47467885711F521400500140050014005006878756D9B5ED
            3C5E4AB1C02E6332B31C00A1813FA55C2DCC9B39F149BA3251DDE8745F177E22
            5EFC4FF1E6A3E29B82CB6F23082CA127886D906D8D07A7CA07E3575EABAD3E63
            8F29C0472EC32A4B7EBEA71B589EA05001400500140050014005001400500140
            0500140050014005001401F42FEC27E24FEC1FDA0F4AB57936C5AB5BCF6457FB
            CC572BFA8AF432E9F2D6B773E3F8D70FEDF2C72FE5D4C7FF0082BD7FC97AF08F
            FD8A117FE96DD57D19F8B2317FE0945FF272175FF602B9FE628067EC15048500
            14005001400500140050014005003269A1B6864B8B899228A252F248EC155140
            C9249E0003BD007E53FF00C1417F6E787E23C977F057E116AA5FC3504863D635
            485B0351753FEAA33DE207A9FE23EDD41A47C55F0F7C01E29F8A3E32D2FC07E0
            CD35EFB57D5E758208947033D5D8FF000AA8C927B0140CFDDEFD9B3E02F873F6
            73F855A67C3CD0F6CD728BF68D52FB6E1AF2F180F3243FECF1B5476503DE824F
            52A002803F9F7FDA57FE4BF78FBFEC3D75FF00A19A0A47E93FFC122FFE4DD7C4
            9FF638DCFF00E91DA50267DC34082803F307FE0A71FB25CBA56A32FED0DE02D3
            09B1BB655F115B429FEA65E8B7381FC2DC06F438F5A068F897E0A7C61F16FC0A
            F889A5FC44F075DB477760F89A127E4B980FDF89C77561FAE0F6A0763F743E01
            FC77F057ED09F0FECFC73E0EBC425D425F59330F36CA7C7CD1B8FE47B8A093D2
            2800A002800A002800A002800A002800A00280381F8D7F1B7C07F017C1177E38
            F1E6A896F042A56DAD95879D77363E58E35EE4FAF40393401F87BFB487ED03E2
            DFDA43E24DD78F3C4E5618917ECBA6D927DCB3B50C4AC63D4E4924F724D051EE
            3FF04AEFF93A38BFEC077DFF00A0AD00CFD8BB8FF8F797FDC6FE54127F39BE3C
            FF0091E7C45FF616BBFF00D1CD4148FD8BFF0082647FC9A2786BFEBFF53FFD2B
            928133EABA04140050014005001401F967FF000583FF009281F0F7FEC157BFFA
            363A068F32FF00825BFF00C9D6597FD80EFF00F92500CFD99A0414005001401F
            8C5FF0533F8BFF00F0B27F68CBCF0B585D79BA578161FEC88C2B654DD9F9AE5B
            EA1F119F78A8291D3FFC12ABE107FC263F1AAFBE266A36BBEC3C19687ECECCBF
            29BD9C145C7BAA6F3FF0206806CFD76A090A002800A002800A002800A002800A
            00F92BFE0A63F07FFE165FECE975E24B0B5F3755F03DC7F6BC254658DB636DC2
            FD3661FEB18A068FC76F0AF89353F07789B4AF1668B318AFF47BC86F6DD81E92
            46E1867DB8E7DA819FD0AFC2DF1DE99F13BE1CF873E2068F207B5D7B4E82F539
            C952E80B29F70D907DC1A093F237FE0A8DFF00275B7FFF00604B0FE4F4148F4E
            FF00823D7FC947F885FF00604B5FFD1E68133F53681050014005001400500140
            0500140050014005001400500140050014005001400500140050014005001400
            50014005001400500078A3707A1F93BFB6A7893FE123FDA1FC48C1F72E9C62B0
            5F4FDDA0FF001AF9ACC25CD599FB9707D0F6196434DF53C32B84FA90A002800A
            002800A002800A002800A002800A002800A00280373C19E08F14FC41D7ADBC33
            E10D1AE352D42E582A4712E428FEF31E8AA3B93C5694A94EABE58A38F1B8EA18
            0A4EAD795923F4DBF65EFD93FC3FF02F4D5D7B5BF2754F185DC589EEF6E63B45
            3D62873D07AB756F61815F4384C1C70EAEF73F19E21E25AB9C4FD9C34A6BA773
            E826215493DABB8F975BD8FC68F8F7E231E2CF8C9E30D7964DF1DCEAD706339E
            8818851F8015F298A973D6933FA0B21A0B0F9752A6BB2382AE73D80A002800A0
            02803ED4FF008267F86FCFF13F8C3C59245C5A59DBD8C4FEF23B338FFC713F3A
            F67298EB291F9AF8835ED4E950F567E80D7B47E5DB850014005007CF3FB6E7C2
            01F13BE115CEABA6DAF99ACF8649BFB5DA3E678C0FDEC7EA72BCE3D40AE2C750
            F6B49BEA8FAAE12CD7FB3B1CA327EECB47FA1F9618C706BE68FDC134D5D05200
            A0614005001400500626A7A9EFD774FD0ADDBE766FB44C476450481F891FA7BD
            75D2A36A4EAB3E7B1D9873E3E9E069BD7A9B75CA7D085200A002800A00EFFE08
            FC19F127C74F1B2782FC373C36AE2DE4BAB8BA9D58C5046BDDB6F3CB1551EEC2
            BA30F8796225CA8F233ACE2964D87F6F555FC8FA1FFE1DA3F113FE8A2787FF00
            EFC4DFE15DFF00D933EE7C7FFC443C3FFCFA61FF000ED1F889FF004513C3FF00
            F7E26FF0A3FB267DC7FF00110B0FFF003E987FC3B47E227FD144F0FF00FDF89B
            FC28FEC99F70FF00888587FF009F4C3FE1DA3F113FE8A2787FFEFC4DFE147F64
            CFB87FC442C3FF00CFA61FF0ED1F889FF4513C3FFF007E26FF000A3FB267DC3F
            E22161FF00E7D30FF8768FC44FFA289E1FFF00BF137F851FD933EE1FF110B0FF
            00F3E99E27FB417ECE7E23FD9EF50D26C75DD6EC7541AB4324B1C96A8EAA9B08
            054EEEFCD71E2B0B2C33577B9F4990F1052CF232708DB94F25AE53E882900500
            1400500765F067C42FE15F8ADE14D7D1B69B5D56DC939E8ACE14FE8C6B7C34B9
            2AC59E5E7543EB180AB4FC8EE7FE0AEB22CBF1D7C1F2A1CABF83E1607D41BCBA
            AFACDCFE7BB38B6998FF00F04A2FF9390BAFFB015CFF00314099FB0541214005
            0014005001400500140050071DF13BE2FF00C38F839E1E9BC4FF0011BC5765A3
            5944A4AF9CFF00BC95BB2C683E6763D801401F947FB5F7FC1437C61F1D96EBC0
            BF0E52EBC35E076252605F6DE6A6BFF4D8A9F923EFE58FF8113C001491F28F84
            BC21E25F1DF886CBC29E11D1EE754D57519561B7B6B742CCEC4FE83D49E05007
            ECD7EC4DFB1968BFB357863FB7BC4496FA878F357847DBEED4064B38CF3F6784
            FA0FE26FE223D00A093EA1A002800A00FE7DFF00695FF92FDE3EFF00B0F5D7FE
            8668291FA4FF00F048BFF9375F127FD8E373FF00A47694099F70D020A00A9AB6
            95A6EBBA65D68BACD8C37B637D0BDBDCDBCE81E3963618656078208245007E35
            7EDC7FB13EB5FB3BF8927F19F82ED67BFF00879AACE5ADE500BC9A548DCFD9E6
            3FDDCFDC73D4707E61921499E37FB3FF00ED0FF10FF672F1AC3E30F035F6E89C
            84D434D998FD9AFA1CF28E0743E8C3953F882033F67BF671FDAB3E167ED2BE1C
            4D47C21A9ADA6B30460EA3A1DD385BAB47EFC7FCB44CF475E0F7C1C8009AB1EC
            D4082800A002800A002800A002800A00F00FDA6BF6D0F851FB35E932C1AA5EA6
            B9E2A96326CF40B29479AC48E1A66E4431E7B9E4F3B431A00FC74F8E9F1FFE24
            FED0FE3197C5BF1035633364AD9584395B6B2889E238933F993927B9A0A31BC6
            FF000A3C6DF0E744F0D6B9E31D29B4E4F15D9BDFE9D04B91335BABED123211F2
            86392B9E4819EE3201F4A7FC12BBFE4E8E2FFB01DF7FE82B4033F62EE3FE3DE5
            FF0071BF95049FCE6F8F3FE479F117FD85AEFF00F47350523F62FF00E0991FF2
            689E1AFF00AFFD4FFF004AE4A04CFAAE810500140050014005007E59FF00C160
            FF00E4A07C3DFF00B055EFFE8D8E81A3CCBFE096FF00F275965FF603BFFE4940
            33F6668105001401C47C6DF89761F077E13F8A7E256A050AE83A74B710C6E789
            6E31B618FF00E052322FE3401FCF76ADAA6A1AEEAB79ADEAD74F737DA85C4975
            73339CB4B2BB16763EE492682CFDAFFF008279FC21FF008551FB37E8B25EDAF9
            5AAF89C9D66F7230C3CCFF0056A7E88168219F4CD00140050014005001400500
            140050014014B5BD22C7C41A3DF687A942B2DA6A16F25B4C8C32191D4A9047D0
            D007F3E3F1B7E1BDEFC22F8AFE27F8777D1BA9D1B5196184B757809CC4D9EF94
            2BF8E68291FA4FFF000497F8C5FF000927C2FD7BE0E6A775BAF7C2377F6ED3D5
            8F26C2E492CAA3FD8983927FE9B28A04CF963FE0A8DFF275B7FF00F604B0FE4F
            40D1E9DFF047AFF928FF0010BFEC096BFF00A3CD0267EA6D020A002800A00280
            0A002800A002800A002800A002800A002800A002800A002800A002800A002800
            A002800A002800A002800A008AEA74B5B696E643848519DBE8064D26EC8A82E7
            928F73F153E266B8FE25F887E24D75E4DFF6DD52E6456CF55F30EDFD00AF92AF
            2E6A8D9FD1395D1F6183A70F24735591E8050014005001400500140050014005
            0014005001400E8619AE65482DE17965908544452CCC4F4000EA69A4E5A22275
            234D734DD9799F47FC14FD877E27FC4B960D57C536EFE16D09886325D27FA4CA
            BFEC46791F56C7D2BD0A19754A9ACB447C766FC6584C0A70C3FBF2FC0FD06F84
            9F043E1F7C17D14693E0CD1D2295D40B8BD9406B8B83EACDE9EC38AF6E861E14
            15A28FCB332CDF159A54E7AF2F9743BEADCF2CC2F1D6B29E1DF05EBBAEB384FB
            069F71700FFB4B1923F5C5454972C1B3AB054FDB626105D5A3F13AFAE9AFAFAE
            2F5FEF5C4AF29FAB127FAD7C8C9DE4D9FD17421ECE9462BA10549B0500140050
            025023F4A7FE09CFE1B3A5FC19BFD79D30DACEAD2C8AD8E76C60478FCD4FE75F
            439643968DFB9F8DF1D623DAE62A9A7A451F56D7A47C485001400500327862B9
            864B79D03C72A94752321948C10693D55871938B525D0FC8AFDA97E134BF087E
            2F6ADA2C3094D32FDCDFE9CD8E0C2E49DA3FDD391F857CC63687B1AAD743F77E
            18CCD665818C9FC51D19E455C87D18500140050014015EFEF60D3ACE6BEB86C4
            70A163EFED5A5283A9351471E3B170C161E55E7B2385F01CD3EB1E24D4359B9E
            58C67F02C4607E0062BD6C7A5468C69A3F3FE14AB3CCB34AB8CA87A1578A7E98
            140050014005007E96FF00C13F3E127FC217F0BA6F1FEA76DB354F1738962DCB
            F32592644407FBC4B3FB829E95F459750F674F99EECFC638D73578DC67D5E0FD
            D87E67D515E89F16140AEC29E817614B40BB0A7A05D852D02ECF8A7FE0A5FA37
            99E17F086BA89930DECD6EEDE8AC991FA8AF27358DE0A47E87E1FD6B622A527D
            55CF802BC23F584140C2800A002801D0CB2412A4F0B9592360EAC3B10720D34E
            CEE67521CF0717D4F43FF8294F8823F1578D7E16F88616DC97FF000F6CA607D7
            373735F5D4A5CD4D33F9DB1F4BD862AA53ECDFE65EFF0082517FC9C85D7FD80A
            E7F98AD0E367EC150485001400500140050073FE20F885E02F0A2349E27F1AE8
            5A484FBDF6DD461848FC1981A00F0CF883FF00050CFD96FC0292463C79FDBF77
            1E47D9F4781A73BBD0B9C2FE209A02C7C85F187FE0AD3E37D7229F4BF83DE0FB
            7F0FC2E0AAEA1A830B8B803D5506154FA75C503B1F1078EFE2378EBE276B7278
            8FC7FE29D475CD42524F9D77317DB9ECABF7507B280281D8F43FD9FBF64BF8C3
            FB456A9145E0FD064B5D18385B9D6AF50A5A443BE0F591BD973EE4500D9FAEDF
            B31FEC7FF0CBF666D147F615B0D53C4B73185BED6EE5079CE7BA463FE59A7B0E
            4F7A093DDA800A002800A00FE7DFF695FF0092FDE3EFFB0F5D7FE8668291FA4F
            FF00048BFF009375F127FD8E373FFA47694099F70D020A0028033FC41E1FD17C
            55A2DE7877C45A65BEA1A6EA11341736D3A078E44239041A00FCA4FDB07FE09C
            7E25F86D3DEF8FFE0AD95CEB7E1725A6B8D323064BAD3C753B40E648C7B723DE
            81A67C5BE19F14789BC0FAF5B788BC2DAC5EE91AAD8C9BA1B9B690C7246C3A8C
            8FC883C1EF40CFD07FD9EFFE0AB9796115B7873E3FE86F78881631AE69C83CCC
            74DD2C5D0FD571F4A0563EFAF867F1D7E11FC60B18EF7E1DF8F749D60BAEE36F
            1CE16E13D7744D8718F5C63DE811DE500140050014005007927C5AFDAB3E037C
            15B795BC6DF1074E5BD881C69D6720B9BB661FC3E5A13B4FFBD8A00FCF6FDA17
            FE0A99E3DF1B4573E1CF831A6378574B9331B6A3310F7D22F4CAFF000C79FC4D
            0558F8900F12F8DBC40147F686B7AD6AB3E00F9E7B8B9958FE2CCC4D007E947E
            C63FF04DC1A1CF63F13FE3FD8472DE47B6E2C3C3CD86489BAABDC76247F73A7A
            D026CF3CFF0082BE2AC7F167C0B046A1238FC34C15546001F6990600FC05008E
            2BFE095DFF00274717FD80EFBFF415A06CFD8BB8FF008F797FDC6FE54127F39B
            E3CFF91E7C45FF00616BBFFD1CD4148FD8BFF82647FC9A2786BFEBFF0053FF00
            D2B928133EABA04140050014005001401F967FF0583FF9281F0F7FEC157BFF00
            A363A068F32FF825BFFC9D6597FD80EFFF0092500CFD99A0414005007E7A7FC1
            5BBE2FFF0066784BC35F0634DBAC4DAC4E757D4955B9F222CAC4A7D8B9638FF6
            5681A3E02FD9BFE175D7C64F8D9E14F00411178AFEFE36BB206765B21DF2B1F6
            DA0D0367F40361656BA658DBE9D65108ADED62482141D151400A3F00050493D0
            0140050014005001400500140050014005007E5B7FC15B3E0FFF006578BFC3BF
            1934DB5C41ACC274CD41D470278F98D8FD5491F850347CE7FB0CFC5FFF008533
            FB47F8635DBBBAF274AD5A43A2EA649C2FD9E7214337B2B88DFF00E0140D9DD7
            FC151BFE4EB6FF00FEC0961FC9E8047A77FC11EBFE4A3FC42FFB025AFF00E8F3
            4099FA9B4082800A002800A002800A002800A002800A002800A002800A002800
            A002800A002800A002800A002800A002800A002800A0028038CF8CDE215F0A7C
            29F15F888B6DFB0E937328FAEC38ACABCB969CA5E47A19550FAC636953B6F247
            E2E92589663927926BE49BBB3FA229C7920A3D82916140050014005001400500
            1400501662531376DCB765A4EA9A8C8915869D7372EE70AB144CE49FC055284A
            5B230A98AA14B59CD23D43C1FF00B29FC7DF1B323695F0E352B785F189F50516
            91E3D7321191F4CD7453C156A8F4478D8BE28CB7089F3544DF91F427C3DFF826
            AEA933C577F13FC790DB47D5ECB468CBB91E9E7480053F48DBEB5DD4B2AEB519
            F278FE3F5B6121F367D53F0CFF0066DF839F09D11FC27E0EB517AA306FEEFF00
            7F72C7D77BE76FD1703DABD2A585A547E147C4E3F3EC7662DFB6A8EDD96C7A70
            000C01815D078EC2800A00F16FDB13C47FF08DFECF7E2AB8593CB92F205B28DB
            3FC52301FCB35CB8D9F251933DFE18C3FD6333A71EDA9F9275F2C7EF96B05001
            40050014005027A2B9FAF9FB2AF870F85FE01783B4E68BCB924B05B9957D1E4C
            B1FE75F55848F2518A3F9FF88B11F58CCAACFCEDF71EB35D278A140050014005
            007CC9FB797C1FFF0084FF00E14B78C74AB5DFABF84B75DFCA32D25A1FF5CBFF
            0001187F60ADEB5E7E6143DA53E65BA3EC383B34FA8E35519BF767A7CCFCC5AF
            9C3F6BF40A002800A00280D4F3EF893AEEE78F44B77E17F79363D7B0AF6F2CC3
            DBF7923F30E38CDF99AC1527EA5CF85F6BB34CBBBB231E6CC13F051FFD95639A
            4FDF513BF80B0FCB859D5EE76B5E51FA00500140050076BF063E1C5E7C57F897
            A1781ED51FCBBFB95FB53AFF00CB3B753991B3DBE5040F722B7C35275AA28A3C
            ACEB1F1CBB053AD2EDA7A9FB2BA4E9967A2E9769A469D02436B650A5BC31A0C0
            445000007D057D5C62A2AC8FE7DAB5655EA3A92DDEA5BA666140050014005001
            401F32FF00C141F46FED1F80AF7E89B9F4FD4EDE5CFA29C83FD2BCFCCA37A373
            EC3826B7B3CC947BA67E6257CE9FB5D985200A002800A0028DC194FF0069CF12
            1F11E9FF000BFCC9034BA6F849B4F719FBA23D42EC28FF00BE769FC6BE9B013E
            6A28FC2F8B30CF0F99CDDB46792786BC5BE29F065F9D57C25E22D4746BC28633
            716372F04854F55DCA41C5769F36753FF0D03F1CFF00E8AFF8C3FF0007371FFC
            55020FF8681F8E7FF457FC61FF00839B8FFE2A800FF8681F8E7FF457FC61FF00
            839B8FFE2A800FF8681F8E7FF457FC61FF00839B8FFE2A8011BE3FFC726186F8
            BDE2F23D0EB33FFF00154058CAD4BE2B7C4DD6119355F883E22BB56EA26D4A67
            07F36A02C739717F7D77FF001F7793CDFF005D242DFCE802FE87E12F14F89AEA
            3B1F0EF87352D4EE253848ED2D5E5663EC141CD007D17F0C3FE09C3FB50FC489
            229EF3C250F84B4F9304DD78826FB3B01ED0A86949C7AA01EE280B9F707C0FFF
            00825BFC14F87525BEB3F122FEE7C7BABC587F2AE23FB3E9F1B75E20525A4C7F
            B6E41FEE8A04D9F64697A5699A25843A5E8DA7DB58D9DBA848A0B788471A28E8
            028E00A045AA002800A002800A00FE7DFF00695FF92FDE3EFF00B0F5D7FE8668
            291FA4FF00F048BFF9375F127FD8E373FF00A47694099F70D020A002800A0008
            041520107820D007CABFB4A7FC13CBE0E7C796BAF11E8518F0678BA6CB9D46C2
            106DEE9FFE9E20E031FF006D4AB7A938C503B9F99FF1B3F624FDA0BE05CD3DC7
            887C1F2EABA344495D63470D736A57D5B037C7F4751ED9A0773C42CAFF0054D1
            AEC5CE9F7973657313021E291A37523DC608A00F70F037EDD1FB54FC3F8E3B7D
            1BE2EEA9776D180041AAAC77E9B47F08F3D58A8FA114058F61D13FE0AD7FB476
            9F1AC5AAF863C0DAA81D6492C2E6290FE31CE17FF1DA02C6F1FF0082C07C5FF2
            F03E15783C3FF7BCDBAC7E5BFF00AD016397F107FC158BF699D5A368B49D27C1
            5A2678592D74D9A5907FDFE99D4FFDF34058F11F1FFED81FB4A7C4C8E4B7F167
            C5CD724B59B21ED6D25167030F431C2154FE2280B1E48A97DAA5D04459EEEE65
            3C000C8EC7F99A067D39F027FE09DBF1FF00E32CB6FA96ADA3FF00C217E1E970
            CDA8EB11B2CAE87BC56FC3B9C74276AFFB540AE7E9D7ECEBFB1A7C18FD9BED12
            E7C2FA39D53C44C9B6E35ED45564BA7F511FF0C29FECA0F4C962334127BAD007
            E52FFC15FF00FE4AFF00823FEC5B6FFD2A968291C57FC12BBFE4E8E2FF00B01D
            F7FE82B4033F62EE3FE3DE5FF71BF95049FCE6F8F3FE479F117FD85AEFFF0047
            350523F62FFE0991FF002689E1BFFAFF00D4FF00F4AE4A04CFAAE81050014005
            0014005007E59FFC1613FE4A07C3DFFB055EFF00E8D8E81A3CCBFE096FFF0027
            5965FF00603BFF00E494033F6668105003649238636965708880B33138000EA4
            D007E0CFED8FF16E4F8CDFB4278ABC5514E64D3E0BA3A769E33C0B787E45C7D4
            827DF34148FADBFE0917F087CFBDF15FC6DD4ED7296C1743D2DD87FCB4601E76
            1EE17CB5FA4868133F4CA8105001400500140050014005001400500140050078
            A7ED91F08D3E33FECF5E2BF0AC36E25D46DAD4EA7A6F1922E6005C01EECBB947
            BB0A00FC1C533D9DC8652D1CD03E47AAB29FE845051EA7FB477C543F18FC55E1
            FF001A4EECD7A7C31A758DF13DEE60564739EE4E158FBB500707E15F1CF8CFC0
            D713DD7837C55AAE8735D208E6934FBB781A45072031423201E79A00E93FE1A0
            7E39FF00D15FF187FE0E6E3FF8AA02C1FF000D03F1CFFE8AFF008C3FF07371FF
            00C55001FF000D03F1CFFE8AFF008C3FF07371FF00C55001FF000D03F1CFFE8A
            FF008C3FF07371FF00C55001FF000D03F1CFFE8AFF008C3FF07371FF00C55001
            FF000D03F1CFFE8AFF008C3FF07371FF00C55001FF000D03F1CFFE8AFF008C3F
            F07371FF00C55001FF000D03F1CFFE8AFF008C3FF07371FF00C55001FF000D03
            F1CFFE8AFF008C3FF07371FF00C550163F627FE09FBE22D7BC55FB2B784B5BF1
            36B37BAAEA13C97C25BABC9DA595F175201966249C0007E14099F455020A0028
            00A002800A002800A002800A002800A002800A002800A002800A002800A00C3F
            1AF83742F1FF00866FBC25E2581E6D37514F2EE23472859739C64544E0AA4796
            5B1D185C4D4C25555A97C48F1CFF008618FD9D7FE854B9FF00C0C7AE5FECFA1D
            8F7FFD6FCD3F9D7DC1FF000C31FB3AFF00D0A973FF00818F47D428F60FF5BB34
            FE7FC03FE1863F675FFA152E7FF031E8FA851EC1FEB7E69FCEBEE0FF008618FD
            9D7FE854B9FF00C0C7A3EA147B07FADD9A7F3FE01FF0C31FB3AFFD0A973FF818
            F47F67D1EC1FEB7E69FCFF00807FC30C7ECEBFF42A5CFF00E063D1F50A3D83FD
            6ECD3F9FF00FF8618FD9D7FE854B9FFC0C7A3EA147B07FADF9A7F3AFB83FE186
            3F675FFA152E7FF031E8FA851EC1FEB7669FCFF800FD867F675073FF00089DC1
            FADE3D1F50A3D83FD6ECD3F9FF0002F5AFEC57FB395A9CB7C3F8A7FF00AEB732
            9FE4C29AC0D05D0CA7C5599CD7F10E9747FD9ABE04E8655B4FF861A1A95E9E6C
            1E77FE864D6AB0D496D138E79EE6357E2AAFEF3B9D27C31E1BD013CBD0BC3FA7
            69CBD36DADAA443FF1D02B5508C7647054C4D7ADF1CDBF99A78C74A68C37DC29
            882818500140050072BF123E19F84BE2BF874F85BC696725D69C6649CC49294C
            BAFDD39159D4A51AB1E596C766071F5B2FABEDA83B48F2AFF8618FD9D7FE854B
            9FFC0C7AE6FA850EC7B7FEB7669FCFF807FC30C7ECEBFF0042A5CFFE063D1FD9
            F47B07FADD9A7F3AFB83FE1863F675FF00A152E7FF00031E8FA851EC1FEB7669
            FCFF00807FC30C7ECEBFF42A5CFF00E063D1F50A3D83FD6FCD3F9FF00FF8618F
            D9D7FE854B9FFC0C7A3EA147B07FADD9A7F3FE01FF000C31FB3AFF00D0A973FF
            00818F47D428AE80F8BB346ADCFF0081EEBA5E9B67A3E9D6DA569F108ADACE25
            86141FC28A3007E42BB12515647CDD4A92AD37396ECB54C80A002800A0028022
            B9B682F2DA5B3BA8525867468E48DC655D48C1047704526935665426E9C94E2F
            5478337EC33FB3AB316FF844EE064E702F1F02B8DE028BD6C7D2478B7348A515
            3FC04FF8618FD9D7FE854B9FFC0C7A3FB3E8F61FFADD9A7F3FE01FF0C31FB3AF
            FD0A973FF818F47D428F60FF005BB34FE7FC03FE1863F675FF00A152E7FF0003
            1E8FA851EC1FEB7E69FCFF00807FC30C7ECEBFF42A5CFF00E063D1F50A1D83FD
            6ECD3F9FF0390BDFF82657ECB3A85DCD7B71A36BC6499CBB63542064FA7CB5D3
            1A6A0B963B1E26231D571351D4ABAB66F685FF0004FCFD9ABC3DA7AE9B65E19B
            F9235666DD35F333124F723158D4C253AAF9A48F4707C458EC0D3F6542492F43
            47FE1863F675FF00A152E7FF00031EA3EA143B1D5FEB7E69FCEBEE0FF8618FD9
            D7FE854B9FFC0C7A3EA147B07FADD9A7F3FE01FF000C31FB3AFF00D0A973FF00
            818F47D428760FF5BF34FE75F707FC30C7ECEBFF0042A5CFFE063D1F50A1D83F
            D6FCD3F9D7DC75FF000CBF66DF84BF08F5B9BC43E09F0FB5ADFCD09B73349334
            8421392067A6703F2AD6961A9D177823831F9EE3733A6A9E225747A85741E385
            00140050014005001401CFF8EFC0BE1BF891E19BAF08F8B2C8DD69B79B7CD8C3
            952707230474E45454A71A91E596C74E131757055556A2ED247907FC30C7ECEB
            FF0042A5CFFE063D737D428F63DEFF005BF34FE7FC03FE1863F675FF00A152E7
            FF00031E97F67D1EC1FEB7E69FCEBEE0FF008618FD9D7FE854B9FF00C0C7A3EA
            147B07FADD9A7F3FE01FF0C31FB3AFFD0A973FF818F47D428F60FF005BF34FE7
            5F707FC30C7ECEBFF42A5CFF00E063D1F50A3D83FD6ECD3F9FF00FF8618FD9D7
            FE854B9FFC0C7A3EA143B07FADF9A7F3AFB8CED5FF00E09F3FB316BAF0C9AA78
            3AEE636F1F951FFA7C836AEE2D8FCD89FC6BA29518D15CB13C7C7E655F32A9ED
            310EECA1FF000EDCFD937FE845BAFF00C18495A9C01FF0EDCFD937FE845BAFFC
            18494007FC3B73F64DFF00A116EBFF0006125001FF000EDCFD937FE845BAFF00
            C18494007FC3B73F64DFFA116EBFF06125001FF0EDCFD937FE844BAFFC184940
            176CFF00E09DDFB25DA3066F864971ED35ECC47E8C2803B3F0FF00EC87FB33F8
            61D64D1FE0BF869193A19ED8DC7FE8D2D401E9DA2F86FC3BE1B83ECBE1DD074E
            D2E0C63CBB2B54817F240050068D001400500140050014005001401F3A78A3F6
            00FD993C63E22D47C53AF7832E66D4754B87BAB9905F48A1A46392703A5007A7
            FC1BF823F0F3E03786AEBC25F0D749934FD36F2F5F50963799A426764442D93F
            ECC6831ED401DE5001400500140050014008CAAEA51D432B0C1046411401E35F
            133F63DFD9CFE2C196E3C55F0CB4B8EF65EB7BA7A7D927CF7398F009F720D007
            CD7E32FF008244FC2ED45E49FC13F10F5CD1F272905D4697283EADC1A0773CA7
            58FF0082407C4781D9B44F8AFA05CA7F0ACD692A37E272450173147FC123FE38
            17DA7C6DE180BFDECC9FCB1405CE8744FF00823F78EE6915FC41F16F44823FE2
            4B6B295DFF00024E280B9EBFE09FF8249FC17D1A48E7F19F8CBC41E2065C168A
            3D96B1E7D323248A02E7D3BF0CFF00669F819F085637F017C36D1EC2EA3C62F1
            E0135CE477123E594FFBB8A0573D36800A002803C8BE33FECADF063E3EEB561A
            FF00C4CF0F4DA8DEE9B6A6CEDDD2E5A20B16F2F8C0EBCB1A00A3F097F63BF811
            F047C583C6BF0F3C313D86ACB6F25B095EEDE41E5BFDE183C76A02E7B5328752
            8DD18106803E69D43FE09D5FB2B6A97F73A9DE7822E9EE2EE679E5617F20CBB3
            1663F99340EE7B4FC2BF857E0CF833E0DB5F0178074E7B2D1ACE49658A1794C8
            4348E5DFE63CF2CC6811D7500140050014005001401E4DF1A3F65DF839F1FB51
            D3755F89BE1F9B51B9D2A1782D592E5A2DA8E416181D795140197F09FF00637F
            80BF053C5C9E38F87DE179EC7578EDE4B6599EEDE40237C6E183C761401EDB40
            050055D574DB6D634CBBD26F37F917B0BC12EC6DADB1810707B706803E6B6FF8
            26F7ECA0EC5DFC0F78CCC7249D424249A0773DC7E16FC2CF057C1AF06DAF80FE
            1FE9234FD1ED2496548B79762F231666663C93938FA003B5023ADA002800A002
            800A002800A002800A002800A002800EBC1A00F9AB54FF008276FECABABEA575
            AADD780E659AF2679E411DEC8A81989270074193D28024BCFF00827AFECB37DA
            6D86953F8126F234E12084ADEB86F9D816DC7BF238F4A00A3FF0EDCFD937FE84
            5BAFFC18494007FC3B73F64DFF00A116EBFF0006125001FF000EDCFD937FE845
            BAFF00C18494007FC3B73F64DFFA116EBFF06125001FF0EDCFD937FE845BAFFC
            18494007FC3B73F64DFF00A116EBFF0006125001FF000EDCFD937FE845BAFF00
            C18494007FC3B73F64DFFA116EBFF06125001FF0EDCFD937FE845BAFFC184940
            07FC3B73F64DFF00A116EBFF0006125007BB7C32F867E11F843E0CB1F00F81AC
            1ECB46D3CC8D042F2172A5DCBB72793F331A00EA6800A002800A002800A00280
            0A002800A002800A002800A002800A002800A002800A00280B85001400500140
            0500140050014005001400500140050014005001400500140050014005001400
            5001400500140050014005001400500140050014005001400500140050014005
            0014005001400500140050014005001400500140050014005001400500140050
            0140050014005001400500140050014005001400500140050014005001400500
            1400500140050014005001400500140050014005001400500140050014005001
            4005001400500140050014005001400500140050014005001400500140050014
            0050014005001400500140050014005001400500140050014005001400500140
            0500140050014005001400500140050014005001400500140050014005001400
            50014005001400500140050014005001400C79A28C85791549E8090334B41A8C
            9EA931FD7914C4C2800A002800A002800A004665405988007A9A5A024DEC2249
            1C83746EAC3D41CD3D3A0DC5C5FBC875020A002800A002800A0042C17A90280B
            37B0B4008580EA40A340B3E82D001400500140050014008481D78A02CDEC2D2B
            808083D0D016685A6014005001400500140080827839A02CC0903A9C501A8B40
            05001400500140050021207534059B16800A002800A002800A00280182684B98
            C48A58751B86695D15C92B5ECEC3E99214005001400500140050021603A91CD0
            1662D001400500140050014005002332A02CEC001DC9A06937A211244917746E
            AC3D41CD2D1838B8E8D0EA620A002800A002800A00C0F1F78A9BC11E0DD5FC57
            1E9179AA49A6DB34D1D959C4649A77E8A8AA39E49193D864F6A8A92E48B91D18
            5A2B115A349BB5FA9E27E0DF8C3FB4B78AF5ED2F43D5FE0845E1E8AE2E6396F3
            5096E83C5159900B60673E6738C57253AD5A6D271B1F418BCB72BC3D294E159C
            9F6B753E8BAEE3E5C28105030A002800A0028018D3448C11E4504F404819A5A7
            51A8C9EA931F4C41400500140050014005001400500140050014008481D4D01A
            F41680132338C8CD01A8B400500140050014005000083D08340F5414082800A0
            02800A002801B24B1C43323AA8F527149B486A3293F753155830CA9041F4A62B
            35B8B40050014005001400500264671919A0350240EA40A005CD001400500140
            0500140050026E19C646681EA2D020A002800A002800A003A5000083D0E680B3
            4140050014005001400500140050014005001400500140050014005001400500
            14005001401CAFC52F1B43F0E7E1EEBFE359A3127F6458CB729196037B85F957
            9E3938ACEB4FD941C8ECCBB08F1D8A8505F699F2CFC2CFD9AF54FDA1BC283E2F
            FC60F88DE264D5BC444CF650E9970B0456D00385182181CE0F002E07AF5AE0A5
            8696223ED2A49DD9F5F986774F29ADF53C2528B8C74775AB7D4EE3F650F1D78C
            F4EF1878DFF67DF1FEB52EAD77E0A9C1D2AF6743E74D65BB68DED9E400D132E7
            902423240006B849CF9A54A7AD8F3F8870987951A598E195954DD7667D315DC7
            CA0500140050014005007C87E3C3E29FDA67F684D57E0DDBF8A353D0FC13E0F8
            125D53FB3E411CD7539030339208C900120E3078E735E6CF9B1359D34ED147DB
            61634723CB638D9414AACDE97E88C7F13786359FD8AFE237847C49E16F186BBA
            AF817C4F7A74CD72CF53956610B9C6D7046DF9B6962A42823CA60490C4199465
            82A89A778B36A1569713616A53AB051AB0574D687DA60EE008EF5EA1F08D585A
            04140050014005007CA1FF000507BDD76DBC15E12B7D0350BCB5B9BCD64C03EC
            B29467263385E0F3CE2BCECCA52505CA7DA704D2A553153F6C9349753D23F644
            F1B4FE35F817A0CFA84C5F50D283E97781E42F2092162A0B93CEE2A15B9F5ADF
            0753DA524DEE793C49838E0B309C21F0BD51F367FC141BE246B91F8F344F07F8
            7B55BFB34D26CBED97A6DA46452D2BE13257B80A783EB5C3985592A8A3167D5F
            06E5D4AA612A57AD1BDD3B5CFB8BC1CCCFE14D1DDD8B3358C04927249D82BD5A
            7F0A3F3EC5AB579A5DD9B15673850014005001401F38FEDEDAA6A5A47C086BBD
            2EFEE2D27FED7B45F32090A360EFC8C8E6B8B1F271A5747D3F0952856CC396A2
            BAB33DE7C32CCDE18D2DD98963630124FF00D7315D50F84F031292C4492EEFF3
            3E77FD8E754D4B51F137C564D4350B8B95B7F11B47109642FE5AE0F0B9E82B93
            08DB94EFDCFA5E24A34E950C3382B5E27D3B5DC7C90500140050014008DD0D24
            1D7EE3E0EFD9D3E30EB1E17FDA87C5DE11F116AD712689E25D7350B0B513CC59
            21BA8E6631850738C86DB8040F9BDABC8C35771AEE12D99FA4E7D94D2AB9542B
            D15694773D57F6BED5B54D3BC7FF0004A1B0D46E2DA3BAF16471CEB14A544A9E
            6DBFCAD8EA393C1F5AEBC649C650B773E7F872942AD1C539ABDA0EC7D3A3A576
            9F2EC281050014005001401F307ED85AAEA7A778EFE0E4361A85C5BC775E2168
            E758A42A245CC5C301D47D6B831926A50B1F5DC35469D5A1897357B25FA9F4F0
            E82BB91F22C5A6014005001400500781FED7FF00157C51F0FBC17A5787BC0739
            83C47E2ED4134BB29D480D0EEC02C0E46D625800DDAB8F1956508A8C3767D270
            DE5F4B175E55710BDC82BB3CEF5FFD8B6EFC2FE08B8F19784FE29F8C1BC7BA6D
            AB6A11DCC97A04335D2AEE65DA06E504EE03E638CF39AC658370873464EE7A74
            38929E2710B0F5A8C7D9376DB55D0F6AFD98FE2ADFFC61F843A4F8AF59D9FDAA
            8CF65A83245E5ABCF19C160B938C82A4E38C93800715D586AAEAD35296E7CFE7
            981865F8C952A6EF1DD1EAD5D0790140050014005001401F09FEDD7E3AF175C7
            C47D3F45F06EA93C10F81B471ADEA66D666474335CC51E180E08E602339FBC7B
            57938FA93534A1D373F45E11C161DE1653C4A57A9751F923ED3F06F88EDFC5FE
            12D1BC5368BB62D5AC60BD55CE4A891036D3EE338FC2BD38494E2A47C162E8BC
            3579D297476366ACE70A002800A0028003C5007C7DE2787C4BFB54FED03E20F8
            61278A355D13C05E064517A9A74A2296EAE89C2EE249CE58390769C0523009CD
            79B2E6C556704ED147DC51F639065B0C53829559ED7E88A5AE78735FFD8DFE26
            F84AFF00C2BE2FD6756F03F8AEF469BAA69FAA4BF6868E66236BA6028071D0E3
            23690720D4B8CB095159DE2CBA5568711E12A2AB051AB0D534B747D9C0E403EB
            5EA23E11E81400500140050014015356D4ACF46D2AF357D466586D6CA092E279
            1BA2468A5998FD0034A4D455D9A5283AB5234E3BB67C21FB217C4CF185C7C7F9
            EFBC5F75706CFE24DA5FEA3611B4ECD04645D484EC0DD3E68A440076238E6BC8
            C1D59BACF9B667E8BC4796E1A39647D82F7A9DAFF3EE7DF55EC1F9B050014005
            001400500719F193C7EBF0BBE18F887C75E50965D2ECDA4810AEE0D3310B1E46
            4646E604F3D01AC6BD4F650723D0CAF06F30C5C30FDD9F337C35FD96351F8E1E
            06B6F8B3F163E24F8A87897C5111BF812D2ED520B581893000B86C8DBB5B00A8
            0182E06335C54F0B2AD0E7A927767D56373EA596623EA985A51708E8EEB57DCE
            F7F648F887E2FBAB9F157C18F8837B35F6B5E07BBF221BB987EF27B42484673B
            8E4F008F63C9AD709524EF4E7BA3CEE23C15182A78EC3AB46A2BDBB33E8FAEE3
            E582800A002800A002800A002800A002800A00F0EFDB2745D5752F817ACEA7A1
            EA173677BA2B47A82496EECAECA8C372FCBCF20D72E313749B8F43DEE1C9D38E
            3A30AAAEA5A7DE77FF00077C5A9E39F85DE19F15AE036A1A6C12C8BBF76D7D80
            3027D4106B5A13F694D48E1CD30AF098BA947B3763C53E0AEA3A97C46FDA8BE2
            4F8CDB52B89746F0CECD12CA212B2C6930F964CA670DCAC9C9F6AE6A12752BCA
            5D11EE6694A9E0F2AA146CB9A5AB7D6C7D3B5DC7C9A0A002800A00280239FF00
            D53FFBA6932E3F12F53E68FD86355D4F55F0F78FDB53D46E2ECC1E2DB98A2334
            A5CA208D30A33D07B571E0DB6A57EE7D3F14518529D1E456BC11F4DD769F2A14
            00500140050023B6D42DE833431A57691F117C34F04EB7FB6BEA5AF7C4FF0088
            5E32D6747F0F595F3E9DA368FA45D88CC1B42B3162CAC09C32E4E32493D0002B
            CAA5096324E737A1F7F8FC551E1AA70C361E9A94DABB6D1DF7C0BD0FE217C1BF
            8E5AC7C1C9F55D735FF034DA78BDD2EFF51477FB34BF29F24483E4CE0B67819C
            6401CD6F4233A355D37AC4F3334AB85CCF011C624A3553B34BAF99F5057733E4
            82800A002800A00286347CC1E1CD575393F6F3F1569526A170D6517872074B73
            2131AB18A1C90BD01E4F3EF5C119378C6BA1F5B5A8D35C3D4EA25EF5DEBF336F
            F6E9D4B50D27E015EDE6997D3DA4E351B55124321460096CF22AB1B271A7A773
            9385A942B63B966AEB959ED5E0A667F07E88EEC599B4FB72493924F962BAA9EB
            05E878D8E4A389A897F3336AACE50A002800A002800240193401F9FC7E2FF893
            FE1AFD7C6FFDB3743C24DE22FF00845C4649F2CB797B76ECCE3FD67F1578DEDE
            5F59E6E9B1FA5ACB283C93D8A5FBDE5E6F3B1FA023919AF64FCD360A002800A0
            02800A00C1F1F3BC7E07F10491B1565D32E4AB03820F94DCD454D20D9D3824A5
            89827DD7E67917EC43A85FEA9FB3EE8D79A95E4D753BDC5CEE96672EC70E7A93
            CD73609B9524D9ECF1452852CC25182B2B23DEEBB0F9D0A002800A002800A002
            800A002800A002800A002800A002800A002800A002800A002803C0BF6E59E683
            F66EF1198598179ACE36C7F75AE23047E55C98EFE033E8B8557FC2A53FEBA33D
            2FE0D5B4169F0A7C2705B2AAC6BA45B600E9CC609FD6B5A1FC3479D9B36F1B55
            BEECE92DF42D0ED3539F59B4D1EC61D42E576CF751DBA2CD28E386703730E075
            3D856A924EEB7389D5A928A849B6917A9998500140050014001E86803E52FD90
            7FD2FE2E7C66D4EE8EEBB3AE34259BEF6C0ED81F4E0579D83D6ACD9F67C4BEEE
            070B15B597E45CFF0082842AFF00C29DD127E9241E28B3923FF7BCB987F226AB
            30FE1AF530E0FF00F7D9AFEEBFD0FA4B409649F42D3A69B3BE4B4899B3D72506
            6BB61F0A3E6712AD5A697765FAA310A002800A002803E5FF00DB88661F8643D7
            C5B6FF00D2B831DB47D4FAEE14767886BF908BF66365F873F1AFE2AFC19B8290
            DBFDA13C47A6C439C432001C93F47838FAD2C2FEEEA4A97CCACF97D7707431AB
            7D62FF00AFBCF9EBE2BABF8F7C35F183E33CC09B7B9F1358E8BA7383BA378219
            31B94FBED53FF02AE3ABFBC53A9E68FA5C03FA9CB0F815BA849B3F447C19FF00
            228E8DFF005E107FE8B15ECD3F851F9962FF008F3F566CD59CE1400500140050
            07CCFF00F0507FF9200DFF00619B3FFD9EB8731FE09F57C1DFF232F93FC8FA0B
            C2FF00F22B695FF5E307FE8B15D70F851F398AFF007897ABFCCF9BBF62CFF91A
            3E2DFF00D8CCFF00C8D71E0FE39FA9F53C51FEEF85FF0009F53D779F1C140050
            01400500237DD3496C1D7EE3F3D745F87977E36F0DFC6ED5F4346FEDEF0A78D9
            F5AD35D321F7C4F316518E795C8FCABC68D3E78CDADD33F50C4E35616BE1A9D4
            F827169FCEC75FF19BE22597C5387F66FF001A59CA8CF7BE2683ED0AA47C93AC
            B6E24538E87703C56D5A7ED5539799E665B837809E368F68BB7A6A7DB82BD43E
            098500140050014005007CADFB677FC8FF00F057FEC646FF00D0A1AF3B1BF140
            FB3E16FF0077C57A2FD4FAA0741F4AF411F182D300A002800A002803E4EFDA98
            FDB3F688F82FA5DD126D0DFBCC54FDDDE1B8FC7815E7E2BF8D03ECF87B4CBB17
            25BD8FABDA3492331C88AE8C30CAC3208F435DFBAD4F8DBB4EE8ABA568FA4689
            6BF62D134BB4B0B7DC5FCAB585624DC7A9DAA00CD25151D8AA952751DE6DB7E6
            5CAA202800A002800A004660AA589C003346C095F447C57F0DEEFC0FF14FC43F
            1D7C57E2DF1768F647C4E66F0DE9DF6DB88A29A2B648D8065572323262C7BC75
            E5D371AB2A9293DCFBEC7431180A784A3460DF2EAECBBFF4CF4DFD857C5EDE22
            F81969A1DC4886EBC35773E9AE03EE3B376F427FEFA207B2D6F809F352B763C9
            E2EC2BA1983A89594D267D115DA7CB8500140050014008DF74FD2805B9F287EC
            4D9BBF18FC5DD56E496BC9BC426390B7DE2A3711FA935E760BE39B3ED38A74C3
            E1A2B6B7E88FA8F53D1345D6442358D26CAF85BB8921FB4C0B2796FF00DE5DC0
            E0FB8AF42514F73E3E9D5A94FE06D5FB177A702999850014005001400500788F
            ED95E361E0AF803E2278A7F2AEB5954D26038CF331C383EDE5892B97193E4A2F
            CCFA0E19C2FD6B3182B5D4753C07E2D45E0CF861E1AF81BE21F09F89B43BED43
            C0D736F657B0D8DEC4FBC4AAAD348C1589C798AC7FE066B8EAF25254E517B1F4
            9977B7C7D5C5D2AD0769EAAFE5A7F91F73DA5CC17B6B0DE5B48248A78D644707
            8652320FE55EAA77D4FCF67170938BE84B4C90A002800A002803E77FDBCEEAE2
            DBF678D512066027BCB68E4C774DC4FF00302B8B1FFC167D3F082BE671F47F91
            EC5F0C6D6DECFE1D7866D2D028861D22D12303A6D112815D3497B88F131EDBC5
            546FBBFCCF9D7E12B35AFEDBDF136DADCFEEAE6C6296603A6F01719AE2A3A62A
            48FA8CC57370FD06FB9F5857A27C585001400500140050014005001400500140
            199E27D160F11F87353D02E71E56A3692DAB1C6701D0AE7F0CD4CE3CD168DF0D
            59D0AD0A8BA34CF973F656F8803C0DF007C79A36B40ADC7C36BBD44340CD894C
            415A54C83D096DEA3E95E7E1AA7B3A324FEC9F5D9E60BEB79950A90DAADBFE09
            D9FEC3FE17B8D23E0AC3E26D48F99A8F8AEFAE3569E565C3B8672ABB8F7FBAC7
            3FED56D828F2D3E67D4F3B8A310AAE37D9476824BEE3E83AEC3E6EE140050014
            00500473FF00A97FF74D265C7E25EA7CBDFB04FF00C8BBF113FEC70BAFFD1695
            C582DA5EA7D5F167C743FC08FA96BB8F910A002800A00280023208F5A06B43E4
            0BCF871F1D3F661F176ADAEFC14D1A1F15F82B59BA7BCB8D109DB2DAB37384E7
            3803804751818AF35D2AB8693953D53E87DBC71D80CFA8468E39F2548E8A5D0F
            60F823FB48F84FE31DC5CE83F60BBD13C4DA72937BA4DEA6D913040257D40247
            BF35D343131ADEEECCF0F35C8EB65A9544F9A9BD9A3D7EBA4F0C2800A002800A
            00286347CADE19FF009481F8BBFEC5AB7FFD150579F1FF007D97F5D0FB2ADFF2
            4D53F57F99B9FB7CFF00C9BD5F7FD84AD3F9B5563BF85F338B84BFE461FF006E
            B3DCBC11FF00226E87FF0060EB7FFD162BAE97F0E3E8789987FBD55FF1336EAC
            E40A002800A00280397F8A1E2B87C0FF000F3C45E2D9C6574BD3A7B90A0E0B15
            42401EE4E00ACEACF920E47665F41E2B150A2BAB47C33A868DE184FD8CED7574
            F18E907C5D0EABFF00093B235E446F165697054286DDBB183D2BCA6A3F5652BE
            BB9FA146A5759DBA4E0F92DCBE5B1F73FC31F14C3E36F87BE1DF15DBE766A9A6
            C173827254B20241F70735EAD19FB48291F9F66387785C554A2FA3674F5A1C41
            4005001400500607C41FF9113C43FF0060BBAFFD14D5157F86CEAC07FBD53F55
            F99E37FB09FF00C9BA689FF5F373FF00A30D72E03F828F6F8B3FE4652F45F91F
            41D769F341400500140050014005001400500140050014005001400500140050
            01400500140050079A7ED1FE08B9F887F057C55E18B0B769EF26B1696D620C14
            BCD1FCE832781CA8AC3150752938A3D6C8F171C1E3E9D69ED7D7D0E33F65CF8C
            FE0DD57E09E916FAD789EC6C752F0E5A7D935586F27485EDCC591B9831E1703A
            9F4ACB0D5A0E9A4DEA8EFCFB2BC4471D29D38B719BBAB6BB9CE7ECD3E2BF10FC
            5AF8E3F12BE2A5AEABA8BF82D19349D1E094C82DA561B332C6ADF286DB10240E
            479C33D798C34E556ACAA7D9E87467B87A580C0D0C234BDAEF23EA1AEF3E4828
            00A002800A000D007C83E04D7F4CF819FB5B78DFC3DE3194697A678E04577A55
            CCA7F70F21E70CFD1493B873C038F515E65392A1889296CCFB8C6529E6F9352A
            9415E54F4696E3FF006C2F11E9FF00157C43E01F815E06BEB5D5357BCD79351B
            CF224F316CA3890A832EDCE01599DBD8479EE29E2E6AAB8D286A4F0E61A79752
            AD8FC4AE556B2BF5B9F5BDBC296F04704630B1A8403D0018AF4568AC7C5CE5CF
            272EE494C90A002800A002803E60FDB87FD57C31FF00B1BADFFA570E37ECFA9F
            5DC2BBD7FF0001C7FED83AAEABF067E29F85BE35682F246755D0751D06E0469F
            299FC87F21A43DFE692338CFFCB1AC31B274271AA8F4B86694334A1570351ECD
            35F277FD0E7FE217824781BF602D16CE58512EF53BDB2D56E8A9C8779E4DCA7F
            EF8D9F9529D3E4C22F52F0B8A58AE219CA3B28B4BE48FB5BC19FF228E8DFF5E1
            07FE8B15E9D3F851F098BFE3CFD59B35673850014005001401F3DFEDD7E1BD53
            C45FB3CEAF269703CCDA55D5B6A13222966F291B6B9007F743EE27B004F6AE2C
            7C5CA8BB743E9B84AB428E651E776BA6BF03B5F87FF1AFE1AEABF0AB4CF17B78
            BB4B82CEDF4D84DE092E9035B48235DD1B8CF0C0F18FA7AD694EBD3F66A57393
            1994E2E38D952E4776F4EDAF99E55FB0DDBCFA85BFC42F1A24322E9FAEF88E59
            6CA464204B181F7949EA39C647706B0C0DDF34FBB3D5E2B6A0A861DBF7A31D4F
            A92BD03E3C2800A002800A02C237DD3F4A4B40EA7CB9FB1C431CFE2AF8D904C8
            1D24F16CCACA464105E60457060B573B9F65C52DC63866BA2FF23E7BF88BE19D
            5FE197ED25E11F85E51BFB013C6D69AEE905B710B1DCCF0EE45CE06032F41D0D
            71D552A55E34FA5EE7D2E06AD2C76515718BE3E47167E940E95EE1F94BDC2810
            50014005001401F2B7ED9DFF002503E0AFFD8C8DFF00A1435E763BE381F67C2D
            FEEF8AF45FA9F540E83E95E89F182D00140050014005007CB7FB6F6937DA4A78
            0FE2CD959CB343E12D72296FDA2E5D2DD981381EF8233D066B831B16B96A2E8C
            FB0E15AB1ABEDB05276752365EA7A478D7F68CF863A2FC22B8F88F6BE2AB3B8B
            6BBB263610C726279E765216211FDF0FBB82081B7049C006B6A989A6A9F3A679
            784C8F17531AB0F283D1EBDADEBB19BFB1DE97E32B1F823A5DF78E2FAFAE750D
            5A592FA3FB6BBB4A903E046A77F38C0C8F620F7A58452F65796EC7C453A12C73
            861FE18E9F33DBABA8F09050014005001401C27C74F17AF813E11F8A7C4F960F
            6BA6CA22DAC15BCC71B5707D416CFE158E227C94DC8F4B28C37D6F1B4E97767C
            FBF01FF630F83FE25F855A0F89FE21F87EEF52D7759B717F73335F5C4057CD3B
            957623A8E010338C9AE4A182A72A6A535AB3E9337E27C6D2C5CA961E568C74D9
            7425FD9BB46B2F825FB48F8FBE0A589920D1F52B78B55D223998B3BA819C06EE
            1433AF3CFCBC93D6961A2A8579525B067B5A59AE57471F2F8968CFAE2BD247C4
            85001400500140011918A00F8FFE11EBDA57C0FF00DA97E21F817C6738D2ADBC
            657115F68B3CA716F21CBB6D2FD159838033C6576E77100F9B464A8579425D4F
            B8CCA8D4CDF29A388A0AEE1A348D5FDA3BE23CFE39F897E03F83BF0ABC47712E
            B0BAB25FEAD269B3394B7B651CA4AC9C72092467818271919AC455F6938D3A6C
            E7C9F2F584C2D6C66363656B2BF73EAA45DA8ABE800AF411F20DDDDC5A041400
            50014005007CA9FB56E9F17C57F8C3F0CBE044AF3AD8DDDC4BAAEA9E531C3408
            0FCA71CA9C23007B6FAF3B17155AA4691F67C3B51E5D82AF982DD2B2F520F8CB
            FB10FC18D37E18F88354F02785AF2D35DB1B27BAB375D4679773A0DDB4AC8ECA
            41C1078FA628AD82A4A9B715A8657C538E962E30AD2BC64ECF44B73D77F65FF1
            A8F1E7C0EF0B6B2F70B2DC4366B657255701658BE423F000574E167CF493678B
            9FE1561330A905B37747AAD741E3050014005001401E51FB53782AFBC7BF02BC
            55A16956BF69BE5B51756F10EACD1307207A9DA1B03B9C0AE6C5D37529348F6B
            87B171C1E614EA4F6BD9FCCE7BF66EF8E9E02D7BE08E9171A97896D2C2F7C33A
            7C561AC437B288A48248630A5C86C65582EE0C323AAFDE560270F8883A6AEF63
            A739C9F134F1D2508B6A4EE9ADB538AFD9462BAF1DFC63F8A1F1B21B4F2F46D5
            AF05869D2B6499446705D4F42A40078F5AC708B9EACEAF43BF885AC26068602F
            EF25767D5B5E89F1A1400500140050014005001400500140050007D2803F387F
            6988FC43E00F8C5E3FF86FA05848D67F1646993C6A87F7924BF6856253EAFE6A
            63DFD2BC3C4B953AAE9C7691FAA646A96372EA78BABF151DBE47E83783BC3D6D
            E12F09E8FE17B3398749B182CD188E584681771F738C9FAD7B308F24544FCCF1
            75DE27113AAFAB6CD8AB39C2800A002800A0064FFEA5FF00DD3FCA932A1F12F5
            3E5DFD827FE45DF889FF006385CFFE8B4AE2C0ED2F53EB38B3E3A1FE047D4B5D
            C7C88500140050014015B538AEE6D3AEA1B0B8F22E6485D619700F96E54ED6C1
            EB83834A5B686949C54D39EC7CF3FB29FED037BE33F0FEB1E18F8BDE26B6B7F1
            C685A94F05DDADE469692F92B800ECC2A92AC1D481C8C0CF519E2C36239E2E35
            1EA8FA5CF726F6152157051BD292D1AD4E320D7343F88BFB71E89ABFC2E963BA
            B3D074C9E3F105EDB710CDF2BA85DDD1FE668F91C1DBC138ACD4954C5270D96E
            7A13A55309C3F2862B4727EEA7B9F610CF7AF48F855D0281850014005001402D
            CF923C43ABD8FC2CFDBA9BC4BE31B98F4FD1FC5BE1E486D2FA66D902C88AA855
            9CE003BA2E99E37A93D6BCD93F658BE696CCFB6A14E59870F7B2A1ACA0F55EAE
            E5DFDBABC6FE19D63E16DA780344D5ADF51D7B5BD4ED4DA58DA482595D413C85
            5C9EA401EB558DA91941456ED99F0B606BD1C4CB11563CB18C5EAF43E97F0C59
            4BA778734BB09C624B6B38627FAAA007F9576D3568A4CF95C5CD55AF39C766DB
            34EACE70A002800A002803E70FDB9B5ABA6F863A57C3AD2C799A878DF5BB5D32
            3851B12B44ADE63B20EFF32C6A7B7CF5C58E97EEF91753EA785292FADBC4CB6A
            69BF9F412E3F60BFD9FF00FE11C7B183C3B78BA9FD8CC497CDA95C13E7ECC094
            A6FD9F7B9C631ED49E029725ADA970E2ECC16215472F76FB596C37F610F10CD7
            3F096FBC0DA812B7DE0DD66EB4D78DC9F33CB2DE623303C8E59D40FF00628C03
            FDDB83E9A13C59452C5C7131DAA24FE7FD58FA4ABB8F950A002800A0028039FF
            00883FF2227887FEC1775FFA29AB3ABF033AF03FEF54FD57E67CEBFB177C4FF8
            73E1BF80BA3E93E20F1D685A75EC771705EDEEAFE28A4505F232ACD9AE3C1558
            46959B3E978A3038AAD984A74E9B6ACB647D29E1DF16F85FC5D6D25EF85BC41A
            7EAD042FE5492D95C24CA8F807692A4807041C7BD77467196B167CA56C3D5A0E
            D562D3F335A99905300A002800A002800A002800A002800A002800A002800A00
            2800A002800A002800EB401E33E2DFD90FE0478CBC42FE26D53C2022BC9E5335
            C8B599A28EE1C9C92EA38E7BE315CB3C2529CB99A3DDC3711E6185A6A9427A2E
            E7A97863C2FE1FF0668769E1AF0BE95069DA659279705B42B85419CFD4924924
            9E4935D118C60AD1D8F231188A98AA8EAD67793352A8C42800A002800A002803
            8BF897F07FE1F7C5CD363D37C75E1F8AFD6024C1364A4B093FDD71C8FE55955A
            30AAAD347A180CCF1396CB9B0F2B19BF0B7F67EF859F07A59AEFC15E1B8E0BEB
            84F2E4BD99CCB395FEE866E839E718CF19E82A6961E9D1D608D71F9CE2F324A3
            5E5A2E87A356E794140050014005001401CDF8D3E1CF83BE212E9CBE2FD19350
            1A4DD2DED9EE765F2A65E8E369193C77ACE74E353E23AB0D8DAD83E6F62ED756
            7E845E3FF865E08F8A1A45B683E39D0A2D52C6D2E56EE285DD942CAAACA1B2A4
            1E8EDC52A94A35172C91584C7D7C0D475284ACD9278BFE1C7833C75E174F0678
            A3438AF7468CC456D0B3228F2FEE63690462AA54E338F2BD89A18DAD86AAEB53
            7693BEBEA6FD9DA5BD85A4363691F970DBC6B1C6B9CED503007E55495958E79C
            DCE4E52DD9353242800A002800A008EE6DADEF2DE5B4BB8239A0990C72472286
            5752305483C104718A5BEE38C9C5DD6E7886A5FB16FECF9A9EB6DADC9E0D3099
            1CC925AC172E96EEC4E4E501E3E80815CAF0545BBD8FA08714665087273FCEDA
            9EC9A1683A3F86749B6D0F40D360B0B0B4411C36F02054451D80AE98C545591E
            1D6AD3AF3752A3BB65FAA320A002800A002800A00E6BC21F0E7C1BE03BAD5EF3
            C29A32584DAF5D1BDD4195D9BCF9C924B9DC4E0E58F4C0E6B38538D3BF29D78A
            C756C628AACEFCBB15BC59F09BE1FF008E75FD23C51E29F0E417DAA683224DA7
            DCB332BC0EAE1D482A4670C01C1C8A53A30A8D4A4B545E1B31C461694A8D295A
            32DCEBAB53842800A002800A00280398F17FC36F05F8F2FF0047D4BC55A2477F
            71A0CE6EB4F76765F225C83B86D233F7475CF4ACE74E351A72E875E1B1D5F091
            94693B296E74F5A1C81400500140050014015355D2B4DD734EB8D2357B286EEC
            EEE3314D04AA192443D4106934A4ACCBA7527464A707668F1BD2FF00634FD9FF
            0049F112F88E0F06F9B247209A2B69AE1DEDE3704104213EA3A1C8F6AE6583A2
            9DEC7BB5389B31A94FD9B9FF0099EDB1C71C51AC5122A2200AAAA30001D0015D
            3B1E036DBBB1D4C41400500140050073FE38F01F857E23E82FE19F18E96350D3
            649125781A4640CCA72325483513846A2B48E8C2E2AAE0EA7B5A2ECCDAB3B4B6
            D3ED21B1B3884505BC6B14683A2AA8C01F90AA4ACAC8C673739394B7673D75F0
            D7C1777E38B7F8913E8A87C456B6FF00648AF83B0710F3F2100E08E4F5150E9C
            5CF9DEE74C31B5A141E193F71EB63A7AD0E40A002800A002800A00F1EFDA5FC1
            5F08BC53E0877F89CDA6D94ECB25A691A8DDB98CC376F1B18C071DB2B9C1E383
            5CD89A74E70F7CF7323C66330D884B0BAF75DD1E21FB07A689A1F8A7C5BE045F
            0E6917BA968C8AC7C51A7334B1DDC65F0232ED900F39C2E3386CE719AE4CBED1
            94A16DBA9F41C6139D5A54ABA934A5F676B58FB42BD43E0C2800A002800A0028
            039A5F871E0D5F1D3FC4A1A3A9F11BDAFD88DEB48E48878F94293B47DD1C819A
            8F671E6E7EA757D72B7D5FEAD7F73B1D05D5B43796D2DA5CC61E19D1A3914F46
            523047E5576BE873C64E32525B985E06F87DE11F86DA3B681E0BD2134DD3DA56
            9FC8476650EDD48DC4E33E838A88538D35689D18AC5D5C6CFDA5677674556728
            50014005001400633401E2FE2AFD903E03F8BFC46FE27D4FC23E55D4F2196E12
            DA768A29DC9C92C838E7DB15CB2C1D29BE668F7A871266187A4A9467A2EE7AB7
            87BC39A1784F47B6D03C37A5DBE9FA7DA20486DE040AAA07F33EFD6BA2315056
            89E3D7AF53133752ABBB66955188500140050014005001400500140050014005
            0071FE26F849F0F7C61E2CD23C71E22F0DC179ADE84D1B585DB330684A49E62E
            00201C3127906B395184E4A6D6A8EEA198E230D465429CAD196E8EC2B4384280
            0A002800A002801194302A4704628B02767739BF03FC38F067C38B7BFB5F0668
            91E9B16A776D7B74A8EEDE64EC002E7713CE00E9510A71A77E53AB158CAD8C69
            D677B2B2F43A5AB3942800A002800A002803CA3E267ECBFF00073E2C6ADFF090
            78A7C35B75470AB2DE59CA6192503801F1C37A648CF4E7815CF530D4AABBC96A
            7B382CFB1D8087B3A52F77B33A5F86DF087E1EFC25D3A5D37C07E1C834D4B820
            CF2025A5988E8598F27E9D3DAAE9D185256823931D99627319F3E22573B2AD4E
            10A002800A002800A00E4FE227C2BF017C56D2E3D1FC77E1DB7D4E0858BC25F2
            1E263D4A30C11DBD8E056752942AAB4D1DB82CC31197CF9F0F2B3390F877FB2C
            7C16F863ACA788BC39E17F335388930DCDE4CD33C39FEE6781F5C66B2A784A54
            DDD23B719C418FC6D3F65527EEF91EB75D278A140050014005001401CCF89BE1
            BF833C63AF687E26F11E8B1DEEA5E1A99A7D2E67761F66918A92C003824944EA
            0FDD1512A719B4DF43AE8636B61E9CE9537652DFCCE9B1C62ACE4398F0AFC34F
            05782B5BD77C45E19D152CB50F124E2E753996473F689033B062092060C8FD00
            EB59C29C60DB8F53AF118EAD8AA71A755DD4763A7AD0E40A002800A002802BDF
            D8DAEA96371A6DEC424B7BA89A19509C6E461823F2349ABAB32E1374E4A71DD1
            E423F63CFD9C40C7FC2B2B1FFBFF0037FF00175CDF53A3D8F73FD66CCFFE7E7E
            4779F0FBE17F817E1669B73A4780B408B49B3BB9FED33451BBB0693685DDF313
            D940FC2B6A74A3495A28F371B9857CC24A75E5768EAAB43882800A002800A002
            800A002800A002800A002800A002800A002800A002800A002800A002800A0028
            00A002800A002800A002800A002800A002800A002800A002800A002800A00280
            0A002800A002800A002800A002800A002800A002800A002800A002800A002800
            A002800A002800A002800A002800A002800A002800A002800A002800A002800A
            002800A002800A002800A002800A00C7F14F83FC2DE37D33FB17C5FE1FB1D62C
            37897ECF790ACB1EF19C36D6E32327F3A9942335692B9B50C4D5C34B9E8C9C5F
            7447E13F03783BC0965269DE0DF0CE9DA2DB4AFE6491595BAC4ACDEA428E4D28
            538D3D22AC5E23175F14EF5A6E5EA6E559CC1400500140050014005001400500
            1400500140050014005001400500140050014005001400500140050014005001
            4005001400500140050014005001400500140050014005001400500140050014
            0050014005001400500140050014005001400500140050014005001400500140
            0500140050014005001400500140050014005001400500140050014005001400
            5001400500140050014005001400500140050014005001400500140050014005
            0014005001400500140050014005001400500140050014005001400500140050
            0140050014005001400500140050014005001400500140050014005001400500
            1400500140050014005001400500140050014005001400500140050014005001
            4005001400500140050014005001400500140050014005001400500140050014
            0050014005001400500140050014005001400500140050014005001400500140
            0500140050014005001400500140050014005001400500140050014005001400
            5001400500140050014005001400500140050014005001400500140050014005
            0014005001400500140050014005001400500140050014005001400500140050
            0140050014005001400500140050014005001400500140050014005001400500
            1400500140050014005001400500140050014005001400500140050014005001
            4005001400500140050014005001400500140050014005001400500140050014
            0050014005001400500140050014005001400500140050014005001400500140
            0500140050014005001400500140050014005001400500140050014005001400
            5001400500140050014005001400500140050014005001400500140050014005
            0014005001400500140050014005001400500140050014005001400500140050
            0140050014005001400500140050014005001400500140050014005001400500
            1400500140050014005001400500140050014005001400500140050014005001
            4005001400500140050014005001400500140050014005001400500140050014
            0050014005001400500140050014005001400500140050014005001400500140
            0500140050014005001400500140050014005001400500140050014005001400
            5001400500140050014005001400500140050014005001400500140050014005
            0014005001400500140050014005001400500140050014005001400500140050
            0140050014005001400500140050014005001400500140050014005001400500
            1400500140050014005001400500140050014005001400500140050014005001
            4005001400500140050014005001400500140050014005001400500140050014
            0050014005001400500140050014005001400500140050014005001400500140
            0500140050014005001400500140050014005001400500140050014005001400
            5001400500140050014005001400500140050014005001400500140050014005
            0014005001400500140050014005001400500140050014005001400500140050
            0140050014005001400500140050014005001400500140050014005001400500
            1400500140050014005001400500140050014005001400500140050014005001
            4005001400500140050014005001400500140050014005001400500140050014
            0050014005001400500140050014005001400500140050014005001400500140
            0500140050014005001400500140050014005001400500140050014005001400
            5001400500140050014005001400500140050014005001400500140050014005
            0014005001400500140050014005001400500140050014005001400500140050
            0140050014005001400500140050014005001400500140050014005001400500
            1400500140050014005001400500140050014005001400500140050014005001
            4005001400500140050014005001400500140050014005001400500140050014
            0050014005001400500140050014005001400500140050014005001400500140
            0500140050014005001400500140050014005001400500140050014005001400
            5001400500140050014005001400500140050014005001400500140050014005
            0014005001400500140050014005001400500140050014005001400500140050
            0140050014005001400500140050014005001400500140050014005001400500
            1400500140050014005001400500140050014005001400500140050014005001
            4005001400500140050014005001400500140050014005001400500140050014
            0050014005001400500140050014005001400500140050014005001400500140
            0500140050014005001400500140050014005001400500140050014005001400
            5001400500140050014005001400500140050014005001400500140050014005
            0014005001400500140050014005001400500140050014005001400500140050
            0140050014005001400500140050014005001400500140050014005001400500
            14005001400500140050014005007FFFD9}
          HightQuality = False
          Transparent = False
          TransparentColor = clWhite
        end
        object Memo1: TfrxMemoView
          Left = 277.905715630000000000
          Top = 2.850340000000000000
          Width = 204.094568740000000000
          Height = 26.456700240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'PEDIDO DE VENDA')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Top = 126.149969050000000000
          Width = 98.267728740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'FANTASIA .....:')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 97.857142860000000000
          Top = 126.149969050000000000
          Width = 395.328025410000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_FANTASIA"]')
          ParentFont = False
        end
      end
      object Itens: TfrxMasterData
        FillType = ftBrush
        Height = 22.677170240000000000
        Top = 309.921460000000000000
        Width = 755.906000000000000000
        DataSet = frxdbdtstPedidoItens
        DataSetName = 'frxDBDatasetPedidoItens'
        Filter = 
          '<frxDBDatasetPedidoItens."PI_FILTRO"> = <frxDBDatasetPedidoCapa.' +
          '"PC_FILTRO">'
        PrintIfDetailEmpty = True
        RowCount = 0
        object Memo48: TfrxMemoView
          Top = 3.000000000000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoItens."PI_PRODUTO"]')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          Left = 82.047619050000000000
          Top = 3.000000000000000000
          Width = 252.568646190000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoItens."PI_DESCRICAO"]')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          Left = 463.370078740000000000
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
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPedidoItens."PI_UNIDADE"]')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          Left = 489.448818900000000000
          Top = 3.000000000000000000
          Width = 86.929190000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstPedidoItens
          DataSetName = 'frxDBDatasetPedidoItens'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetPedidoItens."PI_QTDE"]')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          Left = 578.761904760000000000
          Top = 3.000000000000000000
          Width = 86.929190000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstPedidoItens
          DataSetName = 'frxDBDatasetPedidoItens'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[<frxDBDatasetPedidoItens."PI_SUB_TOTAL">/<frxDBDatasetPedidoIte' +
              'ns."PI_QTDE">]')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          Left = 668.976810000000000000
          Top = 3.000000000000000000
          Width = 85.039370080000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstPedidoItens
          DataSetName = 'frxDBDatasetPedidoItens'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetPedidoItens."PI_SUB_TOTAL"]')
          ParentFont = False
        end
        object Memo90: TfrxMemoView
          Left = 378.000000000000000000
          Top = 3.000000000000000000
          Width = 83.149660000000000000
          Height = 15.118110240000000000
          DataField = 'PI_MARCA'
          DataSet = frxdbdtstPedidoItens
          DataSetName = 'frxDBDatasetPedidoItens'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoItens."PI_MARCA"]')
          ParentFont = False
        end
      end
      object Totais: TfrxFooter
        FillType = ftBrush
        Height = 32.665728810000000000
        Top = 355.275820000000000000
        Width = 755.906000000000000000
        object Memo67: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 32.665728810000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          HAlign = haRight
          ParentFont = False
        end
        object Memo78: TfrxMemoView
          Top = 12.452380479999990000
          Width = 73.322817560000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'T. BRUTO:')
          ParentFont = False
        end
        object Memo79: TfrxMemoView
          Left = 78.809523810000000000
          Top = 12.452380479999990000
          Width = 86.929190000000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_VLR_TOTAL"]')
          ParentFont = False
        end
        object Memo80: TfrxMemoView
          Left = 198.142857140000000000
          Top = 12.547618570000000000
          Width = 95.999997560000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'ACRESCIMO:')
          ParentFont = False
        end
        object Memo81: TfrxMemoView
          Left = 298.952380950000000000
          Top = 12.547618570000000000
          Width = 86.929190000000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '0,00')
          ParentFont = False
        end
        object Memo82: TfrxMemoView
          Left = 397.285714290000000000
          Top = 12.547618570000000000
          Width = 92.220467560000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'DESCONTO:')
          ParentFont = False
        end
        object Memo83: TfrxMemoView
          Left = 497.095238100000000000
          Top = 12.547618570000000000
          Width = 86.929190000000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '0,00')
          ParentFont = False
        end
        object Memo84: TfrxMemoView
          Left = 612.181487080000000000
          Top = 12.547618570000000000
          Width = 58.204697560000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'TOTAL:')
          ParentFont = False
        end
        object Memo85: TfrxMemoView
          Left = 668.220904490000000000
          Top = 12.547618570000000000
          Width = 85.795275590000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_VLR_TOTAL"]')
          ParentFont = False
        end
      end
      object ColumnFooter: TfrxColumnFooter
        FillType = ftBrush
        Height = 83.869511430000000000
        Top = 449.764070000000000000
        Width = 755.906000000000000000
        object Memo61: TfrxMemoView
          Align = baClient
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
        object Memo8: TfrxMemoView
          Top = 0.779530000000000000
          Width = 744.567410000000000000
          Height = 79.370120240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapa."PC_OBSERVACAO"]')
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          Left = 639.283860000000000000
          Top = 65.826840000000000000
          Width = 105.826840000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'ASS. COMPRADOR')
          ParentFont = False
        end
        object Memo54: TfrxMemoView
          Left = 638.268090000000000000
          Top = 54.708720000000000000
          Width = 112.425788100000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '__________________________________')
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
    Left = 1192
    Top = 296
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
    object fdqryPedidoItensPI_MARCA: TStringField
      FieldName = 'PI_MARCA'
      Size = 30
    end
    object fdqryPedidoItensPI_GRUPO: TStringField
      FieldName = 'PI_GRUPO'
      Size = 30
    end
  end
  object fdqryImprime_Pedido_Mestre: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_pedido_venda.pev_empresa,'
      '    tb_pedido_venda.pev_id,'
      '    tb_pedido_venda.pev_dt_emissao,'
      '    tb_pedido_venda.pev_carga,'
      '    tb_pedido_venda.pev_tipo_frete,'
      '    tb_pedido_venda.pev_dt_faturamento,'
      '    tb_pedido_venda.pev_ajuste,'
      '    tb_pedido_venda.pev_peso_bruto,'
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
      '    tb_pedido_venda.pev_sub_total,'
      '    tb_pedido_venda.pev_dt_lancamento,'
      '    tb_pedido_venda.pev_observacao,'
      '    tb_pedido_venda.pev_vendedor,'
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
      '    tb_cliente.cli_complemento,'
      '    tb_cliente.cli_numero,'
      '    tb_cliente.cli_bairro,'
      '    tb_cidade.cid_nome,'
      '    tb_estado.est_sigla,'
      '    tb_cliente.cli_telefone,'
      '    tb_cliente.cli_celular,'
      '    tb_cliente.cli_cep,'
      
        '    (select coalesce(valor_disponivel, 0) from sp_limite_disponi' +
        'vel(tb_cliente.cli_empresa, tb_cliente.cli_id, current_date))as ' +
        'pev_limite_disponivel,'
      
        '    (coalesce(tb_cliente.cli_limite_credito, 0)) - (select coale' +
        'sce(valor_disponivel, 0) from sp_limite_disponivel(tb_cliente.cl' +
        'i_empresa, tb_cliente.cli_id, current_date))as pev_limite_utiliz' +
        'ado,'
      '    tb_usuario.usu_nome,'
      '    (select'
      
        '       sum ((select coalesce(valor_aberto, 0) from sp_recebiment' +
        'o_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, curr' +
        'ent_date))) as VALOR_ABERTO'
      '     from tb_recebimento'
      '     where'
      '        ('
      '           (tb_recebimento.rec_empresa = :pev_empresa)'
      '        and'
      
        '           (tb_recebimento.rec_cliente = tb_pedido_venda.pev_cli' +
        'ente)'
      '        and'
      '           (tb_recebimento.rec_aberto = '#39'S'#39')'
      '        and'
      '           (tb_recebimento.rec_tipo <> '#39'CR'#39')'
      '        )'
      '    ) as pev_vlr_aberto'
      'from tb_pedido_venda'
      
        '   left outer join tb_recepcao_pedido on (tb_pedido_venda.pev_em' +
        'presa = tb_recepcao_pedido.recp_empresa) and (tb_pedido_venda.pe' +
        'v_pedido_tablet = tb_recepcao_pedido.recp_id and (tb_pedido_vend' +
        'a.pev_vendedor = tb_recepcao_pedido.recp_vendedor))'
      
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
      
        '   left outer join tb_transportador on (tb_pedido_venda.pev_empr' +
        'esa = tb_transportador.transp_empresa) and (tb_pedido_venda.pev_' +
        'transportador = tb_transportador.transp_id)'
      
        '   left outer join tb_forma_pagto on (tb_pedido_venda.pev_empres' +
        'a = tb_forma_pagto.fpg_empresa) and (tb_pedido_venda.pev_forma_p' +
        'agamento = tb_forma_pagto.fpg_id)'
      
        '   left outer join tb_usuario on (tb_pedido_venda.pev_usuario = ' +
        'tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '   and'
      
        '      (tb_pedido_venda.pev_id between :pev_inicial and :pev_fina' +
        'l)'
      '   )'
      'order by tb_pedido_venda.pev_id')
    Left = 1188
    Top = 88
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
    object fdqryImprime_Pedido_MestrePEV_EMPRESA: TIntegerField
      FieldName = 'PEV_EMPRESA'
      Origin = 'PEV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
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
    object fdqryImprime_Pedido_MestrePEV_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'PEV_DT_LANCAMENTO'
      Origin = 'PEV_DT_LANCAMENTO'
    end
    object fdqryImprime_Pedido_MestrePEV_OBSERVACAO: TStringField
      FieldName = 'PEV_OBSERVACAO'
      Origin = 'PEV_OBSERVACAO'
      Size = 2000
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
    object fdqryImprime_Pedido_MestreCLI_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_FANTASIA_APELIDO'
      Origin = 'CLI_FANTASIA_APELIDO'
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
    object fdqryImprime_Pedido_MestreCLI_COMPLEMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_COMPLEMENTO'
      Origin = 'CLI_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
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
    object fdqryImprime_Pedido_MestreCLI_CELULAR: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CELULAR'
      Origin = 'CLI_CELULAR'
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
    object fdqryImprime_Pedido_MestrePEV_LIMITE_DISPONIVEL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_LIMITE_DISPONIVEL'
      Origin = 'PEV_LIMITE_DISPONIVEL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_LIMITE_UTILIZADO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_LIMITE_UTILIZADO'
      Origin = 'PEV_LIMITE_UTILIZADO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestreUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryImprime_Pedido_MestrePEV_VLR_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_VLR_ABERTO'
      Origin = 'PEV_VLR_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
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
    Left = 1192
    Top = 195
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
      '    tb_produto.prd_descricao,'
      '    tb_prod_marca.pmar_descricao,'
      '    tb_prod_grupo.pgru_descricao,'
      '    tb_unidade_medida.un_descricao,'
      '    tb_pedido_venda_item.pevi_descricao'
      'from tb_pedido_venda_item'
      
        '   left outer join tb_produto on (tb_pedido_venda_item.pevi_empr' +
        'esa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_pro' +
        'duto = tb_produto.prd_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_marca = tb_p' +
        'rod_marca.pmar_id) and (tb_produto.prd_empresa = tb_prod_marca.p' +
        'mar_empresa)'
      
        '   left outer join tb_prod_grupo on (tb_produto.prd_grupo = tb_p' +
        'rod_grupo.pgru_id) and (tb_produto.prd_empresa = tb_prod_grupo.p' +
        'gru_empresa)'
      
        '   left outer join tb_unidade_medida on (tb_pedido_venda_item.pe' +
        'vi_un_venda = tb_unidade_medida.un_sigla)'
      'where '
      '   ('
      '      (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)'
      '   and '
      '      (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido)'
      '   )')
    Left = 1188
    Top = 144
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
      DisplayWidth = 4
      FieldName = 'PEVI_UN_VENDA'
      Origin = 'PEVI_UN_VENDA'
      Size = 4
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
    object fdqryImprime_Pedido_DetalhePEVI_DESCRICAO: TStringField
      FieldName = 'PEVI_DESCRICAO'
      Origin = 'PEVI_DESCRICAO'
      Size = 100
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
        'ovimento_conta.mov_empresa = tb_plano_conta_debito.plc_empresa) ' +
        'and (tb_movimento_conta.mov_conta_debito = tb_plano_conta_debito' +
        '.plc_id)'
      
        '   left outer join tb_plano_conta tb_plano_conta_credito on (tb_' +
        'movimento_conta.mov_empresa = tb_plano_conta_credito.plc_empresa' +
        ') and (tb_movimento_conta.mov_conta_credito = tb_plano_conta_cre' +
        'dito.plc_id)'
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
    Top = 457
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
    Top = 505
  end
  object frxrptFRAGIL: TfrxReport
    Version = '5.3.16'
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
    Left = 608
    Top = 360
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
      object Memo2: TfrxMemoView
        Left = 78.590600000000000000
        Top = 8.000000000000000000
        Width = 294.803340000000000000
        Height = 128.504020000000000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -77
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = clBtnHighlight
        HAlign = haRight
        Memo.UTF8W = (
          'FR'#193'GIL')
        ParentFont = False
        VAlign = vaCenter
      end
      object Picture1: TfrxPictureView
        Left = 3.000000000000000000
        Top = 34.456710000000000000
        Width = 68.031540000000000000
        Height = 113.385900000000000000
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
    Version = '5.3.16'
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
    Left = 608
    Top = 311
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
      object Picture1: TfrxPictureView
        Left = 2.000000000000000000
        Top = 16.000000000000000000
        Width = 374.173470000000000000
        Height = 120.944960000000000000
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
    Left = 275
    Top = 457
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
    Left = 275
    Top = 404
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
  object ACBrPrinter: TACBrPosPrinter
    Modelo = ppEscPosEpson
    ConfigBarras.MostrarCodigo = False
    ConfigBarras.LarguraLinha = 0
    ConfigBarras.Altura = 0
    ConfigBarras.Margem = 0
    ConfigQRCode.Tipo = 2
    ConfigQRCode.LarguraModulo = 4
    ConfigQRCode.ErrorLevel = 0
    LinhasEntreCupons = 0
    CortaPapel = False
    Left = 275
    Top = 505
  end
  object fdqryLISTA_PEDIDO_CONFIG: TFDQuery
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
      '    tb_pedido_venda_config.pvc_gerar_op,'
      '    tb_pedido_venda_config.pvc_entregar_parcial,'
      '    tb_pedido_venda_config.pvc_bloquear_financeiro,'
      '    tb_pedido_venda_config.pvc_bloquear_estoque,'
      '    tb_pedido_venda_config.pvc_modelo_etiqueta,'
      '    tb_pedido_venda_config.pvc_tipo_impressao,'
      '    tb_pedido_venda_config.pvc_arquivo_impressao,'
      '    tb_pedido_venda_config.pvc_recalcular_forma_pagto,'
      '    tb_pedido_venda_config.pvc_ordem_itens_imp,'
      '    tb_pedido_venda_config.pvc_ocultar_empresa,'
      '    tb_pedido_venda_config.pvc_numeracao,'
      '    tb_pedido_venda_config.pvc_marca,'
      '    tb_pedido_venda_config.pvc_especie,'
      '    tb_pedido_venda_config.pvc_status,'
      '    tb_pedido_venda_config.pvc_serie_nfce,'
      '    tb_pedido_venda_config.pvc_consumidor_final'
      'from tb_pedido_venda_config'
      'where '
      '   ('
      '      (tb_pedido_venda_config.pvc_empresa = :pvc_empresa)'
      '   )')
    Left = 451
    Top = 457
    ParamData = <
      item
        Name = 'PVC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object IntegerField5: TIntegerField
      FieldName = 'PVC_EMPRESA'
      Origin = 'PVC_EMPRESA'
    end
    object IntegerField6: TIntegerField
      FieldName = 'PVC_ID'
      Origin = 'PVC_ID'
    end
    object BCDField3: TBCDField
      FieldName = 'PVC_PERCENTUAL_AJUSTE'
      Origin = 'PVC_PERCENTUAL_AJUSTE'
      Precision = 18
      Size = 2
    end
    object StringField3: TStringField
      FieldName = 'PVC_TIPO_FRETE'
      Origin = 'PVC_TIPO_FRETE'
      Size = 1
    end
    object StringField4: TStringField
      FieldName = 'PVC_ENVIA_DESCONTO_NOTA'
      Origin = 'PVC_ENVIA_DESCONTO_NOTA'
      Size = 1
    end
    object StringField5: TStringField
      FieldName = 'PVC_DESTACA_TRANSPORTADOR_NF'
      Origin = 'PVC_DESTACA_TRANSPORTADOR_NF'
      Size = 1
    end
    object StringField6: TStringField
      FieldName = 'PVC_ALTERA_VALOR_ITEM'
      Origin = 'PVC_ALTERA_VALOR_ITEM'
      Size = 1
    end
    object StringField7: TStringField
      FieldName = 'PVC_ALTERA_DESCRICAO_ITEM'
      Origin = 'PVC_ALTERA_DESCRICAO_ITEM'
      Size = 1
    end
    object StringField8: TStringField
      FieldName = 'PVC_TIPO_DESCONTO_ITEM'
      Origin = 'PVC_TIPO_DESCONTO_ITEM'
      Size = 1
    end
    object StringField9: TStringField
      FieldName = 'PVC_TIPO_ACRESCIMO_ITEM'
      Origin = 'PVC_TIPO_ACRESCIMO_ITEM'
      Size = 1
    end
    object StringField10: TStringField
      DisplayLabel = 'Importar Itens'
      FieldName = 'PVC_IMPORTAR_ITENS'
      Origin = 'PVC_IMPORTAR_ITENS'
      Size = 1
    end
    object StringField11: TStringField
      DisplayLabel = 'Entregar Parcial'
      FieldName = 'PVC_ENTREGAR_PARCIAL'
      Origin = 'PVC_ENTREGAR_PARCIAL'
      Size = 1
    end
    object StringField12: TStringField
      DisplayLabel = 'Gerar Ordem Produ'#231#227'o'
      FieldName = 'PVC_GERAR_OP'
      Origin = 'PVC_GERAR_OP'
      Size = 1
    end
    object StringField13: TStringField
      DisplayLabel = 'Bloquear Financeiro'
      FieldName = 'PVC_BLOQUEAR_FINANCEIRO'
      Origin = 'PVC_BLOQUEAR_FINANCEIRO'
      Size = 1
    end
    object StringField14: TStringField
      DisplayLabel = 'Bloquear Estoque'
      FieldName = 'PVC_BLOQUEAR_ESTOQUE'
      Origin = 'PVC_BLOQUEAR_ESTOQUE'
      Size = 1
    end
    object StringField15: TStringField
      FieldName = 'PVC_MODELO_ETIQUETA'
      Origin = 'PVC_MODELO_ETIQUETA'
      Size = 1
    end
    object StringField16: TStringField
      FieldName = 'PVC_TIPO_IMPRESSAO'
      Origin = 'PVC_TIPO_IMPRESSAO'
      Size = 1
    end
    object StringField17: TStringField
      FieldName = 'PVC_ARQUIVO_IMPRESSAO'
      Origin = 'PVC_ARQUIVO_IMPRESSAO'
      Size = 255
    end
    object StringField18: TStringField
      DisplayLabel = 'Recalcular Forma Pagto'
      FieldName = 'PVC_RECALCULAR_FORMA_PAGTO'
      Origin = 'PVC_RECALCULAR_FORMA_PAGTO'
      Size = 1
    end
  end
  object dsLISTA_PEDIDO_CONFIG: TDataSource
    DataSet = fdqryLISTA_PEDIDO_CONFIG
    Left = 451
    Top = 505
  end
end
