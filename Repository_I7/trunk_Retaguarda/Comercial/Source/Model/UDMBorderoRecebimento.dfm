object DMBorderoRecebimento: TDMBorderoRecebimento
  OldCreateOrder = False
  Height = 464
  Width = 1163
  object fdtrnsBorderoRecebimento: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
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
      '    tb_bordero_recebimento.bdr_usuario,'
      '    tb_bordero_recebimento.bdr_status,'
      '    tb_cliente.cli_rsocial_nome'
      'from tb_bordero_recebimento'
      
        '   left outer join tb_cliente on (tb_bordero_recebimento.bdr_emp' +
        'resa = tb_cliente.cli_empresa) and (tb_bordero_recebimento.bdr_c' +
        'liente = tb_cliente.cli_id)'
      'where '
      '   ('
      '      (tb_bordero_recebimento.bdr_empresa = :bdr_empresa)'
      '   and '
      '      (tb_bordero_recebimento.bdr_dt_emissao = :bdr_dt_emissao)'
      '   )'
      'order by tb_bordero_recebimento.bdr_id desc')
    Left = 80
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
  end
  object dsLISTA_BORDERO_REC: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_BORDERO_REC
    Left = 80
    Top = 128
  end
  object dsTB_BORDERO_REC: TDataSource
    DataSet = fdqryTB_BORDERO_REC
    Left = 272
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
      
        '    cast(tb_recebimento.rec_observacao as varchar(1000)) as rec_' +
        'observacao,'
      
        '    coalesce(tb_recebimento.rec_valor_juros, 0) as rec_valor_jur' +
        'os,'
      '    (coalesce(tb_recebimento.rec_valor, 0)) as valor_documento,'
      
        '    coalesce(tb_recebimento.rec_valor_desconto, 0) as rec_valor_' +
        'desconto,'
      
        '    coalesce(tb_recebimento.rec_valor_acrescimo, 0) as rec_valor' +
        '_acrescimo    '
      'from tb_bordero_recebimento_item'
      
        '   left outer join tb_recebimento on (tb_bordero_recebimento_ite' +
        'm.bri_recebimento = tb_recebimento.rec_id) and (tb_bordero_receb' +
        'imento_item.bri_empresa = tb_recebimento.rec_empresa)'
      'where '
      '   ('
      '      (tb_bordero_recebimento_item.bri_empresa = :bri_empresa)'
      '   and '
      
        '      (tb_bordero_recebimento_item.bri_bordero_recebimento = :br' +
        'i_bordero_recebimento)'
      '   )'
      'order by tb_bordero_recebimento_item.bri_sequencial')
    Left = 80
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
    object fdqryLISTA_BORDERO_REC_ITEMREC_OBSERVACAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'REC_OBSERVACAO'
      Origin = 'REC_OBSERVACAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsLISTA_BORDERO_REC_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_BORDERO_REC_ITEM
    Left = 80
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
      '    tb_recebimento.rec_documento,'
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
      '    tb_recebimento.rec_dias_carencia,'
      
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
        'rrent_date > (tb_recebimento.rec_dt_vencimento + tb_recebimento.' +
        'rec_dias_carencia),'
      
        '     tb_recebimento.rec_valor_multa + (select coalesce(valor_jur' +
        'os, 0) from sp_rec_juros_aberto(tb_recebimento.rec_empresa, tb_r' +
        'ecebimento.rec_id, current_date)), 0), 0)'
      '    ) as VALOR_TOTAL,'
      
        '    (select coalesce(valor_aberto, 0) from sp_recebimento_aberto' +
        '(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date' +
        ')) as VALOR_ABERTO,'
      
        '    (select coalesce(valor_juros, 0) from sp_rec_juros_aberto(tb' +
        '_recebimento.rec_empresa, tb_recebimento.rec_id, current_date)) ' +
        'as JUROS_ABERTO'
      'from tb_recebimento'
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_cliente = :rec_cliente)'
      '   and '
      '      (tb_recebimento.rec_aberto = '#39'S'#39')'
      '   and '
      
        '      (tb_recebimento.rec_status <> '#39'PC'#39') and (tb_recebimento.re' +
        'c_status <> '#39'BL'#39')'
      '   and'
      '      ('
      '        not exists'
      '           (select '#39#39' from tb_bordero_recebimento_item'
      
        '            where (tb_bordero_recebimento_item.bri_empresa = tb_' +
        'recebimento.rec_empresa) and'
      
        '                  (tb_bordero_recebimento_item.bri_bordero_receb' +
        'imento = :bri_bordero_recebimento) and'
      
        '                  (tb_bordero_recebimento_item.bri_recebimento =' +
        ' tb_recebimento.rec_id))'
      '       )'
      '   )'
      'order by tb_recebimento.rec_dt_vencimento')
    Left = 272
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
      end
      item
        Name = 'BRI_BORDERO_RECEBIMENTO'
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
      DisplayLabel = 'Valor Acr'#233'scimo'
      FieldName = 'REC_VALOR_ACRESCIMO'
      Origin = 'REC_VALOR_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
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
    object fdqrySEL_RECEBIMENTOSREC_DIAS_CARENCIA: TIntegerField
      DisplayLabel = 'Dias Car'#234'ncia'
      FieldName = 'REC_DIAS_CARENCIA'
      Origin = 'REC_DIAS_CARENCIA'
    end
  end
  object dsSEL_RECEBIMENTOS: TDataSource
    DataSet = fdqrySEL_RECEBIMENTOS
    Left = 272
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
      '    tb_bordero_recebimento.bdr_conta'
      'from tb_bordero_recebimento'
      'where '
      '   ('
      '      (tb_bordero_recebimento.bdr_empresa = :bdr_empresa)'
      '   and'
      '      (tb_bordero_recebimento.bdr_id = :bdr_id)'
      '   )')
    Left = 272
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
    Left = 448
    Top = 80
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
    Left = 448
    Top = 128
  end
  object rdprtItensRecebimentos: TRDprint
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
    OpcoesPreview.PaginaZebrada = False
    OpcoesPreview.Remalina = False
    OpcoesPreview.CaptionPreview = 'Rdprint Preview'
    OpcoesPreview.PreviewZoom = 100
    OpcoesPreview.CorPapelPreview = clWhite
    OpcoesPreview.CorLetraPreview = clBlack
    OpcoesPreview.Preview = False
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
    CaptionSetup = 'Rdprint Setup'
    TitulodoRelatorio = 'Itens Compras Cliente'
    UsaGerenciadorImpr = True
    CorForm = clBtnFace
    CorFonte = clBlack
    Impressora = Grafico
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
    TamanhoQteLinhas = 1
    TamanhoQteColunas = 56
    TamanhoQteLPP = Seis
    NumerodeCopias = 1
    FonteTamanhoPadrao = S20cpp
    FonteEstiloPadrao = []
    Orientacao = poPortrait
    FonteGrafica = sCourierNew
    ReduzParaCaber = True
    Left = 272
    Top = 32
  end
  object fdqryBORDERO_RECEBIMENTO_CONFIG: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoRecebimento
    SQL.Strings = (
      'select '
      '    tb_bordero_recebimento_config.brc_empresa,'
      '    tb_bordero_recebimento_config.brc_id,'
      '    tb_bordero_recebimento_config.brc_imprime_itens_documento,'
      '    tb_bordero_recebimento_config.brc_imprime_recibo,'
      '    tb_bordero_recebimento_config.brc_tipo_impressao,'
      '    tb_bordero_recebimento_config.brc_arquivo_impressao,'
      '    tb_bordero_recebimento_config.brc_arquivo_impressao_itens,'
      
        '    tb_bordero_recebimento_config.brc_arquivo_impressao_restante' +
        ','
      '    tb_bordero_recebimento_config.brc_mostrar_preview,'
      '    tb_bordero_recebimento_config.brc_mostrar_impressora,'
      '    tb_bordero_recebimento_config.brc_tipo_recebimento'
      'from tb_bordero_recebimento_config'
      'where '
      '   ('
      '      (tb_bordero_recebimento_config.brc_empresa = :brc_empresa)'
      '   )')
    Left = 448
    Top = 177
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
    Left = 448
    Top = 228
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
    Left = 888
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
    Left = 888
    Top = 177
  end
  object print: TRDprint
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
    OpcoesPreview.PaginaZebrada = False
    OpcoesPreview.Remalina = False
    OpcoesPreview.CaptionPreview = 'Rdprint Preview'
    OpcoesPreview.PreviewZoom = 100
    OpcoesPreview.CorPapelPreview = clWhite
    OpcoesPreview.CorLetraPreview = clBlack
    OpcoesPreview.Preview = False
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
    CaptionSetup = 'Rdprint Setup'
    TitulodoRelatorio = 'Gerado por RDprint'
    UsaGerenciadorImpr = True
    CorForm = clBtnFace
    CorFonte = clBlack
    Impressora = Grafico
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
    TamanhoQteLinhas = 1
    TamanhoQteColunas = 58
    TamanhoQteLPP = Seis
    NumerodeCopias = 1
    FonteTamanhoPadrao = S20cpp
    FonteEstiloPadrao = []
    Orientacao = poPortrait
    FonteGrafica = sCourierNew
    ReduzParaCaber = True
    OnNewPage = printNewPage
    Left = 656
    Top = 285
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
      
        '   left outer join tb_cliente on (tb_bordero_recebimento.bdr_emp' +
        'resa = tb_cliente.cli_empresa) and (tb_bordero_recebimento.bdr_c' +
        'liente = tb_cliente.cli_id)'
      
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
    Left = 888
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
    Left = 888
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
    Left = 1056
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
      'select '
      '    tb_bordero_recebimento_item.bri_empresa,'
      '    tb_bordero_recebimento_item.bri_bordero_recebimento,'
      '    tb_bordero_recebimento_item.bri_sequencial,'
      '    tb_bordero_recebimento_item.bri_recebimento,'
      '    tb_bordero_recebimento_item.bri_valor_aberto,'
      '    tb_bordero_recebimento_item.bri_valor_recebido,'
      '    tb_bordero_recebimento_item.bri_valor_juros,'
      '    tb_recebimento.rec_tipo,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_documento,'
      '    tb_recebimento.rec_dt_emissao,'
      '    tb_recebimento.rec_dt_vencimento,'
      '    tb_recebimento.rec_valor'
      'from tb_bordero_recebimento_item'
      
        '   left outer join tb_recebimento on (tb_bordero_recebimento_ite' +
        'm.bri_recebimento = tb_recebimento.rec_id) and (tb_bordero_receb' +
        'imento_item.bri_empresa = tb_recebimento.rec_empresa)'
      'where '
      '   ('
      '      (tb_bordero_recebimento_item.bri_empresa = :bri_empresa)'
      '   and '
      
        '      (tb_bordero_recebimento_item.bri_bordero_recebimento = :br' +
        'i_bordero_recebimento)'
      '   )')
    Left = 656
    Top = 128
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
    object fdqryREL_BORDERO_REC_ITEMREC_TIPO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REC_TIPO'
      Origin = 'REC_TIPO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryREL_BORDERO_REC_ITEMREC_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      ProviderFlags = []
      ReadOnly = True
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
  end
  object fdqryREL_BORDERO_REC_CHEQUE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoRecebimento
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
    Left = 656
    Top = 177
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
    object fdqryREL_BORDERO_REC_CHEQUEBPIC_EMPRESA: TIntegerField
      FieldName = 'BPIC_EMPRESA'
      Origin = 'BPIC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_BORDERO_REC_CHEQUEBPIC_BORDERO_PAGAMENTO: TIntegerField
      FieldName = 'BPIC_BORDERO_PAGAMENTO'
      Origin = 'BPIC_BORDERO_PAGAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_BORDERO_REC_CHEQUEBPIC_SEQUENCIAL: TIntegerField
      FieldName = 'BPIC_SEQUENCIAL'
      Origin = 'BPIC_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_BORDERO_REC_CHEQUEBPIC_CHEQUE_RECEBIDO: TIntegerField
      FieldName = 'BPIC_CHEQUE_RECEBIDO'
      Origin = 'BPIC_CHEQUE_RECEBIDO'
    end
    object fdqryREL_BORDERO_REC_CHEQUECHR_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_ID'
      Origin = 'CHR_ID'
      ProviderFlags = []
      ReadOnly = True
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
      AutoGenerateValue = arDefault
      FieldName = 'CHR_CLIENTE'
      Origin = 'CHR_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_BORDERO_REC_CHEQUECHR_NUMERO_CHEQUE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_NUMERO_CHEQUE'
      Origin = 'CHR_NUMERO_CHEQUE'
      ProviderFlags = []
      ReadOnly = True
      Size = 15
    end
    object fdqryREL_BORDERO_REC_CHEQUECHR_NUMERO_AGENCIA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_NUMERO_AGENCIA'
      Origin = 'CHR_NUMERO_AGENCIA'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryREL_BORDERO_REC_CHEQUECHR_NUMERO_CONTA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_NUMERO_CONTA'
      Origin = 'CHR_NUMERO_CONTA'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryREL_BORDERO_REC_CHEQUECHR_BANCO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_BANCO'
      Origin = 'CHR_BANCO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryREL_BORDERO_REC_CHEQUECHR_VALOR_CHEQUE: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_VALOR_CHEQUE'
      Origin = 'CHR_VALOR_CHEQUE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_BORDERO_REC_CHEQUECHR_DT_EMISSAO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_DT_EMISSAO'
      Origin = 'CHR_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_BORDERO_REC_CHEQUECHR_DT_VENCIMENTO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_DT_VENCIMENTO'
      Origin = 'CHR_DT_VENCIMENTO'
      ProviderFlags = []
      ReadOnly = True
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
  end
  object fdqryREL_BORDERO_REC_CARTAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoRecebimento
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
    Left = 656
    Top = 228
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
    object fdqryREL_BORDERO_REC_CARTAOCHE_EMPRESA: TIntegerField
      FieldName = 'CHE_EMPRESA'
      Origin = 'CHE_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_BORDERO_REC_CARTAOCHE_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CHE_STATUS'
      Origin = 'CHE_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 10
    end
    object fdqryREL_BORDERO_REC_CARTAOCHE_ID: TIntegerField
      FieldName = 'CHE_ID'
      Origin = 'CHE_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_BORDERO_REC_CARTAOCHE_NUMERO_CHEQUE: TStringField
      FieldName = 'CHE_NUMERO_CHEQUE'
      Origin = 'CHE_NUMERO_CHEQUE'
      Size = 15
    end
    object fdqryREL_BORDERO_REC_CARTAOCHE_CONTA_BANCARIA: TStringField
      FieldName = 'CHE_CONTA_BANCARIA'
      Origin = 'CHE_CONTA_BANCARIA'
      Size = 15
    end
    object fdqryREL_BORDERO_REC_CARTAOCHE_BANCO_AGENCIA: TStringField
      FieldName = 'CHE_BANCO_AGENCIA'
      Origin = 'CHE_BANCO_AGENCIA'
      Size = 15
    end
    object fdqryREL_BORDERO_REC_CARTAOCHE_DT_EMISSAO: TDateField
      FieldName = 'CHE_DT_EMISSAO'
      Origin = 'CHE_DT_EMISSAO'
    end
    object fdqryREL_BORDERO_REC_CARTAOCHE_DT_VENCIMENTO: TDateField
      FieldName = 'CHE_DT_VENCIMENTO'
      Origin = 'CHE_DT_VENCIMENTO'
    end
    object fdqryREL_BORDERO_REC_CARTAOCHE_VALOR_CHEQUE: TBCDField
      FieldName = 'CHE_VALOR_CHEQUE'
      Origin = 'CHE_VALOR_CHEQUE'
      Precision = 18
      Size = 2
    end
    object fdqryREL_BORDERO_REC_CARTAOCHE_BANCO: TStringField
      FieldName = 'CHE_BANCO'
      Origin = 'CHE_BANCO'
      Size = 10
    end
    object fdqryREL_BORDERO_REC_CARTAOBCO_NOME_BANCO: TStringField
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
      
        '   left outer join tb_cliente on (tb_bordero_recebimento.bdr_emp' +
        'resa = tb_cliente.cli_empresa) and (tb_bordero_recebimento.bdr_c' +
        'liente = tb_cliente.cli_id)'
      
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
    Left = 656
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
  end
  object printA4: TRDprint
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
    OpcoesPreview.CaptionPreview = 'Visualizador de Relat'#243'rios'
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
    CaptionSetup = 'Visualizador de Relat'#243'rios'
    TitulodoRelatorio = 'Visualizador de Relat'#243'rios'
    UsaGerenciadorImpr = True
    CorForm = clBtnFace
    CorFonte = clBlack
    Impressora = Grafico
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
    TamanhoQteLinhas = 31
    TamanhoQteColunas = 96
    TamanhoQteLPP = Seis
    NumerodeCopias = 1
    FonteTamanhoPadrao = S12cpp
    FonteEstiloPadrao = []
    Orientacao = poPortrait
    FonteGrafica = sCourierNew
    ReduzParaCaber = True
    Left = 656
    Top = 333
  end
  object fdmmtImprimeItensComprasBordero: TFDMemTable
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
    Left = 656
    Top = 32
    object fdqryImprimeItensComprasBorderoSEQUENCIA: TIntegerField
      FieldName = 'SEQUENCIA'
    end
    object fdmmtImprimeItensComprasBorderoORIGEM: TStringField
      FieldName = 'ORIGEM'
    end
    object fdmmtImprimeItensComprasBorderoID_ORIGEM: TIntegerField
      FieldName = 'ID_ORIGEM'
    end
    object fdmmtImprimeItensComprasBorderoCODIGO: TIntegerField
      FieldName = 'CODIGO'
    end
    object fdmmtImprimeItensComprasBorderoDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Size = 50
    end
    object fdmmtImprimeItensComprasBorderoQUANTIDADE: TCurrencyField
      FieldName = 'QUANTIDADE'
    end
    object fdmmtImprimeItensComprasBorderoVALOR_UNITARIO: TCurrencyField
      FieldName = 'VALOR_UNITARIO'
    end
    object fdmmtImprimeItensComprasBorderoVALOR_TOTAL: TCurrencyField
      FieldName = 'VALOR_TOTAL'
    end
    object fdmmtImprimeItensComprasBorderoDT_EMISSAO: TDateField
      FieldName = 'DT_EMISSAO'
    end
    object fdmmtImprimeItensComprasBorderoOBSERVACAO: TStringField
      FieldName = 'OBSERVACAO'
      Size = 1000
    end
  end
  object frxRecibo: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintMode = pmSplit
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42425.726429004600000000
    ReportOptions.LastChange = 42579.667338657400000000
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
    Left = 1056
    Top = 276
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
      PaperHeight = 305.000000000000000000
      PaperSize = 184
      LeftMargin = 1.000000000000000000
      RightMargin = 2.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 10.000000000000000000
      EndlessHeight = True
      PrintIfEmpty = False
      ResetPageNumbers = True
      object Header1: TfrxHeader
        FillType = ftBrush
        Height = 18.897637795275600000
        Top = 321.260050000000000000
        Width = 279.685220000000000000
        object Memo24: TfrxMemoView
          Align = baClient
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
          Left = 0.921259840000000000
          Top = 2.000699469999972000
          Width = 73.700777640000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'RECEBIMENTO')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 99.364705900000000000
          Top = 2.000699469999972000
          Width = 85.039367640000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'VL. DOCTO (R$)')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 186.118112670000000000
          Top = 2.000699469999972000
          Width = 85.039367640000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'VL. PAGO (R$)')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 76.952380950000000000
          Top = 2.000699469999972000
          Width = 18.897650000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'TP')
          ParentFont = False
        end
      end
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        Height = 73.700784960000000000
        Top = 18.897650000000000000
        Width = 279.685220000000000000
        OnBeforePrint = 'ReportTitle1OnBeforePrint'
        object Memo2: TfrxMemoView
          Left = 0.921259840000000000
          Width = 270.236220470000000000
          Height = 26.456710000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            '[vEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmDadosEmpresa: TfrxMemoView
          Left = 0.921259840000000000
          Top = 27.292826190000000000
          Width = 270.236220470000000000
          Height = 45.354360000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vDadosEmpresa]')
          ParentFont = False
        end
      end
      object ItensOrcamento: TfrxMasterData
        FillType = ftBrush
        Height = 18.897637800000000000
        Top = 362.834880000000000000
        Width = 279.685220000000000000
        DataSet = frxdbdtstRECIBO_ITENS
        DataSetName = 'frxDBDatasetRECIBO_ITENS'
        RowCount = 0
        object Memo15: TfrxMemoView
          Left = 0.921259840000000000
          Top = 1.889763780000010000
          Width = 73.700777640000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRECIBO_ITENS."BRI_RECEBIMENTO"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRECIBO_ITENS."BRI_VALOR_ABERTO"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRECIBO_ITENS."BRI_VALOR_RECEBIDO"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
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
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRECIBO_ITENS."REC_TIPO"]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 54.803149606299200000
        Top = 117.165430000000000000
        Width = 279.685220000000000000
        object Memo6: TfrxMemoView
          Align = baClient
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
          Left = 0.921259840000000000
          Top = 38.564978700000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'NUMERO: [frxDBDatasetRECIBO_CAPA."BDR_ID"]')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 0.921259840000000000
          Top = 22.889763780000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'DATA: [frxDBDatasetRECIBO_CAPA."BDR_DT_LANCAMENTO"]')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          Left = 0.921259840000000000
          Top = 1.889763779999996000
          Width = 270.236220470000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'RECIBO DE PAGAMENTO')
          ParentFont = False
        end
      end
      object Footer1: TfrxFooter
        FillType = ftBrush
        Height = 66.141732280000000000
        Top = 404.409710000000000000
        Width = 279.685220000000000000
        OnBeforePrint = 'Footer1OnBeforePrint'
        object Memo23: TfrxMemoView
          Align = baClient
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRECIBO_CAPA."BDR_VALOR_TOTAL_RECEBER"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 0.921259840000000000
          Top = 2.161002630000041000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haBlock
          Memo.UTF8W = (
            'VALOR A RECEBER:')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRECIBO_CAPA."BDR_VALOR_RECEBIDO_TOTAL"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 0.921259840000000000
          Top = 17.842494740000010000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haBlock
          Memo.UTF8W = (
            'VALOR RECEBIDO:')
          ParentFont = False
        end
        object mmTroco: TfrxMemoView
          Left = 174.779532440000000000
          Top = 32.526705260000030000
          Width = 96.377947870000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 0.921259840000000000
          Top = 32.526705260000030000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haBlock
          Memo.UTF8W = (
            'TROCO:')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRECIBO_RESTO."VALOR_ABERTO"]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 0.921259840000000000
          Top = 48.244094490000010000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haBlock
          Memo.UTF8W = (
            'DEBITO RESTANTE:')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 73.453308570000100000
        Top = 532.913730000000000000
        Width = 279.685220000000000000
        object Memo53: TfrxMemoView
          Left = 0.755905510000000000
          Top = 0.755905510000047700
          Width = 266.456690470000000000
          Height = 68.371334210000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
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
        Height = 63.496062990000000000
        Top = 196.535560000000000000
        Width = 279.685220000000000000
        object frxDBDtsCupomCLI_RSOCIAL_NOME: TfrxMemoView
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
    DataSet = fdqryItensReciboPagamento
    BCDToCurrency = False
    Left = 1056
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
    Left = 1056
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
    Left = 888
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
    Left = 888
    Top = 276
  end
  object frxdbdtstRECIBO_RESTO: TfrxDBDataset
    UserName = 'frxDBDatasetRECIBO_RESTO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'VALOR_ABERTO=VALOR_ABERTO')
    DataSet = fdqryValorAbertoCliente
    BCDToCurrency = False
    Left = 1056
    Top = 177
  end
  object frxdbdtstITENS_COMPRADOS: TfrxDBDataset
    UserName = 'frxDBDatasetITENS_COMPRADOS'
    CloseDataSource = False
    FieldAliases.Strings = (
      'SEQUENCIA=SEQUENCIA'
      'ORIGEM=ORIGEM'
      'ID_ORIGEM=ID_ORIGEM'
      'CODIGO=CODIGO'
      'DESCRICAO=DESCRICAO'
      'QUANTIDADE=QUANTIDADE'
      'VALOR_UNITARIO=VALOR_UNITARIO'
      'VALOR_TOTAL=VALOR_TOTAL'
      'DT_EMISSAO=DT_EMISSAO'
      'OBSERVACAO=OBSERVACAO')
    DataSet = fdmmtImprimeItensComprasBordero
    BCDToCurrency = False
    Left = 1056
    Top = 228
  end
  object frxRestantePgto: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Daruma DR800'
    PrintOptions.PrintMode = pmSplit
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42425.726429004600000000
    ReportOptions.LastChange = 42769.700255555560000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'begin'
      ''
      'end.')
    Left = 448
    Top = 281
    Datasets = <>
    Variables = <
      item
        Name = ' Variaveis Externas'
        Value = Null
      end
      item
        Name = 'vNomeEmpresa'
        Value = Null
      end
      item
        Name = 'vNumeroDcto'
        Value = ''
      end
      item
        Name = 'vDataDcto'
        Value = ''
      end
      item
        Name = 'vNomeCliente'
        Value = ''
      end
      item
        Name = 'vEnderecoCliente'
        Value = ''
      end
      item
        Name = 'vBairroCliente'
        Value = ''
      end
      item
        Name = 'vEstadoCliente'
        Value = ''
      end
      item
        Name = 'vCnpjCpf'
        Value = ''
      end
      item
        Name = 'vIECI'
        Value = ''
      end
      item
        Name = 'vVctoDcto'
        Value = ''
      end
      item
        Name = 'vValorDcto'
        Value = ''
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object ImpressaoTicketReciboRestante: TfrxReportPage
      PaperWidth = 77.000000000000000000
      PaperHeight = 4161.000000000000000000
      PaperSize = 186
      LeftMargin = 2.000000000000000000
      RightMargin = 2.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 10.000000000000000000
      Bin = 257
      BinOtherPages = 257
      EndlessHeight = True
      ResetPageNumbers = True
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 362.440940000000000000
        Top = 18.897650000000000000
        Width = 275.905690000000000000
        object Memo14: TfrxMemoView
          Left = 1.000000000000000000
          Top = 220.049718420000000000
          Width = 145.511730470000000000
          Height = 17.480210000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'COM VENCIMENTO NO DIA')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 1.000000000000000000
          Top = 192.947368420000000000
          Width = 270.236220470000000000
          Height = 28.818800000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '          RECONHECO A DIVIDA REPRESENTADA '
            'PELA DCTO DE NUMERO')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 1.000000000000000000
          Top = 2.102350000000001000
          Width = 270.236220470000000000
          Height = 170.078740160000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 1.000000000000000000
          Top = 3.307050000000000000
          Width = 270.236220470000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 1.000000000000000000
          Top = 22.412313160000000000
          Width = 270.236220470000000000
          Height = 16.170751580000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'NUMERO: [vNumeroDcto]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 1.000000000000000000
          Top = 39.201786840000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vDataDcto]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 1.000000000000000000
          Top = 53.938628949999990000
          Width = 270.236220470000000000
          Height = 26.456710000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'PROMISS'#211'RIA')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 1.000000000000000000
          Top = 80.359681580000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'CLIENTE: [vNomeCliente]')
          ParentFont = False
          WordBreak = True
        end
        object Memo9: TfrxMemoView
          Left = 1.000000000000000000
          Top = 95.563682100000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vEnderecoCliente]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo10: TfrxMemoView
          Left = 1.000000000000000000
          Top = 110.353155790000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vBairroCliente]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo11: TfrxMemoView
          Left = 1.000000000000000000
          Top = 125.195261050000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vEstadoCliente]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end
            item
            end>
        end
        object Memo12: TfrxMemoView
          Left = 1.000000000000000000
          Top = 140.412313160000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'CNPJ/CPF: [vCnpjCpf]')
          ParentFont = False
          WordBreak = True
        end
        object Memo13: TfrxMemoView
          Left = 1.000000000000000000
          Top = 155.938628950000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'I.E./C.I.: [vIECI]')
          ParentFont = False
          WordBreak = True
        end
        object frxDBDatasetParcelasREC_DOCUMENTO: TfrxMemoView
          Left = 134.732200470000000000
          Top = 204.944455260000000000
          Width = 128.504020000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[vNumeroDcto]')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          Left = 1.000000000000000000
          Top = 279.049718420000000000
          Width = 270.236220470000000000
          Height = 79.519285260000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'ASS.: _______________________________________ '
            ''
            ''
            ''
            ''
            '.')
          ParentFont = False
          Formats = <
            item
            end
            item
            end
            item
            end>
        end
        object frxDBDatasetParcelasREC_DT_VENCIMENTO: TfrxMemoView
          Left = 143.732200470000000000
          Top = 218.523402630000000000
          Width = 128.504020000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[vVctoDcto]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 1.000000000000000000
          Top = 234.207613160000000000
          Width = 126.614080470000000000
          Height = 17.480210000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'NO VALOR A PRAZO DE')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 126.890095210000000000
          Top = 232.681297370000000000
          Width = 128.504020000000000000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'R$[vValorDcto]')
          ParentFont = False
        end
      end
    end
  end
  object frxItensComprados: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintMode = pmSplit
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42425.726429004600000000
    ReportOptions.LastChange = 43360.720978703710000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'begin'
      ''
      'end.')
    Left = 1059
    Top = 325
    Datasets = <
      item
        DataSet = frxdbdtstITENS_COMPRADOS
        DataSetName = 'frxDBDatasetITENS_COMPRADOS'
      end
      item
        DataSet = frxdbdtstRECIBO_CAPA
        DataSetName = 'frxDBDatasetRECIBO_CAPA'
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
    object ImpressaoTicketReciboItens: TfrxReportPage
      PaperWidth = 77.000000000000000000
      PaperHeight = 10000000.000000000000000000
      PaperSize = 256
      LeftMargin = 1.000000000000000000
      RightMargin = 2.000000000000000000
      PrintIfEmpty = False
      ResetPageNumbers = True
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        Height = 73.700784960000000000
        Top = 18.897650000000000000
        Width = 279.685220000000000000
        OnBeforePrint = 'ReportTitle1OnBeforePrint'
        object Memo2: TfrxMemoView
          Left = 0.921259840000000000
          Width = 270.236220470000000000
          Height = 26.456710000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            '[vEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmDadosEmpresa: TfrxMemoView
          Left = 0.921259840000000000
          Top = 27.292826190000000000
          Width = 270.236220470000000000
          Height = 45.354360000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vDadosEmpresa]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 39.685029610000000000
        Top = 117.165430000000000000
        Width = 279.685220000000000000
        object Memo6: TfrxMemoView
          Align = baClient
          Width = 279.685220000000000000
          Height = 39.685029610000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo16: TfrxMemoView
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
        object Memo4: TfrxMemoView
          Left = 0.921259840000000000
          Top = 22.889763780000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'EMISS'#195'O: [Date] [Time]')
          ParentFont = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo1: TfrxMemoView
          Left = 0.921259840000000000
          Top = 1.889763779999996000
          Width = 270.236220470000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'LISTAGEM DE ITENS COMPRADOS')
          ParentFont = False
        end
      end
      object Footer1: TfrxFooter
        FillType = ftBrush
        Height = 49.133858270000000000
        Top = 430.866420000000000000
        Width = 279.685220000000000000
        OnBeforePrint = 'Footer1OnBeforePrint'
        object Memo23: TfrxMemoView
          Align = baClient
          Width = 279.685220000000000000
          Height = 49.133858270000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 168.041868820000000000
          Top = 2.161002629999985000
          Width = 100.157477870000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRECIBO_CAPA."BDR_VALOR_TOTAL_RECEBER"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 0.921259840000000000
          Top = 2.161002629999985000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haBlock
          Memo.UTF8W = (
            'VALOR MARCADO:')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 168.072989930000000000
          Top = 17.376931899999990000
          Width = 100.157477870000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRECIBO_CAPA."BDR_VALOR_RECEBIDO_TOTAL"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 0.952380950000000000
          Top = 17.376931899999990000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haBlock
          Memo.UTF8W = (
            'VALOR RECEBIDO:')
          ParentFont = False
        end
        object mmTroco: TfrxMemoView
          Left = 168.072989930000000000
          Top = 32.615027139999990000
          Width = 100.157477870000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          ParentFont = False
        end
        object mmTitTroco: TfrxMemoView
          Left = 0.952380950000000000
          Top = 32.615027139999990000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haBlock
          Memo.UTF8W = (
            'TROCO:')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 73.453308570000000000
        Top = 540.472790000000000000
        Width = 279.685220000000000000
        object Memo53: TfrxMemoView
          Left = 0.755905510000000000
          Top = 0.755905510000047700
          Width = 266.456690470000000000
          Height = 68.371334210000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            ''
            'NAO E VALIDO COMO DOCUMENTO FISCAL'
            'OBRIGADO PELA PREFERENCIA'
            'VOLTE SEMPRE!'
            '.')
          ParentFont = False
        end
      end
      object ColumnHeader1: TfrxColumnHeader
        FillType = ftBrush
        Height = 63.496062990000000000
        Top = 181.417440000000000000
        Width = 279.685220000000000000
        object frxDBDtsCupomCLI_RSOCIAL_NOME: TfrxMemoView
          Left = 0.921259840000000000
          Top = 0.619665709999992400
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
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
          Left = 0.921259840000000000
          Top = 15.823666229999990000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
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
          Left = 0.921259840000000000
          Top = 30.613139920000010000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetRECIBO_CAPA."CLI_BAIRRO">] - [<frxDBDatasetRECIBO_' +
              'CAPA."CID_NOME">]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo11: TfrxMemoView
          Left = 0.921259840000000000
          Top = 45.455245179999990000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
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
      object Header1: TfrxHeader
        FillType = ftBrush
        Height = 35.308758940000000000
        Top = 306.141930000000000000
        Width = 279.685220000000000000
        object Memo24: TfrxMemoView
          Align = baClient
          Width = 279.685220000000000000
          Height = 35.308758940000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 0.921259840000000000
          Top = 17.737541580000030000
          Width = 72.092911050000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'C'#211'DIGO')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 73.921259840000000000
          Top = 2.000699469999972000
          Width = 194.645620470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'DESCRI'#199#195'O DO PRODUTO')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 73.921259840000000000
          Top = 17.737541580000030000
          Width = 54.803159370000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'QTDE')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 129.526315790000000000
          Top = 17.737541580000030000
          Width = 66.897635350000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'UNIT.(R$)')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 196.388276690000000000
          Top = 17.737541580000030000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'VL. ITEM(R$)')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 0.921259840000000000
          Top = 2.000699469999972000
          Width = 72.092911050000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'DT EMISS'#195'O')
          ParentFont = False
        end
      end
      object ItensOrcamento: TfrxMasterData
        FillType = ftBrush
        Height = 44.125984250000000000
        Top = 362.834880000000000000
        Width = 279.685220000000000000
        DataSet = frxdbdtstITENS_COMPRADOS
        DataSetName = 'frxDBDatasetITENS_COMPRADOS'
        RowCount = 0
        object Memo3: TfrxMemoView
          Left = 0.921259840000000000
          Top = 15.670848949999990000
          Width = 72.092911050000000000
          Height = 13.606299210000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetITENS_COMPRADOS."CODIGO"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 73.921259840000000000
          Top = 0.934006839999995000
          Width = 194.645620470000000000
          Height = 13.606299210000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetITENS_COMPRADOS."DESCRICAO"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 73.921259840000000000
          Top = 14.718467999999970000
          Width = 54.803159370000000000
          Height = 13.606299210000000000
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetITENS_COMPRADOS."QUANTIDADE"]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 133.305845790000000000
          Top = 15.670848949999990000
          Width = 63.118105350000000000
          Height = 13.606299210000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetITENS_COMPRADOS."VALOR_UNITARIO"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 196.388276690000000000
          Top = 15.670848949999990000
          Width = 71.811070000000000000
          Height = 13.606299210000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetITENS_COMPRADOS."VALOR_TOTAL"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Top = 0.934006839999995000
          Width = 72.092911050000000000
          Height = 13.606299210000000000
          DataField = 'DT_EMISSAO'
          DataSet = frxdbdtstITENS_COMPRADOS
          DataSetName = 'frxDBDatasetITENS_COMPRADOS'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetITENS_COMPRADOS."DT_EMISSAO"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 1.000000000000000000
          Top = 29.165120000000000000
          Width = 270.236220470000000000
          Height = 13.606299210000000000
          DataField = 'OBSERVACAO'
          DataSet = frxdbdtstITENS_COMPRADOS
          DataSetName = 'frxDBDatasetITENS_COMPRADOS'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetITENS_COMPRADOS."OBSERVACAO"]')
          ParentFont = False
        end
      end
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
    Left = 448
    Top = 32
  end
end
