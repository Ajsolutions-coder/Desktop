object DMBorderoNegociacao: TDMBorderoNegociacao
  OldCreateOrder = False
  Height = 489
  Width = 902
  object fdtrnsBorderoNegociacao: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 33
  end
  object fdqryLISTA_BORDERO_NEG: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoNegociacao
    SQL.Strings = (
      'select '
      '    tb_bordero_negociacao.bdn_empresa,'
      '    tb_bordero_negociacao.bdn_id,'
      '    tb_bordero_negociacao.bdn_cliente,'
      '    tb_bordero_negociacao.bdn_dt_lancamento,'
      '    tb_bordero_negociacao.bdn_dt_emissao,'
      '    tb_bordero_negociacao.bdn_valor,'
      '    tb_bordero_negociacao.bdn_usuario,'
      '    tb_bordero_negociacao.bdn_status,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_usuario.usu_login'
      'from tb_bordero_negociacao'
      
        '   left outer join tb_cliente on (tb_bordero_negociacao.bdn_clie' +
        'nte = tb_cliente.cli_id)'
      
        '   left outer join tb_usuario on (tb_bordero_negociacao.bdn_usua' +
        'rio = tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_bordero_negociacao.bdn_empresa = :bdn_empresa)'
      '   )'
      'order by tb_bordero_negociacao.bdn_id desc')
    Left = 80
    Top = 96
    ParamData = <
      item
        Name = 'BDN_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_BORDERO_NEGBDN_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'BDN_EMPRESA'
      Origin = 'BDN_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_NEGBDN_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'BDN_ID'
      Origin = 'BDN_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_NEGBDN_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'BDN_CLIENTE'
      Origin = 'BDN_CLIENTE'
    end
    object fdqryLISTA_BORDERO_NEGBDN_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Dt. Lan'#231'amento'
      FieldName = 'BDN_DT_LANCAMENTO'
      Origin = 'BDN_DT_LANCAMENTO'
    end
    object fdqryLISTA_BORDERO_NEGBDN_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'BDN_DT_EMISSAO'
      Origin = 'BDN_DT_EMISSAO'
    end
    object fdqryLISTA_BORDERO_NEGBDN_VALOR: TBCDField
      DisplayLabel = 'Valor Negociado'
      FieldName = 'BDN_VALOR'
      Origin = 'BDN_VALOR'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_NEGBDN_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'BDN_STATUS'
      Origin = 'BDN_STATUS'
      Required = True
      Size = 2
    end
    object fdqryLISTA_BORDERO_NEGCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_BORDERO_NEGUSU_LOGIN: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'USU_LOGIN'
      Origin = 'USU_LOGIN'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object dsLISTA_BORDERO_NEG: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_BORDERO_NEG
    Left = 80
    Top = 152
  end
  object fdqryTB_BORDERO_NEG: TFDQuery
    OnCalcFields = fdqryTB_BORDERO_NEGCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoNegociacao
    SQL.Strings = (
      'select '
      '    *'
      'from tb_bordero_negociacao'
      'where '
      '   ('
      '      (tb_bordero_negociacao.bdn_empresa = :bdn_empresa)'
      '   and'
      '      (tb_bordero_negociacao.bdn_id = :bdn_id)'
      '   )')
    Left = 268
    Top = 96
    ParamData = <
      item
        Name = 'BDN_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BDN_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_BORDERO_NEGBDN_EMPRESA: TIntegerField
      FieldName = 'BDN_EMPRESA'
      Origin = 'BDN_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BORDERO_NEGBDN_ID: TIntegerField
      FieldName = 'BDN_ID'
      Origin = 'BDN_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BORDERO_NEGBDN_CLIENTE: TIntegerField
      FieldName = 'BDN_CLIENTE'
      Origin = 'BDN_CLIENTE'
    end
    object fdqryTB_BORDERO_NEGBDN_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'BDN_DT_LANCAMENTO'
      Origin = 'BDN_DT_LANCAMENTO'
    end
    object fdqryTB_BORDERO_NEGBDN_DT_EMISSAO: TDateField
      FieldName = 'BDN_DT_EMISSAO'
      Origin = 'BDN_DT_EMISSAO'
    end
    object fdqryTB_BORDERO_NEGBDN_USUARIO: TIntegerField
      FieldName = 'BDN_USUARIO'
      Origin = 'BDN_USUARIO'
    end
    object fdqryTB_BORDERO_NEGBDN_STATUS: TStringField
      FieldName = 'BDN_STATUS'
      Origin = 'BDN_STATUS'
      Required = True
      Size = 2
    end
    object fdqryTB_BORDERO_NEGBDN_VALOR: TBCDField
      FieldName = 'BDN_VALOR'
      Origin = 'BDN_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_NEGBDN_VALOR_RECEBER: TBCDField
      FieldName = 'BDN_VALOR_RECEBER'
      Origin = 'BDN_VALOR_RECEBER'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_NEGBDN_VALOR_JUROS: TBCDField
      FieldName = 'BDN_VALOR_JUROS'
      Origin = 'BDN_VALOR_JUROS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_NEGBDN_VALOR_CREDITO: TBCDField
      FieldName = 'BDN_VALOR_CREDITO'
      Origin = 'BDN_VALOR_CREDITO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_NEGFC_VALOR_CREDITO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_CREDITO'
    end
    object fdqryTB_BORDERO_NEGFC_VALOR_JUROS: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_JUROS'
    end
    object fdqryTB_BORDERO_NEGBDN_PARCELAS: TIntegerField
      FieldName = 'BDN_PARCELAS'
      Origin = 'BDN_PARCELAS'
    end
    object fdqryTB_BORDERO_NEGBDN_INTERVALO: TIntegerField
      FieldName = 'BDN_INTERVALO'
      Origin = 'BDN_INTERVALO'
    end
    object fdqryTB_BORDERO_NEGFC_VALOR_RECEBIMENTO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_RECEBIMENTO'
    end
    object fdqryTB_BORDERO_NEGFC_TOTAL_RECEBER: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_RECEBER'
    end
    object fdqryTB_BORDERO_NEGFC_TOTAL_RECEBIDO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_RECEBIDO'
    end
    object fdqryTB_BORDERO_NEGFC_TOTAL_DIFERENCA: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_DIFERENCA'
    end
    object fdqryTB_BORDERO_NEGFC_TOTAL_CESSAO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_CESSAO'
    end
    object fdqryTB_BORDERO_NEGFC_TOTAL_NEGOCIADO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_NEGOCIADO'
    end
    object fdqryTB_BORDERO_NEGBDN_VALOR_NEGOCIADO: TBCDField
      DisplayLabel = 'Valor Negociado'
      FieldName = 'BDN_VALOR_NEGOCIADO'
      Origin = 'BDN_VALOR_NEGOCIADO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_NEGBDN_VALOR_CESSAO_TITULO: TBCDField
      DisplayLabel = 'Valor Cess'#227'o T'#237'tulos'
      FieldName = 'BDN_VALOR_CESSAO_TITULO'
      Origin = 'BDN_VALOR_CESSAO_TITULO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsTB_BORDERO_NEG: TDataSource
    DataSet = fdqryTB_BORDERO_NEG
    Left = 268
    Top = 152
  end
  object fdqrySEL_RECEBIMENTOS: TFDQuery
    OnCalcFields = fdqrySEL_RECEBIMENTOSCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoNegociacao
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
      '    tb_recebimento.rec_valor_desconto,'
      '    tb_recebimento.rec_valor_juros,'
      
        '    (coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_recebim' +
        'ento.rec_valor_desconto, 0) + coalesce(tb_recebimento.rec_valor_' +
        'acrescimo, 0) + coalesce(tb_recebimento.rec_valor_juros, 0) ) va' +
        'lor_documento,'
      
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
      '           (select '#39#39' from tb_bordero_negociacao_item'
      
        '            where (tb_bordero_negociacao_item.bni_empresa = tb_r' +
        'ecebimento.rec_empresa) and'
      
        '                  (tb_bordero_negociacao_item.bni_bordero_negoci' +
        'acao = :bri_bordero_recebimento) and'
      
        '                  (tb_bordero_negociacao_item.bni_recebimento = ' +
        'tb_recebimento.rec_id))'
      '       )'
      '   )'
      'order by tb_recebimento.rec_dt_vencimento')
    Left = 266
    Top = 229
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
      DisplayLabel = 'Cobrar Juros'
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
    object fdqrySEL_RECEBIMENTOSFC_VALOR_TOTAL: TCurrencyField
      DisplayLabel = 'Valor Total'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqrySEL_RECEBIMENTOSFC_DIAS_ATRASO: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'Dias Atraso'
      FieldKind = fkInternalCalc
      FieldName = 'FC_DIAS_ATRASO'
    end
    object fdqrySEL_RECEBIMENTOSFC_VALOR_RECEBER: TCurrencyField
      DisplayLabel = 'Total Receber'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_RECEBER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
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
  end
  object dsSEL_RECEBIMENTOS: TDataSource
    DataSet = fdqrySEL_RECEBIMENTOS
    Left = 266
    Top = 284
  end
  object fdqryLISTA_BORDERO_NEG_ITEM: TFDQuery
    OnCalcFields = fdqryLISTA_BORDERO_NEG_ITEMCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoNegociacao
    SQL.Strings = (
      'select '
      '    tb_bordero_negociacao_item.bni_empresa,'
      '    tb_bordero_negociacao_item.bni_bordero_negociacao,'
      '    tb_bordero_negociacao_item.bni_sequencial,'
      '    tb_bordero_negociacao_item.bni_recebimento,'
      '    tb_bordero_negociacao_item.bni_valor_aberto,'
      '    tb_bordero_negociacao_item.bni_valor_recebido,'
      '    tb_bordero_negociacao_item.bni_valor_juros,'
      '    tb_bordero_negociacao_item.bni_valor_credito,'
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_sistema,'
      '    tb_recebimento.rec_documento,'
      '    tb_recebimento.rec_tipo,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_dt_emissao,'
      '    tb_recebimento.rec_dt_vencimento,'
      '    tb_recebimento.rec_origem,'
      '    tb_recebimento.rec_id_origem,'
      '    tb_recebimento.rec_cobrar_juros,'
      
        '    (coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_recebim' +
        'ento.rec_valor_desconto, 0) + coalesce(tb_recebimento.rec_valor_' +
        'acrescimo, 0) ) valor_documento'
      'from tb_bordero_negociacao_item'
      
        '   left outer join tb_recebimento on (tb_bordero_negociacao_item' +
        '.bni_recebimento = tb_recebimento.rec_id) and (tb_bordero_negoci' +
        'acao_item.bni_empresa = tb_recebimento.rec_empresa)'
      'where '
      '   ('
      '      (tb_bordero_negociacao_item.bni_empresa = :bni_empresa)'
      '   and '
      
        '      (tb_bordero_negociacao_item.bni_bordero_negociacao = :bni_' +
        'bordero_negociacao)'
      '   )'
      'order by tb_bordero_negociacao_item.bni_sequencial')
    Left = 84
    Top = 229
    ParamData = <
      item
        Name = 'BNI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BNI_BORDERO_NEGOCIACAO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_BORDERO_NEG_ITEMBNI_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'BNI_EMPRESA'
      Origin = 'BNI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_NEG_ITEMBNI_BORDERO_NEGOCIACAO: TIntegerField
      FieldName = 'BNI_BORDERO_NEGOCIACAO'
      Origin = 'BNI_BORDERO_NEGOCIACAO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_NEG_ITEMBNI_SEQUENCIAL: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'BNI_SEQUENCIAL'
      Origin = 'BNI_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_NEG_ITEMBNI_RECEBIMENTO: TIntegerField
      DisplayLabel = 'C'#243'digo Rec.'
      FieldName = 'BNI_RECEBIMENTO'
      Origin = 'BNI_RECEBIMENTO'
    end
    object fdqryLISTA_BORDERO_NEG_ITEMBNI_VALOR_ABERTO: TBCDField
      DisplayLabel = 'Valor Aberto'
      FieldName = 'BNI_VALOR_ABERTO'
      Origin = 'BNI_VALOR_ABERTO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_NEG_ITEMBNI_VALOR_RECEBIDO: TBCDField
      DisplayLabel = 'Valor Recebido'
      FieldName = 'BNI_VALOR_RECEBIDO'
      Origin = 'BNI_VALOR_RECEBIDO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_NEG_ITEMBNI_VALOR_JUROS: TBCDField
      DisplayLabel = 'Valor Juros'
      FieldName = 'BNI_VALOR_JUROS'
      Origin = 'BNI_VALOR_JUROS'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_NEG_ITEMBNI_VALOR_CREDITO: TBCDField
      DisplayLabel = 'Valor Cr'#233'dito'
      FieldName = 'BNI_VALOR_CREDITO'
      Origin = 'BNI_VALOR_CREDITO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_NEG_ITEMREC_DOCUMENTO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Documento'
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_NEG_ITEMREC_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_NEG_ITEMREC_TIPO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo'
      FieldName = 'REC_TIPO'
      Origin = 'REC_TIPO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_BORDERO_NEG_ITEMREC_STATUS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status'
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_BORDERO_NEG_ITEMREC_DT_EMISSAO: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_NEG_ITEMREC_DT_VENCIMENTO: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Vencimento'
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_NEG_ITEMREC_ORIGEM: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REC_ORIGEM'
      Origin = 'REC_ORIGEM'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryLISTA_BORDERO_NEG_ITEMREC_ID_ORIGEM: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'REC_ID_ORIGEM'
      Origin = 'REC_ID_ORIGEM'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_NEG_ITEMREC_COBRAR_JUROS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cobrar Juros'
      FieldName = 'REC_COBRAR_JUROS'
      Origin = 'REC_COBRAR_JUROS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_BORDERO_NEG_ITEMVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Documento'
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_NEG_ITEMFC_VALOR_TOTAL: TCurrencyField
      DisplayLabel = 'Valor Total'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryLISTA_BORDERO_NEG_ITEMREC_SISTEMA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Sistema'
      FieldName = 'REC_SISTEMA'
      Origin = 'REC_SISTEMA'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
  end
  object dsLISTA_BORDERO_NEG_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_BORDERO_NEG_ITEM
    Left = 84
    Top = 285
  end
  object fdqryLISTA_CESSAO_TITULO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoNegociacao
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_sistema,'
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
      '    tb_recebimento.rec_id_origem,'
      '    tb_cliente.cli_rsocial_nome'
      'from tb_recebimento'
      
        '  left outer join tb_cliente on (tb_recebimento.rec_cliente = tb' +
        '_cliente.cli_id)'
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_origem = '#39'NEGOCIACAO'#39')'
      '   and '
      '      (tb_recebimento.rec_id_origem = :rec_id_origem)'
      '   and '
      '      (tb_recebimento.rec_cessao_titulo = '#39'S'#39')'
      '   )'
      'order by tb_recebimento.rec_id'
      '')
    Left = 273
    Top = 353
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REC_ID_ORIGEM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CESSAO_TITULOREC_ID: TIntegerField
      Alignment = taCenter
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CESSAO_TITULOREC_EMPRESA: TIntegerField
      FieldName = 'REC_EMPRESA'
      Origin = 'REC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CESSAO_TITULOREC_STATUS: TStringField
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      Size = 2
    end
    object fdqryLISTA_CESSAO_TITULOREC_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
    end
    object fdqryLISTA_CESSAO_TITULOREC_DT_VENCIMENTO: TDateField
      Alignment = taCenter
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object fdqryLISTA_CESSAO_TITULOREC_DT_EMISSAO: TDateField
      Alignment = taCenter
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
    end
    object fdqryLISTA_CESSAO_TITULOREC_DOCUMENTO: TStringField
      Alignment = taCenter
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqryLISTA_CESSAO_TITULOVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CESSAO_TITULOVALOR_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_ABERTO'
      Origin = 'VALOR_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CESSAO_TITULOREC_VALOR: TBCDField
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CESSAO_TITULOREC_VALOR_DESCONTO: TBCDField
      FieldName = 'REC_VALOR_DESCONTO'
      Origin = 'REC_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CESSAO_TITULOREC_BOLETO: TStringField
      FieldName = 'REC_BOLETO'
      Origin = 'REC_BOLETO'
      Size = 1
    end
    object fdqryLISTA_CESSAO_TITULOREC_ORIGEM: TStringField
      FieldName = 'REC_ORIGEM'
      Origin = 'REC_ORIGEM'
      Required = True
      Size = 30
    end
    object fdqryLISTA_CESSAO_TITULOREC_ID_ORIGEM: TIntegerField
      FieldName = 'REC_ID_ORIGEM'
      Origin = 'REC_ID_ORIGEM'
    end
    object fdqryLISTA_CESSAO_TITULOREC_SISTEMA: TStringField
      DisplayLabel = 'Sistema'
      FieldName = 'REC_SISTEMA'
      Origin = 'REC_SISTEMA'
      Size = 10
    end
    object fdqryLISTA_CESSAO_TITULOCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsLISTA_CESSAO_TITULO: TDataSource
    DataSet = fdqryLISTA_CESSAO_TITULO
    Left = 273
    Top = 408
  end
  object fdqryLISTA_RECEBIMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoNegociacao
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_sistema,'
      '    tb_recebimento.rec_empresa,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_tipo,'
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
      '      (tb_recebimento.rec_origem = '#39'NEGOCIACAO'#39')'
      '   and '
      '      (tb_recebimento.rec_id_origem = :rec_id_origem)'
      '   and '
      '      (coalesce(tb_recebimento.rec_cessao_titulo, '#39'N'#39') <> '#39'S'#39')'
      '   )'
      'order by tb_recebimento.rec_id')
    Left = 81
    Top = 353
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REC_ID_ORIGEM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_RECEBIMENTOREC_ID: TIntegerField
      Alignment = taCenter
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
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_CLIENTE: TIntegerField
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
    end
    object fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO: TDateField
      Alignment = taCenter
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object fdqryLISTA_RECEBIMENTOREC_DT_EMISSAO: TDateField
      Alignment = taCenter
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
    end
    object fdqryLISTA_RECEBIMENTOREC_DOCUMENTO: TStringField
      Alignment = taCenter
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqryLISTA_RECEBIMENTOVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOVALOR_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_ABERTO'
      Origin = 'VALOR_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_VALOR: TBCDField
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_VALOR_DESCONTO: TBCDField
      FieldName = 'REC_VALOR_DESCONTO'
      Origin = 'REC_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_BOLETO: TStringField
      FieldName = 'REC_BOLETO'
      Origin = 'REC_BOLETO'
      Size = 1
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
    object fdqryLISTA_RECEBIMENTOREC_SISTEMA: TStringField
      DisplayLabel = 'Sistema'
      FieldName = 'REC_SISTEMA'
      Origin = 'REC_SISTEMA'
      Size = 10
    end
    object fdqryLISTA_RECEBIMENTOREC_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'REC_TIPO'
      Origin = 'REC_TIPO'
      Size = 2
    end
  end
  object dsLISTA_RECEBIMENTO: TDataSource
    DataSet = fdqryLISTA_RECEBIMENTO
    Left = 81
    Top = 408
  end
end
