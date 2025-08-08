object DMBorderoComissao: TDMBorderoComissao
  OldCreateOrder = False
  Height = 479
  Width = 922
  object fdtrnsBorderoComissao: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 96
    Top = 24
  end
  object fdqryTB_BORDERO_COMISSAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoComissao
    SQL.Strings = (
      'select '
      '    tb_bordero_comissao.bdc_empresa,'
      '    tb_bordero_comissao.bdc_id,'
      '    tb_bordero_comissao.bdc_vendedor,'
      '    tb_bordero_comissao.bdc_status,'
      '    tb_bordero_comissao.bdc_descricao,'
      '    tb_bordero_comissao.bdc_dt_inicial,'
      '    tb_bordero_comissao.bdc_dt_final,'
      '    tb_bordero_comissao.bdc_dt_lancamento,'
      '    tb_bordero_comissao.bdc_dt_emissao,'
      '    tb_bordero_comissao.bdc_total_vendas,'
      '    tb_bordero_comissao.bdc_total_devolucao,'
      '    tb_bordero_comissao.bdc_bc_comissao,'
      '    tb_bordero_comissao.bdc_total_comissao,'
      '    tb_bordero_comissao.bdc_valor_comissao,'
      '    tb_bordero_comissao.bdc_comissao,'
      '    tb_bordero_comissao.bdc_perc_saldo_flex,'
      '    tb_bordero_comissao.bdc_saldo_flex,'
      '    tb_bordero_comissao.bdc_saldo_flex_comissao,'
      '    tb_bordero_comissao.bdc_desconto,'
      '    tb_bordero_comissao.bdc_valor_desconto,'
      '    tb_bordero_comissao.bdc_acrescimo,'
      '    tb_bordero_comissao.bdc_valor_acrescimo,'
      '    tb_bordero_comissao.bdc_valor_meta,'
      '    tb_bordero_comissao.bdc_comissao_vendas,'
      '    tb_bordero_comissao.bdc_comissao_dev,'
      '    tb_bordero_comissao.bdc_saldo_flex_dev,'
      '    tb_bordero_comissao.bdc_saldo_flex_vendas,'
      '    tb_bordero_comissao.bdc_desp_frete,'
      '    tb_bordero_comissao.bdc_pagamento,'
      '    tb_bordero_comissao.bdc_tipo'
      'from tb_bordero_comissao'
      'where '
      '   ('
      '      (tb_bordero_comissao.bdc_empresa = :bdc_empresa)'
      '   and '
      '      (tb_bordero_comissao.bdc_id = :bdc_id)'
      '   )')
    Left = 96
    Top = 88
    ParamData = <
      item
        Name = 'BDC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BDC_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_BORDERO_COMISSAOBDC_EMPRESA: TIntegerField
      FieldName = 'BDC_EMPRESA'
      Origin = 'BDC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BORDERO_COMISSAOBDC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'BDC_ID'
      Origin = 'BDC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BORDERO_COMISSAOBDC_VENDEDOR: TIntegerField
      DisplayLabel = 'Vendedor'
      FieldName = 'BDC_VENDEDOR'
      Origin = 'BDC_VENDEDOR'
    end
    object fdqryTB_BORDERO_COMISSAOBDC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'BDC_STATUS'
      Origin = 'BDC_STATUS'
      Size = 1
    end
    object fdqryTB_BORDERO_COMISSAOBDC_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'BDC_DESCRICAO'
      Origin = 'BDC_DESCRICAO'
      Size = 100
    end
    object fdqryTB_BORDERO_COMISSAOBDC_DT_INICIAL: TDateField
      DisplayLabel = 'Dt. Inicial'
      FieldName = 'BDC_DT_INICIAL'
      Origin = 'BDC_DT_INICIAL'
    end
    object fdqryTB_BORDERO_COMISSAOBDC_DT_FINAL: TDateField
      DisplayLabel = 'Dt. Final'
      FieldName = 'BDC_DT_FINAL'
      Origin = 'BDC_DT_FINAL'
    end
    object fdqryTB_BORDERO_COMISSAOBDC_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'BDC_DT_LANCAMENTO'
      Origin = 'BDC_DT_LANCAMENTO'
    end
    object fdqryTB_BORDERO_COMISSAOBDC_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'BDC_DT_EMISSAO'
      Origin = 'BDC_DT_EMISSAO'
    end
    object fdqryTB_BORDERO_COMISSAOBDC_TOTAL_VENDAS: TBCDField
      DisplayLabel = 'Valor Vendas'
      FieldName = 'BDC_TOTAL_VENDAS'
      Origin = 'BDC_TOTAL_VENDAS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_COMISSAOBDC_TOTAL_DEVOLUCAO: TBCDField
      DisplayLabel = 'Valor Devolu'#231#245'es'
      FieldName = 'BDC_TOTAL_DEVOLUCAO'
      Origin = 'BDC_TOTAL_DEVOLUCAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_COMISSAOBDC_BC_COMISSAO: TBCDField
      DisplayLabel = 'Base C'#225'lculo Comiss'#227'o'
      FieldName = 'BDC_BC_COMISSAO'
      Origin = 'BDC_BC_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_COMISSAOBDC_TOTAL_COMISSAO: TBCDField
      DisplayLabel = 'Valor Comiss'#227'o'
      FieldName = 'BDC_TOTAL_COMISSAO'
      Origin = 'BDC_TOTAL_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_COMISSAOBDC_COMISSAO: TBCDField
      DisplayLabel = 'Comiss'#227'o (%)'
      FieldName = 'BDC_COMISSAO'
      Origin = 'BDC_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_COMISSAOBDC_SALDO_FLEX: TBCDField
      DisplayLabel = 'Valor Saldo Flex'
      FieldName = 'BDC_SALDO_FLEX'
      Origin = 'BDC_SALDO_FLEX'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_COMISSAOBDC_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'BDC_VALOR_DESCONTO'
      Origin = 'BDC_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_COMISSAOBDC_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Valor Acr'#233'scimo'
      FieldName = 'BDC_VALOR_ACRESCIMO'
      Origin = 'BDC_VALOR_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_COMISSAOBDC_VALOR_META: TBCDField
      DisplayLabel = 'Valor Meta'
      FieldName = 'BDC_VALOR_META'
      Origin = 'BDC_VALOR_META'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_COMISSAOBDC_COMISSAO_VENDAS: TBCDField
      DisplayLabel = 'Comiss'#227'o Vendas'
      FieldName = 'BDC_COMISSAO_VENDAS'
      Origin = 'BDC_COMISSAO_VENDAS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_COMISSAOBDC_COMISSAO_DEV: TBCDField
      DisplayLabel = 'Comiss'#227'o Devolu'#231#245'es'
      FieldName = 'BDC_COMISSAO_DEV'
      Origin = 'BDC_COMISSAO_DEV'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_COMISSAOBDC_SALDO_FLEX_DEV: TBCDField
      DisplayLabel = 'Saldo Flex Devolu'#231#245'es'
      FieldName = 'BDC_SALDO_FLEX_DEV'
      Origin = 'BDC_SALDO_FLEX_DEV'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_COMISSAOBDC_SALDO_FLEX_VENDAS: TBCDField
      DisplayLabel = 'Saldo Flex Vendas'
      FieldName = 'BDC_SALDO_FLEX_VENDAS'
      Origin = 'BDC_SALDO_FLEX_VENDAS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_COMISSAOBDC_DESP_FRETE: TBCDField
      DisplayLabel = 'Despesas Frete'
      FieldName = 'BDC_DESP_FRETE'
      Origin = 'BDC_DESP_FRETE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_COMISSAOBDC_VALOR_COMISSAO: TBCDField
      DisplayLabel = 'Valor Comiss'#227'o'
      FieldName = 'BDC_VALOR_COMISSAO'
      Origin = 'BDC_VALOR_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_COMISSAOBDC_PERC_SALDO_FLEX: TBCDField
      DisplayLabel = 'Saldo Flex (%)'
      FieldName = 'BDC_PERC_SALDO_FLEX'
      Origin = 'BDC_PERC_SALDO_FLEX'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_COMISSAOBDC_DESCONTO: TBCDField
      DisplayLabel = 'Desconto (%)'
      FieldName = 'BDC_DESCONTO'
      Origin = 'BDC_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_COMISSAOBDC_ACRESCIMO: TBCDField
      DisplayLabel = 'Acr'#233'scimo (%)'
      FieldName = 'BDC_ACRESCIMO'
      Origin = 'BDC_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_COMISSAOBDC_SALDO_FLEX_COMISSAO: TBCDField
      DisplayLabel = 'Saldo Flex Comiss'#227'o'
      FieldName = 'BDC_SALDO_FLEX_COMISSAO'
      Origin = 'BDC_SALDO_FLEX_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_COMISSAOBDC_PAGAMENTO: TIntegerField
      DisplayLabel = 'Pagamento'
      FieldName = 'BDC_PAGAMENTO'
      Origin = 'BDC_PAGAMENTO'
    end
    object fdqryTB_BORDERO_COMISSAOBDC_TIPO: TStringField
      FieldName = 'BDC_TIPO'
      Origin = 'BDC_TIPO'
      Size = 1
    end
  end
  object dsTB_BORDERO_COMISSAO: TDataSource
    DataSet = fdqryTB_BORDERO_COMISSAO
    Left = 96
    Top = 136
  end
  object fdqryLISTA_BORDERO_COMISSAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoComissao
    SQL.Strings = (
      'select '
      '    tb_bordero_comissao.bdc_empresa,'
      '    tb_bordero_comissao.bdc_id,'
      '    tb_bordero_comissao.bdc_vendedor,'
      '    tb_bordero_comissao.bdc_status,'
      '    tb_bordero_comissao.bdc_descricao,'
      '    tb_bordero_comissao.bdc_dt_inicial,'
      '    tb_bordero_comissao.bdc_dt_final,'
      '    tb_bordero_comissao.bdc_dt_lancamento,'
      '    tb_bordero_comissao.bdc_dt_emissao,'
      '    tb_bordero_comissao.bdc_total_vendas,'
      '    tb_bordero_comissao.bdc_total_devolucao,'
      '    tb_bordero_comissao.bdc_bc_comissao,'
      '    tb_bordero_comissao.bdc_total_comissao,'
      '    tb_bordero_comissao.bdc_valor_comissao,'
      '    tb_bordero_comissao.bdc_comissao,'
      '    tb_bordero_comissao.bdc_perc_saldo_flex,'
      '    tb_bordero_comissao.bdc_saldo_flex,'
      '    tb_bordero_comissao.bdc_saldo_flex_comissao,'
      '    tb_bordero_comissao.bdc_desconto,'
      '    tb_bordero_comissao.bdc_valor_desconto,'
      '    tb_bordero_comissao.bdc_acrescimo,'
      '    tb_bordero_comissao.bdc_valor_acrescimo,'
      '    tb_bordero_comissao.bdc_valor_meta,'
      '    tb_bordero_comissao.bdc_desp_frete,'
      '    tb_vendedor.vdr_rsocial_nome,'
      '    tb_vendedor.vdr_fantasia_apelido,'
      '    tb_bordero_comissao.bdc_comissao_dev,'
      '    tb_bordero_comissao.bdc_saldo_flex_dev,'
      '    coalesce(tb_bordero_comissao.bdc_tipo, '#39'F'#39') as bdc_tipo'
      'from tb_bordero_comissao'
      
        '   left outer join tb_vendedor on (tb_bordero_comissao.bdc_empre' +
        'sa = tb_vendedor.vdr_empresa) and (tb_bordero_comissao.bdc_vende' +
        'dor = tb_vendedor.vdr_id)'
      'where '
      '   ('
      '      (tb_bordero_comissao.bdc_empresa = :bdc_empresa)'
      '   )'
      'order by tb_bordero_comissao.bdc_id desc')
    Left = 288
    Top = 88
    ParamData = <
      item
        Name = 'BDC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_BORDERO_COMISSAOBDC_EMPRESA: TIntegerField
      FieldName = 'BDC_EMPRESA'
      Origin = 'BDC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_COMISSAOBDC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'BDC_ID'
      Origin = 'BDC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_COMISSAOBDC_VENDEDOR: TIntegerField
      DisplayLabel = 'Vendedor'
      FieldName = 'BDC_VENDEDOR'
      Origin = 'BDC_VENDEDOR'
    end
    object fdqryLISTA_BORDERO_COMISSAOBDC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'BDC_STATUS'
      Origin = 'BDC_STATUS'
      Size = 1
    end
    object fdqryLISTA_BORDERO_COMISSAOBDC_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'BDC_DESCRICAO'
      Origin = 'BDC_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_BORDERO_COMISSAOBDC_DT_INICIAL: TDateField
      DisplayLabel = 'Dt. Inicial'
      FieldName = 'BDC_DT_INICIAL'
      Origin = 'BDC_DT_INICIAL'
    end
    object fdqryLISTA_BORDERO_COMISSAOBDC_DT_FINAL: TDateField
      DisplayLabel = 'Dt. Final'
      FieldName = 'BDC_DT_FINAL'
      Origin = 'BDC_DT_FINAL'
    end
    object fdqryLISTA_BORDERO_COMISSAOBDC_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'BDC_DT_LANCAMENTO'
      Origin = 'BDC_DT_LANCAMENTO'
    end
    object fdqryLISTA_BORDERO_COMISSAOBDC_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'BDC_DT_EMISSAO'
      Origin = 'BDC_DT_EMISSAO'
    end
    object fdqryLISTA_BORDERO_COMISSAOBDC_TOTAL_VENDAS: TBCDField
      DisplayLabel = 'Valor Vendas'
      FieldName = 'BDC_TOTAL_VENDAS'
      Origin = 'BDC_TOTAL_VENDAS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_COMISSAOBDC_TOTAL_DEVOLUCAO: TBCDField
      DisplayLabel = 'Valor Devolu'#231#245'es'
      FieldName = 'BDC_TOTAL_DEVOLUCAO'
      Origin = 'BDC_TOTAL_DEVOLUCAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_COMISSAOBDC_BC_COMISSAO: TBCDField
      DisplayLabel = 'Base C'#225'lculo Comiss'#227'o'
      FieldName = 'BDC_BC_COMISSAO'
      Origin = 'BDC_BC_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_COMISSAOBDC_TOTAL_COMISSAO: TBCDField
      DisplayLabel = 'Valor Comiss'#227'o'
      FieldName = 'BDC_TOTAL_COMISSAO'
      Origin = 'BDC_TOTAL_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_COMISSAOBDC_COMISSAO: TBCDField
      DisplayLabel = 'Comiss'#227'o (%)'
      FieldName = 'BDC_COMISSAO'
      Origin = 'BDC_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_COMISSAOBDC_SALDO_FLEX: TBCDField
      DisplayLabel = 'Valor Saldo Flex'
      FieldName = 'BDC_SALDO_FLEX'
      Origin = 'BDC_SALDO_FLEX'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_COMISSAOBDC_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'BDC_VALOR_DESCONTO'
      Origin = 'BDC_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_COMISSAOBDC_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Valor Acr'#233'scimo'
      FieldName = 'BDC_VALOR_ACRESCIMO'
      Origin = 'BDC_VALOR_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_COMISSAOBDC_VALOR_META: TBCDField
      DisplayLabel = 'Valor Meta'
      FieldName = 'BDC_VALOR_META'
      Origin = 'BDC_VALOR_META'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_COMISSAOVDR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome '
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_BORDERO_COMISSAOVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Fantasia / Apelido'
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_BORDERO_COMISSAOBDC_VALOR_COMISSAO: TBCDField
      DisplayLabel = 'Valor Comiss'#227'o'
      FieldName = 'BDC_VALOR_COMISSAO'
      Origin = 'BDC_VALOR_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_COMISSAOBDC_PERC_SALDO_FLEX: TBCDField
      DisplayLabel = 'Saldo Flex (%)'
      FieldName = 'BDC_PERC_SALDO_FLEX'
      Origin = 'BDC_PERC_SALDO_FLEX'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_COMISSAOBDC_DESCONTO: TBCDField
      DisplayLabel = 'Desconto (%)'
      FieldName = 'BDC_DESCONTO'
      Origin = 'BDC_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_COMISSAOBDC_ACRESCIMO: TBCDField
      DisplayLabel = 'Acr'#233'scimo (%)'
      FieldName = 'BDC_ACRESCIMO'
      Origin = 'BDC_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_COMISSAOBDC_SALDO_FLEX_COMISSAO: TBCDField
      DisplayLabel = 'Saldo Flex Comiss'#227'o'
      FieldName = 'BDC_SALDO_FLEX_COMISSAO'
      Origin = 'BDC_SALDO_FLEX_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_COMISSAOBDC_DESP_FRETE: TBCDField
      DisplayLabel = 'Despesas Frete'
      FieldName = 'BDC_DESP_FRETE'
      Origin = 'BDC_DESP_FRETE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_COMISSAOBDC_COMISSAO_DEV: TBCDField
      FieldName = 'BDC_COMISSAO_DEV'
      Origin = 'BDC_COMISSAO_DEV'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_COMISSAOBDC_SALDO_FLEX_DEV: TBCDField
      FieldName = 'BDC_SALDO_FLEX_DEV'
      Origin = 'BDC_SALDO_FLEX_DEV'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_COMISSAOBDC_TIPO: TStringField
      FieldName = 'BDC_TIPO'
      Origin = 'BDC_TIPO'
      Size = 1
    end
  end
  object dsLISTA_BORDERO_COMISSAO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_BORDERO_COMISSAO
    Left = 288
    Top = 136
  end
  object fdqryLISTA_PEDIDO_VENDA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoComissao
    SQL.Strings = (
      'select '
      '    tb_pedido_venda.pev_empresa,'
      '    tb_pedido_venda.pev_id,'
      '    tb_pedido_venda.pev_selecionado,'
      '    tb_pedido_venda.pev_classificacao,'
      '    tb_pedido_venda.pev_dt_emissao,'
      '    tb_pedido_venda.pev_cliente,'
      '    tb_pedido_venda.pev_vendedor,'
      '    tb_pedido_venda.pev_supervisor,'
      '    tb_pedido_venda.pev_dt_lancamento,'
      '    tb_pedido_venda.pev_observacao,'
      '    tb_pedido_venda.pev_usuario,'
      '    tb_pedido_venda.pev_sub_total,'
      '    tb_pedido_venda.pev_valor_total,'
      
        '    (tb_pedido_venda.pev_valor_total - coalesce(tb_pedido_venda.' +
        'pev_desp_acessoria, 0)) as pev_valor_geral,'
      '    tb_pedido_venda.pev_valor_ipi,'
      '    tb_pedido_venda.pev_valor_st,'
      '    tb_pedido_venda.pev_valor_desconto,'
      '    tb_pedido_venda.pev_valor_acrescimo,'
      '    tb_pedido_venda.pev_status,'
      '    tb_pedido_venda.pev_forma_pagamento,'
      '    tb_pedido_venda.pev_qtde_itens,'
      '    tb_pedido_venda.pev_comissao,'
      '    tb_pedido_venda.pev_valor_comissao,'
      '    tb_pedido_venda.pev_cod_ped_cliente,'
      '    tb_pedido_venda.pev_cod_ped_vendedor,'
      '    tb_pedido_venda.pev_dt_faturamento,'
      '    tb_pedido_venda.pev_dt_entrega,'
      '    tb_pedido_venda.pev_ajuste,'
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
      
        '    coalesce(tb_pedido_venda.pev_despesas_frete, 0) as pev_despe' +
        'sas_frete,'
      
        '    coalesce(tb_pedido_venda.pev_valor_desp_frete, 0) as pev_val' +
        'or_desp_frete,'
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
      
        '   left outer join tb_vendedor supervisor on (tb_pedido_venda.pe' +
        'v_empresa = supervisor.vdr_empresa) and (tb_pedido_venda.pev_sup' +
        'ervisor = supervisor.vdr_id)'
      
        '   left outer join tb_forma_pagto on (tb_pedido_venda.pev_empres' +
        'a = tb_forma_pagto.fpg_empresa) and (tb_pedido_venda.pev_forma_p' +
        'agamento = tb_forma_pagto.fpg_id)'
      
        '   left outer join tb_natureza_operacao on (tb_pedido_venda.pev_' +
        'empresa = tb_natureza_operacao.nop_empresa) and (tb_pedido_venda' +
        '.pev_natureza_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_nota_fiscal on (tb_pedido_venda.pev_empres' +
        'a = tb_nota_fiscal.nf_empresa) and (tb_pedido_venda.pev_nota_fis' +
        'cal = tb_nota_fiscal.nf_id)'
      
        '   left outer join tb_classificacao on (tb_pedido_venda.pev_empr' +
        'esa = tb_classificacao.cla_empresa) and (tb_pedido_venda.pev_cla' +
        'ssificacao = tb_classificacao.cla_id)'
      'where '
      '   ('
      '      (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '   and '
      '      (tb_pedido_venda.pev_status = '#39'F'#39')'
      '   and '
      '      (tb_pedido_venda.pev_vendedor = :pev_vendedor)'
      '   and '
      
        '      (tb_pedido_venda.pev_dt_faturamento between :data_inicial ' +
        'and :data_final)   '
      '   )'
      'order by tb_pedido_venda.pev_id desc')
    Left = 96
    Top = 185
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
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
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
    object fdqryLISTA_PEDIDO_VENDAPEV_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'PEV_SELECIONADO'
      Origin = 'PEV_SELECIONADO'
      Size = 1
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
      DisplayLabel = 'Comiss'#227'o (%)'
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
    object fdqryLISTA_PEDIDO_VENDAPEV_DESPESAS_FRETE: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Frete (%)'
      FieldName = 'PEV_DESPESAS_FRETE'
      Origin = 'PEV_DESPESAS_FRETE'
      ProviderFlags = []
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_VALOR_DESP_FRETE: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Despesas Frete'
      FieldName = 'PEV_VALOR_DESP_FRETE'
      Origin = 'PEV_VALOR_DESP_FRETE'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_VALOR_GERAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_VALOR_GERAL'
      Origin = 'PEV_VALOR_GERAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_PEDIDO_VENDA: TDataSource
    DataSet = fdqryLISTA_PEDIDO_VENDA
    Left = 96
    Top = 231
  end
  object fdqryLISTA_DEVOLUCAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoComissao
    SQL.Strings = (
      'select '
      '    tb_devolucao.dev_empresa,'
      '    tb_devolucao.dev_id,'
      '    tb_devolucao.dev_carga,'
      '    tb_devolucao.dev_status,'
      '    tb_devolucao.dev_dt_emissao,'
      '    tb_devolucao.dev_cliente,'
      '    tb_devolucao.dev_vendedor,'
      '    tb_devolucao.dev_total_devolucao,'
      '    tb_devolucao.dev_usuario,'
      '    tb_devolucao.dev_observacao,'
      '    tb_devolucao.dev_valor_comissao,'
      '    tb_devolucao.dev_saldo_flex,'
      '    tb_devolucao.dev_gerar_credito, '
      '    tb_devolucao.dev_orcamento,'
      '    tb_devolucao.dev_motivo,'
      '    tb_devolucao.dev_plano_contas,'
      '    tb_devolucao.dev_conta_credito,'
      '    tb_devolucao.dev_conta_custo,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_devolucao.dev_pedido,'
      '    case tb_devolucao.dev_origem when '#39'O'#39' then '#39'ORCAMENTO'#39
      '                                 when '#39'P'#39' then '#39'PEDIDO'#39
      '    end as dev_origem,'
      '    tb_devolucao.dev_gerar_credito,'
      '    tb_vendedor.vdr_fantasia_apelido,'
      '    tb_usuario.usu_nome,'
      '    tb_devolucao_motivo.devm_descricao'
      'from tb_devolucao'
      
        '   left outer join tb_cliente on (tb_devolucao.dev_empresa = tb_' +
        'cliente.cli_empresa) and (tb_devolucao.dev_cliente = tb_cliente.' +
        'cli_id)'
      
        '   left outer join tb_vendedor on (tb_devolucao.dev_empresa = tb' +
        '_vendedor.vdr_empresa) and (tb_devolucao.dev_vendedor = tb_vende' +
        'dor.vdr_id)'
      
        '   left outer join tb_usuario on (tb_devolucao.dev_empresa = tb_' +
        'usuario.usu_id) and (tb_devolucao.dev_usuario = tb_usuario.usu_n' +
        'ome)'
      
        '   left outer join tb_devolucao_motivo on (tb_devolucao.dev_empr' +
        'esa = tb_devolucao_motivo.devm_empresa) and (tb_devolucao.dev_mo' +
        'tivo = tb_devolucao_motivo.devm_id)'
      'where '
      '   ('
      '      (tb_devolucao.dev_empresa = :dev_empresa)'
      '   and '
      '      (tb_devolucao.dev_vendedor = :dev_vendedor)'
      '   and '
      '      (tb_devolucao.dev_status = '#39'N'#39')'
      '   and '
      
        '      (tb_devolucao.dev_dt_emissao between :data_inicial and :da' +
        'ta_final) '
      '   )'
      'order by tb_devolucao.dev_id desc')
    Left = 288
    Top = 185
    ParamData = <
      item
        Name = 'DEV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DEV_VENDEDOR'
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
    object fdqryLISTA_DEVOLUCAOCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome Fantasia Cliente'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_DEVOLUCAOUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_DEVOLUCAODEVM_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Motivo'
      FieldName = 'DEVM_DESCRICAO'
      Origin = 'DEVM_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_DEVOLUCAODEV_EMPRESA: TIntegerField
      FieldName = 'DEV_EMPRESA'
      Origin = 'DEV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_DEVOLUCAODEV_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'DEV_ID'
      Origin = 'DEV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_DEVOLUCAODEV_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'DEV_DT_EMISSAO'
      Origin = 'DEV_DT_EMISSAO'
    end
    object fdqryLISTA_DEVOLUCAODEV_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'DEV_CLIENTE'
      Origin = 'DEV_CLIENTE'
    end
    object fdqryLISTA_DEVOLUCAODEV_VENDEDOR: TIntegerField
      DisplayLabel = 'Vendedor'
      FieldName = 'DEV_VENDEDOR'
      Origin = 'DEV_VENDEDOR'
    end
    object fdqryLISTA_DEVOLUCAODEV_TOTAL_DEVOLUCAO: TBCDField
      DisplayLabel = 'Total Devolvido'
      FieldName = 'DEV_TOTAL_DEVOLUCAO'
      Origin = 'DEV_TOTAL_DEVOLUCAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_DEVOLUCAODEV_USUARIO: TStringField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'DEV_USUARIO'
      Origin = 'DEV_USUARIO'
      Size = 10
    end
    object fdqryLISTA_DEVOLUCAODEV_OBSERVACAO: TBlobField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'DEV_OBSERVACAO'
      Origin = 'DEV_OBSERVACAO'
    end
    object fdqryLISTA_DEVOLUCAODEV_PEDIDO: TIntegerField
      DisplayLabel = 'Pedido'
      FieldName = 'DEV_PEDIDO'
      Origin = 'DEV_PEDIDO'
    end
    object fdqryLISTA_DEVOLUCAODEV_GERAR_CREDITO: TStringField
      DisplayLabel = 'Gerar Cr'#233'dito'
      FieldName = 'DEV_GERAR_CREDITO'
      Origin = 'DEV_GERAR_CREDITO'
      Size = 1
    end
    object fdqryLISTA_DEVOLUCAODEV_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'DEV_STATUS'
      Origin = 'DEV_STATUS'
      Size = 1
    end
    object fdqryLISTA_DEVOLUCAODEV_ORCAMENTO: TIntegerField
      DisplayLabel = 'Or'#231'amento'
      FieldName = 'DEV_ORCAMENTO'
      Origin = 'DEV_ORCAMENTO'
    end
    object fdqryLISTA_DEVOLUCAODEV_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'DEV_ORIGEM'
      Origin = 'DEV_ORIGEM'
      Size = 9
    end
    object fdqryLISTA_DEVOLUCAODEV_VALOR_COMISSAO: TBCDField
      DisplayLabel = 'Valor Comiss'#227'o'
      FieldName = 'DEV_VALOR_COMISSAO'
      Origin = 'DEV_VALOR_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_DEVOLUCAODEV_MOTIVO: TIntegerField
      DisplayLabel = 'Motivo'
      FieldName = 'DEV_MOTIVO'
      Origin = 'DEV_MOTIVO'
    end
    object fdqryLISTA_DEVOLUCAODEV_PLANO_CONTAS: TIntegerField
      DisplayLabel = 'Plano Contas'
      FieldName = 'DEV_PLANO_CONTAS'
      Origin = 'DEV_PLANO_CONTAS'
    end
    object fdqryLISTA_DEVOLUCAODEV_CONTA_CREDITO: TIntegerField
      DisplayLabel = 'Conta Cr'#233'dito'
      FieldName = 'DEV_CONTA_CREDITO'
      Origin = 'DEV_CONTA_CREDITO'
    end
    object fdqryLISTA_DEVOLUCAODEV_CONTA_CUSTO: TIntegerField
      DisplayLabel = 'Conta Custo'
      FieldName = 'DEV_CONTA_CUSTO'
      Origin = 'DEV_CONTA_CUSTO'
    end
    object fdqryLISTA_DEVOLUCAODEV_CARGA: TIntegerField
      DisplayLabel = 'Carga'
      FieldName = 'DEV_CARGA'
      Origin = 'DEV_CARGA'
    end
    object fdqryLISTA_DEVOLUCAODEV_SALDO_FLEX: TBCDField
      DisplayLabel = 'Saldo Flex'
      FieldName = 'DEV_SALDO_FLEX'
      Origin = 'DEV_SALDO_FLEX'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_DEVOLUCAOVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Vendedor'
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsLISTA_DEVOLUCAO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_DEVOLUCAO
    Left = 288
    Top = 231
  end
  object frxdbREL_BORDERO_COMISSAO: TfrxDBDataset
    UserName = 'frxDBREL_BORDERO_COMISSAO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PEV_EMPRESA=PEV_EMPRESA'
      'PEV_STATUS=PEV_STATUS'
      'PEV_ID=PEV_ID'
      'PEV_DT_EMISSAO=PEV_DT_EMISSAO'
      'PEV_SELECIONADO=PEV_SELECIONADO'
      'PEV_CLIENTE=PEV_CLIENTE'
      'PEV_VENDEDOR=PEV_VENDEDOR'
      'PEV_DT_LANCAMENTO=PEV_DT_LANCAMENTO'
      'PEV_USUARIO=PEV_USUARIO'
      'PEV_SUB_TOTAL=PEV_SUB_TOTAL'
      'PEV_VALOR_TOTAL=PEV_VALOR_TOTAL'
      'PEV_VALOR_DESCONTO=PEV_VALOR_DESCONTO'
      'PEV_VALOR_ACRESCIMO=PEV_VALOR_ACRESCIMO'
      'PEV_FORMA_PAGAMENTO=PEV_FORMA_PAGAMENTO'
      'PEV_QTDE_ITENS=PEV_QTDE_ITENS'
      'PEV_VALOR_COMISSAO=PEV_VALOR_COMISSAO'
      'PEV_COD_PED_CLIENTE=PEV_COD_PED_CLIENTE'
      'PEV_COD_PED_VENDEDOR=PEV_COD_PED_VENDEDOR'
      'FPG_DESCRICAO=FPG_DESCRICAO'
      'VDR_RSOCIAL_NOME=VDR_RSOCIAL_NOME'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'PEV_NATUREZA_OPERACAO=PEV_NATUREZA_OPERACAO'
      'NOP_DESCRICAO=NOP_DESCRICAO'
      'PEV_NOTA_FISCAL=PEV_NOTA_FISCAL'
      'PEV_CONFERENTE=PEV_CONFERENTE'
      'PEV_EMBALADOR=PEV_EMBALADOR'
      'PEV_PEDIDO_TABLET=PEV_PEDIDO_TABLET'
      'PEV_DT_ENTREGA=PEV_DT_ENTREGA'
      'NF_NUMERO=NF_NUMERO'
      'PEV_DT_FATURAMENTO=PEV_DT_FATURAMENTO'
      'PEV_CAIXA=PEV_CAIXA'
      'PEV_CARGA=PEV_CARGA'
      'PEV_DT_CANCELAMENTO=PEV_DT_CANCELAMENTO'
      'REG_DESCRICAO=REG_DESCRICAO'
      'REG_ID=REG_ID'
      'PEV_TIPO_ACRESCIMO=PEV_TIPO_ACRESCIMO'
      'PEV_ACRESCIMO=PEV_ACRESCIMO'
      'PEV_SALDO_FLEX=PEV_SALDO_FLEX'
      'PEV_DESP_ACESSORIA=PEV_DESP_ACESSORIA'
      'CID_NOME=CID_NOME'
      'PEV_AJUSTE=PEV_AJUSTE'
      'PEV_COMISSAO=PEV_COMISSAO'
      'PEV_TIPO_FRETE=PEV_TIPO_FRETE'
      'PEV_TRANSPORTADOR=PEV_TRANSPORTADOR'
      'PEV_DESTACAR_TRANSP=PEV_DESTACAR_TRANSP'
      'PEV_LIMITE_CREDITO=PEV_LIMITE_CREDITO'
      'PEV_LIMITE_DISPONIVEL=PEV_LIMITE_DISPONIVEL'
      'PEV_LIMITE_UTILIZADO=PEV_LIMITE_UTILIZADO'
      'PEV_DT_SAIDA=PEV_DT_SAIDA'
      'PEV_PESO_LIQUIDO=PEV_PESO_LIQUIDO'
      'PEV_PESO_BRUTO=PEV_PESO_BRUTO'
      'PEV_METRAGEM_CUBICA=PEV_METRAGEM_CUBICA'
      'PEV_VOLUME=PEV_VOLUME'
      'PEV_TOTAL_NOTA=PEV_TOTAL_NOTA'
      'PEV_RECEPCAO_PEDIDO=PEV_RECEPCAO_PEDIDO'
      'PEV_VALOR_RECEBER_AVISTA=PEV_VALOR_RECEBER_AVISTA'
      'PEV_VALOR_RECEBER_APRAZO=PEV_VALOR_RECEBER_APRAZO'
      'PEV_VALOR_RECEBIDO_DINHEIRO=PEV_VALOR_RECEBIDO_DINHEIRO'
      'PEV_VALOR_RECEBIDO_CARTAO=PEV_VALOR_RECEBIDO_CARTAO'
      'PEV_VALOR_RECEBIDO_CHEQUE=PEV_VALOR_RECEBIDO_CHEQUE'
      'PEV_VALOR_RECEBIDO_CREDITO=PEV_VALOR_RECEBIDO_CREDITO'
      'PEV_VALOR_TOTAL_RECEBIDO=PEV_VALOR_TOTAL_RECEBIDO'
      'PEV_VALOR_IMPOSTO=PEV_VALOR_IMPOSTO'
      'PEV_TABELA_PRECO=PEV_TABELA_PRECO'
      'PEV_ACRESC_DESC_NF=PEV_ACRESC_DESC_NF'
      'PEV_TIPO_DESCONTO=PEV_TIPO_DESCONTO'
      'PEV_DESCONTO=PEV_DESCONTO'
      'PEV_VALOR_DESC_RAT=PEV_VALOR_DESC_RAT'
      'PEV_PLACA=PEV_PLACA'
      'PEV_PLACA_UF=PEV_PLACA_UF'
      'PEV_RNTRC=PEV_RNTRC'
      'PEV_CARGA_ORDEM=PEV_CARGA_ORDEM'
      'PEV_USUARIO_LIBERACAO=PEV_USUARIO_LIBERACAO'
      'PEV_DT_LIBERACAO=PEV_DT_LIBERACAO'
      'PEV_VALOR_CUSTO_MEDIO=PEV_VALOR_CUSTO_MEDIO'
      'PEV_PRECO_VENDA_CUSTO=PEV_PRECO_VENDA_CUSTO'
      'PEV_CALCULO_DOLLAR_NET=PEV_CALCULO_DOLLAR_NET'
      'PEV_OBSERVACAO=PEV_OBSERVACAO'
      'PEV_TOTAL_GERAL=PEV_TOTAL_GERAL'
      'PEV_VALOR_IPI=PEV_VALOR_IPI'
      'PEV_VALOR_ST=PEV_VALOR_ST'
      'PEV_ORDEM_SERVICO=PEV_ORDEM_SERVICO'
      'PEV_SENHA_LIBERACAO=PEV_SENHA_LIBERACAO'
      'PEV_CLASSIFICACAO=PEV_CLASSIFICACAO'
      'CLA_DESCRICAO=CLA_DESCRICAO'
      'PEV_PEDIDO_UNIFICADO=PEV_PEDIDO_UNIFICADO'
      'PEV_SUPERVISOR=PEV_SUPERVISOR'
      'SUP_RSOCIAL_NOME=SUP_RSOCIAL_NOME'
      'PEV_PEDIDOS_CLIENTE=PEV_PEDIDOS_CLIENTE'
      'PEV_PEDIDOS_VENDEDOR=PEV_PEDIDOS_VENDEDOR'
      'PEV_DESPESAS_FRETE=PEV_DESPESAS_FRETE'
      'PEV_VALOR_DESP_FRETE=PEV_VALOR_DESP_FRETE')
    DataSource = dsLISTA_PEDIDO_VENDA
    BCDToCurrency = False
    Left = 478
    Top = 137
  end
  object frxdbREL_BORDERO_COMISSAO_DEV: TfrxDBDataset
    UserName = 'frxDBREL_BORDERO_COMISSAO_DEV'
    CloseDataSource = False
    FieldAliases.Strings = (
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'USU_NOME=USU_NOME'
      'DEVM_DESCRICAO=DEVM_DESCRICAO'
      'DEV_EMPRESA=DEV_EMPRESA'
      'DEV_ID=DEV_ID'
      'DEV_DT_EMISSAO=DEV_DT_EMISSAO'
      'DEV_CLIENTE=DEV_CLIENTE'
      'DEV_VENDEDOR=DEV_VENDEDOR'
      'DEV_TOTAL_DEVOLUCAO=DEV_TOTAL_DEVOLUCAO'
      'DEV_USUARIO=DEV_USUARIO'
      'DEV_OBSERVACAO=DEV_OBSERVACAO'
      'DEV_PEDIDO=DEV_PEDIDO'
      'DEV_GERAR_CREDITO=DEV_GERAR_CREDITO'
      'DEV_STATUS=DEV_STATUS'
      'DEV_ORCAMENTO=DEV_ORCAMENTO'
      'DEV_ORIGEM=DEV_ORIGEM'
      'DEV_VALOR_COMISSAO=DEV_VALOR_COMISSAO'
      'DEV_MOTIVO=DEV_MOTIVO'
      'DEV_PLANO_CONTAS=DEV_PLANO_CONTAS'
      'DEV_CONTA_CREDITO=DEV_CONTA_CREDITO'
      'DEV_CONTA_CUSTO=DEV_CONTA_CUSTO'
      'DEV_CARGA=DEV_CARGA'
      'DEV_SALDO_FLEX=DEV_SALDO_FLEX'
      'VDR_FANTASIA_APELIDO=VDR_FANTASIA_APELIDO')
    DataSource = dsLISTA_DEVOLUCAO
    BCDToCurrency = False
    Left = 478
    Top = 185
  end
  object frxREL_BORDERO_COMISSAO: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43230.583018564830000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      '      procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '    mmoLinha.Color := $00EBEBEB'
      '  else'
      '    mmoLinha.Color := clWhite; '
      'end;'
      '  '
      'procedure Itens_DevolucaoOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '    mmoLinhaDev.Color := $00EBEBEB'
      '  else'
      '    mmoLinhaDev.Color := clWhite; '
      'end;'
      ''
      'begin            '
      '      '
      'end.')
    Left = 478
    Top = 234
    Datasets = <
      item
        DataSet = frxdbREL_BORDERO_COMISSAO
        DataSetName = 'frxDBREL_BORDERO_COMISSAO'
      end
      item
        DataSet = frxdbREL_BORDERO_COMISSAO_DEV
        DataSetName = 'frxDBREL_BORDERO_COMISSAO_DEV'
      end
      item
        DataSet = frxdbREL_BORDERO_RESUMO
        DataSetName = 'frxDBREL_BORDERO_RESUMO'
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
        Name = 'vDescFiltros'
        Value = Null
      end
      item
        Name = 'vCodigoBordero'
        Value = Null
      end
      item
        Name = 'vDataBordero'
        Value = Null
      end
      item
        Name = 'vRepresentante'
        Value = Null
      end
      item
        Name = 'vTituloRelatorio'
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
    object RelBorderoComissao: TfrxReportPage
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
        Height = 19.763779530000000000
        Top = 752.126470000000000000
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
      object Itens_Vendas: TfrxMasterData
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 275.905690000000000000
        Width = 1084.725110000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbREL_BORDERO_COMISSAO
        DataSetName = 'frxDBREL_BORDERO_COMISSAO'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 1084.725110000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object mmEmissao: TfrxMemoView
          Left = 1.559060000000000000
          Top = 2.000000000000000000
          Width = 68.031496060000000000
          Height = 15.118110240000000000
          DataField = 'PEV_ID'
          DataSet = frxdbREL_BORDERO_COMISSAO
          DataSetName = 'frxDBREL_BORDERO_COMISSAO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_COMISSAO."PEV_ID"]')
          ParentFont = False
        end
        object mmDestinatario: TfrxMemoView
          Left = 142.669450000000000000
          Top = 2.000000000000000000
          Width = 367.472418980000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Memo.UTF8W = (
            
              '[frxDBREL_BORDERO_COMISSAO."PEV_CLIENTE"] - [frxDBREL_BORDERO_CO' +
              'MISSAO."CLI_RSOCIAL_NOME"]')
          ParentFont = False
        end
        object mmData: TfrxMemoView
          Left = 71.811070000000000000
          Top = 2.000000000000000000
          Width = 68.031496060000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_BORDERO_COMISSAO
          DataSetName = 'frxDBREL_BORDERO_COMISSAO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_COMISSAO."PEV_DT_FATURAMENTO"]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 512.685530000000000000
          Top = 2.000000000000000000
          Width = 84.031496060000000000
          Height = 15.118110240000000000
          DataField = 'PEV_VALOR_TOTAL'
          DataSet = frxdbREL_BORDERO_COMISSAO
          DataSetName = 'frxDBREL_BORDERO_COMISSAO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_COMISSAO."PEV_VALOR_TOTAL"]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 657.189550000000000000
          Top = 2.000000000000000000
          Width = 84.031496060000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_BORDERO_COMISSAO
          DataSetName = 'frxDBREL_BORDERO_COMISSAO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_COMISSAO."PEV_VALOR_DESP_FRETE"]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 743.000000000000000000
          Top = 2.000000000000000000
          Width = 84.031496060000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_BORDERO_COMISSAO
          DataSetName = 'frxDBREL_BORDERO_COMISSAO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[<frxDBREL_BORDERO_COMISSAO."PEV_VALOR_TOTAL"> - <frxDBREL_BORDE' +
              'RO_COMISSAO."PEV_VALOR_DESP_FRETE">]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 829.000000000000000000
          Top = 2.000000000000000000
          Width = 84.031496060000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_BORDERO_COMISSAO
          DataSetName = 'frxDBREL_BORDERO_COMISSAO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_COMISSAO."PEV_COMISSAO"]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 915.000000000000000000
          Top = 2.000000000000000000
          Width = 84.031496060000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_BORDERO_COMISSAO
          DataSetName = 'frxDBREL_BORDERO_COMISSAO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_COMISSAO."PEV_VALOR_COMISSAO"]')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 1001.000000000000000000
          Top = 2.000000000000000000
          Width = 84.031496060000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_BORDERO_COMISSAO
          DataSetName = 'frxDBREL_BORDERO_COMISSAO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_COMISSAO."PEV_SALDO_FLEX"]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Left = 599.000000000000000000
          Top = 2.000000000000000000
          Width = 55.937007870000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_BORDERO_COMISSAO
          DataSetName = 'frxDBREL_BORDERO_COMISSAO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_COMISSAO."PEV_DESPESAS_FRETE"]')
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
          Top = 3.779530000000000000
          Width = 680.315400000000000000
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
          Top = 59.031540000000000000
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
          Left = 687.653977800000000000
          Top = 4.779530000000000000
          Width = 396.850418110000000000
          Height = 68.031527800000000000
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
          Top = 59.031540000000000000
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
      object Cabecalho_Vendas: TfrxHeader
        FillType = ftBrush
        Height = 96.677180000000000000
        Top = 154.960730000000000000
        Width = 1084.725110000000000000
        object frxDBDatasetREL_NOTA_FISCALNF_TIPO_NOTA: TfrxMemoView
          Top = 42.039270000000000000
          Width = 1084.725110000000000000
          Height = 34.015770000000000000
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Vendas')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          Left = 1.559060000000000000
          Top = 75.834570000000000000
          Width = 68.031496060000000000
          Height = 18.897640240000000000
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Num Pedido')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 142.669450000000000000
          Top = 75.834570000000000000
          Width = 367.472418980000000000
          Height = 18.897640240000000000
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Raz'#227'o Social')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          Left = 512.685530000000000000
          Top = 75.834570000000000000
          Width = 84.031496060000000000
          Height = 18.897640240000000000
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Pedido')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Left = 657.189550000000000000
          Top = 75.834570000000000000
          Width = 84.031496060000000000
          Height = 18.897640240000000000
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Frete')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmTitulo: TfrxMemoView
          Left = 71.811070000000000000
          Top = 75.834570000000000000
          Width = 68.031496060000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Faturado')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 743.000000000000000000
          Top = 75.834570000000000000
          Width = 84.031496060000000000
          Height = 18.897640240000000000
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Base Comiss'#227'o')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          Left = 829.000000000000000000
          Top = 76.212430000000000000
          Width = 84.031496060000000000
          Height = 18.897640240000000000
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Comiss'#227'o(%)')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Left = 915.000000000000000000
          Top = 76.212430000000000000
          Width = 84.031496060000000000
          Height = 18.897640240000000000
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Comiss'#227'o')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          Left = 1001.000000000000000000
          Top = 76.212430000000000000
          Width = 84.031496060000000000
          Height = 18.897640240000000000
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Saldo Flex')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo35: TfrxMemoView
          Left = 599.000000000000000000
          Top = 75.834570000000000000
          Width = 55.937007870000000000
          Height = 18.897640240000000000
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '% Frete')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo28: TfrxMemoView
          Left = 1.000000000000000000
          Top = 21.039270000000000000
          Width = 1081.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Representante: [vRepresentante]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 1.000000000000000000
          Top = 2.039270000000000000
          Width = 162.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Border'#244': [vCodigoBordero]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 187.440940000000000000
          Top = 2.039270000000000000
          Width = 273.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Data Emiss'#227'o: [vDataBordero]')
          ParentFont = False
        end
      end
      object Sumario_Vendas: TfrxFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 317.480520000000000000
        Width = 1084.725110000000000000
        object Memo37: TfrxMemoView
          Left = 513.000000000000000000
          Top = 1.842300000000000000
          Width = 84.031496060000000000
          Height = 18.897640240000000000
          DataSet = frxdbREL_BORDERO_COMISSAO
          DataSetName = 'frxDBREL_BORDERO_COMISSAO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBREL_BORDERO_COMISSAO."PEV_VALOR_TOTAL">,Itens_Vendas)' +
              ']')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo38: TfrxMemoView
          Left = 657.504020000000000000
          Top = 1.842300000000000000
          Width = 84.031496060000000000
          Height = 18.897640240000000000
          DataSet = frxdbREL_BORDERO_COMISSAO
          DataSetName = 'frxDBREL_BORDERO_COMISSAO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBREL_BORDERO_COMISSAO."PEV_VALOR_DESP_FRETE">,Itens_Ve' +
              'ndas)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo39: TfrxMemoView
          Left = 743.314470000000000000
          Top = 1.842300000000000000
          Width = 84.031496060000000000
          Height = 18.897640240000000000
          DataSet = frxdbREL_BORDERO_COMISSAO
          DataSetName = 'frxDBREL_BORDERO_COMISSAO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBREL_BORDERO_COMISSAO."PEV_VALOR_TOTAL"> - <frxDBREL_B' +
              'ORDERO_COMISSAO."PEV_VALOR_DESP_FRETE">,Itens_Vendas)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo41: TfrxMemoView
          Left = 915.000000000000000000
          Top = 1.842300000000000000
          Width = 84.031496060000000000
          Height = 18.897640240000000000
          DataSet = frxdbREL_BORDERO_COMISSAO
          DataSetName = 'frxDBREL_BORDERO_COMISSAO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBREL_BORDERO_COMISSAO."PEV_VALOR_COMISSAO">,Itens_Vend' +
              'as)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo42: TfrxMemoView
          Left = 1001.000000000000000000
          Top = 1.842300000000000000
          Width = 84.031496060000000000
          Height = 18.897640240000000000
          DataSet = frxdbREL_BORDERO_COMISSAO
          DataSetName = 'frxDBREL_BORDERO_COMISSAO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBREL_BORDERO_COMISSAO."PEV_SALDO_FLEX">,Itens_Vendas)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo44: TfrxMemoView
          Left = 4.000000000000000000
          Top = 1.842300000000000000
          Width = 160.031496060000000000
          Height = 18.897640240000000000
          DataSet = frxdbREL_BORDERO_COMISSAO
          DataSetName = 'frxDBREL_BORDERO_COMISSAO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Qtde Registro(s): [COUNT(Itens_Vendas)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo45: TfrxMemoView
          Left = 404.000000000000000000
          Top = 1.842300000000000000
          Width = 109.031496060000000000
          Height = 18.897640240000000000
          DataSet = frxdbREL_BORDERO_COMISSAO
          DataSetName = 'frxDBREL_BORDERO_COMISSAO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Totalizadores:')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object Itens_Devolucao: TfrxMasterData
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 442.205010000000000000
        Width = 1084.725110000000000000
        OnBeforePrint = 'Itens_DevolucaoOnBeforePrint'
        DataSet = frxdbREL_BORDERO_COMISSAO_DEV
        DataSetName = 'frxDBREL_BORDERO_COMISSAO_DEV'
        RowCount = 0
        object mmoLinhaDev: TfrxMemoView
          Align = baClient
          Width = 1084.725110000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 1.559060000000000000
          Top = 2.000000000000000000
          Width = 68.031496060000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_BORDERO_COMISSAO
          DataSetName = 'frxDBREL_BORDERO_COMISSAO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_COMISSAO_DEV."DEV_ID"]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 213.669450000000000000
          Top = 2.000000000000000000
          Width = 367.472418980000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Memo.UTF8W = (
            
              '[frxDBREL_BORDERO_COMISSAO_DEV."DEV_CLIENTE"] - [frxDBREL_BORDER' +
              'O_COMISSAO_DEV."CLI_RSOCIAL_NOME"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo10: TfrxMemoView
          Left = 71.811070000000000000
          Top = 2.000000000000000000
          Width = 68.031496060000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_BORDERO_COMISSAO
          DataSetName = 'frxDBREL_BORDERO_COMISSAO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_COMISSAO_DEV."DEV_PEDIDO"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 582.685530000000000000
          Top = 2.000000000000000000
          Width = 57.574786060000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_BORDERO_COMISSAO
          DataSetName = 'frxDBREL_BORDERO_COMISSAO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_COMISSAO_DEV."DEV_GERAR_CREDITO"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 642.189550000000000000
          Top = 2.000000000000000000
          Width = 84.031496060000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_BORDERO_COMISSAO
          DataSetName = 'frxDBREL_BORDERO_COMISSAO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_COMISSAO_DEV."DEV_TOTAL_DEVOLUCAO"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 728.000000000000000000
          Top = 2.000000000000000000
          Width = 84.031496060000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_BORDERO_COMISSAO
          DataSetName = 'frxDBREL_BORDERO_COMISSAO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_COMISSAO_DEV."DEV_VALOR_COMISSAO"]')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          Left = 814.000000000000000000
          Top = 2.000000000000000000
          Width = 84.031496060000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_BORDERO_COMISSAO
          DataSetName = 'frxDBREL_BORDERO_COMISSAO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_COMISSAO_DEV."DEV_SALDO_FLEX"]')
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          Left = 142.000000000000000000
          Top = 2.000000000000000000
          Width = 68.031496060000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_BORDERO_COMISSAO
          DataSetName = 'frxDBREL_BORDERO_COMISSAO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_COMISSAO_DEV."DEV_DT_EMISSAO"]')
          ParentFont = False
        end
      end
      object Cabecalho_Devolucao: TfrxHeader
        FillType = ftBrush
        Height = 54.677180000000000000
        Top = 362.834880000000000000
        Width = 1084.725110000000000000
        object Memo48: TfrxMemoView
          Top = 1.039270000000000000
          Width = 1084.725110000000000000
          Height = 34.015770000000000000
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Devolu'#231#245'es')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo49: TfrxMemoView
          Left = 1.559060000000000000
          Top = 34.834570000000000000
          Width = 68.031496060000000000
          Height = 18.897640240000000000
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Devolu'#231#227'o')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo50: TfrxMemoView
          Left = 213.669450000000000000
          Top = 34.834570000000000000
          Width = 367.472418980000000000
          Height = 18.897640240000000000
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Raz'#227'o Social')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo51: TfrxMemoView
          Left = 582.685530000000000000
          Top = 34.834570000000000000
          Width = 57.574786060000000000
          Height = 18.897640240000000000
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Ger. Cre.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo52: TfrxMemoView
          Left = 642.189550000000000000
          Top = 34.834570000000000000
          Width = 84.031496060000000000
          Height = 18.897640240000000000
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Devolvido')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo53: TfrxMemoView
          Left = 71.811070000000000000
          Top = 34.834570000000000000
          Width = 68.031496060000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Num Pedido')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo54: TfrxMemoView
          Left = 728.000000000000000000
          Top = 34.834570000000000000
          Width = 84.031496060000000000
          Height = 18.897640240000000000
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Comiss'#227'o')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo57: TfrxMemoView
          Left = 814.000000000000000000
          Top = 35.212430000000000000
          Width = 84.031496060000000000
          Height = 18.897640240000000000
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Saldo Flex')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo1: TfrxMemoView
          Left = 142.000000000000000000
          Top = 34.834570000000000000
          Width = 68.031496060000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Emiss'#227'o')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object Footer1: TfrxFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 483.779840000000000000
        Width = 1084.725110000000000000
        object Memo59: TfrxMemoView
          Left = 642.189550000000000000
          Top = 1.842300000000000000
          Width = 84.031496060000000000
          Height = 18.897640240000000000
          DataSet = frxdbREL_BORDERO_COMISSAO
          DataSetName = 'frxDBREL_BORDERO_COMISSAO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBREL_BORDERO_COMISSAO_DEV."DEV_TOTAL_DEVOLUCAO">,Itens' +
              '_Devolucao)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo60: TfrxMemoView
          Left = 728.000000000000000000
          Top = 1.842300000000000000
          Width = 84.031496060000000000
          Height = 18.897640240000000000
          DataSet = frxdbREL_BORDERO_COMISSAO
          DataSetName = 'frxDBREL_BORDERO_COMISSAO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBREL_BORDERO_COMISSAO_DEV."DEV_VALOR_COMISSAO">,Itens_' +
              'Devolucao)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo63: TfrxMemoView
          Left = 814.000000000000000000
          Top = 1.842300000000000000
          Width = 84.031496060000000000
          Height = 18.897640240000000000
          DataSet = frxdbREL_BORDERO_COMISSAO
          DataSetName = 'frxDBREL_BORDERO_COMISSAO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBREL_BORDERO_COMISSAO_DEV."DEV_SALDO_FLEX">,Itens_Devo' +
              'lucao)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo64: TfrxMemoView
          Left = 4.000000000000000000
          Top = 1.842300000000000000
          Width = 160.031496060000000000
          Height = 18.897640240000000000
          DataSet = frxdbREL_BORDERO_COMISSAO
          DataSetName = 'frxDBREL_BORDERO_COMISSAO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Qtde Registro(s): [COUNT(Itens_Devolucao)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo65: TfrxMemoView
          Left = 531.228820000000000000
          Top = 1.842300000000000000
          Width = 109.031496060000000000
          Height = 18.897640240000000000
          DataSet = frxdbREL_BORDERO_COMISSAO
          DataSetName = 'frxDBREL_BORDERO_COMISSAO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Totalizadores:')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        Height = 163.677180000000000000
        Top = 566.929500000000000000
        Width = 1084.725110000000000000
        object Memo40: TfrxMemoView
          Left = 18.000000000000000000
          Top = 41.393320000000000000
          Width = 204.795300000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Fill.BackColor = 15461355
          HAlign = haCenter
          Memo.UTF8W = (
            'Vendas')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo43: TfrxMemoView
          Left = 108.504020000000000000
          Top = 64.393320000000000000
          Width = 114.086580000000000000
          Height = 22.677180000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_RESUMO."BDC_TOTAL_VENDAS"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo55: TfrxMemoView
          Left = 108.504020000000000000
          Top = 87.393320000000000000
          Width = 114.086580000000000000
          Height = 22.677180000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_RESUMO."BDC_TOTAL_COMISSAO"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo56: TfrxMemoView
          Left = 108.504020000000000000
          Top = 110.393320000000000000
          Width = 114.086580000000000000
          Height = 22.677180000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_RESUMO."BDC_SALDO_FLEX"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo58: TfrxMemoView
          Left = 108.504020000000000000
          Top = 133.393320000000000000
          Width = 114.086580000000000000
          Height = 22.677180000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_RESUMO."BDC_DESP_FRETE"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo61: TfrxMemoView
          Left = 18.000000000000000000
          Top = 64.393320000000000000
          Width = 91.409400000000000000
          Height = 22.677180000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Total:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo62: TfrxMemoView
          Left = 18.000000000000000000
          Top = 87.393320000000000000
          Width = 91.409400000000000000
          Height = 22.677180000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Comiss'#227'o:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo66: TfrxMemoView
          Left = 18.000000000000000000
          Top = 110.393320000000000000
          Width = 91.409400000000000000
          Height = 22.677180000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            'Saldo Flex:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo67: TfrxMemoView
          Left = 18.000000000000000000
          Top = 133.393320000000000000
          Width = 91.409400000000000000
          Height = 22.677180000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            'Desp. Frete:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo68: TfrxMemoView
          Left = 229.000000000000000000
          Top = 41.393320000000000000
          Width = 204.795300000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Fill.BackColor = 15461355
          HAlign = haCenter
          Memo.UTF8W = (
            'Devolu'#231#245'es')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo69: TfrxMemoView
          Left = 319.708720000000000000
          Top = 64.393320000000000000
          Width = 114.086580000000000000
          Height = 22.677180000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_RESUMO."BDC_TOTAL_DEVOLUCAO"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo70: TfrxMemoView
          Left = 319.708720000000000000
          Top = 87.393320000000000000
          Width = 114.086580000000000000
          Height = 22.677180000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_RESUMO."BDC_COMISSAO_DEV"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo71: TfrxMemoView
          Left = 319.708720000000000000
          Top = 110.393320000000000000
          Width = 114.086580000000000000
          Height = 22.677180000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_RESUMO."BDC_SALDO_FLEX_DEV"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo73: TfrxMemoView
          Left = 229.000000000000000000
          Top = 64.393320000000000000
          Width = 91.409400000000000000
          Height = 22.677180000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Total:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo74: TfrxMemoView
          Left = 229.000000000000000000
          Top = 87.393320000000000000
          Width = 91.409400000000000000
          Height = 22.677180000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Comiss'#227'o:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo75: TfrxMemoView
          Left = 229.000000000000000000
          Top = 110.393320000000000000
          Width = 91.409400000000000000
          Height = 22.677180000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            'Saldo Flex:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo77: TfrxMemoView
          Left = 440.000000000000000000
          Top = 41.393320000000000000
          Width = 204.795300000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Fill.BackColor = 15461355
          HAlign = haCenter
          Memo.UTF8W = (
            'Comiss'#227'o')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo78: TfrxMemoView
          Left = 530.708720000000000000
          Top = 64.393320000000000000
          Width = 114.086580000000000000
          Height = 22.677180000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_RESUMO."BDC_BC_COMISSAO"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo79: TfrxMemoView
          Left = 530.708720000000000000
          Top = 87.393320000000000000
          Width = 114.086580000000000000
          Height = 22.677180000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_RESUMO."BDC_COMISSAO"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo80: TfrxMemoView
          Left = 530.708720000000000000
          Top = 110.393320000000000000
          Width = 114.086580000000000000
          Height = 22.677180000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_RESUMO."BDC_VALOR_COMISSAO"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo82: TfrxMemoView
          Left = 440.000000000000000000
          Top = 64.393320000000000000
          Width = 91.409400000000000000
          Height = 22.677180000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Base:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo83: TfrxMemoView
          Left = 440.000000000000000000
          Top = 87.393320000000000000
          Width = 91.409400000000000000
          Height = 22.677180000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            '% Comiss'#227'o:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo84: TfrxMemoView
          Left = 440.000000000000000000
          Top = 110.393320000000000000
          Width = 91.409400000000000000
          Height = 22.677180000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Comiss'#227'o:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo86: TfrxMemoView
          Left = 651.000000000000000000
          Top = 41.393320000000000000
          Width = 204.795300000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Fill.BackColor = 15461355
          HAlign = haCenter
          Memo.UTF8W = (
            'Saldo Flex')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo87: TfrxMemoView
          Left = 741.708720000000000000
          Top = 64.393320000000000000
          Width = 114.086580000000000000
          Height = 22.677180000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_RESUMO."BDC_SALDO_FLEX"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo88: TfrxMemoView
          Left = 741.708720000000000000
          Top = 87.393320000000000000
          Width = 114.086580000000000000
          Height = 22.677180000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_RESUMO."BDC_PERC_SALDO_FLEX"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo89: TfrxMemoView
          Left = 741.708720000000000000
          Top = 110.393320000000000000
          Width = 114.086580000000000000
          Height = 22.677180000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_RESUMO."BDC_SALDO_FLEX_COMISSAO"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo91: TfrxMemoView
          Left = 651.000000000000000000
          Top = 64.393320000000000000
          Width = 91.409400000000000000
          Height = 22.677180000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Total:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo92: TfrxMemoView
          Left = 651.000000000000000000
          Top = 87.393320000000000000
          Width = 91.409400000000000000
          Height = 22.677180000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            'Aplicar %:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo93: TfrxMemoView
          Left = 651.000000000000000000
          Top = 110.393320000000000000
          Width = 91.409400000000000000
          Height = 22.677180000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Aplicar:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo72: TfrxMemoView
          Left = 862.000000000000000000
          Top = 41.393320000000000000
          Width = 204.795300000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Fill.BackColor = 15461355
          HAlign = haCenter
          Memo.UTF8W = (
            'Outros')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo76: TfrxMemoView
          Left = 952.708720000000000000
          Top = 64.393320000000000000
          Width = 114.086580000000000000
          Height = 22.677180000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_RESUMO."BDC_VALOR_ACRESCIMO"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo95: TfrxMemoView
          Left = 952.708720000000000000
          Top = 87.393320000000000000
          Width = 114.086580000000000000
          Height = 22.677180000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_RESUMO."BDC_VALOR_DESCONTO"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo96: TfrxMemoView
          Left = 862.000000000000000000
          Top = 133.393320000000000000
          Width = 204.795300000000000000
          Height = 22.677180000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Fill.BackColor = 14277119
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_RESUMO."BDC_TOTAL_COMISSAO"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo98: TfrxMemoView
          Left = 862.000000000000000000
          Top = 64.393320000000000000
          Width = 91.409400000000000000
          Height = 22.677180000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Acr'#233'scimo:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo99: TfrxMemoView
          Left = 862.000000000000000000
          Top = 87.393320000000000000
          Width = 91.409400000000000000
          Height = 22.677180000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Desconto:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo100: TfrxMemoView
          Left = 862.000000000000000000
          Top = 110.393320000000000000
          Width = 204.795300000000000000
          Height = 22.677180000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Fill.BackColor = 15461355
          HAlign = haCenter
          Memo.UTF8W = (
            'Valor '#224' pagar comiss'#227'o')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo81: TfrxMemoView
          Top = 2.070500000000000000
          Width = 1084.725110000000000000
          Height = 34.015770000000000000
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Resumo')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
  object frxdbREL_BORDERO_RESUMO: TfrxDBDataset
    UserName = 'frxDBREL_BORDERO_RESUMO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'BDC_EMPRESA=BDC_EMPRESA'
      'BDC_ID=BDC_ID'
      'BDC_VENDEDOR=BDC_VENDEDOR'
      'BDC_STATUS=BDC_STATUS'
      'BDC_DESCRICAO=BDC_DESCRICAO'
      'BDC_DT_INICIAL=BDC_DT_INICIAL'
      'BDC_DT_FINAL=BDC_DT_FINAL'
      'BDC_DT_LANCAMENTO=BDC_DT_LANCAMENTO'
      'BDC_DT_EMISSAO=BDC_DT_EMISSAO'
      'BDC_TOTAL_VENDAS=BDC_TOTAL_VENDAS'
      'BDC_TOTAL_DEVOLUCAO=BDC_TOTAL_DEVOLUCAO'
      'BDC_BC_COMISSAO=BDC_BC_COMISSAO'
      'BDC_TOTAL_COMISSAO=BDC_TOTAL_COMISSAO'
      'BDC_COMISSAO=BDC_COMISSAO'
      'BDC_SALDO_FLEX=BDC_SALDO_FLEX'
      'BDC_VALOR_DESCONTO=BDC_VALOR_DESCONTO'
      'BDC_VALOR_ACRESCIMO=BDC_VALOR_ACRESCIMO'
      'BDC_VALOR_META=BDC_VALOR_META'
      'VDR_RSOCIAL_NOME=VDR_RSOCIAL_NOME'
      'VDR_FANTASIA_APELIDO=VDR_FANTASIA_APELIDO'
      'BDC_VALOR_COMISSAO=BDC_VALOR_COMISSAO'
      'BDC_PERC_SALDO_FLEX=BDC_PERC_SALDO_FLEX'
      'BDC_DESCONTO=BDC_DESCONTO'
      'BDC_ACRESCIMO=BDC_ACRESCIMO'
      'BDC_SALDO_FLEX_COMISSAO=BDC_SALDO_FLEX_COMISSAO'
      'BDC_DESP_FRETE=BDC_DESP_FRETE'
      'BDC_COMISSAO_DEV=BDC_COMISSAO_DEV'
      'BDC_SALDO_FLEX_DEV=BDC_SALDO_FLEX_DEV')
    DataSource = dsLISTA_BORDERO_COMISSAO
    BCDToCurrency = False
    Left = 478
    Top = 88
  end
end
