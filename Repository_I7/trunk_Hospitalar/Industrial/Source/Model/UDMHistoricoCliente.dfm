object DMHistoricoCliente: TDMHistoricoCliente
  OldCreateOrder = False
  Height = 598
  Width = 910
  object fdtrnsHistorico: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 85
    Top = 24
  end
  object fdmtbHistorico: TFDMemTable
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
    Left = 205
    Top = 24
    object fdmtbHistoricoRECEBIMENTOS_BAIXADOS: TCurrencyField
      FieldName = 'RECEBIMENTOS_BAIXADOS'
    end
    object fdmtbHistoricoRECEBIMENTOS_VENCIDOS: TCurrencyField
      FieldName = 'RECEBIMENTOS_VENCIDOS'
    end
    object fdmtbHistoricoRECEBIMENTOS_ABERTOS: TCurrencyField
      FieldName = 'RECEBIMENTOS_ABERTOS'
    end
    object fdmtbHistoricoQTD_REC_BAIXADOS: TIntegerField
      FieldName = 'QTD_REC_BAIXADOS'
    end
    object fdmtbHistoricoQTD_REC_VENCIDOS: TIntegerField
      FieldName = 'QTD_REC_VENCIDOS'
    end
    object fdmtbHistoricoQTD_REC_ABERTO: TIntegerField
      FieldName = 'QTD_REC_ABERTO'
    end
    object fdmtbHistoricoRECEBIMENTO_ABERTO_S: TCurrencyField
      FieldName = 'RECEBIMENTO_ABERTO_S'
    end
    object fdmtbHistoricoQTD_REC_ABERTO_S: TIntegerField
      FieldName = 'QTD_REC_ABERTO_S'
    end
    object fdmtbHistoricoRECEBIMENTO_ABERTO_N: TCurrencyField
      FieldName = 'RECEBIMENTO_ABERTO_N'
    end
    object fdmtbHistoricoQTD_REC_ABERTO_N: TIntegerField
      FieldName = 'QTD_REC_ABERTO_N'
    end
    object fdmtbHistoricoVALOR_TOTAL_RECEBIMENTOS: TCurrencyField
      FieldName = 'VALOR_TOTAL_RECEBIMENTOS'
    end
    object fdmtbHistoricoQTR_RECEBIMENTOS: TIntegerField
      FieldName = 'QTR_RECEBIMENTOS'
    end
    object fdmtbHistoricoDT_PRIMEIRA_FATURA: TDateField
      FieldName = 'DT_PRIMEIRA_FATURA'
    end
    object fdmtbHistoricoVALOR_PRIMEIRA_FATURA: TCurrencyField
      FieldName = 'VALOR_PRIMEIRA_FATURA'
    end
    object fdmtbHistoricoDT_ULTIMA_FATURA: TDateField
      FieldName = 'DT_ULTIMA_FATURA'
    end
    object fdmtbHistoricoVALOR_ULTIMA_FATURA: TCurrencyField
      FieldName = 'VALOR_ULTIMA_FATURA'
    end
    object fdmtbHistoricoDT_MAIOR_FATURA: TDateField
      FieldName = 'DT_MAIOR_FATURA'
    end
    object fdmtbHistoricoVALOR_MAIOR_FATURA: TCurrencyField
      FieldName = 'VALOR_MAIOR_FATURA'
    end
    object fdmtbHistoricoVALOR_TOTAL_FATURA: TCurrencyField
      FieldName = 'VALOR_TOTAL_FATURA'
    end
    object fdmtbHistoricoQTD_TOTAL_FATURA: TIntegerField
      FieldName = 'QTD_TOTAL_FATURA'
    end
    object fdmtbHistoricoTOTAL_ULTIMO_MES: TCurrencyField
      FieldName = 'TOTAL_ULTIMO_MES'
    end
    object fdmtbHistoricoQTD_ULTIMO_MES: TIntegerField
      FieldName = 'QTD_ULTIMO_MES'
    end
    object fdmtbHistoricoTOTAL_ULTIMO_PEDIDO: TCurrencyField
      FieldName = 'TOTAL_ULTIMO_PEDIDO'
    end
    object fdmtbHistoricoDT_ULTIMO_PEDIDO: TDateField
      FieldName = 'DT_ULTIMO_PEDIDO'
    end
    object fdmtbHistoricoQTD_REC_PRORROGADO: TIntegerField
      FieldName = 'QTD_REC_PRORROGADO'
    end
    object fdmtbHistoricoVALOR_PROROGADO: TCurrencyField
      FieldName = 'VALOR_PROROGADO'
    end
    object fdmtbHistoricoVALOR_MEDIO: TCurrencyField
      FieldName = 'VALOR_MEDIO'
    end
    object fdmtbHistoricoCHR_PRORROGADO_QTDE: TIntegerField
      FieldName = 'CHR_PRORROGADO_QTDE'
    end
    object fdmtbHistoricoCHR_PRORROGADO_VALOR: TCurrencyField
      FieldName = 'CHR_PRORROGADO_VALOR'
    end
    object fdmtbHistoricoCHR_DEV_QTDE: TIntegerField
      FieldName = 'CHR_DEV_QTDE'
    end
    object fdmtbHistoricoCHR_DEV_VALOR: TCurrencyField
      FieldName = 'CHR_DEV_VALOR'
    end
    object fdmtbHistoricoCHR_BX_QTDE: TIntegerField
      FieldName = 'CHR_BX_QTDE'
    end
    object fdmtbHistoricoCHR_BX_VALOR: TCurrencyField
      FieldName = 'CHR_BX_VALOR'
    end
    object fdmtbHistoricoCHR_ABERTO_QTDE: TIntegerField
      FieldName = 'CHR_ABERTO_QTDE'
    end
    object fdmtbHistoricoCHR_ABERTO_VALOR: TCurrencyField
      FieldName = 'CHR_ABERTO_VALOR'
    end
    object fdmtbHistoricoCHR_TOTAL_QTDE: TIntegerField
      FieldName = 'CHR_TOTAL_QTDE'
    end
    object fdmtbHistoricoCHR_TOTAL_VALOR: TCurrencyField
      FieldName = 'CHR_TOTAL_VALOR'
    end
    object fdmtbHistoricoQTD_PEDIDO: TIntegerField
      FieldName = 'QTD_PEDIDO'
    end
    object fdmtbHistoricoVALOR_PEDIDO: TCurrencyField
      FieldName = 'VALOR_PEDIDO'
    end
    object fdmtbHistoricoLIMITE_CREDITO: TCurrencyField
      FieldName = 'LIMITE_CREDITO'
    end
    object fdmtbHistoricoLIMITE_DISPONIVEL: TCurrencyField
      FieldName = 'LIMITE_DISPONIVEL'
    end
    object fdmtbHistoricoLIMITE_UTILIZADO: TCurrencyField
      FieldName = 'LIMITE_UTILIZADO'
    end
    object fdmtbHistoricoLIMITE_REC: TCurrencyField
      FieldName = 'LIMITE_REC'
    end
    object fdmtbHistoricoLIMITE_CHEQUE: TCurrencyField
      FieldName = 'LIMITE_CHEQUE'
    end
    object fdmtbHistoricoLIMITE_REC_QTDE: TIntegerField
      FieldName = 'LIMITE_REC_QTDE'
    end
    object fdmtbHistoricoLIMITE_CHEQUE_QTDE: TIntegerField
      FieldName = 'LIMITE_CHEQUE_QTDE'
    end
    object fdmtbHistoricoMEDIA_DIAS: TIntegerField
      FieldName = 'MEDIA_DIAS'
    end
  end
  object dsHistorico: TDataSource
    AutoEdit = False
    DataSet = fdmtbHistorico
    Left = 317
    Top = 24
  end
  object fdqryRECEBIMENTOS_BAIXADOS: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select'
      
        '    count(distinct(tb_recebimento_item.rit_recebimento)) as QTD_' +
        'BAIXADOS,'
      '    sum(tb_recebimento_item.rit_valor) as VALOR_BAIXADOS'
      'from tb_recebimento_item'
      
        '   left outer join tb_recebimento on  (tb_recebimento_item.rit_e' +
        'mpresa = tb_recebimento.rec_empresa) and (tb_recebimento_item.ri' +
        't_recebimento = tb_recebimento.rec_id)'
      'where'
      '   ('
      '      (tb_recebimento_item.rit_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento_item.rit_acao = '#39'RC'#39')'
      '   and'
      '      (tb_recebimento.rec_cliente = :rec_cliente)'
      '   and'
      '      (tb_recebimento.rec_status <> '#39'CN'#39')'
      '   and'
      '      (tb_recebimento.rec_tipo <> '#39'CR'#39')'
      '   )')
    Left = 109
    Top = 88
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
    object fdqryRECEBIMENTOS_BAIXADOSVALOR_BAIXADOS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_BAIXADOS'
      Origin = 'VALOR_BAIXADOS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRECEBIMENTOS_BAIXADOSQTD_BAIXADOS: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'QTD_BAIXADOS'
      Origin = 'QTD_BAIXADOS'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object fdqryRECEBIMENTOS_VENCIDOS: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    count(tb_recebimento.rec_id) as QTD_VENCIDO,'
      
        '    SUM((select coalesce(valor_aberto, 0) from sp_recebimento_ab' +
        'erto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_' +
        'date))) AS VALOR_VENCIDO'
      'from tb_recebimento'
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_cliente = :rec_cliente)'
      '   and'
      '      (tb_recebimento.rec_tipo <> '#39'CR'#39')'
      '   and'
      '      (tb_recebimento.rec_status <> '#39'CN'#39')'
      '   and'
      '      (tb_recebimento.rec_aberto = '#39'S'#39')'
      '   and '
      '      (tb_recebimento.rec_dt_vencimento < :data)'
      '   )')
    Left = 109
    Top = 144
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
      end
      item
        Name = 'DATA'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryRECEBIMENTOS_VENCIDOSVALOR_VENCIDO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_VENCIDO'
      Origin = 'VALOR_VENCIDO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRECEBIMENTOS_VENCIDOSQTD_VENCIDO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'QTD_VENCIDO'
      Origin = 'QTD_VENCIDO'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object fdqryRECEBIMENTO_ABERTO: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    count(tb_recebimento.rec_id) as QTD_ABERTO,'
      
        '    SUM((select coalesce(valor_aberto, 0) from sp_recebimento_ab' +
        'erto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_' +
        'date))) AS VALOR_ABERTO'
      'from tb_recebimento'
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_cliente = :rec_cliente)'
      '   and'
      '      (tb_recebimento.rec_tipo <> '#39'CR'#39')'
      '   and'
      '      (tb_recebimento.rec_status <> '#39'CN'#39')'
      '   and '
      '      (tb_recebimento.rec_aberto = '#39'S'#39')'
      ' '
      '   )')
    Left = 109
    Top = 208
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
    object fdqryRECEBIMENTO_ABERTOVALOR_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_ABERTO'
      Origin = 'VALOR_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRECEBIMENTO_ABERTOQTD_ABERTO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'QTD_ABERTO'
      Origin = 'QTD_ABERTO'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object fdqryRECEBIMENTO_SISTEMA_S: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    count(tb_recebimento.rec_id) as QTD_RECEB_AB_S,'
      '    sum(coalesce(tb_recebimento.rec_valor, 0)'
      '     - coalesce(tb_recebimento.rec_valor_desc_cartao, 0) '
      '     - coalesce(tb_recebimento.rec_valor_desconto, 0) '
      '     + coalesce(tb_recebimento.rec_valor_acrescimo, 0) '
      
        '     + coalesce(iif(tb_recebimento.rec_cobrar_juros = '#39'S'#39' and cu' +
        'rrent_date > tb_recebimento.rec_dt_vencimento, tb_recebimento.re' +
        'c_valor_multa, 0), 0) +'
      
        '     (coalesce(tb_recebimento.rec_valor_juros, 0) + (select coal' +
        'esce(valor_juros, 0) from sp_rec_juros_aberto(tb_recebimento.rec' +
        '_empresa, tb_recebimento.rec_id, current_date)))'
      '    ) as VALOR_REC_AB_S'
      'from tb_recebimento'
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_cliente = :rec_cliente)'
      '   and'
      '      (tb_recebimento.rec_tipo <> '#39'CR'#39')'
      '   and'
      '      (tb_recebimento.rec_status <> '#39'CN'#39')'
      '   and '
      '      (tb_recebimento.rec_sistema = '#39'S'#39')'
      '   )')
    Left = 109
    Top = 272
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
    object fdqryRECEBIMENTO_SISTEMA_SQTD_RECEB_AB_S: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'QTD_RECEB_AB_S'
      Origin = 'QTD_RECEB_AB_S'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRECEBIMENTO_SISTEMA_SVALOR_REC_AB_S: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_REC_AB_S'
      Origin = 'VALOR_REC_AB_S'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryRECEBIMENTO_SISTEMA_N: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    count(tb_recebimento.rec_id) as QTD_REC_ABERTO_N,'
      '    sum(coalesce(tb_recebimento.rec_valor, 0)'
      '     - coalesce(tb_recebimento.rec_valor_desc_cartao, 0) '
      '     - coalesce(tb_recebimento.rec_valor_desconto, 0) '
      '     + coalesce(tb_recebimento.rec_valor_acrescimo, 0) '
      
        '     + coalesce(iif(tb_recebimento.rec_cobrar_juros = '#39'S'#39' and cu' +
        'rrent_date > tb_recebimento.rec_dt_vencimento, tb_recebimento.re' +
        'c_valor_multa, 0), 0) +'
      
        '     (coalesce(tb_recebimento.rec_valor_juros, 0) + (select coal' +
        'esce(valor_juros, 0) from sp_rec_juros_aberto(tb_recebimento.rec' +
        '_empresa, tb_recebimento.rec_id, current_date)))'
      '    ) AS VALOR_REC_ABERTO_N'
      'from tb_recebimento'
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_cliente = :rec_cliente)'
      '   and'
      '      (tb_recebimento.rec_tipo <> '#39'CR'#39')'
      '   and'
      '      (tb_recebimento.rec_status <> '#39'CN'#39')'
      '   and '
      '      (tb_recebimento.rec_sistema = '#39'N'#39')'
      '   )')
    Left = 109
    Top = 336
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
    object fdqryRECEBIMENTO_SISTEMA_NQTD_REC_ABERTO_N: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'QTD_REC_ABERTO_N'
      Origin = 'QTD_REC_ABERTO_N'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRECEBIMENTO_SISTEMA_NVALOR_REC_ABERTO_N: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_REC_ABERTO_N'
      Origin = 'VALOR_REC_ABERTO_N'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryRECEBIMENTO_TOTAL: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    count(tb_recebimento.rec_id) as QTD_RECEBIMENTOS,'
      '    sum(coalesce(tb_recebimento.rec_valor, 0)'
      '     - coalesce(tb_recebimento.rec_valor_desc_cartao, 0) '
      '     - coalesce(tb_recebimento.rec_valor_desconto, 0) '
      '     + coalesce(tb_recebimento.rec_valor_acrescimo, 0) '
      
        '     + coalesce(iif(tb_recebimento.rec_cobrar_juros = '#39'S'#39' and cu' +
        'rrent_date > tb_recebimento.rec_dt_vencimento, tb_recebimento.re' +
        'c_valor_multa, 0), 0) +'
      
        '     (coalesce(tb_recebimento.rec_valor_juros, 0) + (select coal' +
        'esce(valor_juros, 0) from sp_rec_juros_aberto(tb_recebimento.rec' +
        '_empresa, tb_recebimento.rec_id, current_date)))'
      '    ) AS VALOR_TOTAL'
      'from tb_recebimento'
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_cliente = :rec_cliente)'
      '   and'
      '      (tb_recebimento.rec_status <> '#39'CN'#39')'
      '   and'
      '      (tb_recebimento.rec_tipo <> '#39'CR'#39')'
      '  '
      '   )')
    Left = 109
    Top = 400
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
    object fdqryRECEBIMENTO_TOTALQTD_RECEBIMENTOS: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'QTD_RECEBIMENTOS'
      Origin = 'QTD_RECEBIMENTOS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRECEBIMENTO_TOTALVALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_TOTAL'
      Origin = 'VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryPRIMEIRA_FATURA: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select first 1'
      '    tb_pedido_venda.pev_dt_faturamento,'
      '    tb_pedido_venda.pev_valor_total'
      'from tb_pedido_venda'
      'where '
      '   ('
      '      (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '   and '
      '      (tb_pedido_venda.pev_cliente = :pev_cliente)'
      '   and '
      '      (tb_pedido_venda.pev_status = '#39'F'#39')'
      '   )'
      'order by tb_pedido_venda.pev_dt_faturamento')
    Left = 341
    Top = 88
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
    object fdqryPRIMEIRA_FATURAPEV_DT_FATURAMENTO: TDateField
      FieldName = 'PEV_DT_FATURAMENTO'
      Origin = 'PEV_DT_FATURAMENTO'
    end
    object fdqryPRIMEIRA_FATURAPEV_VALOR_TOTAL: TBCDField
      FieldName = 'PEV_VALOR_TOTAL'
      Origin = 'PEV_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
  end
  object fdqryULTIMA_FATURA: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select first 1'
      '    tb_pedido_venda.pev_dt_faturamento,'
      '    tb_pedido_venda.pev_valor_total'
      'from tb_pedido_venda'
      'where '
      '   ('
      '      (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '   and '
      '      (tb_pedido_venda.pev_cliente = :pev_cliente)'
      '   and '
      '      (tb_pedido_venda.pev_status = '#39'F'#39')'
      '   )'
      'order by tb_pedido_venda.pev_dt_faturamento desc')
    Left = 341
    Top = 136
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
    object fdqryULTIMA_FATURAPEV_DT_FATURAMENTO: TDateField
      FieldName = 'PEV_DT_FATURAMENTO'
      Origin = 'PEV_DT_FATURAMENTO'
    end
    object fdqryULTIMA_FATURAPEV_VALOR_TOTAL: TBCDField
      FieldName = 'PEV_VALOR_TOTAL'
      Origin = 'PEV_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
  end
  object fdqryMAIOR_FATURA: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select first 1'
      '    tb_pedido_venda.pev_dt_faturamento,'
      '    tb_pedido_venda.pev_valor_total'
      'from tb_pedido_venda'
      'where '
      '   ('
      '      (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '   and '
      '      (tb_pedido_venda.pev_cliente = :pev_cliente)'
      '   and '
      '      (tb_pedido_venda.pev_status = '#39'F'#39')'
      '   )'
      'order by tb_pedido_venda.pev_valor_total desc')
    Left = 341
    Top = 184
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
    object fdqryMAIOR_FATURAPEV_DT_FATURAMENTO: TDateField
      FieldName = 'PEV_DT_FATURAMENTO'
      Origin = 'PEV_DT_FATURAMENTO'
    end
    object fdqryMAIOR_FATURAPEV_VALOR_TOTAL: TBCDField
      FieldName = 'PEV_VALOR_TOTAL'
      Origin = 'PEV_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
  end
  object fdqryTOTAL_FATURA: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    count(tb_pedido_venda.pev_id) as qtde,'
      '    sum(tb_pedido_venda.pev_valor_total) as valor'
      'from tb_pedido_venda'
      'where '
      '   ('
      '      (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '   and '
      '      (tb_pedido_venda.pev_cliente = :pev_cliente)'
      '   and '
      '      (tb_pedido_venda.pev_status = '#39'F'#39')'
      '   )')
    Left = 341
    Top = 232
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
    object fdqryTOTAL_FATURAQTDE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'QTDE'
      Origin = 'QTDE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryTOTAL_FATURAVALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR'
      Origin = 'VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryULTIMO_MES: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    count(tb_pedido_venda.pev_id) as qtde,'
      '    sum(tb_pedido_venda.pev_valor_total) as valor'
      'from tb_pedido_venda'
      'where '
      '   ('
      '      (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '   and '
      '      (tb_pedido_venda.pev_cliente = :pev_cliente)'
      '   and '
      '      (tb_pedido_venda.pev_status = '#39'F'#39')'
      '   and '
      
        '      (tb_pedido_venda.pev_dt_faturamento between :data_inicial ' +
        'and :data_final)'
      '   )')
    Left = 341
    Top = 280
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
    object fdqryULTIMO_MESQTDE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'QTDE'
      Origin = 'QTDE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryULTIMO_MESVALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR'
      Origin = 'VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryVALOR_MEDIO_PEDIDO: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    count(tb_pedido_venda.pev_id) as qtde,'
      
        '    (sum(tb_pedido_venda.pev_valor_total) / count(tb_pedido_vend' +
        'a.pev_id)) as valor_medio'
      'from tb_pedido_venda'
      'where '
      '   ('
      '      (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '   and '
      '      (tb_pedido_venda.pev_cliente = :pev_cliente)'
      '   and '
      '      (tb_pedido_venda.pev_status <> '#39'C'#39')'
      '   )')
    Left = 341
    Top = 328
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
    object fdqryVALOR_MEDIO_PEDIDOQTDE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'QTDE'
      Origin = 'QTDE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryVALOR_MEDIO_PEDIDOVALOR_MEDIO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_MEDIO'
      Origin = 'VALOR_MEDIO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryULTIMO_PEDIDO: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    first 1 tb_pedido_venda.pev_valor_total,'
      '    tb_pedido_venda.pev_dt_emissao'
      'from tb_pedido_venda'
      'where '
      '   ('
      '      (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '   and '
      '      (tb_pedido_venda.pev_cliente = :pev_cliente)'
      '   and '
      '      (tb_pedido_venda.pev_status <> '#39'C'#39')'
      '   and '
      '      (tb_pedido_venda.pev_status <> '#39'O'#39')'
      '   )'
      'order by tb_pedido_venda.pev_dt_emissao desc')
    Left = 341
    Top = 376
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
    object fdqryULTIMO_PEDIDOPEV_VALOR_TOTAL: TBCDField
      FieldName = 'PEV_VALOR_TOTAL'
      Origin = 'PEV_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryULTIMO_PEDIDOPEV_DT_EMISSAO: TDateField
      FieldName = 'PEV_DT_EMISSAO'
      Origin = 'PEV_DT_EMISSAO'
    end
  end
  object fdqryCHEQUE_PRORROGADO: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    count(tb_cheque_recebido.chr_id) as qtde,'
      '    sum(tb_cheque_recebido.chr_valor_cheque) as valor'
      'from tb_cheque_recebido'
      'where '
      '   ('
      '      (tb_cheque_recebido.chr_empresa = :chr_empresa)'
      '   and '
      '      (tb_cheque_recebido.chr_cliente = :chr_cliente)'
      '   and '
      
        '      (tb_cheque_recebido.chr_dt_vencimento > tb_cheque_recebido' +
        '.chr_vencimento_original)'
      '   )')
    Left = 597
    Top = 88
    ParamData = <
      item
        Name = 'CHR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CHR_CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryCHEQUE_PRORROGADOQTDE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'QTDE'
      Origin = 'QTDE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryCHEQUE_PRORROGADOVALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR'
      Origin = 'VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryCHEQUE_DEVOLVIDO: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select'
      '    count (tb_cheque_recebido.chr_id) as QTD,'
      '    sum(tb_cheque_recebido.chr_valor_cheque) as VALOR'
      'from tb_cheque_recebido'
      'where '
      '   ('
      '      (tb_cheque_recebido.chr_empresa = :chr_empresa)'
      '   and '
      '      (tb_cheque_recebido.chr_cliente = :chr_cliente)'
      '   and '
      '      (tb_cheque_recebido.chr_status <> '#39'CN'#39')'
      '   and '
      '      (tb_cheque_recebido.chr_situacao in ('#39'CI'#39'))'
      '   )')
    Left = 597
    Top = 136
    ParamData = <
      item
        Name = 'CHR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CHR_CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryCHEQUE_DEVOLVIDOQTD: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'QTD'
      Origin = 'QTD'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryCHEQUE_DEVOLVIDOVALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR'
      Origin = 'VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryCHEQUE_BAIXADO: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select'
      '    count (tb_cheque_recebido.chr_id) as QTD,'
      '    sum(tb_cheque_recebido.chr_valor_cheque) as VALOR'
      'from tb_cheque_recebido'
      'where '
      '   ('
      '      (tb_cheque_recebido.chr_empresa = :chr_empresa)'
      '   and '
      '      (tb_cheque_recebido.chr_cliente = :chr_cliente)'
      '   and '
      '      (tb_cheque_recebido.chr_situacao in ('#39'CD'#39', '#39'CP'#39', '#39'C1'#39'))'
      '   and '
      '      (tb_cheque_recebido.chr_status = '#39'BX'#39')'
      '   )')
    Left = 597
    Top = 183
    ParamData = <
      item
        Name = 'CHR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CHR_CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryCHEQUE_BAIXADOQTD: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'QTD'
      Origin = 'QTD'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryCHEQUE_BAIXADOVALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR'
      Origin = 'VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryCHEQUE_DEPOSITAR: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select'
      '    count (tb_cheque_recebido.chr_id) as QTD,'
      '    sum(tb_cheque_recebido.chr_valor_cheque) as VALOR'
      'from tb_cheque_recebido'
      'where '
      '   ('
      '      (tb_cheque_recebido.chr_empresa = :chr_empresa)'
      '   and '
      '      (tb_cheque_recebido.chr_cliente = :chr_cliente)'
      '   and '
      '      (tb_cheque_recebido.chr_status = '#39'AB'#39')'
      '   and '
      '      ((tb_cheque_recebido.chr_situacao = '#39'CR'#39')'
      '   or '
      '      (tb_cheque_recebido.chr_situacao = '#39'C1'#39'))'
      '   )')
    Left = 597
    Top = 232
    ParamData = <
      item
        Name = 'CHR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CHR_CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryCHEQUE_DEPOSITARQTD: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'QTD'
      Origin = 'QTD'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryCHEQUE_DEPOSITARVALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR'
      Origin = 'VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryCHEQUE_TOTAL: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select'
      '    count (tb_cheque_recebido.chr_id) as QTD,'
      '    sum(tb_cheque_recebido.chr_valor_cheque) as VALOR'
      'from tb_cheque_recebido'
      'where '
      '   ('
      '      (tb_cheque_recebido.chr_empresa = :chr_empresa)'
      '   and '
      '      (tb_cheque_recebido.chr_cliente = :chr_cliente)'
      '   and '
      '      (tb_cheque_recebido.chr_status <> '#39'CN'#39')'
      '   )')
    Left = 597
    Top = 280
    ParamData = <
      item
        Name = 'CHR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CHR_CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryCHEQUE_TOTALQTD: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'QTD'
      Origin = 'QTD'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryCHEQUE_TOTALVALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR'
      Origin = 'VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryCHEQUE_BAIXADO_VENCER: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select'
      '    count (tb_cheque_recebido.chr_id) as QTD,'
      '    sum(tb_cheque_recebido.chr_valor_cheque) as VALOR'
      'from tb_cheque_recebido'
      'where '
      '   ('
      '      (tb_cheque_recebido.chr_empresa = :chr_empresa)'
      '   and '
      '      (tb_cheque_recebido.chr_cliente = :chr_cliente)'
      '   and '
      '      (tb_cheque_recebido.chr_status = '#39'BX'#39')'
      '   and '
      '      (tb_cheque_recebido.chr_dt_vencimento > current_date)'
      '   )')
    Left = 597
    Top = 329
    ParamData = <
      item
        Name = 'CHR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CHR_CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryCHEQUE_BAIXADO_VENCERQTD: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'QTD'
      Origin = 'QTD'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryCHEQUE_BAIXADO_VENCERVALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR'
      Origin = 'VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryRECEBIMENTO_PRORROGADOS: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    count(tb_recebimento.rec_id) as QTD_PRORROGADOS,'
      '    sum(coalesce(tb_recebimento.rec_valor, 0)'
      '     - coalesce(tb_recebimento.rec_valor_desc_cartao, 0) '
      '     - coalesce(tb_recebimento.rec_valor_desconto, 0) '
      '     + coalesce(tb_recebimento.rec_valor_acrescimo, 0) '
      
        '     + coalesce(iif(tb_recebimento.rec_cobrar_juros = '#39'S'#39' and cu' +
        'rrent_date > tb_recebimento.rec_dt_vencimento, tb_recebimento.re' +
        'c_valor_multa, 0), 0) +'
      
        '     (coalesce(tb_recebimento.rec_valor_juros, 0) + (select coal' +
        'esce(valor_juros, 0) from sp_rec_juros_aberto(tb_recebimento.rec' +
        '_empresa, tb_recebimento.rec_id, current_date)))'
      '    ) AS VALOR_PRORROGADO'
      'from tb_recebimento'
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_cliente = :rec_cliente)'
      '   and'
      '      (tb_recebimento.rec_status <> '#39'CN'#39')'
      '   and'
      '      (tb_recebimento.rec_tipo <> '#39'CR'#39')'
      '   and'
      
        '      (tb_recebimento.rec_dt_vencimento > tb_recebimento.rec_ven' +
        'c_original) '
      '  '
      '   )')
    Left = 109
    Top = 464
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
    object fdqryRECEBIMENTO_PRORROGADOSQTD_PRORROGADOS: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'QTD_PRORROGADOS'
      Origin = 'QTD_PRORROGADOS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRECEBIMENTO_PRORROGADOSVALOR_PRORROGADO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_PRORROGADO'
      Origin = 'VALOR_PRORROGADO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryTOTAL_PEDIDO: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    count(tb_pedido_venda.pev_id) as qtde,'
      '    sum(tb_pedido_venda.pev_valor_total) as valor'
      'from tb_pedido_venda'
      'where '
      '   ('
      '      (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '   and '
      '      (tb_pedido_venda.pev_cliente = :pev_cliente)'
      '   and '
      '      (tb_pedido_venda.pev_status = '#39'A'#39')'
      '   )')
    Left = 341
    Top = 432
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
    object fdqryTOTAL_PEDIDOQTDE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'QTDE'
      Origin = 'QTDE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryTOTAL_PEDIDOVALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR'
      Origin = 'VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryLIMITE_CLIENTE: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_cliente.cli_limite_credito,'
      
        '    (select coalesce(valor_disponivel, 0) from sp_limite_disponi' +
        'vel(tb_cliente.cli_id, current_date))as limite_disponivel,'
      
        '    (coalesce(tb_cliente.cli_limite_credito, 0)) - (select coale' +
        'sce(valor_disponivel, 0) from sp_limite_disponivel(tb_cliente.cl' +
        'i_id, current_date))as limite_utilizado'
      'from tb_cliente'
      'where '
      '   ('
      '      (tb_cliente.cli_id = :cli_id)'
      '   )')
    Left = 597
    Top = 383
    ParamData = <
      item
        Name = 'CLI_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLIMITE_CLIENTECLI_LIMITE_CREDITO: TBCDField
      FieldName = 'CLI_LIMITE_CREDITO'
      Origin = 'CLI_LIMITE_CREDITO'
      Precision = 18
      Size = 2
    end
    object fdqryLIMITE_CLIENTELIMITE_DISPONIVEL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'LIMITE_DISPONIVEL'
      Origin = 'LIMITE_DISPONIVEL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLIMITE_CLIENTELIMITE_UTILIZADO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'LIMITE_UTILIZADO'
      Origin = 'LIMITE_UTILIZADO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryLIMITE_REC: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    count(tb_recebimento.rec_id) as QTD_ABERTO,'
      
        '    SUM((select coalesce(valor_aberto, 0) from sp_recebimento_ab' +
        'erto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_' +
        'date))) AS VALOR_ABERTO'
      'from tb_recebimento'
      'where '
      '   ('
      '      (tb_recebimento.rec_cliente = :rec_cliente)'
      '   and'
      '      (tb_recebimento.rec_tipo <> '#39'CR'#39')'
      '   and'
      '      (tb_recebimento.rec_status <> '#39'CN'#39')'
      '   and '
      '      (tb_recebimento.rec_aberto = '#39'S'#39')'
      ' '
      '   )')
    Left = 600
    Top = 432
    ParamData = <
      item
        Name = 'REC_CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLIMITE_RECQTD_ABERTO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'QTD_ABERTO'
      Origin = 'QTD_ABERTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLIMITE_RECVALOR_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_ABERTO'
      Origin = 'VALOR_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryLIMITE_CHEQUE: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select'
      '    count (tb_cheque_recebido.chr_id) as QTD,'
      '    sum(tb_cheque_recebido.chr_valor_cheque) as VALOR'
      'from tb_cheque_recebido'
      'where '
      '   ('
      '      (tb_cheque_recebido.chr_cliente = :chr_cliente)'
      '   and '
      '      (tb_cheque_recebido.chr_status = '#39'AB'#39')'
      '   and '
      '      (tb_cheque_recebido.chr_situacao = '#39'CR'#39')'
      '   )')
    Left = 709
    Top = 432
    ParamData = <
      item
        Name = 'CHR_CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLIMITE_CHEQUEQTD: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'QTD'
      Origin = 'QTD'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLIMITE_CHEQUEVALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR'
      Origin = 'VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryMEDIA_ATRASO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsHistorico
    SQL.Strings = (
      'select'
      
        '    (sum(current_date - tb_recebimento.rec_dt_vencimento) / coun' +
        't(tb_recebimento.rec_id)) as media_dias'
      'from tb_recebimento'
      'where           ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_cliente = :rec_cliente)'
      '   and'
      '      (tb_recebimento.rec_tipo <> '#39'CR'#39')'
      '   and'
      '      (tb_recebimento.rec_status <> '#39'CN'#39')'
      '   and '
      '      (tb_recebimento.rec_dt_vencimento < current_date)'
      '   and '
      '      (tb_recebimento.rec_aberto = '#39'S'#39')'
      '   )')
    Left = 344
    Top = 480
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
    object fdqryMEDIA_ATRASOMEDIA_DIAS: TLargeintField
      AutoGenerateValue = arDefault
      FieldName = 'MEDIA_DIAS'
      Origin = 'MEDIA_DIAS'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object fdqryLISTA_CLIENTE_LIMITE: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_cliente_limite.clil_cliente,'
      '    tb_cliente_limite.clil_empresa,'
      '    tb_cliente_limite.clil_limite_credito,'
      '    tb_empresa.emp_fantasia,'
      
        '    (select coalesce(valor_disponivel, 0) from sp_limite_disponi' +
        'vel_emp(tb_cliente_limite.clil_empresa, tb_cliente_limite.clil_c' +
        'liente, current_date))as limite_disponivel,'
      
        '    (coalesce(tb_cliente_limite.clil_limite_credito, 0)) - (sele' +
        'ct coalesce(valor_disponivel, 0) from sp_limite_disponivel_emp(t' +
        'b_cliente_limite.clil_empresa, tb_cliente_limite.clil_cliente, c' +
        'urrent_date))as limite_utilizado'
      'from tb_cliente_limite'
      
        '   left outer join tb_empresa on (tb_cliente_limite.clil_empresa' +
        ' = tb_empresa.emp_id)'
      'where '
      '   ('
      '      (tb_cliente_limite.clil_cliente = :clil_cliente)'
      '   )')
    Left = 800
    Top = 95
    ParamData = <
      item
        Name = 'CLIL_CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_CLIENTE_LIMITECLIL_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'CLIL_CLIENTE'
      Origin = 'CLIL_CLIENTE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CLIENTE_LIMITECLIL_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'CLIL_EMPRESA'
      Origin = 'CLIL_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CLIENTE_LIMITECLIL_LIMITE_CREDITO: TBCDField
      DisplayLabel = 'Limite Cr'#233'dito'
      FieldName = 'CLIL_LIMITE_CREDITO'
      Origin = 'CLIL_LIMITE_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CLIENTE_LIMITELIMITE_DISPONIVEL: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Limite Dispon'#237'vel'
      FieldName = 'LIMITE_DISPONIVEL'
      Origin = 'LIMITE_DISPONIVEL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CLIENTE_LIMITELIMITE_UTILIZADO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Limite Utilizado'
      FieldName = 'LIMITE_UTILIZADO'
      Origin = 'LIMITE_UTILIZADO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CLIENTE_LIMITEEMP_FANTASIA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Fantasia Empresa'
      FieldName = 'EMP_FANTASIA'
      Origin = 'EMP_FANTASIA'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dsLISTA_CLIENTE_LIMITE: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CLIENTE_LIMITE
    Left = 804
    Top = 142
  end
end
