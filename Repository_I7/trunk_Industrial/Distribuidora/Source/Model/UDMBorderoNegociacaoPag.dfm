object DMBorderoNegociacaoPag: TDMBorderoNegociacaoPag
  OldCreateOrder = False
  Height = 489
  Width = 902
  object fdtrnsBorderoNegociacaoPag: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 33
  end
  object fdqryLISTA_BORDERO_NEG: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoNegociacaoPag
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
      
        '   left outer join tb_cliente on (tb_bordero_negociacao.bdn_empr' +
        'esa = tb_cliente.cli_empresa) and (tb_bordero_negociacao.bdn_cli' +
        'ente = tb_cliente.cli_id)'
      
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
    Transaction = fdtrnsBorderoNegociacaoPag
    SQL.Strings = (
      'select '
      '    tb_bordero_negociacao.bdn_empresa,'
      '    tb_bordero_negociacao.bdn_id,'
      '    tb_bordero_negociacao.bdn_cliente,'
      '    tb_bordero_negociacao.bdn_dt_lancamento,'
      '    tb_bordero_negociacao.bdn_dt_emissao,'
      '    tb_bordero_negociacao.bdn_usuario,'
      '    tb_bordero_negociacao.bdn_status,'
      '    tb_bordero_negociacao.bdn_valor,'
      '    tb_bordero_negociacao.bdn_valor_receber,'
      '    tb_bordero_negociacao.bdn_valor_juros,'
      '    tb_bordero_negociacao.bdn_valor_credito,'
      '    tb_bordero_negociacao.bdn_parcelas,'
      '    tb_bordero_negociacao.bdn_intervalo'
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
    object fdqryTB_BORDERO_NEGFC_NOVO_VALOR_REC: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_NOVO_VALOR_REC'
    end
    object fdqryTB_BORDERO_NEGFC_NOVA_DIFERENCA: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_NOVA_DIFERENCA'
    end
  end
  object dsTB_BORDERO_NEG: TDataSource
    DataSet = fdqryTB_BORDERO_NEG
    Left = 268
    Top = 152
  end
  object fdqryLISTA_BORDERO_NEG_ITEM: TFDQuery
    OnCalcFields = fdqryLISTA_BORDERO_NEG_ITEMCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoNegociacaoPag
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
      '    tb_recebimento.rec_documento,'
      '    tb_recebimento.rec_tipo,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_dt_emissao,'
      '    tb_recebimento.rec_dt_vencimento,'
      '    tb_recebimento.rec_origem,'
      '    tb_recebimento.rec_id_origem,'
      '    tb_recebimento.rec_cobrar_juros,'
      '    tb_recebimento.rec_vendedor,'
      '    tb_vendedor.vdr_fantasia_apelido,'
      
        '    (coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_recebim' +
        'ento.rec_valor_desconto, 0) + coalesce(tb_recebimento.rec_valor_' +
        'acrescimo, 0) ) valor_documento'
      'from tb_bordero_negociacao_item'
      
        '   left outer join tb_recebimento on (tb_bordero_negociacao_item' +
        '.bni_recebimento = tb_recebimento.rec_id) and (tb_bordero_negoci' +
        'acao_item.bni_empresa = tb_recebimento.rec_empresa)'
      
        '   left outer join tb_vendedor on (tb_recebimento.rec_empresa = ' +
        'tb_vendedor.vdr_empresa) and (tb_recebimento.rec_vendedor = tb_v' +
        'endedor.vdr_id)'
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
    object fdqryLISTA_BORDERO_NEG_ITEMREC_VENDEDOR: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'REC_VENDEDOR'
      Origin = 'REC_VENDEDOR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_NEG_ITEMVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsLISTA_BORDERO_NEG_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_BORDERO_NEG_ITEM
    Left = 84
    Top = 285
  end
  object fdqrySEL_PAGAMENTOS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoNegociacaoPag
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
    object fdqrySEL_PAGAMENTOSFC_VALOR_TOTAL: TCurrencyField
      DisplayLabel = 'Valor Total'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqrySEL_PAGAMENTOSFC_DIAS_ATRASO: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'Dias Atraso'
      FieldKind = fkInternalCalc
      FieldName = 'FC_DIAS_ATRASO'
    end
    object fdqrySEL_PAGAMENTOSFC_VALOR_RECEBER: TCurrencyField
      DisplayLabel = 'Total Receber'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_RECEBER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqrySEL_PAGAMENTOSJUROS_ABERTO: TBCDField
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
  object fdqryLISTA_PAGAMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoNegociacaoPag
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
      
        '    coalesce(tb_pagamento.pag_status_duplicata, '#39'N'#39') as pag_stat' +
        'us_duplicata,'
      '    tb_pagamento.pag_plano_contas,'
      '    tb_pagamento.pag_conta_debito,'
      '    tb_pagamento.pag_conta_credito,'
      '    tb_pagamento.pag_id_origem,    '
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
      '    tb_fornecedor.for_cnpj_cpf,'
      '    tb_plano_conta.plc_codigo,'
      '    tb_plano_conta.plc_descricao'
      'from tb_pagamento'
      
        '   left outer join tb_plano_conta on (tb_pagamento.pag_empresa =' +
        ' tb_plano_conta.plc_empresa) and (tb_pagamento.pag_plano_contas ' +
        '= tb_plano_conta.plc_id)'
      
        '   left outer join tb_fornecedor on (tb_pagamento.pag_empresa = ' +
        'tb_fornecedor.for_empresa) and (tb_pagamento.pag_fornecedor = tb' +
        '_fornecedor.for_id)'
      'where '
      '   ('
      '      (tb_pagamento.pag_empresa = :pag_empresa)'
      '   and '
      '      (tb_pagamento.pag_dt_emissao = :pag_dt_emissao)'
      '   )'
      'order by tb_pagamento.pag_id desc')
    Left = 286
    Top = 248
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
    object fdqryLISTA_PAGAMENTOPAG_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PAG_ID'
      Origin = 'PAG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PAGAMENTOPAG_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PAG_STATUS'
      Origin = 'PAG_STATUS'
      Size = 2
    end
    object fdqryLISTA_PAGAMENTOPAG_FORNECEDOR: TIntegerField
      DisplayLabel = 'Fornecedor'
      FieldName = 'PAG_FORNECEDOR'
      Origin = 'PAG_FORNECEDOR'
    end
    object fdqryLISTA_PAGAMENTOPAG_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Dt. Vencto'
      FieldName = 'PAG_DT_VENCIMENTO'
      Origin = 'PAG_DT_VENCIMENTO'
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
  end
  object dsLISTA_PAGAMENTO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PAGAMENTO
    Left = 286
    Top = 295
  end
end
