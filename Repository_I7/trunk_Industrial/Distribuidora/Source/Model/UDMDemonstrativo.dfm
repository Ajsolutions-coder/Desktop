object DMDemonstrativo: TDMDemonstrativo
  OldCreateOrder = False
  Height = 472
  Width = 810
  object fdtrnsDemonstrativo: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 88
    Top = 56
  end
  object fdqryLISTA_DEMONSTRATIVO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDemonstrativo
    SQL.Strings = (
      'select '
      '    tb_demonstrativo.dem_empresa,'
      '    tb_demonstrativo.dem_id,'
      '    tb_demonstrativo.dem_cliente,'
      '    tb_demonstrativo.dem_dt_lancamento,'
      '    tb_demonstrativo.dem_dt_emissao,'
      '    tb_demonstrativo.dem_status,'
      '    tb_demonstrativo.dem_total_venda,'
      '    tb_demonstrativo.dem_sub_total,'
      '    tb_demonstrativo.dem_volume,'
      '    tb_demonstrativo.dem_total_nota,'
      '    tb_demonstrativo.dem_forma_pagamento,'
      '    tb_demonstrativo.dem_vendedor,'
      '    tb_demonstrativo.dem_usuario,'
      '    tb_demonstrativo.dem_pedido_venda,'
      '    tb_demonstrativo.dem_nota_fiscal,'
      '    tb_demonstrativo.dem_ajuste,'
      '    tb_demonstrativo.dem_valor_desconto,'
      '    tb_demonstrativo.dem_valor_acrescimo,'
      '    tb_demonstrativo.dem_valor_receber_avista,'
      '    tb_demonstrativo.dem_valor_receber_aprazo,'
      '    tb_demonstrativo.dem_valor_recebido_dinheiro,'
      '    tb_demonstrativo.dem_valor_recebido_cartao,'
      '    tb_demonstrativo.dem_valor_recebido_cheque,'
      '    tb_demonstrativo.dem_valor_total_recebido,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_vendedor.vdr_rsocial_nome,'
      '    tb_nota_fiscal.nf_numero'
      'from tb_demonstrativo'
      
        '   left outer join tb_cliente on (tb_demonstrativo.dem_empresa =' +
        ' tb_cliente.cli_empresa) and (tb_demonstrativo.dem_cliente = tb_' +
        'cliente.cli_id)'
      
        '   left outer join tb_vendedor on (tb_demonstrativo.dem_empresa ' +
        '= tb_vendedor.vdr_empresa) and (tb_demonstrativo.dem_vendedor = ' +
        'tb_vendedor.vdr_id)'
      
        '   left outer join tb_nota_fiscal on (tb_demonstrativo.dem_nota_' +
        'fiscal = tb_nota_fiscal.nf_id) and (tb_demonstrativo.dem_empresa' +
        ' = tb_nota_fiscal.nf_empresa)'
      'where '
      '   ('
      '      (tb_demonstrativo.dem_empresa = :dem_empresa)'
      '   and '
      '      (tb_demonstrativo.dem_dt_emissao = :dem_dt_emissao)'
      '   )'
      'order by tb_demonstrativo.dem_id desc')
    Left = 88
    Top = 257
    ParamData = <
      item
        Name = 'DEM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DEM_DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_DEMONSTRATIVODEM_EMPRESA: TIntegerField
      FieldName = 'DEM_EMPRESA'
      Origin = 'DEM_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_DEMONSTRATIVODEM_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'DEM_ID'
      Origin = 'DEM_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_DEMONSTRATIVODEM_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'DEM_CLIENTE'
      Origin = 'DEM_CLIENTE'
    end
    object fdqryLISTA_DEMONSTRATIVOCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_DEMONSTRATIVODEM_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data Hora lan'#231'amento'
      FieldName = 'DEM_DT_LANCAMENTO'
      Origin = 'DEM_DT_LANCAMENTO'
    end
    object fdqryLISTA_DEMONSTRATIVODEM_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'DEM_DT_EMISSAO'
      Origin = 'DEM_DT_EMISSAO'
    end
    object fdqryLISTA_DEMONSTRATIVODEM_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'DEM_STATUS'
      Origin = 'DEM_STATUS'
      Size = 1
    end
    object fdqryLISTA_DEMONSTRATIVODEM_TOTAL_VENDA: TBCDField
      DisplayLabel = 'Total Venda'
      FieldName = 'DEM_TOTAL_VENDA'
      Origin = 'DEM_TOTAL_VENDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_DEMONSTRATIVODEM_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'DEM_SUB_TOTAL'
      Origin = 'DEM_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_DEMONSTRATIVODEM_VOLUME: TBCDField
      DisplayLabel = 'Volume'
      FieldName = 'DEM_VOLUME'
      Origin = 'DEM_VOLUME'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_DEMONSTRATIVODEM_TOTAL_NOTA: TBCDField
      DisplayLabel = 'Total Nota'
      FieldName = 'DEM_TOTAL_NOTA'
      Origin = 'DEM_TOTAL_NOTA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_DEMONSTRATIVODEM_FORMA_PAGAMENTO: TIntegerField
      DisplayLabel = 'Forma Pagto'
      FieldName = 'DEM_FORMA_PAGAMENTO'
      Origin = 'DEM_FORMA_PAGAMENTO'
    end
    object fdqryLISTA_DEMONSTRATIVODEM_VENDEDOR: TIntegerField
      DisplayLabel = 'Vendedor'
      FieldName = 'DEM_VENDEDOR'
      Origin = 'DEM_VENDEDOR'
    end
    object fdqryLISTA_DEMONSTRATIVODEM_USUARIO: TIntegerField
      DisplayLabel = 'Usuario'
      FieldName = 'DEM_USUARIO'
      Origin = 'DEM_USUARIO'
    end
    object fdqryLISTA_DEMONSTRATIVODEM_PEDIDO_VENDA: TIntegerField
      DisplayLabel = 'Venda'
      FieldName = 'DEM_PEDIDO_VENDA'
      Origin = 'DEM_PEDIDO_VENDA'
    end
    object fdqryLISTA_DEMONSTRATIVODEM_NOTA_FISCAL: TIntegerField
      DisplayLabel = 'C'#243'digo NF'
      FieldName = 'DEM_NOTA_FISCAL'
      Origin = 'DEM_NOTA_FISCAL'
    end
    object fdqryLISTA_DEMONSTRATIVODEM_AJUSTE: TBCDField
      DisplayLabel = 'Ajuste'
      FieldName = 'DEM_AJUSTE'
      Origin = 'DEM_AJUSTE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_DEMONSTRATIVODEM_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'DEM_VALOR_DESCONTO'
      Origin = 'DEM_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_DEMONSTRATIVODEM_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Acr'#233'scimo'
      FieldName = 'DEM_VALOR_ACRESCIMO'
      Origin = 'DEM_VALOR_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_DEMONSTRATIVODEM_VALOR_RECEBER_AVISTA: TBCDField
      DisplayLabel = 'Receber '#224' Vista'
      FieldName = 'DEM_VALOR_RECEBER_AVISTA'
      Origin = 'DEM_VALOR_RECEBER_AVISTA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_DEMONSTRATIVODEM_VALOR_RECEBER_APRAZO: TBCDField
      DisplayLabel = 'Receber '#224' Prazo'
      FieldName = 'DEM_VALOR_RECEBER_APRAZO'
      Origin = 'DEM_VALOR_RECEBER_APRAZO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_DEMONSTRATIVODEM_VALOR_RECEBIDO_DINHEIRO: TBCDField
      DisplayLabel = 'Recebido em Dinheiro'
      FieldName = 'DEM_VALOR_RECEBIDO_DINHEIRO'
      Origin = 'DEM_VALOR_RECEBIDO_DINHEIRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_DEMONSTRATIVODEM_VALOR_RECEBIDO_CARTAO: TBCDField
      DisplayLabel = 'Recebido no Cart'#227'o'
      FieldName = 'DEM_VALOR_RECEBIDO_CARTAO'
      Origin = 'DEM_VALOR_RECEBIDO_CARTAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_DEMONSTRATIVODEM_VALOR_RECEBIDO_CHEQUE: TBCDField
      DisplayLabel = 'Recebido em Cheque'
      FieldName = 'DEM_VALOR_RECEBIDO_CHEQUE'
      Origin = 'DEM_VALOR_RECEBIDO_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_DEMONSTRATIVODEM_VALOR_TOTAL_RECEBIDO: TBCDField
      DisplayLabel = 'Total Recebido'
      FieldName = 'DEM_VALOR_TOTAL_RECEBIDO'
      Origin = 'DEM_VALOR_TOTAL_RECEBIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_DEMONSTRATIVOVDR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_DEMONSTRATIVONF_NUMERO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nr. Nota Fiscal'
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object fdqryTB_DEMONSTRATIVO: TFDQuery
    OnCalcFields = fdqryTB_DEMONSTRATIVOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDemonstrativo
    SQL.Strings = (
      'select '
      '    tb_demonstrativo.dem_empresa,'
      '    tb_demonstrativo.dem_id,'
      '    tb_demonstrativo.dem_cliente,'
      '    tb_demonstrativo.dem_dt_lancamento,'
      '    tb_demonstrativo.dem_dt_emissao,'
      '    tb_demonstrativo.dem_status,'
      '    tb_demonstrativo.dem_total_venda,'
      '    tb_demonstrativo.dem_sub_total,'
      '    tb_demonstrativo.dem_volume,'
      '    tb_demonstrativo.dem_total_nota,'
      '    tb_demonstrativo.dem_forma_pagamento,'
      '    tb_demonstrativo.dem_vendedor,'
      '    tb_demonstrativo.dem_usuario,'
      '    tb_demonstrativo.dem_pedido_venda,'
      '    tb_demonstrativo.dem_nota_fiscal,'
      '    tb_demonstrativo.dem_ajuste,'
      '    tb_demonstrativo.dem_valor_desconto,'
      '    tb_demonstrativo.dem_valor_acrescimo,'
      '    tb_demonstrativo.dem_valor_receber_avista,'
      '    tb_demonstrativo.dem_valor_receber_aprazo,'
      '    tb_demonstrativo.dem_valor_recebido_dinheiro,'
      '    tb_demonstrativo.dem_valor_recebido_cartao,'
      '    tb_demonstrativo.dem_valor_recebido_cheque,'
      '    tb_demonstrativo.dem_valor_total_recebido'
      'from tb_demonstrativo'
      'where '
      '   ('
      '      (tb_demonstrativo.dem_empresa = :dem_empresa)'
      '   and '
      '      (tb_demonstrativo.dem_id = :dem_id)'
      '   )')
    Left = 88
    Top = 128
    ParamData = <
      item
        Name = 'DEM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DEM_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_DEMONSTRATIVODEM_EMPRESA: TIntegerField
      FieldName = 'DEM_EMPRESA'
      Origin = 'DEM_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_DEMONSTRATIVODEM_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'DEM_ID'
      Origin = 'DEM_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_DEMONSTRATIVODEM_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'DEM_CLIENTE'
      Origin = 'DEM_CLIENTE'
    end
    object fdqryTB_DEMONSTRATIVODEM_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data Hora Lan'#231'amento'
      FieldName = 'DEM_DT_LANCAMENTO'
      Origin = 'DEM_DT_LANCAMENTO'
    end
    object fdqryTB_DEMONSTRATIVODEM_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'DEM_DT_EMISSAO'
      Origin = 'DEM_DT_EMISSAO'
    end
    object fdqryTB_DEMONSTRATIVODEM_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'DEM_STATUS'
      Origin = 'DEM_STATUS'
      Size = 1
    end
    object fdqryTB_DEMONSTRATIVODEM_TOTAL_VENDA: TBCDField
      DisplayLabel = 'Total Venda'
      FieldName = 'DEM_TOTAL_VENDA'
      Origin = 'DEM_TOTAL_VENDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_DEMONSTRATIVODEM_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'DEM_SUB_TOTAL'
      Origin = 'DEM_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_DEMONSTRATIVODEM_VOLUME: TBCDField
      DisplayLabel = 'Volume'
      FieldName = 'DEM_VOLUME'
      Origin = 'DEM_VOLUME'
      Precision = 18
      Size = 2
    end
    object fdqryTB_DEMONSTRATIVODEM_TOTAL_NOTA: TBCDField
      DisplayLabel = 'Total Nota'
      FieldName = 'DEM_TOTAL_NOTA'
      Origin = 'DEM_TOTAL_NOTA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_DEMONSTRATIVODEM_FORMA_PAGAMENTO: TIntegerField
      DisplayLabel = 'Forma Pagto'
      FieldName = 'DEM_FORMA_PAGAMENTO'
      Origin = 'DEM_FORMA_PAGAMENTO'
    end
    object fdqryTB_DEMONSTRATIVODEM_VENDEDOR: TIntegerField
      DisplayLabel = 'Vendedor'
      FieldName = 'DEM_VENDEDOR'
      Origin = 'DEM_VENDEDOR'
    end
    object fdqryTB_DEMONSTRATIVODEM_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'DEM_USUARIO'
      Origin = 'DEM_USUARIO'
    end
    object fdqryTB_DEMONSTRATIVODEM_PEDIDO_VENDA: TIntegerField
      DisplayLabel = 'Venda'
      FieldName = 'DEM_PEDIDO_VENDA'
      Origin = 'DEM_PEDIDO_VENDA'
    end
    object fdqryTB_DEMONSTRATIVODEM_NOTA_FISCAL: TIntegerField
      DisplayLabel = 'C'#243'digo Nota Fiscal'
      FieldName = 'DEM_NOTA_FISCAL'
      Origin = 'DEM_NOTA_FISCAL'
    end
    object fdqryTB_DEMONSTRATIVODEM_AJUSTE: TBCDField
      DisplayLabel = 'Ajuste'
      FieldName = 'DEM_AJUSTE'
      Origin = 'DEM_AJUSTE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_DEMONSTRATIVODEM_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'DEM_VALOR_DESCONTO'
      Origin = 'DEM_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_DEMONSTRATIVODEM_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Acr'#233'scimo'
      FieldName = 'DEM_VALOR_ACRESCIMO'
      Origin = 'DEM_VALOR_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_DEMONSTRATIVODEM_VALOR_RECEBER_AVISTA: TBCDField
      DisplayLabel = 'Receber '#224' Vista'
      FieldName = 'DEM_VALOR_RECEBER_AVISTA'
      Origin = 'DEM_VALOR_RECEBER_AVISTA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_DEMONSTRATIVODEM_VALOR_RECEBER_APRAZO: TBCDField
      DisplayLabel = 'Receber '#224' Prazo'
      FieldName = 'DEM_VALOR_RECEBER_APRAZO'
      Origin = 'DEM_VALOR_RECEBER_APRAZO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_DEMONSTRATIVODEM_VALOR_RECEBIDO_DINHEIRO: TBCDField
      DisplayLabel = 'Recebido em Dinheiro'
      FieldName = 'DEM_VALOR_RECEBIDO_DINHEIRO'
      Origin = 'DEM_VALOR_RECEBIDO_DINHEIRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_DEMONSTRATIVODEM_VALOR_RECEBIDO_CARTAO: TBCDField
      DisplayLabel = 'Recebido no Cart'#227'o'
      DisplayWidth = 19
      FieldName = 'DEM_VALOR_RECEBIDO_CARTAO'
      Origin = 'DEM_VALOR_RECEBIDO_CARTAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_DEMONSTRATIVODEM_VALOR_RECEBIDO_CHEQUE: TBCDField
      DisplayLabel = 'Recebido no cheque'
      FieldName = 'DEM_VALOR_RECEBIDO_CHEQUE'
      Origin = 'DEM_VALOR_RECEBIDO_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_DEMONSTRATIVODEM_VALOR_TOTAL_RECEBIDO: TBCDField
      DisplayLabel = 'Total Recebido'
      FieldName = 'DEM_VALOR_TOTAL_RECEBIDO'
      Origin = 'DEM_VALOR_TOTAL_RECEBIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_DEMONSTRATIVOFC_VALOR_RECEBIDO_CHEQUE: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_RECEBIDO_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Calculated = True
    end
    object fdqryTB_DEMONSTRATIVOFC_VALOR_TOTAL_RECEBIDO: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_TOTAL_RECEBIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Calculated = True
    end
  end
  object fdqryLISTA_DEMONSTRATIVO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDemonstrativo
    SQL.Strings = (
      'select '
      '    tb_demonstrativo_item.demi_empresa,'
      '    tb_demonstrativo_item.demi_demonstrativo,'
      '    tb_demonstrativo_item.demi_sequencia,'
      '    tb_demonstrativo_item.demi_produto,'
      '    tb_demonstrativo_item.demi_unidade,'
      '    tb_demonstrativo_item.demi_quantidade,'
      '    tb_demonstrativo_item.demi_valor_unitario,'
      '    tb_demonstrativo_item.demi_valor_desconto,'
      '    tb_demonstrativo_item.demi_valor_acrescimo,'
      '    tb_demonstrativo_item.demi_valor_total,'
      '    tb_demonstrativo_item.demi_sub_total,'
      '    tb_demonstrativo_item.demi_valor_unitario_nf,'
      '    tb_demonstrativo_item.demi_valor_total_nf,'
      '    tb_produto.prd_descricao'
      'from tb_demonstrativo_item'
      
        '   left outer join tb_produto on (tb_demonstrativo_item.demi_emp' +
        'resa = tb_produto.prd_empresa) and (tb_demonstrativo_item.demi_p' +
        'roduto = tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_demonstrativo_item.demi_empresa = :demi_empresa)'
      '   and '
      
        '      (tb_demonstrativo_item.demi_demonstrativo = :demi_demonstr' +
        'ativo)'
      '   )'
      'order by tb_demonstrativo_item.demi_sequencia')
    Left = 280
    Top = 257
    ParamData = <
      item
        Name = 'DEMI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DEMI_DEMONSTRATIVO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_DEMONSTRATIVO_ITEMDEMI_EMPRESA: TIntegerField
      FieldName = 'DEMI_EMPRESA'
      Origin = 'DEMI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_DEMONSTRATIVO_ITEMDEMI_DEMONSTRATIVO: TIntegerField
      FieldName = 'DEMI_DEMONSTRATIVO'
      Origin = 'DEMI_DEMONSTRATIVO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_DEMONSTRATIVO_ITEMDEMI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'DEMI_SEQUENCIA'
      Origin = 'DEMI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_DEMONSTRATIVO_ITEMDEMI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'DEMI_PRODUTO'
      Origin = 'DEMI_PRODUTO'
    end
    object fdqryLISTA_DEMONSTRATIVO_ITEMDEMI_UNIDADE: TStringField
      DisplayLabel = 'UN'
      FieldName = 'DEMI_UNIDADE'
      Origin = 'DEMI_UNIDADE'
      Size = 3
    end
    object fdqryLISTA_DEMONSTRATIVO_ITEMDEMI_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'DEMI_QUANTIDADE'
      Origin = 'DEMI_QUANTIDADE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_DEMONSTRATIVO_ITEMDEMI_VALOR_UNITARIO: TBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'DEMI_VALOR_UNITARIO'
      Origin = 'DEMI_VALOR_UNITARIO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_DEMONSTRATIVO_ITEMDEMI_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'DEMI_VALOR_DESCONTO'
      Origin = 'DEMI_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_DEMONSTRATIVO_ITEMDEMI_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Acr'#233'scimo'
      FieldName = 'DEMI_VALOR_ACRESCIMO'
      Origin = 'DEMI_VALOR_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_DEMONSTRATIVO_ITEMDEMI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'DEMI_VALOR_TOTAL'
      Origin = 'DEMI_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_DEMONSTRATIVO_ITEMDEMI_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'DEMI_SUB_TOTAL'
      Origin = 'DEMI_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_DEMONSTRATIVO_ITEMDEMI_VALOR_UNITARIO_NF: TBCDField
      DisplayLabel = 'Valor Unit'#225'rio NF'
      FieldName = 'DEMI_VALOR_UNITARIO_NF'
      Origin = 'DEMI_VALOR_UNITARIO_NF'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_DEMONSTRATIVO_ITEMDEMI_VALOR_TOTAL_NF: TBCDField
      DisplayLabel = 'Valor Total NF'
      FieldName = 'DEMI_VALOR_TOTAL_NF'
      Origin = 'DEMI_VALOR_TOTAL_NF'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_DEMONSTRATIVO_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object fdqryTB_DEMONSTRATIVO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDemonstrativo
    SQL.Strings = (
      'select '
      '    tb_demonstrativo_item.demi_empresa,'
      '    tb_demonstrativo_item.demi_demonstrativo,'
      '    tb_demonstrativo_item.demi_sequencia,'
      '    tb_demonstrativo_item.demi_produto,'
      '    tb_demonstrativo_item.demi_unidade,'
      '    tb_demonstrativo_item.demi_quantidade,'
      '    tb_demonstrativo_item.demi_valor_unitario,'
      '    tb_demonstrativo_item.demi_valor_desconto,'
      '    tb_demonstrativo_item.demi_valor_acrescimo,'
      '    tb_demonstrativo_item.demi_valor_total,'
      '    tb_demonstrativo_item.demi_sub_total,'
      '    tb_demonstrativo_item.demi_valor_unitario_nf,'
      '    tb_demonstrativo_item.demi_valor_total_nf'
      'from tb_demonstrativo_item'
      'where '
      '   ('
      '      (tb_demonstrativo_item.demi_empresa = :demi_empresa)'
      '   and '
      
        '      (tb_demonstrativo_item.demi_demonstrativo = :demi_demonstr' +
        'ativo)'
      '   and '
      '      (tb_demonstrativo_item.demi_sequencia = :demi_sequencia)'
      '   )')
    Left = 280
    Top = 136
    ParamData = <
      item
        Name = 'DEMI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DEMI_DEMONSTRATIVO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DEMI_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_DEMONSTRATIVO_ITEMDEMI_EMPRESA: TIntegerField
      FieldName = 'DEMI_EMPRESA'
      Origin = 'DEMI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_DEMONSTRATIVO_ITEMDEMI_DEMONSTRATIVO: TIntegerField
      DisplayLabel = 'Demonstrativo'
      FieldName = 'DEMI_DEMONSTRATIVO'
      Origin = 'DEMI_DEMONSTRATIVO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_DEMONSTRATIVO_ITEMDEMI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'DEMI_SEQUENCIA'
      Origin = 'DEMI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_DEMONSTRATIVO_ITEMDEMI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'DEMI_PRODUTO'
      Origin = 'DEMI_PRODUTO'
    end
    object fdqryTB_DEMONSTRATIVO_ITEMDEMI_UNIDADE: TStringField
      DisplayLabel = 'UN'
      FieldName = 'DEMI_UNIDADE'
      Origin = 'DEMI_UNIDADE'
      Size = 3
    end
    object fdqryTB_DEMONSTRATIVO_ITEMDEMI_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'DEMI_QUANTIDADE'
      Origin = 'DEMI_QUANTIDADE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryTB_DEMONSTRATIVO_ITEMDEMI_VALOR_UNITARIO: TBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'DEMI_VALOR_UNITARIO'
      Origin = 'DEMI_VALOR_UNITARIO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryTB_DEMONSTRATIVO_ITEMDEMI_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'DEMI_VALOR_DESCONTO'
      Origin = 'DEMI_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryTB_DEMONSTRATIVO_ITEMDEMI_VALOR_ACRESCIMO: TBCDField
      FieldName = 'DEMI_VALOR_ACRESCIMO'
      Origin = 'DEMI_VALOR_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_DEMONSTRATIVO_ITEMDEMI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'DEMI_VALOR_TOTAL'
      Origin = 'DEMI_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_DEMONSTRATIVO_ITEMDEMI_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'DEMI_SUB_TOTAL'
      Origin = 'DEMI_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_DEMONSTRATIVO_ITEMDEMI_VALOR_UNITARIO_NF: TBCDField
      DisplayLabel = 'Valor Unit'#225'rio NF'
      FieldName = 'DEMI_VALOR_UNITARIO_NF'
      Origin = 'DEMI_VALOR_UNITARIO_NF'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryTB_DEMONSTRATIVO_ITEMDEMI_VALOR_TOTAL_NF: TBCDField
      DisplayLabel = 'Valor Total NF'
      FieldName = 'DEMI_VALOR_TOTAL_NF'
      Origin = 'DEMI_VALOR_TOTAL_NF'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsTB_DEMONSTRATIVO: TDataSource
    DataSet = fdqryTB_DEMONSTRATIVO
    Left = 88
    Top = 184
  end
  object dsTB_DEMONSTRATIVO_ITEM: TDataSource
    DataSet = fdqryTB_DEMONSTRATIVO_ITEM
    Left = 280
    Top = 184
  end
  object dsLISTA_DEMONSTRATIVO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_DEMONSTRATIVO
    Left = 88
    Top = 310
  end
  object dsLISTA_DEMONSTRATIVO_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_DEMONSTRATIVO_ITEM
    Left = 280
    Top = 310
  end
  object fdqryLISTA_RECEBIMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDemonstrativo
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_empresa,'
      '    tb_recebimento.rec_status,'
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
      '    tb_recebimento.rec_id_origem'
      'from tb_recebimento'
      ' '
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_origem = '#39'NF.EMIT'#39')'
      '   and '
      '      (tb_recebimento.rec_id_origem = :nota_fiscal)'
      '   and '
      '      (tb_recebimento.rec_sistema = '#39'S'#39')'
      '   )'
      'order by tb_recebimento.rec_id')
    Left = 467
    Top = 256
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NOTA_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_RECEBIMENTOREC_ID: TIntegerField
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
  end
  object dsLISTA_RECEBIMENTO: TDataSource
    DataSet = fdqryLISTA_RECEBIMENTO
    Left = 467
    Top = 311
  end
  object fdqryLISTA_RECEBIMENTO_2: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDemonstrativo
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_empresa,'
      '    tb_recebimento.rec_status,'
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
      '    tb_recebimento.rec_id_origem'
      'from tb_recebimento'
      ' '
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      
        '      ((tb_recebimento.rec_origem = :origem) and (tb_recebimento' +
        '.rec_id_origem = :origem_id))'
      '   and '
      '      (tb_recebimento.rec_sistema = '#39'N'#39')'
      '   )'
      'order by tb_recebimento.rec_id')
    Left = 611
    Top = 255
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORIGEM'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'ORIGEM_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_RECEBIMENTO_2REC_ID: TIntegerField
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
  end
  object dsLISTA_RECEBIMENTO_2: TDataSource
    DataSet = fdqryLISTA_RECEBIMENTO_2
    Left = 613
    Top = 310
  end
  object fdqryLISTA_CHEQUE_RECEBIDO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDemonstrativo
    SQL.Strings = (
      'select '
      '    tb_cheque_recebido.chr_empresa,'
      '    tb_cheque_recebido.chr_id,'
      '    tb_cheque_recebido.chr_status,'
      '    tb_cheque_recebido.chr_situacao,'
      '    tb_cheque_recebido.chr_numero_cheque,'
      '    tb_cheque_recebido.chr_banco,'
      '    tb_cheque_recebido.chr_numero_agencia,'
      '    tb_cheque_recebido.chr_numero_conta,'
      '    tb_cheque_recebido.chr_valor_cheque,'
      '    tb_cheque_recebido.chr_dt_emissao,'
      '    tb_cheque_recebido.chr_dt_vencimento,'
      '    tb_cheque_recebido.chr_vencimento_original,'
      '    tb_cheque_recebido.chr_tipo_cheque,'
      '    tb_cheque_emitente.emt_rsocial_nome'
      'from tb_cheque_recebido'
      
        '   left outer join tb_cheque_emitente on (tb_cheque_recebido.chr' +
        '_banco = tb_cheque_emitente.emt_banco_codigo) and (tb_cheque_rec' +
        'ebido.chr_numero_agencia = tb_cheque_emitente.emt_agencia) and (' +
        'tb_cheque_recebido.chr_numero_conta = tb_cheque_emitente.emt_con' +
        'ta)'
      'where '
      '   ('
      '      (tb_cheque_recebido.chr_empresa = :chr_empresa)'
      '   and '
      '      (tb_cheque_recebido.chr_origem = :origem)'
      '   and '
      '      (tb_cheque_recebido.chr_id_origem = :origem_id)'
      '   )'
      'order by tb_cheque_recebido.chr_id')
    Left = 464
    Top = 128
    ParamData = <
      item
        Name = 'CHR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORIGEM'
        DataType = ftString
        ParamType = ptInput
        Size = 30
      end
      item
        Name = 'ORIGEM_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_EMPRESA: TIntegerField
      FieldName = 'CHR_EMPRESA'
      Origin = 'CHR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_ID: TIntegerField
      FieldName = 'CHR_ID'
      Origin = 'CHR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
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
      DisplayLabel = 'N'#250'mero'
      FieldName = 'CHR_NUMERO_CHEQUE'
      Origin = 'CHR_NUMERO_CHEQUE'
      Size = 15
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_BANCO: TStringField
      DisplayLabel = 'Banco'
      FieldName = 'CHR_BANCO'
      Origin = 'CHR_BANCO'
      Size = 10
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_AGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'CHR_NUMERO_AGENCIA'
      Origin = 'CHR_NUMERO_AGENCIA'
      Size = 10
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_CONTA: TStringField
      DisplayLabel = 'Conta'
      FieldName = 'CHR_NUMERO_CONTA'
      Origin = 'CHR_NUMERO_CONTA'
      Size = 14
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
      FieldName = 'CHR_VENCIMENTO_ORIGINAL'
      Origin = 'CHR_VENCIMENTO_ORIGINAL'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_TIPO_CHEQUE: TStringField
      FieldName = 'CHR_TIPO_CHEQUE'
      Origin = 'CHR_TIPO_CHEQUE'
      Size = 1
    end
    object fdqryLISTA_CHEQUE_RECEBIDOEMT_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMT_RSOCIAL_NOME'
      Origin = 'EMT_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsLISTA_CHEQUE_RECEBIDO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CHEQUE_RECEBIDO
    Left = 464
    Top = 184
  end
end
