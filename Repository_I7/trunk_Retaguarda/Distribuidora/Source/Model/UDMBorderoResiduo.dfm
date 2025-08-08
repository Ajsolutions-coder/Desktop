object DMBorderoResiduo: TDMBorderoResiduo
  Height = 537
  Width = 1077
  object fdtrnsBorderoResiduo: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 96
    Top = 32
  end
  object fdqryLISTA_BORDERO_RESIDUO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoResiduo
    SQL.Strings = (
      'select '
      '    tb_bordero_residuo.bds_empresa,'
      '    tb_bordero_residuo.bds_id,'
      '    tb_bordero_residuo.bds_tipo,'
      '    tb_bordero_residuo.bds_dt_lancamento,'
      '    tb_bordero_residuo.bds_dt_emissao,'
      '    tb_bordero_residuo.bds_qtde_rec,'
      '    tb_bordero_residuo.bds_valor_rec,'
      '    tb_bordero_residuo.bds_qtde_credito_rec,'
      '    tb_bordero_residuo.bds_valor_credito_rec,'
      '    tb_bordero_residuo.bds_qtde_pag,'
      '    tb_bordero_residuo.bds_valor_pag,'
      '    tb_bordero_residuo.bds_qtde_credito_pag,'
      '    tb_bordero_residuo.bds_valor_credito_pag,'
      '    tb_bordero_residuo.bds_status,'
      '    tb_bordero_residuo.bds_usuario'
      'from tb_bordero_residuo'
      'where '
      '   ('
      '      (tb_bordero_residuo.bds_empresa = :bds_empresa)'
      '   and '
      '      (tb_bordero_residuo.bds_dt_emissao = :bds_dt_emissao)'
      '   )'
      'order by tb_bordero_residuo.bds_id Desc')
    Left = 96
    Top = 96
    ParamData = <
      item
        Name = 'BDS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BDS_DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_BORDERO_RESIDUOBDS_EMPRESA: TIntegerField
      FieldName = 'BDS_EMPRESA'
      Origin = 'BDS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_RESIDUOBDS_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'BDS_ID'
      Origin = 'BDS_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdmtbLISTA_BORDERO_RESIDUOBDS_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'BDS_TIPO'
      Origin = 'BDS_TIPO'
      Size = 1
    end
    object fdqryLISTA_BORDERO_RESIDUOBDS_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'BDS_DT_LANCAMENTO'
      Origin = 'BDS_DT_LANCAMENTO'
    end
    object fdqryLISTA_BORDERO_RESIDUOBDS_DT_EMISSAO: TDateField
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'BDS_DT_EMISSAO'
      Origin = 'BDS_DT_EMISSAO'
    end
    object fdqryLISTA_BORDERO_RESIDUOBDS_QTDE_REC: TIntegerField
      DisplayLabel = 'Qtde Rec.'
      FieldName = 'BDS_QTDE_REC'
      Origin = 'BDS_QTDE_REC'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_BORDERO_RESIDUOBDS_VALOR_REC: TBCDField
      DisplayLabel = 'Valor Rec.'
      FieldName = 'BDS_VALOR_REC'
      Origin = 'BDS_VALOR_REC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_RESIDUOBDS_QTDE_CREDITO_REC: TIntegerField
      DisplayLabel = 'Qtde Cr'#233'dito Rec.'
      FieldName = 'BDS_QTDE_CREDITO_REC'
      Origin = 'BDS_QTDE_CREDITO_REC'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_BORDERO_RESIDUOBDS_VALOR_CREDITO_REC: TBCDField
      DisplayLabel = 'Valor Cr'#233'dito Rec.'
      FieldName = 'BDS_VALOR_CREDITO_REC'
      Origin = 'BDS_VALOR_CREDITO_REC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_RESIDUOBDS_QTDE_PAG: TIntegerField
      DisplayLabel = 'Qtde Pag.'
      FieldName = 'BDS_QTDE_PAG'
      Origin = 'BDS_QTDE_PAG'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_BORDERO_RESIDUOBDS_VALOR_PAG: TBCDField
      DisplayLabel = 'Valor Pag.'
      FieldName = 'BDS_VALOR_PAG'
      Origin = 'BDS_VALOR_PAG'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_RESIDUOBDS_QTDE_CREDITO_PAG: TIntegerField
      DisplayLabel = 'Qtde Cr'#233'dito Pag.'
      FieldName = 'BDS_QTDE_CREDITO_PAG'
      Origin = 'BDS_QTDE_CREDITO_PAG'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_BORDERO_RESIDUOBDS_VALOR_CREDITO_PAG: TBCDField
      DisplayLabel = 'Valor Cr'#233'dito Pag.'
      FieldName = 'BDS_VALOR_CREDITO_PAG'
      Origin = 'BDS_VALOR_CREDITO_PAG'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_RESIDUOBDS_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'BDS_STATUS'
      Origin = 'BDS_STATUS'
      Size = 1
    end
    object fdqryLISTA_BORDERO_RESIDUOBDS_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'BDS_USUARIO'
      Origin = 'BDS_USUARIO'
    end
  end
  object fdqryTB_BORDERO_RESIDUO: TFDQuery
    OnCalcFields = fdqryTB_BORDERO_RESIDUOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoResiduo
    SQL.Strings = (
      'select '
      '    tb_bordero_residuo.bds_empresa,'
      '    tb_bordero_residuo.bds_id,'
      '    tb_bordero_residuo.bds_conta,'
      '    tb_bordero_residuo.bds_tipo,'
      '    tb_bordero_residuo.bds_dt_lancamento,'
      '    tb_bordero_residuo.bds_dt_emissao,'
      '    tb_bordero_residuo.bds_qtde_rec,'
      '    tb_bordero_residuo.bds_valor_rec,'
      '    tb_bordero_residuo.bds_qtde_credito_rec,'
      '    tb_bordero_residuo.bds_valor_credito_rec,'
      '    tb_bordero_residuo.bds_qtde_pag,'
      '    tb_bordero_residuo.bds_valor_pag,'
      '    tb_bordero_residuo.bds_qtde_credito_pag,'
      '    tb_bordero_residuo.bds_valor_credito_pag,'
      '    tb_bordero_residuo.bds_status,'
      '    tb_bordero_residuo.bds_usuario'
      'from tb_bordero_residuo'
      'where '
      '   ('
      '      (tb_bordero_residuo.bds_empresa = :bds_empresa)'
      '   and '
      '      (tb_bordero_residuo.bds_id = :bds_id)'
      '   )'
      '')
    Left = 297
    Top = 96
    ParamData = <
      item
        Name = 'BDS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BDS_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_BORDERO_RESIDUOBDS_EMPRESA: TIntegerField
      FieldName = 'BDS_EMPRESA'
      Origin = 'BDS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BORDERO_RESIDUOBDS_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'BDS_ID'
      Origin = 'BDS_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BORDERO_RESIDUOBDS_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'BDS_TIPO'
      Origin = 'BDS_TIPO'
      Size = 1
    end
    object fdqryTB_BORDERO_RESIDUOBDS_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'BDS_DT_LANCAMENTO'
      Origin = 'BDS_DT_LANCAMENTO'
    end
    object fdqryTB_BORDERO_RESIDUOBDS_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'BDS_DT_EMISSAO'
      Origin = 'BDS_DT_EMISSAO'
    end
    object fdqryTB_BORDERO_RESIDUOBDS_QTDE_REC: TIntegerField
      DisplayLabel = 'Qtde Rec'
      FieldName = 'BDS_QTDE_REC'
      Origin = 'BDS_QTDE_REC'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_BORDERO_RESIDUOBDS_VALOR_REC: TBCDField
      DisplayLabel = 'Valor Rec.'
      FieldName = 'BDS_VALOR_REC'
      Origin = 'BDS_VALOR_REC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RESIDUOBDS_QTDE_CREDITO_REC: TIntegerField
      DisplayLabel = 'Qtde Cr'#233'dito Rec.'
      FieldName = 'BDS_QTDE_CREDITO_REC'
      Origin = 'BDS_QTDE_CREDITO_REC'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_BORDERO_RESIDUOBDS_VALOR_CREDITO_REC: TBCDField
      DisplayLabel = 'Valor Cr'#233'dito Rec.'
      FieldName = 'BDS_VALOR_CREDITO_REC'
      Origin = 'BDS_VALOR_CREDITO_REC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RESIDUOBDS_QTDE_PAG: TIntegerField
      DisplayLabel = 'Qtde Pag.'
      FieldName = 'BDS_QTDE_PAG'
      Origin = 'BDS_QTDE_PAG'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_BORDERO_RESIDUOBDS_VALOR_PAG: TBCDField
      DisplayLabel = 'Valor Pag'
      FieldName = 'BDS_VALOR_PAG'
      Origin = 'BDS_VALOR_PAG'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RESIDUOBDS_QTDE_CREDITO_PAG: TIntegerField
      DisplayLabel = 'Qtde Cr'#233'dito Pag'
      FieldName = 'BDS_QTDE_CREDITO_PAG'
      Origin = 'BDS_QTDE_CREDITO_PAG'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_BORDERO_RESIDUOBDS_VALOR_CREDITO_PAG: TBCDField
      DisplayLabel = 'Valor Cr'#233'dito Pag'
      FieldName = 'BDS_VALOR_CREDITO_PAG'
      Origin = 'BDS_VALOR_CREDITO_PAG'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RESIDUOBDS_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'BDS_STATUS'
      Origin = 'BDS_STATUS'
      Size = 1
    end
    object fdqryTB_BORDERO_RESIDUOBDS_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'BDS_USUARIO'
      Origin = 'BDS_USUARIO'
    end
    object fdqryTB_BORDERO_RESIDUOFC_QTDE_REC: TIntegerField
      DisplayLabel = ',0'
      FieldKind = fkInternalCalc
      FieldName = 'FC_QTDE_REC'
      EditFormat = ',0'
    end
    object fdqryTB_BORDERO_RESIDUOFC_VALOR_REC: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_REC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_BORDERO_RESIDUOFC_QTDE_CREDITO_REC: TIntegerField
      DisplayLabel = ',0'
      FieldKind = fkInternalCalc
      FieldName = 'FC_QTDE_CREDITO_REC'
      EditFormat = ',0'
    end
    object fdqryTB_BORDERO_RESIDUOFC_VALOR_CREDITO_REC: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_CREDITO_REC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_BORDERO_RESIDUOFC_QTDE_PAG: TIntegerField
      DisplayLabel = ',0'
      FieldKind = fkInternalCalc
      FieldName = 'FC_QTDE_PAG'
      EditFormat = ',0'
    end
    object fdqryTB_BORDERO_RESIDUOFC_VALOR_PAG: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_PAG'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_BORDERO_RESIDUOFC_QTDE_CREDITO_PAG: TIntegerField
      DisplayLabel = ',0'
      FieldKind = fkInternalCalc
      FieldName = 'FC_QTDE_CREDITO_PAG'
      EditFormat = ',0'
    end
    object fdqryTB_BORDERO_RESIDUOFC_VALOR_CREDITO_PAG: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_CREDITO_PAG'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_BORDERO_RESIDUOFC_VALOR_JUROS: TCurrencyField
      DisplayLabel = 'Valor Acr'#233'scimo'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_JUROS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_BORDERO_RESIDUOFC_VALOR_DESCONTO: TCurrencyField
      DisplayLabel = 'Valor Desconto'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_BORDERO_RESIDUOFC_VALOR_DEBITO: TCurrencyField
      DisplayLabel = 'Valor D'#233'bito'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_DEBITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_BORDERO_RESIDUOBDS_CONTA: TIntegerField
      DisplayLabel = 'Conta'
      FieldName = 'BDS_CONTA'
      Origin = 'BDS_CONTA'
    end
    object fdqryTB_BORDERO_RESIDUOFC_VALOR_BOLETO: TCurrencyField
      DisplayLabel = 'Valor Boletos'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_BOLETO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
  end
  object fdqryLISTA_BORDERO_RESIDUO_REC: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoResiduo
    SQL.Strings = (
      'select '
      '    tb_bordero_residuo_rec.bdsr_empresa,'
      '    tb_bordero_residuo_rec.bdsr_bordero_residuo,'
      '    tb_bordero_residuo_rec.bdsr_sequecial,'
      '    tb_bordero_residuo_rec.bdsr_recebimento,'
      '    tb_bordero_residuo_rec.bdsr_valor,'
      '    tb_bordero_residuo_rec.bdsr_valor_juros,'
      '    tb_bordero_residuo_rec.bdsr_valor_multa,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_cliente,'
      '    tb_recebimento.rec_boleto,'
      '    tb_recebimento.rec_dt_emissao,'
      '    tb_recebimento.rec_dt_vencimento,'
      '    tb_recebimento.rec_tipo,'
      '    tb_recebimento.rec_documento,'
      '    (coalesce(tb_recebimento.rec_valor, 0)) as valor_documento,'
      
        '     coalesce(tb_recebimento.rec_valor_desconto, 0) as rec_valor' +
        '_desconto, '
      
        '     coalesce(tb_recebimento.rec_valor_acrescimo, 0) as rec_valo' +
        'r_acrescimo,'
      '    tb_recebimento.rec_valor_multa,'
      '    tb_recebimento.rec_cobrar_juros,'
      
        '    (current_date - tb_recebimento.rec_dt_vencimento) as DIAS_AT' +
        'RASO,'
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
      
        '    (select coalesce(valor_juros, 0) from sp_rec_juros_aberto(tb' +
        '_recebimento.rec_empresa, tb_recebimento.rec_id, current_date)) ' +
        'as JUROS_ABERTO, '
      '    tb_cliente.cli_rsocial_nome'
      'from tb_bordero_residuo_rec'
      
        '   left outer join tb_recebimento on (tb_bordero_residuo_rec.bds' +
        'r_empresa = tb_recebimento.rec_empresa) and (tb_bordero_residuo_' +
        'rec.bdsr_recebimento = tb_recebimento.rec_id)'
      
        '   left outer join tb_cliente on (tb_recebimento.rec_empresa = t' +
        'b_cliente.cli_empresa) and (tb_recebimento.rec_cliente = tb_clie' +
        'nte.cli_id)'
      'where '
      '   ('
      '      (tb_bordero_residuo_rec.bdsr_empresa = :bdsr_empresa)'
      '   and '
      
        '      (tb_bordero_residuo_rec.bdsr_bordero_residuo = :bdsr_borde' +
        'ro_residuo)'
      '   )')
    Left = 96
    Top = 208
    ParamData = <
      item
        Name = 'BDSR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BDSR_BORDERO_RESIDUO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_BORDERO_RESIDUO_RECBDSR_EMPRESA: TIntegerField
      FieldName = 'BDSR_EMPRESA'
      Origin = 'BDSR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_RESIDUO_RECBDSR_BORDERO_RESIDUO: TIntegerField
      DisplayLabel = 'Border'#244' Residuo'
      FieldName = 'BDSR_BORDERO_RESIDUO'
      Origin = 'BDSR_BORDERO_RESIDUO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_RESIDUO_RECBDSR_SEQUECIAL: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'BDSR_SEQUECIAL'
      Origin = 'BDSR_SEQUECIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_BORDERO_RESIDUO_RECBDSR_RECEBIMENTO: TIntegerField
      DisplayLabel = 'C'#243'digo Rec.'
      FieldName = 'BDSR_RECEBIMENTO'
      Origin = 'BDSR_RECEBIMENTO'
    end
    object fdqryLISTA_BORDERO_RESIDUO_RECBDSR_VALOR: TBCDField
      DisplayLabel = 'Valor Aberto'
      FieldName = 'BDSR_VALOR'
      Origin = 'BDSR_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_RESIDUO_RECBDSR_VALOR_JUROS: TBCDField
      DisplayLabel = 'Valor Juros'
      FieldName = 'BDSR_VALOR_JUROS'
      Origin = 'BDSR_VALOR_JUROS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_RESIDUO_RECBDSR_VALOR_MULTA: TBCDField
      DisplayLabel = 'Valor Multa'
      FieldName = 'BDSR_VALOR_MULTA'
      Origin = 'BDSR_VALOR_MULTA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_RESIDUO_RECREC_CLIENTE: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cliente'
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_RESIDUO_RECREC_STATUS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status'
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_BORDERO_RESIDUO_RECREC_DT_EMISSAO: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_RESIDUO_RECREC_DT_VENCIMENTO: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Data Vencimento'
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_RESIDUO_RECREC_TIPO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo'
      FieldName = 'REC_TIPO'
      Origin = 'REC_TIPO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_BORDERO_RESIDUO_RECREC_DOCUMENTO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Documento'
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_RESIDUO_RECVALOR_DOCUMENTO: TBCDField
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
    object fdqryLISTA_BORDERO_RESIDUO_RECCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_BORDERO_RESIDUO_RECREC_VALOR_DESCONTO: TBCDField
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
    object fdqryLISTA_BORDERO_RESIDUO_RECREC_COBRAR_JUROS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C. Juros'
      FieldName = 'REC_COBRAR_JUROS'
      Origin = 'REC_COBRAR_JUROS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_BORDERO_RESIDUO_RECDIAS_ATRASO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'DIAS_ATRASO'
      Origin = 'DIAS_ATRASO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_RESIDUO_RECVALOR_TOTAL: TBCDField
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
    object fdqryLISTA_BORDERO_RESIDUO_RECREC_VALOR_ACRESCIMO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Acr'#233'scimo'
      DisplayWidth = 19
      FieldName = 'REC_VALOR_ACRESCIMO'
      Origin = 'REC_VALOR_ACRESCIMO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_RESIDUO_RECREC_BOLETO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Boleto'
      FieldName = 'REC_BOLETO'
      Origin = 'REC_BOLETO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_BORDERO_RESIDUO_RECREC_VALOR_MULTA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'REC_VALOR_MULTA'
      Origin = 'REC_VALOR_MULTA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_RESIDUO_RECJUROS_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'JUROS_ABERTO'
      Origin = 'JUROS_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryLISTA_BORDERO_RESIDUO_PAG: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoResiduo
    SQL.Strings = (
      'select '
      '    tb_bordero_residuo_pag.bdsp_empresa,'
      '    tb_bordero_residuo_pag.bdsp_bordero_residuo,'
      '    tb_bordero_residuo_pag.bdsp_sequencial,'
      '    tb_bordero_residuo_pag.bdsp_pagamento,'
      '    tb_bordero_residuo_pag.bdsp_valor,'
      
        '    coalesce(tb_pagamento.pag_valor_desconto, 0) as pag_valor_de' +
        'sconto, '
      
        '    coalesce(tb_pagamento.pag_valor_acrescimo, 0) as pag_valor_a' +
        'crescimo,'
      '    tb_pagamento.pag_status,'
      '    tb_pagamento.pag_conta_credito,'
      '    tb_pagamento.pag_fornecedor,'
      '    tb_pagamento.pag_dt_emissao,'
      '    tb_pagamento.pag_dt_vencimento,'
      '    tb_pagamento.pag_tipo,'
      '    tb_pagamento.pag_documento,'
      
        '    (coalesce(tb_pagamento.pag_valor, 0) - coalesce(tb_pagamento' +
        '.pag_valor_desconto, 0) + coalesce(tb_pagamento.pag_valor_acresc' +
        'imo, 0) ) as valor_documento,'
      '    tb_fornecedor.for_rsocial_nome'
      'from tb_bordero_residuo_pag'
      
        '   left outer join tb_pagamento on (tb_bordero_residuo_pag.bdsp_' +
        'empresa = tb_pagamento.pag_empresa) and (tb_bordero_residuo_pag.' +
        'bdsp_pagamento = tb_pagamento.pag_id)'
      
        '   left outer join tb_fornecedor on (tb_pagamento.pag_fornecedor' +
        ' = tb_fornecedor.for_id) and (tb_pagamento.pag_fornecedor = tb_f' +
        'ornecedor.for_id)'
      'where '
      '   ('
      '      (tb_bordero_residuo_pag.bdsp_empresa = :bdsp_empresa)'
      '   and '
      
        '      (tb_bordero_residuo_pag.bdsp_bordero_residuo = :bdsp_borde' +
        'ro_residuo)'
      '   )')
    Left = 297
    Top = 208
    ParamData = <
      item
        Name = 'BDSP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BDSP_BORDERO_RESIDUO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_BORDERO_RESIDUO_PAGBDSP_EMPRESA: TIntegerField
      FieldName = 'BDSP_EMPRESA'
      Origin = 'BDSP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_RESIDUO_PAGBDSP_BORDERO_RESIDUO: TIntegerField
      FieldName = 'BDSP_BORDERO_RESIDUO'
      Origin = 'BDSP_BORDERO_RESIDUO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_RESIDUO_PAGBDSP_SEQUENCIAL: TIntegerField
      FieldName = 'BDSP_SEQUENCIAL'
      Origin = 'BDSP_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_RESIDUO_PAGBDSP_PAGAMENTO: TIntegerField
      FieldName = 'BDSP_PAGAMENTO'
      Origin = 'BDSP_PAGAMENTO'
    end
    object fdqryLISTA_BORDERO_RESIDUO_PAGBDSP_VALOR: TBCDField
      FieldName = 'BDSP_VALOR'
      Origin = 'BDSP_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_RESIDUO_PAGPAG_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PAG_STATUS'
      Origin = 'PAG_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_BORDERO_RESIDUO_PAGPAG_FORNECEDOR: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PAG_FORNECEDOR'
      Origin = 'PAG_FORNECEDOR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_RESIDUO_PAGPAG_DT_EMISSAO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'PAG_DT_EMISSAO'
      Origin = 'PAG_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_RESIDUO_PAGPAG_DT_VENCIMENTO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'PAG_DT_VENCIMENTO'
      Origin = 'PAG_DT_VENCIMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_RESIDUO_PAGPAG_TIPO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PAG_TIPO'
      Origin = 'PAG_TIPO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_BORDERO_RESIDUO_PAGPAG_DOCUMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PAG_DOCUMENTO'
      Origin = 'PAG_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_RESIDUO_PAGVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_RESIDUO_PAGFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_BORDERO_RESIDUO_PAGPAG_VALOR_DESCONTO: TBCDField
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
    object fdqryLISTA_BORDERO_RESIDUO_PAGPAG_VALOR_ACRESCIMO: TBCDField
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
    object fdqryLISTA_BORDERO_RESIDUO_PAGPAG_CONTA_CREDITO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PAG_CONTA_CREDITO'
      Origin = 'PAG_CONTA_CREDITO'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object dsLISTA_BORDERO_RESIDUO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_BORDERO_RESIDUO
    Left = 96
    Top = 144
  end
  object dsTB_BORDERO_RESIDUO: TDataSource
    DataSet = fdqryTB_BORDERO_RESIDUO
    Left = 297
    Top = 144
  end
  object dsLISTA_BORDERO_RESIDUO_REC: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_BORDERO_RESIDUO_REC
    Left = 96
    Top = 264
  end
  object dsLISTA_BORDERO_RESIDUO_PAG: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_BORDERO_RESIDUO_PAG
    Left = 295
    Top = 264
  end
  object fdqrySEL_RECEBIMENTOS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoResiduo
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
      '    tb_recebimento.rec_cliente,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_recebimento.rec_boleto,'
      '    tb_recebimento.rec_valor_multa,'
      '    tb_recebimento.rec_perc_comissao,'
      '    tb_recebimento.rec_valor_comissao,'
      '    tb_recebimento.rec_cobrar_juros,'
      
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
      
        '    (select coalesce(valor_juros, 0) from sp_rec_juros_aberto(tb' +
        '_recebimento.rec_empresa, tb_recebimento.rec_id, current_date)) ' +
        'as JUROS_ABERTO,'
      
        '    (select coalesce(valor_aberto, 0) from sp_recebimento_aberto' +
        '(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date' +
        ')) as VALOR_ABERTO'
      'from tb_recebimento'
      
        '  left outer join tb_cliente on (tb_recebimento.rec_empresa = tb' +
        '_cliente.cli_empresa) and (tb_recebimento.rec_cliente = tb_clien' +
        'te.cli_id)'
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_aberto = '#39'S'#39') '
      '   and '
      
        '    ( (select coalesce(valor_aberto, 0) from sp_recebimento_aber' +
        'to(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_da' +
        'te)) >= :valor_inicial and'
      
        '      (select coalesce(valor_aberto, 0) from sp_recebimento_aber' +
        'to(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_da' +
        'te)) <= :valor_final )'
      '   and'
      '      ('
      '        not exists'
      '           (select '#39#39' from tb_bordero_residuo_rec'
      
        '            where (tb_bordero_residuo_rec.bdsr_empresa = tb_rece' +
        'bimento.rec_empresa) and'
      
        '                  (tb_bordero_residuo_rec.bdsr_bordero_residuo =' +
        ' :bdsr_bordero_residuo) and'
      
        '                  (tb_bordero_residuo_rec.bdsr_recebimento = tb_' +
        'recebimento.rec_id))'
      '       )'
      '   )'
      'order by tb_recebimento.rec_dt_vencimento'
      '')
    Left = 504
    Top = 96
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'VALOR_INICIAL'
        DataType = ftBCD
        Precision = 18
        NumericScale = 2
        ParamType = ptInput
      end
      item
        Name = 'VALOR_FINAL'
        DataType = ftBCD
        Precision = 18
        NumericScale = 2
        ParamType = ptInput
      end
      item
        Name = 'BDSR_BORDERO_RESIDUO'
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
    object fdqrySEL_RECEBIMENTOSREC_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
    end
    object fdqrySEL_RECEBIMENTOSCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySEL_RECEBIMENTOSREC_EMPRESA: TIntegerField
      FieldName = 'REC_EMPRESA'
      Origin = 'REC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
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
      FieldName = 'DIAS_ATRASO'
      Origin = 'DIAS_ATRASO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqrySEL_RECEBIMENTOSJUROS_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Juros'
      FieldName = 'JUROS_ABERTO'
      Origin = 'JUROS_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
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
    object fdqrySEL_RECEBIMENTOSREC_COBRAR_JUROS: TStringField
      DisplayLabel = 'C. Juros'
      FieldName = 'REC_COBRAR_JUROS'
      Origin = 'REC_COBRAR_JUROS'
      Size = 1
    end
    object fdqrySEL_RECEBIMENTOSREC_BOLETO: TStringField
      DisplayLabel = 'Boleto'
      FieldName = 'REC_BOLETO'
      Origin = 'REC_BOLETO'
      Size = 1
    end
  end
  object dsSEL_RECEBIMENTOS: TDataSource
    DataSet = fdqrySEL_RECEBIMENTOS
    Left = 512
    Top = 152
  end
  object fdqrySEL_PAGAMENTOS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoResiduo
    SQL.Strings = (
      'select '
      '    tb_pagamento.pag_empresa,'
      '    tb_pagamento.pag_selecionado,'
      '    tb_pagamento.pag_tipo,'
      '    tb_pagamento.pag_status,'
      '    tb_pagamento.pag_id,'
      '    tb_pagamento.pag_documento,'
      '    tb_pagamento.pag_dt_emissao,'
      '    tb_pagamento.pag_dt_vencimento,'
      '    tb_pagamento.pag_fornecedor,'
      '    tb_fornecedor.for_rsocial_nome,'
      
        '    (coalesce(tb_pagamento.pag_valor, 0) - coalesce(tb_pagamento' +
        '.pag_valor_desconto, 0) + coalesce(tb_pagamento.pag_valor_acresc' +
        'imo, 0) ) valor_documento,'
      
        '    (select coalesce(valor_aberto, 0) from sp_pagamento_aberto(t' +
        'b_pagamento.pag_empresa, tb_pagamento.pag_id, current_date)) as ' +
        'VALOR_ABERTO'
      'from tb_pagamento'
      
        '  left outer join tb_fornecedor on (tb_pagamento.pag_empresa = t' +
        'b_fornecedor.for_empresa) and (tb_pagamento.pag_fornecedor = tb_' +
        'fornecedor.for_id)'
      'where '
      '   ('
      '      (tb_pagamento.pag_empresa = :pag_empresa)'
      '   and '
      '      (tb_pagamento.pag_aberto = '#39'S'#39')'
      '   and '
      
        '    ( (select coalesce(valor_aberto, 0) from sp_pagamento_aberto' +
        '(tb_pagamento.pag_empresa, tb_pagamento.pag_id, current_date)) >' +
        '= :valor_inicial and'
      
        '      (select coalesce(valor_aberto, 0) from sp_pagamento_aberto' +
        '(tb_pagamento.pag_empresa, tb_pagamento.pag_id, current_date)) <' +
        '= :valor_final )'
      '   and'
      '      ('
      '        not exists'
      '           (select '#39#39' from tb_bordero_residuo_pag'
      
        '            where (tb_bordero_residuo_pag.bdsp_empresa = tb_paga' +
        'mento.pag_empresa) and'
      
        '                  (tb_bordero_residuo_pag.bdsp_bordero_residuo =' +
        ' :bdsp_bordero_residuo) and'
      
        '                  (tb_bordero_residuo_pag.bdsp_pagamento = tb_pa' +
        'gamento.pag_id))'
      '       )'
      '   )'
      'order by tb_pagamento.pag_dt_vencimento'
      '')
    Left = 496
    Top = 216
    ParamData = <
      item
        Name = 'PAG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VALOR_INICIAL'
        DataType = ftBCD
        Precision = 18
        NumericScale = 2
        ParamType = ptInput
      end
      item
        Name = 'VALOR_FINAL'
        DataType = ftBCD
        Precision = 18
        NumericScale = 2
        ParamType = ptInput
      end
      item
        Name = 'BDSP_BORDERO_RESIDUO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqrySEL_PAGAMENTOSPAG_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'PAG_EMPRESA'
      Origin = 'PAG_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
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
      DisplayLabel = 'C'#243'digo Pgto'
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
    object fdqrySEL_PAGAMENTOSPAG_FORNECEDOR: TIntegerField
      DisplayLabel = 'Fornecedor'
      FieldName = 'PAG_FORNECEDOR'
      Origin = 'PAG_FORNECEDOR'
    end
    object fdqrySEL_PAGAMENTOSFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social/Nome'
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySEL_PAGAMENTOSVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Documento'
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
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
      Precision = 18
      Size = 2
    end
  end
  object dsSEL_PAGAMENTOS: TDataSource
    DataSet = fdqrySEL_PAGAMENTOS
    Left = 504
    Top = 272
  end
  object frxdbdtstREL_RESIDUO_REC: TfrxDBDataset
    UserName = 'frxDBDatasetREL_RESIDUO_REC'
    CloseDataSource = False
    FieldAliases.Strings = (
      'BDSR_EMPRESA=BDSR_EMPRESA'
      'BDSR_BORDERO_RESIDUO=BDSR_BORDERO_RESIDUO'
      'BDSR_SEQUECIAL=BDSR_SEQUECIAL'
      'BDSR_RECEBIMENTO=BDSR_RECEBIMENTO'
      'BDSR_VALOR=BDSR_VALOR'
      'REC_STATUS=REC_STATUS'
      'REC_CLIENTE=REC_CLIENTE'
      'REC_DT_EMISSAO=REC_DT_EMISSAO'
      'REC_DT_VENCIMENTO=REC_DT_VENCIMENTO'
      'REC_TIPO=REC_TIPO'
      'REC_DOCUMENTO=REC_DOCUMENTO'
      'VALOR_DOCUMENTO=VALOR_DOCUMENTO'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME')
    DataSet = fdqryREL_RESIDUO_REC
    BCDToCurrency = False
    DataSetOptions = []
    Left = 872
    Top = 104
  end
  object frxdbdtstREL_RESIDUO_PAG: TfrxDBDataset
    UserName = 'frxDBDatasetREL_RESIDUO_PAG'
    CloseDataSource = False
    FieldAliases.Strings = (
      'BDSP_EMPRESA=BDSP_EMPRESA'
      'BDSP_BORDERO_RESIDUO=BDSP_BORDERO_RESIDUO'
      'BDSP_SEQUENCIAL=BDSP_SEQUENCIAL'
      'BDSP_PAGAMENTO=BDSP_PAGAMENTO'
      'BDSP_VALOR=BDSP_VALOR'
      'PAG_STATUS=PAG_STATUS'
      'PAG_FORNECEDOR=PAG_FORNECEDOR'
      'PAG_DT_EMISSAO=PAG_DT_EMISSAO'
      'PAG_DT_VENCIMENTO=PAG_DT_VENCIMENTO'
      'PAG_TIPO=PAG_TIPO'
      'PAG_DOCUMENTO=PAG_DOCUMENTO'
      'VALOR_DOCUMENTO=VALOR_DOCUMENTO'
      'FOR_RSOCIAL_NOME=FOR_RSOCIAL_NOME')
    DataSet = fdqryREL_RESIDUO_PAG
    BCDToCurrency = False
    DataSetOptions = []
    Left = 880
    Top = 168
  end
  object frxrprtREL_BORDERO_RESIDUO: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 42089.643773842600000000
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
      '  mmoLinha2.Color := clWhite;  '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 880
    Top = 232
    Datasets = <
      item
        DataSet = frxdbdtstREL_RESIDUO
        DataSetName = 'frxDBDatasetREL_RESIDUO'
      end
      item
        DataSet = frxdbdtstREL_RESIDUO_PAG
        DataSetName = 'frxDBDatasetREL_RESIDUO_PAG'
      end
      item
        DataSet = frxdbdtstREL_RESIDUO_REC
        DataSetName = 'frxDBDatasetREL_RESIDUO_REC'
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
    object Page1: TfrxReportPage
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
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677165350000000000
        Top = 291.023810000000000000
        Width = 1046.929810000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstREL_RESIDUO_REC
        DataSetName = 'frxDBDatasetREL_RESIDUO_REC'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 22.677165350000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Top = 3.889763780000010000
          Width = 109.606370000000000000
          Height = 15.118120000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_RESIDUO_REC."REC_STATUS"]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 111.669140000000000000
          Top = 3.889763780000010000
          Width = 83.149660000000000000
          Height = 15.118120000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_RESIDUO_REC."REC_TIPO"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 198.039270000000000000
          Top = 3.889763780000010000
          Width = 83.149660000000000000
          Height = 15.118120000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_RESIDUO_REC."REC_DOCUMENTO"]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 284.338590000000000000
          Top = 3.889763780000010000
          Width = 83.149606300000000000
          Height = 15.118120000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_RESIDUO_REC."REC_DT_EMISSAO"]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 370.267780000000000000
          Top = 3.889763780000010000
          Width = 83.149606300000000000
          Height = 15.118120000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_RESIDUO_REC."REC_DT_VENCIMENTO"]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 456.196970000000000000
          Top = 3.889763780000010000
          Width = 102.047310000000000000
          Height = 15.118120000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_RESIDUO_REC."VALOR_DOCUMENTO"]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 561.189240000000000000
          Top = 3.889763780000010000
          Width = 483.779840000000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetREL_RESIDUO_REC."REC_CLIENTE">] - [<frxDBDatasetRE' +
              'L_RESIDUO_REC."CLI_RSOCIAL_NOME">]')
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
        Height = 132.283593940000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 687.653990000000000000
          Top = 35.015745590000000000
          Width = 359.055350000000000000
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
          Left = 687.653990000000000000
          Top = 64.251966060000000000
          Width = 359.055350000000000000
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
          Left = 1.559060000000000000
          Top = 3.779530000000000000
          Width = 676.535870000000000000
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
          Top = 38.015770000000000000
          Width = 676.535870000000000000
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
          Top = 68.031540000000000000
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
          Left = 687.654221890000000000
          Top = 7.779530000000000000
          Width = 359.055118110000000000
          Height = 18.897637800000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[vNomeEmpresa]')
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Top = 86.929190000000000000
          Width = 1046.929810000000000000
          Height = 45.354311180000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 1.716760000000000000
          Top = 88.015770000000000000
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
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 90.031540000000000000
          Top = 88.015770000000000000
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
            '[frxDBDatasetREL_RESIDUO."BDS_DT_EMISSAO"]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 1.125850000000000000
          Top = 111.015770000000000000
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
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 52.157390000000000000
          Top = 110.692950000000000000
          Width = 132.283550000000000000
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
            '[frxDBDatasetREL_RESIDUO."BDS_STATUS"]')
          ParentFont = False
        end
      end
      object MasterData2: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 415.748300000000000000
        Width = 1046.929810000000000000
        OnBeforePrint = 'MasterData2OnBeforePrint'
        DataSet = frxdbdtstREL_RESIDUO_PAG
        DataSetName = 'frxDBDatasetREL_RESIDUO_PAG'
        RowCount = 0
        object mmoLinha2: TfrxMemoView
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
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Top = 3.779530000000020000
          Width = 109.606370000000000000
          Height = 15.118120000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_RESIDUO_PAG."PAG_STATUS"]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 111.669140000000000000
          Top = 3.779530000000020000
          Width = 83.149660000000000000
          Height = 15.118120000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_RESIDUO_PAG."PAG_TIPO"]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 198.039270000000000000
          Top = 3.779530000000020000
          Width = 83.149660000000000000
          Height = 15.118120000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_RESIDUO_PAG."PAG_DOCUMENTO"]')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Left = 284.338590000000000000
          Top = 3.779530000000020000
          Width = 83.149606300000000000
          Height = 15.118120000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_RESIDUO_PAG."PAG_DT_EMISSAO"]')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          AllowVectorExport = True
          Left = 370.267780000000000000
          Top = 3.779530000000020000
          Width = 83.149606300000000000
          Height = 15.118120000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_RESIDUO_PAG."PAG_DT_VENCIMENTO"]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          AllowVectorExport = True
          Left = 456.196970000000000000
          Top = 3.779530000000020000
          Width = 102.047310000000000000
          Height = 15.118120000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_RESIDUO_PAG."VALOR_DOCUMENTO"]')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          AllowVectorExport = True
          Left = 561.189240000000000000
          Top = 3.779530000000020000
          Width = 483.779840000000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetREL_RESIDUO_PAG."PAG_FORNECEDOR">] - [<frxDBDatase' +
              'tREL_RESIDUO_PAG."FOR_RSOCIAL_NOME">]')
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
        Height = 55.181102360000000000
        Top = 211.653680000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBDatasetREL_RESIDUO_REC."BDSR_EMPRESA"'
        object Memo25: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 55.181102360000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 1.716760000000000000
          Width = 1043.150280000000000000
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
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Top = 36.015770000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Status Rcbto')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 111.669140000000000000
          Top = 36.015770000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Tipo Rcbto')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 198.039270000000000000
          Top = 36.015770000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'd. Rcbto')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 284.338590000000000000
          Top = 36.015770000000000000
          Width = 83.149606300000000000
          Height = 18.897650000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Emiss'#227'o')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 370.267780000000000000
          Top = 36.015770000000000000
          Width = 83.149606300000000000
          Height = 18.897650000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Vencimento')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 456.196970000000000000
          Top = 36.015770000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Documento')
          ParentFont = False
        end
        object Memo70: TfrxMemoView
          AllowVectorExport = True
          Left = 561.189240000000000000
          Top = 36.015770000000000000
          Width = 483.779840000000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Cliente')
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
        Height = 55.181102360000000000
        Top = 336.378170000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBDatasetREL_RESIDUO_PAG."BDSP_EMPRESA"'
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 1.716760000000000000
          Width = 1043.150280000000000000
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
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Top = 36.015770000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Status Pgto')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 111.669140000000000000
          Top = 36.015770000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Tipo Pgto')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 198.039270000000000000
          Top = 36.015770000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'd. Pgto')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 284.338590000000000000
          Top = 36.015770000000000000
          Width = 83.149606300000000000
          Height = 18.897650000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Emiss'#227'o')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 370.267780000000000000
          Top = 36.015770000000000000
          Width = 83.149606300000000000
          Height = 18.897650000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Vencimento')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 456.196970000000000000
          Top = 36.015770000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Documento')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 561.189240000000000000
          Top = 36.015770000000000000
          Width = 483.779840000000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Fornecedor')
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
        Top = 498.897960000000000000
        Width = 1046.929810000000000000
        object frxDBDatasetREL_BORDERO_PAGBDP_VALOR_TOTAL_PAGAR: TfrxMemoView
          AllowVectorExport = True
          Left = 1.716760000000000000
          Top = 55.692950000000000000
          Width = 128.503937010000000000
          Height = 18.897650000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_RESIDUO."BDS_QTDE_REC"]')
          ParentFont = False
        end
        object Memo75: TfrxMemoView
          AllowVectorExport = True
          Left = 1.716760000000000000
          Top = 36.795300000000000000
          Width = 128.503937010000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Qtde Rcbto')
          ParentFont = False
        end
        object Memo76: TfrxMemoView
          AllowVectorExport = True
          Left = 134.346630000000000000
          Top = 36.795300000000000000
          Width = 128.503937010000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Valor Rcbto')
          ParentFont = False
        end
        object Memo77: TfrxMemoView
          AllowVectorExport = True
          Left = 264.346630000000000000
          Top = 36.795300000000000000
          Width = 128.503937010000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Qtde Cr'#233'dito Rcbto')
          ParentFont = False
        end
        object Memo78: TfrxMemoView
          AllowVectorExport = True
          Left = 134.346630000000000000
          Top = 55.692950000000000000
          Width = 128.503937010000000000
          Height = 18.897650000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_RESIDUO."BDS_VALOR_REC"]')
          ParentFont = False
        end
        object Memo79: TfrxMemoView
          AllowVectorExport = True
          Left = 264.346630000000000000
          Top = 55.692950000000000000
          Width = 128.503937010000000000
          Height = 18.897650000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_RESIDUO."BDS_QTDE_CREDITO_REC"]')
          ParentFont = False
        end
        object Memo80: TfrxMemoView
          AllowVectorExport = True
          Left = 395.260050000000000000
          Top = 55.692950000000000000
          Width = 128.503937010000000000
          Height = 18.897650000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_RESIDUO."BDS_VALOR_CREDITO_REC"]')
          ParentFont = False
        end
        object Memo81: TfrxMemoView
          AllowVectorExport = True
          Left = 395.260050000000000000
          Top = 36.795300000000000000
          Width = 128.503937010000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Vlr Cr'#233'dito Rcbto')
          ParentFont = False
        end
        object Memo82: TfrxMemoView
          AllowVectorExport = True
          Left = 526.307360000000000000
          Top = 36.795300000000000000
          Width = 128.503937010000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Qtde Pgto')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo83: TfrxMemoView
          AllowVectorExport = True
          Left = 657.236550000000000000
          Top = 36.795300000000000000
          Width = 128.503937010000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Valor Pgto')
          ParentFont = False
        end
        object Memo84: TfrxMemoView
          AllowVectorExport = True
          Left = 526.307360000000000000
          Top = 55.692950000000000000
          Width = 128.503937010000000000
          Height = 18.897650000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_RESIDUO."BDS_QTDE_PAG"]')
          ParentFont = False
        end
        object Memo85: TfrxMemoView
          AllowVectorExport = True
          Left = 657.236550000000000000
          Top = 55.692950000000000000
          Width = 128.503937010000000000
          Height = 18.897650000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_RESIDUO."BDS_VALOR_PAG"]')
          ParentFont = False
        end
        object Memo86: TfrxMemoView
          AllowVectorExport = True
          Left = 787.739979290000000000
          Top = 55.692950000000000000
          Width = 128.503937010000000000
          Height = 18.897650000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_RESIDUO."BDS_QTDE_CREDITO_PAG"]')
          ParentFont = False
        end
        object Memo87: TfrxMemoView
          AllowVectorExport = True
          Left = 787.739979290000000000
          Top = 36.795300000000000000
          Width = 128.503937010000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Qtde Cr'#233'dito Pgto')
          ParentFont = False
        end
        object mmTituloDif: TfrxMemoView
          AllowVectorExport = True
          Left = 918.425872990000000000
          Top = 36.795300000000000000
          Width = 128.503937010000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Vlr Cr'#233'dito Pgto')
          ParentFont = False
        end
        object mmTotalDif: TfrxMemoView
          AllowVectorExport = True
          Left = 918.425872990000000000
          Top = 55.692950000000000000
          Width = 128.503937010000000000
          Height = 18.897650000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_RESIDUO."BDS_VALOR_CREDITO_PAG"]')
          ParentFont = False
        end
        object Memo73: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Width = 1046.929810000000000000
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
  object fdqryREL_RESIDUO_REC: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoResiduo
    SQL.Strings = (
      'select '
      '    tb_bordero_residuo_rec.bdsr_empresa,'
      '    tb_bordero_residuo_rec.bdsr_bordero_residuo,'
      '    tb_bordero_residuo_rec.bdsr_sequecial,'
      '    tb_bordero_residuo_rec.bdsr_recebimento,'
      '    tb_bordero_residuo_rec.bdsr_valor,'
      '    case tb_recebimento.rec_status when '#39'AB'#39' then '#39'ABERTO'#39
      
        '                                   when '#39'CN'#39' then '#39'CANCELADO'#39'   ' +
        '        '
      '                                   when '#39'BX'#39' then '#39'BAIXADO'#39
      
        '                                   when '#39'PB'#39' then '#39'PARC. BAIXADO' +
        #39
      '                                   when '#39'BL'#39' then '#39'BOLETO'#39
      '                                   when '#39'PC'#39' then '#39'PAGO CARTAO'#39
      '    end as rec_status,'
      '    tb_recebimento.rec_cliente,'
      '    tb_recebimento.rec_dt_emissao,'
      '    tb_recebimento.rec_dt_vencimento,'
      '    case tb_recebimento.rec_tipo when '#39'DP'#39' then '#39'DUPLICATA'#39
      '                                 when '#39'JR'#39' then '#39'JUROS'#39
      '                                 when '#39'CR'#39' then '#39'CREDITO'#39
      '    end as rec_tipo,'
      '    tb_recebimento.rec_documento,'
      
        '    (coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_recebim' +
        'ento.rec_valor_desconto, 0) + coalesce(tb_recebimento.rec_valor_' +
        'acrescimo, 0) ) as valor_documento,'
      '    tb_cliente.cli_rsocial_nome'
      'from tb_bordero_residuo_rec'
      
        '   left outer join tb_recebimento on (tb_bordero_residuo_rec.bds' +
        'r_empresa = tb_recebimento.rec_empresa) and (tb_bordero_residuo_' +
        'rec.bdsr_recebimento = tb_recebimento.rec_id)'
      
        '   left outer join tb_cliente on (tb_recebimento.rec_empresa = t' +
        'b_cliente.cli_empresa) and (tb_recebimento.rec_cliente = tb_clie' +
        'nte.cli_id)'
      'where '
      '   ('
      '      (tb_bordero_residuo_rec.bdsr_empresa = :bdsr_empresa)'
      '   and '
      
        '      (tb_bordero_residuo_rec.bdsr_bordero_residuo = :bdsr_borde' +
        'ro)'
      '   )')
    Left = 704
    Top = 96
    ParamData = <
      item
        Name = 'BDSR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BDSR_BORDERO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryREL_RESIDUO_RECBDSR_EMPRESA: TIntegerField
      FieldName = 'BDSR_EMPRESA'
      Origin = 'BDSR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_RESIDUO_RECBDSR_BORDERO_RESIDUO: TIntegerField
      FieldName = 'BDSR_BORDERO_RESIDUO'
      Origin = 'BDSR_BORDERO_RESIDUO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_RESIDUO_RECBDSR_SEQUECIAL: TIntegerField
      FieldName = 'BDSR_SEQUECIAL'
      Origin = 'BDSR_SEQUECIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_RESIDUO_RECBDSR_RECEBIMENTO: TIntegerField
      FieldName = 'BDSR_RECEBIMENTO'
      Origin = 'BDSR_RECEBIMENTO'
    end
    object fdqryREL_RESIDUO_RECBDSR_VALOR: TFMTBCDField
      FieldName = 'BDSR_VALOR'
      Origin = 'BDSR_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryREL_RESIDUO_RECREC_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 13
    end
    object fdqryREL_RESIDUO_RECREC_CLIENTE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_RESIDUO_RECREC_DT_EMISSAO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_RESIDUO_RECREC_DT_VENCIMENTO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_RESIDUO_RECREC_TIPO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REC_TIPO'
      Origin = 'REC_TIPO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 9
    end
    object fdqryREL_RESIDUO_RECREC_DOCUMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_RESIDUO_RECVALOR_DOCUMENTO: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_RESIDUO_RECCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object fdqryREL_RESIDUO_PAG: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoResiduo
    SQL.Strings = (
      'select '
      '    tb_bordero_residuo_pag.bdsp_empresa,'
      '    tb_bordero_residuo_pag.bdsp_bordero_residuo,'
      '    tb_bordero_residuo_pag.bdsp_sequencial,'
      '    tb_bordero_residuo_pag.bdsp_pagamento,'
      '    tb_bordero_residuo_pag.bdsp_valor,'
      '    case tb_pagamento.pag_status when '#39'AB'#39' then '#39'ABERTO'#39
      
        '                                   when '#39'CN'#39' then '#39'CANCELADO'#39'   ' +
        '        '
      '                                   when '#39'BX'#39' then '#39'BAIXADO'#39
      
        '                                   when '#39'PB'#39' then '#39'PARC. BAIXADO' +
        #39
      '                                   when '#39'BL'#39' then '#39'BOLETO'#39
      '                                   when '#39'PC'#39' then '#39'PAGO CARTAO'#39
      '    end as pag_status,'
      '    tb_pagamento.pag_fornecedor,'
      '    tb_pagamento.pag_dt_emissao,'
      '    tb_pagamento.pag_dt_vencimento,'
      '    case tb_pagamento.pag_tipo when '#39'DP'#39' then '#39'DUPLICATA'#39
      '                                 when '#39'JR'#39' then '#39'JUROS'#39
      '                                 when '#39'CR'#39' then '#39'CREDITO'#39
      '    end as pag_tipo,'
      '    tb_pagamento.pag_documento,'
      
        '    (coalesce(tb_pagamento.pag_valor, 0) - coalesce(tb_pagamento' +
        '.pag_valor_desconto, 0) + coalesce(tb_pagamento.pag_valor_acresc' +
        'imo, 0) ) as valor_documento,'
      '    tb_fornecedor.for_rsocial_nome'
      'from tb_bordero_residuo_pag'
      
        '   left outer join tb_pagamento on (tb_bordero_residuo_pag.bdsp_' +
        'empresa = tb_pagamento.pag_empresa) and (tb_bordero_residuo_pag.' +
        'bdsp_pagamento = tb_pagamento.pag_id)'
      
        '   left outer join tb_fornecedor on (tb_pagamento.pag_fornecedor' +
        ' = tb_fornecedor.for_id) and (tb_pagamento.pag_fornecedor = tb_f' +
        'ornecedor.for_id)'
      'where '
      '   ('
      '      (tb_bordero_residuo_pag.bdsp_empresa = :bdsp_empresa)'
      '   and '
      
        '      (tb_bordero_residuo_pag.bdsp_bordero_residuo = :bdsp_borde' +
        'ro)'
      '   )')
    Left = 705
    Top = 168
    ParamData = <
      item
        Name = 'BDSP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BDSP_BORDERO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryREL_RESIDUO_PAGBDSP_EMPRESA: TIntegerField
      FieldName = 'BDSP_EMPRESA'
      Origin = 'BDSP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_RESIDUO_PAGBDSP_BORDERO_RESIDUO: TIntegerField
      FieldName = 'BDSP_BORDERO_RESIDUO'
      Origin = 'BDSP_BORDERO_RESIDUO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_RESIDUO_PAGBDSP_SEQUENCIAL: TIntegerField
      FieldName = 'BDSP_SEQUENCIAL'
      Origin = 'BDSP_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_RESIDUO_PAGBDSP_PAGAMENTO: TIntegerField
      FieldName = 'BDSP_PAGAMENTO'
      Origin = 'BDSP_PAGAMENTO'
    end
    object fdqryREL_RESIDUO_PAGBDSP_VALOR: TBCDField
      FieldName = 'BDSP_VALOR'
      Origin = 'BDSP_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryREL_RESIDUO_PAGPAG_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PAG_STATUS'
      Origin = 'PAG_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 13
    end
    object fdqryREL_RESIDUO_PAGPAG_FORNECEDOR: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PAG_FORNECEDOR'
      Origin = 'PAG_FORNECEDOR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_RESIDUO_PAGPAG_DT_EMISSAO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'PAG_DT_EMISSAO'
      Origin = 'PAG_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_RESIDUO_PAGPAG_DT_VENCIMENTO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'PAG_DT_VENCIMENTO'
      Origin = 'PAG_DT_VENCIMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_RESIDUO_PAGPAG_TIPO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PAG_TIPO'
      Origin = 'PAG_TIPO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 9
    end
    object fdqryREL_RESIDUO_PAGPAG_DOCUMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PAG_DOCUMENTO'
      Origin = 'PAG_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_RESIDUO_PAGVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_RESIDUO_PAGFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object fdqryREL_RESIDUO: TFDQuery
    OnCalcFields = fdqryTB_BORDERO_RESIDUOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoResiduo
    SQL.Strings = (
      'select '
      '    tb_bordero_residuo.bds_empresa,'
      '    tb_bordero_residuo.bds_id,'
      '    tb_bordero_residuo.bds_tipo,'
      '    tb_bordero_residuo.bds_dt_lancamento,'
      '    tb_bordero_residuo.bds_dt_emissao,'
      '    tb_bordero_residuo.bds_qtde_rec,'
      '    tb_bordero_residuo.bds_valor_rec,'
      '    tb_bordero_residuo.bds_qtde_credito_rec,'
      '    tb_bordero_residuo.bds_valor_credito_rec,'
      '    tb_bordero_residuo.bds_qtde_pag,'
      '    tb_bordero_residuo.bds_valor_pag,'
      '    tb_bordero_residuo.bds_qtde_credito_pag,'
      '    tb_bordero_residuo.bds_valor_credito_pag,'
      '    case tb_bordero_residuo.bds_status when '#39'A'#39' then '#39'ATIVO'#39
      '                                       when '#39'C'#39' then '#39'CANCELADO'#39
      '    end as bds_status,'
      '    tb_bordero_residuo.bds_usuario'
      'from tb_bordero_residuo'
      'where '
      '   ('
      '      (tb_bordero_residuo.bds_empresa = :bds_empresa)'
      '   and '
      '      (tb_bordero_residuo.bds_id = :bds_id)'
      '   )'
      '')
    Left = 705
    Top = 32
    ParamData = <
      item
        Name = 'BDS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BDS_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryREL_RESIDUOBDS_EMPRESA: TIntegerField
      FieldName = 'BDS_EMPRESA'
      Origin = 'BDS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_RESIDUOBDS_ID: TIntegerField
      FieldName = 'BDS_ID'
      Origin = 'BDS_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_RESIDUOBDS_TIPO: TStringField
      FieldName = 'BDS_TIPO'
      Origin = 'BDS_TIPO'
      Size = 1
    end
    object sqltmstmpfldREL_RESIDUOBDS_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'BDS_DT_LANCAMENTO'
      Origin = 'BDS_DT_LANCAMENTO'
    end
    object fdqryREL_RESIDUOBDS_DT_EMISSAO: TDateField
      FieldName = 'BDS_DT_EMISSAO'
      Origin = 'BDS_DT_EMISSAO'
    end
    object fdqryREL_RESIDUOBDS_QTDE_REC: TIntegerField
      FieldName = 'BDS_QTDE_REC'
      Origin = 'BDS_QTDE_REC'
    end
    object fdqryREL_RESIDUOBDS_VALOR_REC: TBCDField
      FieldName = 'BDS_VALOR_REC'
      Origin = 'BDS_VALOR_REC'
      Precision = 18
      Size = 2
    end
    object fdqryREL_RESIDUOBDS_QTDE_CREDITO_REC: TIntegerField
      FieldName = 'BDS_QTDE_CREDITO_REC'
      Origin = 'BDS_QTDE_CREDITO_REC'
    end
    object fdqryREL_RESIDUOBDS_VALOR_CREDITO_REC: TBCDField
      FieldName = 'BDS_VALOR_CREDITO_REC'
      Origin = 'BDS_VALOR_CREDITO_REC'
      Precision = 18
      Size = 2
    end
    object fdqryREL_RESIDUOBDS_QTDE_PAG: TIntegerField
      FieldName = 'BDS_QTDE_PAG'
      Origin = 'BDS_QTDE_PAG'
    end
    object fdqryREL_RESIDUOBDS_VALOR_PAG: TBCDField
      FieldName = 'BDS_VALOR_PAG'
      Origin = 'BDS_VALOR_PAG'
      Precision = 18
      Size = 2
    end
    object fdqryREL_RESIDUOBDS_QTDE_CREDITO_PAG: TIntegerField
      FieldName = 'BDS_QTDE_CREDITO_PAG'
      Origin = 'BDS_QTDE_CREDITO_PAG'
    end
    object fdqryREL_RESIDUOBDS_VALOR_CREDITO_PAG: TBCDField
      FieldName = 'BDS_VALOR_CREDITO_PAG'
      Origin = 'BDS_VALOR_CREDITO_PAG'
      Precision = 18
      Size = 2
    end
    object fdqryREL_RESIDUOBDS_USUARIO: TIntegerField
      FieldName = 'BDS_USUARIO'
      Origin = 'BDS_USUARIO'
    end
    object fdqryREL_RESIDUOBDS_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'BDS_STATUS'
      Origin = 'BDS_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 9
    end
  end
  object frxdbdtstREL_RESIDUO: TfrxDBDataset
    UserName = 'frxDBDatasetREL_RESIDUO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'BDS_EMPRESA=BDS_EMPRESA'
      'BDS_ID=BDS_ID'
      'BDS_TIPO=BDS_TIPO'
      'BDS_DT_LANCAMENTO=BDS_DT_LANCAMENTO'
      'BDS_DT_EMISSAO=BDS_DT_EMISSAO'
      'BDS_QTDE_REC=BDS_QTDE_REC'
      'BDS_VALOR_REC=BDS_VALOR_REC'
      'BDS_QTDE_CREDITO_REC=BDS_QTDE_CREDITO_REC'
      'BDS_VALOR_CREDITO_REC=BDS_VALOR_CREDITO_REC'
      'BDS_QTDE_PAG=BDS_QTDE_PAG'
      'BDS_VALOR_PAG=BDS_VALOR_PAG'
      'BDS_QTDE_CREDITO_PAG=BDS_QTDE_CREDITO_PAG'
      'BDS_VALOR_CREDITO_PAG=BDS_VALOR_CREDITO_PAG'
      'BDS_STATUS=BDS_STATUS'
      'BDS_USUARIO=BDS_USUARIO'
      'FC_QTDE_REC=FC_QTDE_REC'
      'FC_VALOR_REC=FC_VALOR_REC'
      'FC_QTDE_CREDITO_REC=FC_QTDE_CREDITO_REC'
      'FC_VALOR_CREDITO_REC=FC_VALOR_CREDITO_REC'
      'FC_QTDE_PAG=FC_QTDE_PAG'
      'FC_VALOR_PAG=FC_VALOR_PAG'
      'FC_QTDE_CREDITO_PAG=FC_QTDE_CREDITO_PAG'
      'FC_VALOR_CREDITO_PAG=FC_VALOR_CREDITO_PAG')
    DataSet = fdqryREL_RESIDUO
    BCDToCurrency = False
    DataSetOptions = []
    Left = 872
    Top = 32
  end
  object fdqryREL_RESIDUO_RECBTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoResiduo
    SQL.Strings = (
      'select '
      '    tb_bordero_residuo_rec.bdsr_empresa,'
      '    tb_bordero_residuo_rec.bdsr_bordero_residuo,'
      '    tb_bordero_residuo_rec.bdsr_sequecial,'
      '    tb_bordero_residuo_rec.bdsr_recebimento,'
      '    tb_bordero_residuo_rec.bdsr_valor,'
      '    case tb_recebimento.rec_status when '#39'AB'#39' then '#39'ABERTO'#39
      
        '                                   when '#39'CN'#39' then '#39'CANCELADO'#39'   ' +
        '        '
      '                                   when '#39'BX'#39' then '#39'BAIXADO'#39
      
        '                                   when '#39'PB'#39' then '#39'PARC. BAIXADO' +
        #39
      '                                   when '#39'BL'#39' then '#39'BOLETO'#39
      '                                   when '#39'PC'#39' then '#39'PAGO CARTAO'#39
      '    end as rec_status,'
      '    tb_recebimento.rec_cliente,'
      '    tb_recebimento.rec_dt_emissao,'
      '    tb_recebimento.rec_dt_vencimento,'
      '    case tb_recebimento.rec_tipo when '#39'DP'#39' then '#39'DUPLICATA'#39
      '                                 when '#39'JR'#39' then '#39'JUROS'#39
      '                                 when '#39'CR'#39' then '#39'CREDITO'#39
      '    end as rec_tipo,'
      '    tb_recebimento.rec_documento,'
      
        '    (coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_recebim' +
        'ento.rec_valor_desconto, 0) + coalesce(tb_recebimento.rec_valor_' +
        'acrescimo, 0) ) as valor_documento,'
      '    tb_cliente.cli_rsocial_nome'
      'from tb_bordero_residuo_rec'
      
        '   left outer join tb_bordero_residuo on (tb_bordero_residuo_rec' +
        '.bdsr_empresa = tb_bordero_residuo.bds_empresa) and (tb_bordero_' +
        'residuo_rec.bdsr_bordero_residuo = tb_bordero_residuo.bds_id)'
      
        '   left outer join tb_recebimento on (tb_bordero_residuo_rec.bds' +
        'r_empresa = tb_recebimento.rec_empresa) and (tb_bordero_residuo_' +
        'rec.bdsr_recebimento = tb_recebimento.rec_id)'
      
        '   left outer join tb_cliente on (tb_recebimento.rec_empresa = t' +
        'b_cliente.cli_empresa) and (tb_recebimento.rec_cliente = tb_clie' +
        'nte.cli_id)'
      'where '
      '   ('
      '      (tb_bordero_residuo_rec.bdsr_empresa = :bdsr_empresa)'
      '   and '
      
        '      (tb_bordero_residuo.bds_dt_emissao between :data_inicial a' +
        'nd :data_final)'
      '   and'
      '      (tb_bordero_residuo.bds_status = :bdsr_status)'
      '   and'
      '      (tb_bordero_residuo.bds_tipo = '#39'R'#39' )'
      '   )')
    Left = 704
    Top = 240
    ParamData = <
      item
        Name = 'BDSR_EMPRESA'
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
        Name = 'BDSR_STATUS'
        ParamType = ptInput
      end>
    object fdqryREL_RESIDUO_RECBTOBDSR_EMPRESA: TIntegerField
      FieldName = 'BDSR_EMPRESA'
      Origin = 'BDSR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_RESIDUO_RECBTOBDSR_BORDERO_RESIDUO: TIntegerField
      FieldName = 'BDSR_BORDERO_RESIDUO'
      Origin = 'BDSR_BORDERO_RESIDUO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_RESIDUO_RECBTOBDSR_SEQUECIAL: TIntegerField
      FieldName = 'BDSR_SEQUECIAL'
      Origin = 'BDSR_SEQUECIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_RESIDUO_RECBTOBDSR_RECEBIMENTO: TIntegerField
      FieldName = 'BDSR_RECEBIMENTO'
      Origin = 'BDSR_RECEBIMENTO'
    end
    object fdqryREL_RESIDUO_RECBTOBDSR_VALOR: TBCDField
      FieldName = 'BDSR_VALOR'
      Origin = 'BDSR_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryREL_RESIDUO_RECBTOREC_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 13
    end
    object fdqryREL_RESIDUO_RECBTOREC_CLIENTE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_RESIDUO_RECBTOREC_DT_EMISSAO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_RESIDUO_RECBTOREC_DT_VENCIMENTO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_RESIDUO_RECBTOREC_TIPO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REC_TIPO'
      Origin = 'REC_TIPO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 9
    end
    object fdqryREL_RESIDUO_RECBTOREC_DOCUMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_RESIDUO_RECBTOVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_RESIDUO_RECBTOCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object frxdbdtstREL_RESIDUO_RECBTO: TfrxDBDataset
    UserName = 'frxDBDatasetREL_RESIDUO_RECBTO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'BDSR_EMPRESA=BDSR_EMPRESA'
      'BDSR_BORDERO_RESIDUO=BDSR_BORDERO_RESIDUO'
      'BDSR_SEQUECIAL=BDSR_SEQUECIAL'
      'BDSR_RECEBIMENTO=BDSR_RECEBIMENTO'
      'BDSR_VALOR=BDSR_VALOR'
      'REC_STATUS=REC_STATUS'
      'REC_CLIENTE=REC_CLIENTE'
      'REC_DT_EMISSAO=REC_DT_EMISSAO'
      'REC_DT_VENCIMENTO=REC_DT_VENCIMENTO'
      'REC_TIPO=REC_TIPO'
      'REC_DOCUMENTO=REC_DOCUMENTO'
      'VALOR_DOCUMENTO=VALOR_DOCUMENTO'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME')
    DataSet = fdqryREL_RESIDUO_RECBTO
    BCDToCurrency = False
    DataSetOptions = []
    Left = 704
    Top = 288
  end
  object frxrprtREL_RESIDUO_RCBTO: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 42464.422086712960000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;  '
      'end;  '
      ''
      'begin'
      ''
      'end.')
    Left = 704
    Top = 344
    Datasets = <
      item
        DataSet = frxdbdtstREL_RESIDUO_RECBTO
        DataSetName = 'frxDBDatasetREL_RESIDUO_RECBTO'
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
    object RelBorderoResiduoRcbto: TfrxReportPage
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
        Height = 20.787401570000000000
        Top = 185.196970000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstREL_RESIDUO_RECBTO
        DataSetName = 'frxDBDatasetREL_RESIDUO_RECBTO'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 1.669140000000000000
          Top = 2.889763780000010000
          Width = 83.149660000000000000
          Height = 15.118120000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_RESIDUO_RECBTO."REC_TIPO"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 87.039270000000000000
          Top = 2.889763780000010000
          Width = 83.149660000000000000
          Height = 15.118120000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_RESIDUO_RECBTO."REC_DOCUMENTO"]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 172.338590000000000000
          Top = 2.889763780000010000
          Width = 83.149606300000000000
          Height = 15.118120000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_RESIDUO_RECBTO."REC_DT_EMISSAO"]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 257.267780000000000000
          Top = 2.889763780000010000
          Width = 83.149606300000000000
          Height = 15.118120000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_RESIDUO_RECBTO."REC_DT_VENCIMENTO"]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 342.196970000000000000
          Top = 2.889763780000010000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_RESIDUO_RECBTO."BDSR_VALOR"]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 405.189240000000000000
          Top = 2.889763780000010000
          Width = 347.716760000000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetREL_RESIDUO_RECBTO."REC_CLIENTE">] - [<frxDBDatase' +
              'tREL_RESIDUO_RECBTO."CLI_RSOCIAL_NOME">]')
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
        Height = 105.826883940000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 441.653990000000000000
          Top = 35.015745590000000000
          Width = 309.921460000000000000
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
          Left = 441.653990000000000000
          Top = 64.251966060000000000
          Width = 309.921460000000000000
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
          Left = 1.559060000000000000
          Top = 3.779530000000001000
          Width = 434.645949999999000000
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
          Width = 434.645949999999000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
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
          Left = 441.654221890000000000
          Top = 7.779530000000001000
          Width = 309.921228110000000000
          Height = 18.897637800000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[vNomeEmpresa]')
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
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Top = 86.929190000000000000
          Width = 755.905511811024000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 2.669140000000000000
          Top = 90.102350000000000000
          Width = 83.149660000000000000
          Height = 15.118120000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_ITEM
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
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 88.039270000000000000
          Top = 90.102350000000000000
          Width = 83.149660000000000000
          Height = 15.118120000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Documento')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 173.338590000000000000
          Top = 90.102350000000000000
          Width = 83.149606300000000000
          Height = 15.118120000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Emiss'#227'o')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 258.267780000000000000
          Top = 90.102350000000000000
          Width = 83.149606300000000000
          Height = 15.118120000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Vencimento')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 343.196970000000000000
          Top = 90.102350000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor')
          ParentFont = False
        end
        object Memo70: TfrxMemoView
          AllowVectorExport = True
          Left = 406.189240000000000000
          Top = 90.102350000000000000
          Width = 389.291590000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Cliente')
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
        Height = 18.897650000000000000
        Top = 268.346630000000000000
        Width = 755.906000000000000000
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 342.196970000000000000
          Top = 1.653369999999995000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetREL_RESIDUO_RECBTO."BDSR_VALOR">,MasterData1)]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 279.944906300000000000
          Top = 1.653369999999995000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataSet = DMBorderoPagamento.frxdbdtstREL_BORDERO_PAG_ITEM
          DataSetName = 'frxDBDatasetREL_BORDERO_PAG_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total:')
          ParentFont = False
        end
      end
    end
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
    Left = 104
    Top = 316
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
    Left = 104
    Top = 364
  end
end
