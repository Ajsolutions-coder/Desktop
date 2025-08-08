object DMFechamentoCaixa: TDMFechamentoCaixa
  OldCreateOrder = False
  Height = 513
  Width = 1146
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
      '      (tb_fechamento_caixa.fhc_empresa = :fhc_empresa)'
      '   and '
      
        '      (tb_fechamento_caixa.fhc_dt_fechamento = :fhc_dt_fechament' +
        'o)'
      '   )'
      'order by tb_fechamento_caixa.fhc_id desc ')
    Left = 84
    Top = 112
    ParamData = <
      item
        Name = 'FHC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FHC_DT_FECHAMENTO'
        DataType = ftDate
        ParamType = ptInput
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
      '    tb_fechamento_caixa.fhc_qtde_venda'
      'from tb_fechamento_caixa'
      'where '
      '   ('
      '      (tb_fechamento_caixa.fhc_empresa = :fhc_empresa)'
      '   and '
      '      (tb_fechamento_caixa.fhc_id = :fhc_id)'
      '   )')
    Left = 268
    Top = 112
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
  end
  object dsLISTA_FECHAMENTO_CAIXA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_FECHAMENTO_CAIXA
    Left = 84
    Top = 162
  end
  object dsTB_FECHAMENTO_CAIXA: TDataSource
    DataSet = fdqryTB_FECHAMENTO_CAIXA
    Left = 268
    Top = 162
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
    Top = 112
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
    Top = 160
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
    Top = 112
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
    Top = 160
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
    Left = 84
    Top = 216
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
  end
  object dsLISTA_FECHAMENTO_ITEM: TDataSource
    DataSet = fdqryLISTA_FECHAMENTO_ITEM
    Left = 84
    Top = 264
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
    Top = 112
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
    Top = 160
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
    Top = 216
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
    Top = 264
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
    Top = 216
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
    Top = 264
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
      '    tb_cupom_fiscal_san_sup.cfss_dt_lancamento,'
      '    tb_cupom_fiscal_san_sup.cfss_especie_moeda,'
      '    tb_cupom_fiscal_san_sup.cfss_valor,'
      '    tb_cupom_fiscal_san_sup.cfss_usuario,'
      '    tb_cupom_fiscal_san_sup.cfss_status,'
      '    tb_cupom_fiscal_san_sup.cfss_fechamento_caixa,'
      '    tb_cupom_fiscal_san_sup.cfss_tipo,'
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
    Top = 216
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
    object fdqryLISTA_CUPOM_FISCAL_SAN_SUPCFSS_ESPECIE_MOEDA: TStringField
      DisplayLabel = 'Esp'#233'cie Moeda'
      FieldName = 'CFSS_ESPECIE_MOEDA'
      Origin = 'CFSS_ESPECIE_MOEDA'
      Size = 2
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
    object fdqryLISTA_CUPOM_FISCAL_SAN_SUPCFSS_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'CFSS_TIPO'
      Origin = 'CFSS_TIPO'
      Size = 1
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
  end
  object dsLISTA_CUPOM_FISCAL_SAN_SUP: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CUPOM_FISCAL_SAN_SUP
    Left = 835
    Top = 264
  end
  object rdprtCAIXA: TRDprint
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
    OpcoesPreview.CaptionPreview = 'Visualiza'#231#227'o de Venda - PDV'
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
    CaptionSetup = 'Ticket Or'#231'amento'
    TitulodoRelatorio = 'Ticket Venda'
    UsaGerenciadorImpr = True
    CorForm = clBtnFace
    CorFonte = clBlack
    Impressora = Bobina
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
      'DARUMA=MODELO'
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
    OnNewPage = rdprtCAIXANewPage
    Left = 264
    Top = 326
  end
  object fdqryIMPRIMIR_FECHAMENTO_CAIXA: TFDQuery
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
      '      (tb_fechamento_caixa.fhc_empresa = :fhc_empresa)'
      '   and '
      '      (tb_fechamento_caixa.fhc_id = :fhc_id)'
      '   )')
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
      end>
    object fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_EMPRESA: TIntegerField
      FieldName = 'FHC_EMPRESA'
      Origin = 'FHC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_ID: TIntegerField
      FieldName = 'FHC_ID'
      Origin = 'FHC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_ECF: TIntegerField
      FieldName = 'FHC_ECF'
      Origin = 'FHC_ECF'
    end
    object fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_USUARIO: TIntegerField
      FieldName = 'FHC_USUARIO'
      Origin = 'FHC_USUARIO'
    end
    object fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'FHC_DT_LANCAMENTO'
      Origin = 'FHC_DT_LANCAMENTO'
    end
    object fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_DT_FECHAMENTO: TDateField
      FieldName = 'FHC_DT_FECHAMENTO'
      Origin = 'FHC_DT_FECHAMENTO'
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
    object fdqryIMPRIMIR_FECHAMENTO_CAIXAUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryIMPRIMIR_FECHAMENTO_CAIXAECF_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ECF_DESCRICAO'
      Origin = 'ECF_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
  end
  object fdqryIMPRIMIR_FECHAMENTO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCaixa
    SQL.Strings = (
      'select '
      '    tb_fechamento_caixa_item.fhci_empresa,'
      '    tb_fechamento_caixa_item.fhci_fechamento,'
      
        '    case tb_fechamento_caixa_item.fhci_especie_moeda when '#39'DN'#39' t' +
        'hen '#39'DINHEIRO'#39' '
      
        '                                                     when '#39'CC'#39' t' +
        'hen '#39'CARTAO'#39
      
        '                                                     when '#39'CH'#39' t' +
        'hen '#39'CHEQUE'#39
      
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
    Left = 1028
    Top = 72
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
    object fdqryIMPRIMIR_FECHAMENTO_ITEMFHCI_EMPRESA: TIntegerField
      FieldName = 'FHCI_EMPRESA'
      Origin = 'FHCI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_FECHAMENTO_ITEMFHCI_FECHAMENTO: TIntegerField
      FieldName = 'FHCI_FECHAMENTO'
      Origin = 'FHCI_FECHAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_FECHAMENTO_ITEMFHCI_VALOR_MOEDA: TBCDField
      FieldName = 'FHCI_VALOR_MOEDA'
      Origin = 'FHCI_VALOR_MOEDA'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_FECHAMENTO_ITEMFHCI_VALOR_GAVETA: TBCDField
      FieldName = 'FHCI_VALOR_GAVETA'
      Origin = 'FHCI_VALOR_GAVETA'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_FECHAMENTO_ITEMFHCI_DIFERENCA: TBCDField
      FieldName = 'FHCI_DIFERENCA'
      Origin = 'FHCI_DIFERENCA'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_FECHAMENTO_ITEMFHCI_VALOR_SANGRIA: TBCDField
      FieldName = 'FHCI_VALOR_SANGRIA'
      Origin = 'FHCI_VALOR_SANGRIA'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_FECHAMENTO_ITEMFHCI_TOTAL_MOEDA: TBCDField
      FieldName = 'FHCI_TOTAL_MOEDA'
      Origin = 'FHCI_TOTAL_MOEDA'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_FECHAMENTO_ITEMFHCI_VALOR_SUPRIMENTO: TBCDField
      FieldName = 'FHCI_VALOR_SUPRIMENTO'
      Origin = 'FHCI_VALOR_SUPRIMENTO'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_FECHAMENTO_ITEMFHCI_ESPECIE_MOEDA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FHCI_ESPECIE_MOEDA'
      Origin = 'FHCI_ESPECIE_MOEDA'
      ProviderFlags = [pfInKey]
      ReadOnly = True
      FixedChar = True
      Size = 8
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
    Left = 260
    Top = 222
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
    Left = 260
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
    Top = 318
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
    Top = 371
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
    Top = 318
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
    Top = 371
  end
  object frxdbdtstIMPRIME_FX_CAPA: TfrxDBDataset
    UserName = 'frxDBDatasetFX_CAPA'
    CloseDataSource = False
    FieldAliases.Strings = (
      'FHC_EMPRESA=FHC_EMPRESA'
      'FHC_ID=FHC_ID'
      'FHC_ECF=FHC_ECF'
      'FHC_USUARIO=FHC_USUARIO'
      'FHC_DT_LANCAMENTO=FHC_DT_LANCAMENTO'
      'FHC_DT_FECHAMENTO=FHC_DT_FECHAMENTO'
      'FHC_SISTEMA=FHC_SISTEMA'
      'FHC_STATUS=FHC_STATUS'
      'FHC_VALOR_TOTAL=FHC_VALOR_TOTAL'
      'FHC_VALOR_GAVETA=FHC_VALOR_GAVETA'
      'FHC_VALOR_DIFERENCA=FHC_VALOR_DIFERENCA'
      'FHC_VALOR_VENDA=FHC_VALOR_VENDA'
      'FHC_VALOR_SUP=FHC_VALOR_SUP'
      'FHC_VALOR_SAN=FHC_VALOR_SAN'
      'FHC_QTDE_VENDA=FHC_QTDE_VENDA'
      'USU_NOME=USU_NOME'
      'ECF_DESCRICAO=ECF_DESCRICAO')
    DataSet = fdqryIMPRIMIR_FECHAMENTO_CAIXA
    BCDToCurrency = False
    Left = 1028
    Top = 216
  end
  object frxdbdtstIMPRIME_FX_ITENS: TfrxDBDataset
    UserName = 'frxDBDatasetFX_ITENS'
    CloseDataSource = False
    FieldAliases.Strings = (
      'FHCI_EMPRESA=FHCI_EMPRESA'
      'FHCI_FECHAMENTO=FHCI_FECHAMENTO'
      'FHCI_VALOR_MOEDA=FHCI_VALOR_MOEDA'
      'FHCI_VALOR_GAVETA=FHCI_VALOR_GAVETA'
      'FHCI_DIFERENCA=FHCI_DIFERENCA'
      'FHCI_VALOR_SANGRIA=FHCI_VALOR_SANGRIA'
      'FHCI_TOTAL_MOEDA=FHCI_TOTAL_MOEDA'
      'FHCI_VALOR_SUPRIMENTO=FHCI_VALOR_SUPRIMENTO'
      'FHCI_ESPECIE_MOEDA=FHCI_ESPECIE_MOEDA')
    DataSet = fdqryIMPRIMIR_FECHAMENTO_ITEM
    BCDToCurrency = False
    Left = 1028
    Top = 264
  end
  object frxIMPRIME_FX_CAIXA: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintMode = pmSplit
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42425.726429004600000000
    ReportOptions.LastChange = 42534.390435601860000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      '   '
      'begin'
      ''
      'end.')
    Left = 1028
    Top = 406
    Datasets = <
      item
        DataSet = frxdbdtstIMPRIME_FX_CAPA
        DataSetName = 'frxDBDatasetFX_CAPA'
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
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelTicketOrcamento: TfrxReportPage
      PaperWidth = 79.000000000000000000
      PaperHeight = 10000.000000000000000000
      PaperSize = 256
      LeftMargin = 1.000000000000000000
      RightMargin = 2.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 10.000000000000000000
      EndlessHeight = True
      ResetPageNumbers = True
      object CabecalhoItens: TfrxHeader
        FillType = ftBrush
        Height = 19.653543310000000000
        Top = 177.637910000000000000
        Width = 287.244280000000000000
        object Memo24: TfrxMemoView
          Align = baClient
          Width = 287.244280000000000000
          Height = 19.653543310000000000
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
          Top = 2.000699470000001000
          Width = 75.968503940000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'TP. MOEDA')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo26: TfrxMemoView
          Left = 145.206974120000000000
          Top = 2.000699470000001000
          Width = 67.275590550000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'TOT. GAVETA')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo27: TfrxMemoView
          Left = 77.364705900000000000
          Top = 2.000699470000001000
          Width = 67.275590550000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'TOT. CAIXA')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo28: TfrxMemoView
          Left = 212.850018740000000000
          Top = 2.000699470000001000
          Width = 58.960629920000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'DIFERENCA')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        Height = 97.133863150000100000
        Top = 18.897650000000000000
        Width = 287.244280000000000000
        object Memo6: TfrxMemoView
          Align = baClient
          Width = 287.244280000000000000
          Height = 97.133863150000100000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 1.052631580000000000
          Width = 270.236220470000000000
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
          Left = 0.921259840000000000
          Top = 44.016122990000000000
          Width = 270.236220470000000000
          Height = 17.007874020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'NUMERO: [frxDBDatasetFX_CAPA."FHC_ID"]')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 0.921259840000000000
          Top = 26.968503940000000000
          Width = 270.236220470000000000
          Height = 17.007874020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'DATA: [frxDBDatasetFX_CAPA."FHC_DT_LANCAMENTO"]')
          ParentFont = False
        end
        object mmVendedor: TfrxMemoView
          Left = 0.921259840000000000
          Top = 61.197588100000000000
          Width = 270.236220470000000000
          Height = 17.007874020000000000
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            
              'CAIXA: [<frxDBDatasetFX_CAPA."FHC_ECF">] - [<frxDBDatasetFX_CAPA' +
              '."ECF_DESCRICAO">]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo1: TfrxMemoView
          Left = 0.952380950000000000
          Top = 78.388064290000000000
          Width = 270.236220470000000000
          Height = 17.007874020000000000
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'USUARIO: [frxDBDatasetFX_CAPA."USU_NOME"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
      end
      object ItensFxCaixa: TfrxMasterData
        FillType = ftBrush
        Height = 22.677165350000000000
        Top = 219.212740000000000000
        Width = 287.244280000000000000
        DataSet = frxdbdtstIMPRIME_FX_ITENS
        DataSetName = 'frxDBDatasetFX_ITENS'
        RowCount = 0
        object Memo8: TfrxMemoView
          Align = baClient
          Width = 287.244280000000000000
          Height = 22.677165350000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 0.921259840000000000
          Top = 1.889763780000010000
          Width = 75.968503940000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetFX_ITENS."FHCI_ESPECIE_MOEDA"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 145.206974120000000000
          Top = 1.889763780000010000
          Width = 67.275590550000000000
          Height = 18.897637795275600000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetFX_ITENS."FHCI_VALOR_GAVETA"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 77.364705900000000000
          Top = 1.889763780000010000
          Width = 67.275590550000000000
          Height = 18.897637795275600000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetFX_ITENS."FHCI_TOTAL_MOEDA"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 212.472070870000000000
          Top = 1.889763780000010000
          Width = 58.960629920000000000
          Height = 18.897637800000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetFX_ITENS."FHCI_DIFERENCA"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 96.130488570000000000
        Top = 642.520100000000000000
        Width = 287.244280000000000000
        object Memo53: TfrxMemoView
          Left = 0.755905510000000000
          Top = 0.755905510000047700
          Width = 266.456690470000000000
          Height = 94.828044210000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '.'
            ''
            'Ass. ________________________________________'
            ''
            ''
            ''
            '.')
          ParentFont = False
        end
      end
      object CabecalhoSuprimento: TfrxHeader
        FillType = ftBrush
        Height = 20.787401574803100000
        Top = 264.567100000000000000
        Width = 287.244280000000000000
        object Memo31: TfrxMemoView
          Left = 0.952380950000000000
          Top = 1.133858270000019000
          Width = 270.236220470000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '******************* SUPRIMENTO *******************')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object Suprimentos: TfrxMasterData
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 309.921460000000000000
        Width = 287.244280000000000000
        DataSet = frxdbdtstIMPRIME_FX_SUPRIMENTO
        DataSetName = 'frxDBDatasetFX_SUPRIMENTO'
        RowCount = 0
        object Memo32: TfrxMemoView
          Left = 167.279673750000000000
          Top = 1.649968569999999000
          Width = 100.157477870000000000
          Height = 18.897637800000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetFX_SUPRIMENTO."ORCS_VALOR"]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 0.921259840000000000
          Top = 1.649968569999999000
          Width = 166.299320000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haBlock
          Memo.UTF8W = (
            '[frxDBDatasetFX_SUPRIMENTO."ORCS_OBS"]')
          ParentFont = False
        end
      end
      object CabecalhoSangria: TfrxHeader
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 355.275820000000000000
        Width = 287.244280000000000000
        object Memo34: TfrxMemoView
          Left = 0.952380950000000000
          Top = 1.133858270000019000
          Width = 270.236220470000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '********************** SANGRIA **********************')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object Sangrias: TfrxMasterData
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 400.630180000000000000
        Width = 287.244280000000000000
        DataSet = frxdbdtstIMPRIME_FX_SANGRIA
        DataSetName = 'frxDBDatasetFX_SANGRIA'
        RowCount = 0
        object Memo35: TfrxMemoView
          Left = 167.279673750000000000
          Top = 1.274581899999987000
          Width = 100.157477870000000000
          Height = 18.897637800000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetFX_SANGRIA."ORCS_VALOR"]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Left = 0.921259840000000000
          Top = 1.274581899999987000
          Width = 166.299320000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haBlock
          Memo.UTF8W = (
            '[frxDBDatasetFX_SANGRIA."ORCS_OBS"]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        Height = 136.062992130000000000
        Top = 483.779840000000000000
        Width = 287.244280000000000000
        object Memo23: TfrxMemoView
          Align = baClient
          Width = 287.244280000000000000
          Height = 136.062992130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 167.279673750000000000
          Top = 2.450426440000001000
          Width = 100.157477870000000000
          Height = 18.897637800000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetFX_CAPA."FHC_QTDE_VENDA"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = -0.031121110000000000
          Top = 2.450426440000001000
          Width = 166.299320000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haBlock
          Memo.UTF8W = (
            'QTDE VENDAS:')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 167.279673750000000000
          Top = 21.131918550000020000
          Width = 100.157477870000000000
          Height = 18.897637800000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetFX_CAPA."FHC_VALOR_VENDA"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = -0.031121110000000000
          Top = 21.131918550000020000
          Width = 166.299320000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haBlock
          Memo.UTF8W = (
            'TOTAL VENDA (R$):')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 167.279673750000000000
          Top = 40.816129070000040000
          Width = 100.157477870000000000
          Height = 18.897637800000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetFX_CAPA."FHC_VALOR_SAN"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 0.921259840000000000
          Top = 40.816129070000040000
          Width = 166.299320000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haBlock
          Memo.UTF8W = (
            'SANGRIA (R$):')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 167.279673750000000000
          Top = 59.299009050000050000
          Width = 100.157477870000000000
          Height = 18.897637800000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetFX_CAPA."FHC_VALOR_SUP"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 0.428571430000000000
          Top = 59.299009050000050000
          Width = 166.299320000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haBlock
          Memo.UTF8W = (
            'SUPRIMENTO (R$):')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 167.279673750000000000
          Top = 78.299009049999940000
          Width = 100.157477870000000000
          Height = 18.897637800000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetFX_CAPA."FHC_VALOR_TOTAL"]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 0.428571430000000000
          Top = 78.299009049999940000
          Width = 166.299320000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haBlock
          Memo.UTF8W = (
            'TOTAL CAIXA (R$):')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 167.279673750000000000
          Top = 97.679961429999990000
          Width = 100.157477870000000000
          Height = 18.897637800000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetFX_CAPA."FHC_VALOR_GAVETA"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 0.666666670000000000
          Top = 97.679961429999990000
          Width = 166.299320000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haBlock
          Memo.UTF8W = (
            'TOTAL GAVETA (R$):')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 167.279673750000000000
          Top = 116.632342380000000000
          Width = 100.157477870000000000
          Height = 18.897637800000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetFX_CAPA."FHC_VALOR_DIFERENCA"]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 0.666666670000000000
          Top = 116.632342380000000000
          Width = 166.299320000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haBlock
          Memo.UTF8W = (
            'DIFERENCA (R$):')
          ParentFont = False
        end
      end
    end
  end
  object fdqryTB_FX_CX_CONFIG: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCaixa
    SQL.Strings = (
      'select '
      '    tb_fechamento_caixa_config.fcg_empresa,'
      '    tb_fechamento_caixa_config.fcg_tipo_impressao,'
      '    tb_fechamento_caixa_config.fcg_arquivo_impressao,'
      '    tb_fechamento_caixa_config.fcg_mostrar_preview,'
      '    tb_fechamento_caixa_config.fcg_mostrar_imp'
      'from tb_fechamento_caixa_config'
      'where '
      '   ('
      '      (tb_fechamento_caixa_config.fcg_empresa = :fcg_empresa)'
      '   )')
    Left = 840
    Top = 319
    ParamData = <
      item
        Name = 'FCG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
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
  end
  object dsTB_FX_CX_CONFIG: TDataSource
    DataSet = fdqryTB_FX_CX_CONFIG
    Left = 840
    Top = 367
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
      '    end as orcs_obs,'
      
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
      
        '      (tb_orcamento_san_sup.orcs_fechamento_caixa = :orcs_fecham' +
        'ento) '
      
        '   and                                                          ' +
        '            '
      
        '      (tb_orcamento_san_sup.orcs_tipo = '#39'S'#39')                    ' +
        '          '
      
        '   )                                                            ' +
        '            '
      
        'order by tb_orcamento_san_sup.orcs_id                           ' +
        '            ')
    Left = 1028
    Top = 119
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
      end>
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
      '    end as orcs_obs,'
      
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
      
        '      (tb_orcamento_san_sup.orcs_fechamento_caixa = :orcs_fecham' +
        'ento) '
      
        '   and                                                          ' +
        '            '
      
        '      (tb_orcamento_san_sup.orcs_tipo = '#39'R'#39')                    ' +
        '          '
      
        '   )                                                            ' +
        '            '
      
        'order by tb_orcamento_san_sup.orcs_id                           ' +
        '            ')
    Left = 1028
    Top = 167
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
      end>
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
      'ORCS_OBS=ORCS_OBS'
      'ORCS_VALOR=ORCS_VALOR')
    DataSet = fdqryIMPRIMIR_FECHAMENTO_SUP
    BCDToCurrency = False
    Left = 1028
    Top = 312
  end
  object frxdbdtstIMPRIME_FX_SANGRIA: TfrxDBDataset
    UserName = 'frxDBDatasetFX_SANGRIA'
    CloseDataSource = False
    FieldAliases.Strings = (
      'ORCS_OBS=ORCS_OBS'
      'ORCS_VALOR=ORCS_VALOR')
    DataSet = fdqryIMPRIMIR_FECHAMENTO_SAN
    BCDToCurrency = False
    Left = 1028
    Top = 360
  end
end
