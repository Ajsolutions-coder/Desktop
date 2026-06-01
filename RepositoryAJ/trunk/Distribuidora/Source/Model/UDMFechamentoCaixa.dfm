object DMFechamentoCaixa: TDMFechamentoCaixa
  Height = 617
  Width = 1350
  object fdtrnsFechamentoCaixa: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 96
    Top = 22
  end
  object fdqryLISTA_FECHAMENTO_CAIXA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCaixa
    SQL.Strings = (
      'select '
      '    tb_fechamento_caixa.fhc_empresa,'
      '    tb_fechamento_caixa.fhc_id,'
      '    tb_fechamento_caixa.fhc_ecf,'
      '    tb_fechamento_caixa.fhc_usuario,'
      '    tb_fechamento_caixa.fhc_dt_lancamento,'
      '    tb_fechamento_caixa.fhc_dt_fechamento,'
      '    tb_fechamento_caixa.fhc_sistema,'
      '    tb_fechamento_caixa.fhc_status,'
      '    tb_fechamento_caixa.fhc_valor_total,'
      '    tb_fechamento_caixa.fhc_valor_gaveta,'
      '    tb_fechamento_caixa.fhc_valor_diferenca,'
      '    tb_fechamento_caixa.fhc_valor_venda,'
      '    tb_fechamento_caixa.fhc_valor_sup,'
      '    tb_fechamento_caixa.fhc_valor_san,'
      '    tb_fechamento_caixa.fhc_qtde_venda,'
      
        '    case when tb_fechamento_caixa.fhc_local = '#39'O'#39' then '#39'OR'#199'AMENT' +
        'O'#39
      
        '         when tb_fechamento_caixa.fhc_local = '#39'C'#39' then '#39'CUPOM FI' +
        'SCAL'#39
      '         when tb_fechamento_caixa.fhc_local = '#39'N'#39' then '#39'NFC-E'#39
      '    end as fhc_local,'
      '    tb_usuario.usu_nome,'
      '    tb_ecf.ecf_descricao'
      'from tb_fechamento_caixa'
      
        '   left outer join tb_usuario on (tb_fechamento_caixa.fhc_usuari' +
        'o = tb_usuario.usu_id)'
      
        '   left outer join tb_ecf on (tb_fechamento_caixa.fhc_empresa = ' +
        'tb_ecf.ecf_empresa) and (tb_fechamento_caixa.fhc_ecf = tb_ecf.ec' +
        'f_id)'
      'where '
      '   ('
      '      (tb_fechamento_caixa.fhc_empresa = :fhc_empresa)   '
      '   )'
      'order by tb_fechamento_caixa.fhc_id desc ')
    Left = 96
    Top = 74
    ParamData = <
      item
        Name = 'FHC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_FECHAMENTO_CAIXAFHC_EMPRESA: TIntegerField
      FieldName = 'FHC_EMPRESA'
      Origin = 'FHC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FECHAMENTO_CAIXAFHC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'FHC_ID'
      Origin = 'FHC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FECHAMENTO_CAIXAFHC_ECF: TIntegerField
      DisplayLabel = 'Caixa'
      FieldName = 'FHC_ECF'
      Origin = 'FHC_ECF'
    end
    object fdqryLISTA_FECHAMENTO_CAIXAFHC_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'FHC_USUARIO'
      Origin = 'FHC_USUARIO'
    end
    object fdqryLISTA_FECHAMENTO_CAIXAFHC_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e Hora '
      FieldName = 'FHC_DT_LANCAMENTO'
      Origin = 'FHC_DT_LANCAMENTO'
    end
    object fdqryLISTA_FECHAMENTO_CAIXAFHC_DT_FECHAMENTO: TDateField
      DisplayLabel = 'Dt.Fechamento'
      FieldName = 'FHC_DT_FECHAMENTO'
      Origin = 'FHC_DT_FECHAMENTO'
    end
    object fdqryLISTA_FECHAMENTO_CAIXAFHC_SISTEMA: TStringField
      DisplayLabel = 'Sistema'
      FieldName = 'FHC_SISTEMA'
      Origin = 'FHC_SISTEMA'
      Size = 1
    end
    object fdqryLISTA_FECHAMENTO_CAIXAFHC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'FHC_STATUS'
      Origin = 'FHC_STATUS'
      Size = 1
    end
    object fdqryLISTA_FECHAMENTO_CAIXAFHC_VALOR_VENDA: TBCDField
      DisplayLabel = 'Valor Venda'
      FieldName = 'FHC_VALOR_VENDA'
      Origin = 'FHC_VALOR_VENDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FECHAMENTO_CAIXAFHC_QTDE_VENDA: TIntegerField
      DisplayLabel = 'Qtde'
      FieldName = 'FHC_QTDE_VENDA'
      Origin = 'FHC_QTDE_VENDA'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_FECHAMENTO_CAIXAFHC_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Total Caixa'
      FieldName = 'FHC_VALOR_TOTAL'
      Origin = 'FHC_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FECHAMENTO_CAIXAFHC_VALOR_GAVETA: TBCDField
      DisplayLabel = 'Valor Gaveta'
      FieldName = 'FHC_VALOR_GAVETA'
      Origin = 'FHC_VALOR_GAVETA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FECHAMENTO_CAIXAFHC_VALOR_DIFERENCA: TBCDField
      DisplayLabel = 'Diferen'#231'a'
      FieldName = 'FHC_VALOR_DIFERENCA'
      Origin = 'FHC_VALOR_DIFERENCA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FECHAMENTO_CAIXAFHC_VALOR_SUP: TBCDField
      DisplayLabel = 'Suprimento'
      FieldName = 'FHC_VALOR_SUP'
      Origin = 'FHC_VALOR_SUP'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FECHAMENTO_CAIXAFHC_VALOR_SAN: TBCDField
      DisplayLabel = 'Sangria'
      FieldName = 'FHC_VALOR_SAN'
      Origin = 'FHC_VALOR_SAN'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FECHAMENTO_CAIXAUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_FECHAMENTO_CAIXAECF_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Caixa'
      FieldName = 'ECF_DESCRICAO'
      Origin = 'ECF_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_FECHAMENTO_CAIXAFHC_LOCAL: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Origem'
      FieldName = 'FHC_LOCAL'
      Origin = 'FHC_LOCAL'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 12
    end
  end
  object fdqryTB_FECHAMENTO_CAIXA: TFDQuery
    OnCalcFields = fdqryTB_FECHAMENTO_CAIXACalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCaixa
    SQL.Strings = (
      'select '
      '    tb_fechamento_caixa.fhc_empresa,'
      '    tb_fechamento_caixa.fhc_id,'
      '    tb_fechamento_caixa.fhc_ecf,'
      '    tb_fechamento_caixa.fhc_caixa,'
      '    tb_fechamento_caixa.fhc_usuario,'
      '    tb_fechamento_caixa.fhc_dt_lancamento,'
      '    tb_fechamento_caixa.fhc_dt_fechamento,'
      '    tb_fechamento_caixa.fhc_sistema,'
      '    tb_fechamento_caixa.fhc_status,'
      '    tb_fechamento_caixa.fhc_valor_total,'
      '    tb_fechamento_caixa.fhc_valor_gaveta,'
      '    tb_fechamento_caixa.fhc_valor_diferenca,'
      '    tb_fechamento_caixa.fhc_valor_venda,'
      '    tb_fechamento_caixa.fhc_valor_sup,'
      '    tb_fechamento_caixa.fhc_valor_san,'
      '    tb_fechamento_caixa.fhc_qtde_venda,'
      '    tb_fechamento_caixa.fhc_valor_taxa,'
      '    tb_fechamento_caixa.fhc_valor_pago,'
      '    tb_fechamento_caixa.fhc_valor_rec,'
      '    tb_fechamento_caixa.fhc_local'
      'from tb_fechamento_caixa'
      'where '
      '   ('
      '      (tb_fechamento_caixa.fhc_empresa = :fhc_empresa)'
      '   and '
      '      (tb_fechamento_caixa.fhc_id = :fhc_id)'
      '   )')
    Left = 268
    Top = 74
    ParamData = <
      item
        Name = 'FHC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FHC_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_FECHAMENTO_CAIXAFHC_EMPRESA: TIntegerField
      FieldName = 'FHC_EMPRESA'
      Origin = 'FHC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_FECHAMENTO_CAIXAFHC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'FHC_ID'
      Origin = 'FHC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_FECHAMENTO_CAIXAFHC_ECF: TIntegerField
      DisplayLabel = 'Caixa'
      FieldName = 'FHC_ECF'
      Origin = 'FHC_ECF'
    end
    object fdqryTB_FECHAMENTO_CAIXAFHC_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'FHC_USUARIO'
      Origin = 'FHC_USUARIO'
    end
    object fdqryTB_FECHAMENTO_CAIXAFHC_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'FHC_DT_LANCAMENTO'
      Origin = 'FHC_DT_LANCAMENTO'
    end
    object fdqryTB_FECHAMENTO_CAIXAFHC_DT_FECHAMENTO: TDateField
      DisplayLabel = 'Data Fechamento'
      FieldName = 'FHC_DT_FECHAMENTO'
      Origin = 'FHC_DT_FECHAMENTO'
    end
    object fdqryTB_FECHAMENTO_CAIXAFHC_SISTEMA: TStringField
      DisplayLabel = 'Sistema'
      FieldName = 'FHC_SISTEMA'
      Origin = 'FHC_SISTEMA'
      Size = 1
    end
    object fdqryTB_FECHAMENTO_CAIXAFHC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'FHC_STATUS'
      Origin = 'FHC_STATUS'
      Size = 1
    end
    object fdqryTB_FECHAMENTO_CAIXAFHC_VALOR_VENDA: TBCDField
      DisplayLabel = 'Valor Venda'
      FieldName = 'FHC_VALOR_VENDA'
      Origin = 'FHC_VALOR_VENDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_FECHAMENTO_CAIXAFHC_QTDE_VENDA: TIntegerField
      DisplayLabel = 'Qtde Venda'
      FieldName = 'FHC_QTDE_VENDA'
      Origin = 'FHC_QTDE_VENDA'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_FECHAMENTO_CAIXAFHC_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Total Caixa'
      FieldName = 'FHC_VALOR_TOTAL'
      Origin = 'FHC_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_FECHAMENTO_CAIXAFHC_VALOR_GAVETA: TBCDField
      DisplayLabel = 'Valor Gaveta'
      FieldName = 'FHC_VALOR_GAVETA'
      Origin = 'FHC_VALOR_GAVETA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_FECHAMENTO_CAIXAFHC_VALOR_DIFERENCA: TBCDField
      DisplayLabel = 'Diferen'#231'a'
      FieldName = 'FHC_VALOR_DIFERENCA'
      Origin = 'FHC_VALOR_DIFERENCA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_FECHAMENTO_CAIXAFHC_VALOR_SUP: TBCDField
      DisplayLabel = 'Suprimento'
      FieldName = 'FHC_VALOR_SUP'
      Origin = 'FHC_VALOR_SUP'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_FECHAMENTO_CAIXAFHC_VALOR_SAN: TBCDField
      DisplayLabel = 'Sangria'
      FieldName = 'FHC_VALOR_SAN'
      Origin = 'FHC_VALOR_SAN'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_FECHAMENTO_CAIXAFC_VALOR_VENDA: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_VENDA'
    end
    object fdqryTB_FECHAMENTO_CAIXAFC_VALOR_TOTAL: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_TOTAL'
    end
    object fdqryTB_FECHAMENTO_CAIXAFC_VALOR_GAVETA: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_GAVETA'
    end
    object fdqryTB_FECHAMENTO_CAIXAFC_VALOR_DIFERENCA: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_DIFERENCA'
    end
    object fdqryTB_FECHAMENTO_CAIXAFC_VALOR_SUP: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_SUP'
    end
    object fdqryTB_FECHAMENTO_CAIXAFC_VALOR_SAG: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_SAG'
    end
    object fdqryTB_FECHAMENTO_CAIXAFHC_CAIXA: TIntegerField
      DisplayLabel = 'Caixa'
      FieldName = 'FHC_CAIXA'
      Origin = 'FHC_CAIXA'
    end
    object fdqryTB_FECHAMENTO_CAIXAFHC_VALOR_TAXA: TBCDField
      FieldName = 'FHC_VALOR_TAXA'
      Origin = 'FHC_VALOR_TAXA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_FECHAMENTO_CAIXAFHC_LOCAL: TStringField
      FieldName = 'FHC_LOCAL'
      Origin = 'FHC_LOCAL'
      Size = 1
    end
    object fdqryTB_FECHAMENTO_CAIXAFHC_VALOR_PAGO: TBCDField
      FieldName = 'FHC_VALOR_PAGO'
      Origin = 'FHC_VALOR_PAGO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_FECHAMENTO_CAIXAFC_VALOR_PAGO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_PAGO'
    end
    object fdqryTB_FECHAMENTO_CAIXAFC_VALOR_REC: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_REC'
    end
    object fdqryTB_FECHAMENTO_CAIXAFHC_VALOR_REC: TBCDField
      FieldName = 'FHC_VALOR_REC'
      Origin = 'FHC_VALOR_REC'
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_FECHAMENTO_CAIXA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_FECHAMENTO_CAIXA
    Left = 96
    Top = 124
  end
  object dsTB_FECHAMENTO_CAIXA: TDataSource
    DataSet = fdqryTB_FECHAMENTO_CAIXA
    Left = 268
    Top = 124
  end
  object fdqryLISTA_ORCAMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCaixa
    SQL.Strings = (
      'select '
      '    tb_orcamento.orc_empresa,'
      '    tb_orcamento.orc_id,'
      '    tb_orcamento.orc_nr_itens,'
      '    tb_orcamento.orc_status,'
      '    tb_orcamento.orc_desconto_valor,'
      '    tb_orcamento.orc_indicador_desconto,'
      '    tb_orcamento.orc_acrescimo_valor,'
      '    tb_orcamento.orc_indicador_acrescimo,'
      '    tb_orcamento.orc_valor_parcelado,'
      '    tb_orcamento.orc_nr_parcelas,'
      '    tb_orcamento.orc_valor_parcela,'
      '    tb_orcamento.orc_observacao,'
      '    tb_orcamento.orc_sub_total,'
      '    tb_orcamento.orc_vendedor,'
      '    tb_orcamento.orc_dt_emissao,'
      '    tb_orcamento.orc_dt_lancamento,'
      '    tb_orcamento.orc_valor_total,'
      '    tb_orcamento.orc_valor_troco,'
      '    tb_orcamento.orc_valor_pago,'
      '    tb_orcamento.orc_usuario,'
      '    tb_orcamento.orc_cliente,'
      '    tb_orcamento.orc_ecf,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_ecf.ecf_descricao,'
      '    tb_usuario.usu_nome,'
      '    tb_orcamento.orc_fechamento_caixa'
      'from tb_orcamento'
      
        '   left outer join tb_ecf on (tb_orcamento.orc_empresa = tb_ecf.' +
        'ecf_empresa) and (tb_orcamento.orc_ecf = tb_ecf.ecf_id)'
      
        '   left outer join tb_cliente on (tb_orcamento.orc_empresa = tb_' +
        'cliente.cli_empresa) and (tb_orcamento.orc_cliente = tb_cliente.' +
        'cli_id)'
      
        '   left outer join tb_usuario on (tb_orcamento.orc_usuario = tb_' +
        'usuario.usu_id)'
      'where '
      '   ('
      '      (tb_orcamento.orc_empresa = :orc_empresa)'
      '   and '
      
        '      (tb_orcamento.orc_fechamento_caixa = :orc_fechamento_caixa' +
        ')'
      '   and'
      '      (tb_orcamento.orc_status <> '#39'C'#39')'
      '   )'
      'order by tb_orcamento.orc_id desc')
    Left = 440
    Top = 74
    ParamData = <
      item
        Name = 'ORC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORC_FECHAMENTO_CAIXA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_ORCAMENTOORC_EMPRESA: TIntegerField
      FieldName = 'ORC_EMPRESA'
      Origin = 'ORC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORCAMENTOORC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'ORC_ID'
      Origin = 'ORC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORCAMENTOORC_NR_ITENS: TBCDField
      DisplayLabel = 'Qtde itens'
      FieldName = 'ORC_NR_ITENS'
      Origin = 'ORC_NR_ITENS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORCAMENTOORC_DESCONTO_VALOR: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'ORC_DESCONTO_VALOR'
      Origin = 'ORC_DESCONTO_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORCAMENTOORC_INDICADOR_DESCONTO: TStringField
      DisplayLabel = 'Indicador Desconto'
      FieldName = 'ORC_INDICADOR_DESCONTO'
      Origin = 'ORC_INDICADOR_DESCONTO'
      Size = 1
    end
    object fdqryLISTA_ORCAMENTOORC_ACRESCIMO_VALOR: TBCDField
      FieldName = 'ORC_ACRESCIMO_VALOR'
      Origin = 'ORC_ACRESCIMO_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORCAMENTOORC_INDICADOR_ACRESCIMO: TStringField
      FieldName = 'ORC_INDICADOR_ACRESCIMO'
      Origin = 'ORC_INDICADOR_ACRESCIMO'
      Size = 1
    end
    object fdqryLISTA_ORCAMENTOORC_VALOR_PARCELADO: TBCDField
      FieldName = 'ORC_VALOR_PARCELADO'
      Origin = 'ORC_VALOR_PARCELADO'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_ORCAMENTOORC_NR_PARCELAS: TIntegerField
      FieldName = 'ORC_NR_PARCELAS'
      Origin = 'ORC_NR_PARCELAS'
    end
    object fdqryLISTA_ORCAMENTOORC_VALOR_PARCELA: TBCDField
      FieldName = 'ORC_VALOR_PARCELA'
      Origin = 'ORC_VALOR_PARCELA'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_ORCAMENTOORC_OBSERVACAO: TStringField
      FieldName = 'ORC_OBSERVACAO'
      Origin = 'ORC_OBSERVACAO'
      Size = 100
    end
    object fdqryLISTA_ORCAMENTOORC_SUB_TOTAL: TBCDField
      FieldName = 'ORC_SUB_TOTAL'
      Origin = 'ORC_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORCAMENTOORC_VENDEDOR: TIntegerField
      FieldName = 'ORC_VENDEDOR'
      Origin = 'ORC_VENDEDOR'
    end
    object fdqryLISTA_ORCAMENTOORC_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'ORC_DT_EMISSAO'
      Origin = 'ORC_DT_EMISSAO'
    end
    object fdqryLISTA_ORCAMENTOORC_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'ORC_DT_LANCAMENTO'
      Origin = 'ORC_DT_LANCAMENTO'
    end
    object fdqryLISTA_ORCAMENTOORC_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'ORC_VALOR_TOTAL'
      Origin = 'ORC_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORCAMENTOORC_VALOR_TROCO: TBCDField
      DisplayLabel = 'Valor Troco'
      FieldName = 'ORC_VALOR_TROCO'
      Origin = 'ORC_VALOR_TROCO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORCAMENTOORC_VALOR_PAGO: TBCDField
      DisplayLabel = 'Valor Pago'
      DisplayWidth = 19
      FieldName = 'ORC_VALOR_PAGO'
      Origin = 'ORC_VALOR_PAGO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORCAMENTOORC_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'ORC_USUARIO'
      Origin = 'ORC_USUARIO'
    end
    object fdqryLISTA_ORCAMENTOORC_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'ORC_CLIENTE'
      Origin = 'ORC_CLIENTE'
    end
    object fdqryLISTA_ORCAMENTOCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ORCAMENTOORC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'ORC_STATUS'
      Origin = 'ORC_STATUS'
      Size = 1
    end
    object fdqryLISTA_ORCAMENTOORC_ECF: TIntegerField
      DisplayLabel = 'ECF'
      FieldName = 'ORC_ECF'
      Origin = 'ORC_ECF'
    end
    object fdqryLISTA_ORCAMENTOECF_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Caixa'
      FieldName = 'ECF_DESCRICAO'
      Origin = 'ECF_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_ORCAMENTOUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_ORCAMENTOORC_FECHAMENTO_CAIXA: TIntegerField
      FieldName = 'ORC_FECHAMENTO_CAIXA'
      Origin = 'ORC_FECHAMENTO_CAIXA'
    end
  end
  object dsLISTA_ORCAMENTO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_ORCAMENTO
    Left = 440
    Top = 124
  end
  object fdqryLISTA_ORCAMENTO_PARCELA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCaixa
    SQL.Strings = (
      'select '
      '    tb_orcamento_parcela.orcp_empresa,'
      '    tb_orcamento_parcela.orcp_orcamento,'
      '    tb_orcamento_parcela.orcp_parcela,'
      '    tb_orcamento_parcela.orcp_forma_pagto,'
      '    tb_orcamento_parcela.orcp_valor,'
      '    tb_orcamento_parcela.orcp_status,'
      '    tb_orcamento_parcela.orcp_especie_moeda'
      'from tb_orcamento_parcela'
      
        '   left outer join tb_orcamento on (tb_orcamento_parcela.orcp_em' +
        'presa = tb_orcamento.orc_empresa) and (tb_orcamento_parcela.orcp' +
        '_orcamento = tb_orcamento.orc_id)'
      'where '
      '   ('
      '      (tb_orcamento_parcela.orcp_empresa = :orcp_empresa)'
      '   and '
      
        '      (tb_orcamento.orc_fechamento_caixa = :orc_fechamento_caixa' +
        ')'
      '   and '
      '      (tb_orcamento.orc_status <> '#39'C'#39')'
      '   )'
      
        'order by tb_orcamento_parcela.orcp_orcamento desc, tb_orcamento_' +
        'parcela.orcp_parcela')
    Left = 639
    Top = 74
    ParamData = <
      item
        Name = 'ORCP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORC_FECHAMENTO_CAIXA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_ORCAMENTO_PARCELAORCP_EMPRESA: TIntegerField
      FieldName = 'ORCP_EMPRESA'
      Origin = 'ORCP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORCAMENTO_PARCELAORCP_ORCAMENTO: TIntegerField
      DisplayLabel = 'Or'#231'amento'
      FieldName = 'ORCP_ORCAMENTO'
      Origin = 'ORCP_ORCAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORCAMENTO_PARCELAORCP_PARCELA: TIntegerField
      DisplayLabel = 'Parcela'
      FieldName = 'ORCP_PARCELA'
      Origin = 'ORCP_PARCELA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORCAMENTO_PARCELAORCP_FORMA_PAGTO: TIntegerField
      FieldName = 'ORCP_FORMA_PAGTO'
      Origin = 'ORCP_FORMA_PAGTO'
    end
    object fdqryLISTA_ORCAMENTO_PARCELAORCP_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'ORCP_VALOR'
      Origin = 'ORCP_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdmtbLISTA_ORCAMENTO_PARCELAORCP_STATUS: TStringField
      FieldName = 'ORCP_STATUS'
      Origin = 'ORCP_STATUS'
      Size = 2
    end
    object fdqryLISTA_ORCAMENTO_PARCELAORCP_ESPECIE_MOEDA: TStringField
      DisplayLabel = 'Forma Pagto'
      FieldName = 'ORCP_ESPECIE_MOEDA'
      Origin = 'ORCP_ESPECIE_MOEDA'
      Size = 2
    end
  end
  object dsLISTA_ORCAMENTO_PARCELA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_ORCAMENTO_PARCELA
    Left = 639
    Top = 124
  end
  object fdqryLISTA_FECHAMENTO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCaixa
    SQL.Strings = (
      'select '
      '    tb_fechamento_caixa_item.fhci_empresa,'
      '    tb_fechamento_caixa_item.fhci_fechamento,'
      '    tb_fechamento_caixa_item.fhci_especie_moeda,'
      '    tb_fechamento_caixa_item.fhci_valor_moeda,'
      '    tb_fechamento_caixa_item.fhci_valor_gaveta,'
      '    tb_fechamento_caixa_item.fhci_diferenca,'
      '    tb_fechamento_caixa_item.fhci_valor_sangria,'
      '    tb_fechamento_caixa_item.fhci_total_moeda,'
      '    tb_fechamento_caixa_item.fhci_valor_pago,'
      '    tb_fechamento_caixa_item.fhci_valor_rec,'
      '    tb_fechamento_caixa_item.fhci_valor_suprimento,'
      '    tb_fechamento_caixa_item.fhci_plano_contas'
      'from tb_fechamento_caixa_item'
      'where '
      '   ('
      '      (tb_fechamento_caixa_item.fhci_empresa = :fhci_empresa)'
      '   and '
      
        '      (tb_fechamento_caixa_item.fhci_fechamento = :fhci_fechamen' +
        'to_caixa)'
      '   )'
      'order by tb_fechamento_caixa_item.fhci_valor_moeda desc')
    Left = 96
    Top = 178
    ParamData = <
      item
        Name = 'FHCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FHCI_FECHAMENTO_CAIXA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_FECHAMENTO_ITEMFHCI_EMPRESA: TIntegerField
      FieldName = 'FHCI_EMPRESA'
      Origin = 'FHCI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FECHAMENTO_ITEMFHCI_FECHAMENTO: TIntegerField
      FieldName = 'FHCI_FECHAMENTO'
      Origin = 'FHCI_FECHAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FECHAMENTO_ITEMFHCI_ESPECIE_MOEDA: TStringField
      Alignment = taCenter
      DisplayLabel = 'Tipo Moeda'
      FieldName = 'FHCI_ESPECIE_MOEDA'
      Origin = 'FHCI_ESPECIE_MOEDA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 2
    end
    object fdqryLISTA_FECHAMENTO_ITEMFHCI_VALOR_MOEDA: TBCDField
      DisplayLabel = 'Valor Vendido'
      FieldName = 'FHCI_VALOR_MOEDA'
      Origin = 'FHCI_VALOR_MOEDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FECHAMENTO_ITEMFHCI_VALOR_GAVETA: TBCDField
      DisplayLabel = 'Valor na Gaveta'
      FieldName = 'FHCI_VALOR_GAVETA'
      Origin = 'FHCI_VALOR_GAVETA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FECHAMENTO_ITEMFHCI_DIFERENCA: TBCDField
      DisplayLabel = 'Diferen'#231'a'
      FieldName = 'FHCI_DIFERENCA'
      Origin = 'FHCI_DIFERENCA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FECHAMENTO_ITEMFHCI_VALOR_SANGRIA: TBCDField
      DisplayLabel = 'Sangria'
      FieldName = 'FHCI_VALOR_SANGRIA'
      Origin = 'FHCI_VALOR_SANGRIA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FECHAMENTO_ITEMFHCI_TOTAL_MOEDA: TBCDField
      DisplayLabel = 'Total Caixa'
      FieldName = 'FHCI_TOTAL_MOEDA'
      Origin = 'FHCI_TOTAL_MOEDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FECHAMENTO_ITEMFHCI_VALOR_SUPRIMENTO: TBCDField
      DisplayLabel = 'Suprimento'
      FieldName = 'FHCI_VALOR_SUPRIMENTO'
      Origin = 'FHCI_VALOR_SUPRIMENTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FECHAMENTO_ITEMFHCI_VALOR_PAGO: TBCDField
      FieldName = 'FHCI_VALOR_PAGO'
      Origin = 'FHCI_VALOR_PAGO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FECHAMENTO_ITEMFHCI_VALOR_REC: TBCDField
      FieldName = 'FHCI_VALOR_REC'
      Origin = 'FHCI_VALOR_REC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FECHAMENTO_ITEMFHCI_PLANO_CONTAS: TIntegerField
      FieldName = 'FHCI_PLANO_CONTAS'
      Origin = 'FHCI_PLANO_CONTAS'
    end
  end
  object dsLISTA_FECHAMENTO_ITEM: TDataSource
    DataSet = fdqryLISTA_FECHAMENTO_ITEM
    Left = 96
    Top = 226
  end
  object fdqryLISTA_ORCAMENTO_SAN_SUP: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCaixa
    SQL.Strings = (
      'select '
      '    tb_orcamento_san_sup.orcs_empresa,'
      '    tb_orcamento_san_sup.orcs_ecf,'
      '    tb_orcamento_san_sup.orcs_id,'
      '    tb_orcamento_san_sup.orcs_dt_emissao,'
      '    tb_orcamento_san_sup.orcs_dt_lancamento,'
      '    tb_orcamento_san_sup.orcs_especie_moeda,'
      '    tb_orcamento_san_sup.orcs_valor,'
      '    tb_orcamento_san_sup.orcs_usuario,'
      '    tb_orcamento_san_sup.orcs_status,'
      '    tb_orcamento_san_sup.orcs_fechamento_caixa,'
      '    tb_orcamento_san_sup.orcs_tipo,'
      '    tb_orcamento_san_sup.orcs_obs,'
      '    tb_usuario.usu_nome'
      'from tb_orcamento_san_sup'
      
        '   left outer join tb_usuario on (tb_orcamento_san_sup.orcs_usua' +
        'rio = tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_orcamento_san_sup.orcs_empresa = :orcs_empresa)'
      '   and '
      
        '      (tb_orcamento_san_sup.orcs_fechamento_caixa = :orcs_fecham' +
        'ento_caixa)'
      '   )'
      'order by tb_orcamento_san_sup.orcs_id desc')
    Left = 835
    Top = 74
    ParamData = <
      item
        Name = 'ORCS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORCS_FECHAMENTO_CAIXA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_ORCAMENTO_SAN_SUPORCS_EMPRESA: TIntegerField
      FieldName = 'ORCS_EMPRESA'
      Origin = 'ORCS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORCAMENTO_SAN_SUPORCS_ECF: TIntegerField
      FieldName = 'ORCS_ECF'
      Origin = 'ORCS_ECF'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORCAMENTO_SAN_SUPORCS_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'ORCS_ID'
      Origin = 'ORCS_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORCAMENTO_SAN_SUPORCS_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'ORCS_DT_EMISSAO'
      Origin = 'ORCS_DT_EMISSAO'
    end
    object fdqryLISTA_ORCAMENTO_SAN_SUPORCS_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e Hora Lan'#231'amento'
      FieldName = 'ORCS_DT_LANCAMENTO'
      Origin = 'ORCS_DT_LANCAMENTO'
    end
    object fdqryLISTA_ORCAMENTO_SAN_SUPORCS_ESPECIE_MOEDA: TStringField
      Alignment = taCenter
      DisplayLabel = 'Esp'#233'cie Moeda'
      FieldName = 'ORCS_ESPECIE_MOEDA'
      Origin = 'ORCS_ESPECIE_MOEDA'
      Size = 2
    end
    object fdqryLISTA_ORCAMENTO_SAN_SUPORCS_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'ORCS_VALOR'
      Origin = 'ORCS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORCAMENTO_SAN_SUPORCS_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'ORCS_USUARIO'
      Origin = 'ORCS_USUARIO'
    end
    object fdqryLISTA_ORCAMENTO_SAN_SUPORCS_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'ORCS_STATUS'
      Origin = 'ORCS_STATUS'
      Size = 1
    end
    object fdqryLISTA_ORCAMENTO_SAN_SUPORCS_FECHAMENTO_CAIXA: TIntegerField
      FieldName = 'ORCS_FECHAMENTO_CAIXA'
      Origin = 'ORCS_FECHAMENTO_CAIXA'
    end
    object fdqryLISTA_ORCAMENTO_SAN_SUPORCS_TIPO: TStringField
      Alignment = taCenter
      DisplayLabel = 'Tipo'
      FieldName = 'ORCS_TIPO'
      Origin = 'ORCS_TIPO'
      Size = 1
    end
    object fdqryLISTA_ORCAMENTO_SAN_SUPUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_ORCAMENTO_SAN_SUPORCS_OBS: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'ORCS_OBS'
      Origin = 'ORCS_OBS'
      Size = 96
    end
  end
  object dsLISTA_ORCAMENTO_SAN_SUP: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_ORCAMENTO_SAN_SUP
    Left = 835
    Top = 124
  end
  object fdqryLISTA_CUPOM_FISCAL: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCaixa
    SQL.Strings = (
      'select '
      '    tb_cupom_fiscal.cfi_empresa,'
      '    tb_cupom_fiscal.cfi_id,'
      '    tb_cupom_fiscal.cfi_nr_itens,'
      '    tb_cupom_fiscal.cfi_situacao,'
      '    tb_cupom_fiscal.cfi_desconto_valor,'
      '    tb_cupom_fiscal.cfi_indicador_desconto,'
      '    tb_cupom_fiscal.cfi_acrescimo_valor,'
      '    tb_cupom_fiscal.cfi_indicador_acrescimo,'
      '    tb_cupom_fiscal.cfi_valor_parcelado,'
      '    tb_cupom_fiscal.cfi_nr_parcelas,'
      '    tb_cupom_fiscal.cfi_valor_parcela,'
      '    tb_cupom_fiscal.cfi_observacao,'
      '    tb_cupom_fiscal.cfi_sub_total,'
      '    tb_cupom_fiscal.cfi_vendedor,'
      '    tb_cupom_fiscal.cfi_dt_emissao,'
      '    tb_cupom_fiscal.cfi_dt_lancamento,'
      '    tb_cupom_fiscal.cfi_valor_total,'
      '    tb_cupom_fiscal.cfi_valor_troco,'
      '    tb_cupom_fiscal.cfi_valor_pago,'
      '    tb_cupom_fiscal.cfi_usuario,'
      '    tb_cupom_fiscal.cfi_cliente,'
      '    tb_cupom_fiscal.cfi_ecf,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_ecf.ecf_descricao,'
      '    tb_usuario.usu_nome,'
      '    tb_cupom_fiscal.cfi_fechamento_caixa'
      'from tb_cupom_fiscal'
      
        '   left outer join tb_ecf on (tb_cupom_fiscal.cfi_empresa = tb_e' +
        'cf.ecf_empresa) and (tb_cupom_fiscal.cfi_ecf = tb_ecf.ecf_id)'
      
        '   left outer join tb_cliente on (tb_cupom_fiscal.cfi_empresa = ' +
        'tb_cliente.cli_empresa) and (tb_cupom_fiscal.cfi_cliente = tb_cl' +
        'iente.cli_id)'
      
        '   left outer join tb_usuario on (tb_cupom_fiscal.cfi_usuario = ' +
        'tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_cupom_fiscal.cfi_empresa = :cfi_empresa)'
      '   and '
      
        '      (tb_cupom_fiscal.cfi_fechamento_caixa = :cfi_fechamento_ca' +
        'ixa)'
      '   and'
      '      (tb_cupom_fiscal.cfi_situacao <> '#39'C'#39')'
      '   )'
      'order by tb_cupom_fiscal.cfi_id desc')
    Left = 440
    Top = 178
    ParamData = <
      item
        Name = 'CFI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CFI_FECHAMENTO_CAIXA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CUPOM_FISCALCFI_EMPRESA: TIntegerField
      FieldName = 'CFI_EMPRESA'
      Origin = 'CFI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CUPOM_FISCALCFI_ID: TIntegerField
      FieldName = 'CFI_ID'
      Origin = 'CFI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CUPOM_FISCALCFI_NR_ITENS: TBCDField
      FieldName = 'CFI_NR_ITENS'
      Origin = 'CFI_NR_ITENS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CUPOM_FISCALCFI_SITUACAO: TStringField
      FieldName = 'CFI_SITUACAO'
      Origin = 'CFI_SITUACAO'
      Size = 1
    end
    object fdqryLISTA_CUPOM_FISCALCFI_DESCONTO_VALOR: TBCDField
      FieldName = 'CFI_DESCONTO_VALOR'
      Origin = 'CFI_DESCONTO_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CUPOM_FISCALCFI_INDICADOR_DESCONTO: TStringField
      FieldName = 'CFI_INDICADOR_DESCONTO'
      Origin = 'CFI_INDICADOR_DESCONTO'
      Size = 1
    end
    object fdqryLISTA_CUPOM_FISCALCFI_ACRESCIMO_VALOR: TBCDField
      FieldName = 'CFI_ACRESCIMO_VALOR'
      Origin = 'CFI_ACRESCIMO_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CUPOM_FISCALCFI_INDICADOR_ACRESCIMO: TStringField
      FieldName = 'CFI_INDICADOR_ACRESCIMO'
      Origin = 'CFI_INDICADOR_ACRESCIMO'
      Size = 1
    end
    object fdqryLISTA_CUPOM_FISCALCFI_VALOR_PARCELADO: TBCDField
      FieldName = 'CFI_VALOR_PARCELADO'
      Origin = 'CFI_VALOR_PARCELADO'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_CUPOM_FISCALCFI_NR_PARCELAS: TIntegerField
      FieldName = 'CFI_NR_PARCELAS'
      Origin = 'CFI_NR_PARCELAS'
    end
    object fdqryLISTA_CUPOM_FISCALCFI_VALOR_PARCELA: TBCDField
      FieldName = 'CFI_VALOR_PARCELA'
      Origin = 'CFI_VALOR_PARCELA'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_CUPOM_FISCALCFI_OBSERVACAO: TStringField
      FieldName = 'CFI_OBSERVACAO'
      Origin = 'CFI_OBSERVACAO'
      Size = 100
    end
    object fdqryLISTA_CUPOM_FISCALCFI_SUB_TOTAL: TBCDField
      FieldName = 'CFI_SUB_TOTAL'
      Origin = 'CFI_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CUPOM_FISCALCFI_VENDEDOR: TIntegerField
      FieldName = 'CFI_VENDEDOR'
      Origin = 'CFI_VENDEDOR'
    end
    object fdqryLISTA_CUPOM_FISCALCFI_DT_EMISSAO: TDateField
      FieldName = 'CFI_DT_EMISSAO'
      Origin = 'CFI_DT_EMISSAO'
    end
    object fdqryLISTA_CUPOM_FISCALCFI_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'CFI_DT_LANCAMENTO'
      Origin = 'CFI_DT_LANCAMENTO'
    end
    object fdqryLISTA_CUPOM_FISCALCFI_VALOR_TOTAL: TBCDField
      FieldName = 'CFI_VALOR_TOTAL'
      Origin = 'CFI_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CUPOM_FISCALCFI_VALOR_TROCO: TBCDField
      FieldName = 'CFI_VALOR_TROCO'
      Origin = 'CFI_VALOR_TROCO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CUPOM_FISCALCFI_VALOR_PAGO: TBCDField
      FieldName = 'CFI_VALOR_PAGO'
      Origin = 'CFI_VALOR_PAGO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CUPOM_FISCALCFI_USUARIO: TIntegerField
      FieldName = 'CFI_USUARIO'
      Origin = 'CFI_USUARIO'
    end
    object fdqryLISTA_CUPOM_FISCALCFI_CLIENTE: TIntegerField
      FieldName = 'CFI_CLIENTE'
      Origin = 'CFI_CLIENTE'
    end
    object fdqryLISTA_CUPOM_FISCALCFI_ECF: TIntegerField
      FieldName = 'CFI_ECF'
      Origin = 'CFI_ECF'
    end
    object fdqryLISTA_CUPOM_FISCALCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_CUPOM_FISCALECF_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ECF_DESCRICAO'
      Origin = 'ECF_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_CUPOM_FISCALUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_CUPOM_FISCALCFI_FECHAMENTO_CAIXA: TIntegerField
      FieldName = 'CFI_FECHAMENTO_CAIXA'
      Origin = 'CFI_FECHAMENTO_CAIXA'
    end
  end
  object dsLISTA_CUPOM_FISCAL: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CUPOM_FISCAL
    Left = 440
    Top = 226
  end
  object fdqryLISTA_CUPOM_FISCAL_PARCELA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCaixa
    SQL.Strings = (
      'select '
      '    tb_cupom_fiscal_parcela.cfip_empresa,'
      '    tb_cupom_fiscal_parcela.cfip_cupom_fiscal,'
      '    tb_cupom_fiscal_parcela.cfip_parcela,'
      '    tb_cupom_fiscal_parcela.cfip_forma_pagto,'
      '    tb_cupom_fiscal_parcela.cfip_valor,'
      '    tb_cupom_fiscal_parcela.cfip_status,'
      '    tb_cupom_fiscal_parcela.cfip_especie_moeda'
      'from tb_cupom_fiscal_parcela'
      
        '   left outer join tb_cupom_fiscal on (tb_cupom_fiscal_parcela.c' +
        'fip_empresa = tb_cupom_fiscal.cfi_empresa) and (tb_cupom_fiscal_' +
        'parcela.cfip_cupom_fiscal = tb_cupom_fiscal.cfi_id)'
      'where '
      '   ('
      '      (tb_cupom_fiscal_parcela.cfip_empresa = :cfip_empresa)'
      '   and '
      
        '      (tb_cupom_fiscal.cfi_fechamento_caixa = :cfi_fechamento_ca' +
        'ixa)'
      '   and '
      '      (tb_cupom_fiscal.cfi_situacao <> '#39'C'#39')'
      '   )'
      
        'order by tb_cupom_fiscal_parcela.cfip_cupom_fiscal desc, tb_cupo' +
        'm_fiscal_parcela.cfip_parcela')
    Left = 639
    Top = 178
    ParamData = <
      item
        Name = 'CFIP_EMPRESA'
        ParamType = ptInput
      end
      item
        Name = 'CFI_FECHAMENTO_CAIXA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CUPOM_FISCAL_PARCELACFIP_EMPRESA: TIntegerField
      FieldName = 'CFIP_EMPRESA'
      Origin = 'CFIP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CUPOM_FISCAL_PARCELACFIP_CUPOM_FISCAL: TIntegerField
      DisplayLabel = 'C'#243'd. Cupom'
      FieldName = 'CFIP_CUPOM_FISCAL'
      Origin = 'CFIP_CUPOM_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CUPOM_FISCAL_PARCELACFIP_PARCELA: TIntegerField
      DisplayLabel = 'Parcela'
      FieldName = 'CFIP_PARCELA'
      Origin = 'CFIP_PARCELA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CUPOM_FISCAL_PARCELACFIP_FORMA_PAGTO: TIntegerField
      FieldName = 'CFIP_FORMA_PAGTO'
      Origin = 'CFIP_FORMA_PAGTO'
    end
    object fdqryLISTA_CUPOM_FISCAL_PARCELACFIP_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'CFIP_VALOR'
      Origin = 'CFIP_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CUPOM_FISCAL_PARCELACFIP_STATUS: TStringField
      FieldName = 'CFIP_STATUS'
      Origin = 'CFIP_STATUS'
      Size = 2
    end
    object fdqryLISTA_CUPOM_FISCAL_PARCELACFIP_ESPECIE_MOEDA: TStringField
      DisplayLabel = 'Forma Pgto'
      FieldName = 'CFIP_ESPECIE_MOEDA'
      Origin = 'CFIP_ESPECIE_MOEDA'
      Size = 2
    end
  end
  object dsLISTA_CUPOM_FISCAL_PARCELA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CUPOM_FISCAL_PARCELA
    Left = 639
    Top = 226
  end
  object fdqryLISTA_CUPOM_FISCAL_SAN_SUP: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCaixa
    SQL.Strings = (
      'select '
      '    tb_cupom_fiscal_san_sup.cfss_empresa,'
      '    tb_cupom_fiscal_san_sup.cfss_ecf,'
      '    tb_cupom_fiscal_san_sup.cfss_id,'
      '    tb_cupom_fiscal_san_sup.cfss_data_emissao,'
      '    tb_cupom_fiscal_san_sup.cfss_dt_lancamento,    '
      
        '    case tb_cupom_fiscal_san_sup.cfss_especie_moeda  when '#39'DN'#39' t' +
        'hen '#39'DINHEIRO'#39
      
        '                                                     when '#39'CH'#39' t' +
        'hen '#39'CHEQUE'#39
      
        '                                                     when '#39'CC'#39' t' +
        'hen '#39'CARTAO CREDITO'#39
      
        '                                                     when '#39'CD'#39' t' +
        'hen '#39'CARTAO DEBITO'#39
      
        '                                                     when '#39'BL'#39' t' +
        'hen '#39'BOLETO'#39
      
        '                                                     when '#39'CR'#39' t' +
        'hen '#39'CREDITO'#39
      '    end cfss_especie_moeda,'
      '    tb_cupom_fiscal_san_sup.cfss_valor,'
      '    tb_cupom_fiscal_san_sup.cfss_usuario,'
      '    tb_cupom_fiscal_san_sup.cfss_status,'
      '    tb_cupom_fiscal_san_sup.cfss_fechamento_caixa,'
      
        '    case tb_cupom_fiscal_san_sup.cfss_tipo when '#39'S'#39' then '#39'SUPRIM' +
        'ENTO'#39
      '                                           else '#39'SANGRIA'#39
      '    end cfss_tipo,'
      '    tb_cupom_fiscal_san_sup.cfss_obs,'
      '    tb_usuario.usu_nome'
      'from tb_cupom_fiscal_san_sup'
      
        '   left outer join tb_usuario on (tb_cupom_fiscal_san_sup.cfss_u' +
        'suario = tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_cupom_fiscal_san_sup.cfss_empresa = :cfss_empresa)'
      '   and '
      
        '      (tb_cupom_fiscal_san_sup.cfss_fechamento_caixa = :cfss_fec' +
        'hamento_caixa)'
      '   )'
      'order by tb_cupom_fiscal_san_sup.cfss_id desc')
    Left = 835
    Top = 178
    ParamData = <
      item
        Name = 'CFSS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CFSS_FECHAMENTO_CAIXA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CUPOM_FISCAL_SAN_SUPCFSS_EMPRESA: TIntegerField
      FieldName = 'CFSS_EMPRESA'
      Origin = 'CFSS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CUPOM_FISCAL_SAN_SUPCFSS_ECF: TIntegerField
      FieldName = 'CFSS_ECF'
      Origin = 'CFSS_ECF'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CUPOM_FISCAL_SAN_SUPCFSS_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CFSS_ID'
      Origin = 'CFSS_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CUPOM_FISCAL_SAN_SUPCFSS_DATA_EMISSAO: TSQLTimeStampField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'CFSS_DATA_EMISSAO'
      Origin = 'CFSS_DATA_EMISSAO'
    end
    object fdqryLISTA_CUPOM_FISCAL_SAN_SUPCFSS_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e Hora Lan'#231'amento'
      FieldName = 'CFSS_DT_LANCAMENTO'
      Origin = 'CFSS_DT_LANCAMENTO'
    end
    object fdqryLISTA_CUPOM_FISCAL_SAN_SUPCFSS_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'CFSS_VALOR'
      Origin = 'CFSS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CUPOM_FISCAL_SAN_SUPCFSS_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'CFSS_USUARIO'
      Origin = 'CFSS_USUARIO'
    end
    object fdqryLISTA_CUPOM_FISCAL_SAN_SUPCFSS_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CFSS_STATUS'
      Origin = 'CFSS_STATUS'
      Size = 1
    end
    object fdqryLISTA_CUPOM_FISCAL_SAN_SUPCFSS_FECHAMENTO_CAIXA: TIntegerField
      FieldName = 'CFSS_FECHAMENTO_CAIXA'
      Origin = 'CFSS_FECHAMENTO_CAIXA'
    end
    object fdqryLISTA_CUPOM_FISCAL_SAN_SUPUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_CUPOM_FISCAL_SAN_SUPCFSS_OBS: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'CFSS_OBS'
      Origin = 'CFSS_OBS'
      Size = 96
    end
    object fdqryLISTA_CUPOM_FISCAL_SAN_SUPCFSS_ESPECIE_MOEDA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Esp'#233'cie Moeda'
      FieldName = 'CFSS_ESPECIE_MOEDA'
      Origin = 'CFSS_ESPECIE_MOEDA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 14
    end
    object fdqryLISTA_CUPOM_FISCAL_SAN_SUPCFSS_TIPO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo'
      FieldName = 'CFSS_TIPO'
      Origin = 'CFSS_TIPO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 10
    end
  end
  object dsLISTA_CUPOM_FISCAL_SAN_SUP: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CUPOM_FISCAL_SAN_SUP
    Left = 835
    Top = 226
  end
  object fdqryIMPRIMIR_FECHAMENTO_CAIXA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCaixa
    SQL.Strings = (
      'WITH RECURSIVE CTE_R AS ('
      '    SELECT '
      '        tb_fechamento_caixa.fhc_usuario,'
      '        tb_fechamento_caixa.fhc_dt_fechamento,'
      '        tb_fechamento_caixa.fhc_dt_lancamento,'
      '        tb_fechamento_caixa.fhc_sistema,'
      '        tb_fechamento_caixa.fhc_status,'
      '        tb_usuario.usu_nome,'
      '        tb_ecf.ecf_id,'
      '        tb_ecf.ecf_descricao,'
      
        '        SUM(tb_fechamento_caixa.fhc_valor_total) AS fhc_valor_to' +
        'tal,'
      
        '        SUM(tb_fechamento_caixa.fhc_valor_gaveta) AS fhc_valor_g' +
        'aveta,'
      
        '        SUM(tb_fechamento_caixa.fhc_valor_diferenca) AS fhc_valo' +
        'r_diferenca,'
      
        '        SUM(tb_fechamento_caixa.fhc_valor_venda) AS fhc_valor_ve' +
        'nda,'
      '        SUM(tb_fechamento_caixa.fhc_valor_sup) AS fhc_valor_sup,'
      '        SUM(tb_fechamento_caixa.fhc_valor_san) AS fhc_valor_san,'
      
        '        SUM(tb_fechamento_caixa.fhc_qtde_venda) AS fhc_qtde_vend' +
        'a,'
      
        '        SUM(tb_fechamento_caixa.fhc_valor_taxa) AS fhc_valor_tax' +
        'a'
      '    FROM '
      '        tb_fechamento_caixa'
      '    LEFT OUTER JOIN '
      
        '        tb_usuario ON tb_fechamento_caixa.fhc_usuario = tb_usuar' +
        'io.usu_id'
      '    LEFT OUTER JOIN '
      
        '        tb_ecf ON tb_fechamento_caixa.fhc_empresa = tb_ecf.ecf_e' +
        'mpresa and tb_fechamento_caixa.fhc_ecf = tb_ecf.ecf_id'
      ''
      '    WHERE '
      '        tb_fechamento_caixa.fhc_empresa = :fhc_empresa'
      '        AND ('
      '            tb_fechamento_caixa.fhc_id = :fhc_id OR'
      
        '            tb_fechamento_caixa.fhc_dt_fechamento = :fhc_dt_fech' +
        'amento'
      '            )'
      '        AND'
      '            tb_fechamento_caixa.fhc_status <> '#39'C'#39
      '    GROUP BY '
      '        tb_fechamento_caixa.fhc_usuario,'
      '        tb_fechamento_caixa.fhc_dt_fechamento,'
      '        tb_fechamento_caixa.fhc_dt_lancamento,'
      '        tb_fechamento_caixa.fhc_sistema,'
      '        tb_fechamento_caixa.fhc_status,'
      '        tb_usuario.usu_nome,'
      '        tb_ecf.ecf_id,'
      '        tb_ecf.ecf_descricao'
      ')'
      ''
      'SELECT * FROM CTE_R;')
    Left = 1028
    Top = 24
    ParamData = <
      item
        Name = 'FHC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FHC_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'FHC_DT_FECHAMENTO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_USUARIO: TIntegerField
      FieldName = 'FHC_USUARIO'
      Origin = 'FHC_USUARIO'
    end
    object fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_DT_FECHAMENTO: TDateField
      FieldName = 'FHC_DT_FECHAMENTO'
      Origin = 'FHC_DT_FECHAMENTO'
    end
    object fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'FHC_DT_LANCAMENTO'
      Origin = 'FHC_DT_LANCAMENTO'
    end
    object fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_SISTEMA: TStringField
      FieldName = 'FHC_SISTEMA'
      Origin = 'FHC_SISTEMA'
      Size = 1
    end
    object fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_STATUS: TStringField
      FieldName = 'FHC_STATUS'
      Origin = 'FHC_STATUS'
      Size = 1
    end
    object fdqryIMPRIMIR_FECHAMENTO_CAIXAUSU_NOME: TStringField
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      Size = 80
    end
    object fdqryIMPRIMIR_FECHAMENTO_CAIXAECF_ID: TIntegerField
      FieldName = 'ECF_ID'
      Origin = 'ECF_ID'
    end
    object fdqryIMPRIMIR_FECHAMENTO_CAIXAECF_DESCRICAO: TStringField
      FieldName = 'ECF_DESCRICAO'
      Origin = 'ECF_DESCRICAO'
      Size = 50
    end
    object fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_VALOR_TOTAL: TBCDField
      FieldName = 'FHC_VALOR_TOTAL'
      Origin = 'FHC_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_VALOR_GAVETA: TBCDField
      FieldName = 'FHC_VALOR_GAVETA'
      Origin = 'FHC_VALOR_GAVETA'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_VALOR_DIFERENCA: TBCDField
      FieldName = 'FHC_VALOR_DIFERENCA'
      Origin = 'FHC_VALOR_DIFERENCA'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_VALOR_VENDA: TBCDField
      FieldName = 'FHC_VALOR_VENDA'
      Origin = 'FHC_VALOR_VENDA'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_VALOR_SUP: TBCDField
      FieldName = 'FHC_VALOR_SUP'
      Origin = 'FHC_VALOR_SUP'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_VALOR_SAN: TBCDField
      FieldName = 'FHC_VALOR_SAN'
      Origin = 'FHC_VALOR_SAN'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_QTDE_VENDA: TIntegerField
      FieldName = 'FHC_QTDE_VENDA'
      Origin = 'FHC_QTDE_VENDA'
    end
    object fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_VALOR_TAXA: TBCDField
      FieldName = 'FHC_VALOR_TAXA'
      Origin = 'FHC_VALOR_TAXA'
      Precision = 18
      Size = 2
    end
  end
  object fdqryIMPRIMIR_FECHAMENTO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCaixa
    SQL.Strings = (
      'SELECT '
      '    CASE tb_fechamento_caixa_item.fhci_especie_moeda '
      '        WHEN '#39'DN'#39' THEN '#39'DINHEIRO'#39' '
      '        WHEN '#39'CC'#39' THEN '#39'CARTAO CREDITO'#39
      '        WHEN '#39'CH'#39' THEN '#39'CHEQUE'#39
      '        WHEN '#39'PZ'#39' THEN '#39'PRAZO'#39
      '        WHEN '#39'CD'#39' THEN '#39'CARTAO DEBITO'#39
      '        WHEN '#39'BG'#39' THEN '#39'BIGOU'#39
      '        WHEN '#39'SD'#39' THEN '#39'SOLUCAO DELIVERY'#39
      '        WHEN '#39'PX'#39' THEN '#39'PIX'#39
      '        WHEN '#39'FT'#39' THEN '#39'FATURA'#39
      '        WHEN '#39'PS'#39' THEN '#39'PIX SAQUE'#39
      '        WHEN '#39'TR'#39' THEN '#39'TROCA'#39
      
        '        ELSE '#39'OUTRO'#39' -- Opcional: para capturar valores n'#227'o espe' +
        'cificados'
      '    END AS fhci_especie_moeda,'
      '    '
      
        '    SUM(tb_fechamento_caixa_item.fhci_valor_moeda) AS fhci_valor' +
        '_moeda,'
      
        '    SUM(tb_fechamento_caixa_item.fhci_valor_gaveta) AS fhci_valo' +
        'r_gaveta,'
      
        '    SUM(tb_fechamento_caixa_item.fhci_diferenca) AS fhci_diferen' +
        'ca,'
      
        '    SUM(tb_fechamento_caixa_item.fhci_valor_sangria) AS fhci_val' +
        'or_sangria,'
      
        '    SUM(tb_fechamento_caixa_item.fhci_total_moeda) AS fhci_total' +
        '_moeda,'
      
        '    SUM(tb_fechamento_caixa_item.fhci_valor_suprimento) AS fhci_' +
        'valor_suprimento'
      ''
      'FROM '
      '    tb_fechamento_caixa_item'
      'LEFT JOIN '
      
        '    tb_fechamento_caixa ON tb_fechamento_caixa_item.fhci_empresa' +
        ' = tb_fechamento_caixa.fhc_empresa '
      
        '                         AND tb_fechamento_caixa_item.fhci_fecha' +
        'mento = tb_fechamento_caixa.fhc_id'
      ''
      'WHERE '
      '    tb_fechamento_caixa_item.fhci_empresa = :fhci_empresa'
      '    AND ('
      
        '        tb_fechamento_caixa_item.fhci_fechamento = :fhci_fechame' +
        'nto_caixa '
      
        '        OR tb_fechamento_caixa.fhc_dt_fechamento = :fhc_dt_fecha' +
        'mento'
      '        )'
      '    AND'
      '        tb_fechamento_caixa.fhc_status <> '#39'C'#39
      ''
      'GROUP BY '
      '    tb_fechamento_caixa_item.fhci_especie_moeda'
      ''
      'ORDER BY '
      '    fhci_valor_moeda DESC;')
    Left = 1028
    Top = 66
    ParamData = <
      item
        Name = 'FHCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FHCI_FECHAMENTO_CAIXA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'FHC_DT_FECHAMENTO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryIMPRIMIR_FECHAMENTO_ITEMFHCI_ESPECIE_MOEDA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FHCI_ESPECIE_MOEDA'
      Origin = 'FHCI_ESPECIE_MOEDA'
      ProviderFlags = [pfInKey]
      ReadOnly = True
      FixedChar = True
      Size = 16
    end
    object fdqryIMPRIMIR_FECHAMENTO_ITEMFHCI_VALOR_MOEDA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'FHCI_VALOR_MOEDA'
      Origin = 'FHCI_VALOR_MOEDA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_FECHAMENTO_ITEMFHCI_VALOR_GAVETA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'FHCI_VALOR_GAVETA'
      Origin = 'FHCI_VALOR_GAVETA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_FECHAMENTO_ITEMFHCI_DIFERENCA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'FHCI_DIFERENCA'
      Origin = 'FHCI_DIFERENCA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_FECHAMENTO_ITEMFHCI_VALOR_SANGRIA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'FHCI_VALOR_SANGRIA'
      Origin = 'FHCI_VALOR_SANGRIA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_FECHAMENTO_ITEMFHCI_TOTAL_MOEDA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'FHCI_TOTAL_MOEDA'
      Origin = 'FHCI_TOTAL_MOEDA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_FECHAMENTO_ITEMFHCI_VALOR_SUPRIMENTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'FHCI_VALOR_SUPRIMENTO'
      Origin = 'FHCI_VALOR_SUPRIMENTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryRel_Fechamento_Caixa: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCaixa
    SQL.Strings = (
      'select '
      '    tb_fechamento_caixa.fhc_empresa,'
      '    tb_fechamento_caixa.fhc_id,'
      '    tb_fechamento_caixa.fhc_ecf,'
      '    tb_fechamento_caixa.fhc_usuario,'
      '    tb_fechamento_caixa.fhc_dt_lancamento,'
      '    tb_fechamento_caixa.fhc_dt_fechamento,'
      '    case tb_fechamento_caixa.fhc_sistema when '#39'S'#39' then '#39'SIM'#39
      '                                         when '#39'N'#39' then '#39'N'#195'O'#39
      '    end as fhc_sistema,'
      '    case tb_fechamento_caixa.fhc_status when '#39'A'#39' then '#39'ATIVO'#39
      
        '                                        when '#39'C'#39' then '#39'CANCELADO' +
        #39
      '    end as fhc_status,'
      '    tb_fechamento_caixa.fhc_valor_total,'
      '    tb_fechamento_caixa.fhc_valor_gaveta,'
      '    tb_fechamento_caixa.fhc_valor_diferenca,'
      '    tb_fechamento_caixa.fhc_valor_venda,'
      '    tb_fechamento_caixa.fhc_valor_sup,'
      '    tb_fechamento_caixa.fhc_valor_san,'
      '    tb_fechamento_caixa.fhc_qtde_venda,'
      '    tb_ecf.ecf_descricao,'
      '    tb_usuario.usu_nome'
      'from tb_fechamento_caixa'
      
        '   left outer join tb_ecf on (tb_fechamento_caixa.fhc_empresa = ' +
        'tb_ecf.ecf_empresa) and (tb_fechamento_caixa.fhc_ecf = tb_ecf.ec' +
        'f_id)'
      
        '   left outer join tb_usuario on (tb_fechamento_caixa.fhc_usuari' +
        'o = tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_fechamento_caixa.fhc_empresa = :fhc_empresa)'
      '   )'
      'order by tb_fechamento_caixa.fhc_id')
    Left = 268
    Top = 178
    ParamData = <
      item
        Name = 'FHC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryRel_Fechamento_CaixaFHC_EMPRESA: TIntegerField
      FieldName = 'FHC_EMPRESA'
      Origin = 'FHC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRel_Fechamento_CaixaFHC_ID: TIntegerField
      FieldName = 'FHC_ID'
      Origin = 'FHC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRel_Fechamento_CaixaFHC_ECF: TIntegerField
      FieldName = 'FHC_ECF'
      Origin = 'FHC_ECF'
    end
    object fdqryRel_Fechamento_CaixaFHC_USUARIO: TIntegerField
      FieldName = 'FHC_USUARIO'
      Origin = 'FHC_USUARIO'
    end
    object fdqryRel_Fechamento_CaixaFHC_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'FHC_DT_LANCAMENTO'
      Origin = 'FHC_DT_LANCAMENTO'
    end
    object fdqryRel_Fechamento_CaixaFHC_DT_FECHAMENTO: TDateField
      FieldName = 'FHC_DT_FECHAMENTO'
      Origin = 'FHC_DT_FECHAMENTO'
    end
    object fdqryRel_Fechamento_CaixaFHC_VALOR_TOTAL: TBCDField
      FieldName = 'FHC_VALOR_TOTAL'
      Origin = 'FHC_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Fechamento_CaixaFHC_VALOR_GAVETA: TBCDField
      FieldName = 'FHC_VALOR_GAVETA'
      Origin = 'FHC_VALOR_GAVETA'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Fechamento_CaixaFHC_VALOR_DIFERENCA: TBCDField
      FieldName = 'FHC_VALOR_DIFERENCA'
      Origin = 'FHC_VALOR_DIFERENCA'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Fechamento_CaixaFHC_VALOR_VENDA: TBCDField
      FieldName = 'FHC_VALOR_VENDA'
      Origin = 'FHC_VALOR_VENDA'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Fechamento_CaixaFHC_VALOR_SUP: TBCDField
      FieldName = 'FHC_VALOR_SUP'
      Origin = 'FHC_VALOR_SUP'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Fechamento_CaixaFHC_VALOR_SAN: TBCDField
      FieldName = 'FHC_VALOR_SAN'
      Origin = 'FHC_VALOR_SAN'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Fechamento_CaixaFHC_QTDE_VENDA: TIntegerField
      FieldName = 'FHC_QTDE_VENDA'
      Origin = 'FHC_QTDE_VENDA'
    end
    object fdqryRel_Fechamento_CaixaECF_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ECF_DESCRICAO'
      Origin = 'ECF_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryRel_Fechamento_CaixaUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryRel_Fechamento_CaixaFHC_SISTEMA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FHC_SISTEMA'
      Origin = 'FHC_SISTEMA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 3
    end
    object fdqryRel_Fechamento_CaixaFHC_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FHC_STATUS'
      Origin = 'FHC_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 9
    end
  end
  object fdqryRel_Fechamento_Caixa_Item: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCaixa
    SQL.Strings = (
      'select '
      '    tb_fechamento_caixa_item.fhci_empresa,'
      '    tb_fechamento_caixa_item.fhci_fechamento,'
      
        '    case tb_fechamento_caixa_item.fhci_especie_moeda when '#39'DN'#39' t' +
        'hen '#39'DINHEIRO'#39
      
        '                                                     when '#39'CH'#39' t' +
        'hen '#39'CHEQUE'#39
      
        '                                                     when '#39'CC'#39' t' +
        'hen '#39'CARTAO'#39
      
        '                                                     when '#39'PZ'#39' t' +
        'hen '#39'PRAZO'#39
      '    end as fhci_especie_moeda,'
      '    tb_fechamento_caixa_item.fhci_valor_moeda,'
      '    tb_fechamento_caixa_item.fhci_valor_gaveta,'
      '    tb_fechamento_caixa_item.fhci_diferenca,'
      '    tb_fechamento_caixa_item.fhci_valor_sangria,'
      '    tb_fechamento_caixa_item.fhci_total_moeda,'
      '    tb_fechamento_caixa_item.fhci_valor_suprimento'
      'from tb_fechamento_caixa_item'
      'where '
      '   ('
      '      (tb_fechamento_caixa_item.fhci_empresa = :fhci_empresa)'
      '   and '
      
        '      (tb_fechamento_caixa_item.fhci_fechamento = :fhci_fechamen' +
        'to_caixa)'
      '   )'
      'order by tb_fechamento_caixa_item.fhci_valor_moeda desc')
    Left = 268
    Top = 226
    ParamData = <
      item
        Name = 'FHCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FHCI_FECHAMENTO_CAIXA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryRel_Fechamento_Caixa_ItemFHCI_EMPRESA: TIntegerField
      FieldName = 'FHCI_EMPRESA'
      Origin = 'FHCI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRel_Fechamento_Caixa_ItemFHCI_FECHAMENTO: TIntegerField
      FieldName = 'FHCI_FECHAMENTO'
      Origin = 'FHCI_FECHAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRel_Fechamento_Caixa_ItemFHCI_VALOR_MOEDA: TBCDField
      FieldName = 'FHCI_VALOR_MOEDA'
      Origin = 'FHCI_VALOR_MOEDA'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Fechamento_Caixa_ItemFHCI_VALOR_GAVETA: TBCDField
      FieldName = 'FHCI_VALOR_GAVETA'
      Origin = 'FHCI_VALOR_GAVETA'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Fechamento_Caixa_ItemFHCI_DIFERENCA: TBCDField
      FieldName = 'FHCI_DIFERENCA'
      Origin = 'FHCI_DIFERENCA'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Fechamento_Caixa_ItemFHCI_VALOR_SANGRIA: TBCDField
      FieldName = 'FHCI_VALOR_SANGRIA'
      Origin = 'FHCI_VALOR_SANGRIA'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Fechamento_Caixa_ItemFHCI_TOTAL_MOEDA: TBCDField
      FieldName = 'FHCI_TOTAL_MOEDA'
      Origin = 'FHCI_TOTAL_MOEDA'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Fechamento_Caixa_ItemFHCI_VALOR_SUPRIMENTO: TBCDField
      FieldName = 'FHCI_VALOR_SUPRIMENTO'
      Origin = 'FHCI_VALOR_SUPRIMENTO'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Fechamento_Caixa_ItemFHCI_ESPECIE_MOEDA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FHCI_ESPECIE_MOEDA'
      Origin = 'FHCI_ESPECIE_MOEDA'
      ProviderFlags = [pfInKey]
      ReadOnly = True
      FixedChar = True
      Size = 8
    end
  end
  object fdqryLISTA_CHEQUE_RECEBIDO_ORC: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCaixa
    SQL.Strings = (
      'select '
      '    tb_cheque_recebido.chr_empresa,'
      '    tb_cheque_recebido.chr_id,'
      '    tb_cheque_recebido.chr_cliente,'
      '    tb_cheque_recebido.chr_status,'
      '    tb_cheque_recebido.chr_situacao,'
      '    tb_cheque_recebido.chr_numero_cheque,'
      '    tb_cheque_recebido.chr_banco,'
      '    tb_cheque_recebido.chr_numero_agencia,'
      '    tb_cheque_recebido.chr_numero_conta,'
      '    tb_cheque_recebido.chr_titular,'
      '    tb_cheque_recebido.chr_valor_cheque,'
      '    tb_cheque_recebido.chr_dt_emissao,'
      '    tb_cheque_recebido.chr_dt_vencimento,'
      '    tb_cheque_recebido.chr_vencimento_original,'
      '    tb_cheque_recebido.chr_usuario,'
      '    tb_cheque_recebido.chr_dt_lancamento,'
      '    tb_cheque_recebido.chr_tipo_cheque,'
      '    tb_cheque_recebido.chr_origem,'
      '    tb_cheque_recebido.chr_id_origem,'
      '    tb_cheque_recebido.chr_bordero_deposito,'
      '    tb_cheque_recebido.chr_bordero_pagamento,'
      '    tb_cheque_recebido.chr_selecionado,'
      '    tb_cheque_recebido.chr_fechamento,'
      '    tb_cliente.cli_rsocial_nome'
      'from tb_cheque_recebido'
      
        '   left outer join tb_cliente on (tb_cheque_recebido.chr_empresa' +
        ' = tb_cliente.cli_empresa) and (tb_cheque_recebido.chr_cliente =' +
        ' tb_cliente.cli_id)'
      'where '
      '   ('
      '      (tb_cheque_recebido.chr_empresa = :empresa)'
      '    and'
      '      (tb_cheque_recebido.chr_origem = '#39'ORCAMENTO'#39')'
      '    and'
      '      (tb_cheque_recebido.chr_id_origem in (select'
      
        '                                                tb_orcamento.orc' +
        '_id'
      '                                            from tb_orcamento'
      '                                            where'
      
        '                                                  (tb_orcamento.' +
        'orc_empresa = :empresa)'
      '                                               and '
      
        '                                                  (tb_orcamento.' +
        'orc_fechamento_caixa = :fechamento_caixa)'
      '                                               and'
      
        '                                                  (tb_orcamento.' +
        'orc_status <> '#39'C'#39')'
      
        '                                            order by tb_orcament' +
        'o.orc_id desc'
      '                                             )'
      '      )'
      '   )'
      'order by tb_cheque_recebido.chr_id desc')
    Left = 440
    Top = 275
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FECHAMENTO_CAIXA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CHEQUE_RECEBIDO_ORCCHR_EMPRESA: TIntegerField
      FieldName = 'CHR_EMPRESA'
      Origin = 'CHR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_ORCCHR_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CHR_ID'
      Origin = 'CHR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_ORCCHR_CLIENTE: TIntegerField
      DisplayLabel = 'C'#243'd.Cliente'
      FieldName = 'CHR_CLIENTE'
      Origin = 'CHR_CLIENTE'
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_ORCCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_ORCCHR_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CHR_STATUS'
      Origin = 'CHR_STATUS'
      Size = 2
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_ORCCHR_SITUACAO: TStringField
      DisplayLabel = 'Situa'#231#227'o'
      FieldName = 'CHR_SITUACAO'
      Origin = 'CHR_SITUACAO'
      Size = 2
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_ORCCHR_NUMERO_CHEQUE: TStringField
      DisplayLabel = 'N'#250'mero Cheque'
      FieldName = 'CHR_NUMERO_CHEQUE'
      Origin = 'CHR_NUMERO_CHEQUE'
      Size = 15
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_ORCCHR_NUMERO_AGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'CHR_NUMERO_AGENCIA'
      Origin = 'CHR_NUMERO_AGENCIA'
      Size = 10
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_ORCCHR_NUMERO_CONTA: TStringField
      DisplayLabel = 'N'#250'mero Conta'
      FieldName = 'CHR_NUMERO_CONTA'
      Origin = 'CHR_NUMERO_CONTA'
      Size = 14
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_ORCCHR_TITULAR: TStringField
      DisplayLabel = 'Titular'
      FieldName = 'CHR_TITULAR'
      Origin = 'CHR_TITULAR'
      Size = 30
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_ORCCHR_VALOR_CHEQUE: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'CHR_VALOR_CHEQUE'
      Origin = 'CHR_VALOR_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_ORCCHR_DT_EMISSAO: TDateField
      DisplayLabel = 'Emiss'#227'o'
      FieldName = 'CHR_DT_EMISSAO'
      Origin = 'CHR_DT_EMISSAO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_ORCCHR_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Vencimento'
      FieldName = 'CHR_DT_VENCIMENTO'
      Origin = 'CHR_DT_VENCIMENTO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_ORCCHR_VENCIMENTO_ORIGINAL: TDateField
      DisplayLabel = 'Venc.Original'
      FieldName = 'CHR_VENCIMENTO_ORIGINAL'
      Origin = 'CHR_VENCIMENTO_ORIGINAL'
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_ORCCHR_USUARIO: TIntegerField
      FieldName = 'CHR_USUARIO'
      Origin = 'CHR_USUARIO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_ORCCHR_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'CHR_DT_LANCAMENTO'
      Origin = 'CHR_DT_LANCAMENTO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_ORCCHR_TIPO_CHEQUE: TStringField
      DisplayLabel = 'Tipo Cheque'
      FieldName = 'CHR_TIPO_CHEQUE'
      Origin = 'CHR_TIPO_CHEQUE'
      Size = 1
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_ORCCHR_ORIGEM: TStringField
      FieldName = 'CHR_ORIGEM'
      Origin = 'CHR_ORIGEM'
      Size = 30
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_ORCCHR_ID_ORIGEM: TIntegerField
      FieldName = 'CHR_ID_ORIGEM'
      Origin = 'CHR_ID_ORIGEM'
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_ORCCHR_SELECIONADO: TStringField
      FieldName = 'CHR_SELECIONADO'
      Origin = 'CHR_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_ORCCHR_BANCO: TStringField
      DisplayLabel = 'Banco'
      FieldName = 'CHR_BANCO'
      Origin = 'CHR_BANCO'
      Size = 10
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_ORCCHR_BORDERO_DEPOSITO: TIntegerField
      FieldName = 'CHR_BORDERO_DEPOSITO'
      Origin = 'CHR_BORDERO_DEPOSITO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_ORCCHR_BORDERO_PAGAMENTO: TIntegerField
      FieldName = 'CHR_BORDERO_PAGAMENTO'
      Origin = 'CHR_BORDERO_PAGAMENTO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_ORCCHR_FECHAMENTO: TIntegerField
      DisplayLabel = 'Fechamento'
      FieldName = 'CHR_FECHAMENTO'
      Origin = 'CHR_FECHAMENTO'
    end
  end
  object dsLISTA_CHEQUE_RECEBIDO_ORC: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CHEQUE_RECEBIDO_ORC
    Left = 440
    Top = 325
  end
  object fdqryLISTA_CHEQUE_RECEBIDO_CUP: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCaixa
    SQL.Strings = (
      'select '
      '    tb_cheque_recebido.chr_empresa,'
      '    tb_cheque_recebido.chr_id,'
      '    tb_cheque_recebido.chr_cliente,'
      '    tb_cheque_recebido.chr_status,'
      '    tb_cheque_recebido.chr_situacao,'
      '    tb_cheque_recebido.chr_numero_cheque,'
      '    tb_cheque_recebido.chr_banco,'
      '    tb_cheque_recebido.chr_numero_agencia,'
      '    tb_cheque_recebido.chr_numero_conta,'
      '    tb_cheque_recebido.chr_titular,'
      '    tb_cheque_recebido.chr_valor_cheque,'
      '    tb_cheque_recebido.chr_dt_emissao,'
      '    tb_cheque_recebido.chr_dt_vencimento,'
      '    tb_cheque_recebido.chr_vencimento_original,'
      '    tb_cheque_recebido.chr_usuario,'
      '    tb_cheque_recebido.chr_dt_lancamento,'
      '    tb_cheque_recebido.chr_tipo_cheque,'
      '    tb_cheque_recebido.chr_origem,'
      '    tb_cheque_recebido.chr_id_origem,'
      '    tb_cheque_recebido.chr_bordero_deposito,'
      '    tb_cheque_recebido.chr_bordero_pagamento,'
      '    tb_cheque_recebido.chr_selecionado,'
      '    tb_cheque_recebido.chr_fechamento,'
      '    tb_cliente.cli_rsocial_nome'
      'from tb_cheque_recebido'
      
        '   left outer join tb_cliente on (tb_cheque_recebido.chr_empresa' +
        ' = tb_cliente.cli_empresa) and (tb_cheque_recebido.chr_cliente =' +
        ' tb_cliente.cli_id)'
      'where '
      '   ('
      '      (tb_cheque_recebido.chr_empresa = :empresa)'
      '    and'
      '      (tb_cheque_recebido.chr_origem = '#39'CP.FISCAL'#39')'
      '    and'
      '      (tb_cheque_recebido.chr_id_origem in (select'
      
        '                                                tb_cupom_fiscal.' +
        'cfi_id'
      '                                            from tb_cupom_fiscal'
      '                                            where'
      
        '                                                  (tb_cupom_fisc' +
        'al.cfi_empresa = :empresa)'
      '                                               and '
      
        '                                                  (tb_cupom_fisc' +
        'al.cfi_fechamento_caixa = :fechamento_caixa)'
      '                                               and'
      
        '                                                  (tb_cupom_fisc' +
        'al.cfi_situacao <> '#39'C'#39')'
      
        '                                            order by tb_cupom_fi' +
        'scal.cfi_id desc'
      '                                             )'
      '      )'
      '   )'
      'order by tb_cheque_recebido.chr_id desc')
    Left = 639
    Top = 283
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FECHAMENTO_CAIXA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CHEQUE_RECEBIDO_CUPCHR_EMPRESA: TIntegerField
      FieldName = 'CHR_EMPRESA'
      Origin = 'CHR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_CUPCHR_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CHR_ID'
      Origin = 'CHR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_CUPCHR_CLIENTE: TIntegerField
      DisplayLabel = 'C'#243'd.Cliente'
      FieldName = 'CHR_CLIENTE'
      Origin = 'CHR_CLIENTE'
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_CUPCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_CUPCHR_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CHR_STATUS'
      Origin = 'CHR_STATUS'
      Size = 2
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_CUPCHR_SITUACAO: TStringField
      DisplayLabel = 'Situa'#231#227'o'
      FieldName = 'CHR_SITUACAO'
      Origin = 'CHR_SITUACAO'
      Size = 2
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_CUPCHR_NUMERO_CHEQUE: TStringField
      DisplayLabel = 'N'#250'mero Cheque'
      FieldName = 'CHR_NUMERO_CHEQUE'
      Origin = 'CHR_NUMERO_CHEQUE'
      Size = 15
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_CUPCHR_NUMERO_AGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'CHR_NUMERO_AGENCIA'
      Origin = 'CHR_NUMERO_AGENCIA'
      Size = 10
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_CUPCHR_NUMERO_CONTA: TStringField
      DisplayLabel = 'N'#250'mero Conta'
      FieldName = 'CHR_NUMERO_CONTA'
      Origin = 'CHR_NUMERO_CONTA'
      Size = 14
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_CUPCHR_TITULAR: TStringField
      DisplayLabel = 'Titular'
      FieldName = 'CHR_TITULAR'
      Origin = 'CHR_TITULAR'
      Size = 30
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_CUPCHR_VALOR_CHEQUE: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'CHR_VALOR_CHEQUE'
      Origin = 'CHR_VALOR_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_CUPCHR_DT_EMISSAO: TDateField
      DisplayLabel = 'Emiss'#227'o'
      FieldName = 'CHR_DT_EMISSAO'
      Origin = 'CHR_DT_EMISSAO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_CUPCHR_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Vencimento'
      FieldName = 'CHR_DT_VENCIMENTO'
      Origin = 'CHR_DT_VENCIMENTO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_CUPCHR_VENCIMENTO_ORIGINAL: TDateField
      DisplayLabel = 'Venc.Original'
      FieldName = 'CHR_VENCIMENTO_ORIGINAL'
      Origin = 'CHR_VENCIMENTO_ORIGINAL'
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_CUPCHR_USUARIO: TIntegerField
      FieldName = 'CHR_USUARIO'
      Origin = 'CHR_USUARIO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_CUPCHR_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'CHR_DT_LANCAMENTO'
      Origin = 'CHR_DT_LANCAMENTO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_CUPCHR_TIPO_CHEQUE: TStringField
      DisplayLabel = 'Tipo Cheque'
      FieldName = 'CHR_TIPO_CHEQUE'
      Origin = 'CHR_TIPO_CHEQUE'
      Size = 1
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_CUPCHR_ORIGEM: TStringField
      FieldName = 'CHR_ORIGEM'
      Origin = 'CHR_ORIGEM'
      Size = 30
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_CUPCHR_ID_ORIGEM: TIntegerField
      FieldName = 'CHR_ID_ORIGEM'
      Origin = 'CHR_ID_ORIGEM'
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_CUPCHR_SELECIONADO: TStringField
      FieldName = 'CHR_SELECIONADO'
      Origin = 'CHR_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_CUPCHR_BANCO: TStringField
      DisplayLabel = 'Banco'
      FieldName = 'CHR_BANCO'
      Origin = 'CHR_BANCO'
      Size = 10
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_CUPCHR_BORDERO_DEPOSITO: TIntegerField
      FieldName = 'CHR_BORDERO_DEPOSITO'
      Origin = 'CHR_BORDERO_DEPOSITO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_CUPCHR_BORDERO_PAGAMENTO: TIntegerField
      FieldName = 'CHR_BORDERO_PAGAMENTO'
      Origin = 'CHR_BORDERO_PAGAMENTO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDO_CUPCHR_FECHAMENTO: TIntegerField
      DisplayLabel = 'Fechamento'
      FieldName = 'CHR_FECHAMENTO'
      Origin = 'CHR_FECHAMENTO'
    end
  end
  object dsLISTA_CHEQUE_RECEBIDO_CUP: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CHEQUE_RECEBIDO_CUP
    Left = 639
    Top = 325
  end
  object frxdbdtstIMPRIME_FX_CAPA: TfrxDBDataset
    UserName = 'frxDBDatasetFX_CAPA'
    CloseDataSource = False
    FieldAliases.Strings = (
      'FHC_USUARIO=FHC_USUARIO'
      'FHC_DT_FECHAMENTO=FHC_DT_FECHAMENTO'
      'FHC_SISTEMA=FHC_SISTEMA'
      'FHC_STATUS=FHC_STATUS'
      'USU_NOME=USU_NOME'
      'FHC_VALOR_TOTAL=FHC_VALOR_TOTAL'
      'FHC_VALOR_GAVETA=FHC_VALOR_GAVETA'
      'FHC_VALOR_DIFERENCA=FHC_VALOR_DIFERENCA'
      'FHC_VALOR_VENDA=FHC_VALOR_VENDA'
      'FHC_VALOR_SUP=FHC_VALOR_SUP'
      'FHC_VALOR_SAN=FHC_VALOR_SAN'
      'FHC_QTDE_VENDA=FHC_QTDE_VENDA'
      'FHC_VALOR_TAXA=FHC_VALOR_TAXA'
      'FHC_DT_LANCAMENTO=FHC_DT_LANCAMENTO'
      'ECF_ID=ECF_ID'
      'ECF_DESCRICAO=ECF_DESCRICAO')
    DataSet = fdqryIMPRIMIR_FECHAMENTO_CAIXA
    BCDToCurrency = False
    DataSetOptions = []
    Left = 1028
    Top = 275
  end
  object frxdbdtstIMPRIME_FX_ITENS: TfrxDBDataset
    UserName = 'frxDBDatasetFX_ITENS'
    CloseDataSource = False
    FieldAliases.Strings = (
      'FHCI_ESPECIE_MOEDA=FHCI_ESPECIE_MOEDA'
      'FHCI_VALOR_MOEDA=FHCI_VALOR_MOEDA'
      'FHCI_VALOR_GAVETA=FHCI_VALOR_GAVETA'
      'FHCI_DIFERENCA=FHCI_DIFERENCA'
      'FHCI_VALOR_SANGRIA=FHCI_VALOR_SANGRIA'
      'FHCI_TOTAL_MOEDA=FHCI_TOTAL_MOEDA'
      'FHCI_VALOR_SUPRIMENTO=FHCI_VALOR_SUPRIMENTO')
    DataSet = fdqryIMPRIMIR_FECHAMENTO_ITEM
    BCDToCurrency = False
    DataSetOptions = []
    Left = 1028
    Top = 325
  end
  object frxIMPRIME_FX_CAIXA: TfrxReport
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintMode = pmSplit
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42425.726429004600000000
    ReportOptions.LastChange = 46112.411265601860000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'var'
      
        '  vTotalDinheiro, vTotalSuprimento, vTotalSangria, vTotalCartao:' +
        ' double;'
      '                                          '
      'procedure ItensFxCaixaOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  if (<frxDBDatasetFX_ITENS."FHCI_ESPECIE_MOEDA"> = '#39'DINHEIRO'#39') ' +
        'then'
      
        '    vTotalDinheiro := vTotalDinheiro + <frxDBDatasetFX_ITENS."FH' +
        'CI_VALOR_MOEDA">;'
      ''
      
        '  if ((<frxDBDatasetFX_ITENS."FHCI_ESPECIE_MOEDA"> = '#39'CARTAO CRE' +
        'DITO'#39') or'
      
        '     (<frxDBDatasetFX_ITENS."FHCI_ESPECIE_MOEDA"> = '#39'CARTAO DEBI' +
        'TO'#39'))                          '
      '  then'
      
        '    vTotalCartao := vTotalCartao + <frxDBDatasetFX_ITENS."FHCI_V' +
        'ALOR_MOEDA">;        '
      'end;'
      ''
      'procedure ReportSummary1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '    mmTotalCaixa.Text :=  FormatFloat('#39'##,##0.00'#39' , ((vTotaldinh' +
        'eiro + vTotalsuprimento) - vTotalsangria));'
      ''
      
        '    mmTotalCartao.Text :=  FormatFloat('#39'##,##0.00'#39' , vTotalCarta' +
        'o);        '
      '  '
      
        '{  if (<frxDBDatasetFX_CAPA."FHC_VALOR_TAXA"> > 0) then         ' +
        '                                '
      
        '    mmTotalDinheiro.Text :=  FormatFloat('#39'##,##0.00'#39' , ((vTotald' +
        'inheiro + vTotalsuprimento) -'
      
        '                                                        (<frxDBD' +
        'atasetFX_CAPA."FHC_VALOR_TAXA"> + vTotalsangria)))  '
      '  else'
      
        '    mmTotalDinheiro.Text := '#39'0,00'#39';}                            ' +
        '            '
      '               '
      'end;'
      ''
      'procedure CabecalhoItensOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if not(<frxDBDatasetFX_CAPA."FHC_VALOR_TAXA"> > 0) then'
      '  begin'
      '    mmTituloDinheiro.Visible := False;'
      
        '    mmTotalDinheiro.Visible := False;                           ' +
        '   '
      '  end;            '
      'end;'
      ''
      'procedure SuprimentosOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  vTotalsuprimento := vTotalsuprimento + <frxDBDatasetFX_SUPRIME' +
        'NTO."ORCS_VALOR">;         '
      'end;'
      ''
      'procedure SangriasOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  vTotalsangria := vTotalsangria + <frxDBDatasetFX_SANGRIA."ORCS' +
        '_VALOR">;  '
      'end;'
      ''
      'procedure ReportTitle1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if (<vNumId> = '#39#39') Then'
      
        '    ReportTitle1.Height := 10;                                  ' +
        '    '
      'end;'
      ''
      'begin'
      ''
      '  vTotaldinheiro := 0;'
      '  vTotalsuprimento := 0;'
      '  vTotalsangria := 0;'
      '  vTotalCartao := 0;           '
      '       '
      'end.')
    Left = 1028
    Top = 566
    Datasets = <
      item
        DataSet = frxdbdtstIMPRIME_FX_CAPA
        DataSetName = 'frxDBDatasetFX_CAPA'
      end
      item
        DataSet = frxdbdtstIMPRIME_GELADEIRA
        DataSetName = 'frxDBDatasetFX_GELADEIRA'
      end
      item
        DataSet = frxdbdtstIMPRIME_FX_ITENS
        DataSetName = 'frxDBDatasetFX_ITENS'
      end
      item
        DataSet = frxdbdtstIMPRIME_FX_SANGRIA
        DataSetName = 'frxDBDatasetFX_SANGRIA'
      end
      item
        DataSet = frxdbdtstIMPRIME_FX_SUPRIMENTO
        DataSetName = 'frxDBDatasetFX_SUPRIMENTO'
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
        Name = 'vNumId'
        Value = Null
      end
      item
        Name = 'vCaixa'
        Value = Null
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelTicketOrcamento: TfrxReportPage
      PaperWidth = 72.000000000000000000
      PaperHeight = 10000.000000000000000000
      PaperSize = 256
      LeftMargin = 1.000000000000000000
      RightMargin = 2.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      EndlessHeight = True
      MirrorMode = []
      ResetPageNumbers = True
      object CabecalhoItens: TfrxHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 41.574803149606300000
        Top = 158.740260000000000000
        Width = 260.787570000000000000
        OnBeforePrint = 'CabecalhoItensOnBeforePrint'
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Top = 20.000000000000000000
          Width = 258.897637795276000000
          Height = 19.653543310000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 22.000699470000000000
          Width = 75.968503940000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'TP. MOEDA')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 145.206974120000000000
          Top = 22.000699470000000000
          Width = 67.275590550000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'TOT. GAVETA')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 77.364705900000000000
          Top = 22.000699470000000000
          Width = 67.275590550000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'TOT. CAIXA')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 213.448441500000000000
          Top = 22.000699470000000000
          Width = 45.770078740157500000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'DIFER.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 0.952380950000000000
          Top = 2.647804290000010000
          Width = 258.897637800000000000
          Height = 17.007874020000000000
          DataSet = DMOrcamento.frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'USUARIO: [frxDBDatasetFX_CAPA."USU_NOME"]')
          ParentFont = False
          WordWrap = False
          Formats = <
            item
            end
            item
            end>
        end
      end
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 78.236213150000000000
        Top = 18.897650000000000000
        Width = 260.787570000000000000
        OnBeforePrint = 'ReportTitle1OnBeforePrint'
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 1.052631580000000000
          Width = 258.897637795276000000
          Height = 26.456710000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'FECHAMENTO DE CAIXA')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 44.016122990000000000
          Width = 258.897630470000000000
          Height = 17.007874020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              'Caixa: [frxDBDatasetFX_CAPA."ECF_ID"] - [frxDBDatasetFX_CAPA."EC' +
              'F_DESCRICAO"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 26.968503940000000000
          Width = 258.897630470000000000
          Height = 17.007874020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'DATA: [frxDBDatasetFX_CAPA."FHC_DT_FECHAMENTO"]')
          ParentFont = False
          WordWrap = False
        end
      end
      object ItensFxCaixa: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677165350000000000
        Top = 222.992270000000000000
        Width = 260.787570000000000000
        OnBeforePrint = 'ItensFxCaixaOnBeforePrint'
        DataSet = frxdbdtstIMPRIME_FX_ITENS
        DataSetName = 'frxDBDatasetFX_ITENS'
        RowCount = 0
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Width = 258.897637795276000000
          Height = 22.677165350000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 1.889763780000010000
          Width = 75.968503940000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetFX_ITENS."FHCI_ESPECIE_MOEDA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 145.206974120000000000
          Top = 1.889763780000010000
          Width = 67.275590550000000000
          Height = 18.897637800000000000
          DataSet = frxdbdtstIMPRIME_FX_ITENS
          DataSetName = 'frxDBDatasetFX_ITENS'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[<frxDBDatasetFX_ITENS."FHCI_VALOR_GAVETA"> - <frxDBDatasetFX_IT' +
              'ENS."FHCI_VALOR_SUPRIMENTO">]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 77.364705900000000000
          Top = 1.889763780000010000
          Width = 67.275590550000000000
          Height = 18.897637800000000000
          DataField = 'FHCI_VALOR_MOEDA'
          DataSet = frxdbdtstIMPRIME_FX_ITENS
          DataSetName = 'frxDBDatasetFX_ITENS'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetFX_ITENS."FHCI_VALOR_MOEDA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 213.448441500000000000
          Top = 1.889763780000010000
          Width = 45.770078740000000000
          Height = 18.897637800000000000
          DataSet = frxdbdtstIMPRIME_FX_ITENS
          DataSetName = 'frxDBDatasetFX_ITENS'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[(<frxDBDatasetFX_ITENS."FHCI_VALOR_MOEDA"> + <frxDBDatasetFX_IT' +
              'ENS."FHCI_VALOR_SUPRIMENTO">) - <frxDBDatasetFX_ITENS."FHCI_VALO' +
              'R_GAVETA">]')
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
        Height = 96.130488570000000000
        Top = 850.394250000000000000
        Width = 260.787570000000000000
        object Memo53: TfrxMemoView
          AllowVectorExport = True
          Left = 0.755905510000000000
          Top = 0.755905510000048000
          Width = 258.897637800000000000
          Height = 94.828044210000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '.'
            ''
            'Ass. ______________________________________________'
            ''
            ''
            ''
            '.')
          ParentFont = False
        end
      end
      object CabecalhoSuprimento: TfrxHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 20.787401570000000000
        Top = 268.346630000000000000
        Width = 260.787570000000000000
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 0.952380950000000000
          Top = 1.133858270000020000
          Width = 258.897637800000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '*************** SUPRIMENTO ***************')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object Suprimentos: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 41.574783620000000000
        Top = 313.700990000000000000
        Width = 260.787570000000000000
        OnBeforePrint = 'SuprimentosOnBeforePrint'
        DataSet = frxdbdtstIMPRIME_FX_SUPRIMENTO
        DataSetName = 'frxDBDatasetFX_SUPRIMENTO'
        RowCount = 0
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 171.031123550000000000
          Top = 1.649968570000000000
          Width = 88.818887870000000000
          Height = 18.897637800000000000
          DataField = 'ORCS_VALOR'
          DataSet = frxdbdtstIMPRIME_FX_SUPRIMENTO
          DataSetName = 'frxDBDatasetFX_SUPRIMENTO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetFX_SUPRIMENTO."ORCS_VALOR"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 1.649968570000000000
          Width = 166.299320000000000000
          Height = 18.897637800000000000
          DataField = 'ORCS_ESPECIE_MOEDA'
          DataSet = frxdbdtstIMPRIME_FX_SUPRIMENTO
          DataSetName = 'frxDBDatasetFX_SUPRIMENTO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = []
          HAlign = haBlock
          Memo.UTF8W = (
            '[frxDBDatasetFX_SUPRIMENTO."ORCS_ESPECIE_MOEDA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDatasetFX_SUPRIMENTOORCS_OBS: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 19.976190000000000000
          Width = 258.897630470000000000
          Height = 18.897637800000000000
          DataField = 'ORCS_OBS'
          DataSet = frxdbdtstIMPRIME_FX_SUPRIMENTO
          DataSetName = 'frxDBDatasetFX_SUPRIMENTO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Memo.UTF8W = (
            '[frxDBDatasetFX_SUPRIMENTO."ORCS_OBS"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object CabecalhoSangria: TfrxHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 377.953000000000000000
        Width = 260.787570000000000000
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 0.952380950000000000
          Top = 1.133858270000020000
          Width = 258.897637800000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '***************** SANGRIA *****************')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object Sangrias: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 41.574783620000000000
        Top = 423.307360000000000000
        Width = 260.787570000000000000
        OnBeforePrint = 'SangriasOnBeforePrint'
        DataSet = frxdbdtstIMPRIME_FX_SANGRIA
        DataSetName = 'frxDBDatasetFX_SANGRIA'
        RowCount = 0
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 171.031123550000000000
          Top = 1.274581899999990000
          Width = 88.818887870000000000
          Height = 18.897637800000000000
          DataField = 'ORCS_VALOR'
          DataSet = frxdbdtstIMPRIME_FX_SANGRIA
          DataSetName = 'frxDBDatasetFX_SANGRIA'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetFX_SANGRIA."ORCS_VALOR"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 1.274581899999990000
          Width = 166.299320000000000000
          Height = 18.897637800000000000
          DataField = 'ORCS_ESPECIE_MOEDA'
          DataSet = frxdbdtstIMPRIME_FX_SANGRIA
          DataSetName = 'frxDBDatasetFX_SANGRIA'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = []
          HAlign = haBlock
          Memo.UTF8W = (
            '[frxDBDatasetFX_SANGRIA."ORCS_ESPECIE_MOEDA"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 20.354050000000000000
          Width = 258.897637800000000000
          Height = 18.897637800000000000
          DataField = 'ORCS_OBS'
          DataSet = frxdbdtstIMPRIME_FX_SANGRIA
          DataSetName = 'frxDBDatasetFX_SANGRIA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Memo.UTF8W = (
            '[frxDBDatasetFX_SANGRIA."ORCS_OBS"]')
          ParentFont = False
          WordWrap = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 158.740172130000000000
        Top = 668.976810000000000000
        Width = 260.787570000000000000
        OnBeforePrint = 'ReportSummary1OnBeforePrint'
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 169.031123550000000000
          Top = 2.450426440000000000
          Width = 92.598427640000000000
          Height = 15.118107800000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetFX_CAPA."FHC_QTDE_VENDA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 1.968878890000000000
          Top = 2.450426440000000000
          Width = 166.299320000000000000
          Height = 15.118107800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haBlock
          Memo.UTF8W = (
            'QTDE VENDAS:')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 169.031123550000000000
          Top = 17.131918550000000000
          Width = 92.598427640000000000
          Height = 15.118107800000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetFX_CAPA."FHC_VALOR_VENDA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 1.968878890000000000
          Top = 17.131918550000000000
          Width = 166.299320000000000000
          Height = 15.118107800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haBlock
          Memo.UTF8W = (
            'TOTAL VENDA (R$):')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 169.031123550000000000
          Top = 46.816129070000000000
          Width = 92.598427640000000000
          Height = 15.118107800000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetFX_CAPA."FHC_VALOR_SAN"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 1.968878890000000000
          Top = 46.816129070000000000
          Width = 166.299320000000000000
          Height = 15.118107800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haBlock
          Memo.UTF8W = (
            'SANGRIA (R$)(-) :')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 169.031123550000000000
          Top = 62.299009050000000000
          Width = 92.598427640000000000
          Height = 15.118107800000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetFX_CAPA."FHC_VALOR_SUP"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 1.968878890000000000
          Top = 62.299009050000000000
          Width = 166.299320000000000000
          Height = 15.118107800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haBlock
          Memo.UTF8W = (
            'SUPRIMENTO (R$)(+):')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmTotalCaixa: TfrxMemoView
          AllowVectorExport = True
          Left = 169.031123550000000000
          Top = 93.314779050000000000
          Width = 92.598427640000000000
          Height = 15.118107800000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haRight
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 1.968878890000000000
          Top = 93.314779050000000000
          Width = 166.299320000000000000
          Height = 15.118107800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haBlock
          Memo.UTF8W = (
            'TOTAL DINHEIRO (R$)(=):')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 169.031123550000000000
          Top = 123.632342380000000000
          Width = 92.598427640000000000
          Height = 15.118107800000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetFX_CAPA."FHC_VALOR_DIFERENCA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 1.968878890000000000
          Top = 123.632342380000000000
          Width = 166.299320000000000000
          Height = 15.118107800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haBlock
          Memo.UTF8W = (
            'DIFERENCA (R$):')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 169.031123550000000000
          Top = 108.424860000000000000
          Width = 92.598427640000000000
          Height = 15.118107800000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetFX_CAPA."FHC_VALOR_TAXA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 1.968878890000000000
          Top = 108.424860000000000000
          Width = 166.299320000000000000
          Height = 15.118107800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haBlock
          Memo.UTF8W = (
            'TAXA ENTREGA (R$):')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmTotalDinheiro: TfrxMemoView
          AllowVectorExport = True
          Left = 169.031123550000000000
          Top = 138.504020000000000000
          Width = 92.598427640000000000
          Height = 15.118107800000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haRight
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmTituloDinheiro: TfrxMemoView
          AllowVectorExport = True
          Left = 1.968878890000000000
          Top = 138.504020000000000000
          Width = 166.299320000000000000
          Height = 15.118107800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haBlock
          Memo.UTF8W = (
            'TOTAL DINHEIRO (R$):')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 169.031123550000000000
          Top = 78.031539999999900000
          Width = 92.598427640000000000
          Height = 15.118107800000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            
              '[(<frxDBDatasetFX_CAPA."FHC_VALOR_VENDA"> + <frxDBDatasetFX_CAPA' +
              '."FHC_VALOR_SUP">) - <frxDBDatasetFX_CAPA."FHC_VALOR_SAN">]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 1.968878890000000000
          Top = 78.031539999999900000
          Width = 166.299320000000000000
          Height = 15.118107800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haBlock
          Memo.UTF8W = (
            'TOTAL CAIXA (R$)(=):')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmTotalCartao: TfrxMemoView
          AllowVectorExport = True
          Left = 169.031123550000000000
          Top = 32.015770000000000000
          Width = 92.598427640000000000
          Height = 15.118107800000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haRight
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 1.968878890000000000
          Top = 32.015770000000000000
          Width = 166.299320000000000000
          Height = 15.118107800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haBlock
          Memo.UTF8W = (
            'TOTAL CARTAO (R$):')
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
        Height = 37.795300000000000000
        Top = 570.709030000000000000
        Width = 260.787570000000000000
        DataSet = frxdbdtstIMPRIME_GELADEIRA
        DataSetName = 'frxDBDatasetFX_GELADEIRA'
        RowCount = 0
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Top = 17.352195710000000000
          Width = 258.897637800000000000
          Height = 19.653543310000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 122.206974120000000000
          Top = 19.352895180000000000
          Width = 67.275590550000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetFX_GELADEIRA."QUANTIDADE_VENDIDA"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 54.364705900000000000
          Top = 19.352895180000000000
          Width = 67.275590550000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetFX_GELADEIRA."VITI_QTDE"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Left = 190.448441500000000000
          Top = 19.352895180000000000
          Width = 67.275590550000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetFX_GELADEIRA."QUANTIDADE_DISPONIVEL"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo42: TfrxMemoView
          AllowVectorExport = True
          Left = 0.952380950000000000
          Width = 258.897637800000000000
          Height = 17.007874020000000000
          DataSet = DMOrcamento.frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetFX_GELADEIRA."PRD_DESCRICAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object Header1: TfrxHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 60.472480000000000000
        Top = 487.559370000000000000
        Width = 260.787570000000000000
        object Memo43: TfrxMemoView
          AllowVectorExport = True
          Top = 42.131725710000000000
          Width = 258.897637800000000000
          Height = 19.653543310000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo44: TfrxMemoView
          AllowVectorExport = True
          Left = 122.206974120000000000
          Top = 44.132425180000000000
          Width = 67.275590550000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'VENDIDO')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo45: TfrxMemoView
          AllowVectorExport = True
          Left = 54.364705900000000000
          Top = 44.132425180000000000
          Width = 67.275590550000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'ENTRADA')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo46: TfrxMemoView
          AllowVectorExport = True
          Left = 190.448441500000000000
          Top = 44.132425180000000000
          Width = 67.275590550000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'RESTANTE')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo47: TfrxMemoView
          AllowVectorExport = True
          Left = 0.952380950000000000
          Top = 21.000000000000000000
          Width = 258.897637800000000000
          Height = 17.007874020000000000
          DataSet = DMOrcamento.frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'DESCRICAO DO PRODUTO')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo48: TfrxMemoView
          AllowVectorExport = True
          Top = 1.000000000000000000
          Width = 258.897637800000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '************* GELADEIRA/VITRINE ************')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
  object fdqryTB_FX_CX_CONFIG: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCaixa
    SQL.Strings = (
      'select * '
      'from tb_fechamento_caixa_config'
      'where '
      '   ('
      '      (tb_fechamento_caixa_config.fcg_empresa = :fcg_empresa)'
      '   )')
    Left = 835
    Top = 275
    ParamData = <
      item
        Name = 'FCG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_FX_CX_CONFIGFCG_EMPRESA: TIntegerField
      FieldName = 'FCG_EMPRESA'
      Origin = 'FCG_EMPRESA'
    end
    object fdqryTB_FX_CX_CONFIGFCG_TIPO_IMPRESSAO: TStringField
      FieldName = 'FCG_TIPO_IMPRESSAO'
      Origin = 'FCG_TIPO_IMPRESSAO'
      Size = 1
    end
    object fdqryTB_FX_CX_CONFIGFCG_ARQUIVO_IMPRESSAO: TStringField
      FieldName = 'FCG_ARQUIVO_IMPRESSAO'
      Origin = 'FCG_ARQUIVO_IMPRESSAO'
      Size = 255
    end
    object fdqryTB_FX_CX_CONFIGFCG_MOSTRAR_PREVIEW: TStringField
      FieldName = 'FCG_MOSTRAR_PREVIEW'
      Origin = 'FCG_MOSTRAR_PREVIEW'
      Size = 1
    end
    object fdqryTB_FX_CX_CONFIGFCG_MOSTRAR_IMP: TStringField
      FieldName = 'FCG_MOSTRAR_IMP'
      Origin = 'FCG_MOSTRAR_IMP'
      Size = 1
    end
    object fdqryTB_FX_CX_CONFIGFCG_TIPO_CX: TStringField
      FieldName = 'FCG_TIPO_CX'
      Origin = 'FCG_TIPO_CX'
      Size = 1
    end
    object fdqryTB_FX_CX_CONFIGFCG_MOVIMENTAR_CAIXA: TStringField
      FieldName = 'FCG_MOVIMENTAR_CAIXA'
      Origin = 'FCG_MOVIMENTAR_CAIXA'
      Size = 1
    end
    object fdqryTB_FX_CX_CONFIGFCG_CX_PADRAO_SANGRIA: TIntegerField
      FieldName = 'FCG_CX_PADRAO_SANGRIA'
      Origin = 'FCG_CX_PADRAO_SANGRIA'
    end
    object fdqryTB_FX_CX_CONFIGFCG_CX_PADRAO_SUPRIMENTO: TIntegerField
      FieldName = 'FCG_CX_PADRAO_SUPRIMENTO'
      Origin = 'FCG_CX_PADRAO_SUPRIMENTO'
    end
    object fdqryTB_FX_CX_CONFIGFCG_INFORMAR_CX_SANGRIA: TStringField
      FieldName = 'FCG_INFORMAR_CX_SANGRIA'
      Origin = 'FCG_INFORMAR_CX_SANGRIA'
      Size = 1
    end
    object fdqryTB_FX_CX_CONFIGFCG_INFORMAR_CX_SUPRIMENTO: TStringField
      FieldName = 'FCG_INFORMAR_CX_SUPRIMENTO'
      Origin = 'FCG_INFORMAR_CX_SUPRIMENTO'
      Size = 1
    end
    object fdqryTB_FX_CX_CONFIGFCG_CONTROLAR_SALDO_INICIAL: TStringField
      FieldName = 'FCG_CONTROLAR_SALDO_INICIAL'
      Origin = 'FCG_CONTROLAR_SALDO_INICIAL'
      Size = 1
    end
    object fdqryTB_FX_CX_CONFIGFCG_SOMAR_PRE_VENDA: TStringField
      FieldName = 'FCG_SOMAR_PRE_VENDA'
      Origin = 'FCG_SOMAR_PRE_VENDA'
      Size = 1
    end
    object fdqryTB_FX_CX_CONFIGFCG_SOMAR_OS: TStringField
      FieldName = 'FCG_SOMAR_OS'
      Origin = 'FCG_SOMAR_OS'
      Size = 1
    end
    object fdqryTB_FX_CX_CONFIGFCG_POR_DATA: TStringField
      FieldName = 'FCG_POR_DATA'
      Origin = 'FCG_POR_DATA'
      Size = 1
    end
    object fdqryTB_FX_CX_CONFIGFCG_ABRIR_GAVETA: TStringField
      FieldName = 'FCG_ABRIR_GAVETA'
      Origin = 'FCG_ABRIR_GAVETA'
      Size = 1
    end
    object fdqryTB_FX_CX_CONFIGFCG_CONTA_CAIXA: TIntegerField
      FieldName = 'FCG_CONTA_CAIXA'
      Origin = 'FCG_CONTA_CAIXA'
    end
    object fdqryTB_FX_CX_CONFIGFCG_CAIXA_FILIAL: TStringField
      FieldName = 'FCG_CAIXA_FILIAL'
      Origin = 'FCG_CAIXA_FILIAL'
      Size = 1
    end
  end
  object dsTB_FX_CX_CONFIG: TDataSource
    DataSet = fdqryTB_FX_CX_CONFIG
    Left = 835
    Top = 325
  end
  object fdqryIMPRIMIR_FECHAMENTO_SUP: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCaixa
    SQL.Strings = (
      
        'select                                                          ' +
        '            '
      
        '    case tb_orcamento_san_sup.orcs_especie_moeda when '#39'DN'#39' then ' +
        #39'DINHEIRO'#39
      
        '                                                 when '#39'CC'#39' then ' +
        #39'CARTAO'#39
      
        '                                                 when '#39'CH'#39' then ' +
        #39'CHEQUE'#39
      
        '                                                 when '#39'PZ'#39' then ' +
        #39'PRAZO'#39
      
        '                                                 when '#39'PX'#39' then ' +
        #39'PIX'#39
      
        '                                                 when '#39'PS'#39' then ' +
        #39'PIX SAQUE'#39
      '    end as orcs_especie_moeda,'
      '    tb_orcamento_san_sup.orcs_obs,'
      '    tb_orcamento_san_sup.orcs_valor'
      
        'from tb_orcamento_san_sup                                       ' +
        '            '
      
        'where                                                           ' +
        '            '
      
        '   (                                                            ' +
        '            '
      
        '      (tb_orcamento_san_sup.orcs_empresa = :orcs_empresa)       ' +
        '            '
      
        '   and                                                          ' +
        '            '
      
        '      ((tb_orcamento_san_sup.orcs_fechamento_caixa = :orcs_fecha' +
        'mento) or'
      '      (tb_orcamento_san_sup.orcs_dt_emissao = :orcs_dt_emissao))'
      ''
      
        '   and                                                          ' +
        '            '
      
        '      (tb_orcamento_san_sup.orcs_tipo = '#39'S'#39')                    ' +
        '          '
      '   )'
      ''
      
        'order by tb_orcamento_san_sup.orcs_id                           ' +
        '            ')
    Left = 1028
    Top = 124
    ParamData = <
      item
        Name = 'ORCS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'ORCS_FECHAMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'ORCS_DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryIMPRIMIR_FECHAMENTO_SUPORCS_ESPECIE_MOEDA: TStringField
      AutoGenerateValue = arDefault
      DisplayWidth = 15
      FieldName = 'ORCS_ESPECIE_MOEDA'
      Origin = 'ORCS_ESPECIE_MOEDA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 15
    end
    object fdqryIMPRIMIR_FECHAMENTO_SUPORCS_OBS: TStringField
      FieldName = 'ORCS_OBS'
      Origin = 'ORCS_OBS'
      Size = 96
    end
    object fdqryIMPRIMIR_FECHAMENTO_SUPORCS_VALOR: TBCDField
      FieldName = 'ORCS_VALOR'
      Origin = 'ORCS_VALOR'
      Precision = 18
      Size = 2
    end
  end
  object fdqryIMPRIMIR_FECHAMENTO_SAN: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCaixa
    SQL.Strings = (
      
        'select                                                          ' +
        '            '
      
        '    case tb_orcamento_san_sup.orcs_especie_moeda when '#39'DN'#39' then ' +
        #39'DINHEIRO'#39
      
        '                                                 when '#39'CC'#39' then ' +
        #39'CARTAO'#39
      
        '                                                 when '#39'CH'#39' then ' +
        #39'CHEQUE'#39
      
        '                                                 when '#39'PZ'#39' then ' +
        #39'PRAZO'#39
      
        '                                                 when '#39'PX'#39' then ' +
        #39'PIX'#39
      
        '                                                 when '#39'PS'#39' then ' +
        #39'PIX SAQUE'#39
      '    end as orcs_especie_moeda,'
      '    tb_orcamento_san_sup.orcs_obs,'
      
        '    tb_orcamento_san_sup.orcs_valor                             ' +
        '            '
      
        'from tb_orcamento_san_sup                                       ' +
        '            '
      
        'where                                                           ' +
        '            '
      
        '   (                                                            ' +
        '            '
      
        '      (tb_orcamento_san_sup.orcs_empresa = :orcs_empresa)       ' +
        '            '
      
        '   and                                                          ' +
        '            '
      
        '      ((tb_orcamento_san_sup.orcs_fechamento_caixa = :orcs_fecha' +
        'mento) or'
      
        '      (tb_orcamento_san_sup.orcs_dt_emissao = :orcs_dt_emissao))' +
        ' '
      
        '   and                                                          ' +
        '            '
      
        '      (tb_orcamento_san_sup.orcs_tipo = '#39'R'#39')                    ' +
        '          '
      
        '   )                                                            ' +
        '            '
      
        'order by tb_orcamento_san_sup.orcs_id                           ' +
        '            ')
    Left = 1028
    Top = 178
    ParamData = <
      item
        Name = 'ORCS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORCS_FECHAMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'ORCS_DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryIMPRIMIR_FECHAMENTO_SANORCS_ESPECIE_MOEDA: TStringField
      AutoGenerateValue = arDefault
      DisplayWidth = 20
      FieldName = 'ORCS_ESPECIE_MOEDA'
      Origin = 'ORCS_ESPECIE_MOEDA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
    end
    object fdqryIMPRIMIR_FECHAMENTO_SANORCS_OBS: TStringField
      FieldName = 'ORCS_OBS'
      Origin = 'ORCS_OBS'
      Size = 96
    end
    object fdqryIMPRIMIR_FECHAMENTO_SANORCS_VALOR: TBCDField
      FieldName = 'ORCS_VALOR'
      Origin = 'ORCS_VALOR'
      Precision = 18
      Size = 2
    end
  end
  object frxdbdtstIMPRIME_FX_SUPRIMENTO: TfrxDBDataset
    UserName = 'frxDBDatasetFX_SUPRIMENTO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'ORCS_ESPECIE_MOEDA=ORCS_ESPECIE_MOEDA'
      'ORCS_OBS=ORCS_OBS'
      'ORCS_VALOR=ORCS_VALOR')
    DataSet = fdqryIMPRIMIR_FECHAMENTO_SUP
    BCDToCurrency = False
    DataSetOptions = []
    Left = 1028
    Top = 374
  end
  object frxdbdtstIMPRIME_FX_SANGRIA: TfrxDBDataset
    UserName = 'frxDBDatasetFX_SANGRIA'
    CloseDataSource = False
    FieldAliases.Strings = (
      'ORCS_ESPECIE_MOEDA=ORCS_ESPECIE_MOEDA'
      'ORCS_OBS=ORCS_OBS'
      'ORCS_VALOR=ORCS_VALOR')
    DataSet = fdqryIMPRIMIR_FECHAMENTO_SAN
    BCDToCurrency = False
    DataSetOptions = []
    Left = 1028
    Top = 419
  end
  object fdqryTB_FECHAMENTO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCaixa
    SQL.Strings = (
      'select '
      '    tb_fechamento_caixa_item.fhci_empresa,'
      '    tb_fechamento_caixa_item.fhci_fechamento,'
      '    tb_fechamento_caixa_item.fhci_especie_moeda,'
      '    tb_fechamento_caixa_item.fhci_valor_moeda,'
      '    tb_fechamento_caixa_item.fhci_valor_gaveta,'
      '    tb_fechamento_caixa_item.fhci_diferenca,'
      '    tb_fechamento_caixa_item.fhci_valor_sangria,'
      '    tb_fechamento_caixa_item.fhci_total_moeda,'
      '    tb_fechamento_caixa_item.fhci_valor_suprimento'
      'from tb_fechamento_caixa_item'
      'where '
      '   ('
      '      (tb_fechamento_caixa_item.fhci_empresa = :fhci_empresa)'
      '   and '
      
        '      (tb_fechamento_caixa_item.fhci_fechamento = :fhci_fechamen' +
        'to_caixa)'
      '   and '
      
        '      (tb_fechamento_caixa_item.fhci_especie_moeda = :fhci_espec' +
        'ie_moeda)'
      '   )')
    Left = 96
    Top = 275
    ParamData = <
      item
        Name = 'FHCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FHCI_FECHAMENTO_CAIXA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'FHCI_ESPECIE_MOEDA'
        ParamType = ptInput
      end>
    object fdqryTB_FECHAMENTO_ITEMFHCI_EMPRESA: TIntegerField
      FieldName = 'FHCI_EMPRESA'
      Origin = 'FHCI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_FECHAMENTO_ITEMFHCI_FECHAMENTO: TIntegerField
      FieldName = 'FHCI_FECHAMENTO'
      Origin = 'FHCI_FECHAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_FECHAMENTO_ITEMFHCI_ESPECIE_MOEDA: TStringField
      FieldName = 'FHCI_ESPECIE_MOEDA'
      Origin = 'FHCI_ESPECIE_MOEDA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 2
    end
    object fdqryTB_FECHAMENTO_ITEMFHCI_VALOR_MOEDA: TBCDField
      FieldName = 'FHCI_VALOR_MOEDA'
      Origin = 'FHCI_VALOR_MOEDA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_FECHAMENTO_ITEMFHCI_VALOR_GAVETA: TBCDField
      FieldName = 'FHCI_VALOR_GAVETA'
      Origin = 'FHCI_VALOR_GAVETA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_FECHAMENTO_ITEMFHCI_DIFERENCA: TBCDField
      FieldName = 'FHCI_DIFERENCA'
      Origin = 'FHCI_DIFERENCA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_FECHAMENTO_ITEMFHCI_VALOR_SANGRIA: TBCDField
      FieldName = 'FHCI_VALOR_SANGRIA'
      Origin = 'FHCI_VALOR_SANGRIA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_FECHAMENTO_ITEMFHCI_TOTAL_MOEDA: TBCDField
      FieldName = 'FHCI_TOTAL_MOEDA'
      Origin = 'FHCI_TOTAL_MOEDA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_FECHAMENTO_ITEMFHCI_VALOR_SUPRIMENTO: TBCDField
      FieldName = 'FHCI_VALOR_SUPRIMENTO'
      Origin = 'FHCI_VALOR_SUPRIMENTO'
      Precision = 18
      Size = 2
    end
  end
  object dsTB_FECHAMENTO_ITEM: TDataSource
    DataSet = fdqryTB_FECHAMENTO_ITEM
    Left = 96
    Top = 325
  end
  object fdqryREL_SUP_SAN: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCaixa
    SQL.Strings = (
      'select'
      '   tb_orcamento_san_sup.orcs_empresa,'
      '   tb_orcamento_san_sup.orcs_ecf,'
      '   tb_orcamento_san_sup.orcs_id,'
      
        '   case when tb_orcamento_san_sup.orcs_tipo = '#39'S'#39' then '#39'SUPRIMEN' +
        'TO'#39
      '                                                  else '#39'SANGRIA'#39
      '   end as ORCS_TIPO,  '
      '   tb_orcamento_san_sup.orcs_dt_emissao,'
      '   tb_orcamento_san_sup.orcs_dt_lancamento,'
      
        '   case when tb_orcamento_san_sup.orcs_especie_moeda = '#39'DN'#39' then' +
        ' '#39'DINHEIRO'#39
      
        '        when tb_orcamento_san_sup.orcs_especie_moeda = '#39'CC'#39' then' +
        ' '#39'CARTAO CREDITO'#39
      
        '        when tb_orcamento_san_sup.orcs_especie_moeda = '#39'CD'#39' then' +
        ' '#39'CARTAO DEBIDO'#39
      
        '        when tb_orcamento_san_sup.orcs_especie_moeda = '#39'PX'#39' then' +
        ' '#39'PIX'#39
      
        '        when tb_orcamento_san_sup.orcs_especie_moeda = '#39'PS'#39' then' +
        ' '#39'PIX SAQUE'#39
      '   end as ORCS_ESPECIE_MOEDA,'
      '   tb_orcamento_san_sup.orcs_valor,'
      '   tb_orcamento_san_sup.orcs_obs'
      'from TB_ORCAMENTO_SAN_SUP'
      'where'
      '  (tb_orcamento_san_sup.orcs_empresa = :ORCS_EMPRESA)'
      'and'
      
        '  (tb_orcamento_san_sup.orcs_dt_emissao between :datainicial and' +
        ' :datafinal)')
    Left = 639
    Top = 374
    ParamData = <
      item
        Name = 'ORCS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATAINICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATAFINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryREL_SUP_SANORCS_EMPRESA: TIntegerField
      FieldName = 'ORCS_EMPRESA'
      Origin = 'ORCS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_SUP_SANORCS_ECF: TIntegerField
      FieldName = 'ORCS_ECF'
      Origin = 'ORCS_ECF'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_SUP_SANORCS_ID: TIntegerField
      FieldName = 'ORCS_ID'
      Origin = 'ORCS_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_SUP_SANORCS_TIPO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ORCS_TIPO'
      Origin = 'ORCS_TIPO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 10
    end
    object fdqryREL_SUP_SANORCS_DT_EMISSAO: TDateField
      FieldName = 'ORCS_DT_EMISSAO'
      Origin = 'ORCS_DT_EMISSAO'
    end
    object fdqryREL_SUP_SANORCS_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'ORCS_DT_LANCAMENTO'
      Origin = 'ORCS_DT_LANCAMENTO'
    end
    object fdqryREL_SUP_SANORCS_ESPECIE_MOEDA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ORCS_ESPECIE_MOEDA'
      Origin = 'ORCS_ESPECIE_MOEDA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 14
    end
    object fdqryREL_SUP_SANORCS_VALOR: TBCDField
      FieldName = 'ORCS_VALOR'
      Origin = 'ORCS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryREL_SUP_SANORCS_OBS: TStringField
      FieldName = 'ORCS_OBS'
      Origin = 'ORCS_OBS'
      Size = 96
    end
  end
  object frxdbREL_SUP_SAN: TfrxDBDataset
    UserName = 'frxDBDatasetREL_SUP_SAN'
    CloseDataSource = False
    FieldAliases.Strings = (
      'ORCS_EMPRESA=ORCS_EMPRESA'
      'ORCS_ECF=ORCS_ECF'
      'ORCS_ID=ORCS_ID'
      'ORCS_TIPO=ORCS_TIPO'
      'ORCS_DT_EMISSAO=ORCS_DT_EMISSAO'
      'ORCS_DT_LANCAMENTO=ORCS_DT_LANCAMENTO'
      'ORCS_ESPECIE_MOEDA=ORCS_ESPECIE_MOEDA'
      'ORCS_VALOR=ORCS_VALOR'
      'ORCS_OBS=ORCS_OBS')
    DataSet = fdqryREL_SUP_SAN
    BCDToCurrency = False
    DataSetOptions = []
    Left = 639
    Top = 419
  end
  object frxREL_SUP_SAN: TfrxReport
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43620.686424664350000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      '        '
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '    mmoLinha.Color := $00EBEBEB'
      '  else'
      '    mmoLinha.Color := clWhite;'
      'end;'
      ''
      ''
      'begin            '
      'end.')
    Left = 639
    Top = 467
    Datasets = <
      item
        DataSet = frxdbREL_SUP_SAN
        DataSetName = 'frxDBDatasetREL_SUP_SAN'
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
        Name = 'vQualData'
        Value = Null
      end
      item
        Name = 'vQualTitulo'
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
    object RelSuprimentoSangria: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 17.763779527559100000
        Top = 351.496290000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 1.000000000000000000
          Width = 994.016390000000000000
          Height = 15.118110240000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 680.315400000000000000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 230.551330000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbREL_SUP_SAN
        DataSetName = 'frxDBDatasetREL_SUP_SAN'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object mmEmissao: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 2.000000000000000000
          Width = 68.031496060000000000
          Height = 15.118110240000000000
          DataField = 'ORCS_DT_EMISSAO'
          DataSet = frxdbREL_SUP_SAN
          DataSetName = 'frxDBDatasetREL_SUP_SAN'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_SUP_SAN."ORCS_DT_EMISSAO"]')
          ParentFont = False
        end
        object mmNumero: TfrxMemoView
          AllowVectorExport = True
          Left = 72.299320000000000000
          Top = 2.000000000000000000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          DataField = 'ORCS_ECF'
          DataSet = frxdbREL_SUP_SAN
          DataSetName = 'frxDBDatasetREL_SUP_SAN'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_SUP_SAN."ORCS_ECF"]')
          ParentFont = False
        end
        object mmDestinatario: TfrxMemoView
          AllowVectorExport = True
          Left = 134.669450000000000000
          Top = 2.000000000000000000
          Width = 441.448918980000000000
          Height = 15.118110240000000000
          DataField = 'ORCS_OBS'
          DataSet = frxdbREL_SUP_SAN
          DataSetName = 'frxDBDatasetREL_SUP_SAN'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_SUP_SAN."ORCS_OBS"]')
          ParentFont = False
        end
        object mmValor: TfrxMemoView
          AllowVectorExport = True
          Left = 678.134510000000000000
          Top = 2.000000000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DataField = 'ORCS_VALOR'
          DataSet = frxdbREL_SUP_SAN
          DataSetName = 'frxDBDatasetREL_SUP_SAN'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_SUP_SAN."ORCS_VALOR"]')
          ParentFont = False
        end
        object mmStatus: TfrxMemoView
          AllowVectorExport = True
          Left = 577.685530000000000000
          Top = 2.000000000000000000
          Width = 98.267780000000000000
          Height = 15.118110240000000000
          DataField = 'ORCS_ESPECIE_MOEDA'
          DataSet = frxdbREL_SUP_SAN
          DataSetName = 'frxDBDatasetREL_SUP_SAN'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_SUP_SAN."ORCS_ESPECIE_MOEDA"]')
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
        Height = 75.590551181102400000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo3: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 75.590551181102400000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 3.779530000000000000
          Width = 287.244280000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Resumo Sangria/Suprimento')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 36.015770000000000000
          Width = 502.244280000000000000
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
          Top = 59.031540000000000000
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
          Top = 59.031583940000000000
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
          Top = 59.031583940000000000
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
          Left = 393.653977800000000000
          Top = 3.779530000000000000
          Width = 359.055118110000000000
          Height = 68.897637800000000000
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
          Top = 59.031540000000000000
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
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 52.913420000000000000
        Top = 154.960730000000000000
        Width = 755.906000000000000000
        Condition = '<frxDBDatasetREL_SUP_SAN."ORCS_TIPO">'
        object frxDBDatasetREL_NOTA_FISCALNF_TIPO_NOTA: TfrxMemoView
          AllowVectorExport = True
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
            '[frxDBDatasetREL_SUP_SAN."ORCS_TIPO"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 36.795300000000000000
          Width = 68.031496060000000000
          Height = 15.118110240000000000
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
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 72.299320000000000000
          Top = 36.795300000000000000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'N'#186' ECF')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 134.669450000000000000
          Top = 36.795300000000000000
          Width = 441.448918980000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Descri'#231#227'o')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 678.134510000000000000
          Top = 36.795300000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor (R$)')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 577.685530000000000000
          Top = 36.795300000000000000
          Width = 98.267780000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Esp'#233'cie')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 272.126160000000000000
        Width = 755.906000000000000000
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 581.465060000000000000
          Top = 1.779530000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Total:')
          ParentFont = False
        end
        object mmQtdeReg: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 1.779530000000000000
          Width = 136.063080000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Total Reg.: [<Line>]')
          ParentFont = False
        end
        object mmTotalBase: TfrxMemoView
          AllowVectorExport = True
          Left = 678.134510000000000000
          Top = 1.779530000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetREL_SUP_SAN."ORCS_VALOR">,MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
  object fdqryLISTA_BORDERO_PAG: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCaixa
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
      
        '   left outer join tb_fornecedor on (tb_bordero_pagamento.bdp_em' +
        'presa = tb_fornecedor.for_empresa) and (tb_bordero_pagamento.bdp' +
        '_fornecedor = tb_fornecedor.for_id)'
      'where '
      '   ('
      '      (tb_bordero_pagamento.bdp_empresa = :bdp_empresa)'
      '   and '
      
        '      (tb_bordero_pagamento.bdp_ecf_fechamento = :bdp_fechamento' +
        ')'
      '   )'
      'order by tb_bordero_pagamento.bdp_id desc')
    Left = 268
    Top = 325
    ParamData = <
      item
        Name = 'BDP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BDP_FECHAMENTO'
        DataType = ftInteger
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
  end
  object dsLISTA_BORDERO_PAG: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_BORDERO_PAG
    Left = 268
    Top = 374
  end
  object fdqryLISTA_BORDERO_REC: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCaixa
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
      '    tb_bordero_recebimento.bdr_valor_mov_bancaria,'
      '    tb_bordero_recebimento.bdr_valor_recebido_dinheiro,'
      '    tb_bordero_recebimento.bdr_valor_recebido_cartao,'
      '    tb_bordero_recebimento.bdr_valor_recebido_total,'
      '    tb_bordero_recebimento.bdr_valor_recebido_pix,'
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
      
        '      (tb_bordero_recebimento.bdr_ecf_fechamento = :bdr_fechamen' +
        'to)'
      '   )'
      'order by tb_bordero_recebimento.bdr_id desc')
    Left = 268
    Top = 419
    ParamData = <
      item
        Name = 'BDR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BDR_FECHAMENTO'
        DataType = ftInteger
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
    object fdqryLISTA_BORDERO_RECBDR_VALOR_RECEBIDO_PIX: TBCDField
      DisplayLabel = 'Valor PIX'
      FieldName = 'BDR_VALOR_RECEBIDO_PIX'
      Origin = 'BDR_VALOR_RECEBIDO_PIX'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_BORDERO_REC: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_BORDERO_REC
    Left = 268
    Top = 469
  end
  object fdqryLISTA_NFCE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCaixa
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal.nf_empresa,'
      '    tb_nota_fiscal.nf_id,'
      '    tb_nota_fiscal.nf_volume,'
      '    tb_nota_fiscal.nf_status,'
      '    tb_nota_fiscal.nf_dt_emissao,'
      '    tb_nota_fiscal.nf_valor_total,'
      '    tb_nota_fiscal.nf_usuario,'
      '    tb_nota_fiscal.nf_cliente,'
      '    tb_nota_fiscal.nf_ecf,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_ecf.ecf_descricao,'
      '    tb_usuario.usu_nome,'
      '    tb_nota_fiscal.nf_fechamento_caixa'
      'from tb_nota_fiscal'
      
        '   left outer join tb_ecf on (tb_nota_fiscal.nf_empresa = tb_ecf' +
        '.ecf_empresa) and (tb_nota_fiscal.nf_ecf = tb_ecf.ecf_id)'
      
        '   left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb' +
        '_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_client' +
        'e.cli_id)'
      
        '   left outer join tb_usuario on (tb_nota_fiscal.nf_usuario = tb' +
        '_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_nota_fiscal.nf_empresa = :nf_empresa)'
      '   and '
      
        '      (tb_nota_fiscal.nf_fechamento_caixa = :nf_fechamento_caixa' +
        ')'
      '   and'
      
        '      ((tb_nota_fiscal.nf_status = '#39'T'#39') or (tb_nota_fiscal.nf_st' +
        'atus = '#39'I'#39'))'
      '   )'
      'order by tb_nota_fiscal.nf_id desc')
    Left = 440
    Top = 374
    ParamData = <
      item
        Name = 'NF_EMPRESA'
        ParamType = ptInput
      end
      item
        Name = 'NF_FECHAMENTO_CAIXA'
        ParamType = ptInput
      end>
    object fdqryLISTA_NFCENF_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NFCENF_VOLUME: TIntegerField
      DisplayLabel = 'Volumes'
      FieldName = 'NF_VOLUME'
      Origin = 'NF_VOLUME'
    end
    object fdqryLISTA_NFCENF_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'NF_STATUS'
      Origin = 'NF_STATUS'
      Size = 1
    end
    object fdqryLISTA_NFCENF_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
    end
    object fdqryLISTA_NFCENF_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'NF_VALOR_TOTAL'
      Origin = 'NF_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCENF_USUARIO: TIntegerField
      DisplayLabel = 'C'#243'd. Usu'#225'rio'
      FieldName = 'NF_USUARIO'
      Origin = 'NF_USUARIO'
    end
    object fdqryLISTA_NFCENF_CLIENTE: TIntegerField
      DisplayLabel = 'C'#243'd. Cliente'
      FieldName = 'NF_CLIENTE'
      Origin = 'NF_CLIENTE'
    end
    object fdqryLISTA_NFCECLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_NFCEUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dsLISTA_NFCE: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_NFCE
    Left = 440
    Top = 419
  end
  object fdqryLISTA_NFCE_PGTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCaixa
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_pgto.nfpg_empresa,'
      '    tb_nota_fiscal_pgto.nfpg_nota_fiscal,'
      '    tb_nota_fiscal_pgto.nfpg_seq_pgto,'
      '    tb_nota_fiscal_pgto.nfpg_forma_pgto,'
      '    tb_nota_fiscal_pgto.nfpg_valor_pgto,'
      '    tb_nota_fiscal_pgto.nfpg_valor_dcto,'
      '    tb_nota_fiscal_pgto.nfpg_especie_moeda'
      'from tb_nota_fiscal_pgto'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal_pgto.nfpg_e' +
        'mpresa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_pgto.nfp' +
        'g_nota_fiscal = tb_nota_fiscal.nf_id)'
      'where '
      '   ('
      '      (tb_nota_fiscal_pgto.nfpg_empresa = :nf_empresa)'
      '   and '
      
        '      (tb_nota_fiscal.nf_fechamento_caixa = :nf_fechamento_caixa' +
        ')'
      '   and '
      
        '      ((tb_nota_fiscal.nf_status = '#39'T'#39') or (tb_nota_fiscal.nf_st' +
        'atus = '#39'I'#39'))'
      '   )'
      
        'order by tb_nota_fiscal_pgto.nfpg_nota_fiscal desc, tb_nota_fisc' +
        'al_pgto.nfpg_seq_pgto')
    Left = 835
    Top = 374
    ParamData = <
      item
        Name = 'NF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'NF_FECHAMENTO_CAIXA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_NFCE_PGTONFPG_EMPRESA: TIntegerField
      FieldName = 'NFPG_EMPRESA'
      Origin = 'NFPG_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NFCE_PGTONFPG_NOTA_FISCAL: TIntegerField
      FieldName = 'NFPG_NOTA_FISCAL'
      Origin = 'NFPG_NOTA_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NFCE_PGTONFPG_SEQ_PGTO: TIntegerField
      FieldName = 'NFPG_SEQ_PGTO'
      Origin = 'NFPG_SEQ_PGTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NFCE_PGTONFPG_FORMA_PGTO: TIntegerField
      FieldName = 'NFPG_FORMA_PGTO'
      Origin = 'NFPG_FORMA_PGTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NFCE_PGTONFPG_VALOR_PGTO: TBCDField
      FieldName = 'NFPG_VALOR_PGTO'
      Origin = 'NFPG_VALOR_PGTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_PGTONFPG_ESPECIE_MOEDA: TStringField
      FieldName = 'NFPG_ESPECIE_MOEDA'
      Origin = 'NFPG_ESPECIE_MOEDA'
      Size = 2
    end
    object fdqryLISTA_NFCE_PGTONFPG_VALOR_DCTO: TBCDField
      FieldName = 'NFPG_VALOR_DCTO'
      Origin = 'NFPG_VALOR_DCTO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_NFCE_PGTO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_NFCE_PGTO
    Left = 835
    Top = 419
  end
  object fdqryLISTA_NFCE_SAN_SUP: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCaixa
    SQL.Strings = (
      'select '
      '    tb_nfce_san_sup.nfces_empresa,'
      '    tb_nfce_san_sup.nfces_ecf,'
      '    tb_nfce_san_sup.nfces_id,'
      '    tb_nfce_san_sup.nfces_dt_emissao,'
      '    tb_nfce_san_sup.nfces_dt_lancamento,'
      '    tb_nfce_san_sup.nfces_especie_moeda,'
      '    tb_nfce_san_sup.nfces_valor,'
      '    tb_nfce_san_sup.nfces_usuario,'
      '    tb_nfce_san_sup.nfces_status,'
      '    tb_nfce_san_sup.nfces_fechamento_caixa,'
      '    tb_nfce_san_sup.nfces_tipo,'
      '    tb_nfce_san_sup.nfces_obs,'
      '    tb_usuario.usu_nome'
      'from tb_nfce_san_sup'
      
        '   left outer join tb_usuario on (tb_nfce_san_sup.nfces_usuario ' +
        '= tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_nfce_san_sup.nfces_empresa = :nfces_empresa)'
      '   and '
      
        '      (tb_nfce_san_sup.nfces_fechamento_caixa = :nfces_fechament' +
        'o_caixa)'
      '   )'
      'order by tb_nfce_san_sup.nfces_id desc'
      '')
    Left = 835
    Top = 467
    ParamData = <
      item
        Name = 'NFCES_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'NFCES_FECHAMENTO_CAIXA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_NFCE_SAN_SUPNFCES_EMPRESA: TIntegerField
      FieldName = 'NFCES_EMPRESA'
      Origin = 'NFCES_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NFCE_SAN_SUPNFCES_ECF: TIntegerField
      FieldName = 'NFCES_ECF'
      Origin = 'NFCES_ECF'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NFCE_SAN_SUPNFCES_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'NFCES_ID'
      Origin = 'NFCES_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NFCE_SAN_SUPNFCES_DT_EMISSAO: TDateField
      FieldName = 'NFCES_DT_EMISSAO'
      Origin = 'NFCES_DT_EMISSAO'
    end
    object fdqryLISTA_NFCE_SAN_SUPNFCES_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e Hora Lan'#231'amento'
      FieldName = 'NFCES_DT_LANCAMENTO'
      Origin = 'NFCES_DT_LANCAMENTO'
    end
    object fdqryLISTA_NFCE_SAN_SUPNFCES_ESPECIE_MOEDA: TStringField
      DisplayLabel = 'Esp'#233'cie Moeda'
      FieldName = 'NFCES_ESPECIE_MOEDA'
      Origin = 'NFCES_ESPECIE_MOEDA'
      Size = 2
    end
    object fdqryLISTA_NFCE_SAN_SUPNFCES_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'NFCES_VALOR'
      Origin = 'NFCES_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_SAN_SUPNFCES_USUARIO: TIntegerField
      FieldName = 'NFCES_USUARIO'
      Origin = 'NFCES_USUARIO'
    end
    object fdqryLISTA_NFCE_SAN_SUPNFCES_STATUS: TStringField
      FieldName = 'NFCES_STATUS'
      Origin = 'NFCES_STATUS'
      Size = 1
    end
    object fdqryLISTA_NFCE_SAN_SUPNFCES_FECHAMENTO_CAIXA: TIntegerField
      FieldName = 'NFCES_FECHAMENTO_CAIXA'
      Origin = 'NFCES_FECHAMENTO_CAIXA'
    end
    object fdqryLISTA_NFCE_SAN_SUPNFCES_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'NFCES_TIPO'
      Origin = 'NFCES_TIPO'
      Size = 1
    end
    object fdqryLISTA_NFCE_SAN_SUPNFCES_OBS: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'NFCES_OBS'
      Origin = 'NFCES_OBS'
      Size = 96
    end
    object fdqryLISTA_NFCE_SAN_SUPUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dsLISTA_NFCE_SAN_SUP: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_NFCE_SAN_SUP
    Left = 835
    Top = 518
  end
  object fdqryLISTA_OS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCaixa
    SQL.Strings = (
      'select '
      '    tb_ordem_servico.os_empresa,'
      '    tb_ordem_servico.os_id,'
      '    tb_ordem_servico.os_status,'
      '    tb_ordem_servico.os_valor_total,'
      '    tb_ordem_servico.os_vendedor,'
      '    tb_ordem_servico.os_dt_emissao,'
      
        '    tb_ordem_servico.os_dt_lancamento,                          ' +
        '                   '
      '    tb_ordem_servico.os_usuario,'
      '    tb_ordem_servico.os_cliente,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_usuario.usu_nome,'
      '    tb_ordem_servico.os_fechamento'
      'from tb_ordem_servico'
      
        '   left outer join tb_cliente on (tb_ordem_servico.os_empresa = ' +
        'tb_cliente.cli_empresa) and (tb_ordem_servico.os_cliente = tb_cl' +
        'iente.cli_id)'
      
        '   left outer join tb_usuario on (tb_ordem_servico.os_usuario = ' +
        'tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_ordem_servico.os_empresa = :os_empresa)'
      '   and '
      '      (tb_ordem_servico.os_fechamento = :os_fechamento)'
      '   and'
      '      (tb_ordem_servico.os_status <> '#39'C'#39')'
      '   )'
      'order by tb_ordem_servico.os_id desc')
    Left = 440
    Top = 474
    ParamData = <
      item
        Name = 'OS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OS_FECHAMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_OSOS_EMPRESA: TIntegerField
      FieldName = 'OS_EMPRESA'
      Origin = 'OS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_OSOS_ID: TIntegerField
      FieldName = 'OS_ID'
      Origin = 'OS_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_OSOS_STATUS: TStringField
      FieldName = 'OS_STATUS'
      Origin = 'OS_STATUS'
      Size = 1
    end
    object fdqryLISTA_OSOS_VALOR_TOTAL: TBCDField
      FieldName = 'OS_VALOR_TOTAL'
      Origin = 'OS_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_OSOS_VENDEDOR: TIntegerField
      FieldName = 'OS_VENDEDOR'
      Origin = 'OS_VENDEDOR'
    end
    object fdqryLISTA_OSOS_DT_EMISSAO: TDateField
      FieldName = 'OS_DT_EMISSAO'
      Origin = 'OS_DT_EMISSAO'
    end
    object fdqryLISTA_OSOS_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'OS_DT_LANCAMENTO'
      Origin = 'OS_DT_LANCAMENTO'
    end
    object fdqryLISTA_OSOS_USUARIO: TIntegerField
      FieldName = 'OS_USUARIO'
      Origin = 'OS_USUARIO'
    end
    object fdqryLISTA_OSOS_CLIENTE: TIntegerField
      FieldName = 'OS_CLIENTE'
      Origin = 'OS_CLIENTE'
    end
    object fdqryLISTA_OSCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_OSUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_OSOS_FECHAMENTO: TIntegerField
      FieldName = 'OS_FECHAMENTO'
      Origin = 'OS_FECHAMENTO'
    end
  end
  object dsLISTA_OS: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_OS
    Left = 440
    Top = 524
  end
  object fdqryIMPRIMIR_FECHAMENTO_OS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCaixa
    SQL.Strings = (
      'select '
      '    tb_ordem_servico.os_empresa,'
      '    tb_ordem_servico.os_id,'
      '    tb_ordem_servico.os_status,'
      '    tb_ordem_servico.os_valor_total,'
      '    tb_ordem_servico.os_vendedor,'
      '    tb_ordem_servico.os_dt_emissao,'
      
        '    tb_ordem_servico.os_dt_lancamento,                          ' +
        '                   '
      '    tb_ordem_servico.os_usuario,'
      '    tb_ordem_servico.os_cliente,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_usuario.usu_nome,'
      '    tb_ordem_servico.os_fechamento'
      'from tb_ordem_servico'
      
        '   left outer join tb_cliente on (tb_ordem_servico.os_empresa = ' +
        'tb_cliente.cli_empresa) and (tb_ordem_servico.os_cliente = tb_cl' +
        'iente.cli_id)'
      
        '   left outer join tb_usuario on (tb_ordem_servico.os_usuario = ' +
        'tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_ordem_servico.os_empresa = :os_empresa)'
      '   and '
      '      ((tb_ordem_servico.os_fechamento = :os_fechamento) or'
      '      (tb_ordem_servico.os_dt_emissao = :os_dt_emissao))'
      ''
      '   and'
      '      (tb_ordem_servico.os_status <> '#39'C'#39')'
      '   )'
      'order by tb_ordem_servico.os_id desc')
    Left = 1028
    Top = 226
    ParamData = <
      item
        Name = 'OS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OS_FECHAMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'OS_DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryIMPRIMIR_FECHAMENTO_OSOS_EMPRESA: TIntegerField
      FieldName = 'OS_EMPRESA'
      Origin = 'OS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_FECHAMENTO_OSOS_ID: TIntegerField
      FieldName = 'OS_ID'
      Origin = 'OS_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_FECHAMENTO_OSOS_STATUS: TStringField
      FieldName = 'OS_STATUS'
      Origin = 'OS_STATUS'
      Size = 1
    end
    object fdqryIMPRIMIR_FECHAMENTO_OSOS_VALOR_TOTAL: TBCDField
      FieldName = 'OS_VALOR_TOTAL'
      Origin = 'OS_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_FECHAMENTO_OSOS_VENDEDOR: TIntegerField
      FieldName = 'OS_VENDEDOR'
      Origin = 'OS_VENDEDOR'
    end
    object fdqryIMPRIMIR_FECHAMENTO_OSOS_DT_EMISSAO: TDateField
      FieldName = 'OS_DT_EMISSAO'
      Origin = 'OS_DT_EMISSAO'
    end
    object fdqryIMPRIMIR_FECHAMENTO_OSOS_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'OS_DT_LANCAMENTO'
      Origin = 'OS_DT_LANCAMENTO'
    end
    object fdqryIMPRIMIR_FECHAMENTO_OSOS_USUARIO: TIntegerField
      FieldName = 'OS_USUARIO'
      Origin = 'OS_USUARIO'
    end
    object fdqryIMPRIMIR_FECHAMENTO_OSOS_CLIENTE: TIntegerField
      FieldName = 'OS_CLIENTE'
      Origin = 'OS_CLIENTE'
    end
    object fdqryIMPRIMIR_FECHAMENTO_OSCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIMIR_FECHAMENTO_OSUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryIMPRIMIR_FECHAMENTO_OSOS_FECHAMENTO: TIntegerField
      FieldName = 'OS_FECHAMENTO'
      Origin = 'OS_FECHAMENTO'
    end
  end
  object frxdbdtstIMPRIME_FECHAMENTO_OS: TfrxDBDataset
    UserName = 'frxDBDatasetFX_OS'
    CloseDataSource = False
    FieldAliases.Strings = (
      'OS_EMPRESA=OS_EMPRESA'
      'OS_ID=OS_ID'
      'OS_STATUS=OS_STATUS'
      'OS_VALOR_TOTAL=OS_VALOR_TOTAL'
      'OS_VENDEDOR=OS_VENDEDOR'
      'OS_DT_EMISSAO=OS_DT_EMISSAO'
      'OS_DT_LANCAMENTO=OS_DT_LANCAMENTO'
      'OS_USUARIO=OS_USUARIO'
      'OS_CLIENTE=OS_CLIENTE'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'USU_NOME=USU_NOME'
      'OS_FECHAMENTO=OS_FECHAMENTO')
    DataSet = fdqryIMPRIMIR_FECHAMENTO_OS
    BCDToCurrency = False
    DataSetOptions = []
    Left = 1028
    Top = 467
  end
  object fdqryLISTA_MOV_GELADEIRA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCaixa
    SQL.Strings = (
      'SELECT '
      '    vi.vit_id,'
      '    vi.vit_dt_emissao,'
      '    p.prd_id,'
      '    p.prd_descricao,'
      '    SUM(vti.viti_qtde) AS viti_qtde,'
      
        '    SUM(COALESCE(v.quantidade_vendida, 0)) AS quantidade_vendida' +
        ','
      
        '    (SUM(vti.viti_qtde) - SUM(COALESCE(v.quantidade_vendida, 0))' +
        ') AS quantidade_disponivel'
      'FROM '
      '    tb_vitrine_itens vti'
      'JOIN '
      
        '    tb_produto p ON vti.viti_empresa = p.prd_empresa AND vti.vit' +
        'i_produto = p.prd_id'
      'JOIN '
      
        '    tb_vitrine vi ON vi.vit_empresa = vti.viti_empresa AND vi.vi' +
        't_id = vti.viti_vitrine'
      'LEFT JOIN '
      '    (SELECT '
      '         pv.prdm_empresa,'
      '         pv.prdm_dt_movimento,'
      '         pv.prdm_produto,'
      '         pv.prdm_origem_movimento,'
      '         pv.prdm_tipo,'
      '         SUM(pv.prdm_quantidade) AS quantidade_vendida'
      '     FROM '
      '         tb_produto_movimento pv'
      '     GROUP BY'
      '         pv.prdm_empresa,'
      '         pv.prdm_dt_movimento,'
      '         pv.prdm_produto,'
      '         pv.prdm_origem_movimento,'
      '         pv.prdm_tipo) v'
      '    ON vti.viti_empresa = v.prdm_empresa'
      '       AND vti.viti_produto = v.prdm_produto'
      '       AND vi.vit_dt_emissao = v.prdm_dt_movimento'
      
        '       AND (v.prdm_origem_movimento = '#39'ORCAMENTO'#39' OR v.prdm_orig' +
        'em_movimento = '#39'BX.COMPOSICAO'#39')'
      '       AND (v.prdm_tipo = '#39'SAI'#39')'
      'WHERE'
      '    vi.vit_empresa = :vit_empresa'
      '    AND (vi.vit_status = '#39'A'#39')'
      'GROUP BY '
      '    vi.vit_id,'
      '    vi.vit_dt_emissao,'
      '    p.prd_id,'
      '    p.prd_descricao'
      'ORDER BY '
      '    p.prd_id;')
    Left = 93
    Top = 376
    ParamData = <
      item
        Name = 'VIT_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_MOV_GELADEIRAVIT_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'VIT_ID'
      Origin = 'VIT_ID'
      Required = True
    end
    object fdqryLISTA_MOV_GELADEIRAVIT_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'VIT_DT_EMISSAO'
      Origin = 'VIT_DT_EMISSAO'
    end
    object fdqryLISTA_MOV_GELADEIRAPRD_ID: TIntegerField
      DisplayLabel = 'C'#243'd. Produto'
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      Required = True
    end
    object fdqryLISTA_MOV_GELADEIRAPRD_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o do Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 120
    end
    object fdqryLISTA_MOV_GELADEIRAVITI_QTDE: TBCDField
      DisplayLabel = 'Entrada'
      FieldName = 'VITI_QTDE'
      Origin = 'VITI_QTDE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_MOV_GELADEIRAQUANTIDADE_VENDIDA: TBCDField
      DisplayLabel = 'Qtde Vendida'
      FieldName = 'QUANTIDADE_VENDIDA'
      Origin = 'QUANTIDADE_VENDIDA'
      Precision = 18
    end
    object fdqryLISTA_MOV_GELADEIRAQUANTIDADE_DISPONIVEL: TBCDField
      DisplayLabel = 'Qtde Dispon'#237'vel'
      FieldName = 'QUANTIDADE_DISPONIVEL'
      Origin = 'QUANTIDADE_DISPONIVEL'
      Precision = 18
    end
  end
  object dsLISTA_MOV_GELADEIRA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_MOV_GELADEIRA
    Left = 93
    Top = 425
  end
  object frxdbdtstIMPRIME_GELADEIRA: TfrxDBDataset
    UserName = 'frxDBDatasetFX_GELADEIRA'
    CloseDataSource = False
    FieldAliases.Strings = (
      'VIT_ID=VIT_ID'
      'VIT_DT_EMISSAO=VIT_DT_EMISSAO'
      'PRD_ID=PRD_ID'
      'PRD_DESCRICAO=PRD_DESCRICAO'
      'VITI_QTDE=VITI_QTDE'
      'QUANTIDADE_VENDIDA=QUANTIDADE_VENDIDA'
      'QUANTIDADE_DISPONIVEL=QUANTIDADE_DISPONIVEL')
    DataSet = fdqryLISTA_MOV_GELADEIRA
    BCDToCurrency = False
    DataSetOptions = []
    Left = 1028
    Top = 515
  end
end
