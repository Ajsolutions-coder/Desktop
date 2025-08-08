object DMBorderoRecebimento: TDMBorderoRecebimento
  Height = 534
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
      '    tb_representada.rep_rsocial_nome as cli_rsocial_nome,'
      '    coalesce((select'
      
        '                  sum(tb_conta_bancaria_mov.cbcm_valor) as cbcm_' +
        'valor'
      '             from tb_conta_bancaria_mov'
      '             where'
      
        '                 (tb_conta_bancaria_mov.cbcm_empresa = :bdr_empr' +
        'esa)'
      '               and'
      '                 (tb_conta_bancaria_mov.cbcm_origem = '#39'BD.REC'#39')'
      '               and'
      
        '                 (tb_conta_bancaria_mov.cbcm_tipo_operacao = '#39'P'#39 +
        ')'
      '               and'
      
        '                 (tb_conta_bancaria_mov.cbcm_id_origem = tb_bord' +
        'ero_recebimento.bdr_id)), 0) as bdr_valor_pix,'
      '    coalesce((select'
      
        '                  sum(tb_conta_bancaria_mov.cbcm_valor) as cbcm_' +
        'valor'
      '              from tb_conta_bancaria_mov'
      '              where'
      
        '                  (tb_conta_bancaria_mov.cbcm_empresa = :bdr_emp' +
        'resa)'
      '                and'
      '                  (tb_conta_bancaria_mov.cbcm_origem = '#39'BD.REC'#39')'
      '                and'
      
        '                  (tb_conta_bancaria_mov.cbcm_tipo_operacao <> '#39 +
        'P'#39')'
      '                and'
      
        '                  (tb_conta_bancaria_mov.cbcm_id_origem = tb_bor' +
        'dero_recebimento.bdr_id)), 0) as bdr_valor_ted'
      'from tb_bordero_recebimento'
      
        '   left outer join tb_representada on (tb_bordero_recebimento.bd' +
        'r_empresa = tb_representada.rep_empresa) and (tb_bordero_recebim' +
        'ento.bdr_cliente = tb_representada.rep_id)'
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
    object fdqryLISTA_BORDERO_RECBDR_VALOR_PIX: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor PIX'
      FieldName = 'BDR_VALOR_PIX'
      Origin = 'BDR_VALOR_PIX'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_RECBDR_VALOR_TED: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor TED'
      FieldName = 'BDR_VALOR_TED'
      Origin = 'BDR_VALOR_TED'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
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
      '    tb_recebimento.rec_aberto,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_dt_emissao,'
      '    tb_recebimento.rec_dt_vencimento,'
      '    tb_recebimento.rec_venc_original,'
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
      '    tb_cliente.cli_rsocial_nome,'
      ''
      
        '   ((select coalesce(valor_aberto, 0) from sp_recebimento_aberto' +
        '(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date' +
        ')) -'
      
        '    coalesce(iif(tb_recebimento.rec_cobrar_juros = '#39'S'#39' and curre' +
        'nt_date > tb_recebimento.rec_dt_vencimento,'
      '    tb_recebimento.rec_valor_multa +'
      
        '    (select coalesce(valor_juros, 0) from sp_rec_juros_aberto(tb' +
        '_recebimento.rec_empresa, tb_recebimento.rec_id, current_date)),' +
        ' 0), 0)) as VALOR_DOC_ABERTO,'
      
        '    ((select coalesce(valor_aberto, 0) from sp_recebimento_abert' +
        'o(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_dat' +
        'e))'
      '     - coalesce(tb_recebimento.rec_valor_desc_cartao, 0) '
      '     - coalesce(tb_recebimento.rec_valor_desconto, 0) '
      '     + coalesce(tb_recebimento.rec_valor_acrescimo, 0)'
      '    ) VALOR_DOC_TOTAL,'
      '    tb_recebimento.rec_vendedor,'
      '    tb_vendedor.vdr_fantasia_apelido'
      'from tb_bordero_recebimento_item'
      
        '   left outer join tb_recebimento on (tb_bordero_recebimento_ite' +
        'm.bri_recebimento = tb_recebimento.rec_id) and (tb_bordero_receb' +
        'imento_item.bri_empresa = tb_recebimento.rec_empresa)'
      
        '   left outer join tb_cliente on (tb_recebimento.rec_empresa = t' +
        'b_cliente.cli_empresa) and (tb_recebimento.rec_cliente = tb_clie' +
        'nte.cli_id)'
      
        '   left outer join tb_vendedor on (tb_recebimento.rec_empresa = ' +
        'tb_vendedor.vdr_empresa) and (tb_recebimento.rec_vendedor = tb_v' +
        'endedor.vdr_id)'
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
      Alignment = taCenter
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
    object fdqryLISTA_BORDERO_REC_ITEMREC_VENC_ORIGINAL: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'REC_VENC_ORIGINAL'
      Origin = 'REC_VENC_ORIGINAL'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_REC_ITEMVALOR_DOC_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_DOC_ABERTO'
      Origin = 'VALOR_DOC_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_REC_ITEMVALOR_DOC_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_DOC_TOTAL'
      Origin = 'VALOR_DOC_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_REC_ITEMCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_BORDERO_REC_ITEMFC_VALOR_DOCUMENTO: TCurrencyField
      DisplayLabel = 'Valor Documento'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_DOCUMENTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryLISTA_BORDERO_REC_ITEMFC_VALOR_ABERTO: TCurrencyField
      DisplayLabel = 'Valor Aberto'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_ABERTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryLISTA_BORDERO_REC_ITEMREC_ABERTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REC_ABERTO'
      Origin = 'REC_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_BORDERO_REC_ITEMREC_VENDEDOR: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'REC_VENDEDOR'
      Origin = 'REC_VENDEDOR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_REC_ITEMVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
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
    OnCalcFields = fdqrySEL_RECEBIMENTOSCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoRecebimento
    SQL.Strings = (
      'select '
      '    tb_recebimento.*,'
      
        '    (current_date - (select(DATA) from SP_PROXIMO_DIA_UTIL(tb_re' +
        'cebimento.rec_dt_vencimento))) as DIAS_ATRASO,'
      '    (coalesce(tb_recebimento.rec_valor, 0)'
      '     - coalesce(tb_recebimento.rec_valor_desconto, 0)'
      '    /* + coalesce(tb_recebimento.rec_valor_juros, 0) */'
      '    ) valor_documento,'
      '    (coalesce(tb_recebimento.rec_valor, 0) '
      '     - coalesce(tb_recebimento.rec_valor_desc_cartao, 0) '
      '     - coalesce(tb_recebimento.rec_valor_desconto, 0)'
      '     /* + coalesce(tb_recebimento.rec_valor_juros, 0) */'
      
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
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_dias_carencia,'
      
        '    ((select coalesce(valor_aberto, 0) from sp_recebimento_abert' +
        'o(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_dat' +
        'e)) -'
      
        '    coalesce(iif(tb_recebimento.rec_cobrar_juros = '#39'S'#39' and curre' +
        'nt_date > tb_recebimento.rec_dt_vencimento,'
      '    tb_recebimento.rec_valor_multa +'
      
        '    (select coalesce(valor_juros, 0) from sp_rec_juros_aberto(tb' +
        '_recebimento.rec_empresa, tb_recebimento.rec_id, current_date)),' +
        ' 0), 0)) as VALOR_DOC_ABERTO,'
      ''
      
        '    case when brc.brc_tipo_recebimento = '#39'N'#39' then ((select coale' +
        'sce(valor_aberto, 0) from sp_recebimento_aberto(tb_recebimento.r' +
        'ec_empresa, tb_recebimento.rec_id, current_date))'
      
        '                                                   - coalesce(tb' +
        '_recebimento.rec_valor_desc_cartao, 0)'
      
        '                                                   - coalesce(tb' +
        '_recebimento.rec_valor_desconto, 0))'
      
        '                                             else ((select coale' +
        'sce(valor_aberto, 0) from sp_recebimento_aberto(tb_recebimento.r' +
        'ec_empresa, tb_recebimento.rec_id, current_date))'
      
        '                                                   - coalesce(tb' +
        '_recebimento.rec_valor_desc_cartao, 0))'
      '    end as VALOR_DOC_TOTAL,'
      '    tb_recebimento.rec_vendedor,'
      '    tb_vendedor.vdr_fantasia_apelido,'
      '    tb_representada.rep_rsocial_nome'
      'from tb_recebimento'
      
        '   left outer join tb_cliente on (tb_recebimento.rec_empresa = t' +
        'b_cliente.cli_empresa) and (tb_recebimento.rec_cliente = tb_clie' +
        'nte.cli_id)'
      
        '   left outer join tb_representada on (tb_recebimento.rec_empres' +
        'a = tb_representada.rep_empresa) and (tb_recebimento.rec_represe' +
        'ntada = tb_representada.rep_id)'
      
        '   left outer join tb_bordero_recebimento_config brc on (tb_rece' +
        'bimento.rec_empresa = brc.brc_empresa)'
      
        '   left outer join tb_vendedor on (tb_recebimento.rec_empresa = ' +
        'tb_vendedor.vdr_empresa) and (tb_recebimento.rec_vendedor = tb_v' +
        'endedor.vdr_id)'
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
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
    end
    object fdqrySEL_RECEBIMENTOSCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySEL_RECEBIMENTOSVALOR_DOC_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_DOC_ABERTO'
      Origin = 'VALOR_DOC_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_RECEBIMENTOSVALOR_DOC_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_DOC_TOTAL'
      Origin = 'VALOR_DOC_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_RECEBIMENTOSFC_REC_VALOR: TCurrencyField
      DisplayLabel = 'Valor Doc.'
      FieldKind = fkInternalCalc
      FieldName = 'FC_REC_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqrySEL_RECEBIMENTOSFC_VALOR_DOCUMENTO: TCurrencyField
      DisplayLabel = 'Valor Total'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_DOCUMENTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqrySEL_RECEBIMENTOSFC_VALOR_ABERTO: TCurrencyField
      DisplayLabel = 'Valor '#224' receber'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_ABERTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqrySEL_RECEBIMENTOSCLI_DIAS_CARENCIA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_DIAS_CARENCIA'
      Origin = 'CLI_DIAS_CARENCIA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqrySEL_RECEBIMENTOSVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySEL_RECEBIMENTOSREC_VENDEDOR: TIntegerField
      FieldName = 'REC_VENDEDOR'
      Origin = 'REC_VENDEDOR'
    end
    object fdqrySEL_RECEBIMENTOSREC_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'REC_DT_LANCAMENTO'
      Origin = 'REC_DT_LANCAMENTO'
    end
    object fdqrySEL_RECEBIMENTOSREC_USUARIO: TIntegerField
      FieldName = 'REC_USUARIO'
      Origin = 'REC_USUARIO'
    end
    object fdqrySEL_RECEBIMENTOSREC_ABERTO: TStringField
      FieldName = 'REC_ABERTO'
      Origin = 'REC_ABERTO'
      Size = 1
    end
    object fdqrySEL_RECEBIMENTOSREC_OBSERVACAO: TBlobField
      FieldName = 'REC_OBSERVACAO'
      Origin = 'REC_OBSERVACAO'
    end
    object fdqrySEL_RECEBIMENTOSREC_SERIE: TStringField
      FieldName = 'REC_SERIE'
      Origin = 'REC_SERIE'
      Size = 1
    end
    object fdqrySEL_RECEBIMENTOSREC_PAGO_CARTAO: TStringField
      FieldName = 'REC_PAGO_CARTAO'
      Origin = 'REC_PAGO_CARTAO'
      Size = 1
    end
    object fdqrySEL_RECEBIMENTOSREC_SISTEMA: TStringField
      FieldName = 'REC_SISTEMA'
      Origin = 'REC_SISTEMA'
      Size = 10
    end
    object fdqrySEL_RECEBIMENTOSREC_BOLETO: TStringField
      FieldName = 'REC_BOLETO'
      Origin = 'REC_BOLETO'
      Size = 1
    end
    object fdqrySEL_RECEBIMENTOSREC_VENDA: TIntegerField
      FieldName = 'REC_VENDA'
      Origin = 'REC_VENDA'
    end
    object fdqrySEL_RECEBIMENTOSREC_PLANO_CONTAS: TIntegerField
      FieldName = 'REC_PLANO_CONTAS'
      Origin = 'REC_PLANO_CONTAS'
    end
    object fdqrySEL_RECEBIMENTOSREC_CAIXA: TIntegerField
      FieldName = 'REC_CAIXA'
      Origin = 'REC_CAIXA'
    end
    object fdqrySEL_RECEBIMENTOSREC_NOSSO_NUMERO: TIntegerField
      FieldName = 'REC_NOSSO_NUMERO'
      Origin = 'REC_NOSSO_NUMERO'
    end
    object fdqrySEL_RECEBIMENTOSREC_DIAS_ATRASO: TIntegerField
      FieldName = 'REC_DIAS_ATRASO'
      Origin = 'REC_DIAS_ATRASO'
    end
    object fdqrySEL_RECEBIMENTOSREC_VENC_ORIGINAL: TDateField
      FieldName = 'REC_VENC_ORIGINAL'
      Origin = 'REC_VENC_ORIGINAL'
    end
    object fdqrySEL_RECEBIMENTOSREC_BOLETO_ANTECIPADO: TStringField
      FieldName = 'REC_BOLETO_ANTECIPADO'
      Origin = 'REC_BOLETO_ANTECIPADO'
      Size = 1
    end
    object fdqrySEL_RECEBIMENTOSREC_CONTA_CREDITO: TIntegerField
      FieldName = 'REC_CONTA_CREDITO'
      Origin = 'REC_CONTA_CREDITO'
    end
    object fdqrySEL_RECEBIMENTOSREC_FORMA_PAGTO: TIntegerField
      FieldName = 'REC_FORMA_PAGTO'
      Origin = 'REC_FORMA_PAGTO'
    end
    object fdqrySEL_RECEBIMENTOSREC_DIAS_CARENCIA: TIntegerField
      FieldName = 'REC_DIAS_CARENCIA'
      Origin = 'REC_DIAS_CARENCIA'
    end
    object fdqrySEL_RECEBIMENTOSREC_NOTA_FISCAL: TIntegerField
      FieldName = 'REC_NOTA_FISCAL'
      Origin = 'REC_NOTA_FISCAL'
    end
    object fdqrySEL_RECEBIMENTOSREC_ESPECIE_MOEDA: TStringField
      FieldName = 'REC_ESPECIE_MOEDA'
      Origin = 'REC_ESPECIE_MOEDA'
      Size = 2
    end
    object fdqrySEL_RECEBIMENTOSREC_PERC_COMISSAO_SUP: TBCDField
      FieldName = 'REC_PERC_COMISSAO_SUP'
      Origin = 'REC_PERC_COMISSAO_SUP'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_RECEBIMENTOSREC_VALOR_COMISSAO_SUP: TBCDField
      FieldName = 'REC_VALOR_COMISSAO_SUP'
      Origin = 'REC_VALOR_COMISSAO_SUP'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_RECEBIMENTOSREC_SUPERVISOR: TIntegerField
      FieldName = 'REC_SUPERVISOR'
      Origin = 'REC_SUPERVISOR'
    end
    object fdqrySEL_RECEBIMENTOSREC_TECNICO: TIntegerField
      FieldName = 'REC_TECNICO'
      Origin = 'REC_TECNICO'
    end
    object fdqrySEL_RECEBIMENTOSREC_VALOR_EDITADO: TBCDField
      FieldName = 'REC_VALOR_EDITADO'
      Origin = 'REC_VALOR_EDITADO'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_RECEBIMENTOSREC_EDITADO: TStringField
      FieldName = 'REC_EDITADO'
      Origin = 'REC_EDITADO'
      Size = 1
    end
    object fdqrySEL_RECEBIMENTOSREC_VALOR_BASE: TBCDField
      FieldName = 'REC_VALOR_BASE'
      Origin = 'REC_VALOR_BASE'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_RECEBIMENTOSREC_REPRESENTADA: TIntegerField
      FieldName = 'REC_REPRESENTADA'
      Origin = 'REC_REPRESENTADA'
    end
    object fdqrySEL_RECEBIMENTOSREC_VENDEDOR_1: TIntegerField
      FieldName = 'REC_VENDEDOR_1'
      Origin = 'REC_VENDEDOR'
      ProviderFlags = []
    end
    object fdqrySEL_RECEBIMENTOSREP_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REP_RSOCIAL_NOME'
      Origin = 'REP_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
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
      '    tb_bordero_recebimento.bdr_valor_recebido_cartao_deb,'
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
      '    tb_bordero_recebimento.bdr_ecf,'
      '    tb_bordero_recebimento.bdr_rec_plano_contas_dinheiro,'
      '    tb_bordero_recebimento.bdr_rec_plano_contas_cheque,'
      '    tb_bordero_recebimento.bdr_rec_plano_contas_transf,'
      '    tb_bordero_recebimento.bdr_rec_plano_contas_cartao,'
      '    tb_bordero_recebimento.bdr_rec_plano_contas_cartao_deb'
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
    object fdqryTB_BORDERO_RECBDR_ECF: TIntegerField
      FieldName = 'BDR_ECF'
      Origin = 'BDR_ECF'
    end
    object fdqryTB_BORDERO_RECBDR_REC_PLANO_CONTAS_DINHEIRO: TIntegerField
      FieldName = 'BDR_REC_PLANO_CONTAS_DINHEIRO'
      Origin = 'BDR_REC_PLANO_CONTAS_DINHEIRO'
    end
    object fdqryTB_BORDERO_RECBDR_REC_PLANO_CONTAS_CHEQUE: TIntegerField
      FieldName = 'BDR_REC_PLANO_CONTAS_CHEQUE'
      Origin = 'BDR_REC_PLANO_CONTAS_CHEQUE'
    end
    object fdqryTB_BORDERO_RECBDR_REC_PLANO_CONTAS_TRANSF: TIntegerField
      FieldName = 'BDR_REC_PLANO_CONTAS_TRANSF'
      Origin = 'BDR_REC_PLANO_CONTAS_TRANSF'
    end
    object fdqryTB_BORDERO_RECBDR_REC_PLANO_CONTAS_CARTAO: TIntegerField
      FieldName = 'BDR_REC_PLANO_CONTAS_CARTAO'
      Origin = 'BDR_REC_PLANO_CONTAS_CARTAO'
    end
    object fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_CARTAO_DEB: TBCDField
      FieldName = 'BDR_VALOR_RECEBIDO_CARTAO_DEB'
      Origin = 'BDR_VALOR_RECEBIDO_CARTAO_DEB'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RECBDR_REC_PLANO_CONTAS_CARTAO_DEB: TIntegerField
      FieldName = 'BDR_REC_PLANO_CONTAS_CARTAO_DEB'
      Origin = 'BDR_REC_PLANO_CONTAS_CARTAO_DEB'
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
    object fdqryBORDERO_RECEBIMENTO_CONFIGBRC_ARQUIVO_IMPRESSAO_RESTANTE: TStringField
      FieldName = 'BRC_ARQUIVO_IMPRESSAO_RESTANTE'
      Origin = 'BRC_ARQUIVO_IMPRESSAO_RESTANTE'
      Size = 255
    end
    object fdqryBORDERO_RECEBIMENTO_CONFIGBRC_TIPO_RECEBIMENTO: TStringField
      FieldName = 'BRC_TIPO_RECEBIMENTO'
      Origin = 'BRC_TIPO_RECEBIMENTO'
      Size = 1
    end
    object fdqryBORDERO_RECEBIMENTO_CONFIGBRC_VENCIMENTO: TIntegerField
      Alignment = taCenter
      FieldName = 'BRC_VENCIMENTO'
      Origin = 'BRC_VENCIMENTO'
    end
    object fdqryBORDERO_RECEBIMENTO_CONFIGBRC_IMPRIMIR_PRINT_MODE: TStringField
      FieldName = 'BRC_IMPRIMIR_PRINT_MODE'
      Origin = 'BRC_IMPRIMIR_PRINT_MODE'
      Size = 1
    end
    object fdqryBORDERO_RECEBIMENTO_CONFIGBRC_DESCRICAO_RESTANTE: TStringField
      FieldName = 'BRC_DESCRICAO_RESTANTE'
      Origin = 'BRC_DESCRICAO_RESTANTE'
      Size = 100
    end
    object fdqryBORDERO_RECEBIMENTO_CONFIGBRC_LOCAL_PLANO_CONTAS: TStringField
      FieldName = 'BRC_LOCAL_PLANO_CONTAS'
      Origin = 'BRC_LOCAL_PLANO_CONTAS'
      Size = 1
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
      '    tb_usuario.usu_nome,'
      
        '    case when tb_conta_bancaria_mov.cbcm_tipo_operacao = '#39'P'#39' the' +
        'n '#39'PIX'#39
      
        '         when tb_conta_bancaria_mov.cbcm_tipo_operacao = '#39'T'#39' the' +
        'n '#39'TED'#39
      '    end as cbcm_tipo_operacao'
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
    Left = 896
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
    object fdqryLISTA_CONTA_BANCARIA_MOVCBCM_TIPO_OPERACAO: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo'
      FieldName = 'CBCM_TIPO_OPERACAO'
      Origin = 'CBCM_TIPO_OPERACAO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 3
    end
  end
  object dsLISTA_CONTA_BANCARIA_MOV: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CONTA_BANCARIA_MOV
    Left = 896
    Top = 185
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
      '    tb_representada.rep_rsocial_nome as cli_rsocial_nome,'
      '    tb_representada.rep_cnpj_cpf as cli_cnpj_cpf,'
      '    tb_representada.rep_ie_rg as cli_ie_rg,'
      '    tb_representada.rep_endereco as cli_endereco,'
      '    tb_representada.rep_complemento as cli_complemento,'
      '    tb_representada.rep_numero as cli_numero,'
      '    tb_representada.rep_bairro as cli_bairro,'
      '    tb_representada.rep_cidade as cli_cidade,'
      '    tb_representada.rep_cep as cli_cep,'
      '    tb_representada.rep_telefone as cli_telefone,'
      '    tb_estado.est_sigla,'
      '    tb_cidade.cid_nome'
      'from tb_bordero_recebimento'
      
        '   left outer join tb_representada on (tb_bordero_recebimento.bd' +
        'r_empresa = tb_representada.rep_empresa) and (tb_bordero_recebim' +
        'ento.bdr_cliente = tb_representada.rep_id)'
      
        '   left outer join tb_cidade on (tb_representada.rep_cidade = tb' +
        '_cidade.cid_id)'
      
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
      '      (tb_recebimento.rec_representada = :rec_representada)'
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
        Name = 'REC_REPRESENTADA'
        DataType = ftLargeint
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
      '    tb_recebimento.rec_id_origem,'
      '    tb_recebimento.rec_dt_emissao,'
      '    tb_recebimento.rec_dt_vencimento,'
      '    tb_recebimento.rec_valor,'
      '    tb_recebimento.rec_cliente,'
      '    tb_cliente.cli_rsocial_nome'
      'from tb_bordero_recebimento_item'
      
        '   left outer join tb_recebimento on (tb_bordero_recebimento_ite' +
        'm.bri_recebimento = tb_recebimento.rec_id) and (tb_bordero_receb' +
        'imento_item.bri_empresa = tb_recebimento.rec_empresa)'
      
        '   left outer join tb_cliente on (tb_recebimento.rec_empresa = t' +
        'b_cliente.cli_empresa) and (tb_recebimento.rec_cliente = tb_clie' +
        'nte.cli_id)'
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
    object fdqryREL_BORDERO_REC_ITEMREC_ID_ORIGEM: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'REC_ID_ORIGEM'
      Origin = 'REC_ID_ORIGEM'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object fdqryREL_BORDERO_REC_CHEQUE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoRecebimento
    SQL.Strings = (
      'select'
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
      '    tb_banco.bco_nome_banco,'
      '    tb_cheque_emitente.emt_rsocial_nome'
      'from tb_cheque_recebido'
      
        '   left outer join tb_cheque_emitente on (tb_cheque_recebido.chr' +
        '_banco = tb_cheque_emitente.emt_banco_codigo) and (tb_cheque_rec' +
        'ebido.chr_numero_agencia = tb_cheque_emitente.emt_agencia) and (' +
        'tb_cheque_recebido.chr_numero_conta = tb_cheque_emitente.emt_con' +
        'ta)'
      
        '   left outer join tb_banco on (tb_cheque_recebido.chr_banco = t' +
        'b_banco.bco_codigo_banco)'
      'where '
      '   ('
      '      (tb_cheque_recebido.chr_empresa = :chr_empresa)'
      '   and '
      '      (tb_cheque_recebido.chr_origem = '#39'BD.REC'#39')'
      '   and '
      '      (tb_cheque_recebido.chr_id_origem = :bordero_recebimento)'
      '   )'
      'order by tb_cheque_recebido.chr_id')
    Left = 656
    Top = 177
    ParamData = <
      item
        Name = 'CHR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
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
    object fdqryREL_BORDERO_REC_CHEQUECHR_SITUACAO_1: TStringField
      FieldName = 'CHR_SITUACAO_1'
      Origin = 'CHR_SITUACAO'
      Size = 2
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
    object fdqryREL_BORDERO_REC_CHEQUEEMT_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMT_RSOCIAL_NOME'
      Origin = 'EMT_RSOCIAL_NOME'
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
      '    tb_estado.est_sigla,'
      '    (select'
      '        sum(tb_conta_bancaria_mov.cbcm_valor) as cbcm_valor'
      '     from tb_conta_bancaria_mov'
      '     where'
      '          (tb_conta_bancaria_mov.cbcm_empresa = :bdr_empresa)'
      '       and '
      '          (tb_conta_bancaria_mov.cbcm_origem = '#39'BD.REC'#39')'
      '       and '
      '          (tb_conta_bancaria_mov.cbcm_tipo_operacao = '#39'P'#39')'
      '       and '
      
        '          (tb_conta_bancaria_mov.cbcm_id_origem = tb_bordero_rec' +
        'ebimento.bdr_id)'
      '    ) as bdr_valor_pix,'
      '    (select'
      '        sum(tb_conta_bancaria_mov.cbcm_valor) as cbcm_valor'
      '     from tb_conta_bancaria_mov'
      '     where'
      '          (tb_conta_bancaria_mov.cbcm_empresa = :bdr_empresa)'
      '       and '
      '          (tb_conta_bancaria_mov.cbcm_origem = '#39'BD.REC'#39')'
      '       and '
      '          (tb_conta_bancaria_mov.cbcm_tipo_operacao <> '#39'P'#39')'
      '       and '
      
        '          (tb_conta_bancaria_mov.cbcm_id_origem = tb_bordero_rec' +
        'ebimento.bdr_id)'
      '    ) as bdr_valor_ted'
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
    object fdqryREL_BORDERO_RECBDR_VALOR_PIX: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'BDR_VALOR_PIX'
      Origin = 'BDR_VALOR_PIX'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_BORDERO_RECBDR_VALOR_TED: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'BDR_VALOR_TED'
      Origin = 'BDR_VALOR_TED'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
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
    ReportOptions.LastChange = 44706.669268414300000000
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
    Top = 292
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
      PaperWidth = 72.000000000000000000
      PaperHeight = 305.000000000000000000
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
        Height = 18.897637800000000000
        Top = 321.260050000000000000
        Width = 260.787570000000000000
        object Memo24: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 260.787570000000000000
          Height = 18.897637800000000000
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
          Width = 73.700777640000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'RECEBIMENTO')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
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
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'VL. DOCTO (R$)')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 186.118120000000000000
          Top = 2.000699469999972000
          Width = 73.700777640000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'VL. PAGO (R$)')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 76.952380950000000000
          Top = 2.000699469999972000
          Width = 18.897650000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'TP')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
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
        Width = 260.787570000000000000
        OnBeforePrint = 'ReportTitle1OnBeforePrint'
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Width = 258.897637800000000000
          Height = 26.456710000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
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
          Width = 258.897637800000000000
          Height = 45.354360000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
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
        Top = 400.630180000000000000
        Width = 260.787570000000000000
        DataSet = frxdbdtstRECIBO_ITENS
        DataSetName = 'frxDBDatasetRECIBO_ITENS'
        RowCount = 0
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 1.889763780000010000
          Width = 73.700777640000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRECIBO_ITENS."BRI_RECEBIMENTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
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
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRECIBO_ITENS."BRI_VALOR_ABERTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 186.118120000000000000
          Top = 1.889763780000010000
          Width = 73.700777640000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRECIBO_ITENS."BRI_VALOR_RECEBIDO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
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
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRECIBO_ITENS."REC_TIPO"]')
          ParentFont = False
          WordWrap = False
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
        Height = 54.803149606299200000
        Top = 117.165430000000000000
        Width = 260.787570000000000000
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Width = 258.897637795276000000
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
          Width = 258.897637795276000000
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
          Width = 258.897637800000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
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
          Width = 258.897637800000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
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
          Width = 258.897637800000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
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
        Top = 442.205010000000000000
        Width = 260.787570000000000000
        OnBeforePrint = 'Footer1OnBeforePrint'
        object Memo23: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 260.787570000000000000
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
          Left = 163.440949770000000000
          Top = 2.161002629999984000
          Width = 96.377947870000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRECIBO_CAPA."BDR_VALOR_TOTAL_RECEBER"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 2.161002629999984000
          Width = 162.519790000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haBlock
          Memo.UTF8W = (
            'VALOR A RECEBER:')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 163.440949770000000000
          Top = 17.842494740000010000
          Width = 96.377947870000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRECIBO_CAPA."BDR_VALOR_RECEBIDO_TOTAL"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 17.842494740000010000
          Width = 162.519790000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haBlock
          Memo.UTF8W = (
            'VALOR RECEBIDO:')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmTroco: TfrxMemoView
          AllowVectorExport = True
          Left = 163.440949770000000000
          Top = 32.526705260000030000
          Width = 96.377947870000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 32.526705260000030000
          Width = 162.519790000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haBlock
          Memo.UTF8W = (
            'TROCO:')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 163.440949770000000000
          Top = 48.244094490000010000
          Width = 96.377947870000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRECIBO_RESTO."VALOR_ABERTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 48.244094490000010000
          Width = 162.519790000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haBlock
          Memo.UTF8W = (
            'DEBITO RESTANTE:')
          ParentFont = False
          WordWrap = False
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
        Height = 73.453308570000100000
        Top = 570.709030000000000000
        Width = 260.787570000000000000
        object Memo53: TfrxMemoView
          AllowVectorExport = True
          Left = 0.755905510000000000
          Top = 0.755905510000047700
          Width = 258.897637795276000000
          Height = 68.371334210000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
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
        Width = 260.787570000000000000
        object frxDBDtsCupomCLI_RSOCIAL_NOME: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 0.619665709999992400
          Width = 258.897637800000000000
          Height = 15.118120000000000000
          DataSetName = 
            #11776#1618#512#0#14336#1618#512#0#16896#1618#512#0#19456#1618#512#0#22016#1618#512#0#24576#1618#512#0#27136#1618#512#0#29696#1618#512#0#32256#1618#512#0#34816#1618#512#0#37376#1618#512#0#39936#1618#512#0#42496#1618#512#0#45056#1618#512#0#47616#1618#3072#0#51712#1618#35840#0 +
            #23040#1619#4352#0#40704#1619#22016#0#63744#1619#4608#0#3840#1620#4864#0#9728#1620#1024#0#11776#1620#768#0#13568#1620#768#0#15360#1620#768#0#17152#1620#768#0#18944#1620#768#0#20736#1620#768#0#22528#1620#768#0#24320#1620#768#0#26112#1620#768#0#27904#1620#768#0#29696#1620#768#0 +
            #31488#1620#768#0#33280#1620#3584#0#37888#1620#37376#0#10752#1621#16384#0#28160#1621#7680#0#36864#1621#37888#0#10240#1622#12032#0#23296#1622#32256#0#56576#1622#18944#0#11008#1623#57856#1#4352#1625#62720#0#2560#1626#13056#0#16640#1626#6400#0#24064#1626#8704#0#33792#1626#6400#0#41216#1626#43008#0 +
            #19712#1627#19968#0#40704#1627#40960#0#17152#1628#23808#0#41984#1628#1792#0#44800#1628#40192#0#20480#1629#9984#0#31488#1629#2816#0#35328#1629#13568#0#49920#1629#26880#0#12288#1630#9728#0#23040#1630#17408#0#41472#1630#13056#0#55552#1630#17152#0#8192#1631#22016#0#31232#1631#256#0#32512#1631#256#0 +
            #33792#1631#4608#0#39424#1631#1536#0#41984#1631#256#0#43264#1631#256#0#44544#1631#256#0#45824#1631#256#0#47104#1631#4352#0#52480#1631#256#0#53760#1631#4352#0#59136#1631#256#0#60416#1631#4096#0#0#1632#512#0#1536#1632#256#0#2816#1632#256#0#4096#1632#256#0#5376#1632#1792#0 +
            #8192#1632#256#0#9472#1632#256#0#10752#1632#1792#0#13568#1632#256#0#14848#1632#256#0#16128#1632#1792#0#18944#1632#256#0#20224#1632#256#0#21504#1632#1792#0#24320#1632#256#0#25600#1632#256#0#26880#1632#1792#0#29696#1632#1536#0#32256#1632#1536#0#34816#1632#512#0#36352#1632#2048#0 +
            #39424#1632#256#0#40704#1632#1792#0#43520#1632#256#0#44800#1632#256#0#46080#1632#1792#0#48896#1632#256#0#50176#1632#256#0#51456#1632#1792#0#54272#1632#256#0#55552#1632#256#0#56832#1632#1792#0#59648#1632#256#0#60928#1632#256#0#62208#1632#1792#0#65024#1632#256#0#768#1633#256#0 +
            #2048#1633#1792#0#4864#1633#2304#0#8192#1633#256#0#9472#1633#256#0#10752#1633#256#0#12032#1633#256#0#13312#1633#256#0#14592#1633#512#0#16128#1633#25344#2#42496#1635#2560#0#46080#1635#3072#0#50176#1635#1024#0#52224#1635#1024#0#54272#1635#1024#0#59392#1636#1024#0#61440#1636#1024#0
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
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
          Top = 15.823666229999990000
          Width = 258.897637800000000000
          Height = 15.118120000000000000
          DataSetName = 
            #11776#1618#512#0#14336#1618#512#0#16896#1618#512#0#19456#1618#512#0#22016#1618#512#0#24576#1618#512#0#27136#1618#512#0#29696#1618#512#0#32256#1618#512#0#34816#1618#512#0#37376#1618#512#0#39936#1618#512#0#42496#1618#512#0#45056#1618#512#0#47616#1618#3072#0#51712#1618#35840#0 +
            #23040#1619#4352#0#40704#1619#22016#0#63744#1619#4608#0#3840#1620#4864#0#9728#1620#1024#0#11776#1620#768#0#13568#1620#768#0#15360#1620#768#0#17152#1620#768#0#18944#1620#768#0#20736#1620#768#0#22528#1620#768#0#24320#1620#768#0#26112#1620#768#0#27904#1620#768#0#29696#1620#768#0 +
            #31488#1620#768#0#33280#1620#3584#0#37888#1620#37376#0#10752#1621#16384#0#28160#1621#7680#0#36864#1621#37888#0#10240#1622#12032#0#23296#1622#32256#0#56576#1622#18944#0#11008#1623#57856#1#4352#1625#62720#0#2560#1626#13056#0#16640#1626#6400#0#24064#1626#8704#0#33792#1626#6400#0#41216#1626#43008#0 +
            #19712#1627#19968#0#40704#1627#40960#0#17152#1628#23808#0#41984#1628#1792#0#44800#1628#40192#0#20480#1629#9984#0#31488#1629#2816#0#35328#1629#13568#0#49920#1629#26880#0#12288#1630#9728#0#23040#1630#17408#0#41472#1630#13056#0#55552#1630#17152#0#8192#1631#22016#0#31232#1631#256#0#32512#1631#256#0 +
            #33792#1631#4608#0#39424#1631#1536#0#41984#1631#256#0#43264#1631#256#0#44544#1631#256#0#45824#1631#256#0#47104#1631#4352#0#52480#1631#256#0#53760#1631#4352#0#59136#1631#256#0#60416#1631#4096#0#0#1632#512#0#1536#1632#256#0#2816#1632#256#0#4096#1632#256#0#5376#1632#1792#0 +
            #8192#1632#256#0#9472#1632#256#0#10752#1632#1792#0#13568#1632#256#0#14848#1632#256#0#16128#1632#1792#0#18944#1632#256#0#20224#1632#256#0#21504#1632#1792#0#24320#1632#256#0#25600#1632#256#0#26880#1632#1792#0#29696#1632#1536#0#32256#1632#1536#0#34816#1632#512#0#36352#1632#2048#0 +
            #39424#1632#256#0#40704#1632#1792#0#43520#1632#256#0#44800#1632#256#0#46080#1632#1792#0#48896#1632#256#0#50176#1632#256#0#51456#1632#1792#0#54272#1632#256#0#55552#1632#256#0#56832#1632#1792#0#59648#1632#256#0#60928#1632#256#0#62208#1632#1792#0#65024#1632#256#0#768#1633#256#0 +
            #2048#1633#1792#0#4864#1633#2304#0#8192#1633#256#0#9472#1633#256#0#10752#1633#256#0#12032#1633#256#0#13312#1633#256#0#14592#1633#512#0#16128#1633#25344#2#42496#1635#2560#0#46080#1635#3072#0#50176#1635#1024#0#52224#1635#1024#0#54272#1635#1024#0#59392#1636#1024#0#61440#1636#1024#0
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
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
          Top = 30.613139920000010000
          Width = 258.897637800000000000
          Height = 15.118120000000000000
          DataSetName = 
            #11776#1618#512#0#14336#1618#512#0#16896#1618#512#0#19456#1618#512#0#22016#1618#512#0#24576#1618#512#0#27136#1618#512#0#29696#1618#512#0#32256#1618#512#0#34816#1618#512#0#37376#1618#512#0#39936#1618#512#0#42496#1618#512#0#45056#1618#512#0#47616#1618#3072#0#51712#1618#35840#0 +
            #23040#1619#4352#0#40704#1619#22016#0#63744#1619#4608#0#3840#1620#4864#0#9728#1620#1024#0#11776#1620#768#0#13568#1620#768#0#15360#1620#768#0#17152#1620#768#0#18944#1620#768#0#20736#1620#768#0#22528#1620#768#0#24320#1620#768#0#26112#1620#768#0#27904#1620#768#0#29696#1620#768#0 +
            #31488#1620#768#0#33280#1620#3584#0#37888#1620#37376#0#10752#1621#16384#0#28160#1621#7680#0#36864#1621#37888#0#10240#1622#12032#0#23296#1622#32256#0#56576#1622#18944#0#11008#1623#57856#1#4352#1625#62720#0#2560#1626#13056#0#16640#1626#6400#0#24064#1626#8704#0#33792#1626#6400#0#41216#1626#43008#0 +
            #19712#1627#19968#0#40704#1627#40960#0#17152#1628#23808#0#41984#1628#1792#0#44800#1628#40192#0#20480#1629#9984#0#31488#1629#2816#0#35328#1629#13568#0#49920#1629#26880#0#12288#1630#9728#0#23040#1630#17408#0#41472#1630#13056#0#55552#1630#17152#0#8192#1631#22016#0#31232#1631#256#0#32512#1631#256#0 +
            #33792#1631#4608#0#39424#1631#1536#0#41984#1631#256#0#43264#1631#256#0#44544#1631#256#0#45824#1631#256#0#47104#1631#4352#0#52480#1631#256#0#53760#1631#4352#0#59136#1631#256#0#60416#1631#4096#0#0#1632#512#0#1536#1632#256#0#2816#1632#256#0#4096#1632#256#0#5376#1632#1792#0 +
            #8192#1632#256#0#9472#1632#256#0#10752#1632#1792#0#13568#1632#256#0#14848#1632#256#0#16128#1632#1792#0#18944#1632#256#0#20224#1632#256#0#21504#1632#1792#0#24320#1632#256#0#25600#1632#256#0#26880#1632#1792#0#29696#1632#1536#0#32256#1632#1536#0#34816#1632#512#0#36352#1632#2048#0 +
            #39424#1632#256#0#40704#1632#1792#0#43520#1632#256#0#44800#1632#256#0#46080#1632#1792#0#48896#1632#256#0#50176#1632#256#0#51456#1632#1792#0#54272#1632#256#0#55552#1632#256#0#56832#1632#1792#0#59648#1632#256#0#60928#1632#256#0#62208#1632#1792#0#65024#1632#256#0#768#1633#256#0 +
            #2048#1633#1792#0#4864#1633#2304#0#8192#1633#256#0#9472#1633#256#0#10752#1633#256#0#12032#1633#256#0#13312#1633#256#0#14592#1633#512#0#16128#1633#25344#2#42496#1635#2560#0#46080#1635#3072#0#50176#1635#1024#0#52224#1635#1024#0#54272#1635#1024#0#59392#1636#1024#0#61440#1636#1024#0
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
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
          Width = 258.897637800000000000
          Height = 15.118120000000000000
          DataSetName = 
            #11776#1618#512#0#14336#1618#512#0#16896#1618#512#0#19456#1618#512#0#22016#1618#512#0#24576#1618#512#0#27136#1618#512#0#29696#1618#512#0#32256#1618#512#0#34816#1618#512#0#37376#1618#512#0#39936#1618#512#0#42496#1618#512#0#45056#1618#512#0#47616#1618#3072#0#51712#1618#35840#0 +
            #23040#1619#4352#0#40704#1619#22016#0#63744#1619#4608#0#3840#1620#4864#0#9728#1620#1024#0#11776#1620#768#0#13568#1620#768#0#15360#1620#768#0#17152#1620#768#0#18944#1620#768#0#20736#1620#768#0#22528#1620#768#0#24320#1620#768#0#26112#1620#768#0#27904#1620#768#0#29696#1620#768#0 +
            #31488#1620#768#0#33280#1620#3584#0#37888#1620#37376#0#10752#1621#16384#0#28160#1621#7680#0#36864#1621#37888#0#10240#1622#12032#0#23296#1622#32256#0#56576#1622#18944#0#11008#1623#57856#1#4352#1625#62720#0#2560#1626#13056#0#16640#1626#6400#0#24064#1626#8704#0#33792#1626#6400#0#41216#1626#43008#0 +
            #19712#1627#19968#0#40704#1627#40960#0#17152#1628#23808#0#41984#1628#1792#0#44800#1628#40192#0#20480#1629#9984#0#31488#1629#2816#0#35328#1629#13568#0#49920#1629#26880#0#12288#1630#9728#0#23040#1630#17408#0#41472#1630#13056#0#55552#1630#17152#0#8192#1631#22016#0#31232#1631#256#0#32512#1631#256#0 +
            #33792#1631#4608#0#39424#1631#1536#0#41984#1631#256#0#43264#1631#256#0#44544#1631#256#0#45824#1631#256#0#47104#1631#4352#0#52480#1631#256#0#53760#1631#4352#0#59136#1631#256#0#60416#1631#4096#0#0#1632#512#0#1536#1632#256#0#2816#1632#256#0#4096#1632#256#0#5376#1632#1792#0 +
            #8192#1632#256#0#9472#1632#256#0#10752#1632#1792#0#13568#1632#256#0#14848#1632#256#0#16128#1632#1792#0#18944#1632#256#0#20224#1632#256#0#21504#1632#1792#0#24320#1632#256#0#25600#1632#256#0#26880#1632#1792#0#29696#1632#1536#0#32256#1632#1536#0#34816#1632#512#0#36352#1632#2048#0 +
            #39424#1632#256#0#40704#1632#1792#0#43520#1632#256#0#44800#1632#256#0#46080#1632#1792#0#48896#1632#256#0#50176#1632#256#0#51456#1632#1792#0#54272#1632#256#0#55552#1632#256#0#56832#1632#1792#0#59648#1632#256#0#60928#1632#256#0#62208#1632#1792#0#65024#1632#256#0#768#1633#256#0 +
            #2048#1633#1792#0#4864#1633#2304#0#8192#1633#256#0#9472#1633#256#0#10752#1633#256#0#12032#1633#256#0#13312#1633#256#0#14592#1633#512#0#16128#1633#25344#2#42496#1635#2560#0#46080#1635#3072#0#50176#1635#1024#0#52224#1635#1024#0#54272#1635#1024#0#59392#1636#1024#0#61440#1636#1024#0
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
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
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 15.874015748031500000
        Top = 362.834880000000000000
        Width = 260.787570000000000000
        Condition = 'frxDBDatasetRECIBO_ITENS."VDR_RSOCIAL_NOME"'
        object frxDBDatasetRECIBO_ITENSVDR_RSOCIAL_NOME: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Width = 257.008040000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRECIBO_ITENS
          DataSetName = 'frxDBDatasetRECIBO_ITENS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          Memo.UTF8W = (
            'VEND.: [frxDBDatasetRECIBO_ITENS."VDR_RSOCIAL_NOME"]')
          ParentFont = False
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
      'REC_TIPO=REC_TIPO'
      'VDR_RSOCIAL_NOME=VDR_RSOCIAL_NOME'
      'REC_DT_EMISSAO=REC_DT_EMISSAO'
      'REC_DT_VENCIMENTO=REC_DT_VENCIMENTO')
    DataSet = fdqryItensReciboPagamento
    BCDToCurrency = False
    DataSetOptions = []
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
    DataSetOptions = []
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
    Left = 896
    Top = 236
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
    Left = 896
    Top = 292
  end
  object frxdbdtstRECIBO_RESTO: TfrxDBDataset
    UserName = 'frxDBDatasetRECIBO_RESTO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'VALOR_ABERTO=VALOR_ABERTO')
    DataSet = fdqryValorAbertoCliente
    BCDToCurrency = False
    DataSetOptions = []
    Left = 1056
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
      '    tb_recebimento.rec_dt_emissao,'
      '    tb_recebimento.rec_dt_vencimento,'
      '    tb_recebimento.rec_valor,'
      '    tb_recebimento.rec_tipo,'
      '    tb_vendedor.vdr_rsocial_nome'
      'from tb_bordero_recebimento_item'
      
        '   left outer join tb_bordero_recebimento on (tb_bordero_recebim' +
        'ento_item.bri_empresa = tb_bordero_recebimento.bdr_empresa) and ' +
        '(tb_bordero_recebimento_item.bri_bordero_recebimento = tb_border' +
        'o_recebimento.bdr_id)'
      
        '   left outer join tb_recebimento on (tb_bordero_recebimento_ite' +
        'm.bri_recebimento = tb_recebimento.rec_id) and (tb_bordero_receb' +
        'imento_item.bri_empresa = tb_recebimento.rec_empresa)'
      
        '   left outer join tb_vendedor on (tb_recebimento.rec_empresa = ' +
        'tb_recebimento.rec_empresa) and (tb_recebimento.rec_vendedor = t' +
        'b_vendedor.vdr_id)'
      'where '
      '   ('
      '      (tb_bordero_recebimento.bdr_empresa = :bdr_empresa)'
      '   and '
      '      (tb_bordero_recebimento.bdr_id = :bdr_id)'
      '   )'
      ''
      
        'order by tb_vendedor.vdr_rsocial_nome, tb_bordero_recebimento_it' +
        'em.bri_bordero_recebimento')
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
    object fdqryItensReciboPagamentoVDR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryItensReciboPagamentoREC_DT_EMISSAO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryItensReciboPagamentoREC_DT_VENCIMENTO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object frxRestantePgto: TfrxReport
    Version = '2022.1.3'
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
      Frame.Typ = []
      EndlessHeight = True
      MirrorMode = []
      ResetPageNumbers = True
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 362.440940000000000000
        Top = 18.897650000000000000
        Width = 275.905690000000000000
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 220.049718420000000000
          Width = 145.511730470000000000
          Height = 17.480210000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'COM VENCIMENTO NO DIA')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 192.947368420000000000
          Width = 270.236220470000000000
          Height = 28.818800000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '          RECONHECO A DIVIDA REPRESENTADA '
            'PELA DCTO DE NUMERO')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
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
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 3.307050000000000000
          Width = 270.236220470000000000
          Height = 18.897650000000000000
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
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 22.412313160000000000
          Width = 270.236220470000000000
          Height = 16.170751580000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'NUMERO: [vNumeroDcto]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 39.201786840000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDataDcto]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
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
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 80.359681580000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'CLIENTE: [vNomeCliente]')
          ParentFont = False
          WordBreak = True
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 95.563682100000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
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
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 110.353155790000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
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
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 125.195261050000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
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
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 140.412313160000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'CNPJ/CPF: [vCnpjCpf]')
          ParentFont = False
          WordBreak = True
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 155.938628950000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'I.E./C.I.: [vIECI]')
          ParentFont = False
          WordBreak = True
        end
        object frxDBDatasetParcelasREC_DOCUMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 134.732200470000000000
          Top = 204.944455260000000000
          Width = 128.504020000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[vNumeroDcto]')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 279.049718420000000000
          Width = 270.236220470000000000
          Height = 79.519285260000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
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
          AllowVectorExport = True
          Left = 143.732200470000000000
          Top = 218.523402630000000000
          Width = 128.504020000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[vVctoDcto]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 234.207613160000000000
          Width = 126.614080470000000000
          Height = 17.480210000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'NO VALOR A PRAZO DE')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          Memo.UTF8W = (
            'R$[vValorDcto]')
          ParentFont = False
        end
      end
    end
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
  object frxItensComprados: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 45394.563905879630000000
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
    Left = 1056
    Top = 341
    Datasets = <
      item
        DataSet = frxdbdtstITENS_COMPRADOS
        DataSetName = 'frxDBDatasetITENS_COMPRADOS'
      end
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
    object ImpressaoTicketReciboItensA4: TfrxReportPage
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
        Height = 139.842519685039000000
        Top = 18.897650000000000000
        Width = 755.905999999999900000
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Top = 78.842609999999990000
          Width = 1046.929810000000000000
          Height = 60.472431180000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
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
            'Listagem Border'#244' de Recebimento')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 37.015770000000000000
          Width = 389.291590000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 1.716760000000000000
          Top = 61.031540000000010000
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
            'Emiss'#227'o: [Date] [Time]     P'#225'gina: [Page]')
          ParentFont = False
          VAlign = vaBottom
          Formats = <
            item
            end
            item
            end
            item
            end>
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 390.850637800000000000
          Top = 3.779530000000001000
          Width = 355.275588110000000000
          Height = 71.811057800000000000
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
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 1.716760000000000000
          Top = 79.929190000000010000
          Width = 222.992270000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Dt. Emiss'#227'o: [frxDBDatasetREL_BORDERO_REC."BDR_DT_EMISSAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 1.716760000000000000
          Top = 98.929190000000010000
          Width = 222.992270000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Status: [frxDBDatasetREL_BORDERO_REC."BRD_STATUS"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 1.716760000000000000
          Top = 117.606370000000000000
          Width = 744.567410000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            
              'Cliente: [frxDBDatasetREL_BORDERO_REC."BDR_CLIENTE"] - [frxDBDat' +
              'asetREL_BORDERO_REC."CLI_RSOCIAL_NOME"]')
          ParentFont = False
          WordWrap = False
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
        Height = 18.897637800000000000
        Top = 298.582870000000000000
        Width = 755.905999999999900000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstREL_BORDERO_REC_ITEM
        DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.905999999999900000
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
          Top = 1.889763779527584000
          Width = 60.472409210000100000
          Height = 15.118120000000000000
          DataField = 'BRI_RECEBIMENTO'
          DataSet = frxdbdtstREL_BORDERO_REC_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_ITEM."BRI_RECEBIMENTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDatasetREL_BORDERO_PAG_ITEMPAG_TIPO: TfrxMemoView
          AllowVectorExport = True
          Left = 64.385900000000000000
          Top = 1.889763779527584000
          Width = 26.456656300000000000
          Height = 15.118120000000000000
          DataField = 'REC_TIPO'
          DataSet = frxdbdtstREL_BORDERO_REC_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_ITEM."REC_TIPO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDatasetREL_BORDERO_PAG_ITEMPAG_DOCUMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 92.756030000000000000
          Top = 1.889763779527584000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DataField = 'REC_DOCUMENTO'
          DataSet = frxdbdtstREL_BORDERO_REC_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_ITEM."REC_DOCUMENTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDatasetREL_BORDERO_PAG_ITEMPAG_DT_EMISSAO: TfrxMemoView
          AllowVectorExport = True
          Left = 170.055350000000000000
          Top = 1.889763779527584000
          Width = 60.472426300000000000
          Height = 15.118120000000000000
          DataField = 'REC_DT_EMISSAO'
          DataSet = frxdbdtstREL_BORDERO_REC_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_ITEM."REC_DT_EMISSAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDatasetREL_BORDERO_PAG_ITEMPAG_DT_VENCIMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 232.984540000000000000
          Top = 1.889763780000010000
          Width = 60.472440940000000000
          Height = 15.118120000000000000
          DataField = 'REC_DT_VENCIMENTO'
          DataSet = frxdbdtstREL_BORDERO_REC_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_ITEM."REC_DT_VENCIMENTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDatasetREL_BORDERO_PAG_ITEMVALOR_DOCUMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 294.913730000000000000
          Top = 1.889763780000010000
          Width = 86.929190000000000000
          Height = 15.118120000000000000
          DataField = 'BRI_VALOR_RECEBIDO'
          DataSet = frxdbdtstREL_BORDERO_REC_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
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
            '[frxDBDatasetREL_BORDERO_REC_ITEM."BRI_VALOR_RECEBIDO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 383.740570000000000000
          Top = 1.889763780000010000
          Width = 370.393940000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_BORDERO_REC_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetREL_BORDERO_REC_ITEM."REC_CLIENTE"] - [frxDBDataset' +
              'REL_BORDERO_REC_ITEM."CLI_RSOCIAL_NOME"]')
          ParentFont = False
          WordWrap = False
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
        Height = 55.354360000000000000
        Top = 219.212740000000000000
        Width = 755.905999999999900000
        Condition = '<frxDBDatasetREL_BORDERO_REC_ITEM."BRI_EMPRESA">'
        object Memo25: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.905999999999900000
          Height = 55.354360000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          ParentFont = False
          VAlign = vaCenter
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
            'Recebimentos')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 1.716760000000000000
          Top = 36.456709999999990000
          Width = 60.472480000000100000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_REC_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'C'#243'd Rec')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 64.385900000000000000
          Top = 36.456709999999990000
          Width = 26.456710000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_REC_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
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
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 92.756030000000000000
          Top = 36.456709999999990000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_REC_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'N'#186' Dcto')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 170.055350000000000000
          Top = 36.456709999999990000
          Width = 60.472426300000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_REC_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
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
          AllowVectorExport = True
          Left = 232.984540000000000000
          Top = 36.456709999999990000
          Width = 60.472440940000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_REC_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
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
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 294.913730000000000000
          Top = 36.456709999999990000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_REC_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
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
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 383.740570000000000000
          Top = 36.456709999999990000
          Width = 370.393940000000000000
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
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 340.157700000000000000
        Width = 755.905999999999900000
        object Memo30: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.905999999999900000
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
          Left = 95.165430000000000000
          Top = 3.000000000000000000
          Width = 64.252010000000000000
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
          Left = 162.692896300000000000
          Top = 3.000000000000000000
          Width = 117.165430000000000000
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
          Left = 279.795675910000000000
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
            
              '[SUM(<frxDBDatasetREL_BORDERO_REC_ITEM."BRI_VALOR_RECEBIDO">,Mas' +
              'terData1)]')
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
        Top = 385.512060000000000000
        Width = 755.905999999999900000
        Condition = '<frxDBDatasetREL_BORDERO_REC_CHEQUE."CHR_EMPRESA">'
        object Memo46: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.905999999999900000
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
          Width = 755.905511811024000000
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
          Top = 36.283464569999980000
          Width = 56.692879210000000000
          Height = 18.897637800000000000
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
          Top = 36.283464569999980000
          Width = 60.472426300000000000
          Height = 18.897637800000000000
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
          Top = 36.283464569999980000
          Width = 98.267716540000000000
          Height = 18.897637800000000000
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
          Left = 223.055350000000000000
          Top = 36.283464569999980000
          Width = 60.472440940000000000
          Height = 18.897637800000000000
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
          Left = 285.504020000000000000
          Top = 36.283464569999980000
          Width = 60.472440940000000000
          Height = 18.897637800000000000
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
          Left = 347.590910000000000000
          Top = 36.283464569999980000
          Width = 83.149603860000000000
          Height = 18.897637800000000000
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
          Left = 432.614410000000000000
          Top = 36.283464569999980000
          Width = 117.165430000000000000
          Height = 18.897637800000000000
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
          Left = 551.906000000000000000
          Top = 36.283464569999980000
          Width = 202.204724409449000000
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
        Height = 18.897637795275600000
        Top = 468.661720000000000000
        Width = 755.905999999999900000
        OnBeforePrint = 'MasterData3OnBeforePrint'
        DataSet = frxdbdtstREL_BORDERO_REC_CHEQUE
        DataSetName = 'frxDBDatasetREL_BORDERO_REC_CHEQUE'
        RowCount = 0
        object mmoLinha3: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.905999999999900000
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
        object Memo57: TfrxMemoView
          AllowVectorExport = True
          Left = 1.716760000000000000
          Top = 1.889763779527584000
          Width = 56.692879210000000000
          Height = 15.118110240000000000
          DataField = 'CHR_STATUS'
          DataSet = frxdbdtstREL_BORDERO_REC_CHEQUE
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_CHEQUE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_CHEQUE."CHR_STATUS"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo58: TfrxMemoView
          AllowVectorExport = True
          Left = 60.385900000000000000
          Top = 1.889763779527584000
          Width = 60.472426300000000000
          Height = 15.118110240000000000
          DataField = 'CHR_NUMERO_CHEQUE'
          DataSet = frxdbdtstREL_BORDERO_REC_CHEQUE
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_CHEQUE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_CHEQUE."CHR_NUMERO_CHEQUE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo59: TfrxMemoView
          AllowVectorExport = True
          Left = 122.756030000000000000
          Top = 1.889763780000010000
          Width = 98.267716540000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_BORDERO_REC_CHEQUE
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_CHEQUE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetREL_BORDERO_REC_CHEQUE."CHR_NUMERO_AGENCIA"] / [frx' +
              'DBDatasetREL_BORDERO_REC_CHEQUE."CHR_NUMERO_CONTA"] ')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo61: TfrxMemoView
          AllowVectorExport = True
          Left = 223.055350000000000000
          Top = 1.889763780000010000
          Width = 60.472440940000000000
          Height = 15.118110240000000000
          DataField = 'CHR_DT_EMISSAO'
          DataSet = frxdbdtstREL_BORDERO_REC_CHEQUE
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_CHEQUE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_CHEQUE."CHR_DT_EMISSAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo62: TfrxMemoView
          AllowVectorExport = True
          Left = 285.504020000000000000
          Top = 1.889763780000010000
          Width = 60.472440940000000000
          Height = 15.118110240000000000
          DataField = 'CHR_DT_VENCIMENTO'
          DataSet = frxdbdtstREL_BORDERO_REC_CHEQUE
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_CHEQUE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_CHEQUE."CHR_DT_VENCIMENTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo63: TfrxMemoView
          AllowVectorExport = True
          Left = 347.590910000000000000
          Top = 1.889763780000010000
          Width = 83.149603860000000000
          Height = 15.118110240000000000
          DataField = 'CHR_VALOR_CHEQUE'
          DataSet = frxdbdtstREL_BORDERO_REC_CHEQUE
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_CHEQUE'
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
            '[frxDBDatasetREL_BORDERO_REC_CHEQUE."CHR_VALOR_CHEQUE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo64: TfrxMemoView
          AllowVectorExport = True
          Left = 432.614410000000000000
          Top = 1.889763779527584000
          Width = 117.165329920000000000
          Height = 15.118110240000000000
          DataField = 'BCO_NOME_BANCO'
          DataSet = frxdbdtstREL_BORDERO_REC_CHEQUE
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_CHEQUE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_CHEQUE."BCO_NOME_BANCO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDatasetREL_BORDERO_PAG_CHEQUECHR_CLIENTE: TfrxMemoView
          AllowVectorExport = True
          Left = 551.906000000000000000
          Top = 1.889763779527584000
          Width = 202.204724410000000000
          Height = 15.118110240000000000
          DataField = 'EMT_RSOCIAL_NOME'
          DataSet = frxdbdtstREL_BORDERO_REC_CHEQUE
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_CHEQUE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_CHEQUE."EMT_RSOCIAL_NOME"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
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
        Top = 510.236550000000000000
        Width = 755.905999999999900000
        object Memo65: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.905999999999900000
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
          Top = 3.000000000000057000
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
          Top = 3.000000000000057000
          Width = 71.811070000000000000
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
          Left = 169.692896300000000000
          Top = 3.000000000000057000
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
          Left = 324.693272210000000000
          Top = 3.000000000000057000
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
            
              '[SUM(<frxDBDatasetREL_BORDERO_REC_CHEQUE."CHR_VALOR_CHEQUE">,Mas' +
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
        Top = 593.386210000000000000
        Width = 755.905999999999900000
        object frxDBDatasetREL_BORDERO_PAGBDP_VALOR_TOTAL_PAGAR: TfrxMemoView
          AllowVectorExport = True
          Left = 0.716760000000000000
          Top = 55.692950000000000000
          Width = 75.590551181102400000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_REC
          DataSetName = 'frxDBDatasetREL_BORDERO_REC'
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
          VAlign = vaCenter
        end
        object Memo75: TfrxMemoView
          AllowVectorExport = True
          Left = 0.716760000000000000
          Top = 36.795300000000000000
          Width = 75.590551181102400000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Tot Receber')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo76: TfrxMemoView
          AllowVectorExport = True
          Left = 76.346630000000000000
          Top = 36.795300000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Vlr Dinheiro')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo77: TfrxMemoView
          AllowVectorExport = True
          Left = 302.346630000000000000
          Top = 36.795300000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Vlr Cart'#227'o')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo78: TfrxMemoView
          AllowVectorExport = True
          Left = 76.346630000000000000
          Top = 55.692950000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_REC
          DataSetName = 'frxDBDatasetREL_BORDERO_REC'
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
          VAlign = vaCenter
        end
        object Memo79: TfrxMemoView
          AllowVectorExport = True
          Left = 302.346630000000000000
          Top = 55.692950000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_REC
          DataSetName = 'frxDBDatasetREL_BORDERO_REC'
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
          VAlign = vaCenter
        end
        object Memo80: TfrxMemoView
          AllowVectorExport = True
          Left = 378.260050000000000000
          Top = 55.692950000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_REC
          DataSetName = 'frxDBDatasetREL_BORDERO_REC'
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
          VAlign = vaCenter
        end
        object Memo81: TfrxMemoView
          AllowVectorExport = True
          Left = 378.260050000000000000
          Top = 36.795300000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Vlr Cheque')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo82: TfrxMemoView
          AllowVectorExport = True
          Left = 454.307360000000000000
          Top = 36.795300000000000000
          Width = 75.590551180000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Vlr Juros')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo83: TfrxMemoView
          AllowVectorExport = True
          Left = 530.236550000000000000
          Top = 36.795300000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Vlr Cr'#233'dito')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo84: TfrxMemoView
          AllowVectorExport = True
          Left = 454.307360000000000000
          Top = 55.692950000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_REC
          DataSetName = 'frxDBDatasetREL_BORDERO_REC'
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
          VAlign = vaCenter
        end
        object Memo85: TfrxMemoView
          AllowVectorExport = True
          Left = 530.236550000000000000
          Top = 55.692950000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_REC
          DataSetName = 'frxDBDatasetREL_BORDERO_REC'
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
          VAlign = vaCenter
        end
        object Memo86: TfrxMemoView
          AllowVectorExport = True
          Left = 605.739979290000000000
          Top = 55.692950000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_REC
          DataSetName = 'frxDBDatasetREL_BORDERO_REC'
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
            
              '[SUM(<frxDBDatasetREL_BORDERO_REC_ITEM."BRI_VALOR_RECEBIDO">,Mas' +
              'terData1)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo87: TfrxMemoView
          AllowVectorExport = True
          Left = 605.739979290000000000
          Top = 36.795300000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Tot Recebido')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmTituloDif: TfrxMemoView
          AllowVectorExport = True
          Left = 681.402062990000000000
          Top = 36.795300000000000000
          Width = 75.590551180000000000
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
          Left = 681.402062990000000000
          Top = 55.692950000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_REC
          DataSetName = 'frxDBDatasetREL_BORDERO_REC'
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
            
              '[<frxDBDatasetREL_BORDERO_REC."BDR_VALOR_RECEBIDO_TOTAL">-<frxDB' +
              'DatasetREL_BORDERO_REC."BDR_VALOR_RECEBIMENTO">]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo73: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Width = 755.905999999999900000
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
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 151.858380000000000000
          Top = 36.795300000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Vlr PIX')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 151.858380000000000000
          Top = 55.692950000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_REC
          DataSetName = 'frxDBDatasetREL_BORDERO_REC'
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
            '[frxDBDatasetREL_BORDERO_REC."BDR_VALOR_PIX"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 226.551330000000000000
          Top = 36.795300000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Vlr TED')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 226.551330000000000000
          Top = 55.692950000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_REC
          DataSetName = 'frxDBDatasetREL_BORDERO_REC'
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
            '[frxDBDatasetREL_BORDERO_REC."BDR_VALOR_TED"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object Subreport1: TfrxSubreport
        AllowVectorExport = True
        Left = 18.897650000000000000
        Top = 733.228820000000000000
        Width = 94.488249999999990000
        Height = 18.897650000000000000
        Page = frxItensComprados.Page1
      end
    end
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 256
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object PageHeader2: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 45.354360000000000000
        Top = 18.897650000000000000
        Width = 755.905999999999900000
      end
      object MasterData2: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 124.724490000000000000
        Width = 755.905999999999900000
        DataSet = frxdbdtstITENS_COMPRADOS
        DataSetName = 'frxDBDatasetITENS_COMPRADOS'
        RowCount = 0
        object frxDBDatasetITENS_COMPRADOSSEQUENCIA: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataField = 'SEQUENCIA'
          DataSet = frxdbdtstITENS_COMPRADOS
          DataSetName = 'frxDBDatasetITENS_COMPRADOS'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetITENS_COMPRADOS."SEQUENCIA"]')
        end
        object frxDBDatasetITENS_COMPRADOSCODIGO: TfrxMemoView
          AllowVectorExport = True
          Left = 86.929190000000010000
          Top = 3.779529999999994000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataField = 'CODIGO'
          DataSet = frxdbdtstITENS_COMPRADOS
          DataSetName = 'frxDBDatasetITENS_COMPRADOS'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetITENS_COMPRADOS."CODIGO"]')
        end
        object frxDBDatasetITENS_COMPRADOSDESCRICAO: TfrxMemoView
          AllowVectorExport = True
          Left = 170.078850000000000000
          Top = 3.779529999999994000
          Width = 400.630180000000000000
          Height = 18.897650000000000000
          DataField = 'DESCRICAO'
          DataSet = frxdbdtstITENS_COMPRADOS
          DataSetName = 'frxDBDatasetITENS_COMPRADOS'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetITENS_COMPRADOS."DESCRICAO"]')
        end
        object frxDBDatasetITENS_COMPRADOSQUANTIDADE: TfrxMemoView
          AllowVectorExport = True
          Left = 574.488560000000000000
          Top = 3.779529999999994000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataField = 'QUANTIDADE'
          DataSet = frxdbdtstITENS_COMPRADOS
          DataSetName = 'frxDBDatasetITENS_COMPRADOS'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetITENS_COMPRADOS."QUANTIDADE"]')
        end
      end
    end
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
    DataSetOptions = []
    Left = 1056
    Top = 236
  end
  object fdqryTB_ECF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoRecebimento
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
      'BDR_VALOR_PIX=BDR_VALOR_PIX'
      'BDR_VALOR_TED=BDR_VALOR_TED')
    DataSet = fdqryREL_BORDERO_REC
    BCDToCurrency = False
    DataSetOptions = []
    Left = 656
    Top = 280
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
      'REC_TIPO=REC_TIPO'
      'REC_STATUS=REC_STATUS'
      'REC_DOCUMENTO=REC_DOCUMENTO'
      'REC_DT_EMISSAO=REC_DT_EMISSAO'
      'REC_DT_VENCIMENTO=REC_DT_VENCIMENTO'
      'REC_VALOR=REC_VALOR'
      'REC_CLIENTE=REC_CLIENTE'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'REC_ID_ORIGEM=REC_ID_ORIGEM')
    DataSet = fdqryREL_BORDERO_REC_ITEM
    BCDToCurrency = False
    DataSetOptions = []
    Left = 656
    Top = 327
  end
  object frxdbdtstREL_BORDERO_REC_CHEQUE: TfrxDBDataset
    UserName = 'frxDBDatasetREL_BORDERO_REC_CHEQUE'
    CloseDataSource = False
    FieldAliases.Strings = (
      'CHR_EMPRESA=CHR_EMPRESA'
      'CHR_ID=CHR_ID'
      'CHR_STATUS=CHR_STATUS'
      'CHR_SITUACAO=CHR_SITUACAO'
      'CHR_SITUACAO_1=CHR_SITUACAO_1'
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
      'EMT_RSOCIAL_NOME=EMT_RSOCIAL_NOME')
    DataSet = fdqryREL_BORDERO_REC_CHEQUE
    BCDToCurrency = False
    DataSetOptions = []
    Left = 656
    Top = 374
  end
  object frxrprtREL_BORDERO_REC: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 44875.633194282410000000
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
    Left = 656
    Top = 423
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
    object RelListagemBorderoRecebimento: TfrxReportPage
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
        Height = 139.842519685039000000
        Top = 18.897650000000000000
        Width = 755.905999999999900000
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Top = 78.842609999999990000
          Width = 1046.929810000000000000
          Height = 60.472431180000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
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
            'Listagem Border'#244' de Recebimento')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 37.015770000000000000
          Width = 389.291590000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 1.716760000000000000
          Top = 61.031540000000010000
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
            'Emiss'#227'o: [Date] [Time]     P'#225'gina: [Page]')
          ParentFont = False
          VAlign = vaBottom
          Formats = <
            item
            end
            item
            end
            item
            end>
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 390.850637800000000000
          Top = 3.779530000000001000
          Width = 355.275588110000000000
          Height = 71.811057800000000000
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
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 1.716760000000000000
          Top = 79.929190000000010000
          Width = 222.992270000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Dt. Emiss'#227'o: [frxDBDatasetREL_BORDERO_REC."BDR_DT_EMISSAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 1.716760000000000000
          Top = 98.929190000000010000
          Width = 222.992270000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Status: [frxDBDatasetREL_BORDERO_REC."BRD_STATUS"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 1.716760000000000000
          Top = 117.606370000000000000
          Width = 744.567410000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            
              'Cliente: [frxDBDatasetREL_BORDERO_REC."BDR_CLIENTE"] - [frxDBDat' +
              'asetREL_BORDERO_REC."CLI_RSOCIAL_NOME"]')
          ParentFont = False
          WordWrap = False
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
        Height = 18.897637800000000000
        Top = 298.582870000000000000
        Width = 755.905999999999900000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstREL_BORDERO_REC_ITEM
        DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.905999999999900000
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
          Top = 1.889763779527584000
          Width = 60.472409210000100000
          Height = 15.118120000000000000
          DataField = 'BRI_RECEBIMENTO'
          DataSet = frxdbdtstREL_BORDERO_REC_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_ITEM."BRI_RECEBIMENTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDatasetREL_BORDERO_PAG_ITEMPAG_TIPO: TfrxMemoView
          AllowVectorExport = True
          Left = 64.385900000000000000
          Top = 1.889763779527584000
          Width = 26.456656300000000000
          Height = 15.118120000000000000
          DataField = 'REC_TIPO'
          DataSet = frxdbdtstREL_BORDERO_REC_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_ITEM."REC_TIPO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDatasetREL_BORDERO_PAG_ITEMPAG_DOCUMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 92.756030000000000000
          Top = 1.889763779527584000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DataField = 'REC_DOCUMENTO'
          DataSet = frxdbdtstREL_BORDERO_REC_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_ITEM."REC_DOCUMENTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDatasetREL_BORDERO_PAG_ITEMPAG_DT_EMISSAO: TfrxMemoView
          AllowVectorExport = True
          Left = 170.055350000000000000
          Top = 1.889763779527584000
          Width = 60.472426300000000000
          Height = 15.118120000000000000
          DataField = 'REC_DT_EMISSAO'
          DataSet = frxdbdtstREL_BORDERO_REC_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_ITEM."REC_DT_EMISSAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDatasetREL_BORDERO_PAG_ITEMPAG_DT_VENCIMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 232.984540000000000000
          Top = 1.889763780000010000
          Width = 60.472440940000000000
          Height = 15.118120000000000000
          DataField = 'REC_DT_VENCIMENTO'
          DataSet = frxdbdtstREL_BORDERO_REC_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_ITEM."REC_DT_VENCIMENTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDatasetREL_BORDERO_PAG_ITEMVALOR_DOCUMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 294.913730000000000000
          Top = 1.889763780000010000
          Width = 86.929190000000000000
          Height = 15.118120000000000000
          DataField = 'BRI_VALOR_RECEBIDO'
          DataSet = frxdbdtstREL_BORDERO_REC_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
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
            '[frxDBDatasetREL_BORDERO_REC_ITEM."BRI_VALOR_RECEBIDO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 383.740570000000000000
          Top = 1.889763780000010000
          Width = 370.393940000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_BORDERO_REC_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetREL_BORDERO_REC_ITEM."REC_CLIENTE"] - [frxDBDataset' +
              'REL_BORDERO_REC_ITEM."CLI_RSOCIAL_NOME"]')
          ParentFont = False
          WordWrap = False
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
        Height = 55.354360000000000000
        Top = 219.212740000000000000
        Width = 755.905999999999900000
        Condition = '<frxDBDatasetREL_BORDERO_REC_ITEM."BRI_EMPRESA">'
        object Memo25: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.905999999999900000
          Height = 55.354360000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          ParentFont = False
          VAlign = vaCenter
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
            'Recebimentos')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 1.716760000000000000
          Top = 36.456709999999990000
          Width = 60.472480000000100000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_REC_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'C'#243'd Rec')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 64.385900000000000000
          Top = 36.456709999999990000
          Width = 26.456710000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_REC_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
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
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 92.756030000000000000
          Top = 36.456709999999990000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_REC_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'N'#186' Dcto')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 170.055350000000000000
          Top = 36.456709999999990000
          Width = 60.472426300000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_REC_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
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
          AllowVectorExport = True
          Left = 232.984540000000000000
          Top = 36.456709999999990000
          Width = 60.472440940000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_REC_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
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
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 294.913730000000000000
          Top = 36.456709999999990000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_REC_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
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
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 383.740570000000000000
          Top = 36.456709999999990000
          Width = 370.393940000000000000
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
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 340.157700000000000000
        Width = 755.905999999999900000
        object Memo30: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.905999999999900000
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
          Left = 95.165430000000000000
          Top = 3.000000000000000000
          Width = 64.252010000000000000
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
          Left = 162.692896300000000000
          Top = 3.000000000000000000
          Width = 117.165430000000000000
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
          Left = 279.795675910000000000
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
            
              '[SUM(<frxDBDatasetREL_BORDERO_REC_ITEM."BRI_VALOR_RECEBIDO">,Mas' +
              'terData1)]')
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
        Top = 385.512060000000000000
        Width = 755.905999999999900000
        Condition = '<frxDBDatasetREL_BORDERO_REC_CHEQUE."CHR_EMPRESA">'
        object Memo46: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.905999999999900000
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
          Width = 755.905511811024000000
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
          Top = 36.283464569999980000
          Width = 56.692879210000000000
          Height = 18.897637800000000000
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
          Top = 36.283464569999980000
          Width = 60.472426300000000000
          Height = 18.897637800000000000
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
          Top = 36.283464569999980000
          Width = 98.267716540000000000
          Height = 18.897637800000000000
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
          Left = 223.055350000000000000
          Top = 36.283464569999980000
          Width = 60.472440940000000000
          Height = 18.897637800000000000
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
          Left = 285.504020000000000000
          Top = 36.283464569999980000
          Width = 60.472440940000000000
          Height = 18.897637800000000000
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
          Left = 347.590910000000000000
          Top = 36.283464569999980000
          Width = 83.149603860000000000
          Height = 18.897637800000000000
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
          Left = 432.614410000000000000
          Top = 36.283464569999980000
          Width = 117.165430000000000000
          Height = 18.897637800000000000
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
          Left = 551.906000000000000000
          Top = 36.283464569999980000
          Width = 202.204724409449000000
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
        Height = 18.897637795275600000
        Top = 468.661720000000000000
        Width = 755.905999999999900000
        OnBeforePrint = 'MasterData3OnBeforePrint'
        DataSet = frxdbdtstREL_BORDERO_REC_CHEQUE
        DataSetName = 'frxDBDatasetREL_BORDERO_REC_CHEQUE'
        RowCount = 0
        object mmoLinha3: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.905999999999900000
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
        object Memo57: TfrxMemoView
          AllowVectorExport = True
          Left = 1.716760000000000000
          Top = 1.889763779527584000
          Width = 56.692879210000000000
          Height = 15.118110240000000000
          DataField = 'CHR_STATUS'
          DataSet = frxdbdtstREL_BORDERO_REC_CHEQUE
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_CHEQUE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_CHEQUE."CHR_STATUS"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo58: TfrxMemoView
          AllowVectorExport = True
          Left = 60.385900000000000000
          Top = 1.889763779527584000
          Width = 60.472426300000000000
          Height = 15.118110240000000000
          DataField = 'CHR_NUMERO_CHEQUE'
          DataSet = frxdbdtstREL_BORDERO_REC_CHEQUE
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_CHEQUE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_CHEQUE."CHR_NUMERO_CHEQUE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo59: TfrxMemoView
          AllowVectorExport = True
          Left = 122.756030000000000000
          Top = 1.889763780000010000
          Width = 98.267716540000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_BORDERO_REC_CHEQUE
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_CHEQUE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetREL_BORDERO_REC_CHEQUE."CHR_NUMERO_AGENCIA"] / [frx' +
              'DBDatasetREL_BORDERO_REC_CHEQUE."CHR_NUMERO_CONTA"] ')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo61: TfrxMemoView
          AllowVectorExport = True
          Left = 223.055350000000000000
          Top = 1.889763780000010000
          Width = 60.472440940000000000
          Height = 15.118110240000000000
          DataField = 'CHR_DT_EMISSAO'
          DataSet = frxdbdtstREL_BORDERO_REC_CHEQUE
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_CHEQUE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_CHEQUE."CHR_DT_EMISSAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo62: TfrxMemoView
          AllowVectorExport = True
          Left = 285.504020000000000000
          Top = 1.889763780000010000
          Width = 60.472440940000000000
          Height = 15.118110240000000000
          DataField = 'CHR_DT_VENCIMENTO'
          DataSet = frxdbdtstREL_BORDERO_REC_CHEQUE
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_CHEQUE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_CHEQUE."CHR_DT_VENCIMENTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo63: TfrxMemoView
          AllowVectorExport = True
          Left = 347.590910000000000000
          Top = 1.889763780000010000
          Width = 83.149603860000000000
          Height = 15.118110240000000000
          DataField = 'CHR_VALOR_CHEQUE'
          DataSet = frxdbdtstREL_BORDERO_REC_CHEQUE
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_CHEQUE'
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
            '[frxDBDatasetREL_BORDERO_REC_CHEQUE."CHR_VALOR_CHEQUE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo64: TfrxMemoView
          AllowVectorExport = True
          Left = 432.614410000000000000
          Top = 1.889763779527584000
          Width = 117.165329920000000000
          Height = 15.118110240000000000
          DataField = 'BCO_NOME_BANCO'
          DataSet = frxdbdtstREL_BORDERO_REC_CHEQUE
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_CHEQUE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_CHEQUE."BCO_NOME_BANCO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDatasetREL_BORDERO_PAG_CHEQUECHR_CLIENTE: TfrxMemoView
          AllowVectorExport = True
          Left = 551.906000000000000000
          Top = 1.889763779527584000
          Width = 202.204724410000000000
          Height = 15.118110240000000000
          DataField = 'EMT_RSOCIAL_NOME'
          DataSet = frxdbdtstREL_BORDERO_REC_CHEQUE
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_CHEQUE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_BORDERO_REC_CHEQUE."EMT_RSOCIAL_NOME"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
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
        Top = 510.236550000000000000
        Width = 755.905999999999900000
        object Memo65: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.905999999999900000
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
          Top = 3.000000000000057000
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
          Top = 3.000000000000057000
          Width = 71.811070000000000000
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
          Left = 169.692896300000000000
          Top = 3.000000000000057000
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
          Left = 324.693272210000000000
          Top = 3.000000000000057000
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
            
              '[SUM(<frxDBDatasetREL_BORDERO_REC_CHEQUE."CHR_VALOR_CHEQUE">,Mas' +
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
        Top = 593.386210000000000000
        Width = 755.905999999999900000
        object frxDBDatasetREL_BORDERO_PAGBDP_VALOR_TOTAL_PAGAR: TfrxMemoView
          AllowVectorExport = True
          Left = 0.716760000000000000
          Top = 55.692950000000000000
          Width = 75.590551181102400000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_REC
          DataSetName = 'frxDBDatasetREL_BORDERO_REC'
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
          VAlign = vaCenter
        end
        object Memo75: TfrxMemoView
          AllowVectorExport = True
          Left = 0.716760000000000000
          Top = 36.795300000000000000
          Width = 75.590551181102400000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Tot Receber')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo76: TfrxMemoView
          AllowVectorExport = True
          Left = 76.346630000000000000
          Top = 36.795300000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Vlr Dinheiro')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo77: TfrxMemoView
          AllowVectorExport = True
          Left = 302.346630000000000000
          Top = 36.795300000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Vlr Cart'#227'o')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo78: TfrxMemoView
          AllowVectorExport = True
          Left = 76.346630000000000000
          Top = 55.692950000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_REC
          DataSetName = 'frxDBDatasetREL_BORDERO_REC'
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
          VAlign = vaCenter
        end
        object Memo79: TfrxMemoView
          AllowVectorExport = True
          Left = 302.346630000000000000
          Top = 55.692950000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_REC
          DataSetName = 'frxDBDatasetREL_BORDERO_REC'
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
          VAlign = vaCenter
        end
        object Memo80: TfrxMemoView
          AllowVectorExport = True
          Left = 378.260050000000000000
          Top = 55.692950000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_REC
          DataSetName = 'frxDBDatasetREL_BORDERO_REC'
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
          VAlign = vaCenter
        end
        object Memo81: TfrxMemoView
          AllowVectorExport = True
          Left = 378.260050000000000000
          Top = 36.795300000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Vlr Cheque')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo82: TfrxMemoView
          AllowVectorExport = True
          Left = 454.307360000000000000
          Top = 36.795300000000000000
          Width = 75.590551180000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Vlr Juros')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo83: TfrxMemoView
          AllowVectorExport = True
          Left = 530.236550000000000000
          Top = 36.795300000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Vlr Cr'#233'dito')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo84: TfrxMemoView
          AllowVectorExport = True
          Left = 454.307360000000000000
          Top = 55.692950000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_REC
          DataSetName = 'frxDBDatasetREL_BORDERO_REC'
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
          VAlign = vaCenter
        end
        object Memo85: TfrxMemoView
          AllowVectorExport = True
          Left = 530.236550000000000000
          Top = 55.692950000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_REC
          DataSetName = 'frxDBDatasetREL_BORDERO_REC'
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
          VAlign = vaCenter
        end
        object Memo86: TfrxMemoView
          AllowVectorExport = True
          Left = 605.739979290000000000
          Top = 55.692950000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_REC
          DataSetName = 'frxDBDatasetREL_BORDERO_REC'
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
            
              '[SUM(<frxDBDatasetREL_BORDERO_REC_ITEM."BRI_VALOR_RECEBIDO">,Mas' +
              'terData1)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo87: TfrxMemoView
          AllowVectorExport = True
          Left = 605.739979290000000000
          Top = 36.795300000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Tot Recebido')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmTituloDif: TfrxMemoView
          AllowVectorExport = True
          Left = 681.402062990000000000
          Top = 36.795300000000000000
          Width = 75.590551180000000000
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
          Left = 681.402062990000000000
          Top = 55.692950000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_REC
          DataSetName = 'frxDBDatasetREL_BORDERO_REC'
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
            
              '[<frxDBDatasetREL_BORDERO_REC."BDR_VALOR_RECEBIDO_TOTAL">-<frxDB' +
              'DatasetREL_BORDERO_REC."BDR_VALOR_RECEBIMENTO">]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo73: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Width = 755.905999999999900000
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
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 151.858380000000000000
          Top = 36.795300000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Vlr PIX')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 151.858380000000000000
          Top = 55.692950000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_REC
          DataSetName = 'frxDBDatasetREL_BORDERO_REC'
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
            '[frxDBDatasetREL_BORDERO_REC."BDR_VALOR_PIX"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 226.551330000000000000
          Top = 36.795300000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Vlr TED')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 226.551330000000000000
          Top = 55.692950000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_REC
          DataSetName = 'frxDBDatasetREL_BORDERO_REC'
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
            '[frxDBDatasetREL_BORDERO_REC."BDR_VALOR_TED"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
    end
  end
  object dsLISTA_RECIBO_ITENS: TDataSource
    AutoEdit = False
    DataSet = fdmmtImprimeItensComprasBordero
    Left = 867
    Top = 403
  end
end
