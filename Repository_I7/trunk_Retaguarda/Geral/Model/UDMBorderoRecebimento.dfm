object DMBorderoRecebimento: TDMBorderoRecebimento
  Height = 568
  Width = 1216
  object fdtrnsBorderoRecebimento: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 98
    Top = 32
  end
  object fdqryLISTA_BORDERO_REC: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoRecebimento
    SQL.Strings = (
      'select '
      '    tb_bordero_recebimento.bdr_empresa,'
      '    tb_bordero_recebimento.bdr_id,'
      '    tb_bordero_recebimento.bdr_fechamento,'
      '    tb_bordero_recebimento.bdr_cliente,'
      '    tb_bordero_recebimento.bdr_dt_lancamento,'
      '    tb_bordero_recebimento.bdr_dt_emissao,'
      '    tb_bordero_recebimento.bdr_quantidade_cheque,'
      '    tb_bordero_recebimento.bdr_valor_cheque,'
      '    tb_bordero_recebimento.bdr_quantidade_recebimento,'
      '    tb_bordero_recebimento.bdr_valor_recebimento,'
      '    tb_bordero_recebimento.bdr_quantidade_credito,'
      '    tb_bordero_recebimento.bdr_valor_credito,'
      '    tb_bordero_recebimento.bdr_quantidade_juros,'
      '    tb_bordero_recebimento.bdr_valor_juros,'
      '    tb_bordero_recebimento.bdr_valor_mov_bancaria,'
      '    tb_bordero_recebimento.bdr_valor_recebido_dinheiro,'
      '    tb_bordero_recebimento.bdr_valor_recebido_cartao,'
      '    tb_bordero_recebimento.bdr_valor_recebido_total,'
      '    tb_bordero_recebimento.bdr_valor_total_receber,'
      '    tb_bordero_recebimento.bdr_gera_credito,'
      '    tb_bordero_recebimento.bdr_usuario,'
      '    tb_bordero_recebimento.bdr_status,'
      '    tb_cliente.cli_rsocial_nome'
      'from tb_bordero_recebimento'
      
        '   left outer join tb_cliente on (tb_bordero_recebimento.bdr_cli' +
        'ente = tb_cliente.cli_id)'
      'where '
      '   ('
      '      (tb_bordero_recebimento.bdr_empresa = :bdr_empresa)'
      '   and '
      '      (tb_bordero_recebimento.bdr_dt_emissao = :bdr_dt_emissao)'
      '   )'
      'order by tb_bordero_recebimento.bdr_id desc')
    Left = 98
    Top = 80
    ParamData = <
      item
        Name = 'BDR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BDR_DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_BORDERO_RECBDR_EMPRESA: TIntegerField
      FieldName = 'BDR_EMPRESA'
      Origin = 'BDR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_RECBDR_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'BDR_STATUS'
      Origin = 'BDR_STATUS'
      Required = True
      Size = 1
    end
    object fdqryLISTA_BORDERO_RECBDR_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'BDR_ID'
      Origin = 'BDR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_RECBDR_CLIENTE: TIntegerField
      DisplayLabel = 'C'#243'd. Cliente'
      FieldName = 'BDR_CLIENTE'
      Origin = 'BDR_CLIENTE'
    end
    object fdqryLISTA_BORDERO_RECCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_BORDERO_RECBDR_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e Hora Lan'#231'amento'
      FieldName = 'BDR_DT_LANCAMENTO'
      Origin = 'BDR_DT_LANCAMENTO'
    end
    object fdqryLISTA_BORDERO_RECBDR_DT_EMISSAO: TDateField
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'BDR_DT_EMISSAO'
      Origin = 'BDR_DT_EMISSAO'
    end
    object fdqryLISTA_BORDERO_RECBDR_QUANTIDADE_CHEQUE: TIntegerField
      DisplayLabel = 'Qtde Cheques'
      FieldName = 'BDR_QUANTIDADE_CHEQUE'
      Origin = 'BDR_QUANTIDADE_CHEQUE'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_BORDERO_RECBDR_VALOR_CHEQUE: TBCDField
      DisplayLabel = 'Valor Cheque'
      FieldName = 'BDR_VALOR_CHEQUE'
      Origin = 'BDR_VALOR_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_RECBDR_QUANTIDADE_RECEBIMENTO: TIntegerField
      DisplayLabel = 'Qtde Rec.'
      FieldName = 'BDR_QUANTIDADE_RECEBIMENTO'
      Origin = 'BDR_QUANTIDADE_RECEBIMENTO'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_BORDERO_RECBDR_VALOR_RECEBIMENTO: TBCDField
      DisplayLabel = 'Valor Recebimentos'
      FieldName = 'BDR_VALOR_RECEBIMENTO'
      Origin = 'BDR_VALOR_RECEBIMENTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_RECBDR_QUANTIDADE_CREDITO: TIntegerField
      DisplayLabel = 'Qtde Cr'#233'dito'
      FieldName = 'BDR_QUANTIDADE_CREDITO'
      Origin = 'BDR_QUANTIDADE_CREDITO'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_BORDERO_RECBDR_VALOR_CREDITO: TBCDField
      DisplayLabel = 'Valor Cr'#233'dito'
      FieldName = 'BDR_VALOR_CREDITO'
      Origin = 'BDR_VALOR_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_RECBDR_QUANTIDADE_JUROS: TIntegerField
      DisplayLabel = 'Qtde Juros'
      DisplayWidth = 10
      FieldName = 'BDR_QUANTIDADE_JUROS'
      Origin = 'BDR_QUANTIDADE_JUROS'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_BORDERO_RECBDR_VALOR_JUROS: TBCDField
      DisplayLabel = 'Valor Juros'
      FieldName = 'BDR_VALOR_JUROS'
      Origin = 'BDR_VALOR_JUROS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO: TBCDField
      DisplayLabel = 'Valor Dinheiro'
      FieldName = 'BDR_VALOR_RECEBIDO_DINHEIRO'
      Origin = 'BDR_VALOR_RECEBIDO_DINHEIRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_RECBDR_VALOR_RECEBIDO_CARTAO: TBCDField
      DisplayLabel = 'Valor Cart'#227'o'
      FieldName = 'BDR_VALOR_RECEBIDO_CARTAO'
      Origin = 'BDR_VALOR_RECEBIDO_CARTAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_RECBDR_USUARIO: TIntegerField
      FieldName = 'BDR_USUARIO'
      Origin = 'BDR_USUARIO'
    end
    object fdqryLISTA_BORDERO_RECBDR_VALOR_RECEBIDO_TOTAL: TBCDField
      DisplayLabel = 'Total Recebido'
      FieldName = 'BDR_VALOR_RECEBIDO_TOTAL'
      Origin = 'BDR_VALOR_RECEBIDO_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_RECBDR_VALOR_TOTAL_RECEBER: TBCDField
      DisplayLabel = 'Total '#224' Receber'
      FieldName = 'BDR_VALOR_TOTAL_RECEBER'
      Origin = 'BDR_VALOR_TOTAL_RECEBER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_RECBDR_VALOR_MOV_BANCARIA: TBCDField
      DisplayLabel = 'Mov. Banc'#225'ria'
      FieldName = 'BDR_VALOR_MOV_BANCARIA'
      Origin = 'BDR_VALOR_MOV_BANCARIA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_RECBDR_FECHAMENTO: TIntegerField
      DisplayLabel = 'Fechamento'
      FieldName = 'BDR_FECHAMENTO'
      Origin = 'BDR_FECHAMENTO'
    end
    object fdqryLISTA_BORDERO_RECBDR_GERA_CREDITO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'BDR_GERA_CREDITO'
      Origin = 'BDR_GERA_CREDITO'
      Size = 1
    end
  end
  object dsLISTA_BORDERO_REC: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_BORDERO_REC
    Left = 98
    Top = 128
  end
  object dsTB_BORDERO_REC: TDataSource
    DataSet = fdqryTB_BORDERO_REC
    Left = 305
    Top = 128
  end
  object fdqryLISTA_BORDERO_REC_ITEM: TFDQuery
    OnCalcFields = fdqryLISTA_BORDERO_REC_ITEMCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoRecebimento
    SQL.Strings = (
      'select '
      '    tb_bordero_recebimento_item.bri_empresa,'
      '    tb_bordero_recebimento_item.bri_bordero_recebimento,'
      '    tb_bordero_recebimento_item.bri_sequencial,'
      '    tb_bordero_recebimento_item.bri_recebimento,'
      '    tb_bordero_recebimento_item.bri_valor_aberto,'
      '    tb_bordero_recebimento_item.bri_valor_recebido,'
      '    tb_bordero_recebimento_item.bri_valor_juros,'
      '    tb_bordero_recebimento_item.bri_valor_multa,'
      '    tb_recebimento.rec_documento,'
      '    tb_recebimento.rec_tipo,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_dt_emissao,'
      '    tb_recebimento.rec_dt_vencimento,'
      '    tb_recebimento.rec_origem,'
      '    tb_recebimento.rec_id_origem,'
      '    tb_recebimento.rec_conta_debito,'
      '    tb_recebimento.rec_cobrar_juros,'
      
        '    coalesce(tb_recebimento.rec_valor_juros, 0) as rec_valor_jur' +
        'os,'
      '    (coalesce(tb_recebimento.rec_valor, 0)) as valor_documento,'
      
        '    coalesce(tb_recebimento.rec_valor_desconto, 0) as rec_valor_' +
        'desconto,'
      
        '    coalesce(tb_recebimento.rec_valor_acrescimo, 0) as rec_valor' +
        '_acrescimo,'
      '    tb_recebimento.rec_cliente,'
      '    tb_cliente.cli_rsocial_nome  '
      'from tb_bordero_recebimento_item'
      
        '   left outer join tb_recebimento on (tb_bordero_recebimento_ite' +
        'm.bri_recebimento = tb_recebimento.rec_id) and (tb_bordero_receb' +
        'imento_item.bri_empresa = tb_recebimento.rec_empresa)'
      
        '   left outer join tb_cliente on (tb_recebimento.rec_cliente = t' +
        'b_cliente.cli_id)'
      'where '
      '   ('
      '      (tb_bordero_recebimento_item.bri_empresa = :bri_empresa)'
      '   and '
      
        '      (tb_bordero_recebimento_item.bri_bordero_recebimento = :br' +
        'i_bordero_recebimento)'
      '   )'
      'order by tb_bordero_recebimento_item.bri_sequencial')
    Left = 98
    Top = 177
    ParamData = <
      item
        Name = 'BRI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BRI_BORDERO_RECEBIMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_BORDERO_REC_ITEMBRI_EMPRESA: TIntegerField
      FieldName = 'BRI_EMPRESA'
      Origin = 'BRI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_REC_ITEMBRI_BORDERO_RECEBIMENTO: TIntegerField
      FieldName = 'BRI_BORDERO_RECEBIMENTO'
      Origin = 'BRI_BORDERO_RECEBIMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_REC_ITEMBRI_SEQUENCIAL: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'BRI_SEQUENCIAL'
      Origin = 'BRI_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_REC_ITEMBRI_RECEBIMENTO: TIntegerField
      DisplayLabel = 'C'#243'digo Rec.'
      FieldName = 'BRI_RECEBIMENTO'
      Origin = 'BRI_RECEBIMENTO'
    end
    object fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_ABERTO: TBCDField
      DisplayLabel = 'Valor Aberto'
      FieldName = 'BRI_VALOR_ABERTO'
      Origin = 'BRI_VALOR_ABERTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_RECEBIDO: TBCDField
      DisplayLabel = 'Valor Recebido'
      FieldName = 'BRI_VALOR_RECEBIDO'
      Origin = 'BRI_VALOR_RECEBIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_REC_ITEMREC_DOCUMENTO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Documento'
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_REC_ITEMREC_TIPO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo'
      FieldName = 'REC_TIPO'
      Origin = 'REC_TIPO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_BORDERO_REC_ITEMREC_STATUS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status'
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_BORDERO_REC_ITEMREC_DT_EMISSAO: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_REC_ITEMREC_DT_VENCIMENTO: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Data Vencimento'
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_REC_ITEMREC_ORIGEM: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REC_ORIGEM'
      Origin = 'REC_ORIGEM'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryLISTA_BORDERO_REC_ITEMREC_ID_ORIGEM: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'REC_ID_ORIGEM'
      Origin = 'REC_ID_ORIGEM'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_REC_ITEMVALOR_DOCUMENTO: TBCDField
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
    object fdqryLISTA_BORDERO_REC_ITEMFC_VALOR_TOTAL: TCurrencyField
      DisplayLabel = 'Valor Total'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryLISTA_BORDERO_REC_ITEMREC_COBRAR_JUROS: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cobrar Juros'
      FieldName = 'REC_COBRAR_JUROS'
      Origin = 'REC_COBRAR_JUROS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_JUROS: TBCDField
      DisplayLabel = 'Valor Juros'
      FieldName = 'BRI_VALOR_JUROS'
      Origin = 'BRI_VALOR_JUROS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_REC_ITEMREC_CONTA_DEBITO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Conta D'#233'bito'
      FieldName = 'REC_CONTA_DEBITO'
      Origin = 'REC_CONTA_DEBITO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_MULTA: TBCDField
      DisplayLabel = 'Valor Multa'
      FieldName = 'BRI_VALOR_MULTA'
      Origin = 'BRI_VALOR_MULTA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_REC_ITEMREC_VALOR_JUROS: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Juros Recebido'
      FieldName = 'REC_VALOR_JUROS'
      Origin = 'REC_VALOR_JUROS'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_REC_ITEMREC_VALOR_DESCONTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Desconto'
      FieldName = 'REC_VALOR_DESCONTO'
      Origin = 'REC_VALOR_DESCONTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_REC_ITEMREC_VALOR_ACRESCIMO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Acr'#233'scimo'
      FieldName = 'REC_VALOR_ACRESCIMO'
      Origin = 'REC_VALOR_ACRESCIMO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_REC_ITEMREC_CLIENTE: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cliente'
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_REC_ITEMCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsLISTA_BORDERO_REC_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_BORDERO_REC_ITEM
    Left = 98
    Top = 228
  end
  object fdqrySEL_RECEBIMENTOS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoRecebimento
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_empresa,'
      '    tb_recebimento.rec_selecionado,'
      '    tb_recebimento.rec_tipo,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_cliente,'
      '    tb_recebimento.rec_sistema,'
      '    tb_recebimento.rec_documento,'
      '    tb_recebimento.rec_forma_pagto,'
      '    tb_recebimento.rec_dt_emissao,'
      '    tb_recebimento.rec_dt_vencimento,'
      '    tb_recebimento.rec_origem,'
      '    tb_recebimento.rec_id_origem,'
      '    tb_recebimento.rec_cobrar_juros,'
      '    tb_recebimento.rec_juros,'
      '    tb_recebimento.rec_valor,'
      '    tb_recebimento.rec_valor_desconto,'
      '    tb_recebimento.rec_valor_juros,'
      '    tb_recebimento.rec_valor_desc_cartao, '
      '    tb_recebimento.rec_valor_acrescimo,'
      '    tb_recebimento.rec_multa,'
      '    tb_recebimento.rec_conta_debito,'
      '    tb_recebimento.rec_valor_multa,'
      '    tb_recebimento.rec_perc_comissao,'
      '    tb_recebimento.rec_valor_comissao,'
      
        '    (current_date - (select(DATA) from SP_PROXIMO_DIA_UTIL(tb_re' +
        'cebimento.rec_dt_vencimento))) as DIAS_ATRASO,'
      
        '    (coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_recebim' +
        'ento.rec_valor_desconto, 0) + coalesce(tb_recebimento.rec_valor_' +
        'acrescimo, 0) + coalesce(tb_recebimento.rec_valor_juros, 0) ) va' +
        'lor_documento,'
      '    (coalesce(tb_recebimento.rec_valor, 0) '
      '     - coalesce(tb_recebimento.rec_valor_desc_cartao, 0) '
      '     - coalesce(tb_recebimento.rec_valor_desconto, 0) '
      '     + coalesce(tb_recebimento.rec_valor_acrescimo, 0) '
      '     + coalesce(tb_recebimento.rec_valor_juros, 0)'
      
        '     + coalesce(iif(tb_recebimento.rec_cobrar_juros = '#39'S'#39' and cu' +
        'rrent_date > tb_recebimento.rec_dt_vencimento,'
      
        '     tb_recebimento.rec_valor_multa + (select coalesce(valor_jur' +
        'os, 0) from sp_rec_juros_aberto(tb_recebimento.rec_empresa, tb_r' +
        'ecebimento.rec_id, current_date)), 0), 0)'
      '    ) as VALOR_TOTAL,'
      
        '    (select coalesce(valor_aberto, 0) from sp_recebimento_aberto' +
        '(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date' +
        ')) as VALOR_ABERTO,'
      
        '    (select coalesce(valor_juros, 0) from sp_rec_juros_aberto(tb' +
        '_recebimento.rec_empresa, tb_recebimento.rec_id, current_date)) ' +
        'as JUROS_ABERTO,'
      '    tb_cliente.cli_grupo,'
      '    tb_cliente_grupo.clig_descricao,'
      '    tb_cliente.cli_rsocial_nome'
      'from tb_recebimento'
      
        '   left outer join tb_cliente on (tb_recebimento.rec_cliente = t' +
        'b_cliente.cli_id)'
      
        '   left outer join tb_cliente_grupo on (tb_cliente.cli_grupo = t' +
        'b_cliente_grupo.clig_id)'
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_aberto = '#39'S'#39')'
      '   and '
      '      (tb_recebimento.rec_cliente = :rec_cliente)'
      '   and '
      
        '      ((tb_recebimento.rec_status <> '#39'PC'#39') and (tb_recebimento.r' +
        'ec_status <> '#39'BL'#39') and (tb_recebimento.rec_status <> '#39'CN'#39'))'
      '   and'
      '      ('
      '        not exists'
      '           (select '#39#39' from tb_bordero_recebimento_item'
      
        '             left outer join tb_bordero_recebimento on (tb_borde' +
        'ro_recebimento_item.bri_empresa = tb_bordero_recebimento.bdr_emp' +
        'resa) and (tb_bordero_recebimento_item.bri_bordero_recebimento =' +
        ' tb_bordero_recebimento.bdr_id)'
      
        '            where (tb_bordero_recebimento_item.bri_empresa = tb_' +
        'recebimento.rec_empresa) and'
      '                  (tb_bordero_recebimento.bdr_status = '#39'D'#39') and'
      
        '                  (tb_bordero_recebimento_item.bri_recebimento =' +
        ' tb_recebimento.rec_id))'
      '       )'
      '   )'
      'order by tb_recebimento.rec_dt_vencimento')
    Left = 305
    Top = 177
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
    object fdqrySEL_RECEBIMENTOSREC_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'REC_SELECIONADO'
      Origin = 'REC_SELECIONADO'
      Size = 1
    end
    object fdqrySEL_RECEBIMENTOSREC_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'REC_TIPO'
      Origin = 'REC_TIPO'
      Size = 2
    end
    object fdqrySEL_RECEBIMENTOSREC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      Size = 2
    end
    object fdqrySEL_RECEBIMENTOSREC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo Rec.'
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqrySEL_RECEBIMENTOSREC_DOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqrySEL_RECEBIMENTOSREC_DT_EMISSAO: TDateField
      DisplayLabel = 'Emiss'#227'o'
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
    end
    object fdqrySEL_RECEBIMENTOSREC_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Vencimento'
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object fdqrySEL_RECEBIMENTOSVALOR_DOCUMENTO: TBCDField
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
    object fdqrySEL_RECEBIMENTOSVALOR_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor '#224' receber'
      FieldName = 'VALOR_ABERTO'
      Origin = 'VALOR_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_RECEBIMENTOSREC_ORIGEM: TStringField
      FieldName = 'REC_ORIGEM'
      Origin = 'REC_ORIGEM'
      Required = True
      Size = 30
    end
    object fdqrySEL_RECEBIMENTOSREC_ID_ORIGEM: TIntegerField
      FieldName = 'REC_ID_ORIGEM'
      Origin = 'REC_ID_ORIGEM'
    end
    object fdqrySEL_RECEBIMENTOSREC_EMPRESA: TIntegerField
      FieldName = 'REC_EMPRESA'
      Origin = 'REC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqrySEL_RECEBIMENTOSREC_COBRAR_JUROS: TStringField
      DisplayLabel = 'C. Juros'
      FieldName = 'REC_COBRAR_JUROS'
      Origin = 'REC_COBRAR_JUROS'
      Size = 1
    end
    object fdqrySEL_RECEBIMENTOSREC_JUROS: TBCDField
      DisplayLabel = 'Juros (%)'
      FieldName = 'REC_JUROS'
      Origin = 'REC_JUROS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_RECEBIMENTOSREC_VALOR_JUROS: TBCDField
      DisplayLabel = 'Valor Juros'
      FieldName = 'REC_VALOR_JUROS'
      Origin = 'REC_VALOR_JUROS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_RECEBIMENTOSJUROS_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Juros Aberto'
      FieldName = 'JUROS_ABERTO'
      Origin = 'JUROS_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_RECEBIMENTOSREC_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'REC_VALOR_DESCONTO'
      Origin = 'REC_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_RECEBIMENTOSFC_VALOR_MULTA: TCurrencyField
      DisplayLabel = 'Valor Multa'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_MULTA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqrySEL_RECEBIMENTOSREC_VALOR_DESC_CARTAO: TBCDField
      FieldName = 'REC_VALOR_DESC_CARTAO'
      Origin = 'REC_VALOR_DESC_CARTAO'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_RECEBIMENTOSREC_VALOR_ACRESCIMO: TBCDField
      FieldName = 'REC_VALOR_ACRESCIMO'
      Origin = 'REC_VALOR_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_RECEBIMENTOSREC_VALOR_MULTA: TBCDField
      DisplayLabel = 'Valor Multa'
      FieldName = 'REC_VALOR_MULTA'
      Origin = 'REC_VALOR_MULTA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_RECEBIMENTOSREC_VALOR: TBCDField
      DisplayLabel = 'Valor Doc.'
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_RECEBIMENTOSREC_MULTA: TBCDField
      FieldName = 'REC_MULTA'
      Origin = 'REC_MULTA'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_RECEBIMENTOSREC_PERC_COMISSAO: TBCDField
      FieldName = 'REC_PERC_COMISSAO'
      Origin = 'REC_PERC_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_RECEBIMENTOSREC_VALOR_COMISSAO: TBCDField
      FieldName = 'REC_VALOR_COMISSAO'
      Origin = 'REC_VALOR_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_RECEBIMENTOSDIAS_ATRASO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Atraso'
      FieldName = 'DIAS_ATRASO'
      Origin = 'DIAS_ATRASO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqrySEL_RECEBIMENTOSVALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Total'
      FieldName = 'VALOR_TOTAL'
      Origin = 'VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_RECEBIMENTOSREC_CONTA_DEBITO: TIntegerField
      FieldName = 'REC_CONTA_DEBITO'
      Origin = 'REC_CONTA_DEBITO'
    end
    object fdqrySEL_RECEBIMENTOSREC_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
    end
    object fdqrySEL_RECEBIMENTOSREC_SISTEMA: TStringField
      FieldName = 'REC_SISTEMA'
      Origin = 'REC_SISTEMA'
      Size = 10
    end
    object fdqrySEL_RECEBIMENTOSREC_FORMA_PAGTO: TIntegerField
      FieldName = 'REC_FORMA_PAGTO'
      Origin = 'REC_FORMA_PAGTO'
    end
    object fdqrySEL_RECEBIMENTOSCLI_GRUPO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Grupo'
      FieldName = 'CLI_GRUPO'
      Origin = 'CLI_GRUPO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqrySEL_RECEBIMENTOSCLIG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Grupo'
      FieldName = 'CLIG_DESCRICAO'
      Origin = 'CLIG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySEL_RECEBIMENTOSCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsSEL_RECEBIMENTOS: TDataSource
    DataSet = fdqrySEL_RECEBIMENTOS
    Left = 305
    Top = 228
  end
  object fdqryTB_BORDERO_REC: TFDQuery
    OnCalcFields = fdqryTB_BORDERO_RECCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoRecebimento
    SQL.Strings = (
      'select '
      '    tb_bordero_recebimento.bdr_empresa,'
      '    tb_bordero_recebimento.bdr_id,'
      '    tb_bordero_recebimento.bdr_cliente,'
      '    tb_bordero_recebimento.bdr_dt_lancamento,'
      '    tb_bordero_recebimento.bdr_dt_emissao,'
      '    tb_bordero_recebimento.bdr_quantidade_cheque,'
      '    tb_bordero_recebimento.bdr_valor_cheque,'
      '    tb_bordero_recebimento.bdr_quantidade_recebimento,'
      '    tb_bordero_recebimento.bdr_valor_recebimento,'
      '    tb_bordero_recebimento.bdr_quantidade_credito,'
      '    tb_bordero_recebimento.bdr_valor_credito,'
      '    tb_bordero_recebimento.bdr_quantidade_juros,'
      '    tb_bordero_recebimento.bdr_valor_juros,'
      '    tb_bordero_recebimento.bdr_valor_recebido_dinheiro,'
      '    tb_bordero_recebimento.bdr_valor_recebido_cartao,'
      '    tb_bordero_recebimento.bdr_valor_mov_bancaria,'
      '    tb_bordero_recebimento.bdr_valor_recebido_total,'
      '    tb_bordero_recebimento.bdr_valor_total_receber,'
      '    tb_bordero_recebimento.bdr_usuario,'
      '    tb_bordero_recebimento.bdr_gera_credito,'
      '    tb_bordero_recebimento.bdr_status,'
      '    tb_bordero_recebimento.bdr_caixa,'
      '    tb_bordero_recebimento.bdr_caixa_troco,'
      '    tb_bordero_recebimento.bdr_conta,'
      '    tb_bordero_recebimento.bdr_origem,'
      '    tb_bordero_recebimento.bdr_id_origem,'
      '    tb_bordero_recebimento.bdr_observacao'
      'from tb_bordero_recebimento'
      'where '
      '   ('
      '      (tb_bordero_recebimento.bdr_empresa = :bdr_empresa)'
      '   and'
      '      (tb_bordero_recebimento.bdr_id = :bdr_id)'
      '   )')
    Left = 305
    Top = 80
    ParamData = <
      item
        Name = 'BDR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BDR_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_BORDERO_RECBDR_EMPRESA: TIntegerField
      FieldName = 'BDR_EMPRESA'
      Origin = 'BDR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BORDERO_RECBDR_ID: TIntegerField
      FieldName = 'BDR_ID'
      Origin = 'BDR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BORDERO_RECBDR_CLIENTE: TIntegerField
      FieldName = 'BDR_CLIENTE'
      Origin = 'BDR_CLIENTE'
    end
    object fdqryTB_BORDERO_RECBDR_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'BDR_DT_LANCAMENTO'
      Origin = 'BDR_DT_LANCAMENTO'
    end
    object fdqryTB_BORDERO_RECBDR_DT_EMISSAO: TDateField
      FieldName = 'BDR_DT_EMISSAO'
      Origin = 'BDR_DT_EMISSAO'
    end
    object fdqryTB_BORDERO_RECBDR_QUANTIDADE_CHEQUE: TIntegerField
      FieldName = 'BDR_QUANTIDADE_CHEQUE'
      Origin = 'BDR_QUANTIDADE_CHEQUE'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_BORDERO_RECBDR_VALOR_CHEQUE: TBCDField
      FieldName = 'BDR_VALOR_CHEQUE'
      Origin = 'BDR_VALOR_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RECBDR_QUANTIDADE_RECEBIMENTO: TIntegerField
      FieldName = 'BDR_QUANTIDADE_RECEBIMENTO'
      Origin = 'BDR_QUANTIDADE_RECEBIMENTO'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_BORDERO_RECBDR_VALOR_RECEBIMENTO: TBCDField
      FieldName = 'BDR_VALOR_RECEBIMENTO'
      Origin = 'BDR_VALOR_RECEBIMENTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RECBDR_QUANTIDADE_CREDITO: TIntegerField
      FieldName = 'BDR_QUANTIDADE_CREDITO'
      Origin = 'BDR_QUANTIDADE_CREDITO'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_BORDERO_RECBDR_VALOR_CREDITO: TBCDField
      FieldName = 'BDR_VALOR_CREDITO'
      Origin = 'BDR_VALOR_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RECBDR_QUANTIDADE_JUROS: TIntegerField
      FieldName = 'BDR_QUANTIDADE_JUROS'
      Origin = 'BDR_QUANTIDADE_JUROS'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_BORDERO_RECBDR_VALOR_JUROS: TBCDField
      FieldName = 'BDR_VALOR_JUROS'
      Origin = 'BDR_VALOR_JUROS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RECBDR_USUARIO: TIntegerField
      FieldName = 'BDR_USUARIO'
      Origin = 'BDR_USUARIO'
    end
    object fdqryTB_BORDERO_RECBDR_STATUS: TStringField
      FieldName = 'BDR_STATUS'
      Origin = 'BDR_STATUS'
      Required = True
      Size = 1
    end
    object fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_CARTAO: TBCDField
      FieldName = 'BDR_VALOR_RECEBIDO_CARTAO'
      Origin = 'BDR_VALOR_RECEBIDO_CARTAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO: TBCDField
      FieldName = 'BDR_VALOR_RECEBIDO_DINHEIRO'
      Origin = 'BDR_VALOR_RECEBIDO_DINHEIRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_TOTAL: TBCDField
      DisplayLabel = 'Total Recebido'
      FieldName = 'BDR_VALOR_RECEBIDO_TOTAL'
      Origin = 'BDR_VALOR_RECEBIDO_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RECBDR_VALOR_TOTAL_RECEBER: TBCDField
      FieldName = 'BDR_VALOR_TOTAL_RECEBER'
      Origin = 'BDR_VALOR_TOTAL_RECEBER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RECFC_QTDE_RECEBIMENTO: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'FC_QTDE_RECEBIMENTO'
      DisplayFormat = ',0'
      EditFormat = ',0'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECFC_VALOR_RECEBIMENTO: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_RECEBIMENTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECFC_QTDE_CREDITO: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'FC_QTDE_CREDITO'
      DisplayFormat = ',0'
      EditFormat = ',0'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECFC_VALOR_CREDITO: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECFC_QTDE_JUROS: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'FC_QTDE_JUROS'
      DisplayFormat = ',0'
      EditFormat = ',0'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECFC_VALOR_JUROS: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_JUROS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECFC_QTDE_CHEQUE: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'FC_QTDE_CHEQUE'
      DisplayFormat = ',0'
      EditFormat = ',0'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECFC_VALOR_CHEQUE: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECFC_TOTAL_RECEBIDO: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_RECEBIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECFC_TOTAL_DIFERENCA: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_DIFERENCA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECFC_TOTAL_RECEBER: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_RECEBER'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECBDR_GERA_CREDITO: TStringField
      DisplayLabel = 'Gera Cr'#233'dito'
      FieldName = 'BDR_GERA_CREDITO'
      Origin = 'BDR_GERA_CREDITO'
      Size = 1
    end
    object fdqryTB_BORDERO_RECBDR_VALOR_MOV_BANCARIA: TBCDField
      FieldName = 'BDR_VALOR_MOV_BANCARIA'
      Origin = 'BDR_VALOR_MOV_BANCARIA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RECFC_VALOR_MOV_BANCARIA: TCurrencyField
      DisplayLabel = 'Mov. Banc'#225'ria'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_MOV_BANCARIA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_BORDERO_RECBDR_CAIXA: TIntegerField
      DisplayLabel = 'Caixa'
      FieldName = 'BDR_CAIXA'
      Origin = 'BDR_CAIXA'
    end
    object fdqryTB_BORDERO_RECBDR_CONTA: TIntegerField
      DisplayLabel = 'Conta'
      FieldName = 'BDR_CONTA'
      Origin = 'BDR_CONTA'
    end
    object fdqryTB_BORDERO_RECFC_VALOR_MULTA_REC: TCurrencyField
      DisplayLabel = 'Multa Recebida'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_MULTA_REC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_BORDERO_RECFC_VALOR_MORA_JUROS: TCurrencyField
      DisplayLabel = 'Mora Juros'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_MORA_JUROS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_BORDERO_RECFC_TOTAL_DESCONTO: TCurrencyField
      DisplayLabel = 'Valor Desconto'
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_BORDERO_RECFC_VALOR_JUROS_REC: TCurrencyField
      DisplayLabel = 'Valor Juros REce'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_JUROS_REC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_BORDERO_RECFC_VALOR_DESCONTO_CONCEDIDO: TCurrencyField
      DisplayLabel = 'Desconto Concedido'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_DESCONTO_CONCEDIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_BORDERO_RECBDR_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'BDR_ORIGEM'
      Origin = 'BDR_ORIGEM'
      Size = 10
    end
    object fdqryTB_BORDERO_RECBDR_ID_ORIGEM: TIntegerField
      DisplayLabel = 'Id. Origem'
      FieldName = 'BDR_ID_ORIGEM'
      Origin = 'BDR_ID_ORIGEM'
    end
    object fdqryTB_BORDERO_RECBDR_CAIXA_TROCO: TIntegerField
      DisplayLabel = 'Caixa Troco'
      FieldName = 'BDR_CAIXA_TROCO'
      Origin = 'BDR_CAIXA_TROCO'
    end
    object fdqryTB_BORDERO_RECBDR_OBSERVACAO: TStringField
      FieldName = 'BDR_OBSERVACAO'
      Origin = 'BDR_OBSERVACAO'
      Size = 5000
    end
  end
  object fdqryLISTA_CHEQUE_RECEBIDO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoRecebimento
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
      '      (tb_cheque_recebido.chr_origem = '#39'BD.REC'#39')'
      '   and '
      '      (tb_cheque_recebido.chr_id_origem = :bordero_recebimento)'
      '   )'
      'order by tb_cheque_recebido.chr_id')
    Left = 98
    Top = 280
    ParamData = <
      item
        Name = 'CHR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BORDERO_RECEBIMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_EMPRESA: TIntegerField
      FieldName = 'CHR_EMPRESA'
      Origin = 'CHR_EMPRESA'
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
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CHR_ID'
      Origin = 'CHR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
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
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_CHEQUE: TStringField
      DisplayLabel = 'N'#250'mero Cheque'
      FieldName = 'CHR_NUMERO_CHEQUE'
      Origin = 'CHR_NUMERO_CHEQUE'
      Size = 15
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
      DisplayLabel = 'Venc.Original'
      FieldName = 'CHR_VENCIMENTO_ORIGINAL'
      Origin = 'CHR_VENCIMENTO_ORIGINAL'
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
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_TIPO_CHEQUE: TStringField
      DisplayLabel = 'Tipo Cheque'
      FieldName = 'CHR_TIPO_CHEQUE'
      Origin = 'CHR_TIPO_CHEQUE'
      Size = 1
    end
    object fdqryLISTA_CHEQUE_RECEBIDOEMT_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Emitente'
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
    Left = 98
    Top = 328
  end
  object fdqryBORDERO_RECEBIMENTO_CONFIG: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoRecebimento
    SQL.Strings = (
      'select *'
      'from tb_bordero_recebimento_config'
      'where '
      '   ('
      '      (tb_bordero_recebimento_config.brc_empresa = :brc_empresa)'
      '   )')
    Left = 98
    Top = 377
    ParamData = <
      item
        Name = 'BRC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryBORDERO_RECEBIMENTO_CONFIGBRC_EMPRESA: TIntegerField
      FieldName = 'BRC_EMPRESA'
      Origin = 'BRC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryBORDERO_RECEBIMENTO_CONFIGBRC_ID: TIntegerField
      FieldName = 'BRC_ID'
      Origin = 'BRC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryBORDERO_RECEBIMENTO_CONFIGBRC_IMPRIME_ITENS_DOCUMENTO: TStringField
      FieldName = 'BRC_IMPRIME_ITENS_DOCUMENTO'
      Origin = 'BRC_IMPRIME_ITENS_DOCUMENTO'
      Size = 1
    end
    object fdqryBORDERO_RECEBIMENTO_CONFIGBRC_IMPRIME_RECIBO: TStringField
      FieldName = 'BRC_IMPRIME_RECIBO'
      Origin = 'BRC_IMPRIME_RECIBO'
      Size = 1
    end
    object fdqryBORDERO_RECEBIMENTO_CONFIGBRC_TIPO_IMPRESSAO: TStringField
      FieldName = 'BRC_TIPO_IMPRESSAO'
      Origin = 'BRC_TIPO_IMPRESSAO'
      Size = 1
    end
    object fdqryBORDERO_RECEBIMENTO_CONFIGBRC_ARQUIVO_IMPRESSAO: TStringField
      FieldName = 'BRC_ARQUIVO_IMPRESSAO'
      Origin = 'BRC_ARQUIVO_IMPRESSAO'
      Size = 255
    end
    object fdqryBORDERO_RECEBIMENTO_CONFIGBRC_ARQUIVO_IMPRESSAO_ITENS: TStringField
      FieldName = 'BRC_ARQUIVO_IMPRESSAO_ITENS'
      Origin = 'BRC_ARQUIVO_IMPRESSAO_ITENS'
      Size = 255
    end
    object fdqryBORDERO_RECEBIMENTO_CONFIGBRC_MOSTRAR_PREVIEW: TStringField
      FieldName = 'BRC_MOSTRAR_PREVIEW'
      Origin = 'BRC_MOSTRAR_PREVIEW'
      Size = 1
    end
    object fdqryBORDERO_RECEBIMENTO_CONFIGBRC_MOSTRAR_IMPRESSORA: TStringField
      FieldName = 'BRC_MOSTRAR_IMPRESSORA'
      Origin = 'BRC_MOSTRAR_IMPRESSORA'
      Size = 1
    end
    object fdqryBORDERO_RECEBIMENTO_CONFIGBRC_TIPO_RECEBIMENTO: TStringField
      FieldName = 'BRC_TIPO_RECEBIMENTO'
      Origin = 'BRC_TIPO_RECEBIMENTO'
      Size = 1
    end
    object fdqryBORDERO_RECEBIMENTO_CONFIGBRC_ARQUIVO_IMPRESSAO_RESTANTE: TStringField
      FieldName = 'BRC_ARQUIVO_IMPRESSAO_RESTANTE'
      Origin = 'BRC_ARQUIVO_IMPRESSAO_RESTANTE'
      Size = 255
    end
  end
  object dsBORDERO_RECEBIMENTO_CONFIG: TDataSource
    AutoEdit = False
    DataSet = fdqryBORDERO_RECEBIMENTO_CONFIG
    Left = 98
    Top = 428
  end
  object fdqryLISTA_CONTA_BANCARIA_MOV: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoRecebimento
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
      '      (tb_conta_bancaria_mov.cbcm_origem = '#39'BD.REC'#39')'
      '   and '
      '      (tb_conta_bancaria_mov.cbcm_id_origem = :cbcm_id_origem)'
      '   )'
      'order by tb_conta_bancaria_mov.cbcm_id desc')
    Left = 475
    Top = 128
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
    Left = 475
    Top = 177
  end
  object fdqryReciboPagamento: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoRecebimento
    SQL.Strings = (
      'select '
      '    tb_bordero_recebimento.bdr_id,'
      '    tb_bordero_recebimento.bdr_cliente,'
      '    tb_bordero_recebimento.bdr_dt_lancamento,'
      '    tb_bordero_recebimento.bdr_dt_emissao,'
      '    tb_bordero_recebimento.bdr_valor_recebido_total,'
      '    tb_bordero_recebimento.bdr_valor_total_receber,'
      
        '    (coalesce(tb_bordero_recebimento.bdr_valor_recebido_total, 0' +
        ') - coalesce(tb_bordero_recebimento.bdr_valor_total_receber, 0))' +
        ' as brd_troco,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cliente.cli_ie_rg,'
      '    tb_cliente.cli_endereco,'
      '    tb_cliente.cli_complemento,'
      '    tb_cliente.cli_numero,'
      '    tb_cliente.cli_bairro,'
      '    tb_cliente.cli_cidade,'
      '    tb_cliente.cli_cep,'
      '    tb_cliente.cli_telefone,'
      '    tb_estado.est_sigla,'
      '    tb_cidade.cid_nome'
      'from tb_bordero_recebimento'
      
        '   left outer join tb_cliente on (tb_bordero_recebimento.bdr_cli' +
        'ente = tb_cliente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      'where '
      '   ('
      '      (tb_bordero_recebimento.bdr_empresa = :bdr_empresa)'
      '   and '
      '      (tb_bordero_recebimento.bdr_id = :bdr_id)'
      '   )')
    Left = 475
    Top = 32
    ParamData = <
      item
        Name = 'BDR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BDR_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryReciboPagamentoBDR_CLIENTE: TIntegerField
      FieldName = 'BDR_CLIENTE'
      Origin = 'BDR_CLIENTE'
    end
    object fdqryReciboPagamentoBDR_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'BDR_DT_LANCAMENTO'
      Origin = 'BDR_DT_LANCAMENTO'
    end
    object fdqryReciboPagamentoBDR_DT_EMISSAO: TDateField
      FieldName = 'BDR_DT_EMISSAO'
      Origin = 'BDR_DT_EMISSAO'
    end
    object fdqryReciboPagamentoBDR_VALOR_RECEBIDO_TOTAL: TBCDField
      FieldName = 'BDR_VALOR_RECEBIDO_TOTAL'
      Origin = 'BDR_VALOR_RECEBIDO_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryReciboPagamentoBDR_VALOR_TOTAL_RECEBER: TBCDField
      FieldName = 'BDR_VALOR_TOTAL_RECEBER'
      Origin = 'BDR_VALOR_TOTAL_RECEBER'
      Precision = 18
      Size = 2
    end
    object fdqryReciboPagamentoCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryReciboPagamentoCLI_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryReciboPagamentoCLI_IE_RG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_IE_RG'
      Origin = 'CLI_IE_RG'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryReciboPagamentoCLI_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryReciboPagamentoCLI_COMPLEMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_COMPLEMENTO'
      Origin = 'CLI_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryReciboPagamentoCLI_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryReciboPagamentoCLI_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryReciboPagamentoCLI_CIDADE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CIDADE'
      Origin = 'CLI_CIDADE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryReciboPagamentoCLI_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryReciboPagamentoCLI_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryReciboPagamentoEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryReciboPagamentoCID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryReciboPagamentoBDR_ID: TIntegerField
      FieldName = 'BDR_ID'
      Origin = 'BDR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryReciboPagamentoBRD_TROCO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'BRD_TROCO'
      Origin = 'BRD_TROCO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryValorAbertoCliente: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoRecebimento
    SQL.Strings = (
      'select '
      
        '  sum ((select coalesce(valor_aberto, 0) from sp_recebimento_abe' +
        'rto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_d' +
        'ate))) as VALOR_ABERTO'
      'from tb_recebimento'
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_cliente = :rec_cliente)'
      '   and'
      '      (tb_recebimento.rec_aberto = '#39'S'#39')'
      '   and'
      '      (tb_recebimento.rec_tipo <> '#39'CR'#39')'
      '   )'
      '')
    Left = 639
    Top = 32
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
    object fdqryValorAbertoClienteVALOR_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_ABERTO'
      Origin = 'VALOR_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryREL_BORDERO_REC_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoRecebimento
    SQL.Strings = (
      'select'
      '    tb_bordero_recebimento_item.bri_empresa,'
      '    tb_bordero_recebimento_item.bri_bordero_recebimento,'
      '    tb_bordero_recebimento_item.bri_sequencial,'
      '    tb_bordero_recebimento_item.bri_recebimento,'
      '    tb_bordero_recebimento_item.bri_valor_aberto,'
      '    tb_bordero_recebimento_item.bri_valor_recebido,'
      '    tb_bordero_recebimento_item.bri_valor_juros,       '
      '    case tb_recebimento.rec_tipo when '#39'DP'#39' then '#39'DUPLICATA'#39
      '                                 when '#39'JR'#39' then '#39'JUROS'#39
      '                                 when '#39'CR'#39' then '#39'CREDITO'#39
      '    end as rec_tipo,   '
      '    case tb_recebimento.rec_status when '#39'AB'#39' then '#39'ABERTO'#39' '
      '                                   when '#39'CN'#39' then '#39'CANCELADO'#39
      '                                   when '#39'BX'#39' then '#39'BAIXADO'#39
      '                                   when '#39'PB'#39' then '#39'PARC. BX'#39'    '
      
        '                                   when '#39'PC'#39' then '#39'PG CARTAO'#39'   ' +
        ' '
      '                                   when '#39'BL'#39' then '#39'BOLETO'#39'    '
      '    end as rec_status, '
      '    tb_recebimento.rec_documento,'
      '    tb_recebimento.rec_id_origem,'
      '    tb_recebimento.rec_dt_emissao,'
      '    tb_recebimento.rec_dt_vencimento,'
      '    tb_recebimento.rec_valor,'
      '    case tb_recebimento.rec_sistema when '#39'S'#39' then '#39'SIM'#39
      '                                    else '#39'NAO'#39
      '    end as rec_sistema,'
      '    tb_recebimento.rec_valor_desconto,'
      '    tb_recebimento.rec_valor_acrescimo,'
      '    tb_recebimento.rec_cliente,'
      '    tb_cliente.cli_rsocial_nome,'
      
        '    (tb_recebimento.rec_empresa || '#39'-'#39' || tb_recebimento.rec_cli' +
        'ente) as rec_quebra,'
      '    (select first 1'
      
        '        tb_bordero_recebimento_item_ultimo.bri_bordero_recebimen' +
        'to'
      
        '    from tb_bordero_recebimento_item tb_bordero_recebimento_item' +
        '_ultimo'
      
        '       inner join tb_bordero_recebimento tb_bordero_recebimento_' +
        'ultimo on (tb_bordero_recebimento_item_ultimo.bri_empresa = tb_b' +
        'ordero_recebimento_ultimo.bdr_empresa) and (tb_bordero_recebimen' +
        'to_item_ultimo.bri_bordero_recebimento = tb_bordero_recebimento_' +
        'ultimo.bdr_id)'
      '    where '
      '       ('
      
        '          (tb_bordero_recebimento_item_ultimo.bri_empresa = :bri' +
        '_empresa)'
      '       and '
      
        '          (tb_bordero_recebimento_item_ultimo.bri_recebimento = ' +
        'tb_bordero_recebimento_item.bri_recebimento)'
      '       and '
      '          (tb_bordero_recebimento_ultimo.bdr_status = '#39'A'#39')'
      '       and'
      
        '          (tb_bordero_recebimento_item_ultimo.bri_bordero_recebi' +
        'mento <> :bri_bordero_recebimento)'
      '       )'
      
        '    order by tb_bordero_recebimento_item_ultimo.bri_bordero_rece' +
        'bimento desc) as brdi_ultimo_bordero'
      'from tb_bordero_recebimento_item'
      
        '   left outer join tb_recebimento on (tb_bordero_recebimento_ite' +
        'm.bri_recebimento = tb_recebimento.rec_id) and (tb_bordero_receb' +
        'imento_item.bri_empresa = tb_recebimento.rec_empresa)'
      
        '   left outer join tb_cliente on (tb_recebimento.rec_cliente = t' +
        'b_cliente.cli_id)'
      'where '
      '   ('
      '      (tb_bordero_recebimento_item.bri_empresa = :bri_empresa)'
      '   and '
      
        '      (tb_bordero_recebimento_item.bri_bordero_recebimento = :br' +
        'i_bordero_recebimento)'
      '   )'
      'order by tb_cliente.cli_rsocial_nome, rec_quebra')
    Left = 825
    Top = 80
    ParamData = <
      item
        Name = 'BRI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BRI_BORDERO_RECEBIMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryREL_BORDERO_REC_ITEMBRI_EMPRESA: TIntegerField
      FieldName = 'BRI_EMPRESA'
      Origin = 'BRI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_BORDERO_REC_ITEMBRI_BORDERO_RECEBIMENTO: TIntegerField
      FieldName = 'BRI_BORDERO_RECEBIMENTO'
      Origin = 'BRI_BORDERO_RECEBIMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_BORDERO_REC_ITEMBRI_SEQUENCIAL: TIntegerField
      FieldName = 'BRI_SEQUENCIAL'
      Origin = 'BRI_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_BORDERO_REC_ITEMBRI_RECEBIMENTO: TIntegerField
      FieldName = 'BRI_RECEBIMENTO'
      Origin = 'BRI_RECEBIMENTO'
    end
    object fdqryREL_BORDERO_REC_ITEMBRI_VALOR_ABERTO: TBCDField
      FieldName = 'BRI_VALOR_ABERTO'
      Origin = 'BRI_VALOR_ABERTO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_BORDERO_REC_ITEMBRI_VALOR_RECEBIDO: TBCDField
      FieldName = 'BRI_VALOR_RECEBIDO'
      Origin = 'BRI_VALOR_RECEBIDO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_BORDERO_REC_ITEMBRI_VALOR_JUROS: TBCDField
      FieldName = 'BRI_VALOR_JUROS'
      Origin = 'BRI_VALOR_JUROS'
      Precision = 18
      Size = 2
    end
    object fdqryREL_BORDERO_REC_ITEMREC_DOCUMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_BORDERO_REC_ITEMREC_DT_EMISSAO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_BORDERO_REC_ITEMREC_DT_VENCIMENTO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_BORDERO_REC_ITEMREC_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_BORDERO_REC_ITEMREC_TIPO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REC_TIPO'
      Origin = 'REC_TIPO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 9
    end
    object fdqryREL_BORDERO_REC_ITEMREC_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 9
    end
    object fdqryREL_BORDERO_REC_ITEMREC_SISTEMA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REC_SISTEMA'
      Origin = 'REC_SISTEMA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 3
    end
    object fdqryREL_BORDERO_REC_ITEMREC_VALOR_DESCONTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'REC_VALOR_DESCONTO'
      Origin = 'REC_VALOR_DESCONTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_BORDERO_REC_ITEMREC_VALOR_ACRESCIMO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'REC_VALOR_ACRESCIMO'
      Origin = 'REC_VALOR_ACRESCIMO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_BORDERO_REC_ITEMREC_ID_ORIGEM: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'REC_ID_ORIGEM'
      Origin = 'REC_ID_ORIGEM'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_BORDERO_REC_ITEMREC_CLIENTE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_BORDERO_REC_ITEMCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_BORDERO_REC_ITEMREC_QUEBRA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REC_QUEBRA'
      Origin = 'REC_QUEBRA'
      ProviderFlags = []
      ReadOnly = True
      Size = 23
    end
    object fdqryREL_BORDERO_REC_ITEMBRDI_ULTIMO_BORDERO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'BRDI_ULTIMO_BORDERO'
      Origin = 'BRDI_ULTIMO_BORDERO'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object fdqryREL_BORDERO_REC_CHEQUE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoRecebimento
    SQL.Strings = (
      'select '
      '    tb_cheque_recebido.chr_empresa,'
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
      '    tb_cheque_recebido.chr_banco,'
      '    tb_cheque_recebido.chr_numero_agencia,'
      '    tb_cheque_recebido.chr_numero_conta,'
      '    tb_cheque_recebido.chr_valor_cheque,'
      '    tb_cheque_recebido.chr_dt_emissao,'
      '    tb_cheque_recebido.chr_dt_vencimento,'
      '    tb_cheque_recebido.chr_vencimento_original,'
      '    tb_cheque_recebido.chr_tipo_cheque,'
      '    tb_banco.bco_nome_banco,'
      '    tb_cliente.cli_rsocial_nome,'
      '    case tb_cheque_recebido.chr_sistema when '#39'S'#39' then '#39'SIM'#39
      '                                        else '#39'NAO'#39
      '    end as chr_sistema,'
      
        '    (tb_cheque_recebido.chr_empresa || '#39'-'#39' || tb_cheque_recebido' +
        '.chr_cliente) as chr_quebra'
      'from tb_cheque_recebido'
      
        '   left outer join tb_cliente on (tb_cheque_recebido.chr_cliente' +
        ' = tb_cliente.cli_id)'
      
        '   left outer join tb_banco on (tb_cheque_recebido.chr_banco = t' +
        'b_banco.bco_codigo_banco)'
      'where'
      '   ('
      '      (tb_cheque_recebido.chr_empresa = :chr_empresa)'
      '   and '
      '      (tb_cheque_recebido.chr_origem = '#39'BD.REC'#39')'
      '   and '
      '      (tb_cheque_recebido.chr_id_origem = :bordero_recebimento)'
      '   )'
      
        'order by tb_cliente.cli_rsocial_nome, chr_quebra, tb_cheque_rece' +
        'bido.chr_id')
    Left = 825
    Top = 128
    ParamData = <
      item
        Name = 'CHR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BORDERO_RECEBIMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryREL_BORDERO_REC_CHEQUECHR_EMPRESA: TIntegerField
      FieldName = 'CHR_EMPRESA'
      Origin = 'CHR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_BORDERO_REC_CHEQUECHR_ID: TIntegerField
      FieldName = 'CHR_ID'
      Origin = 'CHR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_BORDERO_REC_CHEQUECHR_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_STATUS'
      Origin = 'CHR_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 9
    end
    object fdqryREL_BORDERO_REC_CHEQUECHR_SITUACAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_SITUACAO'
      Origin = 'CHR_SITUACAO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 12
    end
    object fdqryREL_BORDERO_REC_CHEQUECHR_CLIENTE: TIntegerField
      FieldName = 'CHR_CLIENTE'
      Origin = 'CHR_CLIENTE'
    end
    object fdqryREL_BORDERO_REC_CHEQUECHR_NUMERO_CHEQUE: TStringField
      FieldName = 'CHR_NUMERO_CHEQUE'
      Origin = 'CHR_NUMERO_CHEQUE'
      Size = 15
    end
    object fdqryREL_BORDERO_REC_CHEQUECHR_BANCO: TStringField
      FieldName = 'CHR_BANCO'
      Origin = 'CHR_BANCO'
      Size = 10
    end
    object fdqryREL_BORDERO_REC_CHEQUECHR_NUMERO_AGENCIA: TStringField
      FieldName = 'CHR_NUMERO_AGENCIA'
      Origin = 'CHR_NUMERO_AGENCIA'
      Size = 10
    end
    object fdqryREL_BORDERO_REC_CHEQUECHR_NUMERO_CONTA: TStringField
      FieldName = 'CHR_NUMERO_CONTA'
      Origin = 'CHR_NUMERO_CONTA'
      Size = 14
    end
    object fdqryREL_BORDERO_REC_CHEQUECHR_VALOR_CHEQUE: TBCDField
      FieldName = 'CHR_VALOR_CHEQUE'
      Origin = 'CHR_VALOR_CHEQUE'
      Precision = 18
      Size = 2
    end
    object fdqryREL_BORDERO_REC_CHEQUECHR_DT_EMISSAO: TDateField
      FieldName = 'CHR_DT_EMISSAO'
      Origin = 'CHR_DT_EMISSAO'
    end
    object fdqryREL_BORDERO_REC_CHEQUECHR_DT_VENCIMENTO: TDateField
      FieldName = 'CHR_DT_VENCIMENTO'
      Origin = 'CHR_DT_VENCIMENTO'
    end
    object fdqryREL_BORDERO_REC_CHEQUECHR_VENCIMENTO_ORIGINAL: TDateField
      FieldName = 'CHR_VENCIMENTO_ORIGINAL'
      Origin = 'CHR_VENCIMENTO_ORIGINAL'
    end
    object fdqryREL_BORDERO_REC_CHEQUECHR_TIPO_CHEQUE: TStringField
      FieldName = 'CHR_TIPO_CHEQUE'
      Origin = 'CHR_TIPO_CHEQUE'
      Size = 1
    end
    object fdqryREL_BORDERO_REC_CHEQUEBCO_NOME_BANCO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'BCO_NOME_BANCO'
      Origin = 'BCO_NOME_BANCO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryREL_BORDERO_REC_CHEQUECLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_BORDERO_REC_CHEQUECHR_SISTEMA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_SISTEMA'
      Origin = 'CHR_SISTEMA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 3
    end
    object fdqryREL_BORDERO_REC_CHEQUECHR_QUEBRA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_QUEBRA'
      Origin = 'CHR_QUEBRA'
      ProviderFlags = []
      ReadOnly = True
      Size = 23
    end
  end
  object fdqryREL_BORDERO_REC_MOV_CONTA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoRecebimento
    SQL.Strings = (
      'select '
      '    tb_conta_bancaria_mov.cbcm_empresa,'
      
        '    case tb_conta_bancaria_mov.cbcm_status when '#39'A'#39' then '#39'AGENDA' +
        'DO'#39
      
        '                                           when '#39'C'#39' then '#39'CANCEL' +
        'ADO'#39
      
        '                                           when '#39'P'#39' then '#39'COMPEN' +
        'SADO'#39
      '    end as cbcm_status,'
      '    tb_conta_bancaria_mov.cbcm_id,'
      '    tb_conta_bancaria_mov.cbcm_banco,'
      '    tb_conta_bancaria_mov.cbcm_banco_agencia,'
      '    tb_conta_bancaria_mov.cbcm_numero_conta,'
      
        '    case tb_conta_bancaria_mov.cbcm_debito_credito when '#39'C'#39' then' +
        ' '#39'CREDITO'#39
      
        '                                                   when '#39'D'#39' then' +
        ' '#39'DEBITO'#39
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
      '      (tb_conta_bancaria_mov.cbcm_origem = '#39'BD.REC'#39')'
      '   and '
      '      (tb_conta_bancaria_mov.cbcm_id_origem = :cbcm_id_origem)'
      '   )'
      'order by tb_conta_bancaria_mov.cbcm_id desc')
    Left = 825
    Top = 177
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
    object fdqryREL_BORDERO_REC_MOV_CONTACBCM_EMPRESA: TIntegerField
      FieldName = 'CBCM_EMPRESA'
      Origin = 'CBCM_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_BORDERO_REC_MOV_CONTACBCM_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CBCM_STATUS'
      Origin = 'CBCM_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 10
    end
    object fdqryREL_BORDERO_REC_MOV_CONTACBCM_ID: TIntegerField
      FieldName = 'CBCM_ID'
      Origin = 'CBCM_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_BORDERO_REC_MOV_CONTACBCM_BANCO: TStringField
      FieldName = 'CBCM_BANCO'
      Origin = 'CBCM_BANCO'
      Required = True
      Size = 10
    end
    object fdqryREL_BORDERO_REC_MOV_CONTACBCM_BANCO_AGENCIA: TStringField
      FieldName = 'CBCM_BANCO_AGENCIA'
      Origin = 'CBCM_BANCO_AGENCIA'
      Required = True
      Size = 15
    end
    object fdqryREL_BORDERO_REC_MOV_CONTACBCM_NUMERO_CONTA: TStringField
      FieldName = 'CBCM_NUMERO_CONTA'
      Origin = 'CBCM_NUMERO_CONTA'
      Required = True
      Size = 15
    end
    object fdqryREL_BORDERO_REC_MOV_CONTACBCM_DEBITO_CREDITO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CBCM_DEBITO_CREDITO'
      Origin = 'CBCM_DEBITO_CREDITO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 7
    end
    object fdqryREL_BORDERO_REC_MOV_CONTACBCM_DT_EMISSAO: TDateField
      FieldName = 'CBCM_DT_EMISSAO'
      Origin = 'CBCM_DT_EMISSAO'
    end
    object fdqryREL_BORDERO_REC_MOV_CONTACBCM_VALOR: TBCDField
      FieldName = 'CBCM_VALOR'
      Origin = 'CBCM_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryREL_BORDERO_REC_MOV_CONTACBCM_COMPENSADO: TStringField
      FieldName = 'CBCM_COMPENSADO'
      Origin = 'CBCM_COMPENSADO'
      Size = 1
    end
    object fdqryREL_BORDERO_REC_MOV_CONTACBCM_DT_COMPENSADO: TDateField
      FieldName = 'CBCM_DT_COMPENSADO'
      Origin = 'CBCM_DT_COMPENSADO'
    end
    object fdqryREL_BORDERO_REC_MOV_CONTACBCM_DT_AGENDADO: TDateField
      FieldName = 'CBCM_DT_AGENDADO'
      Origin = 'CBCM_DT_AGENDADO'
    end
    object fdqryREL_BORDERO_REC_MOV_CONTACBCM_USUARIO: TIntegerField
      FieldName = 'CBCM_USUARIO'
      Origin = 'CBCM_USUARIO'
    end
    object fdqryREL_BORDERO_REC_MOV_CONTACBCM_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'CBCM_DT_LANCAMENTO'
      Origin = 'CBCM_DT_LANCAMENTO'
    end
    object fdqryREL_BORDERO_REC_MOV_CONTACBCM_HISTORICO: TStringField
      FieldName = 'CBCM_HISTORICO'
      Origin = 'CBCM_HISTORICO'
      Size = 100
    end
    object fdqryREL_BORDERO_REC_MOV_CONTACBCM_OBSERVACAO: TStringField
      FieldName = 'CBCM_OBSERVACAO'
      Origin = 'CBCM_OBSERVACAO'
      Size = 1000
    end
    object fdqryREL_BORDERO_REC_MOV_CONTACBCM_ORIGEM: TStringField
      FieldName = 'CBCM_ORIGEM'
      Origin = 'CBCM_ORIGEM'
      Size = 30
    end
    object fdqryREL_BORDERO_REC_MOV_CONTACBCM_ID_ORIGEM: TIntegerField
      FieldName = 'CBCM_ID_ORIGEM'
      Origin = 'CBCM_ID_ORIGEM'
    end
    object fdqryREL_BORDERO_REC_MOV_CONTAUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryREL_BORDERO_REC_MOV_CONTABCO_NOME_BANCO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'BCO_NOME_BANCO'
      Origin = 'BCO_NOME_BANCO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object fdqryREL_BORDERO_REC: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoRecebimento
    SQL.Strings = (
      'select '
      '    tb_bordero_recebimento.bdr_empresa,'
      '    tb_bordero_recebimento.bdr_id,'
      '    tb_bordero_recebimento.bdr_cliente,'
      '    tb_bordero_recebimento.bdr_dt_lancamento,'
      '    tb_bordero_recebimento.bdr_dt_emissao,'
      '    tb_bordero_recebimento.bdr_quantidade_cheque,'
      '    tb_bordero_recebimento.bdr_valor_cheque,'
      '    tb_bordero_recebimento.bdr_quantidade_recebimento,'
      '    tb_bordero_recebimento.bdr_valor_recebimento,'
      '    tb_bordero_recebimento.bdr_quantidade_credito,'
      '    tb_bordero_recebimento.bdr_valor_credito,'
      '    tb_bordero_recebimento.bdr_quantidade_juros,'
      '    tb_bordero_recebimento.bdr_valor_juros,'
      '    tb_bordero_recebimento.bdr_valor_total_receber,'
      '    tb_bordero_recebimento.bdr_valor_recebido_dinheiro,'
      '    tb_bordero_recebimento.bdr_valor_recebido_cartao,'
      '    tb_bordero_recebimento.bdr_valor_recebido_total,'
      '    tb_bordero_recebimento.bdr_usuario,'
      '    tb_bordero_recebimento.bdr_observacao,'
      '    case tb_bordero_recebimento.bdr_status when '#39'A'#39' then '#39'ATIVO'#39
      
        '                                           when '#39'C'#39' then '#39'CANCEL' +
        'ADO'#39
      '    end as brd_status,'
      '    tb_bordero_recebimento.bdr_gera_credito,'
      '    tb_bordero_recebimento.bdr_valor_mov_bancaria,'
      '    tb_bordero_recebimento.bdr_caixa,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_endereco,'
      '    tb_cliente.cli_numero,'
      '    tb_cliente.cli_bairro,'
      '    tb_cliente.cli_cidade,'
      '    tb_cliente.cli_cep,'
      '    tb_cliente.cli_telefone,'
      '    tb_cidade.cid_nome,'
      '    tb_estado.est_sigla'
      'from tb_bordero_recebimento'
      
        '   left outer join tb_cliente on (tb_bordero_recebimento.bdr_cli' +
        'ente = tb_cliente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      'where '
      '   ('
      '      (tb_bordero_recebimento.bdr_empresa = :bdr_empresa)'
      '   and '
      '      (tb_bordero_recebimento.bdr_id = :bdr_id)'
      '   )'
      'order by tb_bordero_recebimento.bdr_id desc')
    Left = 825
    Top = 32
    ParamData = <
      item
        Name = 'BDR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BDR_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryREL_BORDERO_RECBDR_EMPRESA: TIntegerField
      FieldName = 'BDR_EMPRESA'
      Origin = 'BDR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_BORDERO_RECBDR_ID: TIntegerField
      FieldName = 'BDR_ID'
      Origin = 'BDR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_BORDERO_RECBDR_CLIENTE: TIntegerField
      FieldName = 'BDR_CLIENTE'
      Origin = 'BDR_CLIENTE'
    end
    object fdqryREL_BORDERO_RECBDR_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'BDR_DT_LANCAMENTO'
      Origin = 'BDR_DT_LANCAMENTO'
    end
    object fdqryREL_BORDERO_RECBDR_DT_EMISSAO: TDateField
      FieldName = 'BDR_DT_EMISSAO'
      Origin = 'BDR_DT_EMISSAO'
    end
    object fdqryREL_BORDERO_RECBDR_QUANTIDADE_CHEQUE: TIntegerField
      FieldName = 'BDR_QUANTIDADE_CHEQUE'
      Origin = 'BDR_QUANTIDADE_CHEQUE'
    end
    object fdqryREL_BORDERO_RECBDR_VALOR_CHEQUE: TBCDField
      FieldName = 'BDR_VALOR_CHEQUE'
      Origin = 'BDR_VALOR_CHEQUE'
      Precision = 18
      Size = 2
    end
    object fdqryREL_BORDERO_RECBDR_QUANTIDADE_RECEBIMENTO: TIntegerField
      FieldName = 'BDR_QUANTIDADE_RECEBIMENTO'
      Origin = 'BDR_QUANTIDADE_RECEBIMENTO'
    end
    object fdqryREL_BORDERO_RECBDR_VALOR_RECEBIMENTO: TBCDField
      FieldName = 'BDR_VALOR_RECEBIMENTO'
      Origin = 'BDR_VALOR_RECEBIMENTO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_BORDERO_RECBDR_QUANTIDADE_CREDITO: TIntegerField
      FieldName = 'BDR_QUANTIDADE_CREDITO'
      Origin = 'BDR_QUANTIDADE_CREDITO'
    end
    object fdqryREL_BORDERO_RECBDR_VALOR_CREDITO: TBCDField
      FieldName = 'BDR_VALOR_CREDITO'
      Origin = 'BDR_VALOR_CREDITO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_BORDERO_RECBDR_QUANTIDADE_JUROS: TIntegerField
      FieldName = 'BDR_QUANTIDADE_JUROS'
      Origin = 'BDR_QUANTIDADE_JUROS'
    end
    object fdqryREL_BORDERO_RECBDR_VALOR_JUROS: TBCDField
      FieldName = 'BDR_VALOR_JUROS'
      Origin = 'BDR_VALOR_JUROS'
      Precision = 18
      Size = 2
    end
    object fdqryREL_BORDERO_RECBDR_VALOR_TOTAL_RECEBER: TBCDField
      FieldName = 'BDR_VALOR_TOTAL_RECEBER'
      Origin = 'BDR_VALOR_TOTAL_RECEBER'
      Precision = 18
      Size = 2
    end
    object fdqryREL_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO: TBCDField
      FieldName = 'BDR_VALOR_RECEBIDO_DINHEIRO'
      Origin = 'BDR_VALOR_RECEBIDO_DINHEIRO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_BORDERO_RECBDR_VALOR_RECEBIDO_CARTAO: TBCDField
      FieldName = 'BDR_VALOR_RECEBIDO_CARTAO'
      Origin = 'BDR_VALOR_RECEBIDO_CARTAO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_BORDERO_RECBDR_VALOR_RECEBIDO_TOTAL: TBCDField
      FieldName = 'BDR_VALOR_RECEBIDO_TOTAL'
      Origin = 'BDR_VALOR_RECEBIDO_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryREL_BORDERO_RECBDR_USUARIO: TIntegerField
      FieldName = 'BDR_USUARIO'
      Origin = 'BDR_USUARIO'
    end
    object fdqryREL_BORDERO_RECBRD_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'BRD_STATUS'
      Origin = 'BRD_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 9
    end
    object fdqryREL_BORDERO_RECBDR_GERA_CREDITO: TStringField
      FieldName = 'BDR_GERA_CREDITO'
      Origin = 'BDR_GERA_CREDITO'
      Size = 1
    end
    object fdqryREL_BORDERO_RECBDR_VALOR_MOV_BANCARIA: TBCDField
      FieldName = 'BDR_VALOR_MOV_BANCARIA'
      Origin = 'BDR_VALOR_MOV_BANCARIA'
      Precision = 18
      Size = 2
    end
    object fdqryREL_BORDERO_RECBDR_CAIXA: TIntegerField
      FieldName = 'BDR_CAIXA'
      Origin = 'BDR_CAIXA'
    end
    object fdqryREL_BORDERO_RECCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_BORDERO_RECCLI_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_BORDERO_RECCLI_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryREL_BORDERO_RECCLI_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryREL_BORDERO_RECCLI_CIDADE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CIDADE'
      Origin = 'CLI_CIDADE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_BORDERO_RECCLI_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryREL_BORDERO_RECCLI_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_BORDERO_RECCID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryREL_BORDERO_RECEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryREL_BORDERO_RECBDR_OBSERVACAO: TStringField
      FieldName = 'BDR_OBSERVACAO'
      Origin = 'BDR_OBSERVACAO'
      Size = 5000
    end
  end
  object frxRecibo: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintMode = pmSplit
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42425.726429004600000000
    ReportOptions.LastChange = 42716.443079895830000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure Footer1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      ' if (<frxDBDatasetRECIBO_CAPA."BRD_TROCO"> > 0) then'
      '    mmTroco.Text := <frxDBDatasetRECIBO_CAPA."BRD_TROCO">   '
      '  else'
      '    mmTroco.Text := '#39'0,00'#39';                               '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 639
    Top = 228
    Datasets = <
      item
        DataSet = frxdbdtstRECIBO_CAPA
        DataSetName = 'frxDBDatasetRECIBO_CAPA'
      end
      item
        DataSet = frxdbdtstRECIBO_ITENS
        DataSetName = 'frxDBDatasetRECIBO_ITENS'
      end
      item
        DataSet = frxdbdtstRECIBO_RESTO
        DataSetName = 'frxDBDatasetRECIBO_RESTO'
      end>
    Variables = <
      item
        Name = ' Variaveis Externas'
        Value = Null
      end
      item
        Name = 'vEmpresa'
        Value = Null
      end
      item
        Name = 'vMostraRestante'
        Value = Null
      end
      item
        Name = 'vValorRestante'
        Value = Null
      end
      item
        Name = 'vMostraVendedor'
        Value = Null
      end
      item
        Name = 'vDadosEmpresa'
        Value = Null
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object ImpressaoTicketRecibo: TfrxReportPage
      PaperWidth = 77.000000000000000000
      PaperHeight = 10000.000000000000000000
      PaperSize = 256
      LeftMargin = 1.000000000000000000
      RightMargin = 2.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      EndlessHeight = True
      MirrorMode = []
      PrintIfEmpty = False
      ResetPageNumbers = True
      object Header1: TfrxHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897637795275600000
        Top = 321.260050000000000000
        Width = 279.685220000000000000
        object Memo24: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 279.685220000000000000
          Height = 18.897637795275600000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 2.000699469999972000
          Width = 73.700777640000010000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'RECEBIMENTO')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 99.364705900000000000
          Top = 2.000699469999972000
          Width = 85.039367640000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'VL. DOCTO (R$)')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 186.118112670000000000
          Top = 2.000699469999972000
          Width = 85.039367640000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'VL. PAGO (R$)')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 76.952380950000000000
          Top = 2.000699469999972000
          Width = 18.897650000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'TP')
          ParentFont = False
        end
      end
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 73.700784960000000000
        Top = 18.897650000000000000
        Width = 279.685220000000000000
        OnBeforePrint = 'ReportTitle1OnBeforePrint'
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Width = 270.236220470000000000
          Height = 26.456710000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmDadosEmpresa: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 27.292826190000000000
          Width = 270.236220470000000000
          Height = 45.354360000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vDadosEmpresa]')
          ParentFont = False
        end
      end
      object ItensOrcamento: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897637800000000000
        Top = 362.834880000000000000
        Width = 279.685220000000000000
        DataSet = frxdbdtstRECIBO_ITENS
        DataSetName = 'frxDBDatasetRECIBO_ITENS'
        RowCount = 0
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 1.889763780000010000
          Width = 73.700777640000010000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRECIBO_ITENS."BRI_RECEBIMENTO"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 99.364705900000000000
          Top = 1.889763780000010000
          Width = 85.039367640000000000
          Height = 15.118110240000000000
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
            '[frxDBDatasetRECIBO_ITENS."BRI_VALOR_ABERTO"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 186.118112670000000000
          Top = 1.889763780000010000
          Width = 85.039367640000000000
          Height = 15.118110240000000000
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
            '[frxDBDatasetRECIBO_ITENS."BRI_VALOR_RECEBIDO"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 76.952380950000000000
          Top = 1.927024759999995000
          Width = 18.897650000000000000
          Height = 15.118120000000000000
          DataField = 'REC_TIPO'
          DataSet = frxdbdtstRECIBO_ITENS
          DataSetName = 'frxDBDatasetRECIBO_ITENS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRECIBO_ITENS."REC_TIPO"]')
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
        Height = 54.803149606299200000
        Top = 117.165430000000000000
        Width = 279.685220000000000000
        object Memo6: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 279.685220000000000000
          Height = 54.803149606299200000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Top = 17.691712860000010000
          Width = 279.685039370000000000
          Height = 3.779530000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 38.564978700000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'NUMERO: [frxDBDatasetRECIBO_CAPA."BDR_ID"]')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 22.889763780000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'DATA: [frxDBDatasetRECIBO_CAPA."BDR_DT_LANCAMENTO"]')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 1.889763779999996000
          Width = 270.236220470000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'RECIBO DE PAGAMENTO')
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
        Height = 66.141732280000000000
        Top = 404.409710000000000000
        Width = 279.685220000000000000
        OnBeforePrint = 'Footer1OnBeforePrint'
        object Memo23: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 279.685220000000000000
          Height = 66.141732280000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 174.779532440000000000
          Top = 2.161002629999985000
          Width = 96.377947870000000000
          Height = 15.118120000000000000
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
            '[frxDBDatasetRECIBO_CAPA."BDR_VALOR_TOTAL_RECEBER"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 2.161002630000041000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haBlock
          Memo.UTF8W = (
            'VALOR A RECEBER:')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 174.779532440000000000
          Top = 17.842494740000010000
          Width = 96.377947870000000000
          Height = 15.118120000000000000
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
            '[frxDBDatasetRECIBO_CAPA."BDR_VALOR_RECEBIDO_TOTAL"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 17.842494740000010000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haBlock
          Memo.UTF8W = (
            'VALOR RECEBIDO:')
          ParentFont = False
        end
        object mmTroco: TfrxMemoView
          AllowVectorExport = True
          Left = 174.779532440000000000
          Top = 32.526705259999970000
          Width = 96.377947870000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 32.526705260000030000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haBlock
          Memo.UTF8W = (
            'TROCO:')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 174.779532440000000000
          Top = 48.244094490000010000
          Width = 96.377947870000000000
          Height = 15.118120000000000000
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
            '[frxDBDatasetRECIBO_RESTO."VALOR_ABERTO"]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 48.244094490000010000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haBlock
          Memo.UTF8W = (
            'DEBITO RESTANTE:')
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
        Height = 73.453308570000100000
        Top = 532.913730000000000000
        Width = 279.685220000000000000
        object Memo53: TfrxMemoView
          AllowVectorExport = True
          Left = 0.755905510000000000
          Top = 0.755905510000047700
          Width = 266.456690470000000000
          Height = 68.371334210000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            ''
            'OBRIGADO PELA PREFERENCIA'
            'VOLTE SEMPRE!'
            ''
            '.')
          ParentFont = False
        end
      end
      object ColumnHeader1: TfrxColumnHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 63.496062990000000000
        Top = 196.535560000000000000
        Width = 279.685220000000000000
        object frxDBDtsCupomCLI_RSOCIAL_NOME: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 0.619665709999992400
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = DMOrcamento.frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              'CLIENTE: [frxDBDatasetRECIBO_CAPA."BDR_CLIENTE"] - [frxDBDataset' +
              'RECIBO_CAPA."CLI_RSOCIAL_NOME"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 15.823666229999900000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = DMOrcamento.frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetRECIBO_CAPA."CLI_ENDERECO">], [<frxDBDatasetRECIBO' +
              '_CAPA."CLI_NUMERO">]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 30.613139919999810000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = DMOrcamento.frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetRECIBO_CAPA."CLI_BAIRRO">] - [<frxDBDatasetRECIBO_' +
              'CAPA."CLI_CIDADE">]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 45.455245179999990000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = DMOrcamento.frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetRECIBO_CAPA."EST_SIGLA"] - [frxDBDatasetRECIBO_CAPA' +
              '."CLI_CEP"] - TEL: [frxDBDatasetRECIBO_CAPA."CLI_TELEFONE"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end
            item
            end>
        end
      end
    end
  end
  object frxdbdtstRECIBO_ITENS: TfrxDBDataset
    UserName = 'frxDBDatasetRECIBO_ITENS'
    CloseDataSource = False
    FieldAliases.Strings = (
      'BRI_VALOR_ABERTO=BRI_VALOR_ABERTO'
      'BRI_VALOR_RECEBIDO=BRI_VALOR_RECEBIDO'
      'BRI_VALOR_JUROS=BRI_VALOR_JUROS'
      'BRI_RECEBIMENTO=BRI_RECEBIMENTO'
      'BRI_BORDERO_RECEBIMENTO=BRI_BORDERO_RECEBIMENTO'
      'REC_VALOR=REC_VALOR'
      'REC_TIPO=REC_TIPO')
    BCDToCurrency = False
    DataSetOptions = []
    Left = 639
    Top = 128
  end
  object frxdbdtstRECIBO_CAPA: TfrxDBDataset
    UserName = 'frxDBDatasetRECIBO_CAPA'
    CloseDataSource = False
    FieldAliases.Strings = (
      'BDR_CLIENTE=BDR_CLIENTE'
      'BDR_DT_LANCAMENTO=BDR_DT_LANCAMENTO'
      'BDR_DT_EMISSAO=BDR_DT_EMISSAO'
      'BDR_VALOR_RECEBIDO_TOTAL=BDR_VALOR_RECEBIDO_TOTAL'
      'BDR_VALOR_TOTAL_RECEBER=BDR_VALOR_TOTAL_RECEBER'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'CLI_CNPJ_CPF=CLI_CNPJ_CPF'
      'CLI_IE_RG=CLI_IE_RG'
      'CLI_ENDERECO=CLI_ENDERECO'
      'CLI_COMPLEMENTO=CLI_COMPLEMENTO'
      'CLI_NUMERO=CLI_NUMERO'
      'CLI_BAIRRO=CLI_BAIRRO'
      'CLI_CIDADE=CLI_CIDADE'
      'CLI_CEP=CLI_CEP'
      'CLI_TELEFONE=CLI_TELEFONE'
      'EST_SIGLA=EST_SIGLA'
      'CID_NOME=CID_NOME'
      'BDR_ID=BDR_ID'
      'BRD_TROCO=BRD_TROCO')
    DataSet = fdqryReciboPagamento
    BCDToCurrency = False
    DataSetOptions = []
    Left = 639
    Top = 80
  end
  object fdqryLISTA_MOVIMENTO_CONTA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoRecebimento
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
      '        ((tb_movimento_conta.mov_origem = '#39'CHQ.REC'#39')'
      '        and'
      
        '         (tb_movimento_conta.mov_id_origem in (select tb_cheque_' +
        'recebido.chr_id'
      
        '                                                from tb_cheque_r' +
        'ecebido'
      '                                                where'
      
        '                                                      (tb_cheque' +
        '_recebido.chr_empresa = :mov_empresa)'
      '                                                   and '
      
        '                                                      (tb_cheque' +
        '_recebido.chr_origem = :mov_origem)'
      '                                                   and '
      
        '                                                      (tb_cheque' +
        '_recebido.chr_id_origem = :mov_id_origem)'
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
    Left = 475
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
    Left = 475
    Top = 280
  end
  object frxdbdtstRECIBO_RESTO: TfrxDBDataset
    UserName = 'frxDBDatasetRECIBO_RESTO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'VALOR_ABERTO=VALOR_ABERTO')
    DataSet = fdqryValorAbertoCliente
    BCDToCurrency = False
    DataSetOptions = []
    Left = 639
    Top = 177
  end
  object fdqryItensReciboPagamento: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoRecebimento
    SQL.Strings = (
      'select '
      '    tb_bordero_recebimento_item.bri_bordero_recebimento,'
      '    tb_bordero_recebimento_item.bri_valor_aberto,'
      '    tb_bordero_recebimento_item.bri_valor_recebido,'
      '    tb_bordero_recebimento_item.bri_valor_juros,'
      '    tb_bordero_recebimento_item.bri_recebimento,'
      '    tb_recebimento.rec_valor,'
      '    tb_recebimento.rec_tipo'
      'from tb_bordero_recebimento_item'
      
        '   left outer join tb_bordero_recebimento on (tb_bordero_recebim' +
        'ento_item.bri_empresa = tb_bordero_recebimento.bdr_empresa) and ' +
        '(tb_bordero_recebimento_item.bri_bordero_recebimento = tb_border' +
        'o_recebimento.bdr_id)'
      
        '   left outer join tb_recebimento on (tb_bordero_recebimento_ite' +
        'm.bri_recebimento = tb_recebimento.rec_id) and (tb_bordero_receb' +
        'imento_item.bri_empresa = tb_recebimento.rec_empresa)'
      'where '
      '   ('
      '      (tb_bordero_recebimento.bdr_empresa = :bdr_empresa)'
      '   and '
      '      (tb_bordero_recebimento.bdr_id = :bdr_id)'
      '   )')
    Left = 475
    Top = 80
    ParamData = <
      item
        Name = 'BDR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BDR_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryItensReciboPagamentoBRI_VALOR_ABERTO: TBCDField
      FieldName = 'BRI_VALOR_ABERTO'
      Origin = 'BRI_VALOR_ABERTO'
      Precision = 18
      Size = 2
    end
    object fdqryItensReciboPagamentoBRI_VALOR_RECEBIDO: TBCDField
      FieldName = 'BRI_VALOR_RECEBIDO'
      Origin = 'BRI_VALOR_RECEBIDO'
      Precision = 18
      Size = 2
    end
    object fdqryItensReciboPagamentoBRI_VALOR_JUROS: TBCDField
      FieldName = 'BRI_VALOR_JUROS'
      Origin = 'BRI_VALOR_JUROS'
      Precision = 18
      Size = 2
    end
    object fdqryItensReciboPagamentoBRI_RECEBIMENTO: TIntegerField
      FieldName = 'BRI_RECEBIMENTO'
      Origin = 'BRI_RECEBIMENTO'
    end
    object fdqryItensReciboPagamentoBRI_BORDERO_RECEBIMENTO: TIntegerField
      FieldName = 'BRI_BORDERO_RECEBIMENTO'
      Origin = 'BRI_BORDERO_RECEBIMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryItensReciboPagamentoREC_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryItensReciboPagamentoREC_TIPO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REC_TIPO'
      Origin = 'REC_TIPO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
  end
  object frxrprtREL_BORDERO_RECEBIMENTO: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43418.599523518520000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'var'
      
        '  vTotalDcto: Currency;                                         ' +
        '             '
      '      '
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
      'end;  '
      ''
      'procedure MasterData3OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha3.Color := $00EBEBEB'
      '  else'
      '   mmoLinha3.Color := clWhite;  '
      'end;  '
      ''
      'procedure mmTituloDifOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if <frxDBDatasetREL_BORDERO_REC."BDR_GERA_CREDITO"> = '#39'S'#39' then'
      '  begin              '
      '    mmTituloDif.Text := '#39'Cr'#233'dito'#39';'
      '    mmTituloDif.Font.Color := clGreen;                   '
      '    mmTotalDif.Font.Color := clGreen;'
      '  end'
      '  else            '
      '  if <frxDBDatasetREL_BORDERO_REC."BDR_GERA_CREDITO"> = '#39'T'#39' then'
      '  begin              '
      '    mmTituloDif.Text := '#39'Troco'#39';'
      '    mmTituloDif.Font.Color := clBlack;                   '
      '    mmTotalDif.Font.Color := clBlack;'
      '  end'
      '  else            '
      '  if <frxDBDatasetREL_BORDERO_REC."BDR_GERA_CREDITO"> = '#39'N'#39' then'
      '  begin              '
      '    mmTituloDif.Text := '#39'Dif. Descartada'#39';'
      '    mmTituloDif.Font.Color := clRed;                 '
      '    mmTotalDif.Font.Color := clRed;'
      '  end'
      '  else'
      '  begin'
      '    mmTituloDif.Font.Color := clBlack;                   '
      '    mmTotalDif.Font.Color := clBlack;'
      '  end;              '
      'end;  '
      ''
      'procedure RecebimentosOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  if (<frxDBDatasetREL_BORDERO_REC_ITEM."REC_TIPO"> = '#39'DUPLICATA' +
        #39') then                                               '
      
        '    vTotalDcto := vTotalDcto + <frxDBDatasetREL_BORDERO_REC_ITEM' +
        '."BRI_VALOR_ABERTO">;'
      ''
      
        '  if (<frxDBDatasetREL_BORDERO_REC_ITEM."REC_TIPO"> = '#39'CREDITO'#39')' +
        ' then'
      '  begin                          '
      '    mmRecStatus.Font.Color := clGreen;'
      '    mmRecTipo.Font.Color := clGreen;'
      '    mmRecDoc.Font.Color := clGreen;'
      '    mmRecEmissao.Font.Color := clGreen;'
      '    mmRecVcto.Font.Color := clGreen;'
      '    mmRecAcre.Font.Color := clGreen;'
      '    mmRecDesc.Font.Color := clGreen;'
      '    mmRecValor.Font.Color := clGreen;'
      '    mmRecSistema.Font.Color := clGreen;        '
      '  end'
      '  else'
      '  begin'
      '    mmRecStatus.Font.Color := clBlack;'
      '    mmRecTipo.Font.Color := clBlack;'
      '    mmRecDoc.Font.Color := clBlack;'
      '    mmRecEmissao.Font.Color := clBlack;'
      '    mmRecVcto.Font.Color := clBlack;'
      '    mmRecAcre.Font.Color := clBlack;'
      '    mmRecDesc.Font.Color := clBlack;'
      '    mmRecValor.Font.Color := clBlack;'
      '    mmRecSistema.Font.Color := clBlack;        '
      '  end;              '
      'end;'
      ''
      'procedure HeaderRecebimentoOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  vTotalDcto := 0;                                  '
      'end;'
      ''
      'procedure FooterRecebimentoOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  mmTotalDcto.Text := FormatFloat('#39'###,###,##0.00'#39', vTotalDcto) ' +
        '                       '
      'end;'
      ''
      'begin'
      ''
      '  vTotalDcto := 0;                                              '
      '          '
      'end.')
    Left = 1048
    Top = 228
    Datasets = <
      item
        DataSet = frxdbdtstREL_BORDERO_REC
        DataSetName = 'frxDBDatasetREL_BORDERO_REC'
      end
      item
        DataSet = frxdbdtstREL_BORDERO_REC_CHEQUE
        DataSetName = 'frxDBDatasetREL_BORDERO_REC_CHEQUE'
      end
      item
        DataSet = frxdbdtstREL_BORDERO_REC_ITEM
        DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
      end
      item
        DataSet = frxdbdtstREL_BORDERO_REC_MOV_CONTA
        DataSetName = 'frxDBDatasetREL_BORDERO_REC_MOV_CONTA'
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
    object RelBorderoRecebimento: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 256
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
        Height = 171.874101180000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Top = 85.842609999999990000
          Width = 1046.929810000000000000
          Height = 85.031491180000000000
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
          Left = 1.559060000000000000
          Top = 3.779530000000001000
          Width = 449.764070000000000000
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
          Top = 38.015770000000010000
          Width = 449.764070000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Border'#244' n'#250'mero: [frxDBDatasetREL_BORDERO_REC."BDR_ID"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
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
          Left = 461.653977800000000000
          Top = 3.779530000000001000
          Width = 290.055118110000000000
          Height = 79.370078740000000000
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
          Left = 1.125850000000000000
          Top = 86.929190000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Dt. Emiss'#227'o:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 88.031540000000000000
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
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC."BDR_DT_EMISSAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 1.125850000000000000
          Top = 109.929190000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Status:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 50.157390000000000000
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
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC."BRD_STATUS"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo72: TfrxMemoView
          AllowVectorExport = True
          Left = 336.157243540000000000
          Top = 64.252010000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Page]')
          ParentFont = False
        end
        object Memo71: TfrxMemoView
          AllowVectorExport = True
          Left = 294.803340000000000000
          Top = 64.252010000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'g.:')
          ParentFont = False
        end
        object Memo97: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 134.102350000000000000
          Width = 87.133890000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Observa'#231#227'o:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo98: TfrxMemoView
          AllowVectorExport = True
          Left = 88.000000000000000000
          Top = 134.102350000000000000
          Width = 665.488250000000000000
          Height = 34.897650000000000000
          DataSet = DMBorderoDeposito.frxdbdtstRELATORIO_BORDERO_DEPOSITO
          DataSetName = 'frxDBDatasetRELATORIO_BORDERO_DEPOSITO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC."BDR_OBSERVACAO"]')
          ParentFont = False
          WordWrap = False
        end
      end
      object Recebimentos: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 24.566929130000000000
        Top = 347.716760000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'RecebimentosOnBeforePrint'
        DataSet = frxdbdtstREL_BORDERO_REC_ITEM
        DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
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
        object mmRecStatus: TfrxMemoView
          AllowVectorExport = True
          Left = 1.716760000000000000
          Top = 4.779530000000022000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_ITEM."REC_STATUS"]')
          ParentFont = False
        end
        object mmRecTipo: TfrxMemoView
          AllowVectorExport = True
          Left = 74.385900000000000000
          Top = 4.779530000000022000
          Width = 60.574830000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_ITEM."REC_TIPO"]')
          ParentFont = False
        end
        object mmRecDoc: TfrxMemoView
          AllowVectorExport = True
          Left = 134.756030000000000000
          Top = 4.779530000000022000
          Width = 79.267780000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_ITEM."REC_DOCUMENTO"]')
          ParentFont = False
        end
        object mmRecEmissao: TfrxMemoView
          AllowVectorExport = True
          Left = 214.055350000000000000
          Top = 4.779530000000022000
          Width = 60.472426300000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_ITEM."REC_DT_EMISSAO"]')
          ParentFont = False
        end
        object mmRecVcto: TfrxMemoView
          AllowVectorExport = True
          Left = 274.984540000000000000
          Top = 4.779530000000022000
          Width = 60.472426300000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_ITEM."REC_DT_VENCIMENTO"]')
          ParentFont = False
        end
        object mmRecValor: TfrxMemoView
          AllowVectorExport = True
          Left = 516.913730000000000000
          Top = 4.779530000000022000
          Width = 90.708720000000000000
          Height = 15.118120000000000000
          DataField = 'BRI_VALOR_ABERTO'
          DataSet = frxdbdtstREL_BORDERO_REC_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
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
            '[frxDBDatasetREL_BORDERO_REC_ITEM."BRI_VALOR_ABERTO"]')
          ParentFont = False
        end
        object mmRecSistema: TfrxMemoView
          AllowVectorExport = True
          Left = 608.000000000000000000
          Top = 4.779530000000022000
          Width = 34.118120000000000000
          Height = 15.118120000000000000
          DataField = 'REC_SISTEMA'
          DataSet = frxdbdtstREL_BORDERO_REC_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_ITEM."REC_SISTEMA"]')
          ParentFont = False
        end
        object mmRecAcre: TfrxMemoView
          AllowVectorExport = True
          Left = 335.000000000000000000
          Top = 4.519479999999987000
          Width = 90.708720000000000000
          Height = 15.118120000000000000
          DataField = 'REC_VALOR_ACRESCIMO'
          DataSet = frxdbdtstREL_BORDERO_REC_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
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
            '[frxDBDatasetREL_BORDERO_REC_ITEM."REC_VALOR_ACRESCIMO"]')
          ParentFont = False
        end
        object mmRecDesc: TfrxMemoView
          AllowVectorExport = True
          Left = 426.000000000000000000
          Top = 4.519479999999987000
          Width = 90.708720000000000000
          Height = 15.118120000000000000
          DataField = 'REC_VALOR_DESCONTO'
          DataSet = frxdbdtstREL_BORDERO_REC_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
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
            '[frxDBDatasetREL_BORDERO_REC_ITEM."REC_VALOR_DESCONTO"]')
          ParentFont = False
        end
        object Memo92: TfrxMemoView
          AllowVectorExport = True
          Left = 642.000000000000000000
          Top = 4.779530000000022000
          Width = 75.692950000000000000
          Height = 15.118120000000000000
          DataField = 'BRDI_ULTIMO_BORDERO'
          DataSet = frxdbdtstREL_BORDERO_REC_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_ITEM."BRDI_ULTIMO_BORDERO"]')
          ParentFont = False
        end
      end
      object HeaderRecebimento: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 71.582677170000000000
        Top = 253.228510000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'HeaderRecebimentoOnBeforePrint'
        Condition = '<frxDBDatasetREL_BORDERO_REC_ITEM."REC_QUEBRA">'
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 1.716760000000000000
          Width = 752.126470000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Recebimento(s)')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 1.716760000000000000
          Top = 46.259842520000000000
          Width = 71.811070000000000000
          Height = 25.322834650000000000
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
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 74.385900000000000000
          Top = 46.259842520000000000
          Width = 60.574830000000000000
          Height = 25.322834650000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Tp')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 134.756030000000000000
          Top = 46.259842520000000000
          Width = 79.267780000000000000
          Height = 25.322834650000000000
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
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 214.055350000000000000
          Top = 46.259842520000000000
          Width = 60.472426300000000000
          Height = 25.322834650000000000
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
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 274.984540000000000000
          Top = 46.259842520000000000
          Width = 60.472426300000000000
          Height = 25.322834650000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Vcto')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 516.913730000000000000
          Top = 46.259842520000000000
          Width = 90.708720000000000000
          Height = 25.322834650000000000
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
          VAlign = vaCenter
        end
        object Memo91: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 608.000000000000000000
          Top = 46.259842520000000000
          Width = 34.118120000000000000
          Height = 25.322834650000000000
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
          VAlign = vaCenter
        end
        object Memo95: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 335.000000000000000000
          Top = 46.259842520000000000
          Width = 90.708720000000000000
          Height = 25.322834650000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Acr'#233's / Juros')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo96: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 426.000000000000000000
          Top = 46.259842520000000000
          Width = 90.708720000000000000
          Height = 25.322834650000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Desconto')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Top = 27.669140000000110000
          Width = 54.913420000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Memo.UTF8W = (
            'Cliente:')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 54.630180000000000000
          Top = 27.669140000000110000
          Width = 699.213050000000000000
          Height = 18.897650000000000000
          DataSet = DMBorderoDeposito.frxdbdtstRELATORIO_BORDERO_DEPOSITO
          DataSetName = 'frxDBDatasetRELATORIO_BORDERO_DEPOSITO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftBottom]
          Memo.UTF8W = (
            
              '[frxDBDatasetREL_BORDERO_REC_ITEM."REC_CLIENTE"] - [frxDBDataset' +
              'REL_BORDERO_REC_ITEM."CLI_RSOCIAL_NOME"]')
          ParentFont = False
          WordWrap = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo46: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 642.000000000000000000
          Top = 46.259842520000000000
          Width = 75.692950000000000000
          Height = 25.322834650000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Bord. Origem')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object FooterRecebimento: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 396.850650000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'FooterRecebimentoOnBeforePrint'
        object Memo30: TfrxMemoView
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
            '[COUNT(Recebimentos)]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 199.393886300000000000
          Top = 3.000000000000000000
          Width = 136.063080000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Recebimento(s):')
          ParentFont = False
        end
        object mmTotalDcto: TfrxMemoView
          AllowVectorExport = True
          Left = 516.913730000000000000
          Top = 3.385589999999980000
          Width = 90.708720000000000000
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
          ParentFont = False
        end
        object Memo99: TfrxMemoView
          AllowVectorExport = True
          Left = 426.000000000000000000
          Top = 3.385589999999980000
          Width = 90.708720000000000000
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
            
              '[SUM(<frxDBDatasetREL_BORDERO_REC_ITEM."REC_VALOR_DESCONTO">,Rec' +
              'ebimentos)]')
          ParentFont = False
        end
        object Memo100: TfrxMemoView
          AllowVectorExport = True
          Left = 335.000000000000000000
          Top = 3.385589999999980000
          Width = 90.708720000000000000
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
            
              '[SUM(<frxDBDatasetREL_BORDERO_REC_ITEM."REC_VALOR_ACRESCIMO">,Re' +
              'cebimentos)]')
          ParentFont = False
        end
      end
      object HeaderChequeRecebido: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 69.582677170000000000
        Top = 442.205010000000000000
        Width = 755.906000000000000000
        Condition = '<frxDBDatasetREL_BORDERO_REC_CHEQUE."CHR_QUEBRA">'
        object Memo47: TfrxMemoView
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 26.456710000000000000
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
          Align = baBottom
          AllowVectorExport = True
          Left = 1.716760000000000000
          Top = 46.149606300000000000
          Width = 71.811070000000000000
          Height = 23.433070870000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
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
          Align = baBottom
          AllowVectorExport = True
          Left = 74.385900000000010000
          Top = 46.149606300000000000
          Width = 75.590546300000000000
          Height = 23.433070870000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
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
          Align = baBottom
          AllowVectorExport = True
          Left = 149.756030000000000000
          Top = 46.149606300000000000
          Width = 60.472416540000000000
          Height = 23.433070870000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'N'#186' Conta')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo51: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 210.141930000000000000
          Top = 46.149606300000000000
          Width = 56.692950000000010000
          Height = 23.433070870000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Ag'#234'ncia')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo52: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 267.055350000000000000
          Top = 46.149606300000000000
          Width = 60.472426300000000000
          Height = 23.433070870000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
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
          Align = baBottom
          AllowVectorExport = True
          Left = 327.984540000000000000
          Top = 46.149606300000000000
          Width = 60.472426300000000000
          Height = 23.433070870000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Vcto')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo54: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 387.590910000000000000
          Top = 46.149606300000000000
          Width = 90.708720000000000000
          Height = 23.433070870000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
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
          Align = baBottom
          AllowVectorExport = True
          Left = 477.614410000000000000
          Top = 46.149606300000000000
          Width = 105.826840000000000000
          Height = 23.433070870000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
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
          Align = baBottom
          AllowVectorExport = True
          Left = 582.906000000000000000
          Top = 46.149606300000000000
          Width = 137.952748580000000000
          Height = 23.433070870000000000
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
        object Memo93: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 721.000000000000000000
          Top = 46.149606300000000000
          Width = 34.118120000000000000
          Height = 23.433070870000000000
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
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Top = 27.369820000000000000
          Width = 54.913420000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Memo.UTF8W = (
            'Cliente:')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 53.913730000000000000
          Top = 27.369820000000000000
          Width = 701.213050000000000000
          Height = 18.897650000000000000
          DataSet = DMBorderoDeposito.frxdbdtstRELATORIO_BORDERO_DEPOSITO
          DataSetName = 'frxDBDatasetRELATORIO_BORDERO_DEPOSITO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftBottom]
          Memo.UTF8W = (
            
              '[frxDBDatasetREL_BORDERO_REC_CHEQUE."CHR_CLIENTE"] - [frxDBDatas' +
              'etREL_BORDERO_REC_CHEQUE."CLI_RSOCIAL_NOME"]')
          ParentFont = False
          WordWrap = False
          Formats = <
            item
            end
            item
            end>
        end
      end
      object ChequeRecebido: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 532.913730000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData3OnBeforePrint'
        DataSet = frxdbdtstREL_BORDERO_REC_CHEQUE
        DataSetName = 'frxDBDatasetREL_BORDERO_REC_CHEQUE'
        RowCount = 0
        object mmoLinha2: TfrxMemoView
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
        object Memo57: TfrxMemoView
          AllowVectorExport = True
          Left = 1.716760000000000000
          Top = 4.913385830000038000
          Width = 71.811070000000000000
          Height = 15.118110240000000000
          DataField = 'CHR_STATUS'
          DataSet = frxdbdtstREL_BORDERO_REC_CHEQUE
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_CHEQUE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_CHEQUE."CHR_STATUS"]')
          ParentFont = False
        end
        object Memo58: TfrxMemoView
          AllowVectorExport = True
          Left = 74.385900000000000000
          Top = 4.913385830000038000
          Width = 75.590546300000000000
          Height = 15.118110240000000000
          DataField = 'CHR_NUMERO_CHEQUE'
          DataSet = frxdbdtstREL_BORDERO_REC_CHEQUE
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_CHEQUE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_CHEQUE."CHR_NUMERO_CHEQUE"]')
          ParentFont = False
        end
        object Memo59: TfrxMemoView
          AllowVectorExport = True
          Left = 149.756030000000000000
          Top = 4.913385830000038000
          Width = 60.472416540000000000
          Height = 15.118110240000000000
          DataField = 'CHR_NUMERO_CONTA'
          DataSet = frxdbdtstREL_BORDERO_REC_CHEQUE
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_CHEQUE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_CHEQUE."CHR_NUMERO_CONTA"]')
          ParentFont = False
        end
        object Memo60: TfrxMemoView
          AllowVectorExport = True
          Left = 210.141930000000000000
          Top = 4.913385830000038000
          Width = 56.692950000000000000
          Height = 15.118110240000000000
          DataField = 'CHR_NUMERO_AGENCIA'
          DataSet = frxdbdtstREL_BORDERO_REC_CHEQUE
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_CHEQUE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_CHEQUE."CHR_NUMERO_AGENCIA"]')
          ParentFont = False
        end
        object Memo61: TfrxMemoView
          AllowVectorExport = True
          Left = 267.055350000000000000
          Top = 4.913385830000038000
          Width = 60.472426300000000000
          Height = 15.118110240000000000
          DataField = 'CHR_DT_EMISSAO'
          DataSet = frxdbdtstREL_BORDERO_REC_CHEQUE
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_CHEQUE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_CHEQUE."CHR_DT_EMISSAO"]')
          ParentFont = False
        end
        object Memo62: TfrxMemoView
          AllowVectorExport = True
          Left = 327.984540000000000000
          Top = 4.913385830000038000
          Width = 60.472426300000000000
          Height = 15.118110240000000000
          DataField = 'CHR_DT_VENCIMENTO'
          DataSet = frxdbdtstREL_BORDERO_REC_CHEQUE
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_CHEQUE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_CHEQUE."CHR_DT_VENCIMENTO"]')
          ParentFont = False
        end
        object Memo63: TfrxMemoView
          AllowVectorExport = True
          Left = 387.590910000000000000
          Top = 4.913385830000038000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          DataField = 'CHR_VALOR_CHEQUE'
          DataSet = frxdbdtstREL_BORDERO_REC_CHEQUE
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_CHEQUE'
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
            '[frxDBDatasetREL_BORDERO_REC_CHEQUE."CHR_VALOR_CHEQUE"]')
          ParentFont = False
        end
        object Memo64: TfrxMemoView
          AllowVectorExport = True
          Left = 477.614410000000000000
          Top = 4.913385830000038000
          Width = 105.826840000000000000
          Height = 15.118110240000000000
          DataField = 'BCO_NOME_BANCO'
          DataSet = frxdbdtstREL_BORDERO_REC_CHEQUE
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_CHEQUE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_CHEQUE."BCO_NOME_BANCO"]')
          ParentFont = False
        end
        object frxDBDatasetREL_BORDERO_PAG_CHEQUECHR_CLIENTE: TfrxMemoView
          AllowVectorExport = True
          Left = 582.906000000000000000
          Top = 4.913385830000038000
          Width = 137.952748580000000000
          Height = 15.118110240000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_CHEQUE
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CHEQUE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetREL_BORDERO_REC_CHEQUE."CHR_CLIENTE"] - [frxDBDatas' +
              'etREL_BORDERO_REC_CHEQUE."CLI_RSOCIAL_NOME"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo94: TfrxMemoView
          AllowVectorExport = True
          Left = 721.000000000000000000
          Top = 4.913385830000038000
          Width = 34.118120000000000000
          Height = 15.118110240000000000
          DataField = 'CHR_SISTEMA'
          DataSet = frxdbdtstREL_BORDERO_REC_CHEQUE
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_CHEQUE'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_CHEQUE."CHR_SISTEMA"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object FooterChequeRecebido: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 578.268090000000000000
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
          Left = 95.165430000000000000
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
            '[COUNT(ChequeRecebido)]')
          ParentFont = False
        end
        object Memo68: TfrxMemoView
          AllowVectorExport = True
          Left = 233.015716300000000000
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
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetREL_BORDERO_REC_CHEQUE."CHR_VALOR_CHEQUE">,Che' +
              'queRecebido)]')
          ParentFont = False
        end
      end
      object HeaderMovConta: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 58.582677170000000000
        Top = 623.622450000000000000
        Width = 755.906000000000000000
        Condition = '<frxDBDatasetREL_BORDERO_REC_MOV_CONTA."CBCM_EMPRESA">'
        object Memo1: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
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
        object Memo10: TfrxMemoView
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
            'Transf'#234'rencia(s) Banc'#225'ria(s)')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 1.716760000000000000
          Top = 34.283464569999980000
          Width = 71.811070000000000000
          Height = 23.433070870000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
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
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 74.385900000000000000
          Top = 34.283464569999980000
          Width = 75.590546300000000000
          Height = 23.433070870000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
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
          VAlign = vaCenter
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 149.756030000000000000
          Top = 34.283464569999980000
          Width = 60.472416540000000000
          Height = 23.433070870000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'N'#186' Conta')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 210.141930000000000000
          Top = 34.283464569999980000
          Width = 56.692950000000000000
          Height = 23.433070870000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Ag'#234'ncia')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 267.055350000000000000
          Top = 34.283464569999980000
          Width = 79.692896300000000000
          Height = 23.433070870000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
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
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 346.984540000000000000
          Top = 34.283464569999980000
          Width = 79.692896300000000000
          Height = 23.433070870000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Compensa'#231#227'o')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 426.590910000000000000
          Top = 34.283464569999980000
          Width = 90.708720000000000000
          Height = 23.433070870000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_CH_EMITIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Rcbto')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 516.614410000000000000
          Top = 34.283464569999980000
          Width = 238.110390000000000000
          Height = 23.433070870000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_CH_EMITIDO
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
      object MovimentoConta: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 706.772110000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData3OnBeforePrint'
        DataSet = frxdbdtstREL_BORDERO_REC_MOV_CONTA
        DataSetName = 'frxDBDatasetREL_BORDERO_REC_MOV_CONTA'
        RowCount = 0
        object mmoLinha3: TfrxMemoView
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
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 1.716760000000000000
          Top = 4.913385830000038000
          Width = 71.811070000000000000
          Height = 15.118110240000000000
          DataField = 'CBCM_STATUS'
          DataSet = frxdbdtstREL_BORDERO_REC_MOV_CONTA
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_MOV_CONTA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_MOV_CONTA."CBCM_STATUS"]')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Left = 74.385900000000000000
          Top = 4.913385830000038000
          Width = 75.590546300000000000
          Height = 15.118110240000000000
          DataField = 'CBCM_DEBITO_CREDITO'
          DataSet = frxdbdtstREL_BORDERO_REC_MOV_CONTA
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_MOV_CONTA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_MOV_CONTA."CBCM_DEBITO_CREDITO"]')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          AllowVectorExport = True
          Left = 149.756030000000000000
          Top = 4.913385830000038000
          Width = 60.472416540000000000
          Height = 15.118110240000000000
          DataField = 'CBCM_NUMERO_CONTA'
          DataSet = frxdbdtstREL_BORDERO_REC_MOV_CONTA
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_MOV_CONTA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_MOV_CONTA."CBCM_NUMERO_CONTA"]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          AllowVectorExport = True
          Left = 210.141930000000000000
          Top = 4.913385830000038000
          Width = 56.692950000000000000
          Height = 15.118110240000000000
          DataField = 'CBCM_BANCO_AGENCIA'
          DataSet = frxdbdtstREL_BORDERO_REC_MOV_CONTA
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_MOV_CONTA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_MOV_CONTA."CBCM_BANCO_AGENCIA"]')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          AllowVectorExport = True
          Left = 267.055350000000000000
          Top = 4.913385830000038000
          Width = 79.692896300000000000
          Height = 15.118110240000000000
          DataField = 'CBCM_DT_EMISSAO'
          DataSet = frxdbdtstREL_BORDERO_REC_MOV_CONTA
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_MOV_CONTA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_MOV_CONTA."CBCM_DT_EMISSAO"]')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          AllowVectorExport = True
          Left = 346.984540000000000000
          Top = 4.913385830000038000
          Width = 79.692896300000000000
          Height = 15.118110240000000000
          DataField = 'CBCM_DT_COMPENSADO'
          DataSet = frxdbdtstREL_BORDERO_REC_MOV_CONTA
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_MOV_CONTA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_MOV_CONTA."CBCM_DT_COMPENSADO"]')
          ParentFont = False
        end
        object Memo56: TfrxMemoView
          AllowVectorExport = True
          Left = 426.590910000000000000
          Top = 4.913385830000038000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          DataField = 'CBCM_VALOR'
          DataSet = frxdbdtstREL_BORDERO_REC_MOV_CONTA
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_MOV_CONTA'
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
            '[frxDBDatasetREL_BORDERO_REC_MOV_CONTA."CBCM_VALOR"]')
          ParentFont = False
        end
        object Memo73: TfrxMemoView
          AllowVectorExport = True
          Left = 516.614410000000000000
          Top = 4.913385830000038000
          Width = 237.889920000000000000
          Height = 15.118110240000000000
          DataField = 'BCO_NOME_BANCO'
          DataSet = frxdbdtstREL_BORDERO_REC_MOV_CONTA
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_MOV_CONTA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_MOV_CONTA."BCO_NOME_BANCO"]')
          ParentFont = False
        end
      end
      object FooterMovConta: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 752.126470000000000000
        Width = 755.906000000000000000
        object Memo75: TfrxMemoView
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
        object Memo76: TfrxMemoView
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
        object Memo77: TfrxMemoView
          AllowVectorExport = True
          Left = 95.165430000000000000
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
            '[COUNT(MovimentoConta)]')
          ParentFont = False
        end
        object Memo78: TfrxMemoView
          AllowVectorExport = True
          Left = 234.716706300000000000
          Top = 3.000000000000000000
          Width = 191.960730000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Transfer'#234'ncia(s) Banc'#225'ria(s):')
          ParentFont = False
        end
        object Memo79: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetREL_BORDERO_REC_MOV_CONTA."CBCM_VALOR">,Movime' +
              'ntoConta)]')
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
        Top = 835.276130000000000000
        Width = 755.906000000000000000
        object frxDBDatasetREL_BORDERO_PAGBDP_VALOR_TOTAL_PAGAR: TfrxMemoView
          AllowVectorExport = True
          Left = 1.716760000000000000
          Top = 55.692949999999990000
          Width = 94.110236220000000000
          Height = 18.897650000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG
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
            '[frxDBDatasetREL_BORDERO_REC."BDR_VALOR_TOTAL_RECEBER"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 1.716760000000000000
          Top = 36.795300000000000000
          Width = 94.110236220000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Total '#224' Receber')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 96.346630000000000000
          Top = 36.795300000000000000
          Width = 94.110236220000000000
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
        end
        object Memo74: TfrxMemoView
          AllowVectorExport = True
          Left = 190.346630000000000000
          Top = 36.795300000000000000
          Width = 94.110236220000000000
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
        end
        object Memo80: TfrxMemoView
          AllowVectorExport = True
          Left = 96.346630000000000000
          Top = 55.692949999999990000
          Width = 94.110236220000000000
          Height = 18.897650000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG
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
            '[frxDBDatasetREL_BORDERO_REC."BDR_VALOR_RECEBIDO_DINHEIRO"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo81: TfrxMemoView
          AllowVectorExport = True
          Left = 190.346630000000000000
          Top = 55.692949999999990000
          Width = 94.110236220000000000
          Height = 18.897650000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG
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
            '[frxDBDatasetREL_BORDERO_REC."BDR_VALOR_RECEBIDO_CARTAO"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo82: TfrxMemoView
          AllowVectorExport = True
          Left = 284.260050000000000000
          Top = 55.692949999999990000
          Width = 94.110236220000000000
          Height = 18.897650000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG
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
            '[frxDBDatasetREL_BORDERO_REC."BDR_VALOR_CHEQUE"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo83: TfrxMemoView
          AllowVectorExport = True
          Left = 284.260050000000000000
          Top = 36.795300000000000000
          Width = 94.110236220000000000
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
        end
        object Memo84: TfrxMemoView
          AllowVectorExport = True
          Left = 378.307360000000000000
          Top = 36.795300000000000000
          Width = 94.110236220000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Acr'#233'scimos')
          ParentFont = False
        end
        object Memo85: TfrxMemoView
          AllowVectorExport = True
          Left = 472.236550000000000000
          Top = 36.795300000000000000
          Width = 94.110236220000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Descontos')
          ParentFont = False
        end
        object Memo86: TfrxMemoView
          AllowVectorExport = True
          Left = 378.307360000000000000
          Top = 55.692949999999990000
          Width = 94.110236220000000000
          Height = 18.897650000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG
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
            '[frxDBDatasetREL_BORDERO_REC."BDR_VALOR_JUROS"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo87: TfrxMemoView
          AllowVectorExport = True
          Left = 472.236550000000000000
          Top = 55.692949999999990000
          Width = 94.110236220000000000
          Height = 18.897650000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG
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
            '[frxDBDatasetREL_BORDERO_REC."BDR_VALOR_CREDITO"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo88: TfrxMemoView
          AllowVectorExport = True
          Left = 565.739979290000000000
          Top = 55.692949999999990000
          Width = 94.110236220000000000
          Height = 18.897650000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG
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
            '[frxDBDatasetREL_BORDERO_REC."BDR_VALOR_RECEBIDO_TOTAL"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo89: TfrxMemoView
          AllowVectorExport = True
          Left = 565.739979290000000000
          Top = 36.795300000000000000
          Width = 94.110236220000000000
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
        end
        object mmTituloDif: TfrxMemoView
          AllowVectorExport = True
          Left = 660.425872990000000000
          Top = 36.795300000000000000
          Width = 94.110236220000000000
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
        end
        object mmTotalDif: TfrxMemoView
          AllowVectorExport = True
          Left = 660.425872990000000000
          Top = 55.692949999999990000
          Width = 94.110236220000000000
          Height = 18.897650000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG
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
            '[<frxDBDatasetREL_BORDERO_REC."BDR_VALOR_RECEBIDO_TOTAL"> -'
            '<frxDBDatasetREL_BORDERO_REC."BDR_VALOR_TOTAL_RECEBER">]')
          ParentFont = False
          WordWrap = False
        end
        object Memo90: TfrxMemoView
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
      end
    end
  end
  object frxdbdtstREL_BORDERO_REC: TfrxDBDataset
    UserName = 'frxDBDatasetREL_BORDERO_REC'
    CloseDataSource = False
    FieldAliases.Strings = (
      'BDR_EMPRESA=BDR_EMPRESA'
      'BDR_ID=BDR_ID'
      'BDR_CLIENTE=BDR_CLIENTE'
      'BDR_DT_LANCAMENTO=BDR_DT_LANCAMENTO'
      'BDR_DT_EMISSAO=BDR_DT_EMISSAO'
      'BDR_QUANTIDADE_CHEQUE=BDR_QUANTIDADE_CHEQUE'
      'BDR_VALOR_CHEQUE=BDR_VALOR_CHEQUE'
      'BDR_QUANTIDADE_RECEBIMENTO=BDR_QUANTIDADE_RECEBIMENTO'
      'BDR_VALOR_RECEBIMENTO=BDR_VALOR_RECEBIMENTO'
      'BDR_QUANTIDADE_CREDITO=BDR_QUANTIDADE_CREDITO'
      'BDR_VALOR_CREDITO=BDR_VALOR_CREDITO'
      'BDR_QUANTIDADE_JUROS=BDR_QUANTIDADE_JUROS'
      'BDR_VALOR_JUROS=BDR_VALOR_JUROS'
      'BDR_VALOR_TOTAL_RECEBER=BDR_VALOR_TOTAL_RECEBER'
      'BDR_VALOR_RECEBIDO_DINHEIRO=BDR_VALOR_RECEBIDO_DINHEIRO'
      'BDR_VALOR_RECEBIDO_CARTAO=BDR_VALOR_RECEBIDO_CARTAO'
      'BDR_VALOR_RECEBIDO_TOTAL=BDR_VALOR_RECEBIDO_TOTAL'
      'BDR_USUARIO=BDR_USUARIO'
      'BRD_STATUS=BRD_STATUS'
      'BDR_GERA_CREDITO=BDR_GERA_CREDITO'
      'BDR_VALOR_MOV_BANCARIA=BDR_VALOR_MOV_BANCARIA'
      'BDR_CAIXA=BDR_CAIXA'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'CLI_ENDERECO=CLI_ENDERECO'
      'CLI_NUMERO=CLI_NUMERO'
      'CLI_BAIRRO=CLI_BAIRRO'
      'CLI_CIDADE=CLI_CIDADE'
      'CLI_CEP=CLI_CEP'
      'CLI_TELEFONE=CLI_TELEFONE'
      'CID_NOME=CID_NOME'
      'EST_SIGLA=EST_SIGLA'
      'BDR_OBSERVACAO=BDR_OBSERVACAO')
    DataSet = fdqryREL_BORDERO_REC
    BCDToCurrency = False
    DataSetOptions = []
    Left = 1048
    Top = 32
  end
  object frxdbdtstREL_BORDERO_REC_ITEM: TfrxDBDataset
    UserName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
    CloseDataSource = False
    FieldAliases.Strings = (
      'BRI_EMPRESA=BRI_EMPRESA'
      'BRI_BORDERO_RECEBIMENTO=BRI_BORDERO_RECEBIMENTO'
      'BRI_SEQUENCIAL=BRI_SEQUENCIAL'
      'BRI_RECEBIMENTO=BRI_RECEBIMENTO'
      'BRI_VALOR_ABERTO=BRI_VALOR_ABERTO'
      'BRI_VALOR_RECEBIDO=BRI_VALOR_RECEBIDO'
      'BRI_VALOR_JUROS=BRI_VALOR_JUROS'
      'REC_DOCUMENTO=REC_DOCUMENTO'
      'REC_DT_EMISSAO=REC_DT_EMISSAO'
      'REC_DT_VENCIMENTO=REC_DT_VENCIMENTO'
      'REC_VALOR=REC_VALOR'
      'REC_TIPO=REC_TIPO'
      'REC_STATUS=REC_STATUS'
      'REC_SISTEMA=REC_SISTEMA'
      'REC_VALOR_DESCONTO=REC_VALOR_DESCONTO'
      'REC_VALOR_ACRESCIMO=REC_VALOR_ACRESCIMO'
      'REC_ID_ORIGEM=REC_ID_ORIGEM'
      'REC_CLIENTE=REC_CLIENTE'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'REC_QUEBRA=REC_QUEBRA'
      'BRDI_ULTIMO_BORDERO=BRDI_ULTIMO_BORDERO')
    DataSet = fdqryREL_BORDERO_REC_ITEM
    BCDToCurrency = False
    DataSetOptions = []
    Left = 1048
    Top = 80
  end
  object frxdbdtstREL_BORDERO_REC_CHEQUE: TfrxDBDataset
    UserName = 'frxDBDatasetREL_BORDERO_REC_CHEQUE'
    CloseDataSource = False
    FieldAliases.Strings = (
      'CHR_EMPRESA=CHR_EMPRESA'
      'CHR_ID=CHR_ID'
      'CHR_STATUS=CHR_STATUS'
      'CHR_SITUACAO=CHR_SITUACAO'
      'CHR_CLIENTE=CHR_CLIENTE'
      'CHR_NUMERO_CHEQUE=CHR_NUMERO_CHEQUE'
      'CHR_BANCO=CHR_BANCO'
      'CHR_NUMERO_AGENCIA=CHR_NUMERO_AGENCIA'
      'CHR_NUMERO_CONTA=CHR_NUMERO_CONTA'
      'CHR_VALOR_CHEQUE=CHR_VALOR_CHEQUE'
      'CHR_DT_EMISSAO=CHR_DT_EMISSAO'
      'CHR_DT_VENCIMENTO=CHR_DT_VENCIMENTO'
      'CHR_VENCIMENTO_ORIGINAL=CHR_VENCIMENTO_ORIGINAL'
      'CHR_TIPO_CHEQUE=CHR_TIPO_CHEQUE'
      'BCO_NOME_BANCO=BCO_NOME_BANCO'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'CHR_SISTEMA=CHR_SISTEMA'
      'CHR_QUEBRA=CHR_QUEBRA')
    DataSet = fdqryREL_BORDERO_REC_CHEQUE
    BCDToCurrency = False
    DataSetOptions = []
    Left = 1048
    Top = 128
  end
  object frxdbdtstREL_BORDERO_REC_MOV_CONTA: TfrxDBDataset
    UserName = 'frxDBDatasetREL_BORDERO_REC_MOV_CONTA'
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
    DataSet = fdqryREL_BORDERO_REC_MOV_CONTA
    BCDToCurrency = False
    DataSetOptions = []
    Left = 1048
    Top = 177
  end
  object fdmtblBorderoPrevisao: TFDMemTable
    Active = True
    OnCalcFields = fdmtblBorderoPrevisaoCalcFields
    FieldDefs = <
      item
        Name = 'BDRP_ID'
        DataType = ftInteger
      end
      item
        Name = 'BDRP_DATA_LANCAMENTO'
        DataType = ftDate
      end
      item
        Name = 'BDRP_USUARIO'
        DataType = ftInteger
      end
      item
        Name = 'BDRP_QTDE_CREDITO'
        DataType = ftInteger
      end
      item
        Name = 'BDRP_QTDE_JUROS'
        DataType = ftInteger
      end
      item
        Name = 'BDRP_QTDE_RECEBIMENTO'
        DataType = ftInteger
      end
      item
        Name = 'BDRP_VALOR_MORA_JUROS'
        DataType = ftFloat
      end
      item
        Name = 'BDRP_TOTAL_DESCONTO'
        DataType = ftFloat
      end
      item
        Name = 'BDRP_TOTAL_RECEBER'
        DataType = ftFloat
      end
      item
        Name = 'BDRP_VALOR_CREDITO'
        DataType = ftFloat
      end
      item
        Name = 'BDRP_VALOR_SELECIONADO'
        DataType = ftFloat
      end
      item
        Name = 'FC_QTDE_CREDITO'
        DataType = ftInteger
      end
      item
        Name = 'FC_QTDE_JUROS'
        DataType = ftInteger
      end
      item
        Name = 'FC_QTDE_RECEBIMENTO'
        DataType = ftInteger
      end
      item
        Name = 'FC_VALOR_CREDITO'
        DataType = ftFloat
        Precision = 15
      end
      item
        Name = 'FC_VALOR_MORA_JUROS'
        DataType = ftFloat
        Precision = 15
      end
      item
        Name = 'FC_TOTAL_DESCONTO'
        DataType = ftFloat
        Precision = 15
      end
      item
        Name = 'FC_VALOR_RECEBIMENTO'
        DataType = ftFloat
        Precision = 15
      end
      item
        Name = 'FC_TOTAL_RECEBER'
        DataType = ftFloat
        Precision = 15
      end
      item
        Name = 'FC_VALOR_SELECIONADO'
        DataType = ftFloat
        Precision = 15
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
    Left = 305
    Top = 328
    object fdqryBorderoPrevisaoBDRP_ID: TIntegerField
      FieldName = 'BDRP_ID'
    end
    object fdqryBorderoPrevisaoBDRP_DATA_LANCAMENTO: TDateField
      FieldName = 'BDRP_DATA_LANCAMENTO'
    end
    object fdqryBorderoPrevisaoBDRP_USUARIO: TIntegerField
      FieldName = 'BDRP_USUARIO'
    end
    object fdqryBorderoPrevisaoBDRP_QTDE_CREDITO: TIntegerField
      FieldName = 'BDRP_QTDE_CREDITO'
    end
    object fdqryBorderoPrevisaoBDRP_QTDE_JUROS: TIntegerField
      FieldName = 'BDRP_QTDE_JUROS'
    end
    object fdqryBorderoPrevisaoBDRP_QTDE_RECEBIMENTO: TIntegerField
      FieldName = 'BDRP_QTDE_RECEBIMENTO'
    end
    object fdqryBorderoPrevisaoFC_QTDE_CREDITO: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'FC_QTDE_CREDITO'
    end
    object fdqryBorderoPrevisaoFC_QTDE_JUROS: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'FC_QTDE_JUROS'
    end
    object fdqryBorderoPrevisaoFC_QTDE_RECEBIMENTO: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'FC_QTDE_RECEBIMENTO'
    end
    object fdqryBorderoPrevisaoBDRP_VALOR_MORA_JUROS: TFloatField
      FieldName = 'BDRP_VALOR_MORA_JUROS'
      DisplayFormat = ',0.00'
    end
    object fdqryBorderoPrevisaoBDRP_TOTAL_DESCONTO: TFloatField
      FieldName = 'BDRP_TOTAL_DESCONTO'
      DisplayFormat = ',0.00'
    end
    object fdqryBorderoPrevisaoBDRP_TOTAL_RECEBER: TFloatField
      FieldName = 'BDRP_TOTAL_RECEBER'
      DisplayFormat = ',0.00'
    end
    object fdqryBorderoPrevisaoBDRP_VALOR_CREDITO: TFloatField
      FieldName = 'BDRP_VALOR_CREDITO'
      DisplayFormat = ',0.00'
    end
    object fdqryBorderoPrevisaoBDRP_VALOR_SELECIONADO: TFloatField
      FieldName = 'BDRP_VALOR_SELECIONADO'
    end
    object fdqryBorderoPrevisaoFC_VALOR_CREDITO: TFloatField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_CREDITO'
      DisplayFormat = ',0.00'
    end
    object fdqryBorderoPrevisaoFC_VALOR_MORA_JUROS: TFloatField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_MORA_JUROS'
      DisplayFormat = ',0.00'
    end
    object fdqryBorderoPrevisaoFC_TOTAL_DESCONTO: TFloatField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_DESCONTO'
      DisplayFormat = ',0.00'
    end
    object fdqryBorderoPrevisaoFC_VALOR_RECEBIMENTO: TFloatField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_RECEBIMENTO'
      DisplayFormat = ',0.00'
    end
    object fdqryBorderoPrevisaoFC_TOTAL_RECEBER: TFloatField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_RECEBER'
      DisplayFormat = ',0.00'
    end
    object fdqryBorderoPrevisaoFC_VALOR_SELECIONADO: TFloatField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_SELECIONADO'
    end
  end
  object fdmtblBorderoPrevisaoItens: TFDMemTable
    Active = True
    FieldDefs = <
      item
        Name = 'BDRIP_SEQUENCIAL'
        DataType = ftInteger
      end
      item
        Name = 'BDRIP_STATUS'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'BDRIP_TIPO'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'BDRIP_RECEBIMENTO'
        DataType = ftInteger
      end
      item
        Name = 'BDRIP_DOCUMENTO'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'BDRIP_DT_EMISSAO'
        DataType = ftDate
      end
      item
        Name = 'BDRIP_DT_VCTO'
        DataType = ftDate
      end
      item
        Name = 'BDRIP_VLR_DOCUMENTO'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'BDRIP_VLR_DESCONTO'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'BDRIP_VLR_ACRESCIMO'
        DataType = ftFloat
      end
      item
        Name = 'BDRIP_VLR_MULTA'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'BDRIP_VLR_JUROS'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'BDRIP_VLR_TOTAL'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'BDRIP_VLR_ABERTO'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'BDRIP_CLIENTE'
        DataType = ftInteger
      end
      item
        Name = 'BDRIP_RAZAO_SOCIAL'
        DataType = ftString
        Size = 255
      end
      item
        Name = 'BDRIP_SISTEMA'
        DataType = ftString
        Size = 1
      end
      item
        Name = 'BDRIP_FORMA_PGTO'
        DataType = ftString
        Size = 100
      end
      item
        Name = 'BDRIP_VALOR_RECEBER'
        DataType = ftCurrency
        Precision = 19
      end>
    IndexDefs = <>
    IndexFieldNames = 'BDRIP_RAZAO_SOCIAL;BDRIP_DT_VCTO'
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Left = 475
    Top = 328
    object fdqryBorderoPrevisaoItensBDRIP_SEQUENCIAL: TIntegerField
      FieldName = 'BDRIP_SEQUENCIAL'
    end
    object fdqryBorderoPrevisaoItensBDRIP_STATUS: TStringField
      FieldName = 'BDRIP_STATUS'
    end
    object fdqryBorderoPrevisaoItensBDRIP_TIPO: TStringField
      FieldName = 'BDRIP_TIPO'
    end
    object fdqryBorderoPrevisaoItensBDRIP_RECEBIMENTO: TIntegerField
      FieldName = 'BDRIP_RECEBIMENTO'
    end
    object fdqryBorderoPrevisaoItensBDRIP_DOCUMENTO: TStringField
      FieldName = 'BDRIP_DOCUMENTO'
    end
    object fdqryBorderoPrevisaoItensBDRIP_DT_EMISSAO: TDateField
      FieldName = 'BDRIP_DT_EMISSAO'
    end
    object fdqryBorderoPrevisaoItensBDRIP_DT_VCTO: TDateField
      FieldName = 'BDRIP_DT_VCTO'
    end
    object fdqryBorderoPrevisaoItensBDRIP_VLR_DOCUMENTO: TCurrencyField
      FieldName = 'BDRIP_VLR_DOCUMENTO'
      DisplayFormat = ',0.00'
      currency = False
    end
    object fdqryBorderoPrevisaoItensBDRIP_VLR_DESCONTO: TCurrencyField
      FieldName = 'BDRIP_VLR_DESCONTO'
      DisplayFormat = ',0.00'
      currency = False
    end
    object fdqryBorderoPrevisaoItensBDRIP_VLR_ACRESCIMO: TFloatField
      FieldName = 'BDRIP_VLR_ACRESCIMO'
      DisplayFormat = ',0.00'
    end
    object fdqryBorderoPrevisaoItensBDRIP_VLR_MULTA: TCurrencyField
      FieldName = 'BDRIP_VLR_MULTA'
      DisplayFormat = ',0.00'
      currency = False
    end
    object fdqryBorderoPrevisaoItensBDRIP_VLR_JUROS: TCurrencyField
      FieldName = 'BDRIP_VLR_JUROS'
      DisplayFormat = ',0.00'
      currency = False
    end
    object fdqryBorderoPrevisaoItensBDRIP_VLR_TOTAL: TCurrencyField
      FieldName = 'BDRIP_VLR_TOTAL'
      DisplayFormat = ',0.00'
      currency = False
    end
    object fdqryBorderoPrevisaoItensBDRIP_VLR_ABERTO: TCurrencyField
      FieldName = 'BDRIP_VLR_ABERTO'
      DisplayFormat = ',0.00'
      currency = False
    end
    object fdqryBorderoPrevisaoItensBDRIP_CLIENTE: TIntegerField
      FieldName = 'BDRIP_CLIENTE'
    end
    object fdqryBorderoPrevisaoItensBDRIP_RAZAO_SOCIAL: TStringField
      FieldName = 'BDRIP_RAZAO_SOCIAL'
      Size = 255
    end
    object fdqryBorderoPrevisaoItensBDRIP_SISTEMA: TStringField
      FieldName = 'BDRIP_SISTEMA'
      Size = 1
    end
    object fdqryBorderoPrevisaoItensBDRIP_FORMA_PGTO: TStringField
      FieldName = 'BDRIP_FORMA_PGTO'
      Size = 100
    end
    object fdqryBorderoPrevisaoItensBDRIP_VALOR_RECEBER: TCurrencyField
      FieldName = 'BDRIP_VALOR_RECEBER'
    end
  end
  object dsBORDERO_PREVISAO: TDataSource
    AutoEdit = False
    DataSet = fdmtblBorderoPrevisao
    Left = 305
    Top = 377
  end
  object dsBORDERO_PREVISAO_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdmtblBorderoPrevisaoItens
    Left = 475
    Top = 377
  end
  object frxdbREL_PREVISAO: TfrxDBDataset
    UserName = 'frxDBDatasetREL_PREVISAO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'BDRP_ID=BDRP_ID'
      'BDRP_DATA_LANCAMENTO=BDRP_DATA_LANCAMENTO'
      'BDRP_USUARIO=BDRP_USUARIO'
      'BDRP_QTDE_CREDITO=BDRP_QTDE_CREDITO'
      'BDRP_QTDE_JUROS=BDRP_QTDE_JUROS'
      'BDRP_QTDE_RECEBIMENTO=BDRP_QTDE_RECEBIMENTO'
      'FC_QTDE_CREDITO=FC_QTDE_CREDITO'
      'FC_QTDE_JUROS=FC_QTDE_JUROS'
      'FC_QTDE_RECEBIMENTO=FC_QTDE_RECEBIMENTO'
      'BDRP_VALOR_MORA_JUROS=BDRP_VALOR_MORA_JUROS'
      'BDRP_TOTAL_DESCONTO=BDRP_TOTAL_DESCONTO'
      'BDRP_TOTAL_RECEBER=BDRP_TOTAL_RECEBER'
      'FC_VALOR_CREDITO=FC_VALOR_CREDITO'
      'FC_VALOR_MORA_JUROS=FC_VALOR_MORA_JUROS'
      'FC_TOTAL_DESCONTO=FC_TOTAL_DESCONTO'
      'FC_VALOR_RECEBIMENTO=FC_VALOR_RECEBIMENTO'
      'FC_TOTAL_RECEBER=FC_TOTAL_RECEBER'
      'BDRP_VALOR_CREDITO=BDRP_VALOR_CREDITO')
    DataSet = fdmtblBorderoPrevisao
    BCDToCurrency = False
    DataSetOptions = []
    Left = 305
    Top = 428
  end
  object frxdbREL_PREVISAO_ITENS: TfrxDBDataset
    UserName = 'frxDBDatasetREL_PREVISAO_ITEM'
    CloseDataSource = False
    FieldAliases.Strings = (
      'BDRIP_SEQUENCIAL=BDRIP_SEQUENCIAL'
      'BDRIP_STATUS=BDRIP_STATUS'
      'BDRIP_TIPO=BDRIP_TIPO'
      'BDRIP_RECEBIMENTO=BDRIP_RECEBIMENTO'
      'BDRIP_DOCUMENTO=BDRIP_DOCUMENTO'
      'BDRIP_DT_EMISSAO=BDRIP_DT_EMISSAO'
      'BDRIP_DT_VCTO=BDRIP_DT_VCTO'
      'BDRIP_VLR_DOCUMENTO=BDRIP_VLR_DOCUMENTO'
      'BDRIP_VLR_DESCONTO=BDRIP_VLR_DESCONTO'
      'BDRIP_VLR_ACRESCIMO=BDRIP_VLR_ACRESCIMO'
      'BDRIP_VLR_MULTA=BDRIP_VLR_MULTA'
      'BDRIP_VLR_JUROS=BDRIP_VLR_JUROS'
      'BDRIP_VLR_TOTAL=BDRIP_VLR_TOTAL'
      'BDRIP_VLR_ABERTO=BDRIP_VLR_ABERTO'
      'BDRIP_CLIENTE=BDRIP_CLIENTE'
      'BDRIP_RAZAO_SOCIAL=BDRIP_RAZAO_SOCIAL'
      'BDRIP_SISTEMA=BDRIP_SISTEMA'
      'BDRIP_FORMA_PGTO=BDRIP_FORMA_PGTO'
      'BDRIP_VALOR_RECEBER=BDRIP_VALOR_RECEBER')
    DataSet = fdmtblBorderoPrevisaoItens
    BCDToCurrency = False
    DataSetOptions = []
    Left = 475
    Top = 428
  end
  object frxREL_PREVISAO: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43481.410219282410000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure RecebimentosOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;'
      ''
      '  if <frxDBDatasetREL_PREVISAO_ITEM."BDRIP_SISTEMA"> = '#39'S'#39' then'
      '    mmSistema.Text := '#39'SIM'#39
      '  else'
      '    mmSistema.Text := '#39'NAO'#39';                   '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 475
    Top = 479
    Datasets = <
      item
        DataSet = frxdbREL_PREVISAO
        DataSetName = 'frxDBDatasetREL_PREVISAO'
      end
      item
        DataSet = frxdbREL_PREVISAO_ITENS
        DataSetName = 'frxDBDatasetREL_PREVISAO_ITEM'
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
    object RelBorderoPrevisaoRecebimento: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 256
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
        Height = 145.874101180000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 3.779530000000001000
          Width = 449.764070000000000000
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
          Top = 38.015770000000010000
          Width = 449.764070000000000000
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
          Left = 461.653977800000000000
          Top = 3.779530000000001000
          Width = 290.055118110000000000
          Height = 79.370078740000000000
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
        object Memo72: TfrxMemoView
          AllowVectorExport = True
          Left = 336.157243540000000000
          Top = 64.252010000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Page]')
          ParentFont = False
        end
        object Memo71: TfrxMemoView
          AllowVectorExport = True
          Left = 294.803340000000000000
          Top = 64.252010000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'g.:')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 85.795275590551190000
          Width = 755.906000000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Recebimento(s)')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 405.000000000000000000
          Top = 120.551266530000000000
          Width = 79.267780000000000000
          Height = 25.322834650000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            'N'#186' Documento')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 189.338590000000000000
          Top = 120.551266530000000000
          Width = 71.811016300000000000
          Height = 25.322834650000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Emiss'#227'o')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 261.267780000000000000
          Top = 120.551266530000000000
          Width = 71.811016300000000000
          Height = 25.322834650000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Vcto')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 484.196970000000000000
          Top = 120.551266530000000000
          Width = 83.149660000000000000
          Height = 25.322834650000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Documento')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo91: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 566.787880000000000000
          Top = 120.551266530000000000
          Width = 34.118120000000000000
          Height = 25.322834650000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Tipo')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo1: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 1.125850000000000000
          Top = 120.551266530000000000
          Width = 187.472426300000000000
          Height = 25.322834650000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Memo.UTF8W = (
            'Forma de Pagamento')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 333.000000000000000000
          Top = 120.551266530000000000
          Width = 71.811016300000000000
          Height = 25.322834650000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'C'#243'd. Recbto')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object Recebimentos: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 24.566929130000000000
        Top = 272.126160000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'RecebimentosOnBeforePrint'
        DataSet = frxdbREL_PREVISAO_ITENS
        DataSetName = 'frxDBDatasetREL_PREVISAO_ITEM'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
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
        object frxDBDatasetREL_BORDERO_PAG_ITEMPAG_DOCUMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 405.000000000000000000
          Top = 4.779530000000000000
          Width = 79.267780000000000000
          Height = 15.118120000000000000
          DataField = 'BDRIP_DOCUMENTO'
          DataSet = frxdbREL_PREVISAO_ITENS
          DataSetName = 'frxDBDatasetREL_PREVISAO_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_PREVISAO_ITEM."BDRIP_DOCUMENTO"]')
          ParentFont = False
        end
        object frxDBDatasetREL_BORDERO_PAG_ITEMPAG_DT_EMISSAO: TfrxMemoView
          AllowVectorExport = True
          Left = 189.338590000000000000
          Top = 4.779530000000022000
          Width = 71.811016300000000000
          Height = 15.118120000000000000
          DataField = 'BDRIP_DT_EMISSAO'
          DataSet = frxdbREL_PREVISAO_ITENS
          DataSetName = 'frxDBDatasetREL_PREVISAO_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_PREVISAO_ITEM."BDRIP_DT_EMISSAO"]')
          ParentFont = False
        end
        object frxDBDatasetREL_BORDERO_PAG_ITEMPAG_DT_VENCIMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 261.267780000000000000
          Top = 4.779530000000000000
          Width = 71.811016300000000000
          Height = 15.118120000000000000
          DataField = 'BDRIP_DT_VCTO'
          DataSet = frxdbREL_PREVISAO_ITENS
          DataSetName = 'frxDBDatasetREL_PREVISAO_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_PREVISAO_ITEM."BDRIP_DT_VCTO"]')
          ParentFont = False
        end
        object frxDBDatasetREL_BORDERO_PAG_ITEMVALOR_DOCUMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 484.196970000000000000
          Top = 4.779530000000000000
          Width = 83.149660000000000000
          Height = 15.118120000000000000
          DataField = 'BDRIP_VLR_ABERTO'
          DataSet = frxdbREL_PREVISAO_ITENS
          DataSetName = 'frxDBDatasetREL_PREVISAO_ITEM'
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
            '[frxDBDatasetREL_PREVISAO_ITEM."BDRIP_VLR_ABERTO"]')
          ParentFont = False
        end
        object mmSistema: TfrxMemoView
          AllowVectorExport = True
          Left = 566.787880000000000000
          Top = 4.779530000000000000
          Width = 34.118120000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_BORDERO_REC_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 1.125850000000000000
          Top = 4.779530000000022000
          Width = 187.472426300000000000
          Height = 15.118120000000000000
          DataField = 'BDRIP_FORMA_PGTO'
          DataSet = frxdbREL_PREVISAO_ITENS
          DataSetName = 'frxDBDatasetREL_PREVISAO_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_PREVISAO_ITEM."BDRIP_FORMA_PGTO"]')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 333.000000000000000000
          Top = 4.779530000000000000
          Width = 71.811016300000000000
          Height = 15.118120000000000000
          DataField = 'BDRIP_RECEBIMENTO'
          DataSet = frxdbREL_PREVISAO_ITENS
          DataSetName = 'frxDBDatasetREL_PREVISAO_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_PREVISAO_ITEM."BDRIP_RECEBIMENTO"]')
          ParentFont = False
        end
      end
      object FooterRecebimento: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 321.260050000000000000
        Width = 755.906000000000000000
        object Memo30: TfrxMemoView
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
            '[COUNT(Recebimentos)]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 346.409346300000000000
          Top = 3.000000000000000000
          Width = 136.063080000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Recebimento(s):')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 482.196970000000000000
          Top = 3.000000000000000000
          Width = 83.149660000000000000
          Height = 15.118120000000000000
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
            
              '[SUM(<frxDBDatasetREL_PREVISAO_ITEM."BDRIP_VALOR_RECEBER">,Receb' +
              'imentos)]')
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
        Top = 404.409710000000000000
        Width = 755.906000000000000000
        object frxDBDatasetREL_BORDERO_PAGBDP_VALOR_TOTAL_PAGAR: TfrxMemoView
          AllowVectorExport = True
          Left = 518.716760000000000000
          Top = 55.692949999999990000
          Width = 94.110236220000000000
          Height = 18.897650000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG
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
            '[frxDBDatasetREL_PREVISAO."BDRP_TOTAL_RECEBER"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 518.716760000000000000
          Top = 36.795300000000000000
          Width = 94.110236220000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Total '#224' Receber')
          ParentFont = False
        end
        object Memo84: TfrxMemoView
          AllowVectorExport = True
          Left = 330.897881890000000000
          Top = 36.795299999999880000
          Width = 94.110236220000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Acr'#233'scimos')
          ParentFont = False
        end
        object Memo85: TfrxMemoView
          AllowVectorExport = True
          Left = 425.236550000000000000
          Top = 36.795300000000000000
          Width = 94.110236220000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Descontos')
          ParentFont = False
        end
        object Memo86: TfrxMemoView
          AllowVectorExport = True
          Left = 330.897881890000000000
          Top = 55.692949999999990000
          Width = 94.110236220000000000
          Height = 18.897650000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG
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
            '[frxDBDatasetREL_PREVISAO."BDRP_VALOR_MORA_JUROS"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo87: TfrxMemoView
          AllowVectorExport = True
          Left = 425.236550000000000000
          Top = 55.692949999999990000
          Width = 94.110236220000000000
          Height = 18.897650000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG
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
            '[frxDBDatasetREL_PREVISAO."BDRP_TOTAL_DESCONTO"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo90: TfrxMemoView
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
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 143.000000000000000000
          Top = 55.354049999999970000
          Width = 94.110236220000000000
          Height = 18.897650000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG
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
            
              '[SUM(<frxDBDatasetREL_PREVISAO_ITEM."BDRIP_VALOR_RECEBER">,Receb' +
              'imentos)]')
          ParentFont = False
          WordWrap = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 143.000000000000000000
          Top = 36.456399999999970000
          Width = 94.110236220000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Recebimento')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 237.000000000000000000
          Top = 55.354049999999970000
          Width = 94.110236220000000000
          Height = 18.897650000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG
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
            '[frxDBDatasetREL_PREVISAO."BDRP_VALOR_CREDITO"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 237.000000000000000000
          Top = 36.456399999999970000
          Width = 94.110236220000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Cr'#233'ditos')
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
        Top = 226.771800000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetREL_PREVISAO_ITEM."BDRIP_RAZAO_SOCIAL"'
        object frxDBDatasetREL_PREVISAO_ITEMBDRIP_RAZAO_SOCIAL: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          DataSet = frxdbREL_PREVISAO_ITENS
          DataSetName = 'frxDBDatasetREL_PREVISAO_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            
              'Cliente: [frxDBDatasetREL_PREVISAO_ITEM."BDRIP_CLIENTE"] - [frxD' +
              'BDatasetREL_PREVISAO_ITEM."BDRIP_RAZAO_SOCIAL"]')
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
    end
  end
end
