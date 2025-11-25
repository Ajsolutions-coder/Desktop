object DMBorderoCompCartao: TDMBorderoCompCartao
  OldCreateOrder = False
  Height = 452
  Width = 531
  object fdtrnsBorderoCompCartao: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 32
  end
  object fdqryLISTA_BD_COMP_CARTAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoCompCartao
    SQL.Strings = (
      'select '
      '    tb_bordero_compensar_cartao.bdc_empresa,'
      '    tb_bordero_compensar_cartao.bdc_id,'
      '    tb_bordero_compensar_cartao.bdc_banco,'
      '    tb_bordero_compensar_cartao.bdc_banco_agencia,'
      '    tb_bordero_compensar_cartao.bdc_conta,'
      '    tb_bordero_compensar_cartao.bdc_dt_lancamento,'
      '    tb_bordero_compensar_cartao.bdc_dt_emissao,'
      '    tb_bordero_compensar_cartao.bdc_dt_compensado,'
      '    tb_bordero_compensar_cartao.bdc_taxa_cartao,'
      '    tb_bordero_compensar_cartao.bdc_quantidade_recebimento,'
      '    tb_bordero_compensar_cartao.bdc_valor_recebimento,'
      '    tb_bordero_compensar_cartao.bdc_valor_compensado,'
      '    tb_bordero_compensar_cartao.bdc_usuario,'
      '    tb_bordero_compensar_cartao.bdc_status,'
      '    tb_banco.bco_nome_banco'
      'from tb_bordero_compensar_cartao'
      
        '   left outer join tb_banco on (tb_bordero_compensar_cartao.bdc_' +
        'banco = tb_banco.bco_codigo_banco)'
      'where '
      '   ('
      '      (tb_bordero_compensar_cartao.bdc_empresa = :bdc_empresa)'
      '   )'
      'order by tb_bordero_compensar_cartao.bdc_id desc')
    Left = 104
    Top = 112
    ParamData = <
      item
        Name = 'BDC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_BD_COMP_CARTAOBDC_EMPRESA: TIntegerField
      FieldName = 'BDC_EMPRESA'
      Origin = 'BDC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BD_COMP_CARTAOBDC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'BDC_STATUS'
      Origin = 'BDC_STATUS'
      Size = 1
    end
    object fdqryLISTA_BD_COMP_CARTAOBDC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'BDC_ID'
      Origin = 'BDC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BD_COMP_CARTAOBDC_BANCO: TStringField
      DisplayLabel = 'Banco'
      FieldName = 'BDC_BANCO'
      Origin = 'BDC_BANCO'
      Size = 10
    end
    object fdqryLISTA_BD_COMP_CARTAOBDC_BANCO_AGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'BDC_BANCO_AGENCIA'
      Origin = 'BDC_BANCO_AGENCIA'
      Size = 15
    end
    object fdqryLISTA_BD_COMP_CARTAOBDC_CONTA: TStringField
      DisplayLabel = 'Conta'
      FieldName = 'BDC_CONTA'
      Origin = 'BDC_CONTA'
      Size = 15
    end
    object fdqryLISTA_BD_COMP_CARTAOBDC_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e Hora Lan'#231'amento'
      FieldName = 'BDC_DT_LANCAMENTO'
      Origin = 'BDC_DT_LANCAMENTO'
    end
    object fdqryLISTA_BD_COMP_CARTAOBDC_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'BDC_DT_EMISSAO'
      Origin = 'BDC_DT_EMISSAO'
    end
    object fdqryLISTA_BD_COMP_CARTAOBDC_DT_COMPENSADO: TDateField
      DisplayLabel = 'Dt. Compensa'#231#227'o'
      FieldName = 'BDC_DT_COMPENSADO'
      Origin = 'BDC_DT_COMPENSADO'
    end
    object fdqryLISTA_BD_COMP_CARTAOBDC_TAXA_CARTAO: TBCDField
      DisplayLabel = 'Tx. Cart'#227'o(%)'
      FieldName = 'BDC_TAXA_CARTAO'
      Origin = 'BDC_TAXA_CARTAO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BD_COMP_CARTAOBDC_QUANTIDADE_RECEBIMENTO: TIntegerField
      DisplayLabel = 'Qtde Rec.'
      FieldName = 'BDC_QUANTIDADE_RECEBIMENTO'
      Origin = 'BDC_QUANTIDADE_RECEBIMENTO'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_BD_COMP_CARTAOBDC_VALOR_RECEBIMENTO: TBCDField
      DisplayLabel = 'Total de Rec.'
      FieldName = 'BDC_VALOR_RECEBIMENTO'
      Origin = 'BDC_VALOR_RECEBIMENTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BD_COMP_CARTAOBDC_USUARIO: TIntegerField
      FieldName = 'BDC_USUARIO'
      Origin = 'BDC_USUARIO'
    end
    object fdqryLISTA_BD_COMP_CARTAOBCO_NOME_BANCO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Banco'
      FieldName = 'BCO_NOME_BANCO'
      Origin = 'BCO_NOME_BANCO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_BD_COMP_CARTAOBDC_VALOR_COMPENSADO: TBCDField
      DisplayLabel = 'Vlr.Compensado'
      FieldName = 'BDC_VALOR_COMPENSADO'
      Origin = 'BDC_VALOR_COMPENSADO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object fdqryTB_BD_COMP_CARTAO: TFDQuery
    OnCalcFields = fdqryTB_BD_COMP_CARTAOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoCompCartao
    SQL.Strings = (
      'select '
      '    tb_bordero_compensar_cartao.bdc_empresa,'
      '    tb_bordero_compensar_cartao.bdc_id,'
      '    tb_bordero_compensar_cartao.bdc_banco,'
      '    tb_bordero_compensar_cartao.bdc_banco_agencia,'
      '    tb_bordero_compensar_cartao.bdc_conta,'
      '    tb_bordero_compensar_cartao.bdc_dt_lancamento,'
      '    tb_bordero_compensar_cartao.bdc_dt_emissao,'
      '    tb_bordero_compensar_cartao.bdc_dt_compensado,'
      '    tb_bordero_compensar_cartao.bdc_taxa_cartao,'
      '    tb_bordero_compensar_cartao.bdc_quantidade_recebimento,'
      '    tb_bordero_compensar_cartao.bdc_valor_recebimento,'
      '    tb_bordero_compensar_cartao.bdc_valor_compensado,'
      '    tb_bordero_compensar_cartao.bdc_usuario,'
      '    tb_bordero_compensar_cartao.bdc_status'
      'from tb_bordero_compensar_cartao'
      'where '
      '   ('
      '      (tb_bordero_compensar_cartao.bdc_empresa = :bdc_empresa)'
      '   and '
      '      (tb_bordero_compensar_cartao.bdc_id = :bdc_id)'
      '   )')
    Left = 304
    Top = 120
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
    object fdqryTB_BD_COMP_CARTAOBDC_EMPRESA: TIntegerField
      FieldName = 'BDC_EMPRESA'
      Origin = 'BDC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BD_COMP_CARTAOBDC_ID: TIntegerField
      FieldName = 'BDC_ID'
      Origin = 'BDC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BD_COMP_CARTAOBDC_BANCO: TStringField
      FieldName = 'BDC_BANCO'
      Origin = 'BDC_BANCO'
      Size = 10
    end
    object fdqryTB_BD_COMP_CARTAOBDC_BANCO_AGENCIA: TStringField
      FieldName = 'BDC_BANCO_AGENCIA'
      Origin = 'BDC_BANCO_AGENCIA'
      Size = 15
    end
    object fdqryTB_BD_COMP_CARTAOBDC_CONTA: TStringField
      FieldName = 'BDC_CONTA'
      Origin = 'BDC_CONTA'
      Size = 15
    end
    object fdqryTB_BD_COMP_CARTAOBDC_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'BDC_DT_LANCAMENTO'
      Origin = 'BDC_DT_LANCAMENTO'
    end
    object fdqryTB_BD_COMP_CARTAOBDC_DT_EMISSAO: TDateField
      FieldName = 'BDC_DT_EMISSAO'
      Origin = 'BDC_DT_EMISSAO'
    end
    object fdqryTB_BD_COMP_CARTAOBDC_DT_COMPENSADO: TDateField
      FieldName = 'BDC_DT_COMPENSADO'
      Origin = 'BDC_DT_COMPENSADO'
    end
    object fdqryTB_BD_COMP_CARTAOBDC_TAXA_CARTAO: TBCDField
      FieldName = 'BDC_TAXA_CARTAO'
      Origin = 'BDC_TAXA_CARTAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BD_COMP_CARTAOBDC_QUANTIDADE_RECEBIMENTO: TIntegerField
      FieldName = 'BDC_QUANTIDADE_RECEBIMENTO'
      Origin = 'BDC_QUANTIDADE_RECEBIMENTO'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_BD_COMP_CARTAOBDC_VALOR_RECEBIMENTO: TBCDField
      FieldName = 'BDC_VALOR_RECEBIMENTO'
      Origin = 'BDC_VALOR_RECEBIMENTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BD_COMP_CARTAOBDC_USUARIO: TIntegerField
      FieldName = 'BDC_USUARIO'
      Origin = 'BDC_USUARIO'
    end
    object fdqryTB_BD_COMP_CARTAOFC_QTDE_RECEBIMENTO: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'FC_QTDE_RECEBIMENTO'
      DisplayFormat = ',0'
      EditFormat = ',0'
      Calculated = True
    end
    object fdqryTB_BD_COMP_CARTAOFC_VALOR_RECEBIMENTO: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_RECEBIMENTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_BD_COMP_CARTAOBDC_STATUS: TStringField
      FieldName = 'BDC_STATUS'
      Origin = 'BDC_STATUS'
      Size = 1
    end
    object fdqryTB_BD_COMP_CARTAOFC_VALOR_COMPENSADO: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_COMPENSADO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_BD_COMP_CARTAOBDC_VALOR_COMPENSADO: TBCDField
      FieldName = 'BDC_VALOR_COMPENSADO'
      Origin = 'BDC_VALOR_COMPENSADO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_BD_COMP_CARTAO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_BD_COMP_CARTAO
    Left = 104
    Top = 184
  end
  object dsTB_BD_COMP_CARTAO: TDataSource
    DataSet = fdqryTB_BD_COMP_CARTAO
    Left = 304
    Top = 184
  end
  object fdqryLISTA_BD_COMP_CARTAO_REC: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoCompCartao
    SQL.Strings = (
      'select '
      '    tb_bordero_comp_cartao_rec.bdcr_empresa,'
      '    tb_bordero_comp_cartao_rec.bdcr_bordero_comp_cartao,'
      '    tb_bordero_comp_cartao_rec.bdcr_sequencial,'
      '    tb_bordero_comp_cartao_rec.bdcr_recebimento,'
      '    tb_bordero_comp_cartao_rec.bdcr_dt_compensado,'
      '    tb_recebimento.rec_empresa,'
      '    tb_recebimento.rec_id,'
      '    tb_bordero_comp_cartao_rec.bdcr_valor_compensado,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_tipo,'
      '    tb_recebimento.rec_dt_emissao,'
      '    tb_recebimento.rec_dt_vencimento,'
      '    tb_recebimento.rec_documento,'
      '    tb_recebimento.rec_valor,'
      '    tb_recebimento.rec_valor_desc_cartao,'
      
        '    (select coalesce(valor_aberto, 0) from sp_recebimento_aberto' +
        '(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date' +
        ')) as VALOR_ABERTO,'
      '    tb_recebimento.rec_cliente,'
      '    tb_cliente.cli_rsocial_nome'
      'from tb_bordero_comp_cartao_rec'
      
        '   left outer join tb_recebimento on (tb_bordero_comp_cartao_rec' +
        '.bdcr_empresa = tb_recebimento.rec_empresa) and (tb_bordero_comp' +
        '_cartao_rec.bdcr_recebimento = tb_recebimento.rec_id)'
      
        '   left outer join tb_cliente on (tb_recebimento.rec_empresa = t' +
        'b_cliente.cli_empresa) and (tb_recebimento.rec_cliente = tb_clie' +
        'nte.cli_id)'
      'where '
      '   ('
      '      (tb_bordero_comp_cartao_rec.bdcr_empresa = :bdcr_empresa)'
      '   and '
      
        '      (tb_bordero_comp_cartao_rec.bdcr_bordero_comp_cartao = :bd' +
        'cr_bordero_comp_cartao)'
      '   )'
      'order by tb_bordero_comp_cartao_rec.bdcr_sequencial')
    Left = 104
    Top = 272
    ParamData = <
      item
        Name = 'BDCR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BDCR_BORDERO_COMP_CARTAO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_BD_COMP_CARTAO_RECBDCR_EMPRESA: TIntegerField
      FieldName = 'BDCR_EMPRESA'
      Origin = 'BDCR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BD_COMP_CARTAO_RECBDCR_BORDERO_COMP_CARTAO: TIntegerField
      FieldName = 'BDCR_BORDERO_COMP_CARTAO'
      Origin = 'BDCR_BORDERO_COMP_CARTAO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BD_COMP_CARTAO_RECBDCR_SEQUENCIAL: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'BDCR_SEQUENCIAL'
      Origin = 'BDCR_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BD_COMP_CARTAO_RECBDCR_RECEBIMENTO: TIntegerField
      DisplayLabel = 'C'#243'digo Rec.'
      FieldName = 'BDCR_RECEBIMENTO'
      Origin = 'BDCR_RECEBIMENTO'
    end
    object fdqryLISTA_BD_COMP_CARTAO_RECBDCR_DT_COMPENSADO: TDateField
      DisplayLabel = 'Dt. Compensa'#231#227'o'
      FieldName = 'BDCR_DT_COMPENSADO'
      Origin = 'BDCR_DT_COMPENSADO'
    end
    object fdqryLISTA_BD_COMP_CARTAO_RECREC_STATUS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status'
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_BD_COMP_CARTAO_RECREC_TIPO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo'
      FieldName = 'REC_TIPO'
      Origin = 'REC_TIPO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_BD_COMP_CARTAO_RECREC_DT_EMISSAO: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BD_COMP_CARTAO_RECREC_DT_VENCIMENTO: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dt. Vencimento'
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BD_COMP_CARTAO_RECREC_DOCUMENTO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Documento'
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BD_COMP_CARTAO_RECREC_VALOR: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Doc.'
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BD_COMP_CARTAO_RECREC_VALOR_DESC_CARTAO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Desc.Cart'#227'o'
      FieldName = 'REC_VALOR_DESC_CARTAO'
      Origin = 'REC_VALOR_DESC_CARTAO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BD_COMP_CARTAO_RECREC_CLIENTE: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cliente'
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BD_COMP_CARTAO_RECCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_BD_COMP_CARTAO_RECREC_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BD_COMP_CARTAO_RECBDCR_VALOR_COMPENSADO: TSingleField
      DisplayLabel = 'Valor Comp.'
      FieldName = 'BDCR_VALOR_COMPENSADO'
      Origin = 'BDCR_VALOR_COMPENSADO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryLISTA_BD_COMP_CARTAO_RECREC_EMPRESA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'REC_EMPRESA'
      Origin = 'REC_EMPRESA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BD_COMP_CARTAO_RECVALOR_ABERTO: TBCDField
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
  end
  object dsLISTA_BD_COMP_CARTAO_REC: TDataSource
    DataSet = fdqryLISTA_BD_COMP_CARTAO_REC
    Left = 104
    Top = 328
  end
  object fdqrySEL_RECEBIMENTOS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoCompCartao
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
      
        '    (coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_recebim' +
        'ento.rec_valor_desconto, 0) + coalesce(tb_recebimento.rec_valor_' +
        'acrescimo, 0) ) valor_documento,'
      
        '    (select coalesce(valor_aberto, 0) from sp_recebimento_aberto' +
        '(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date' +
        ')) as VALOR_ABERTO'
      'from tb_recebimento'
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_aberto = '#39'S'#39')'
      '   and '
      '      (tb_recebimento.rec_status = '#39'PC'#39') '
      '   and'
      '      ('
      '        not exists'
      '           (select '#39#39' from tb_bordero_comp_cartao_rec'
      
        '            where (tb_bordero_comp_cartao_rec.bdcr_empresa = tb_' +
        'recebimento.rec_empresa) and'
      
        '                  (tb_bordero_comp_cartao_rec.bdcr_bordero_comp_' +
        'cartao = :bdcr_bordero_comp_cartao) and'
      
        '                  (tb_bordero_comp_cartao_rec.bdcr_recebimento =' +
        ' tb_recebimento.rec_id))'
      '       )'
      '   )'
      'order by tb_recebimento.rec_dt_vencimento')
    Left = 312
    Top = 248
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BDCR_BORDERO_COMP_CARTAO'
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
  end
  object dsSEL_RECEBIMENTOS: TDataSource
    DataSet = fdqrySEL_RECEBIMENTOS
    Left = 312
    Top = 312
  end
end
