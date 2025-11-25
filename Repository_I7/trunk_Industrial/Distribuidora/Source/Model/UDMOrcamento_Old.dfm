object DMOrcamento: TDMOrcamento
  OldCreateOrder = False
  Height = 639
  Width = 1102
  object fdtrnsOrcamento: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 64
    Top = 24
  end
  object fdqryLISTA_ORCAMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_orcamento.orc_empresa,'
      '    tb_orcamento.orc_id,'
      '    tb_orcamento.orc_nr_nf,'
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
      '    tb_orcamento.orc_dt_faturamento,'
      '    tb_orcamento.orc_valor_total,'
      '    tb_orcamento.orc_valor_troco,'
      '    tb_orcamento.orc_valor_pago,'
      '    tb_orcamento.orc_usuario,'
      '    tb_orcamento.orc_cliente,'
      '    tb_orcamento.orc_ecf,'
      '    tb_orcamento.orc_fechamento_caixa,    '
      '    tb_orcamento.orc_valor_comissao,   '
      '    tb_orcamento.orc_perc_comissao,   '
      '    tb_orcamento.orc_tipo_movimento,'
      
        '    case tb_orcamento.orc_cliente_avulso when '#39'S'#39' then tb_orcame' +
        'nto.orc_cliente_nome'
      
        '                                                  else tb_client' +
        'e.cli_rsocial_nome'
      '    end as cli_rsocial_nome,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cliente.cli_endereco,'
      '    tb_cliente.cli_numero,'
      '    tb_cliente.cli_bairro,'
      '    tb_cidade.cid_nome,'
      '    tb_estado.est_sigla,'
      '    tb_cliente.cli_cep,'
      '    tb_cliente.cli_telefone,'
      '    tb_ecf.ecf_descricao,'
      '    tb_usuario.usu_nome,'
      '    tb_comissionado.com_id,'
      '    tb_comissionado.com_nome_desc,'
      
        '    coalesce(tb_vendedor.vdr_fantasia_apelido, tb_vendedor.vdr_r' +
        'social_nome) as vdr_fantasia_apelido'
      'from tb_orcamento'
      
        '   left outer join tb_ecf on (tb_orcamento.orc_empresa = tb_ecf.' +
        'ecf_empresa) and (tb_orcamento.orc_ecf = tb_ecf.ecf_id)'
      
        '   left outer join tb_cliente on (tb_orcamento.orc_empresa = tb_' +
        'cliente.cli_empresa) and (tb_orcamento.orc_cliente = tb_cliente.' +
        'cli_id)'
      
        '   left outer join tb_usuario on (tb_orcamento.orc_usuario = tb_' +
        'usuario.usu_id)'
      
        '   left outer join tb_vendedor on (tb_orcamento.orc_empresa = tb' +
        '_vendedor.vdr_empresa) and (tb_orcamento.orc_vendedor = tb_vende' +
        'dor.vdr_id)'
      
        '   left outer join tb_comissionado on (tb_orcamento.orc_comissio' +
        'nado = tb_comissionado.com_id) and (tb_orcamento.orc_empresa = t' +
        'b_comissionado.com_empresa)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      'where '
      '   ('
      '      (tb_orcamento.orc_empresa = :orc_empresa)'
      '   and '
      '      (tb_orcamento.orc_dt_emissao = :orc_dt_emissao)'
      '   and '
      
        '      ((tb_orcamento.orc_ecf = :orc_ecf) or (tb_orcamento.orc_ec' +
        'f is null))'
      '   )'
      'order by tb_orcamento.orc_id desc')
    Left = 360
    Top = 32
    ParamData = <
      item
        Name = 'ORC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORC_DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'ORC_ECF'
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
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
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
      DisplayLabel = 'Valor Acr'#233'scimo'
      FieldName = 'ORC_ACRESCIMO_VALOR'
      Origin = 'ORC_ACRESCIMO_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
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
      DisplayLabel = 'Sub Total'
      FieldName = 'ORC_SUB_TOTAL'
      Origin = 'ORC_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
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
    object fdqryLISTA_ORCAMENTOORC_DT_FATURAMENTO: TSQLTimeStampField
      DisplayLabel = 'Dt. Faturamento'
      FieldName = 'ORC_DT_FATURAMENTO'
      Origin = 'ORC_DT_FATURAMENTO'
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
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_ORCAMENTOVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Vendedor'
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ORCAMENTOCOM_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'COM_ID'
      Origin = 'COM_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_ORCAMENTOCOM_NOME_DESC: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'COM_NOME_DESC'
      Origin = 'COM_NOME_DESC'
      ProviderFlags = []
      ReadOnly = True
      Size = 60
    end
    object fdqryLISTA_ORCAMENTOORC_FECHAMENTO_CAIXA: TIntegerField
      DisplayLabel = 'C'#243'd. Fechamento de Caixa.'
      FieldName = 'ORC_FECHAMENTO_CAIXA'
      Origin = 'ORC_FECHAMENTO_CAIXA'
    end
    object fdqryLISTA_ORCAMENTOORC_TIPO_MOVIMENTO: TStringField
      DisplayLabel = 'Tipo de Movimento'
      FieldName = 'ORC_TIPO_MOVIMENTO'
      Origin = 'ORC_TIPO_MOVIMENTO'
      Size = 1
    end
    object fdqryLISTA_ORCAMENTOORC_VALOR_COMISSAO: TBCDField
      DisplayLabel = 'Valor Comiss'#227'o'
      FieldName = 'ORC_VALOR_COMISSAO'
      Origin = 'ORC_VALOR_COMISSAO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORCAMENTOORC_PERC_COMISSAO: TBCDField
      DisplayLabel = 'Percentual Comiss'#227'o'
      FieldName = 'ORC_PERC_COMISSAO'
      Origin = 'ORC_PERC_COMISSAO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORCAMENTOORC_NR_NF: TIntegerField
      DisplayLabel = 'NF Consumidor'
      FieldName = 'ORC_NR_NF'
      Origin = 'ORC_NR_NF'
    end
    object fdqryLISTA_ORCAMENTOCLI_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryLISTA_ORCAMENTOCLI_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ORCAMENTOCLI_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_ORCAMENTOCLI_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_ORCAMENTOCID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_ORCAMENTOEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_ORCAMENTOCLI_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_ORCAMENTOCLI_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object fdqryTB_ORCAMENTO: TFDQuery
    OnCalcFields = fdqryTB_ORCAMENTOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_orcamento.orc_empresa,'
      '    tb_orcamento.orc_id,'
      '    tb_orcamento.orc_nr_nf,'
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
      '    tb_orcamento.orc_comissionado,'
      '    tb_orcamento.orc_dt_emissao,'
      '    tb_orcamento.orc_nf_data,'
      '    tb_orcamento.orc_dt_lancamento,'
      '    tb_orcamento.orc_dt_faturamento,'
      '    tb_orcamento.orc_valor_total,'
      '    tb_orcamento.orc_valor_troco,'
      '    tb_orcamento.orc_valor_pago,'
      '    tb_orcamento.orc_usuario,'
      '    tb_orcamento.orc_cliente,'
      '    tb_orcamento.orc_ecf,'
      '    tb_orcamento.orc_fechamento_caixa,'
      '    tb_orcamento.orc_tipo_movimento,'
      '    tb_orcamento.orc_valor_comissao,   '
      '    tb_orcamento.orc_perc_comissao, '
      '    tb_vendedor.vdr_comissao,'
      '    tb_orcamento.orc_tabela_preco,'
      '    tb_orcamento.orc_tabela_preco_valor,'
      '    tb_orcamento.orc_tabela_preco_tipo,'
      '    tb_orcamento.orc_cliente_avulso,'
      '    tb_orcamento.orc_cliente_nome,'
      '    tb_orcamento.orc_cliente_endereco,'
      '    tb_orcamento.orc_cliente_bairro,'
      '    tb_orcamento.orc_cliente_cidade,'
      '    tb_orcamento.orc_cliente_estado,'
      '    tb_orcamento.orc_cliente_tel,'
      '    tb_orcamento.orc_cliente_cnpj_cpf,'
      '    tb_orcamento.orc_cliente_ie_ci,'
      '    tb_orcamento.orc_cliente_cep'
      'from tb_orcamento'
      
        '   left outer join tb_vendedor on (tb_orcamento.orc_empresa = tb' +
        '_vendedor.vdr_empresa) and (tb_orcamento.orc_vendedor = tb_vende' +
        'dor.vdr_id)'
      'where '
      '   ('
      '      (tb_orcamento.orc_empresa = :orc_empresa)'
      '   and '
      '      (tb_orcamento.orc_id = :orc_id)'
      '   )')
    Left = 360
    Top = 139
    ParamData = <
      item
        Name = 'ORC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORC_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_ORCAMENTOORC_EMPRESA: TIntegerField
      FieldName = 'ORC_EMPRESA'
      Origin = 'ORC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ORCAMENTOORC_ID: TIntegerField
      FieldName = 'ORC_ID'
      Origin = 'ORC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ORCAMENTOORC_NR_ITENS: TBCDField
      FieldName = 'ORC_NR_ITENS'
      Origin = 'ORC_NR_ITENS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORCAMENTOORC_DESCONTO_VALOR: TBCDField
      FieldName = 'ORC_DESCONTO_VALOR'
      Origin = 'ORC_DESCONTO_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORCAMENTOORC_INDICADOR_DESCONTO: TStringField
      FieldName = 'ORC_INDICADOR_DESCONTO'
      Origin = 'ORC_INDICADOR_DESCONTO'
      Size = 1
    end
    object fdqryTB_ORCAMENTOORC_ACRESCIMO_VALOR: TBCDField
      FieldName = 'ORC_ACRESCIMO_VALOR'
      Origin = 'ORC_ACRESCIMO_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORCAMENTOORC_INDICADOR_ACRESCIMO: TStringField
      FieldName = 'ORC_INDICADOR_ACRESCIMO'
      Origin = 'ORC_INDICADOR_ACRESCIMO'
      Size = 1
    end
    object fdqryTB_ORCAMENTOORC_VALOR_PARCELADO: TBCDField
      FieldName = 'ORC_VALOR_PARCELADO'
      Origin = 'ORC_VALOR_PARCELADO'
      Precision = 18
      Size = 3
    end
    object fdqryTB_ORCAMENTOORC_NR_PARCELAS: TIntegerField
      FieldName = 'ORC_NR_PARCELAS'
      Origin = 'ORC_NR_PARCELAS'
    end
    object fdqryTB_ORCAMENTOORC_VALOR_PARCELA: TBCDField
      FieldName = 'ORC_VALOR_PARCELA'
      Origin = 'ORC_VALOR_PARCELA'
      Precision = 18
      Size = 3
    end
    object fdqryTB_ORCAMENTOORC_OBSERVACAO: TStringField
      FieldName = 'ORC_OBSERVACAO'
      Origin = 'ORC_OBSERVACAO'
      Size = 100
    end
    object fdqryTB_ORCAMENTOORC_SUB_TOTAL: TBCDField
      FieldName = 'ORC_SUB_TOTAL'
      Origin = 'ORC_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORCAMENTOORC_VENDEDOR: TIntegerField
      FieldName = 'ORC_VENDEDOR'
      Origin = 'ORC_VENDEDOR'
    end
    object fdqryTB_ORCAMENTOORC_COMISSIONADO: TIntegerField
      FieldName = 'ORC_COMISSIONADO'
      Origin = 'ORC_COMISSIONADO'
    end
    object fdqryTB_ORCAMENTOORC_DT_EMISSAO: TDateField
      FieldName = 'ORC_DT_EMISSAO'
      Origin = 'ORC_DT_EMISSAO'
    end
    object fdqryTB_ORCAMENTOORC_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'ORC_DT_LANCAMENTO'
      Origin = 'ORC_DT_LANCAMENTO'
    end
    object fdqryTB_ORCAMENTOORC_DT_FATURAMENTO: TSQLTimeStampField
      FieldName = 'ORC_DT_FATURAMENTO'
      Origin = 'ORC_DT_FATURAMENTO'
    end
    object fdqryTB_ORCAMENTOORC_VALOR_TOTAL: TBCDField
      FieldName = 'ORC_VALOR_TOTAL'
      Origin = 'ORC_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORCAMENTOORC_VALOR_TROCO: TBCDField
      FieldName = 'ORC_VALOR_TROCO'
      Origin = 'ORC_VALOR_TROCO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORCAMENTOORC_VALOR_PAGO: TBCDField
      FieldName = 'ORC_VALOR_PAGO'
      Origin = 'ORC_VALOR_PAGO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORCAMENTOORC_USUARIO: TIntegerField
      FieldName = 'ORC_USUARIO'
      Origin = 'ORC_USUARIO'
    end
    object fdqryTB_ORCAMENTOORC_CLIENTE: TIntegerField
      FieldName = 'ORC_CLIENTE'
      Origin = 'ORC_CLIENTE'
    end
    object fdqryTB_ORCAMENTOORC_STATUS: TStringField
      FieldName = 'ORC_STATUS'
      Origin = 'ORC_STATUS'
      Size = 1
    end
    object fdqryTB_ORCAMENTOFC_NR_ITENS: TIntegerField
      DisplayLabel = 'Qtde Itens'
      FieldKind = fkInternalCalc
      FieldName = 'FC_NR_ITENS'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_ORCAMENTOFC_TOTAL_PAGO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_PAGO'
      DisplayFormat = ',0.00'
    end
    object fdqryTB_ORCAMENTOFC_VALOR_TROCO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_TROCO'
      DisplayFormat = ',0.00'
    end
    object fdqryTB_ORCAMENTOFC_VALOR_FALTA: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_FALTA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_ORCAMENTOFC_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Size = 0
    end
    object fdqryTB_ORCAMENTOORC_ECF: TIntegerField
      DisplayLabel = 'ECF'
      FieldName = 'ORC_ECF'
      Origin = 'ORC_ECF'
    end
    object fdqryTB_ORCAMENTOFC_TOTAL_EXPORTADO: TCurrencyField
      DisplayLabel = 'Total Exportado'
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_EXPORTADO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_ORCAMENTOFC_QTDE_ITENS_EXPORTAR: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'FC_QTDE_ITENS_EXPORTAR'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_ORCAMENTOFC_SUB_TOTAL: TCurrencyField
      DisplayLabel = 'Sub Total'
      FieldKind = fkInternalCalc
      FieldName = 'FC_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_ORCAMENTOFC_VALOR_DESC_RAT: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_DESC_RAT'
    end
    object fdqryTB_ORCAMENTOFC_VALOR_ACRES_RAT: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_ACRES_RAT'
    end
    object fdqryTB_ORCAMENTOORC_FECHAMENTO_CAIXA: TIntegerField
      FieldName = 'ORC_FECHAMENTO_CAIXA'
      Origin = 'ORC_FECHAMENTO_CAIXA'
    end
    object fdqryTB_ORCAMENTOORC_TIPO_MOVIMENTO: TStringField
      FieldName = 'ORC_TIPO_MOVIMENTO'
      Origin = 'ORC_TIPO_MOVIMENTO'
      Size = 1
    end
    object fdqryTB_ORCAMENTOVDR_COMISSAO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_COMISSAO'
      Origin = 'VDR_COMISSAO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORCAMENTOORC_VALOR_COMISSAO: TBCDField
      FieldName = 'ORC_VALOR_COMISSAO'
      Origin = 'ORC_VALOR_COMISSAO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORCAMENTOORC_PERC_COMISSAO: TBCDField
      FieldName = 'ORC_PERC_COMISSAO'
      Origin = 'ORC_PERC_COMISSAO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORCAMENTOFC_TOTAL_ACRESC: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_ACRESC'
    end
    object fdqryTB_ORCAMENTOFC_TOTAL_DESCONTO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_DESCONTO'
    end
    object fdqryTB_ORCAMENTOORC_NR_NF: TIntegerField
      FieldName = 'ORC_NR_NF'
      Origin = 'ORC_NR_NF'
    end
    object fdqryTB_ORCAMENTOORC_NF_DATA: TDateField
      FieldName = 'ORC_NF_DATA'
      Origin = 'ORC_NF_DATA'
    end
    object fdqryTB_ORCAMENTOORC_TABELA_PRECO: TIntegerField
      FieldName = 'ORC_TABELA_PRECO'
      Origin = 'ORC_TABELA_PRECO'
    end
    object fdqryTB_ORCAMENTOORC_TABELA_PRECO_VALOR: TCurrencyField
      FieldName = 'ORC_TABELA_PRECO_VALOR'
      Origin = 'ORC_TABELA_PRECO_VALOR'
    end
    object fdqryTB_ORCAMENTOORC_TABELA_PRECO_TIPO: TStringField
      FieldName = 'ORC_TABELA_PRECO_TIPO'
      Origin = 'ORC_TABELA_PRECO_TIPO'
      Size = 1
    end
    object fdqryTB_ORCAMENTOORC_CLIENTE_AVULSO: TStringField
      FieldName = 'ORC_CLIENTE_AVULSO'
      Origin = 'ORC_CLIENTE_AVULSO'
      Size = 1
    end
    object fdqryTB_ORCAMENTOORC_CLIENTE_NOME: TStringField
      FieldName = 'ORC_CLIENTE_NOME'
      Origin = 'ORC_CLIENTE_NOME'
      Size = 100
    end
    object fdqryTB_ORCAMENTOORC_CLIENTE_ENDERECO: TStringField
      FieldName = 'ORC_CLIENTE_ENDERECO'
      Origin = 'ORC_CLIENTE_ENDERECO'
      Size = 100
    end
    object fdqryTB_ORCAMENTOORC_CLIENTE_BAIRRO: TStringField
      FieldName = 'ORC_CLIENTE_BAIRRO'
      Origin = 'ORC_CLIENTE_BAIRRO'
      Size = 30
    end
    object fdqryTB_ORCAMENTOORC_CLIENTE_CIDADE: TStringField
      FieldName = 'ORC_CLIENTE_CIDADE'
      Origin = 'ORC_CLIENTE_CIDADE'
      Size = 30
    end
    object fdqryTB_ORCAMENTOORC_CLIENTE_TEL: TStringField
      FieldName = 'ORC_CLIENTE_TEL'
      Origin = 'ORC_CLIENTE_TEL'
      Size = 13
    end
    object fdqryTB_ORCAMENTOORC_CLIENTE_CNPJ_CPF: TStringField
      FieldName = 'ORC_CLIENTE_CNPJ_CPF'
      Origin = 'ORC_CLIENTE_CNPJ_CPF'
    end
    object fdqryTB_ORCAMENTOORC_CLIENTE_IE_CI: TStringField
      FieldName = 'ORC_CLIENTE_IE_CI'
      Origin = 'ORC_CLIENTE_IE_CI'
    end
    object fdqryTB_ORCAMENTOORC_CLIENTE_ESTADO: TStringField
      FieldName = 'ORC_CLIENTE_ESTADO'
      Origin = 'ORC_CLIENTE_ESTADO'
      Size = 2
    end
    object fdqryTB_ORCAMENTOORC_CLIENTE_CEP: TStringField
      FieldName = 'ORC_CLIENTE_CEP'
      Origin = 'ORC_CLIENTE_CEP'
      Size = 10
    end
  end
  object dsLISTA_ORCAMENTO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_ORCAMENTO
    Left = 360
    Top = 80
  end
  object dsTB_ORCAMENTO: TDataSource
    DataSet = fdqryTB_ORCAMENTO
    Left = 360
    Top = 192
  end
  object dsLISTA_ORCAMENTO_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_ORCAMENTO_ITEM
    Left = 360
    Top = 312
  end
  object fdqryLISTA_ORCAMENTO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_orcamento_item.orci_empresa,'
      '    tb_orcamento_item.orci_orcamento,'
      '    tb_orcamento_item.orci_sequencial,'
      '    tb_orcamento_item.orci_produto,'
      '    tb_orcamento_item.orci_obs_item,'
      '    tb_orcamento_item.orci_unidade,'
      '    tb_orcamento_item.orci_quantidade,'
      '    tb_orcamento_item.orci_volumes,'
      '    tb_orcamento_item.orci_valor_unitario,'
      '    tb_orcamento_item.orci_valor_unitario_produto,'
      '    tb_orcamento_item.orci_status,'
      '    tb_orcamento_item.orci_sub_total,'
      '    tb_orcamento_item.orci_valor_total,'
      '    tb_orcamento_item.orci_indicador_desconto,'
      '    tb_orcamento_item.orci_indicador_acrescimo,'
      '    tb_orcamento_item.orci_valor_desconto,'
      '    tb_orcamento_item.orci_valor_acrescimo,'
      '    tb_orcamento_item.orci_tributacao,'
      '    tb_orcamento_item.orci_aliquota,'
      '    tb_orcamento_item.orci_produto_digitado,'
      '    tb_orcamento_item.orci_grade,'
      '    tb_orcamento_item.orci_importar,'
      '    tb_orcamento_item.orci_desconto_rateado,'
      '    tb_orcamento_item.orci_acrescimo_rateado,'
      '    tb_orcamento_item.orci_comissao,'
      '    tb_orcamento_item.orci_fator_conversao,'
      '    tb_orcamento_item.orci_qtde_conversao,'
      
        '    coalesce(tb_orcamento_item.orci_qtde_estoque, tb_orcamento_i' +
        'tem.orci_quantidade) as orci_qtde_estoque,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_comissao_perc,'
      '    case tb_produto.prd_calcula_comissao '
      '         when '#39'S'#39' then '#39'SIM'#39
      '         when '#39'N'#39' then '#39'N'#195'O'#39
      '    end as prd_calcula_comissao,'
      '    tb_produto.prd_aplica_desconto'
      'from tb_orcamento_item'
      
        '   left outer join tb_produto on (tb_orcamento_item.orci_empresa' +
        ' = tb_produto.prd_empresa) and (tb_orcamento_item.orci_produto =' +
        ' tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_orcamento_item.orci_empresa = :orci_empresa)'
      '   and '
      '      (tb_orcamento_item.orci_orcamento = :orci_orcamento)'
      '   )'
      'order by tb_orcamento_item.orci_sequencial desc')
    Left = 360
    Top = 256
    ParamData = <
      item
        Name = 'ORCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORCI_ORCAMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_ORCAMENTO_ITEMORCI_EMPRESA: TIntegerField
      FieldName = 'ORCI_EMPRESA'
      Origin = 'ORCI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_ORCAMENTO: TIntegerField
      FieldName = 'ORCI_ORCAMENTO'
      Origin = 'ORCI_ORCAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL: TIntegerField
      DisplayLabel = 'Seq'
      FieldName = 'ORCI_SEQUENCIAL'
      Origin = 'ORCI_SEQUENCIAL'
      Required = True
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'ORCI_PRODUTO'
      Origin = 'ORCI_PRODUTO'
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_UNIDADE: TStringField
      DisplayLabel = 'UN'
      FieldName = 'ORCI_UNIDADE'
      Origin = 'ORCI_UNIDADE'
      Size = 3
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'ORCI_QUANTIDADE'
      Origin = 'ORCI_QUANTIDADE'
      DisplayFormat = ',0.####'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_VOLUMES: TIntegerField
      FieldName = 'ORCI_VOLUMES'
      Origin = 'ORCI_VOLUMES'
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_VALOR_UNITARIO: TBCDField
      DisplayLabel = 'Valor Un'
      FieldName = 'ORCI_VALOR_UNITARIO'
      Origin = 'ORCI_VALOR_UNITARIO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'ORCI_SUB_TOTAL'
      Origin = 'ORCI_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'ORCI_VALOR_TOTAL'
      Origin = 'ORCI_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_INDICADOR_DESCONTO: TStringField
      FieldName = 'ORCI_INDICADOR_DESCONTO'
      Origin = 'ORCI_INDICADOR_DESCONTO'
      Size = 1
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_INDICADOR_ACRESCIMO: TStringField
      FieldName = 'ORCI_INDICADOR_ACRESCIMO'
      Origin = 'ORCI_INDICADOR_ACRESCIMO'
      Size = 1
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Desc.'
      FieldName = 'ORCI_VALOR_DESCONTO'
      Origin = 'ORCI_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Acr'#233'sc.'
      FieldName = 'ORCI_VALOR_ACRESCIMO'
      Origin = 'ORCI_VALOR_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_TRIBUTACAO: TStringField
      DisplayLabel = 'Trib.'
      FieldName = 'ORCI_TRIBUTACAO'
      Origin = 'ORCI_TRIBUTACAO'
      Size = 5
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_ALIQUOTA: TBCDField
      DisplayLabel = 'Aliquota (%)'
      FieldName = 'ORCI_ALIQUOTA'
      Origin = 'ORCI_ALIQUOTA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_PRODUTO_DIGITADO: TStringField
      DisplayLabel = 'Codigo Digitado'
      FieldName = 'ORCI_PRODUTO_DIGITADO'
      Origin = 'ORCI_PRODUTO_DIGITADO'
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_GRADE: TIntegerField
      FieldName = 'ORCI_GRADE'
      Origin = 'ORCI_GRADE'
    end
    object fdqryLISTA_ORCAMENTO_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'ORCI_STATUS'
      Origin = 'ORCI_STATUS'
      Size = 1
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_IMPORTAR: TStringField
      DisplayLabel = 'Exportar'
      FieldName = 'ORCI_IMPORTAR'
      Origin = 'ORCI_IMPORTAR'
      Size = 1
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_OBS_ITEM: TStringField
      DisplayLabel = 'Observa'#231#227'o Item'
      FieldName = 'ORCI_OBS_ITEM'
      Origin = 'ORCI_OBS_ITEM'
      Size = 100
    end
    object fdqryLISTA_ORCAMENTO_ITEMPRD_APLICA_DESCONTO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Aplica Desconto'
      FieldName = 'PRD_APLICA_DESCONTO'
      Origin = 'PRD_APLICA_DESCONTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_DESCONTO_RATEADO: TBCDField
      DisplayLabel = 'Desconto Rateado'
      FieldName = 'ORCI_DESCONTO_RATEADO'
      Origin = 'ORCI_DESCONTO_RATEADO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_ACRESCIMO_RATEADO: TBCDField
      DisplayLabel = 'Acr'#233'scimo Rateado'
      FieldName = 'ORCI_ACRESCIMO_RATEADO'
      Origin = 'ORCI_ACRESCIMO_RATEADO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_ORCAMENTO_ITEMPRD_COMISSAO_PERC: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Percentual Comiss'#227'o'
      FieldName = 'PRD_COMISSAO_PERC'
      Origin = 'PRD_COMISSAO_PERC'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_COMISSAO: TBCDField
      DisplayLabel = 'Valor Comiss'#227'o'
      FieldName = 'ORCI_COMISSAO'
      Origin = 'ORCI_COMISSAO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORCAMENTO_ITEMPRD_CALCULA_COMISSAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Calcula Comiss'#227'o'
      DisplayWidth = 3
      FieldName = 'PRD_CALCULA_COMISSAO'
      Origin = 'PRD_CALCULA_COMISSAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_FATOR_CONVERSAO: TStringField
      DisplayLabel = 'Fator Conv.'
      FieldName = 'ORCI_FATOR_CONVERSAO'
      Origin = 'ORCI_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_QTDE_CONVERSAO: TBCDField
      DisplayLabel = 'Qtde Conv.'
      FieldName = 'ORCI_QTDE_CONVERSAO'
      Origin = 'ORCI_QTDE_CONVERSAO'
      DisplayFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_QTDE_ESTOQUE: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Qtde Estoque'
      FieldName = 'ORCI_QTDE_ESTOQUE'
      Origin = 'ORCI_QTDE_ESTOQUE'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 6
    end
  end
  object fdqryPESQUISA_CUPOM_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_cupom_fiscal_item.cfii_empresa,'
      '    tb_cupom_fiscal_item.cfii_ecf, '
      '    tb_cupom_fiscal_item.cfii_cupom_fiscal,'
      '    tb_cupom_fiscal_item.cfii_sequencial,'
      '    tb_cupom_fiscal_item.cfii_produto,'
      '    tb_cupom_fiscal_item.cfii_unidade,'
      '    tb_cupom_fiscal_item.cfii_quantidade,'
      '    tb_cupom_fiscal_item.cfii_volumes,'
      '    tb_cupom_fiscal_item.cfii_valor_unitario,'
      '    tb_cupom_fiscal_item.cfii_situacao,'
      '    tb_cupom_fiscal_item.cfii_sub_total,'
      '    tb_cupom_fiscal_item.cfii_valor_total,'
      '    tb_cupom_fiscal_item.cfii_indicador_desconto,'
      '    tb_cupom_fiscal_item.cfii_indicador_acrescimo,'
      '    tb_cupom_fiscal_item.cfii_valor_desconto,'
      '    tb_cupom_fiscal_item.cfii_valor_acrescimo,'
      '    tb_cupom_fiscal_item.cfii_tributacao,'
      '    tb_cupom_fiscal_item.cfii_aliquota,'
      '    tb_cupom_fiscal_item.cfii_produto_digitado,'
      '    tb_produto.prd_descricao'
      'from tb_cupom_fiscal_item'
      
        '   left outer join tb_produto on (tb_cupom_fiscal_item.cfii_empr' +
        'esa = tb_produto.prd_empresa) and (tb_cupom_fiscal_item.cfii_pro' +
        'duto = tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_cupom_fiscal_item.cfii_empresa = :cfii_empresa)'
      '   and '
      '      (tb_cupom_fiscal_item.cfii_ecf = :cfii_ecf)'
      '   and '
      
        '      (tb_cupom_fiscal_item.cfii_cupom_fiscal = :cfii_cupom_fisc' +
        'al)'
      '   and '
      '      (tb_cupom_fiscal_item.cfii_produto = :cfii_produto) '
      '   and'
      '      (tb_cupom_fiscal_item.cfii_situacao = '#39'A'#39') '
      '   )')
    Left = 568
    Top = 32
    ParamData = <
      item
        Name = 'CFII_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CFII_ECF'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CFII_CUPOM_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CFII_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPESQUISA_CUPOM_ITEMCFII_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'CFII_EMPRESA'
      Origin = 'CFII_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_CUPOM_ITEMCFII_ECF: TIntegerField
      DisplayLabel = 'C'#243'd. ECF'
      FieldName = 'CFII_ECF'
      Origin = 'CFII_ECF'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_CUPOM_ITEMCFII_CUPOM_FISCAL: TIntegerField
      DisplayLabel = 'C'#243'd. Cupom'
      FieldName = 'CFII_CUPOM_FISCAL'
      Origin = 'CFII_CUPOM_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_CUPOM_ITEMCFII_SEQUENCIAL: TIntegerField
      DisplayLabel = 'Sequencial'
      FieldName = 'CFII_SEQUENCIAL'
      Origin = 'CFII_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_CUPOM_ITEMCFII_PRODUTO: TIntegerField
      DisplayLabel = 'C'#243'd. Produto'
      FieldName = 'CFII_PRODUTO'
      Origin = 'CFII_PRODUTO'
    end
    object fdqryPESQUISA_CUPOM_ITEMCFII_UNIDADE: TStringField
      DisplayLabel = 'Unid.'
      FieldName = 'CFII_UNIDADE'
      Origin = 'CFII_UNIDADE'
      Size = 3
    end
    object fdqryPESQUISA_CUPOM_ITEMCFII_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Qtde'
      FieldName = 'CFII_QUANTIDADE'
      Origin = 'CFII_QUANTIDADE'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 6
    end
    object fdqryPESQUISA_CUPOM_ITEMCFII_VOLUMES: TIntegerField
      DisplayLabel = 'Volumes'
      FieldName = 'CFII_VOLUMES'
      Origin = 'CFII_VOLUMES'
      EditFormat = ',0.0000'
    end
    object fdqryPESQUISA_CUPOM_ITEMCFII_VALOR_UNITARIO: TBCDField
      DisplayLabel = 'Unit'#225'rio'
      FieldName = 'CFII_VALOR_UNITARIO'
      Origin = 'CFII_VALOR_UNITARIO'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryPESQUISA_CUPOM_ITEMCFII_SITUACAO: TStringField
      DisplayLabel = 'Situa'#231#227'o'
      FieldName = 'CFII_SITUACAO'
      Origin = 'CFII_SITUACAO'
      Size = 1
    end
    object fdqryPESQUISA_CUPOM_ITEMCFII_SUB_TOTAL: TBCDField
      DisplayLabel = 'SubTotal'
      FieldName = 'CFII_SUB_TOTAL'
      Origin = 'CFII_SUB_TOTAL'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_CUPOM_ITEMCFII_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Total Item'
      FieldName = 'CFII_VALOR_TOTAL'
      Origin = 'CFII_VALOR_TOTAL'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_CUPOM_ITEMCFII_INDICADOR_DESCONTO: TStringField
      FieldName = 'CFII_INDICADOR_DESCONTO'
      Origin = 'CFII_INDICADOR_DESCONTO'
      Size = 1
    end
    object fdqryPESQUISA_CUPOM_ITEMCFII_INDICADOR_ACRESCIMO: TStringField
      FieldName = 'CFII_INDICADOR_ACRESCIMO'
      Origin = 'CFII_INDICADOR_ACRESCIMO'
      Size = 1
    end
    object fdqryPESQUISA_CUPOM_ITEMCFII_VALOR_DESCONTO: TBCDField
      FieldName = 'CFII_VALOR_DESCONTO'
      Origin = 'CFII_VALOR_DESCONTO'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_CUPOM_ITEMCFII_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Acr'#233'simo'
      FieldName = 'CFII_VALOR_ACRESCIMO'
      Origin = 'CFII_VALOR_ACRESCIMO'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_CUPOM_ITEMCFII_TRIBUTACAO: TStringField
      DisplayLabel = 'Trib.'
      FieldName = 'CFII_TRIBUTACAO'
      Origin = 'CFII_TRIBUTACAO'
      Size = 5
    end
    object fdqryPESQUISA_CUPOM_ITEMCFII_ALIQUOTA: TBCDField
      DisplayLabel = 'Al'#237'quota'
      FieldName = 'CFII_ALIQUOTA'
      Origin = 'CFII_ALIQUOTA'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_CUPOM_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryPESQUISA_CUPOM_ITEMCFII_PRODUTO_DIGITADO: TStringField
      DisplayLabel = 'C'#243'digo Digitado'
      FieldName = 'CFII_PRODUTO_DIGITADO'
      Origin = 'CFII_PRODUTO_DIGITADO'
    end
  end
  object fdqryPESQUISA_PRODUTO: TFDQuery
    FilterOptions = [foCaseInsensitive]
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    FetchOptions.AssignedValues = [evRowsetSize, evRecordCountMode]
    SQL.Strings = (
      'select first 1000 '
      '    tb_produto.prd_empresa,'
      '    tb_produto.prd_status,'
      '    tb_produto.prd_id,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_un_venda,'
      
        '    (case :Tabela_preco when '#39'A'#39' then Cast(Round((tb_produto.prd' +
        '_preco_venda + (tb_produto.prd_preco_venda * (Cast(:Tabela_Valor' +
        ' as Numeric(15,2)) / 100))), 2) as Numeric(15,2))'
      
        '                        when '#39'D'#39' then Cast(Round((tb_produto.prd' +
        '_preco_venda - (tb_produto.prd_preco_venda * (Cast(:Tabela_Valor' +
        ' as Numeric(15,2)) / 100))), 2) as Numeric(15,2))'
      
        '                        else Cast(tb_produto.prd_preco_venda as ' +
        'Numeric(15,2))'
      '    end) as prd_preco_venda,'
      
        '    (select coalesce (produto_estoque, 0) from sp_produto_estoqu' +
        'e (tb_produto.prd_empresa, tb_produto.prd_id, current_date) ) as' +
        ' estoque_produto,'
      '    (select first 1 tb_prod_codigo_barras.prdc_cod_barras '
      '     from tb_prod_codigo_barras   '
      '     where '
      
        '     (tb_prod_codigo_barras.prdc_empresa = :prd_empresa)        ' +
        '          '
      '     and '
      '     (tb_prod_codigo_barras.prdc_produto = tb_produto.prd_id)'
      '     and '
      
        '    (tb_prod_codigo_barras.prdc_principal =  '#39'S'#39')) as prd_cod_ba' +
        'rras'
      'from tb_produto'
      'where'
      '  (tb_produto.prd_empresa = :prd_empresa)'
      ' and '
      '  (tb_produto.prd_status <> '#39'I'#39')  '
      'order by tb_produto.prd_descricao')
    Left = 568
    Top = 144
    ParamData = <
      item
        Name = 'TABELA_PRECO'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 1
        Value = Null
      end
      item
        Name = 'TABELA_VALOR'
        DataType = ftBCD
        Precision = 18
        NumericScale = 2
        ParamType = ptInput
      end
      item
        Name = 'PRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_PRODUTOPRD_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PRD_STATUS'
      Origin = 'PRD_STATUS'
      Size = 1
    end
    object fdqryPESQUISA_PRODUTOPRD_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_PRODUTOPRD_COD_BARRAS: TStringField
      DisplayLabel = 'C'#243'digo Barras'
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
    end
    object fdqryPESQUISA_PRODUTOPRD_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryPESQUISA_PRODUTOPRD_UN_VENDA: TStringField
      DisplayLabel = 'Und.'
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 3
    end
    object fdqryPESQUISA_PRODUTOESTOQUE_PRODUTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Estoque'
      FieldName = 'ESTOQUE_PRODUTO'
      Origin = 'ESTOQUE_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryPESQUISA_PRODUTOPRD_PRECO_VENDA: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Pre'#231'o Venda'
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsPESQUISA_PRODUTO: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_PRODUTO
    Left = 568
    Top = 201
  end
  object dsPESQUISA_CUPOM_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_CUPOM_ITEM
    Left = 568
    Top = 88
  end
  object fdqryPESQUISA_CLIENTE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_cliente.cli_empresa,'
      '    tb_cliente.cli_id,'
      '    tb_cliente.cli_tipo_pessoa,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_fantasia_apelido,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cliente.cli_ie_rg,'
      '    tb_cliente.cli_endereco,'
      '    tb_cliente.cli_complemento,'
      '    tb_cliente.cli_numero,'
      '    tb_cliente.cli_bairro,'
      '    tb_cliente.cli_cidade,'
      '    tb_cidade.cid_nome,'
      '    tb_cliente.cli_cep,'
      '    tb_estado.est_sigla,'
      '    tb_cliente.cli_telefone,'
      '    tb_cliente.cli_celular,'
      '    tb_cliente.cli_observacao,'
      '    tb_cliente.cli_comprador_autorizado_1,'
      '    tb_cliente.cli_comprador_autorizado_2,'
      '    tb_cliente.cli_tel_comp_autorizado_1,'
      '    tb_cliente.cli_tel_comp_autorizado_2,'
      '    tb_cliente.cli_limite_credito,'
      '    tb_cliente.cli_status,'
      '    tb_cliente.cli_vendedor,'
      
        '    coalesce(tb_vendedor.vdr_fantasia_apelido, tb_vendedor.vdr_f' +
        'antasia_apelido) as vdr_fantasia_apelido'
      'from tb_cliente'
      
        '   left outer join tb_vendedor on (tb_cliente.cli_empresa = tb_v' +
        'endedor.vdr_empresa) and (tb_cliente.cli_vendedor = tb_vendedor.' +
        'vdr_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      'where '
      '   ('
      '      (tb_cliente.cli_empresa = :cli_empresa)  '
      '   and'
      '      (tb_cliente.cli_status = '#39'A'#39' )'
      '      '
      '   )'
      'order by tb_cliente.cli_rsocial_nome')
    Left = 568
    Top = 272
    ParamData = <
      item
        Name = 'CLI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_CLIENTECLI_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'CLI_EMPRESA'
      Origin = 'CLI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_CLIENTECLI_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CLI_ID'
      Origin = 'CLI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_CLIENTECLI_TIPO_PESSOA: TStringField
      DisplayLabel = 'Tipo Pessoa'
      FieldName = 'CLI_TIPO_PESSOA'
      Origin = 'CLI_TIPO_PESSOA'
      Size = 1
    end
    object fdqryPESQUISA_CLIENTECLI_RSOCIAL_NOME: TStringField
      DisplayLabel = 'Raz'#227'o Social'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryPESQUISA_CLIENTECLI_FANTASIA_APELIDO: TStringField
      DisplayLabel = 'Nome Fantasia'
      FieldName = 'CLI_FANTASIA_APELIDO'
      Origin = 'CLI_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryPESQUISA_CLIENTECLI_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ/CPF'
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      Size = 14
    end
    object fdqryPESQUISA_CLIENTECLI_IE_RG: TStringField
      DisplayLabel = 'I.E./RG'
      FieldName = 'CLI_IE_RG'
      Origin = 'CLI_IE_RG'
      Size = 18
    end
    object fdqryPESQUISA_CLIENTECLI_ENDERECO: TStringField
      DisplayLabel = 'Endere'#231'o'
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      Size = 100
    end
    object fdqryPESQUISA_CLIENTECLI_COMPLEMENTO: TStringField
      DisplayLabel = 'Complento'
      FieldName = 'CLI_COMPLEMENTO'
      Origin = 'CLI_COMPLEMENTO'
    end
    object fdqryPESQUISA_CLIENTECLI_NUMERO: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      Size = 10
    end
    object fdqryPESQUISA_CLIENTECLI_BAIRRO: TStringField
      DisplayLabel = 'Bairro'
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      Size = 50
    end
    object fdqryPESQUISA_CLIENTECLI_CIDADE: TIntegerField
      DisplayLabel = 'Cidade'
      FieldName = 'CLI_CIDADE'
      Origin = 'CLI_CIDADE'
    end
    object fdqryPESQUISA_CLIENTECLI_CEP: TStringField
      DisplayLabel = 'CEP'
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      Size = 10
    end
    object fdqryPESQUISA_CLIENTEEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'UF'
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryPESQUISA_CLIENTECLI_TELEFONE: TStringField
      DisplayLabel = 'Telefone'
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
    end
    object fdqryPESQUISA_CLIENTECLI_CELULAR: TStringField
      DisplayLabel = 'Celular'
      FieldName = 'CLI_CELULAR'
      Origin = 'CLI_CELULAR'
    end
    object fdqryPESQUISA_CLIENTECLI_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'CLI_OBSERVACAO'
      Origin = 'CLI_OBSERVACAO'
      Size = 2000
    end
    object fdqryPESQUISA_CLIENTECLI_COMPRADOR_AUTORIZADO_1: TStringField
      DisplayLabel = 'Pessoa Autorizada 1'
      FieldName = 'CLI_COMPRADOR_AUTORIZADO_1'
      Origin = 'CLI_COMPRADOR_AUTORIZADO_1'
      Size = 200
    end
    object fdqryPESQUISA_CLIENTECLI_COMPRADOR_AUTORIZADO_2: TStringField
      DisplayLabel = 'Pessoa Autorizada 2'
      FieldName = 'CLI_COMPRADOR_AUTORIZADO_2'
      Origin = 'CLI_COMPRADOR_AUTORIZADO_2'
      Size = 200
    end
    object fdqryPESQUISA_CLIENTECLI_LIMITE_CREDITO: TBCDField
      DisplayLabel = 'Limite de Cr'#233'dito'
      FieldName = 'CLI_LIMITE_CREDITO'
      Origin = 'CLI_LIMITE_CREDITO'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_CLIENTECLI_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CLI_STATUS'
      Origin = 'CLI_STATUS'
      Size = 1
    end
    object fdqryPESQUISA_CLIENTECLI_VENDEDOR: TIntegerField
      DisplayLabel = 'C'#243'd. Vendedor'
      FieldName = 'CLI_VENDEDOR'
      Origin = 'CLI_VENDEDOR'
    end
    object fdqryPESQUISA_CLIENTEVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Vendedor'
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryPESQUISA_CLIENTECID_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Cidade'
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dsPESQUISA_CLIENTE: TDataSource
    DataSet = fdqryPESQUISA_CLIENTE
    Left = 568
    Top = 328
  end
  object fdmtbFormasPagto: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    Left = 768
    Top = 32
    object fdmtbFormasPagtoDESCRICAO: TStringField
      DisplayLabel = 'Forma Pagamento'
      FieldName = 'DESCRICAO'
    end
    object fdmtbFormasPagtoESPECIE_MOEDA: TStringField
      DisplayLabel = 'Especie'
      FieldName = 'ESPECIE_MOEDA'
      Size = 2
    end
  end
  object dsFORMA_PAGTO: TDataSource
    AutoEdit = False
    DataSet = fdmtbFormasPagto
    Left = 768
    Top = 80
  end
  object fdqryLISTA_RECEBIMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_id,'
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
      '    tb_recebimento.rec_id_origem'
      'from tb_recebimento'
      ' '
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_origem = '#39'ORCAMENTO'#39')'
      '   and '
      '      (tb_recebimento.rec_id_origem = :rec_id_origem)'
      '   and '
      '      (tb_recebimento.rec_sistema = '#39'N'#39')'
      '   )'
      'order by tb_recebimento.rec_id')
    Left = 769
    Top = 145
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
      DisplayLabel = 'C'#243'digo'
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
      DisplayLabel = 'Status'
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Vencimento'
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object fdqryLISTA_RECEBIMENTOREC_DOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqryLISTA_RECEBIMENTOVALOR_DOCUMENTO: TBCDField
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
    object fdqryLISTA_RECEBIMENTOREC_VALOR: TBCDField
      DisplayLabel = 'Valor Rec.'
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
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
    object fdqryLISTA_RECEBIMENTOREC_BOLETO: TStringField
      DisplayLabel = 'Boleto'
      FieldName = 'REC_BOLETO'
      Origin = 'REC_BOLETO'
      Size = 1
    end
    object fdqryLISTA_RECEBIMENTOREC_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'REC_VALOR_DESCONTO'
      Origin = 'REC_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
    end
    object fdqryLISTA_RECEBIMENTOREC_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
    end
    object fdqryLISTA_RECEBIMENTOVALOR_ABERTO: TBCDField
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
  object dsLISTA_RECEBIMENTO: TDataSource
    DataSet = fdqryLISTA_RECEBIMENTO
    Left = 769
    Top = 200
  end
  object fdqryTB_ECF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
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
      '    tb_ecf.ecf_alterar_desconto'
      'from tb_ecf'
      'where '
      '   ('
      '      (tb_ecf.ecf_empresa = :ecf_empresa)'
      '   and '
      '      (tb_ecf.ecf_id = :ecf_id)'
      '   )')
    Left = 64
    Top = 80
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
  end
  object fdqryLISTA_ORCAMENTO_PARCELA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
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
      'where '
      '   ('
      '      (tb_orcamento_parcela.orcp_empresa = :orcp_empresa)'
      '   and '
      '      (tb_orcamento_parcela.orcp_orcamento = :orcp_orcamento)'
      '   )'
      'order by tb_orcamento_parcela.orcp_parcela')
    Left = 768
    Top = 272
    ParamData = <
      item
        Name = 'ORCP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORCP_ORCAMENTO'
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
    Left = 768
    Top = 328
  end
  object ECFBuscaPeso: TACBrBAL
    Modelo = balToledo
    Porta = 'COM4'
    Left = 64
    Top = 253
  end
  object ECFImpressora: TACBrECF
    QuebraLinhaRodape = False
    Porta = 'COM1'
    MsgAguarde = 'Aguardando a resposta da Impressora: %d segundos'
    MsgTrabalhando = 'Impressora est'#225' trabalhando'
    ExibeMensagem = False
    BloqueiaMouseTeclado = False
    MsgPoucoPapel = 0
    MsgRelatorio = 'Imprimindo %s  %d'#170' Via '
    MsgPausaRelatorio = 'Destaque a %d'#170' via, <ENTER> proxima, %d seg.'
    PaginaDeCodigo = 0
    MemoParams.Strings = (
      '[Cabecalho]'
      'LIN000=<center><b>Nome da Empresa</b></center>'
      'LIN001=<center>Nome da Rua , 1234  -  Bairro</center>'
      'LIN002=<center>Cidade  -  UF  -  99999-999</center>'
      
        'LIN003=<center>CNPJ: 01.234.567/0001-22    IE: 012.345.678.90</c' +
        'enter>'
      
        'LIN004=<table width=100%><tr><td align=left><code>Data</code> <c' +
        'ode>Hora</code></td><td align=right>COO: <b><code>NumCupom</code' +
        '></b></td></tr></table>'
      'LIN005=<hr>'
      ' '
      '[Cabecalho_Item]'
      'LIN000=ITEM   CODIGO      DESCRICAO'
      'LIN001=QTD         x UNITARIO       Aliq     VALOR (R$)'
      'LIN002=<hr>'
      
        'MascaraItem=III CCCCCCCCCCCCCC DDDDDDDDDDDDDDDDDDDDDDDDDDDDDQQQQ' +
        'QQQQ UU x VVVVVVVVVVVVV AAAAAA TTTTTTTTTTTTT'
      ' '
      '[Rodape]'
      'LIN000=<hr>'
      
        'LIN001=<table width=100%><tr><td align=left><code>Data</code> <c' +
        'ode>Hora</code></td><td align=right>Projeto ACBr: <b><code>ACBR<' +
        '/code></b></td></tr></table>'
      'LIN002=<center>Obrigado Volte Sempre</center>'
      'LIN003=<hr>'
      ' '
      '[Formato]'
      'Colunas=48'
      'HTML=1'
      'HTML_Title_Size=2'
      'HTML_Font=<font size="2" face="Lucida Console">')
    ConfigBarras.MostrarCodigo = True
    ConfigBarras.LarguraLinha = 0
    ConfigBarras.Altura = 0
    ConfigBarras.Margem = 0
    InfoRodapeCupom.Imposto.ModoCompacto = False
    Left = 64
    Top = 200
  end
  object rdprtTICKET: TRDprint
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
    TamanhoQteColunas = 56
    TamanhoQteLPP = Oito
    NumerodeCopias = 1
    FonteTamanhoPadrao = S20cpp
    FonteEstiloPadrao = []
    Orientacao = poPortrait
    FonteGrafica = sCourierNew
    ReduzParaCaber = True
    OnNewPage = rdprtTICKETNewPage
    Left = 64
    Top = 304
  end
  object fdqryIMP_ORCAMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_orcamento.orc_empresa,'
      '    tb_orcamento.orc_id,'
      '    lpad(tb_orcamento.orc_id, 6, '#39'0'#39') as orc_numero,'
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
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_fantasia_apelido,'
      '    tb_cliente.cli_tipo_pessoa,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cliente.cli_ie_rg,'
      '    tb_cliente.cli_endereco,'
      '    tb_cliente.cli_numero,'
      '    tb_cliente.cli_bairro,'
      '    tb_cliente.cli_cep,'
      '    tb_cliente.cli_telefone,'
      '    tb_cidade.cid_nome,'
      '    tb_estado.est_sigla,    '
      '    tb_vendedor.vdr_fantasia_apelido,'
      '    tb_orcamento.orc_cliente_avulso,'
      '    tb_orcamento.orc_cliente_nome,'
      '    tb_orcamento.orc_cliente_endereco,'
      '    tb_orcamento.orc_cliente_bairro,'
      '    tb_orcamento.orc_cliente_cidade,'
      '    tb_orcamento.orc_cliente_cep,'
      '    tb_orcamento.orc_cliente_estado,'
      '    tb_orcamento.orc_cliente_tel,'
      '    tb_orcamento.orc_cliente_ie_ci,'
      '    tb_orcamento.orc_cliente_cnpj_cpf'
      'from tb_orcamento'
      
        '   left outer join tb_cliente on (tb_orcamento.orc_empresa = tb_' +
        'cliente.cli_empresa) and (tb_orcamento.orc_cliente = tb_cliente.' +
        'cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_vendedor on (tb_orcamento.orc_vendedor = t' +
        'b_vendedor.vdr_id) and (tb_orcamento.orc_empresa = tb_vendedor.v' +
        'dr_empresa)'
      'where '
      '   ('
      '      (tb_orcamento.orc_empresa = :orc_empresa)'
      '   and '
      '      (tb_orcamento.orc_id = :orc_id)'
      '   )')
    Left = 211
    Top = 79
    ParamData = <
      item
        Name = 'ORC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORC_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMP_ORCAMENTOORC_EMPRESA: TIntegerField
      FieldName = 'ORC_EMPRESA'
      Origin = 'ORC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_ORCAMENTOORC_ID: TIntegerField
      FieldName = 'ORC_ID'
      Origin = 'ORC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_ORCAMENTOORC_NR_ITENS: TBCDField
      FieldName = 'ORC_NR_ITENS'
      Origin = 'ORC_NR_ITENS'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_ORCAMENTOORC_STATUS: TStringField
      FieldName = 'ORC_STATUS'
      Origin = 'ORC_STATUS'
      Size = 1
    end
    object fdqryIMP_ORCAMENTOORC_DESCONTO_VALOR: TBCDField
      FieldName = 'ORC_DESCONTO_VALOR'
      Origin = 'ORC_DESCONTO_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_ORCAMENTOORC_INDICADOR_DESCONTO: TStringField
      FieldName = 'ORC_INDICADOR_DESCONTO'
      Origin = 'ORC_INDICADOR_DESCONTO'
      Size = 1
    end
    object fdqryIMP_ORCAMENTOORC_ACRESCIMO_VALOR: TBCDField
      FieldName = 'ORC_ACRESCIMO_VALOR'
      Origin = 'ORC_ACRESCIMO_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_ORCAMENTOORC_INDICADOR_ACRESCIMO: TStringField
      FieldName = 'ORC_INDICADOR_ACRESCIMO'
      Origin = 'ORC_INDICADOR_ACRESCIMO'
      Size = 1
    end
    object fdqryIMP_ORCAMENTOORC_VALOR_PARCELADO: TBCDField
      FieldName = 'ORC_VALOR_PARCELADO'
      Origin = 'ORC_VALOR_PARCELADO'
      Precision = 18
      Size = 3
    end
    object fdqryIMP_ORCAMENTOORC_NR_PARCELAS: TIntegerField
      FieldName = 'ORC_NR_PARCELAS'
      Origin = 'ORC_NR_PARCELAS'
    end
    object fdqryIMP_ORCAMENTOORC_VALOR_PARCELA: TBCDField
      FieldName = 'ORC_VALOR_PARCELA'
      Origin = 'ORC_VALOR_PARCELA'
      Precision = 18
      Size = 3
    end
    object fdqryIMP_ORCAMENTOORC_OBSERVACAO: TStringField
      FieldName = 'ORC_OBSERVACAO'
      Origin = 'ORC_OBSERVACAO'
      Size = 100
    end
    object fdqryIMP_ORCAMENTOORC_SUB_TOTAL: TBCDField
      FieldName = 'ORC_SUB_TOTAL'
      Origin = 'ORC_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_ORCAMENTOORC_VENDEDOR: TIntegerField
      FieldName = 'ORC_VENDEDOR'
      Origin = 'ORC_VENDEDOR'
    end
    object fdqryIMP_ORCAMENTOORC_DT_EMISSAO: TDateField
      FieldName = 'ORC_DT_EMISSAO'
      Origin = 'ORC_DT_EMISSAO'
    end
    object fdqryIMP_ORCAMENTOORC_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'ORC_DT_LANCAMENTO'
      Origin = 'ORC_DT_LANCAMENTO'
    end
    object fdqryIMP_ORCAMENTOORC_VALOR_TOTAL: TBCDField
      FieldName = 'ORC_VALOR_TOTAL'
      Origin = 'ORC_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_ORCAMENTOORC_VALOR_TROCO: TBCDField
      FieldName = 'ORC_VALOR_TROCO'
      Origin = 'ORC_VALOR_TROCO'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_ORCAMENTOORC_VALOR_PAGO: TBCDField
      FieldName = 'ORC_VALOR_PAGO'
      Origin = 'ORC_VALOR_PAGO'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_ORCAMENTOORC_USUARIO: TIntegerField
      FieldName = 'ORC_USUARIO'
      Origin = 'ORC_USUARIO'
    end
    object fdqryIMP_ORCAMENTOORC_CLIENTE: TIntegerField
      FieldName = 'ORC_CLIENTE'
      Origin = 'ORC_CLIENTE'
    end
    object fdqryIMP_ORCAMENTOCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMP_ORCAMENTOCLI_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_FANTASIA_APELIDO'
      Origin = 'CLI_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMP_ORCAMENTOCLI_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMP_ORCAMENTOCLI_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryIMP_ORCAMENTOCLI_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryIMP_ORCAMENTOCLI_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryIMP_ORCAMENTOCID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryIMP_ORCAMENTOEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryIMP_ORCAMENTOCLI_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryIMP_ORCAMENTOORC_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ORC_NUMERO'
      Origin = 'ORC_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 6
    end
    object fdqryIMP_ORCAMENTOCLI_TIPO_PESSOA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TIPO_PESSOA'
      Origin = 'CLI_TIPO_PESSOA'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryIMP_ORCAMENTOCLI_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryIMP_ORCAMENTOCLI_IE_RG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_IE_RG'
      Origin = 'CLI_IE_RG'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryIMP_ORCAMENTOVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMP_ORCAMENTOORC_CLIENTE_AVULSO: TStringField
      FieldName = 'ORC_CLIENTE_AVULSO'
      Origin = 'ORC_CLIENTE_AVULSO'
      Size = 1
    end
    object fdqryIMP_ORCAMENTOORC_CLIENTE_NOME: TStringField
      FieldName = 'ORC_CLIENTE_NOME'
      Origin = 'ORC_CLIENTE_NOME'
      Size = 100
    end
    object fdqryIMP_ORCAMENTOORC_CLIENTE_ENDERECO: TStringField
      FieldName = 'ORC_CLIENTE_ENDERECO'
      Origin = 'ORC_CLIENTE_ENDERECO'
      Size = 100
    end
    object fdqryIMP_ORCAMENTOORC_CLIENTE_BAIRRO: TStringField
      FieldName = 'ORC_CLIENTE_BAIRRO'
      Origin = 'ORC_CLIENTE_BAIRRO'
      Size = 30
    end
    object fdqryIMP_ORCAMENTOORC_CLIENTE_CIDADE: TStringField
      FieldName = 'ORC_CLIENTE_CIDADE'
      Origin = 'ORC_CLIENTE_CIDADE'
      Size = 30
    end
    object fdqryIMP_ORCAMENTOORC_CLIENTE_CEP: TStringField
      FieldName = 'ORC_CLIENTE_CEP'
      Origin = 'ORC_CLIENTE_CEP'
      Size = 10
    end
    object fdqryIMP_ORCAMENTOORC_CLIENTE_ESTADO: TStringField
      FieldName = 'ORC_CLIENTE_ESTADO'
      Origin = 'ORC_CLIENTE_ESTADO'
      Size = 2
    end
    object fdqryIMP_ORCAMENTOORC_CLIENTE_TEL: TStringField
      FieldName = 'ORC_CLIENTE_TEL'
      Origin = 'ORC_CLIENTE_TEL'
      Size = 13
    end
    object fdqryIMP_ORCAMENTOORC_CLIENTE_IE_CI: TStringField
      FieldName = 'ORC_CLIENTE_IE_CI'
      Origin = 'ORC_CLIENTE_IE_CI'
    end
    object fdqryIMP_ORCAMENTOORC_CLIENTE_CNPJ_CPF: TStringField
      FieldName = 'ORC_CLIENTE_CNPJ_CPF'
      Origin = 'ORC_CLIENTE_CNPJ_CPF'
    end
  end
  object fdqryIMP_ORCAMENTO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_orcamento_item.orci_empresa,'
      '    tb_orcamento_item.orci_status,'
      '    tb_orcamento_item.orci_orcamento,'
      '    tb_orcamento_item.orci_sequencial,'
      '    tb_orcamento_item.orci_produto,'
      '    tb_orcamento_item.orci_obs_item,'
      '    tb_orcamento_item.orci_unidade,    '
      '    tb_orcamento_item.orci_valor_unitario,'
      '    tb_orcamento_item.orci_valor_unitario_produto,'
      '    tb_orcamento_item.orci_valor_acrescimo,'
      '    tb_orcamento_item.orci_acrescimo_rateado,'
      '    tb_orcamento_item.orci_valor_desconto,'
      '    tb_orcamento_item.orci_desconto_rateado,'
      '    sum(tb_orcamento_item.orci_quantidade) as orci_quantidade,'
      '    sum(tb_orcamento_item.orci_sub_total) as orci_sub_total,'
      '    sum(tb_orcamento_item.orci_valor_total) as orci_valor_total,'
      '    tb_produto.prd_descricao'
      'from tb_orcamento_item'
      
        '   left outer join tb_produto on (tb_orcamento_item.orci_empresa' +
        ' = tb_produto.prd_empresa) and (tb_orcamento_item.orci_produto =' +
        ' tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_orcamento_item.orci_empresa = :orci_empresa)'
      '   and '
      '      (tb_orcamento_item.orci_orcamento = :orci_orcamento)'
      '   )'
      'group by '
      '    tb_orcamento_item.orci_empresa,'
      '    tb_orcamento_item.orci_status,'
      '    tb_orcamento_item.orci_orcamento,'
      '    tb_orcamento_item.orci_sequencial,'
      '    tb_orcamento_item.orci_produto,'
      '    tb_orcamento_item.orci_obs_item,'
      '    tb_orcamento_item.orci_unidade,'
      '    tb_orcamento_item.orci_valor_unitario,'
      '    tb_orcamento_item.orci_valor_acrescimo,'
      '    tb_orcamento_item.orci_valor_desconto,'
      '    tb_orcamento_item.orci_acrescimo_rateado,'
      '    tb_orcamento_item.orci_desconto_rateado,'
      '    tb_produto.prd_descricao'
      'order by tb_produto.prd_descricao')
    Left = 211
    Top = 138
    ParamData = <
      item
        Name = 'ORCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORCI_ORCAMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMP_ORCAMENTO_ITEMORCI_EMPRESA: TIntegerField
      FieldName = 'ORCI_EMPRESA'
      Origin = 'ORCI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_ORCAMENTO_ITEMORCI_ORCAMENTO: TIntegerField
      FieldName = 'ORCI_ORCAMENTO'
      Origin = 'ORCI_ORCAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_ORCAMENTO_ITEMORCI_PRODUTO: TIntegerField
      FieldName = 'ORCI_PRODUTO'
      Origin = 'ORCI_PRODUTO'
    end
    object fdqryIMP_ORCAMENTO_ITEMORCI_UNIDADE: TStringField
      FieldName = 'ORCI_UNIDADE'
      Origin = 'ORCI_UNIDADE'
      Size = 3
    end
    object fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_ACRESCIMO: TBCDField
      FieldName = 'ORCI_VALOR_ACRESCIMO'
      Origin = 'ORCI_VALOR_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_DESCONTO: TBCDField
      FieldName = 'ORCI_VALOR_DESCONTO'
      Origin = 'ORCI_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_ORCAMENTO_ITEMORCI_QUANTIDADE: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'ORCI_QUANTIDADE'
      Origin = 'ORCI_QUANTIDADE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 6
    end
    object fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'ORCI_VALOR_TOTAL'
      Origin = 'ORCI_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryIMP_ORCAMENTO_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMP_ORCAMENTO_ITEMORCI_OBS_ITEM: TStringField
      FieldName = 'ORCI_OBS_ITEM'
      Origin = 'ORCI_OBS_ITEM'
      Size = 100
    end
    object fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_UNITARIO: TBCDField
      FieldName = 'ORCI_VALOR_UNITARIO'
      Origin = 'ORCI_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryIMP_ORCAMENTO_ITEMORCI_SUB_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'ORCI_SUB_TOTAL'
      Origin = 'ORCI_SUB_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryIMP_ORCAMENTO_ITEMORCI_STATUS: TStringField
      FieldName = 'ORCI_STATUS'
      Origin = 'ORCI_STATUS'
      Size = 1
    end
    object fdqryIMP_ORCAMENTO_ITEMORCI_ACRESCIMO_RATEADO: TBCDField
      FieldName = 'ORCI_ACRESCIMO_RATEADO'
      Origin = 'ORCI_ACRESCIMO_RATEADO'
      Precision = 18
    end
    object fdqryIMP_ORCAMENTO_ITEMORCI_DESCONTO_RATEADO: TBCDField
      FieldName = 'ORCI_DESCONTO_RATEADO'
      Origin = 'ORCI_DESCONTO_RATEADO'
      Precision = 18
    end
    object fdqryIMP_ORCAMENTO_ITEMORCI_SEQUENCIAL: TIntegerField
      FieldName = 'ORCI_SEQUENCIAL'
      Origin = 'ORCI_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
  end
  object fdqryTB_PERMISSOES_ECF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      
        'select                                                          ' +
        '                '
      
        '    tb_ecf_permissoes.per_empresa,                              ' +
        '                '
      
        '    tb_ecf_permissoes.per_id,                                   ' +
        '                '
      
        '    tb_ecf_permissoes.per_status,                               ' +
        '                '
      
        '    tb_ecf_permissoes.per_abrir_gaveta,                         ' +
        '                '
      
        '    tb_ecf_permissoes.per_cancelar_item,                        ' +
        '                '
      
        '    tb_ecf_permissoes.per_cancelar_cupom,                       ' +
        '                '
      
        '    tb_ecf_permissoes.per_desconto_item,                        ' +
        '                '
      
        '    tb_ecf_permissoes.per_desconto_cupom,                       ' +
        '                '
      
        '    tb_ecf_permissoes.per_fechamento_caixa,                     ' +
        '                '
      
        '    tb_ecf_permissoes.per_leitura_x,                            ' +
        '                '
      
        '    tb_ecf_permissoes.per_memoria_fiscal,                       ' +
        '                '
      
        '    tb_ecf_permissoes.per_reducao_z,                            ' +
        '                '
      
        '    tb_ecf_permissoes.per_sangria,                              ' +
        '                '
      
        '    tb_ecf_permissoes.per_suprimento,                           ' +
        '                '
      
        '    tb_ecf_permissoes.per_sair_sistema,                         ' +
        '                 '
      '    tb_ecf_permissoes.per_liberar_venda,'
      '    tb_usuario.usu_nome'
      'from tb_ecf_permissoes'
      
        '   left outer join tb_usuario on (tb_ecf_permissoes.per_id = tb_' +
        'usuario.usu_id)                                                 ' +
        '        '
      
        'where                                                           ' +
        '                '
      
        '   (                                                            ' +
        '                '
      
        '      (tb_ecf_permissoes.per_empresa = :per_empresa)            ' +
        '                '
      '   and                                       '
      '      (tb_ecf_permissoes.per_senha = :per_senha)   '
      '   )')
    Left = 64
    Top = 139
    ParamData = <
      item
        Name = 'PER_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PER_SENHA'
        DataType = ftString
        ParamType = ptInput
        Size = 20
      end>
    object fdqryTB_PERMISSOES_ECFPER_EMPRESA: TIntegerField
      FieldName = 'PER_EMPRESA'
      Origin = 'PER_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PERMISSOES_ECFPER_ID: TIntegerField
      FieldName = 'PER_ID'
      Origin = 'PER_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PERMISSOES_ECFPER_STATUS: TStringField
      FieldName = 'PER_STATUS'
      Origin = 'PER_STATUS'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_ABRIR_GAVETA: TStringField
      FieldName = 'PER_ABRIR_GAVETA'
      Origin = 'PER_ABRIR_GAVETA'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_CANCELAR_ITEM: TStringField
      FieldName = 'PER_CANCELAR_ITEM'
      Origin = 'PER_CANCELAR_ITEM'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_CANCELAR_CUPOM: TStringField
      FieldName = 'PER_CANCELAR_CUPOM'
      Origin = 'PER_CANCELAR_CUPOM'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_DESCONTO_ITEM: TStringField
      FieldName = 'PER_DESCONTO_ITEM'
      Origin = 'PER_DESCONTO_ITEM'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_DESCONTO_CUPOM: TStringField
      FieldName = 'PER_DESCONTO_CUPOM'
      Origin = 'PER_DESCONTO_CUPOM'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_FECHAMENTO_CAIXA: TStringField
      FieldName = 'PER_FECHAMENTO_CAIXA'
      Origin = 'PER_FECHAMENTO_CAIXA'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_LEITURA_X: TStringField
      FieldName = 'PER_LEITURA_X'
      Origin = 'PER_LEITURA_X'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_MEMORIA_FISCAL: TStringField
      FieldName = 'PER_MEMORIA_FISCAL'
      Origin = 'PER_MEMORIA_FISCAL'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_REDUCAO_Z: TStringField
      FieldName = 'PER_REDUCAO_Z'
      Origin = 'PER_REDUCAO_Z'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_SANGRIA: TStringField
      FieldName = 'PER_SANGRIA'
      Origin = 'PER_SANGRIA'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_SUPRIMENTO: TStringField
      FieldName = 'PER_SUPRIMENTO'
      Origin = 'PER_SUPRIMENTO'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_SAIR_SISTEMA: TStringField
      FieldName = 'PER_SAIR_SISTEMA'
      Origin = 'PER_SAIR_SISTEMA'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryTB_PERMISSOES_ECFPER_LIBERAR_VENDA: TStringField
      FieldName = 'PER_LIBERAR_VENDA'
      Origin = 'PER_LIBERAR_VENDA'
      Size = 1
    end
  end
  object ACBrGAV: TACBrGAV
    Modelo = gavImpressoraComum
    Porta = 'COM3'
    Device.Baud = 115200
    Device.HandShake = hsRTS_CTS
    Device.HardFlow = True
    StrComando = '#254 | Daruma'
    Left = 184
    Top = 24
  end
  object fdqryIMP_PROMISSORIAS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_empresa,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_cliente,'
      '    tb_recebimento.rec_dt_vencimento,'
      '    tb_recebimento.rec_origem,'
      '    tb_recebimento.rec_id_origem,'
      '    tb_recebimento.rec_documento,'
      
        '    ( coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_recebi' +
        'mento.rec_valor_desc_cartao, 0)- coalesce(tb_recebimento.rec_val' +
        'or_desconto, 0) + coalesce(tb_recebimento.rec_valor_acrescimo, 0' +
        ') ) as VALOR_DOCUMENTO,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_endereco,'
      '    tb_cliente.cli_numero,'
      '    tb_cliente.cli_bairro,'
      '    tb_cliente.cli_cep,'
      '    tb_cliente.cli_telefone,'
      '    tb_cidade.cid_nome,'
      '    tb_estado.est_sigla'
      'from tb_recebimento'
      
        '   left outer join tb_cliente on (tb_recebimento.rec_empresa = t' +
        'b_cliente.cli_empresa) and (tb_recebimento.rec_cliente = tb_clie' +
        'nte.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_origem = '#39'ORCAMENTO'#39')'
      '   and '
      '      (tb_recebimento.rec_id_origem = :rec_id_origem)'
      '   and'
      '      (tb_recebimento.rec_sistema = '#39'N'#39')'
      '     and '
      '      (tb_recebimento.rec_status = '#39'AB'#39')'
      '   )'
      'order by tb_recebimento.rec_id')
    Left = 205
    Top = 198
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
    object fdqryIMP_PROMISSORIASREC_ID: TIntegerField
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_PROMISSORIASREC_EMPRESA: TIntegerField
      FieldName = 'REC_EMPRESA'
      Origin = 'REC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_PROMISSORIASREC_STATUS: TStringField
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      Size = 2
    end
    object fdqryIMP_PROMISSORIASREC_CLIENTE: TIntegerField
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
    end
    object fdqryIMP_PROMISSORIASREC_DT_VENCIMENTO: TDateField
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object fdqryIMP_PROMISSORIASREC_DOCUMENTO: TStringField
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqryIMP_PROMISSORIASVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryIMP_PROMISSORIASCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMP_PROMISSORIASCLI_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMP_PROMISSORIASCLI_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryIMP_PROMISSORIASCLI_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryIMP_PROMISSORIASCLI_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryIMP_PROMISSORIASCLI_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryIMP_PROMISSORIASCID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryIMP_PROMISSORIASEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryIMP_PROMISSORIASREC_ORIGEM: TStringField
      FieldName = 'REC_ORIGEM'
      Origin = 'REC_ORIGEM'
      Required = True
      Size = 30
    end
    object fdqryIMP_PROMISSORIASREC_ID_ORIGEM: TIntegerField
      FieldName = 'REC_ID_ORIGEM'
      Origin = 'REC_ID_ORIGEM'
    end
  end
  object dsEXPORTAR_ORCAMENTO_ITEM: TDataSource
    DataSet = fdqryEXPORTAR_ORCAMENTO_ITEM
    Left = 968
    Top = 96
  end
  object fdqryEXPORTAR_ORCAMENTO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_orcamento_item.orci_empresa,'
      '    tb_orcamento_item.orci_orcamento,'
      '    tb_orcamento_item.orci_sequencial,'
      '    tb_orcamento_item.orci_produto,'
      '    tb_orcamento_item.orci_obs_item,'
      '    tb_orcamento_item.orci_unidade,'
      '    tb_orcamento_item.orci_quantidade,'
      '    tb_orcamento_item.orci_volumes,'
      '    tb_orcamento_item.orci_valor_unitario,'
      '    tb_orcamento_item.orci_status,'
      '    tb_orcamento_item.orci_sub_total,'
      '    tb_orcamento_item.orci_valor_total,'
      '    tb_orcamento_item.orci_indicador_desconto,'
      '    tb_orcamento_item.orci_indicador_acrescimo,'
      '    tb_orcamento_item.orci_valor_desconto,'
      '    tb_orcamento_item.orci_valor_acrescimo,'
      '    tb_orcamento_item.orci_tributacao,'
      '    tb_orcamento_item.orci_aliquota,'
      '    tb_orcamento_item.orci_produto_digitado,'
      '    tb_orcamento_item.orci_grade,'
      '    tb_orcamento_item.orci_importar,'
      '    tb_produto.prd_descricao,'
      
        '    (select coalesce (produto_estoque, 0) from sp_produto_estoqu' +
        'e (tb_orcamento_item.orci_empresa, tb_orcamento_item.orci_produt' +
        'o, current_date) ) as estoque_produto,'
      
        '    (select coalesce (produto_estoque, 0) from sp_produto_estoqu' +
        'e_nf (tb_orcamento_item.orci_empresa, tb_orcamento_item.orci_pro' +
        'duto, current_date)) as estoque_nf'
      'from tb_orcamento_item'
      
        '   left outer join tb_produto on (tb_orcamento_item.orci_empresa' +
        ' = tb_produto.prd_empresa) and (tb_orcamento_item.orci_produto =' +
        ' tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_orcamento_item.orci_empresa = :orci_empresa)'
      '   and '
      '      (tb_orcamento_item.orci_orcamento = :orci_orcamento)'
      '   )'
      'order by tb_orcamento_item.orci_sequencial desc')
    Left = 968
    Top = 40
    ParamData = <
      item
        Name = 'ORCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORCI_ORCAMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object IntegerField1: TIntegerField
      FieldName = 'ORCI_EMPRESA'
      Origin = 'ORCI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryEXPORTAR_ORCAMENTO_ITEMORCI_ORCAMENTO: TIntegerField
      FieldName = 'ORCI_ORCAMENTO'
      Origin = 'ORCI_ORCAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object IntegerField3: TIntegerField
      DisplayLabel = 'Seq'
      FieldName = 'ORCI_SEQUENCIAL'
      Origin = 'ORCI_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object IntegerField4: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'ORCI_PRODUTO'
      Origin = 'ORCI_PRODUTO'
    end
    object StringField1: TStringField
      DisplayLabel = 'UN'
      FieldName = 'ORCI_UNIDADE'
      Origin = 'ORCI_UNIDADE'
      Size = 3
    end
    object fdqryEXPORTAR_ORCAMENTO_ITEMORCI_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'ORCI_QUANTIDADE'
      Origin = 'ORCI_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 6
    end
    object IntegerField5: TIntegerField
      FieldName = 'ORCI_VOLUMES'
      Origin = 'ORCI_VOLUMES'
    end
    object BCDField1: TBCDField
      DisplayLabel = 'Valor Un'
      FieldName = 'ORCI_VALOR_UNITARIO'
      Origin = 'ORCI_VALOR_UNITARIO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object BCDField2: TBCDField
      FieldName = 'ORCI_SUB_TOTAL'
      Origin = 'ORCI_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object StringField2: TStringField
      FieldName = 'ORCI_INDICADOR_DESCONTO'
      Origin = 'ORCI_INDICADOR_DESCONTO'
      Size = 1
    end
    object StringField3: TStringField
      FieldName = 'ORCI_INDICADOR_ACRESCIMO'
      Origin = 'ORCI_INDICADOR_ACRESCIMO'
      Size = 1
    end
    object BCDField4: TBCDField
      DisplayLabel = 'Desc.'
      FieldName = 'ORCI_VALOR_DESCONTO'
      Origin = 'ORCI_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object BCDField5: TBCDField
      DisplayLabel = 'Acr'#233'sc.'
      FieldName = 'ORCI_VALOR_ACRESCIMO'
      Origin = 'ORCI_VALOR_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object StringField4: TStringField
      FieldName = 'ORCI_TRIBUTACAO'
      Origin = 'ORCI_TRIBUTACAO'
      Size = 5
    end
    object BCDField6: TBCDField
      FieldName = 'ORCI_ALIQUOTA'
      Origin = 'ORCI_ALIQUOTA'
      Precision = 18
      Size = 2
    end
    object StringField5: TStringField
      DisplayLabel = 'Codigo Digitado'
      FieldName = 'ORCI_PRODUTO_DIGITADO'
      Origin = 'ORCI_PRODUTO_DIGITADO'
    end
    object IntegerField6: TIntegerField
      FieldName = 'ORCI_GRADE'
      Origin = 'ORCI_GRADE'
    end
    object StringField6: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object StringField7: TStringField
      DisplayLabel = 'Status'
      FieldName = 'ORCI_STATUS'
      Origin = 'ORCI_STATUS'
      Size = 1
    end
    object fdqryEXPORTAR_ORCAMENTO_ITEMORCI_IMPORTAR: TStringField
      DisplayLabel = 'Exportar'
      FieldName = 'ORCI_IMPORTAR'
      Origin = 'ORCI_IMPORTAR'
      Size = 1
    end
    object fdqryEXPORTAR_ORCAMENTO_ITEMESTOQUE_NF: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Estoque Loja'
      FieldName = 'ESTOQUE_NF'
      Origin = 'ESTOQUE_NF'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
    end
    object fdqryEXPORTAR_ORCAMENTO_ITEMORCI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'ORCI_VALOR_TOTAL'
      Origin = 'ORCI_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryEXPORTAR_ORCAMENTO_ITEMORCI_OBS_ITEM: TStringField
      DisplayLabel = 'Observa'#231#227'o Item'
      FieldName = 'ORCI_OBS_ITEM'
      Origin = 'ORCI_OBS_ITEM'
      Size = 100
    end
    object fdqryEXPORTAR_ORCAMENTO_ITEMESTOQUE_PRODUTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Estoque Dep'#243'sito'
      FieldName = 'ESTOQUE_PRODUTO'
      Origin = 'ESTOQUE_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
    end
  end
  object fdqryLISTA_CHEQUE_RECEBIDO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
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
      '      (tb_cheque_recebido.chr_origem = '#39'ORCAMENTO'#39')'
      '   and '
      '      (tb_cheque_recebido.chr_id_origem = :orcamento)'
      '   )'
      'order by tb_cheque_recebido.chr_id')
    Left = 968
    Top = 152
    ParamData = <
      item
        Name = 'CHR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORCAMENTO'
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
    Left = 968
    Top = 208
  end
  object rdprtA4: TRDprint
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
    OpcoesPreview.CaptionPreview = 'Visualiza'#231#227'o de Venda - Or'#231'amento'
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
    TitulodoRelatorio = 'Or'#231'amento'
    UsaGerenciadorImpr = True
    CorForm = clBtnFace
    CorFonte = clBlack
    Impressora = Epson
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
    TamanhoQteLinhas = 66
    TamanhoQteColunas = 96
    TamanhoQteLPP = Seis
    NumerodeCopias = 1
    FonteTamanhoPadrao = S12cpp
    FonteEstiloPadrao = []
    Orientacao = poPortrait
    FonteGrafica = sCourierNew
    ReduzParaCaber = True
    OnNewPage = rdprtA4NewPage
    Left = 64
    Top = 360
  end
  object fdqryValorAbertoCliente: TFDQuery
    Connection = DMBase.fdconBase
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
    Left = 968
    Top = 271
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
  object fdqryIMP_FORMA_PGTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_orcamento_parcela.orcp_empresa,'
      '    tb_orcamento_parcela.orcp_orcamento,'
      '    tb_orcamento_parcela.orcp_valor,'
      
        '    case tb_orcamento_parcela.orcp_especie_moeda when '#39'DN'#39' then ' +
        #39'DINHEIRO'#39
      
        '                                                 when '#39'CC'#39' then ' +
        #39'CARTAO'#39
      
        '                                                 when '#39'CH'#39' then ' +
        #39'CHEQUE'#39
      
        '                                                 when '#39'PZ'#39' then ' +
        #39'PRAZO'#39
      '    end as orcp_forma_pagto'
      'from tb_orcamento_parcela'
      'where '
      '   ('
      '      (tb_orcamento_parcela.orcp_empresa = :orcp_empresa)'
      '   and '
      '      (tb_orcamento_parcela.orcp_orcamento = :orcp_orcamento)'
      '   )'
      'order by tb_orcamento_parcela.orcp_parcela')
    Left = 204
    Top = 261
    ParamData = <
      item
        Name = 'ORCP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORCP_ORCAMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMP_FORMA_PGTOORCP_EMPRESA: TIntegerField
      FieldName = 'ORCP_EMPRESA'
      Origin = 'ORCP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_FORMA_PGTOORCP_ORCAMENTO: TIntegerField
      FieldName = 'ORCP_ORCAMENTO'
      Origin = 'ORCP_ORCAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_FORMA_PGTOORCP_VALOR: TBCDField
      FieldName = 'ORCP_VALOR'
      Origin = 'ORCP_VALOR'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_FORMA_PGTOORCP_FORMA_PAGTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ORCP_FORMA_PAGTO'
      Origin = 'ORCP_FORMA_PAGTO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 8
    end
  end
  object fdqryIMP_PARCELAS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_id,'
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
      '    tb_recebimento.rec_id_origem'
      'from tb_recebimento'
      ' '
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_origem = '#39'ORCAMENTO'#39')'
      '   and '
      '      (tb_recebimento.rec_id_origem = :rec_id_origem)'
      '   and '
      '      (tb_recebimento.rec_sistema = '#39'N'#39')'
      '   )'
      'order by tb_recebimento.rec_id')
    Left = 205
    Top = 319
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
    object fdqryIMP_PARCELASREC_ID: TIntegerField
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_PARCELASREC_EMPRESA: TIntegerField
      FieldName = 'REC_EMPRESA'
      Origin = 'REC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_PARCELASREC_STATUS: TStringField
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      Size = 2
    end
    object fdqryIMP_PARCELASREC_CLIENTE: TIntegerField
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
    end
    object fdqryIMP_PARCELASREC_DT_VENCIMENTO: TDateField
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object fdqryIMP_PARCELASREC_DT_EMISSAO: TDateField
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
    end
    object fdqryIMP_PARCELASREC_DOCUMENTO: TStringField
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqryIMP_PARCELASVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryIMP_PARCELASVALOR_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_ABERTO'
      Origin = 'VALOR_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryIMP_PARCELASREC_VALOR: TBCDField
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_PARCELASREC_VALOR_DESCONTO: TBCDField
      FieldName = 'REC_VALOR_DESCONTO'
      Origin = 'REC_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_PARCELASREC_BOLETO: TStringField
      FieldName = 'REC_BOLETO'
      Origin = 'REC_BOLETO'
      Size = 1
    end
    object fdqryIMP_PARCELASREC_ORIGEM: TStringField
      FieldName = 'REC_ORIGEM'
      Origin = 'REC_ORIGEM'
      Required = True
      Size = 30
    end
    object fdqryIMP_PARCELASREC_ID_ORIGEM: TIntegerField
      FieldName = 'REC_ID_ORIGEM'
      Origin = 'REC_ID_ORIGEM'
    end
  end
  object PosPrinter: TACBrPosPrinter
    Porta = 'COM5'
    ConfigBarras.MostrarCodigo = False
    ConfigBarras.LarguraLinha = 0
    ConfigBarras.Altura = 0
    ConfigBarras.Margem = 0
    ConfigQRCode.Tipo = 2
    ConfigQRCode.LarguraModulo = 4
    ConfigQRCode.ErrorLevel = 0
    LinhasEntreCupons = 0
    Left = 360
    Top = 376
  end
  object fdqryRelCupomFormaPgto: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_orcamento.orc_id,'
      '    tb_orcamento.orc_valor_total,'
      '    tb_orcamento.orc_dt_emissao,'
      '    tb_orcamento_parcela.orcp_parcela,'
      '    tb_orcamento_parcela.orcp_valor,'
      '    tb_orcamento_parcela.orcp_status,'
      '    tb_orcamento_parcela.orcp_especie_moeda,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_vendedor.vdr_rsocial_nome'
      'from tb_orcamento'
      
        '   left outer join tb_orcamento_parcela on (tb_orcamento.orc_emp' +
        'resa = tb_orcamento_parcela.orcp_empresa) and (tb_orcamento.orc_' +
        'id = tb_orcamento_parcela.orcp_orcamento)'
      
        '   left outer join tb_cliente on (tb_orcamento.orc_empresa = tb_' +
        'cliente.cli_empresa) and (tb_orcamento.orc_cliente = tb_cliente.' +
        'cli_id)'
      
        '   left outer join tb_vendedor on (tb_orcamento.orc_vendedor = t' +
        'b_vendedor.vdr_id)'
      'where '
      '   ('
      '      (tb_orcamento.orc_empresa = :orc_empresa)'
      '   and '
      '      not(tb_orcamento.orc_status in ('#39'C'#39', '#39'D'#39'))'
      '   and'
      
        '      (tb_orcamento.orc_dt_emissao between :data_inicial and :da' +
        'ta_final)'
      '   and '
      '      (tb_orcamento.orc_vendedor = :orc_vendedor)'
      '   and '
      
        '      (tb_orcamento_parcela.orcp_especie_moeda = :orcp_especie_m' +
        'oeda)'
      '   )'
      
        'order by tb_orcamento_parcela.orcp_especie_moeda, tb_orcamento.o' +
        'rc_id')
    Left = 968
    Top = 328
    ParamData = <
      item
        Name = 'ORC_EMPRESA'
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
        Name = 'ORC_VENDEDOR'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'ORCP_ESPECIE_MOEDA'
        DataType = ftString
        ParamType = ptInput
        Size = 2
      end>
    object fdqryRelCupomFormaPgtoORC_ID: TIntegerField
      FieldName = 'ORC_ID'
      Origin = 'ORC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRelCupomFormaPgtoORC_VALOR_TOTAL: TBCDField
      FieldName = 'ORC_VALOR_TOTAL'
      Origin = 'ORC_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryRelCupomFormaPgtoORC_DT_EMISSAO: TDateField
      FieldName = 'ORC_DT_EMISSAO'
      Origin = 'ORC_DT_EMISSAO'
    end
    object fdqryRelCupomFormaPgtoORCP_PARCELA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'ORCP_PARCELA'
      Origin = 'ORCP_PARCELA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRelCupomFormaPgtoORCP_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'ORCP_VALOR'
      Origin = 'ORCP_VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRelCupomFormaPgtoORCP_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ORCP_STATUS'
      Origin = 'ORCP_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryRelCupomFormaPgtoORCP_ESPECIE_MOEDA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ORCP_ESPECIE_MOEDA'
      Origin = 'ORCP_ESPECIE_MOEDA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryRelCupomFormaPgtoCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRelCupomFormaPgtoVDR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object frxCupom: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    EngineOptions.PrintIfEmpty = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintMode = pmSplit
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42425.726429004600000000
    ReportOptions.LastChange = 42605.416093842600000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure ReportTitle1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  //Se tiver vendedor imprime'
      '  if <vMostraDados> = '#39'N'#39' then'
      '  begin              '
      '    mmDadosEmpresa.Visible := False;  '
      
        '    ReportTitle1.Height := 30;                                  ' +
        '    '
      '  end;'
      ''
      '  //Se for consumidor final n'#227'o imprime a parte de clientes'
      '  if <frxDBDtsCupom."ORC_CLIENTE_AVULSO"> = '#39'S'#39' then'
      '  begin              '
      
        '    mmCliente.Text := '#39'NOME: '#39' + <frxDBDtsCupom."ORC_CLIENTE_NOM' +
        'E">;'
      
        '    mmDocumentacao.Text := '#39'CNPJ/CPF: '#39' + <frxDBDtsCupom."ORC_CL' +
        'IENTE_CNPJ_CPF"> + '#39'   '#39' + '#39'I.E/C.I: '#39' + <frxDBDtsCupom."ORC_CLI' +
        'ENTE_IE_CI">;        '
      '    mmEndereco.Text := <frxDBDtsCupom."ORC_CLIENTE_ENDERECO">;  '
      
        '    mmEndBaiCid.Text := <frxDBDtsCupom."ORC_CLIENTE_BAIRRO"> + '#39 +
        ' - '#39' + <frxDBDtsCupom."ORC_CLIENTE_CIDADE">;'
      
        '    mmEstCepTel.Text := <frxDBDtsCupom."ORC_CLIENTE_ESTADO"> + '#39 +
        ' - '#39' + <frxDBDtsCupom."ORC_CLIENTE_CEP"> + '#39' - '#39' +  <frxDBDtsCup' +
        'om."ORC_CLIENTE_TEL">;                                          ' +
        '             '
      '  end            '
      '  else //Se for consumidor final n'#227'o imprime a parte de clientes'
      '  begin              '
      '    if <frxDBDtsCupom."CLI_TIPO_PESSOA"> = '#39'C'#39' then'
      '      ColumnHeader1.Visible := False'
      '    else'
      '    begin'
      
        '      mmCliente.Text := '#39'CLIENTE: '#39' + IntToStr(<frxDBDtsCupom."O' +
        'RC_CLIENTE">) + '#39' - '#39' + <frxDBDtsCupom."CLI_RSOCIAL_NOME">;'
      
        '      mmDocumentacao.Text := '#39'CNPJ/CPF: '#39' + <frxDBDtsCupom."CLI_' +
        'CNPJ_CPF"> + '#39'   '#39' + '#39'I.E/C.I: '#39' + <frxDBDtsCupom."CLI_IE_RG">; ' +
        '         '
      
        '      mmEndereco.Text := <frxDBDtsCupom."CLI_ENDERECO"> + '#39' '#39' + ' +
        '<frxDBDtsCupom."CLI_NUMERO">;  '
      
        '      mmEndBaiCid.Text := <frxDBDtsCupom."CLI_BAIRRO"> + '#39' - '#39' +' +
        ' <frxDBDtsCupom."CID_NOME">;'
      
        '      mmEstCepTel.Text := <frxDBDtsCupom."EST_SIGLA"> + '#39' - '#39' + ' +
        '<frxDBDtsCupom."CLI_CEP"> + '#39' - '#39' + <frxDBDtsCupom."CLI_TELEFONE' +
        '">;'
      '    end;              '
      '  end;                '
      '      '
      '  //Se tiver vendedor imprime'
      '  if <vMostraVendedor> = '#39'N'#39' then'
      '  begin              '
      '    mmVendedor.Visible := False;  '
      
        '    PageHeader1.Height := 60;                                   ' +
        '   '
      '  end;'
      '    '
      '  //Restante na conta for maior que zero aparece'
      '  if <vMostraRestante> = '#39'N'#39' then'
      '  begin              '
      '    mmTituloRestante.Visible := False;'
      '    mmValorRestante.Visible := False;        '
      '    Footer2.Height := 14;        '
      '  end'
      '    '
      'end;'
      '    '
      ''
      'begin'
      ''
      'end.')
    ShowProgress = False
    Left = 64
    Top = 432
    Datasets = <
      item
        DataSet = frxdbdtstPgto
        DataSetName = 'frxDBDatasetPgto'
      end
      item
        DataSet = frxDBDtsCupom
        DataSetName = 'frxDBDtsCupom'
      end
      item
        DataSet = frxDBDtsItens
        DataSetName = 'frxDBDtsItens'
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
    object ImpressaoTicketOrcamento: TfrxReportPage
      PaperWidth = 79.000000000000000000
      PaperHeight = 10000.000000000000000000
      PaperSize = 186
      LeftMargin = 1.000000000000000000
      RightMargin = 2.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 10.000000000000000000
      Duplex = dmSimplex
      EndlessHeight = True
      ResetPageNumbers = True
      object Header1: TfrxHeader
        FillType = ftBrush
        Height = 35.308758940000000000
        Top = 328.819110000000000000
        Width = 287.244280000000000000
        object Memo24: TfrxMemoView
          Align = baClient
          Width = 287.244280000000000000
          Height = 35.308758940000000000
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
          Top = 2.000699469999970000
          Width = 26.738551050000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'SEQ.')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 0.921259840000000000
          Top = 17.737541580000000000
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
          Left = 29.364705900000000000
          Top = 2.000699469999970000
          Width = 238.866180790000000000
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
          Top = 17.737541580000000000
          Width = 39.685039370078700000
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
        object Memo29: TfrxMemoView
          Left = 114.631578950000000000
          Top = 17.737541580000000000
          Width = 22.677180000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'UN.')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 139.526315790000000000
          Top = 17.737541580000000000
          Width = 55.559045350000000000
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
          Top = 17.737541580000000000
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
      end
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        Height = 73.700784960000000000
        Top = 18.897650000000000000
        Width = 287.244280000000000000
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
        Height = 32.125984250000000000
        Top = 385.512060000000000000
        Width = 287.244280000000000000
        DataSet = frxDBDtsItens
        DataSetName = 'frxDBDtsItens'
        RowCount = 0
        object Memo15: TfrxMemoView
          Left = 0.921259840000000000
          Top = 0.934006839999995000
          Width = 26.738551050000000000
          Height = 13.606299210000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_SEQUENCIAL"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 0.921259840000000000
          Top = 15.670848950000000000
          Width = 72.092911050000000000
          Height = 13.606299210000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_PRODUTO_DIGITADO"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 29.364705900000000000
          Top = 0.934006839999995000
          Width = 238.866180790000000000
          Height = 13.606299210000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDtsItens."PRD_DESCRICAO"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 73.921259840000000000
          Top = 15.670848950000000000
          Width = 39.685039370078700000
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
            '[frxDBDtsItens."ORCI_QUANTIDADE"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 114.631578950000000000
          Top = 15.670848950000000000
          Width = 26.456710000000000000
          Height = 13.606299210000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_UNIDADE"] X')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 143.305845790000000000
          Top = 15.670848950000000000
          Width = 51.779515350000000000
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
            '[frxDBDtsItens."ORCI_VALOR_UNITARIO"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 196.388276690000000000
          Top = 15.670848950000000000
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
            '[frxDBDtsItens."ORCI_VALOR_TOTAL"]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 49.133858270000000000
        Top = 117.165430000000000000
        Width = 287.244280000000000000
        object Memo6: TfrxMemoView
          Align = baClient
          Width = 287.244280000000000000
          Height = 49.133858270000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 0.921259840000000000
          Top = 16.564978700000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'NUMERO: [frxDBDtsCupom."ORC_NUMERO"]')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 0.921259840000000000
          Top = 1.517359650000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'DATA: [frxDBDtsCupom."ORC_DT_LANCAMENTO"]')
          ParentFont = False
        end
        object mmVendedor: TfrxMemoView
          Left = 0.921259840000000000
          Top = 32.746443810000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            
              'VENDEDOR: [frxDBDtsCupom."ORC_VENDEDOR"] - [frxDBDtsCupom."VDR_F' +
              'ANTASIA_APELIDO"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
      end
      object Footer1: TfrxFooter
        FillType = ftBrush
        Height = 62.362204720000000000
        Top = 442.205010000000000000
        Width = 287.244280000000000000
        object Memo23: TfrxMemoView
          Align = baClient
          Width = 287.244280000000000000
          Height = 62.362204720000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 167.279673750000000000
          Top = 2.161002629999980000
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
            '[frxDBDtsCupom."ORC_SUB_TOTAL"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 0.921259840000000000
          Top = 2.161002629999980000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haBlock
          Memo.UTF8W = (
            'SUB-TOTAL (+):')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 167.279673750000000000
          Top = 16.842494740000000000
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
            '[frxDBDtsCupom."ORC_DESCONTO_VALOR"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 0.921259840000000000
          Top = 16.842494740000000000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haBlock
          Memo.UTF8W = (
            'DESCONTO (-):')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 167.279673750000000000
          Top = 31.526705260000000000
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
            '[frxDBDtsCupom."ORC_ACRESCIMO_VALOR"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 0.921259840000000000
          Top = 31.526705260000000000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haBlock
          Memo.UTF8W = (
            'ACR'#201'SCIMO (+):')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 167.279673750000000000
          Top = 46.474073680000000000
          Width = 100.157477870000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsCupom."ORC_VALOR_TOTAL"]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 0.921259840000000000
          Top = 46.474073680000000000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haBlock
          Memo.UTF8W = (
            'VALOR TOTAL:')
          ParentFont = False
        end
      end
      object Pagamentos: TfrxMasterData
        FillType = ftBrush
        Height = 15.874015750000000000
        Top = 529.134200000000000000
        Width = 287.244280000000000000
        DataSet = frxdbdtstPgto
        DataSetName = 'frxDBDatasetPgto'
        RowCount = 0
        object Memo37: TfrxMemoView
          Left = 167.279673750000000000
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
            '[frxDBDatasetPgto."ORCP_VALOR"]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 0.921259840000000000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haBlock
          Memo.UTF8W = (
            '[frxDBDatasetPgto."ORCP_FORMA_PAGTO"]:')
          ParentFont = False
        end
      end
      object Footer2: TfrxFooter
        FillType = ftBrush
        Height = 31.748031496063000000
        Top = 566.929500000000000000
        Width = 287.244280000000000000
        object Memo51: TfrxMemoView
          Left = 167.279673750000000000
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
            '[frxDBDtsCupom."ORC_VALOR_TROCO"]')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          Left = 0.755905510000000000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'TROCO:')
          ParentFont = False
        end
        object mmTituloRestante: TfrxMemoView
          Left = 0.755905510000000000
          Top = 15.094928099999900000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'D'#201'BITO DO CLIENTE:')
          ParentFont = False
        end
        object mmValorRestante: TfrxMemoView
          Left = 167.279673750000000000
          Top = 15.094928099999900000
          Width = 100.157477870000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[vValorRestante]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 111.248608570000000000
        Top = 657.638220000000000000
        Width = 287.244280000000000000
        object Memo53: TfrxMemoView
          Left = 0.755905510000000000
          Top = 0.755905510000048000
          Width = 266.456690470000000000
          Height = 106.166634210000000000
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
            '*** SEM VALOR FISCAL ***'
            ''
            '.')
          ParentFont = False
        end
      end
      object ColumnHeader1: TfrxColumnHeader
        FillType = ftBrush
        Height = 77.781777270000000000
        Top = 188.976500000000000000
        Width = 287.244280000000000000
        object mmCliente: TfrxMemoView
          Left = 0.921259840000000000
          Top = 0.619665709999992000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            
              'CLIENTE: [frxDBDtsCupom."ORC_CLIENTE"] - [frxDBDtsCupom."CLI_RSO' +
              'CIAL_NOME"]')
          ParentFont = False
        end
        object mmEndereco: TfrxMemoView
          Left = 0.921259840000000000
          Top = 30.823666230000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDtsCupom."CLI_ENDERECO"] [frxDBDtsCupom."CLI_NUMERO"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object mmEndBaiCid: TfrxMemoView
          Left = 0.921259840000000000
          Top = 45.613139920000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDtsCupom."CLI_BAIRRO"] - [frxDBDtsCupom."CID_NOME"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end
            item
            end
            item
            end>
        end
        object mmEstCepTel: TfrxMemoView
          Left = 0.921259840000000000
          Top = 60.455245180000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            
              '[frxDBDtsCupom."EST_SIGLA"] - [frxDBDtsCupom."CLI_CEP"] - TEL: [' +
              'frxDBDtsCupom."CLI_TELEFONE"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end
            item
            end
            item
            end>
        end
        object mmDocumentacao: TfrxMemoView
          Left = 0.952380950000000000
          Top = 15.737785710000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            
              'CNPJ/CPF: [frxDBDtsCupom."CLI_CNPJ_CPF"]   I.E/C.I: [frxDBDtsCup' +
              'om."CLI_IE_RG"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
      end
    end
  end
  object frxDBDtsCupom: TfrxDBDataset
    UserName = 'frxDBDtsCupom'
    CloseDataSource = False
    FieldAliases.Strings = (
      'ORC_EMPRESA=ORC_EMPRESA'
      'ORC_ID=ORC_ID'
      'ORC_NR_ITENS=ORC_NR_ITENS'
      'ORC_STATUS=ORC_STATUS'
      'ORC_DESCONTO_VALOR=ORC_DESCONTO_VALOR'
      'ORC_INDICADOR_DESCONTO=ORC_INDICADOR_DESCONTO'
      'ORC_ACRESCIMO_VALOR=ORC_ACRESCIMO_VALOR'
      'ORC_INDICADOR_ACRESCIMO=ORC_INDICADOR_ACRESCIMO'
      'ORC_VALOR_PARCELADO=ORC_VALOR_PARCELADO'
      'ORC_NR_PARCELAS=ORC_NR_PARCELAS'
      'ORC_VALOR_PARCELA=ORC_VALOR_PARCELA'
      'ORC_OBSERVACAO=ORC_OBSERVACAO'
      'ORC_SUB_TOTAL=ORC_SUB_TOTAL'
      'ORC_VENDEDOR=ORC_VENDEDOR'
      'ORC_DT_EMISSAO=ORC_DT_EMISSAO'
      'ORC_DT_LANCAMENTO=ORC_DT_LANCAMENTO'
      'ORC_VALOR_TOTAL=ORC_VALOR_TOTAL'
      'ORC_VALOR_TROCO=ORC_VALOR_TROCO'
      'ORC_VALOR_PAGO=ORC_VALOR_PAGO'
      'ORC_USUARIO=ORC_USUARIO'
      'ORC_CLIENTE=ORC_CLIENTE'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'CLI_FANTASIA_APELIDO=CLI_FANTASIA_APELIDO'
      'CLI_ENDERECO=CLI_ENDERECO'
      'CLI_NUMERO=CLI_NUMERO'
      'CLI_BAIRRO=CLI_BAIRRO'
      'CLI_CEP=CLI_CEP'
      'CID_NOME=CID_NOME'
      'EST_SIGLA=EST_SIGLA'
      'CLI_TELEFONE=CLI_TELEFONE'
      'ORC_NUMERO=ORC_NUMERO'
      'CLI_TIPO_PESSOA=CLI_TIPO_PESSOA'
      'CLI_CNPJ_CPF=CLI_CNPJ_CPF'
      'CLI_IE_RG=CLI_IE_RG'
      'VDR_FANTASIA_APELIDO=VDR_FANTASIA_APELIDO'
      'ORC_CLIENTE_AVULSO=ORC_CLIENTE_AVULSO'
      'ORC_CLIENTE_NOME=ORC_CLIENTE_NOME'
      'ORC_CLIENTE_ENDERECO=ORC_CLIENTE_ENDERECO'
      'ORC_CLIENTE_BAIRRO=ORC_CLIENTE_BAIRRO'
      'ORC_CLIENTE_CIDADE=ORC_CLIENTE_CIDADE'
      'ORC_CLIENTE_CEP=ORC_CLIENTE_CEP'
      'ORC_CLIENTE_ESTADO=ORC_CLIENTE_ESTADO'
      'ORC_CLIENTE_TEL=ORC_CLIENTE_TEL'
      'ORC_CLIENTE_IE_CI=ORC_CLIENTE_IE_CI'
      'ORC_CLIENTE_CNPJ_CPF=ORC_CLIENTE_CNPJ_CPF')
    DataSet = fdqryIMP_ORCAMENTO
    BCDToCurrency = False
    Left = 172
    Top = 432
  end
  object frxDBDtsItens: TfrxDBDataset
    UserName = 'frxDBDtsItens'
    CloseDataSource = False
    FieldAliases.Strings = (
      'ORCI_EMPRESA=ORCI_EMPRESA'
      'ORCI_STATUS=ORCI_STATUS'
      'ORCI_ORCAMENTO=ORCI_ORCAMENTO'
      'ORCI_PRODUTO=ORCI_PRODUTO'
      'ORCI_PRODUTO_DIGITADO=ORCI_PRODUTO_DIGITADO'
      'ORCI_OBS_ITEM=ORCI_OBS_ITEM'
      'ORCI_UNIDADE=ORCI_UNIDADE'
      'ORCI_VALOR_UNITARIO=ORCI_VALOR_UNITARIO'
      'ORCI_VALOR_ACRESCIMO=ORCI_VALOR_ACRESCIMO'
      'ORCI_ACRESCIMO_RATEADO=ORCI_ACRESCIMO_RATEADO'
      'ORCI_VALOR_DESCONTO=ORCI_VALOR_DESCONTO'
      'ORCI_DESCONTO_RATEADO=ORCI_DESCONTO_RATEADO'
      'ORCI_QUANTIDADE=ORCI_QUANTIDADE'
      'ORCI_SUB_TOTAL=ORCI_SUB_TOTAL'
      'ORCI_VALOR_TOTAL=ORCI_VALOR_TOTAL'
      'PRD_DESCRICAO=PRD_DESCRICAO'
      'ORCI_SEQUENCIAL=ORCI_SEQUENCIAL')
    DataSet = fdqryIMP_ORCAMENTO_ITEM_FAST
    BCDToCurrency = False
    Left = 270
    Top = 432
  end
  object fdqryTB_NOTA_SERIE_D: TFDQuery
    OnCalcFields = fdqryTB_NOTA_SERIE_DCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_consumidor.nfc_empresa,'
      '    tb_nota_fiscal_consumidor.nfc_id,'
      '    tb_nota_fiscal_consumidor.nfc_dt_venda,'
      '    tb_nota_fiscal_consumidor.nfc_sub_total,'
      '    tb_nota_fiscal_consumidor.nfc_valor_total,'
      '    tb_nota_fiscal_consumidor.nfc_valor_desconto,'
      '    tb_nota_fiscal_consumidor.nfc_situacao'
      'from tb_nota_fiscal_consumidor'
      'where '
      '   ('
      '      (tb_nota_fiscal_consumidor.nfc_empresa = :nfc_empresa)'
      '   and '
      '      (tb_nota_fiscal_consumidor.nfc_id = :nfc_id)'
      '   and '
      '      (tb_nota_fiscal_consumidor.nfc_dt_venda = :nfc_data)'
      '   )')
    Left = 567
    Top = 384
    ParamData = <
      item
        Name = 'NFC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFC_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'NFC_DATA'
        ParamType = ptInput
      end>
    object fdqryTB_NOTA_SERIE_DNFC_EMPRESA: TIntegerField
      FieldName = 'NFC_EMPRESA'
      Origin = 'NFC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_SERIE_DNFC_ID: TIntegerField
      FieldName = 'NFC_ID'
      Origin = 'NFC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_SERIE_DNFC_DT_VENDA: TDateField
      FieldName = 'NFC_DT_VENDA'
      Origin = 'NFC_DT_VENDA'
    end
    object fdqryTB_NOTA_SERIE_DNFC_SUB_TOTAL: TBCDField
      FieldName = 'NFC_SUB_TOTAL'
      Origin = 'NFC_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERIE_DNFC_VALOR_TOTAL: TBCDField
      FieldName = 'NFC_VALOR_TOTAL'
      Origin = 'NFC_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERIE_DNFC_VALOR_DESCONTO: TBCDField
      FieldName = 'NFC_VALOR_DESCONTO'
      Origin = 'NFC_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERIE_DNFC_SITUACAO: TStringField
      FieldName = 'NFC_SITUACAO'
      Origin = 'NFC_SITUACAO'
      Size = 1
    end
    object fdqryTB_NOTA_SERIE_DFC_VALOR_TOTAL: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_TOTAL'
    end
    object fdqryTB_NOTA_SERIE_DFC_SUB_TOTAL: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_SUB_TOTAL'
    end
    object fdqryTB_NOTA_SERIE_DFC_VALOR_DESCONTO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_DESCONTO'
    end
  end
  object dsTB_NOTA_SERIE_D: TDataSource
    DataSet = fdqryTB_NOTA_SERIE_D
    Left = 567
    Top = 440
  end
  object dsTB_NOTA_SERIE_D_ITEM: TDataSource
    DataSet = fdqryTB_NOTA_SERIE_D_ITEM
    Left = 768
    Top = 449
  end
  object fdqryTB_NOTA_SERIE_D_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_consumidor_item.nfci_empresa,'
      '    tb_nota_fiscal_consumidor_item.nfci_numero_nota,'
      '    tb_nota_fiscal_consumidor_item.nfci_sequencia,'
      '    tb_nota_fiscal_consumidor_item.nfci_produto,'
      '    tb_nota_fiscal_consumidor_item.nfci_unidade,'
      '    tb_nota_fiscal_consumidor_item.nfci_quantidade,'
      '    tb_nota_fiscal_consumidor_item.nfci_valor_unitario,'
      '    tb_nota_fiscal_consumidor_item.nfci_valor_total,'
      '    tb_nota_fiscal_consumidor_item.nfci_valor_desconto,'
      '    tb_nota_fiscal_consumidor_item.nfci_situacao,'
      '    tb_nota_fiscal_consumidor_item.nfci_sub_total,'
      '    tb_nota_fiscal_consumidor_item.nfci_tributacao,'
      '    tb_nota_fiscal_consumidor_item.nfci_aliquota,'
      '    tb_nota_fiscal_consumidor_item.nfci_icms_valor'
      'from tb_nota_fiscal_consumidor_item'
      'where '
      '   ('
      
        '      (tb_nota_fiscal_consumidor_item.nfci_empresa = :nfci_empre' +
        'sa)'
      '   and '
      
        '      (tb_nota_fiscal_consumidor_item.nfci_numero_nota = :nfci_i' +
        'd)'
      '   )')
    Left = 768
    Top = 393
    ParamData = <
      item
        Name = 'NFCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFCI_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_NOTA_SERIE_D_ITEMNFCI_EMPRESA: TIntegerField
      FieldName = 'NFCI_EMPRESA'
      Origin = 'NFCI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_SERIE_D_ITEMNFCI_NUMERO_NOTA: TIntegerField
      FieldName = 'NFCI_NUMERO_NOTA'
      Origin = 'NFCI_NUMERO_NOTA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_SERIE_D_ITEMNFCI_SEQUENCIA: TIntegerField
      FieldName = 'NFCI_SEQUENCIA'
      Origin = 'NFCI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_SERIE_D_ITEMNFCI_PRODUTO: TIntegerField
      FieldName = 'NFCI_PRODUTO'
      Origin = 'NFCI_PRODUTO'
      Required = True
    end
    object fdqryTB_NOTA_SERIE_D_ITEMNFCI_UNIDADE: TStringField
      FieldName = 'NFCI_UNIDADE'
      Origin = 'NFCI_UNIDADE'
      Size = 2
    end
    object fdqryTB_NOTA_SERIE_D_ITEMNFCI_QUANTIDADE: TBCDField
      FieldName = 'NFCI_QUANTIDADE'
      Origin = 'NFCI_QUANTIDADE'
      Precision = 18
      Size = 3
    end
    object fdqryTB_NOTA_SERIE_D_ITEMNFCI_VALOR_UNITARIO: TBCDField
      FieldName = 'NFCI_VALOR_UNITARIO'
      Origin = 'NFCI_VALOR_UNITARIO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERIE_D_ITEMNFCI_VALOR_TOTAL: TBCDField
      FieldName = 'NFCI_VALOR_TOTAL'
      Origin = 'NFCI_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERIE_D_ITEMNFCI_VALOR_DESCONTO: TBCDField
      FieldName = 'NFCI_VALOR_DESCONTO'
      Origin = 'NFCI_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERIE_D_ITEMNFCI_SITUACAO: TStringField
      FieldName = 'NFCI_SITUACAO'
      Origin = 'NFCI_SITUACAO'
      Size = 1
    end
    object fdqryTB_NOTA_SERIE_D_ITEMNFCI_SUB_TOTAL: TBCDField
      FieldName = 'NFCI_SUB_TOTAL'
      Origin = 'NFCI_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERIE_D_ITEMNFCI_TRIBUTACAO: TStringField
      FieldName = 'NFCI_TRIBUTACAO'
      Origin = 'NFCI_TRIBUTACAO'
      Size = 5
    end
    object fdqryTB_NOTA_SERIE_D_ITEMNFCI_ALIQUOTA: TBCDField
      FieldName = 'NFCI_ALIQUOTA'
      Origin = 'NFCI_ALIQUOTA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERIE_D_ITEMNFCI_ICMS_VALOR: TBCDField
      FieldName = 'NFCI_ICMS_VALOR'
      Origin = 'NFCI_ICMS_VALOR'
      Precision = 18
      Size = 2
    end
  end
  object fdqryPESQUISA_SERIE_D_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_consumidor_item.nfci_empresa,'
      '    tb_nota_fiscal_consumidor_item.nfci_numero_nota,'
      '    tb_nota_fiscal_consumidor_item.nfci_sequencia,'
      '    tb_nota_fiscal_consumidor_item.nfci_situacao'
      'from tb_nota_fiscal_consumidor_item'
      'where '
      '   ('
      
        '      (tb_nota_fiscal_consumidor_item.nfci_empresa = :ncfi_empre' +
        'sa)'
      '   and '
      
        '      (tb_nota_fiscal_consumidor_item.nfci_numero_nota = :nfci_i' +
        'd)'
      '   and '
      
        '      (tb_nota_fiscal_consumidor_item.nfci_sequencia = :nfci_seq' +
        'uencia)'
      '   )')
    Left = 968
    Top = 392
    ParamData = <
      item
        Name = 'NCFI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFCI_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'NFCI_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPESQUISA_SERIE_D_ITEMNFCI_EMPRESA: TIntegerField
      FieldName = 'NFCI_EMPRESA'
      Origin = 'NFCI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_SERIE_D_ITEMNFCI_NUMERO_NOTA: TIntegerField
      FieldName = 'NFCI_NUMERO_NOTA'
      Origin = 'NFCI_NUMERO_NOTA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_SERIE_D_ITEMNFCI_SEQUENCIA: TIntegerField
      FieldName = 'NFCI_SEQUENCIA'
      Origin = 'NFCI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_SERIE_D_ITEMNFCI_SITUACAO: TStringField
      FieldName = 'NFCI_SITUACAO'
      Origin = 'NFCI_SITUACAO'
      Size = 1
    end
  end
  object fdqryIMP_ORCAMENTO_ITEM_FAST: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_orcamento_item.orci_empresa,'
      '    tb_orcamento_item.orci_status,'
      '    tb_orcamento_item.orci_orcamento,'
      
        '    lpad(tb_orcamento_item.orci_sequencial, 3, '#39'0'#39') as orci_sequ' +
        'encial,'
      '    tb_orcamento_item.orci_produto,'
      '    tb_orcamento_item.orci_produto_digitado,'
      '    tb_orcamento_item.orci_obs_item,'
      '    tb_orcamento_item.orci_unidade,    '
      '    tb_orcamento_item.orci_valor_unitario,'
      '    tb_orcamento_item.orci_valor_unitario_produto,'
      '    tb_orcamento_item.orci_valor_acrescimo,'
      '    tb_orcamento_item.orci_acrescimo_rateado,'
      '    tb_orcamento_item.orci_valor_desconto,'
      '    tb_orcamento_item.orci_desconto_rateado,'
      '    tb_orcamento_item.orci_quantidade,'
      '    tb_orcamento_item.orci_sub_total,'
      '    tb_orcamento_item.orci_valor_total,'
      '    tb_produto.prd_descricao'
      'from tb_orcamento_item'
      
        '   left outer join tb_produto on (tb_orcamento_item.orci_empresa' +
        ' = tb_produto.prd_empresa) and (tb_orcamento_item.orci_produto =' +
        ' tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_orcamento_item.orci_empresa = :orci_empresa)'
      '   and '
      '      (tb_orcamento_item.orci_orcamento = :orci_orcamento)'
      '   )'
      'order by tb_produto.prd_descricao')
    Left = 409
    Top = 431
    ParamData = <
      item
        Name = 'ORCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORCI_ORCAMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMP_ORCAMENTO_ITEM_FASTORCI_EMPRESA: TIntegerField
      FieldName = 'ORCI_EMPRESA'
      Origin = 'ORCI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_ORCAMENTO_ITEM_FASTORCI_STATUS: TStringField
      FieldName = 'ORCI_STATUS'
      Origin = 'ORCI_STATUS'
      Size = 1
    end
    object fdqryIMP_ORCAMENTO_ITEM_FASTORCI_ORCAMENTO: TIntegerField
      FieldName = 'ORCI_ORCAMENTO'
      Origin = 'ORCI_ORCAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_ORCAMENTO_ITEM_FASTORCI_PRODUTO: TIntegerField
      FieldName = 'ORCI_PRODUTO'
      Origin = 'ORCI_PRODUTO'
    end
    object fdqryIMP_ORCAMENTO_ITEM_FASTORCI_PRODUTO_DIGITADO: TStringField
      FieldName = 'ORCI_PRODUTO_DIGITADO'
      Origin = 'ORCI_PRODUTO_DIGITADO'
    end
    object fdqryIMP_ORCAMENTO_ITEM_FASTORCI_OBS_ITEM: TStringField
      FieldName = 'ORCI_OBS_ITEM'
      Origin = 'ORCI_OBS_ITEM'
      Size = 100
    end
    object fdqryIMP_ORCAMENTO_ITEM_FASTORCI_UNIDADE: TStringField
      FieldName = 'ORCI_UNIDADE'
      Origin = 'ORCI_UNIDADE'
      Size = 3
    end
    object fdqryIMP_ORCAMENTO_ITEM_FASTORCI_VALOR_UNITARIO: TBCDField
      FieldName = 'ORCI_VALOR_UNITARIO'
      Origin = 'ORCI_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryIMP_ORCAMENTO_ITEM_FASTORCI_VALOR_ACRESCIMO: TBCDField
      FieldName = 'ORCI_VALOR_ACRESCIMO'
      Origin = 'ORCI_VALOR_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_ORCAMENTO_ITEM_FASTORCI_ACRESCIMO_RATEADO: TBCDField
      FieldName = 'ORCI_ACRESCIMO_RATEADO'
      Origin = 'ORCI_ACRESCIMO_RATEADO'
      Precision = 18
    end
    object fdqryIMP_ORCAMENTO_ITEM_FASTORCI_VALOR_DESCONTO: TBCDField
      FieldName = 'ORCI_VALOR_DESCONTO'
      Origin = 'ORCI_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_ORCAMENTO_ITEM_FASTORCI_DESCONTO_RATEADO: TBCDField
      FieldName = 'ORCI_DESCONTO_RATEADO'
      Origin = 'ORCI_DESCONTO_RATEADO'
      Precision = 18
    end
    object fdqryIMP_ORCAMENTO_ITEM_FASTORCI_QUANTIDADE: TFMTBCDField
      FieldName = 'ORCI_QUANTIDADE'
      Origin = 'ORCI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryIMP_ORCAMENTO_ITEM_FASTORCI_SUB_TOTAL: TBCDField
      FieldName = 'ORCI_SUB_TOTAL'
      Origin = 'ORCI_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_ORCAMENTO_ITEM_FASTORCI_VALOR_TOTAL: TBCDField
      FieldName = 'ORCI_VALOR_TOTAL'
      Origin = 'ORCI_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_ORCAMENTO_ITEM_FASTPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMP_ORCAMENTO_ITEM_FASTORCI_SEQUENCIAL: TStringField
      Alignment = taRightJustify
      AutoGenerateValue = arDefault
      FieldName = 'ORCI_SEQUENCIAL'
      Origin = 'ORCI_SEQUENCIAL'
      ProviderFlags = [pfInKey]
      ReadOnly = True
      Size = 3
    end
  end
  object frxdbdtstPgto: TfrxDBDataset
    UserName = 'frxDBDatasetPgto'
    CloseDataSource = False
    FieldAliases.Strings = (
      'ORCP_EMPRESA=ORCP_EMPRESA'
      'ORCP_ORCAMENTO=ORCP_ORCAMENTO'
      'ORCP_VALOR=ORCP_VALOR'
      'ORCP_FORMA_PAGTO=ORCP_FORMA_PAGTO')
    DataSet = fdqryIMP_FORMA_PGTO
    BCDToCurrency = False
    Left = 172
    Top = 488
  end
  object frxdbdtstParcelas: TfrxDBDataset
    UserName = 'frxDBDatasetParcelas'
    CloseDataSource = False
    FieldAliases.Strings = (
      'REC_ID=REC_ID'
      'REC_EMPRESA=REC_EMPRESA'
      'REC_STATUS=REC_STATUS'
      'REC_CLIENTE=REC_CLIENTE'
      'REC_DT_VENCIMENTO=REC_DT_VENCIMENTO'
      'REC_ORIGEM=REC_ORIGEM'
      'REC_ID_ORIGEM=REC_ID_ORIGEM'
      'REC_DOCUMENTO=REC_DOCUMENTO'
      'VALOR_DOCUMENTO=VALOR_DOCUMENTO'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'CLI_ENDERECO=CLI_ENDERECO'
      'CLI_NUMERO=CLI_NUMERO'
      'CLI_BAIRRO=CLI_BAIRRO'
      'CLI_CEP=CLI_CEP'
      'CLI_TELEFONE=CLI_TELEFONE'
      'CID_NOME=CID_NOME'
      'EST_SIGLA=EST_SIGLA')
    DataSet = fdqryIMP_PROMISSORIAS_FAST
    BCDToCurrency = False
    Left = 270
    Top = 488
  end
  object frxPromissorias: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Daruma DR800'
    PrintOptions.PrintMode = pmSplit
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42425.726429004600000000
    ReportOptions.LastChange = 42678.360028194450000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'begin'
      ''
      'end.')
    Left = 64
    Top = 482
    Datasets = <
      item
        DataSet = frxdbdtstParcelas
        DataSetName = 'frxDBDatasetParcelas'
      end
      item
        DataSet = frxDBDtsCupom
        DataSetName = 'frxDBDtsCupom'
      end>
    Variables = <
      item
        Name = ' Variaveis Externas'
        Value = Null
      end
      item
        Name = 'vNomeEmpresa'
        Value = Null
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object ImpressaoTicketOrcamentoPromissoras: TfrxReportPage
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
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 364.378543960000000000
        Top = 18.897650000000000000
        Width = 275.905690000000000000
        DataSet = frxdbdtstParcelas
        DataSetName = 'frxDBDatasetParcelas'
        RowCount = 0
        StartNewPage = True
        object Memo14: TfrxMemoView
          Top = 218.102350000000000000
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
          Top = 191.000000000000000000
          Width = 270.236220470000000000
          Height = 28.818800000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '          RECONHECO A DIVIDA REPRESENTADA '
            'PELA VENDA DE NUMERO')
          ParentFont = False
          Formats = <
            item
            end
            item
            end
            item
            end>
        end
        object Memo3: TfrxMemoView
          Top = 0.154981580000001000
          Width = 270.236220472441000000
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
          Top = 1.359681580000000000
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
          Top = 20.464944740000000000
          Width = 270.236220470000000000
          Height = 16.170751580000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'NUMERO: [frxDBDtsCupom."ORC_NUMERO"]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Top = 37.254418420000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDtsCupom."ORC_DT_LANCAMENTO"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Top = 51.991260530000000000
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
          Top = 78.412313160000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            
              'CLIENTE: [frxDBDatasetParcelas."REC_CLIENTE"] - [frxDBDtsCupom."' +
              'CLI_RSOCIAL_NOME"]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Top = 93.616313680000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDtsCupom."CLI_ENDERECO"] [frxDBDtsCupom."CLI_NUMERO"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo10: TfrxMemoView
          Top = 108.405787370000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDtsCupom."CLI_BAIRRO"] - [frxDBDtsCupom."CID_NOME"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end
            item
            end
            item
            end>
        end
        object Memo11: TfrxMemoView
          Top = 123.247892630000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            
              '[frxDBDtsCupom."EST_SIGLA"] - [frxDBDtsCupom."CLI_CEP"] - TEL: [' +
              'frxDBDtsCupom."CLI_TELEFONE"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end
            item
            end
            item
            end>
        end
        object Memo12: TfrxMemoView
          Top = 138.464944740000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'CNPJ/CPF: [frxDBDtsCupom."CLI_CNPJ_CPF"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Top = 153.991260530000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'I.E./C.I.: [frxDBDtsCupom."CLI_IE_RG"]')
          ParentFont = False
        end
        object frxDBDatasetParcelasREC_DOCUMENTO: TfrxMemoView
          Left = 137.732200470000000000
          Top = 202.997086840000000000
          Width = 128.504020000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstParcelas
          DataSetName = 'frxDBDatasetParcelas'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetParcelas."REC_DOCUMENTO"]')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          Top = 277.102350000000000000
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
          Left = 142.732200470000000000
          Top = 216.576034210000000000
          Width = 128.504020000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstParcelas
          DataSetName = 'frxDBDatasetParcelas'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetParcelas."REC_DT_VENCIMENTO"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Top = 232.260244740000000000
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
          Left = 125.890095210000000000
          Top = 230.733928950000000000
          Width = 128.504020000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstParcelas
          DataSetName = 'frxDBDatasetParcelas'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'R$[frxDBDatasetParcelas."VALOR_DOCUMENTO"].')
          ParentFont = False
        end
      end
    end
  end
  object fdqryIMP_PROMISSORIAS_FAST: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_id,'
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
      '    tb_recebimento.rec_id_origem'
      'from tb_recebimento'
      ' '
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_id = :rec_id)'
      '   and'
      '      (tb_recebimento.rec_sistema = '#39'N'#39')'
      '   and '
      '      (tb_recebimento.rec_status = '#39'AB'#39')'
      '   )'
      'order by tb_recebimento.rec_id')
    Left = 411
    Top = 487
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REC_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMP_PROMISSORIAS_FASTREC_ID: TIntegerField
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_PROMISSORIAS_FASTREC_EMPRESA: TIntegerField
      FieldName = 'REC_EMPRESA'
      Origin = 'REC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_PROMISSORIAS_FASTREC_STATUS: TStringField
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      Size = 2
    end
    object fdqryIMP_PROMISSORIAS_FASTREC_CLIENTE: TIntegerField
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
    end
    object fdqryIMP_PROMISSORIAS_FASTREC_DT_VENCIMENTO: TDateField
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object fdqryIMP_PROMISSORIAS_FASTREC_DT_EMISSAO: TDateField
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
    end
    object fdqryIMP_PROMISSORIAS_FASTREC_DOCUMENTO: TStringField
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqryIMP_PROMISSORIAS_FASTVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryIMP_PROMISSORIAS_FASTVALOR_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_ABERTO'
      Origin = 'VALOR_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryIMP_PROMISSORIAS_FASTREC_VALOR: TBCDField
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_PROMISSORIAS_FASTREC_VALOR_DESCONTO: TBCDField
      FieldName = 'REC_VALOR_DESCONTO'
      Origin = 'REC_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_PROMISSORIAS_FASTREC_BOLETO: TStringField
      FieldName = 'REC_BOLETO'
      Origin = 'REC_BOLETO'
      Size = 1
    end
    object fdqryIMP_PROMISSORIAS_FASTREC_ORIGEM: TStringField
      FieldName = 'REC_ORIGEM'
      Origin = 'REC_ORIGEM'
      Required = True
      Size = 30
    end
    object fdqryIMP_PROMISSORIAS_FASTREC_ID_ORIGEM: TIntegerField
      FieldName = 'REC_ID_ORIGEM'
      Origin = 'REC_ID_ORIGEM'
    end
  end
  object frxSangriaSuprimento: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Daruma DR800'
    PrintOptions.PrintMode = pmSplit
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42425.726429004600000000
    ReportOptions.LastChange = 42543.689697650470000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 64
    Top = 536
    Datasets = <>
    Variables = <
      item
        Name = ' Variaveis Externas'
        Value = Null
      end
      item
        Name = 'vTitulo'
        Value = ''
      end
      item
        Name = 'vCaixa'
        Value = ''
      end
      item
        Name = 'vUsuario'
        Value = ''
      end
      item
        Name = 'vEspecie'
        Value = ''
      end
      item
        Name = 'vValor'
        Value = ''
      end
      item
        Name = 'vDestino'
        Value = ''
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object ImpressaoTicketSangriaSuprimento: TfrxReportPage
      PaperWidth = 77.000000000000000000
      PaperHeight = 4161.000000000000000000
      PaperSize = 186
      LeftMargin = 1.000000000000000000
      RightMargin = 2.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 10.000000000000000000
      Bin = 257
      BinOtherPages = 257
      EndlessHeight = True
      ResetPageNumbers = True
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        Height = 249.343822250000000000
        Top = 18.897650000000000000
        Width = 279.685220000000000000
        object Memo6: TfrxMemoView
          Top = 71.428571430000000000
          Width = 287.244280000000000000
          Height = 5.295838020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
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
            '[vTitulo]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Left = 0.921259840000000000
          Top = 43.016122990000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'CAIXA: [vCaixa]')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 0.921259840000000000
          Top = 27.968503940000010000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'DATA: [Date] [Time]')
          ParentFont = False
        end
        object mmVendedor: TfrxMemoView
          Left = 0.921259840000000000
          Top = 59.197588100000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'USUARIO: [vUsuario]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 0.921259840000000000
          Top = 98.911873810000000000
          Width = 169.565700100000000000
          Height = 13.606299210000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vEspecie]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 170.529394760000000000
          Top = 98.911873810000000000
          Width = 99.848555550000000000
          Height = 13.606299210000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[vValor]')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          Left = 0.921259840000000000
          Top = 110.816635710000000000
          Width = 287.244280000000000000
          Height = 5.295838020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = -0.078740159999999950
          Top = 116.864254760000000000
          Width = 270.236220470000000000
          Height = 52.913420000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vDestino]')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          Left = -0.047619050000000000
          Top = 170.864254760000000000
          Width = 270.236220470000000000
          Height = 77.232838569999990000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            ''
            ''
            'Ass.: ________________________________________'
            ''
            ''
            '.')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 0.921259840000000000
          Top = 79.197588100000000000
          Width = 169.565700100000000000
          Height = 13.606299210000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'TIPO MOEDA')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 170.529394760000000000
          Top = 79.197588100000000000
          Width = 99.848555550000000000
          Height = 13.606299210000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'VALOR (R$)')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Top = 89.626159520000000000
          Width = 287.244280000000000000
          Height = 5.295838020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
      end
    end
  end
  object frxdbdtstPromissorias: TfrxDBDataset
    UserName = 'frxDBDatasetPromissorias'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PRO_EMPRESA=PRO_EMPRESA'
      'PRO_EMPRESA_DADOS=PRO_EMPRESA_DADOS'
      'PRO_EMPRESA_CNPJ=PRO_EMPRESA_CNPJ'
      'PRO_EMPRESA_RAZAO=PRO_EMPRESA_RAZAO'
      'PRO_ORDEM=PRO_ORDEM'
      'PRO_DOCUMENTO=PRO_DOCUMENTO'
      'PRO_NUMERO_VENDA=PRO_NUMERO_VENDA'
      'PRO_DT_EMISSAO=PRO_DT_EMISSAO'
      'PRO_DT_VENCIMENTO=PRO_DT_VENCIMENTO'
      'PRO_VALOR=PRO_VALOR'
      'PRO_EXTENSO=PRO_EXTENSO'
      'PRO_SACADO=PRO_SACADO'
      'PRO_CNPJ_CPF_SACADO=PRO_CNPJ_CPF_SACADO'
      'PRO_END_SACADO=PRO_END_SACADO'
      'PRO_BAI_SACADO=PRO_BAI_SACADO'
      'PRO_CID_SACADO=PRO_CID_SACADO'
      'PRO_EST_SACADO=PRO_EST_SACADO'
      'PRO_CEP_SACADO=PRO_CEP_SACADO'
      'PRO_TEL_SACADO=PRO_TEL_SACADO'
      'PRO_VENDEDOR=PRO_VENDEDOR')
    DataSet = fdmPromissorias
    BCDToCurrency = False
    Left = 278
    Top = 536
  end
  object frxImprimir_Promissoria: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 42711.635309930550000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      ''
      'begin'
      ''
      'end.')
    ShowProgress = False
    Left = 64
    Top = 586
    Datasets = <
      item
        DataSet = frxdbdtstPromissorias
        DataSetName = 'frxDBDatasetPromissorias'
      end>
    Variables = <
      item
        Name = ' Variav'#233'is Externas'
        Value = Null
      end
      item
        Name = 'vEmpresa'
        Value = Null
      end
      item
        Name = 'vDadosEmpresa'
        Value = Null
      end
      item
        Name = 'vRazaoSocial'
        Value = Null
      end
      item
        Name = 'vCNPJ'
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
        Fill.BackColor = clBlack
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = clBlack
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = 52479
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelPromissorias: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      Orientation = poLandscape
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 256
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      Duplex = dmSimplex
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 542.362204720000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstPromissorias
        DataSetName = 'frxDBDatasetPromissorias'
        RowCount = 0
        object Memo2: TfrxMemoView
          Left = 1.000000000000000000
          Top = 3.039269999999998000
          Width = 451.653660470000000000
          Height = 26.456710000000000000
          DataField = 'PRO_EMPRESA'
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_EMPRESA"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmDadosEmpresa: TfrxMemoView
          Left = 1.000000000000000000
          Top = 29.544682410000000000
          Width = 451.653660470000000000
          Height = 45.354360000000000000
          DataField = 'PRO_EMPRESA_DADOS'
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_EMPRESA_DADOS"]')
          ParentFont = False
        end
        object frxDBDatasetPromissoriasREC_DT_VENCIMENTO: TfrxMemoView
          Left = 520.000000000000000000
          Top = 3.039269999999998000
          Width = 177.637910000000000000
          Height = 34.015770000000000000
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -27
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_DT_VENCIMENTO"]')
          ParentFont = False
        end
        object frxDBDatasetPromissoriasVALOR_DOCUMENTO: TfrxMemoView
          Left = 520.000000000000000000
          Top = 40.883294380000000000
          Width = 177.637910000000000000
          Height = 34.015748030000000000
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -27
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'R$[frxDBDatasetPromissorias."PRO_VALOR"]')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          Top = 72.119512410000000000
          Width = 718.110700000000000000
          Height = 3.779530000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -27
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object frxDBDatasetPromissoriasREC_DOCUMENTO: TfrxMemoView
          Left = 1.000000000000000000
          Top = 79.102350000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Documento:')
          ParentFont = False
        end
        object frxDBDatasetPromissoriasREC_DOCUMENTO1: TfrxMemoView
          Left = 77.000000000000000000
          Top = 79.102350000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          DataField = 'PRO_DOCUMENTO'
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_DOCUMENTO"]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 293.157700000000000000
          Top = 78.779530000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Venda:')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 339.480520000000000000
          Top = 78.779530000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          DataField = 'PRO_NUMERO_VENDA'
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_NUMERO_VENDA"]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 561.000000000000000000
          Top = 79.102350000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Emiss'#227'o:')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 621.000000000000000000
          Top = 79.102350000000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          DataField = 'PRO_DT_EMISSAO'
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_DT_EMISSAO"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 57.000000000000000000
          Top = 130.102350000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'No dia')
          ParentFont = False
        end
        object frxDBDatasetPromissoriasPRO_DT_VENCIMENTO: TfrxMemoView
          Left = 102.000000000000000000
          Top = 130.102350000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_DT_VENCIMENTO"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 178.000000000000000000
          Top = 130.102350000000000000
          Width = 468.661720000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            
              'pagarei por esta '#250'nica via de NOTA PROMISS'#211'RIA emitida por compu' +
              'tador a')
          ParentFont = False
        end
        object vRazaoSocial: TfrxMemoView
          Left = 19.000000000000000000
          Top = 151.102350000000000000
          Width = 680.315075350000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_EMPRESA_RAZAO"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo9: TfrxMemoView
          Left = 19.000000000000000000
          Top = 189.102350000000000000
          Width = 680.315075350000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'ou a sua ordem, a quantia de')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo10: TfrxMemoView
          Left = 19.000000000000000000
          Top = 208.102350000000000000
          Width = 680.315075350000000000
          Height = 37.795275590000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_EXTENSO"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo11: TfrxMemoView
          Left = 1.000000000000000000
          Top = 287.102350000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Sacado:')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 1.000000000000000000
          Top = 306.102350000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Cnpj/Cpf:')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 1.000000000000000000
          Top = 325.102350000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Endere'#231'o:')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 1.000000000000000000
          Top = 344.102350000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Cidade:')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 1.000000000000000000
          Top = 363.102350000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Telefone:')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 1.000000000000000000
          Top = 382.102350000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vendedor:')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 22.000000000000000000
          Top = 463.102350000000000000
          Width = 166.299320000000000000
          Height = 35.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '_____/_____/__________'
            'Data do Aceite')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo18: TfrxMemoView
          Left = 191.000000000000000000
          Top = 463.102350000000000000
          Width = 506.457020000000000000
          Height = 35.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            
              '________________________________________________________________' +
              '____'
            'Assinatura do Sacado')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo19: TfrxMemoView
          Left = 69.000000000000000000
          Top = 287.102350000000000000
          Width = 631.181510000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_SACADO"]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 69.000000000000000000
          Top = 306.102350000000000000
          Width = 158.740260000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_CNPJ_CPF_SACADO"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 69.000000000000000000
          Top = 325.102350000000000000
          Width = 439.929190000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_END_SACADO"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 515.000000000000000000
          Top = 325.102350000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Bairro:')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 560.000000000000000000
          Top = 325.102350000000000000
          Width = 139.842610000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_BAI_SACADO"]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 69.000000000000000000
          Top = 344.102350000000000000
          Width = 233.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_CID_SACADO"]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 307.000000000000000000
          Top = 344.102350000000000000
          Width = 26.456710000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'UF:')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 333.000000000000000000
          Top = 344.102350000000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_EST_SACADO"]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 373.000000000000000000
          Top = 344.102350000000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Cep:')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 407.000000000000000000
          Top = 344.102350000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_CEP_SACADO"]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 69.000000000000000000
          Top = 363.102350000000000000
          Width = 154.960730000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_TEL_SACADO"]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 69.000000000000000000
          Top = 382.102350000000000000
          Width = 443.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_VENDEDOR"]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 19.000000000000000000
          Top = 170.102350000000000000
          Width = 680.315075350000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'CNPJ: [frxDBDatasetPromissorias."PRO_EMPRESA_CNPJ"]')
          ParentFont = False
        end
      end
    end
  end
  object fdmPromissorias: TFDMemTable
    Active = True
    FieldDefs = <
      item
        Name = 'PRO_EMPRESA'
        DataType = ftString
        Size = 255
      end
      item
        Name = 'PRO_EMPRESA_DADOS'
        DataType = ftMemo
      end
      item
        Name = 'PRO_EMPRESA_CNPJ'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'PRO_EMPRESA_RAZAO'
        DataType = ftString
        Size = 255
      end
      item
        Name = 'PRO_ORDEM'
        DataType = ftInteger
      end
      item
        Name = 'PRO_DOCUMENTO'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'PRO_NUMERO_VENDA'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'PRO_DT_EMISSAO'
        DataType = ftDate
      end
      item
        Name = 'PRO_DT_VENCIMENTO'
        DataType = ftDate
      end
      item
        Name = 'PRO_VALOR'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'PRO_EXTENSO'
        DataType = ftMemo
      end
      item
        Name = 'PRO_SACADO'
        DataType = ftString
        Size = 255
      end
      item
        Name = 'PRO_CNPJ_CPF_SACADO'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'PRO_END_SACADO'
        DataType = ftString
        Size = 255
      end
      item
        Name = 'PRO_BAI_SACADO'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'PRO_CID_SACADO'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'PRO_EST_SACADO'
        DataType = ftString
        Size = 2
      end
      item
        Name = 'PRO_CEP_SACADO'
        DataType = ftString
        Size = 10
      end
      item
        Name = 'PRO_TEL_SACADO'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'PRO_VENDEDOR'
        DataType = ftString
        Size = 50
      end>
    IndexDefs = <
      item
        Name = 'fdmPromissoriasIndex1'
        Fields = 'PRO_ORDEM'
      end>
    Indexes = <
      item
        Active = True
        Name = 'fdmPromissoriasIndex1'
        Fields = 'PRO_ORDEM'
      end>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Left = 414
    Top = 536
    object fdqryPromissoriasPRO_EMPRESA: TStringField
      FieldName = 'PRO_EMPRESA'
      Size = 255
    end
    object fdqryPromissoriasPRO_EMPRESA_DADOS: TMemoField
      FieldName = 'PRO_EMPRESA_DADOS'
      BlobType = ftMemo
    end
    object fdqryPromissoriasPRO_EMPRESA_CNPJ: TStringField
      FieldName = 'PRO_EMPRESA_CNPJ'
    end
    object fdqryPromissoriasPRO_EMPRESA_RAZAO: TStringField
      FieldName = 'PRO_EMPRESA_RAZAO'
      Size = 255
    end
    object fdqryPromissoriasPRO_ORDEM: TIntegerField
      FieldName = 'PRO_ORDEM'
    end
    object fdqryPromissoriasPRO_DOCUMENTO: TStringField
      FieldName = 'PRO_DOCUMENTO'
    end
    object fdqryPromissoriasPRO_NUMERO_VENDA: TStringField
      FieldName = 'PRO_NUMERO_VENDA'
    end
    object fdqryPromissoriasPRO_DT_EMISSAO: TDateField
      FieldName = 'PRO_DT_EMISSAO'
    end
    object fdqryPromissoriasPRO_DT_VENCIMENTO: TDateField
      FieldName = 'PRO_DT_VENCIMENTO'
    end
    object fdqryPromissoriasPRO_VALOR: TCurrencyField
      FieldName = 'PRO_VALOR'
    end
    object fdqryPromissoriasPRO_EXTENSO: TMemoField
      FieldName = 'PRO_EXTENSO'
      BlobType = ftMemo
    end
    object fdqryPromissoriasPRO_SACADO: TStringField
      FieldName = 'PRO_SACADO'
      Size = 255
    end
    object fdqryPromissoriasPRO_CNPJ_CPF_SACADO: TStringField
      FieldName = 'PRO_CNPJ_CPF_SACADO'
    end
    object fdqryPromissoriasPRO_END_SACADO: TStringField
      FieldName = 'PRO_END_SACADO'
      Size = 255
    end
    object fdqryPromissoriasPRO_BAI_SACADO: TStringField
      FieldName = 'PRO_BAI_SACADO'
      Size = 50
    end
    object fdqryPromissoriasPRO_CID_SACADO: TStringField
      FieldName = 'PRO_CID_SACADO'
      Size = 50
    end
    object fdqryPromissoriasPRO_EST_SACADO: TStringField
      FieldName = 'PRO_EST_SACADO'
      Size = 2
    end
    object fdqryPromissoriasPRO_CEP_SACADO: TStringField
      DisplayWidth = 10
      FieldName = 'PRO_CEP_SACADO'
      Size = 10
    end
    object fdqryPromissoriasPRO_TEL_SACADO: TStringField
      FieldName = 'PRO_TEL_SACADO'
    end
    object fdqryPromissoriasPRO_VENDEDOR: TStringField
      FieldName = 'PRO_VENDEDOR'
      Size = 50
    end
  end
  object fdqryPESQUISA_CONV_UNIDADE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_produto_unidade.prdu_unidade,'
      '    tb_produto_unidade.prdu_preco_venda,'
      '    tb_produto_unidade.prdu_produto,'
      '    tb_produto_unidade.prdu_sequencia,'
      '    tb_produto_unidade.prdu_fator_conversao,'
      '    tb_produto_unidade.prdu_quantidade,'
      '    tb_produto_unidade.prdu_cod_barras,'
      '    tb_produto.prd_descricao'
      'from tb_produto_unidade'
      
        '   left outer join tb_produto on (tb_produto_unidade.prdu_empres' +
        'a = tb_produto.prd_empresa) and (tb_produto_unidade.prdu_produto' +
        ' = tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_produto_unidade.prdu_empresa = :prdu_empresa)'
      '   and '
      '      (tb_produto_unidade.prdu_produto = :prdu_produto)'
      '   )')
    Left = 573
    Top = 496
    ParamData = <
      item
        Name = 'PRDU_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRDU_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPESQUISA_CONV_UNIDADEPRDU_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'PRDU_SEQUENCIA'
      Origin = 'PRDU_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_CONV_UNIDADEPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryPESQUISA_CONV_UNIDADEPRDU_UNIDADE: TStringField
      DisplayLabel = 'UN'
      FieldName = 'PRDU_UNIDADE'
      Origin = 'PRDU_UNIDADE'
      Size = 3
    end
    object fdqryPESQUISA_CONV_UNIDADEPRDU_PRECO_VENDA: TBCDField
      DisplayLabel = 'Pre'#231'o Venda'
      FieldName = 'PRDU_PRECO_VENDA'
      Origin = 'PRDU_PRECO_VENDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryPESQUISA_CONV_UNIDADEPRDU_PRODUTO: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PRDU_PRODUTO'
      Origin = 'PRDU_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_CONV_UNIDADEPRDU_FATOR_CONVERSAO: TStringField
      DisplayLabel = 'Fator Convers'#227'o'
      FieldName = 'PRDU_FATOR_CONVERSAO'
      Origin = 'PRDU_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryPESQUISA_CONV_UNIDADEPRDU_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'PRDU_QUANTIDADE'
      Origin = 'PRDU_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryPESQUISA_CONV_UNIDADEPRDU_COD_BARRAS: TStringField
      DisplayLabel = 'C'#243'd. Barras'
      FieldName = 'PRDU_COD_BARRAS'
      Origin = 'PRDU_COD_BARRAS'
    end
  end
  object dsPESQUISA_CONV_UNIDADE: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_CONV_UNIDADE
    Left = 576
    Top = 544
  end
  object frxReport1: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42685.661039525460000000
    ReportOptions.LastChange = 42685.661039525460000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 976
    Top = 536
    Datasets = <>
    Variables = <>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 215.900000000000000000
      PaperHeight = 279.400000000000000000
      PaperSize = 1
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
    end
  end
  object frxDBDataset1: TfrxDBDataset
    UserName = 'frxDBDataset1'
    CloseDataSource = False
    BCDToCurrency = False
    Left = 976
    Top = 472
  end
  object frxCupomOrcamento: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 42713.672737418980000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'procedure ReportTitle1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if (<frxDBDtsCupom."ORC_CLIENTE_AVULSO"> <> '#39'S'#39') then'
      '  begin              '
      
        '    mmClienteNome.Text     := IntToStr(<frxDBDtsCupom."ORC_CLIEN' +
        'TE">) + '#39' - '#39' + <frxDBDtsCupom."CLI_RSOCIAL_NOME">;'
      '    mmClienteTelefone.Text := <frxDBDtsCupom."CLI_TELEFONE">;'
      
        '    mmClienteFantasia.Text := <frxDBDtsCupom."CLI_FANTASIA_APELI' +
        'DO">;    '
      
        '    mmClienteEndereco.Text := <frxDBDtsCupom."CLI_ENDERECO"> + '#39 +
        ' '#39' + <frxDBDtsCupom."CLI_NUMERO">;       '
      
        '    mmClienteBairro.Text   := <frxDBDtsCupom."CLI_BAIRRO">;     ' +
        '  '
      
        '    mmClienteCidade.Text   := <frxDBDtsCupom."CID_NOME"> + '#39' - '#39 +
        ' + <frxDBDtsCupom."EST_SIGLA">;                                 ' +
        '    '
      '    mmClienteCEP.Text      := <frxDBDtsCupom."CLI_CEP">;       '
      
        '    mmClienteCNPJ.Text     := <frxDBDtsCupom."CLI_CNPJ_CPF">;   ' +
        '    '
      
        '    mmClienteIE.Text       := <frxDBDtsCupom."CLI_IE_RG">;      ' +
        '                                                                ' +
        '                     '
      '  end'
      '  else'
      '  begin'
      
        '    mmClienteNome.Text     := <frxDBDtsCupom."ORC_CLIENTE_NOME">' +
        ';        '
      
        '    mmClienteTelefone.Text := <frxDBDtsCupom."ORC_CLIENTE_TEL">;' +
        '           '
      
        '    mmClienteEndereco.Text := <frxDBDtsCupom."ORC_CLIENTE_ENDERE' +
        'CO">;               '
      
        '    mmClienteBairro.Text   := <frxDBDtsCupom."ORC_CLIENTE_BAIRRO' +
        '">;               '
      
        '    mmClienteCidade.Text   := <frxDBDtsCupom."ORC_CLIENTE_CIDADE' +
        '"> + '#39' - '#39' + <frxDBDtsCupom."ORC_CLIENTE_ESTADO">;              ' +
        '                                                             '
      
        '    mmClienteCEP.Text      := <frxDBDtsCupom."ORC_CLIENTE_CEP">;' +
        '               '
      
        '    mmClienteCNPJ.Text     := <frxDBDtsCupom."ORC_CLIENTE_CNPJ_C' +
        'PF">;               '
      
        '    mmClienteIE.Text       := <frxDBDtsCupom."ORC_CLIENTE_IE_CI"' +
        '>;                                                              ' +
        '                                     '
      '  end;            '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 173
    Top = 536
    Datasets = <
      item
        DataSet = frxdbdtstPgto
        DataSetName = 'frxDBDatasetPgto'
      end
      item
        DataSet = frxdbdtstPromissorias
        DataSetName = 'frxDBDatasetPromissorias'
      end
      item
        DataSet = frxDBDtsCupom
        DataSetName = 'frxDBDtsCupom'
      end
      item
        DataSet = frxDBDtsItens
        DataSetName = 'frxDBDtsItens'
      end>
    Variables = <
      item
        Name = ' Variav'#233'is Externas'
        Value = Null
      end
      item
        Name = 'vEmpresa'
        Value = Null
      end
      item
        Name = 'vDadosEmpresa'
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
        Fill.BackColor = clBlack
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = clBlack
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = 52479
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object ImpressaoTicketOrcamentoA4: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object Itens: TfrxMasterData
        FillType = ftBrush
        Height = 18.897637800000000000
        Top = 283.464750000000000000
        Width = 755.906000000000000000
        DataSet = frxDBDtsItens
        DataSetName = 'frxDBDtsItens'
        PrintIfDetailEmpty = True
        RowCount = 0
        object Memo48: TfrxMemoView
          Left = 2.779530000000000000
          Top = 1.889763780000010000
          Width = 86.929190000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_PRODUTO_DIGITADO"]')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          Left = 94.047619050000000000
          Top = 1.889763780000010000
          Width = 363.968496610000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDtsItens."PRD_DESCRICAO"]')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          Left = 461.370078740000000000
          Top = 1.889763780000010000
          Width = 22.677180000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_UNIDADE"]')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          Left = 486.448818900000000000
          Top = 1.889763780000010000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_QUANTIDADE"]')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          Left = 548.509894760000000000
          Top = 1.889763780000010000
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_VALOR_UNITARIO"]')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          Left = 681.205151580000000000
          Top = 1.889763780000010000
          Width = 71.811028500000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_VALOR_TOTAL"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 615.031540000000000000
          Top = 1.889763780000010000
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_VALOR_DESCONTO"]')
          ParentFont = False
        end
      end
      object Totais: TfrxFooter
        FillType = ftBrush
        Height = 65.102337800000000000
        Top = 325.039580000000000000
        Width = 755.906000000000000000
        object Memo67: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 65.102337800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          HAlign = haRight
          ParentFont = False
        end
        object Memo76: TfrxMemoView
          Top = 1.889763779999896000
          Width = 70.677155590000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'PRODUTOS:')
          ParentFont = False
        end
        object Memo77: TfrxMemoView
          Left = 71.220904490000000000
          Top = 1.889763780000010000
          Width = 85.795275590000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDtsCupom."ORC_SUB_TOTAL"]')
          ParentFont = False
        end
        object Memo80: TfrxMemoView
          Left = 212.142857140000000000
          Top = 1.889763779999896000
          Width = 73.322817560000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'ACRESCIMO:')
          ParentFont = False
        end
        object Memo81: TfrxMemoView
          Left = 284.952380950000000000
          Top = 1.889763779999896000
          Width = 86.929190000000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDtsCupom."ORC_ACRESCIMO_VALOR"]')
          ParentFont = False
        end
        object Memo82: TfrxMemoView
          Left = 422.285714290000000000
          Top = 1.889763779999896000
          Width = 69.543287560000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'DESCONTO:')
          ParentFont = False
        end
        object Memo83: TfrxMemoView
          Left = 491.095238100000000000
          Top = 1.889763779999896000
          Width = 86.929190000000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDtsCupom."ORC_DESCONTO_VALOR"]')
          ParentFont = False
        end
        object Memo84: TfrxMemoView
          Left = 625.181487080000000000
          Top = 1.889763779527641000
          Width = 43.086577560000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'TOTAL:')
          ParentFont = False
        end
        object Memo85: TfrxMemoView
          Left = 668.220904490000000000
          Top = 1.889763779999896000
          Width = 85.795275590000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsCupom."ORC_VALOR_TOTAL"]')
          ParentFont = False
        end
        object Memo62: TfrxMemoView
          Left = 1.000000000000000000
          Top = 36.078539999999980000
          Width = 452.583488100000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              'ASS. DO CLIENTE: _______________________________________________' +
              '____________')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object Promissorias: TfrxMasterData
        FillType = ftBrush
        Height = 435.362204720000000000
        Top = 411.968770000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstPromissorias
        DataSetName = 'frxDBDatasetPromissorias'
        RowCount = 0
        object Memo11: TfrxMemoView
          Left = 1.000000000000000000
          Top = 3.039269999999988000
          Width = 451.653660470000000000
          Height = 26.456710000000000000
          DataField = 'PRO_EMPRESA'
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_EMPRESA"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmDadosEmpresa: TfrxMemoView
          Left = 1.000000000000000000
          Top = 29.544682410000180000
          Width = 451.653660470000000000
          Height = 45.354360000000000000
          DataField = 'PRO_EMPRESA_DADOS'
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_EMPRESA_DADOS"]')
          ParentFont = False
        end
        object frxDBDatasetPromissoriasREC_DT_VENCIMENTO: TfrxMemoView
          Left = 520.000000000000000000
          Top = 3.039269999999988000
          Width = 177.637910000000000000
          Height = 34.015770000000000000
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -27
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_DT_VENCIMENTO"]')
          ParentFont = False
        end
        object frxDBDatasetPromissoriasVALOR_DOCUMENTO: TfrxMemoView
          Left = 520.000000000000000000
          Top = 40.883294380000280000
          Width = 177.637910000000000000
          Height = 34.015748030000000000
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -27
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'R$[frxDBDatasetPromissorias."PRO_VALOR"]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Top = 72.119512410000480000
          Width = 718.110700000000000000
          Height = 3.779530000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -27
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object frxDBDatasetPromissoriasREC_DOCUMENTO: TfrxMemoView
          Left = 1.000000000000000000
          Top = 79.102350000000400000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Documento:')
          ParentFont = False
        end
        object frxDBDatasetPromissoriasREC_DOCUMENTO1: TfrxMemoView
          Left = 77.000000000000000000
          Top = 79.102350000000400000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          DataField = 'PRO_DOCUMENTO'
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_DOCUMENTO"]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 293.157700000000000000
          Top = 78.779530000000310000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Venda:')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 339.480520000000000000
          Top = 78.779530000000310000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          DataField = 'PRO_NUMERO_VENDA'
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_NUMERO_VENDA"]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 561.000000000000000000
          Top = 79.102350000000400000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Emiss'#227'o:')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Left = 621.000000000000000000
          Top = 79.102350000000170000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          DataField = 'PRO_DT_EMISSAO'
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_DT_EMISSAO"]')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          Left = 57.000000000000000000
          Top = 116.102349999999900000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'No dia')
          ParentFont = False
        end
        object frxDBDatasetPromissoriasPRO_DT_VENCIMENTO: TfrxMemoView
          Left = 102.000000000000000000
          Top = 116.102349999999900000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_DT_VENCIMENTO"]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          Left = 178.000000000000000000
          Top = 116.102349999999900000
          Width = 468.661720000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            
              'pagarei por esta '#250'nica via de NOTA PROMISS'#211'RIA emitida por compu' +
              'tador a')
          ParentFont = False
        end
        object vRazaoSocial: TfrxMemoView
          Left = 19.000000000000000000
          Top = 137.102349999999900000
          Width = 680.315075350000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_EMPRESA_RAZAO"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo46: TfrxMemoView
          Left = 19.000000000000000000
          Top = 175.102349999999900000
          Width = 680.315075350000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'ou a sua ordem, a quantia de')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo47: TfrxMemoView
          Left = 19.000000000000000000
          Top = 194.102349999999900000
          Width = 680.315075350000000000
          Height = 37.795275590000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_EXTENSO"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo54: TfrxMemoView
          Left = 1.000000000000000000
          Top = 238.102349999999900000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Sacado:')
          ParentFont = False
        end
        object Memo55: TfrxMemoView
          Left = 1.000000000000000000
          Top = 257.102349999999900000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Cnpj/Cpf:')
          ParentFont = False
        end
        object Memo56: TfrxMemoView
          Left = 1.000000000000000000
          Top = 276.102349999999900000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Endere'#231'o:')
          ParentFont = False
        end
        object Memo57: TfrxMemoView
          Left = 1.000000000000000000
          Top = 295.102349999999900000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Cidade:')
          ParentFont = False
        end
        object Memo58: TfrxMemoView
          Left = 1.000000000000000000
          Top = 314.102349999999900000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Telefone:')
          ParentFont = False
        end
        object Memo59: TfrxMemoView
          Left = 1.000000000000000000
          Top = 333.102349999999900000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vendedor:')
          ParentFont = False
        end
        object Memo60: TfrxMemoView
          Left = 22.000000000000000000
          Top = 382.102349999999900000
          Width = 166.299320000000000000
          Height = 35.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '_____/_____/__________'
            'Data do Aceite')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo61: TfrxMemoView
          Left = 191.000000000000000000
          Top = 382.102349999999900000
          Width = 506.457020000000000000
          Height = 35.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            
              '________________________________________________________________' +
              '____'
            'Assinatura do Sacado')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo63: TfrxMemoView
          Left = 69.000000000000000000
          Top = 238.102349999999900000
          Width = 631.181510000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_SACADO"]')
          ParentFont = False
        end
        object Memo64: TfrxMemoView
          Left = 69.000000000000000000
          Top = 257.102349999999900000
          Width = 158.740260000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_CNPJ_CPF_SACADO"]')
          ParentFont = False
        end
        object Memo65: TfrxMemoView
          Left = 69.000000000000000000
          Top = 276.102349999999900000
          Width = 439.929190000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_END_SACADO"]')
          ParentFont = False
        end
        object Memo66: TfrxMemoView
          Left = 515.000000000000000000
          Top = 276.102349999999900000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Bairro:')
          ParentFont = False
        end
        object Memo68: TfrxMemoView
          Left = 560.000000000000000000
          Top = 276.102349999999900000
          Width = 139.842610000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_BAI_SACADO"]')
          ParentFont = False
        end
        object Memo69: TfrxMemoView
          Left = 69.000000000000000000
          Top = 295.102349999999900000
          Width = 233.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_CID_SACADO"]')
          ParentFont = False
        end
        object Memo70: TfrxMemoView
          Left = 307.000000000000000000
          Top = 295.102349999999900000
          Width = 26.456710000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'UF:')
          ParentFont = False
        end
        object Memo71: TfrxMemoView
          Left = 333.000000000000000000
          Top = 295.102349999999900000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_EST_SACADO"]')
          ParentFont = False
        end
        object Memo72: TfrxMemoView
          Left = 373.000000000000000000
          Top = 295.102349999999900000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Cep:')
          ParentFont = False
        end
        object Memo73: TfrxMemoView
          Left = 407.000000000000000000
          Top = 295.102349999999900000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_CEP_SACADO"]')
          ParentFont = False
        end
        object Memo74: TfrxMemoView
          Left = 69.000000000000000000
          Top = 314.102349999999900000
          Width = 154.960730000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDtsCupom."CLI_TELEFONE"]')
          ParentFont = False
        end
        object Memo75: TfrxMemoView
          Left = 69.000000000000000000
          Top = 333.102349999999900000
          Width = 443.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            
              '[frxDBDtsCupom."ORC_VENDEDOR"] - [frxDBDtsCupom."VDR_FANTASIA_AP' +
              'ELIDO"]')
          ParentFont = False
        end
        object Memo78: TfrxMemoView
          Left = 19.000000000000000000
          Top = 156.102349999999900000
          Width = 680.315075350000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'CNPJ: [frxDBDatasetPromissorias."PRO_EMPRESA_CNPJ"]')
          ParentFont = False
        end
        object Memo79: TfrxMemoView
          Left = 1.000000000000000000
          Top = 2.149350000000027000
          Width = 755.504330000000000000
          Height = 2.779530000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
      end
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        Height = 204.094488190000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'ReportTitle1OnBeforePrint'
        object Memo86: TfrxMemoView
          Left = -1.000000000000000000
          Top = 4.000000000000000000
          Width = 755.905511810000000000
          Height = 56.692940240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'MAYCONMAX COM.DE MAT. DE CONSTRU'#199#195'O LTDA'
            'AV PREF OTTO P DE CASTRO CONCEI'#199#195'O DO RIO -MG'
            'TELEFONE (35)3335-1819'
            'AT'#201' AQUI NOS AJUDOU O SENHOR!')
          ParentFont = False
        end
        object Memo87: TfrxMemoView
          Left = -1.000000000000000000
          Top = 170.483302380000000000
          Width = 755.906000000000000000
          Height = 3.779520240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo88: TfrxMemoView
          Left = -1.000000000000000000
          Top = 93.149969050000000000
          Width = 755.906000000000000000
          Height = 3.779520240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo89: TfrxMemoView
          Align = baBottom
          Left = -1.000000000000000000
          Top = 188.976377950000000000
          Width = 755.906000000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo90: TfrxMemoView
          Left = 562.149970000000000000
          Top = 6.188929999999999000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'ORCAMENTO:')
          ParentFont = False
        end
        object Memo91: TfrxMemoView
          Left = -1.000000000000000000
          Top = 95.292826190000000000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'CLIENTE:')
          ParentFont = False
        end
        object Memo92: TfrxMemoView
          Left = -1.000000000000000000
          Top = 125.149969050000000000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'ENDERECO:')
          ParentFont = False
        end
        object Memo93: TfrxMemoView
          Left = -1.000000000000000000
          Top = 140.245207140000000000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'CIDADE:')
          ParentFont = False
        end
        object Memo94: TfrxMemoView
          Left = -1.000000000000000000
          Top = 155.197588100000000000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'CNPJ/CPF:')
          ParentFont = False
        end
        object Memo95: TfrxMemoView
          Left = 533.571428570000000000
          Top = 171.530921430000000000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'VENDEDOR:')
          ParentFont = False
        end
        object Memo96: TfrxMemoView
          Left = -1.000000000000000000
          Top = 171.530921430000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'FORMA PGTO:')
          ParentFont = False
        end
        object Memo97: TfrxMemoView
          Align = baBottom
          Left = -1.000000000000000000
          Top = 188.976377950000000000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'COD. PRODUTO')
          ParentFont = False
        end
        object Memo98: TfrxMemoView
          Align = baBottom
          Left = 94.047619050000000000
          Top = 188.976377950000000000
          Width = 363.968496610000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'DESCRI'#199#195'O DO PRODUTO')
          ParentFont = False
        end
        object Memo99: TfrxMemoView
          Align = baBottom
          Left = 461.370078740000000000
          Top = 188.976377950000000000
          Width = 22.677180000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'UN')
          ParentFont = False
        end
        object Memo100: TfrxMemoView
          Align = baBottom
          Left = 486.448818900000000000
          Top = 188.976377950000000000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'QTDE')
          ParentFont = False
        end
        object Memo101: TfrxMemoView
          Align = baBottom
          Left = 548.509894760000000000
          Top = 188.976377950000000000
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'UNITARIO')
          ParentFont = False
        end
        object Memo102: TfrxMemoView
          Align = baBottom
          Left = 681.205151580000000000
          Top = 188.976377950000000000
          Width = 71.811028500000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'TOTAL ITEM')
          ParentFont = False
        end
        object Memo103: TfrxMemoView
          Left = 641.583798100000000000
          Top = 6.188929999999999000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDtsCupom."ORC_ID"]')
          ParentFont = False
        end
        object mmClienteNome: TfrxMemoView
          Left = 77.857142860000000000
          Top = 95.054730950000010000
          Width = 455.800505410000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object mmClienteEndereco: TfrxMemoView
          Left = 77.857142860000000000
          Top = 125.149969050000000000
          Width = 455.800505410000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object mmClienteCidade: TfrxMemoView
          Left = 77.857142860000000000
          Top = 140.245207140000000000
          Width = 455.800505410000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object mmClienteCNPJ: TfrxMemoView
          Left = 77.857142860000000000
          Top = 155.197588100000000000
          Width = 214.608173980000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
        end
        object Memo108: TfrxMemoView
          Left = 602.047619050000000000
          Top = 171.530921430000000000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              '[frxDBDtsCupom."ORC_VENDEDOR"] - [frxDBDtsCupom."VDR_FANTASIA_AP' +
              'ELIDO"]')
          ParentFont = False
        end
        object Memo109: TfrxMemoView
          Left = 77.857142860000000000
          Top = 171.530921430000000000
          Width = 455.800505410000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetPgto."ORCP_FORMA_PAGTO"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo110: TfrxMemoView
          Left = 533.523809520000000000
          Top = 95.054730950000010000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'TELEFONE:')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo111: TfrxMemoView
          Left = 533.571428570000000000
          Top = 125.149969050000000000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'BAIRRO:')
          ParentFont = False
        end
        object Memo112: TfrxMemoView
          Left = 533.523809520000000000
          Top = 140.245207140000000000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'CEP:')
          ParentFont = False
        end
        object Memo113: TfrxMemoView
          Left = 533.571428570000000000
          Top = 155.197588100000000000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'I.E./C.I.:')
          ParentFont = False
        end
        object mmClienteTelefone: TfrxMemoView
          Left = 602.047619050000000000
          Top = 95.054730950000010000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
        end
        object mmClienteBairro: TfrxMemoView
          Left = 602.047619050000000000
          Top = 125.149969050000000000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
        end
        object mmClienteCEP: TfrxMemoView
          Left = 602.047619050000000000
          Top = 140.245207140000000000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
        end
        object mmClienteIE: TfrxMemoView
          Left = 602.047619050000000000
          Top = 155.197588100000000000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
        end
        object Memo118: TfrxMemoView
          Left = 561.589672860000000000
          Top = 28.866110000000000000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'EMISSAO:')
          ParentFont = False
        end
        object Memo119: TfrxMemoView
          Left = 561.641002390000000000
          Top = 44.543290000000000000
          Width = 188.976500000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDtsCupom."ORC_DT_LANCAMENTO"]')
          ParentFont = False
        end
        object Memo120: TfrxMemoView
          Left = -1.000000000000000000
          Top = 70.559060000000000000
          Width = 755.905511810000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'ORCAMENTO NAO E VALIDO COMO DOCUMENTO FISCAL')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo121: TfrxMemoView
          Align = baBottom
          Left = 615.031540000000000000
          Top = 188.976377950000000000
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'DESC. (R$)')
          ParentFont = False
        end
        object Picture2: TfrxPictureView
          Top = 2.102350000000001000
          Width = 109.606370000000000000
          Height = 71.811070000000000000
          Center = True
          Picture.Data = {
            0A544A504547496D616765C2F70100FFD8FFE117D04578696600004D4D002A00
            0000080007011200030000000100010000011A00050000000100000062011B00
            05000000010000006A012800030000000100020000013100020000001C000000
            7201320002000000140000008E8769000400000001000000A4000000D0000AFC
            8000002710000AFC800000271041646F62652050686F746F73686F7020435332
            2057696E646F777300323031303A31313A32342031333A30353A333200000000
            03A001000300000001FFFF0000A002000400000001000001AEA0030004000000
            010000015A0000000000000006010300030000000100060000011A0005000000
            010000011E011B00050000000100000126012800030000000100020000020100
            04000000010000012E02020004000000010000169A0000000000000048000000
            010000004800000001FFD8FFE000104A46494600010200004800480000FFED00
            0C41646F62655F434D0002FFEE000E41646F626500648000000001FFDB008400
            0C08080809080C09090C110B0A0B11150F0C0C0F1518131315131318110C0C0C
            0C0C0C110C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C
            010D0B0B0D0E0D100E0E10140E0E0E14140E0E0E0E14110C0C0C0C0C11110C0C
            0C0C0C0C110C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C
            0CFFC0001108008100A003012200021101031101FFDD0004000AFFC4013F0000
            010501010101010100000000000000030001020405060708090A0B0100010501
            010101010100000000000000010002030405060708090A0B1000010401030204
            020507060805030C33010002110304211231054151611322718132061491A1B1
            4223241552C16233347282D14307259253F0E1F163733516A2B2832644935464
            45C2A3743617D255E265F2B384C3D375E3F3462794A485B495C4D4E4F4A5B5C5
            D5E5F55666768696A6B6C6D6E6F637475767778797A7B7C7D7E7F71100020201
            0204040304050607070605350100021103213112044151617122130532819114
            A1B14223C152D1F0332462E1728292435315637334F1250616A2B283072635C2
            D2449354A317644555367465E2F2B384C3D375E3F34694A485B495C4D4E4F4A5
            B5C5D5E5F55666768696A6B6C6D6E6F62737475767778797A7B7C7FFDA000C03
            010002110311003F00F554924925292492494A49259DD5BAB5780C0C680FC878
            9630F007FA4B3F91FF009F1332E5862819CCF0C62BA1094E4231164B6B2B331B
            12BF5322C0C0780793FD468F73963DDF592DB4B99838FB9CD971366BEC68DCF7
            6C61F6FF009EB19F7BAEC817E5B9D6FB81B4CEBB0197B191F43DBFB8B4FA9656
            15171C5C76FA58EEAB6E49A816BF406CA58CFA3EFF007FBFD4DFFCEFE9964CFE
            21933094A331831C488F7CD3E3F97FAB1FFB86FC794863311289CB3209FF0057
            1E14BD53373EAC7C5CAA724B6BC9683E986B44123D4DDB8B5DEDDAED8AD7D5EC
            DC8CAA2D6DEE363AA7801E7B870DDB741B7DA9F37A2B3271F129C770AEAA1DAB
            4CEAC77F39B4FF00A4574E0E29652CF4E198EE0EA9AD25A011F47DAD237FF6D5
            9C587981CC1C864780463E83394A1925287AEBF77867FD5619E4C2708801EA24
            FA8462250025E9FF009A87AA67DB8029B831AFA1CFD974921C01FA2EAFF7B87A
            963754C6BEC15126AB9C03995BE3DCD3F46CA5ED2596B1DFC841EA4F69BD9464
            5272315C1A5CD6B49735E5DB59631FF9DFF095B3F4BFF1957A9B39ACAB9B69F4
            DAD6B69A9D67A700030E76E976D3B3FEDAFD1A6735CECF0642411289A0319DF8
            A3F3FABF75760E5A3960010632FDF1E3F2E8F6E92C2E87D5F756FAB36F6FE8F6
            FA4FB0C1703ED3B9E7E9ED76D5BAAEF2F9E19F189C3AFE89F9A3E6D6CB8A58A6
            632E9D7A1524924A6635249249294924924A7FFFD0F554924925292492494D7C
            ECBAF0F19F90FD4307B5BDDCE3A319FDA72E36DB6CBED7DD6BB75961971FE03F
            92DFCD5D3FD61ACD9823425AC7EF7472035AF3FF0055B57398B859597BFECF5F
            A9E9805FA81CFD10372C3F8ACB2CF343144131038A318EA652FD297F8AE9F222
            11C7299201268C8F48F446DD9E9BF746E3F47C447CDADFD24FF2D5CE9DD36DCC
            7B6C7D6F7E3BC906C6B80323F3A5FF0099FBFF00F81A374DE8975D94E6E5015B
            282D365661C5D3EE6B7DA76FA6EFCE5D38000808725F0E392B265061189A10AF
            54F84FAB8F895CCF3621E9C7EA91DE5D237B70B5FA763598B8ADC77969F4C90D
            2CDD1B49DCDFE71CF77FD35652496DC22211111B44708F20E6CA4652323B9365
            AF9EE7330EE7B6A1790C24D4ED4387E737877E6AE770DB835536656637D1758F
            3F67ADA1FB8346D71F41A1CC77F23D6FF04BA1CFEA187D3B19D959D7331E86FD
            2B2C735826240DD639BEE77D16B579F3FAFE2E5DAFBB15991D41D63CEE7E3D4E
            2D99FF00B936FA189EDFE4DCB3BE25C4278E718FB94242A51FD5C3FAF39B7393
            A31944CB82C8360FAE5FD58C5EB3ECFD16DC67655B635ED2DFD283EE76D7387A
            66C6543D4AEFAFE86FAFFEBBEAABFD3FA961645871314B8B69634B0BA7DCDFA2
            7F9CFD27E8FD9F4D7082FEAB61259815D43B1C8C801DFE6625597FF9F959C2BB
            AC6364D791EAE2D5B0EB155B6FB4FB5F337E36EF6AAB879D38E712638B1C4D0C
            B28C8649CFFC2C7C7FDF66C9CB89C6438B24CEBC008E18C7FC67D05259CDC6EB
            9BA5D9D8E5BFBADC670FC4E5BD19B4F53046ECAA8F8FE848FF00D1EB75CC6DA4
            820660E5F5BBC835CDFC77D88C9294924924A7FFD1F5549249252924924948F2
            2A3763DB483B4D8C7303B98DC36CAC0E99916F4C63B0ECC777DB2EBDAD66E045
            641D8C2EF584FD0F7BD74681998746650EA2F12C76A0F707F35EDFE53556E630
            4A728E5C67872C04A31BF96425D3FABFDF66C39444184C5C24413DFD2D778B31
            B2DF9059BDAF6CBCD2D76F219EDADAF67E93D6FE73E933D27FF63F9BB6CB5AF8
            1F45C44ED2083A6DDDA3A3E8EF58B97D472BA474FAA97D6DADD5B769BDEE06BD
            B58FD25DF49AE6376FBBF49F43DFFE8FF49CF59F5ABABF5E2CA7A791D3B0012D
            B7AC861758FF00DFFD998B67E6FF00827E55BFF0BE87E96A51C79AC709189261
            552989831863964F54A3EE4BF4FF00497CB0CA401038B711313729C61F2CB81E
            A7AD7D68E91D19ECA321EEBB3AD13474FC669BB26CE63D3C7AFDDEED8FFD25BE
            9D5FCB5418DFAE5D64CDAEAFEAEE093FCDB36E4E739B2E0775AE9C1C3F56BDAE
            F65795754F56BEAD74BE818355AEE940DD7BCFEB799712FC9B5E753664DF7016
            BFD4FE73FD0EFF00E6D8B6D5B8CA32025122513B189B0D7944C4D10411D0BCD5
            BF533A263625D92EA5FD43A836AD33B35E72720BABF7D65AFBF7B6AFFD06AEA5
            91B8BB5999EEBBC59D93D0B0326FF5DC1CC738CBC30ED0E3FCA1FF009059FF00
            11E467CC18CF191C511C3C32EDE6DBE53998E2128CC1A3AD87944C44823C5757
            6743E9C318B1B46E73012D21C43CBA3BD92377F6FD8B958734ED782D7B747B4E
            8411F481593CD7279397E1E320F18FD1BE8DFC3CC432DF0D8E1EEF67D36C36F4
            FC7B0EA5D5324F9C7B95954FA3B4B7A5E283FE8DA7EFD55C5D26124E2C64EE61
            1FFA2E3E50064981FBC7F3524924A458A49249253FFFD2F55492492529249249
            4A40CECEC4E9F876E6E6DADA31A8697DB6BB8007FD273BF718DFA68AF7B2B63A
            CB1C18C602E73DC600035739CE2B9BC2A9DF5A732AEAF935B9BD1315C1FD2B1A
            D1B4E43C71D56FA5DEE6D3FF0095D55BEFFF00B59FE12A494E1F5739DF58AEC7
            CBEAB4BB17A4C1B307A63F47DA016EDC9EA7F9BD9965783FF6FF00FC29BB4761
            A003C02ECBA960B73B15D4980FFA5538FE6BC7D13FF935C964E2E4625BE96433
            63E246B208FDE6B960FC57165197DC372C52F9687A6076E13FD6753919E330E1
            1A4C6F7BCBC958F97938DBBECEFF004CBE3738005D0386EE7077B56BF48EAFD4
            72739B45BB6DADC1CE79DBB4B401F4BDBFCBDACF72C25BBF5628B9B65D73985B
            53DAD6B1E446E20B8FB3F79AA2F87CF31CF8E119CC42EE5107D3C23D5F2FF599
            39A8E318A72318995684FCD7F2FCCF4092492E8DC752E47ADB5B6755B994097B
            B6308F1B080DD3EFAD75CB23F66EFEBEEC92D22AAD8DB351A1B4835B76FF0051
            ACDEEFE5AA5F11C32CD8F1E388DF246FFAB1E195C9B3C9E418E5391E9035E26E
            3A3A94D629A59537E8D6D0D1F0036A9A492B8000001B06B1366CA92492454A49
            249253FFD3F55517BD95B1D63C86B180B9CE3C0035254957CFC1C7EA18776165
            377D190D2CB181CE6CB4F2DDD53ABB3FE9A4A797E89F5BEFC9BB2ADCBB68BAAB
            319F9B898F439A5F55751B1B663DEE6FF867B3D1B3DCAEE47D6AB7ECAC7538A5
            B7DFD31FD4581EE80D73367EAFF43DEEF7B9DBFF003F67FC2AB23EAAF4DDB8E6
            26DC7DC1B646858F6FA37526B6EDAFD1B2AFD1FA6F5587D50E9B841F7D151B4B
            697E3B689710FAAC9FD52C7BDF6FE877BBE9FF0083621AA9CECBEAF99D6B1713
            A55956EB9D43733AA63D566D6D9480D35E13AD753BD9F6E73D8FBEA6D7FD1FF4
            1F69F42DF555FC8FAE94B2B65D8B86FC8A5D82DEA2E76F6B08A8B8D66B6B4877
            A97336FD16A255F53705BD3EAC3B5E6C754D733D597B496D9FD229739B6FAAFC
            7B5DFE02CB5ECD9FA34677D53E96F11634B83F1CE1DC25CD0FA49DECA76D4EAD
            B5575B8FB3D1F4D2D548EBFAD16587299F65652FC66D16B5D7DC1B5BEBBC39CD
            3EA5555FB6D66CDBE8B2BB77DBFCDAC8EBBF582CCCC36D94618F5F173DB8370B
            1EF6801ED6D8E7B269F5B63FE87BE8F5AAFF004362B070FEABE467DFD39D6DB6
            6531ACAB2DFE95E2B6D98ACFB462D8FCD0D6E263DB874BBF47E9DF57D35659F5
            6FA164D7918E325973F31C7206DB0977AF51F45F9AC736E377AB53CFA76ECB13
            32631921284809448D8FE0BA123190902411D4380CC96D9765344FA78FB4DA6D
            70636B67A55DD6D8D755458FD8CF53E85BFA4B2CFF0009FE0D6FE3FD65C8AFA6
            D37BF09B490C7938F6DAE1786D6259FA0A716DFD27A2DF5323F9BAB15FFA17DB
            F4D6374FE93D332BAAE774ECEB80C9AC8B721BBDF59FB454DAACAF2BDB6D4EB3
            6E3BEAB7F47FABFF00D756D64F45E882AFB465E6B01A1AE63F26CB5CD3E9647B
            9F45F73AFDCFA721C77B2BB6CD9FE8554E430C63194E313094AA2448709F4463
            FA2CFCD4E448819090172D0F10F51EEC723EB9EDAC598B82EBC7D819D45E1D63
            6B218F0E3E88F6BF7DCCD8E43EB9F5A32CE07501D2AAD8FC4A2B7D992F74163E
            E6B2E6B6AABD3B6BB7D1A6D63EDF52DABFE0FD545FD87F56F1B7D19195500DC3
            FB3E4D6FB7613866594B6CFD28755457EA6D65DFF83295FF0055FA264E0FAB65
            C1D8CFA1ADBEEDEE15D955437D165A6AB6BA9EDC7637F476BFFC1ABDAB599DBF
            5ABD0B2E2FC6DF89877B3172B25AF82DB5E58C71AE8D9EFA69B2FA6B7BFD6659
            BFF9AA7F4689F587AB6663DB8383D3886DFD40D845FB43CB594B7D578A2A716B
            2CC8BB731957A9FA3FF08A8B7A7FD59EA2FA2F666B1D65B7398C739DB7D7C8C6
            271ACC8A697B994E46455F41994CA6EFF49558B733FA360E7E23316FAC16D306
            976A1CC2D1B5AFAEC6EDB18EFEA3D2D54E57EDBCFE946BC0EA4E6E667DA6CB6B
            706B99FABB76FBAE6E1D397FA56BDFE9FB2AF4ACFF00834F57D6CB722EC5A31F
            A7BC5B934D77D8CC879A5D587D8719F5967A7658FB6B733D4D9B3F9B46A3EA9E
            0D34B18C739B654F7D955AD2E6BDA6C8FB47E99B67DA1FF68DBFA6DF7FBD1B13
            EAEE2E365D398D738DF4D7E8EE971DD5CBAC6D6EDEFB3E8DB63ECF53F9D7FE7D
            896AA72FA7FD6CCE76207E5E2B0E4E465BF1B0EB63C80ED8EB7D4373FD1F6331
            E9A7E9D3F68B2DFF0045EA2DAE91D5D9D4EBBA6BF43231AD7D191497076D7B3E
            96D7B637B3DCD555BF557A6B05CCA81AE9B6D190CA9A5C055702E77DA319DEA6
            EC77FE91FF00D1FD156BA4745C5E935BABC7FCEE7B0E4B8F25CE739EF739F659
            63DF658F485A9D049249153FFFD4F55492492530B8D8DA9EEA9BBEC0D258C260
            1701ED6EEFE52CAC8EA7D671A97DF760D6DAD825C7D5063FCD5AD66FF4DDE9C7
            A90766EE3747B772C3EABFB6FF00675FF6AFB37A3B46FF004F7EEE47D0DDED55
            39C94A303289C80C6323FAB1130B1FE738A2D8E5A3194809081B901EB3212D7F
            7385DAA2C36D15D84417B5AE207691288B97EB9D5FACF41AB03AAD6C664F4265
            75D7D4E90D3EBD2088FB750F6BBF49533733D6A7D3FF00CFBEAE2D01F5CFAC37
            A3F53FAD97D0CAFA1D4DF4FA4E2169F5EF2E7B28AF3722D73BF4543EC77F34CA
            F7FA5FF135DB97660498C49EA03048548F996E64FD4737E7755CA1918E3F6B32
            FADD63B19CEC8A85F40C3D95657DA995FA6C731B76CFB37BFF00495FFC22261F
            D46C2C2EB54755C67534FA1937640AAAC7657ECB7199D3FECCDB2B7376575D8C
            B32BE87BECBBF9BFF0A878B93F5DBA754FEABF581F85674FAA8B72733131DAE1
            753E9B1D7B2BC7792EAEFF00A3E9D9EA5BFD4B2CFE7173757F8CCCEA9B4756CB
            CFE9F6E35CF6FAFD1E96BFED14D2F2D01F5E43BDB765D2DF7DF53BF47FFA2DC8
            744740C3FAC9F58BACDD4E47A271B21F4E407E2B7D4DD6627ECC7575E67DA5DE
            A627A7BAEF45D8D57E95471FEA0D59787978F4759C7C9BDB66352FBAAA5DFA07
            E0E3BBA6B19E9D19E3F5AF4ACFD332F7FA3FF7515567D64FF9B67EB6E7B18DB3
            22CEA8DA315961DB5FAB635DB5D7387F82A98C7DAFFDFD9E9FE8FF009C4BEACF
            D646E1757AFA6E3DBD2F37F68D1691674DA0D06AB71AB764B28C867E8DB7E26D
            F5BECD67F3BFCE7F368000124754DBB8FF00A876B7EDC28CEA87DB6C16FDA2EC
            50FC9693F67F5A8FB5D57E37EA56FD95DB31F16AC4F43D5FD0DDFA0569BF539A
            CFAACDFABC3218432FF5D8F7525D4E993FB41B8F661D97BFD6C6FF0002EAECC9
            F7AE6EBFADDF5D2BFAAF8DF5C321F84FC06BDA2FC1631EDB2CA8DBF6575BEB97
            3BD3C8F57E856DFD17A7FA5FF805B395D67EB3F57EBF9FD27EAEBF1B131BA4EC
            6E4E5E4B1D639F758D2F14D4C1ED6D6CFA3622868677D4BA722DC4E8AFEB54D3
            955B6EC96E1B280CFE732FEDEEC9C5A1992C7D4C66DFB1B2BB5F9347A55FA955
            55DABBE5C5D9D4BAE55F5A2AC27E260DBD5FF625978B18C32EC86D9636BC7AF2
            ED75773306CB1AC77A4F50E8DF59FADD5F5A71FA1754CEE9FD4FED955A5DF619
            0EC6BA906C7536F3B99B58F67E93F4FF00F15FE1929EC72B2F170A8764E65D5E
            363D71BEEB5C18C6C90C6EEB2C2D63773DDB565F5FFAE1F57FEAF3995F54CAF4
            AEB1A1ECA5AD73DE5A5DE9FA9B580FB7E97D2FDC5CAFF8C9E9B9FD5314BB35CE
            A68397461748C56BC43ACB5CD17751C8AEBDFEB3DD5FAB46251BBF434FAB6FD3
            B762D5E9B661647D69FAD793D4456FC7C3A71B166E6B4B6BC614D99197512E1F
            D1EDB1D6597B3E83D253D56364D1978D565633C5945EC6D955838731C37B1C3F
            ACD455CFFD41C6B71BEA6F49AED20B9D8E2D047EEDA5D9157FE056B174092949
            24924A7FFFD5F55492492530B9B6BA97B697065A5A431C4480E8F6B8859593D3
            BADE4D0FA2ECBA9D5D821C3D38FC42D84945970472E923202B8488CA508907F7
            845931E5943E511DEEE51122F35D6BEACF51EB79383859792C67D5EC66B1F978
            B5EE16E4DD59F6557BA363709BB6B7ECFF00D19F67BA8A3FF30B25B8FD4FA0B3
            2C1FAB3D41A6CC6C7749BF0F237B6F6B718FD0B70BD56FA9E8BDECFF003FED17
            64F669290000003A68B09B37DDE5B07A37D71B63A775ECFC4CBE8FE95B4647A5
            5BDB9390CB18FA1A321EEF650E6EFF00537D1EF55707EAE7D7BC0C66747C5EB5
            8CDE99490CA331D497E63296FD1A1B5BFF0055F6FF0035EFFCCFFB6D76692287
            8FB7EA1D9975F5CAF2B2852EEA59ADCEC0C8A377A945958FD15AE9D9EF6BBDBE
            C7FD0FF0B5BFF9BB383D37EBD5B6319D63A961BB16BAAC63EBC6A5DBF21CF63E
            A63F25F66CF43D37B9977EAADFF835D3A4929E35FF0052BA83FF00C5DB7EAA7A
            F4FDB001377BBD2D323ED9FBBEA7F37ECFA08F9DF56FEB0E175DCAEB3F567331
            EAFDA419F6EC2CD638D45F58F4D9915598FF00A56BB6FF0083FF0049EA7E91FF
            00CDD5D5A4929E42EFAA3D6F33A87DB73B3EA37DBD1EDE997E456C2D736EB5EF
            B0645350DACF4EB6D9B3E9D567F9FF00A3A5D33EA6FD6AC4CAE8573AFE9B5D7D
            105B48AA9AAD00D76B5955D933B99EBE6E4439D67F3157ABFA6FD36F5DE24929
            C4EBDD2727AA750E8CCD8DFB0E0E51CFC8B4BA1C1F431CCC2AABAE3DFEA5D7FA
            8FFDCAF1D50EA3F51DF99D6B3336AEA56E374FEAC291D5B018C6CDE281E9B2B6
            6634B2EC6A6DAFD990CAFF009DFD37E93F4BFA2EA92494B35A1AD0D6801A0400
            340004E9249294924924A7FFD6F554924925292492494A4924925292492494A4
            924925292492494A4924925292492494A4924925292492494FFFD7F55497CAA9
            24A7EAA497CAA924A7EAA497CAA924A7EAA497CAA924A7EAA497CAA924A7EAA4
            97CAA924A7EAA497CAA924A7EAA497CAA924A7EAA497CAA924A7EAA497CAA924
            A7FFD9FFED1DC650686F746F73686F7020332E30003842494D04040000000000
            071C020000020002003842494D0425000000000010460CF28926B856DAB09C01
            A1B0A790773842494D03ED000000000010004800000001000200480000000100
            023842494D042600000000000E000000000000000000003F8000003842494D04
            0D000000000004000000783842494D04190000000000040000001E3842494D03
            F3000000000009000000000000000001003842494D040A000000000001000038
            42494D271000000000000A000100000000000000023842494D03F50000000000
            48002F66660001006C66660006000000000001002F6666000100A1999A000600
            0000000001003200000001005A00000006000000000001003500000001002D00
            0000060000000000013842494D03F80000000000700000FFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFF03E800000000FFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFF03E800000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFF03E800000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FF03E800003842494D0408000000000010000000010000024000000240000000
            003842494D041E000000000004000000003842494D041A000000000353000000
            0600000000000000000000015A000001AE0000000F004C004F0047004F002000
            63006F006D0020006100630065006E0074006F00000001000000000000000000
            00000000000000000000010000000000000000000001AE0000015A0000000000
            0000000000000000000000010000000000000000000000000000000000000010
            000000010000000000006E756C6C0000000200000006626F756E64734F626A63
            00000001000000000000526374310000000400000000546F70206C6F6E670000
            0000000000004C6566746C6F6E67000000000000000042746F6D6C6F6E670000
            015A00000000526768746C6F6E67000001AE00000006736C69636573566C4C73
            000000014F626A6300000001000000000005736C696365000000120000000773
            6C69636549446C6F6E67000000000000000767726F757049446C6F6E67000000
            00000000066F726967696E656E756D0000000C45536C6963654F726967696E00
            00000D6175746F47656E6572617465640000000054797065656E756D0000000A
            45536C6963655479706500000000496D672000000006626F756E64734F626A63
            00000001000000000000526374310000000400000000546F70206C6F6E670000
            0000000000004C6566746C6F6E67000000000000000042746F6D6C6F6E670000
            015A00000000526768746C6F6E67000001AE0000000375726C54455854000000
            010000000000006E756C6C54455854000000010000000000004D736765544558
            5400000001000000000006616C74546167544558540000000100000000000E63
            656C6C54657874497348544D4C626F6F6C010000000863656C6C546578745445
            585400000001000000000009686F727A416C69676E656E756D0000000F45536C
            696365486F727A416C69676E0000000764656661756C74000000097665727441
            6C69676E656E756D0000000F45536C69636556657274416C69676E0000000764
            656661756C740000000B6267436F6C6F7254797065656E756D0000001145536C
            6963654247436F6C6F7254797065000000004E6F6E6500000009746F704F7574
            7365746C6F6E67000000000000000A6C6566744F75747365746C6F6E67000000
            000000000C626F74746F6D4F75747365746C6F6E67000000000000000B726967
            68744F75747365746C6F6E6700000000003842494D042800000000000C000000
            013FF00000000000003842494D041100000000000101003842494D0414000000
            0000040000000B3842494D040C0000000016B600000001000000A00000008100
            0001E00000F1E00000169A00180001FFD8FFE000104A46494600010200004800
            480000FFED000C41646F62655F434D0002FFEE000E41646F6265006480000000
            01FFDB0084000C08080809080C09090C110B0A0B11150F0C0C0F151813131513
            1318110C0C0C0C0C0C110C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C
            0C0C0C0C0C0C010D0B0B0D0E0D100E0E10140E0E0E14140E0E0E0E14110C0C0C
            0C0C11110C0C0C0C0C0C110C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C
            0C0C0C0C0C0C0CFFC0001108008100A003012200021101031101FFDD0004000A
            FFC4013F0000010501010101010100000000000000030001020405060708090A
            0B0100010501010101010100000000000000010002030405060708090A0B1000
            010401030204020507060805030C330100021103042112310541516113227181
            32061491A1B14223241552C16233347282D14307259253F0E1F163733516A2B2
            83264493546445C2A3743617D255E265F2B384C3D375E3F3462794A485B495C4
            D4E4F4A5B5C5D5E5F55666768696A6B6C6D6E6F637475767778797A7B7C7D7E7
            F711000202010204040304050607070605350100021103213112044151617122
            130532819114A1B14223C152D1F0332462E1728292435315637334F1250616A2
            B283072635C2D2449354A317644555367465E2F2B384C3D375E3F34694A485B4
            95C4D4E4F4A5B5C5D5E5F55666768696A6B6C6D6E6F62737475767778797A7B7
            C7FFDA000C03010002110311003F00F554924925292492494A49259DD5BAB578
            0C0C680FC8789630F007FA4B3F91FF009F1332E5862819CCF0C62BA1094E4231
            164B6B2B331B12BF5322C0C0780793FD468F73963DDF592DB4B99838FB9CD971
            366BEC68DCF76C61F6FF009EB19F7BAEC817E5B9D6FB81B4CEBB0197B191F43D
            BFB8B4FA965615171C5C76FA58EEAB6E49A816BF406CA58CFA3EFF007FBFD4DF
            FCEFE9964CFE21933094A331831C488F7CD3E3F97FAB1FFB86FC794863311289
            CB3209FF00571E14BD53373EAC7C5CAA724B6BC9683E986B44123D4DDB8B5DED
            DAED8AD7D5ECDC8CAA2D6DEE363AA7801E7B870DDB741B7DA9F37A2B3271F129
            C770AEAA1DAB4CEAC77F39B4FF00A4574E0E29652CF4E198EE0EA9AD25A011F4
            7DAD237FF6D59C587981CC1C864780463E83394A1925287AEBF77867FD5619E4
            C2708801EA24FA8462250025E9FF009A87AA67DB8029B831AFA1CFD974921C01
            FA2EAFF7B87A963754C6BEC15126AB9C03995BE3DCD3F46CA5ED2596B1DFC841
            EA4F69BD94645272315C1A5CD6B49735E5DB59631FF9DFF095B3F4BFF1957A9B
            39ACAB9B69F4DAD6B69A9D67A700030E76E976D3B3FEDAFD1A6735CECF064241
            1289A0319DF8A3F3FABF75760E5A3960010632FDF1E3F2E8F6E92C2E87D5F756
            FAB36F6FE8F6FA4FB0C1703ED3B9E7E9ED76D5BAAEF2F9E19F189C3AFE89F9A3
            E6D6CB8A58A6632E9D7A1524924A6635249249294924924A7FFFD0F554924925
            292492494D7CECBAF0F19F90FD4307B5BDDCE3A319FDA72E36DB6CBED7DD6BB7
            5961971FE03F92DFCD5D3FD61ACD9823425AC7EF7472035AF3FF0055B57398B8
            59597BFECF5FA9E9805FA81CFD10372C3F8ACB2CF343144131038A318EA652FD
            297F8AE9F22211C7299201268C8F48F446DD9E9BF746E3F47C447CDADFD24FF2
            D5CE9DD36DCC7B6C7D6F7E3BC906C6B80323F3A5FF0099FBFF00F81A374DE897
            5D94E6E5015B282D365661C5D3EE6B7DA76FA6EFCE5D38000808725F0E392B26
            5061189A10AF54F84FAB8F895CCF3621E9C7EA91DE5D237B70B5FA763598B8AD
            C77969F4C90D2CDD1B49DCDFE71CF77FD35652496DC22211111B44708F20E6CA
            4652323B9365AF9EE7330EE7B6A1790C24D4ED4387E737877E6AE770DB835536
            656637D1758F3F67ADA1FB8346D71F41A1CC77F23D6FF04BA1CFEA187D3B19D9
            59D7331E86FD2B2C735826240DD639BEE77D16B579F3FAFE2E5DAFBB15991D41
            D63CEE7E3D4E2D99FF00B936FA189EDFE4DCB3BE25C4278E718FB94242A51FD5
            C3FAF39B7393A31944CB82C8360FAE5FD58C5EB3ECFD16DC67655B635ED2DFD2
            83EE76D7387A66C6543D4AEFAFE86FAFFEBBEAABFD3FA961645871314B8B6963
            4B0BA7DCDFA27F9CFD27E8FD9F4D7082FEAB61259815D43B1C8C801DFE662559
            7FF9F959C2BBAC6364D791EAE2D5B0EB155B6FB4FB5F337E36EF6AAB879D38E7
            12638B1C4D0CB28C8649CFFC2C7C7FDF66C9CB89C6438B24CEBC008E18C7FC67
            D05259CDC6EB9BA5D9D8E5BFBADC670FC4E5BD19B4F53046ECAA8F8FE848FF00
            D1EB75CC6DA4820660E5F5BBC835CDFC77D88C9294924924A7FFD1F554924925
            2924924948F22A3763DB483B4D8C7303B98DC36CAC0E99916F4C63B0ECC777DB
            2EBDAD66E045641D8C2EF584FD0F7BD74681998746650EA2F12C76A0F707F35E
            DFE53556E6304A728E5C67872C04A31BF96425D3FABFDF66C39444184C5C2441
            3DFD2D778B31B2DF9059BDAF6CBCD2D76F219EDADAF67E93D6FE73E933D27FF6
            3F9BB6CB5AF81F45C44ED2083A6DDDA3A3E8EF58B97D472BA474FAA97D6DADD5
            B769BDEE06BDB58FD25DF49AE6376FBBF49F43DFFE8FF49CF59F5ABABF5E2CA7
            A791D3B0012DB7AC861758FF00DFFD998B67E6FF00827E55BFF0BE87E96A51C7
            9AC709189261552989831863964F54A3EE4BF4FF00497CB0CA401038B7113137
            29C61F2CB81EA7AD7D68E91D19ECA321EEBB3AD13474FC669BB26CE63D3C7AFD
            DEED8FFD25BE9D5FCB5418DFAE5D64CDAEAFEAEE093FCDB36E4E739B2E0775AE
            9C1C3F56BDAEF65795754F56BEAD74BE818355AEE940DD7BCFEB799712FC9B5E
            753664DF7016BFD4FE73FD0EFF00E6D8B6D5B8CA32025122513B189B0D7944C4
            D10411D0BCD5BF533A263625D92EA5FD43A836AD33B35E72720BABF7D65AFBF7
            B6AFFD06AEA591B8BB5999EEBBC59D93D0B0326FF5DC1CC738CBC30ED0E3FCA1
            FF009059FF0011E467CC18CF191C511C3C32EDE6DBE53998E2128CC1A3AD8794
            4C44823C57576743E9C318B1B46E73012D21C43CBA3BD92377F6FD8B958734ED
            782D7B747B4E8411F481593CD7279397E1E320F18FD1BE8DFC3CC432DF0D8E1E
            EF67D36C36F4FC7B0EA5D5324F9C7B95954FA3B4B7A5E283FE8DA7EFD55C5D26
            124E2C64EE611FFA2E3E50064981FBC7F3524924A458A49249253FFFD2F55492
            4925292492494A40CECEC4E9F876E6E6DADA31A8697DB6BB8007FD273BF718DF
            A68AF7B2B63ACB1C18C602E73DC600035739CE2B9BC2A9DF5A732AEAF935B9BD
            1315C1FD2B1AD1B4E43C71D56FA5DEE6D3FF0095D55BEFFF00B59FE12A494E1F
            5739DF58AEC7CBEAB4BB17A4C1B307A63F47DA016EDC9EA7F9BD9965783FF6FF
            00FC29BB4761A003C02ECBA960B73B15D4980FFA5538FE6BC7D13FF935C964E2
            E4625BE9643363E246B208FDE6B960FC57165197DC372C52F9687A6076E13FD6
            753919E330E11A4C6F7BCBC958F97938DBBECEFF004CBE3738005D0386EE7077
            B56BF48EAFD472739B45BB6DADC1CE79DBB4B401F4BDBFCBDACF72C25BBF5628
            B9B65D73985B53DAD6B1E446E20B8FB3F79AA2F87CF31CF8E119CC42EE5107D3
            C23D5F2FF59939A8E318A72318995684FCD7F2FCCF4092492E8DC752E47ADB5B
            6755B994097BB6308F1B080DD3EFAD75CB23F66EFEBEEC92D22AAD8DB351A1B4
            835B76FF0051ACDEEFE5AA5F11C32CD8F1E388DF246FFAB1E195C9B3C9E418E5
            391E9035E26E3A3A94D629A59537E8D6D0D1F0036A9A492B8000001B06B1366C
            A92492454A49249253FFD3F55517BD95B1D63C86B180B9CE3C0035254957CFC1
            C7EA18776165377D190D2CB181CE6CB4F2DDD53ABB3FE9A4A797E89F5BEFC9BB
            2ADCBB68BAAB319F9B898F439A5F55751B1B663DEE6FF867B3D1B3DCAEE47D6A
            B7ECAC7538A5B7DFD31FD4581EE80D73367EAFF43DEEF7B9DBFF003F67FC2AB2
            3EAAF4DDB8E626DC7DC1B646858F6FA37526B6EDAFD1B2AFD1FA6F5587D50E9B
            841F7D151B4B697E3B689710FAAC9FD52C7BDF6FE877BBE9FF0083621AA9CECB
            EAF99D6B1713A55956EB9D43733AA63D566D6D9480D35E13AD753BD9F6E73D8F
            BEA6D7FD1FF41F69F42DF555FC8FAE94B2B65D8B86FC8A5D82DEA2E76F6B08A8
            B8D66B6B4877A97336FD16A255F53705BD3EAC3B5E6C754D733D597B496D9FD2
            29739B6FAAFC7B5DFE02CB5ECD9FA34677D53E96F11634B83F1CE1DC25CD0FA4
            9DECA76D4EADB5575B8FB3D1F4D2D548EBFAD16587299F65652FC66D16B5D7DC
            1B5BEBBC39CD3EA5555FB6D66CDBE8B2BB77DBFCDAC8EBBF582CCCC36D94618F
            5F173DB8370B1EF6801ED6D8E7B269F5B63FE87BE8F5AAFF004362B070FEABE4
            67DFD39D6DB66531ACAB2DFE95E2B6D98ACFB462D8FCD0D6E263DB874BBF47E9
            DF57D35659F56FA164D7918E325973F31C7206DB0977AF51F45F9AC736E377AB
            53CFA76ECB1332631921284809448D8FE0BA123190902411D4380CC96D976534
            4FA78FB4DA6D70636B67A55DD6D8D755458FD8CF53E85BFA4B2CFF0009FE0D6F
            E3FD65C8AFA6D37BF09B490C7938F6DAE1786D6259FA0A716DFD27A2DF5323F9
            BAB15FFA17DBF4D6374FE93D332BAAE774ECEB80C9AC8B721BBDF59FB454DAAC
            AF2BDB6D4EB36E3BEAB7F47FABFF00D756D64F45E882AFB465E6B01A1AE63F26
            CB5CD3E9647B9F45F73AFDCFA721C77B2BB6CD9FE8554E430C63194E313094AA
            2448709F4463FA2CFCD4E448819090172D0F10F51EEC723EB9EDAC598B82EBC7
            D819D45E1D636B218F0E3E88F6BF7DCCD8E43EB9F5A32CE07501D2AAD8FC4A2B
            7D992F74163EE6B2E6B6AABD3B6BB7D1A6D63EDF52DABFE0FD545FD87F56F1B7
            D19195500DC3FB3E4D6FB7613866594B6CFD28755457EA6D65DFF83295FF0055
            FA264E0FAB65C1D8CFA1ADBEEDEE15D955437D165A6AB6BA9EDC7637F476BFFC
            1ABDAB599DBF5ABD0B2E2FC6DF89877B3172B25AF82DB5E58C71AE8D9EFA69B2
            FA6B7BFD6659BFF9AA7F4689F587AB6663DB8383D3886DFD40D845FB43CB594B
            7D578A2A716B2CC8BB731957A9FA3FF08A8B7A7FD59EA2FA2F666B1D65B7398C
            739DB7D7C8C6271ACC8A697B994E46455F41994CA6EFF49558B733FA360E7E23
            316FAC16D306976A1CC2D1B5AFAEC6EDB18EFEA3D2D54E57EDBCFE946BC0EA4E
            6E667DA6CB6B706B99FABB76FBAE6E1D397FA56BDFE9FB2AF4ACFF00834F57D6
            CB722EC5A31FA7BC5B934D77D8CC879A5D587D8719F5967A7658FB6B733D4D9B
            3F9B46A3EA9E0D34B18C739B654F7D955AD2E6BDA6C8FB47E99B67DA1FF68DBF
            A6DF7FBD1B13EAEE2E365D398D738DF4D7E8EE971DD5CBAC6D6EDEFB3E8DB63E
            CF53F9D7FE7D896AA72FA7FD6CCE76207E5E2B0E4E465BF1B0EB63C80ED8EB7D
            4373FD1F6331E9A7E9D3F68B2DFF0045EA2DAE91D5D9D4EBBA6BF43231AD7D19
            1497076D7B3E96D7B637B3DCD555BF557A6B05CCA81AE9B6D190CA9A5C055702
            E77DA319DEA6EC77FE91FF00D1FD156BA4745C5E935BABC7FCEE7B0E4B8F25CE
            739EF739F65963DF658F485A9D049249153FFFD4F55492492530B8D8DA9EEA9B
            BEC0D258C2601701ED6EEFE52CAC8EA7D671A97DF760D6DAD825C7D5063FCD5A
            D66FF4DDE9C7A90766EE3747B772C3EABFB6FF00675FF6AFB37A3B46FF004F7E
            EE47D0DDED5539C94A303289C80C6323FAB1130B1FE738A2D8E5A3194809081B
            901EB3212D7F7385DAA2C36D15D84417B5AE207691288B97EB9D5FACF41AB03A
            AD6C664F426575D7D4E90D3EBD2088FB750F6BBF49533733D6A7D3FF00CFBEAE
            2D01F5CFAC37A3F53FAD97D0CAFA1D4DF4FA4E2169F5EF2E7B28AF3722D73BF4
            543EC77F34CAF7FA5FF135DB97660498C49EA03048548F996E64FD4737E7755C
            A1918E3F6B32FADD63B19CEC8A85F40C3D95657DA995FA6C731B76CFB37BFF00
            495FFC22261FD46C2C2EB54755C67534FA1937640AAAC7657ECB7199D3FECCDB
            2B7376575D8CB32BE87BECBBF9BFF0A878B93F5DBA754FEABF581F85674FAA8B
            72733131DAE1753E9B1D7B2BC7792EAEFF00A3E9D9EA5BFD4B2CFE7173757F8C
            CCEA9B4756CBCFE9F6E35CF6FAFD1E96BFED14D2F2D01F5E43BDB765D2DF7DF5
            3BF47FFA2DC8744740C3FAC9F58BACDD4E47A271B21F4E407E2B7D4DD6627ECC
            7575E67DA5DEA627A7BAEF45D8D57E95471FEA0D59787978F4759C7C9BDB6635
            2FBAAA5DFA07E0E3BBA6B19E9D19E3F5AF4ACFD332F7FA3FF7515567D64FF9B6
            7EB6E7B18DB322CEA8DA315961DB5FAB635DB5D7387F82A98C7DAFFDFD9E9FE8
            FF009C4BEACFD646E1757AFA6E3DBD2F37F68D1691674DA0D06AB71AB764B28C
            867E8DB7E26DF5BECD67F3BFCE7F368000124754DBB8FF00A876B7EDC28CEA87
            DB6C16FDA2EC50FC9693F67F5A8FB5D57E37EA56FD95DB31F16AC4F43D5FD0DD
            FA0569BF539ACFAACDFABC3218432FF5D8F7525D4E993FB41B8F661D97BFD6C6
            FF0002EAECC9F7AE6EBFADDF5D2BFAAF8DF5C321F84FC06BDA2FC1631EDB2CA8
            DBF6575BEB973BD3C8F57E856DFD17A7FA5FF805B395D67EB3F57EBF9FD27EAE
            BF1B131BA4EC6E4E5E4B1D639F758D2F14D4C1ED6D6CFA3622868677D4BA722D
            C4E8AFEB54D3955B6EC96E1B280CFE732FEDEEC9C5A1992C7D4C66DFB1B2BB5F
            9347A55FA95555DABBE5C5D9D4BAE55F5A2AC27E260DBD5FF625978B18C32EC8
            6D9636BC7AF2ED75773306CB1AC77A4F50E8DF59FADD5F5A71FA1754CEE9FD4F
            ED955A5DF6190EC6BA906C7536F3B99B58F67E93F4FF00F15FE1929EC72B2F17
            0A8764E65D5E363D71BEEB5C18C6C90C6EEB2C2D63773DDB565F5FFAE1F57FEA
            F3995F54CAF4AEB1A1ECA5AD73DE5A5DE9FA9B580FB7E97D2FDC5CAFF8C9E9B9
            FD5314BB35CEA68397461748C56BC43ACB5CD17751C8AEBDFEB3DD5FAB46251B
            BF434FAB6FD3B762D5E9B661647D69FAD793D4456FC7C3A71B166E6B4B6BC614
            D99197512E1FD1EDB1D6597B3E83D253D56364D1978D565633C5945EC6D95583
            8731C37B1C3FACD455CFFD41C6B71BEA6F49AED20B9D8E2D047EEDA5D9157FE0
            56B17409294924924A7FFFD5F55492492530B9B6BA97B697065A5A431C4480E8
            F6B8859593D3BADE4D0FA2ECBA9D5D821C3D38FC42D84945970472E923202B84
            88CA508907F7845931E5943E511DEEE51122F35D6BEACF51EB79383859792C67
            D5EC66B1F978B5EE16E4DD59F6557BA363709BB6B7ECFF00D19F67BA8A3FF30B
            25B8FD4FA0B32C1FAB3D41A6CC6C7749BF0F237B6F6B718FD0B70BD56FA9E8BD
            ECFF003FED1764F669290000003A68B09B37DDE5B07A37D71B63A775ECFC4CBE
            8FE95B4647A55BDB9390CB18FA1A321EEF650E6EFF00537D1EF55707EAE7D7BC
            0C66747C5EB58CDE99490CA331D497E63296FD1A1B5BFF0055F6FF0035EFFCCF
            FB6D766922878FB7EA1D9975F5CAF2B2852EEA59ADCEC0C8A377A945958FD15A
            E9D9EF6BBDBEC7FD0FF0B5BFF9BB383D37EBD5B6319D63A961BB16BAAC63EBC6
            A5DBF21CF63EA63F25F66CF43D37B9977EAADFF835D3A4929E35FF0052BA83FF
            00C5DB7EAA7AF4FDB001377BBD2D323ED9FBBEA7F37ECFA08F9DF56FEB0E175D
            CAEB3F567331EAFDA419F6EC2CD638D45F58F4D9915598FF00A56BB6FF0083FF
            0049EA7E91FF00CDD5D5A4929E42EFAA3D6F33A87DB73B3EA37DBD1EDE997E45
            6C2D736EB5EFB0645350DACF4EB6D9B3E9D567F9FF00A3A5D33EA6FD6AC4CAE8
            573AFE9B5D7D105B48AA9AAD00D76B5955D933B99EBE6E4439D67F3157ABFA6F
            D36F5DE24929C4EBDD2727AA750E8CCD8DFB0E0E51CFC8B4BA1C1F431CCC2AAB
            AE3DFEA5D7FA8FFDCAF1D50EA3F51DF99D6B3336AEA56E374FEAC291D5B018C6
            CDE281E9B2B66634B2EC6A6DAFD990CAFF009DFD37E93F4BFA2EA92494B35A1A
            D0D6801A0400340004E9249294924924A7FFD6F554924925292492494A492492
            5292492494A4924925292492494A4924925292492494A4924925292492494FFF
            D7F55497CAA924A7EAA497CAA924A7EAA497CAA924A7EAA497CAA924A7EAA497
            CAA924A7EAA497CAA924A7EAA497CAA924A7EAA497CAA924A7EAA497CAA924A7
            EAA497CAA924A7FFD93842494D042100000000005500000001010000000F0041
            0064006F00620065002000500068006F0074006F00730068006F007000000013
            00410064006F00620065002000500068006F0074006F00730068006F00700020
            00430053003200000001003842494D0FA00000000000F86D616E694952465200
            0000EC3842494D416E4473000000CC00000010000000010000000000006E756C
            6C0000000300000000414653746C6F6E6700000000000000004672496E566C4C
            73000000014F626A63000000010000000000006E756C6C000000010000000046
            7249446C6F6E6738F3385A0000000046537473566C4C73000000014F626A6300
            0000010000000000006E756C6C0000000400000000467349446C6F6E67000000
            00000000004146726D6C6F6E67000000000000000046734672566C4C73000000
            016C6F6E6738F3385A000000004C436E746C6F6E670000000000003842494D52
            6F6C6C0000000800000000000000003842494D0FA100000000001C6D66726900
            00000200000010000000010000000000000001000000003842494D0406000000
            0000070008000000010100FFE13A6A687474703A2F2F6E732E61646F62652E63
            6F6D2F7861702F312E302F003C3F787061636B657420626567696E3D22EFBBBF
            222069643D2257354D304D7043656869487A7265537A4E54637A6B633964223F
            3E0A3C783A786D706D65746120786D6C6E733A783D2261646F62653A6E733A6D
            6574612F2220783A786D70746B3D22332E312E312D313131223E0A2020203C72
            64663A52444620786D6C6E733A7264663D22687474703A2F2F7777772E77332E
            6F72672F313939392F30322F32322D7264662D73796E7461782D6E7323223E0A
            2020202020203C7264663A4465736372697074696F6E207264663A61626F7574
            3D22220A202020202020202020202020786D6C6E733A64633D22687474703A2F
            2F7075726C2E6F72672F64632F656C656D656E74732F312E312F223E0A202020
            2020202020203C64633A666F726D61743E696D6167652F6A7065673C2F64633A
            666F726D61743E0A2020202020203C2F7264663A4465736372697074696F6E3E
            0A2020202020203C7264663A4465736372697074696F6E207264663A61626F75
            743D22220A202020202020202020202020786D6C6E733A7861703D2268747470
            3A2F2F6E732E61646F62652E636F6D2F7861702F312E302F223E0A2020202020
            202020203C7861703A43726561746F72546F6F6C3E41646F62652050686F746F
            73686F70204353322057696E646F77733C2F7861703A43726561746F72546F6F
            6C3E0A2020202020202020203C7861703A437265617465446174653E32303130
            2D30392D30365431313A35393A33342D30333A30303C2F7861703A4372656174
            65446174653E0A2020202020202020203C7861703A4D6F64696679446174653E
            323031302D31312D32345431333A30353A33322D30323A30303C2F7861703A4D
            6F64696679446174653E0A2020202020202020203C7861703A4D657461646174
            61446174653E323031302D31312D32345431333A30353A33322D30323A30303C
            2F7861703A4D65746164617461446174653E0A2020202020203C2F7264663A44
            65736372697074696F6E3E0A2020202020203C7264663A446573637269707469
            6F6E207264663A61626F75743D22220A202020202020202020202020786D6C6E
            733A7861704D4D3D22687474703A2F2F6E732E61646F62652E636F6D2F786170
            2F312E302F6D6D2F220A202020202020202020202020786D6C6E733A73745265
            663D22687474703A2F2F6E732E61646F62652E636F6D2F7861702F312E302F73
            547970652F5265736F7572636552656623223E0A2020202020202020203C7861
            704D4D3A446F63756D656E7449443E757569643A314534383739353143374239
            44463131384631344336443037363830424543443C2F7861704D4D3A446F6375
            6D656E7449443E0A2020202020202020203C7861704D4D3A496E7374616E6365
            49443E757569643A364545443441303644434637444631314139384245454237
            42443935394635363C2F7861704D4D3A496E7374616E636549443E0A20202020
            20202020203C7861704D4D3A4465726976656446726F6D207264663A70617273
            65547970653D225265736F75726365223E0A2020202020202020202020203C73
            745265663A696E7374616E636549443E757569643A3143343837393531433742
            3944463131384631344336443037363830424543443C2F73745265663A696E73
            74616E636549443E0A2020202020202020202020203C73745265663A646F6375
            6D656E7449443E757569643A4636454135333138433742394446313138463134
            4336443037363830424543443C2F73745265663A646F63756D656E7449443E0A
            2020202020202020203C2F7861704D4D3A4465726976656446726F6D3E0A2020
            202020203C2F7264663A4465736372697074696F6E3E0A2020202020203C7264
            663A4465736372697074696F6E207264663A61626F75743D22220A2020202020
            20202020202020786D6C6E733A746966663D22687474703A2F2F6E732E61646F
            62652E636F6D2F746966662F312E302F223E0A2020202020202020203C746966
            663A4F7269656E746174696F6E3E313C2F746966663A4F7269656E746174696F
            6E3E0A2020202020202020203C746966663A585265736F6C7574696F6E3E3732
            303030302F31303030303C2F746966663A585265736F6C7574696F6E3E0A2020
            202020202020203C746966663A595265736F6C7574696F6E3E3732303030302F
            31303030303C2F746966663A595265736F6C7574696F6E3E0A20202020202020
            20203C746966663A5265736F6C7574696F6E556E69743E323C2F746966663A52
            65736F6C7574696F6E556E69743E0A2020202020202020203C746966663A4E61
            746976654469676573743E3235362C3235372C3235382C3235392C3236322C32
            37342C3237372C3238342C3533302C3533312C3238322C3238332C3239362C33
            30312C3331382C3331392C3532392C3533322C3330362C3237302C3237312C32
            37322C3330352C3331352C33333433323B374543373433323141313444413942
            32443944433635373939373033344234443C2F746966663A4E61746976654469
            676573743E0A2020202020203C2F7264663A4465736372697074696F6E3E0A20
            20202020203C7264663A4465736372697074696F6E207264663A61626F75743D
            22220A202020202020202020202020786D6C6E733A657869663D22687474703A
            2F2F6E732E61646F62652E636F6D2F657869662F312E302F223E0A2020202020
            202020203C657869663A506978656C5844696D656E73696F6E3E3433303C2F65
            7869663A506978656C5844696D656E73696F6E3E0A2020202020202020203C65
            7869663A506978656C5944696D656E73696F6E3E3334363C2F657869663A5069
            78656C5944696D656E73696F6E3E0A2020202020202020203C657869663A436F
            6C6F7253706163653E2D313C2F657869663A436F6C6F7253706163653E0A2020
            202020202020203C657869663A4E61746976654469676573743E33363836342C
            34303936302C34303936312C33373132312C33373132322C34303936322C3430
            3936332C33373531302C34303936342C33363836372C33363836382C33333433
            342C33333433372C33343835302C33343835322C33343835352C33343835362C
            33373337372C33373337382C33373337392C33373338302C33373338312C3337
            3338322C33373338332C33373338342C33373338352C33373338362C33373339
            362C34313438332C34313438342C34313438362C34313438372C34313438382C
            34313439322C34313439332C34313439352C34313732382C34313732392C3431
            3733302C34313938352C34313938362C34313938372C34313938382C34313938
            392C34313939302C34313939312C34313939322C34313939332C34313939342C
            34313939352C34313939362C34323031362C302C322C342C352C362C372C382C
            392C31302C31312C31322C31332C31342C31352C31362C31372C31382C32302C
            32322C32332C32342C32352C32362C32372C32382C33303B3038373530334135
            4144463935413439303546434146324535304138393330343C2F657869663A4E
            61746976654469676573743E0A2020202020203C2F7264663A44657363726970
            74696F6E3E0A2020202020203C7264663A4465736372697074696F6E20726466
            3A61626F75743D22220A202020202020202020202020786D6C6E733A70686F74
            6F73686F703D22687474703A2F2F6E732E61646F62652E636F6D2F70686F746F
            73686F702F312E302F223E0A2020202020202020203C70686F746F73686F703A
            436F6C6F724D6F64653E343C2F70686F746F73686F703A436F6C6F724D6F6465
            3E0A2020202020202020203C70686F746F73686F703A486973746F72792F3E0A
            2020202020203C2F7264663A4465736372697074696F6E3E0A2020203C2F7264
            663A5244463E0A3C2F783A786D706D6574613E0A202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020200A20202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020202020202020202020200A2020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20200A2020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020200A202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020200A20202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020200A2020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020200A202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020200A20202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            0A20202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020200A2020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020200A202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020200A20202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020200A2020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020202020200A202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020200A20
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020200A20202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020200A2020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020200A202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020200A20202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020202020200A2020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020202020202020200A202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            200A202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020200A20202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020200A2020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020200A202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020200A20202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020202020202020200A2020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020202020202020202020200A
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020200A202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020200A20202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020200A2020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020200A202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020200A20202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020202020202020202020200A2020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20200A2020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020200A202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020200A20202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020200A2020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020200A202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020200A20202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            0A20202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020200A2020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020200A202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020200A20202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020200A2020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020202020200A202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020200A20
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020200A20202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020200A2020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020200A202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020200A20202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020202020200A2020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020202020202020200A202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            200A202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020200A20202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020200A2020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020200A202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020200A20202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020202020202020200A2020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020202020202020202020200A
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020200A202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020200A20202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020200A2020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020200A202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020200A20202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020202020202020202020200A2020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20200A2020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020200A202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020200A20202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020200A2020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020200A202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020200A20202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            0A20202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020200A2020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020200A202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020200A20202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020200A2020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020202020200A202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020200A20
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020200A20202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020200A2020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020200A202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020200A20202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020202020200A2020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020202020202020200A202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            200A202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020200A20202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020200A2020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020200A202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020200A20202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020202020202020200A2020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020202020202020202020200A
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020200A202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020200A20202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020200A2020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020200A202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020200A20202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020202020202020202020200A2020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20200A2020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020200A202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020200A20202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020200A2020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020200A202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020200A20202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            0A20202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020200A2020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020200A202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020200A20202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020200A2020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020202020200A202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020200A20
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020200A20202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020200A2020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020200A202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020200A20202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020202020200A2020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020202020202020200A202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            200A202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020200A20202020202020202020202020202020202020202020202020
            2020200A3C3F787061636B657420656E643D2277223F3EFFEE000E41646F6265
            00644000000002FFDB0084000101010101010101010101010101010101010101
            0101010101010101010101010101010101010101010101020202020202020202
            0202030303030303030303030101010101010101010101020201020203030303
            0303030303030303030303030303030303030303030303030303030303030303
            03030303030303030303030303FFC0001408015A01AE04011100021101031101
            041100FFDD00040036FFC401A200000006020301000000000000000000000708
            06050409030A0201000B01000006030101010000000000000000000605040307
            02080109000A0B10000201030401030302030303020609750102030411051206
            21071322000831144132231509514216612433175271811862912543A1B1F026
            34720A19C1D13527E1533682F192A24454734546374763285556571AB2C2D2E2
            F2648374938465A3B3C3D3E3293866F3752A393A48494A58595A6768696A7677
            78797A85868788898A9495969798999AA4A5A6A7A8A9AAB4B5B6B7B8B9BAC4C5
            C6C7C8C9CAD4D5D6D7D8D9DAE4E5E6E7E8E9EAF4F5F6F7F8F9FA110002010302
            040403050404040606056D010203110421120531060022134151073261147108
            428123911552A162163309B124C1D14372F017E18234259253186344F1A2B226
            351954364564270A7383934674C2D2E2F255657556378485A3B3C3D3E3F3291A
            94A4B4C4D4E4F495A5B5C5D5E5F52847576638768696A6B6C6D6E6F667778797
            A7B7C7D7E7F7485868788898A8B8C8D8E8F839495969798999A9B9C9D9E9F92A
            3A4A5A6A7A8A9AAABACADAEAFAFFDA000E040100021103110400003F00F9FF00
            FBF75EEB7F8F7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EE
            BDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7
            EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF
            75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDE748A467291AB48D7E342166B
            7E185871AADC73EEE88CE422A92E7C80A9EB4481524E3E7D7BDACF11D7BBE73F
            92C462B11B4B70647239C32AE16922C5D617CA9A747797EC8491C71D41862525
            AC7F1EC59B4F2173AEF9B86D5B5ED5CAB7F3DF5F1616E8B0B8F18A82CDE19200
            6A052490D8E88371E6CE58DA2CF71DC371DFECE1B2B30BE33B4A948B51A2F894
            24AD4F0AD2BD7BD99DEACF82BDD7DA159B828281B6BE0F21B5328D89DC98BCAE
            722FE2F86AB081C0AFC5D289DE285D3F4B6AF51FF5BDE41721FDCF7DCFE769F7
            684DEED5B7DCD85D35BDCC534E5AE209000C35C5124945753543ABB8548C03D4
            1DCF7F7A8F6C7912DB67BCBCFAFBAB4DC20F1ADA58606F0664AD3B247D0091E6
            00C75EF665297F94DF65BC41EABB4F6351C8D1C64C115064EA8AC8CBEA576D70
            050BAAD717BFB9A2DFFBBBF9A5C1FAAF722C51A95A2DA4CE2BE62A644C0F5A67
            D3A84E7FEF01E47490ADB721EEAE95392F12D6870460F119EBDED4353FCA6F3E
            98E95A0EDCC3CB944A691962FE0B51F692542C6488C49F71E50B2B8B0FC7B3E9
            7FBBBA6FA26F03DCBFF761A71AACFF004CB53D3C6D417C8E4903C8F45117F781
            6CCD768B2FB7774B625C0AF8EBAC293C69A2951C4F5EF7533B9B6DE6368E7B33
            B673D433E3B3182C855E332147529E3969AAA9666864465645360C971F50C0EA
            1CFBE727316C1BAF2A6FDBB72E6F76CF0EEB653BC32A30A51D18A9C7F092352B
            702B423AE80ECDBC6DBCC3B4EDDBDED17293EDB770ACB1BA9A86475A835FB38F
            A1A83D7BDA67D91F467D7BDF605FDFBAF75EF7C8A100310C15AFA0907903FDE3
            F3EEE5480090687875EEBDEF85BF3EE9D7A9D7BDFBDFBAF75EF7EF7EEBDD7BDF
            BDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBD
            D7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF
            7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75
            EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFF00
            FFD0F9FF00FBF75EEB7F8F7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF
            75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFB
            DFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD
            7BDFBDFBAF75EF7EF7EEBDD7BD88BD7FD5FD81DA9974C0F5FED5CBEE9C9BBC71
            9871F4CCD4B49E6BE897219298C78DC742585FC93CB129FEBF8F637E4AF6EB9E
            BDC8DCD768E48E59B9DC2EC91ABC25FD38EBC0CD339586153FC52BA8F9F415E6
            DE78E51E43DB5F78E6EE60B6B0B100906561A9A9C44718AC92B7F463463F2EBD
            EED37A73F958646A92932BDDDBC23C62BA472CBB4B68A256D7FA96CD4B93CED4
            8828A8A6848FD54CB5887FD57BE817B67FDDFAD4B5DCBDD4E64506A18D9D91AE
            194D564B965C3AB11511A3A1A1D32119EB043DC8FBF9D8DB9B8DBFDB0E5B370C
            0902EEEFF4E3F9345026A91C1F212B42479AF5EF67B7E397C3FEB6E8CDBAF4B9
            0C06D8DE7BB9F3595AB4DDB93C2AD4D7C58C9EAD9B158C11D73CD4DAE8E934A3
            B08C077B9F796FECE7DDCF91FDA5D9FE906DF6B7FBD89E76FAC9204F18C4F233
            42859B590628B4A16429A882748AF58A7EF37DE339D7DD4DE166B3DDAFB6CE5D
            16D121B48A6D3199427EACB58C2B51DEA5416255683AF7B4D7CE0DBB9AC4F436
            FADE7B4B23FC3F2DB6E2C3D74304389415F8B8BFBC186A6966DA990C49C655ED
            C9E9564F2CAE3CE9240AEAC2C7DA5FBD126F9B6FB2DCDFBD72C5D18771B18A29
            23648C9962513C2ACD6D2C6F1C903AAD5DDC1705032B26926879F75ADE36BBFF
            0076795B96F986CBC6B0BD33C64B4A7C395BE9E660B771CC254B957A6845EC65
            90A329A8A75EF74D1F1B7E587657446E4C99C3C58FDC54BBFB2F8B6DDC99DA59
            B2399C998A7D17A5C9AC8D5F1CCDE76B8612EA6E6D7F7CB5F627EF1FCEFED56F
            F78B6F6F0EE769BC5EC325DFD478B25CBBD746B4995CC8642AE70EB202782D4D
            7AE94FBD5EC0724FBB1B36DEBBAC93D95C6D36F2FD2181963862D4B5EE8A8232
            A348E1A283CE9D7BDECD9435495D4341905825A6190A1A2AF586A418A7A78EBA
            9A2A9114D148AB24534425D0EAC2E181B807DF752DA7FA9B78A7D0CAACA0D194
            86151C181A1047983423875C3ABA81AD6EAEECDA55730CAF1D572AC518AD5483
            420D2A083914A123AF7B97FF001A1F4FF7DC7B73A4FD7BDEBEBFCCFF0068E0F0
            5DF588CE62282BE92BB786CDC7E5371D4D446E31D5F98A1A9ABC2C52E33D2A9C
            E2E829C4E0172D3EA63626DEF8EDF7FAE5EDBB69F75F67DEAC6D5D2EB73DB524
            9DBBB43BC4C605D350175089103843FC25854927AF9F718E60DD377F692FB6BD
            C2EE192DB6DDCE48ADD548F12385D527225CD7FB5924F0EA051280569D7BDD69
            3924DC8B5C703FC3F1EF054F1E14EB347AF7BE803626F603FD7B5FFDEBDEBAD8
            1D7BDDED7C13C5FC7CEF6E8C8FAFB72F586DECA6E8EBDA9962CF4B95844D5992
            FE3D24B3D2E771F90A77A6AC8974D378648DB52C6635209D7C75E7EE996DED37
            BB7ED05B7296F1C956536E9B1BE8B959A38E432198BBA5C2BD04949154A100F6
            18C668475CB1FBD5EE1EF07B53EE9B738EC7CF97906C3BC460C0226D2917D3AA
            ABC1246C190FC7AD5850B6A6A81A7AF7B08BB4FF00978E1723DFB53B13616E0A
            4D8D80DD5B2B23BA3AFA8F312D5E5FF88E7713A465B052547DBD34B4F0D31F59
            F12D44891FD01F719F3FFDCBF60BEF752F365E5BDFA2D9B67BDDADEE2CA26D73
            07BA89809A23A8868E050EB276B4AEA86BA714EA44E43FBE26E167ED141CD7CD
            BB349BA6F161BA476BB83C0121F0E09BFB1B80BA98333534D18C4ACDF897AF7B
            227DC7F167BB7A365A99379ECFAA970503809BAF06BFC5F6DC9196581269ABA9
            417C6C7239D0AB5894CEC4F09EF123DD1FBB9FBAFED299EE799397649B6046A7
            D6DB567B5230033381AE1049A28B848589F854F5951EDC7BF1ED8FBA51429CB1
            CC518DD5866D27FD1B90684902363494802AC6169540E2DD7BD96CF704F530F5
            EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDF
            BAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7B
            DFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EE
            BDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7
            FFD1F9FF00FBF75EEB7F8F7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF
            75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFB
            DFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD
            7BDBBE3E82BB2B5F498BC5D1D4E4B215D3474F4545454F25455554C4930C54F0
            C21E499E427E807FBD7B5D61B75FEED7D6DB6ED56725CEE133848E38D4BBBB1E
            01540249F901D31777769616B35EDF5CA43671A96777211554712CC48007CC9E
            BDEEDABE377F2CDC96720A2DDBDFD5755B7B1D388EA69B6062E5F1E7AAE123C9
            10CD56C64A62E391483E241E4B7D4A9F7D1DF64BEE2D3EE115A7317BC52BC303
            00CBB744DA5E8463EAA65CA115CC509D63833A9A8EB9F3EF47DF7AC76896EF97
            BDA3B78EF2F54956DC2515B743C0F8286865A7F13767A2B0CF5EF7711B2F61EC
            CEB9C152EDCD8DB6F13B6B09489A61A3C652C50AB92CDA9AA25B796A6466258B
            393727DF4BB96F95B97B9436AB6D8F96766B7B1DAA11458A1408A3CEBDA2A493
            C59AAC49A924F5CE3E66E6CE65E73DD66DE79AB7AB8BEDCE439795CB53180A38
            281C00031D7BDB955EE5DBB8FCCD0EDEACCE6321CFE56E68307F7511CBD4C6A0
            9330A043F726244075395D0BC9F6BE4DCF6E8AF6DF6C7BE857729519A388BA89
            1D53E264427532AD2A5941029424748ADF64DE6EF6DBBDE2DB6A9DB68B7FED27
            D07C1527F0F887B6A4F05AD4F0EBDEEBD3E5D7CE4DB7B168B7275275757E4AAB
            B47F89C9B7B3F9EA3A395E9762431B8832F554652D2576729FD51A2A5D51FD5A
            B8F7861F789FBD56C7C9F16E7C85C8FB949273EB49F4F34B1C4EEBB786349252
            481E24F183FA71A0601E85CE029CC4FBBB7DD5F7AE6BBBD93DC2E7CB3853913C
            017105BBB80F7C48D50ABF111C0D8625B2C314A1A8F7B31FB53059FDF9F16EBB
            6AE470FB92B3319CEBADC382C1FF007F658BFBC5BAEA6BB0552FB7B716655D98
            504D94CBD6A98D1CEA448958FD7DCE7B66DDB9733FB27B86C53C37D3DE5CECB3
            5BA3EE253EAAE0BDB94496E3888DE46A390E75A543364750BEFDBAED3CA5EFD5
            A6FF0069B8D8C5B6DA6F56F3CFF400FD35A2A4EBF516F0E3F5162890EA230C59
            9470EBDEF5A9DB5B73278EECBC1ED3CAE1B20F98A4DDB4189ADC14139A2C9356
            C7928A966A28EA6DAA92A048960E3E8791EF861CBBCBFB858FB8DB272D6EBB44
            EDB9C5BAC30CB6E8C6394BACC15915C7C2D5E0E3871EBB63BBEF56375C99BA6F
            D61B9C236E936E9268E723C48846622EAE54FC4B4C91E7C3AF7BDB931D4AD458
            EC7D23C53C0D4941474CD0D4CED55534F253534313535454B5CD554C72865925
            FF0076302DF9F7F4636ABA2DE0401A8100A162ED4A532C492C680771249E249E
            BE792F27173797970B22B2C92BB55574AB0662752AFE15228557F08A2F975EF6
            9BDF3BFB6675AEDDA9DD9BF770D0ED9C15295592BEBE4B79653CC70D243FE7AA
            A694F0A8819BD93F34735F2EF25ECF75BF733EEF6F63B3C340D2CCC11416C05F
            32CEDE4AA0B37903D1DF2AF2973373B6F30F2FF296CD2DF6ED2644718E03CD9C
            F0451E6C683AF7BA03F97DDF73FCBDDF586C5F54EC9CDE476F6C7C754C543345
            8D96B73F933573A7DD5754D25124925263926654894F1FDA366623DF203EF1FE
            ED5CFDE5799F6BD93DB2E55BDBDD9F698DDC3AC0C6799A42AAEE6340C5225ED0
            8AC7513A9C85C2AF5CBEEE9ED2C5F777E53DD2F79FB99ED21DDF74990C80CAA9
            6F16853A235772A1E42012EDFED56A141EBDECB8F6CFC6EEDFE91C1ED7DC5D8D
            B567C1E337782B8B91A786768AAFC3F73F61908A266FB5AE929959C4679D2A7F
            A7B82FDC6F627DC9F6A367D8F7FE73D9D6DF6FBF2510AC89218E4D3AC433053D
            92140CDA4D476B8E2A7A993903DE8F6E7DCEDD37DD9F92F7F4BBBDDB88F1400C
            B55AE9F1232477C61A8BA87991E4457DEC02E41B1B83C7F51FD7EB7F70E9AF9F
            52A75EF767DFCAC69D9BBD374D5FF1BA3A0F1F5EE468FF00834932C7559B3519
            9C2CFF00E4B03E932FD8FDA97722EEB6FE97F79F3FDDF5037FAE9735DE7EF28E
            341B232186BDD297B8B770CAA7888BC3CB0C8D407063D6107DFC6603DA8D8ADF
            F75C92D77989FC60B55834C33AF7B0E1E26BD2B5C135F3A75EF777FD81D7BB77
            B33013EDDCE9969265BD4623378B9FED7716DAAF453F6D98C256476AAA5AA865
            01BD274BDACDEFAADCD7CAFB67366D52EDBB889164F8A29A362934128F866825
            198E543C1811E86AA48EB977CA1CE3BCF236EF16F3B5059233DB3412AEBB7B98
            CFC50CE87B5D1863391C475EF64EBA1379772E07B5F727417C959B2DB9CE5B17
            95AAEAACFE6E1C75463778ED8DBD54697215390A64FF00395F5D43594AFA9D2E
            1FC8ADFA6FEF1DBDA2E62F72F67E7AE64F69FDE1ADEF8B0CB26D37A560D17B67
            6B2049CCC22C78DA6E2DDDD5D41EE75E014BE487BB5CB7EDAEEDEDFEC9EEDFB2
            51DBD8FD3CF12EEB6F034AB259DCDC2EA8D6363C123749568A694D0CBF175EF6
            88F915FCB6F61F600ADDCBD3B2D175F6EF958CB36DD9018F66E4E5239488202D
            86A8A86B9BA031973FA7D827DEBFB94725F3B25E6FBEDF84D9399DAADA147F89
            4C7CF542A098493F8E1EDA9AB4678F427F673EFA7CD7CA5F4BB27B931CBBC72E
            AE05C8CDEC63D5AB89D57FA44353F175EF748FD91D5BBEBA9372D4ED2EC0DB95
            F80CCD2924475711FB7AA8DC1F1D55155A86A7ABA52196CF1B73FE07DF29F9FB
            DBCE70F6D37C9797F9CB6392D2F80AA92018E54F278A45ED914E6854E0E182B5
            475D40E4BE79E54F70764839839477986F36C93F121EE43E6B221EE461E6187F
            2CF5EF61AB7D7FD87FBEFF0078F606E8587AF7BEBDFBAD75EF7EF7EEBDD7BDFB
            DFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD
            7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7
            EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75E
            F7EF7EEBDD7BDFFFD2F9FF00FBF75EEB7F8F7EF7EEBDD7BDFBDFBAF75EF7EF7E
            EBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF
            7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDF6A2E6
            DEF629E7D7BAF7B147ABBAA77C771EEDA0D95B0B095198CCE4251AE46575A0C6
            D2DC192BF295823F0D152442E5D8DC9B580278F63DF6EFDB6E6DF74B98AD3963
            93B6B6B8BE90D598D4430A79C93494D31C6A3ED663DAAACC55483B9EB9FB95BD
            B7E5EBCE67E6DDCD2DB6D8971C0C923794712541776E000FB4902A7AF7BD88FE
            2FFC39EBDF8E78D8324F152EECECBA9A71FC4F785753214A092503CB45B629A5
            F20C5D245FA7CE6F5129BB6A8D5BC6BDABF62BEED5C95ECAEDD6F730C42FB9CE
            44FD7BD91454123BA3B753FD945E5C4C8F56D6D46D038E7EFA7DE439BFDE5BC9
            6C237936EE4747FD2B34635900E125D30A78AE78F86291A6005765D6DEF67118
            924937D44F279FAFF523DE460C014E1D63828A00070EBDEC817CFCF925BD7A03
            65ECFA4EBC9F1F41B9B7BD7E62925CA55D2A55D4E1B198DA5A593EF3194B2CA6
            1357354D59457963963017E97F788FF7BAF7C39A3D9AE52D8CF270B65DF375B8
            92212CABE2B4291C7A9A48E32743392C801915D054D509229971F748F657967D
            DCE65E63BAE718669B63DAE2858448E5166965671A256035680A952A8C8C6BC6
            9D7BDD206CAF903D8DB5BB4A1ED9ACDD7B972BBA644AA8325975C863DB355343
            5F0C90D5D1D2D7E670D9FA6A0A79239585A3A6D289754D3EF953CA7EF773C6C3
            EE445EE46E7BF5E5F6F84324D29784CCD13D6B1A3DC5B5D4712807B4242028C2
            05EBA8BCCDED1F266FFC86FEDF5B6C16506C00A3470F872782B246415768E09A
            DDE420806AD2D4B7736AEBDEED4B01F1F7B6B07947F959D7F9D9B7DD56EBA88F
            3DBB3AFBB0F676D48F73EF1D907C559575346CB4555438EDC7958A3F2434B145
            048BE956A873F5E8D6D7ECF73CECDBE37DE039237F9774B9DD1239EF76DDC2CA
            D63BABDB2203958A48A3096F74E815E38447092691C9704960D817BC7BC1EDEE
            EB603D80E6FDA9369B7DBD0DBDA6E1B75E5D9B5B3BD1A9115C6B5924B7889D2F
            2BBC8A725615191EF6ACF937F3EB65EDDD8181ABE95DC531ECACD2C3534D8A96
            8A195367D14915452E471FBAE86A35087358B9E3D10C0A0AA4B1ABDDA3051CCF
            DF1FBDF72D72AF23D99F6EF778A7E79BC0BA6178D58DA8A95945E4249F0E58CD
            54424EAF15416D5082240F7B1FF749E66DDF9BF76B6F73B665FEA55A96569439
            5378E0ABC725A3AF182553A9E43928C568AE432FBDD28ED3DDF908BB3F6EEF7C
            C57CD5B925DE18CCFE4F215929966A897F8AC557595134B3105B5FAADF4014FF
            004BFBE5672B7366E31FB99CBFCEBBBDFBCBB97EF786E6599DBB99BC6569199B
            D0E7E40795053AE9C6FF00CBD672F246F3CAFB6DA24766DB6CB6F146834AAA98
            8A22A81E98A71EBDEF6DBABCFE3171136EAA9A84870630F2EE692A99BF6A3C49
            A0FE2FE7047A195E93F491FAEFC7D7DFD129BFB2B7DADB736B94FA08E2F10C95
            1A7C302A64AFA05EE27C875F3D76FB4DF1DC63D86184B6E9F522D82F9997C4F0
            B4FA821F8D7879F5EF7AB97C92F919BFBBFB7864EAF7167E5AADA78BCB643FBA
            1B7E9611478AC6630CCF0D24C94AA5A696AE5A6552F24CEEFA8B5881E9F7C15F
            7EFDF2E6BF7839B373FAFDE19B942DAF25FA1B645F0E248F514490AD09795D00
            2CF2333024AA155ED1DDBF663D99E52F68F96ACEDB66DA163DFE7B78FEB2766D
            72CB2D01705F8040F5D288156801209CF5EF684E9DEE4DF1D15BE6837E75F642
            0A5CC5024F4CD156254CB8DC951D40B494193A5A6ABA696A699EC4D83A907F4B
            03CFB067B61EE8F357B47CD11736729CF17D60468E48660CF6F3A360A4C8AF1B
            328346521D1959558107A157B8DEDBF2BFBABCAD77CA5CDD6864DAE521832155
            96375E1244CCAE15C7AE922848229D7BDAFBE43FCA3EC6F9295DB7EA37AFF09A
            0A3DBD4D2A5160B6EC75F458735B38FF0029CA4B49575D90F2574AA742CA5CB2
            47700F24FB187BD7F784E78F7CA5D94733476D6BB758A9296F6BE32C2657F8A5
            65965949934F6A124E856655342D509FB3DEC4F24FB296BBAC1CAE2E26B9BC90
            179EE4C6F3685F8620E91C748C712A065A848C0A7BD80780C165B73E6713B7B0
            544F90CCE6EB69B1F8CA18CC092D65654C8B0434F0CB3B45123BBDC02CCA3F37
            FE90FEC1B16E7CCFBCED9B06C76AD71BBDDCCB145102A0BBB9A0505CAA827D58
            81F3EA58DD775B1D8F6DBFDE775B95876DB689A49642090888353310012401E8
            09EBDECD5F7EF4F7637C4FDEDD739EA5A0ABD8194ACDBD4393C5E4F159FF00E2
            B3A6E5C524233E1EAC51522C1531BD742B253E8960656203CA858FBC91F79FDB
            8E6FFBBBF35720F3272FA1DA6E26B1478A7B7BA371FE37001F54198C7181FDAA
            2B44CB244EAC407914B0102FB4DEE47257BFDCB3CE7B5CF791EEFB7C7792452C
            52DBF84A6DA527E9E89ADCB2908C564D4B202A0958D80EBDECC67517CB3DD3DF
            7DEDB0FF00D22EFA93AA72387DAB5F80D95B876E9FB6C157EF0AB8D1696AF7FE
            3B272555066319939BD32C4BF6C0136474B8F7387B5BF793DE7DE0F75F952D79
            D3995B97EEADB6F961B296D1F45BDC5F4813FE4A104C5A19D240088E15F04092
            81248CB2B2C37EE17DDFB60F69FDA9E6DFEA5F297EFF00B2B9BF8EE2F6DEE7BE
            78ECD09D6BB7C9104921962142AE7C5A815656A75EF676ABBE397C82DEDF223A
            FF00B07B3BB0B6B556D4EBEA49EA71D99EBEA1ACDA19EA8ABA8F1D44D869B0D5
            F51B869CE32AAAB5095FEEDBCB0A83A413E9CADB9F67BDDBE66F79392B9D79D3
            9DB6C7E5BD8A191A07DBA19ECAE64964D1AA09A1964BC436EC451CFD492E8AAA
            5031C6305AFBD1ECFF002BFB37CDFC9FC8DC9D7E9BFEF122AC90EE1225E40AAB
            55132CD1ADBB78AAB4283C11A1CFC440CFBDD83B106E40B0FA5AE7FE27FC3DE5
            70AF99CF587C070F5EBDEC29EE1E97EBCEF3DA93ED2EC3C24393A5D121C66521
            094F9CDBF5656D1D5E1F23A4C90BADEE6270D03FF6939F600F717DB0E4DF74F6
            09F9779CB684B8B46A947189A1720812C325098E45E35CAB502BABAD548FFDB8
            F7339C7DABDFE3E60E4EDD1A09EA04B1355A0B84AE5268EB461FD214917F0B63
            AF7BD71FE4EFC5ADE1F1A7734543959D33DB433534E36A6EBA78441157C69A5B
            EDB214DAD8D165E089BF71159D1C0D4AD6E0714BDFFF00BBCF32FB17BC402EEE
            16F3952F2575B5BA03496A0D5E1CC95EC9D471A128CA35A102AABD9AF637DF7E
            5BF7B36392EB6F8CDAF315B2AFD5DAB1A98C9C6B8DA83C4858FC2C40607B5856
            84FBD95422DF9FF8D7BC76EA75229D7BDF5EFDD6BAF7BF7BF75EEBDEFDEFDD7B
            AF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDE
            FDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEB
            DEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BFFD3
            F9FF00FBF75EEB7F8F7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF
            7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBA
            F75EF7EF7EEBDD7BDFBDFBAF75EF7DDAFF00EBFF00BC5BFDEFDFBADD3AF7B187
            A73A677C779EF8C6EC5D898F92AEBEACAC95F909EEB8EC1E2D4A7DD65F295049
            5A7A5811B820DE47B2AF2DEE49F6B3DAEE69F7779A2D395B95ACF54E68D34CD5
            F0ADA104069A523200268A83B9DA888093D007DC9F71F95FDABE56BDE6AE69BD
            F0ECE314441FDA4F291DB0C4BC59D8FE416ACD403AF7BD96FE3E7C7AD8FF001D
            364C1B5B69D38ACCBD5470CFBA375CF0AAE4B70E43C63593E9F253E3E27BAC11
            29D2ABF5E49BF757D9EF677953D9AE568797B972DC1B87A35CDC381E35CCA053
            C49187051911C40E98D702A4B31E257BBFEF0F347BCBCCF2EFBBFCBE16DB192B
            6B68A7F4EDE3AE3E4D230CC8E4549F9014F7B1EFFC2DCFF5FE9FD3DCB1D44BD7
            BDF2F75EB5D7BD93EF9A3F1DAB3E44754B61F6C438F1BFB6CE41333B626AF78A
            996A636062CAE1E4AD94810FDF42AA6224E80EA357D7DE3AFDE73D98B9F7A3DB
            B9368DA0C2BCCF6932CF68D21A29618922D401D0254C16380EA84E2A7AC8CFBB
            3FBC96FECEF3F7EF0DF259BFAA37D0986E8460B1523314C1071F0DAA1BF16926
            9D7BDD407C5EF8BFBDB75F60ECBDC34AF88A99B66F6F53E1B7C6DBAFA26C8261
            719B659B2796C965BC824C7CF8FA97A66A4892EDE59E4503EBEF9DBF77BFBB9F
            356EBCDDCB5CD0F3DA97D9F9A7E9B70B3917C46852D034B33CA6A632B214F022
            009D523A9AD2A7AE8CFBEBEFA72CF2EF28732ED1702E11373E5C69AC6E637F0C
            CD25D0F0A28A1A52459143899DB1A23563E5D7BDEC3FBA31794CC6D9CDE136EE
            7A6DA796AEC4D55161F70D0D2C53CB83AA9A130C55D152BDA368E2BDCA5BF4FE
            9F7D89DEEC6EF71D9F73B0DBF706B3BF9A1748E65557689D94859151FB5990D1
            80382450F5C72D86FEC36DDF36BDCF79DA5770DBE2B8479ADDD8A89D14EA3196
            1904FAFAF1EBDEE933E737C67DB9D27D19D475589963CB67B1FBB73B41BC7777
            DA1A7AFDD99EDDD4D3E66A72359248CF2F862FE05A2189FF00CD7AADFA9BDF2F
            3EF69EC7EC5EDAFB39C817D6149B7B8378963BBBB65026BC9AFA279E49A6356F
            F44B6EC5D45515801924B74F7EEB3EF76F5EE87BA7EE25BDFC66DF699B6E824B
            3B4D5AA3B482D1D6158D00016ADF51A9D80EFEDAE1475EF753A750B736D37B7F
            66C6FCD87D79F7CE2A9078F0EB3E7AF7B35F8CF99BDF141D579DEA1A8DD672DB
            5735868703049928527CAE1B0D17811F1F8CC86AF2C504D4F04716972DA234B0
            FAFBC8EDB7EF4BEEDD97206EBEDE5C6F11DD6D5716A2DD25952B716F084F0CC7
            1C8A56AA633A06B0E556B4A13D40D79F76EF6A2EF9FB6AF71A2E5F16FCC16D72
            6E0889B4C534C6A4492C7952CACCCF51A6AC6AD5A75EF6536F6F78E1D4F3523A
            F7BF5CFF0053EFDD6AA7AF7BEBF37F7EEBDE75EBDED45B72313E7F0B14B97FE0
            424CAD0C0F9A2F3A2E2637AB8E37C8F921BCCBF65AF5FA2E6C3D9D72FDBADC6F
            DB35BC9BA0B047BB894DC92C1600CE0196ABDE3C3AEBC6453A2FDDDCC7B4EE52
            AD87D5B2C12110501F188527C2A376F7FC39C67AF7BBFDC860F1B559BEBDF8C5
            F2622C7F6CEC1DE585197E93EE03532D2EE7C86468F1B47575787CC3C321AA86
            ABF87D6492D3546AF1D442D1C6DA981B766EF769DBAFB74E56F64FDE7821E63E
            56DDADDE4D9F7594913CD736D0A9960B858CD63B858DDE48AEE37D12C45237D5
            2D49E49DA6EB7B06D7CE3EFA7B1EF372F736EDB73E0EF7B3E957B58E3795D526
            8430D0C9E246AB2C74D51B8775D28457DEC33D8DF063AB3AAFE47EDBA0CD65F0
            7D91B6375526E6C9E036764A4AA873DB50E0196AB1F93AA921904394FB49934B
            82AA86DCEA3EE3EE4EFBA57217B7FEF159BDE5DDBEE9B35DC73CD6965742B3DB
            B4252449451A93A26AF0F53AA7710D42453A1B7347DEA39F39F7D96DF2F36CDB
            AEB65DFAC24B58A7BC8C2B4175E3D56489030AC3AC1D40824FA53AF7BB65602F
            CDACB6B7F451FEF5F8F7D03CF5CFA04F979F5EF7D9E7F3F5E6DF5B7E7FDEBDEB
            AAF0F2EBDEF8FF00AFC7FB0E2FEFDD5BAF7BAD3FE681B0F706E9E98DB5B93054
            9519083646E6390CF454F1B48D4388ACC754D19CACACBFA21A7AB9230FF8556B
            9FA7BC22FBF872A6F3CC3ED26DDBB6D76E658768DCD6E2E0004910B432C4D263
            F0C6CC8589C05258F0EB36FEE2DCD9B4EC5EE56F9B26E970914DBA58F876E588
            1AE64915FC215F3640C47A9141C7AF7BA124C265E6C5D466E1C6E424C2D25447
            4755964A697F8753D54EA5E3A59EA845E3496455B04637FF006DEF8F916C9BCC
            FB4DC6FB16DB3B6CB0C8B1BCE118C28EC2AA8CF4D218F9027AEB236E3B7A5F45
            B5BDEC4BB8C885D622CA246453466095D45479903AF7B62208B13F9BFF005FC7
            D7D957A74B3AF7BEBDEBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBD
            FBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7
            BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7E
            EBDD7BDFBDFBAF75EF7EF7EEBDD7BDFF00FFD4F9FF00FBF75EEB7F8F7EF7EEBD
            D7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF
            7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDF605CDBDF
            BAF75EF6AED9DB53706FBDCF85DA1B631D3E533D9FC852E371B41047ADE492A5
            C460C841BC70477D52331D08A096E2FEC45CABCADBCF3AF30ED3CB1CBD64D71B
            CDECCB1C6801392685988F8510559DCD02202C4803A26E61DFF68E55D9373E61
            DF6F52DF69B485A59646228154571EAC7805152C680024F5EF7B39FC5EF8DBB7
            3E3875FC1B7A8962C86F0CCA53576F5DC442F92BB20B11FF0020A57500438AC6
            06290A7D58DD9893EFBCFEC47B2DB0FB27C976FB1D8526DEA70B25EDCE901A79
            E9C171510C75290AF92D58F7BB1EB875EFAFBD7BCFBD1CDD26EF725A1E5BB62C
            9656FE51C75FED1C7E2965A02EDE428AB41D7BD996B71FEC793F9FAF1FEBFB9B
            7A847AF7BF7FC57FA5FF00AF1EFDD7BAF7BC724F04053CF510D3791FC511A9A8
            8E996591C8F1C48659630F213F455FCFBA33220059850903D73FB0F1F2F33D5D
            229650DE142CF4153A54B500E24D01A0F99EBDEF155AD44B495D0D2B44957514
            15D4D4F2D44724914753534D2D3C52CD1C6F1BC91C32481982956207D7F3EEB7
            31C925BCB1C2E16423B4D2A01E20918AF962A2A3151D396ED0A5C5AC938636E9
            2A33052012AAC18852410090282B51F2EBDEC25E82EA38BA3FAC713B017271E6
            EB60C8667379CCCC54DF66992CC676BE4AEAB9A9E22D2C9152C5A8244ACCCC17
            F537B8EFDA9F6F61F6CB92EC39592FDAEEE1649A69A62823F167B895E695C47A
            9B402CFA402CC42AAD493D485EEE7B8927BA7CF5B8F381B036B6AF0C30C1096D
            6638608C220638058E59C8005780EBDEC6336FF1FF006DFEDCF1F5FA7B927A8D
            BAF7B02FE437C7DDB7F23F60B6C4DCD5B92C50A6C9C39AC365F1CE0BE3F394B4
            D53434734D4F329A5AB8648AB5E278997532B9D043598453EF1FB4FCB5EF3726
            4BC9FCC971710C0275B886584812433A2BAAC9A5832C8BA6475647142AC6855C
            2B2CABECEFBBDBCFB2FCDA39AB65B482E049018278641892066591C2B0EE4605
            1595C1A02A3502B507DEF589ED9D812F567636F1EBB9F2F479D9768E6AAF1336
            5F1DFB54D91FB60034B123791E12790C859ACCA7DF063DCAE496F6EB9EB99F92
            A4DC92F1B6DB8F0BC6452AAE4056074963A48D5A597536960C3575DC9E40E6D8
            F9F392F96F9C22DBE4B48F71B559843250BA07AE188A03C2A0802A2869D7BD86
            3EC0DD0BBAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEF92B152082458DC5B
            8E7FD7FAFD3DEC1A107AF75EF660701F23FB4B17BD3666FCC9E7A7DD799EBCC4
            D6E2B6645B8DE7C8D06056AB0F5588A3A9A5A48DE1513E363A95922BF0658535
            5C0D3EE69D93DFBF7176EE6EE55E75DD3773BA6EBB25ACF0592DDD5E2B712DBB
            C01D515901640C1C13F198D359217A8AF75F66B90EFF0096799B952CB684DBF6
            BDE6E2396F4DB058E49CACC9332B390C6921528D4E0AEFA685ABD7BDDBDFC17D
            CBF1B2094E4317D8D53BA7BFB7EC0F26E3AFDF1E4A1CFF00926FDEAADB7839AA
            5E4A56A21316234BF9261FED365F7D2AFBACEF1EC81696FF0067E756DD3DD6DE
            17C4BC96F8917A5BFB492089580510A49560B133B4940C490AAA9CEEFBD5EC9E
            F5CA82CEFB92E3B0F68B687A5B47634920A0C25C4E14070FA683B942A7DA4B1F
            7BB3B0199B48425AD6FA1FAF03FD7B83EF38AA00D448A758304851A8B63AF7B0
            BB74EFFA2395CF75BEC9DD7B213B9E8F0432D8ADA9BA26A8F122C83FC94E420A
            3A9A2A9D1329D5A525596DEAB3016F60ADE39B2CE6BBDD394F96B7DDB7FD7012
            CFC78ADE776700357C379A28984DE0B114253B82F7014191DEC3CA17236FDA79
            DB9A360DD0FB6725DF832DD5A85A923E211B3ABAD470A942B5C5475EF60C54FC
            9BDD5B13218EC7F76F41F606C2A29E718FAFDEFB7A5877C6CE8AB8463C9544D0
            52D2D7D2E2A5725833EB744FADF9F71AB7BCDCC1CBF796969EE0FB5FB9D8594B
            208FEB2D0AEE3668C694795E00278A239EF7B7EDC6AA549126C1EC66C1CD9697
            B79ED77BB9B3EED74ABE24763701AC6F0A5709FA8CD1BCA060814563C298EBDE
            C78DE9BBB6AE3BAD337BE723413EF2D88303357E429F078B8F71AE5F6ED543A2
            ACFF000B7BC55F4C69247F3C127ABC5A8153F4F729F30F316C565CA3BB6FF7D0
            35FEC0966F24B1C510B8334057F502C3C26531924A8043286041C831372C72EE
            FF0079CEFB5F2B595DAED9CD7F5612369E536C61B84354FD5198DB581E1BAE35
            E921871EBDED03B3317D01DE5D4193C06C0C56D4C97596E88A7A5C961B6DE228
            70AB455760CFF7587A38A1931D96A3948756D170EBC123D84B97A1F697DCAF6E
            E6DBB962CF6DB8F6FEFE378DE1B78D2186AC68EA63448FC2991941CA2BAB2AB8
            E00916F335FF00BBDED67B8D63BBF37DFEE10F3D5832B4735CCCF3974E034CCE
            58490B8ED23550A9A100F5EF7AE5FC96E8DC8FC7BED7CDEC2AEAEA6C9E3CA479
            BDB991A79E19CD4EDFC84B3AD07DF451492FDAE422F03C5244E755D35580607D
            F12BDF9F696EBD99F70B71E5396E84FB74882E2D24AF735B48CEA8251C564428
            C8E0E1A9AD7B5D7AECBFB27EE9597BBFC81B67375ADA3C175A8C3711B29012E2
            30A64D0580D71B6A0C8C31434AD54F5EF65E3DC2FD4B3D7BDFBDFBAF75EF7EF7
            EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75E
            F7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFB
            AF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7FFFD5F9FF00
            FBF75EEB7F8F7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EE
            BDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7
            EF7EEBDD7BDE4E74817BFA87A3D5C1E7FD61CFBD7A9A7E7D6C79F5EF77E3FCB8
            3E32C5B1369C5DE1BBF1EA7786F2A3236853D54204D82DA5563D5915D77F1D6E
            7939561CA53F02C58FBEC2FDCAFD878B9379622F733992C97FAD5BB435B70E3B
            EDACD802B4078497029239014888A21C338EB93BF7D0F7BDF9AB7F93DADE5DBC
            FF0090EEDB2D6F194E27BB5E11638A5B9C11C0C95390A3AF7BB432C7803E83F3
            7FC9B7E3FAFBCF2C71F3EB0529E7E7D7BDF2F7AEABD7BDF56FF7DF9FF5C7E7DE
            FAB75EF60677775E60FB471F85DB798FE350263B3341BBEA73181C9434F53B6E
            9F6C6AAE8A5969CCA259464B41882804C84DF8B7B00F3FF26ED9CF3B5D9EC9BA
            35D25B457905D2CD03F86F14B6D278A8D5C921C82854235416269A41EA53F6BF
            9C774E44BCDCF7ADB45ABB4D6D25A2C33C6596E5AEBF4C80C0507875D75A80BF
            3AF5EF621EC8DF7B7FB17089B876ECB5AF472FDBF913218DABC4D74125453455
            7109A82BE2826025A49D5D1F4E8647054DBD88F97B7EDB39936CB7DD36A794D9
            B814F123961700AAB8D492A238AAB2B0C51948209041E81DCD1CA9BBF26EE8FB
            3EF31C42E57550C7224A8C158A1D32465970EA548AD411439EBDED60781F5E7F
            DB1FF6DF93ECEFA0E0EBDECB27CA3ED1DDFD23D7B55DA3B6E6AECAC388AAA0A1
            3B3A0DBF1E4715947AB982CB5DB833719FBCC050534474AC91A90CF65FA9F709
            FBEBCFDBCFB5BC977DCF9B5D94B782C42EAB5588B2C864902EB9A600BC112035
            67180748A316149CBD87E43E5DF7479C20E43DE638ADE5B98E47FAC6B831CB16
            81511DBC27B2E247392AC45054F01D7BD92BE96F91F93ECDEC3CA4FF0025BB47
            2BD4357498EBF58F5FFDB1DA58AACA5DDD8BC94126E9C9E5268E35C8D76060B3
            631A7D01266130BB281EF1B3DAAF7BF75E75E76BF7F79F9B64E56B816FAB6BDB
            0836292457914886EA59A553F50630A45B0919151AB2F86CC574E4EFB9DECB58
            F22F275843EC8F225BF31DBCB3FF00BB3DC350BC951AD248985AC51293E1C73B
            545C88EA4A0311C357AF7BAD8F961D5BB63AA7B62B70FB377D0EC3DB79CC651E
            E7A0DC5257D1E4EBA66CB79A4A8A7AFAFA192582AAB23901D4F7BBDEFF005F78
            0DF78FF6FB64F6F3DC59ACB97B9A5B77DAEF6D96EC4CF2A4F26A959F52C92C7D
            B21AAEB57C160C0900F59A9EC173DEFBEE07B7F6DB9732F2AFEE6DEAD677B592
            D846F122F83A42B471C803221520053F0D29D7BD95CF700F53575EF7EF7EEBDD
            7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF6EB8DA46C857E3E8566A7A67ADA
            DA5A24AAAB94434D01AB992013D44C6C62822690BBB13E9417FF001F6BB6FB43
            B86E16560B71147E3CC91EB90E945D6C1753B1E082B563E4013D3177702CED2E
            6F1A2771146CFA506A76D209A2A8E2C69451E64D3AF7BB8DEB5FE56B97C7E776
            E6E6DC9DC58C5C7D254E37368768632BDB2ACB1786AE9A3A5ABAF1494979245B
            194161A7917F7D36E45FB82DF6CFBFED5BEEF1EE4563B69D264FA388AB928CAE
            2933B9D20D3E2084D0D40EB9C7CEDF7F1DB6EF6ADE765D8FDB7B837D224909FA
            C963F0AA6A8C5D23D4C401C14D0D707AF7B3C7F347B3297AE3A2B7108B70EE0C
            1EF5DCF352E0B60546DC92A533559B9CD5534A6259A9636290352348B2DF4862
            EA3F55BDE597DE5F9E5391BDABDEE6B3DDEE6CF98EF82DB6DFF4C1FC77BA720C
            691680D42749A96EDD27483A996B8B5F765E479F9D3DD7D98C9B3D9DD72BD82B
            4FB82DC8530A5B6961521CE5B5E929C680127B6BD7BDD1575F6E44A5EE8C9C7F
            25B39BDB0D2E6B17578FCE6E89A5C90DE7B5F717F0F32ED7DC1E4B7DF1970D91
            5865F139D0CA2CFE9E3DF27F92798AE6D3DD9DCE1F7EB7ADD2CAEEEAD9A1B8BC
            7332DF595CAC75B29C3203223412786C010CB4A6B565AA9EAB737ECF24BEDAD9
            3FB29B66D5711DB4D1C905A8117D15D5BF894BAB7A7F6604D1975D63209AA9AF
            5EF63AFC6CF943F21F23B9C50E67BC76DC3B731D8F9A6CA63BB7F71E2B1B419B
            C5C893F96871591CE5C365655E2160DAD4DAE6DF597BD81FBC1FBC9BAF318879
            8BDD3DA86C16C81A64DE2E20B733C79ECB79E40AFE370A1A9502864D4BDAD157
            BD5EC4FB3B67B0B5D6DDED65EB6F734A04526D16D2C92412822924B1C07108FC
            60AD08AD0573D7BD849D27F2CF7F747F65C998872D9ADC1D7EF9DCE4D98D8555
            9935787C95064A5A88DDA9CCBAE916AE213078E450A8FA3FA37B8C3DB4FBCB73
            7FB5FEE0DF5E9DCEF6FF00909EFAE4CB606E04919499DC87898D516443A5D5D0
            2A39041ED66EA42F743EEFBCA5EE8F24AED926DF6D69CDCB690AC17EB0849A37
            88291AA947D069A59092541C7701D7BDA2705BBAB36CE1777F616C1EE9A9EB9C
            E66770574749D65861BAA2CC56E2EAEA9E449A6CAE3E97FBBB4F4D4F1CBA479A
            646216C3D8736BE6CB8E5EDA79B79F3923DDF9360DE6F2FE531ED102DDF8EF1B
            49A9499A24FA65D2A7B0B1A9D3A6A090089F75E5EB7DF772E5CE51E6CF6D63DE
            B68B7B342FB9CFF4AD0C72AAD081148E6E1999854E842A2B53D7BD839474BB9F
            7FEE6C763698E4F736EADCB948A8A9639A69AB6BF215F919BC512EB96467BCD3
            4B7662C140249B0B7B88AD6DF9979F798ACEC61373B97336E172B1A066692596
            591A806A724E49CB13419268075235D5C6C7CA7B25CDEDC182CB63B2819DC801
            238E28D6A700000003000A9E02A7AF7B81B876FE676A66F2DB7370505462F338
            5AC9E83278FAA8FC53D254D2B98E68A488903F59FF0059B9B7B45BEEC9BB72C6
            F1B8EC1BED8C96DBC5A4AD14B13E191D78A91C38F022A08C8E946D3BAEDDBF6D
            963BCED176971B5DCC4B245221AABA30AAB03F67F9BAF7B4EFB27E8C3AF7BF7B
            F75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF
            7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFD
            D7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BFFFD6F9FF00
            FBF75EEB7F8F7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EE
            BDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7
            EF7EEBDD7BD9BBF86DD0D3F7F771E1B0B5F4AF2ECDDB861DC7BDAA14B245FC2A
            92556A7C6BCA191E397335510854ADC85D67DE47FDD77DA093DDCF7376EB5BEB
            72DCA9B695BABD3F85915BF4E0C329ADC382869911876FC3D405F790F76A3F68
            FDB6DCB74B59D57996F6B6F64BC4F8AE332814A110A12E6B8AE91E7D7BDECF10
            414D494F4F4B491474D494B0C74D4B4F08090C34B02086186316014451A5BDF7
            9238D62458E350B1A8000028001C0003007000790EB8692CB35C4D34F71217B8
            762CCCD92598D4B1FB49AF5EF79FF3FEFBFDB7BDF4D75EF7EF7EEBDD7BDF1FF6
            36BFFC6BFD8FBB75BEBDED0F4BB2E9F1393DF5B931CF257EE0DEDE196A62CDD5
            54FF000A89292905252E3228A2D4683187977F17A8B393EC8EDF6582C2EF7ADC
            AD5A492F6F0A1224919D018E311A2A2E422712CAABDCCCCC6A69414DC7334DB8
            58F2AECB7AA22DA36BD414C08BE292EFADE524FF00692F92EAC5001D7BDA8701
            45518EC2E331D51458BC74B45454D4868709E47C5D28A685618A9E8E4A90B2C9
            0C50A2AA97B371ECC76E88DB58DA42D1471948D574A5422850005404021140A0
            C0A01E5D13EED730DE6E77D790DD4F324B2B3EB9A8256D4751670B500924934C
            67AF7B2F5F2ABE4450FC78EB1C9EE7A2930194DE4D53414181DB390AE0259E4A
            D9E28EA2BA4A5864FBA961C7D316974D82B116623DC3BEFD7BC367ECDF206E7C
            CC82DA7DF418D2DADA594234CCF22A12157BCA4685A472A06140D40B0EA60F61
            3D9DB9F78B9E6C763BB4BCB7E5A11C925C5CC71E142292A8188D00C8D44AF115
            A81D7BDD5AD77F331DF29B5669A8B111577616E29ABE2DC0D99D336C6C062E17
            FB7C1536D3DB2AC60157F6E564AAA9A805A59AE4DFDE045EFDFD37E8B9655F6A
            D815F9E6EE690CE662C6CADA20CEB025AC6242CEC50A995A53467043075D2133
            C6D7EE45CA677F8E3BBDC5A2E4FB358CDB886AB7D3CA4033B5DDD53568D5558A
            38F0B1E050F5EF75C5BD77B6E6EC1DCD94DDFBCF2F5799CFE666F256D754C84C
            9E88C450C3046088E9A929E13A238900445E001EF05F9C79C798F9F798771E68
            E6CDCDEEF7BB96D4EEC7000C2A228A04441DAA8A02A8E03ACCDE5AE59D8F9436
            5B1E5EE5CDBA3B5D9EDD691C68302A6A49272CCC4966662598F135EBDED2BE4D
            6DEB6D4029555697D3A470BFAB916078E6FEC2ECCC78B9D431EB8E8F683C8003
            E5D7BDC4F75EBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BD
            FBDFBAF75EF7B437C70F92BD4BBF7A7F64564FBF36F603318CC763F6B57E1F76
            E631B85CC7F14C4D24503086927957EE6966B7ED489E97BFFAAF7DFAF67FDECF
            6F39D790796773B6E62B6B7B8F023B7961B89A18A64B88D111D0A3BA96D446A4
            65043AB023CC0E1B7BD1EC87B87CA7EE2F34410F295EDE6D93CD25D4735A432C
            D0F852B93DCC076B2FE356CAFD943D7BD950F98BDA541F2172FB1BA0FE3DD655
            6F1EC4C56FB6C96672987A7AB8B15B52A71314D47F713E78C5E18568A49A5334
            C8C634296F53597DE3F7DE4F9EE3F776FB62F66FD9EBB6DC79DEDF7959AE2680
            388B6F36CAE86496E82684085DC314620152A4B3D10E40FDDB790EEFD9DDB79A
            FDDBF78208F6DE4EB8DA7C28629995A5BA59595F48801A92E1542230D4DAAB40
            B56EBDEC53EA2FE5D1D63B432106ECED7CAD576FEF2A85F3E460CCC64ED75C84
            F19FB967A3935D46623427D2F50FFA85EDEC67EDB7DCD3903972ECF3173F4F2F
            32F354A354AD7947B6F158779581ABE27757499D9F1DDA14E0007DC5FBE673CF
            325A4BB0FB7FB7C7CB9CB8874C6D09FF001AF0D4F680E28B0934C88D7863575E
            F73BE607C36C3F6BF5AE1E93A87686D7C16F5D9F5717F0AA3A2A5A5C24194C1F
            DAC54AD8696A63448D4512448F0EB207D56E3DAEFBC9FDDB2C3DCAE46DBED391
            768DBECB99F6D64FA60B1C5023C20686B767441450BA4C4082AA529DA189E92F
            DDCFEF27B8F2073AEE73FB8FCC37F79CAFB9447C5791DE7315C6A2E260A4D7BC
            92AFA734CD0F5EF74EBBC3E157C9BD8F49357E6FAA73D25340D4A923E1052EE0
            72D52DA632949879AB6A2450D6D6550E9FED581F7CCEE61FBAA7BF1CB5612EE5
            75C8934F691D2BF4D24572F52C1411142EF211539A26064D17AE8E72E7DE5FD8
            FE68B98AD36BF70ACC4EE188136BB71DA33569D6351F2AB67CABD7BD9F1F89FF
            00053A7FB47A5E2DC5D9786DFD8ADF4F9EC8D06422A99EBB6E9A08A865D11470
            63A6847DC53CD1FABCACB7BFF4F7981F77EFBA3FB6DCE9ED8D8EEDCFDCBDBC43
            CD924F324C2579AD1E231C855523888D250AE93ADD58B3569A6857AC50FBC07D
            EABDC4E42F729F65E47DC7689F95859C5223284B9F119C558B481BB581C69534
            A7AF5EF6773AD3E0EF407536F6C1760ECFC3EE18F71EDD155250CF95DC35393A
            66AAAAA69295AAA4A59808BC890CD25ADC0D7FE03DE52F227DD6BD9DF6E399B6
            CE6DE58D8A78F7CB54758DDEE679141910C6CE51DD975E8660A40006A345AD29
            8C1CEDF7A5F773DC1E58DDF94798F71B36D9AF74890456EB1B69560FA438CD0B
            2AFCF14EBDEC897F342E825A3AFC5F7FEDEA654A6CCC94F80DF91C2151465BC6
            462B30CAAA0B9AE8D0C521FA0745FF0055EF117EFE9ECE476FFBBBDDFD92D428
            2C96D7E14002A7B6DA73E649A782E69E51935D44F5959F717F769AEECAFF00DA
            2DE27266B5569EC49A9FD1AFEAC3F2F0D8EB51E8CDE9D7BDD39E96FA696FF6C7
            DF33287D3AE8B75EF7C7DEBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BD
            FBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEB
            DD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7E
            F7EEBDD7BDFF00FFD7F9FF00FBF75EEB7F8F7EF7EEBDD7BDFBDFBAF75EF7EF7E
            EBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF
            7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDDD0FF0029996353DC51979934D1ED
            B965269B452F8C545482CD5E6D770C798CB7E9E74F1EFA8FFDDDB30FDDFEE4C0
            55B5F8F68D529DB4D138C3D32D8F86B819F3EB9B7FDE071B98FDB570AA6B2DC8
            1DD56AE94E09FF003F538E2BD7BDDCB2F3CA9575E344919BA1FF00007EB6B7BE
            979F2F5F3078F5CD838C3020F983C7AF7BE7FF0014F75EABD7BDFBFE45FD3DFB
            AF75EF7EE7DFBAF75EF7EF7EEBDD7BD908F9DFF296BFA036663B6CECD307FA41
            EC0A5AE1475931E76E6DF8F552D4E6529AD69AAAA6A3C90D3B5C889A366B1E3D
            E24FDEC7DFE9FD9BE57B2DAB97648CF3B6E81D61273F4F10A07B92BC49AB058A
            B82F562084A1CB4FBA8FB0F69EEDF325EEFBCCA1BFA9FB4489AD070B9B83DEB0
            96FC28AB479052AC0AAE327AF7BD75B2798CAE6656ADCBE472394AA90C923546
            42B27AD9099242D2E992A2491C0663CFBE2AEE5BC6E7BCDC35E6F1B9DC5DDE31
            24BCD2348F526A72E49CF9F5D8FB3B0B2DBA05B7B0B38A0B71401635545C0A0C
            2803AF7B6772598B1045FE97F6584D4D7A55D7BDF1F7AEBDD7BDFBDFBAF75EF7
            EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF
            75EF660BE3774B673BF3B6B6FEC6C1D4D2E3FC8FFC672B92AB1AA1C7E2316D1C
            F5F5421051AA2609E944160CC7FD8FB997D88F6B772F76FDC5D9F9676EB8582D
            E2FF0018B89586AD1044CBA885FC4EEC5511702AC09C0EA2BF79BDCDDA7DA5E4
            0DE39B77481E60A04514498324F282B1AD7F0AD72CDE401F3EBDEF69EC36070D
            B7A969697178DC5523D351D3507DED16231B4153551D3451C5E4AC96929A3925
            92A5A3D726A66F59249279F7DFEDBB67DBB6C8952C6CA38A8B43A4004F9F952B
            EB5A64F90EB831B96EBB96F13DC5C5FDEDC48AF2B49A1E6924552C49A2076200
            5068B40314141D7BDBD7FBEFF7DFE3ECC7A2DEBDEF87D3FDF7F4FF007B1EF7D5
            B8F5EF7952496220C523C6C3F31BC91D8FD0F208FCFBD1547043A823E601E9B6
            48E41491015F9807AF7BE2496E4F07EA7E9F43CF3C5BDD85070EAC0531E5D7BD
            F12401FEB5BFA9FAFBDE49EB6057AF7B41F66EC7C2F6875FEEDEBDCFC71498FD
            D185AAC7B58F88C353247AA86AA190DFC32C15A11C32D9858FB0CF38F2A6DDCE
            BCADBEF2AEEF01936CBFB592090548203823502320A1A3A9F26507A16723F34E
            E7C8BCDFCBDCE1B43B0BBB1B9593D6AA0D24423CC326A5A1C67AF7BD4BB766D9
            CBECCDCDB8769666231E4F6DE62BF095CA01656A9C6D5CB472C916ABBB413B43
            AD1BE8CA411C1F7F3A5CD9CB7B9F277336FDCA9BC425373DBEEA5B7704115313
            94D401CE97A6B43E6A41183D7D05F2FEF765CC9B1ED1CC1B6316DBEF6DA29A3F
            5D3220700FA30AD187935475EF698F0CDFF1CA4FF921BFE29EC37D1B50FA1EBD
            EFC62947D62907FAE8DFF14F7EEBDA4FA1EBDEFDE297FE39C9FF002437FC53DF
            BAF50FA75EF7D78A4FF8E6FF00F2437FC53DFBAF50FA75EF7D1471F5461FEBA9
            FF008A7BF75EA1F4EBDEF8FBF75AEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BA
            F7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEF
            DD7BAF7BF7BF75EEBDEFFFD0F9FF00FBF75EEB7F8F7EF7EEBDD7BDFBDFBAF75E
            F7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFB
            AF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDDB77F2FBDD3F61D1DF29B11
            4741533E4F15B5A3DCD4F25330D7396A59E861A58DA226459BCDCADBF1EFA59F
            726E63FA3F6BBDEBB0B3B476DCADD0DC0231AF5DA5C2A28F30434269FE9BAC01
            FBDDEC1F57EE87B07B85CDDC696371B81B560C30BDEB2339AE0AD0D3AF7BBA2D
            91164A1D99B45335098330BB6F0A32913732C75C682292A524373793537F5FAF
            BE9B6C66F5B67DAFF788A5FF00D347E20AD407D0BAC57CE8D51D733B9A1ECA4E
            65E616DB25D5B69BD9BC23E453C42148F953AF7B552A966502E49FA0FCFD3E96
            E49F6664802A787440CC15493C3AF7B6AA5CCE1B2159558FC76670D5F90A193C
            590A0A0CA5056D7D1C91FD63ABA2A69A4A9A5B1FC3AADBDA5B7DC2C6E26B9B68
            2F2392E2134740C0B464F93806AA69E4474613EDBB95A5B417979B6DCC56928A
            C724914891B83E68EC02B7FB527AF7B75D12024053A81B7D0F12017FC8BDC7D7
            FD6F6AAABEBDBFE4E906A4A71C7F93AF7B26FF0029FE63EC8F8DD4FF00C08D2C
            9B97B27258DFBEC2EDF8814A0A18A4942435DB8AA94830D3C8E0E88D353CBA0F
            E91CFBC6EF7F3EF29CA7EC7DA4563711B5EF38DD40D25BDA2D42E9A945927970
            2288B2B500AC8FA08014778C91F617EEDDCCFEF54DFBD7EA16C792A19FC39AE0
            E649180A98EDD3F130C6A66A2A547138EBDEF5F3EE6EE9DFBDF5BC66DE9BFB22
            2BB2469CD162E928D0438FC3E2FEE67A88B178D814168E9A1A8AA62012CCC598
            B35CDC71A3DD5F75F9BBDDFE647E65E6EBA469554C70C68BA62B787597114638
            900924BBB166396249EBAFBEDAFB67CA7ED4F2D47CB1CA36462B30DAE4663AA4
            9A5D214CB2B79BB055180000000075EF60D1B5F8FF007DFD7DC65D48078F5EF7
            D7BF75AEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7
            BAF7BF7BF75EEBDEF9A00C74FD2FF9FF00607FDB7BD8152075B1C0F5EF6B2DAF
            B2F726F292BA1DB78F6AE971F47255D4C66AE8692434F12912346B5B554E6774
            8C16213559158FE3D8A796B9379939C5EFA1E5ADBBEA64823D6E3C48D0E91924
            091D7510016216A42A93D11EF7CC9B372DC76B2EF579E0C3348114E8761A8F00
            742B6904D055A82A467AF7BB34FE58DD2DBE66EC3ACEEA92318BD8B84A0CC6DF
            134EAA25DC994AB0B0D463B16072F0D094D73CBFA545945CF1EF3BBEE1DED873
            67F5AEFBDCE9E1FA6E554B59ED632D93712B3206D02BF044C9DCE705E88A70C4
            6107DF93DCAE558393A0F6C564F1F9AEEA686E34AF0B6892A56494F9192B48D3
            89F88D052BEF77A10DE7A88E8E9D1A7AA948F1D2C0BE5A9958DB508A0883CB25
            FF00A283C8F7D5F28C10CAD88C7E23C001EA4D00FCFAE5808A4601829D24D01A
            1A57C857D7AE999554B310AAA0B3331015540B9249E0003DAD71BD6FBF32A92B
            D1ED2CB01095D432890E05CB3282A625CC3D0BCF195FCA2B2F3EC07CD1EE87B6
            FC90233CDDCF9B56DDAD4B289AE630CCA3F85756A635C000124E054F43EE56F6
            A3DCAE7694C5CA7C91BA5F90402D05B4B222D7F8A40BA14F99AB8A0A13419E89
            D77D7F30BF835F18286A2BBBF3E58744759FDACAB04D8CCF7636DD9371099885
            1147B57195B5FB9677B9FA25235BF3ED7347D03BCE7F03566476FE3E395A3152
            825AEABAB811AC5C2C7153A524932FE144BA49FCFB84AE3EF8FECC4D7526DFCA
            3FBEF9937250DFA7B5EDF71707B46092C88BA4FAAB1A0153414ACDD65F735F78
            E3B58770E6E8B68E5BDBDA947DD772B5B6E269F0AB4AD51E98AF006B5A561EEA
            FF00852CFF002D08B703ED6E8FAAF91BF2F736B4E24107C5AF8F1BEFB1203552
            1714F8F33E520DACEF555053D3E249574906FC8F6E7375375F606A3C7BA7B361
            80AABEAA149B0B89AA7F47A0A2D43E42A805FA90A849B587BAC7EFAFBD3CC714
            573C89F75CDE25DB9E949772BDB5DB9C1AF76BB66696455F4622A7F87A7CFB0D
            ECEEC2F736FCE5F79CD93EBE1CBC5B5D8DEEE429E4167468E06727041A28FE2E
            B0627F9AFF00F32FEE220FC75FE45FF23C61F22B19C26F0F931DDFD67F1DA912
            39253A6B32FB4B73632A370434A6986B0219649751D3A7FAC5921F8F38A78F5C
            D9DDC532025BC136E87A6665E2C5E9DB194326ABFF0065987B3013FDF1B77BBD
            7158720ECDB539074CAF7B7B731834ED6D096D1BB2F9952A091824749A383EE7
            BB56DB324BB873D6EFB9A12B5116D7B7C5267E21AC5C4D183C46A5AD388E94B4
            199FF8521765C8247D9BFCAA7E32E12B62D421CE67BE417756FEC3B792DE29A3
            DBED8AD9159378F9BA543C77FE9F4F7164DF5D4142CD162FAA532886303CD99A
            4C3B371F4BAE42A72B31FD4751FD4C3EBECC9FDB7FBC2EE37A975B8FDE452CAC
            F5660DBF6682314C7C325CCD76C0800E9D5AB26A6B4A7486DFDCAFBBDED3B6F8
            3B4FB0971717E08A497FBE5E4B52357C49690DAA509230A470A0A74B28BE157F
            38ADE5510567627F38EC0EC4A5921A94AEDB1D11F063A86869E37A9FB500D06E
            CEC0DC9B97303ED638A4F133D2EA0F26A6D560BEF0FF00A5CC450696DB9D59B4
            B0D55148248A691290451A06B48628F1B87A16462A6C08716F66175EC96F7BB8
            75DFFDFDE75B881934910CF6368C4F11536D6311AD78D32DC0923A2787DF0E5B
            B2B84B9DBBD88E4C475E064B7BDBC6A914CFD6DFCC08F9302074AEA6FE555DAB
            9DA39E3ED3FE6CDFCCD77856D6C2D157C9B2FB5BABFA671B2FAC189E9319D7FD
            494926319105984150A24E750FC7BA9CF9EFF32BB93A17796DDAFD95D71D254F
            B6F7C63EAEAAB32D5BD7D4795CB55EE5A36FB6AD8AB6BEB6426A5E0A56A79236
            0357AB9FC7BE66FDF73D90DBB9139D39779A36DB9BFB8B0DD6D424B35CDC3CD3
            C9736DA559A47393AE1316A0005346C6493D2BFB99FBFB7DCEDC89BBF2F5DD9D
            9457BB4DE37870C30AC31476B393246238E320040FE2A50D4D052B4E8C9EC5FE
            5F5D6DB468A1A6CEF77FCC6ED1A9A6869A9E9B27D89F2C3B967AB862A797EE1F
            FC9B686E4DA1889E7ACA96679E69695E7935692FE30AAB5C33FF00359F99AD4E
            B4D43BD366E221888112E37AB7AFE368A21CA53ABD4E02A1BC6BF43F9B0FA9F7
            847FBB2D3F849FCFACC06E6BDD9B8346BF62FF009C9E9EA5FE5E5F142AB395DB
            8EBF65EFCCA65725249356B663E40FC89CBD04D34BFAE65C2E4BB5AAB0B04BFD
            1A3A742BFD9B7B60C97F33CF99F97A56A3AEECDC44B4ECC8EC8BD71D7119D48C
            0A1D49B595B823F07DD86DB683F01FDA7A6FFAD1BC1FF464FF00791D2C76B7C2
            CF8D7B2F2C99CDB5D7D5D8FCA4704B4E952FD83D99900219C69953EDF27BCAB2
            949607EA5091F83ED3C7F989FCB336FF008C8B8BFA1FA75FF5FF0017FC7FC7B3
            EF7FBBED7F80FED3FE7EB5FD67DDFF00DFEBFEF0BFE6E84C1D19D5E3E9B76A7E
            B7FF008F97759E7FADCE72F7F6DF2FCFFF0094F2E46972AFD818D35D470CB053
            C9FDC4D86AB1C5385322F886DCF137E91624123F16F7EFDDF6B42341A7DA7FCF
            D7BFACDBC541F1D6A3FA0BFE6E9CE2EA4D81062EAF0D161275C6D74D1CF5507F
            1CDC2CD2CB17E87FB96CB1AA4B5F90AE01FCDFDB456FCDEF90F98C9364B3DB9B
            059EF34460ABA1C8EC8D9DF635901050C53434984A66034358156561F5BFBDFD
            0DB0140A41F5A9FF003F5A1CCBBA96D4F2230F3055687F60AF4F98AD93B6F074
            30E3B15455345494EFE48523CB661E447D5AAE2A65AF92A4827EA0B907FA7B4B
            CBF2163C8D14F4F9FE9BE9ECED6C91AC34D96ABDB3534B5F454EB22388698E3F
            234906904372C8CDEA3CFBB7D350F6CEE07A57AA9DE8480F8DB65BBB7912B903
            A7E6A3733452C75D5B0A47A8BD3ABC12C3396520794D4D3CF38D24DC0474171E
            DBAAFB9F6C64259C54F45F54D252554D44D34787C765A82A618298224D1D0553
            656A3ED9AAF492EC55BD478B7BD881C53FC61EBD36775B672756D16E1091C050
            FE47CBAE7153C912A06ADAA98A0705A614B7935B5C17F153442F1FD16D6E3EB7
            F61F6E6C9F5E56E3E9A3DABB5B3B83CA09A46ACAAC8EE18F2944D13CACD1C505
            28C753C9178E3217533B136BFB7104A09D6E08FB3A49712583C6A2DAD9D24AE4
            96A8FD94EA400F76D4CA471A4052A471EAD44BB06B9FA702DFE3ED03EDDE9075
            CBDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7
            EEBDD7BDFBDFBAF75EF7FFD1F9FF00FBF75EEB7F8F7EF7EEBDD7BDFBDFBAF75E
            F7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFB
            AF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BD984E95EDA97AB711D969065
            3214551BAF6C52E1A969A883983272C593A7AA6A7AE22442902C31B5D94EAE6C
            3FC676F66FDD3FF5B2DB7DC364BC952EF70DBE3862455D4B248250D493228A10
            B062181D2C54713D459EE4FB7F0F3DDF7243DC59432DBEDF7ED33349F146A626
            4D518A1AB6A23071E67AF7BDA1BAFF0075D1EFAD81B2B7AE39248287756D3C16
            769219BFCF2C557431308DAFFDA8F437BEEEF28EFF0069CD3CAFCBFCC7615FA2
            BFB38674A8A10B3C6B2AD7E7DE01FB3AE14F3872FDCF2A737F33F2BDEB07BADB
            F709E0765E04A484547DB51D7BD96CF9D1DB159D49F1EB716470F94AEC16EADC
            B5F8DDB9B63278F0DF734D5B2CC2B6B8ACC01FB53FC26965D2FF0086D36F57B8
            5FEF4DEE25CFB6DECEF316EFB5EED2D9F305CBC56B69246A4B2CD2386241184A
            411CF47380D4F51D4D7F756F6FADFDC3F78368B4DCAC22BBD82C6196E6EA293E
            1640BE1C78FC7FACE955F315AE3AF7BD71F6D7646FBD99B925DDFB637667309B
            9E779A4A9CED1E426190AA9AA18C931AD91D9D6AFCD25CB79430279F7C48E5FF
            007079DF9539827E6AE5FE69BCB5E61958B493AC8C5E42C6AFE26AA894139224
            0C2BD76677CE4DE55E64D9539777DE5FB5BAD8D400B03C6BE1A85C2E9029A348
            C0D14C63875EF63275377D77B41BFF000D8BC3F6C6F0A6977AEECDBD479B6ABC
            CCB5D1D4FDC6669D2565FE20D53140ADE56B8882065F4F22C3DCB5ED67BD9EF2
            8E7AD976CB2F727720BBCEED6A971E2CA660DE25C28621671208F0C41F0F412B
            D9F0D0751C7B85ED3FB553729EE57DB8F20EDAEBB5EDF70F085844657442C40F
            D3D25BE114D55A1CE0D4F5EF6617F99B6DECAD1FC9013BD3D5554594D8B83AEA
            49111E412525209E92A66023040449E13ABE814FD6DEE56FBF86D37DFEBC9B75
            EAC123C371B342EB40480229254938569A48D4DC000C0F020F510FDC7B77B0BA
            F653C14744960DD6E2370481467D0EA33E6430A71AF975EF75AFEF06FACCAEBD
            EFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF7
            5EEBDEFDEFDD7BAF7BED6D7E7FDF707FC47BF75B1D7BD895D6FD3DDA9DBF9883
            05D61D7FBB37C64EA275A658B6EE12BB21042EDF43595D14268A8230072F3C91
            A01F53EDB9268A215924007FABCBCFA576B637978DA6D6DDDF3C40C7E6DC07E6
            7A496F8DFDB17AC76C6577AF646F3DABB036760A926AFCDEEADE9B8315B636EE
            268A042F35564B359AABA2C75153C482E5A49140F76B5D33FC93FE4BEF25C6E5
            BB33726D2E9CC6D4A4A6B28EA2B24DD1BC28E36530AA8C760E48F0A4CB1B1BAB
            64D0D8D987B4C9BABFD4C50EDF1CAF7723048F45753349D8A800AB16909D0155
            75313A69DD4E8FE3E542B0BDC6EF7714368885DF20E955EE2CC4908A140D4589
            21695EA847E46FFC29C7F96074C66729B1FA9F797617CC7ED0A4C7CD578ED9DF
            17361E5F7F62B25511C2D398137F4B1E3F684B4F0C2A1E79A86A321E28C83A18
            F1EEFDBABBA07E3EFC69EBBDB1D71519819A4DA78BA6A578F35582AB2D90A894
            892A7292ED8C32F98AD6CCC58068A6545206A25757BEAE7B6FBEFDEF776E4AE5
            BE4DF6B3DACDBF94F95ED2C05BADF6EA5BC732A025E6D0C0346F2392C124B291
            351259D870E617B89B17DD1F6BE76DF79DFDD0F74AFF009A79A27BDD66CF6855
            5B558C80120698164758C0EE65BF85A841F0C79933C6FCF8FF008521FF003024
            A9FF0064F7E06F54FC0FEA2DCB8F866DB9DC9F292A2BB27BE31F4F3E930E5A87
            1DB945153E422A9898BA84D8F5E8AB6D2EC6C4AF25EEEDA181864A0D99B5257A
            78C324527868F018D690708E29E359AB9E353FA83451B1FF0079F724C1F75AF7
            4F9C1D2F3DE6FBC7EFB76F25B8492D76B22C62AB535AB1887833A53500CD6E8C
            D82683B3A8AAF7EF49ED5726F896FECD7DDBF97ACA41745D6EB730770B82ABF0
            3A86ABC4E68AD4178EAA6A054D1BA12309FC853E77FC966A3CBFF334FE72BF28
            BB4293218E31EE4E9DF8CF587A5BAF455CF79278A97218F5C66DDAEA489F4AA6
            BD9F03695363EA27D87793EEEEC0C8B46D4B558CC1A057D498DA186ABCDE4FA3
            4B5193FBD915A3536050462FCDAFCFB937943EE8DF77CE4BF0E5B4E4186FAF95
            40F1AF99AE9D8E2AC5252610EC45498E35F3D2029A7518738FDEEBDFDE7213C1
            79EE05CD9EDEF8F02C556CA355F240621E315030034CD51424939E8F6FC73FF8
            4F07F292F8DAD83C9E1FE2B603B5B79E0E67AA5DFDDF798CB76B6E1C9D5B9B9A
            BCB62B37511EC5AAA91FEA970F1DC8B9BB73EC38CA6773B9A89E9F2F9ACBE561
            924699A972393ACACA3491AEDAE1A5A89A4813EA40D2A001C0F7909B6ED9B66C
            F0C506D3B6DBDA5B46A15161892201470501154003D3AC7CDC379DDB77B9179B
            AEE77173741ABE24B23C9213C092EE4B569C4935F5EADE361F57F5A75662CE0F
            AC7AEF62F5C610956387D87B4B01B431659155118E3F6F63F1D484AA2800E8E0
            003DB52A4718B46A117FA0FF0079FA0B11ED71666356353D1696773576A9E975
            EFBB0FF7AFF917173EF5D6BAF7BF7FBEFF00587FBD7BF75BEBDEFDF9FC5EC7FA
            7D3FD81FC7BF7975AF2F975EF75F9FCC9FAFD378FC76973F040F364FAFF3D439
            9A7E3FCCE33256C7E5DCDB530171093FD747BC3FFBEDF267F59FD95DCB7582D3
            C4BFDA2E23B90C38AC75F0E6FCB43EA3FE97ACBDFB94737372EFBC6BB3CB32AD
            96F167242DF3962FD4847FC7C7FB6EBDEF5CAF7C49EBB1FD7BDFBDFBAF75EF7E
            F7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF7
            5EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBD
            FBAF75EF7EF7EEBDD7BDFBDFBAF75EF7FFD2F9FF00FBF75EEB7F8F7EF7EEBDD7
            BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7E
            EBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDF35BD8FF424
            0B9E141FF6AFF5AFEF79A7CBAF75EF7B657C6FA2A7A0F8FF00D334549968F374
            D4BD7BB723A6C9D358C1530FD90E21645E63858E817F571CFBFA2CF66ED2D76F
            F6A7DBBB2B1DC12EAD23D96C95665234C8A2DE3A30F95303E4339AF5C02F7A6E
            66BBF77BDCBBA9F6F6B59A4DE6E4B44DF129D7E75F32338C671D7BDD6E7F369D
            C990869FA7F6842FA3135D16E0DC95711BFEEE428EA21C6D2C9C7368A09A41FF
            00217BC1DFEF0FDFAFE1DAFDBAE5B4900DB67B8BA9DC7ABC090247F3C2CF27ED
            EB347FBBEF65B3924F72398644AEE1135BDB21F48DD5A571F9B2AFECEBDEE9DB
            1F80CE65926971587CBE59600049263F1D5756B136912112C94D14AD19118636
            36E05FDF33AC360DF3778E49368D9AEEEA146D2C6282490034AE92514D0D0139
            F21D747AF374DB36E68D770DC6081DFE11248884E6980C4572698EBDEC54EA2E
            9BEC9ECCC9BD7EC54C7503EDFC9E2D0E673798A4C15152E76695EA313430D4D4
            9465C8CB3D29F125ADA940620917933DA7F68BDC3F71B719770E4A4B7825DB6E
            62A4F7132DBA25C162D0468CE0932B321D202D2BA412091501FB89EE4725F235
            9A5BF353CD32DE4121F02185E7778140133944FF004250E35126B4268080D4F7
            B353DE9D8DD9151FC0B05F2E713BF2937CECAC96268B151E268B1586C2EE4D87
            942F06EAF2E72869854D5E62AE9215F0B099E99CA731A937391FEEB73CF370B7
            D9F68FBC6ED5BB43CD3B6DE442136690C36777B7CE7C3BF61710805EE1A35A28
            593C12C8418D496AC11ED5726F24DBAEEFBAFDDEB70DA64E55DCE199E569649A
            69ADAFE3CDA52076D290A396D6A516515A87200EBDEEBFB391E25733954C1545
            55560E3C8562E1EA6BE3486BAA31B1CD20A296B2342521A99698A9900E355FFD
            7F783FBCC7B547BC6E89B15C4D2EC8B7120B77940595A1D47C3675180E568580
            C56B4EB2DB6D6BF7DBEC1F758A38F7330A1996324C6B2951E204272543542939
            A75EF6C6458DBD9574AFAF7BEBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7DD8FF
            00BC5FFD87BF75EEBDEE453D2CF593C34B490CD555553247053D353C524D5151
            3C8C238A1821883C934923B00AAA0B126C07BF120549E1D5954BB05404B13803
            893F675EF7639F1DFF009577CAEEFEFE1F97A8DAB1F54EC9ADFB69CEEAEC65A8
            C54F3D0CE5B55461F6BC71BE7B232222DD44B1D242DC0F28BFB4336E16F15429
            D6DF2E1FB7FCD5E84365CB3B8DD6979944311FE2F8A9F2519AFC9B4F5525F3C3
            F9E17F2D8FE5E0999C377A7C87DB79BED5C42C919E89EA79A9BB23B7BF887D9A
            D6D2E3F35B730554F47B15EBE1910C336E2ABC4D33AB822423DDA5507C0FFE5B
            BF0831349B83E5576751F63EF68E896BD30BBA72268E9AB67A470CF26D8EAADA
            B3D46E0C8C0D26952B5D3E4626FA1D2091ECBCDDDEDD1D30210B5F2FF2B1E1FC
            BA11C7B3EC7B42096FA4569295AC84669C74C638FD9473F3EA8E68BF9B17F3E4
            FE6A35B3517F2B5F83788F897D0792AAA78B1BF283E52C74A6BE4A3481A4ABAA
            A67DC74157B56A69EB5658FF006F0781DCB534BABD3331F500AFB47F9D16C6EB
            EC54BB1FE1DF456036F60A9054D3526777362E8B6F6253F6D62A5AEC4EC9DB0D
            4E0BA95D5AAB2A14B000347CFB723DB247EEB8973F2C9FDA7FD9E935D735DB42
            3C3DBEDB501804F6AFE4A3247DBA7A1A3AEBFE131F9AF907BB313DBFFCE1FE7D
            FC81F9D3BFA8AAA9EBA97ABF6BEE5CD75F74BE1296A15AA333B4A5ABAEABCB6E
            FCB6DEA9C83EA8CE0FFB9A238D420842F1EEB0F78FF304F94BD9BBC76EEE5EC5
            ED6DC398C3E1B3F87CCC9B33152C7B736855C78BC8435AD4D3EDFC20C7D04DE6
            484AEB9564900B724DCFB1CF226EE9C8FCDFCAFCD96F66B34DB6EE105D05700E
            BF0645974E7D4AF69FC2DDCB461D479CE46FF9C796B98396EE2F9E1B7BFB39A0
            3A3B42F8D1B26AC71A56B435F4EB61AF8C9F04FE1D7C34C0D36DEF8C1F1C3A9F
            A6A969A8CD03E5369ED4A05DDD91A567123479DDF5915AFDEBB88BC8A096AFC8
            54B12073C0F7B1AECCDC98BDE9B4F6E6EFC23C5263371E1A872D4ACBC845AB82
            397C64DD8DE390E937BFBFA41D937AB3E63D9B6BDF36F9FC5B0BC8239A3606A1
            92440EA6A3E47F68EBE75399764BFE59E61DEB97774465BEB2B9921707CCA311
            5FCC67A363ED49FEC3FE86FF0079B7B36E893F3EBDEFBB01FD0FFB7FF7AB7F8F
            BF7AE3AF57AF7BEB8FEBFEC2D71EFDD7B3D7BDF2F75EB5D7BDFBFDF7FBEFF1F7
            EE1E7D7BAF7BF7BF1EBDD7BDF97F50FF001BFF00C4FE7F3EF6DC0E3AF370EBDE
            C33EE7DA8BBDFA8BB2F69B0BFF001CD979DA44318D522CB1D21AD89A21716612
            530D3EC1BEE2EC30F35722F3772E4DABC3BDDBAE22C60EA92275523E618A91F3
            E871ED9F301E56F71791F9841A7D26E7039AE050BE820FCA8D9EBDEF51A9E068
            A79E26D444133C05BEA7F6E429602FF4BAFE3DFCE0488239658EBF0B11FB0D3A
            FA1346D71A3AF0201FDA2BD7BDC6F6DF56EBDEFDEFDD7BAF7BF7BF75EEBDEFDE
            FDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEB
            DEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF
            75EEBDEFFFD3F9FF00FBF75EEB7F8F7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7B
            DFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EE
            BDD7BDFBDFBAF75EF7EF7EEBDD7BDF206C2D6F7EEB75EBDEEE1FF977FCBCC2ED
            AC7AF45F6866A2C5E30D534BD799EAF9563A3A29ABA52D55B76BAA49FD8A79E6
            F5D3BB9D11B7A38057DF4CBEE5BF78DDB36BB18FDA5E79DD9604493FDD6CF29A
            2518D4DA3BB6148762D0172AB42D1D7E01D73ABEF89F777DCF7DBB3EEAF22ED8
            67BF11D370B78C55DD631D9731AFE26551A6455156147CF71EBDECF77CB4F893
            8EF93F8ADB1345BA0ED7DC7B4D6AA3C46424A57AFC554E3F292455357055454C
            44DA98C0AD13A6A1FEC0FBCB2FBC47DDE76BF7E76CD995F7A936FDEF6F790C52
            8412214974091248CB2541F0D4AB06054D4508634C55FBBDFDE1AF3D8BBFDF62
            936117FB2EE050CD18711CAB2441951919BB69DC43AB01FB475EF6C9B23ADF1B
            F087E2C762939CA0CD6631B8FCF6E0AFDC5FC3BC54D5596C8D3AE3F054B15348
            B2CB35352D618C286B162C7F07DA3E4EE4ADAFEEBBEC5F322B6EE2E26B286EAF
            24B868826BB86402242AA5C940C23450CCC684FAD3A34E67E74BCFBD17BF5C96
            9FBAE6B5DAE69A0B78EDFC4AB2431B78970E58690199351240C003CC75EF7AE7
            0DD5B8926CCCF1656BA9A4CF4B53265D29656A68EADEAEB23AE9EF1447C607DE
            C28E348014AADADEF89439AB98566DE6EA1DDA689F716769C212AAE64904AD81
            81DEAAD8A52800E1D765BF726D3E16DD0BD846EB681442586A28150C6285AA4F
            6315C9CD4D78F5EF760BD23DF9BB723D23D8780EF7EAADF7F213A729446F4FB9
            44D2D5D4EC1C8C712AC8EFBA6BD6A2AB154C901478C6B41138F4FA58AFBCD2F6
            9BDE0E67DC7DA8E72DB7DDCE43DE79C7DB58CD45D66636A513BD5EE2570E8114
            A3C722BEB8734ED661D6227BA1ED272F59FB9DC9BBC7B53CF9B4F277B9325755
            B51512FE227005A215595F56A0E749D638E56BD7BDC9EB3F84FBCF7BE0707DA7
            83FEE16D5C16367C836376DF64D555C790CCD0D6CD5B5B826DC72A2B638CB2D0
            55C51A344510AC40B59B5FB37E45FBA86FDCC961CBFCFF00B541B4EDDB540D3B
            4365B9A4D24971134B23DB9BD640622DE1CA88A57B48442549AF4D73C7DE7F96
            395F76DCB90F761BBDFEED2A4625B9DB510C70C88A91CE2D813E2D16446621B5
            35588074D3AF7B21F9FEB2DF586A6CE672AF6DE41F6FE1B7356ED6ACDCB8EA77
            AEDAA3394B3BA4B8FA5CCC0B263EA4990FA3C6EC1D791EF0D37FF6E79D768837
            CDDAEB97666D8ED37192CE4BB854C967E3AB9531C73AD51857E1D2C6BC067ACA
            9DAF9D395B73B8DAB6DB6DEA11BC5D5925D476D2304BAF01C5448D035245C71A
            A8A1E3D7BD876D0CABCB4657559941056E0FE541FA8F600D2C3CBA158A1E1D7B
            DE3208FAFF00BEFC7BAF5B229D7BDE6A7827AA9E1A6A5865A9A9A8923860A6A7
            8DA59E79A56091C30C510692596466015541249B01EFC481527875B50CCC1541
            2C7801C4F5EF76DBF15BF940F7FF00780A0DCFDA693747F5FCF24330FEF0E3E4
            7DF599A3BC6EE715B5A56825C6A4D04978E7AF3083F55471F52DB8DCA28FB621
            ADFF0097FB3F97EDE853B772B5D5C524BD63145E9C5CFF00917F3A9F97541DFC
            C9FF00E1467FCBBFF9740CDECBA9DEEFF23BE40E3A19A28FA57A3EBF179C386C
            A0972D411D2762762BCEDB2763B51E5F10F4F90A213D7EE0A10C923631A36563
            691535DFCB33F96052BC14F4D8FDF1DCD45002F043F63D85DAB257520561E69E
            630EDFEBE95E4935052D8D7653C092DED0017B7C7FE17FB17FD9FE67A1216D93
            97D0801566A701DD21FF00357E7A57AA47C3D1FF00C28CBF9F953C394CC664FF
            002A6F825B954CD4749856DD3B477C760ED4CB6398A3AB09319DB1DA38ACB626
            BC2EB9DF6EED5C82B6B4898ADBDD60FC93FE721F23BB77F896DFEAB5A7E8CD9B
            50F3431CDB7AA1AB77ED651F91BC4F55BAE58E13889A58AC5971F0D3BA31204C
            E39F6BA0DB224A194EB6FD83FD9FF563A0E5FF0035DD4FAA3B38C451FAF1723F
            C0BF902479375761F017FE136FFCB3FE0BFF0006DD751D61FECCBF73E3E2F24F
            DA5F2060A1DDF053E466488D554EDAEBA9616D8D848854441E964A8A5C864A96
            C34D6120B1A92CAE5B299DC8D6E673792AFCC65F2353255E472B95ACA8C8646B
            EAA625A5A9ACADAB926A9AAA895AE59E476663F53ECC800A0000003A0B3C8F2B
            B492B96909C926A4FDA4E4F57EB1451411470411C70C30C691430C48B1C51451
            A848E38E340112344000000000B0F6DFC7F8FF00BC7F4FF8AFBDF54C7593DF77
            BDFF001F53FEDEDC7E3FA7BF75BE3D7BDED67F13FF0087FF00B2D7D37FC2EB12
            B687FBA148B155454F2D14524B0B18EA5053D47EF46219EE84B70E45C7BFA19F
            6164B193D9CF6D8EDB72B35A2ECD6CA196368C1A4742023770A3061F3A6AE07A
            E09FDE0BEAFF00D7B7DCAFADB6315CFEF27AA960E403953A97B4D56871C2B43D
            7BD9840353003F26DFEC09FAFD47F5F72E1F33D43C4D01EBDEFBF7AF2EB5D7BD
            FB8FC7BF7D9D7BAF7BF7BF1EBDD7BDFBEBFF0014FF007DF4BFBF75EEBDEFDFEF
            BFDBFBF75EEBDEF8F1F8FF007D61FE3EEDD6FAF7BE12C42686A698FE8A8A4AAA
            63F8B0A9A7921FF103FCE7FB6F749143AE923151FC88FF0037568DCC72C130F8
            92456FF79607FC9D7BDEA0FD8D8A4DBFBF77AE102958B17B9F394110B03A3ED6
            BAA235B126E6D7E7FC7DFCE07B8BB47EE1E7DE72D8C2E95B4DCEE2300700AB33
            01FCBAFA28E50DC1B77E54E5ADD5CF7DC58C121FB5E356FF002F5EF682F60BE8
            45D7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7
            EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF
            75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFFFD4F9FF00FBF75EEB7F8F7E
            F7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF7
            5EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBD
            FBAF75EF795095258B156521BF3AEE0FE0FE3DDD4906A0D08CFCFAF57CBAF7B3
            45D7DF317E45F5C4F8B384ECFDC191C761E18E928F01B8EA5B3F845A28E37821
            A618EC96B8238A28DACB620A920AFD3DCFDC9FF7A1F7BF9324B25B1E77B9BAB0
            81022C1767C787C35015528FDCA00C02AEAC2800381D423CDFF772F6679D62DC
            06EBC8D6715EDC3977B8B65FA79CB9218B7891E92493924D6BC0F9F5EF7773B1
            EB36FF00CDFF008CFB6E83776E95A5AECA7DBCFD8989D9B5D4F4B55FC431D533
            88F1F5B4844D2D0504F24715408C8B165B7D3DF57B952EF61FBD17B23B3C7CC7
            BA155BE8A2FDE30D84DE1959A262CD03D4C8F1AB3A2C8518D59428D4CB5AF303
            9A2DF78FBADFBDFBD5E72E6C264B48032EDD2DE46CE9E14A82B223F68924505E
            32DE84F9F5EF7571F353E1A60BE37E376CEEBD9DB972597C06E0C8CB89A9C666
            6187EFA82B2385A7478AA205114B49347AAE1C065238E3DF3EFEF4FF0075ED8B
            D97DA368E6BE53DEAE65DA2EAE7E9DE1B82ACF1B942EA525454D48429055C6A0
            6A4330C0CEEFBB2FDE5375F7A6F77BD8398F6382DB77B38566592127C39232DA
            482AD52ACA48E15523D29D7BD90BA2DC9B8B1B8CC8612833B98A1C3E5C226571
            74B5D550D0E440B691554C92C74F5200B7EA53EF0FACB9877EDBF6CDC766B0DE
            AEA0DA2EC013C292BA45353878A80856A7F481EB2BAEB66DA2F2FACF73BCDAED
            E5DC2DF314AF1A3491FF00A4720B2FFB523AF7B8832F9410353AE4EBD29E4F1E
            B8057542C524715CC424412E86287F4F1E9BFB646EFBB2C2D6E9BA5C8B66A557
            C47D274FC3515A63CBD3CBA506CACDA5599AD22F156B43A56A2BC68695CF9FAF
            9F5EF792933D9BA1A696968B2B92A7A37944D252C75D3252BCFABFCF3C3E4103
            CC2FFAF4DFFDBFBB5AEFBBDD8DB3DADA6ED7315B17D451647085FF0088A57496
            F9D2BF3EA93EDBB75C4C97171630BDC05D218A2970BE81A9503E55A7CBAF7B33
            FBAA59FB1FE2E6D2DE7914A1832DD4BBD26EB18A6A5C752D24B99DBB9DA43B82
            826AA9A18D0545663650D0067BB18AD724FBC91E67924F703EED3CB1CE17F1C4
            9BBF2B6F4DB4EA545533DADC44B3C45B40035C4C4254D752F79ABB16307EC291
            F27FBEDCC7CB767E2BEDDCC3B58DD086919C4371049F4D2040C4E949568E40C0
            7C00075EF6B9F89DFCBB3E41FCB2A9A5CAEDEC3FF727AD5A768EB3B2F76D3545
            3E1D963591A45C063D4C35FB9AA5645552B4FA624671AE54B13EF132E2F61B7A
            AFC527A0FF0029F2EB26B6DD82F770D3211E15B7F130C9FF004AB827EDC0F9F5
            5A1FCC53F9B7FC1FFE583B2CEE1F937DAB4B06F5C8507DF6CEE8FD90B4BBA3B9
            B7C2C86A569A5C46CF8EB29570F86A8928A64196CC5463711E485A215266D313
            5EEE1BAAFF0097DFF2A5DB543BB77C57D26ECEE36A27AAC4E5F394947B97B433
            55691CC8DFDC7DB11EAA3D978F9DA4687EF07DB2693A27AB7F65064BCBF62ABF
            07A0C28FB4FF00C5FC874314B7D9F97A112BD04BFC47BA46FF004A3CB8D3000F
            E23E7D6A6F90F925FCF3BFE149793CAED2F8BBB6A4FE5F5FCB832392AFDB7BA3
            B12BF2995C757EF7DBECD518DCDE3B3DBE2969F19BABB4F212D23491CF80DB30
            63B0B13B8872152DE8A8353FF2A3F9BF7C80EF19327B67AB2497A3FAE6A44D48
            22C1D5FDC6FCCD513355C25B2FBAA3485B18B57473207A6C7AC41196C67941BF
            B31836D8A300CBDEFF00CBF679FE7FB3A0D6E1CD37571AA3B25F061F5E2E7F3E
            0BF60A907F1757FF00FCB6BFE138FF00CBC7F979FF0003DFB57B1A1F93DF24B1
            F5345999BBE7BD7158DDC35181DC74925156C792EB0D813AD66D1EBD9B1F97A4
            353459158EB77242D2307CACA2C054A54544D5734B535334D53533C8D2CF513C
            924D34B239BB492CB2333C923B72589249F6640002807417662C4B3312C4E49E
            AFE3DC7F7EEABD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF760DF14FE75EF
            2E879719B3775A4BBC7A9A3730B626C8B95DAF1544A1E6ACDBB54E4996384B16
            34B2B189FF001A4FBCCBFBBDFDEDF997DABFDD9CA7CD5AF70F6F90E950003716
            8A4D6B0B554BC60924C0E68057C264E07133DFCFBAB72CFBB297DCC7B03A6DBE
            E0115F1B3E0DC95140970838568078A8358F3D43AF7BD81362EFCDA1D99B671B
            BBF646728770E072B04334355493032C2648F5BD257D32B1968ABA9A43A65460
            0A3707DF62B95F9AF61E72D92C398796B738AEF68B98C3C7246430FB0F9AB0E0
            D1B00EAC082011D72239AB95398B91F7CBDE5DE68DAE5B3DDADDCAB2B8C1A1A0
            78DB83C6C32AC090C323AF7B577E3FD883FF0014FF001F621E83BD7BDF308F7B
            2A9D562C3820811A6B2493F40107E7FA7BA965A558F6FF002C9EAA5969566C7F
            9CD3FC3D7BD82980F917D19B9F76A6C4DBDD97B7323BB64ACAAC743878AA744D
            2D750891AA69A29A4020966411300AA4EB6161CFB8DF6AF783DB3DF398DF9476
            AE76DBAE398848E9E024C19CB462B22A81862A01AD09E069520F527EEFECC7BA
            9B172F3735EF1C917B0F2F089243315AA88E4A0562077053A8648C0353D7BD8D
            65194723FA5F91C1FC7D0DC5FDC921949C1EA300C18E0F5EF7C3FDE2FF00F11F
            F1BF7BEADD7BDF2FC7FC8EDF8F75EB5E7D7BDE5A7FF8114DFF002DA2FF005F99
            3DD65FECE5FB0FF83A6E6FEC67FF004A7FC1D7BDEA63F240247DFDDC560542F6
            3EEB31855007198A8B8E7EB6F7F3DBF780A1F7BBDD2A8017F7EDDD69FF00355B
            AFA07F66C96F69BDB724D5BF72D9FF00D584EBDEC0EF70FF0052575EF7EF7EEB
            DD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7E
            F7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF7
            5EF7EF7EEBDD7BDFBDFBAF75EF7FFFD5F9FF00FBF75EEB7F8F7EF7EEBDD7BDFB
            DFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD
            7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7
            EEBDD7BDFBDFBAF75EF630F4D76FEEEE91DF985DF3B43272D2D4D054C7FC428F
            C930A2CB635DB455E3F214BAC413C32C4081AAE51AC56CC07B933DACF743997D
            A5E71DB79AF97AE98786E1678493E1DC424D1E3956B4355AE92728D465208E80
            7EE3FB77CB9EE7F29EE7CABCC766B25BCC87C37A0F121907C1246D4AAB29A70F
            896AA707AF7BB52FE63D5B5FDB3D23D2FDA9B13C59FEBDA692B6BF746430F591
            55C386C967A8B1228692BE24225434D510D440D2347FB326957D1A85FA13F7DB
            9AFF00DC1F68FDBDE7AE4FD377C9B15C3CD71244CAE2313C70A5BB3D0D68AC64
            8E4C7E9C842BE9634EB02FEE616B69EDEFB9FEE772073606B4E717091DB472A1
            469A2B779BC468C9C1D4A6390007B96ACBAB49A7BDD5EECEE85ECFDD7BEB62EC
            59B66EE8C1E437E4B0C986A9CD6072B4315461CF8A4ACCCD39AAA7A75AAC6E3A
            9DCCD2CC84C688412C2E3DE0372BFB2BEE1F30F39F28F27DD72B6E36173BCB06
            85EE6DA68D1A10034B70A5D543C7121D6EC0D154AD68597ACE9E63F75B91B60E
            54E69E6C8F98EC6EECF694613AC371148566C8481B4331496471A1148D45B803
            4EBDEEE8769FF2C8E9AC46D88309BB33398DD7979F35064731B8E9163C155AE3
            29E1D030587883E462A5A796A092F3BAC8EE2DE95F7D40E59FB8B7B4FB672CBE
            CBBFCB75B8EE925C2C8D77FD8C94518863552C238CF17356918D7BC600E69F31
            7DF9BDCADCB7D9773E5EDAEDB6FDB96D5A386DDEB3A9918D7C799888CBB05A05
            8D4AAAE72DD7BD97FDF5FCA6F7AE5F77352F4A6EDC4E470F96C9C698EC1EE715
            B0E6B19472C83CEF2D5D1D1D4526429F1C84B3CAE201E3BB35AC6F03FB93F706
            9B6DBADCF7DE50E7DB0B4E528C195C6E25E3FA5846642D708AEAEB1805AACB19
            2A3249153397B6FF007E3B0DE6D76DD979AF927709F9BE40234FDDE8B32DCCE7
            0891C25848AF29C041E250F9D3826779EF5D9FD73B573BBE7B03756DDD91B2F6
            BE3A7CBEE4DDBBB7338EDBDB6F018BA600CF90CC66B2D51498EC751C57179259
            1141205EE47BB35E87FE52DD31D1FB7E5DD1DF9D8793EC6DB3B6A7FF004835BB
            3B33153EDCEB5DBF92C563C9AACDEE5A7A7AEAD7DC6D8DA18403E4962A40AA55
            A3956C4E1C7B85B872E436B75ED57B33BF6F9CC5B1ADDFD6C92884C70C934301
            12C905A246F3BAA440EB9E42811236A23C644BD66C7B73B773033DBFB87EF272
            E6C9CB9B94918B48217BA49E70B2C958A29EE98C76E8CF27C36B178E59D96B28
            6063EB4B1F9D9FF0A73EDDF91FDBF41F06BF91B754E6BB9BB777D56D66D48FBF
            F2FB4A5AC9054C82AE09F29D43B173B36368A871B8CA645AB93746EE14F8DA18
            565927C7AC11AD592C5F2EFF009CDD263A92ABAC7E1AE2A92831F4513625BB5B
            2B868E96969A92188C11275DED39A3862A686150A21ABC8C002852AB4606893D
            C116DB613DF7271FC23FCA7FCDFB475336E7CD291D61DB4067E1AC8C0FF4A3CF
            ED38F911D0D7FCB6BFE12EDB7711BC63F975FCDDB7ED57CC5F94BBAEB0EE9CC7
            5BEE1DC390DE9D6783CBE42269DD7B173F9A32E47B6770D0C95052480343B7E2
            9119152BE1F1C835FBDDBBC3756FFDC393DD9BD770E67756E5CC543D5657399D
            C854E4B275B2B92C5A6AAAA92590A27D1547A235E140000F670A888A1514051D
            02279E6B991A6B8959E43C4935FF0050F90C0EB6F6C36170FB73138DC06DEC4E
            330382C35153E371185C350D2E2F138AC751C4B052506371D451414743454B0A
            048E28915114000003DA67DDBA67A73F7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD
            7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF634751F7B766F48678677AEF735
            662256D06AF1B2935785CB220BF83258B918D3D4A49AEF7011F57E7DCA3ED9FB
            C7CFFED36E4771E4CDF1A08DC8F16DDEB25B4D4042F890934246AC329575F271
            D003DC2F6AF91BDD1DA9B69E72D8E3B988574483B2788FAC5281A94FDB507CD4
            F5EF677771FF0034CEE9CAEDBC762B07B67696DBDC029E68B33B9238EA721F7B
            2CB1308A7C7E32611C38A92190EB00BD403F8F7957BD7F7817B8977B25A59ECF
            CA9B6D9EF423226B82D24CACDA681A181B488883DC44924EB514A53AC5DD97EE
            1FED8D86F5797FBAEF9B8DEED05C186D8958FC300E5649455A604630B1F5EF65
            A339F33FE4C6E2C4BE1321DB1B862A397EE44FFC3DE9B1F53530548FDD8AA2B2
            9628A5921119202DC7A0FE7DC1DBBFDEBFDFADEB6F5DB6E39FA78A13A8334291
            43230614D2648D0385009034953E66A7A9BB6AFBB57B21B3DF8DCED3DBEB2374
            BA4AF881E4552BC1951D9941AE49238F5EF659E8F235F8EC8D365E8ABAA29329
            4955157D357C12BC3550D5A4A668EAA2945A4F3249EB0F7BDFDC0965B9DFEDFB
            8DB6ED637B243BAC3289125462B22C80EA0E1C64306CD6B5AF5355C59DADDDA4
            D63756C925948851A3600AB211A4A9538208C53D3AF7BB05F857DF5DCD9CF935
            D7B87CBEFF00DD3B8B19B9EBA6C5E671594CA4D5F4990A18B1959228920983AD
            E99A2D68EA11868FA8F79ABF75BF7ABDD4E60F7C795767E60E7ADC2F76BBE599
            278E797C446096F2C8A68D50ACAE8A430A35069AD0F588DF799F6A3DB5DB3D8F
            E72DC76FE52DBECAF6C615960962896378DCCA80D1940275574906A0D7870EBD
            EF61E202920FF88B8FF7BB7FADEFB203201EB8E809201EBDEFBFC7FBEFF7BFA7
            BD70EBDD7BDE7A7E27A5E3FDDB173F8FF3DFF1BF7497FB29BFD29FF074D4B98A
            7FF4A7FC1D7BDEA57F24FF00E67FF71FFE246DD7F9BFFCBDAA3DFCF7FDE07FE9
            F67BA7FF004BCBBFFABA7AFA08F66BFE9D3FB6FF00F4A4B3FF00AB09D7BD825E
            E1EEA4AEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7
            BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFD
            EFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFF00FFD6F9FF00FBF75E
            EB7F8F7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BD
            FBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEB
            DD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7D8FA8FF5FDFBAF0E23AF7B34
            DD0BF2CFB53A0626C36DDA9C667F6456E5E9B2998D95B96821CA61AB4AB42B58
            208E737A19EBA08550C89AB4B2AB5895E7207DA0FBC7FB83ECEC5FBA3659E2BA
            E547B95965B49D352B548F13C1714785A4028596ABA82B146C86843DD8FBBFF2
            1FBB8EBB96F504F6BCCF15BB450DEDB48629A304129523FB4546248534A82CB5
            00E3DEEDA3F97F77BEE2EEDC9770C3B9A863787039CFEF4ECF96AA66AFC8ED9C
            66E9AA969AA769D0D6CD17923C552A42BA0269B8E08B7BE8F7DD1FDEADF7DDFB
            8F71DB7E8C18ADB72F1ED75BF88D6F05DEB3F4CAC40AC71184682283B981140B
            D73EFEF79ED3ECDED8597B6F2EC772449776BF4B76157C38EE65B44565BB9101
            A195CB1D55AD38835EBDEED6F66EC2CEEF9AB1162D053636090455F9BAB898D1
            5210AACD1C0A1D7EFEBC46FA840A400594C8C8AC0FBC8CF74FDDFE44F66B9767
            E64E79DDD214D2DE0DBA10D7374E0622822C33124805CD1101D4EC88ACE31EFD
            A6F6779E7DE4E658397393768699CBAF8D33556DEDA324D64B89684468003402
            B2484688919881D114F9FBFCC6BE2C7F2D8E99ADEE5F935BF20C1D3CE9554FB2
            760E1CD364BB1BB33394D12BFF0003D91B69EA69A5AF9233227DCD5CCF05050A
            BAB544F1EA40C68546C1E92C1287666ACAE6B9368AAF726E1AA44BDADE8294D0
            81C0FDBA4A6D57F496F5733E46F7FBEFE3BE9FA71FD5DF662D2403264FA7203F
            71340A6FEEC0A9A76411E90A4ACA754BD3741EC27DC5764D52E9E60F7A6E203C
            340923D486805752EDF684D016EFB9B8D55A4A3B53485A897F9B47FC2AAFB623
            147156FC49FE5A1B3B7A001659328BB3E9E1A591E3967AB31362AAFBEFB7A1C3
            CC4A44BE1C4626A27507EC526690969DF9D899BDFEB2D164123A5C0CC1E21B76
            3224A2A985EED6CABBADB28EEB6051C7846905501BB1E8D7B45EC57B75ECA6C7
            26CFC9BB48F1E503EA2EE6A49757040D3FA9269145153A634091AEA6D2835357
            9B5EEEFBF3EE37BD1CC09BE737EF6DE040E4DB5BC3AA3B7B405ABFA31835D628
            A0CEE5A66A0ABD0051BA0FF2E1FE551F107F96075841B1BE3A6C3A73BC7298DA
            5A6EC4EE9DCF0D3E4FB47B1EB622B34F26673A63D58BC17DDA87A7C450882829
            C2A12924C1A67AC7DF3FCB7FE3CEF3DC55FB868E2DC5B40E4647A9ABC36DBAB8
            61C3AD548E18C9414934331A5591B516443A2E7851EE2BE6CFB96FB21CD5BD5D
            6F9FBAAEEC279DAAF1DA4C2280B1F8984463758EA7B8AA154AF051C3A947957E
            FA5EF0F2CECD69B35CB596E22101566B956331503848EACBAC8C518F77A93D59
            27B215F2E7E00D2F496CB9FB33AE771D76776CE3AA6961CF60F2F02364F13154
            B78E2CA455D12AC35342B3300E191596FC5FDE1F7DE47EE79B7FB69CB379CFBC
            85B9DD4FB2DAB20B8B69E8EF146C429992550BAD55CAEB464A80D55639032CBE
            EF3F7B89FDD0E648B91F9C76486D37D9919A09E16FD294A0A988A35591F4D749
            0CC0D380EBDEEADFDF3FFACE2EBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7B
            F7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7
            BAF7BF7BF75EEBDECC97C5BEEDA2F8FDDC181EC6AFDBDFDE5C6514159415F410
            BC70D7C74B5D0AA4D578F9E4D491D5D283700940C2E2E3DCDFEC07BAD69ECEFB
            8B63CDDB86D26F36F30C9048ABA44A892E90648B510A64503E125430665D4B5A
            F50FFBE9ED85CFBBBEDCEEFC9767BBFD15ECAC9224841642D19D416403251BCF
            8D306869D7BDECCBD5FD9FB47B8F6562B7FEC6AF6AEC0E6239027994475D415B
            09B55637274EB7FB7AFA56235A8FEC90DCA9F7DDAE46E77E5CF70F95F69E6EE5
            6BE171B35DAD54D28CA54E978DD6A4A488C0ABA364118A8A13C43E7BE45E62F6
            DB99AFF9479AAD045BADB11C331C88DF04B137E28DF343EA08E23AF7B10FD8AF
            A0775EF7C2597C10D4CC4D85353D55491C7D29A9E594916E0F11FBD31551A9BE
            1C7EC27AB471F8B24318E2EEABFEF4C07F97AF7BD423B3F2F1E7BB137C66A3F5
            4393DD79FAD8CEA24B24F929E504337A9873EFE71BDCCDD22DF3DC3E77DE211F
            A573BADD483EC6998F1F3EBE89B92B6F9368E4FE57DB24F8EDF6FB78CFDA9128
            E1E5D7BD87FEC0BD097AF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7
            BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFD
            EFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BFFD7F9FF
            00FBF75EEB7F8F7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7
            EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75E
            F7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDF7FD3
            9FF7BE3DFBAF7E7D7BDEC8DFC993A02B73BD69BE7B073985ADC26133BB92971F
            4D9EA84AA8A7DDF8EC44658D0E104922C031B8FAF244D568A3F70F8D75B06316
            6D7B11F783E46FBBE7B3DCCDB9A6DE97DEE6EE5B9B2416EACC3F4A285744B72D
            958E08DA57D288BE24CED45C2B3C78A7EF6FDDD39D3EF01EE5724EDAD7CD63ED
            CEDF68D35C4ECA2A2491CA94B7056B2CD2A2D3B898A251AD8EA2A9251BFF0039
            AFE787D0BFCA6BAF69F02F4B4DDB1F2C3B0305575DD4DD1D435AB1C3494CD235
            153EFDED1ADA7996AF6E6C3A5AD0E228E31F7D989E16A7A6F120A8ACA5BB4DED
            D8F83EBCA1836D6D6A5A09B29046228E869D40C6E162B31F2D7080832D64ADEB
            F0EA123DCC921175D724FB57F766F70FEF0BCD52FBCBF797BCBA8B6E90A1B6DB
            CD62965881D49194A83656480E958852E666691E468DEB24F1D7BA9F79AF6EBE
            EEBCA51FB31F764B5B69773883ADD6E389638A53DAF20908A5F5F3B0A99989B6
            815511048A04316BA5F007F923FCC8FE717DF78FFE657FCEBF72EF1A6EB3CFC1
            8ACCF5B7C7DC84B55B67746FFDABE4972BB7F6FBEDDA4FB48FA5BA2A9E9AAD4C
            78FA68A9F399B69679D851B4DF7D525232192C8662BAAB2996ACA8C9646B1B54
            F5950433B8525A38628D42C74F4B116B470C6AB120FA2F27DF51F6FDBB6FD9F6
            FB1DA768B186D76AB68D638A18942471A280AAA8AA000028007C853C80EB96DB
            BEEDB9EFBB8DDEEDBBDF4B71B95C4AD24B24AECEEF23925DDDD896666352589A
            F95400075BE275F75EEC5EA7D95B6BAE3ACF68EDED85B0766E2A9B07B5767ED4
            C4D1E0F6F6031348A441438CC5D0450D2D342A4966D2B77766762598930FF3FE
            DFFD8F3FF1AF6B3A2DE963EFC39FC7FBEFF627FA7BF75E3D7BD863DD19318AEB
            1DE12BEC8AFEC835788AAC7A6CCC652D2D736665AB8FC51472D3E41BEDBED629
            5833B32B9402E158FB07F3E5D1B4E4FDFA65E559B7B3F4ECA2CA38E391EE0B0D
            223D321542A491AC9AD10160A48008E7DB3B137FCF3CB91AF34C3B208EE16437
            B2B347E0843524347DDAC8145008A9C12075EF7461B53F96BFC87DEB8F19EAEA
            4DA7B0464AAE5A8836FEE4CB54264E969E59A4921FBBA7C7D057C50C5E291747
            EE1609F55078F7C98D8BEE31EF17335ACDBCEE2FB56C9E348EEB6B3CB2492C6A
            4920378114B1AD2B40BACBD3E25071D754B983EFADECCF2D5D9DAAD6E771DD8C
            28034F6D0A989D8000E969248CB1A835ED0B5E048CF5EF604653E1DFC8DC66EA
            DC1B520EAFCFE62B76C993EEEBB114EB5188A9A45BDABB1F91A992961AC8A646
            D4813D7FD554FD227DC3EEB1EFAD8EFDBC6C16FC8575792599CCD0E9FA7951BE
            1786490C7E20619D007880F6B206C752A587DE33D99BED8768E61939EECEDAD6
            F40D0933699958F1492350CC8CA706BDBE6188A1EBDEC1EDDFD69D81B08C6BBD
            B66EE2DB1AE67821932D89A9A5A296688049234AB74FB6964F413A558902E7E9
            CFB8B79A7DB9E7CE46751CDFCA37FB7AB3150D3C2EA8CC09AA8908F0C9142681
            AB4CF0CF52372EF3B728736AB1E5AE65B2BDA206221951D829A50B203AD46789
            519C71EBDEC3CF60AE84FD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7E
            EBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7CAC6D7BF1FEFBFE27DEE86
            95F2EB75F9F5EF76E5FCAC7B6AAF1BBC376F4F57BCF2E2F72E3FFBD1823F73FB
            3419AC49583230C34EEBEA395A2951A470FC7DA8F4B5EE3A47FDDF7EE1DCDB6F
            5CD5ED95DBBB595D43F5D6F57ED8E58B4C73A84A719A36462C0FFA00143AAA39
            F7F7F2F6FEDEFB96B977DC7B4545BEB19BE967EDCC90CB568C9607FD05D58282
            33E31C8A50FBDDE202CCB6BF2A6DFF001BE7DF54CD2B5A71EB96E680D6983D7B
            D879DB9BA5764F55764EEF76915701B333D5C08E7D4F492D2C2403705CCB50BA
            47B08F3EEFB6FCB1C97CCFBFDD1A4567613CBF3AC71338FDAC00FCFA187B77B0
            B73473FF0024F2E2805AF373823FF8D863F9514D7AF7BD44AA6733D4544E49BC
            F34929FC72EE5FFE27DFCDDCD299A59A56E2EC4FED35EBE8623411C6918E0A00
            FD829D7BDC7F6D757EBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EE
            BDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7B
            F75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFF00FFD0F9
            FF00FBF75EEB7F8F7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7E
            F7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF7
            5EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDDCC
            7F2E9FE58796EFC9F17DD5DF14357B77A1E8D0E4F1188A99A5C5E53B2C53966D
            71CCAF0D462B66C2C85A7AC0C925501A212A35CA8577B7E22AC309FD5F33E9FE
            CFF83A17EC5CBC6E345E5F27F8BF155F36F427D17D3CCFD9C75E5FE75DFCF576
            17F2EBC243F1D3E3AD1E37BEFF00988768C98BDB3D65D2980A7A8DD8FD7B93DD
            A29A0DBBB9FB1B0381336527C9640E4207C26DD8F4D7E62496272129583CB7EB
            4DDFDD7796D9145B7BE38D5619763610D66D4A2DC1B6E8BEC3078E836F543E2D
            F15B32034B05355538F0155AE881A658ECD0B3BB078FA93F71FF00BB1F2C5E72
            F72F7BEBCEEAB7FBB5C9326DF66E35456DE1B9417138350D70AC84C49DCB161C
            7EA0564E6DFDF97EF33CCBB56F7BBFB1FCA0ED65B7470AA5EDC46E3C4B94916A
            618E446AC36FA7B64A1124DDCBDB1543938FE53FFF0009F8DEB1771E5FF98E7F
            380CC53FC87F99FBE771A6F7C0F5E6E6AEA1DDDB4FAFB212C14B2D0E737B4629
            460F39BBB10B1C54F8CC35227F77F6E5352451C092B2442942BB7258B48CECC5
            CBC84BC8CED72CF23B92CEEE4DC92793EFA826A78F0F97F93AE54124F10294F2
            E1F60F975B70FBEBFE29C7FBEE3DFBADF5EF7CBDD7AAF5EF7C7FDBFF00BEFC7B
            B75BEBDEFBB9B01FEC7FDEBFD63EFD4CD7CFAD50549EBDEFAE49BFD4FF0051F5
            FF006E47E0FBF7953ADF953CBAF7BC82570BA6F600DFFC45FF00D87BAE952D5E
            ABA14B6AA67AF7B64CFEDCDB9BBB1CF85DD7B7F11B93133C8A25C5E66822C852
            B33FED192349A36F14D247C6B1EA1ECBB74D9F6ADEACA6B0DDEC20BAB17521A3
            991244383F12386534A9A6315C1E8D368DEB7AE5DBD4DD360DDEE2CB70418961
            90C6E299A12A45403E471D7BDEAF7F2EF60ED0EB3F901BFF0068EC7751B7686B
            E19A92852DE2C4356C09553E222924BBCB1D0CA74A93F836FC7BE0CFDE6B92B9
            6B903DE5E6BE5CE53751B4031CBE12FC36EF322C8F00C9ED42D5515A80CABF87
            AEE97DDEF9BB98B9E3DA3E4FE62E6A43FBE6584ABB9A56608C556620601900A9
            1EB53E7D7BD962F701753475EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBD
            FBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7BC53E7D7BAF7B3AFF0001F19BB6AF
            E4E75ED7ED7C6CD5D061AA6B6AF71CC88FF674582971D5749552E49C0B4316B9
            5447ABF54BA3DE557DCD2C398AEBDF9E56BDD86CE592CEDD67378EA0E88EDDE0
            92325C8A800BBA8407E293401D6377DECEFB97EDBD8DE71B4DF6F16292E638D2
            D81235BCE24475118F334525A9C13575EF7B31121989B0D3FD8E07D3FC458FE7
            FDE7DF73002A00AE7CFAE22005540AF779F5EF6423F98F7601D9BF1C32584A7A
            A14F95DFB9CC7E0618C121AAB194E64AECA88C0FA8B0881FF837BC48FBE97390
            E55F64779B182F163BEDDA58ED154FC4C8C75CDA7EC8E32AC7D1BE7D65A7DCBF
            944F31FBCF67BACB06BB0DA2D24B827F8656A470D7E752C40F975EF7ADEFBE1F
            F5D98EBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BA
            F7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEF
            DD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BFFD1F9FF00
            FBF75EEB7F8F7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EE
            BDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7
            EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7729FCB37F978A775E4
            13E4077E631713F1FF0069F9B298BA3CDCC31B4DD875F8A732D44D52D3987C7B
            17102177ACA96748EA593C2A4A09990AEFAF7C31E0C27F54F13E9FECFF0083ED
            E85FCBDB1F8E56FAF63FF1719553F88FA91FC23FE35F671D7E7F9DBFF38AACF8
            39B7F6DFC50F887885EE9FE657F23CD1ED8E94EA5DB98EFEF6647AE693733C98
            EA3ED0DDF80A68AAD25A959CDB038AA95032554A67994D0D3CFAD4FF00CC8FF9
            99C5DB54B57F1EBE3657CD82E99C5A9C2EE7DD3898CE20EFE8283FC922C16062
            A710B5075F53C51050A046720B60C8B4E02BEAC6C745269D7BFC87A7CCFCFF00
            C1F6F0737EE601307B1B093F4B8338FC5FD15FE8FA9F3E03B7884BFC90FF0091
            0C9F09F706E0F9C7F38F7245F207F990771CB93DC59CDDD9EC83EEDC6F45FF00
            7BD25AADCD8CDB39AC8495677176AEE17AE9A1CFEE90CDA69DDF1D8B64A392BA
            AB2C31FF002EDEFF00D89BC3A936BF4C2E4063FB0762516462387AD023FE3B88
            96BE6AD4AEC34B711D64B49E7B4B0E912281ABD5EFB6BF734F78B94799BDBBD8
            7DBA179E0F376D36C51E17A29963123B09613F8C0570B2007521152BA4EAEB89
            DF7C6F68B9AB973DC0DF3DCB169E3727EEB2447C64A9F02611AA18E61C503E9A
            A3D74B1EDC70EB660F763765207A974F1F5BFF008FE3DE6B54D781AF58615209
            ED35EBDEFAFF005BF3FEFAD6FA71EFDD6FAF7BE5FEF87FAF6BFBAF5AEBDEFABF
            FB1FF8AFFBE1EFDD7BAF7BEFE9FEFBFE35EFDD7BAF7BF5FDFBAF53AF7BEBFC3F
            1EFDC7AF7CFAF7B0CFB8FB470BD33D69BAFB1F3F34090EDFC6CAF8CA59A420E5
            33D3AC8988C5C456E7C95155C8FC054E7D81FDC9E78DA7DB8E4AE60E70DDE50B
            6B676ECE1490A5DE948E25A835695CAA00013DC4D283A1CFB6DC87B9FB99CEFC
            BFC97B446C65BB9878AE07F6502D0CD29AF92A7F338EBDEF53EDE3BAB31BE775
            67B796E2AA7AECCEE4CAD5E532555311792A2AE532580408047147655161E903
            DFCF2735F33EE9CE5CC9BDF356F53F89BADFDCBCD21C71635D3800514514500C
            01D77F397760DB395B62DA797767B7116D7650245128F254141C6B93926BC493
            D7BDA4FD87BA38EBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDE
            FDEFDD7BAF7BF7BF75EEBDEFDF827FA7BF75EEBDEEE9FF0094BE0E078BB9771B
            4911ABA66DA7878E208A658E1AAFE335524B2482DA7C8610100B8B27F87BEA4F
            F7766DD00DB7DCDDE0C8A6E5A7B4874FE2550933927150AED4000C12A7CC75CD
            8FEF05DD254FF5B3D9421FA77FAC989AE095F0140A7C8367ED1D7BDDC8DBF3CF
            1FF14B7BE96F5CDAAF5EF741FF00CD0FB45373F6CE07ACE82A75D075D61BCB93
            8EF703716E0F155CF662446346285286FA724FBE457DFF0039FD37AE7BD8390A
            D250D06CF6DE34C29F0DC5CAAB05F9D2058DBE5AFAEB47DC5B911B63F6F376E7
            6BB86977BD5CD233FF002ED6F545F9E6632D3E54EBDEEADFDF3FBACE4EBDEFDE
            FDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEB
            DEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF
            75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BFFD2F9FF00FBF75EEB7F8F
            7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBA
            F75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDF
            BDFBAF75EF7EF7EEBDD7BDDA47F2E0F80759F29775CFD8DD9905460BE3B6C2AA
            6A8DCB96AA9A4C50DE990A189AAA5DAF88C8B78961C7D246A24CB56AB28A680E
            84612B868CBEFAF040BE1C67F58FF2F9FDBE9FEAA89B60D90DFBFD55CAFF0089
            29E1FC67D07F44799FC879D2967F9CD7F36FDBBFCB4BA8F6DED1EB3DB537757C
            E2F9115B16C6F8B1F1F36FD0D4EE3CE67374E6EAD7098EDE7B976EE22439C9B6
            9E3B335094F49494C8D5B9FCA94A1A55D22AEA68C5BFE649FCC471BD9B4BFECB
            27C67A95DBBD03B460876FE7B31808D71747D82711A2969B0782869D226A7EBB
            C42D3858C0D2B9375D657EDD62F2B563645293CE3F53881E9F33F3FF0007DBC1
            56FF00BF09836DF60D4B718661F8BCB4AFF40799FC5C076FC401FF00255FE4FB
            BB7E2BD7EF4F9E3F3D32D4BDCBFCCE7E4C55566ECEC8DE999A9A4DC4BD218CDC
            902B4FD6FB3B25034D89FEF02D0B251E63238FFF00258A9E18F158E738CA7125
            5D2EDFFDEADFEF37F66BD03FAD88BDAB3676EECEEC3DCD85DDDB5F21362F3FB7
            F21064F1D90A790C5245554F2F92C7D403452A8D0E845994907D88795799B7BE
            4CE61DA79A3976F5ADF79B299648DC7A8E2AC383230ED7538652CA6A3A26E61D
            8369E69D9373E5DDF6D127DA6F2168A54615055853F2238A9E20D08C8EBDEF69
            3F8DDDD943DFFD4BB77B169E952832153E5C76E4C5C6418F1D9EA0734D591237
            3FE4D55A3EE20BF3E2945EC6FEFBFF00ECAFB9F67EEFFB73B0F3ADADBF81713A
            B473C35AF857113699541E2509A4919275189D35775475C24F7ABDB0BAF68FDC
            1DE393A5B833592525B694F1920906A4247F1257C393CB5A1A5450F5EF63C5BF
            E27FDF7FBCFB95BA8A3AF7BE5FEF87E7DD7F3EABD7BDFBFA7FBC8FF7DF8F7BEB
            DD7BDFBDEBAF75EF7EFF007DF51C5BDFB8F5EEBDEFDFEF8FBF75EEBDEC807F32
            B89E4F8C15F22465921DEDB61A5906BB42AE6B821908E23D64103FADBDE21FDF
            89437B09BCF1AADFD99E03FDFB4AFD99E3E448F5EB2EBEE4B2227BE9688CF466
            DAEEA8319A04AD3D69D7BDEB8A7EA7FD73EF88FD764CF1EBDEFAF7EEBDD7BDFB
            DFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD
            7BDF81B723DFBAF75EF765FF00CB1BB322DA3DDB94D9792CC7D8E23B0B6F4B47
            4B4120D34D5DB9F193475985F24A090B3250495891DCDC97B7BCEEFB8473C26C
            5EE76F1CA17BB808AC379B13E1C64624BBB760F1D09E0C2037000E0C481F111D
            616FDF8B921F98BDAEB1E65B2DBBC5DC766BD0ECE3E28ED65529350798320809
            F40B5E03AF7BBD9EC1DED8AEB5D8DBAF7EE6E55871DB530D5D9598C80D9E5A68
            BFC9A9BE84B19AA8A25BF3ABDF59F9B398F6CE50E5BDEB9A3789C47B5D8DB493
            CADFD0452D414CD58D156992481D72A393F962FF009DB9AB97F94B6B42D7BB85
            CC710A79063DCDF2D2B53F975EF7A95EF7DDD96EC0DE3B977AE6E4F3E5773E73
            239AAE5D466D12646A9E75A5859C1FD9A48D84718FA84403DFCE8F38F34EE1CE
            BCD5CC5CDBBBBD771DC6EE5B8715242F88E5846A4E744608451E4AA075F419CB
            1CBDB7F29F2EEC7CB1B5269DBEC6D6381300122340BA8D31A9C82CC7CD893D7B
            DA2FD863A3DEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDE
            FDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEB
            DEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BFFD3
            F9FF00FBF75EEB7F8F7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF
            7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBA
            F75EF7EF7EEBDD7BDFBF17F7EEBDE55EBDECE2FC26F887BBBE61F71506C5C4F9
            F17B3B0DF6D98EC6DDC9107876F6DCF314F153961E39B379978DA0A288FD64D4
            EDE88DC84B7772B6D1963F19E03FD5E43A38D9B6A7DD2EB41A8B74A173F2F203
            E67CBD327CBA229FCC67E7FF004BFF002D7F8BBBCFE4B772CF2E4171AF4FB6BA
            DBAEF15328DD9DBBDA79C8AA1768F5CED3A611D44D2E432F514EF2D54EB14AB8
            FC753D455C8AC90329B17FE61FF34F6575AECAA6F82DF1065A6DBDD73B2A85F6
            B763EE6DBD3065CA4907EDE47676332F0BF96B8CB54646CED7EA692B6A9DE2D5
            6131910D95AB48DF5571963900FF0084FF00907FB1D0837DDDE3B48BF74EDA42
            851A58AFE11FC00FAFF11E3E55AD7AA9DFE51FFCB67BAB7B77267BF9BF7F349C
            7D26E8F9DDDD309ADE93EACCBD24D2607E17F50E4292A21C0ECFDAD83C85455C
            180DF33E06B9A0760A2BB15453CB14F21C8566498D11FB38E80FD6C9BEFDEFDD
            7BAF7BF7BF75EEBDECEA7C48F981B9BE3264EBF1B2631373F5E6E1AD86BB70ED
            D337DAE421AE5A68E94E630B58C3F66B63A6895595BF6A54550DF407DE51FDDC
            FEF2DBBFB1B7775B4DE581BDE49BC9BC59A15D2258E5D2A9E342CDDA58AA22B4
            6E42B002855806EB1BBEF05F774D8FDF0B0B4BD5BE363CE167114B7B8A6A468C
            B17F0664FC51EA24823B9092456B4EBDEEFC3A83E48F4DF78D0D34DB0777D1CF
            97A887CD36D4CA18E8372D24810C9342D42E7FCB0D3282CCF15D0A0D5EFAFF00
            EDCFBD1EDDFBA7676F73CA5CCB04D72C956B76609731D06A21E063AC50712BAD
            7186233D7267DC5F653DCAF6B6E674E6DE5C9576D47D22EE2AC96CE2B453E20F
            835700AF46AE3AF7B1D3FDEFFD6FE9FEC6DF4F72A751575EF7CB8FF0FF00917B
            AF5AEBDEFDFEFBFA7FC4FBF0F3EBDD7BDFBDFBAF75EF7D58FD3FC6D61F5FF1E0
            FF00AFEEDD6F1D7BDD697F335EDADB3B73A713A964786B3786FBCA633290D0A9
            8A4388C360E7A8D794AA02E6392B6A9DA287E8DFB6C7E9EF06FEFD1EE16C3B1F
            B64391E6612730EEEC8D14740744314A8CF33572A2A9A23207731718D06B9B7F
            71FF006F77BDE7DC793DC240D172E6D56F2C45CD478D3CEAA0449EA234A3BF11
            DCA38F5EF7AFA1E0FBE36F5D71EBDEFAF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7B
            DFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF6647E2
            65153D7FC8DEA1A5A998D3C126EEA27F28609EBA749A68FD560479248871F9D5
            EE7BFBAFC31CFEFDFB651C93E851B886E34AB223B85AFF004880BF3AD3A883DF
            FBA9AD3D99F716E208B54836D905295F88853FC89FB38F5EF7635FCD0BBF142E
            33E3F6DCAC8DA4F2536E3DFB253CC098A4018E2301218E5568CC7FE7A752086B
            A5C0B7BCCEFBF7FBC890D8587B43B1DD0FA89C25C5F953948C1D50427491990F
            EAB290414D18A9EB0D3EE2BED1B117DEEF6F36C4290D6D601852A3FD1AE05464
            1FECD08E1DFD7BDD2A924FD493EF96E493C7AE9575EF7D7BD75EEBDEFDEFDD7B
            AF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDE
            FDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEB
            DEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BFFFD4F9FF00FBF75EEB7F8F7EF7
            EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75E
            F7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDAD3AF
            3606ECED3DEFB63AEF62E227CF6EFDE198A4C1E071301446AAAEAB7D2A649A56
            5869A9A040649A59088E28919DC85527DD2491224691CD1474A2DADE5BB9E3B7
            816B2B9A01FE7F901927E5D25F7B6F5DA9D6FB3775F616FBCFE376AEC9D8DB73
            35BBB776E6CC4E29715B7F6D6DDC75465B3799C8D4107C3458DC75249348D624
            2A1B0278F77B3F26FB6368FF002D5F8E38AF861D0394A7A8EFDDF9844CBF78F6
            5E25E48721847CD512C35D534B5E8B4F554B99CA40CD4B878C6993198B8C4EDA
            6A258E47288237BE9DAE661FA40E07AFCBEC1E7EA7A1AEE3750F2FD847B6591F
            F1B75A96F315C173FD23C1479015AE0575A3F84BD3FBC3F9CBFCC2C7FF0036BF
            947B7372E2BE1B746E773182FE565F1BF7C6328F1F4B9BA5A1AC8A9335F2EB7F
            6DC13D7AD4E5B7366312B2E01677624D3C53465E9292865AAD7D198B12CC6ECC
            496626E4926E493CDEE7D9D74033F3EB684F7C7DFBAD75EF7EF7EEBDD7BDFBDF
            BAF75EF7EF7EEBDD7BDAC3656F1CFF005FEE9DBFBD36B56BE3B3FB73274F96C6
            5627934C75146E2411C8AAEA26A5916F1CB19E248DCA9E0FB127297346F5C93C
            C7B3735F2EDE18779B19D658DB3A6AA72AEA08D71BAD52453864254E09E89799
            797768E6DD8376E5ADFAD04DB45EC0F14A86995714A8A83A594E518655802320
            75EF7B5FF54F6363BB2FAD363F614421A05DDDB6F19999280D4898E3EAAAA9D2
            4AAA3F3145D52D24E594F03DFD1372173543CF9C97CADCE5690148373B082E34
            543786658C334448A026372518D38A9C75C02E7FE4CBCE49E77E69E4F72D31DB
            AF658449A74F8888C423E9A9A075A1193D7BDAFE7ACA6820350F22F894025EFC
            0079BDFF001FF13EC5C1589D3D0462B69A59442A87C43E5D7BDA7F1DBCF0194A
            A347475B14B3A1B18D648C904F173A4B5B9F7E001A857048F4E8DEF396F76B08
            05C5CDAB2C47CE87AF7B555EF61F9BFD7FA5FF00DE3EBEEBD10F5EF757DFCC33
            E52EFF00E95ADDABD75D6F5470197DC582A8CFE637224714F530D0D5492D1525
            2E2BCC1D69AA639232CF2323DB8007BC11FBE2FDE239B7DACFDC3CA5C8D32DB6
            F1B8432CB2DCB4692347129312AC21AA048D2558B94340142E49EB3ABEE7BEC3
            F28FB9969BF739F3ADBFD5EDD67762DE1B624AA991143BBCB4F8948200504573
            53D7BDD1567770E7373E467CBEE3CC6473B92A879249EBB2B5B535B54EF33BC8
            E19EA247F1234AE4E9521013C0F7C90DEB7EDEB98EFA6DD37FDD6E2F372724B4
            9348D2392C4B1CB13415270303D075D52DAF69DAF63B1876DD9F6E86D6C5000B
            1C48A8A2802F051C68064E4D3CFAF7B4F1373EC9BA303D7BDF5EFDD7BAF7BF7B
            F75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF
            7BF7BF75EEBDED47B6B3F94DAB9FC2EE6C354FDA65F6FE4A8B2F8DA85B378ABF
            1B522AA95A441FE7231247765BDA45B83F5F677CBDBE6E7CB1BEED1CC5B3CFE1
            6EB61731CF131CD2489C3AD4545454508F3151E7D176F1B4D8EFDB4EE5B2EE70
            F89B75DDBC90CABEB1C8A55A9E868707C8E7AF7B93BBB73E777BEE2CBEECDCB5
            B364F3FB82BE7CAE4EBAA1AED3D554B9792C097B27E11757A40B5BDBDCD1CCDB
            C7397306EDCCFBFDDB5C6F17B3B492B9C559B3402B45551DAABC15683CBA6B60
            D8B6BE59D976CE5FD92D160DA6D2158E28D782A28A0F2E3EA7CCD4F9F5EF693F
            61EE8DBAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75E
            EBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7
            BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BA
            F7BFFFD5F9FF00FBF75EEB7F8F7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBD
            FBAF75EF7617FCBE3E2C557C89DFF9BAAC961686BF6AE028463D27CC53D43E3D
            F7057C90CCCF0472D2C989C98C4E1A294D4C52BB3D3B56D2C8B1966491360333
            8082A467F2F9F98F5FC8F427E5ADB52F669A7B88835B22D322A0B1F414A1A0AD
            41E15534E07A00BE467C80D97F1CBAEF29D83BD2AA68B1D8D8F5FDBD1C5F715B
            57239F0D3525340AC246A8ACAA7548BE8AC41B9001F763FF00327E14747D67C6
            ADB1BD3A1F13D7198C9ED8CE4793CA6F8EBA4A2787716D1912BB03B960A49F67
            C13E23700C467A2A3A99E7ABBFF0EA7A1AC293444CF1CE796DB4DC4F633BC909
            4B84EEA1146D3F67DB56EEA1D3F67475BAED96371046F670C6AAA78A002A2943
            F08A1CD38F000D3CEA40FE25FCCCED7ED5F939BC36876BECADF9D49B76BB0FFC
            2B6FF5FF0060E1DB079AC46E29063F3BB7EBB3D4D9E5A4AFC3D465B072CF0C14
            F4A5855C9594DA9250627868697AD77464B79D3EC7C0639B259EAFFBA141402A
            69294D40A2A4A9AFA8B5457D452D2A04A4A477F5B8BDAC2EC40242A750AD3A06
            B584ED76B690A6A95AB41502B404F9D0701D5BACB2C7046D2CAC1234B6A63720
            5C851F404F24FB99D9FD31D9BD3995C3E17B276B4DB6B279FDB94BBB3134AD91
            C3653EE76FD764B298AA5AF32613239282944B90C354C62295A39878F5140AC8
            CD62AC02B152030A8A8231F9F4D5CD95D59B88AE22D2E56BC41C1A8F224791E9
            3BB6B78EDADE073A36D65A1CB7F7673B2ED9CE1823A945A0CE418DC665E6C7B3
            D4430ACD2478FCCD3485A22F1FEEE9D5A95955F27F8EBDCB4FD715DDB536CB9D
            3AF7198EC0E5AB7708CC6DD74828373D6E2F1D849CE3932ED97735B599AA54D0
            B4E648FCA0BAAAAB15DAEA60D4185C1C1F3AFF009BA75F6BBE8EDBEADA0A5BD1
            4D6ABC1A94C56B9A8F2FB7AE757BBB6DD066F0DB6EB32D4D067370D456D2E1B1
            CE25F3E42A31D8FADCA56C70E98CC60D3E3F1D3CAC5980D319B5CD81B30F831F
            CBDA8FB536EE3B7377375B4F578ACD4F167B0D3BEE3CAD18C86CBCA60F0790C3
            5683B5B71D27DB255BD4CE424BE3AB5B8D6ABE91EEF08569614908085854FA2D
            687A13ECDB0DBCB67E35FDB82EC6AB5722A855483DADEA4E0E7D47452FE577CB
            DD8BD07B333754BBBB1B49BAA3F362F1340453CF56F9F0D510AD2252D6534F1C
            B2C324576BAB4615493C03EEBEBBBFE2BF727C7EA6C24DDA3B3E5DB3FDE17CAC
            78B539DDB59BFB8970A71FFC5149DBD99CB783EDFF008AD3FAA5D024F27A0B69
            6B2BBCB0B8B2F08CCB447F84D4777D9FB7A0DDDED971668AF3269AD7CC1E14AF
            027A307D63DD9D5FDCB4F91AAEB4DD50EE8A7C553E2AAB212C18DCD63D69A1CD
            FF0010FE18CDFC631B8F2ED53FC2E7BAAEA68FC7EB0BA96F68FF00027AE7727C
            6EE97DD5F2436EF5657F657C8ADF384A8C374EEDB9E3A0A3A0D95B7ABA3749F7
            4E56B331363E385F2C5848F1C721964A2448D74ACF21096E76FB496C965B8BF5
            F14B764280B352ACBAE461DA80114084EBF85B4E9643D0A362B39AC2D24BD4B5
            325E48BDA30283CB2694A9CB7CA94F3EABBBF98AF43C1F3A2B763FC4FEC0EC68
            7AEFE2341B970BBD7E5351E3735262775F7BD26DCC851E5F69FC7FC5D7D0D4C1
            5F84D9F96CC53C55BB8AB2229512C70454F4D2472A4DEEA3FBDB687796237DE7
            37277AE0B7452EF0DE796C866EBB3F9E5FBCA6DC5919D68B219297179DA596AF
            0F97FB04CAC093252544AB445D61711B2E80C2462345555A281D05B7183704B9
            924DC2261339AD4F0380704554800818269C31D59AEC75D8D8EDB987DAFD7B0E
            DEC5ED8DA587C560709B6B6D53D1E3717B67018CA5FE1783C4506128E3A78B0D
            8AA3A1C7F8692158A389618408C6851EDA360747769768D19C86C4DA9367E8D7
            252E1CCC994C250DB23053D255CD4C23C9E4A8A52520AF89B505D075D8124301
            B1424AD734AF5AB4DAEFAF90C96B6FAD01A71519C1F323D474A2ADC950E3A379
            6B6A63A68E28FCB23C9AB4A47EA1AC900FA7D27DBBEDDF8E1DE5BAF04FB9301D
            69B8EBB11F62F91A795E1A6A1ABC9502D043938EB3098AC854526573D056D14E
            8D4CD470540AA66D10EB7F4FBF1C7107FD5FEACFA79F578B67DCE788CF159B98
            A95F2048A56AA0905811C280D7CAA7A8D539FC2D1B14A9C9D1C4565F0C85A652
            B14BE431149DD6E901470436B2BA6DCD87B66DA7D23DB5BDB2591C46DBD85B82
            B2B7115F5989CA47594CB86831B97C7CD4F4F5D85AEADCDCB8DA2A5CDD24B529
            E4A37916A5012C630AAC46DAA806AAFF0087FC1D356FB65FDD3BA4168E594906
            A280114A825A8350A8C56BF2EA44D94C7410255495B4C29E4856A23956559124
            A775D693C6632DE485D390C2EA47D0FB61DF7D6DBFBAC336FB77B0B6867F68E6
            56392A22A4CDE3E7A315D4495B598E5CA626A5D4D26670B515B8F9E386B69249
            A92A0C4DE291C027DED91D4F72907A667B5B8B590C5710B238F51F3A54791151
            822A0F91EA2E0F7160772D34D59B7F338CCD5353549A2AB971B5B055FD9570A7
            A7AB7A0AE585DDE8B2115355C4EF04A12545914B28B8F63C637E0DFCAFCAE320
            CBD274C6E25A2A8A582B51ABB21B6F15531435112CC8B578FCA66E8F214354AA
            E04904F1C7344E0ABA2B02058452B0D4B1B15F903D18AEC1BB3AAB0B4C115CB2
            039F916041F91151E7D24EA7B77AC68EBA3C6546F9DB71D7CAE522A41928249A
            5606C7C69197F229FC11704720DBD859D85D11DBDD5115355EFF00D859BC063E
            ADA1869F30529B29837ACA919030631B3B86A9C8E1E2CBBC78B9E5FB379D6A84
            31994C7E32AC6BA1C64A91F967F671E925D6DD7B67A4DCDB32A9F3C11E78A8A8
            AE09A56B4CD29D2AB1BB9303989DA971B95A2AAAA589E73489305AB34F19815E
            A92964D1512522BD546A655531EB60BAB571EEE5FF0096675F770F636C1A4C6E
            E0A2C91EB48F22D53B12BC64E9522AAA04C965F1FB9A92118EAD194A18B1B98C
            5E9D350B0EAD64C7A946AF7993EC97BF9EE86C7CB5B7F22EC3CC4D6FB7D84B2C
            809820902C1232694D734725024BE2950327C42A6A00031FF9FBD8CF6FF76DD6
            F39F37EE588E6BABD48D356B9575BC7E22962B14A952574025857B2A38B6A29D
            F2FBE5B6C2F8C9B0F33B8F3DBC71B83C8E369A6414B3AC12D49AFA9A6A69F150
            A53D4D34E2A24A9138D0A8AC58B0045C81ECF7762E037D6C5C66F3A7DC5B7E5C
            2EDCA7DCF9CC6ED6C8B6571F9215786FBBC8CB809D04191ABC8235562200C454
            A89548B4966E3DF557DBEF72B6DE67D96C2DEE6FBC5DEC59A33B682A242022BB
            9D28B1AB6B20955A0A921450639DDEE27B2B75CA9CD4DBE585804E5F96F7446B
            AC12BACB32215666928A887BDBC8649639EBE20FCC7EA3F939B0FAFE1DB1BFA0
            DD1D973F56EDDDD5BF3151E07338B931F99831FB7E8777F9679B078CC0B3D16E
            7CC0874D248D13EBD5006846A0B7C46EBCA6E9C1E230999EAC4EBEC051EE8872
            54F9A5DE38ACF9CCE4697159B80519A1C7E2E8A7A6F24350F2072ECA822B5AEC
            08823D8C8794F61DF26BCE55DFFEB2336CF13136F24350EF0B57F508202E8145
            D353AABA8E499FFEF036BCC9CC9C942D77AD94DA1FA9590113C52E9611CCAA9D
            94F2726B4FC3A7CFA04BA1BAAA83647CA8CEF63D77C8C7ED8DD353D3F9CDA54D
            D7A3ADB3BB4E3DBFB732BBCB606525DC11E66BF756728E768ABB030D3BC3E149
            67355AF52A4050B466B2BBEE39A69701B0B3196C346AD243908C51C704901008
            995AA6A69C9529F4FADC1E09F7386E3EFA7B69B4DC5F5ADFEEF3ADCDB4AD14B4
            B4BC654923728EA1D6DD91A8C08AAB106848A8CF58AFB1FDD679FB76DB2C7741
            691882EA349233F516E0B248A1D0E9F18B0AAB02430561F8954E3A3AB91F90DD
            2788CE4DB6729D93B62877153574F8CA8C2CF58C32316429A67A7A8A56A61119
            0C914F1B29B0B5C7D7DD58FCCCE95F91BF28B7C6D48BAEBA7AB32706D2C04D49
            5D5CD9ED9F8A98D4D5D4090C064CC6E3A055A784462D7B5CB7BE62FDF3FDD3E5
            9F7479A7952C3934FD4DB585B4BE24BE1488FAA6746F0CF8891B055550DC29A9
            8F5D12FBA5FB15CD5ED972BF317EF68BF56FEF432278B1328545A5451C8D4C5B
            39E03A91BBFBEBA836161A2CFEEFDF788C1E26A1CA535554A5748D52E03314A5
            A6A6A39EAEA5B4A9368E36E07BAB9EB2F8E5DDDDCB4990C875A75D66B7463F17
            591E3AB2BE0931D8FA15C84908A93450D6662BB1F4D5959053CB1BCD1C2F23D3
            A4B1190289632D849E1C8CCCAA8C5ABC0027F9759536BB65F5E2B3DBDB9645C1
            350057F322BF3A70C5788E969B8B7BED0DA5A46E6DC987C19684D405C8D6C34E
            FE0D4E82628EDA962678D82B100314602E54D9679EF861F27F6D5354D4E57A7F
            71134A222F438AAAC1EE1CC4BE7A98696314782DBF97C9E6B205659D4BF82090
            C510691ED1AB32FBC294100C6C0FCC74A24D8B75891A46B3240F42AC7D301589
            3F90F9F5071FD95B0B294C95D41BAF0D5142E188AF5AB54A050A8D21696B6409
            4B0AE95362EEA09E07240F600EDADA7B83786768B6D6DCC6BE4737915AA6A2A1
            13D2D234E28A8EA2BEA4F9ABA7A6A54F1D252BBFA9C5F4D85D8805BE8BE0B69E
            E6548218EB2B5683038024F1A0E03A5A4922448649182A0B5D8DEC353051F4BF
            D49F628BFC69EF45DC14FB613ADB393E5EA713499D0946F8EAEA0A5C56426CD5
            3E3EAF259AA3AF9F0B8915F51B76B63812AAA21926781951589507DE44D0F1A7
            FABFCFC3A5A766DCC4C2DFE918CA541C50800D69560748AE934A915A74D7FC7F
            0A15D9B27468239A4A76124CB1BF9A28E9E5963547D2F23471D546CDA41D21C5
            FEBEDAFB0FA0FB8BAAA868729BF7AF770E030D9234E9439E6861C96DE9AAAAD7
            22F4F8C39FC4CB5F8787352C189A897EC5E74AC1047E53108CAB173C393C3126
            86F0FD7CBA66EB6CBEB2A7D55B3283E7823CF1A8122B838AD699A53A878DDDFB
            5B2F94A8C1E373F89ABCDD2C12D54F868EB611968E8E07A58A6AEFE1AEC958D4
            11CD5B14667086112481356A36F698D89D6BBF3B3B32980D87B5B2DB9B28CE91
            BC34100F053BC91544B0AD6E42A1A0C763FEE569241179E58C4AC9A13535816F
            89A0E3D376B677578FE1DAC0CEDF2E038F126807034A915E1C7A77AFC850E2E9
            66AEC8D5D3D151D3C6D2CF535322C51451A0BBBBBB1002A8E49FC0F76A5F033E
            1BF766D6F901047DABD719CDABB7F29B3330B1E5AA7EC3238D35341B9766543D
            15456622B6BE9E8AAE7A77678639DA36A848A568C388A42AF18A54758DA360CD
            F235A53D29D0B397F6BBCB0BF692F6DCA4662600D4115D498ED2687D2BC734E0
            7A29BF227E4F75E75FF4E6F1DEDB7F75EDDDC390C1D14AF498DC7E6689EA6AAB
            26A3AE4A48A35F23336BA94084AAB696201E4805A3F98F752E317BFBB9B77C25
            20829E6EBFC7D346069B250F54EC7A68D01BDACA201ED6EE36D224913A276B2D
            3FDE7B7F6E3FD5C7AAEF1631C925DDD37C551FF1D1D47F80DB8B2BBA7E29F586
            7F3F33D466F3955D8F97C8CCFF005927AEED7DF13B3F36203090102DC2DBD91E
            DADF107E48EF5C4479FDB7D4FB82AB132B4812A2B6A70B85913C53490379A8B3
            994C75740ACF112A648943A10EB7465625BA58D68A7F6744716C5BB4C8244B36
            D27D4AA9FD8C411F98F9F0E8CD65B7D6CEC156458FCC6E4C4E3EBA717828EA2A
            E35A9980FAF8A117792DFE00F3C7B0837B75E6FAEB7CD4DB777DED5CDED6CC44
            B24AB4797A1969BEF2963ACABC7FF12C5D4956A4CB6227ACA09921ADA5926A59
            CC64C723017F7B6565F8811D17CF6B716B218AE2164907911F322A3C88A83422
            A0D307A7BC5E5F179AA635789C8526469D5C45249493C730867F14539A7A8546
            2F4F52914E8CD138591430B817F68BF75E93F4E3ECFF007C17F85B91F959B8EB
            6A2BDEB68F6861B254B4334F4D3411435B5702D3E472D056CE923D7D3525263E
            7A74658E38A4A86AD5F0CE8F1383A35E038FFABFD5FE435E845B16CF1EE225B8
            B9622D9180A0A771C123D40A52B402BAB0450F45DBE4CFC95D81F177AD335D93
            BFAAA41478DA71F658CA451264F3391A82D1506331D0B1447A8AA951AECCC238
            63469242B1AB30B3BA7DB3FCBDF66FF12DB381E85DDFDBB47B4DE3C39EC5C06C
            4EB7CDED6DC935053C5155D5E0B33B9F7463B299EA486A4343F7F2452435D246
            66827A9A7922A894E6DAC22F1214BC98448FEA68C3D305587E5F1742711ED4AA
            56DB6A578D71AB421069E858D4FA54F1E353C7A275B773BFCCC7B531584DF716
            2FE3F747E177551FF16C6F59F626E0EC24ECCDBB8DA9793F8741BBE970BB42B6
            82832F5D488952697CB055D1C73AC357053D5C7353C4543E7AFC52E87C0D26C1
            ECCF8E69474B83DE34DBBEA37450E272B2D4E0E93214126DCCCD0B2E12B01AED
            9F98969B76C9154E288A586921829E38E8E99D65F2DB74B4B685637B50E5FF00
            103C380C2E3CBE5DA7F0F453BA6CB6CC3C7B58C2712C070F5A81F878D2828000
            280798C3F0BFB6BBFF007D57F6CECBF909B62B36C6E3EBFA8DA5FC2A2C96026C
            4D4D6D2E5E6DE387AF971D94477C5EECDB4B59B37551E4E99EA96A649277FBA9
            E3688455F1B23E2C77E76463A5CCEC8EB6CD66B1092F8D2BA59F13868E746821
            A98EA69133792C6CB594534150852A225785CDC2B12AC013846AD299E88A1D97
            73B95F120B4631D7892AB5F98D4454670463E7D1CACD6EFDB1B71E28F399CC7E
            2DE736852AE711B486E45947376B8FA7D7DA6BB13A17B87A9E0A6AADFF00B033
            B80C75634114198294B94C0BD6547F1030631B3F86A8C861E1CC490E2EA25144
            F3AD5F8623298FC6558EB4B52BA4D3ECA749EEB6EBEB3A1B8B66553E7823CF1A
            854570715AD334A759B19B9F6FE66A1E931997A1ABAC489E734493AA569A688D
            3AC954B492E8A97A447AB8D4CAAA630EE1756AE3DF0C1F45F6AEE5DA155BF309
            B4E6AEDA94587CDE7EAB2AB93C24222C46DDFBE39AAC34751938720568863272
            504464711FA15AEB7F004FEDEAD16D77F2DB1BB8EDEB6E149AD5782D6A695AE2
            87CBECEA754E52828E48E2A9AA8E1926A8A7A4895F502F5354F1C74F08B291AE
            5925503FC4FB5AC7F117E493EDCA2DD72F526E7C7E132196C2E0A9A5CC1C6E12
            B4E5B716E6A2D9D83A39F0D97AFA1CCD1B64F70E4E9E9E269A08D0ACCB2EAF13
            07F76D0F42C01A538F953871E1D5FF00736E7E124C6D0AC6580152A0D4B051DA
            4861562388F9F0CF49793B2B6045913887DE1B7FF890A7ACAB348992A792534D
            8FA09F295D32F8DDD592931D4B24D2589D291B13F43EECE697F96357E53E2FE7
            3378EEACA897BD8603639C452CBBBAB28DE0CE1CDED86DEC2D90DD54FB3E574C
            31C95F56A80FFBA3F73C5ED4D9426F259200B43A46962DC4E6BE54C7DB5E84D3
            72F409B52325AFF8F944A9D67071AF8B69E1ABE5E9E5D137EC4F9E3D3DB1FBB3
            AE3AEEB3B0F154F8CCCD6E71F744D4D4ED955A4C7C5B7738708F50B8FC7D7646
            9D2B371251C68630AD7275FED2C84548F6874CEFCEA6DF557D75BBB6F55506ED
            A4971504B83A6A8A2CD5434F9AA0A1C962A9E9A6C154E4E92AEA2B68F2503224
            5248C1DF4101C150DDC5B4D6933C1325255E22B5FF0007413B9B29EDE510B467
            592000335AF00295A93F2E8EC6CEDE7B6B7F6DBA0DDDB4B26B97DBB9435CB439
            214D5B44939C6E42AF155A453E469A8EAE3586BE8654BBC6A1B46A5BA90488F8
            5F85BF27B706228F398CEA4CD3632BE1867A6A9ADCA6DBC51F1CF1ACA827A7CA
            E6A8AA68E60AE03C73247246D75750C080C2A9704AE474AD361DDA44575B33A4
            8AE5901FD85811F61C8F3EA2577616C8C6D7BE2EB773E261C946A5DE83EE564A
            C0A2FEAFB68849291C7161CFB2F7B836C6E5DA595AAC1EE9C066B6D66E8453B5
            661F3D8DACC3E528FEEE961AEA43558FC8434F5707DCD154C72C7A906B8A4565
            BAB0276CA54E467A2C921961631CB13238E20820E73C0E787F2E951455D4592A
            68EB31D594B5F49299162AAA2A88AAA9A46865782611CF03BC4E629E3646B1F4
            B2907907DB0FBAF4D752BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBD
            D7BDFBDFBAF75EF7EF7EEBDD7BDFFFD6F9FF00FBF75EEB7F8F7EF7EEBDD7BDFB
            DFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7B38FC15EACEC9E98F87FBBB29B3F6AE
            457B5F3FB5B3199C64549F62B5D4FBDB74278B6FD55551EFC9B1788A1A9DA98A
            5C69C9523A8881C7CCAB0D54ADA6739D8D2092FC47707F4D9483FE1FF0547D87
            A9336EB49EC3635448E974E0B11E7A9B854352840D21870A83C4E4D387CFBDD1
            D49BF7B9BE3EF517666EEC3D0ECFADEC4A1CC6EFC5D75666618EBF6860A9E76C
            8D14D26D486AF311479CA8964A4A69D3C6527A98D8CD4E8AD346AFF883D67DAF
            2F59EE8EA4ED5D999BC66CDA3A7CDE3B1895D518D8A8A7C1EE482A9F2B8AA3AC
            C2643F88A4BFC46AAAE4795FC6EA2AD0452B68D3148175BC470DFDBDB2C03C17
            4D2D547C79FF00C76BFB7AAED96D2ADB4CB3C741E5919078E41AF1FB388A1F45
            07CC5EE0E8CD8FB976B7676CEDEDB4DFB2ABF3BB76A0478DAEA6ADCA5754E2A6
            A2A4A0C855514E268DE2A3A4A5A75D2CA5345359D7925AB83AA7AD67DB7F3BBA
            B76EEEAC7C6B5D8CC9EFDC2E72158AA63A6A9A9A0EBEDDE9F7547F794D49552E
            36BC2A54D2CAD14666A7912400061EE3DDCF6E6B6BDB9894131B1257FD290347
            EDE90A454DEACA42B46EF07FDE1BFD43A3E5D95BEA3CC7C7FCAF606CDAED1165
            36FE133586AB6304B253A56E4B18DE1A95A69E7816AE956568A78D647F1CAACB
            7257D98EFE667B4B6BE67B08645BEDA0A8C1748ED2A2A1A72541581378761C91
            88C5B51FD600B737F6BB72B1FF0013DBE658E8BA748FF4BDBF3F9F4AF7386390
            CC64A6A11E3F22C7A2AFFCB15B721E96EC0AEDD15726472DB83BDB79E66AAB64
            BEA7967DA3B0127E3E88056432803E800F6397F74F6F673F96661F194F48919C
            DEC3E83A6C95400354B351E73ACA56B9B35BF710F17B5CF3EF5B6D9C53477BD9
            9A63FDA8D5FE5E94346B2ECD6501F80C51D7F62FF9BA087259FDE33FF33CEABC
            265B3065DBF8483B432389C42FA5520CA6C7ECD8965750E3C8E12862D2CCA748
            0C07EAF6BDFE5ABB9B358DEB9DFF00B5B2F9CCD67A936C7635761F08F98CA57E
            4C6136F63B68EC7871FB7711F7B3CDFC37098D059A0A488AC30F918AA0BFB7AD
            6D21BA48A367A4A0D57D7B49EDFF00553857D6BADAB5431CE9E2164590A8A9AD
            0695A015E00790E1D02FFCD9FA3307B9770ECADCB88A1C7E2EAEB31263AC8282
            92928D6BB3190C86E2AA973B5CB4F0A9AACA54B482392A5C348F650CC6C2C59B
            69752E47E476E0EADA0DF7BA3776FDDBFB6C41B9B74E4F766E0C96E88E18E688
            D7478580672AF20A9FDE5ABC4A24F02A1F2D340C0DB4A90AAF619770DC37410C
            0A20B64D5A5574AFC4AABF677328FE7D696DD274B313485EA4135CD7CE86B5C1
            F3C70EAC8FB1772F5CFC5BEBBDE191D83B0B61EC7CBE61A2C66DBDBFB436CE0F
            69AE6AB69E68A8A1AFAD8307454092D0EDF5CB995A690688449604190061C3E6
            6EE5DE98CDDFB67AA763760E53AA360ED6EB8C56FBC8CFB1B2990DADB9F39B8B
            2597DD9808E932FB8B15594B5AFB7F158EC32B53D0C261864A8A9792A0543454
            7F6C5A20936EB6F1FC26CC857F2AFF00ABF33FB1CBC135D4E23F1CA42A9ABB49
            53535192334A018F539F2A127FE5FBD51B73B9A8BB4FE4377A6021ED6DF19FEC
            FCC6C7DAB8FDE74947B8766ED8D9F8FC36D1CF0C86DEDAF95A5AAA1A7CFE5725
            9368EAABE5F34CB0D1A253FDB09AB7EE9A4D052FCABF83FBDF35BFA0A1CCE6F0
            F80DD9B863DC18DC5632964977375AD76E118CCED1C5252D5D2637219BA3C2F8
            32468929C49056D54500A78E60A87463DBF7086758D546B55E18D2DFEAFF008F
            7A0E989156FF006DFD621BE2A1A79A9201F9134A1A791231D2E3766523F8DBF2
            D7A6F68ED8C9D545B73786E6C5ED2C7E0F2593AEAD31E0F79D4E2317518B9E5F
            BA82A6BE8B135D91F2507DD3CC564A581A5333C57666FE53FB0B6FE2764F612E
            6B174F535B87ED6CD4944D5081CC492ED4D8AABA51F5292B762BFE3EC3C36A2C
            E7466540DF6715FF0057FC575BD8945A5B5D4607FA39E3FE953A4BFF00366DFB
            D9FB6369E0F03D79B8EB36FC3BAE829A83275141AA3AA922126E29DA386AA378
            E4A6FB8FB68D1883CAFA6E0B5C297E33776F676FDEE2AAC1F7055ED2DCB85DE3
            B66B377613118BDAD8AC2C9B2B2106731AB06230F5D8D8A9F255D827A2CE344D
            FC526C856134901F38633B4C26BAB1DAE68E6B51512C580EDF8BF3FF003FF97A
            7AD65BB137EACA194A12050632303E543E79E1F3AAAFE4C7C6DC7F4D742439AE
            8BDE1D87B7370ECD8E9F119BCA6777A65F72A6F2C7C788962ACCB66B199A7ABC
            250677EEB1EB501F134D8CA4433CCA29C4621485BFB73B3F7FF5CFCA6A4DBDB4
            E9FAFF000DD3341BE76360329B220D91B7506E393B161C467F776E5C86656897
            70C1BAA6CDEF4A9AA8E5A3ABA6A796A29A179E19D9EA8D4D5ACEC4A5A4771180
            5C36AED5FE265FF631E5F674D48D771DC83048043A80D34C12C6A493C6B56AFC
            CF1F3AC1F8DFD35376A7C3AA4DF7BB37F76ACFDC99BC46FF00C9E3375FFA44DC
            F1C1B7A4D9FB8B3BB6F6C61E836F1ACFEED556DD7C6ED481668ABE8AAEA74D5C
            EB0CD0A8A614C1FF00F346D8FB67769E9FCC4586A383375180DED47155D2E3E2
            FE2F91A2A5A8D973E1B0ED531426B6AE9E86AF2F54F4B016658E5AB98A28695F
            525BDDAD64B189EDC16110D3FED496FF00567E5D33BAC114E119D2AF46181934
            2283D7CF1F69F5E9F3F96436E6C7A77EEDFDC59FAECD262B72ED59C7DC55CB2D
            34796AA3BC693335F1D3B38A682AABA2C3D324AE8885E3A7895BD31A0505305B
            47E65F63E3733DA3D9DF25772F5C6D17871AB92CF36FFC9EC9DAF8AA8618BC35
            0D13EDDC2D66C8D878713B3A4523D232AD4563DFF7A49DA56A6D123DD4920927
            269C7BB42FFA5CE95FC973F21D263677E754F77B818D48AD75114E000A0D2A3F
            23C7D6B5E8C157EDBF891D4193C16C2C5F52ECBCF6F5AD192AFC26122DA116FF
            00DFF938D65ADCBE42B64CAE4A8F72EF1C8AD39591C4951348208230AA522895
            56C3283AD30D96F845D858EDC3BDB6F777B54F59F6084DF51A62B33419CABC0D
            066E7C1E444F05666692AF35B6B23414EAB5A6A26AA390A1150EE2A7530712D2
            3175791784693695C77529E58F56EEE8CCC6B2EDE627984C3411AB19A703E791
            4E3C6A2BC7AAF4EC2EF5DC727CE8E95DA1B7F01B93AEB0F4FBEFAEE96AF015D0
            647055D0D36E9DC184A0C8531A79A0A1A98F1792C4554DAA9CC490B52D598803
            171EC06FE55192DC1B037876FEC0C967F3991DB389A6D8CFB7B095D94AEABC3E
            D9193A8EC1C866060717513BD1E23F8CD7C8B2D518238BEE2550D25C807D893D
            B4B9B6B2E63B7B5BC70B6D3930D73A5493507FDE82F404E67D9E7BAE5FDDEDED
            C179A2D3246A49A0CB96A03C2AA4934A54F4A4FE751D0782ED4E94DBFB828B1D
            8FA6CF62F2390C9D655D2D1D2D3E433DE17DAF4746B94AB8D127C90C5D244CB0
            095A4F0A92100F6733B2718B96EB8EE8CEE7B7666B33E1DF7BFBF8463F279DC8
            57D1E221837065A9A868B194359533D3D0D3D0D0158A3489116353A140048F7D
            77F6CF97A0B2E59B696D6D634BB16A8ACEAAAA58AAA9249146259B892734A9E3
            D7323DD1E6BB96E6DDBF689CC86CCCCA42B12575548534AD2ABA8AAFC874377C
            02EB0DB1B0765F46AED3EACEBCD9F951F1ABA722DDFBC36DECCDB980DD1BA32D
            92D8BB5F23B82A77066B198CA5C96667CCE6A956AEAA4A896479EA4091CB37AB
            D8B1BAF6DE2D367F55515340B48B59D8748D50C093ADA4DB5BC15C3126F66644
            36FEA2FEE20F652969BE410C240B668A47D3E7A99E3153FEF3D4BDEF20377CAD
            B9B124BA153F9696E88D7C39ED2DE195FE607DF13E7B2EF94C7607A27218DC55
            269548E18D37D74FCD03AC49E97911B275035FD6CF6FC7B2C7DCB9EACA5DD34D
            D65B1BB177D536E6AC5A24A5C6E1F726ED831F8DA3924F040DE0C755AE310308
            9962A7565660960154165933DEFE78F6C7DB6DBA3BDDF2CAD5398EF159A28842
            824B8A9D24F886320007FB47663A41AE966644782BEEEBB37BB1EE15FCB6B6B3
            5FB72BDABF84D234C7C2810500408D22B6061140A79E14315B93DD9D2DF1A71F
            4999ED4DDBD15D1D519768EBB7467F74E57AC760CB9CAFAB90CD92C865F27B82
            B7052574B51354B34F3D4CB2348CE5989663CCCECFDDEBD79B068FA0BAF37BE4
            20EC9A8A482B3B3F7954E5AB7706EBDABB772945535F57E6DDB5B9115389DF5B
            925AC89E85634925C6E2A46969A3A0D78C97DF1FF997781B86F1BBEFD2A85134
            8F458C2AABB6AC5142E2241D80FD85B57757B03B5EDF1ED7B6586CD6B3315863
            0A58F731032C59FF008D9B89F21C298EAA7BA23A6EBFE59FC88CDFC99ECFDB13
            CDF1A36555D4E23A53638A6876D6D2DF3BB31D90A6A7A6FB2D9B498F6872FD71
            B6E0A597F89334B04193CC471D2CEF908A1C9D32552ECFDB5DFF00959729D4FF
            001AF78EE3DA1B23FBDF3EE4964C0E5B23B41F2FB8E2C62602BAA63DCFB6F1ED
            B9AAF190D063E28E7A56A9FE1CD3C4ADE369E22C81CB39E42D0C1AC847935055
            E3AB87AFF3D5C3EDAF49E4B4B9959D2C24296C1ABC4AD4D2872057CB3E5C3CC6
            2DF3B4769F424737FA59EE9DAFB43275D87DAF1EDF9B21BCA083358AC7E14E45
            B2D1C11E0B372CFB7E2AF15F52C56A9698568591A31278D8A13EFF0012FADF71
            633B5B70E2F7BFCA1A6EE2CAE3F1B5F0663AEB29BB61DD9B976DE530595A5A49
            F21506BB77EE4CDE17F85544F2D15653AC34F1BCD508273E48615021BEB58E96
            923C40B237C5AB5FFB4C7AF4B2C2330C932FEF1F14D0D549A9041E396245320E
            064E780E883FCBCEE2DB3B33A164C9F5275164B666333726363C26EEC4EC9AAD
            A5B5F2149B869A492964A678B078AC5D78ABA60B554F2DE4631C64C60A3B9F65
            AF7AF56EDBA0FE6754D91A7C463E931390DC754F5D4745494F474D535F97E8D9
            32193AE962A648A37ADCA662B26AAA8948F24F512BC8E4BBB125DB96DC1D85C2
            0550EA58FED23FD5C3A482DD63DEE09D5003A9BE5C6335FE7927D73D0EBD17BC
            F73E43E006D5DD7FC46AE5DCB06DACB8A6ABAB9E5AB9E18F15D8796C5E3A983D
            4B4AE29E8B19451C11477D31428B1A80AA00381F2F7B0BB4B626E8C46D0EA0DD
            583EB7DA5B6FAD28B72D7490ED2DAD9EC8E673198DC1B8B1AD4F5D26EAC56769
            62A1C651EDB89A014D0D3CAD2D54E669251E1585D820836CB42B711ABABCBA74
            F15D2AAB4E23F16AAFE69F2E8CEF1EE649098A6F0D556BC05735F507D3FC3C7A
            279FCBE7A6301DF7B5FB2FB93E41D6EF8DFDBF77076ED6EDBC3AA6FADD9B630B
            B7F0584DA9B5F3314988A3DA197C054AD45756EE89A29FEE67A98961A2A71047
            0B7DC3D426FE4DE4B1DDC1F0186EDCCEDBDBA998AEC5757EE865A1C6AAD062B7
            2E5B3FB569F255FB7456C95B578B0F479BABA68DC4C6614753244CEEB249A8E2
            1DBAC668E7B4B7526171A9698EE5507FCBA7A4F7B5BAB00F2A82E554F0F334E1
            E9C48FB3A527446D0DC5D53F3EE2D9D2EF9DCBB8B0F353EF3C463DB37966AAC9
            D66D7A4C06E6ADC5D0E726A68A8E0C93C5558682790BC5A1EA69D25D2AC89A51
            9D1FB123F8D9F0A6B7B4BAF531147D99B8F05B22AF079FCE62A8724D85AFEC9D
            C5B671D95CD2D2B41051D7E530B41B89FF00879AA49E15FB3A74A84A8895E290
            389B1BA5DCAD246DA23341F35D25BF9FF3AF0EB56F10B4DB224B6A2CAC012481
            5AB9153F3A03DB5AF000D40E969F22B72D5FC8DF967D4FF15727579EA3E9B6CB
            EF0CB76ED1EDBCB55612BF74C1B376D6E1CD6236B55E5A8CFDE51EDFCAE5B051
            C1915A7686AA482A1BEDE6A7984732357C50DEFBCF6FFC914DA199EE1EC6EC68
            2AFAD72C2A719BC37DEE6DD5414B917DC5B4238B274F4799CAD753415B124B24
            4B2AA0916399D4369620BF61B8472C72A5D8C97EDFF567D3AB5BC26DEEC47F52
            ECDE11342C4F02B9C9E977F343E35F4E64BE3BE5EB76C75575EEC1ABC365E0CF
            0ADDA9B336DEDAADA8A1C663334D251D4D561F1B413C9452B4825313378CC91A
            3117507DC5DF1B123EDFF9DFBBF66E64BB62F1276EEEEA8802472413BD06CCEB
            BC7C2278E68E4FF80E72FE78CA94749A28D8370413DDE6C7EA76C81ED97F5140
            03F69FF57EDEA8078BB94B13FC11D1BF3A2F1FCCD7F2E9EFA47B131DD2FF0002
            B646EFA78D255C7E377852504659409AB9B78EF5A88A1D482D796A29CAF1FD7E
            9EF97CA5DEFD8580ED2DCF86D9DDA193EADEBFE88A6DA943B376E6CCAD9B0B47
            9AC96476A6D6DDB92CA6FDA213C943BDAA26CAD67DB2D2D7C5363528A0082943
            CF5B25507D75ED9F48A54E99357E6BAA99A7F3E39FCBABDCACB3CD34A6E4A471
            53485240E00F77F17D87141C326A8EF853D25B2FB43A761EEAEF0DA7076676F7
            7BE5F79E537467F78471654ED0C361B76EEBDADB7701D6CF242955B0B174985A
            515426A295322F5952CED54D1C145152A8FE426C0C2FC8FF00861B5FB3F3788A
            38775E369B636EDC5D661A8E08A08721BCE4C060F70E328A6AE86BF294FB6EB8
            E77EE0D345528D2545151BCB23F82CCB6F60B3B8B1BA30050033301FC3DA352F
            FA5FE634FCFAA5DC2B7F670492005CAA907FD352BF3A66BF90E34EA0F57EF3AF
            EA5F9B745D250E727C9E1B76E1F7361DA0C9D5CD3D5B506DCC4EE4DD384C8D54
            74B2D2D1CF9FA6A7C07844F2425560A8A8088865B8D737B1768546CBDC757889
            D0A18A4602E08E01FF001F60646D42B5E807B85A9B49DA3F2EAD6C10C0329B82
            01047D083F43EF639FE5FA277FE5E9926D85916977ED56CFEE2DB74B36DECE53
            D0E7301BB67CDEF4ABC0D1B64A0ACA69B6E67569B2F8FADA77965A79228A782A
            032A3A3913EC7B6ADDDCC124AAAD6F8D5E79D5F0B7C88E86DB34FF00EE8628D1
            86A01C1A1C825988FB0E453CF20F9F5487F391683797CBAE95D95D834B4B375D
            6DBECCEB5DE397C36E2C4495F83DC9B6D24C01CB4D362EAA96A6937160E41499
            0A0A88C453C52BF9606562197D906EECF9254FD7FB276E60362C749143FC3E9F
            5353A200FAA31C1B0BFD0FE7D86F74B7B8FDED71E2BB2956FF008BEB77DBBA5A
            5A45F4F438EAE3319B6A3FE215D96C9EAAAAB9E7610ACAC5920850D95516FA47
            D3F1EC36E89DFF00B9FE45F6475BF5766686AE2C46F1CEE7698D7A525E8F273E
            D2DBB53BB3238A59A5A69692AC253C74CB590ADDD69EAD6FA3C91B7B7AD8CCA6
            406467620E9F95169D21B1DCDF749ADAD658C847639F23A57511E87CAA3D08E1
            51D41DFF00BA709D71B43716F2C83D3D352E06821AAAB779550430D4D5C54514
            8DA9C08C3CB25949B02C0FF8FBB5DF90FD1F53817D83B776F7CC387E3DC38ADA
            31B55F5E50EE0A2DA35F9DC8E4F29916AFDE393AFA4DF7B473197A3AAA7A0828
            69E0A986A69A91E82668191EA2A6E32E5FDAC3C524F39614FC40369D55F81997
            FE2ABE7D1A6EB133C88D1EE262444F841A54D7E2A8604F963CA8694A9EAA9FA0
            FE48D277CEF0ED4DD99EF8C199EDDC050EF69317B3FB09F6D64F77E2B118CC1E
            1F1621DB589C749B4F3F86C56556BEBEA3233D4D3D453D5D553E429D66464A7A
            73EDE372613A6F25F0F77DF546E8EFAEBFEE3DF476267593234FBD7010E7F3FB
            8307254E7B633CB8BC4EE6AFC8D5D7E2B25438E8DDE49E797252D36BA9F219A4
            4679AC2DBC7B88E1858DB499662A3453D0371F8AAF4A75B611CFB71B692E048F
            A38D4549195273524507139A66B5354ED0EF5F9299FF009A9D779AC0F40766F5
            F752516E6C463E4A8C975F6E74C261F0D9714987DD759539AC8EDEA4C7C14F55
            4153585142429451CD6888F1893DB1FC2FC4C3B13E116EADC7828E96837F6D9D
            91DD53E07392D15157BE27334195DFD5B86AD4A5C853D5D0D47D9D5C30B68962
            92370BA5D594952822D9635BF8CAB7FA221A7F459B3F9E91FEACF5BDB83DBED7
            E1261E9250FA1D4D4E9DBE7857EF1DD9F26BA13A7AA32F908BAAF79F6B758516
            F5C0E3F215F896DC380ADDC5B2F1F9AC54F92C4D5D0E529A9EAA87253A968668
            E4562ACACAEAAC0BF77176EF70CFD733603B1FBE2B2B29AB5B01994A6C6EDAD8
            9B5F254D95DBF98C6EE8C0E431F9CDADB5F0B9DC5D762B3D87A5A9865A6A98A4
            47857922F7279B78AEE5710AA37868DFC4DF87E5C387D9D6AE61716DFAF74686
            87C81A835041001041008CF4743AE3E1AFC63D9FBC1379ED0EA59E97314B0677
            186B73BBF3B2375632A2873D87C86DCCE51D66DEDD7BC337B7F254992C3E56A6
            09239E92442B292006B10779BB0B72E53E0B6D5C9AEEEDC98BDC355B3BA56297
            79D16772945B9AAE4AECF6C18F25929B70415499592B739473CCB513198C9389
            9F5B1D66E2BB34B47B83790C6AEB1AB515BBA9FA47F602D56FF4C4F4F2976B18
            478AD94435AE734CD7E7D56841F1A3AFE97F995E11EAB696D7DC7B42B731DA39
            6ACD9B99C0E2729B6040BB2BB124C4E3536F5651D462452E072AB4D252446109
            4CD0C6620A501F652BE3F754EDAEE5F939BBB72EE3AEC8EE8A8D858EDB4990C9
            66EB24CCD655C99A5CAD309EA32390FBCC87DEC18FDB2B490C8265D14B2491D9
            9480A15901DC4C873E3BBE4FF0AFCFFDE6BF6FEDEA91C311BF999BBA48D471CE
            5ABEBE7414FB091D58CFCA2ED98BE347C79D3B170781DB795AEC6E5E87656070
            F8DA2C4E1E87293CB1488697118F4A3A44816BB2E6A2548D175B92C4824929DE
            F3EEEEDADBDD93BF7B269FB467C060FAEB7D6E9D8BB23AB319535547D6757B4F
            66E7731B7A929371ECC4AF1439FC8EE0A25925AEAE9CB56A544F7A3969129A8A
            3A5358A45B0B9B7B39A2EC2ABAFD3BB8FF009F87CFA62733033DFB5D1051D82A
            D7B6809C11E648E24E6BC08A0A25FE33FC59EA9A9E84D8555BB76BD4EE5ECFEC
            DD95B6BB3F7EF6D6E2929F21D994DBE77A6130FB82B460777BD125760313B7AB
            3C74B8FC7D304A3FB5A702AA3AA96A2B25AA103F981F44EDEEC9EAEEB3EC8A6C
            61A6DD10665F69D3D4C14F468F5B80CCE1F3BB85297235028FF8955A61EBF05A
            A813EE04107DF559F1B34FA975BA5BD9BEDFE34350D1E54FF4757E75FF0057CB
            ADEE9631DE682CBFA9915F952B9F3C1E1E953D233E1EF66E5A83E4476EF48643
            2B1646928F6CC9BC27D735448D4996C1E536BEDF925A6856ACD152B64A9F72A8
            AC63099656A6806B0B1153AE6EE8C1CDB7B355B8B994AB534AE9622DC0623E87
            9FC7B08A30750C3A8FAEA136F33C67CBAB44F69EF76E93F5EF7EF7EEBDD7BDFB
            DFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFF00FFD7F9FF00FBF75E
            EB7F8F7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BD89FD318BD8798ED8EBDA0ED
            1CDD0EDFEB77DD587A8DF991C843BA6784ED3A0AA8EBF3D8D862D978ACCEE639
            1CCE3A9A4A2A434D08D3573C6D24B4F1079E3BC6159D56462AB5C9F41D29B358
            5EEEDD6E180B7D4357C5F08C91DA09A91814F33C471E90FD9794DE186D81BBB2
            3D7FB6EB376EF883055CBB4B6FD155EDFA196BB70D44469B14F355EE9CBE0F07
            063E8AB264A8AA69AA55BED6293C4934BA21936A3DD1F23B11BAF6EEC1C4FC57
            EC8A1C26CEA36CD57EFADC4FB12BA0C9BAD3438E4C1E2E8E3EC8DB1163CD164D
            AAAB25AB95289EA7C94D02A4D0C7AD2733867DBEC44D75730194E9FD35D4CA45
            077B369753A8F6D68D4FE8D3E194C48F76B1B43201171269FB0770FB7CBAA28E
            8CF81FBEB7FF006DF707737F305EB6DC599DC7918B6CE27A836B43D9B8D4C424
            35157999B395FA7A8F784F97A0936F4543430D0412D7C54A63AFAA96586A2A19
            65A705F677CBCDC9B57B771543BE7BA719B83AEEAA1C9D06E3A1AED9FB7E2971
            927D9545463B258C7D8DB6A8336F5E32D4F0D3B248B554E69AA242D107093426
            167BDED97A1D27B5F05AB8725B1FD1C96C53E5D2792430CA07D4831E6A31F970
            F3AF4687BD7F96F7516E2EA3CA5775475467315DB58A9B1792DAAB07646E3CAB
            E49D2B69E9EB7195ADD99BC72183828BF87544B51AD66A4A859A9A30B2943241
            3075DE792D8B82F91BD75F297ACAA69F7360E86AA867DED40717B9A1C85407A2
            ACDA7B8EBA871DB8D36E510AD9F62E4224C6AC352B4E2BA93C95281598CEAAFB
            76B4692D0B847641A48C9C57E6D96F8B87F47EDE934F09F1E2BD8854A9CFE60A
            9A70CE938F9F1E842E80EB9EF5CFFC56EC0F8F5DC580C8F5FEF4A4A6C8D0F5F6
            5E6DC5B26BB195145530C197C041364F65E53776429E3A0DD9472FF123534826
            FB2AB414AF2302B4E3177367FE1BFC89DB786DF1B9315BD77466E830B4304BB5
            B6C60773E0777C9435D5104D51B76BB28B5781DA358D819A79A460D97969632B
            39A496532FEF2E8F71B69AC9ED59D16D08ED762BDBF2CF771FE8D29E7E5D5A58
            ED6ED35C901724640A83F65411FE1A71A7400FC75EBCFE60FD099ADD1D6B41B4
            764C7B472D9BCBD4D0EFBDE5BFB6E576CE15D47054A43B862C5E1EB329BFE3A5
            DC89470A463F83C754CD2C3F75140B1B9897597EC1E9BDE7F18283AC763511DA
            5B89B05D7B5153B0E3C2EE54A2DAB5F8BCCED8CDE5F6EC5B86A76DE1B07908B0
            698E96992A20F1413A400C4A15917D904537EEE6B890DC2FD185603B8124B02A
            7CB8E33F97E4B4378D1451AC7A1801DA01A2D298181C380A7488EACE85F99586
            FE607FE9D3B9F1D4D96EB5C466FB230D89DEB479DD894F16636CB6D4DEFB6F67
            65297666377866B7261E97353E5A9EA3ED6549EAA99EA489D86876F65B7E1B77
            EF5AF546EDECFEA0DFC2BF1559B8F79D46E9DB3B968F1995DC54D94ACC9D1E07
            6F4DB565C56071990CBD0646338A8EA29A5D12D3D4ACB3248D4F24508AABED3B
            940DDBE1FF008C6BED3AB86AED2A3ED1F6F48619920B8B8B535019F50F3CD00A
            53F2041FB7862A643F9847C7CEF3ED5FEE0EFDE9E869F72D2E031B1E3F726CC9
            335B7F6BD4534543264F3506E8FE2DBA73386C1D5E3879CD3D4446786A29D962
            78D27492534CDFF286BBFD975C3F596DAF8D1B9F24F0ED4ECCA9ECADE5479187
            7452049B16F8B7DADB23295EF0E032B94DA0D8DAAACA1ACA2FBA92A25A65F1D4
            49AA466736DF7784824B6B7B78BC19C396980646F11D303514665D22AF45D7EB
            F6754BA8AE228615B56211581F3E03829E183E7EA050F9F523E31E23B6BE55D0
            769EF0F965D4D8FD8D0EE0EB9C6F53F595550EE5D8BB9EAB29B4B275198AADE7
            BE71A9B6B70EF3DBB8ACE67B358BC3E4E9AA453428A69E95A28D9622AAFBD81B
            C3E367CB8C0613726F9DC5BD7A7B7452D34588CBAE230B92CC6626C79A68AB2A
            F1B4F98DBDB6B73D06676E53656B66146F574F495AB2472CA29E9D67759552DF
            EDD7BB734068C40D5C41656FF6DF9F9FE5D6E58E1BC019CBA1D343A78D3EDA10
            456BC403F657ACBD63D7DF28FE2541B8364EC5EB9C57766D5AD926CBE0B218BD
            D9B5F6B51AD634F514507F12C56F1DC9B76B3139EAAC750C1255252B56D18492
            38C554CD113189D90EC5EB1C775653FC79F8EF80CBE0BADB1D1450EE9DFF0092
            A5C9EDC872D8858F1F97AAC76DCA5AA9E8B72E42A370E4659A97375397A6A613
            C51D44621AC5ACFBA8C22D78BB793317AD3E153DDDE78BBF957C942701E5C7A5
            B14758D608222B6EBF9638E335C9F88B64E4E6B5E82DEA2F8C3DFDBE7E46C1F2
            E3E6054EDBC7E73031CB1752744E0EAF11BA9B6EE512A33589A0CC6F2ADA78B3
            1B6297FBBD48C995C3A62ABF2153F7F53054CB55452517D94892F861DF5D0FD6
            B27666D4DD9BC63C46E8CDF64E46BF0F89876EEECCC354E17FBB7B568A1A95AF
            C1E0B258BA7596BF1F50A52499255F1EA2A159093083738A6B7435FD7AB0AFF4
            748FF6387CBA66DA481269E0D792F5A50FA28F4A797537F992742FC9DEEBCD75
            EC3D35B027DD5B730DB729A7CD643FBD9B0B6FD2D1E79B259912472D26E8DD18
            4C9D53D363668C831C4F11F3DB56A0E141DE92DE3D79D19F227159EEDADC4B81
            DBC9D5191C163EADB139FCEEBDC551B8B6A5551538A4DB98BCBD6217A2C7543F
            91A210AE8B1605941D0DD209AEEEE579788AA8FE96A5FE7C78FF0087AAB05B6B
            988CD2517C323CCE495F407C81E8CF7CD9D9DDC1DA5F1DEBF6C745EDBA9DCBBB
            72DBB6952B31B4D99DB38094EDD38BCE2642635DBAF3382C6E86A9929E22AB3F
            9BF72EAB6566574F92DB8F65E4BBA36F76C52E749EB6A9EDBEA3DC557976C6E6
            6031EDCDB74BB329B3D56D88971F1E71D69A3C4543189699A6934FEDA3EA5BD1
            F72433D924EF843DDFED8D7E7F3FF67AB5DC61424C5E91F8887CF8022B8E3E5C
            3A6DF8BBB13B67607C3487ACF746DD7A2EE5C36C4ED7A61B71333B76BC9DC39B
            DD1BEB2DB5E857394396A9DB44D6C194A3B48D58218FC9695A32AE144AF955BE
            FAE7BA687AA37CF4DE7A8B7441D66371E5AA23CA6DEDD388C54B57F7BB26BF11
            4757499DC76DEADADA2A8976ECA92AC0EADA010590B2B7B318B7E8EDA3756552
            8EE022F9E85AD3F6FF00AB3D5658D6EBC29E2CB2641208CD41E0698C740B7F2F
            8E9CF907D5551DFF008FF907B62BF65CDD9357B4DB6BD6C5BA365EE0C9D514FF
            00482370E422936AE737253636A694E6E8E4885422A9671A55C2380E5DBB97F8
            87F2C3AF7635366731BA360E636356E766C45243B63704597C353E564868B314
            75F1E0B09BC369565366FF008250D5ABC72CF5312C31289212D51032ADAAE369
            81A69020FA7233DC8ADF6E78FAF1FB3A6EEA1B7DC100975075AD30715E3EA334
            FF005647490E97EB6F9D3F1CFBD3B53726536947DC9B6BB0A83034F5D97A7DF3
            B15F1B5D2E092A6B76FB618EEEDCBB3B76E35F03FC7ABE8DE37A3A6A495E595C
            C73DA0A8F6BCEA3EC5F8FD8EF8C994E98D9990DDB88CCD46C9DF182A2DB7BBB6
            CE7866E3CB6721CE43F7594CBE2E932BB4D65CDE46B4D5AFDBE41A9E14A90A56
            0D2618E9777F0ADF8B88982DAA10C4D578A8A7FABEDFDAA6D444B682DD430900
            A50835F99AF0C9CFF9B8040F6E741FCC4DD3F38760770E5F60EDE7EB5DABD85D
            6195CA6EEDBDBDB683E325DB382CCEDECAE4FF008761B3197C36F29CE22869E4
            827F26323A89A4A56F0ACEAD1CB215FF008F5DD7B07E3CFC84DF985EC68EA693
            0DD8987DBF153EECA2A6ABCAC5B732DB562CDC94F4B90C26368AB32B51479E5C
            DC912D4532CB253544512BC2D14B2D45392D96EB6EB70E5D3BFC45756AF0D39F
            B3BBFD5E9D2795A382E658241FA7228CFA69AF1FB6BE5E60628490713E75F477
            6CF7CF4FED693A7DA3C8E7B6ED7D5495DB2A4AEC761AA77562B3936369A66A1C
            E66ABF1F87A5A8C21A313341552C11D453B4A52513471415079B7AED4C0760EC
            5DC998E9EDC79BCEE3F7AE62AF2F578AA8C5E7A831B473D745573E62B293F8F6
            1B1D569F7793D33B4464708F3B78D16308A9D8AFBBDF326FDCCBCABB6DCDC597
            87B749694D6190832AB040AB4958D295A868D4E285B86AE5DFDE3769E53D8798
            DE5174DFBE6DAF55B4E730B832548D15D5AE8AB57CA9351FC291F841BBFE4BED
            DCA5174F7C80EA7C46C9C4EC6D8116130BBC93746C0CCE5B32F83ABC1E3F6A61
            6B297676F5CD9434BB626A84699E862D62890C92B4AE5A6343BC65C4EF6C1ED6
            C6EC696AEA2AB6D6E3872D2C7261F378D5869E9F099EA0964136571F8F8A5635
            39141A54B35F9B704829F6F79239BF60E6AB89377D95AD76D58888D8C913558B
            A685EC9246F84135E18CFE1E9473CFB89C8FBDF2BCFF00BBF7A4B8B99645D5D9
            22554AB7F1A0F5071EBE9D56B7C19F8EBF2DFA43E54F64762FC94EBA93696DEE
            C0EB7CB6DBC564DF7B75A6E796BB70566FDEB7CAD1D2FF000CD99BCB70D75253
            C388DBB55A5E58E38C0874B36A640C56F11BF7E2D6C4C8EE68B72F67D452F776
            4E2A8A6AEC86276BE7B736E0D9B99AAA39628A7A0886CDDCF8059F00F3934AB5
            54F5343E4B1922975C81F1A3EF47BDC7B8EFBB8DAEF7B9DADD5E5BC8D0DBC2B3
            DBEAB55D428561595E44774CCB2CA15A462102A22C4A3207EECFB54167B46D12
            F2DD9DCDB6DB3DB892E2568645F19D97B8095E258D951D888C2160A1598EA666
            661FFE66E17F9A0F73F66D2ECAEB8E85C43FC65C56E464CCCD53DA1D6F8787B4
            76762327AA1C565129FB4F6FEF4C46177651D3A7DE454E28723E376459E9F485
            0490759FC72C165B3F0547C90ED34C66E3AEACC8E5B295FB5B7965F7765EB727
            5125564B2393CCBF57CAB5990AEA995E5965962323C8E598B3124E246E6FB1CD
            6D189F509557142ACB8FDB9FF57027ACB68E1587C44F1A4087CF89A9F3AE93F9
            D7CFA3EF8DEC6F94389EBCDB94385F895858B7261B0F498DA2DBF86DE9D5384D
            9981871F4AB49418DC55047D9ADF678AA1A78922861865291C48156C00B63F83
            FDD9D5D81E9ADCDD07F20B6E54E2AB32506FEC4B6E483019CAAA2DC9B1F7A32B
            56E072D93DB990C8EEA837355556E3CA46B2D2D151D1C58DA783F7C555CC819B
            07B5728CCEBE283C7B4FA37E2AA8A538D3CCE73D7AC24945A3D95E262AD9CE55
            8D68686B5A93C0014A79F406FCE6F8EDF2B77AF696C5ED4E87DC7579FDB9B633
            1B23712F5EAEE8DB788AAC56F8DA790ACC952EE4A7C76E9A4C26D5C96DBA4FE0
            F8E7686B7235D52F909E43F6C69C7EDAF3E39633E26FC67EDBC964F1BBAFB0B2
            672BB45E8E8B77E5F6AE76B3054714D98A7351B5928B15B73199E7CED7FDA415
            6F3CB896A048600A9551CAD242E25DCEF6CE4B758AD0D260D9EE03EC6C7A7951
            BABD95ADB59CEF4D7DCBC48C52BC3038934C91E5C470EA37CB7DBFF343E42F40
            53EDDDBFD31B7B1D9D9774D0C795DA8BBF763D2E6258A9B152557F7963ADAADD
            55DB661DB70D4CAF47E25CB364DA692E691A01E718BB273DD798CF973B73BC72
            F9D34BD672E7C6466CC4B86DC123A431F519DAF1B36169F172EE03E4CEA2C561
            48585F591E305FD97B6EB6AC6DADEE25C2467552BF8ABA71F9AF4F4C9E1CA974
            4D230C7D7F869C38F4B6EACEBBEF2DBFFCBF47500DB1249DE98AC06731A36DD2
            E7F693B0ABC9768E5B2B00873CF9DFEEA1F1ED9AD5A8D46B80B0D1712FED887F
            34779ED0ECCA0CD6FDEB9CF365B6FCBD6F84C08AE6C6E670CC6BE8B706EBC8CC
            829339418CAEB2D3E5E221FC5A0EAB02483623BFDC95E0B549597587638F3340
            9E9E7A6BE9D39351EDE6991BB7463F9FF9FA9DFCB93AA3B6BA5BAB739B2FBA76
            B36D3DDD5BDA5B9B73D162DB37B6F7091B7AB768EC8C6D154B57ED7CCE6F1C8C
            F5F89AA4319984ABA2E542B21654ED9EDCE8EECFF85BB57A5F6B6ED193EC1C7E
            C0EA1C567F11FDDADDF442973DB62AB6656EE5A7973393DBF4B82A8929A4C3D4
            0F245532432E8FDB67BAEA30B4DD21B4224827010212DFE9B405C7E5D27B3686
            EECE3B657ABAA283823852BE5FE0E80EDB1D29F2A315FCC326EEEDDDB1EAA8FA
            4E8B75769C78EDD12EEDD83571C9B7329B737D63367B53EDEC6EE9A9DD11C55B
            5796A53A64A213C466BCAA803944DF4BF74F561EBDDC5F1ABBBEB720B8EC74F9
            7A7C1E5E5C466B3D8D976F0ADC7D66131335562EAF33B8A9B70E17233D4363E4
            828A9692828A829D629A3A88E3D469B5EFF6F2B4724DA5A7034D33DCBF979FE1
            FC97CBAD811D1ED2705941C71E1C47CC119A529414E867F907D0DDC988EE9C07
            C8AF8FDB6A8F7264665C60CEEDBA6DC5B7B6E66A3C9BD26529B2B93893711DBD
            B7A4C05763E1823AB0F919EB2A6B2B652D03C05CAE7F8FD8CF881D0BDDB91DD7
            57BD3B5F76E7F2BB43C743BE73FB4F3D57B4B1C4E66133ED5A4C6E2B6E63373C
            9B86BC5353D6BCF518A971E9053AAC7591CAF241295EE6B686E44D652956D75D
            2CCA34FF00B65AAD471C7F3EBD6C96F677524B495A564A6A6E0335200001A9A0
            3520F0C119043BF96F4BFCC0BBC7A3AA76CF5E74CED0DAF26633AB81CFEDB3D8
            FB25779CF849314D5551B869EB6A3714BB2A8F6D34C5A819172CF9769252C28C
            440542B6779EFA8360F7FE4BE48EC19D7298CACCAE0F463AAA4CCEDF83726017
            646076DE67135D1CF052D75306A8C7BCB4E6A29E68A1AEA782A0C132C4AACE1E
            6392CFE9ADDE5D6555958D295D4CCDC3FDE7A72788C5FE36A7CF867228050FF9
            3E743D0B5F1CBA1F71E77E166D8F8E9DD149FDDEDED418CDD2B969A29701B95F
            6F666A7B0773EE0C0575355E32B7218AAE5FE195D4E265A7AA4964A59A484CB0
            C8CCC92BB1A8FE20FC96CA623B0776EF7DF7B1064E4A7FEF66DBA0DB3B8BEFF7
            0D3E2EA852D1D3EE79B69EDFDD98E91E7C6D208E3A8A1AE5AB1452A46F2ABC31
            A4067777FB75F6DE1477489C1974AFECD4F4AD339FD9D27960B6B92D2485C2B5
            2A054540F5A03823D0834F3F44DEC9A7F99DF1D763E53ACF69749E13B5170A92
            B6D1CEE3FB0B6563F6FEBC9538AE952820DE1B976867A2A6A5C8D5389E2A8A48
            11EA12468F523896415B7DF6F6D1DDDB5705D73D6DB6F21B2BA4BAF5D59EB725
            036DF97784DB78D663F03458CDBD4758B1D3EC7829962C843164628EAE6A9FB7
            269289E8C09821757D15924A23706E1D7485CE158D73EAD5AD74F9E783746BA5
            64F0F4C7A6041F670C0000E0B4FCF86053A427C57F89FDB7B47B53777C9AF931
            B8701B9FBF7B0A8BEC36CECEDBC6933987EA8C3E7A9317519A9AAB3B518F2177
            DC514726109C44D25052E396A50576456B8BC3AEE7C9BDC38FDC1D9396A8C695
            34E9553AA1420AE90C6D6D200E41F6516C084A9F3EA3FDFE6496ECE8E03AB72A
            489A1A5A789CDDE3863573FD5828D5F5FF001F672BF9777CC1CB744C39AEB9CB
            61E9F73F5EEE7CD4598AAC645352E373B82CCD40C5E332B9CC456C94CF1E5D6A
            B6FE3D237C6D5BC51493D3C0D154D203526712ECFBA8B29443331116AD4BF261
            E7F6FECAFAF4B397EEDA356830509AD381AFA83E781C0E3028466A4D7E57FC43
            A1F90B261378EDFDC6DB43B336963E6A1C5E46AE3AAAEC0E7B1B4FFC47238CC0
            E5E9E0A859F0EB1676B0BAE469639E58A19A61252D59102C360DBB7A87F97AF6
            C668EF3DF153B9F195FB88C198CBE1E9307DB34CF4F5D5B1432D653D547B4317
            90DBB164BCC58554B4734D14D51AE51249ACC8C67BB3C1B8FF008C8EF7FE2578
            B3F2EF6D55FDBF6F47AF61B74F99E02588CFC63EDC2903FD5EB9E8BD4BBF7F98
            FF005FE026DA1B63A076DEFF00A9C0AD461B0DB9E7EC3EB3A6C5D7C34324D4B4
            595860CE6FADB79F9B1B510C6B2C31555351D52C2551E38D81550CFBD6A76AD3
            EEEE8EDD7F19765557586DAF8DB97DDF99C265AB6946D7A2DE990DC396C31C94
            036E606AE8B2906CCCEE336E1FBA5A89E8EB3234D98A9827A4A52AE660F1BC4B
            47B7D6231226AC0AD4D78EAFF07A0EAD7368EEF6B2DB46228EDCB15006906A45
            6805280D335A1352081D08DD01D35DE3BCB62F72507CD1DD7B6371E63BCF0DB7
            3154FD79B41A0CD52F57E1E871997ABE3355D40F816DED8FCCEE20AA6960C852
            51556169EA61C856F9144029768F61F40FCAAC7E173FBB25DC1D61BD36B63E8A
            9DB35FC0A6CEBD7C1591564B91DBB4593DAF8EDC73E630387C91692193234341
            2869BC94E91F9EAA3F63DDAF7ADAC59490B3858DFF00082090DC7567FC0BFCB2
            7AB4C8B72629892AEBE7C7FC00D7F3A7CA99E92BD03D19DF1F0EEA370EDCDB18
            2A2EDBD89BAF2F90C8C345B7B7362B08D8A9E84D1D263F3B92C26F6C8ED9A4C5
            66F70630224C98DABC8C76A6F1CF2B88695D8137DA9F1A7666D5DD75BB5F7CEF
            9ED1EC0CB637218DDBD430ECECFE268B6E652A70B975A1CDD74BB8B05B3312D8
            88B25240950CAF5F5B1B189E0A7B2C8E12C9BB6D964932A2B48CD1385274F6EA
            565F855AACDDDABBA9A782E7AA2C2880786EED211E60E307390A29FB4FA01D0F
            D8EDEFF28F776FCC1E26AFA571BD65B0A86AA8725B8773EE9DFDB3328F96C741
            99C5AD7E170B41B2B31BBF3233D3E35E796059E1A3A07586459AA919A346307F
            1BBB57AA313F15B35D399ADD0F4DDB19CDAFDAD8EA9C12EDCDD935B23B9B25BB
            DB048F9A87072E002CF4993A760C2AF4C7E4B3956570A569BBC4E914892A8746
            EF26BF85A9E9FC07CFA7ECC56DDA0727C501AB83E649E3C3811E7D138F929D1F
            F2637A7CD8EACECADB9B0E5C874BEC7EC2EA7CD55EE96DD7B0A8E9E9B0585AFD
            A393DDB53160AB774D2EE8A8929E6A1A8528B44D24A20FDA570535D467CDEACA
            CA1DC3458D8EBA4D34F053C6E91CA4AF1147602DFD91EC12AE93DD5C4CA30C7A
            23E6577458955C8C0EADA76F3093154F285D1E532496B589D52372781C9F76B7
            F1D3E43FC75EEBF88BB53A67B03219BD8BB8303B4B6C6C5C9D15262773E627A8
            ABD8F45858F6FEF9C266F6DE03214423ABACC553D60A5AC45682AE3969E686A6
            95526AA1D6D1BA43118F4C2A7B08906A5EEEDD20777F167A32DBA78AEF6F8626
            0469455F3FC200A823D695A791C6464D3D765741FCC2EB4F9775BDDFD5DB629B
            B676A5566B29B971751FDE6D8FB763C4E3B745465D737B2B2387DE3BA70D546A
            28E8AB65A7FB9A5F2C73D34914F1CD054178694BA6D8DF6FF127E53677736CCA
            DDC1BF7A6B77E2B11B7770264A5AFC7653274B351626BEAB70D0E3AAA9F6E63E
            4DCBB53707DE45426B68D524A196A29D6487EE8D62172DFDAD96E93081D8DA96
            E15D5FF1DEDF9FFAABD54C73DA5EF8D52D13A8041F3F9F90A83C2A3812315AF4
            70FB3FA57727CB2F8FB80A3EC2C262BAD3B770F95C9EE1C25109B139AA0C3642
            872597C7E370B94CB622B37230C16E8DBEB4B356350D5C8F0D4F86668E534C69
            1CC0E77667C27ED3EC0C4767EF1DEDBB31B8BC8D6526EACE75B47B3377D46DFC
            8EE0A88CD5D50DC94784D9B9BA2A8AD6AC943572D1573D056D444CCE67596679
            CF376BBDBF70B68A55D26445D3A908AB2FC8BB57FD58E9C3696AD22C9216295A
            E9A1D24FF48006BE44D080699073506EA772FCF4EB4EABABEB7D85D058CDE9B9
            76F5354EDADB3BC67EC7EB8A4C6363A88B51637274716777C6DFCB1C60A78835
            245574F4D55140C8AF1A32F89040EDFEEEA1ECEA1A0CD260F29B1BAC764E1A75
            DB1B7B3F51153E733398AEA1A58EB333B8B138DCAE4B014ED8A8613498E8E392
            A6686196A6433FF95B41002B71BB48ADE5B68D95A593E2F4555E0ABF8A9E9FF4
            2F46FABC43E3BC7A220300D2BF69031F671FB73D62F861F11B74FC7CA8DE9BAF
            B3F77617B23BFF00B67366AB79EE5DBD4CD53B6F6AEDBA4CAD7D752EDDDAD9AC
            AE1311B8EA7F8F54D425765E478A8E9A7A8829214A5B50A54D46B6FDBD96A6CC
            EF9CCD65258C0F553142A41041918FE38E2DED0C0A5625078F51A6ED2ACB7923
            2F0AF568AA2CA05EF6005FFAD85AFEC30F6F7459D77EFDEFDD7BAF7BF7BF75EE
            BDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BFFD0F9FF00FBF75EEB7F8F7EF7
            EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDC8A59CD3544538173130703F175E47FAF
            EFDC7ABA36860DE9D7BD9A6C3FCA4DD583DA8DB671D2BD3C2D0180B463431565
            22F71C700FF5F695ED448E1D9ABD08E3E6192383C251E5D45928A965992A2482
            379A3FD1232DCAFF00422FC5C7B011B7D6E27CC9CC364AA9A63379AC65622F7D
            56B7FAFEDFF0D34E9D38E89BEBAE0CDE2F8878F52BD8FF0057F2A776566D88F6
            ECD2B34490A4572A09F42801B55BEA2DED39B505F513D1CB7314A60F0E99A751
            968E99276A85851666FAC801B9BFD7F36F727647CB6DE9B3A924A38243244C19
            56E8A6C0DC71F91F5F767B7D66BABADDBF31CD0A952B51D61ACC650D7953574E
            931520AB35EE2DC8FA11F4F6A18BE6A6FA8DAA8AB08C540604A20BFAB55FF02D
            C9BF16F6D1B2AD00735E9D1CCF2E7B3AC6D86C63F8F551C4DE2B68B826D6B5BE
            A7F16F62A7C62ECE8F67E47B2FE5E6F94A7AFA6EAFA18F19B03015C04A9BA3B7
            77745574BB722A8A09220B5F85DBF431D556D6C904A9352CA94CF6B11EEB32BA
            3436F0315909A93E8074FEDD7C6979BCDCFF006518A28FE276E03EC1E74E1C7A
            06FBDB6B567676DEA3E95A4AACB62713D8C2AE9F7D6730D5391C557E2FADF126
            8DB7351E2339431BC78FCFEE59EBA93170248CACF475557325CD391EC28DEBF3
            377A6F9A2AE4CD1FB8ADC8C93D4D5D41501E5A8A991A591CB10C49D6E7EBC7B7
            BE9D8B02F2923A4F3732BCB19529DC7A16F09B6B07B6E8A8F1D83C6D2E32831F
            494F434347491AC34D49474B12C14F4F4F0A0091450C4815401C01EC32D8FF00
            22F75ECDA891A190CF4D236AF0B80EA0037D366FA9F6E343C343904748ED77D9
            ADC9A8AAF4ED353C350BA2640E3F17FA8FF588B11EC45DCFF3237AE6B192E3A9
            19A8D2646493C2046183020DEDA49FA9FCFB6059A960CED5E964DCCB2BA1545A
            13D4487158F82412C74C9E41FA5DAEE57FE0BAAF6FA7B03366F6F67F6A6E27DC
            292BCD57249248CCC7536A7FCFAAFCDCFB50D102BA571D155B6EB341334C724F
            53DD124464750C8C2CCA7E847F43ED51BCBBFF00716EFCCD2662B5D9A6A4D023
            B8FA0462C2DC7E0DBDD120D0A46B39E945CEF724F223D3875C21821A7411411A
            C7182485516173F53FEB9F6EDBC3E4AEE8DDB83A5C255BB7DBD3682AA0002F1A
            9038B01F9F7A5B601B5135E9CB8DFA59E211D31D718A969E1779228911E4FF00
            38CA396FF5CFB9188F93BBAB0FB59F6CD3395A768DE2BA802EAFABEBE9E7F57B
            D3DB2BBEB27AB47CC12C7078207975E6A5A7799677891A64FD3211EA5FF5BF1F
            8F7D6C5F93FBBB67493E890D4453962CAEA181B9BD8DEFC5FF00C3DD9A0E1A1C
            83D6AD79826809D42A3AE353474F58A12A2259003717B820FF0081163EC4387E
            6AEEDA69E49E9A110BCB1946644506E7F3C01703FDBFB67E8EB82E7A57FD6770
            4911F5164C363A6411CB4C9220208572585C7FAE7D813BA3BBB71EE5DCC9B9AA
            25715692C720F55AC5349002DBE971ED42C21574EA3D15CFBC4D34EB37983D4F
            8E28E18D6289152341654516007F4F77BFFCB63E7156EF2DBBB87A4F7150520C
            DE069DF73EDFAFD0A9256E31E6A3C7E628EA2426D24D47532534912E90C55DCF
            E3DF533EE15CEF6BBDED7BD7B6D7F21FADDB97EAADC8E2F6ECEAB229CF18DD93
            4902A43B6AC20EB98FF7F6E56DD2CAFB63F7376795BE8EF29677684D424A8AEF
            0488BA701D0488E785550F9F48B97AF76CCBB866DCC68B4E4EA0279A647910BB
            2471C57255C0D3A215B0B706E7FB47DDA1507695763E9E5869E8A9D5A60FA4B2
            2E9F248094F20163E307F5737B7BE8BCFB2DA4ECACCCDDBF3F4FD9E7D738A0DF
            B7A823317D5552B9E35A79D3E7E9D3864B66EDFCBD453D557D0AD44D4ACAF033
            B13A1D0DD5803C704FBD6ABE4577DEEEEB9F93DDA6F5F49B5866865A91EB7FBA
            B43554787D7518AA0AB8A5869F21515756D572D24F11A872FA5EA4C8E2C0DBDF
            077EF5161B85A7BE7CF505F9B15DC04B0B482D639238497B68D909491DCF8C63
            7479DC351E6D4400081D77A3EEBDBFD9AFB27C8336DD25FC9B79B77D3F58F1CB
            3E25954A968D113C3590308942D4441149A83D3EC9454D2D3FDAC918305ADE30
            4816BDEC2DF8FF000F61B55FCD7CED7317A8C7C4EC4117F0C771F5FF00681FEA
            BDE3C9826228D3123ED3D6421E68AF18FA8B0E1B1F02858A12807E03BFFC57D8
            515DF24F724B9D4CCD1FF93B2387D2AA003C9B8FD23FAFBD8B7EDD25CF485F7F
            90CA2455E9C7C51F8FC5A414B5B49E78FF001BF3EC4597E67EE99A284494B1BC
            B0AC603989355D00FAB051F9E3EBEF7E0CBFEFF3D2BFEB3B903F4F3D415C4D02
            6AD10050D7BA866D26FF005E2FED27BE7E566ECDE94D052D5B1F140CAD1A151A
            5748B016E01E3DD63B5D06BACF49EE798A49D4285C759A931F4743AFED60484B
            9BB951CB1FEA4FB6DCA7C9CDD592DA5FDD56764A468842CA000BA4587200B1B5
            BDEFE9817D64D7AA49CC12BDBF834A63AC82969D6735222413B020CB6F558FD4
            5EFF009F6C7D73F2037175EC559163588FBBD45980171A836AE6D7FED1F6E4B1
            7894EEC74D596F525A2B281C7AEE7A682A5424F12CAA0860AD7B5C7D0DAE3E9E
            DB63EF6DD106EA9374453BFDC4933CCCA4FF00699B57D3E96F7A10284D20F54F
            DF538B8338EB294429E32A0A69D1A6DC69B5AD6FE96F635C9F33B74C91441A96
            2696254B49E24075258DC90A09B93FD7DD7C19457F5CF466799DE83B33D40189
            A052C569C00D7BAEA6D26FFE049F68AEC5F94DBBF7EE3531B552C890A32B2816
            5D3A4587D07BAA5A856AB1AF496F39825B98F40141D64A4C75150EB3494F1C26
            437728396E6FC9F707AFFE4D6EDD9502D296FBA812FA52401EDC920DDB9E0FB7
            1A12574A390A7CBAADA6FF0035BA857151D659E929EA45A6895FFA1FA30FF588
            E7DA837C7CB8DEDBAB1AF8B82692929A4428E915A206E39BE8D36F6DADA2D433
            9A91D3B75CC734C852314AF5829B194348E64829D1243F593967FA5BEA49F652
            EB2AE7AEA892A6A1DA496462CCCC6E4926FED5D00C0E1D06DDDA462CC727A9FE
            E4E2F2D5D87AA8EB28667866898329462BC8371F4F7A2A18508C7568A678583A
            1A11D7BD9B0D93F2EF7A6D6A48E9272B5A91A80AD32090F1F4FD573703DA7681
            B3A25207DBD08EDB99268942BAD7A81558CA2ACFF3F02B1FF5409463FEB9522F
            EF8F607CBCDEFBD71ED8DF21A5A7652A5630231623E9E9B703FDEFDD12D15581
            635EBD75CC734E851169D71A2C4E3F1ECCD4B4C913BFEA7E4B9FF5D8DCFB0FB6
            47C84DE1B3A42639DEA22760CD1BB6A53FD7F55FDBAD6EA72A687A476BBE5C5B
            FC591D4C9618A65D32A2B8FF0011FEBFE7EBF9F630C9F31F38699E28E822495D
            5C191618D58922D7B88EF7F6DB5BC8F4D731207CFA33FEB31D3411E7A8BFC369
            3506F1936B581762BC7D3824FB0F707F2677561F355199889134E79E01205C1E
            0DF8FA7BDFD32D281BA471EFF2A48CE578F5265A78678FC52C69247F4D0C38B7
            B0BFB2FB2F2DD91956C9E5246790907D44F1C01FF44FB76289625A0E8BB70DC1
            EF9F5370EB9C71A448B1C6A1110595545828FE807B7BEAEEE8DC1D655024C63D
            E3B82CB60C38FA5811FE3EFD245E279D0F4EEDFBACB638195EB8CD045511B453
            20746FAA9BFF00C458FB5FF61FC9BDC3BEE28D675F14885583AA85B1502DF45D
            5CFF0087B692DB4B1666A9E96DDEFEF70A028A758E968E9E8A3F15346234FE80
            93FEF7FEBFB9DB23E576ECDAB48B47305AB8E35D28658D64FF005BF55CFBBB44
            E7092903ABDAF314B0A68715EB8D45052D57334419BFD50255BFDBA917F6D9D8
            BF28F7B6FBA37C6BD54B4F44EA54C51B144D27EAB65238E4FF00B0F6DC5691C6
            413C7A6EF39827B9431AE14F5EA6A0A3A3D469A08E266FD4C07A9AF6FD4C6E4F
            D3D96096592791E5918B3BB16663F5249BFB57D07492C492727A97EF1FBF75AE
            BDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BFFF
            D1F9FF00FBF75EEB7F8F7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75
            EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BD8A7B
            A7B2E6CEF5EF5EF5AE3E80E276E6CA19ACB56D3F9FEE5B35BD370D568CB6E379
            191648166C3D0D053474F72917DB332F3211ED948B4C92CA4D59A9F901E5FB6B
            D2FB8BDF16D2D2CD134C51824FCDC9356FD94A0F2CF4DD06329E0C9E472FA55A
            BB23063E89E6D255D71D8BFBB968A88D98A48905664EAE60D60D7A82A490AB60
            B3DBDD20E9C7DFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDD98FF
            002A0E9CEB1EF2F94F36CAED9D9F8CDF1B5A2EB1DDF9B4C2E5DEAD28C65682BF
            6F434758DF65534B23C90455B2AA8662BEBBD8902C83719648A0568D886D4063
            EC3D093962DADEEAFE54B8895D0424D08A8AEA515FD84F54CBFF000A00F95BDF
            DF09FF00956FC85F91FF0018B7E9EB4EE7D8B9CE94A5DB1BC46D7D9DBC4E3297
            7677775F6D2DC517F77F7EEDEDD3B5EB06436EE6EAA9CB4F452B4225F2445245
            475B64EC7D97F06FAEB7D6E7D91FF0D65F2777B0DB3959F143766C0E8DCEEE0D
            999FF0AADB23B7335FDFFA5FE278C9B57EDCBE34D441E38F65C8D72E8ADF5E82
            BE45A87F3C7426B81B65BCCF0FF57A57D34EE480329C5706B9F4FB7AA2BF8E1B
            9FF9E97C83F8FBD27DEDFF004116FC18D80DDCFD51B0BB43FB87B9FA67E219DD
            3B1BFBF3B5F19B9FFBA5B99074F520A6DCDB67F898A1C9C0621E1AC8258EFC5F
            DD33F50FC15EDBF9891F6F7687C70C26D8A1EBEDBBBF77250E136B6E6DC270FB
            861A29D5F70E076F50C1E1CAD0CD554F84AEA6A60F3572C5E6E0CA56EFECCE4B
            B4B5F0A29EA64D22A470F427CBD3D3A0A5BECB3EEDF577761A12DBC560AAC483
            4F880C02381038D3FC3D6CBDF30BF9A1FC2AFE5D99CE85D8FF00343BC29FAAF7
            377E1C9E3B6265AB765EF6CBEDBCAD66D5ABDA589DD797CF6E0DADB6B2B80D93
            85C757EF2A1926A9CA4B454F1C12BC9711C32141437B7F275F9B1B3B6A61372D
            36D7D99BDABB2D5B85A0ABD99B2776AD7EEADBD3E72A2968A17CD2E5B1D84DBA
            F478FAEAB48EBAA68B23594D47187A992414914B50945DCED998A92C07A918FE
            553FCBA765E56DD228D64511BB5476AB1AE7FD30518F3A1F9F0CF447BA7FFE14
            D9FC98BB9B7E6EAD8B89F96947B186DBC56633741BD3B7F62EF8EA9D83BCB1D8
            1C755E5325FDD6DC5BD3078A232CD474645162F270E372D96A874A6A0A6AAA96
            10FB44FC88FE57FF00273E3275549DC7BED360E6F69E3AA31506E68B65EE3C8E
            5F2DB49331534B8EA1A9CED2E530183A5968DF2F5B0D1B49413D6859E55BDA23
            E4F6E41B84134A2340C1BCAB4CFEC27A66FB976FEC2D9AEA568DA35A57492480
            715CA8C56831539F4A902E7C25FE7E3FCB23F9827C81C87C65F8DFDDD96CAF6B
            B62F359AD978ADEDB077675DD276AE336DD35564B70BF5B546EDC76367CCE530
            B82A49327362EAA1A2CB9C5C5515694AF051573D292EEB5EC8DDBD4DBC70FBF3
            65578C767B092CD253493C62A29A549E3649A9AB690944AAA59509D51936B807
            EA07B913DBEF703997DB1E6ADBF9CB94EF162DE2DC300186A8DD5D4ABC722546
            B4607E1AD41D2C28C17A8E39D393397FDC0E5BDC795399ECFC6D9EE540600E96
            14350C8FC55D48C11F31C09EAE57DEED3B1B07FE987E3BF44EF4C360B0187CFE
            F9EBEEB5DF197A9FB7A7A1789371EC083335B155565252CB59541ABF228A4059
            0B49A5985816196BEC2FDEDE0D9BDD0F7739BBDD6E7ADDC729DE25CCB616124D
            7978914925E78B1DB5AC1A9E284C70931231F0A2545085D5683AC6AFBC07DD1E
            6DFBDAEF683947D9DE41DA47335B3DBC77B7C90DA59C8F14763E1BDC5E5C6949
            A6F1260AEE078D2BC8C5F431048F9F9FC3BFE7718BF855FCE03F9CB567CFDF97
            7F22F737C7FD8FDC9F27F61F4274A66B78F6C770E1F19B9307F2DB314580DA5D
            47D6D90CD653696CB187D878D9A9A964230F8BA1C741F6C93468C91BEB6DFCC9
            FE22F78F5C774E237DEF5CA6D1DC38CEEEDD1FDDDD9D90DB4D594F4F8DA8A28F
            19418DC367D6BF1F43F6B91F055A30901992648DDD5EEAEA909FBFBCD3B4FBA1
            CD7BBFBB5B0F32DBDE6D77B77E00B6F09E0BCB34862416E2E216055C4B1AB18E
            6865991F43AB98E41E1ACCBECBF24EF1EDAF2CEC7ED66E9CB371677F676C8C27
            F116E2D2EA49A47331B7994EA063929AE296386440E855190ABB6DD7FCB9BF9A
            DFC38FE695B2B7EEF0F8ABBC371642AFAB32B8BC5763EC7DF5B62A3696F8D9FF
            00DE11977DAF92C9633EE7278CACC36E787015AD4753455B55196A49A294C534
            6F1295CEF7F83FDD9F1DBB43ACFA8FB00ECF977576C3E322DA6FB7F3D3E4B14D
            26577047B669A3C95654632825A3299295759F13858DAE0920A8C748AEE29A39
            255074A0CD7ECAFAF5395DEC9776571696D2BC65E66A2904D2B50335507891E4
            7A127E147F30EF89BFCC33A6B76F7FFC4FEC6AFEC5EABD8DBE33BD73B9770D7E
            C6DF5B1A7A1DDBB6F6B6D7DE798C74785DF5B736EE6EB62A6DBDBC71F30A8829
            E4A791A631AB992391566F73FC08F915D23DAFD6FD279AC061B77762F6C52FDD
            6CAC2EC1CACB9DFBF0B5F3E3E64A9A8ADA1C4478E5A334CF3D44F368A5A6A446
            9E5952349193515E432C724B52A8BC6BFEA3D6EEF62BEB39EDAD8859259ABA42
            127852B5A85A52B527801524E3A4CFC5CFE685F07BE62FC6DED0F979D1DDDB43
            90F8E9D2FB83766DAED0ECFDEFB6777F5661367643636CEDB5BF7754D958FB27
            03B5EBD71588DABBB686A9EB1226A56F2B46AED2472229B34FE48DF319B0D164
            9B33D23164E4A38AB1B6AC9BEB3E73F0BB950F4524B16C9936EB54C0490EC990
            780E93A646E2EC7EF4B6AD34BFEC1FE7E8C3FAA3B952BE341FEF4DFF0040755C
            B17FC2A0FF0094B4EF3E722DFBF201FA869F2AF889BE422FC55EF63D2F1D52AA
            A26BCD7F733FBD11B4B919128D616C3AD48A9917544B1DE40503E397C13F919F
            28371EE7C0F5B6D5A0A6A2D93969B03BC377EE9CAC78AD9FB7F3901995F11265
            A921C9CF97C92B43EA871B05749123A492048A48DD944D7904014B312585401C
            48F5F2FE7D16596C97F7D24D1C681446C55998F6861C56A01A9FF4B5A62B4045
            6C77E79FF33CF849FCB4F676D3DE3F307BA683ADD7B06B3298FEBCDA98FC0EE5
            DE9BF37CD5E1285721977C06CEDA189CCE657118A8A6823ABCAD6474988A3A9A
            CA5A79EAA39EAE9639450F917FCB0BE4BFC69DB982DD9BC24EB7DCFB7F3DBA30
            DB362C8EC8DD95757F61B837055494387A2AFA4DCD83DA95DA6B2AA32BE48229
            E38BEB2320BDA90DFC131650181009C8F4FB09E94DDF2DEE16888ECD1B02E17B
            49C16200AEA0B8A90315FD9D03FF00053F9CFF00C18FE61BDA5BABA33A177276
            9E2BBA367EC09FB632DD67DB1D2FD89D6D9F6EB0A7AFD9D8A3BE6932398C2C9B
            526C4D464F7EE2E2A780E4532352B51E78699E995A603EAFF23BF97CD4C651BB
            7A0C55880CCD8AFEFB6F139056500884E9EBA6A112B5C5899C47EAE580E7DB3F
            BD6DFF0081FF0060FF003F4ABFAA3B97FBFE0FF7A7FF00A03A25D57FF0A93FE5
            4145418FDD551B8BE4A47D5596CCAE1717DDB2FC59EDEA7EA9C9547DCD5514B2
            63F3B558283295DF6D5B8FA985E08A85EB3C94B3288498DBDD56767F58EF9E9A
            DFBB97AC7B2B6FD4ED6DEFB46B92833D84AB969A7929659A960C8524D0D551CF
            51435D4391C6D643534D51049243514F2C7246CC8E09308E459516443553D072
            E6DA6B49E4B7B85D32A9C8E3E551C3D4107ABD8E90EEEEA7F925D49B03BDFA2F
            7D60FB2BA93B476E516EBD8BBDB6ECB33E373786AE0EA19A9EAE0A4C962B298F
            AA8A5A5AFC7D6C14D90C6D741352D5C30D4C32C48B1F8FFF001DFB5BE4E76251
            F59750EDDFE39B8A6A39729909EAAA62C7E176F60A966A6A7ADCFEE0CA545E3A
            0C5D24D57121204934D2C891411C934891B5669E38135C871FCCF4F58D85CEE3
            3F816CA3552A49C0038549FF00354FA0E837F977F327E34FC0FE94CCFC84F95D
            DA984EA4EAAC364F1581FE3794A5CBE63279BDCB9D9658F0FB5F696D5DB78FCC
            EEADDFB92BE3A79EA0516368AAA7868696A6B2658E8E96A678B641FE5F7FCAE6
            A7A1EBFB762F951B07E3EF71D36E5A5D82DB16AA5C1D0F64D360E6C4CBBCBFBD
            104516FDD978DACC2CF5B1E4B1CCE69E2D152B12EA62620012DDDFF8BE1F80CE
            B4AD7CBD29C09E871B372F7D1FD47EF08A097569D38D54A6AAFC4A295A8E1C69
            F2EB44BFE7FDFF000A1DEB3F941D01F1A3FE1B2BE597CADE8DEC2C7F64EF4CEF
            60506CCA8EEFF8D9B8B71F5CC9817C1617313EE7DAF5985DBBBCF6C47BBF1B59
            4E94F1652AE6A6ADA4983C1114671451F13BE05775FCC7C76EFCCF57E4BAFF00
            0B88D935D8CC6E6321BEF70653110BD76569EAAAA9A9E8E2C2EDFDC559295869
            497678A3405D4027D5A4D2E2F22B665570C491E54FF291D04F6DD92EF748E496
            DDE354534EE246695C514F0AFCBADD03E797F343F8A9FCB9AAFA7F0BF21ABBB3
            AB778F7E49BF13A9361F52F53EF5ED6DDFBC63EB0A6DAF5DBF6A28F1DB531955
            4B4516DAC7EF0A0A894554F0492C0F23C2B20866D0ADF939FCB3BE4CFC55D8E3
            B2F7C536CADD7B0E9EA68E8F37B9BAEB3F90CD526D99B27574D41887CFD266F0
            5B6B294F4794C855C74F154C34F3D32CEE91C922492C2B2560BE82E1F42EA0DE
            551C7ECA57ABDFF2FDFEDD01B894C6D10E254934A9005410BC49A62BF3E81EF8
            41FCF07F978FCFEEE0CCFC77E91ECFDD780F90384A0CF6526E98EE4EB5DE3D53
            BE6BE876C3423700C2C7B9B1B160B3198C4433354546269EB9F33151415154D4
            829A96A658ABE7DADE88FAB71F7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBD
            FBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7
            BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7E
            EBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7FFD2F9FF00FBF75EEB7F8F
            7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBA
            F75EF72A18259E4F14113CF2B5C2451ABC92900FD42A5B50B7FAFEDD8629A791
            628226790F00A0927F219EAAEC88ACEEE15471248007EDEBDEF37F09CAFF00CE
            B321FF009C753FF5EFDAAFDD7B9FFD1BA7FF009C6FFE6E99FACB4FF94A8FFDE9
            7FCFD7BDFBF84E57FE75990FFCE3A9FF00AF7EF5FBAF73FF00A374FF00F38DFF
            00CDD7BEAED3FE52A3FF007A1FE7EBDEF91C4E5393FC36B801EABFD954D82DAE
            6E747017DDCED5BA770FDDB3E057FB37E1EBC3875E1796A702E63AFF00A65FF3
            F5EF6DC411F516FF008D71ECBBA51D7BDF5EFDD7BAF7BF7BF75EEBDEFDEFDD7B
            AF7BF7BF75EEBDEEDF7F9247FD967D4FFE21DDF57FFCFAED3F65BBAFFB8EBFE9
            C7F80F42AE51FF009294FF00F340FF00C7D3AD773FE1557FF6E3CF965FF872FC
            70FF00E092EA9F769DDEFB9FF9C852770F61D374675DECDC9F5141B8EB23EBFC
            856D7747C55757B7544668E6A94DC5BEB1D9B595DB56A153045283F551F4F682
            14DB8C69E2C8C24F3E3FE6E8477B3F3125D4AB65671B5A8A6924AD4E0578B8F3
            AF90EB5A0F88A9FF0008CF8BE2B7C6C3F29AAE693E4E7FA05EA493E44B4B1FF3
            47257BC25D83823DAF0A8EB9A54EBD68A1DF32D7C6A3060E28A2834A5A108C41
            BFE5478BDC5B13E1FF00CD8C2E4454E0B766CCDE5D918BAE1495D1B55E1F716D
            DEAFA7A3A85A6C9632A6680D463B2546424F4F2B2EA40D1B91A5BDDF702AF710
            30CA941FB093D33CB31C906DF7B148292A5C3823D08540723D0FA75695FF000A
            378B0BB9BF9AD7FC26EA3ACA4A4CD6DEDC5F2F3154D534590A28AAF1D96C4E67
            E47FC3857A4C8E36BE2D153435F43332C914C854AB59D0F2A5BFE00EFCDF191F
            E543F3333F90DE7BAEBF3DB625F91116DACDD6EE2CBD565F6F4747D09B373547
            1E0F253563D5E263A5CCD7CF571881E309533C928B3BB31B5DC682FED9420D27
            4D45050F7119FCBA4DB3DCDC49CBFBA4D25C3B4ABE2D18B12452304509351439
            14F3CF4107F36DDB7B7EBFFE15A1FCA268AB76FE0EB2872DD2FD0397CB535562
            71F53064F2F8AEF2F96071793C8C13C0F1D5E431A30949F6D3C80CB0FDAC7E36
            1E35D3CFABF3B9ADC3FC8E7B2EBF3F98CA66EBFF0084762D3FDEE62BEAF27562
            08FB4EF1C22A2B259E61146CE6CBAAC0B13F93EF52285DD1428A0D4BFE01D28B
            6924979564795D9A430CB524924D19C713F2E85EF93D82C2623FE1677FCBB6B3
            1185C4E32B7727C40DDD9DDC9598EC752D155E772F4FD03F39B6D53E5F33514B
            045264F230E030541402A2A1A49451D1D340088E08D575A75E0836B807FD87F5
            FF0088F67C388EA3AFCB1D6E73EF746DAD57D9307C29F8394BD75B172FBF61CA
            F5DFC7CC5EF7A1C15763692BF09B427E94595B7321CA6431D4F551E2370C18FD
            51876621EE178B89D7EEA5EF36C9ECB7BAF73BBF31DB83B16E1035A4B3052CF6
            E1E64904A299D00C604ABE686ABDEAA0C6FF007A9F64F78F7CBD99DB761E5C96
            9CC761345796F1B3058A664B792368A4D4C17BD642AAC6A558FA13D7CFBBF93F
            FC9DF8A7F13BF9F87F3D5EC5F949DE5D5BD154791EEFF96BB776767FB5775613
            68D0658C9F33B7366B3F84DBD5D969E05C966A74C5D2CBF614ECD575091DD627
            2848E7FCC23A5B7376E749F4D6D6C45762EB7786C7EE8EB5DFB32D6D50864CE5
            2ED4C566B13B91E82AAB0C0C24B675672F28556D20369665B08768F6777DFBC3
            73A7DE039DBDAEB244E548AFEE66B3122C9147752CF74D2C71425D116390DB99
            2631B1436FE341132AAC8A407B7CF79797BEEE9C8BF776E49F76F7361CD3259D
            9C778CAC9335A25B5AAC724B398D99DE3171A205994309CC72C81D9918113BFE
            1347431F777F388FE6F1F343E38EDACAED7F83DBC13B6705B528A2C6E5B6E603
            37BA7B43BFF05D8DD57362F6CD55351D0D26428760ED6CED63E3628C49B720CF
            434BA238EA6352087F309F897DE3DDBF287E23F68F576D05DD5B5BAFF37848F7
            F55FF1FDAD843B5E870BD8583DC8723341B833D8BAECBC3558E92A5845450544
            AA6908B1792256C47B7956086F6DA6D497146142B9AD0AD3D41078834E3F23D6
            5AEE56B35F5E6C77968049024818B065A692C843035EEA804E2BFCFA067FE134
            3FCD53E097C10FE5E7F2C7A07E57F7763FA5BB387C8BDF9D9784DA19ADA3BFF2
            F9FDD181DDFD3BD51D7D8FA7C063F68ED1CECD97CEC3BA3AFAAE9A4A188BE463
            D51B4B0AA912324FE70E57B4705FCCA3E15667A636A6177D762E2BAD3B432185
            D979ECD43B668776505260F7DCFBA76F43B8EA964A2C1E672FB4A3AE831D5752
            AD4B4F9092079C18438F7BB6086CEEC48C425572334CFA7DBC7AAEECD3A6EDB3
            35B461E60B2D149A03DB915F2245684E2B4AE2BD46FE47DB6FE286F8FF0084C7
            FF00321D99F36BB2F29D35F1AB77FCD5CA6D5DE7DAD82C5EE8CE5775BEE1DC5B
            4BE11E27A9378361367D3D56733745B77B8EBB0151594A63FB3ABA48E58EB6D4
            4F3BFB3014FD27D23F3077CE7B7676CFC3CEECE82EE2C1D1D1643FD3157E428B
            61E61B3D8B8A3C062AB369EFEEB3EC0AA9374E6B6F5253C4D4B3D750BD28A7A7
            888D6891A7B63C596040A970AD19F2C91EB90C315E971B4B6BE95A59F6E78AE1
            4821EAAAE4D298689C9341EA69C3A2D7BFBE5D7CE8FE4A1D45D13B0FE10FF39A
            FE5FDFCCD3E28D36F85EB9DA3F1076F62BAC3B47B26BA87B0B15BD7755563F7C
            F5B6D8FEF976D603A98E595A90250764D1D54195CA5150454DE0964452F7F14B
            6EBEEDFE5EFF002B3A3FE36EFDA5DD7DB7B7FB03BFB6AAEE7C565287199DDEB9
            6ADCE559DAFB965CE4D590C267ECAD8F494F4F459796A56983DD3EE53ED64689
            D9CD2EA09674A46421A790141514F91AE3F9748EC007DA2FADEC662D72AD32EA
            AF716D4DA5B562A594AF7569F3C62C6BF9BA762EC8F8FBFF000A2FFE519F36FE
            71F5DE4F687C4D9FE376D2A69329BCF02377ED6EB4EDDC1D577DD6C1157474D4
            D5946DB8FA17B53B4B66EE2C8D4D1472546395296BE00EEB1A7BAABEACF80FF2
            E3150ECBD9BDD755BABA33A077F7C82EB0D9D9FC2566F4C7D2D66737666B2759
            8BA2CEED9DAD4B5D95C60CFD1C542B4B4992AC8A25966AAA5FB7158AAE88612D
            E5B125A250F3043434E03E7C0D3ECF9F0E83D67B26EA8043773182C5A45D4358
            A935C69A1203540009A64AD03529D6C3FD95FCDAFF0097CE5E2F90FBB7E2C767
            F437CC0F95BF197E01FC96F953B7F13D4992C7F60B8EA9EBCA6DA999CF75F557
            75EC8C4EE8C5ED3877FF006163F6C455DB7E0AE93272B52D3D64B8F7FB581BDD
            E66CDE85D83F1E3E5675FED5E9CF83D5798C3E5B1757B97747CB9CDF6164F359
            3DB198CB51EE9A6CD4524BBB06E0CB6432B9254095691E468DA7393F4D398D14
            B95B4AF2C0C64B9C8A0094A0231E9418F2C79742C8AD22B4BE8D6DB6C0518333
            4C581604EAA8EEABB138AE7F17C8F5A846EEFE615DC3FCC17F9467CBBEFCF97F
            FCF07A7BADF76EF7DA3DB585DB9FCACBAD7A33E3A6DFDC6F5381C956C3B43AF1
            D727459FF921BAF68EFCA98F11534B9AA4138DBB8E33D45665E6F0573D1D147F
            391A2A3A5F9D1BE67A6A78619F25B37AE2B6BE48D151EAEAE3DAD478E4A89C81
            79651434104418F2238957E807B36DB4936A338D47A06F35AAAEE808500B44A4
            FCCD5854FE400FCBADA13FE12E258FF22BF83C0DFD2DF2542DD027A4FCBBEFC7
            FA0FA8258907EAC39F672FF90665B0B167BE516024AFA0877465307D4F96C351
            4862FE253E170B5BD8745B82BA96260657A0C7E477062D6A0ADD04951006E4AF
            B4FBB03480D31DDFE4E8C79359436E0A586A22334F3A0D75FD951FB47553FF00
            F0B3DDAFBD1BAABF973F66E77179EDCBF143AFFE44EFCC7FC84DA786CA55D226
            6F716E9C46C2AEEB88E6A5A3A9C7C91574FB23686FBC7D264BEEA97EC64C918D
            64592A90FB365FCA6FE357C93E85DD3F29B39F2376C6531597EC3CC6C0928772
            E5B73E0F73D56F4CBE0EB3B1AAB7366BEF31F9ACAE4AA5269771D2CDF7354B1F
            DCB4E74967494226BF9E0985BAC070A0E28453853FC1E5D19F2FD85FD9CBB8BD
            FAF7C8CA436A0DAA9AEA7049F31C4039E1C7AAFCFF0085607F30FF00811F2F3E
            367C15D87F0FBE42758770546DBDD1B8F7FCFB53AC12B5E1D91D7D97D8D8DC0E
            DCA2DC98E5C563E93606569E5844276E64450E728962024A28146A524DFCB7BE
            1EF4CF627C49ED0EFDDF1D7F9DF917BB307B9F73FF00763A3A8F7A65B6F6DF97
            3FB176D52D6626824C6E1B234D4F5BBBB7147B85D04B918EB121A1A884414A59
            D8CEA6F6E254B84895B42D07753342739F41F2F9FE45BB06DB6B2ED925D48867
            9351223D5450CA0800AD74EA6078B03404500C9373BFCEF3F9AC7CA2F8F9FCC7
            BE1A7F2EAE9AF937D4DFCBC3AC3BDBADB1DDA5D9DF3D3B47AD367F6BC3B33F8D
            EE8ED6DAB43B45301DA6B4FD5F86DB94B59D6B483215B593C529A9CF51BCB5B8
            BA4A59A5AA3FBDF1473D77F2A1EDFA5DC1F1DE83E35A41B53235745D2B1E4A8B
            394DB5C5076363F2D8BC8C7252E2F11152D4647250AE496234B0C904B20245FD
            451C2697D1E998BF70EECE71F3FD9D1DDDAEBD8AE84B64B09F09CF862842D2A5
            69A401E41B0307E63AA88F8EF9ADA99EFF008565FC22CA6D7F9F54FF00CC8E67
            EA1ECEA7DC7F24B1DB7FAAB11877CF43F12BE525326C2C2E5BA530B8CEB3DE34
            1B636DAD13BE471AD3AA55D54F4534ED55453C106A23EC49D459D7D0F7DFBDFB
            AF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BD
            FBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEB
            DD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7E
            F7EEBDD7BDFF00FFD3F9FF00FBF75EEB7F8F7EF7EEBDD7BDFBDFBAF75EF7EF7E
            EBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF66C7E15EF2D8BB03E466C5D
            D3D9194C5E1F68E357363275F97A097298E83CF85ACA7A4F351C3455F2CD7A99
            102DA26D245FDE417DD8B99B95F93FDE1E5FDF39BAFA2B6D92386E034920AAA3
            3C2E12B4048EE2284641F3EA07FBCBF2D734F377B35CD9B072658CF71CC53F83
            E1470C8B13B699E367A3B3C607606AD5857875EF7792BF2F3E16003FE32475E0
            E40B1D8B9300FE2D61B44DFDF589BEF23F77015279E36DFF007897FEB575CB66
            FBBAFDE66B4FEA5EEFFF0065D17FDB5F5EF7907CBDF85BC9FF00491D77C7FD98
            9953FEC78DA07DB27EF27F76E5153CF1B753FD24BFF5ABAAFF00C0E7F7993FF3
            A5EF1FF65F0FFDB675EF63C42361EEAD9155B976EE2F6BE570798DA997AFC464
            E9B6DE2D22ABA59B175AD154C71CD8C8A544BFFAB45616FA7B9B21FEAE6FBCBC
            9BC6D31413ED9756E248DC282B246EA0A9A30C86078119F31E5D44D27F5B360E
            688364DE6FAFEDF75B6BF8A39626B9949475952AA4890827EC241F5EBDEF51CC
            B9032D9303F48C8D58B8005F4544A2F6B5AF6F7F38DBBD3F7B6E5414FF001893
            FE3E7AFA13B335B3B5F5F097FE3A3AF7B6CF65DD29EBDEFDEFDD7BAF7BF7BF75
            EEBDEFDEFDD7BAF7B58EC8EC2DFDD699A3B93AE37C6EFEBEDC4D453E39B3FB23
            72E6B69E69B1F52D149534072981ACA0AE34753253C6648B5E876452C3807DD5
            D12414740C3E62BFE1E9E8679EDD8BC13323914AA92A69E9514C607ECE83BED5
            EA0EA6EF6D8F96EB1EF0EAEEBAEE4EB5CFCB8D9F3BD7BDABB276D761EC7CD4D8
            6C95266711365B69EEEC66630391971598A082AE99A6A773054C31CA9A5D1580
            B9FECE27CB8FFBCA6F91BFFA3BFB33FF00B27F6DFD35BFFBE13FDE47F9BA51FB
            CF72FF00A384FF00F391BFCFD144FF00869DFE565FF7AD3F801FFA46FF001D7F
            FB5CFB44607BDBBBF6B516E7C6ED8EE3ED5DB98EDED5F91CA6F3A0C1761EEEC4
            516EEC9E6216A7CB64773D263F2F4F067EBF290394A89AA9659264243961EEC6
            189B4EA894D0506063ECEA897D7B1EBF0EEE55D4C49A3B0A93C49CE49F32727A
            32FD81F1BFE3BF6C6E8EB1DF1DA7D0BD2FD97BD3A4F2D0E7BA6777F60756EC7D
            E5BA3A8F3B4D5F86CAD3E6BAC73FB8B0592CB6C2CB4194DBB8FA94A9C54D4932
            D45053C8183C11956FDBBDC1DB5B4768E77AFF006A768F62ED8D85BA1B247736
            C8DBDBDB72E17686E2399C753E1F2ED9DDB58DCA536172E72B88A48A96A7EE21
            93CF4D1244FA91428DB471B30768D4B0E048C8E9B8EEAE628DE18AE1D616AD54
            3100D450D4034351835F2EB06ECF8CDF1BB7EF6D6CFEFDDF3F1F7A437A77B75E
            63E8B13B03BAB767546C3DC5DB5B1B178CAFCBE571D8DD9FD8F98C0D66F1DB38
            FC7E4F7057D4C10D156411C53D6D448A03CD216C945DCBDBF8DD8B53D5D8EED6
            EC8A0EB3AD4A98EB3AEE8B7CEE8A4D8B5695955F7D58B55B469F289809D6AEBB
            F7A50D4EC2497D66EDCFBD18A22FE218D75FAD057F6F565BCBA587E9D6EA416F
            4234EA2168788A5699AE7D7A9796F8EBF1F73DDCBB67E46E77A2BA6F35F21365
            E167DB7B3BBDF2DD63B2723DCBB4F6ED551E7B1D5380DB3DA159849B7BE070B5
            18FDD393824A5A5AE8A07872354854AD44A1D1FB731233FB870382F3FDAFF1AC
            CE2F13F73A3CBE0FE255B051F9FC60A793C5E6D5A6E2F6B5FDD99B4AB3538027
            AA5BC4269E1875535B85AFDA40E86326C09FE809FF006DEEFF00FE52FC59F93D
            F073E3CD276C6D0F9EBDED9DC76C2ABD99B5313B09339BBF09B671987AE92970
            38EA0C6639F7DE630F162F0D12C71C1486844090C6AAAAA14004F05C4375308D
            ED106AAE7CFD7D3FCBD0DAFF006EBBDA2C5AEADF779CF85A40527B68485A52A4
            62B814A75A9C7F2E8F9BBFCA67F9B5FCC9F94BF1B68FF9487C78DB3BDB1116F6
            ED9ED8ECAECEE8AF8D7BCDFB87756DFED1382CAEE0DDCB06C09B339EDD395DC3
            BA2A32A723939EAAA9AA2A27776F248647A67CC7CA3F917B82BEA3279EEF0ECF
            CD642A1CB3D66637866F2952BC99053D3C95D5750F474913484474F114821BD9
            5541B7B96F96FDD4F71B9376C5D979579DB71B0DA15CB086199D2352D972A80E
            95A9C9A52A6A789EA18E60E44E4CE6CDCE4DE799795AC2FB75650A659A14772A
            3E1058AE428C01C00A01814EB683EAAE9FEA4E8AD998FEB8E91EAEEBAE9CEBCC
            4CD59538AD87D57B276D75EECCC6D464276AAAFA8A0DAFB4B1988C251CF5D54E
            6499E3815A590966249BFB52663E68FCB5CEE0A3DB193F91BDC551848E482514
            B16FCCFD2C84C3ADA1866ACA2ADA6AEA9A681A4BA432CAD0ABAA3050D1C65017
            BC5F5DF30EE77BBD6F2E2E374B972F2C8CABAA463C59C803533F16639739624D
            7A16ED8CDB26D365B1ED0ED6DB4DB2858A3462AA8830114F108A30A80E951400
            000741362FE12FC32C1F6E57F7FE17E247C65C477BE57259BCCE4FBA717D0FD5
            B41DB191CC6E6A6ACA3DC997AEEC4A5DAD16EEAACA6E0A4C8D4455D50F58D355
            C7512ACACEB23821C653E4077CE6B766DFDFB99EEDEDCCBEF9DA94F554DB5B7A
            64FB2379D7EECDB54B5D1D4435B4D80DC757999B318782AE2AB95254A79A3591
            6570C08661ECB44308528225D0788A0A1E94B5F5EB3C72B5E4A645AE925DAA2B
            83435A8AF034E3D3C6C6F88BF143AC3AB777746F5AFC62F8F3D79D27D815B92C
            96FCE9ED8DD2DD6FB4BAB77B647338CC5E132F90DDDD7D80DB58FDA5B92B72B8
            6C1D15254CB59493493D2D1C1139648A3555EEEDF99FF2C37DEDDA8DA7BB3E43
            F6D6636E57524B8FC96225DE999A6A5CBD04F4D251D4D066C5154533E7282AE9
            A5659A1AB69A29AF7756201F745B4B646D4B0AD7A532EF3BA4F1F852DEBE8F95
            05714A1200247A83507CFA0FFAD7F976FF002FEE98DE986EC8E9FF00833F0F7A
            ABB0F6E4D2CFB777E75BFC68E98D91BCB6FCF3C52C134B83DCFB6765E3335889
            2582674634F3C6591C83C123D83DD7DD9FD8FD4D9E1BA3AC37E6EEEBEDC3E0FB
            49331B3B70E576ED7D4D09A8A7AA7C7564F8AAAA66AEC64D514B1BCB4D36B825
            2835A35ADEDD78E3906991011F31D23B7BAB8B57F12DA7647F91A5735A1F51F2
            38E8C0F6AF4FF5277AECBC875C777756F5D771F5E65E6A4A8CAEC3ED4D93B6BB
            0B6664E7A0996A6867C86D7DDD8CCBE0EB66A2A851244D240CD1B80CA41E7DAF
            BB27E507C89EE0868297B37BABB27795062EAA92BF1D8ACC6ECCB3E1A8B27412
            544B4797A7C343530E293334AD52E12B3C3F72AA4287D2AA0512DE08EBA22507
            FD5E7D28B8DD370BA20CF76E694A0AD0541A8345A0A8F234AF41BF477C3CF893
            F18F219FCB7C6EF8B9F1DBE3F65775D1D263B74653A4FA53ADBAAF25B931F8FA
            89AAE82833D5DB1B6D60AAB314343555324B0C550F247149233280CC4950663E
            667CB5CF51E0E8F2BF24FBB67836ECA93E25A2EC9DD745550D5C4912C35D515D
            4393A6ADC96429D631E3A8A99269A22CE558191F5545ADB02488173F21FEA1D5
            DF78DD1D515AFE5A28A0A3107F32285BED627F9F492DB1FCBF7E06EC9ABDFF00
            5FB37E137C47DA55DDB1B63716C9ED2ABDB5F1C3A770553D93B3377C8B36EDDA
            3BF66C5ECDA59377ED8DD32A87C950640D45257300678DC8F609EF2DF7BE3B1F
            3B36E7EC2DE5BAF7E6E5A8A7A7A49F716F4DC597DD19D9A968D045494D2E5F39
            595B5F2D3D2C434C68D2158D785007B7951106944017E429D229679AE1C3CF2B
            3BD2956249A7A549E1D0F5D5DD4FD59D1DB1707D5DD2BD69D7FD3FD67B63F897
            F76BAEFABB66EDCEBFD8BB7BF8CE5EBF70663F81ED1DA78DC4EDFC4FF15CF656
            AAB6A7EDE9E3F3D5D4CB33EA92476393636FFDF1D65B96837975DEEEDC7B2375
            633C9F63B836BE62BF0796A78E65F1D453AD6E3A78267A4AA8898E685898A68C
            9491594953E744914ABA82BF3EB705C4F6D209ADE5649079834FC8FA8F50707C
            FA99D87D6FD77DBBB2F3FD6FDB1B0B65F67F5DEEBA44A0DD3B0BB0F6BE0F7AEC
            BDC943154C15B15167F6BEE4A1C960F31491D652C532C7510488258D580D4A08
            19321F31FE5A6573559B867F92DDE9065F214B454557558AED2DE98412D1E384
            DF65482970998C7D2454B4CF55348B1A46A9E59A592C6491D99A16D6E001E025
            3EC07FC3D2A7DDB7391CBB5FCBA8FA3151FB16807E43E7C7A2D353FCB9BF97BD
            675F623A96B7E09FC37ADEABDBFB9B29BD703D6959F18FA52AB6061779672869
            3179ADDB89D9D51B264DBD8EDCD97C650414D555F0D3A554F4F0471BBB222808
            EEA8F901DE1D1CF9497A83B4B7C75F479711366A976BE76BE83199268BF6A9AA
            3258B491B1957554EB214866922696257654601D81B49045353C58C1E9BB4DC2
            F6CB51B4B8640788E23ED20D457E74AFCFA157BC7E2EFC67F93B8FC062BE49FC
            78E8DF9078BDA9575D5FB5F1DDDDD4DB0BB568B6D5764E0869B255B80A5DF580
            CEC386ABC8D353471CF2532C6F3471AAB9214019735F23BE436E4C1E6F6C6E1E
            F9EE7CFEDADCB24D26E2DBB9AED0DEF94C1EE092A248A59DF3788AECE4F8FCAB
            CD2C11B399E390B322937205BC2081482B0A823E43AF3EE17EEAC925F4CC8450
            82EC411E608AF4DF89F88DF14701D81D75DB382F8C5F1E70BDA9D3FB369BAEBA
            97B2F13D2DD6F8EEC0EAEEBEA3C566F0349B17AEB7951EDA8771EC9D9B4B83DC
            D92A28F198CA9A5A24A4C854C2B108E7955C17F6EF48BA30BEFDEFDD7BAF7BF7
            BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7B53EDDD95BC778479F9B6
            8ED2DCBBA61DA980AFDD5BA25DB981CAE6E3DB7B6315189729B933F263696A57
            0F81C6C7EAA8ACA831D3C2396703DD59D57486600934153C4F4EA4334A2468A2
            6655156201341EA69C07CCF493DDBBF762EC0870353BEF7A6D3D954FBAB766DD
            D85B5E7DDBB8F0FB6E1DC9BEB77D7A62B69ECBC0CB99ACA24CC6ECDD1939169B
            1D8EA7325656CEC238637736F679FAE3F95B7CCEECFEB11DA980EB6A3C7E1ABB
            1B16636D60B736E2C5EDFDDFBBB192A3C90D6E13055D22352455112F920FE272
            E3CD544C9240258E446648FB85B46FA0B13EA40A81FEAF957A3A8396F749E0F1
            C46AB8A8563466FB0701FED8AFECEAAC7BC3F9F3FF00296F8E7F21A5F8B9DB9F
            32B626DDEDFC76E6A6D9BBAA82836F760EEAD9FB037554E4970CD80EC4ECEDA7
            B4737D6DB1F2789CB6B832F1E4B2B4E76FB432B657EC9227752119CC1E6B6C66
            72DB6F726272382DC181C8D6E233784CBD15463B2D88CAE3A79296BF1D91A1AA
            8E2A9A3ADA3A9899258A45578DD48201B8F6B01560194D54F449246F13BC7221
            5914D083C411D5B360F3984DCF84C3EE5DB598C56E1DB9B87158FCE6033F83C8
            5265B099CC265A921AFC56630F95A09AA287278AC9D0D4473D3D44123C3342EA
            E8C54825A3DEFA6FA74F7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75
            EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFF00
            FFD4F9FF00FBF75EEB7F8F7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF
            75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDED
            5BF1E3FEC973AFC7FDFACAAFFDD5E47DFD0F7B53FF004E63907FE94569FF0056
            23EB833EF2FF00D3F8E72FFA5FAFFD5D8FAF7BD58F2FFF00176CA7FDAC6B7FF7
            265F7F3E5BBFFC95B74FF9E893FE3EDD7776CBFDC3B4FF009A4BFF001D1D7BDB
            77B2EE94F5EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7D817F
            C81FEBDFFE2013EFDD7BAF7B933410C7145225641512484EB8224AA5784002C6
            469E9A189B57E3433FF8FBF79F0EAECAA0021C13E99FF281D7BDC6B7F8FF00B0
            E7FE29EFDD53AF7BEBDFBAF75EF620753A2C9DA7D691BAEA493B0366A329FA32
            B6E3C72B03FE041B7B6E6FEC65FF004A7FC1D2CDBBFE4A163FF3593FE3C3AC15
            24AD35430362B04A41FE8446C41F7B6BFF0038D3FF003825BCFF00AFF7C3ADBF
            AF3FEFE7A326DEC3DB77FB971FD87FC07A91F993FE48F7BFED3FEAE2F5F37BFF
            0084950FFB1C6FCE6FF0EA4EE4FF00DFF9B4BDE9D1EC4BD459D7D22FDDD3FC45
            C7FC26F8B3F1C2BBE43FC94A6E96F907DBFBFF0071ED6C2ED8E8AA6DDBB03B5F
            706D2EB1CCE570536472755D7A6933986DAFD8F0E1A9F2998A86CCC91245051D
            0619AB70F5F5F5D03965C1BA9E610C05923032D422A7EDF31C063E668401D0AB
            6D5DAB6FB137B7C229AE5D8011D55CAA122A74E406A55BBBD02D54923AD41BF9
            A7E6BF9C2FF32CFE60186F81BFCBCF27F2FBE0A7C55E8DEBFECCDDDD8FF34321
            D5DDE7F17F62F687C8FDA5B6B79D26DEDBD8DEF8191D9DBB7B33E3FD66EBAEDB
            BB52863DA34F532545665737BB5313BAF0984C2D642027F31EEA5F8D785DF1B7
            FBABE24EFF00EA7CE752F6CE368B2996EBFD9BD83B72A77275EEF8C9C75B97AA
            897AA4FD8EEFD89B2B358930CD151CD4EEB85CAAD5D0CD1E32238CA267ACA49C
            A345708C245F32388FB7813FE11439C9E91EF96D6292A5D6DB3466DA4152AAC2
            AAC73F07C4AA4797E135074F68E8EF7FC27F7E527F30ADE5D39BEBE207F347E8
            AF93FB27E51FC60CFE636DED9EF3EDAE8DDF941D79DF3D37B72A711B531D5327
            C9C8C663AA3BA3B83686E95ABA5AACAD25742FBC36CC98BCDD1546E1A85DC396
            8EB4FDADE887AD86FDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BD
            FBDFBAF75EF7C87FBCDBFC08FAF37F7EEB63E5D7BDECD5FCB33E407C1DD83F0F
            A7DBFD8FB93AC368EF3A3ABDCF51DA989DF51E2DF39BB619AB2AC63AAA8E96BA
            924ABDD18E9F092C54D052532D43C72068BC7A9C1721BE86E5EE4B04665C69A7
            97F9BFD47A91F61BDDB61DAA3433C71BA83AC31009353920E4D4529C7D38F5A6
            C7F3E7F8A1FCF9FBAFF9887C7CDE5FCBBF77F6C507C78A1D87B2B1184AEEB6EE
            8C475A6D0EB5EC8A7DE397ABDF19CED1DBF57B971155948AB71C71D506BE4A1C
            94335042B491A178A4865D71FB1ABF6B6577FEF5C96C8A06C5ECDAFDD59EACDA
            D8E7431B50E02A327532E2699A33CC662A1641A4F2B6B7E3D9DC41C46824357A
            0AFDBD002F1E07BBB97B65A5B9725470C5718F2FB3CBADC6F1D1D6C58FA18B23
            3C555908E8E9A3AFA9863F143515A90A2D54F145FEEA8A69C332AFF641B7B45F
            BBF49BA99EFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BD8DFF0095B7F2C7C1E4
            70747F227E4EEC8A4CDC79BA512F56755EF0C5C159876C3D640CADBE37A6DCC9
            412D3E51B274F20189A1AC430470135724523C948F012DF5F1D5E0C0D403891C
            7EC07FC3EBF6711E6C1CBE8A82F3708433B0ED4615001F3607893E40FC2327BA
            9A7470FF00852DFF00C289F35D0F93DC1FCBE3F97DF671C5772D38AFC37C9FF9
            0DB1B2EB0E4BA76A096A59BA5BAB374E32B055E2BB7E30920DCB9AA431CDB44B
            4543495299CFBE38420FFCDBFA7FA9FA5BE5826DDEA1DB38CD9D85CD75A6D6DD
            79EDB58383ECB058CDD191CBEE8C7D4AE1F1891A51E2A8AA70F89A19CD3D3810
            2CB2BB2852C5555EDD24925B93231243119F4A0FF3F44DCCD6D6F6BB8A2DBC4A
            8AD106200A0AD5860701803853D78927ABCAFF0084EB7CA8F937F32FF956F4AF
            7BFCAFDD47B03B2737BBBB6B6EE2FB0EA71D81C56677BECAD95D819ADAD84CAE
            E2A5DB74F8EC5499AC556E2EB310F5028E8E7AC8B1B1CF3ACD3CB255D4DAA7F2
            BEDB1D4FF18BE056F6F911DE33E2305B7BB7F2796C9EE9ABDC78E92A5325B0B0
            35190D93B5769B60E58AAA4CF8CDE45F2B352D3474EED5F1E59555248CAB12FB
            E6927BB10C792B814F5E24FCBE7E94E847CBF141B7ECE6F2E485125598B0A768
            3A547A9078AE33AA82B51D6BB1FF000A18DE9F337E7FFF003A5F897FCBA3F97A
            E5B36FDA1F137AF693B5ABB70ED5CA66368274976F769B63F716E0ED7DFF00BE
            2106876A617ACFA861D9F5D8ACD451C991C7D76E0969715E7CBD7D2D14A30F49
            FF00393F8D9DC5DB189EAF9F6CF6075FA6EACE53EDFD9BBB375D3E0A4C364725
            909A3A4C4526762C465EBEA76DCF96AF956085BFCAA951DD4CD344A5995B976E
            B88A3325548033439FF074A6D39976EBBB94B64122BB1A2960284F90C12413E5
            51FB0E3A237F2EFF00E11C5F2F3A1FE35E7FBCFA8FE47EC5F93BDA7B3B6AD66F
            3EC9E8DC3F5AEE8DA99FAEA5C561EB32DBA28FA6B74D5EE3DDB53DB3BA20AA84
            0A3A1AEC4ED8ACCBC22434E3EF4C18DA9AFBFE7BDD47B736E76474B77261718F
            499BECCC26EDDB3BD6AA9A9923A1AEACEBF3B55B6D646BA68E2064CE55E2772C
            D485A572F251E321551A613ED66D5212B2C64E01047E75AFE581F9F449CDF6E8
            B259DD2A1D4C1958F962856BF3C9E39207A0EAE83FE118BF3237FF00767C39F9
            0FF1477D6472FB8287E1FEFDD8394EB5CCE51E91E3C2F5AF7F51EFBAEA4EB8C7
            C90C3156D451ED6DEDD619DC9C6F54D33C516E04A68E414F4D0C30D07FB37E81
            7D6E61EFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7
            BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BFFFD5F9FF00FBF75E
            EB7F8F7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BD
            FBDFBAF75EF62D74875DD3F6BF696CCEBDA9C8498B837465E2C649908E212CB4
            A8EB237962849D325B4F208FAFFB1F725FB43C8D6FEE5FB8DCB1C91757EF6D6D
            7F3946951433205466A8562A09C5327A02FB99CDF2F20721F33738C366279B6F
            B63288C9A062081427CB8F5EF76D327F296DB025900ED8CA9559258FFE2C515F
            D2480789EDF8F7D151FDDE3C9AC357FAE1EE79A1FEC20F3FF6FD73E93FBC137A
            6452DEDEDBEA201FEDDBCFF2EBDEF8FF00C34BED9B1B76B6594FFAA1838CDBFC
            6DE4E7DECFF778F261C0F70B72FF00B2787FEB675B1FDE07BD023FE61F5B1FF9
            BEDD7BDD976D0D970F5CF52526C4A7AC7C8C3B5764E5B111574D1AC7254C7061
            EB6F2C91FD23E5FE9FD0FBCE7D8F97E0E52E4BDA7966DEE1E6B7B0B08A0577C3
            388502066D38AB05A903AC27E64E66939D3DC3BAE6C9AD5619770DD2298C6A6A
            14B4C9807CF87F2EBDEF5AFF008D9B57A2B7CF7F637667C87DC3B9B6975F6E7C
            8E530C9BAB6D5663685F03B86AEA193075B9A9F274191823C13D4DE2A8711DE2
            2EAE4845723E703981A64DC3747800320B9931C71ACF0F9F5F441CB9158DC7D1
            417ECC2268540208146A0A5491C0F0FB69E55E809F935BA7BDB63F447666F3F8
            D3D75B63B7FBB76A6DAABDC3B13AA7776E1A8DA58AEC6C8624A56D56CB837441
            1CD1E033BB871D0CD4D8DA9A846A34C83C22A0A4064912DCBE5BFF00263C0EC2
            EA1C87627C6BDC7BDB7C6E0DB10499ACCED1DC136272951B8B6DC70F96A6A76B
            4987C6639A5CA50C40CE29CF93EEA20CB17EE68570EDBEE6CD205B8D210F98C5
            0FCFE5D0C772E56816D9E4DBF5F8EB9D2483A879818143E9EBC38F5ACB7F2C3F
            F854C6D0F97DF2F2B3E1AFCBAF8F707C37EC5CEE527D9BD7792C9EF0AFC9E32A
            3B671593AAC4E57A937F526E3C0EDCC8ECCDDD90AD80D3E33C8AC93D7C2F4728
            8A7929C4B41580DB79DDD3B8713B536EE26BF31B8F3B94A4C26230B414B35464
            6BF2B5B529494B434F491ABCCF533543850A05C1F66ECCAAA598D140E8131C32
            4D2A411A132B1A01E75F4FF570EB6D2C964B1D86C757E5F2F5F458AC4E2A8AAB
            2594CA64AAA0A1C76371D43049555B5F5F5B552454D4745474D13492CB232A46
            8A5988009F7B1BECAFE4ADD1FB47A66937B7C92ED8DE5B6F736276FD4EE4EC0A
            9DBB93DBB8FDA3B5A9E280D6CF8F8E6C8E0F2B5158F8A8078E59D64D351303E2
            4B15D448FB9CCD2110A0D15A0A8A93FCFA1EC3CABB7C76EA6F25732815621805
            1E6788381EA78F1C70EB4D1DE7FF000ABADE3DB9F3B9BE1B7F2DDF85F8FF0097
            B459EDE549D73D5FBF321D8B9AD9C3B233F4B25426E7DE54D494BB472749B73A
            AF1090BD50CB564DA57134CF909FC30B688A8D313D391F7A7C83AAEA8F8BB87D
            CFB8F0DB837256506C15DD73D12E65B6E510FDDDC3B9EB29A9282871D4894D0B
            D5CCC628C53C24210CE3936F14C30092E480C0669EBE83FD5FCBA088B25BEDC5
            ED76B563093DA5BF8471626981E6315C814AF5B6A6FEEE4DA9F1F7A2B3BDDBF2
            6379ECBEBADB1D6BB11376F6F6F149EBE0D95B7DF1F410C99E97106B967CD565
            0BE4DCC18E83C7257D6BBC514713CF22C6760EEA1FE463D1F85C052CBDD7D83B
            D77AEEA9218A4AD876755D1ED2DB34333C4A67A5A63558ECB65F2294F2EAD350
            F2531700130AFD3D93C9BA4EC7F4D42AFEDE8676DCA9B7C483EA19E493CF3A47
            E4067F9F5A3F7C9BFF00859E6F7CC7653EC9FE5FDF0EF13BDF6F53E56BE828B7
            47764DBAF3BB9F7AD253CE63A3C9617ADBAC3258BACDBD0D644048893E4B2336
            975591217D4AAF9D91FC8E7E35673015BFE8CB7BF636C7DC694E4D056E5B258D
            DE58179633ACFDEE31B1F88AF71281A4B47589A3EBA188B1D26E970A4170ACBF
            B3ABCFCABB648A4441E37F220923F3078FED1D60F8DDFF000B08F9454DDEBB27
            ABFE687C13DA5B6B05BF77160F6DD1CDD74FD8BD6FBD30AF9BCC5262533070BD
            A357BA2837251D1B549768126C7EAE144E0936D65B67754EF6EC2ECAC7F53EC3
            C2D5EE8DEB97CFD46DEC4E371CB7357554F513413D43C8E563A5A0A78A179A69
            E4658E185199C8504FB3C795123F15CD1295E8051594F35D9B281754DA88F963
            89F901C6BD6F87BEF7DECCEAFD97BABB1BB1373E13656C4D8F81CA6E8DDFBB77
            26429F1581DBBB7B0B492D7E572F96C8D53C74F494545490B3BBB1FA0E2E6C3D
            EC7FD39FC8EFA4B01B4692BFE406FF00DDBB9776C94D1D4E5A0D9F94A0DABB47
            0D2494E0CD43155576372593CA2D24AC6D54D2522C9A47ECA8BDC965DD262DFA
            6A153E793FE6E8736BCA9611A2FD4B3492F9E68BF9019FCC9CFA75A36FC8EFF8
            58376DEFBEF2AEEA5FE57FF0A53BDF038BCA64B1941BB7B1B0DD8BBB374F63C5
            49570D2D3E7B6AF56756D4E2B39B6B035AE59A06C855D4D5CD0BC6D2414D2EA8
            077DCBFC903A43706CCC8647E3DEFBDD7B7779474AD5386A7DD999C7EE8D9F9B
            96288B478F9AA68F1B4192C67DF4800FBA596A52226FE123E9A8B749830F1143
            27CB07AF5D72A58491B0B62D14DE59257F30739F5071E8787527E367FC2BD7B9
            F62FC82C5F4FFF00349F85F49F1EB6AE73278FC4D6EF2D8F80ECED9BBB3ADBEF
            2A24A67DC1BB7ACBB427CC65B73ED9A39B4FDDC98DA9A7A8A68434914558C162
            6D79F01B1375F597C88DABB037CE16AF6EEEEDA7DAFB570B9EC357204A8A2AFA
            5DCB8C045D4949E9E78D96586542D14D0BABA1656049C3BAC96EEE86AA50FF00
            83A065B5BCB6BBBDADBCE9A6559D011FED87F22320F98EB78CDB7BBB6BEFFD97
            84DF3B273F89DD7B3B786DBA1DCBB5B73606BA0C9617706DFCDE3A3C8E23318A
            C852BC94F598FC8D0D424B14A8C55D1811EF6A6FE71A3FE704B7A7F41BC3AD7F
            F7A7A3B7B21DBBFDCB8BEC3FE03D481CC9FF00246BDFF69FF5717AF9CE7FC24A
            7FEDF19F39AFF5FF00449DC9FF00BFF3697BD5F7E2CFC59ECFF96BD9947D71D6
            F4291A451C791DD9BB3231CABB7B666004C22972B979E31AA59A66263A4A48EF
            3D5CDE95011649233EB8B88ED935BF1F21E67FD5EBE5D47DB66D971B9DC7830E
            106598F051FE527C879FC80246FBFF0034FE69FC7CF805F1F7797C94F92BBCE2
            DA1D79B4614861829E38EB772EF0DC9571CC70BB2B64E10CD04B9EDD79E96164
            A7A7574445579A6922A78A5953631DA5FC93FE24ED5C1D0A6FFDE1D89B9F3AD0
            D3435D979370E0B6BE22A32175D6D8CC4FF08AD92952672408A5ABA9247E6FEC
            95F73B826A3481F6743B8795F6B8D4078D9DE9C49FF20A7F97AD26B29FF0AEFF
            00E613DF1BFF00750F837FCB5B0BBEBAD3091D45451D2E4F6BF74F74EFE831F4
            B1BC8D5FBAEAFA9ABB6FEDFC0BCD0C6646A75826582DA5679C599CB57CC2FE4B
            B438CDAF98EC4F8C9B8F2D94C9E0B142B2BBACB715361CCD9AA2C5D22A3FF757
            2BB7F1985A5FE2FF00674EA453D452B3D74BA9DAA0CF21D6F5B6E6C0849C761F
            3F4FB7E5FE0E90EE9CAF1488D36DE4ACC07C069A4D070140287EDAD4F13524F5
            609FCAE7FE1571B27E4BF786D9F8A7F3CBA5A83E2A7726F7DC316D5D9BBF30F5
            B9CA5EADAFDDF94A94A7C26CCDE183DF4DFDE9EBACB662A668E9A92A66ACC851
            CB5732432FDA0D2ED51BF077E3CEDCF92FF2676674A6F9C86776FE0F394DBB27
            CAD4E17EDA9F354D2EDDDB795CBA5345FC4296AA18247ABA058DF5C4C5413C03
            ECC6EE7682032A509C7F3E831B2D8457FB80B5B9D4134B134C1A8F2C83E7D6C7
            1FCC5FE59D7FC16F851F207E59E2F6553762E43A536963F7252ECBACCBCD82A4
            CEC95FBA701B73C15396A7A2C8CD450D3AE6CCECCB0C8488B4D85EE2E9778FF2
            2CD8336FDD8F1ECAECEDD187EB2868B2B55D915DB8E5C565B74CF55054529C4E
            3B6AC3478AC4E3E8D2B691E613D4D534AB4FE30CB1CA5B4A962EE92857D680BF
            9790F9D7A1649CA564D2426295D6215D409A93C2806053CEA73F21D6AE9D27FF
            000B1EEABDEBF1D7B2B75EF6F8C79DADF9691F62516D0E85F8B5D5391DCFB95F
            B2F0192C1E0DE1DD99ADF755B51E9F0D4F47B927C8432D252515664258E18561
            A66323CA834D57F253F8619DC154D0ED9DD7DA14D968A178A2CFD2EF5DBF9C68
            2B0C732C52E431CBB7528A68965219E24FB7660960EB727DB4373B9AF153F2A7
            4A9B95F6929A444E0FAEA35FE751FCBA27BB9BFE15ADFCD37A03756D3CA7CABF
            E58FB33AE3ADB3799A757A0DC1B2FE43F506E3CF6259A19EAA8369EEFDFB559A
            C04B9D831F2338738CAA8D8AEA30AA903DEBD1F323E23EF8F875DAD275EEEAAA
            873D85CA517F19D97BC29298D251EE6C1995A0794D1B4D50F4192A0A85F154D3
            B3BE87B306647562736B72B73196028C388E811BBED52ED53AC6CDAA161556A5
            2B4E208F51FE5AF9F5BA47F2F5F9F1D19FCCA3E2EEC5F94FD0557948F6B6EA6A
            DC3EE1DABB8A08E9775F5EEF9C23450EE6D8FB9E9E079695B25879E5468EA29E
            49296B692686A21768E55F6B4F84DF037B3BE686E9AE8B01511ED0EB8DB53C10
            EF0EC5C9D14D574747515114934386C05087A55CF6E19634567804D1474D0BAC
            933A078964ADD5DA5AA8A8AC8780FF0029F97F87A7367D966DD5D9B568B65342
            D4AD4FA2F913EB9C0353C40217FF0033AFE6A7F17BF954F49C7DB3F20B315D93
            DC3B924ADC7756F516D434D51BF7B373B451C2F534F8982A5D2971382C5FDCC4
            D90CAD5B2D2D2248AA04B5124304B7E784FE493F0EF158CA6A6CE65FB633D920
            91AD4E526DDF8BC4ACF5023D121A5A0A3DBEB153C5248752A334CEBC0D647B28
            3B9DC9350547E5D0CD39636955D262763EA58D7F9507F2EB4D6ADFF858BFF30F
            ECADC9BAB25F1E7E0274DE57AFB19512CD4341578BEF0ECFDCB86C5889678DB7
            3EE5D9599DB3837A91106323A63E8E38EC750006A2407F9817F2A5EB0F8DBD35
            99EEEEA9DFFBBA4C7EDBADC3D265368EF44C76626AC4CCE421C747518FCEE2A9
            30C69E4A79670C62969640EB73AC1162AED370925956295467CC744FBC72E5A5
            AD9CB796B232941520E41C81F2238FCFABB9FE469FF0A2CDD7FCD3BBE374FC51
            EE6F8C945D3DDC9B4BAC373F69556EDD8FB8B2755B16AF1DB6372ED5DBD5781A
            DDA7BB29CEEADB99873BB60963635D5E8FE2955D6121754AF805FCADFA3FE52F
            C72C1F70EFFDDFD8B8BCF663726E9C5B63F6C5760E93194F4782CA498DA7B2E4
            70792A879E5111766D7A7D405B8F7ABBBE9E19DA38C2E914E23E55F5EB7B3F2F
            EDF7BB741753F89E2396E06830C47A1F4EB17F3B6FF85156FAFE533F2CBAFBE3
            4ED7F8C5B4FB8A8F7C74A6D9ED43BB7707626636B4F4791DC5BEB7A6D1FE0B1E
            2B19B6F2D1CB47474FB4C4E6633076698A851A41244FE267C14DC3F2BBBEB7D7
            5761373D26D8DA5D695D909377EEAAFA735D9187134F9BAAC3E3E1C5E2A19208
            EBB2D929699B4879618224567663A4232BB8BC10431B95ABB0C0F2E1D14EDFB1
            9BEBFBBB712E9B685C827893920003854D0E780F9F0EAE3FF99CFF00324E9CFE
            56DF15B31F28BB9301BAB78500CF623656CCD8BB323A4FE39BC77CEE1A4C8D6E
            1F0BFC47232458EC162D69713513D657CDE414D4F0B148A794C70C97CD8BFE49
            5F0DA86822A2C9647B6F2D9068CF93233EF4C5D14D24AD1A233C14747B6E2A68
            A2592EC8ACB2117B3335BD957EF3B9AF151F9742E5E58DA156861727D4B1AFF2
            A0FE5D695B94FF00858B7F323DCCBB937B7587C02E95FF004578EABAB9693259
            0C077BEF65C4E32395E4813716F6DBFB8B6E6DC9AAA1A3FF003F3252D2425A36
            215415F7595FCC07F94F7FB2DDB26AFB9BA4B70EE0DE3D73847A65DE3B7771C3
            0D6EE9DAD49512A5326E08B2589A2A4A4CB60E3A89145496A6A79291595C974D
            6C8B6D37032B88A60031E0470FB3FCDD106F3CB6969035DD8B318D45594E481E
            6C0D380F30780A9AF57F7FC90BFE1479D5DFCD5777577C75ED6EB9C7F407CACC
            6EDBAEDD385C0E2F709CD75C76E61B0EC1F3EFD7B5B933166F1DB8F0346E2AAA
            30D526B246A18E6A986A65482A161A536163C036FA03ECD8FAD31D03FAD9A3DD
            BFFF002C6F84982ECDABC97CAAF90516330FF1BBA766AECDAC7BAA348F07BFB3
            7B629E4C8D7CB908AA088AA761ECD30ACD926951E932152BF61A6745AE8E22CB
            FBA294B788FEAB7A7957FCA7F6F9FA742AE5EDA1272771BD005A47915C062389
            24FE15A67C8914380C0EBA3FCF77F9A77647C6DC775EFF002ECF82D82CDF627F
            32FF009C541FDD1EA2C76D6A9860A9E8ED91BA3233ED8ACEE0CAD5FDF514D8CD
            C754B4D924DB9532494F8DC33632BF3D93A98A8F0E29723793F0EFE733FCCBEE
            DEF8A2D85878F1BD19D4B82D9B8FDB993CA514906EBDDDB8B7364F7289773572
            3D62FF0005C254D16DC952871E607A8F1013D4CB14B27DA4255716A6DA384B9F
            D46AD4790A531F33EA7FE2FA16EDBBB26E9717AB02FF008B45A4026B5627554F
            C8630295F3342748D39FF9C8FF0024CEA1FE52BFCB37E2FEE7ECBDE4FD9FFCC3
            3BD3E4BD44FDA1BFB1DB8B764DB131FB029FAC77964F79EC2D9182AF8A928739
            8CDBFBBEB36ECB51B83274D166F275734D22C70D249F694FAF77F3529F31D87F
            CC3BB436C60E1198AF8EABAB361ED9A1A38E349EAF2357B0B6795C6191DD2392
            B24DCB98A884339005C29202DFD9C58694B357268324FE44FF0090740BE62F16
            E77B78156AE34228F5D40102BEB563D6EFFF00F09C0EBCDC5D3FFC90FE08E0B7
            CC5498BAFAEEBDEC8ED1564A90F4C9B43B7BBBBB4BB8365642799D21485EA761
            EF5C7D44E08B4523B2EA6B6A3695FCDF063BA33E0AF42FC7BDB5317C72EE5D8B
            B32196AE9A396A2AF6BF55EC7AD89A792610E9832553974C64D24AA55E4FDD5B
            1577F6836EFD5BB925619A13F993FEC9E845CCA45A6CD0DAC3FD99644CE7B541
            233EB555FB7AD7B3FE12E9B9327F393F9BD7F36EFE65F95CA6769933987A9C1E
            176967A586AF238ADB1F273B9F23BE760E12AB210D5482487AD761FC73A4C253
            471F969DA9DD086062889D5FD1D91964466474656475621D5C10CACAC0865656
            1704720FB3EEA3B048208E3D6FB5EF62DFE757BBD370F417C35ABCA3BC3B8778
            439BDDCF4524723BB28D97B2E5CC3BCF1D2D3D2A3D2576E2A742A444CE642512
            CADA4936B52259FF00840A7F3FF63A1F73748BF4769193491A4A81F20A6BF2C6
            A1FB7AD323FE12E9D6FB6BA93E7DFF00C2883AD362612936FF005EF5AFCC1D91
            D6BB27118BA634985C36DCD8DDD3F38F0384C1E1E0F2CC20A0C561A969922883
            B98A228A59B866D73FD9DF400EB737F7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7
            BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7E
            EBDD7BDFFFD6F9FF00FBF75EEB7F8F7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7B
            DFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF6ABD9BBBF3FB0774627776D6AF6C6
            E7F0756B5B8CAD48E2734F5480857093214E031FAA8F622E54E69DF39237FDB7
            9A396EF4C1BCDA3968A4A06A12A54F6B02082AC4104744DCC3CBFB4F35ECBB8F
            2F6FB6827DA2EE331CB19246A53E555208E1E47AF7B342DF3F7E5416663D9530
            D44DED89C4F1CDF822900F790DFF00067FDE0E807F5BE1A7FCF25B7FD6BEA0B1
            F74DF614003FA8B1D07FC3A7FF00AD9D7BDF1FF67F7E54FF00CFCB9FFF003D38
            8FFEA3F743F7CCFBC1114FEB845FF64B6DFF005AFAF7FC09BEC27FD3091FFCE6
            9FFEB675EF7B0074FEE4CCEF1F8FBB5B74EE1AC390CEE73ADABF2194AD11450F
            DCD5CB8AC8F9663142A2217FAF03DF62F90B7ADC798FDAEE54DFB789964DCEF3
            6AB79A560A1033C9123310A30B52780C0F2EB923EE3EC9B6F2D7BC1CC1B06CF6
            DE0ED569BDA4712549D28B2C745A9CF5EF7AA3663FE2ED94FF00B58D6FFEE4CB
            EFE78377FF0092B6E9FF003D127FC7DBAEF9597FB8769FF3497FE3A3AF7BD8C7
            F94BFF003157AFFE07F15BBCB3A1AAA38E2C774E6F6CBD5A2B54A25A3A7EBCCD
            56543AB4B522E17112BB1771FE4A4DC538F613DC2CF4D678876F98F4F9FF009F
            FD549239737BF1C26DF76DFAC07631FC43F84FF48797A8F98CE96BFF000A6AFE
            4263E42613747F31EF863B62AE87E49EC8C6C39DEF9EB7D9F4B24759DD1B7F6F
            A52787B236CD351BC52D3F696CAC6D1F92B56001F374102C83FCBA954565A86C
            6F819F1D7ACFE466EEF94180DB8943BB73F46D35361E4FB38B686CFCCD4ACC77
            16E9DB98E48625C76533D1733333B4501695A158FCADECBDEEA57856066FD31F
            B7E40FC8797FB1D0862DB2CE2BD96FE38A970E287D07A903C8B799F3FCDABAD5
            F72FFC28B7F989FCC0F805D65FCB3E2C7E5321DAFBAB258EEABECAEF4DAD94CA
            64BB8BE446C7A879B0FB6BABB2D83A6C58ACC76E0CF495549499EC8D355495DB
            91690C53AA254D70ABA13FE6A3FCC366EF6DC95FD09D3B9C23A5F6BD788B7367
            F1B310BD95B9286521FC73C657CDB3F0D3ADA9947A2B675339D4820D26FB7D9F
            8604F28FD43C07A7FB3FE0E81FCC7BDF8CCDB7DA3FE80F8D87E23FC23FA23CFD
            4FC867753FF84F37F238DB1FCAFBA563EE5EE7C2E2F33F377B9F6E52FF007EF2
            67EDF214FD2FB36B4C190A7E9FDA358BE5435C6648E7DC79089DBEF2B9129A27
            7A4A48A498DD7F221EA4C5D36CCEE0EECABA289F3B95CF5075F616BDA4D4F4D8
            3C6524199CC451C47885ABB25574FA9BF532C007D3DA6DD64AC91C55C015FCCF
            465CA56CA9673DD15EF77A57FA2A07F949FD83AAB7FF0085ADFC9ADE9B5FA73E
            1DFC47DB5925A2DABDCBBCB7DF6B76551AA4EB366D7AB46D3C3F5DE1E79E3658
            A5C2B66B78E46B6A606BDEA6829241CC62E4C7F9A7FCE6ED4DFF00DEBBE7A476
            56EFCAED5EA8EB5C9CDB4EA319B6B25578C9377EE0A34863DC390DCB514B2C53
            574149944969A9A989F0471C5ACA992463ED4EDF6B10852575ABB673E43CBA2C
            E62DE2EBEAE4B1B694A4298254D0B122A6A78D070A7E67E5731FC813F9477447
            F2F1F871D4DBF9B63E0739F2ABBBF616DAEC6EDDEDBCCE3A8B23BAB18DBC3150
            67717D6FB4B25514EF51B63696D4C4E461A69E9E9193F88D7A4B5350D2168921
            20FD25F30BE47FC7CC90AEEB1ED3DCB8BA66334955B7F25592E776BD799A0689
            DABB6FE55AAB1F348AA6EAE115D1C060C2D7F6B25B4B79877C62BEA307A26B4D
            EB72B2358AE495FE16EE1FCF23F223AB79F907F147E377CADDB54BB47E4674AF
            5F76F6171B5F4395C30DE3B7E92BB2DB772B8CAFA6C9D0E576BEE28D60DC3B5F
            274F5B471B8A8C7D5534A42952C54B29B8BFE45BD7349B93777C80EFACED0D0D
            566E88E0B67EDFC85FFCA71F53B8A5CAE7F78B434A2D1D3A56C50639124FAE91
            220B02D72DDD5F488211F0815FF20FF2F427E5388CA6FF0070900D6EC141F3FE
            26FC8D57F675AB27FC2CEFE49EF0EB1F823D1BF1F76AE6EA70D8CF925DC95CDD
            831D2A156CEECCEA6C451EE6A6DBF5152194A51D4EF4CAE26AA48D6E64344A1B
            D01830F1FCC5BE26FCF5F959D9E68BAF32DB5B15D15B6A8B1F0ED7DBB2F60CB8
            36CC65DE904998DC79FC753E3434D5ED553BD3C092BCA9053C40A696924D4C59
            DC5ADBA93246C65278D0607CB3D2EDE76EDDB709156D6E512D0018D4C093E64D
            14FD80548C57CFA2C1FC897F9A8FF206FE593F097606D0CEFC815DB3F29BB071
            51EE7F92FBAE6F8D5F22733BA721BBAAEAA6928B682EE8DBBD57B9F1D51B3F67
            D03C34B414F459092864944B57A127A9947B95FCB6FE22FCE3F8A7D9D90A3ECD
            CBEDAAEE90DD186C80CF60A977E546E038CDC74D1ACB84CD617153D2C71D256C
            F203054BC5A44D030F212638EDEBDB8B6B85531A11203E8323E743FEAFCFADEC
            9B76E9B7C922DDDCA3DB32F00CC486F5155005456BEB8F4E987FE1401FCD7FF9
            137F32BF81BBE76AF5EF79A760FCB2EBA6C56E8F8D79787E3DF7E6D8DC9419D5
            CE63A2DCBB664DE7BC3AB76C62283696E7DB4D551D652D657A53354AD3542C4F
            3C10D8B6FF0037CEB1C46DCF989F163B3F1F18A7ADEC9A9C1E17370C54B1C315
            557EC1DEBB7C53E5269D155AA6BAA31BBAA0A790B12562A4887D2DEDFDBDC9B6
            BA8CF0009FDA0FF9BA45BFC08BBBEC9723E379154FFB57520FDBDD4FB00EACEB
            FE123FF25770F78FF2AEAAEB9DD398AACCE4BE37F6BEEEEB7C3D457E50E46B29
            B656671D8FDE1B731FE199DEB692831F5597AE86944874985022584640B02FE7
            19FF006425BD38B7FBFBFAD6FF00EB8DCF443DA4DBBFDCB8BF3FF01E8D3993FE
            48D7BFED3FEAE2F5429FF092AFFB7C67CE6FF1EA5EE4FF006DFE9F3699BFB65F
            E4D5D4388EBEF88945BEE1A489B72770EE4CBEE4CA649E9569EAE6C460AA27DB
            9B7F0E6A397A8C7E366A2ACA8849FD32D74D6FAFBB6E32192E597F0AE07F87AA
            F2E5AA5B6D70B81DF2F713F9D00FB0018FB4FAF49BFF00858EFC8AC8F65FF308
            F8F9F1432BBF5B09D3DD33D49B537267E8E8B1F0E7C6D4EC0EDDDD59297776F1
            AFC5637C197C857D3759D0605A9F1EF30768A326031FDE3990877CA5FE5FDFCC
            8FE4E76F6E8EC3DCB97D903113652BE1D97B6D3B3A78315B576B455727F08C5E
            3E862C5454F14C29511EA25D0259E72CEE6FF4516F7767044ABE1B16F334193F
            B7F6745BB9ECFBDDFDD4928BB8D6104E85D4E283CB012953C49F5F901D6C09F0
            EFF9F17FC2713E0F7C78EB9F8E5D01F25D3646C2D85B7F1D4461A5F8CBF28973
            1B8F3A68E9466F776EEC845D2F53519DDDDB82B6F3D6D54D34CED21D08DE28D1
            56CAFF0096C74AFCB5F8FDB237A75AFC91C9E1B39B6A92BF1194EB2AEA5DE557
            BBB258C5ABA7AAA4DC3B7B5D5471B50E0A90D0D25453443D0B3D4CE56FA8D925
            DCB6F33ABC0A56A322807E78FE7D1CECF6DB8DA41241B84CB2508D2416620532
            0D40C0A0A71E27E5D6B61FF0A6AF9D9FCA4FE7D374177EFC13ED8A9DE1F2BF6C
            EE2ACDB9D9597C175276BF553E67ADE96823C96DACCEE2CDF606C2D931667766
            DBDC112418B9E9A4AAAF8A96596390A450C0BEEBDFAEBAB71FD51FCF0EAB0D88
            A2A4C761B71526F5DF78BA0A28A3829E923DD9D619AC8D74690C455230F98352
            FA405B0702DF92A9E4326D62BC4103F61C7F2A745315B8839AE42A0059222FF9
            9143FB5813F9F5B2D7CADF90F91F959FF0947DD1DF39CCB55E7B726F8F86BD5F
            1EEDCDD7F90D7E5B786D7EC2D8FB3B76E4EB5E525E5ADAFDC3B7EA6695C93AE4
            72D7E7D8A3FCF17BABB2F626CBEA5EB6D9DBA2BF6DED6EC7937554EF48B112BD
            157E7A1C11C3A50E2EAB230B2D4AE1F5E41DE6A742AB3B05F26A550BEEBB6451
            BC9233A82540A74E7355DDC5B5A5BC704A5448C43530480062BE40D734E3C385
            7AADCFF8455FC58E88CE750FC93F9799FEBDC367BE40ED4EE51D39B2B7EE6A15
            C9566C9D88FD7FB5F72E4E9B68415424A7C06573F93DC33C75D5B02AD54D491A
            401D6232ACB531FCAEBB437AECEF9B1D314589CFE59717BD32F92D9FB9F14F5F
            52D8FCD6172B83C99482BE99DDA3985064E0A7AD8491749E9D083F504C3708D0
            DAC8748A8A53F68FF2741CE5BB9B81BB5BC5E3318DF50209A83452471F9807FD
            47ADA4FF009C5FC7BEB6F92FFCB3FE6375E767612932F8AC57476FDEC7DBD552
            52D34F91DB9BD7AD76E64B78ED7DC182AAA88A4971994A7AFC4F81E684C72494
            7533C05BC7348AD6B7FCFAB1548FD59D079D312FF10A6DFF00B93131CE235D7F
            695DB763AC9623215D7A04D8E4216FA4DC9FAFB2FDA8FEB483C8AFF808FF003F
            421E6E51FBBEDDA991301FB55ABFE01D6AFBFF000884DCF979BAB3F9806CA96A
            246DBF8AEC6E95DCD8EA233BB414B95CEE037F62B2D510D36A314335651EDDA2
            491942965A78EFC01ECFE742E3B687C31F805B673D1D2A54E3F64F50B7676E07
            829A0A6ABDC1B8F3B881B9AACD5B442333D4D456D7454492B92EB0451AFD1147
            B49297B8B96FE266A0FDB41D1DDB4516DBB7C69FE8714753F3A0AB1FB4E7AA76
            F9DD8BDDBFCEC7FE14CFB83E2AE6377EE3C4759E17E46663E2DE2B1D5D5AF226
            C3EA7F8B589CCA7787F73E1480454755BBB33B0F7666A91A40FF00EE473681C9
            8947BD457BBBE52F78F7FEF9C8EFAEC2EC1DC75959535B3D4E2B154595AEC7E0
            76D52B4C65A5C76DFC552CF152E3E96923D2AACABE57235BB3392C44515B430A
            05541F6F99EA34BCDDEFEF26695EE1D56B80A480BE94A7F878FCFAFA657C76F8
            D7D15F137A9F6B7487C76EB2DABD53D65B3F1D4D8EC46DBDAD8D868D26304090
            C994CD5759F23B8B70640C7E4ACC8D74B515B5731324D2BB927DBD64BE63FC8C
            CF74EE77A2373F6666F7675B67AA3173CF8BDD2D1E7EBE83F834F1D451D3E273
            59159B294147E68519E28E51196506C0937A8B4804AB32C7471E981FB3ABB6F5
            B8C9692D9CB3EB85F896CB507903C7CBE7D37D17C52F8DD8BEFD4F94D87E94EB
            CC1FC87FEE7E7760D676F6036E5160B7AE6F686E4ADC16472D84DCD94C425136
            EAA692B76D513C2D925AA9693C2440D189240FB3C7F26C1FF3831B2AD7BFF7D7
            B1B9FE87FBCF53FEB7E07B24DC7FDCB93F2FF00E879CB7FF00246B3FF6FF00F1
            F6EBE735FF000B2E661FCD4BE3E81C06F887D66A781C8FF4D3DC8FF91FEA947B
            D7DBA73E686EFF0087BD85F28EB3AFB038EC8EF0ECCC965F6E62B3B9790BD26D
            2931DB9F3754B998B1A2378F2D588F5A4C70CA561D48A5B5282AC6B25A8B98ED
            75351547EDA81FE6E82716F076ABBDE44716A9A494D09381A59B2479F1E18FB7
            AFA05FCD6F80DF1FBF983ECBEA3EB9F92D89CAEEBEB4EAEEE0DB1DD72EC2A3C8
            0C76137E67369E0B70E2B0DB777A4B142D91ABDA06A3709A9AAA4A69A99EB0D3
            A432486079639039D9F43F38BE50EFD4DE5B3A4EF0ECCDED4B554D5C9BB286BF
            3E130EF254FF00934F1E6DAA28F1586A58A63E90924514682C0051C5DBE8ADD3
            43840BE9C7FD93D2687FAC1B8CA2785E667070D5D2A3EC350A3EC1D09BBD77AF
            C4AF865D3D4907616E8F8FDF177A1F0547FDDFC6D1EEBCB75F74F757E3E91E17
            5180C650E4E6C06DA5FB88752AD1C085A5B901189B7BDB3F7FEDBECACFFC07DE
            DB5BB79B18DDA95BF1B77262F7CCAB34790C73EE94D91591646A5E7A71E1A92F
            5516B91E3BA99092A48B1F640A516E15A3AE80E08FB2B8EA4578E596C248A6D3
            E3342435386A2B43F957F975F350F8D3BFBE1FFF00D0559D39BEFE0CD7D356FC
            66DCFF0028E64D8D36D7C7D7EDFC09CA76275BE7705BC23DA38BC9D1505452EC
            4FEF96E1AE1450471454C319610AAC4514E8DCA8ED1C8D721634D7F51C832C71
            FD3EBF523FDB7B17AA16591870515FE607F97A86CB5283D71FC89FF275F53DF6
            757BBBE6EEF9ED3E84E99F8CFB63114FD6DD3DD5DB236BE1F70E0307541A4ECE
            DED86A78A5C96EEDD12D3D25047FC3EA7381F2106302C883212C959512544FF6
            E69504368B1CB24EC7548CC48F903E43FC15F4C0F3A9DDEEF12DCD9DA5844BE1
            DB471A8603F1B28193F2AE40F5EE6A9A69AF3F8FDFCB63A17A2BE5FF00CA8F9E
            3531D6F657CA5F94FB9A965CBF676F1A5A49B23D6FD6183DB7B6F696D6E9FEB7
            897CC303B6B1D84DA94495D54ADF79966A78567614F4D4D0436FFF00C82F6AE5
            29365FC94DED2C312E1770EE7EB6DAB41500C9E69329B3B13BBF2F9785D7518C
            450526F9A22A4004991B55C05B17EECC0BC29E6013FB7FE2BA11F27C445BDECF
            8D2CEABF3AA824FF00C7C53F3EB503FF0085C96631B5196FE59BB760AC825CDE
            3317F30B355D8D560D514D8CCED57C62C7626B6688EA0B157D4E06BA38588059
            E9DF49BAD8D580CBC5BC7F9A4D3D6FDCB67A8739F3EF1EF49515A454AD6E166E
            FD869B1903ACE590D1FF000B31451C67F6D2050800400032D54DABC3F3F0EBFF
            0018E83ECCCFCCFAD989FF001C0339C092807E40003D00A75B74A604FC55FE51
            2BB6734D4DD60DF1C3F970FF0003CBBE273997A8A4EBD6EA0F8CBF6190931DB9
            6AA57CF4F4FB51B6F398ABA491AB1D6012B319093EED8BF9F7C3936EB4F8F33C
            5428F878B7CEF486BB25F7051E9727360312F8AA25A414CCB32D7D2D3D6BB486
            54311A60A11FC84C657B4D3C594573A7FCBD0979BF5FD0DB51468F1726BE7A4D
            0529E79CD7141835C6A3DFF08699A956AFF99D538A88BEE64A4F8632C74E2E24
            921A69BE56254D400CA098E392AA204DCFF9C17D370A35E2E95EA9DC3DE3DB5D
            7BD45B5964FE37D81BAB11B720AA5A39ABA3C552D6D4AFF15CF56535332CD263
            36EE2927AEAA2A469A6A776B802FECE65904313CADC00FF8A1F99C7407B2B57B
            DBA82D63F89D80AD2B41E6698E02A78F975BD2F7EF766C2F8D7D1FDBBF20FB47
            212E2FAE7A4FADF79F696F5ACA6896A6B976E6C7DBF5FB8B29062E88C9136473
            3594B8F6868A950F92AAAA48E1405DD41B65FE78BD8B4197EFCEADEA1C34B48F
            8CEA1EB18E6AAA7A79BC8F89CFEFAAE5A99B115300D429DE3DA7B770B52973A9
            A3AB536B0524BB6A8E914B27F11A7E43CFF99FD9D09B9BEE03DD5ADB8A762127
            ED73C0FA50283F61EB5D9FF849FEC2EC1ABFE5F5DC7F2EFB6A0C54DD83F3D3E6
            3F797C8BA8CE50539A6A9CBE07EEF13B16A3EF60903CB4B0A7696D7DD953470F
            96545A4AC8DD4DE46F7493ECD7A07F5B40FBF7BF75EEBDEFDEFDD7BAF7BF7BF7
            5EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7B
            F7BF75EEBDEFFFD7F9FF00FBF75EEB7F8F7EF7EEBDD7BDFBDFBAF75EF7EF7EEB
            DD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF6F18CC4657375428B0F8CAECA
            5559D96971F4735655E88C5DA4F1D3A34C153EA4DAC3D996DDB46E9BD5C8B4DA
            76EB8BABCA13A224791E8389D2809A0FB3A4B797D61B7406EB70BC8ADED81035
            C8CA8B53C06A62057AF7B7D1D6FD8245FF00B91BB2DFF86FE53E9FD79A61ECF3
            FA81CF438F266EDFF6493FFD01D137F5BF94FF00E9A7DBFF00ECA22FFA0FAF7B
            E8F5CEFF005173B2775D80E6FB7F2BFF00114C49F7E3EDFF003D015FEA66ED4F
            F9E49FFE80EB639BF9509A7F59B6FF00FB288BFE83EBDEF682E85A4A9A1F8CBB
            1A96B29E7A2A8A6EAEAA8AA29AAA392296193F83D71F1CB0BDA48A41FEA58036
            F7DF4F6C2DEE2D3D9EE48B4BCB778AE9364B5564752AEA561505595B208F307A
            E1AFBB77105D7BE5CD9716D324B0BEFCA5594821878C990C3047CC75EF7AAD66
            3FE2ED94FF000C8D6FFEE4CBEFE7BB77FF0092B6E9FF003D127FC7DBAEF1D97F
            B8769FF3497FE3A3AF7BBD6FE521FCBECF6265B11F28FB83101B62EDEC8AD4F5
            56DAAE8D8A6EDDC18DA861FDECAEA7650926DFC057456A656245556C6C5878E1
            FDC0BEE379A41B78CE7F11FF0027F9FA90396B66AE8DCAE931C631F3FE33FF00
            3EFCF3E42BAA7FFC2953F9E7D0FF002F7EA6AEF899F1C371D3D4FCCBEE7DAF28
            C966B175514B37C7BEB5CDC269A5DDD5CD1099A93B0774D2CAD1E0299BC72D34
            0CF92664D1462A2FBB11F27FA1B7D7786F5F8BD47BA71B95EC8DB780153B836E
            D4C74F2E2F25055C32A66301493CB24906532988A2746C8D1E8D514538B86D32
            842930CAB12CC54F864E0FFABF9742F5BBB67B992CD6606E51412BE601FF0050
            A8F2A8F5EB492DC7FC9C7F9957C4BF84BD1DFCE231F0E476A529DDDB77B4A9B1
            9B724CCC3DE3D3182A8CDC993EB8EEFDDB4A94C051EDDDCD5EB47528E9512D55
            24391A67AF8A18DE4F1EB3FF00CCF7F97AD57C63DD73F6CF5662A69BA1B77E4B
            41A5858CCDD6FB92BA49641B72A15DDE73B7ABB4B363AA09611D8D3C8432C6D2
            9DD85E78CA2294FEA81FB47F9FD7FE2FA02730EC9F46E6F6D13FC558F701F809
            FF009F4F97A1C6053AFA107F214FE75FB13F9AFF00428DB7BDABB0BB6BE64F4F
            6071F1F756C4A4028E9F77E2A334D8CA5EE3D9745E0A78BFBBDB82BE458F2347
            083FC2324FE22AB4F3D1BCB627FC893B131193E9CED9EB0F2D1C59FDAFBE2977
            48A41520D75661371E2E9E8C571A636614D4991C53445C5D7548A0F247B45BA2
            159D643C0AFF0083A3BE539D64DBA480535C721AFD8C0107F6823F2EA88FFE16
            E1D2BBCAA315F037E48E331B90ADD8DB5F2DDB1D4DBAF268225C4EDEDCBB87FB
            9FBBF63415920BCE27DCD49B7F35A090515718C010CFCD547F34AF8CBBDFA43E
            4DEFFDEF5584C8CBD6DDB7B9721BCF696ED58A4A8C5CF91CEB7F13CF606AAB11
            3C34597C6E5A69F4D348448F4BE3954156E0C36F9D648123AFEA28A11F2F23FE
            AF3E83DCCBB7CD6F7D2DD843F4D29AD7880D4C83E86B523D470E069B377F257F
            E60FD35FCC1FE07F4A6F5EBDDD5B7EABB1BAD7AFB6475AF7B75DD157C6DB83AE
            BB0B6D6DDA4C3D44793C5C9A2B23C16E78F18D5F89AD0AD4B574EEC89219A0A8
            8E2ADEC662F279BC852623098FAFCBE53213C74B418CC6D24F5D90AEA994858E
            9E968E9526A8A999DBF4A22B31FC0F6B890A0B31A2F41D48DE5758E242CE7800
            2A4FE43AB689248E28DE595D238A3469249246091C71A02CEEEEC42A2228B927
            803DEC59FC8A37CD360727F21FA3770C4B84DDF1576DDDE54786C9335166EA17
            1A321B6F7552B632A523A889F6FD48A013020B23555980B724BBA26A30CCA6A8
            452BE5EA3F6D4FECE877CA52944BEB09174CC8E1A87072349C71ED2057FD30EB
            4BAFF85A8745EEFDF9F0B7E30F7E6DAC6566636A748F74E6F13BF6AE81A2929B
            0785ED8DBB418FC06E1AF62FE9C6CBB8F6E53E396550FF00E5392817E8FCA3FF
            009A76FAF9BDF1C3BCABB786C7EE3EDEC3746F61454159B5EA70F97AA5DAFB6B
            3D0D1434D97DA2ED4D07DB61E732D31AAA58A521EAA291DA32E639426EC12D66
            8F43C6BE28FDA47AFF0093AD7315CEED6170B35B5C30B370380042B0C104D315
            E22A7249A70E8DAFFC27EBFE1ADFE7EFF2F4E9878FE27FC31CCF7FF4B6D0C675
            B77E6D2CB746F53E7B7DD16E2DBBAF178FDF39A9770ED5A8DC797A0EC2C65343
            91FE25234B0C95D2D440256781C0AC0A2F9E5F38727594D8FC6FC8BEE3C8642B
            674A7A4A1A2CFD755D655D4CAFA61A7A6A5822926A89A47202AA296626C07B5E
            6CED00A98940E83A9BEEF7232A4776ECE7800AA49FB069EAF25BF9757F2F8505
            9BE0BFC3955505998FC67E960000092493B2B8007FB6F6BCED687E638ED0F8C3
            5BF2EB2DBF6B2A735BA30B99EBCC6F61E556A3358DC4D56EBDB716625930CEFF
            007F8192BA5A6A6F24753145330896EBE9B06D0DAF85742D80C29AD3EC34FB7C
            FA5932EEE2F7667DD5C9D52A9406951DCB5A80050F0E39E9FBE32E27E1A62F6E
            76343F0CB6E7C79C1ED9C66EEADDAFD8727C72DB3B0B05B664DFDB7F194F2566
            273957D798EA2C2E5770E068F291C732B3CD2D2348D0B9470E8360EFE71BFF00
            6425BD3FC37875AFD7FF000E7A2FF63ECA76EFF72A2FB0FF0080F42CE64FF923
            5EFF00B4FF00AB8BD6841FF0929FFB7C67CE6FC7FC624EE4E3FF002BE6D2FCFF
            0087BC5FCA03B2F17D89F0B36FED1A5AE11667ABF35B936565A0866846468A2C
            955CDB93139358BF71E382AA3CDC8B048EB67969A402FA1ADEDC232974E4F06C
            8FF57DBD6F97AE127DAAD82FC51F69FB47FB047490FF008572F53D7FC7BFE6BB
            F1BBE5FD5F59D2EF2EBAEC9EBCEADDD35D4DBA29C546C6EC5DF9D13BCA6C66EF
            EB4CC8324AEF4936C0A1DB8B918C42CAD47944B5C971EE913E587767F309F8B5
            DCBBABADF75F7FF75D26223CAE4AB36367AAB71559A1DD9B4A4AD91F1596C757
            2C7F6D54CB4B2A47531A1069AA018D954803D99DB43677112B889755323D0F41
            7DDAFF007CDB6F2489AE9BC02494345A15FB74F115A11E47E54EB756F87BD43F
            CA37E727C79EB8F929D03F11FE12EF2D83D8382A2AE0D41F1C3A4E5C86D7CF8A
            481B3BB2B745036CA5ABC1EEADAF5D2B535652542472A300E018E447605B64FC
            C6FE60DD95B9B19B3B6077877B6F0DD5999D20C760B6F6532594C8D4B1750CE2
            968E195D29A0D41A59582C51460B395504FB79ED6CA352F246A147AF48ADF78D
            FAEA4586DEE1DE53E4154FE67B700799381E7D0F9BABE09FF2D2D8DB7337BC77
            B7C3AF83BB43696DBC755667716E9DD3F1F7A1F01B7B038AA288CB5B95CD66F2
            BB4A931D8CC7D2C2A5A49E7952345172401ECDE7C13FF4E307F34FDA18BF91B9
            9CE66BB6F0B85DED8CDC936E3CCC39ECA5204EB1CD55E3E825AFA7A8A9A7F1C1
            45588CA88DA5035B824FB4B75E0FD01302D23247F87A35DA7EB873094DC64D57
            2B110720D052A0631E75FCFAAFDFE74349D3149FC837E5B0F8EF8AEBFC2F4956
            7446D5CAF5A51754E1709B7FAEFF00BAF99ECBD8F94A0ADDA389DB7474183A6C
            3E48561A98DA9A158A5F29905F55C982FE7E5FF02BE37FFD43F61FFD6CDB1EDA
            DA7E29FEC1FE5E94F38FFB8F63FE9DBFC03AAA6FF844B7FD906FCB3FFC5B93FF
            00BE6FADFDD557F2E63FF39BDF1C3FF12043FF00BA8CADFF00DBFB30BFCDA4DF
            60FF0008E83DCB9FF25AB2FF006DFF001C6EB683FE611FF641BF343FF155FBF3
            FF007D76E8F775DFCFA3FE64A7467FE252CC7FAFFF001E9D67FB6F657B57FB91
            27FA4FF28E853CDDFF0024D83FE6B8FF008EBF5A75FF00C21FBFE3DAFE629F8F
            F7F47C7DE3FA7F9076CFB3F7B5B1987F96BFCBDF09B736A6523869BB33A0A876
            A5064658A458A8B7062F091E0678EA612C922C543B9B0EF149C8F4A1B5FF0028
            DB55BDD558772BD7F61AF47AA63BFB0EC7FD3962A57D352D3F979F5517DA1D97
            4DFCA07FE1541D9BDE3DDF4F919BAF283E60F6A76D6E3CAE3E92595BFD107CCE
            C0EE2DCCDB8B1C9252B3E5E3EBFC4F76796A60A2579A5AAC4D453A9F2821B4B8
            EC9EB8DEBD47BD77075E7616DEC8ED7DDBB6ABA4A0CA62725018668DD0FED54C
            0FEA8EAE86B62B4B04F133C3344CAE8CCA41F6288E449503A3554F5135D5ACD6
            73BDBDC215914FEDF98F507C8F5F51BD87BF7657696CBDB1D8DD71BAB03BE361
            EF5C2D06E3DA5BBF6BE529335B7B7160B290254D06531394A1966A5ACA3AA85C
            156463FD0D8823DB163B6DEE1CC63B2F96C4E073393C56DE821A8CF64E831B59
            578FC2C152ED1D34D95AD821929F1F1544A8C2332B2072085B907DECB2A900B0
            04F0F9FD9D51209A549248E2668D077100903ED3E5D2A5E686378A2796349276
            658237755799910C8EB12121A4648D4B102F6517FA7BDBF3F9367FD90C6CAFF1
            DEBD8D6B7FE1CD53FF0013EC3BB8FF00B972FE5FE01D49BCB7FF00246B3FF6FF
            00F1F6EBE637FF000B2FFF00B7AA7C7BFF00C544EB33FF00B1A3B9BEBFEDBDD4
            EFF2E9F863B33E4DFC96EF0DFBDA98F8F3BD75D51BDF2AC36B4B3491D36E6DD9
            97DC1959F194B988E22924D82C752D0C934D0EA55A890C71BEA8CC8A575DDCBC
            30411C668ECA33F2A797447B4ED50DE6E7B95DDCA868A39D8053C0B6A273F202
            98F3273814EB6E0FF8514FF356DF1FCAD3E1161B70F49B5052FC89EFCDD52F59
            753E7F2D8C872F8ED8B0D1619F2DBC3B03F865652D6E2B2996DBB8F7A78F1F4B
            591BD2BD5D5A492A4D1C2D04A673F9847F33BDF7F1DFB1F707C62F8DDB4F6E6C
            41B031D86C6E7378D4E22827FB5AACCE0687394F8ED93B72154C2E3A8F1B8CCA
            D30FB9A88E5679FC8AB02246B248CD9D8ACF189E662412703E46993FEAFB7CBA
            55BDF30CB6370F636912F8AA0559B80A8A80ABC3008C9C711A71535AFF00C99F
            F91974F7CB7E8AEA5FE653FCD037BEF9F9D5DF7F2370B87EDEDA580ED9DE9BAF
            39B0761ED2C9F92AB69D065F135794126F0CEC946E2A2A20AA7386A45956961A
            4711B4D2D93F596EBDC7BEFF0097461B796EFCD56EE2DD1B9FE32E57359ECE64
            9A36ADC9E4F21B332351555952628A040F24AE7808A00B01ED195D176C910A51
            C81F657E7F2E8436B23CDB7DB4B2B55DA0524FA92A093418E3D532770757F5AF
            4E7FC2BEBA7FAFBA93AFB667586C3DBFF24BE3C9C1EC9EBFDBB8DDA9B5B13FC4
            BABB6CE4B23263B6FE120A4C5D01AFC8574D3C9E244432BB12A0B8F7A494258A
            4C8A19CBC0CA2C7F4B46E9330B1FA8F1447E9EC5D116D32AAA5752D3F610C7FC
            07A86D82F692781FF08A0FE67AFA65FB87ED9EADD7BDED7BFCB03218EF8F1FCB
            2B77777E4D7CB45515FDCFDC751044E659AA8ED1A5FEE6C1411C7208E38EA2B6
            6EBB58A34D5A0BC818B02CD60F5FD66BDF0871ED51F9E7FCBD495CBFE159EC42
            E5ABA7F5246FF6A48C7FB541D7CEEFFE1423D4F1FF00301FF85247C08F8558CA
            7CD6E8C14DD65F1C3AE7B576DD365C62530FB4B2BDBBDADDBDDD59FC3CB3E4A8
            22A6ACA1E82C92642A26A6923AFA85C72450ABCB1C2AFACCF496F9A3EBFEF1EA
            2ECACFB54D4506C8ED6D85BE3352012555654526DADDF8ACFE45C02C65A8A996
            1A3736BEA763F5B9BFB3C990BC32C6A325481F98A7400B29962BEB4B8998E959
            5598F1340C093EA4F5F404ED8D8EBD9DD59D97D6CF58D8F4EC2EBFDE5B1DEBD2
            C5A857766DDC9605AB1418E505A9857EB1756175FA1FA7BDACFF009C1746EEEE
            F1F8A54392EBBC364B766E0EB5DFD83DF4709B7A8AB73595CCED9ABC56676DE6
            461F1B8D49E6AE968DB3B4D5EEC88FA28E92661C5FD906DF2A4571573456522B
            C29C0FF929F9F52373259CD79B695854B488E1B4815278A903ECD55FCA9D7CD3
            BFE1223F2B70FF0011BF98DF7D7C50EFACC61FA907C8BEBDFEE152506FDA73B7
            32F1FC90E90DE73BED6EB7AEADC9B5253EDECA57EDDDC7BC299A96B3C72D6666
            9E8A863BD5CB0C32930FE567F122B7E36EDBEC0F9BDF267075DB069F6AECADCA
            FB2303BA315351EE4C16DAA3A39EA3786FBAAC1D6411E571791CAE3A924C6E26
            9D923AAABA5A8A9611345554AF229BFB91394B680EAA9F2F33E43FD5FE4E8AF9
            776B6B08E7DCEFD0A305340C32AA32CC47104D31E7407F8BAB89FF0085187F30
            A4F9CFBFBA5BF911FF002FDDDB86ED1EDEF919DDBB2F6F7C9CDE1B46BD7726C8
            D838EDB79EA6CC61FABF7164B6FE0B73492A6DADC38BFEF86F9ABC7CD1CDB531
            7B47ED6A567FBAC8D3D1511F7E770E7FBFBB97B1FB8F728316537FEE8C866C50
            99239970F8A2528F6EEDF8AA23829FEE29F6E6DFA5A5A18A46412491D386725D
            9893686210C4910F21FCFCFF0069E81D7D74F7D777174FC5DAB4F41C14600E0A
            00AF9D2A7ADBE3E33F40EC7F8ABF1E7A4BE35F5A8AD6D87D15D5FB27AB36BD56
            53EC8E67298BD9580A1C1479CCF4B8EA4C7D0D4EE1CF3D1B56E4268A08527AD9
            E59022EAB0083DBBD23E870F7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFB
            AF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BD
            FF00FFD0F9FF00FBF75EEB7F8F7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBD
            FBAF75EF7EF7EEBDD7BDFBDFBAF75EF673BE0DF6F6C3E95EEA8F78F61D7CD8FC
            02EDECA63FCF0E364C9BFDCD488D61029A18E59390BFAADC7BCA4FBA57B8DC9F
            ED9FB9577BEF3AEE66D36A936E9220FE1BC8048CC856A23567150A72AA7E7D63
            97DE8BDBCE6BF737DB19396B93AD526DDCDEC52696944434A6AAF73103CC609E
            BDEEE18FF312F8A208D3BB321C25CFFBF42BFEA58DD7FE0181716F7D2EFF0083
            1FEEED9D5CF0DC7FE512F3FEB475CE6FF80E3DFECD760838FF00CA6C5FF5B3AF
            7BEBFE1C4FE287FCF5590FFD03EBBFC7FE98FDDBFE0C4FBBC7FD3747FEC96F3F
            EB575EFF0080DFDFFF00FA3141FF0065B17FD6CEBDEE364FF986FC59A8C5E5E8
            E0DE19612D56232D494D19DB1958D0CD558EA88208CDA9046019241C9E07B497
            9F7C5FBBE4F673C4BCF0C5990E3E92F2A48AE330609A505683392067A5165F73
            AF7E61BFDBAE26E5DB6F0D2E22663F550934591589F8EBC07975EF74ADF18707
            D01BA7BDF1527C91DF136C9E9EC754E4B706727871996C9546E37A19FEE71DB5
            1170949595B430E6E5369A758DB4428C8A55DD5D7877BCCEF35D5FDC5A2EA324
            CEC3EC2C4D73F2FF0057975DABD82DECB5DB26E72848638D6A0FE261A469FB3C
            CFA814F3AF45F7E53E7BE45EDCE81ECAC9FC4BD87B3BB23E451C17D8754EDAEC
            2DCD1ED2D8A9B9B29554F8E87706EDCB3A99A5C0ED482AA4C9D4514063A8C8A5
            27DAC5244F30952FCBE56FF369E83D89D1A7657C40DC1066F7BE43171ED3DB53
            62F6CE676EE0BACB054F44B451E52969F3389C5C12D650D22AC58FA681192290
            077B2C611C376FB7CCF2567521389CE4FCBFD9E877B8F31D95BDAB0B0955EE08
            A2800D17E66A00A0F21FE4EB4C9FE5BBFF000989F947BB3E76EE7F9A7FCE5371
            EC1EDE7A2DDD376945B1E8B782766277776AE4F213E460ACEC77930F8BC55175
            EED3A80928C1A45F6B5C520A330AE3A39206D6776EEFEDE7B577B63BB2301B93
            2F8DDF589CE2EE6A2DD1056CE33099C5A96AB7C8BD63399A79E7A866336B2C25
            5760E0827D9E3223218D94682294F974008EE678AE05DA4A7EA036AD5E75F3AF
            AD7CFD471EB79FCF6DDDBFBAB6FE6769EE6C1E2370ED6DC588AFDBF9FDB99BC7
            52653059BC16568E5C7E4F0B96C4D6C33D0E431591A09DE09E9E58DE2962728C
            A5491EF681EA7FE6A7F11BBE3E3EC9B43E5B6471BB637466F0D51B57B1B68D56
            D6DD198DBDB9A278044F9DC2CF83C4E456860C8584E919923A8A0A91FB6C7447
            212192C6E6294981495AD41A8A8FF57F3EA43B5E60DB2F2D00BD9152465A3A10
            687D6983507EDA8E1F3EB430EF2FF84CFF00F300F85BFCC4703F2DBF92CEFDEB
            FDB3B0F1B9C977DED1DBBD99D8553B7F21D6D555F55226E3E9BCC43578EC87FA
            45EA5CC504D2534495133544B8C98D2D6179A15AB9E8F709DDD8AF84DF2B725B
            F3E24763AF64F5B53CC1689B294197C5D36E6D9994963AAACD93BAA9323478FA
            A96AF1CD108D6B23894F9638EA1023DD14D0C4D776E12E534C9FE5F51F6FA741
            317916CDB9B4BB64C25B423233907F093EA3C9BECAF98EB700ED6F8C5B7FF987
            7C236E82F9F5D2F82DBF92ED6D8B884ED6EBFDABBBA9F74D3F5CF65514693A6E
            2EAEEC2828E290D76D7DC308ADC2E45A9D25F1688EAA06579E07D84BAD7F9B67
            C24EE6DA1F67DA5937EB6AFAD862A5CE6CCEC5DB557B8F0D5124CAB1CEB4993C
            3E333389C9E2FC921024A98E964D0353C49C80512585D467B5750F507FD47A19
            DB730ED57280B5C08D8F157C7F3C823F3FB40EB467EC6FF84B1FF36FF839DD09
            D95FCB23E4DD26F4C7AD64DFC0F73EDDECEABF8F1DB189C4D3932D0E3B78D057
            65A9F686E18BD4C8CB4F5F353CCCCCCD4F08202BDC9F3E3F965F45D364EAF626
            E7EB7A6AF8E36964C7F5275C547DF652429A8434F5F86DBB41889647E013255A
            203FA88B7BA8B4BC969AA36FCFFD9E9D6DE366B5560B77101E899AFF00BC83D3
            F653F934FF00C2A57E6AD4607627CB0F9579BDA1D5F24B1CD9693B07E4FA64F0
            28B13B12D92D93D315D91ACCDCEE0D9524007E44886D6D64FF00D9A4DCDB17E5
            B6EEF93DD37555D82ADC8F66EEFDE387A1CC2A7F97EDEDCF9AAEAC9F6E6E6A3A
            39CD354D257636AFC351123B2ABFAD1C3A2383CFA657B54B797C940FCC798EA3
            F6DD5E1DDE7DCAD2A0348C687CD49C8603D7F91CF103ADF537A7C65EB6EE7F8B
            557F14BBF76EE23B23AE775752627AAFB0B0F2C7554B8FCF51D26DFA1C4D557E
            364F39C9E22B20AEA25ACC7D4C730ABA1A98E29A391658D5C6C8BD41FCDF7E1D
            F6D6CB58FB7B212F54EE27A48E9F70ED2DDDB7F27B9B6F56CEF15AA5B0D94C2E
            2B2F4B92C5BB83A56AE1A69C03668CF0C4964DBEE636A2AEA5F51FE6F23FCBA1
            CDA731ED77318679FC293CD5BFC84608FD87D40EB414EF9FF84A37F338F87FDE
            FF00E937F9597C8A5DD5B68E56A25DA19C4ED27E85EEFD9586151056D1E1B75E
            4E2A8C46D5DD30D34AA237A9A2A8852B8C66492860D7E2579A7FE609FCB0FA8B
            1F90CEEC1CFEC1A4C82452CE31DD6FD4F92C6677292842C208248F6AE16904D3
            1E019EA624B9F5301EF5F47792101A36FCCFFB3D3A779D9A04665BB8E9E8A0D4
            FE4074AACEFF0026DFF854FF00CBB9B1FD5BF28FE5DE576DF5664180CEE53777
            CA6198DB5153C736A0990DA9D473D4657714AF1ADB44B4E626B8B94376F744FF
            0033BE75EDEF967F247A97B0B1FB4721B2BAFF00AB72984A3C7C996A882B771E
            53151EE8C7E732B96CB51D019E8682751032C54D04D52022DCC8CCE4035B7B36
            B782652C0C8E3CB87034E3FEC7411DC77B86FF0071DBA558CA5B4320353C48D4
            A49205694A6327FC836FFF00E509FCB3E87F9567C33C77C5EA6ED3C8F7067ABB
            776E4EC6DDFBCAB70D4BB7716FBB775E3B0D4390C6EDAC4D3BD4D653EDDA04C2
            44227ACA8A9AC9DD9E47640C90C5639FCCB3E7C7C56EFAF8979FEB7EA9ECAFEF
            46F4CBEE5D935D4D864DB5BA71AD1D2E23314D91AF9A7ABCB61A8681560A7888
            B2CAC59F8008E7DA2B1B5B88EE51E48E8801F4F4A7475BF6EDB75CED97304174
            AF2B15A015F2752788F41D51CFF214FE499F383F977FF310F939F23FE45E2FAB
            693AC7B47AFBB136FED4AED95D8116E8CB55E5B73F6BE0B74E363ABC4FF0DA3A
            BA183F82629E57690D9247080924814E9F0A7E64EF9F865DA2DBCB6ED3FF0078
            368EE2829313D87B227A97A7A4DC987A699E5A4AAA5945D28B70E11EA267A1A9
            64709E696265D12BFB33BAB65BA8F493471C0FFABC8F415D9F767DAAE0B85D50
            3D03AFAD3811F319A791048C56A3617FE64DFCB87E3E7F340F8D5B87E3977EE3
            AA6962966FE3BD77D8F818288EF6EAADF34D049163F75ED6A9AD865864464730
            57D0CBFE4D91A37689F4B88A58B651C6FF0033CFE5E1DCDB369BFD22EEAC4E3A
            1AB88FDFEC7ED4EBCCA662A2865750B3433474783DC981AA5238D705448197EB
            6FA0246B1BB8DB1193F307A1F47BEED171154DDA804655C107EC208A1FC891F3
            EB465C1FFC273BFE1411FCBFBB433ABFCBEFE43E22B769652D28DEDD53DF5274
            DD367608A6945147BCFADF7BD7D0D04B97A5A765240193A7525809A4BEA2D19E
            FE683FCBC7A436BCF37576471DB82A7495A6DA5D4FD7753809EAA448F4C42A2A
            72787DAF86A5A71A402ED3332AF211B81EFCB63772377211F327FD47AACDBFED
            16D1D52E5580E0A82A7FC83F691D09117FC27B3FE141BF3EB7453E07F988FCCD
            AADA7D5F453517DFCDBE7BDB2BDD31D650CB905A9C8AEDBEB2D8592876ACD95A
            7887EDB57D4E3E26B001D45AD4ADF1E3E65EC3AFFE65537CB4ED88D3AD766EE6
            ABDDF535F040B92DC6B824AFD8153B570D0CAD8FC7B57D73CD2C50799E3A7003
            C8C42851ECCE6B575B116F1F7383F679D4F415B1DDADE4DFE5DC6E3F4A175233
            9A51428AD079D3D3ADB4BE6BFF002F9DF3BD7F934EFBFE5C7F1DB3349BA77AE3
            FE3AF5974875D67BB1B2349B7A0CF1EBCC9EC75193DC95F8DA09287195190C56
            D996422283C4B332A0B2FABD897FCDEBE56F447C99AAE92FF427BD9779A6D4A5
            DE4D9F923C267B10940F959F0AB41139CEE3318F3493263E46FDA0EAAB6B904D
            BDD36DB79A132995295A74F733EE3657B15A25ACE1D95989A571503D69D143FF
            0084D67F2CAF947FCAEBE307C83EA2F9558CD938EDD9BF3E422F606D76D8BBBE
            937862ABF6BFFA31D8BB7C564B554D4B46F4552B97C554C0D0CD1ACA4C25C031
            B23BD7D7C2FEC7DA5D45F297A53B237E6424C4ED0DA5BC21C9E7B25152D4573D
            1D0FD857D399C525245354CE125A85B84566B7207B5B771BC96F2A20AB11FE5E
            89764B886D774B49EE1F4C4A5AA7D2AAC070F99EAEE3E5A75AEE6EE6F8B7F237
            A8B65FF0EFEF8768746F6A75FED6FE2F54D438AFEF0EEFD919BC061C64AB521A
            87A4A1390AF8FCB208DF425CE936B7BB47FE6E5F327E3AFC95EB3EA6DB5D2DBF
            C6F3CB6DEDF395CEE6618F03B8B13150E3A5C0D463A1779B3B89C6ACD2CD5328
            B2C5AECA096B7D3D97EDD6D3C32BBC8945D34F2F51D08799772B1BCB2861B6B9
            57904A0902BC02B0F4F98EB5E6FF0084CE7F293F983FCACF0FF2FA87E58E3BAF
            A827EE4CD750D66C8FEE26F58378A5453ED0C76F819C6AC34F494A31B1D3D46E
            4823895C6A90AB9034804960FE5EFF00CC9771FC3B9AB3626F1C357EF8E93CFE
            4DF2B5388A09E14DC5B3F2F3C51C35599DAFF7B2454759057253C62AA8269618
            E46412C7246FAC4AA2F2C45C77A1A4A07E47EDE8B764DFCEDC3E9AE54B5A1351
            4E2A7E55E20F98A8A648CD413A1FCE8FF918F417F37DD8DB772D98CEC9D3FF00
            26BACB115988EAFEF0C5E2A3CB2CD80A8A8A9C91EBDEC5C279A925DCBB19B315
            52D55378E68AB713573CD352B959EAA9EA6FB25F9F5FCB53BAB194553BE37DF5
            9E55E2A38EB5317DA7B0AB1EBB1456D2B529FE3DB6EAA8BEEE293FB14D34A198
            7A4B707D947D25DC671130FB3FD8E86ABBBED17099BD88AF1A31A7F26A75A957
            5C7F245FF853DFC11ACDC7D75F0F3BB72B49D63FC5A75C6D4752FCA3DBDB7762
            E645444634CE52EC0EC5AFC25460E693833134104AADC8D4003EC9CFCE6FE607
            F0AF37F163B0FA33A33354D9ECC6F6C3D2E1F118CD91B26BF6DEDBC298F29435
            D255D7CF93C4E068E18522A62A169D25918B7000B90A6D6CEE44F1C9225141A9
            24F459BB6F7B61B0BAB786E03C8E854050699F3AD00007FC5756F7FC9BBF94AF
            F398EB3FE609B7FE737F336F9051EF1A2D9DB13B1367516CDDCFDE19DEE1DD79
            3AADE7B7A3C1D1546168F14D53B136C62289D44D2E9A8133F8C0F13336B467FE
            597F3DBE2AF437C53DB5D6BDAFD9ABB4B78E2F75EF3AEABC5CDB6B75E480A4CB
            E6A5AFA0A98EAF0D85C8D2BC72D3CA2E35EA560411EED7D6B7125C3BC7192840
            F4F4E9AD8B76DBADB6BB6827BB54954B541AF9B311E5E87A47FF00C28AFF0091
            5FCF4FE659F38FAB7E427C60C4753653AFF677C77D9FD71955DEBD8B16D1DC0D
            B9F05D91D89B9B214F498EA9C5CF04B492627745318A63304773223580B9231F
            007E7C6D8F8B9DFF00DAB2EF28ABEAFA63B8F725655E4F29414B2CF90DB35906
            67275383DCCB8C48CD55751B51645E1AB810199636578D5990A3A9BBB379A188
            A7F6A8B4A7AFCBA2BDAB7C86CEFEF96663F4734858353E1353434E34208AF98C
            63ABA6FE7ABFCA687F369F8734DD49B577461764F79755EE51D8BD29B9F71C15
            12EDAA8DC0B8AA8C5667676E5A9A386A7218BC0EF0C74AB1BD6D3C33CB495304
            1298A58D5E36B37EFDF903FC9CBB4F712F70F6454EDBECDDF387A38008B07B63
            B021CC6E84A0887F0FA0CBE3C50E03099F78A38D618CE4E4D0B1858D9C460008
            628B7141E1C61954FCC7FA87E5D1FDD5E72DCCC2E2E5E192451E849FB28067F3
            A8EA86FF009777C2DFF855A7C4CEA5C37C3ED9FBD3E2FF0056745E323C9D06D4
            EC2EE1DCDB3FB972BD3D8CAE350D343D7F4FB6A7CE6725A18EB27355438DAEA0
            ACA1A790B00B0AB3211ABACFF99DFC0BEC5E9F9B15B9373E3FA8F0FF00C0F23B
            5B23D55B8F0D94A6A8A1DB6229F13063B16BB5B19558CACA2ABC3E9F1C743233
            C2AFA34A95BFB6DEC6E91E9A0B1F51FEAFF0F4A2DF7DDA67875FD4AA0A655A8A
            47CA9C0E3869AF44C3BFFF00E13A7FCED3A4FF0098C6D7F983F193B6369FCBED
            F98DDE5B5FB768BE4A76A6EFDA1B27700EC8A68C0CC43BE7AF7766E09A497174
            152644A68E866C8412637C71AF8DEF02EBB5F3B3B6FE3A76776A6D88FE2F6C28
            7647596C1D9B47B3A9047858B04BB97214997CA57CDB816863925AE962AA82B6
            38CCF5A45654682F28D4DC9DD847716EBAA6762E5B5771AD3E5E741F2E1F9600
            1B7CBBB1BA9618F6F4A411A69C0D20E6B81C7F32013D6F07FCBEBAAFE637537C
            7D4C5FCEFEFADBFF00213E476E9DF1BAB7DEEADCBB3B0716DFD8FB3E8371B509
            C4759EC8A28F19856976C6CF86919609A4A481E479DEE1800EC49678A00166A7
            72A8E49F0C9C4B0C9FEA09B812C5F5D322FF005E6C78F6673A4429242F83C54F
            C4A7D3FA43D187952B438E88236735575C8F31C0FCFE47D41FCAA3A3C1EF630F
            9B7BF701F137F968749FC3B8A5A3C776E7646C4D8FFDEBDAB4B54464F6D62CE4
            E0DFDD979FAB144648A3A7CCF6024D89884E5172095158D0EB34D3680DDAA1B8
            BD92E38C40920FF203F219FCBECEA42DDE64DB363B7DB4516E5E355207970323
            7D8C6A3CABA8D2B43D6953FCB0BE36EE9F9E9FF0A2EFE605FCDD329B6ABF07F1
            F7E37F68764741F456EFA4AF5187ED8ED7D87D6B8CF883FC5F053FF0F9E9B73E
            CDA4E9BDBF97CB571866A76A4C9E731203CFA2748F5BFF00677D003ADD5BDDEE
            FC3FFE73F96EA0EB8C4757F7EEC6CEF64526D0C54188DA3BE76AE431B4FBA24C
            2E39296971182DD18BCB7DA50659F1B428D126512AA2A87861892786798CB54C
            5173B6788E5E0602A720F0FCA9FE0FF8AE867B67357810AC1B846EE54503AD09
            23C83024548FE2AD4E2A2B563A92FF00352FF849EF41FCF5F90D9FF939D03DE4
            FF0012F7F76765F2FB93BC76CC9D643B3BAFB7F6F5CC4FF7D92EC4C1E2A9B7CE
            C0AFD97BBF72641E5A8CF059EBA8B2D5720AC48A8EB1AAE6AD2DBF3D7F99DEFB
            F97F409D6FB530751D69D294B918B2357B7DB22B5DB8F7DD6D0CD1CD89ABDE75
            D4D1C549163B173C42A29F154DE4A78EAED34D2D5490D2BD3BF6962B6E7C473A
            A5FE43ECFF003F48379E6093725FA7810A5A5735F89A9915A6001E809CE6A714
            3BBFC993FE13EDF1B7F944A66BB222DE593F90DF29F77612AF6CE7BBB7716DAA
            4D9F85DB1B56AB2B35749B63AAB604395DCB2ED1A6C9524545165ABAB32D94C8
            64A5A32D149454B33D02D5ADF8D3F8BDFF00DE2DECC6B8A741BEAFF7DF5EF5D7
            BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFD
            EFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFF00FFD1F9FF00FBF75E
            EB7F8F7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BD
            FBDFBAF75EF7D836F7EEBC0D3AF7BED9AFEFDD6C9EBDEF8FBF75AEBDEF202392
            C4DEFC7E5BFD7D5F4E2DEED5C135EEEBDF2A75EF7C38E7FD7E3FD6E7DD7AF75E
            F7EFF7C7FD87D3DFBAF75EF7E1FEFBFDF5FDFBADF5EF7EFF005BFDBFF5FCF22E
            47BF75EF4A75EF7E039FA7D3F078FF005BFD87BF75EA7CBAF7BF736B7F87FBC5
            C7FC4FBF75EEBDEFBB7D783607936FA01FD473FEF7EF7434AD31D7BAF7BEB4B7
            FA93FED8FBF50FA75AEBDEFC7FD8DFF37FEBEF5D7BFC3D7BDF609B5BFDB1FE96
            E7F1CFE3DFBADF5EF7D7FBD1E3E96FE87F1F4F7EEBDD7BDF64DFFA7D00FCFF00
            BEFAFBF75EEBDEF8FBF75AEBDEFBFF0089F7EEB7D7BDF8123FA7F81B73FEC3FC
            7DFBAF75EF7EE4F36FF5EDFEF8FE3DFBAF71EBDEFDC9FF007DFEB9F7EEB5D7BD
            FAC45BFC7FDE45FF00E35EFDD6FD3AF7BEF93F8E7E9F4FEA3F3F8FF5BDFBAF71
            EBDEF8FBF75AEBDEFBE2D6B1FEBF51FF0014E3DFBADF5EF7EE6E2C3903F1FEB7
            D7FDB7BF75EFB3AF7BF5C0E45FFDB8FF008A7BF75EEBDEFDF8FA7F85F9FF0091
            7BF75EEBDEFC2E7F3F5FF7C4FBF75EEBDEFB3FD7EA3E9FD381F8E7FE37EF7434
            AD31D7BAF7BEAFFEF77BFE7FDBFBD75AEBDEF9336A22FF00816FE807F4000FE9
            EF6493C4F5BC75EF6F9B97746E5DE597A8DC1BBF7167775E7EAE3A586AF37B93
            2F90CE65AA22A1A486868629F2793A8ABAC9E3A3A2A78E18959CAC7146A8A028
            005151506945017E58E9C9669677324F2B3C87CD89271F33D40C6E2F1986A34C
            7E1F1D4189A08E5AA9E3A1C6D1D3D0D1A4F5D553D7D6CC94D4B1C50ACB595D53
            24D2B05BC92C8CED76624B0716FF001FF78B7BB629F3E9AFF0753FDF62D7E7E9
            EF6295CF0EBDF675EF7EE2DFE3FEF5EF5D7BAF7BEBDFBAF75EF7EF7EEBDD7BDF
            BDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBD
            D7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7FFFD2F9FF00FBF75EEB7F8F7E
            F7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF7
            5EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBD
            FBAF75EF7D836FF88FF5FF00AFBF75BAF5EF7EB9FF008D7E39FAF1FE3EFDD7AB
            D7BDFAFF00E1FEBFF8FF005FF6FEFDD7ABD7BDF771FD3FDE7DFBAF57E5D7BDF2
            0E07D56FFEC4FF00B0FEB7B7BD820711D7AA7AF7BE258B581B9FC7F8FF00BD7F
            4F7E249E3D6B1E9D7BDF44DEFF005FF6FF00EF7EF5D6C9EBDEFB0C00B15BFE7F
            511CFF005B7BD8A798EBD5EBDEFA2C48B5F8FE9EFD534A7975AE26BE7D7BDF5E
            F5D7BAF7BE45BF3F9FF607FDEC7BF75B27AF7BEAE41BFE7FDF7FB6F7EEBD5F3E
            BDEFDA8DADF8FF0061FEF1C71EF753C3CBAD7CFAF7BE5ACE9D3616BDFF00DE2D
            EFD5C53ADD7AF7BF091C7D18FF00BEFE9FD3DF958AF0EB473D7BDF1BFF00AFFE
            DFFE35FD7DEBADF5EF7EBF37FAFF00AFCFBF75AEBDEFAF7EEBDD7BDFAE7FAFBF
            75EA9F5EBDEF96A37BF1F5BFD38BFF005F7BAE6BD6EBE5D7BDF1BFE7DEBAD57A
            F7BEEFC01FD0DC7FBEFAFBF75BAF5EF7D7BF75AEBDEFDEFDD7BAF7BF7BF75EEB
            DEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF
            75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7
            BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFDEFDD7BAF7BF7BF75EEBDEFF00FF
            D3F9FF00FBF75EEB7F8F7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75
            EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDF
            BAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7B
            DFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EE
            BDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7
            EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF
            75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFB
            DFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD
            7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7
            EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFF00FFD4F9
            FF00FBF75EEB7F8F7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7E
            F7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF7
            5EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBD
            FBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7
            BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7E
            EBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF
            7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBA
            F75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDF
            BDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBD
            D7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFF00FFD5F9FF00
            FBF75EEB7F8F7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EE
            BDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7
            EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF
            75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFB
            DFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD
            7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7
            EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75E
            F7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFB
            AF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BD
            FBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFF00FFD6F9FF00FBF7
            5EEB7F8F7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7
            BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7E
            EBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF
            7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBA
            F75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDF
            BDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBD
            D7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF
            7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75
            EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDF
            BAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFF00FFD7F9FF00FBF75EEB
            7F8F7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFB
            DFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD
            7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7
            EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75E
            F7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFB
            AF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BD
            FBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEB
            DD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7E
            F7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF7
            5EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFF00FFD0F9FF00FBF75EEB7F8F
            7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBA
            F75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDF
            BDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBD
            D7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF
            7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75
            EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDF
            BAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7B
            DFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EE
            BDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7
            EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFF00FFD1F9FF00FBF75EEB7F8F7EF7
            EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75E
            F7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFB
            AF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BD
            FBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEB
            DD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7E
            F7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF7
            5EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBD
            FBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7
            BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7E
            EBDD7BDFBDFBAF75EF7EF7EEBDD7BDFF00FFD2F9FF00FBF75EEB7F8F7EF7EEBD
            D7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF
            7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75
            EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDF
            BAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7B
            DFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EE
            BDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7
            EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF
            75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFB
            DFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD7BDFBDFBAF75EF7EF7EEBDD
            7BDFBDFBAF75EF7EF7EEBDD7BDFF00FFD9}
          HightQuality = True
          Transparent = False
          TransparentColor = clWhite
        end
        object Memo1: TfrxMemoView
          Left = -1.000000000000000000
          Top = 110.340445240000000000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'FANTASIA:')
          ParentFont = False
        end
        object mmClienteFantasia: TfrxMemoView
          Left = 77.857142860000000000
          Top = 110.102350000000000000
          Width = 455.800505410000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
        end
      end
    end
  end
end
