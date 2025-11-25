object DMBorderoPagamento: TDMBorderoPagamento
  OldCreateOrder = False
  Height = 529
  Width = 1056
  object fdtrnsBorderoPagamento: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 89
    Top = 40
  end
  object fdqryLISTA_BORDERO_PAG: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoPagamento
    SQL.Strings = (
      'select '
      '    tb_bordero_pagamento.bdp_empresa,'
      '    tb_bordero_pagamento.bdp_id,'
      '    tb_bordero_pagamento.bdp_fechamento,'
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
      '    tb_bordero_pagamento.bdp_valor_mov_bancaria,'
      '    tb_bordero_pagamento.bdp_valor_total_pagar,'
      '    tb_bordero_pagamento.bdp_valor_pago_dinheiro,'
      '    tb_bordero_pagamento.bdp_valor_pago_cartao,'
      '    tb_bordero_pagamento.bdp_qtde_cheque_rec,'
      '    tb_bordero_pagamento.bdp_valor_pago_cheque_rec,'
      '    tb_bordero_pagamento.bdp_valor_pago_total,'
      '    tb_bordero_pagamento.bdp_usuario,'
      '    tb_bordero_pagamento.bdp_status,'
      '    tb_fornecedor.for_rsocial_nome'
      'from tb_bordero_pagamento'
      
        '   left outer join tb_fornecedor on (tb_bordero_pagamento.bdp_fo' +
        'rnecedor = tb_fornecedor.for_id)'
      'where '
      '   ('
      '      (tb_bordero_pagamento.bdp_empresa = :bdp_empresa)'
      '   and '
      '      (tb_bordero_pagamento.bdp_dt_emissao = :bdp_dt_emissao)'
      '   )'
      'order by tb_bordero_pagamento.bdp_id desc')
    Left = 89
    Top = 88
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
  end
  object fdqryTB_BORDERO_PAG: TFDQuery
    OnCalcFields = fdqryTB_BORDERO_PAGCalcFields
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
      '    tb_bordero_pagamento.bdp_valor_mov_bancaria,'
      '    tb_bordero_pagamento.bdp_valor_pago_dinheiro,'
      '    tb_bordero_pagamento.bdp_valor_pago_cartao,'
      '    tb_bordero_pagamento.bdp_qtde_cheque_rec,'
      '    tb_bordero_pagamento.bdp_valor_pago_cheque_rec,'
      '    tb_bordero_pagamento.bdp_valor_pago_total,'
      '    tb_bordero_pagamento.bdp_usuario,'
      '    tb_bordero_pagamento.bdp_status,'
      '    tb_bordero_pagamento.bdp_caixa,'
      '    tb_bordero_pagamento.bdp_conta,'
      '    tb_bordero_pagamento.bdp_gera_credito,'
      '    tb_bordero_pagamento.bdp_caixa_troco,'
      '    tb_bordero_pagamento.bdp_observacao'
      'from tb_bordero_pagamento'
      'where '
      '   ('
      '      (tb_bordero_pagamento.bdp_empresa = :bdp_empresa)'
      '   and '
      '      (tb_bordero_pagamento.bdp_id = :bdp_id)'
      '   )'
      'order by tb_bordero_pagamento.bdp_id desc')
    Left = 280
    Top = 88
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
    object fdqryTB_BORDERO_PAGBDP_GERA_CREDITO: TStringField
      DisplayLabel = 'Gerar Cr'#233'dito'
      FieldName = 'BDP_GERA_CREDITO'
      Origin = 'BDP_GERA_CREDITO'
      Size = 1
    end
    object fdqryTB_BORDERO_PAGBDP_CAIXA_TROCO: TIntegerField
      DisplayLabel = 'Caixa Troco'
      FieldName = 'BDP_CAIXA_TROCO'
      Origin = 'BDP_CAIXA_TROCO'
    end
    object fdqryTB_BORDERO_PAGBDP_OBSERVACAO: TStringField
      FieldName = 'BDP_OBSERVACAO'
      Origin = 'BDP_OBSERVACAO'
      Size = 5000
    end
  end
  object dsLISTA_BORDERO_PAG: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_BORDERO_PAG
    Left = 89
    Top = 135
  end
  object dsTB_BORDERO_PAG: TDataSource
    DataSet = fdqryTB_BORDERO_PAG
    Left = 280
    Top = 135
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
      '    tb_pagamento.pag_fornecedor,'
      '    tb_fornecedor.for_rsocial_nome,'
      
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
      
        '   left outer join tb_fornecedor on (tb_pagamento.pag_fornecedor' +
        ' = tb_fornecedor.for_id)'
      'where '
      '   ('
      '      (tb_bordero_pagamento_item.bpi_empresa = :bpi_empresa)'
      '   and '
      
        '      (tb_bordero_pagamento_item.bpi_bordero_pagamento = :bpi_bo' +
        'rdero_pagamento)'
      '   )'
      'order by tb_bordero_pagamento_item.bpi_sequencial')
    Left = 89
    Top = 183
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
    object fdqryLISTA_BORDERO_PAG_ITEMPAG_FORNECEDOR: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Fornecedor'
      FieldName = 'PAG_FORNECEDOR'
      Origin = 'PAG_FORNECEDOR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_PAG_ITEMFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsLISTA_BORDERO_PAG_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_BORDERO_PAG_ITEM
    Left = 89
    Top = 232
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
      
        '   left outer join tb_cliente on (tb_cheque_recebido.chr_cliente' +
        ' = tb_cliente.cli_id)'
      
        '   left outer join tb_banco on (tb_cheque_recebido.chr_banco = t' +
        'b_banco.bco_codigo_banco)'
      'where '
      '   ('
      '      (tb_bordero_pagamento_cheque.bpic_empresa = :bpic_empresa)'
      '   and '
      
        '      (tb_bordero_pagamento_cheque.bpic_bordero_pagamento = :bpi' +
        'c_bordero_pagamento)'
      '   )'
      'order by tb_bordero_pagamento_cheque.bpic_sequencial desc')
    Left = 280
    Top = 183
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
    Top = 232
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
      
        '    (coalesce(tb_pagamento.pag_valor, 0) - coalesce(tb_pagamento' +
        '.pag_valor_desconto, 0) + coalesce(tb_pagamento.pag_valor_acresc' +
        'imo, 0) ) valor_documento,'
      
        '    (select coalesce(valor_aberto, 0) from sp_pagamento_aberto(t' +
        'b_pagamento.pag_empresa, tb_pagamento.pag_id, current_date)) as ' +
        'VALOR_ABERTO,'
      '    tb_pagamento.pag_fornecedor,     '
      '    tb_fornecedor.for_rsocial_nome,'
      '    tb_pagamento.pag_conta_credito,'
      '    tb_plano_conta.plc_codigo,'
      '    tb_plano_conta.plc_descricao'
      'from tb_pagamento'
      
        '   left outer join tb_fornecedor on (tb_pagamento.pag_fornecedor' +
        ' = tb_fornecedor.for_id)'
      
        '   left outer join tb_plano_conta on (tb_pagamento.pag_conta_cre' +
        'dito = tb_plano_conta.plc_id)'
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
      
        '              left outer join tb_bordero_pagamento on (tb_border' +
        'o_pagamento_item.bpi_empresa = tb_bordero_pagamento.bdp_empresa)' +
        ' and (tb_bordero_pagamento_item.bpi_bordero_pagamento = tb_borde' +
        'ro_pagamento.bdp_id)'
      
        '            where (tb_bordero_pagamento_item.bpi_empresa = tb_pa' +
        'gamento.pag_empresa) and'
      '                  (tb_bordero_pagamento.bdp_status = '#39'D'#39') and'
      
        '                  (tb_bordero_pagamento_item.bpi_pagamento = tb_' +
        'pagamento.pag_id))'
      '       )'
      '   )'
      'order by tb_pagamento.pag_dt_vencimento'
      '')
    Left = 472
    Top = 88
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
    object fdqrySEL_PAGAMENTOSVALOR_DOCUMENTO: TBCDField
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
      DisplayLabel = 'Fornecedor'
      FieldName = 'PAG_FORNECEDOR'
      Origin = 'PAG_FORNECEDOR'
    end
    object fdqrySEL_PAGAMENTOSFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySEL_PAGAMENTOSPAG_CONTA_CREDITO: TIntegerField
      DisplayLabel = 'Plano Contas'
      FieldName = 'PAG_CONTA_CREDITO'
      Origin = 'PAG_CONTA_CREDITO'
    end
    object fdqrySEL_PAGAMENTOSPLC_CODIGO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo Plano Contas'
      FieldName = 'PLC_CODIGO'
      Origin = 'PLC_CODIGO'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqrySEL_PAGAMENTOSPLC_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Plano Contas'
      FieldName = 'PLC_DESCRICAO'
      Origin = 'PLC_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dsSEL_PAGAMENTOS: TDataSource
    DataSet = fdqrySEL_PAGAMENTOS
    Left = 472
    Top = 135
  end
  object dsLISTA_CHEQUE_EMITIDO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CHEQUE_EMITIDO
    Left = 472
    Top = 232
  end
  object fdqryLISTA_CHEQUE_EMITIDO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoPagamento
    SQL.Strings = (
      'select '
      '    tb_cheque_emitido.che_status,'
      '    tb_cheque_emitido.che_empresa,'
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
      'order by tb_cheque_emitido.che_id desc')
    Left = 472
    Top = 183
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
    object fdqryLISTA_CHEQUE_EMITIDOCHE_EMPRESA: TIntegerField
      FieldName = 'CHE_EMPRESA'
      Origin = 'CHE_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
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
      '    case tb_pagamento.pag_tipo when '#39'DP'#39' then '#39'DUP'#39
      '                               when '#39'JR'#39' then '#39'JUR'#39
      '                               when '#39'CR'#39' then '#39'CRE'#39
      '    end as pag_tipo,   '
      '    case tb_pagamento.pag_status when '#39'AB'#39' then '#39'ABERTO'#39' '
      '                                 when '#39'CN'#39' then '#39'CANCELADO'#39
      '                                 when '#39'BX'#39' then '#39'BAIXADO'#39
      
        '                                 when '#39'PP'#39' then '#39'PARC. BAIXADO'#39' ' +
        '   '
      '    end as pag_status, '
      '    tb_pagamento.pag_documento,'
      '    tb_pagamento.pag_dt_emissao,'
      '    tb_pagamento.pag_dt_vencimento,'
      '    tb_pagamento.pag_sistema,'
      
        '    case tb_pagamento.pag_tipo when '#39'DP'#39' then (coalesce(tb_pagam' +
        'ento.pag_valor, 0) - coalesce(tb_pagamento.pag_valor_desconto, 0' +
        ') + coalesce(tb_pagamento.pag_valor_acrescimo, 0) ) '
      
        '                               when '#39'CR'#39' then (coalesce(tb_pagam' +
        'ento.pag_valor, 0) - coalesce(tb_pagamento.pag_valor_desconto, 0' +
        ') + coalesce(tb_pagamento.pag_valor_acrescimo, 0) ) * -1 '
      '    end as VALOR_DOCUMENTO,'
      '    tb_fornecedor.for_id,'
      '    tb_fornecedor.for_rsocial_nome'
      'from tb_bordero_pagamento_item'
      
        '   left outer join tb_pagamento on (tb_bordero_pagamento_item.bp' +
        'i_empresa = tb_pagamento.pag_empresa) and (tb_bordero_pagamento_' +
        'item.bpi_pagamento = tb_pagamento.pag_id)'
      
        '   left outer join tb_fornecedor on (tb_pagamento.pag_fornecedor' +
        ' = tb_fornecedor.for_id)'
      'where  '
      '   ('
      '      (tb_bordero_pagamento_item.bpi_empresa = :bpi_empresa)'
      '   and '
      
        '      (tb_bordero_pagamento_item.bpi_bordero_pagamento = :bpi_bo' +
        'rdero)'
      '   )'
      ''
      'order by'
      
        ' case when :bpiOrdem = '#39'S'#39' then tb_bordero_pagamento_item.bpi_se' +
        'quencial end asc,'
      
        ' case when :bpiOrdem = '#39'C'#39' then tb_bordero_pagamento_item.bpi_va' +
        'lor_pago end asc,'
      
        ' case when :bpiOrdem = '#39'D'#39' then tb_bordero_pagamento_item.bpi_va' +
        'lor_pago end desc')
    Left = 680
    Top = 88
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
      end
      item
        Name = 'BPIORDEM'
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
    object fdqryREL_BORDERO_PAG_ITEMFOR_ID: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Fornecedor'
      FieldName = 'FOR_ID'
      Origin = 'FOR_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_BORDERO_PAG_ITEMFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_BORDERO_PAG_ITEMPAG_SISTEMA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PAG_SISTEMA'
      Origin = 'PAG_SISTEMA'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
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
      
        '   left outer join tb_cliente on (tb_cheque_recebido.chr_cliente' +
        ' = tb_cliente.cli_id)'
      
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
    Top = 135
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
    Top = 183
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
      'FOR_ID=FOR_ID'
      'FOR_RSOCIAL_NOME=FOR_RSOCIAL_NOME'
      'PAG_SISTEMA=PAG_SISTEMA')
    DataSet = fdqryREL_BORDERO_PAG_ITEM
    BCDToCurrency = False
    Left = 904
    Top = 88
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
    Left = 904
    Top = 135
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
    Left = 904
    Top = 183
  end
  object frxrprtREL_BORDERO_PAGAMENTO: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43418.596611585650000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;    '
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
      'procedure MasterData4OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha4.Color := $00EBEBEB'
      '  else'
      '   mmoLinha4.Color := clWhite;  '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 904
    Top = 280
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
      end
      item
        DataSet = frxdbREL_BORDERO_PAG_TRANS
        DataSetName = 'frxDBDatasetREL_BORDERO_PAG_TRANS'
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
    object RelBorderoPagamento: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 256
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 191.874101180000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo21: TfrxMemoView
          Top = 85.842609999999990000
          Width = 1046.929810000000000000
          Height = 105.031491180000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 1.559060000000000000
          Top = 3.779530000000001000
          Width = 449.764070000000000000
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
          Top = 38.015770000000010000
          Width = 449.764070000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Border'#244' n'#250'mero: [frxDBDatasetREL_BORDERO_PAG."BDP_ID"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          Left = 1.716760000000000000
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
          Left = 461.653977800000000000
          Top = 3.779530000000001000
          Width = 290.055118110000000000
          Height = 79.370078740000000000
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
          Left = 1.716760000000000000
          Top = 86.929190000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Dt. Emiss'#227'o:')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 90.031540000000000000
          Top = 86.929190000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DataSet = DMBorderoDeposito.frxdbdtstRELATORIO_BORDERO_DEPOSITO
          DataSetName = 'frxDBDatasetRELATORIO_BORDERO_DEPOSITO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG."BDP_DT_EMISSAO"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 1.125850000000000000
          Top = 109.929190000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Status:')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 52.157390000000000000
          Top = 109.606370000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DataSet = DMBorderoDeposito.frxdbdtstRELATORIO_BORDERO_DEPOSITO
          DataSetName = 'frxDBDatasetRELATORIO_BORDERO_DEPOSITO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG."BDP_STATUS"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 1.125850000000000000
          Top = 132.606370000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Fornecedor:')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 87.039580000000000000
          Top = 132.606370000000000000
          Width = 385.512060000000000000
          Height = 18.897650000000000000
          DataSet = DMBorderoDeposito.frxdbdtstRELATORIO_BORDERO_DEPOSITO
          DataSetName = 'frxDBDatasetRELATORIO_BORDERO_DEPOSITO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetREL_BORDERO_PAG."BDP_FORNECEDOR">] - [<frxDBDatase' +
              'tREL_BORDERO_PAG."FOR_RSOCIAL_NOME">]')
          ParentFont = False
        end
        object Memo72: TfrxMemoView
          Left = 336.157243540000000000
          Top = 64.252010000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[Page]')
          ParentFont = False
        end
        object Memo71: TfrxMemoView
          Left = 294.803340000000000000
          Top = 64.252010000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'g.:')
          ParentFont = False
        end
        object Memo56: TfrxMemoView
          Left = 1.000000000000000000
          Top = 155.102350000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Observa'#231#227'o:')
          ParentFont = False
        end
        object Memo98: TfrxMemoView
          Left = 86.913730000000000000
          Top = 155.102350000000000000
          Width = 667.512060000000000000
          Height = 32.897650000000000000
          DataSet = DMBorderoDeposito.frxdbdtstRELATORIO_BORDERO_DEPOSITO
          DataSetName = 'frxDBDatasetRELATORIO_BORDERO_DEPOSITO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG."BDP_OBSERVACAO"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 24.566929130000000000
        Top = 355.275820000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
        DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 24.566929130000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object frxDBDatasetREL_BORDERO_PAG_ITEMPAG_STATUS: TfrxMemoView
          Left = 1.716760000000000000
          Top = 4.779530000000022000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          DataField = 'PAG_STATUS'
          DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_ITEM."PAG_STATUS"]')
          ParentFont = False
        end
        object frxDBDatasetREL_BORDERO_PAG_ITEMPAG_TIPO: TfrxMemoView
          Left = 74.385900000000000000
          Top = 4.779530000000022000
          Width = 34.015770000000000000
          Height = 15.118120000000000000
          DataField = 'PAG_TIPO'
          DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_ITEM."PAG_TIPO"]')
          ParentFont = False
        end
        object frxDBDatasetREL_BORDERO_PAG_ITEMPAG_DOCUMENTO: TfrxMemoView
          Left = 107.756030000000000000
          Top = 4.779530000000022000
          Width = 98.267780000000000000
          Height = 15.118120000000000000
          DataField = 'PAG_DOCUMENTO'
          DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_ITEM."PAG_DOCUMENTO"]')
          ParentFont = False
        end
        object frxDBDatasetREL_BORDERO_PAG_ITEMPAG_DT_EMISSAO: TfrxMemoView
          Left = 206.055350000000000000
          Top = 4.779530000000022000
          Width = 60.472426300000000000
          Height = 15.118120000000000000
          DataField = 'PAG_DT_EMISSAO'
          DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_ITEM."PAG_DT_EMISSAO"]')
          ParentFont = False
        end
        object frxDBDatasetREL_BORDERO_PAG_ITEMPAG_DT_VENCIMENTO: TfrxMemoView
          Left = 266.984540000000000000
          Top = 4.779530000000022000
          Width = 60.472426300000000000
          Height = 15.118120000000000000
          DataField = 'PAG_DT_VENCIMENTO'
          DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_ITEM."PAG_DT_VENCIMENTO"]')
          ParentFont = False
        end
        object frxDBDatasetREL_BORDERO_PAG_ITEMVALOR_DOCUMENTO: TfrxMemoView
          Left = 326.913730000000000000
          Top = 4.779530000000022000
          Width = 90.708720000000000000
          Height = 15.118120000000000000
          DataField = 'VALOR_DOCUMENTO'
          DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_ITEM."VALOR_DOCUMENTO"]')
          ParentFont = False
        end
        object Memo74: TfrxMemoView
          Left = 416.811380000000000000
          Top = 4.779530000000022000
          Width = 34.015770000000000000
          Height = 15.118120000000000000
          DataField = 'PAG_SISTEMA'
          DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_ITEM."PAG_SISTEMA"]')
          ParentFont = False
        end
        object mmFornecedor: TfrxMemoView
          Left = 450.811380000000000000
          Top = 4.779530000000022000
          Width = 304.252010000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              '[frxDBDatasetREL_BORDERO_PAG_ITEM."FOR_ID"] - [frxDBDatasetREL_B' +
              'ORDERO_PAG_ITEM."FOR_RSOCIAL_NOME"]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Height = 58.582677170000000000
        Top = 272.126160000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetREL_BORDERO_PAG_ITEM."BPI_EMPRESA"'
        object Memo2: TfrxMemoView
          Left = 1.716760000000000000
          Width = 755.906000000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Pagamento(s)')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          Align = baWidth
          Width = 1.716760000000000000
          Height = 58.582677170000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Align = baBottom
          Left = 1.716760000000000000
          Top = 33.259842520000000000
          Width = 71.811070000000000000
          Height = 25.322834650000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Status')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Align = baBottom
          Left = 74.385900000000000000
          Top = 33.259842520000000000
          Width = 34.015770000000000000
          Height = 25.322834650000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Tp')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Align = baBottom
          Left = 107.756030000000000000
          Top = 33.259842520000000000
          Width = 98.267780000000000000
          Height = 25.322834650000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'N'#186' Documento')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          Align = baBottom
          Left = 206.055350000000000000
          Top = 33.259842520000000000
          Width = 60.472426300000000000
          Height = 25.322834650000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Emiss'#227'o')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          Align = baBottom
          Left = 266.984540000000000000
          Top = 33.259842520000000000
          Width = 60.472426300000000000
          Height = 25.322834650000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Vcto')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Align = baBottom
          Left = 326.913730000000000000
          Top = 33.259842520000000000
          Width = 90.708720000000000000
          Height = 25.322834650000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Documento')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Align = baBottom
          Left = 451.811380000000000000
          Top = 33.259842520000000000
          Width = 304.252010000000000000
          Height = 25.322834650000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Fornecedor')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Align = baBottom
          Left = 417.811380000000000000
          Top = 33.259842520000000000
          Width = 34.015770000000000000
          Height = 25.322834650000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Tipo')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupHeader2: TfrxGroupHeader
        FillType = ftBrush
        Height = 58.582677170000000000
        Top = 449.764070000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO."CHE_EMPRESA"'
        object Memo31: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 58.582677170000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo1: TfrxMemoView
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
            'Cheque(s) Emitido(s)')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo32: TfrxMemoView
          Left = 1.716760000000000000
          Top = 34.283464569999980000
          Width = 71.811070000000000000
          Height = 24.566929130000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Status')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo33: TfrxMemoView
          Left = 74.385900000000000000
          Top = 34.283464569999980000
          Width = 75.590546300000000000
          Height = 24.566929130000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'N'#186' Cheque')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo34: TfrxMemoView
          Left = 149.756030000000000000
          Top = 34.283464569999980000
          Width = 60.472416540000000000
          Height = 24.566929130000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'N'#186' Conta')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo35: TfrxMemoView
          Left = 210.141930000000000000
          Top = 34.283464569999980000
          Width = 56.692950000000000000
          Height = 24.566929130000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Ag'#234'ncia')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo36: TfrxMemoView
          Left = 267.055350000000000000
          Top = 34.283464569999980000
          Width = 60.472426300000000000
          Height = 24.566929130000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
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
        object Memo37: TfrxMemoView
          Left = 327.504020000000000000
          Top = 34.283464569999980000
          Width = 60.472426300000000000
          Height = 24.566929130000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Vcto')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo38: TfrxMemoView
          Left = 387.590910000000000000
          Top = 34.283464569999980000
          Width = 90.708720000000000000
          Height = 24.566929130000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Cheque')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo39: TfrxMemoView
          Left = 479.614410000000000000
          Top = 34.283464569999980000
          Width = 275.905690000000000000
          Height = 24.566929130000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Nome Banco')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData2: TfrxMasterData
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 532.913730000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData2OnBeforePrint'
        DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
        DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
        RowCount = 0
        object mmoLinha2: TfrxMemoView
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
        object frxDBDatasetREL_BORDERO_PAG_CH_EMITIDOCHE_STATUS: TfrxMemoView
          Left = 1.716760000000000000
          Top = 4.913385830000038000
          Width = 71.811070000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO."CHE_STATUS"]')
          ParentFont = False
        end
        object frxDBDatasetREL_BORDERO_PAG_CH_EMITIDOCHE_NUMERO_CHEQUE: TfrxMemoView
          Left = 74.385900000000000000
          Top = 4.913385830000038000
          Width = 75.590546300000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO."CHE_NUMERO_CHEQUE"]')
          ParentFont = False
        end
        object frxDBDatasetREL_BORDERO_PAG_CH_EMITIDOCHE_CONTA_BANCARIA: TfrxMemoView
          Left = 149.756030000000000000
          Top = 4.913385830000038000
          Width = 60.472416540000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO."CHE_CONTA_BANCARIA"]')
          ParentFont = False
        end
        object frxDBDatasetREL_BORDERO_PAG_CH_EMITIDOCHE_BANCO_AGENCIA: TfrxMemoView
          Left = 210.141930000000000000
          Top = 4.913385830000038000
          Width = 56.692950000000000000
          Height = 15.118110240000000000
          DataField = 'CHE_BANCO_AGENCIA'
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO."CHE_BANCO_AGENCIA"]')
          ParentFont = False
        end
        object frxDBDatasetREL_BORDERO_PAG_CH_EMITIDOCHE_DT_EMISSAO: TfrxMemoView
          Left = 267.055350000000000000
          Top = 4.913385830000038000
          Width = 60.472426300000000000
          Height = 15.118110240000000000
          DataField = 'CHE_DT_EMISSAO'
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO."CHE_DT_EMISSAO"]')
          ParentFont = False
        end
        object frxDBDatasetREL_BORDERO_PAG_CH_EMITIDOCHE_DT_VENCIMENTO: TfrxMemoView
          Left = 327.504020000000000000
          Top = 4.913385830000038000
          Width = 60.472426300000000000
          Height = 15.118110240000000000
          DataField = 'CHE_DT_VENCIMENTO'
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO."CHE_DT_VENCIMENTO"]')
          ParentFont = False
        end
        object frxDBDatasetREL_BORDERO_PAG_CH_EMITIDOCHE_VALOR_CHEQUE: TfrxMemoView
          Left = 387.590910000000000000
          Top = 4.913385830000038000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          DataField = 'CHE_VALOR_CHEQUE'
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO."CHE_VALOR_CHEQUE"]')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          Left = 479.614410000000000000
          Top = 4.913385830000038000
          Width = 336.377952760000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO."CHE_BANCO">] - [<frxDB' +
              'DatasetREL_BORDERO_PAG_CH_EMITIDO."BCO_NOME_BANCO">]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 404.409710000000000000
        Width = 755.906000000000000000
        object Memo30: TfrxMemoView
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
        object Memo26: TfrxMemoView
          Left = 1.716760000000000000
          Top = 3.000000000000000000
          Width = 90.708720000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Qtde registro(s):')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 92.165430000000000000
          Top = 3.000000000000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[COUNT(MasterData1)]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 191.393886300000000000
          Top = 3.000000000000000000
          Width = 136.063080000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Pagamento(s):')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 326.913730000000000000
          Top = 3.000000000000000000
          Width = 90.708720000000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetREL_BORDERO_PAG_ITEM."VALOR_DOCUMENTO">,Master' +
              'Data1)]')
          ParentFont = False
        end
      end
      object GroupFooter2: TfrxGroupFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 578.268090000000000000
        Width = 755.906000000000000000
        object Memo40: TfrxMemoView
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
        object Memo41: TfrxMemoView
          Left = 1.716760000000000000
          Top = 3.000000000000000000
          Width = 90.708720000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Qtde registro(s):')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          Left = 92.165430000000000000
          Top = 3.000000000000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[COUNT(MasterData2)]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          Left = 240.574776300000000000
          Top = 3.000000000000000000
          Width = 147.401670000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Cheque(s) Emitido(s):')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          Left = 387.590910000000000000
          Top = 3.000000000000000000
          Width = 90.708720000000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO."CHE_VALOR_CHEQUE">' +
              ',MasterData2)]')
          ParentFont = False
        end
      end
      object GroupHeader3: TfrxGroupHeader
        FillType = ftBrush
        Height = 58.582677170000000000
        Top = 623.622450000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetREL_BORDERO_PAG_CHEQUE."BPIC_EMPRESA"'
        object Memo46: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 58.582677170000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo47: TfrxMemoView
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
            'Cheque(s) Recebido(s)')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo48: TfrxMemoView
          Left = 1.716760000000000000
          Top = 34.283464569999980000
          Width = 71.811070000000000000
          Height = 23.433070870000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Status')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo49: TfrxMemoView
          Left = 74.385900000000000000
          Top = 34.283464569999980000
          Width = 75.590546300000000000
          Height = 23.433070870000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'N'#186' Cheque')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo50: TfrxMemoView
          Left = 149.756030000000000000
          Top = 34.283464569999980000
          Width = 60.472416540000000000
          Height = 23.433070870000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'N'#186' Conta')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo51: TfrxMemoView
          Left = 210.141930000000000000
          Top = 34.283464569999980000
          Width = 56.692950000000000000
          Height = 23.433070870000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Ag'#234'ncia')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo52: TfrxMemoView
          Left = 267.055350000000000000
          Top = 34.283464569999980000
          Width = 60.472426300000000000
          Height = 23.433070870000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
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
        object Memo53: TfrxMemoView
          Left = 327.984540000000000000
          Top = 34.283464569999980000
          Width = 60.472426300000000000
          Height = 23.433070870000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Vcto')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo54: TfrxMemoView
          Left = 387.590910000000000000
          Top = 34.283464569999980000
          Width = 90.708720000000000000
          Height = 23.433070870000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Cheque')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo55: TfrxMemoView
          Left = 479.614410000000000000
          Top = 34.283464569999980000
          Width = 124.724490000000000000
          Height = 23.433070870000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Nome Banco')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo70: TfrxMemoView
          Left = 605.906000000000000000
          Top = 34.283464569999980000
          Width = 149.291338580000000000
          Height = 23.433070870000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Cliente')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData3: TfrxMasterData
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 706.772110000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData3OnBeforePrint'
        DataSet = frxdbdtstREL_BORDERO_PAG_CHEQUE
        DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CHEQUE'
        RowCount = 0
        object mmoLinha3: TfrxMemoView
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
        object Memo57: TfrxMemoView
          Left = 1.716760000000000000
          Top = 4.913385830000038000
          Width = 71.811070000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_CHEQUE."CHR_STATUS"]')
          ParentFont = False
        end
        object Memo58: TfrxMemoView
          Left = 74.385900000000000000
          Top = 4.913385830000038000
          Width = 75.590546300000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_CHEQUE."CHR_NUMERO_CHEQUE"]')
          ParentFont = False
        end
        object Memo59: TfrxMemoView
          Left = 149.756030000000000000
          Top = 4.913385830000038000
          Width = 60.472416540000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_CHEQUE."CHR_NUMERO_CONTA"]')
          ParentFont = False
        end
        object Memo60: TfrxMemoView
          Left = 210.141930000000000000
          Top = 4.913385830000038000
          Width = 56.692950000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_CHEQUE."CHR_NUMERO_AGENCIA"]')
          ParentFont = False
        end
        object Memo61: TfrxMemoView
          Left = 267.055350000000000000
          Top = 4.913385830000038000
          Width = 60.472426300000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_CHEQUE."CHR_DT_EMISSAO"]')
          ParentFont = False
        end
        object Memo62: TfrxMemoView
          Left = 327.984540000000000000
          Top = 4.913385830000038000
          Width = 60.472426300000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_CHEQUE."CHR_DT_VENCIMENTO"]')
          ParentFont = False
        end
        object Memo63: TfrxMemoView
          Left = 387.590910000000000000
          Top = 4.913385830000038000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_CHEQUE."CHR_VALOR_CHEQUE"]')
          ParentFont = False
        end
        object Memo64: TfrxMemoView
          Left = 479.614410000000000000
          Top = 4.913385830000038000
          Width = 124.724490000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetREL_BORDERO_PAG_CHEQUE."CHR_BANCO">] - [<frxDBData' +
              'setREL_BORDERO_PAG_CHEQUE."BCO_NOME_BANCO">]')
          ParentFont = False
        end
        object frxDBDatasetREL_BORDERO_PAG_CHEQUECHR_CLIENTE: TfrxMemoView
          Left = 605.906000000000000000
          Top = 4.913385830000038000
          Width = 149.291338582677000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CHEQUE
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CHEQUE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetREL_BORDERO_PAG_CHEQUE."CHR_CLIENTE">] - [<frxDBDa' +
              'tasetREL_BORDERO_PAG_CHEQUE."CLI_RSOCIAL_NOME">]')
          ParentFont = False
        end
      end
      object GroupFooter3: TfrxGroupFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 752.126470000000000000
        Width = 755.906000000000000000
        object Memo65: TfrxMemoView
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
        object Memo66: TfrxMemoView
          Left = 1.716760000000000000
          Top = 3.000000000000000000
          Width = 90.708720000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Qtde registro(s):')
          ParentFont = False
        end
        object Memo67: TfrxMemoView
          Left = 95.165430000000000000
          Top = 3.000000000000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[COUNT(MasterData3)]')
          ParentFont = False
        end
        object Memo68: TfrxMemoView
          Left = 233.015716300000000000
          Top = 3.000000000000000000
          Width = 154.960730000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Cheque(s) Recebido(s):')
          ParentFont = False
        end
        object Memo69: TfrxMemoView
          Left = 387.590910000000000000
          Top = 3.000000000000000000
          Width = 90.708720000000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetREL_BORDERO_PAG_CHEQUE."CHR_VALOR_CHEQUE">,Mas' +
              'terData3)]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        Height = 75.590600000000000000
        Top = 1009.134510000000000000
        Width = 755.906000000000000000
        object frxDBDatasetREL_BORDERO_PAGBDP_VALOR_TOTAL_PAGAR: TfrxMemoView
          Left = 0.716760000000000000
          Top = 55.692949999999770000
          Width = 83.527559060000000000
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
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG."BDP_VALOR_TOTAL_PAGAR"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo75: TfrxMemoView
          Left = 0.716760000000000000
          Top = 36.795300000000340000
          Width = 83.527559060000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Total '#224' Pagar')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo76: TfrxMemoView
          Left = 84.346630000000000000
          Top = 36.795300000000340000
          Width = 83.527559060000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Dinheiro')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo77: TfrxMemoView
          Left = 168.346630000000000000
          Top = 36.795300000000340000
          Width = 83.527559060000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Cart'#227'o')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo78: TfrxMemoView
          Left = 84.346630000000000000
          Top = 55.692949999999770000
          Width = 83.527559060000000000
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
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG."BDP_VALOR_PAGO_DINHEIRO"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo79: TfrxMemoView
          Left = 168.346630000000000000
          Top = 55.692949999999770000
          Width = 83.527559060000000000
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
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG."BDP_VALOR_PAGO_CARTAO"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo80: TfrxMemoView
          Left = 252.260050000000000000
          Top = 55.692949999999770000
          Width = 83.527559060000000000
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
          HAlign = haCenter
          Memo.UTF8W = (
            
              '[<frxDBDatasetREL_BORDERO_PAG."BDP_VALOR_CHEQUE_EMITIDO">+<frxDB' +
              'DatasetREL_BORDERO_PAG."BDP_VALOR_PAGO_CHEQUE_REC">]')
          ParentFont = False
          WordWrap = False
        end
        object Memo81: TfrxMemoView
          Left = 252.260050000000000000
          Top = 36.795300000000340000
          Width = 83.527559060000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Cheque')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo82: TfrxMemoView
          Left = 420.307360000000000000
          Top = 36.795300000000340000
          Width = 83.527559060000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Juros Bx')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo83: TfrxMemoView
          Left = 504.236550000000000000
          Top = 36.795300000000340000
          Width = 83.527559060000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Cr'#233'dito Bx')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo84: TfrxMemoView
          Left = 420.307360000000000000
          Top = 55.692949999999770000
          Width = 83.527559060000000000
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
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG."BDP_VALOR_JUROS"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo85: TfrxMemoView
          Left = 504.236550000000000000
          Top = 55.692949999999770000
          Width = 83.527559060000000000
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
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG."BDP_VALOR_CREDITO"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo86: TfrxMemoView
          Left = 587.739979290000000000
          Top = 55.692949999999770000
          Width = 83.527559060000000000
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
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG."BDP_VALOR_PAGO_TOTAL"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo87: TfrxMemoView
          Left = 587.739979290000000000
          Top = 36.795300000000340000
          Width = 83.527559060000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Total Pago')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmTituloDif: TfrxMemoView
          Left = 671.425872990000000000
          Top = 36.795300000000340000
          Width = 83.527559060000000000
          Height = 18.897650000000000000
          OnBeforePrint = 'mmTituloDifOnBeforePrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Diferen'#231'a')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmTotalDif: TfrxMemoView
          Left = 671.425872990000000000
          Top = 55.692949999999770000
          Width = 83.527559060000000000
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
          HAlign = haCenter
          Memo.UTF8W = (
            
              '[<frxDBDatasetREL_BORDERO_PAG."BDP_VALOR_PAGO_TOTAL">-<frxDBData' +
              'setREL_BORDERO_PAG."BDP_VALOR_TOTAL_PAGAR">]')
          ParentFont = False
          WordWrap = False
        end
        object Memo73: TfrxMemoView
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
        object Memo112: TfrxMemoView
          Left = 336.000000000000000000
          Top = 55.692949999999770000
          Width = 83.527559060000000000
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
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG."BDP_VALOR_MOV_BANCARIA"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo113: TfrxMemoView
          Left = 336.000000000000000000
          Top = 36.660790000000020000
          Width = 83.527559060000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Tran. Banc.')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object GroupHeader4: TfrxGroupHeader
        FillType = ftBrush
        Height = 58.582677170000000000
        Top = 797.480830000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetREL_BORDERO_PAG_TRANS."CBCM_EMPRESA"'
        object Memo88: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 58.582677170000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo89: TfrxMemoView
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
            'Transf'#234'rencia(s) Banc'#225'ria(s)')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo90: TfrxMemoView
          Left = 1.716760000000000000
          Top = 34.283464569999980000
          Width = 71.811070000000000000
          Height = 23.433070870000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Status')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo91: TfrxMemoView
          Left = 74.385900000000000000
          Top = 34.283464569999980000
          Width = 75.590546300000000000
          Height = 23.433070870000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Tipo')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo92: TfrxMemoView
          Left = 149.756030000000000000
          Top = 34.283464569999980000
          Width = 60.472416540000000000
          Height = 23.433070870000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'N'#186' Conta')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo93: TfrxMemoView
          Left = 210.141930000000000000
          Top = 34.283464569999980000
          Width = 56.692950000000000000
          Height = 23.433070870000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Ag'#234'ncia')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo94: TfrxMemoView
          Left = 267.055350000000000000
          Top = 34.283464569999980000
          Width = 79.692896300000000000
          Height = 23.433070870000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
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
        object Memo95: TfrxMemoView
          Left = 346.984540000000000000
          Top = 34.283464569999980000
          Width = 79.692896300000000000
          Height = 23.433070870000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Compensa'#231#227'o')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo96: TfrxMemoView
          Left = 426.590910000000000000
          Top = 34.283464569999980000
          Width = 90.708720000000000000
          Height = 23.433070870000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Rcbto')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo97: TfrxMemoView
          Left = 519.614410000000000000
          Top = 34.283464569999980000
          Width = 234.330860000000000000
          Height = 23.433070870000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Nome Banco')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupFooter4: TfrxGroupFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 925.984850000000000000
        Width = 755.906000000000000000
        object Memo107: TfrxMemoView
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
        object Memo108: TfrxMemoView
          Left = 1.716760000000000000
          Top = 3.000000000000000000
          Width = 90.708720000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Qtde registro(s):')
          ParentFont = False
        end
        object Memo109: TfrxMemoView
          Left = 95.165430000000000000
          Top = 3.000000000000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[COUNT(MasterData4)]')
          ParentFont = False
        end
        object Memo110: TfrxMemoView
          Left = 234.716706300000000000
          Top = 3.000000000000000000
          Width = 191.960730000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Transfer'#234'ncia(s) Banc'#225'ria(s):')
          ParentFont = False
        end
        object Memo111: TfrxMemoView
          Left = 426.590910000000000000
          Top = 3.000000000000000000
          Width = 90.708720000000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetREL_BORDERO_PAG_TRANS."CBCM_VALOR">,MasterData' +
              '4)]')
          ParentFont = False
        end
      end
      object MasterData4: TfrxMasterData
        FillType = ftBrush
        Height = 22.677165350000000000
        Top = 880.630490000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData4OnBeforePrint'
        DataSet = frxdbREL_BORDERO_PAG_TRANS
        DataSetName = 'frxDBDatasetREL_BORDERO_PAG_TRANS'
        RowCount = 0
        object mmoLinha4: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 22.677165350000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo99: TfrxMemoView
          Left = 1.716760000000000000
          Top = 4.913385826771673000
          Width = 71.811070000000000000
          Height = 15.118110240000000000
          DataField = 'CBCM_STATUS'
          DataSet = frxdbREL_BORDERO_PAG_TRANS
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_TRANS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_TRANS."CBCM_STATUS"]')
          ParentFont = False
        end
        object Memo100: TfrxMemoView
          Left = 74.385900000000000000
          Top = 4.913385826771673000
          Width = 75.590546300000000000
          Height = 15.118110240000000000
          DataField = 'CBCM_DEBITO_CREDITO'
          DataSet = frxdbREL_BORDERO_PAG_TRANS
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_TRANS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_TRANS."CBCM_DEBITO_CREDITO"]')
          ParentFont = False
        end
        object Memo101: TfrxMemoView
          Left = 149.756030000000000000
          Top = 4.913385826771673000
          Width = 60.472416540000000000
          Height = 15.118110240000000000
          DataField = 'CBCM_NUMERO_CONTA'
          DataSet = frxdbREL_BORDERO_PAG_TRANS
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_TRANS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_TRANS."CBCM_NUMERO_CONTA"]')
          ParentFont = False
        end
        object Memo102: TfrxMemoView
          Left = 210.141930000000000000
          Top = 4.913385826771673000
          Width = 56.692950000000000000
          Height = 15.118110240000000000
          DataField = 'CBCM_BANCO_AGENCIA'
          DataSet = frxdbREL_BORDERO_PAG_TRANS
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_TRANS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_TRANS."CBCM_BANCO_AGENCIA"]')
          ParentFont = False
        end
        object Memo103: TfrxMemoView
          Left = 267.055350000000000000
          Top = 4.913385826771673000
          Width = 79.692896300000000000
          Height = 15.118110240000000000
          DataField = 'CBCM_DT_EMISSAO'
          DataSet = frxdbREL_BORDERO_PAG_TRANS
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_TRANS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_TRANS."CBCM_DT_EMISSAO"]')
          ParentFont = False
        end
        object Memo104: TfrxMemoView
          Left = 346.984540000000000000
          Top = 4.913385826771673000
          Width = 79.692896300000000000
          Height = 15.118110240000000000
          DataField = 'CBCM_DT_COMPENSADO'
          DataSet = frxdbREL_BORDERO_PAG_TRANS
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_TRANS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_TRANS."CBCM_DT_COMPENSADO"]')
          ParentFont = False
        end
        object Memo105: TfrxMemoView
          Left = 426.590910000000000000
          Top = 4.913385826771673000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          DataField = 'CBCM_VALOR'
          DataSet = frxdbREL_BORDERO_PAG_TRANS
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_TRANS'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_TRANS."CBCM_VALOR"]')
          ParentFont = False
        end
        object Memo106: TfrxMemoView
          Left = 519.614410000000000000
          Top = 4.913385830000038000
          Width = 234.126160000000000000
          Height = 15.118110240000000000
          DataField = 'BCO_NOME_BANCO'
          DataSet = frxdbREL_BORDERO_PAG_TRANS
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_TRANS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_TRANS."BCO_NOME_BANCO"]')
          ParentFont = False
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
      '    tb_bordero_pagamento.bdp_valor_mov_bancaria,'
      '    tb_bordero_pagamento.bdp_valor_pago_total,'
      '    tb_bordero_pagamento.bdp_usuario,'
      '    tb_bordero_pagamento.bdp_observacao,'
      '    case tb_bordero_pagamento.bdp_status when '#39'A'#39' then '#39'ATIVO'#39
      
        '                                         when '#39'C'#39' then '#39'CANCELAD' +
        'O'#39
      '    end as bdp_status,'
      '    tb_fornecedor.for_rsocial_nome'
      'from tb_bordero_pagamento'
      
        '   left outer join tb_fornecedor on (tb_bordero_pagamento.bdp_fo' +
        'rnecedor = tb_fornecedor.for_id)'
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
        Value = Null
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
    object fdqryREL_BORDERO_PAGBDP_VALOR_MOV_BANCARIA: TBCDField
      FieldName = 'BDP_VALOR_MOV_BANCARIA'
      Origin = 'BDP_VALOR_MOV_BANCARIA'
      Precision = 18
      Size = 2
    end
    object fdqryREL_BORDERO_PAGBDP_OBSERVACAO: TStringField
      FieldName = 'BDP_OBSERVACAO'
      Origin = 'BDP_OBSERVACAO'
      Size = 5000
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
      'BDP_VALOR_MOV_BANCARIA=BDP_VALOR_MOV_BANCARIA'
      'BDP_OBSERVACAO=BDP_OBSERVACAO')
    DataSet = fdqryREL_BORDERO_PAG
    BCDToCurrency = False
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
        'ovimento_conta.mov_conta_debito = tb_plano_conta_debito.plc_id)'
      
        '   left outer join tb_plano_conta tb_plano_conta_credito on (tb_' +
        'movimento_conta.mov_conta_credito = tb_plano_conta_credito.plc_i' +
        'd)'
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
    Left = 280
    Top = 280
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
    Left = 280
    Top = 330
  end
  object fdqryLISTA_MOV_CONTA_REALIZADO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoPagamento
    SQL.Strings = (
      'select '
      '    tb_mov_conta_realizado.movr_empresa,'
      '    tb_mov_conta_realizado.movr_movimento_conta,'
      '    tb_mov_conta_realizado.movr_sequencia,'
      '    tb_mov_conta_realizado.movr_plano_contas,'
      '    tb_mov_conta_realizado.movr_dt_emissao,'
      '    tb_mov_conta_realizado.movr_valor,'
      '    tb_mov_conta_realizado.movr_usuario,'
      '    tb_mov_conta_realizado.movr_dt_lancamento,'
      '    tb_mov_conta_realizado.movr_origem,'
      '    tb_mov_conta_realizado.movr_id_origem,'
      '    tb_plano_conta.plc_codigo,'
      '    tb_plano_conta.plc_descricao,'
      '    tb_plano_conta.plc_tipo_conta'
      'from tb_mov_conta_realizado'
      
        '   left outer join tb_plano_conta on (tb_mov_conta_realizado.mov' +
        'r_plano_contas = tb_plano_conta.plc_id)'
      'where '
      '   ('
      '      (tb_mov_conta_realizado.movr_empresa = :movr_empresa)'
      '   and '
      '      (tb_mov_conta_realizado.movr_origem = :movr_origem)'
      '   and '
      '      (tb_mov_conta_realizado.movr_id_origem = :movr_id_origem)'
      '   )'
      'order by tb_mov_conta_realizado.movr_sequencia')
    Left = 89
    Top = 282
    ParamData = <
      item
        Name = 'MOVR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MOVR_ORIGEM'
        DataType = ftString
        ParamType = ptInput
        Size = 30
      end
      item
        Name = 'MOVR_ID_ORIGEM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_MOV_CONTA_REALIZADOMOVR_EMPRESA: TIntegerField
      FieldName = 'MOVR_EMPRESA'
      Origin = 'MOVR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOMOVR_MOVIMENTO_CONTA: TIntegerField
      DisplayLabel = 'Mov. Conta'
      FieldName = 'MOVR_MOVIMENTO_CONTA'
      Origin = 'MOVR_MOVIMENTO_CONTA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOMOVR_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'MOVR_SEQUENCIA'
      Origin = 'MOVR_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOMOVR_PLANO_CONTAS: TIntegerField
      DisplayLabel = 'Plano Contas'
      FieldName = 'MOVR_PLANO_CONTAS'
      Origin = 'MOVR_PLANO_CONTAS'
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOMOVR_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'MOVR_DT_EMISSAO'
      Origin = 'MOVR_DT_EMISSAO'
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOMOVR_VALOR: TBCDField
      DisplayLabel = 'Valor '
      FieldName = 'MOVR_VALOR'
      Origin = 'MOVR_VALOR'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOMOVR_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'MOVR_USUARIO'
      Origin = 'MOVR_USUARIO'
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOMOVR_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data hora lan'#231'amento'
      FieldName = 'MOVR_DT_LANCAMENTO'
      Origin = 'MOVR_DT_LANCAMENTO'
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOMOVR_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'MOVR_ORIGEM'
      Origin = 'MOVR_ORIGEM'
      Size = 30
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOMOVR_ID_ORIGEM: TIntegerField
      DisplayLabel = 'C'#243'd. Origem'
      FieldName = 'MOVR_ID_ORIGEM'
      Origin = 'MOVR_ID_ORIGEM'
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOPLC_CODIGO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PLC_CODIGO'
      Origin = 'PLC_CODIGO'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOPLC_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Plano Conta'
      FieldName = 'PLC_DESCRICAO'
      Origin = 'PLC_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_MOV_CONTA_REALIZADOPLC_TIPO_CONTA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo'
      FieldName = 'PLC_TIPO_CONTA'
      Origin = 'PLC_TIPO_CONTA'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
  end
  object dsLISTA_MOV_CONTA_REALIZADO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_MOV_CONTA_REALIZADO
    Left = 89
    Top = 331
  end
  object fdqryREL_BORDERO_PAG_TRANS: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_conta_bancaria_mov.cbcm_empresa,'
      '    case tb_conta_bancaria_mov.cbcm_status when '#39'A'#39' then '#39'AGEN'#39
      '                                           when '#39'C'#39' then '#39'CANC'#39
      '                                           when '#39'P'#39' then '#39'COMP'#39
      '    end as cbcm_status,'
      '    tb_conta_bancaria_mov.cbcm_id,'
      '    tb_conta_bancaria_mov.cbcm_banco,'
      '    tb_conta_bancaria_mov.cbcm_banco_agencia,'
      '    tb_conta_bancaria_mov.cbcm_numero_conta,'
      
        '    case tb_conta_bancaria_mov.cbcm_debito_credito when '#39'C'#39' then' +
        ' '#39'CRE'#39
      
        '                                                   when '#39'D'#39' then' +
        ' '#39'DEB'#39
      '    end as cbcm_debito_credito,'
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
      '    tb_usuario.usu_nome,'
      '    tb_banco.bco_nome_banco'
      'from tb_conta_bancaria_mov'
      
        '   left outer join tb_usuario on (tb_conta_bancaria_mov.cbcm_usu' +
        'ario = tb_usuario.usu_id)'
      
        '   left outer join tb_banco on (tb_conta_bancaria_mov.cbcm_banco' +
        ' = tb_banco.bco_codigo_banco)'
      'where '
      '   ('
      '      (tb_conta_bancaria_mov.cbcm_empresa = :cbcm_empresa)'
      '   and '
      '      (tb_conta_bancaria_mov.cbcm_origem = '#39'BD.PAG'#39')'
      '   and '
      '      (tb_conta_bancaria_mov.cbcm_id_origem = :cbcm_id_origem)'
      '   )'
      'order by tb_conta_bancaria_mov.cbcm_id desc')
    Left = 680
    Top = 232
    ParamData = <
      item
        Name = 'CBCM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CBCM_ID_ORIGEM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryREL_BORDERO_PAG_TRANSCBCM_EMPRESA: TIntegerField
      FieldName = 'CBCM_EMPRESA'
      Origin = 'CBCM_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_BORDERO_PAG_TRANSCBCM_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CBCM_STATUS'
      Origin = 'CBCM_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 10
    end
    object fdqryREL_BORDERO_PAG_TRANSCBCM_ID: TIntegerField
      FieldName = 'CBCM_ID'
      Origin = 'CBCM_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_BORDERO_PAG_TRANSCBCM_BANCO: TStringField
      FieldName = 'CBCM_BANCO'
      Origin = 'CBCM_BANCO'
      Required = True
      Size = 10
    end
    object fdqryREL_BORDERO_PAG_TRANSCBCM_BANCO_AGENCIA: TStringField
      FieldName = 'CBCM_BANCO_AGENCIA'
      Origin = 'CBCM_BANCO_AGENCIA'
      Required = True
      Size = 15
    end
    object fdqryREL_BORDERO_PAG_TRANSCBCM_NUMERO_CONTA: TStringField
      FieldName = 'CBCM_NUMERO_CONTA'
      Origin = 'CBCM_NUMERO_CONTA'
      Required = True
      Size = 15
    end
    object fdqryREL_BORDERO_PAG_TRANSCBCM_DEBITO_CREDITO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CBCM_DEBITO_CREDITO'
      Origin = 'CBCM_DEBITO_CREDITO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 7
    end
    object fdqryREL_BORDERO_PAG_TRANSCBCM_DT_EMISSAO: TDateField
      FieldName = 'CBCM_DT_EMISSAO'
      Origin = 'CBCM_DT_EMISSAO'
    end
    object fdqryREL_BORDERO_PAG_TRANSCBCM_VALOR: TBCDField
      FieldName = 'CBCM_VALOR'
      Origin = 'CBCM_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryREL_BORDERO_PAG_TRANSCBCM_COMPENSADO: TStringField
      FieldName = 'CBCM_COMPENSADO'
      Origin = 'CBCM_COMPENSADO'
      Size = 1
    end
    object fdqryREL_BORDERO_PAG_TRANSCBCM_DT_COMPENSADO: TDateField
      FieldName = 'CBCM_DT_COMPENSADO'
      Origin = 'CBCM_DT_COMPENSADO'
    end
    object fdqryREL_BORDERO_PAG_TRANSCBCM_DT_AGENDADO: TDateField
      FieldName = 'CBCM_DT_AGENDADO'
      Origin = 'CBCM_DT_AGENDADO'
    end
    object fdqryREL_BORDERO_PAG_TRANSCBCM_USUARIO: TIntegerField
      FieldName = 'CBCM_USUARIO'
      Origin = 'CBCM_USUARIO'
    end
    object fdqryREL_BORDERO_PAG_TRANSCBCM_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'CBCM_DT_LANCAMENTO'
      Origin = 'CBCM_DT_LANCAMENTO'
    end
    object fdqryREL_BORDERO_PAG_TRANSCBCM_HISTORICO: TStringField
      FieldName = 'CBCM_HISTORICO'
      Origin = 'CBCM_HISTORICO'
      Size = 100
    end
    object fdqryREL_BORDERO_PAG_TRANSCBCM_OBSERVACAO: TStringField
      FieldName = 'CBCM_OBSERVACAO'
      Origin = 'CBCM_OBSERVACAO'
      Size = 1000
    end
    object fdqryREL_BORDERO_PAG_TRANSCBCM_ORIGEM: TStringField
      FieldName = 'CBCM_ORIGEM'
      Origin = 'CBCM_ORIGEM'
      Size = 30
    end
    object fdqryREL_BORDERO_PAG_TRANSCBCM_ID_ORIGEM: TIntegerField
      FieldName = 'CBCM_ID_ORIGEM'
      Origin = 'CBCM_ID_ORIGEM'
    end
    object fdqryREL_BORDERO_PAG_TRANSUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryREL_BORDERO_PAG_TRANSBCO_NOME_BANCO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'BCO_NOME_BANCO'
      Origin = 'BCO_NOME_BANCO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object frxdbREL_BORDERO_PAG_TRANS: TfrxDBDataset
    UserName = 'frxDBDatasetREL_BORDERO_PAG_TRANS'
    CloseDataSource = False
    FieldAliases.Strings = (
      'CBCM_EMPRESA=CBCM_EMPRESA'
      'CBCM_STATUS=CBCM_STATUS'
      'CBCM_ID=CBCM_ID'
      'CBCM_BANCO=CBCM_BANCO'
      'CBCM_BANCO_AGENCIA=CBCM_BANCO_AGENCIA'
      'CBCM_NUMERO_CONTA=CBCM_NUMERO_CONTA'
      'CBCM_DEBITO_CREDITO=CBCM_DEBITO_CREDITO'
      'CBCM_DT_EMISSAO=CBCM_DT_EMISSAO'
      'CBCM_VALOR=CBCM_VALOR'
      'CBCM_COMPENSADO=CBCM_COMPENSADO'
      'CBCM_DT_COMPENSADO=CBCM_DT_COMPENSADO'
      'CBCM_DT_AGENDADO=CBCM_DT_AGENDADO'
      'CBCM_USUARIO=CBCM_USUARIO'
      'CBCM_DT_LANCAMENTO=CBCM_DT_LANCAMENTO'
      'CBCM_HISTORICO=CBCM_HISTORICO'
      'CBCM_OBSERVACAO=CBCM_OBSERVACAO'
      'CBCM_ORIGEM=CBCM_ORIGEM'
      'CBCM_ID_ORIGEM=CBCM_ID_ORIGEM'
      'USU_NOME=USU_NOME'
      'BCO_NOME_BANCO=BCO_NOME_BANCO')
    DataSet = fdqryREL_BORDERO_PAG_TRANS
    BCDToCurrency = False
    Left = 904
    Top = 232
  end
  object fdqryIMPRIMIR_CHEQUE: TFDMemTable
    Active = True
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 904
    Top = 330
    object fdqryIMPRIMIR_CHEQUECHE_EMPRESA: TStringField
      FieldName = 'CHE_EMPRESA'
      Size = 255
    end
    object fdqryIMPRIMIR_CHEQUECHE_AGENCIA: TStringField
      FieldName = 'CHE_AGENCIA'
    end
    object fdqryIMPRIMIR_CHEQUECHE_BANCO: TStringField
      FieldName = 'CHE_BANCO'
      Size = 10
    end
    object fdqryIMPRIMIR_CHEQUECHE_CONTA: TStringField
      FieldName = 'CHE_CONTA'
      Size = 30
    end
    object fdqryIMPRIMIR_CHEQUECHE_NUMERO: TStringField
      FieldName = 'CHE_NUMERO'
    end
    object fdqryIMPRIMIR_CHEQUECHE_EXTENSO: TStringField
      FieldName = 'CHE_EXTENSO'
      Size = 255
    end
    object fdqryIMPRIMIR_CHEQUECHE_NOME_BANCO: TStringField
      FieldName = 'CHE_NOME_BANCO'
      Size = 255
    end
    object fdqryIMPRIMIR_CHEQUECHE_DATA: TStringField
      FieldName = 'CHE_DATA'
      Size = 100
    end
    object fdqryIMPRIMIR_CHEQUECHE_OBSERVACAO: TStringField
      FieldName = 'CHE_OBSERVACAO'
      Size = 255
    end
    object fdqryIMPRIMIR_CHEQUECHE_NOMINAL: TStringField
      FieldName = 'CHE_NOMINAL'
      Size = 255
    end
  end
  object frxdbIMPRIMIR_CHEQUE: TfrxDBDataset
    UserName = 'frxDBDatasetREL_IMP_CHEQUE'
    CloseDataSource = False
    FieldAliases.Strings = (
      'CHE_EMPRESA=CHE_EMPRESA'
      'CHE_AGENCIA=CHE_AGENCIA'
      'CHE_BANCO=CHE_BANCO'
      'CHE_CONTA=CHE_CONTA'
      'CHE_NUMERO=CHE_NUMERO'
      'CHE_EXTENSO=CHE_EXTENSO'
      'CHE_NOME_BANCO=CHE_NOME_BANCO'
      'CHE_DATA=CHE_DATA'
      'CHE_OBSERVACAO=CHE_OBSERVACAO'
      'CHE_NOMINAL=CHE_NOMINAL')
    DataSet = fdqryIMPRIMIR_CHEQUE
    BCDToCurrency = False
    Left = 904
    Top = 377
  end
  object frxIMPRIMIR_CHEQUE: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43451.560047719900000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 904
    Top = 425
    Datasets = <
      item
        DataSet = frxdbIMPRIMIR_CHEQUE
        DataSetName = 'frxDBDatasetREL_IMP_CHEQUE'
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
        Name = 'vExtenso'
        Value = Null
      end
      item
        Name = 'vDataCheque'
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
    object RelImprimirChequeEmitido: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      OnBeforePrint = 'Page1OnBeforePrint'
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 283.338590000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        DataSet = frxdbIMPRIMIR_CHEQUE
        DataSetName = 'frxDBDatasetREL_IMP_CHEQUE'
        RowCount = 0
        object Memo1: TfrxMemoView
          Left = 1.889763780000000000
          Top = 3.102350000000001000
          Width = 752.370130000000000000
          Height = 18.897650000000000000
          DataSet = frxdbIMPRIMIR_CHEQUE
          DataSetName = 'frxDBDatasetREL_IMP_CHEQUE'
          Memo.UTF8W = (
            'Empresa: [frxDBDatasetREL_IMP_CHEQUE."CHE_EMPRESA"]')
        end
        object Memo2: TfrxMemoView
          Left = 1.000000000000000000
          Top = 22.102350000000000000
          Width = 767.488250000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            
              'Banco: [frxDBDatasetREL_IMP_CHEQUE."CHE_BANCO"] - [frxDBDatasetR' +
              'EL_IMP_CHEQUE."CHE_NOME_BANCO"]')
        end
        object Memo3: TfrxMemoView
          Left = 2.000000000000000000
          Top = 41.102350000000000000
          Width = 752.370130000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            
              'Ag'#234'ncia: [frxDBDatasetREL_IMP_CHEQUE."CHE_AGENCIA"]             ' +
              '                         Conta: [frxDBDatasetREL_IMP_CHEQUE."CHE' +
              '_CONTA"]')
          Formats = <
            item
            end
            item
            end>
        end
        object Memo4: TfrxMemoView
          Left = 2.000000000000000000
          Top = 60.102350000000000000
          Width = 752.370130000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Cheque: [frxDBDatasetREL_IMP_CHEQUE."CHE_NUMERO"]')
        end
        object Memo6: TfrxMemoView
          Left = 2.000000000000000000
          Top = 88.102350000000000000
          Width = 752.370130000000000000
          Height = 82.440940000000000000
          Memo.UTF8W = (
            '[frxDBDatasetREL_IMP_CHEQUE."CHE_EXTENSO"]'
            ''
            '[frxDBDatasetREL_IMP_CHEQUE."CHE_NOMINAL"]')
        end
        object Memo7: TfrxMemoView
          Left = 2.000000000000000000
          Top = 201.102350000000000000
          Width = 752.370130000000000000
          Height = 81.173160000000000000
          DataField = 'CHE_OBSERVACAO'
          DataSet = frxdbIMPRIMIR_CHEQUE
          DataSetName = 'frxDBDatasetREL_IMP_CHEQUE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Memo.UTF8W = (
            '[frxDBDatasetREL_IMP_CHEQUE."CHE_OBSERVACAO"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 2.000000000000000000
          Top = 173.102350000000000000
          Width = 658.488250000000000000
          Height = 18.897650000000000000
          DataField = 'CHE_DATA'
          DataSet = frxdbIMPRIMIR_CHEQUE
          DataSetName = 'frxDBDatasetREL_IMP_CHEQUE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_IMP_CHEQUE."CHE_DATA"]')
          ParentFont = False
        end
      end
    end
  end
  object fdqryBORDERO_PAG_CONFIG: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoPagamento
    SQL.Strings = (
      'select '
      '   *'
      'from tb_bordero_pagamento_config'
      'where '
      '   ('
      '      (tb_bordero_pagamento_config.bpc_empresa = :bpc_empresa)'
      '   )')
    Left = 472
    Top = 280
    ParamData = <
      item
        Name = 'BPC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryBORDERO_PAG_CONFIGBPC_EMPRESA: TIntegerField
      FieldName = 'BPC_EMPRESA'
      Origin = 'BPC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryBORDERO_PAG_CONFIGBPC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'BPC_ID'
      Origin = 'BPC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryBORDERO_PAG_CONFIGBPC_TIPO_TROCO: TStringField
      DisplayLabel = 'Tipo Troco'
      FieldName = 'BPC_TIPO_TROCO'
      Origin = 'BPC_TIPO_TROCO'
      Size = 1
    end
    object fdqryBORDERO_PAG_CONFIGBPC_ORDEM_RELATORIO: TStringField
      FieldName = 'BPC_ORDEM_RELATORIO'
      Origin = 'BPC_ORDEM_RELATORIO'
      Size = 1
    end
  end
  object dsBORDERO_PAG_CONFIG: TDataSource
    DataSet = fdqryBORDERO_PAG_CONFIG
    Left = 472
    Top = 328
  end
  object fdqryREL_RESUMO_BORDERO: TFDQuery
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
      '    case tb_pagamento.pag_tipo when '#39'DP'#39' then '#39'DUP'#39
      '                               when '#39'JR'#39' then '#39'JUR'#39
      '                               when '#39'CR'#39' then '#39'CRE'#39
      '    end as pag_tipo,   '
      '    case tb_pagamento.pag_status when '#39'AB'#39' then '#39'ABERTO'#39' '
      '                                 when '#39'CN'#39' then '#39'CANCELADO'#39
      '                                 when '#39'BX'#39' then '#39'BAIXADO'#39
      
        '                                 when '#39'PP'#39' then '#39'PARC. BAIXADO'#39' ' +
        '   '
      '    end as pag_status, '
      '    tb_pagamento.pag_documento,'
      '    tb_pagamento.pag_dt_emissao,'
      '    tb_pagamento.pag_dt_vencimento,'
      '    tb_pagamento.pag_sistema,'
      
        '    case tb_pagamento.pag_tipo when '#39'DP'#39' then (coalesce(tb_pagam' +
        'ento.pag_valor, 0) - coalesce(tb_pagamento.pag_valor_desconto, 0' +
        ') + coalesce(tb_pagamento.pag_valor_acrescimo, 0) ) '
      
        '                               when '#39'CR'#39' then (coalesce(tb_pagam' +
        'ento.pag_valor, 0) - coalesce(tb_pagamento.pag_valor_desconto, 0' +
        ') + coalesce(tb_pagamento.pag_valor_acrescimo, 0) ) * -1 '
      '    end as VALOR_DOCUMENTO,'
      '    tb_fornecedor.for_id,'
      '    tb_fornecedor.for_rsocial_nome'
      'from tb_bordero_pagamento_item'
      
        '   left outer join tb_bordero_pagamento on (tb_bordero_pagamento' +
        '_item.bpi_empresa = tb_bordero_pagamento.bdp_empresa) and (tb_bo' +
        'rdero_pagamento_item.bpi_bordero_pagamento = tb_bordero_pagament' +
        'o.bdp_id)'
      
        '   left outer join tb_pagamento on (tb_bordero_pagamento_item.bp' +
        'i_empresa = tb_pagamento.pag_empresa) and (tb_bordero_pagamento_' +
        'item.bpi_pagamento = tb_pagamento.pag_id)'
      
        '   left outer join tb_fornecedor on (tb_pagamento.pag_fornecedor' +
        ' = tb_fornecedor.for_id)'
      'where  '
      '   ('
      '      (tb_bordero_pagamento_item.bpi_empresa = :bpi_empresa)'
      '   and '
      
        '      (tb_bordero_pagamento.bdp_dt_emissao between :data_inicial' +
        ' and :data_final)'
      '   and'
      '      (tb_pagamento.pag_fornecedor = :pag_fornecedor)'
      '   )'
      ''
      'order by tb_bordero_pagamento_item.bpi_valor_pago desc')
    Left = 680
    Top = 280
    ParamData = <
      item
        Name = 'BPI_EMPRESA'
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
      end
      item
        Name = 'PAG_FORNECEDOR'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryREL_RESUMO_BORDEROBPI_EMPRESA: TIntegerField
      FieldName = 'BPI_EMPRESA'
      Origin = 'BPI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_RESUMO_BORDEROBPI_BORDERO_PAGAMENTO: TIntegerField
      FieldName = 'BPI_BORDERO_PAGAMENTO'
      Origin = 'BPI_BORDERO_PAGAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_RESUMO_BORDEROBPI_SEQUENCIAL: TIntegerField
      FieldName = 'BPI_SEQUENCIAL'
      Origin = 'BPI_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_RESUMO_BORDEROBPI_PAGAMENTO: TIntegerField
      FieldName = 'BPI_PAGAMENTO'
      Origin = 'BPI_PAGAMENTO'
    end
    object fdqryREL_RESUMO_BORDEROBPI_VALOR_ABERTO: TBCDField
      FieldName = 'BPI_VALOR_ABERTO'
      Origin = 'BPI_VALOR_ABERTO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_RESUMO_BORDEROBPI_VALOR_PAGO: TBCDField
      FieldName = 'BPI_VALOR_PAGO'
      Origin = 'BPI_VALOR_PAGO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_RESUMO_BORDEROPAG_TIPO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PAG_TIPO'
      Origin = 'PAG_TIPO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 3
    end
    object fdqryREL_RESUMO_BORDEROPAG_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PAG_STATUS'
      Origin = 'PAG_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 13
    end
    object fdqryREL_RESUMO_BORDEROPAG_DOCUMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PAG_DOCUMENTO'
      Origin = 'PAG_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_RESUMO_BORDEROPAG_DT_EMISSAO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'PAG_DT_EMISSAO'
      Origin = 'PAG_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_RESUMO_BORDEROPAG_DT_VENCIMENTO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'PAG_DT_VENCIMENTO'
      Origin = 'PAG_DT_VENCIMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_RESUMO_BORDEROPAG_SISTEMA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PAG_SISTEMA'
      Origin = 'PAG_SISTEMA'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryREL_RESUMO_BORDEROVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_RESUMO_BORDEROFOR_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'FOR_ID'
      Origin = 'FOR_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_RESUMO_BORDEROFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object frxdbREL_RESUMO_BORDERO: TfrxDBDataset
    UserName = 'frxDBDatasetRESUMO_BORDERO'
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
      'PAG_SISTEMA=PAG_SISTEMA'
      'VALOR_DOCUMENTO=VALOR_DOCUMENTO'
      'FOR_ID=FOR_ID'
      'FOR_RSOCIAL_NOME=FOR_RSOCIAL_NOME')
    DataSet = fdqryREL_RESUMO_BORDERO
    BCDToCurrency = False
    Left = 680
    Top = 328
  end
  object frxREL_RESUMO_BORDERO: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43613.673438981480000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;'
      ''
      '  if (<frxDBDatasetRESUMO_BORDERO."PAG_TIPO"> = '#39'CRE'#39') Then'
      '  begin'
      '    mmStatus.Font.Color := clRed;'
      '    mmTp.Font.Color := clRed;  '
      '    mmDocumento.Font.Color := clRed;  '
      '    mmEmissao.Font.Color := clRed;  '
      '    mmVcto.Font.Color := clRed;  '
      '    mmValor.Font.Color := clRed;  '
      '    mmTipo.Font.Color := clRed;  '
      '    mmFornecedor.Font.Color := clRed;          '
      '  end'
      '  else'
      '  begin'
      '    mmStatus.Font.Color := clBlack;'
      '    mmTp.Font.Color := clBlack;  '
      '    mmDocumento.Font.Color := clBlack;  '
      '    mmEmissao.Font.Color := clBlack;  '
      '    mmVcto.Font.Color := clBlack;  '
      '    mmValor.Font.Color := clBlack;  '
      '    mmTipo.Font.Color := clBlack;  '
      '    mmFornecedor.Font.Color := clBlack;          '
      '  end                                 '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 680
    Top = 377
    Datasets = <
      item
        DataSet = frxdbREL_RESUMO_BORDERO
        DataSetName = 'frxDBDatasetRESUMO_BORDERO'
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
    object RelResumoBorderoPagamento: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 256
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 86.874101180000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo12: TfrxMemoView
          Left = 1.559060000000000000
          Top = 3.779530000000000000
          Width = 449.764070000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Resumo Border'#244' de Pagamento')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 1.716760000000000000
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
          Left = 461.653977800000000000
          Top = 3.779530000000000000
          Width = 290.055118110000000000
          Height = 79.370078740000000000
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
        object Memo72: TfrxMemoView
          Left = 336.157243540000000000
          Top = 64.252010000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[Page]')
          ParentFont = False
        end
        object Memo71: TfrxMemoView
          Left = 294.803340000000000000
          Top = 64.252010000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'g.:')
          ParentFont = False
        end
        object vTituloRelatorio: TfrxMemoView
          Left = 2.000000000000000000
          Top = 39.102350000000000000
          Width = 449.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 24.566929130000000000
        Top = 249.448980000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbREL_RESUMO_BORDERO
        DataSetName = 'frxDBDatasetRESUMO_BORDERO'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 24.566929130000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object mmStatus: TfrxMemoView
          Left = 1.716760000000000000
          Top = 4.779530000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          DataField = 'PAG_STATUS'
          DataSet = frxdbREL_RESUMO_BORDERO
          DataSetName = 'frxDBDatasetRESUMO_BORDERO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRESUMO_BORDERO."PAG_STATUS"]')
          ParentFont = False
        end
        object mmTp: TfrxMemoView
          Left = 55.385900000000000000
          Top = 4.779530000000000000
          Width = 34.015770000000000000
          Height = 15.118120000000000000
          DataField = 'PAG_TIPO'
          DataSet = frxdbREL_RESUMO_BORDERO
          DataSetName = 'frxDBDatasetRESUMO_BORDERO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRESUMO_BORDERO."PAG_TIPO"]')
          ParentFont = False
        end
        object mmDocumento: TfrxMemoView
          Left = 231.756030000000000000
          Top = 4.779530000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          DataField = 'PAG_DOCUMENTO'
          DataSet = frxdbREL_RESUMO_BORDERO
          DataSetName = 'frxDBDatasetRESUMO_BORDERO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRESUMO_BORDERO."PAG_DOCUMENTO"]')
          ParentFont = False
        end
        object mmFornecedor: TfrxMemoView
          Left = 530.811380000000000000
          Top = 4.779530000000000000
          Width = 224.881880000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              '[frxDBDatasetRESUMO_BORDERO."FOR_ID"] - [frxDBDatasetRESUMO_BORD' +
              'ERO."FOR_RSOCIAL_NOME"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object mmTipo: TfrxMemoView
          Left = 496.811380000000000000
          Top = 4.779530000000000000
          Width = 34.015770000000000000
          Height = 15.118120000000000000
          DataField = 'PAG_SISTEMA'
          DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_PAG_ITEM."PAG_SISTEMA"]')
          ParentFont = False
        end
        object mmValor: TfrxMemoView
          Left = 424.913730000000000000
          Top = 4.779530000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          DataField = 'VALOR_DOCUMENTO'
          DataSet = frxdbREL_RESUMO_BORDERO
          DataSetName = 'frxDBDatasetRESUMO_BORDERO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRESUMO_BORDERO."VALOR_DOCUMENTO"]')
          ParentFont = False
        end
        object mmVcto: TfrxMemoView
          Left = 364.984540000000000000
          Top = 4.779530000000000000
          Width = 60.472426300000000000
          Height = 15.118120000000000000
          DataField = 'PAG_DT_VENCIMENTO'
          DataSet = frxdbREL_RESUMO_BORDERO
          DataSetName = 'frxDBDatasetRESUMO_BORDERO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRESUMO_BORDERO."PAG_DT_VENCIMENTO"]')
          ParentFont = False
        end
        object mmEmissao: TfrxMemoView
          Left = 304.055350000000000000
          Top = 4.779530000000000000
          Width = 60.472426300000000000
          Height = 15.118120000000000000
          DataField = 'PAG_DT_EMISSAO'
          DataSet = frxdbREL_RESUMO_BORDERO
          DataSetName = 'frxDBDatasetRESUMO_BORDERO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRESUMO_BORDERO."PAG_DT_EMISSAO"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 89.047310000000000000
          Top = 4.779530000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          DataSet = frxdbREL_RESUMO_BORDERO
          DataSetName = 'frxDBDatasetRESUMO_BORDERO'
          DisplayFormat.DecimalSeparator = '0'
          DisplayFormat.FormatStr = '000000'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRESUMO_BORDERO."BPI_BORDERO_PAGAMENTO"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 160.637910000000000000
          Top = 4.779530000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          DataSet = frxdbREL_RESUMO_BORDERO
          DataSetName = 'frxDBDatasetRESUMO_BORDERO'
          DisplayFormat.DecimalSeparator = '0'
          DisplayFormat.FormatStr = '000000'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRESUMO_BORDERO."BPI_PAGAMENTO"]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Height = 58.582677170000000000
        Top = 166.299320000000000000
        Width = 755.906000000000000000
        Condition = '<frxDBDatasetRESUMO_BORDERO."BPI_EMPRESA">'
        object Memo2: TfrxMemoView
          Left = 1.716760000000000000
          Width = 755.906000000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Pagamento(s)')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          Align = baWidth
          Width = 1.716760000000000000
          Height = 58.582677170000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Align = baBottom
          Left = 1.716760000000000000
          Top = 33.259842520000000000
          Width = 52.913420000000000000
          Height = 25.322834650000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Status')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Align = baBottom
          Left = 55.385900000000000000
          Top = 33.259842520000000000
          Width = 34.015770000000000000
          Height = 25.322834650000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Tp')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Align = baBottom
          Left = 231.756030000000000000
          Top = 33.259842520000000000
          Width = 71.811070000000000000
          Height = 25.322834650000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Doc')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          Align = baBottom
          Left = 304.055350000000000000
          Top = 33.259842520000000000
          Width = 60.472426300000000000
          Height = 25.322834650000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Emiss'#227'o')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          Align = baBottom
          Left = 364.984540000000000000
          Top = 33.259842520000000000
          Width = 60.472426300000000000
          Height = 25.322834650000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Vcto')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Align = baBottom
          Left = 424.913730000000000000
          Top = 33.259842520000000000
          Width = 71.811070000000000000
          Height = 25.322834650000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Valor')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Align = baBottom
          Left = 530.811380000000000000
          Top = 33.259842520000000000
          Width = 224.881880000000000000
          Height = 25.322834650000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Fornecedor')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Align = baBottom
          Left = 496.811380000000000000
          Top = 33.259842520000000000
          Width = 34.015770000000000000
          Height = 25.322834650000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Tipo')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo1: TfrxMemoView
          Align = baBottom
          Left = 89.047310000000000000
          Top = 33.259842520000000000
          Width = 71.811070000000000000
          Height = 25.322834650000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Border'#244)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Align = baBottom
          Left = 160.637910000000000000
          Top = 33.259842520000000000
          Width = 71.811070000000000000
          Height = 25.322834650000000000
          DataSet = frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Registro')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 298.582870000000000000
        Width = 755.906000000000000000
        object Memo30: TfrxMemoView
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
        object Memo26: TfrxMemoView
          Left = 1.716760000000000000
          Top = 3.000000000000000000
          Width = 90.708720000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Qtde registro(s):')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 92.165430000000000000
          Top = 3.000000000000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[COUNT(MasterData1)]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 289.393886300000000000
          Top = 3.000000000000000000
          Width = 136.063080000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Pagamento(s):')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 424.913730000000000000
          Top = 3.000000000000000000
          Width = 90.708720000000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRESUMO_BORDERO."VALOR_DOCUMENTO">,MasterData1)' +
              ']')
          ParentFont = False
        end
      end
    end
  end
end
