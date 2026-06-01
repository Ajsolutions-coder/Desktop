object DMBorderoPagamento: TDMBorderoPagamento
  Height = 564
  Width = 1052
  object fdtrnsBorderoPagamento: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 40
  end
  object fdqryLISTA_BORDERO_PAG: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoPagamento
    SQL.Strings = (
      'select '
      '    bg.bdp_empresa,'
      '    bg.bdp_id,'
      '    bg.bdp_fechamento,'
      '    bg.bdp_fornecedor,'
      '    bg.bdp_dt_lancamento,'
      '    bg.bdp_dt_emissao,'
      '    bg.bdp_qtde_cheque_emitido,'
      '    bg.bdp_valor_cheque_emitido,'
      '    bg.bdp_quantidade_pagamento,'
      '    bg.bdp_valor_pagamento,'
      '    bg.bdp_quantidade_credito,'
      '    bg.bdp_valor_credito,'
      '    bg.bdp_quantidade_juros,'
      '    bg.bdp_valor_juros,'
      '    bg.bdp_valor_mov_bancaria,'
      '    bg.bdp_valor_total_pagar,'
      '    bg.bdp_valor_pago_dinheiro,'
      '    bg.bdp_valor_pago_cartao,'
      '    bg.bdp_qtde_cheque_rec,'
      '    bg.bdp_valor_pago_cheque_rec,'
      '    bg.bdp_valor_pago_total,'
      '    bg.bdp_usuario,'
      '    bg.bdp_status,'
      '    tb_fornecedor.for_rsocial_nome,'
      '    (select sum(coalesce(pg.pag_valor_desconto, 0))'
      '     from tb_bordero_pagamento_item bgi'
      
        '        left outer join tb_pagamento pg on (bgi.bpi_empresa = pg' +
        '.pag_empresa) and (bgi.bpi_pagamento = pg.pag_id)'
      '     where'
      '         (bgi.bpi_empresa = bg.bdp_empresa)'
      '       and'
      
        '         (bgi.bpi_bordero_pagamento = bg.bdp_id)) as bdp_valor_d' +
        'esconto'
      'from tb_bordero_pagamento bg'
      
        '   left outer join tb_fornecedor on (bg.bdp_empresa = tb_fornece' +
        'dor.for_empresa) and (bg.bdp_fornecedor = tb_fornecedor.for_id)'
      'where '
      '   ('
      '      (bg.bdp_empresa = :bdp_empresa)'
      '   and '
      '      (bg.bdp_dt_emissao = :bdp_dt_emissao)'
      '   )'
      'order by bg.bdp_id desc')
    Left = 80
    Top = 87
    ParamData = <
      item
        Name = 'BDP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BDP_DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_BORDERO_PAGBDP_EMPRESA: TIntegerField
      FieldName = 'BDP_EMPRESA'
      Origin = 'BDP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_PAGBDP_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'BDP_STATUS'
      Origin = 'BDP_STATUS'
      Size = 1
    end
    object fdqryLISTA_BORDERO_PAGBDP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'BDP_ID'
      Origin = 'BDP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_PAGBDP_FORNECEDOR: TIntegerField
      DisplayLabel = 'C'#243'd. Forn.'
      FieldName = 'BDP_FORNECEDOR'
      Origin = 'BDP_FORNECEDOR'
    end
    object fdqryLISTA_BORDERO_PAGBDP_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Date e Hora Lan'#231'amento'
      FieldName = 'BDP_DT_LANCAMENTO'
      Origin = 'BDP_DT_LANCAMENTO'
    end
    object fdqryLISTA_BORDERO_PAGBDP_DT_EMISSAO: TDateField
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'BDP_DT_EMISSAO'
      Origin = 'BDP_DT_EMISSAO'
    end
    object fdqryLISTA_BORDERO_PAGBDP_QTDE_CHEQUE_EMITIDO: TIntegerField
      DisplayLabel = 'Qtde. Cheque Pr'#243'prio'
      FieldName = 'BDP_QTDE_CHEQUE_EMITIDO'
      Origin = 'BDP_QTDE_CHEQUE_EMITIDO'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_BORDERO_PAGBDP_VALOR_CHEQUE_EMITIDO: TBCDField
      DisplayLabel = 'Valor Cheque Pr'#243'prio'
      FieldName = 'BDP_VALOR_CHEQUE_EMITIDO'
      Origin = 'BDP_VALOR_CHEQUE_EMITIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_PAGBDP_QUANTIDADE_PAGAMENTO: TIntegerField
      FieldName = 'BDP_QUANTIDADE_PAGAMENTO'
      Origin = 'BDP_QUANTIDADE_PAGAMENTO'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_BORDERO_PAGBDP_VALOR_PAGAMENTO: TBCDField
      DisplayLabel = 'Valor Pagamentos'
      FieldName = 'BDP_VALOR_PAGAMENTO'
      Origin = 'BDP_VALOR_PAGAMENTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_PAGBDP_QUANTIDADE_CREDITO: TIntegerField
      FieldName = 'BDP_QUANTIDADE_CREDITO'
      Origin = 'BDP_QUANTIDADE_CREDITO'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_BORDERO_PAGBDP_VALOR_CREDITO: TBCDField
      DisplayLabel = 'Valor Cr'#233'dito'
      FieldName = 'BDP_VALOR_CREDITO'
      Origin = 'BDP_VALOR_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_PAGBDP_QUANTIDADE_JUROS: TIntegerField
      FieldName = 'BDP_QUANTIDADE_JUROS'
      Origin = 'BDP_QUANTIDADE_JUROS'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_BORDERO_PAGBDP_VALOR_JUROS: TBCDField
      DisplayLabel = 'Valor Juros'
      FieldName = 'BDP_VALOR_JUROS'
      Origin = 'BDP_VALOR_JUROS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_PAGBDP_VALOR_TOTAL_PAGAR: TBCDField
      DisplayLabel = 'Total '#224' Pagar'
      FieldName = 'BDP_VALOR_TOTAL_PAGAR'
      Origin = 'BDP_VALOR_TOTAL_PAGAR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_PAGBDP_VALOR_PAGO_DINHEIRO: TBCDField
      DisplayLabel = 'Valor Dinheiro'
      FieldName = 'BDP_VALOR_PAGO_DINHEIRO'
      Origin = 'BDP_VALOR_PAGO_DINHEIRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_PAGBDP_QTDE_CHEQUE_REC: TIntegerField
      FieldName = 'BDP_QTDE_CHEQUE_REC'
      Origin = 'BDP_QTDE_CHEQUE_REC'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_BORDERO_PAGBDP_VALOR_PAGO_CHEQUE_REC: TBCDField
      DisplayLabel = 'Valor Cheque Terceiros'
      FieldName = 'BDP_VALOR_PAGO_CHEQUE_REC'
      Origin = 'BDP_VALOR_PAGO_CHEQUE_REC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_PAGBDP_VALOR_PAGO_TOTAL: TBCDField
      DisplayLabel = 'Total Pago'
      FieldName = 'BDP_VALOR_PAGO_TOTAL'
      Origin = 'BDP_VALOR_PAGO_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_PAGBDP_USUARIO: TIntegerField
      FieldName = 'BDP_USUARIO'
      Origin = 'BDP_USUARIO'
    end
    object fdqryLISTA_BORDERO_PAGFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_BORDERO_PAGBDP_VALOR_PAGO_CARTAO: TBCDField
      DisplayLabel = 'Valor Cart'#227'o'
      FieldName = 'BDP_VALOR_PAGO_CARTAO'
      Origin = 'BDP_VALOR_PAGO_CARTAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_PAGBDP_VALOR_MOV_BANCARIA: TBCDField
      DisplayLabel = 'Mov. Banc'#225'ria'
      FieldName = 'BDP_VALOR_MOV_BANCARIA'
      Origin = 'BDP_VALOR_MOV_BANCARIA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_PAGBDP_FECHAMENTO: TIntegerField
      DisplayLabel = 'Fechamento'
      FieldName = 'BDP_FECHAMENTO'
      Origin = 'BDP_FECHAMENTO'
    end
    object fdqryLISTA_BORDERO_PAGBDP_VALOR_DESCONTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Desconto'
      FieldName = 'BDP_VALOR_DESCONTO'
      Origin = 'BDP_VALOR_DESCONTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object fdqryTB_BORDERO_PAG: TFDQuery
    OnCalcFields = fdqryTB_BORDERO_PAGCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoPagamento
    SQL.Strings = (
      'select *'
      'from tb_bordero_pagamento'
      'where '
      '   ('
      '      (tb_bordero_pagamento.bdp_empresa = :bdp_empresa)'
      '   and '
      '      (tb_bordero_pagamento.bdp_id = :bdp_id)'
      '   )'
      'order by tb_bordero_pagamento.bdp_id desc')
    Left = 280
    Top = 87
    ParamData = <
      item
        Name = 'BDP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BDP_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_BORDERO_PAGBDP_EMPRESA: TIntegerField
      FieldName = 'BDP_EMPRESA'
      Origin = 'BDP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BORDERO_PAGBDP_ID: TIntegerField
      FieldName = 'BDP_ID'
      Origin = 'BDP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BORDERO_PAGBDP_FORNECEDOR: TIntegerField
      FieldName = 'BDP_FORNECEDOR'
      Origin = 'BDP_FORNECEDOR'
    end
    object fdqryTB_BORDERO_PAGBDP_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'BDP_DT_LANCAMENTO'
      Origin = 'BDP_DT_LANCAMENTO'
    end
    object fdqryTB_BORDERO_PAGBDP_DT_EMISSAO: TDateField
      DisplayLabel = 'Data Pagamento'
      FieldName = 'BDP_DT_EMISSAO'
      Origin = 'BDP_DT_EMISSAO'
    end
    object fdqryTB_BORDERO_PAGBDP_QTDE_CHEQUE_EMITIDO: TIntegerField
      FieldName = 'BDP_QTDE_CHEQUE_EMITIDO'
      Origin = 'BDP_QTDE_CHEQUE_EMITIDO'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_BORDERO_PAGBDP_VALOR_CHEQUE_EMITIDO: TBCDField
      FieldName = 'BDP_VALOR_CHEQUE_EMITIDO'
      Origin = 'BDP_VALOR_CHEQUE_EMITIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_PAGBDP_QUANTIDADE_PAGAMENTO: TIntegerField
      FieldName = 'BDP_QUANTIDADE_PAGAMENTO'
      Origin = 'BDP_QUANTIDADE_PAGAMENTO'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_BORDERO_PAGBDP_VALOR_PAGAMENTO: TBCDField
      FieldName = 'BDP_VALOR_PAGAMENTO'
      Origin = 'BDP_VALOR_PAGAMENTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_PAGBDP_QUANTIDADE_CREDITO: TIntegerField
      FieldName = 'BDP_QUANTIDADE_CREDITO'
      Origin = 'BDP_QUANTIDADE_CREDITO'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_BORDERO_PAGBDP_VALOR_CREDITO: TBCDField
      FieldName = 'BDP_VALOR_CREDITO'
      Origin = 'BDP_VALOR_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_PAGBDP_QUANTIDADE_JUROS: TIntegerField
      FieldName = 'BDP_QUANTIDADE_JUROS'
      Origin = 'BDP_QUANTIDADE_JUROS'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_BORDERO_PAGBDP_VALOR_JUROS: TBCDField
      FieldName = 'BDP_VALOR_JUROS'
      Origin = 'BDP_VALOR_JUROS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_PAGBDP_VALOR_TOTAL_PAGAR: TBCDField
      FieldName = 'BDP_VALOR_TOTAL_PAGAR'
      Origin = 'BDP_VALOR_TOTAL_PAGAR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_PAGBDP_VALOR_PAGO_DINHEIRO: TBCDField
      FieldName = 'BDP_VALOR_PAGO_DINHEIRO'
      Origin = 'BDP_VALOR_PAGO_DINHEIRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_PAGBDP_VALOR_PAGO_CARTAO: TBCDField
      FieldName = 'BDP_VALOR_PAGO_CARTAO'
      Origin = 'BDP_VALOR_PAGO_CARTAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_PAGBDP_QTDE_CHEQUE_REC: TIntegerField
      FieldName = 'BDP_QTDE_CHEQUE_REC'
      Origin = 'BDP_QTDE_CHEQUE_REC'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_BORDERO_PAGBDP_VALOR_PAGO_CHEQUE_REC: TBCDField
      FieldName = 'BDP_VALOR_PAGO_CHEQUE_REC'
      Origin = 'BDP_VALOR_PAGO_CHEQUE_REC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_PAGBDP_VALOR_PAGO_TOTAL: TBCDField
      FieldName = 'BDP_VALOR_PAGO_TOTAL'
      Origin = 'BDP_VALOR_PAGO_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_PAGBDP_USUARIO: TIntegerField
      FieldName = 'BDP_USUARIO'
      Origin = 'BDP_USUARIO'
    end
    object fdqryTB_BORDERO_PAGBDP_STATUS: TStringField
      FieldName = 'BDP_STATUS'
      Origin = 'BDP_STATUS'
      Size = 1
    end
    object fdqryTB_BORDERO_PAGFC_QTDE_PAGAMENTO: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'FC_QTDE_PAGAMENTO'
      DisplayFormat = ',0'
      EditFormat = ',0'
      Calculated = True
    end
    object fdqryTB_BORDERO_PAGFC_VALOR_PAGAMENTO: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_PAGAMENTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_BORDERO_PAGFC_QTDE_CREDITO: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'FC_QTDE_CREDITO'
      DisplayFormat = ',0'
      EditFormat = ',0'
      Calculated = True
    end
    object fdqryTB_BORDERO_PAGFC_VALOR_CREDITO: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_BORDERO_PAGFC_QTDE_JUROS: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'FC_QTDE_JUROS'
      DisplayFormat = ',0'
      EditFormat = ',0'
      Calculated = True
    end
    object fdqryTB_BORDERO_PAGFC_VALOR_JUROS: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_JUROS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_BORDERO_PAGFC_QTDE_CHEQUE_REC: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'FC_QTDE_CHEQUE_REC'
      DisplayFormat = ',0'
      EditFormat = ',0'
      Calculated = True
    end
    object fdqryTB_BORDERO_PAGFC_VALOR_CHEQUE_REC: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_CHEQUE_REC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_BORDERO_PAGFC_QTDE_CHEQUE_EMI: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'FC_QTDE_CHEQUE_EMI'
      DisplayFormat = ',0'
      EditFormat = ',0'
      Calculated = True
    end
    object fdqryTB_BORDERO_PAGFC_VALOR_CHEQUE_EMI: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_CHEQUE_EMI'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_BORDERO_PAGFC_TOTAL_PAGO: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_PAGO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_BORDERO_PAGFC_TOTAL_DIFERENCA: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_DIFERENCA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_BORDERO_PAGFC_TOTAL_PAGAR: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_PAGAR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_BORDERO_PAGFC_TOTAL_CHEQUE: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_BORDERO_PAGFC_VALOR_MOV_BANCARIA: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_MOV_BANCARIA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_BORDERO_PAGBDP_VALOR_MOV_BANCARIA: TBCDField
      FieldName = 'BDP_VALOR_MOV_BANCARIA'
      Origin = 'BDP_VALOR_MOV_BANCARIA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_PAGBDP_CAIXA: TIntegerField
      DisplayLabel = 'Caixa'
      FieldName = 'BDP_CAIXA'
      Origin = 'BDP_CAIXA'
    end
    object fdqryTB_BORDERO_PAGBDP_CONTA: TIntegerField
      DisplayLabel = 'Conta'
      FieldName = 'BDP_CONTA'
      Origin = 'BDP_CONTA'
    end
    object fdqryTB_BORDERO_PAGFC_TOTAL_DESCONTO: TCurrencyField
      DisplayLabel = 'Total Desconto'
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_BORDERO_PAGFC_VALOR_JUROS_PAG: TCurrencyField
      DisplayLabel = 'Valor Juros'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_JUROS_PAG'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_BORDERO_PAGFC_VALOR_DESCONTO_RECEBIDO: TCurrencyField
      DisplayWidth = 10
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_DESCONTO_RECEBIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_BORDERO_PAGBDP_ECF: TIntegerField
      FieldName = 'BDP_ECF'
      Origin = 'BDP_ECF'
    end
    object fdqryTB_BORDERO_PAGBDP_VALOR_PAGO_CARTAO_DEB: TBCDField
      FieldName = 'BDP_VALOR_PAGO_CARTAO_DEB'
      Origin = 'BDP_VALOR_PAGO_CARTAO_DEB'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_PAGBDP_FECHAMENTO: TIntegerField
      FieldName = 'BDP_FECHAMENTO'
      Origin = 'BDP_FECHAMENTO'
    end
    object fdqryTB_BORDERO_PAGBDP_ECF_FECHAMENTO: TIntegerField
      FieldName = 'BDP_ECF_FECHAMENTO'
      Origin = 'BDP_ECF_FECHAMENTO'
    end
    object fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_DINHEIRO: TBCDField
      FieldName = 'BDP_PAG_PLANO_CONTAS_DINHEIRO'
      Origin = 'BDP_PAG_PLANO_CONTAS_DINHEIRO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_CHEQUE: TIntegerField
      FieldName = 'BDP_PAG_PLANO_CONTAS_CHEQUE'
      Origin = 'BDP_PAG_PLANO_CONTAS_CHEQUE'
    end
    object fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_TRANSF: TBCDField
      FieldName = 'BDP_PAG_PLANO_CONTAS_TRANSF'
      Origin = 'BDP_PAG_PLANO_CONTAS_TRANSF'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_CARTAO: TIntegerField
      FieldName = 'BDP_PAG_PLANO_CONTAS_CARTAO'
      Origin = 'BDP_PAG_PLANO_CONTAS_CARTAO'
    end
    object fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_CARTAO_DEB: TIntegerField
      FieldName = 'BDP_PAG_PLANO_CONTAS_CARTAO_DEB'
      Origin = 'BDP_PAG_PLANO_CONTAS_CARTAO_DEB'
    end
  end
  object dsLISTA_BORDERO_PAG: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_BORDERO_PAG
    Left = 80
    Top = 134
  end
  object dsTB_BORDERO_PAG: TDataSource
    DataSet = fdqryTB_BORDERO_PAG
    Left = 280
    Top = 134
  end
  object fdqryLISTA_BORDERO_PAG_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoPagamento
    SQL.Strings = (
      'select '
      '    tb_bordero_pagamento_item.bpi_empresa,'
      '    tb_bordero_pagamento_item.bpi_bordero_pagamento,'
      '    tb_bordero_pagamento_item.bpi_sequencial,'
      '    tb_bordero_pagamento_item.bpi_pagamento,'
      '    tb_bordero_pagamento_item.bpi_valor_aberto,'
      '    tb_bordero_pagamento_item.bpi_valor_pago,'
      '    tb_pagamento.pag_tipo,'
      '    tb_pagamento.pag_status,'
      '    tb_pagamento.pag_documento,'
      
        '    (tb_pagamento.pag_parcela || '#39'/'#39' || tb_pagamento.pag_nr_parc' +
        'elas) as pag_parcela,'
      '    tb_pagamento.pag_dt_emissao,'
      '    tb_pagamento.pag_dt_vencimento,'
      '    coalesce(tb_pagamento.pag_valor, 0) as VALOR_DOCUMENTO,'
      
        '    coalesce(tb_pagamento.pag_valor_desconto, 0) as pag_valor_de' +
        'sconto, '
      
        '    coalesce(tb_pagamento.pag_valor_acrescimo, 0) as pag_valor_a' +
        'crescimo'
      'from tb_bordero_pagamento_item'
      
        '   left outer join tb_pagamento on (tb_bordero_pagamento_item.bp' +
        'i_empresa = tb_pagamento.pag_empresa) and (tb_bordero_pagamento_' +
        'item.bpi_pagamento = tb_pagamento.pag_id)'
      'where '
      '   ('
      '      (tb_bordero_pagamento_item.bpi_empresa = :bpi_empresa)'
      '   and '
      
        '      (tb_bordero_pagamento_item.bpi_bordero_pagamento = :bpi_bo' +
        'rdero_pagamento)'
      '   )'
      'order by tb_bordero_pagamento_item.bpi_sequencial')
    Left = 80
    Top = 181
    ParamData = <
      item
        Name = 'BPI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BPI_BORDERO_PAGAMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_BORDERO_PAG_ITEMBPI_EMPRESA: TIntegerField
      FieldName = 'BPI_EMPRESA'
      Origin = 'BPI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_PAG_ITEMBPI_BORDERO_PAGAMENTO: TIntegerField
      FieldName = 'BPI_BORDERO_PAGAMENTO'
      Origin = 'BPI_BORDERO_PAGAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_PAG_ITEMBPI_SEQUENCIAL: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'BPI_SEQUENCIAL'
      Origin = 'BPI_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_PAG_ITEMBPI_PAGAMENTO: TIntegerField
      DisplayLabel = 'C'#243'digo Pag.'
      FieldName = 'BPI_PAGAMENTO'
      Origin = 'BPI_PAGAMENTO'
    end
    object fdqryLISTA_BORDERO_PAG_ITEMBPI_VALOR_ABERTO: TBCDField
      DisplayLabel = 'Valor Aberto'
      DisplayWidth = 19
      FieldName = 'BPI_VALOR_ABERTO'
      Origin = 'BPI_VALOR_ABERTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_PAG_ITEMBPI_VALOR_PAGO: TBCDField
      DisplayLabel = 'Valor Pago'
      FieldName = 'BPI_VALOR_PAGO'
      Origin = 'BPI_VALOR_PAGO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_PAG_ITEMPAG_TIPO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo'
      FieldName = 'PAG_TIPO'
      Origin = 'PAG_TIPO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_BORDERO_PAG_ITEMPAG_STATUS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status'
      FieldName = 'PAG_STATUS'
      Origin = 'PAG_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_BORDERO_PAG_ITEMPAG_DOCUMENTO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Documento'
      FieldName = 'PAG_DOCUMENTO'
      Origin = 'PAG_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_PAG_ITEMPAG_DT_EMISSAO: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'PAG_DT_EMISSAO'
      Origin = 'PAG_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_PAG_ITEMPAG_DT_VENCIMENTO: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Data Vencimento'
      FieldName = 'PAG_DT_VENCIMENTO'
      Origin = 'PAG_DT_VENCIMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_PAG_ITEMVALOR_DOCUMENTO: TBCDField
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
    object fdqryLISTA_BORDERO_PAG_ITEMPAG_VALOR_DESCONTO: TBCDField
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
    object fdqryLISTA_BORDERO_PAG_ITEMPAG_VALOR_ACRESCIMO: TBCDField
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
    object fdqryLISTA_BORDERO_PAG_ITEMPAG_PARCELA: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Parcela'
      FieldName = 'PAG_PARCELA'
      Origin = 'PAG_PARCELA'
      ProviderFlags = []
      ReadOnly = True
      Size = 23
    end
  end
  object dsLISTA_BORDERO_PAG_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_BORDERO_PAG_ITEM
    Left = 80
    Top = 228
  end
  object fdqryLISTA_BORDERO_PAG_CHEQUE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoPagamento
    SQL.Strings = (
      'select '
      '    tb_bordero_pagamento_cheque.bpic_empresa,'
      '    tb_bordero_pagamento_cheque.bpic_bordero_pagamento,'
      '    tb_bordero_pagamento_cheque.bpic_sequencial,'
      '    tb_bordero_pagamento_cheque.bpic_cheque_recebido,'
      '    tb_cheque_recebido.chr_id,'
      '    tb_cheque_recebido.chr_status,'
      '    tb_cheque_recebido.chr_situacao,'
      '    tb_cheque_recebido.chr_cliente,'
      '    tb_cheque_recebido.chr_numero_cheque,'
      '    tb_cheque_recebido.chr_numero_agencia,'
      '    tb_cheque_recebido.chr_numero_conta,'
      '    tb_cheque_recebido.chr_banco,'
      '    tb_cheque_recebido.chr_valor_cheque,'
      '    tb_cheque_recebido.chr_dt_emissao,'
      '    tb_cheque_recebido.chr_dt_vencimento,'
      '    tb_cheque_recebido.chr_caixa,'
      '    tb_banco.bco_nome_banco,'
      '    tb_cliente.cli_rsocial_nome'
      'from tb_bordero_pagamento_cheque'
      
        '   left outer join tb_cheque_recebido on (tb_bordero_pagamento_c' +
        'heque.bpic_empresa = tb_cheque_recebido.chr_empresa) and (tb_bor' +
        'dero_pagamento_cheque.bpic_cheque_recebido = tb_cheque_recebido.' +
        'chr_id)'
      
        '   left outer join tb_cliente on (tb_cheque_recebido.chr_empresa' +
        ' = tb_cliente.cli_empresa) and (tb_cheque_recebido.chr_cliente =' +
        ' tb_cliente.cli_id)'
      
        '   left outer join tb_banco on (tb_cheque_recebido.chr_banco = t' +
        'b_banco.bco_codigo_banco)'
      'where '
      '   ('
      '      (tb_bordero_pagamento_cheque.bpic_empresa = :bpic_empresa)'
      '   and '
      
        '      (tb_bordero_pagamento_cheque.bpic_bordero_pagamento = :bpi' +
        'c_bordero_pagamento)'
      '   )'
      'order by tb_bordero_pagamento_cheque.bpic_sequencial')
    Left = 280
    Top = 181
    ParamData = <
      item
        Name = 'BPIC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BPIC_BORDERO_PAGAMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_BORDERO_PAG_CHEQUEBPIC_EMPRESA: TIntegerField
      FieldName = 'BPIC_EMPRESA'
      Origin = 'BPIC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_PAG_CHEQUEBPIC_BORDERO_PAGAMENTO: TIntegerField
      FieldName = 'BPIC_BORDERO_PAGAMENTO'
      Origin = 'BPIC_BORDERO_PAGAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_PAG_CHEQUEBPIC_SEQUENCIAL: TIntegerField
      FieldName = 'BPIC_SEQUENCIAL'
      Origin = 'BPIC_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_PAG_CHEQUEBPIC_CHEQUE_RECEBIDO: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'BPIC_CHEQUE_RECEBIDO'
      Origin = 'BPIC_CHEQUE_RECEBIDO'
    end
    object fdqryLISTA_BORDERO_PAG_CHEQUECHR_ID: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CHR_ID'
      Origin = 'CHR_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_PAG_CHEQUECHR_STATUS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status'
      FieldName = 'CHR_STATUS'
      Origin = 'CHR_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_BORDERO_PAG_CHEQUECHR_SITUACAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Situa'#231#227'o'
      FieldName = 'CHR_SITUACAO'
      Origin = 'CHR_SITUACAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_BORDERO_PAG_CHEQUECHR_NUMERO_CHEQUE: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'N'#250'mero Cheque'
      FieldName = 'CHR_NUMERO_CHEQUE'
      Origin = 'CHR_NUMERO_CHEQUE'
      ProviderFlags = []
      ReadOnly = True
      Size = 15
    end
    object fdqryLISTA_BORDERO_PAG_CHEQUECHR_NUMERO_AGENCIA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'CHR_NUMERO_AGENCIA'
      Origin = 'CHR_NUMERO_AGENCIA'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_BORDERO_PAG_CHEQUECHR_NUMERO_CONTA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Conta'
      FieldName = 'CHR_NUMERO_CONTA'
      Origin = 'CHR_NUMERO_CONTA'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryLISTA_BORDERO_PAG_CHEQUECHR_VALOR_CHEQUE: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor'
      FieldName = 'CHR_VALOR_CHEQUE'
      Origin = 'CHR_VALOR_CHEQUE'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_PAG_CHEQUECHR_DT_EMISSAO: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Emiss'#227'o'
      FieldName = 'CHR_DT_EMISSAO'
      Origin = 'CHR_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_PAG_CHEQUECHR_DT_VENCIMENTO: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Vencimento'
      FieldName = 'CHR_DT_VENCIMENTO'
      Origin = 'CHR_DT_VENCIMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_PAG_CHEQUECHR_BANCO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Banco'
      FieldName = 'CHR_BANCO'
      Origin = 'CHR_BANCO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_BORDERO_PAG_CHEQUEBCO_NOME_BANCO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Banco'
      FieldName = 'BCO_NOME_BANCO'
      Origin = 'BCO_NOME_BANCO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_BORDERO_PAG_CHEQUECHR_CLIENTE: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'd. Cliente'
      FieldName = 'CHR_CLIENTE'
      Origin = 'CHR_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_PAG_CHEQUECLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_BORDERO_PAG_CHEQUECHR_CAIXA: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Caixa'
      FieldName = 'CHR_CAIXA'
      Origin = 'CHR_CAIXA'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object dsLISTA_BORDERO_PAG_CHEQUE: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_BORDERO_PAG_CHEQUE
    Left = 280
    Top = 228
  end
  object fdqrySEL_PAGAMENTOS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoPagamento
    SQL.Strings = (
      'select '
      '    tb_pagamento.pag_empresa,'
      '    tb_pagamento.pag_selecionado,'
      '    tb_pagamento.pag_tipo,'
      '    tb_pagamento.pag_status,'
      '    tb_pagamento.pag_id,'
      '    tb_pagamento.pag_documento,'
      
        '    (tb_pagamento.pag_parcela || '#39'/'#39' || tb_pagamento.pag_nr_parc' +
        'elas) as pag_parcela,'
      '    tb_pagamento.pag_dt_emissao,'
      '    tb_pagamento.pag_dt_vencimento,'
      '    tb_pagamento.pag_valor,'
      '    tb_pagamento.pag_valor_desconto,'
      '    tb_pagamento.pag_valor_acrescimo,'
      
        '    (coalesce(tb_pagamento.pag_valor, 0) - coalesce(tb_pagamento' +
        '.pag_valor_desconto, 0) + coalesce(tb_pagamento.pag_valor_acresc' +
        'imo, 0) ) valor_documento,'
      
        '    (select coalesce(valor_aberto, 0) from sp_pagamento_aberto(t' +
        'b_pagamento.pag_empresa, tb_pagamento.pag_id, current_date)) as ' +
        'VALOR_ABERTO,'
      '    tb_pagamento.pag_fornecedor,'
      '    tb_fornecedor.for_rsocial_nome'
      'from tb_pagamento'
      
        '   left outer join tb_fornecedor on (tb_pagamento.pag_empresa = ' +
        'tb_fornecedor.for_empresa) and (tb_pagamento.pag_fornecedor = tb' +
        '_fornecedor.for_id)'
      'where '
      '   ('
      '      (tb_pagamento.pag_empresa = :pag_empresa)'
      '   and '
      '      (tb_pagamento.pag_fornecedor = :pag_fornecedor)'
      '   and '
      '      (tb_pagamento.pag_aberto = '#39'S'#39')'
      '   and'
      '      ('
      '        not exists'
      '           (select '#39#39' from tb_bordero_pagamento_item'
      
        '            where (tb_bordero_pagamento_item.bpi_empresa = tb_pa' +
        'gamento.pag_empresa) and'
      
        '                  (tb_bordero_pagamento_item.bpi_bordero_pagamen' +
        'to = :bpi_bordero_pagamento) and'
      
        '                  (tb_bordero_pagamento_item.bpi_pagamento = tb_' +
        'pagamento.pag_id))'
      '       )'
      '   )'
      'order by tb_pagamento.pag_dt_vencimento'
      '')
    Left = 472
    Top = 87
    ParamData = <
      item
        Name = 'PAG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PAG_FORNECEDOR'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'BPI_BORDERO_PAGAMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqrySEL_PAGAMENTOSPAG_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'PAG_SELECIONADO'
      Origin = 'PAG_SELECIONADO'
      Size = 1
    end
    object fdqrySEL_PAGAMENTOSPAG_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'PAG_TIPO'
      Origin = 'PAG_TIPO'
      Size = 2
    end
    object fdqrySEL_PAGAMENTOSPAG_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PAG_STATUS'
      Origin = 'PAG_STATUS'
      Size = 2
    end
    object fdqrySEL_PAGAMENTOSPAG_ID: TIntegerField
      DisplayLabel = 'C'#243'digo Pag.'
      FieldName = 'PAG_ID'
      Origin = 'PAG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqrySEL_PAGAMENTOSPAG_DOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'PAG_DOCUMENTO'
      Origin = 'PAG_DOCUMENTO'
    end
    object fdqrySEL_PAGAMENTOSPAG_DT_EMISSAO: TDateField
      DisplayLabel = 'Emiss'#227'o'
      FieldName = 'PAG_DT_EMISSAO'
      Origin = 'PAG_DT_EMISSAO'
    end
    object fdqrySEL_PAGAMENTOSPAG_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Vencimento'
      FieldName = 'PAG_DT_VENCIMENTO'
      Origin = 'PAG_DT_VENCIMENTO'
    end
    object fdqrySEL_PAGAMENTOSPAG_VALOR: TBCDField
      DisplayLabel = 'Valor Documento'
      FieldName = 'PAG_VALOR'
      Origin = 'PAG_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_PAGAMENTOSVALOR_DOCUMENTO: TBCDField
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
    object fdqrySEL_PAGAMENTOSVALOR_ABERTO: TBCDField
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
    object fdqrySEL_PAGAMENTOSPAG_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'PAG_VALOR_DESCONTO'
      Origin = 'PAG_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_PAGAMENTOSPAG_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Valor Acr'#233'scimo'
      FieldName = 'PAG_VALOR_ACRESCIMO'
      Origin = 'PAG_VALOR_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_PAGAMENTOSPAG_PARCELA: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Parcela'
      FieldName = 'PAG_PARCELA'
      Origin = 'PAG_PARCELA'
      ProviderFlags = []
      ReadOnly = True
      Size = 23
    end
    object fdqrySEL_PAGAMENTOSPAG_EMPRESA: TIntegerField
      FieldName = 'PAG_EMPRESA'
      Origin = 'PAG_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqrySEL_PAGAMENTOSPAG_FORNECEDOR: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PAG_FORNECEDOR'
      Origin = 'PAG_FORNECEDOR'
    end
    object fdqrySEL_PAGAMENTOSFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social'
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsSEL_PAGAMENTOS: TDataSource
    DataSet = fdqrySEL_PAGAMENTOS
    Left = 472
    Top = 134
  end
  object dsLISTA_CHEQUE_EMITIDO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CHEQUE_EMITIDO
    Left = 472
    Top = 228
  end
  object fdqryLISTA_CHEQUE_EMITIDO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoPagamento
    SQL.Strings = (
      'select '
      '    tb_cheque_emitido.che_status,'
      '    tb_cheque_emitido.che_id,'
      '    tb_cheque_emitido.che_numero_cheque,'
      '    tb_cheque_emitido.che_conta_bancaria,'
      '    tb_cheque_emitido.che_banco_agencia,'
      '    tb_cheque_emitido.che_dt_emissao,'
      '    tb_cheque_emitido.che_dt_vencimento,'
      '    tb_cheque_emitido.che_valor_cheque,'
      '    tb_cheque_emitido.che_banco,'
      '    tb_banco.bco_nome_banco'
      'from tb_cheque_emitido'
      
        '    left outer join tb_banco on (tb_cheque_emitido.che_banco = t' +
        'b_banco.bco_codigo_banco)'
      'where '
      '   ('
      '      (tb_cheque_emitido.che_empresa = :che_empresa)'
      '   and '
      '      (tb_cheque_emitido.che_origem = '#39'BD.PAG'#39')'
      '   and '
      '      (tb_cheque_emitido.che_id_origem = :bordero_pagamento)'
      '   )'
      'order by tb_cheque_emitido.che_id')
    Left = 472
    Top = 181
    ParamData = <
      item
        Name = 'CHE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BORDERO_PAGAMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CHEQUE_EMITIDOCHE_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CHE_STATUS'
      Origin = 'CHE_STATUS'
      Size = 2
    end
    object fdqryLISTA_CHEQUE_EMITIDOCHE_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CHE_ID'
      Origin = 'CHE_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CHEQUE_EMITIDOCHE_NUMERO_CHEQUE: TStringField
      DisplayLabel = 'N'#250'mero Cheque'
      FieldName = 'CHE_NUMERO_CHEQUE'
      Origin = 'CHE_NUMERO_CHEQUE'
      Size = 15
    end
    object fdqryLISTA_CHEQUE_EMITIDOCHE_CONTA_BANCARIA: TStringField
      DisplayLabel = 'Conta'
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
  end
  object fdqryREL_BORDERO_PAG_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoPagamento
    SQL.Strings = (
      'select '
      '    tb_bordero_pagamento_item.bpi_empresa,'
      '    tb_bordero_pagamento_item.bpi_bordero_pagamento,'
      '    tb_bordero_pagamento_item.bpi_sequencial,'
      '    tb_bordero_pagamento_item.bpi_pagamento,'
      '    tb_bordero_pagamento_item.bpi_valor_aberto,'
      '    tb_bordero_pagamento_item.bpi_valor_pago,'
      '    tb_pagamento.pag_tipo,'
      '    case tb_pagamento.pag_status when '#39'AB'#39' then '#39'ABERTO'#39' '
      '                                 when '#39'CN'#39' then '#39'CANC.'#39
      '                                 when '#39'BX'#39' then '#39'BAIXADO'#39
      '                                 when '#39'PP'#39' then '#39'PARC.BX'#39'    '
      '    end as pag_status, '
      '    tb_pagamento.pag_documento,'
      '    tb_pagamento.pag_dt_emissao,'
      '    tb_pagamento.pag_dt_vencimento,'
      
        '    case tb_pagamento.pag_tipo when '#39'DP'#39' then (coalesce(tb_pagam' +
        'ento.pag_valor, 0) - coalesce(tb_pagamento.pag_valor_desconto, 0' +
        ') + coalesce(tb_pagamento.pag_valor_acrescimo, 0) ) '
      
        '                               when '#39'CR'#39' then (coalesce(tb_pagam' +
        'ento.pag_valor, 0) - coalesce(tb_pagamento.pag_valor_desconto, 0' +
        ') + coalesce(tb_pagamento.pag_valor_acrescimo, 0) ) * -1 '
      '    end as VALOR_DOCUMENTO,'
      '    tb_pagamento.pag_fornecedor,'
      '    tb_fornecedor.for_rsocial_nome'
      'from tb_bordero_pagamento_item'
      
        '   left outer join tb_pagamento on (tb_bordero_pagamento_item.bp' +
        'i_empresa = tb_pagamento.pag_empresa) and (tb_bordero_pagamento_' +
        'item.bpi_pagamento = tb_pagamento.pag_id)'
      
        '   left outer join tb_fornecedor on (tb_pagamento.pag_empresa = ' +
        'tb_fornecedor.for_empresa) and (tb_pagamento.pag_fornecedor = tb' +
        '_fornecedor.for_id)'
      'where '
      '   ('
      '      (tb_bordero_pagamento_item.bpi_empresa = :bpi_empresa)'
      '   and '
      
        '      (tb_bordero_pagamento_item.bpi_bordero_pagamento = :bpi_bo' +
        'rdero)'
      '   )'
      'order by tb_bordero_pagamento_item.bpi_sequencial')
    Left = 680
    Top = 87
    ParamData = <
      item
        Name = 'BPI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BPI_BORDERO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryREL_BORDERO_PAG_ITEMBPI_EMPRESA: TIntegerField
      FieldName = 'BPI_EMPRESA'
      Origin = 'BPI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_BORDERO_PAG_ITEMBPI_BORDERO_PAGAMENTO: TIntegerField
      FieldName = 'BPI_BORDERO_PAGAMENTO'
      Origin = 'BPI_BORDERO_PAGAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_BORDERO_PAG_ITEMBPI_SEQUENCIAL: TIntegerField
      FieldName = 'BPI_SEQUENCIAL'
      Origin = 'BPI_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_BORDERO_PAG_ITEMBPI_PAGAMENTO: TIntegerField
      FieldName = 'BPI_PAGAMENTO'
      Origin = 'BPI_PAGAMENTO'
    end
    object fdqryREL_BORDERO_PAG_ITEMBPI_VALOR_ABERTO: TBCDField
      FieldName = 'BPI_VALOR_ABERTO'
      Origin = 'BPI_VALOR_ABERTO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_BORDERO_PAG_ITEMBPI_VALOR_PAGO: TBCDField
      FieldName = 'BPI_VALOR_PAGO'
      Origin = 'BPI_VALOR_PAGO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_BORDERO_PAG_ITEMPAG_TIPO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PAG_TIPO'
      Origin = 'PAG_TIPO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 9
    end
    object fdqryREL_BORDERO_PAG_ITEMPAG_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PAG_STATUS'
      Origin = 'PAG_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 13
    end
    object fdqryREL_BORDERO_PAG_ITEMPAG_DOCUMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PAG_DOCUMENTO'
      Origin = 'PAG_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_BORDERO_PAG_ITEMPAG_DT_EMISSAO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'PAG_DT_EMISSAO'
      Origin = 'PAG_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_BORDERO_PAG_ITEMPAG_DT_VENCIMENTO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'PAG_DT_VENCIMENTO'
      Origin = 'PAG_DT_VENCIMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_BORDERO_PAG_ITEMVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_BORDERO_PAG_ITEMPAG_FORNECEDOR: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PAG_FORNECEDOR'
      Origin = 'PAG_FORNECEDOR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_BORDERO_PAG_ITEMFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object fdqryREL_BORDERO_PAG_CHEQUE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoPagamento
    SQL.Strings = (
      'select '
      '    tb_bordero_pagamento_cheque.bpic_empresa,'
      '    tb_bordero_pagamento_cheque.bpic_bordero_pagamento,'
      '    tb_bordero_pagamento_cheque.bpic_sequencial,'
      '    tb_bordero_pagamento_cheque.bpic_cheque_recebido,'
      '    tb_cheque_recebido.chr_id,'
      '    case tb_cheque_recebido.chr_status when '#39'AB'#39' then '#39'ABERTO'#39
      
        '                                       when '#39'CN'#39' then '#39'CANCELADO' +
        #39
      '                                       when '#39'BX'#39' then '#39'BAIXADO'#39
      '    end as chr_status,'
      
        '    case tb_cheque_recebido.chr_situacao when '#39'CR'#39' then '#39'RECEBID' +
        'O'#39
      
        '                                         when '#39'CD'#39' then '#39'DEPOSIT' +
        'ADO'#39
      
        '                                         when '#39'C1'#39' then '#39'1 DEVOL' +
        'VIDO'#39
      
        '                                         when '#39'C2'#39' then '#39'2 DEVOL' +
        'VIDO'#39
      
        '                                         when '#39'CI'#39' then '#39'INADIMP' +
        'LENTE'#39
      
        '                                         when '#39'CC'#39' then '#39'CANCELA' +
        'DO'#39' '
      
        '                                         when '#39'CP'#39' then '#39'PASSADO' +
        #39
      '    end as chr_situacao,'
      '    tb_cheque_recebido.chr_cliente,'
      '    tb_cheque_recebido.chr_numero_cheque,'
      '    tb_cheque_recebido.chr_numero_agencia,'
      '    tb_cheque_recebido.chr_numero_conta,'
      '    tb_cheque_recebido.chr_banco,'
      '    tb_cheque_recebido.chr_valor_cheque,'
      '    tb_cheque_recebido.chr_dt_emissao,'
      '    tb_cheque_recebido.chr_dt_vencimento,'
      '    tb_cheque_recebido.chr_caixa,'
      '    tb_banco.bco_nome_banco,'
      '    tb_cliente.cli_rsocial_nome'
      'from tb_bordero_pagamento_cheque'
      
        '   left outer join tb_cheque_recebido on (tb_bordero_pagamento_c' +
        'heque.bpic_empresa = tb_cheque_recebido.chr_empresa) and (tb_bor' +
        'dero_pagamento_cheque.bpic_cheque_recebido = tb_cheque_recebido.' +
        'chr_id)'
      
        '   left outer join tb_cliente on (tb_cheque_recebido.chr_empresa' +
        ' = tb_cliente.cli_empresa) and (tb_cheque_recebido.chr_cliente =' +
        ' tb_cliente.cli_id)'
      
        '   left outer join tb_banco on (tb_cheque_recebido.chr_banco = t' +
        'b_banco.bco_codigo_banco)'
      'where '
      '   ('
      '      (tb_bordero_pagamento_cheque.bpic_empresa = :bpic_empresa)'
      '   and '
      
        '      (tb_bordero_pagamento_cheque.bpic_bordero_pagamento = :bpi' +
        'c_bordero)'
      '   )'
      'order by tb_bordero_pagamento_cheque.bpic_sequencial')
    Left = 680
    Top = 134
    ParamData = <
      item
        Name = 'BPIC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BPIC_BORDERO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryREL_BORDERO_PAG_CHEQUEBPIC_EMPRESA: TIntegerField
      FieldName = 'BPIC_EMPRESA'
      Origin = 'BPIC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_BORDERO_PAG_CHEQUEBPIC_BORDERO_PAGAMENTO: TIntegerField
      FieldName = 'BPIC_BORDERO_PAGAMENTO'
      Origin = 'BPIC_BORDERO_PAGAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_BORDERO_PAG_CHEQUEBPIC_SEQUENCIAL: TIntegerField
      FieldName = 'BPIC_SEQUENCIAL'
      Origin = 'BPIC_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_BORDERO_PAG_CHEQUEBPIC_CHEQUE_RECEBIDO: TIntegerField
      FieldName = 'BPIC_CHEQUE_RECEBIDO'
      Origin = 'BPIC_CHEQUE_RECEBIDO'
    end
    object fdqryREL_BORDERO_PAG_CHEQUECHR_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_ID'
      Origin = 'CHR_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_BORDERO_PAG_CHEQUECHR_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_STATUS'
      Origin = 'CHR_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 9
    end
    object fdqryREL_BORDERO_PAG_CHEQUECHR_SITUACAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_SITUACAO'
      Origin = 'CHR_SITUACAO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 12
    end
    object fdqryREL_BORDERO_PAG_CHEQUECHR_CLIENTE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_CLIENTE'
      Origin = 'CHR_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_BORDERO_PAG_CHEQUECHR_NUMERO_CHEQUE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_NUMERO_CHEQUE'
      Origin = 'CHR_NUMERO_CHEQUE'
      ProviderFlags = []
      ReadOnly = True
      Size = 15
    end
    object fdqryREL_BORDERO_PAG_CHEQUECHR_NUMERO_AGENCIA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_NUMERO_AGENCIA'
      Origin = 'CHR_NUMERO_AGENCIA'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryREL_BORDERO_PAG_CHEQUECHR_NUMERO_CONTA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_NUMERO_CONTA'
      Origin = 'CHR_NUMERO_CONTA'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryREL_BORDERO_PAG_CHEQUECHR_BANCO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_BANCO'
      Origin = 'CHR_BANCO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryREL_BORDERO_PAG_CHEQUECHR_VALOR_CHEQUE: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_VALOR_CHEQUE'
      Origin = 'CHR_VALOR_CHEQUE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_BORDERO_PAG_CHEQUECHR_DT_EMISSAO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_DT_EMISSAO'
      Origin = 'CHR_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_BORDERO_PAG_CHEQUECHR_DT_VENCIMENTO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_DT_VENCIMENTO'
      Origin = 'CHR_DT_VENCIMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_BORDERO_PAG_CHEQUEBCO_NOME_BANCO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'BCO_NOME_BANCO'
      Origin = 'BCO_NOME_BANCO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryREL_BORDERO_PAG_CHEQUECLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_BORDERO_PAG_CHEQUECHR_CAIXA: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Caixa'
      FieldName = 'CHR_CAIXA'
      Origin = 'CHR_CAIXA'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object fdqryREL_BORDERO_PAG_CH_EMITIDO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoPagamento
    SQL.Strings = (
      'select '
      '    tb_cheque_emitido.che_empresa,'
      '    case tb_cheque_emitido.che_status when '#39'AB'#39' then '#39'ABERTO'#39
      '                                      when '#39'CN'#39' then '#39'CANCELADO'#39
      
        '                                      when '#39'CP'#39' then '#39'COMPENSADO' +
        #39
      '    end as che_status,'
      '    tb_cheque_emitido.che_id,'
      '    tb_cheque_emitido.che_numero_cheque,'
      '    tb_cheque_emitido.che_conta_bancaria,'
      '    tb_cheque_emitido.che_banco_agencia,'
      '    tb_cheque_emitido.che_dt_emissao,'
      '    tb_cheque_emitido.che_dt_vencimento,'
      '    tb_cheque_emitido.che_valor_cheque,'
      '    tb_cheque_emitido.che_banco,'
      '    tb_banco.bco_nome_banco'
      'from tb_cheque_emitido'
      
        '    left outer join tb_banco on (tb_cheque_emitido.che_banco = t' +
        'b_banco.bco_codigo_banco)'
      'where '
      '   ('
      '      (tb_cheque_emitido.che_empresa = :che_empresa)'
      '   and '
      '      (tb_cheque_emitido.che_origem = '#39'BD.PAG'#39')'
      '   and '
      '      (tb_cheque_emitido.che_id_origem = :che_bordero)'
      '   )'
      'order by tb_cheque_emitido.che_id')
    Left = 680
    Top = 181
    ParamData = <
      item
        Name = 'CHE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CHE_BORDERO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryREL_BORDERO_PAG_CH_EMITIDOCHE_EMPRESA: TIntegerField
      FieldName = 'CHE_EMPRESA'
      Origin = 'CHE_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_BORDERO_PAG_CH_EMITIDOCHE_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CHE_STATUS'
      Origin = 'CHE_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 10
    end
    object fdqryREL_BORDERO_PAG_CH_EMITIDOCHE_ID: TIntegerField
      FieldName = 'CHE_ID'
      Origin = 'CHE_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_BORDERO_PAG_CH_EMITIDOCHE_NUMERO_CHEQUE: TStringField
      FieldName = 'CHE_NUMERO_CHEQUE'
      Origin = 'CHE_NUMERO_CHEQUE'
      Size = 15
    end
    object fdqryREL_BORDERO_PAG_CH_EMITIDOCHE_CONTA_BANCARIA: TStringField
      FieldName = 'CHE_CONTA_BANCARIA'
      Origin = 'CHE_CONTA_BANCARIA'
      Size = 15
    end
    object fdqryREL_BORDERO_PAG_CH_EMITIDOCHE_BANCO_AGENCIA: TStringField
      FieldName = 'CHE_BANCO_AGENCIA'
      Origin = 'CHE_BANCO_AGENCIA'
      Size = 15
    end
    object fdqryREL_BORDERO_PAG_CH_EMITIDOCHE_DT_EMISSAO: TDateField
      FieldName = 'CHE_DT_EMISSAO'
      Origin = 'CHE_DT_EMISSAO'
    end
    object fdqryREL_BORDERO_PAG_CH_EMITIDOCHE_DT_VENCIMENTO: TDateField
      FieldName = 'CHE_DT_VENCIMENTO'
      Origin = 'CHE_DT_VENCIMENTO'
    end
    object fdqryREL_BORDERO_PAG_CH_EMITIDOCHE_VALOR_CHEQUE: TBCDField
      FieldName = 'CHE_VALOR_CHEQUE'
      Origin = 'CHE_VALOR_CHEQUE'
      Precision = 18
      Size = 2
    end
    object fdqryREL_BORDERO_PAG_CH_EMITIDOCHE_BANCO: TStringField
      FieldName = 'CHE_BANCO'
      Origin = 'CHE_BANCO'
      Size = 10
    end
    object fdqryREL_BORDERO_PAG_CH_EMITIDOBCO_NOME_BANCO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'BCO_NOME_BANCO'
      Origin = 'BCO_NOME_BANCO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object frxdbdtstREL_BORDERO_PAG_ITEM: TfrxDBDataset
    UserName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
    CloseDataSource = False
    FieldAliases.Strings = (
      'BPI_EMPRESA=BPI_EMPRESA'
      'BPI_BORDERO_PAGAMENTO=BPI_BORDERO_PAGAMENTO'
      'BPI_SEQUENCIAL=BPI_SEQUENCIAL'
      'BPI_PAGAMENTO=BPI_PAGAMENTO'
      'BPI_VALOR_ABERTO=BPI_VALOR_ABERTO'
      'BPI_VALOR_PAGO=BPI_VALOR_PAGO'
      'PAG_TIPO=PAG_TIPO'
      'PAG_STATUS=PAG_STATUS'
      'PAG_DOCUMENTO=PAG_DOCUMENTO'
      'PAG_DT_EMISSAO=PAG_DT_EMISSAO'
      'PAG_DT_VENCIMENTO=PAG_DT_VENCIMENTO'
      'VALOR_DOCUMENTO=VALOR_DOCUMENTO'
      'PAG_FORNECEDOR=PAG_FORNECEDOR'
      'FOR_RSOCIAL_NOME=FOR_RSOCIAL_NOME')
    DataSet = fdqryREL_BORDERO_PAG_ITEM
    BCDToCurrency = False
    DataSetOptions = []
    Left = 904
    Top = 87
  end
  object frxdbdtstREL_BORDERO_PAG_CHEQUE: TfrxDBDataset
    UserName = 'frxDBDatasetREL_BORDERO_PAG_CHEQUE'
    CloseDataSource = False
    FieldAliases.Strings = (
      'BPIC_EMPRESA=BPIC_EMPRESA'
      'BPIC_BORDERO_PAGAMENTO=BPIC_BORDERO_PAGAMENTO'
      'BPIC_SEQUENCIAL=BPIC_SEQUENCIAL'
      'BPIC_CHEQUE_RECEBIDO=BPIC_CHEQUE_RECEBIDO'
      'CHR_ID=CHR_ID'
      'CHR_STATUS=CHR_STATUS'
      'CHR_SITUACAO=CHR_SITUACAO'
      'CHR_CLIENTE=CHR_CLIENTE'
      'CHR_NUMERO_CHEQUE=CHR_NUMERO_CHEQUE'
      'CHR_NUMERO_AGENCIA=CHR_NUMERO_AGENCIA'
      'CHR_NUMERO_CONTA=CHR_NUMERO_CONTA'
      'CHR_BANCO=CHR_BANCO'
      'CHR_VALOR_CHEQUE=CHR_VALOR_CHEQUE'
      'CHR_DT_EMISSAO=CHR_DT_EMISSAO'
      'CHR_DT_VENCIMENTO=CHR_DT_VENCIMENTO'
      'BCO_NOME_BANCO=BCO_NOME_BANCO'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME')
    DataSet = fdqryREL_BORDERO_PAG_CHEQUE
    BCDToCurrency = False
    DataSetOptions = []
    Left = 904
    Top = 134
  end
  object frxdbdtstREL_BORDERO_PAG_CH_EMITIDO: TfrxDBDataset
    UserName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'CHE_EMPRESA=CHE_EMPRESA'
      'CHE_STATUS=CHE_STATUS'
      'CHE_ID=CHE_ID'
      'CHE_NUMERO_CHEQUE=CHE_NUMERO_CHEQUE'
      'CHE_CONTA_BANCARIA=CHE_CONTA_BANCARIA'
      'CHE_BANCO_AGENCIA=CHE_BANCO_AGENCIA'
      'CHE_DT_EMISSAO=CHE_DT_EMISSAO'
      'CHE_DT_VENCIMENTO=CHE_DT_VENCIMENTO'
      'CHE_VALOR_CHEQUE=CHE_VALOR_CHEQUE'
      'CHE_BANCO=CHE_BANCO'
      'BCO_NOME_BANCO=BCO_NOME_BANCO')
    DataSet = fdqryREL_BORDERO_PAG_CH_EMITIDO
    BCDToCurrency = False
    DataSetOptions = []
    Left = 904
    Top = 181
  end
  object frxrprtREL_BORDERO_PAGAMENTO: TfrxReport
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 45398.440479756940000000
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
      'procedure MasterData2OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha2.Color := $00EBEBEB'
      '  else'
      '   mmoLinha2.Color := clWhite;  '
      'end;'
      ''
      'procedure MasterData3OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha3.Color := $00EBEBEB'
      '  else'
      '   mmoLinha3.Color := clWhite;  '
      'end;'
      ''
      'procedure mmTituloDifOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if mmTotalDif.Value < 0 Then'
      '  begin'
      '    mmTituloDif.Font.Color := clRed;                 '
      '    mmTotalDif.Font.Color := clRed;'
      '  end'
      '  else'
      '  begin'
      '    mmTituloDif.Font.Color := clBlack;                 '
      '    mmTotalDif.Font.Color := clBlack;'
      '  end          '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 904
    Top = 228
    Datasets = <
      item
        DataSet = frxdbdtstREL_BORDERO_PAG
        DataSetName = 'frxDBDatasetREL_BORDERO_PAG'
      end
      item
        DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
        DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
      end
      item
        DataSet = frxdbdtstREL_BORDERO_PAG_CHEQUE
        DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CHEQUE'
      end
      item
        DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
        DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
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
    object RelListagemBorderoPagamento: TfrxReportPage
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
        Height = 145.511811023622000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Top = 85.842610000000000000
          Width = 1046.929810000000000000
          Height = 58.582677165354300000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 1.125850000000000000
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
          Left = 1.125850000000000000
          Top = 34.015770000000000000
          Width = 374.173470000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 1.125850000000000000
          Top = 61.031540000000000000
          Width = 374.173470000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: [Date] Hora: [Time]     P'#225'gina: [Page]')
          ParentFont = False
          VAlign = vaBottom
          Formats = <
            item
            end
            item
            end>
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 394.630167800000000000
          Top = 3.779530000000000000
          Width = 359.055118110000000000
          Height = 71.811057800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 1.125850000000000000
          Top = 86.929190000000000000
          Width = 752.126470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Dt. Emiss'#227'o: [frxDBDatasetREL_BORDERO_PAG."BDP_DT_EMISSAO"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 1.125850000000000000
          Top = 105.929190000000000000
          Width = 752.126470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Status: [frxDBDatasetREL_BORDERO_PAG."BDP_STATUS"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 1.125850000000000000
          Top = 124.606370000000000000
          Width = 752.126470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            
              'Fornecedor: [<frxDBDatasetREL_BORDERO_PAG."BDP_FORNECEDOR">] - [' +
              '<frxDBDatasetREL_BORDERO_PAG."FOR_RSOCIAL_NOME">]')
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
        Top = 306.141930000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
        DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDatasetREL_BORDERO_PAG_ITEMPAG_STATUS: TfrxMemoView
          AllowVectorExport = True
          Left = 1.716760000000000000
          Top = 1.889763780000010000
          Width = 56.692879210000000000
          Height = 15.118120000000000000
          DataField = 'PAG_STATUS'
          DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_ITEM."PAG_STATUS"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDatasetREL_BORDERO_PAG_ITEMPAG_TIPO: TfrxMemoView
          AllowVectorExport = True
          Left = 60.385900000000000000
          Top = 1.889763780000010000
          Width = 26.456656300000000000
          Height = 15.118120000000000000
          DataField = 'PAG_TIPO'
          DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_ITEM."PAG_TIPO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDatasetREL_BORDERO_PAG_ITEMPAG_DOCUMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 88.756030000000000000
          Top = 1.889763780000010000
          Width = 83.149660000000000000
          Height = 15.118120000000000000
          DataField = 'PAG_DOCUMENTO'
          DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_ITEM."PAG_DOCUMENTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDatasetREL_BORDERO_PAG_ITEMPAG_DT_EMISSAO: TfrxMemoView
          AllowVectorExport = True
          Left = 174.055350000000000000
          Top = 1.889763780000010000
          Width = 60.472426300000000000
          Height = 15.118120000000000000
          DataField = 'PAG_DT_EMISSAO'
          DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_ITEM."PAG_DT_EMISSAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDatasetREL_BORDERO_PAG_ITEMPAG_DT_VENCIMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 236.984540000000000000
          Top = 1.889763780000010000
          Width = 60.472440940000000000
          Height = 15.118120000000000000
          DataField = 'PAG_DT_VENCIMENTO'
          DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_ITEM."PAG_DT_VENCIMENTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDatasetREL_BORDERO_PAG_ITEMVALOR_DOCUMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 298.913730000000000000
          Top = 1.889763780000010000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          DataField = 'BPI_VALOR_ABERTO'
          DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_ITEM."BPI_VALOR_ABERTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 395.409710000000000000
          Top = 1.889763780000000000
          Width = 360.944881890000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CHEQUE
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CHEQUE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetREL_BORDERO_PAG_ITEM."PAG_FORNECEDOR"] - [frxDBData' +
              'setREL_BORDERO_PAG_ITEM."FOR_RSOCIAL_NOME"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 55.354360000000000000
        Top = 226.771800000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetREL_BORDERO_PAG_ITEM."BPI_EMPRESA"'
        object Memo25: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 55.354360000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Width = 755.905511811024000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Pagamentos')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 1.716760000000000000
          Top = 36.456710000000000000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Status')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 60.385900000000000000
          Top = 36.456710000000000000
          Width = 26.456710000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Tipo')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 88.756030000000000000
          Top = 36.456710000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'N'#186' Documento')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 174.055350000000000000
          Top = 36.456710000000000000
          Width = 60.472426300000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Emiss'#227'o')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 236.984540000000000000
          Top = 36.456710000000000000
          Width = 60.472440940000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Data Vcto')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 298.913730000000000000
          Top = 36.456710000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Documento')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 395.409710000000000000
          Top = 36.456710000000000000
          Width = 360.944881890000000000
          Height = 18.897640240000000000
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
      end
      object GroupHeader2: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 58.582677170000000000
        Top = 393.071120000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO."CHE_EMPRESA"'
        object Memo31: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 58.582677170000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Width = 755.905511810000000000
          Height = 34.015748030000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Cheques Emitidos')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 1.716760000000000000
          Top = 36.283464570000000000
          Width = 56.692950000000000000
          Height = 18.897637800000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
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
          VAlign = vaCenter
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 60.385900000000000000
          Top = 36.283464570000000000
          Width = 60.472426300000000000
          Height = 18.897637800000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'N'#186' Cheque')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 122.756030000000000000
          Top = 36.283464570000000000
          Width = 109.606306540000000000
          Height = 18.897637800000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Ag'#234'ncia / N'#186' Conta')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 234.055350000000000000
          Top = 36.283464570000000000
          Width = 60.472426300000000000
          Height = 18.897637800000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Emiss'#227'o')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 296.504020000000000000
          Top = 36.283464570000000000
          Width = 60.472440940000000000
          Height = 18.897637800000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Data Vcto')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 358.590910000000000000
          Top = 36.283464570000000000
          Width = 94.488188980000000000
          Height = 18.897637800000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Cheque')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 454.614410000000000000
          Top = 36.283464570000000000
          Width = 300.472450710000000000
          Height = 18.897637800000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Nome Banco')
          ParentFont = False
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
        Height = 18.897637795275600000
        Top = 476.220780000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData2OnBeforePrint'
        DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
        DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
        RowCount = 0
        object mmoLinha2: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897637795275600000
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
        object frxDBDatasetREL_BORDERO_PAG_CH_EMITIDOCHE_STATUS: TfrxMemoView
          AllowVectorExport = True
          Left = 1.716760000000000000
          Top = 1.889763780000010000
          Width = 56.692950000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO."CHE_STATUS"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDatasetREL_BORDERO_PAG_CH_EMITIDOCHE_NUMERO_CHEQUE: TfrxMemoView
          AllowVectorExport = True
          Left = 60.385900000000000000
          Top = 1.889763780000010000
          Width = 60.472426300000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO."CHE_NUMERO_CHEQUE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDatasetREL_BORDERO_PAG_CH_EMITIDOCHE_CONTA_BANCARIA: TfrxMemoView
          AllowVectorExport = True
          Left = 122.756030000000000000
          Top = 1.889763780000010000
          Width = 109.606306540000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO."CHE_BANCO_AGENCIA"] / [' +
              'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO."CHE_CONTA_BANCARIA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDatasetREL_BORDERO_PAG_CH_EMITIDOCHE_DT_EMISSAO: TfrxMemoView
          AllowVectorExport = True
          Left = 234.055350000000000000
          Top = 1.889763780000010000
          Width = 60.472426300000000000
          Height = 15.118110240000000000
          DataField = 'CHE_DT_EMISSAO'
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO."CHE_DT_EMISSAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDatasetREL_BORDERO_PAG_CH_EMITIDOCHE_DT_VENCIMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 296.504020000000000000
          Top = 1.889763780000010000
          Width = 60.472440940000000000
          Height = 15.118110240000000000
          DataField = 'CHE_DT_VENCIMENTO'
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO."CHE_DT_VENCIMENTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDatasetREL_BORDERO_PAG_CH_EMITIDOCHE_VALOR_CHEQUE: TfrxMemoView
          AllowVectorExport = True
          Left = 358.590910000000000000
          Top = 1.889763780000010000
          Width = 94.488188980000000000
          Height = 15.118110240000000000
          DataField = 'CHE_VALOR_CHEQUE'
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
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
            '[frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO."CHE_VALOR_CHEQUE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo45: TfrxMemoView
          AllowVectorExport = True
          Left = 454.614410000000000000
          Top = 1.889763780000010000
          Width = 300.472450710000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO."CHE_BANCO">] - [<frxDB' +
              'DatasetREL_BORDERO_PAG_CH_EMITIDO."BCO_NOME_BANCO">]')
          ParentFont = False
          WordWrap = False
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
        Height = 20.787401570000000000
        Top = 347.716760000000000000
        Width = 755.906000000000000000
        object Memo30: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 1.716760000000000000
          Top = 3.000000000000000000
          Width = 90.708720000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Qtde registro(s):')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 95.165430000000000000
          Top = 3.000000000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[COUNT(MasterData1)]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 181.409648980000000000
          Top = 3.000000000000000000
          Width = 109.606370000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Pagamento(s):')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 291.354735910000000000
          Top = 3.000000000000000000
          Width = 102.047244090000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetREL_BORDERO_PAG_ITEM."BPI_VALOR_ABERTO">,Maste' +
              'rData1)]')
          ParentFont = False
        end
      end
      object GroupFooter2: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 517.795610000000000000
        Width = 755.906000000000000000
        object Memo40: TfrxMemoView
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
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Left = 1.716760000000000000
          Top = 3.000000000000110000
          Width = 90.708720000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Qtde registro(s):')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          AllowVectorExport = True
          Left = 92.165430000000000000
          Top = 3.000000000000110000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[COUNT(MasterData2)]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          AllowVectorExport = True
          Left = 199.850286300000000000
          Top = 3.000000000000110000
          Width = 147.401670000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Cheque(s) Emitido(s):')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          AllowVectorExport = True
          Left = 347.252327330000000000
          Top = 3.000000000000110000
          Width = 105.826771650000000000
          Height = 15.118120000000000000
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
            
              '[SUM(<frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO."CHE_VALOR_CHEQUE">' +
              ',MasterData2)]')
          ParentFont = False
        end
      end
      object GroupHeader3: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 58.582677170000000000
        Top = 563.149970000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetREL_BORDERO_PAG_CHEQUE."BPIC_EMPRESA"'
        object Memo46: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 58.582677170000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo47: TfrxMemoView
          AllowVectorExport = True
          Width = 755.905511810000000000
          Height = 34.015748030000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Cheques Recebidos')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo48: TfrxMemoView
          AllowVectorExport = True
          Left = 1.716760000000000000
          Top = 36.283464570000000000
          Width = 56.692950000000000000
          Height = 18.897637800000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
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
          VAlign = vaCenter
        end
        object Memo49: TfrxMemoView
          AllowVectorExport = True
          Left = 60.385900000000000000
          Top = 36.283464570000000000
          Width = 60.472426300000000000
          Height = 18.897637800000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'N'#186' Cheque')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo50: TfrxMemoView
          AllowVectorExport = True
          Left = 122.756030000000000000
          Top = 36.283464570000000000
          Width = 109.606306540000000000
          Height = 18.897637800000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Ag'#234'ncia / N'#186' Conta')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo52: TfrxMemoView
          AllowVectorExport = True
          Left = 234.055350000000000000
          Top = 36.283464570000000000
          Width = 60.472426300000000000
          Height = 18.897637800000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Emiss'#227'o')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo53: TfrxMemoView
          AllowVectorExport = True
          Left = 296.504020000000000000
          Top = 36.283464570000000000
          Width = 60.472440940000000000
          Height = 18.897637800000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Data Vcto')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo54: TfrxMemoView
          AllowVectorExport = True
          Left = 358.590910000000000000
          Top = 36.283464570000000000
          Width = 94.488188980000000000
          Height = 18.897637800000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Cheque')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo55: TfrxMemoView
          AllowVectorExport = True
          Left = 454.614410000000000000
          Top = 36.283464570000000000
          Width = 124.724490000000000000
          Height = 18.897637800000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Nome Banco')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo70: TfrxMemoView
          AllowVectorExport = True
          Left = 580.906000000000000000
          Top = 36.283464570000000000
          Width = 173.858380000000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Cliente')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData3: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897637800000000000
        Top = 646.299630000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData3OnBeforePrint'
        DataSet = frxdbdtstREL_BORDERO_PAG_CHEQUE
        DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CHEQUE'
        RowCount = 0
        object mmoLinha3: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo57: TfrxMemoView
          AllowVectorExport = True
          Left = 1.716760000000000000
          Top = 1.889763779999950000
          Width = 56.692950000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_CHEQUE."CHR_STATUS"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo58: TfrxMemoView
          AllowVectorExport = True
          Left = 60.385900000000000000
          Top = 1.889763779999950000
          Width = 60.472426300000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_CHEQUE."CHR_NUMERO_CHEQUE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo59: TfrxMemoView
          AllowVectorExport = True
          Left = 122.756030000000000000
          Top = 1.889763779999950000
          Width = 109.606306540000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetREL_BORDERO_PAG_CHEQUE."CHR_NUMERO_AGENCIA"] / [frx' +
              'DBDatasetREL_BORDERO_PAG_CHEQUE."CHR_NUMERO_CONTA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo61: TfrxMemoView
          AllowVectorExport = True
          Left = 234.055350000000000000
          Top = 1.889763779999950000
          Width = 60.472426300000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_CHEQUE."CHR_DT_EMISSAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo62: TfrxMemoView
          AllowVectorExport = True
          Left = 296.504020000000000000
          Top = 1.889763779999950000
          Width = 60.472440940000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_CHEQUE."CHR_DT_VENCIMENTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo63: TfrxMemoView
          AllowVectorExport = True
          Left = 358.590910000000000000
          Top = 1.889763779999950000
          Width = 94.488188980000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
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
            '[frxDBDatasetREL_BORDERO_PAG_CHEQUE."CHR_VALOR_CHEQUE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo64: TfrxMemoView
          AllowVectorExport = True
          Left = 454.614410000000000000
          Top = 1.889763779999950000
          Width = 124.724389920000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetREL_BORDERO_PAG_CHEQUE."CHR_BANCO">] - [<frxDBData' +
              'setREL_BORDERO_PAG_CHEQUE."BCO_NOME_BANCO">]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDatasetREL_BORDERO_PAG_CHEQUECHR_CLIENTE: TfrxMemoView
          AllowVectorExport = True
          Left = 580.906000000000000000
          Top = 1.889763779999950000
          Width = 173.858380000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CHEQUE
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CHEQUE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetREL_BORDERO_PAG_CHEQUE."CHR_CLIENTE">] - [<frxDBDa' +
              'tasetREL_BORDERO_PAG_CHEQUE."CLI_RSOCIAL_NOME">]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
      end
      object GroupFooter3: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 687.874460000000000000
        Width = 755.906000000000000000
        object Memo65: TfrxMemoView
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
        object Memo66: TfrxMemoView
          AllowVectorExport = True
          Left = 1.716760000000000000
          Top = 3.000000000000000000
          Width = 90.708720000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Qtde registro(s):')
          ParentFont = False
        end
        object Memo67: TfrxMemoView
          AllowVectorExport = True
          Left = 92.165430000000000000
          Top = 3.000000000000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[COUNT(MasterData3)]')
          ParentFont = False
        end
        object Memo68: TfrxMemoView
          AllowVectorExport = True
          Left = 191.732166300000000000
          Top = 3.000000000000000000
          Width = 154.960730000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Cheque(s) Recebido(s):')
          ParentFont = False
        end
        object Memo69: TfrxMemoView
          AllowVectorExport = True
          Left = 347.252327330000000000
          Top = 3.000000000000000000
          Width = 105.826771650000000000
          Height = 15.118120000000000000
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
            
              '[SUM(<frxDBDatasetREL_BORDERO_PAG_CHEQUE."CHR_VALOR_CHEQUE">,Mas' +
              'terData3)]')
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
        Height = 75.590600000000000000
        Top = 771.024120000000000000
        Width = 755.906000000000000000
        object frxDBDatasetREL_BORDERO_PAGBDP_VALOR_TOTAL_PAGAR: TfrxMemoView
          AllowVectorExport = True
          Left = 0.716760000000000000
          Top = 55.692950000000000000
          Width = 94.488188980000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_PAG
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG'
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
            '[frxDBDatasetREL_BORDERO_PAG."BDP_VALOR_TOTAL_PAGAR"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo75: TfrxMemoView
          AllowVectorExport = True
          Left = 0.716760000000000000
          Top = 36.795300000000000000
          Width = 94.488188980000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Total '#224' Pagar')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo76: TfrxMemoView
          AllowVectorExport = True
          Left = 95.346630000000000000
          Top = 36.795300000000000000
          Width = 79.370078740157500000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Pago Dinheiro')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo77: TfrxMemoView
          AllowVectorExport = True
          Left = 175.346630000000000000
          Top = 36.795300000000000000
          Width = 79.370078740000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Pago Cart'#227'o')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo78: TfrxMemoView
          AllowVectorExport = True
          Left = 95.346630000000000000
          Top = 55.692950000000000000
          Width = 79.370078740157500000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_PAG
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG'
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
            '[frxDBDatasetREL_BORDERO_PAG."BDP_VALOR_PAGO_DINHEIRO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo79: TfrxMemoView
          AllowVectorExport = True
          Left = 175.346630000000000000
          Top = 55.692950000000000000
          Width = 79.370078740000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_PAG
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG'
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
            '[frxDBDatasetREL_BORDERO_PAG."BDP_VALOR_PAGO_CARTAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo80: TfrxMemoView
          AllowVectorExport = True
          Left = 255.260050000000000000
          Top = 55.692950000000000000
          Width = 79.370078740000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_PAG
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG'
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
            
              '[<frxDBDatasetREL_BORDERO_PAG."BDP_VALOR_CHEQUE_EMITIDO">+<frxDB' +
              'DatasetREL_BORDERO_PAG."BDP_VALOR_PAGO_CHEQUE_REC">]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo81: TfrxMemoView
          AllowVectorExport = True
          Left = 255.260050000000000000
          Top = 36.795300000000000000
          Width = 79.370078740000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Pago Cheque')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo82: TfrxMemoView
          AllowVectorExport = True
          Left = 335.307360000000000000
          Top = 36.795300000000000000
          Width = 79.370078740000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Acr'#233'scimo')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo83: TfrxMemoView
          AllowVectorExport = True
          Left = 493.236550000000000000
          Top = 36.795300000000000000
          Width = 79.370078740000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Cr'#233'dito BX')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo84: TfrxMemoView
          AllowVectorExport = True
          Left = 335.307360000000000000
          Top = 55.692950000000000000
          Width = 79.370078740000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_PAG
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG'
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
            '[frxDBDatasetREL_BORDERO_PAG."BDP_VALOR_JUROS"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo85: TfrxMemoView
          AllowVectorExport = True
          Left = 493.236550000000000000
          Top = 55.692950000000000000
          Width = 79.370078740000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_PAG
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG'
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
            '[frxDBDatasetREL_BORDERO_PAG."BDP_VALOR_CREDITO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo86: TfrxMemoView
          AllowVectorExport = True
          Left = 572.739979290000000000
          Top = 55.692950000000000000
          Width = 94.488188980000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_PAG
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG'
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
            '[frxDBDatasetREL_BORDERO_PAG."BDP_VALOR_PAGO_TOTAL"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo87: TfrxMemoView
          AllowVectorExport = True
          Left = 572.739979290000000000
          Top = 36.795300000000000000
          Width = 94.488188980000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Total Pago')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmTituloDif: TfrxMemoView
          AllowVectorExport = True
          Left = 667.425872990000000000
          Top = 36.795300000000000000
          Width = 86.929138740000000000
          Height = 18.897650000000000000
          OnBeforePrint = 'mmTituloDifOnBeforePrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Diferen'#231'a')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmTotalDif: TfrxMemoView
          AllowVectorExport = True
          Left = 667.425872990000000000
          Top = 55.692950000000000000
          Width = 86.929138740000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_PAG
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG'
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
            
              '[<frxDBDatasetREL_BORDERO_PAG."BDP_VALOR_PAGO_TOTAL">-<frxDBData' +
              'setREL_BORDERO_PAG."BDP_VALOR_TOTAL_PAGAR">]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo73: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 34.015748030000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Totalizadores')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 414.527830000000000000
          Top = 36.795300000000000000
          Width = 79.370078740000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Desconto')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 414.527830000000000000
          Top = 55.692950000000000000
          Width = 79.370078740000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_PAG
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG'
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
            '[frxDBDatasetREL_BORDERO_PAG."BDP_VALOR_DESCONTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
    end
  end
  object fdqryREL_BORDERO_PAG: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoPagamento
    SQL.Strings = (
      'select '
      '    tb_bordero_pagamento.bdp_empresa,'
      '    tb_bordero_pagamento.bdp_id,'
      '    tb_bordero_pagamento.bdp_fornecedor,'
      '    tb_bordero_pagamento.bdp_dt_lancamento,'
      '    tb_bordero_pagamento.bdp_dt_emissao,'
      '    tb_bordero_pagamento.bdp_qtde_cheque_emitido,'
      '    tb_bordero_pagamento.bdp_valor_cheque_emitido,'
      '    tb_bordero_pagamento.bdp_quantidade_pagamento,'
      '    tb_bordero_pagamento.bdp_valor_pagamento,'
      '    tb_bordero_pagamento.bdp_quantidade_credito,'
      '    tb_bordero_pagamento.bdp_valor_credito,'
      '    tb_bordero_pagamento.bdp_quantidade_juros,'
      '    tb_bordero_pagamento.bdp_valor_juros,'
      '    tb_bordero_pagamento.bdp_valor_total_pagar,'
      '    tb_bordero_pagamento.bdp_valor_pago_dinheiro,'
      '    tb_bordero_pagamento.bdp_valor_pago_cartao,'
      '    tb_bordero_pagamento.bdp_qtde_cheque_rec,'
      '    tb_bordero_pagamento.bdp_valor_pago_cheque_rec,'
      '    tb_bordero_pagamento.bdp_valor_pago_total,'
      '    tb_bordero_pagamento.bdp_usuario,'
      '    case tb_bordero_pagamento.bdp_status when '#39'A'#39' then '#39'ATIVO'#39
      
        '                                         when '#39'C'#39' then '#39'CANCELAD' +
        'O'#39
      '    end as bdp_status,'
      '    tb_fornecedor.for_rsocial_nome,'
      '    (select sum(coalesce(pg.pag_valor_desconto, 0))'
      '     from tb_bordero_pagamento_item bgi'
      
        '        left outer join tb_pagamento pg on (bgi.bpi_empresa = pg' +
        '.pag_empresa) and (bgi.bpi_pagamento = pg.pag_id)'
      '     where'
      '         (bgi.bpi_empresa = tb_bordero_pagamento.bdp_empresa)'
      '       and'
      
        '         (bgi.bpi_bordero_pagamento = tb_bordero_pagamento.bdp_i' +
        'd)) as bdp_valor_desconto'
      'from tb_bordero_pagamento'
      
        '   left outer join tb_fornecedor on (tb_bordero_pagamento.bdp_em' +
        'presa = tb_fornecedor.for_empresa) and (tb_bordero_pagamento.bdp' +
        '_fornecedor = tb_fornecedor.for_id)'
      'where '
      '   ('
      '      (tb_bordero_pagamento.bdp_empresa = :bdp_empresa)'
      '   and '
      '      (tb_bordero_pagamento.bdp_id = :bdp_id)'
      '   )'
      'order by tb_bordero_pagamento.bdp_id desc')
    Left = 680
    Top = 40
    ParamData = <
      item
        Name = 'BDP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'BDP_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryREL_BORDERO_PAGBDP_EMPRESA: TIntegerField
      FieldName = 'BDP_EMPRESA'
      Origin = 'BDP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_BORDERO_PAGBDP_ID: TIntegerField
      FieldName = 'BDP_ID'
      Origin = 'BDP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_BORDERO_PAGBDP_FORNECEDOR: TIntegerField
      FieldName = 'BDP_FORNECEDOR'
      Origin = 'BDP_FORNECEDOR'
    end
    object sqltmstmpfldREL_BORDERO_PAGBDP_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'BDP_DT_LANCAMENTO'
      Origin = 'BDP_DT_LANCAMENTO'
    end
    object fdqryREL_BORDERO_PAGBDP_DT_EMISSAO: TDateField
      FieldName = 'BDP_DT_EMISSAO'
      Origin = 'BDP_DT_EMISSAO'
    end
    object fdqryREL_BORDERO_PAGBDP_QTDE_CHEQUE_EMITIDO: TIntegerField
      FieldName = 'BDP_QTDE_CHEQUE_EMITIDO'
      Origin = 'BDP_QTDE_CHEQUE_EMITIDO'
    end
    object fdqryREL_BORDERO_PAGBDP_VALOR_CHEQUE_EMITIDO: TBCDField
      FieldName = 'BDP_VALOR_CHEQUE_EMITIDO'
      Origin = 'BDP_VALOR_CHEQUE_EMITIDO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_BORDERO_PAGBDP_QUANTIDADE_PAGAMENTO: TIntegerField
      FieldName = 'BDP_QUANTIDADE_PAGAMENTO'
      Origin = 'BDP_QUANTIDADE_PAGAMENTO'
    end
    object fdqryREL_BORDERO_PAGBDP_VALOR_PAGAMENTO: TBCDField
      FieldName = 'BDP_VALOR_PAGAMENTO'
      Origin = 'BDP_VALOR_PAGAMENTO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_BORDERO_PAGBDP_QUANTIDADE_CREDITO: TIntegerField
      FieldName = 'BDP_QUANTIDADE_CREDITO'
      Origin = 'BDP_QUANTIDADE_CREDITO'
    end
    object fdqryREL_BORDERO_PAGBDP_VALOR_CREDITO: TBCDField
      FieldName = 'BDP_VALOR_CREDITO'
      Origin = 'BDP_VALOR_CREDITO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_BORDERO_PAGBDP_QUANTIDADE_JUROS: TIntegerField
      FieldName = 'BDP_QUANTIDADE_JUROS'
      Origin = 'BDP_QUANTIDADE_JUROS'
    end
    object fdqryREL_BORDERO_PAGBDP_VALOR_JUROS: TBCDField
      FieldName = 'BDP_VALOR_JUROS'
      Origin = 'BDP_VALOR_JUROS'
      Precision = 18
      Size = 2
    end
    object fdqryREL_BORDERO_PAGBDP_VALOR_TOTAL_PAGAR: TBCDField
      FieldName = 'BDP_VALOR_TOTAL_PAGAR'
      Origin = 'BDP_VALOR_TOTAL_PAGAR'
      Precision = 18
      Size = 2
    end
    object fdqryREL_BORDERO_PAGBDP_VALOR_PAGO_DINHEIRO: TBCDField
      FieldName = 'BDP_VALOR_PAGO_DINHEIRO'
      Origin = 'BDP_VALOR_PAGO_DINHEIRO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_BORDERO_PAGBDP_VALOR_PAGO_CARTAO: TBCDField
      FieldName = 'BDP_VALOR_PAGO_CARTAO'
      Origin = 'BDP_VALOR_PAGO_CARTAO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_BORDERO_PAGBDP_QTDE_CHEQUE_REC: TIntegerField
      FieldName = 'BDP_QTDE_CHEQUE_REC'
      Origin = 'BDP_QTDE_CHEQUE_REC'
    end
    object fdqryREL_BORDERO_PAGBDP_VALOR_PAGO_CHEQUE_REC: TBCDField
      FieldName = 'BDP_VALOR_PAGO_CHEQUE_REC'
      Origin = 'BDP_VALOR_PAGO_CHEQUE_REC'
      Precision = 18
      Size = 2
    end
    object fdqryREL_BORDERO_PAGBDP_VALOR_PAGO_TOTAL: TBCDField
      FieldName = 'BDP_VALOR_PAGO_TOTAL'
      Origin = 'BDP_VALOR_PAGO_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryREL_BORDERO_PAGBDP_USUARIO: TIntegerField
      FieldName = 'BDP_USUARIO'
      Origin = 'BDP_USUARIO'
    end
    object fdqryREL_BORDERO_PAGBDP_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'BDP_STATUS'
      Origin = 'BDP_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 9
    end
    object fdqryREL_BORDERO_PAGFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_BORDERO_PAGBDP_VALOR_DESCONTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'BDP_VALOR_DESCONTO'
      Origin = 'BDP_VALOR_DESCONTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object frxdbdtstREL_BORDERO_PAG: TfrxDBDataset
    UserName = 'frxDBDatasetREL_BORDERO_PAG'
    CloseDataSource = False
    FieldAliases.Strings = (
      'BDP_EMPRESA=BDP_EMPRESA'
      'BDP_ID=BDP_ID'
      'BDP_FORNECEDOR=BDP_FORNECEDOR'
      'BDP_DT_LANCAMENTO=BDP_DT_LANCAMENTO'
      'BDP_DT_EMISSAO=BDP_DT_EMISSAO'
      'BDP_QTDE_CHEQUE_EMITIDO=BDP_QTDE_CHEQUE_EMITIDO'
      'BDP_VALOR_CHEQUE_EMITIDO=BDP_VALOR_CHEQUE_EMITIDO'
      'BDP_QUANTIDADE_PAGAMENTO=BDP_QUANTIDADE_PAGAMENTO'
      'BDP_VALOR_PAGAMENTO=BDP_VALOR_PAGAMENTO'
      'BDP_QUANTIDADE_CREDITO=BDP_QUANTIDADE_CREDITO'
      'BDP_VALOR_CREDITO=BDP_VALOR_CREDITO'
      'BDP_QUANTIDADE_JUROS=BDP_QUANTIDADE_JUROS'
      'BDP_VALOR_JUROS=BDP_VALOR_JUROS'
      'BDP_VALOR_TOTAL_PAGAR=BDP_VALOR_TOTAL_PAGAR'
      'BDP_VALOR_PAGO_DINHEIRO=BDP_VALOR_PAGO_DINHEIRO'
      'BDP_VALOR_PAGO_CARTAO=BDP_VALOR_PAGO_CARTAO'
      'BDP_QTDE_CHEQUE_REC=BDP_QTDE_CHEQUE_REC'
      'BDP_VALOR_PAGO_CHEQUE_REC=BDP_VALOR_PAGO_CHEQUE_REC'
      'BDP_VALOR_PAGO_TOTAL=BDP_VALOR_PAGO_TOTAL'
      'BDP_USUARIO=BDP_USUARIO'
      'BDP_STATUS=BDP_STATUS'
      'FOR_RSOCIAL_NOME=FOR_RSOCIAL_NOME'
      'BDP_VALOR_DESCONTO=BDP_VALOR_DESCONTO')
    DataSet = fdqryREL_BORDERO_PAG
    BCDToCurrency = False
    DataSetOptions = []
    Left = 904
    Top = 40
  end
  object fdqryLISTA_CONTA_BANCARIA_MOV: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoPagamento
    SQL.Strings = (
      'select '
      '    tb_conta_bancaria_mov.cbcm_empresa,'
      '    tb_conta_bancaria_mov.cbcm_status,'
      '    tb_conta_bancaria_mov.cbcm_id,'
      '    tb_conta_bancaria_mov.cbcm_banco,'
      '    tb_conta_bancaria_mov.cbcm_banco_agencia,'
      '    tb_conta_bancaria_mov.cbcm_numero_conta,'
      '    tb_conta_bancaria_mov.cbcm_debito_credito,'
      '    tb_conta_bancaria_mov.cbcm_dt_emissao,'
      '    tb_conta_bancaria_mov.cbcm_valor,'
      '    tb_conta_bancaria_mov.cbcm_compensado,'
      '    tb_conta_bancaria_mov.cbcm_dt_compensado,'
      '    tb_conta_bancaria_mov.cbcm_dt_agendado,'
      '    tb_conta_bancaria_mov.cbcm_usuario,'
      '    tb_conta_bancaria_mov.cbcm_dt_lancamento,'
      '    tb_conta_bancaria_mov.cbcm_historico,'
      '    tb_conta_bancaria_mov.cbcm_observacao,'
      '    tb_conta_bancaria_mov.cbcm_origem,'
      '    tb_conta_bancaria_mov.cbcm_id_origem,'
      '    tb_usuario.usu_nome'
      'from tb_conta_bancaria_mov'
      
        '   left outer join tb_usuario on (tb_conta_bancaria_mov.cbcm_usu' +
        'ario = tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_conta_bancaria_mov.cbcm_empresa = :cbcm_empresa)'
      '   and '
      '      (tb_conta_bancaria_mov.cbcm_origem = '#39'BD.PAG'#39')'
      '   and '
      '      (tb_conta_bancaria_mov.cbcm_id_origem = :cbcm_id_origem)'
      '   )'
      'order by tb_conta_bancaria_mov.cbcm_id desc')
    Left = 280
    Top = 40
    ParamData = <
      item
        Name = 'CBCM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CBCM_ID_ORIGEM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CONTA_BANCARIA_MOVCBCM_EMPRESA: TIntegerField
      FieldName = 'CBCM_EMPRESA'
      Origin = 'CBCM_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONTA_BANCARIA_MOVCBCM_ID: TIntegerField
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
      Alignment = taCenter
      DisplayLabel = 'Tipo'
      FieldName = 'CBCM_DEBITO_CREDITO'
      Origin = 'CBCM_DEBITO_CREDITO'
      Size = 1
    end
    object fdqryLISTA_CONTA_BANCARIA_MOVCBCM_DT_EMISSAO: TDateField
      Alignment = taCenter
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
      Alignment = taCenter
      DisplayLabel = 'Dt. Compensa'#231#227'o'
      FieldName = 'CBCM_DT_COMPENSADO'
      Origin = 'CBCM_DT_COMPENSADO'
    end
    object fdqryLISTA_CONTA_BANCARIA_MOVCBCM_DT_AGENDADO: TDateField
      Alignment = taCenter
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
      FieldName = 'CBCM_OBSERVACAO'
      Origin = 'CBCM_OBSERVACAO'
      Size = 100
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
  end
  object dsLISTA_CONTA_BANCARIA_MOV: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CONTA_BANCARIA_MOV
    Left = 472
    Top = 40
  end
  object fdqryLISTA_MOVIMENTO_CONTA: TFDQuery
    Connection = DMBase.fdconBase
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
      '      ('
      '        ((tb_movimento_conta.mov_origem = :mov_origem)'
      '        and'
      '        (tb_movimento_conta.mov_id_origem = :mov_id_origem))'
      '       or'
      '        ((tb_movimento_conta.mov_origem = '#39'CHQ.EMIT'#39')'
      '        and'
      
        '         (tb_movimento_conta.mov_id_origem in (select tb_cheque_' +
        'emitido.che_id'
      
        '                                                from tb_cheque_e' +
        'mitido'
      '                                                where'
      
        '                                                      (tb_cheque' +
        '_emitido.che_empresa = :mov_empresa)'
      '                                                   and '
      
        '                                                      (tb_cheque' +
        '_emitido.che_origem = :mov_origem)'
      '                                                   and '
      
        '                                                      (tb_cheque' +
        '_emitido.che_id_origem = :mov_id_origem)'
      '                                                )'
      '         )'
      '        )'
      '        or'
      '        ((tb_movimento_conta.mov_origem = '#39'TRANS.BANC'#39')'
      '        and'
      
        '         (tb_movimento_conta.mov_id_origem in (select tb_conta_b' +
        'ancaria_mov.cbcm_id'
      
        '                                                from tb_conta_ba' +
        'ncaria_mov'
      '                                                where'
      
        '                                                      (tb_conta_' +
        'bancaria_mov.cbcm_empresa = :mov_empresa)'
      '                                                   and '
      
        '                                                      (tb_conta_' +
        'bancaria_mov.cbcm_origem = :mov_origem)'
      '                                                   and '
      
        '                                                      (tb_conta_' +
        'bancaria_mov.cbcm_id_origem = :mov_id_origem)'
      '                                                )'
      '         )'
      '        )'
      '      )'
      '     '
      '   )'
      '   order by tb_movimento_conta.mov_id desc'
      '')
    Left = 680
    Top = 228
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
    Left = 680
    Top = 278
  end
  object fdqryTB_ECF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoPagamento
    SQL.Strings = (
      'select '
      '    tb_ecf.ecf_empresa,'
      '    tb_ecf.ecf_id,'
      '    tb_ecf.ecf_descricao,'
      '    tb_ecf.ecf_numero_serie,'
      '    tb_ecf.ecf_modelo,'
      '    tb_ecf.ecf_porta,'
      '    tb_ecf.ecf_velocidade,'
      '    tb_ecf.ecf_time_out,'
      '    tb_ecf.ecf_intervalo,'
      '    tb_ecf.ecf_md5,'
      '    tb_ecf.ecf_modelo_comercial,'
      '    tb_ecf.ecf_marca,'
      '    tb_ecf.ecf_numero_cx,'
      '    tb_ecf.ecf_status,'
      '    tb_ecf.ecf_data_cadastro,'
      '    tb_ecf.ecf_soft_house,'
      '    tb_ecf.ecf_codigo_consumidor,'
      '    tb_ecf.ecf_mensagem_cupom,'
      '    tb_ecf.ecf_qtde_max_inteiro,'
      '    tb_ecf.ecf_qtde_max_fracionado,'
      '    tb_ecf.ecf_imprimir_vendedor,'
      '    tb_ecf.ecf_vender_estoque_negativo,'
      '    tb_ecf.ecf_imprimir_debito,'
      '    tb_ecf.ecf_pedir_liberacao,'
      '    tb_ecf.ecf_lancar_cheque,'
      '    tb_ecf.ecf_bal_monitorar,'
      '    tb_ecf.ecf_bal_modelo,'
      '    tb_ecf.ecf_bal_porta,'
      '    tb_ecf.ecf_bal_velocidade,'
      '    tb_ecf.ecf_bal_data,'
      '    tb_ecf.ecf_bal_parity,'
      '    tb_ecf.ecf_bal_stop,'
      '    tb_ecf.ecf_bal_handshake,'
      '    tb_ecf.ecf_bal_time_out,'
      '    tb_ecf.ecf_bal_codigo,'
      '    tb_ecf.ecf_bal_inicio,'
      '    tb_ecf.ecf_bal_tamanho,'
      '    tb_ecf.ecf_bal_busca_peso,'
      '    tb_ecf.ecf_liberar_parcela,'
      '    tb_ecf.ecf_modelo_impressao,'
      '    tb_ecf.ecf_orcamento_modelo, '
      '    tb_ecf.ecf_orcamento_imp_bobina, '
      '    tb_ecf.ecf_orcamento_porta, '
      '    tb_ecf.ecf_orcamento_baud, '
      '    tb_ecf.ecf_orcamento_porta_rede,'
      '    tb_ecf.ecf_orcamento_imp_rede,'
      '    tb_ecf.ecf_orcamento_mostrar_preview,'
      '    tb_ecf.ecf_orcamento_mostrar_imp,'
      '    tb_ecf.ecf_solicita_tipo_movimento,'
      '    tb_ecf.ecf_permitir_alterar_preco,'
      '    tb_ecf.ecf_preco_padrao,'
      '    tb_ecf.ecf_informar_comissionado,'
      '    tb_ecf.ecf_ordem_impressao,'
      '    tb_ecf.ecf_arquivo_impressao,'
      '    tb_ecf.ecf_arquivo_promissoria,'
      '    tb_ecf.ecf_imprimir_ao_gravar,'
      '    tb_ecf.ecf_arquivo_san_sup,'
      '    tb_ecf.ecf_imprimir_nome_empresa,'
      '    tb_ecf.ecf_orcamento_venda_continua,'
      '    tb_ecf.ecf_orcamento_tipo_folha,'
      '    tb_ecf.ecf_tipo_promissoria,'
      '    tb_ecf.ecf_desc_padrao_tipo,'
      '    tb_ecf.ecf_desc_padrao_valor,'
      '    tb_ecf.ecf_alterar_desconto,'
      '    tb_ecf.ecf_restaurante,'
      '    tb_ecf.ecf_tempo_atualizacao,'
      '    tb_ecf.ecf_fechar_forma_cliente,'
      '    tb_ecf.ecf_gerar_movimentacao_item,'
      '    tb_ecf.ecf_tempo_consumindo,'
      '    tb_ecf.ecf_tempo_perdida,'
      '    tb_ecf.ecf_controlar_cartao_credito,'
      '    tb_ecf.ecf_controla_comanda,'
      '    tb_ecf.ecf_caminho_imagens,'
      '    tb_ecf.ecf_comida_kg,'
      '    tb_ecf.ecf_liberar_pendencia_fin,'
      '    tb_ecf.ecf_delivery,'
      '    tb_ecf.ecf_bina,'
      '    tb_ecf.ecf_caminho_bina,'
      '    tb_ecf.ecf_codigo_entregador,'
      '    tb_ecf.ecf_codigo_tx_entrega,'
      '    tb_ecf.ecf_tp_entrega,'
      '    tb_ecf.ecf_controla_mesa,'
      '    tb_ecf.ecf_pre_venda,'
      '    tb_ecf.ecf_nfce_serie,'
      '    tb_ecf.ecf_nfce_emitir_cartao,'
      '    tb_ecf.ecf_mostrar_qual_estoque,'
      '    tb_ecf.ecf_fc_cx_importado,'
      '    tb_ecf.ecf_fc_cx_por_data,'
      '    tb_ecf.ecf_qual_estoque_baixar,'
      '    tb_ecf.ecf_caixa'
      'from tb_ecf'
      'where '
      '   ('
      '      (tb_ecf.ecf_empresa = :ecf_empresa)'
      '   and '
      '      (tb_ecf.ecf_id = :ecf_id)'
      '   )')
    Left = 80
    Top = 281
    ParamData = <
      item
        Name = 'ECF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ECF_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_ECFECF_EMPRESA: TIntegerField
      FieldName = 'ECF_EMPRESA'
      Origin = 'ECF_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ECFECF_ID: TIntegerField
      FieldName = 'ECF_ID'
      Origin = 'ECF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ECFECF_DESCRICAO: TStringField
      FieldName = 'ECF_DESCRICAO'
      Origin = 'ECF_DESCRICAO'
      Size = 50
    end
    object fdqryTB_ECFECF_NUMERO_SERIE: TStringField
      FieldName = 'ECF_NUMERO_SERIE'
      Origin = 'ECF_NUMERO_SERIE'
      Size = 30
    end
    object fdqryTB_ECFECF_MODELO: TIntegerField
      FieldName = 'ECF_MODELO'
      Origin = 'ECF_MODELO'
    end
    object fdqryTB_ECFECF_PORTA: TStringField
      FieldName = 'ECF_PORTA'
      Origin = 'ECF_PORTA'
    end
    object fdqryTB_ECFECF_VELOCIDADE: TIntegerField
      FieldName = 'ECF_VELOCIDADE'
      Origin = 'ECF_VELOCIDADE'
    end
    object fdqryTB_ECFECF_TIME_OUT: TIntegerField
      FieldName = 'ECF_TIME_OUT'
      Origin = 'ECF_TIME_OUT'
    end
    object fdqryTB_ECFECF_INTERVALO: TIntegerField
      FieldName = 'ECF_INTERVALO'
      Origin = 'ECF_INTERVALO'
    end
    object fdqryTB_ECFECF_MD5: TStringField
      FieldName = 'ECF_MD5'
      Origin = 'ECF_MD5'
      Size = 50
    end
    object fdqryTB_ECFECF_MODELO_COMERCIAL: TStringField
      FieldName = 'ECF_MODELO_COMERCIAL'
      Origin = 'ECF_MODELO_COMERCIAL'
      Size = 30
    end
    object fdqryTB_ECFECF_MARCA: TStringField
      FieldName = 'ECF_MARCA'
      Origin = 'ECF_MARCA'
      Size = 30
    end
    object fdqryTB_ECFECF_NUMERO_CX: TStringField
      FieldName = 'ECF_NUMERO_CX'
      Origin = 'ECF_NUMERO_CX'
      Size = 3
    end
    object fdqryTB_ECFECF_STATUS: TStringField
      FieldName = 'ECF_STATUS'
      Origin = 'ECF_STATUS'
      Size = 1
    end
    object fdqryTB_ECFECF_DATA_CADASTRO: TDateField
      FieldName = 'ECF_DATA_CADASTRO'
      Origin = 'ECF_DATA_CADASTRO'
    end
    object fdqryTB_ECFECF_SOFT_HOUSE: TIntegerField
      FieldName = 'ECF_SOFT_HOUSE'
      Origin = 'ECF_SOFT_HOUSE'
    end
    object fdqryTB_ECFECF_CODIGO_CONSUMIDOR: TIntegerField
      FieldName = 'ECF_CODIGO_CONSUMIDOR'
      Origin = 'ECF_CODIGO_CONSUMIDOR'
    end
    object fdqryTB_ECFECF_MENSAGEM_CUPOM: TStringField
      FieldName = 'ECF_MENSAGEM_CUPOM'
      Origin = 'ECF_MENSAGEM_CUPOM'
      Size = 96
    end
    object fdqryTB_ECFECF_QTDE_MAX_INTEIRO: TIntegerField
      FieldName = 'ECF_QTDE_MAX_INTEIRO'
      Origin = 'ECF_QTDE_MAX_INTEIRO'
    end
    object fdqryTB_ECFECF_QTDE_MAX_FRACIONADO: TBCDField
      FieldName = 'ECF_QTDE_MAX_FRACIONADO'
      Origin = 'ECF_QTDE_MAX_FRACIONADO'
      Precision = 18
      Size = 3
    end
    object fdqryTB_ECFECF_IMPRIMIR_VENDEDOR: TStringField
      FieldName = 'ECF_IMPRIMIR_VENDEDOR'
      Origin = 'ECF_IMPRIMIR_VENDEDOR'
      Size = 1
    end
    object fdqryTB_ECFECF_VENDER_ESTOQUE_NEGATIVO: TStringField
      FieldName = 'ECF_VENDER_ESTOQUE_NEGATIVO'
      Origin = 'ECF_VENDER_ESTOQUE_NEGATIVO'
      Size = 1
    end
    object fdqryTB_ECFECF_IMPRIMIR_DEBITO: TStringField
      FieldName = 'ECF_IMPRIMIR_DEBITO'
      Origin = 'ECF_IMPRIMIR_DEBITO'
      Size = 1
    end
    object fdqryTB_ECFECF_PEDIR_LIBERACAO: TStringField
      FieldName = 'ECF_PEDIR_LIBERACAO'
      Origin = 'ECF_PEDIR_LIBERACAO'
      Size = 1
    end
    object fdqryTB_ECFECF_LANCAR_CHEQUE: TStringField
      FieldName = 'ECF_LANCAR_CHEQUE'
      Origin = 'ECF_LANCAR_CHEQUE'
      Size = 1
    end
    object fdqryTB_ECFECF_BAL_MONITORAR: TStringField
      FieldName = 'ECF_BAL_MONITORAR'
      Origin = 'ECF_BAL_MONITORAR'
      Size = 1
    end
    object fdqryTB_ECFECF_BAL_MODELO: TIntegerField
      FieldName = 'ECF_BAL_MODELO'
      Origin = 'ECF_BAL_MODELO'
    end
    object fdqryTB_ECFECF_BAL_PORTA: TStringField
      FieldName = 'ECF_BAL_PORTA'
      Origin = 'ECF_BAL_PORTA'
    end
    object fdqryTB_ECFECF_BAL_VELOCIDADE: TStringField
      FieldName = 'ECF_BAL_VELOCIDADE'
      Origin = 'ECF_BAL_VELOCIDADE'
      Size = 10
    end
    object fdqryTB_ECFECF_BAL_DATA: TStringField
      FieldName = 'ECF_BAL_DATA'
      Origin = 'ECF_BAL_DATA'
      Size = 10
    end
    object fdqryTB_ECFECF_BAL_PARITY: TIntegerField
      FieldName = 'ECF_BAL_PARITY'
      Origin = 'ECF_BAL_PARITY'
    end
    object fdqryTB_ECFECF_BAL_STOP: TIntegerField
      FieldName = 'ECF_BAL_STOP'
      Origin = 'ECF_BAL_STOP'
    end
    object fdqryTB_ECFECF_BAL_HANDSHAKE: TIntegerField
      FieldName = 'ECF_BAL_HANDSHAKE'
      Origin = 'ECF_BAL_HANDSHAKE'
    end
    object fdqryTB_ECFECF_BAL_TIME_OUT: TIntegerField
      FieldName = 'ECF_BAL_TIME_OUT'
      Origin = 'ECF_BAL_TIME_OUT'
    end
    object fdqryTB_ECFECF_BAL_CODIGO: TIntegerField
      FieldName = 'ECF_BAL_CODIGO'
      Origin = 'ECF_BAL_CODIGO'
    end
    object fdqryTB_ECFECF_BAL_INICIO: TIntegerField
      FieldName = 'ECF_BAL_INICIO'
      Origin = 'ECF_BAL_INICIO'
    end
    object fdqryTB_ECFECF_BAL_TAMANHO: TIntegerField
      FieldName = 'ECF_BAL_TAMANHO'
      Origin = 'ECF_BAL_TAMANHO'
    end
    object fdqryTB_ECFECF_LIBERAR_PARCELA: TStringField
      FieldName = 'ECF_LIBERAR_PARCELA'
      Origin = 'ECF_LIBERAR_PARCELA'
      Size = 10
    end
    object fdqryTB_ECFECF_MODELO_IMPRESSAO: TStringField
      FieldName = 'ECF_MODELO_IMPRESSAO'
      Origin = 'ECF_MODELO_IMPRESSAO'
      Size = 1
    end
    object fdqryTB_ECFECF_ORCAMENTO_MODELO: TStringField
      FieldName = 'ECF_ORCAMENTO_MODELO'
      Origin = 'ECF_ORCAMENTO_MODELO'
    end
    object fdqryTB_ECFECF_ORCAMENTO_IMP_BOBINA: TStringField
      FieldName = 'ECF_ORCAMENTO_IMP_BOBINA'
      Origin = 'ECF_ORCAMENTO_IMP_BOBINA'
      Size = 1
    end
    object fdqryTB_ECFECF_ORCAMENTO_PORTA: TStringField
      FieldName = 'ECF_ORCAMENTO_PORTA'
      Origin = 'ECF_ORCAMENTO_PORTA'
    end
    object fdqryTB_ECFECF_ORCAMENTO_BAUD: TStringField
      FieldName = 'ECF_ORCAMENTO_BAUD'
      Origin = 'ECF_ORCAMENTO_BAUD'
    end
    object fdqryTB_ECFECF_ORCAMENTO_PORTA_REDE: TStringField
      FieldName = 'ECF_ORCAMENTO_PORTA_REDE'
      Origin = 'ECF_ORCAMENTO_PORTA_REDE'
      Size = 50
    end
    object fdqryTB_ECFECF_ORCAMENTO_IMP_REDE: TStringField
      FieldName = 'ECF_ORCAMENTO_IMP_REDE'
      Origin = 'ECF_ORCAMENTO_IMP_REDE'
      Size = 1
    end
    object fdqryTB_ECFECF_ORCAMENTO_MOSTRAR_PREVIEW: TStringField
      FieldName = 'ECF_ORCAMENTO_MOSTRAR_PREVIEW'
      Origin = 'ECF_ORCAMENTO_MOSTRAR_PREVIEW'
      Size = 1
    end
    object fdqryTB_ECFECF_ORCAMENTO_MOSTRAR_IMP: TStringField
      FieldName = 'ECF_ORCAMENTO_MOSTRAR_IMP'
      Origin = 'ECF_ORCAMENTO_MOSTRAR_IMP'
      Size = 1
    end
    object fdqryTB_ECFECF_SOLICITA_TIPO_MOVIMENTO: TStringField
      FieldName = 'ECF_SOLICITA_TIPO_MOVIMENTO'
      Origin = 'ECF_SOLICITA_TIPO_MOVIMENTO'
      Size = 1
    end
    object fdqryTB_ECFECF_PERMITIR_ALTERAR_PRECO: TStringField
      FieldName = 'ECF_PERMITIR_ALTERAR_PRECO'
      Origin = 'ECF_PERMITIR_ALTERAR_PRECO'
      Size = 1
    end
    object fdqryTB_ECFECF_INFORMAR_COMISSIONADO: TStringField
      FieldName = 'ECF_INFORMAR_COMISSIONADO'
      Origin = 'ECF_INFORMAR_COMISSIONADO'
      Size = 1
    end
    object fdqryTB_ECFECF_ORDEM_IMPRESSAO: TStringField
      FieldName = 'ECF_ORDEM_IMPRESSAO'
      Origin = 'ECF_ORDEM_IMPRESSAO'
      Size = 1
    end
    object fdqryTB_ECFECF_ARQUIVO_IMPRESSAO: TStringField
      FieldName = 'ECF_ARQUIVO_IMPRESSAO'
      Origin = 'ECF_ARQUIVO_IMPRESSAO'
      Size = 255
    end
    object fdqryTB_ECFECF_ARQUIVO_PROMISSORIA: TStringField
      FieldName = 'ECF_ARQUIVO_PROMISSORIA'
      Origin = 'ECF_ARQUIVO_PROMISSORIA'
      Size = 255
    end
    object fdqryTB_ECFECF_IMPRIMIR_AO_GRAVAR: TStringField
      FieldName = 'ECF_IMPRIMIR_AO_GRAVAR'
      Origin = 'ECF_IMPRIMIR_AO_GRAVAR'
      Size = 1
    end
    object fdqryTB_ECFECF_ARQUIVO_SAN_SUP: TStringField
      FieldName = 'ECF_ARQUIVO_SAN_SUP'
      Origin = 'ECF_ARQUIVO_SAN_SUP'
      Size = 255
    end
    object fdqryTB_ECFECF_IMPRIMIR_NOME_EMPRESA: TStringField
      FieldName = 'ECF_IMPRIMIR_NOME_EMPRESA'
      Origin = 'ECF_IMPRIMIR_NOME_EMPRESA'
      Size = 1
    end
    object fdqryTB_ECFECF_ORCAMENTO_VENDA_CONTINUA: TStringField
      FieldName = 'ECF_ORCAMENTO_VENDA_CONTINUA'
      Origin = 'ECF_ORCAMENTO_VENDA_CONTINUA'
      Size = 1
    end
    object fdqryTB_ECFECF_ORCAMENTO_TIPO_FOLHA: TIntegerField
      FieldName = 'ECF_ORCAMENTO_TIPO_FOLHA'
      Origin = 'ECF_ORCAMENTO_TIPO_FOLHA'
    end
    object fdqryTB_ECFECF_TIPO_PROMISSORIA: TStringField
      FieldName = 'ECF_TIPO_PROMISSORIA'
      Origin = 'ECF_TIPO_PROMISSORIA'
      Size = 1
    end
    object fdqryTB_ECFECF_DESC_PADRAO_TIPO: TStringField
      FieldName = 'ECF_DESC_PADRAO_TIPO'
      Origin = 'ECF_DESC_PADRAO_TIPO'
      Size = 1
    end
    object fdqryTB_ECFECF_DESC_PADRAO_VALOR: TBCDField
      FieldName = 'ECF_DESC_PADRAO_VALOR'
      Origin = 'ECF_DESC_PADRAO_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ECFECF_ALTERAR_DESCONTO: TStringField
      FieldName = 'ECF_ALTERAR_DESCONTO'
      Origin = 'ECF_ALTERAR_DESCONTO'
      Size = 1
    end
    object fdqryTB_ECFECF_RESTAURANTE: TStringField
      FieldName = 'ECF_RESTAURANTE'
      Origin = 'ECF_RESTAURANTE'
      Size = 1
    end
    object fdqryTB_ECFECF_TEMPO_ATUALIZACAO: TIntegerField
      FieldName = 'ECF_TEMPO_ATUALIZACAO'
      Origin = 'ECF_TEMPO_ATUALIZACAO'
    end
    object fdqryTB_ECFECF_FECHAR_FORMA_CLIENTE: TStringField
      FieldName = 'ECF_FECHAR_FORMA_CLIENTE'
      Origin = 'ECF_FECHAR_FORMA_CLIENTE'
      Size = 1
    end
    object fdqryTB_ECFECF_GERAR_MOVIMENTACAO_ITEM: TStringField
      FieldName = 'ECF_GERAR_MOVIMENTACAO_ITEM'
      Origin = 'ECF_GERAR_MOVIMENTACAO_ITEM'
      Size = 1
    end
    object fdqryTB_ECFECF_BAL_BUSCA_PESO: TStringField
      FieldName = 'ECF_BAL_BUSCA_PESO'
      Origin = 'ECF_BAL_BUSCA_PESO'
      Size = 1
    end
    object fdqryTB_ECFECF_TEMPO_CONSUMINDO: TIntegerField
      FieldName = 'ECF_TEMPO_CONSUMINDO'
      Origin = 'ECF_TEMPO_CONSUMINDO'
    end
    object fdqryTB_ECFECF_TEMPO_PERDIDA: TIntegerField
      FieldName = 'ECF_TEMPO_PERDIDA'
      Origin = 'ECF_TEMPO_PERDIDA'
    end
    object fdqryTB_ECFECF_CONTROLAR_CARTAO_CREDITO: TStringField
      FieldName = 'ECF_CONTROLAR_CARTAO_CREDITO'
      Origin = 'ECF_CONTROLAR_CARTAO_CREDITO'
      Size = 1
    end
    object fdqryTB_ECFECF_CONTROLA_COMANDA: TStringField
      FieldName = 'ECF_CONTROLA_COMANDA'
      Origin = 'ECF_CONTROLA_COMANDA'
      Size = 1
    end
    object fdqryTB_ECFECF_CAMINHO_IMAGENS: TStringField
      FieldName = 'ECF_CAMINHO_IMAGENS'
      Origin = 'ECF_CAMINHO_IMAGENS'
      Size = 2000
    end
    object fdqryTB_ECFECF_COMIDA_KG: TIntegerField
      Alignment = taCenter
      FieldName = 'ECF_COMIDA_KG'
      Origin = 'ECF_COMIDA_KG'
    end
    object fdqryTB_ECFECF_LIBERAR_PENDENCIA_FIN: TStringField
      DisplayLabel = 'Libera'#231#227'o pend'#234'ncia financeira'
      FieldName = 'ECF_LIBERAR_PENDENCIA_FIN'
      Origin = 'ECF_LIBERAR_PENDENCIA_FIN'
      Size = 1
    end
    object fdqryTB_ECFECF_DELIVERY: TStringField
      FieldName = 'ECF_DELIVERY'
      Origin = 'ECF_DELIVERY'
      Size = 10
    end
    object fdqryTB_ECFECF_BINA: TStringField
      FieldName = 'ECF_BINA'
      Origin = 'ECF_BINA'
      Size = 1
    end
    object fdqryTB_ECFECF_CAMINHO_BINA: TStringField
      FieldName = 'ECF_CAMINHO_BINA'
      Origin = 'ECF_CAMINHO_BINA'
      Size = 2000
    end
    object fdqryTB_ECFECF_CODIGO_ENTREGADOR: TIntegerField
      FieldName = 'ECF_CODIGO_ENTREGADOR'
      Origin = 'ECF_CODIGO_ENTREGADOR'
    end
    object fdqryTB_ECFECF_CODIGO_TX_ENTREGA: TIntegerField
      FieldName = 'ECF_CODIGO_TX_ENTREGA'
      Origin = 'ECF_CODIGO_TX_ENTREGA'
    end
    object fdqryTB_ECFECF_TP_ENTREGA: TStringField
      FieldName = 'ECF_TP_ENTREGA'
      Origin = 'ECF_TP_ENTREGA'
      Size = 1
    end
    object fdqryTB_ECFECF_CONTROLA_MESA: TStringField
      FieldName = 'ECF_CONTROLA_MESA'
      Origin = 'ECF_CONTROLA_MESA'
      Size = 1
    end
    object fdqryTB_ECFECF_PRE_VENDA: TStringField
      FieldName = 'ECF_PRE_VENDA'
      Origin = 'ECF_PRE_VENDA'
      Size = 1
    end
    object fdqryTB_ECFECF_NFCE_SERIE: TIntegerField
      FieldName = 'ECF_NFCE_SERIE'
      Origin = 'ECF_NFCE_SERIE'
    end
    object fdqryTB_ECFECF_NFCE_EMITIR_CARTAO: TStringField
      FieldName = 'ECF_NFCE_EMITIR_CARTAO'
      Origin = 'ECF_NFCE_EMITIR_CARTAO'
      Size = 1
    end
    object fdqryTB_ECFECF_PRECO_PADRAO: TStringField
      FieldName = 'ECF_PRECO_PADRAO'
      Origin = 'ECF_PRECO_PADRAO'
      Size = 1
    end
    object fdqryTB_ECFECF_MOSTRAR_QUAL_ESTOQUE: TStringField
      FieldName = 'ECF_MOSTRAR_QUAL_ESTOQUE'
      Origin = 'ECF_MOSTRAR_QUAL_ESTOQUE'
      Size = 1
    end
    object fdqryTB_ECFECF_FC_CX_IMPORTADO: TStringField
      FieldName = 'ECF_FC_CX_IMPORTADO'
      Origin = 'ECF_FC_CX_IMPORTADO'
      Size = 1
    end
    object fdqryTB_ECFECF_FC_CX_POR_DATA: TStringField
      FieldName = 'ECF_FC_CX_POR_DATA'
      Origin = 'ECF_FC_CX_POR_DATA'
      Size = 1
    end
    object fdqryTB_ECFECF_QUAL_ESTOQUE_BAIXAR: TStringField
      FieldName = 'ECF_QUAL_ESTOQUE_BAIXAR'
      Origin = 'ECF_QUAL_ESTOQUE_BAIXAR'
      Size = 1
    end
    object fdqryTB_ECFECF_CAIXA: TIntegerField
      FieldName = 'ECF_CAIXA'
      Origin = 'ECF_CAIXA'
    end
  end
  object fdqryBORDERO_PAGAMENTO_CONFIG: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoPagamento
    SQL.Strings = (
      'select *'
      'from tb_bordero_pagamento_config'
      'where '
      '   ('
      '      (tb_bordero_pagamento_config.bpc_empresa = :bpc_empresa)'
      '   )')
    Left = 280
    Top = 281
    ParamData = <
      item
        Name = 'BPC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryBORDERO_PAGAMENTO_CONFIGBPC_EMPRESA: TIntegerField
      FieldName = 'BPC_EMPRESA'
      Origin = 'BPC_EMPRESA'
    end
    object fdqryBORDERO_PAGAMENTO_CONFIGBPC_LOCAL_PLANO_CONTAS: TStringField
      FieldName = 'BPC_LOCAL_PLANO_CONTAS'
      Origin = 'BPC_LOCAL_PLANO_CONTAS'
      Size = 1
    end
  end
  object dsBORDERO_PAGAMENTO_CONFIG: TDataSource
    AutoEdit = False
    DataSet = fdqryBORDERO_PAGAMENTO_CONFIG
    Left = 280
    Top = 332
  end
end
