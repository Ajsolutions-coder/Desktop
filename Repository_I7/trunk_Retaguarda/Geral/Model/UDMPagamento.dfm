object DMPagamento: TDMPagamento
  Height = 523
  Width = 752
  object fdtrnsPagamento: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 97
    Top = 40
  end
  object fdqryLISTA_PAGAMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPagamento
    SQL.Strings = (
      'select '
      '    tb_pagamento.pag_id,'
      '    tb_pagamento.pag_empresa,'
      '    tb_pagamento.pag_tipo,'
      '    tb_pagamento.pag_status,'
      '    tb_pagamento.pag_sistema,'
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
        'cimo, 0) ) as VALOR_DOCUMENTO,'
      
        '    (select coalesce(valor_aberto, 0) from sp_pagamento_aberto(t' +
        'b_pagamento.pag_empresa, tb_pagamento.pag_id, current_date)) as ' +
        'VALOR_ABERTO,'
      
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
      '    tb_pagamento.pag_plano_contas,'
      '    tb_pagamento.pag_conta_debito,'
      '    tb_pagamento.pag_conta_credito,'
      '    tb_pagamento.pag_id_origem,'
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
      '    tb_plano_conta.plc_codigo,'
      '    tb_plano_conta.plc_descricao,'
      '    conta_credito.plc_codigo as conta_cred_cod,'
      '    conta_credito.plc_descricao as conta_cred_desc,'
      '    conta_debito.plc_codigo as conta_deb_cod,'
      '    conta_debito.plc_descricao as conta_deb_desc'
      'from tb_pagamento'
      
        '   left outer join tb_plano_conta on (tb_pagamento.pag_plano_con' +
        'tas = tb_plano_conta.plc_id)'
      
        '   left outer join tb_plano_conta conta_debito on (tb_pagamento.' +
        'pag_conta_debito = conta_debito.plc_id)'
      
        '   left outer join tb_plano_conta conta_credito on (tb_pagamento' +
        '.pag_conta_credito = conta_credito.plc_id)'
      
        '   left outer join tb_fornecedor on (tb_pagamento.pag_fornecedor' +
        ' = tb_fornecedor.for_id)'
      'where '
      '   ('
      '      (tb_pagamento.pag_empresa = :pag_empresa)'
      '   and '
      '      (tb_pagamento.pag_dt_emissao = :pag_dt_emissao)'
      '   )'
      'order by tb_pagamento.pag_id desc')
    Left = 97
    Top = 89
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
      DisplayLabel = 'Conta D'#233'bito'
      FieldName = 'PAG_CONTA_DEBITO'
      Origin = 'PAG_CONTA_DEBITO'
    end
    object fdqryLISTA_PAGAMENTOPAG_CONTA_CREDITO: TIntegerField
      DisplayLabel = 'Conta Cr'#233'dito'
      FieldName = 'PAG_CONTA_CREDITO'
      Origin = 'PAG_CONTA_CREDITO'
    end
    object fdqryLISTA_PAGAMENTOCONTA_CRED_COD: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo Conta Cr'#233'dito'
      FieldName = 'CONTA_CRED_COD'
      Origin = 'PLC_CODIGO'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryLISTA_PAGAMENTOCONTA_CRED_DESC: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Conta Cr'#233'dito'
      FieldName = 'CONTA_CRED_DESC'
      Origin = 'PLC_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_PAGAMENTOCONTA_DEB_COD: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo Conta D'#233'bito'
      FieldName = 'CONTA_DEB_COD'
      Origin = 'PLC_CODIGO'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryLISTA_PAGAMENTOCONTA_DEB_DESC: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Conta D'#233'bito'
      FieldName = 'CONTA_DEB_DESC'
      Origin = 'PLC_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_PAGAMENTOPAG_SISTEMA: TStringField
      DisplayLabel = 'Sistema'
      FieldName = 'PAG_SISTEMA'
      Origin = 'PAG_SISTEMA'
      Size = 1
    end
  end
  object fdqryTB_PAGAMENTO: TFDQuery
    OnCalcFields = fdqryTB_PAGAMENTOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPagamento
    SQL.Strings = (
      'select '
      '    tb_pagamento.pag_id,'
      '    tb_pagamento.pag_empresa,'
      '    tb_pagamento.pag_tipo,'
      '    tb_pagamento.pag_status,'
      '    tb_pagamento.pag_sistema,'
      '    tb_pagamento.pag_fornecedor,'
      '    tb_pagamento.pag_dt_emissao,'
      '    tb_pagamento.pag_dt_vencimento,'
      '    tb_pagamento.pag_dt_lancamento,'
      '    tb_pagamento.pag_documento,'
      
        '    ( coalesce(tb_pagamento.pag_valor, 0) - coalesce(tb_pagament' +
        'o.pag_valor_desconto, 0) + coalesce(tb_pagamento.pag_valor_acres' +
        'cimo, 0) ) as VALOR_DOCUMENTO,'
      
        '    (select coalesce(valor_aberto, 0) from sp_pagamento_aberto(t' +
        'b_pagamento.pag_empresa, tb_pagamento.pag_id, current_date)) as ' +
        'VALOR_ABERTO,'
      '    tb_pagamento.pag_valor,'
      '    tb_pagamento.pag_valor_desconto,'
      '    tb_pagamento.pag_valor_acrescimo,'
      '    tb_pagamento.pag_usuario,'
      '    tb_pagamento.pag_aberto,'
      '    tb_pagamento.pag_selecionado,'
      '    tb_pagamento.pag_observacao,'
      '    tb_pagamento.pag_origem,'
      '    tb_pagamento.pag_plano_contas,'
      '    tb_pagamento.pag_caixa,'
      '    tb_pagamento.pag_conta_debito,'
      '    tb_pagamento.pag_conta_credito,'
      '    tb_pagamento.pag_id_origem,'
      '    tb_pagamento.pag_intervalo_dias,'
      '    tb_pagamento.pag_qtde_replicar,'
      '    tb_pagamento.pag_parcela,'
      '    tb_pagamento.pag_nr_parcelas,'
      '    tb_pagamento.pag_dia_fixo'
      'from tb_pagamento'
      'where '
      '   ('
      '      (tb_pagamento.pag_empresa = :pag_empresa)'
      '   and '
      '      (tb_pagamento.pag_id = :pag_id)'
      '   )')
    Left = 97
    Top = 187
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
    object fdqryTB_PAGAMENTOFC_TOTAL_PLANO_CONTAS: TCurrencyField
      DisplayLabel = 'Total Plano Contas'
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_PLANO_CONTAS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_PAGAMENTOPAG_DIA_FIXO: TIntegerField
      DisplayLabel = 'Dia Fixo'
      FieldName = 'PAG_DIA_FIXO'
      Origin = 'PAG_DIA_FIXO'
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
    Left = 308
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
      FieldName = 'PIT_ORIGEM_MOVIMENTO'
      Origin = 'PIT_ORIGEM_MOVIMENTO'
      Size = 10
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
    Left = 97
    Top = 138
  end
  object dsTB_PAGAMENTO: TDataSource
    DataSet = fdqryTB_PAGAMENTO
    Left = 97
    Top = 236
  end
  object dsLISTA_PAG_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PAG_ITEM
    Left = 308
    Top = 89
  end
  object fdqryRELATORIO_PGTO_SINTETICO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPagamento
    SQL.Strings = (
      'select '
      '    tb_fornecedor.for_id,'
      '    tb_fornecedor.for_rsocial_nome,'
      
        '    sum(coalesce(tb_pagamento.pag_valor, 0) - coalesce(tb_pagame' +
        'nto.pag_valor_desconto, 0) + coalesce(tb_pagamento.pag_valor_acr' +
        'escimo, 0)) as VALOR_DOCUMENTO,'
      
        '    sum((select coalesce(valor_aberto, 0) from sp_pagamento_aber' +
        'to(tb_pagamento.pag_empresa, tb_pagamento.pag_id, :DataBase))) a' +
        's VALOR_ABERTO,'
      
        '    sum(coalesce(tb_pagamento.pag_valor, 0) - coalesce(tb_pagame' +
        'nto.pag_valor_desconto, 0) + coalesce(tb_pagamento.pag_valor_acr' +
        'escimo, 0)'
      
        '      - (select coalesce(valor_aberto, 0) from sp_pagamento_aber' +
        'to(tb_pagamento.pag_empresa, tb_pagamento.pag_id, :DataBase))) a' +
        's VALOR_PAGO,'
      '    coalesce(pg.bdp_caixa, 0) as bdp_caixa,'
      
        '    case when coalesce(pg.bdp_caixa, 0) > 0 then cx.cax_descrica' +
        'o'
      '                                            else '#39'SEM CAIXA'#39
      '    end as cax_descricao'
      'from tb_pagamento'
      
        '   left outer join tb_fornecedor on (tb_pagamento.pag_fornecedor' +
        ' = tb_fornecedor.for_id)'
      
        '   left outer join tb_bordero_pagamento_item pgi on (tb_pagament' +
        'o.pag_empresa = pgi.bpi_empresa) and (tb_pagamento.pag_id = pgi.' +
        'bpi_pagamento)'
      
        '   left outer join tb_bordero_pagamento pg on (pgi.bpi_empresa =' +
        ' pg.bdp_empresa) and (pgi.bpi_bordero_pagamento = pg.bdp_id)'
      
        '   left outer join tb_caixa cx on (pg.bdp_empresa = cx.cax_empre' +
        'sa) and (pg.bdp_caixa = cx.cax_id)'
      'where'
      '   (tb_pagamento.pag_empresa = :pag_empresa)'
      '   and'
      '   (tb_pagamento.pag_status <> '#39'CN'#39')'
      '   and'
      '   (tb_pagamento.pag_tipo <> '#39'CR'#39')'
      ''
      
        'group by bdp_caixa, tb_fornecedor.for_id, tb_fornecedor.for_rsoc' +
        'ial_nome, cax_descricao'
      'order by bdp_caixa, tb_fornecedor.for_rsocial_nome')
    Left = 308
    Top = 138
    ParamData = <
      item
        Name = 'DATABASE'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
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
    object fdqryRELATORIO_PGTO_SINTETICOBDP_CAIXA: TIntegerField
      FieldName = 'BDP_CAIXA'
      Origin = 'BDP_CAIXA'
    end
    object fdqryRELATORIO_PGTO_SINTETICOCAX_DESCRICAO: TStringField
      FieldName = 'CAX_DESCRICAO'
      Origin = 'CAX_DESCRICAO'
      Size = 50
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
      'BDP_CAIXA=BDP_CAIXA'
      'CAX_DESCRICAO=CAX_DESCRICAO')
    DataSet = fdqryRELATORIO_PGTO_SINTETICO
    BCDToCurrency = False
    DataSetOptions = []
    Left = 308
    Top = 187
  end
  object frxrprtRELATORIO_PGTO_SINTETICO: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 45303.588753865740000000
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
    Left = 308
    Top = 236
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
        Top = 226.771800000000000000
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
          Top = 3.779530000000000000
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
          Top = 3.779530000000000000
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
        Top = 400.630180000000000000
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
        Top = 355.275820000000000000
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
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897637795275590000
        Top = 185.196970000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetRELATORIO_PGTO_SINTETICO."BDP_CAIXA"'
        object frxDBDatasetRELATORIO_PGTO_SINTETICOCAX_DESCRICAO: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897637795275590000
          DataSet = frxdbdtstRELATORIO_PGTO_SINTETICO
          DataSetName = 'frxDBDatasetRELATORIO_PGTO_SINTETICO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = 16777185
          Memo.UTF8W = (
            
              '[frxDBDatasetRELATORIO_PGTO_SINTETICO."BDP_CAIXA"] - [frxDBDatas' +
              'etRELATORIO_PGTO_SINTETICO."CAX_DESCRICAO"]')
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
        Height = 22.677180000000000000
        Top = 272.126160000000000000
        Width = 755.906000000000000000
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 439.189240000000000000
          Top = 3.779530000000000000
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
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 545.016080000000000000
          Top = 3.779530000000000000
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
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 650.842920000000000000
          Top = 3.779530000000000000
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
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 294.803340000000000000
          Top = 3.779530000000000000
          Width = 139.842610000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Totalizadores Caixa:')
          ParentFont = False
        end
      end
    end
  end
  object fdqryRELATORIO_PGTO_ANALITICO: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      
        'select                                                          ' +
        '                                                                ' +
        '                                  '
      
        '    tb_fornecedor.for_id,                                       ' +
        '                                                                ' +
        '                                  '
      
        '    tb_fornecedor.for_rsocial_nome,                             ' +
        '                                                                ' +
        '                                  '
      
        '    tb_pagamento.pag_id,                                        ' +
        '                                                                ' +
        '                                  '
      
        '    case tb_pagamento.pag_tipo when '#39'DP'#39' then '#39'DEB'#39'             ' +
        '                                                                ' +
        '                              '
      
        '                               when '#39'CR'#39' then '#39'CRE'#39'             ' +
        '                                                                ' +
        '                              '
      
        '                               when '#39'JR'#39' then '#39'JUR'#39'             ' +
        '                                                                ' +
        '                              '
      
        '                               end as pag_tipo,                 ' +
        '                                                                ' +
        '                                  '
      
        '    case tb_pagamento.pag_status when '#39'AB'#39' then '#39'ABERTO'#39'        ' +
        '                                                                ' +
        '                              '
      
        '                                 when '#39'BX'#39' then '#39'BAIXADO'#39'       ' +
        '                                                                ' +
        '                              '
      
        '                                 when '#39'PB'#39' then '#39'PARC.BX'#39'       ' +
        '                                                                ' +
        '                              '
      
        '                                 when '#39'PC'#39' then '#39'PG.CC'#39'         ' +
        '                                                                ' +
        '                              '
      
        '                                 when '#39'BL'#39' then '#39'BOLETO'#39'        ' +
        '                                                                ' +
        '                              '
      
        '                                 end as pag_status,             ' +
        '                                                                ' +
        '                                  '
      
        '    tb_pagamento.pag_documento,                                 ' +
        '                                                                ' +
        '                                  '
      
        '    tb_pagamento.pag_dt_emissao,                                ' +
        '                                                                ' +
        '                                  '
      
        '    tb_pagamento.pag_sistema,                                   ' +
        '                                                                ' +
        '                                  '
      
        '    (coalesce(tb_pagamento.pag_valor, 0) - coalesce(tb_pagamento' +
        '.pag_valor_desconto, 0) + coalesce(tb_pagamento.pag_valor_acresc' +
        'imo, 0)) as VALOR_DOCUMENTO,      '
      
        '    ((select coalesce(valor_aberto, 0) from sp_pagamento_aberto(' +
        'tb_pagamento.pag_empresa, tb_pagamento.pag_id, :DataBase))) as V' +
        'ALOR_ABERTO,                      '
      
        '    (coalesce(tb_pagamento.pag_valor, 0) - coalesce(tb_pagamento' +
        '.pag_valor_desconto, 0) + coalesce(tb_pagamento.pag_valor_acresc' +
        'imo, 0)                           '
      
        '      - (select coalesce(valor_aberto, 0) from sp_pagamento_aber' +
        'to(tb_pagamento.pag_empresa, tb_pagamento.pag_id, :DataBase))) a' +
        's VALOR_PAGO,                     '
      
        '    tb_pagamento.pag_dt_vencimento,                             ' +
        '                                                                ' +
        '                                   '
      
        '  (select first 1                                               ' +
        '                                                                ' +
        '                                  '
      
        '      tb_pagamento_item.pit_dt_acao                             ' +
        '                                                                ' +
        '                                  '
      
        '                            from tb_pagamento_item              ' +
        '                                                                ' +
        '                                  '
      
        '                            where                               ' +
        '                                                                ' +
        '                                  '
      
        '                               (tb_pagamento_item.pit_empresa = ' +
        '1 )'
      
        '                               and                              ' +
        '                                                                ' +
        '                                  '
      
        '                               (tb_pagamento_item.pit_dt_acao be' +
        'tween '#39'01/01/2024'#39' and '#39'01/05/2024'#39')'
      
        '                               and                              ' +
        '                                                                ' +
        '                                  '
      
        '                               (tb_pagamento_item.pit_acao = '#39'PG' +
        #39')                                                              ' +
        '                                '
      
        '                               and                              ' +
        '                                                                ' +
        '                                  '
      
        '                               (tb_pagamento_item.pit_pagamento ' +
        '= tb_pagamento.pag_id)                                          ' +
        '                                  '
      
        '    order by tb_pagamento_item.pit_pagamento desc) as pit_dt_aca' +
        'o,                                                              ' +
        '                                  '
      
        '    case :pQuebra when '#39'F'#39' then '#39'Fornecedor'#39'                    ' +
        '                                                                ' +
        '                               '
      
        '                  when '#39'E'#39' then '#39'Data Emiss'#227'o'#39'                  ' +
        '                                                                ' +
        '                               '
      
        '                  when '#39'V'#39' then '#39'Data Vencimento'#39'               ' +
        '                                                                ' +
        '                               '
      
        '                  when '#39'P'#39' then '#39'Data Pagamento'#39'                ' +
        '                                                                ' +
        '                               '
      
        '    end as pag_tit_quebra,                                      ' +
        '                                                                ' +
        '                                   '
      
        '    case :pQuebra when '#39'F'#39' then Trim(tb_fornecedor.for_rsocial_n' +
        'ome)                                                            ' +
        '                                  '
      
        '                  when '#39'E'#39' then tb_pagamento.pag_dt_emissao     ' +
        '                                                                ' +
        '                                  '
      
        '                  when '#39'V'#39' then tb_pagamento.pag_dt_vencimento  ' +
        '                                                                ' +
        '                                  '
      
        '                  when '#39'P'#39' then (select first 1                 ' +
        '                                                                ' +
        '                                  '
      
        '                                       tb_pagamento_item.pit_dt_' +
        'acao                                                            ' +
        '                                    '
      
        '                                   from tb_pagamento_item       ' +
        '                                                                ' +
        '                                    '
      
        '                                   where                        ' +
        '                                                                ' +
        '                                    '
      
        '                                      (tb_pagamento_item.pit_emp' +
        'resa = 1 )'
      
        '                                      and                       ' +
        '                                                                ' +
        '                                    '
      
        '                                      (tb_pagamento_item.pit_dt_' +
        'acao between '#39'01/01/2024'#39' and '#39'01/05/2024'#39')'
      
        '                                      and                       ' +
        '                                                                ' +
        '                                    '
      
        '                                      (tb_pagamento_item.pit_aca' +
        'o = '#39'PG'#39')                                                       ' +
        '                                  '
      
        '                                      and                       ' +
        '                                                                ' +
        '                                    '
      
        '                                      (tb_pagamento_item.pit_pag' +
        'amento = tb_pagamento.pag_id)                                   ' +
        '                                    '
      
        '                                   order by tb_pagamento_item.pi' +
        't_pagamento desc)                                               ' +
        '                                    '
      
        '    end as pag_quebra,                                          ' +
        '                                                                ' +
        '                                    '
      
        '    coalesce(pg.bdp_caixa, 0) as bdp_caixa,                     ' +
        '                                                                ' +
        '                                    '
      
        '    case when coalesce(pg.bdp_caixa, 0) > 0 then cx.cax_descrica' +
        'o                                                               ' +
        '                                    '
      
        '                                            else '#39'SEM CAIXA'#39'    ' +
        '                                                                ' +
        '                                  '
      
        '    end as cax_descricao                                        ' +
        '                                                                ' +
        '                                    '
      
        'from tb_pagamento                                               ' +
        '                                                                ' +
        '                                    '
      
        '   left outer join tb_fornecedor on (tb_pagamento.pag_fornecedor' +
        ' = tb_fornecedor.for_id)                 '
      
        '   left outer join tb_pagamento_item on (tb_pagamento.pag_empres' +
        'a = tb_pagamento_item.pit_empresa) and (tb_pagamento.pag_id = tb' +
        '_pagamento_item.pit_pagamento)      '
      
        '   left outer join tb_bordero_pagamento_item pgi on (tb_pagament' +
        'o.pag_empresa = pgi.bpi_empresa) and (tb_pagamento.pag_id = pgi.' +
        'bpi_pagamento)                      '
      
        '   left outer join tb_bordero_pagamento pg on (pgi.bpi_empresa =' +
        ' pg.bdp_empresa) and (pgi.bpi_bordero_pagamento = pg.bdp_id)    ' +
        '                                    '
      
        '   left outer join tb_caixa cx on (pg.bdp_empresa = cx.cax_empre' +
        'sa) and (pg.bdp_caixa = cx.cax_id)                              ' +
        '                                    '
      ' where (tb_pagamento.pag_empresa = 1 )'
      
        ' and (tb_pagamento.pag_dt_emissao <= :DataBase)                 ' +
        '                '
      ' and (tb_pagamento.pag_status in ('#39'BX'#39', '#39'PB'#39')) '
      ' and (tb_pagamento.pag_tipo <> '#39'CR'#39') '
      
        ' and (tb_pagamento.pag_dt_emissao between '#39'01/01/2024'#39' and '#39'01/0' +
        '5/2024'#39')'
      ' order by bdp_caixa, pag_quebra')
    Left = 518
    Top = 40
    ParamData = <
      item
        Name = 'DATABASE'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'PQUEBRA'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 1
        Value = Null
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
    object fdqryRELATORIO_PGTO_ANALITICOPAG_SISTEMA: TStringField
      FieldName = 'PAG_SISTEMA'
      Origin = 'PAG_SISTEMA'
      Size = 1
    end
    object fdqryRELATORIO_PGTO_ANALITICOBDP_CAIXA: TIntegerField
      FieldName = 'BDP_CAIXA'
      Origin = 'BDP_CAIXA'
    end
    object fdqryRELATORIO_PGTO_ANALITICOCAX_DESCRICAO: TStringField
      FieldName = 'CAX_DESCRICAO'
      Origin = 'CAX_DESCRICAO'
      Size = 50
    end
  end
  object frxdbdtstRELATORIO_PGTO_ANALITICO: TfrxDBDataset
    UserName = 'frxDBDatasetRELATORIO_PGTO_ANALITICO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'FOR_ID=FOR_ID'
      'FOR_RSOCIAL_NOME=FOR_RSOCIAL_NOME'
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
      'PAG_SISTEMA=PAG_SISTEMA'
      'BDP_CAIXA=BDP_CAIXA'
      'CAX_DESCRICAO=CAX_DESCRICAO')
    DataSet = fdqryRELATORIO_PGTO_ANALITICO
    BCDToCurrency = False
    DataSetOptions = []
    Left = 518
    Top = 89
  end
  object frxrprtRELATORIO_PGTO_ANALITICO: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 45303.613500486110000000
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
      '      memoDataPgto.Font.Color := clRed;            '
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
      '      memoDataPgto.Font.Color := clBlack;            '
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
      
        '    //memoFornecedor.Visible := False;                          ' +
        '                                                    '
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
      'begin                    '
      'end.')
    Left = 518
    Top = 138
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
      LeftMargin = 10.000000000000000000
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
        Width = 1046.929810000000000000
        OnBeforePrint = 'GroupHeader1OnBeforePrint'
        Condition = 'frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_QUEBRA"'
        object mmTitQuebra: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = 15007690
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
        Height = 22.677180000000000000
        Top = 272.126160000000000000
        Width = 1046.929810000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRELATORIO_PGTO_ANALITICO
        DataSetName = 'frxDBDatasetRELATORIO_PGTO_ANALITICO'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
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
          AllowVectorExport = True
          Left = 57.252010000000000000
          Top = 3.779529999999994000
          Width = 33.259822990000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_TIPO"]')
          ParentFont = False
        end
        object memoCodRecbto: TfrxMemoView
          AllowVectorExport = True
          Left = 386.724490000000000000
          Top = 3.779529999999994000
          Width = 75.590558500000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_ID"]')
        end
        object memoCodDcto: TfrxMemoView
          AllowVectorExport = True
          Left = 461.874149999999900000
          Top = 3.779529999999994000
          Width = 64.251958740000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_DOCUMENTO"]')
          ParentFont = False
        end
        object memoDtEmissao: TfrxMemoView
          AllowVectorExport = True
          Left = 526.023810000000000000
          Top = 3.779529999999994000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_DT_EMISSAO"]')
          ParentFont = False
        end
        object memoVencimento: TfrxMemoView
          AllowVectorExport = True
          Left = 604.953000000000000000
          Top = 3.779529999999994000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_DT_VENCIMENTO"]')
          ParentFont = False
        end
        object memoVlrDcto: TfrxMemoView
          AllowVectorExport = True
          Left = 763.323130000000000000
          Top = 3.779529999999994000
          Width = 83.149608740000000000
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
            '[frxDBDatasetRELATORIO_PGTO_ANALITICO."VALOR_DOCUMENTO"]')
          ParentFont = False
        end
        object memoVlrAberto: TfrxMemoView
          AllowVectorExport = True
          Left = 846.472790000000000000
          Top = 3.779529999999994000
          Width = 83.149606300000000000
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
            '[frxDBDatasetRELATORIO_PGTO_ANALITICO."VALOR_ABERTO"]')
          ParentFont = False
        end
        object memoVlrPago: TfrxMemoView
          AllowVectorExport = True
          Left = 929.961042440000000000
          Top = 3.779529999999994000
          Width = 83.149606300000000000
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
            '[frxDBDatasetRELATORIO_PGTO_ANALITICO."VALOR_PAGO"]')
          ParentFont = False
        end
        object memoStatus: TfrxMemoView
          AllowVectorExport = True
          Top = 3.779529999999994000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          OnBeforePrint = 'memoStatusOnBeforePrint'
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_STATUS"]')
        end
        object memoDataPgto: TfrxMemoView
          AllowVectorExport = True
          Left = 683.527830000000000000
          Top = 3.779529999999994000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          DataField = 'PIT_DT_ACAO'
          DataSet = frxdbdtstRELATORIO_PGTO_ANALITICO
          DataSetName = 'frxDBDatasetRELATORIO_PGTO_ANALITICO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_ANALITICO."PIT_DT_ACAO"]')
          ParentFont = False
        end
        object memoFornecedor: TfrxMemoView
          AllowVectorExport = True
          Left = 90.761904759999990000
          Top = 3.779529999999994000
          Width = 296.133858270000000000
          Height = 15.118120000000000000
          DataSet = DMRecebimento.frxdbdtstRel_Contas_Receber_Analitico
          DataSetName = 'frxDBDatasetRelContasReceberAnalitico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetRELATORIO_PGTO_ANALITICO."FOR_ID">] - [<frxDBDatas' +
              'etRELATORIO_PGTO_ANALITICO."FOR_RSOCIAL_NOME">]')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 1013.000000000000000000
          Top = 3.779529999999994000
          Width = 33.259822990000010000
          Height = 15.118120000000000000
          DataField = 'PAG_SISTEMA'
          DataSet = frxdbdtstRELATORIO_PGTO_ANALITICO
          DataSetName = 'frxDBDatasetRELATORIO_PGTO_ANALITICO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_PGTO_ANALITICO."PAG_SISTEMA"]')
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
        Height = 18.897637795275600000
        Top = 491.338900000000000000
        Width = 1046.929810000000000000
        object Memo3: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 18.897637795275600000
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
          Left = 971.339210000000000000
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
        Top = 445.984540000000000000
        Width = 1046.929810000000000000
        object Memo28: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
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
          Left = 763.323132440000000000
          Top = 3.779530000000022000
          Width = 83.149606300000000000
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
          Left = 846.472790000000000000
          Top = 3.779530000000022000
          Width = 83.149606300000000000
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
          Left = 929.961042440000000000
          Top = 3.779530000000022000
          Width = 83.149606300000000000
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
          Left = 668.409710000000000000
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
        Top = 317.480520000000000000
        Width = 1046.929810000000000000
        object Memo29: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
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
          AllowVectorExport = True
          Left = 763.323132440000000000
          Top = 3.779530000000022000
          Width = 83.149606300000000000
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
          Left = 846.472790000000000000
          Top = 3.779530000000022000
          Width = 83.149606300000000000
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
          Left = 929.961042440000000000
          Top = 3.779530000000022000
          Width = 83.149606300000000000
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
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 649.512060000000000000
          Top = 3.779530000000022000
          Width = 113.385900000000000000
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
        Height = 102.047256300000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Top = 83.149606300000000000
          Width = 1046.929810000000000000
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
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Width = 702.992580000000000000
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
          Left = 1.559060000000000000
          Top = 34.236240000000000000
          Width = 702.992580000002000000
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
        object Memo6: TfrxMemoView
          AllowVectorExport = True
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
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 57.252010000000000000
          Top = 84.818897640000000000
          Width = 33.259822990000010000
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
            'Tp')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 386.724490000000000000
          Top = 84.818897640000000000
          Width = 75.590558500000000000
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
            'C'#243'd. Pgto')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 461.874150000000000000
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
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'd. Dcto')
          ParentFont = False
        end
        object mmTitEmissao: TfrxMemoView
          AllowVectorExport = True
          Left = 526.023810000000000000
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
          Left = 604.953000000000000000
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
            'Vencimento')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 763.323130000000000000
          Top = 84.818897640000000000
          Width = 83.149608740000000000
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
          Left = 846.472790000000000000
          Top = 84.818897640000000000
          Width = 83.149606300000000000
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
            'Vlr Aberto')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 929.961042440000000000
          Top = 84.818897640000000000
          Width = 83.149606300000000000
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
            'Vlr Pago')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 683.527830000000000000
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
            'Dt. Pgto')
          ParentFont = False
        end
        object mmTitFornecedor: TfrxMemoView
          AllowVectorExport = True
          Left = 90.761904759999990000
          Top = 84.818897640000000000
          Width = 296.133858270000000000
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
          Left = 1013.000000000000000000
          Top = 85.102350000000000000
          Width = 33.259822990000010000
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
      end
      object GroupHeader2: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 181.417440000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBDatasetRELATORIO_PGTO_ANALITICO."BDP_CAIXA"'
        object frxDBDatasetRELATORIO_PGTO_ANALITICOCAX_DESCRICAO: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 22.677180000000000000
          DataSet = frxdbdtstRELATORIO_PGTO_ANALITICO
          DataSetName = 'frxDBDatasetRELATORIO_PGTO_ANALITICO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = 14155775
          Memo.UTF8W = (
            
              '[frxDBDatasetRELATORIO_PGTO_ANALITICO."BDP_CAIXA"] - [frxDBDatas' +
              'etRELATORIO_PGTO_ANALITICO."CAX_DESCRICAO"]')
          ParentFont = False
          VAlign = vaCenter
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
        Top = 362.834880000000000000
        Width = 1046.929810000000000000
        object Memo35: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 763.323132440000000000
          Top = 3.779530000000000000
          Width = 83.149606300000000000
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
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 846.472790000000000000
          Top = 3.779530000000000000
          Width = 83.149606300000000000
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
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 929.961042440000000000
          Top = 3.779530000000000000
          Width = 83.149606300000000000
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
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 668.409710000000000000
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
            'Total Caixa:')
          ParentFont = False
          VAlign = vaCenter
        end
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
      
        '   left outer join tb_fornecedor on (tb_pagamento.pag_fornecedor' +
        ' = tb_fornecedor.for_id)'
      'where '
      '   ('
      '      (tb_pagamento.pag_empresa = :pag_empresa)'
      '   and '
      '      (tb_pagamento.pag_id = :pag_id)'
      '   )')
    Left = 518
    Top = 187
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
      
        '   left outer join tb_plano_conta on (tb_pagamento.pag_plano_con' +
        'tas = tb_plano_conta.plc_id)'
      
        '   left outer join tb_fornecedor on (tb_pagamento.pag_fornecedor' +
        ' = tb_fornecedor.for_id)'
      'where '
      '   ('
      '      (tb_pagamento.pag_empresa = :pag_empresa)'
      '   and '
      '      (tb_pagamento.pag_origem = :pag_origem)'
      '   and '
      '      (tb_pagamento.pag_id_origem = :pag_id_origem)'
      '   and '
      '      (tb_pagamento.pag_id <> :pag_id)'
      '   )'
      'order by tb_pagamento.pag_id ')
    Left = 97
    Top = 286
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
      end
      item
        Name = 'PAG_ID'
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
  end
  object dsLISTA_PAGAMENTO_REPLICADOS: TDataSource
    DataSet = fdqryLISTA_PAGAMENTO_REPLICADOS
    Left = 97
    Top = 334
  end
  object fdqryLISTA_MOVIMENTO_CONTA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPagamento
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
    Left = 308
    Top = 286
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
    Left = 308
    Top = 334
  end
end
