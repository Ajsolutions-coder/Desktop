object DMCupomFiscal: TDMCupomFiscal
  OldCreateOrder = False
  Height = 557
  Width = 1047
  object fdtrnsCupomFiscal: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 64
    Top = 40
  end
  object fdqryTB_CUPOM_FISCAL: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCupomFiscal
    SQL.Strings = (
      'select '
      '    tb_cupom_fiscal.cfi_empresa,'
      '    tb_cupom_fiscal.cfi_id,'
      '    tb_cupom_fiscal.cfi_nrcupom,'
      '    tb_cupom_fiscal.cfi_situacao,'
      '    tb_cupom_fiscal.cfi_ccf,'
      '    tb_cupom_fiscal.cfi_coo,'
      '    tb_cupom_fiscal.cfi_dt_emissao,'
      '    tb_cupom_fiscal.cfi_dt_lancamento,'
      '    coalesce(tb_cupom_fiscal.cfi_sub_total, 0) as cfi_sub_total,'
      
        '    coalesce(tb_cupom_fiscal.cfi_valor_total, 0) as cfi_valor_to' +
        'tal,'
      
        '    coalesce(tb_cupom_fiscal.cfi_valor_troco, 0) as cfi_valor_tr' +
        'oco,'
      
        '    coalesce(tb_cupom_fiscal.cfi_valor_pago, 0) as cfi_valor_pag' +
        'o,'
      
        '    coalesce(tb_cupom_fiscal.cfi_desconto_total, 0) as cfi_desco' +
        'nto_total,'
      
        '    coalesce(tb_cupom_fiscal.cfi_acrescimo_total, 0) as cfi_acre' +
        'scimo_total,'
      '    tb_cupom_fiscal.cfi_nr_orcamento,'
      '    tb_cupom_fiscal.cfi_nr_comanda,'
      '    tb_cupom_fiscal.cfi_cliente,    '
      '    tb_cupom_fiscal.cfi_vendedor,    '
      '    tb_cupom_fiscal.cfi_ecf    '
      'from tb_cupom_fiscal'
      'where '
      '   ('
      '      (tb_cupom_fiscal.cfi_empresa = :cfi_empresa)'
      '    and'
      '      (tb_cupom_fiscal.cfi_id = :cfi_id)'
      '   )')
    Left = 424
    Top = 32
    ParamData = <
      item
        Name = 'CFI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CFI_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_CUPOM_FISCALCFI_EMPRESA: TIntegerField
      FieldName = 'CFI_EMPRESA'
      Origin = 'CFI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CUPOM_FISCALCFI_ID: TIntegerField
      FieldName = 'CFI_ID'
      Origin = 'CFI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CUPOM_FISCALCFI_NRCUPOM: TStringField
      FieldName = 'CFI_NRCUPOM'
      Origin = 'CFI_NRCUPOM'
      Required = True
      Size = 10
    end
    object fdqryTB_CUPOM_FISCALCFI_SITUACAO: TStringField
      FieldName = 'CFI_SITUACAO'
      Origin = 'CFI_SITUACAO'
      Size = 1
    end
    object fdqryTB_CUPOM_FISCALCFI_CCF: TStringField
      FieldName = 'CFI_CCF'
      Origin = 'CFI_CCF'
      Size = 6
    end
    object fdqryTB_CUPOM_FISCALCFI_COO: TStringField
      FieldName = 'CFI_COO'
      Origin = 'CFI_COO'
      Size = 6
    end
    object fdqryTB_CUPOM_FISCALCFI_DT_EMISSAO: TDateField
      FieldName = 'CFI_DT_EMISSAO'
      Origin = 'CFI_DT_EMISSAO'
    end
    object fdqryTB_CUPOM_FISCALCFI_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'CFI_DT_LANCAMENTO'
      Origin = 'CFI_DT_LANCAMENTO'
    end
    object fdqryTB_CUPOM_FISCALCFI_SUB_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'CFI_SUB_TOTAL'
      Origin = 'CFI_SUB_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_CUPOM_FISCALCFI_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'CFI_VALOR_TOTAL'
      Origin = 'CFI_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_CUPOM_FISCALCFI_VALOR_TROCO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'CFI_VALOR_TROCO'
      Origin = 'CFI_VALOR_TROCO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_CUPOM_FISCALCFI_VALOR_PAGO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'CFI_VALOR_PAGO'
      Origin = 'CFI_VALOR_PAGO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_CUPOM_FISCALCFI_DESCONTO_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'CFI_DESCONTO_TOTAL'
      Origin = 'CFI_DESCONTO_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_CUPOM_FISCALCFI_ACRESCIMO_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'CFI_ACRESCIMO_TOTAL'
      Origin = 'CFI_ACRESCIMO_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_CUPOM_FISCALCFI_NR_ORCAMENTO: TIntegerField
      FieldName = 'CFI_NR_ORCAMENTO'
      Origin = 'CFI_NR_ORCAMENTO'
    end
    object fdqryTB_CUPOM_FISCALCFI_NR_COMANDA: TIntegerField
      FieldName = 'CFI_NR_COMANDA'
      Origin = 'CFI_NR_COMANDA'
    end
    object fdqryTB_CUPOM_FISCALCFI_CLIENTE: TIntegerField
      FieldName = 'CFI_CLIENTE'
      Origin = 'CFI_CLIENTE'
    end
    object fdqryTB_CUPOM_FISCALCFI_VENDEDOR: TIntegerField
      FieldName = 'CFI_VENDEDOR'
      Origin = 'CFI_VENDEDOR'
    end
    object fdqryTB_CUPOM_FISCALCFI_ECF: TIntegerField
      FieldName = 'CFI_ECF'
      Origin = 'CFI_ECF'
    end
  end
  object fdqryTB_CUPOM_FISCAL_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCupomFiscal
    SQL.Strings = (
      'select '
      '    tb_cupom_fiscal_item.cfii_empresa,'
      '    tb_cupom_fiscal_item.cfii_cupom_fiscal,'
      '    tb_cupom_fiscal_item.cfii_sequencial,'
      '    tb_cupom_fiscal_item.cfii_produto,'
      '    tb_cupom_fiscal_item.cfii_produto_digitado,'
      '    tb_cupom_fiscal_item.cfii_unidade,'
      '    tb_cupom_fiscal_item.cfii_quantidade,'
      '    tb_cupom_fiscal_item.cfii_volumes,'
      '    tb_cupom_fiscal_item.cfii_valor_unitario,'
      '    tb_cupom_fiscal_item.cfii_valor_total,'
      '    tb_cupom_fiscal_item.cfii_tributacao,'
      '    tb_cupom_fiscal_item.cfii_situacao,'
      '    tb_cupom_fiscal_item.cfii_sub_total,'
      
        '    case tb_cupom_fiscal_item.cfii_indicador_desconto when '#39'%'#39' t' +
        'hen Round((((tb_cupom_fiscal_item.cfii_sub_total * tb_cupom_fisc' +
        'al_item.cfii_valor_desconto) / 100) - 0.005), 2)'
      
        '                                                      when '#39'$'#39' t' +
        'hen tb_cupom_fiscal_item.cfii_valor_desconto'
      '                                                      else 0'
      '    end as cfii_desconto_item,'
      
        '    case tb_cupom_fiscal_item.cfii_indicador_acrescimo when '#39'%'#39' ' +
        'then Round((((tb_cupom_fiscal_item.cfii_sub_total * tb_cupom_fis' +
        'cal_item.cfii_valor_acrescimo) / 100) - 0.005), 2)'
      
        '                                                       when '#39'$'#39' ' +
        'then tb_cupom_fiscal_item.cfii_valor_acrescimo'
      '                                                       else 0'
      '    end as cfii_acrescimo_item'
      'from tb_cupom_fiscal_item'
      ''
      'where '
      '   ('
      '      (tb_cupom_fiscal_item.cfii_empresa = :cfii_empresa)'
      '    and'
      
        '      (tb_cupom_fiscal_item.cfii_cupom_fiscal = :cfii_cupom_fisc' +
        'al)'
      '    and'
      '      (tb_cupom_fiscal_item.cfii_sequencial = :cfii_sequencial)'
      '   )'
      '')
    Left = 424
    Top = 134
    ParamData = <
      item
        Name = 'CFII_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CFII_CUPOM_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CFII_SEQUENCIAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_CUPOM_FISCAL_ITEMCFII_EMPRESA: TIntegerField
      FieldName = 'CFII_EMPRESA'
      Origin = 'CFII_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CUPOM_FISCAL_ITEMCFII_CUPOM_FISCAL: TIntegerField
      FieldName = 'CFII_CUPOM_FISCAL'
      Origin = 'CFII_CUPOM_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CUPOM_FISCAL_ITEMCFII_SEQUENCIAL: TIntegerField
      FieldName = 'CFII_SEQUENCIAL'
      Origin = 'CFII_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CUPOM_FISCAL_ITEMCFII_PRODUTO: TIntegerField
      FieldName = 'CFII_PRODUTO'
      Origin = 'CFII_PRODUTO'
    end
    object fdqryTB_CUPOM_FISCAL_ITEMCFII_PRODUTO_DIGITADO: TStringField
      FieldName = 'CFII_PRODUTO_DIGITADO'
      Origin = 'CFII_PRODUTO_DIGITADO'
    end
    object fdqryTB_CUPOM_FISCAL_ITEMCFII_UNIDADE: TStringField
      FieldName = 'CFII_UNIDADE'
      Origin = 'CFII_UNIDADE'
      Size = 3
    end
    object fdqryTB_CUPOM_FISCAL_ITEMCFII_QUANTIDADE: TFMTBCDField
      FieldName = 'CFII_QUANTIDADE'
      Origin = 'CFII_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryTB_CUPOM_FISCAL_ITEMCFII_VOLUMES: TIntegerField
      FieldName = 'CFII_VOLUMES'
      Origin = 'CFII_VOLUMES'
    end
    object fdqryTB_CUPOM_FISCAL_ITEMCFII_VALOR_UNITARIO: TBCDField
      FieldName = 'CFII_VALOR_UNITARIO'
      Origin = 'CFII_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryTB_CUPOM_FISCAL_ITEMCFII_VALOR_TOTAL: TBCDField
      FieldName = 'CFII_VALOR_TOTAL'
      Origin = 'CFII_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CUPOM_FISCAL_ITEMCFII_TRIBUTACAO: TStringField
      FieldName = 'CFII_TRIBUTACAO'
      Origin = 'CFII_TRIBUTACAO'
      Size = 5
    end
    object fdqryTB_CUPOM_FISCAL_ITEMCFII_SITUACAO: TStringField
      FieldName = 'CFII_SITUACAO'
      Origin = 'CFII_SITUACAO'
      Size = 1
    end
    object fdqryTB_CUPOM_FISCAL_ITEMCFII_SUB_TOTAL: TBCDField
      FieldName = 'CFII_SUB_TOTAL'
      Origin = 'CFII_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CUPOM_FISCAL_ITEMCFII_DESCONTO_ITEM: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'CFII_DESCONTO_ITEM'
      Origin = 'CFII_DESCONTO_ITEM'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryTB_CUPOM_FISCAL_ITEMCFII_ACRESCIMO_ITEM: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'CFII_ACRESCIMO_ITEM'
      Origin = 'CFII_ACRESCIMO_ITEM'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
  end
  object dsTB_CUPOM_FISCAL: TDataSource
    DataSet = fdqryTB_CUPOM_FISCAL
    Left = 424
    Top = 82
  end
  object dsTB_CUPOM_FISCAL_ITEM: TDataSource
    DataSet = fdqryTB_CUPOM_FISCAL_ITEM
    Left = 424
    Top = 186
  end
  object fdqryLISTA_CUPOM_FISCAL: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCupomFiscal
    SQL.Strings = (
      'select '
      '    tb_cupom_fiscal.cfi_empresa,'
      '    tb_cupom_fiscal.cfi_id,'
      '    tb_cupom_fiscal.cfi_nrcupom,'
      '    tb_cupom_fiscal.cfi_situacao,'
      '    tb_cupom_fiscal.cfi_ccf,'
      '    tb_cupom_fiscal.cfi_coo,'
      '    tb_cupom_fiscal.cfi_dt_emissao,'
      '    tb_cupom_fiscal.cfi_dt_lancamento,'
      '    tb_cupom_fiscal.cfi_valor_total,'
      '    tb_cupom_fiscal.cfi_valor_troco,'
      '    tb_cupom_fiscal.cfi_valor_pago,'
      '    tb_cupom_fiscal.cfi_nr_orcamento,'
      '    tb_cupom_fiscal.cfi_nr_comanda,'
      '    tb_cupom_fiscal.cfi_cliente,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cupom_fiscal.cfi_vendedor,'
      '    tb_vendedor.vdr_fantasia_apelido,'
      '    tb_cupom_fiscal.cfi_ecf,'
      '    tb_ecf.ecf_numero_serie'
      'from tb_cupom_fiscal'
      
        '   left outer join tb_cliente on (tb_cupom_fiscal.cfi_empresa = ' +
        'tb_cliente.cli_empresa) and (tb_cupom_fiscal.cfi_cliente = tb_cl' +
        'iente.cli_id)'
      
        '   left outer join tb_vendedor on (tb_cupom_fiscal.cfi_empresa =' +
        ' tb_vendedor.vdr_empresa) and (tb_cupom_fiscal.cfi_vendedor = tb' +
        '_vendedor.vdr_id)'
      
        '   left outer join tb_ecf on (tb_cupom_fiscal.cfi_empresa = tb_e' +
        'cf.ecf_empresa) and (tb_cupom_fiscal.cfi_ecf = tb_ecf.ecf_id)'
      'where '
      '   ('
      '      (tb_cupom_fiscal.cfi_empresa = :cfi_empresa)'
      '    and'
      '      (tb_cupom_fiscal.cfi_dt_emissao = :cfi_dt_emissao)'
      '   )'
      
        'order by tb_cupom_fiscal.cfi_dt_lancamento desc, tb_cupom_fiscal' +
        '.cfi_id desc')
    Left = 240
    Top = 32
    ParamData = <
      item
        Name = 'CFI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CFI_DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_CUPOM_FISCALCFI_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'CFI_EMPRESA'
      Origin = 'CFI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CUPOM_FISCALCFI_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CFI_ID'
      Origin = 'CFI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CUPOM_FISCALCFI_NRCUPOM: TStringField
      DisplayLabel = 'N'#186' Cupom'
      FieldName = 'CFI_NRCUPOM'
      Origin = 'CFI_NRCUPOM'
      Required = True
      Size = 10
    end
    object fdqryLISTA_CUPOM_FISCALCFI_SITUACAO: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CFI_SITUACAO'
      Origin = 'CFI_SITUACAO'
      Size = 1
    end
    object fdqryLISTA_CUPOM_FISCALCFI_COO: TStringField
      DisplayLabel = 'N'#186' COO'
      FieldName = 'CFI_COO'
      Origin = 'CFI_COO'
      Size = 6
    end
    object fdqryLISTA_CUPOM_FISCALCFI_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'CFI_DT_EMISSAO'
      Origin = 'CFI_DT_EMISSAO'
    end
    object fdqryLISTA_CUPOM_FISCALCFI_DT_LANCAMENTO: TSQLTimeStampField
      Alignment = taCenter
      DisplayLabel = 'Data e Hora'
      FieldName = 'CFI_DT_LANCAMENTO'
      Origin = 'CFI_DT_LANCAMENTO'
    end
    object fdqryLISTA_CUPOM_FISCALCFI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Cupom'
      FieldName = 'CFI_VALOR_TOTAL'
      Origin = 'CFI_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CUPOM_FISCALCFI_VALOR_TROCO: TBCDField
      DisplayLabel = 'Valor Troco'
      FieldName = 'CFI_VALOR_TROCO'
      Origin = 'CFI_VALOR_TROCO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CUPOM_FISCALCFI_NR_ORCAMENTO: TIntegerField
      DisplayLabel = 'N'#186' Orc.'
      FieldName = 'CFI_NR_ORCAMENTO'
      Origin = 'CFI_NR_ORCAMENTO'
    end
    object fdqryLISTA_CUPOM_FISCALCFI_NR_COMANDA: TIntegerField
      DisplayLabel = 'N'#186' Pedido'
      FieldName = 'CFI_NR_COMANDA'
      Origin = 'CFI_NR_COMANDA'
    end
    object fdqryLISTA_CUPOM_FISCALCFI_CLIENTE: TIntegerField
      DisplayLabel = 'C'#243'd. Cliente'
      FieldName = 'CFI_CLIENTE'
      Origin = 'CFI_CLIENTE'
    end
    object fdqryLISTA_CUPOM_FISCALCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_CUPOM_FISCALCFI_VENDEDOR: TIntegerField
      DisplayLabel = 'C'#243'd. Vendedor'
      FieldName = 'CFI_VENDEDOR'
      Origin = 'CFI_VENDEDOR'
    end
    object fdqryLISTA_CUPOM_FISCALVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Vendedor'
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_CUPOM_FISCALCFI_ECF: TIntegerField
      DisplayLabel = 'C'#243'd. ECF'
      FieldName = 'CFI_ECF'
      Origin = 'CFI_ECF'
    end
    object fdqryLISTA_CUPOM_FISCALECF_NUMERO_SERIE: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'N'#250'mero do ECF'
      FieldName = 'ECF_NUMERO_SERIE'
      Origin = 'ECF_NUMERO_SERIE'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
  end
  object dsLISTA_CUPOM_FISCAL: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CUPOM_FISCAL
    Left = 240
    Top = 82
  end
  object dsLISTA_CUPOM_FISCAL_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CUPOM_FISCAL_ITEM
    Left = 240
    Top = 186
  end
  object fdqryLISTA_CUPOM_FISCAL_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCupomFiscal
    SQL.Strings = (
      'select '
      '    tb_cupom_fiscal_item.cfii_empresa,'
      '    tb_cupom_fiscal_item.cfii_cupom_fiscal,'
      '    tb_cupom_fiscal_item.cfii_sequencial,'
      '    tb_cupom_fiscal_item.cfii_produto,'
      '    tb_cupom_fiscal_item.cfii_produto_digitado,'
      '    tb_produto.prd_descricao,'
      '    tb_cupom_fiscal_item.cfii_unidade,'
      '    tb_cupom_fiscal_item.cfii_quantidade,'
      '    tb_cupom_fiscal_item.cfii_volumes,'
      '    tb_cupom_fiscal_item.cfii_valor_unitario,'
      '    tb_cupom_fiscal_item.cfii_valor_total,'
      '    tb_cupom_fiscal_item.cfii_tributacao,'
      '    tb_cupom_fiscal_item.cfii_situacao,'
      '    tb_cupom_fiscal_item.cfii_sub_total,'
      '    tb_cupom_fiscal_item.cfii_aliquota,'
      
        '    case tb_cupom_fiscal_item.cfii_indicador_desconto when '#39'%'#39' t' +
        'hen Round((((tb_cupom_fiscal_item.cfii_sub_total * tb_cupom_fisc' +
        'al_item.cfii_valor_desconto) / 100) - 0.005), 2)'
      
        '                                                      when '#39'$'#39' t' +
        'hen tb_cupom_fiscal_item.cfii_valor_desconto'
      '                                                      else 0'
      '    end as cfii_desconto_item,'
      
        '    case tb_cupom_fiscal_item.cfii_indicador_acrescimo when '#39'%'#39' ' +
        'then Round((((tb_cupom_fiscal_item.cfii_sub_total * tb_cupom_fis' +
        'cal_item.cfii_valor_acrescimo) / 100) - 0.005), 2)'
      
        '                                                       when '#39'$'#39' ' +
        'then tb_cupom_fiscal_item.cfii_valor_acrescimo'
      '                                                       else 0'
      '    end as cfii_acrescimo_item'
      'from tb_cupom_fiscal_item'
      
        '   left outer join tb_produto on (tb_cupom_fiscal_item.cfii_empr' +
        'esa = tb_produto.prd_empresa) and (tb_cupom_fiscal_item.cfii_pro' +
        'duto = tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_cupom_fiscal_item.cfii_empresa = :cfii_empresa)'
      '    and'
      
        '      (tb_cupom_fiscal_item.cfii_cupom_fiscal = :cfii_cupom_fisc' +
        'al)'
      '   )'
      'order by tb_cupom_fiscal_item.cfii_sequencial')
    Left = 240
    Top = 134
    ParamData = <
      item
        Name = 'CFII_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CFII_CUPOM_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CUPOM_FISCAL_ITEMCFII_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'CFII_EMPRESA'
      Origin = 'CFII_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CUPOM_FISCAL_ITEMCFII_CUPOM_FISCAL: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CFII_CUPOM_FISCAL'
      Origin = 'CFII_CUPOM_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CUPOM_FISCAL_ITEMCFII_SEQUENCIAL: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'CFII_SEQUENCIAL'
      Origin = 'CFII_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CUPOM_FISCAL_ITEMCFII_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'CFII_PRODUTO'
      Origin = 'CFII_PRODUTO'
    end
    object fdqryLISTA_CUPOM_FISCAL_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o do Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_CUPOM_FISCAL_ITEMCFII_UNIDADE: TStringField
      Alignment = taCenter
      DisplayLabel = 'Unid.'
      FieldName = 'CFII_UNIDADE'
      Origin = 'CFII_UNIDADE'
      Size = 3
    end
    object fdqryLISTA_CUPOM_FISCAL_ITEMCFII_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'CFII_QUANTIDADE'
      Origin = 'CFII_QUANTIDADE'
      DisplayFormat = ',0.000'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_CUPOM_FISCAL_ITEMCFII_VALOR_UNITARIO: TBCDField
      DisplayLabel = 'Unit'#225'rio'
      FieldName = 'CFII_VALOR_UNITARIO'
      Origin = 'CFII_VALOR_UNITARIO'
      DisplayFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_CUPOM_FISCAL_ITEMCFII_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Item'
      FieldName = 'CFII_VALOR_TOTAL'
      Origin = 'CFII_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CUPOM_FISCAL_ITEMCFII_TRIBUTACAO: TStringField
      Alignment = taCenter
      DisplayLabel = 'Trib.'
      FieldName = 'CFII_TRIBUTACAO'
      Origin = 'CFII_TRIBUTACAO'
      Size = 5
    end
    object fdqryLISTA_CUPOM_FISCAL_ITEMCFII_SITUACAO: TStringField
      Alignment = taCenter
      DisplayLabel = 'Status'
      FieldName = 'CFII_SITUACAO'
      Origin = 'CFII_SITUACAO'
      Size = 1
    end
    object fdqryLISTA_CUPOM_FISCAL_ITEMCFII_SUB_TOTAL: TBCDField
      DisplayLabel = 'SubTotal'
      FieldName = 'CFII_SUB_TOTAL'
      Origin = 'CFII_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CUPOM_FISCAL_ITEMCFII_PRODUTO_DIGITADO: TStringField
      Alignment = taRightJustify
      DisplayLabel = 'C'#243'digo Produto'
      FieldName = 'CFII_PRODUTO_DIGITADO'
      Origin = 'CFII_PRODUTO_DIGITADO'
    end
    object fdqryLISTA_CUPOM_FISCAL_ITEMCFII_DESCONTO_ITEM: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Vlr Desc.'
      FieldName = 'CFII_DESCONTO_ITEM'
      Origin = 'CFII_DESCONTO_ITEM'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_CUPOM_FISCAL_ITEMCFII_ACRESCIMO_ITEM: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Vlr Acre.'
      FieldName = 'CFII_ACRESCIMO_ITEM'
      Origin = 'CFII_ACRESCIMO_ITEM'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      Precision = 18
    end
  end
  object fdqryREL_CUPOM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCupomFiscal
    SQL.Strings = (
      'select '
      '    tb_cupom_fiscal.cfi_empresa,'
      '    tb_cupom_fiscal.cfi_id,'
      '    tb_cupom_fiscal.cfi_nrcupom,'
      '    case tb_cupom_fiscal.cfi_situacao when '#39'F'#39' then '#39'FINALIZADO'#39
      '                                      when '#39'C'#39' then '#39'CANCELADO'#39
      '                                      when '#39'D'#39' then '#39'DIGITADO'#39
      '    end as cfi_situacao,'
      '    tb_cupom_fiscal.cfi_ccf,'
      '    tb_cupom_fiscal.cfi_coo,'
      '    tb_cupom_fiscal.cfi_dt_emissao,'
      '    tb_cupom_fiscal.cfi_dt_lancamento,'
      '    tb_cupom_fiscal.cfi_valor_total,'
      '    tb_cupom_fiscal.cfi_valor_troco,'
      '    tb_cupom_fiscal.cfi_valor_pago,'
      '    tb_cupom_fiscal.cfi_nr_orcamento,'
      '    tb_cupom_fiscal.cfi_nr_comanda,'
      '    tb_cupom_fiscal.cfi_cliente,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cupom_fiscal.cfi_vendedor,'
      '    tb_vendedor.vdr_fantasia_apelido,'
      '    tb_cupom_fiscal.cfi_ecf,'
      '    tb_ecf.ecf_numero_cx,'
      '    tb_ecf.ecf_numero_serie,'
      '    tb_ecf.ecf_descricao'
      'from tb_cupom_fiscal'
      
        '   left outer join tb_cupom_fiscal_item on (tb_cupom_fiscal_item' +
        '.cfii_empresa = tb_cupom_fiscal.cfi_empresa) and (tb_cupom_fisca' +
        'l_item.cfii_cupom_fiscal = tb_cupom_fiscal.cfi_id)'
      
        '   left outer join tb_cliente on (tb_cupom_fiscal.cfi_empresa = ' +
        'tb_cliente.cli_empresa) and (tb_cupom_fiscal.cfi_cliente = tb_cl' +
        'iente.cli_id)'
      
        '   left outer join tb_vendedor on (tb_cupom_fiscal.cfi_empresa =' +
        ' tb_vendedor.vdr_empresa) and (tb_cupom_fiscal.cfi_vendedor = tb' +
        '_vendedor.vdr_id)'
      
        '   left outer join tb_ecf on (tb_cupom_fiscal.cfi_empresa = tb_e' +
        'cf.ecf_empresa) and (tb_cupom_fiscal.cfi_ecf = tb_ecf.ecf_id)'
      'where '
      '   ('
      '      (tb_cupom_fiscal.cfi_empresa = :cfi_empresa)   '
      '   )'
      
        'order by tb_ecf.ecf_numero_serie, tb_cupom_fiscal.cfi_dt_emissao' +
        ', tb_cupom_fiscal.cfi_coo')
    Left = 584
    Top = 32
    ParamData = <
      item
        Name = 'CFI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryREL_CUPOMCFI_EMPRESA: TIntegerField
      FieldName = 'CFI_EMPRESA'
      Origin = 'CFI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_CUPOMCFI_ID: TIntegerField
      FieldName = 'CFI_ID'
      Origin = 'CFI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_CUPOMCFI_NRCUPOM: TStringField
      FieldName = 'CFI_NRCUPOM'
      Origin = 'CFI_NRCUPOM'
      Required = True
      Size = 10
    end
    object fdqryREL_CUPOMCFI_SITUACAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CFI_SITUACAO'
      Origin = 'CFI_SITUACAO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 10
    end
    object fdqryREL_CUPOMCFI_CCF: TStringField
      FieldName = 'CFI_CCF'
      Origin = 'CFI_CCF'
      Size = 6
    end
    object fdqryREL_CUPOMCFI_COO: TStringField
      FieldName = 'CFI_COO'
      Origin = 'CFI_COO'
      Size = 6
    end
    object fdqryREL_CUPOMCFI_DT_EMISSAO: TDateField
      FieldName = 'CFI_DT_EMISSAO'
      Origin = 'CFI_DT_EMISSAO'
    end
    object fdqryREL_CUPOMCFI_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'CFI_DT_LANCAMENTO'
      Origin = 'CFI_DT_LANCAMENTO'
    end
    object fdqryREL_CUPOMCFI_VALOR_TOTAL: TBCDField
      FieldName = 'CFI_VALOR_TOTAL'
      Origin = 'CFI_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryREL_CUPOMCFI_VALOR_TROCO: TBCDField
      FieldName = 'CFI_VALOR_TROCO'
      Origin = 'CFI_VALOR_TROCO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_CUPOMCFI_VALOR_PAGO: TBCDField
      FieldName = 'CFI_VALOR_PAGO'
      Origin = 'CFI_VALOR_PAGO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_CUPOMCFI_NR_ORCAMENTO: TIntegerField
      FieldName = 'CFI_NR_ORCAMENTO'
      Origin = 'CFI_NR_ORCAMENTO'
    end
    object fdqryREL_CUPOMCFI_NR_COMANDA: TIntegerField
      FieldName = 'CFI_NR_COMANDA'
      Origin = 'CFI_NR_COMANDA'
    end
    object fdqryREL_CUPOMCFI_CLIENTE: TIntegerField
      FieldName = 'CFI_CLIENTE'
      Origin = 'CFI_CLIENTE'
    end
    object fdqryREL_CUPOMCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_CUPOMCFI_VENDEDOR: TIntegerField
      FieldName = 'CFI_VENDEDOR'
      Origin = 'CFI_VENDEDOR'
    end
    object fdqryREL_CUPOMVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_CUPOMCFI_ECF: TIntegerField
      FieldName = 'CFI_ECF'
      Origin = 'CFI_ECF'
    end
    object fdqryREL_CUPOMECF_NUMERO_CX: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ECF_NUMERO_CX'
      Origin = 'ECF_NUMERO_CX'
      ProviderFlags = []
      ReadOnly = True
      Size = 3
    end
    object fdqryREL_CUPOMECF_NUMERO_SERIE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ECF_NUMERO_SERIE'
      Origin = 'ECF_NUMERO_SERIE'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryREL_CUPOMECF_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ECF_DESCRICAO'
      Origin = 'ECF_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
  end
  object frxdbdtstREL_CUPOM: TfrxDBDataset
    UserName = 'frxDBDatasetREL_CUPOM'
    CloseDataSource = False
    FieldAliases.Strings = (
      'CFI_EMPRESA=CFI_EMPRESA'
      'CFI_ID=CFI_ID'
      'CFI_NRCUPOM=CFI_NRCUPOM'
      'CFI_SITUACAO=CFI_SITUACAO'
      'CFI_CCF=CFI_CCF'
      'CFI_COO=CFI_COO'
      'CFI_DT_EMISSAO=CFI_DT_EMISSAO'
      'CFI_DT_LANCAMENTO=CFI_DT_LANCAMENTO'
      'CFI_VALOR_TOTAL=CFI_VALOR_TOTAL'
      'CFI_VALOR_TROCO=CFI_VALOR_TROCO'
      'CFI_VALOR_PAGO=CFI_VALOR_PAGO'
      'CFI_NR_ORCAMENTO=CFI_NR_ORCAMENTO'
      'CFI_NR_COMANDA=CFI_NR_COMANDA'
      'CFI_CLIENTE=CFI_CLIENTE'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'CFI_VENDEDOR=CFI_VENDEDOR'
      'VDR_FANTASIA_APELIDO=VDR_FANTASIA_APELIDO'
      'CFI_ECF=CFI_ECF'
      'ECF_NUMERO_CX=ECF_NUMERO_CX'
      'ECF_NUMERO_SERIE=ECF_NUMERO_SERIE'
      'ECF_DESCRICAO=ECF_DESCRICAO')
    DataSet = fdqryREL_CUPOM
    BCDToCurrency = False
    Left = 584
    Top = 238
  end
  object frxrprtREL_CUPOM_ANALITICO: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 44531.618463425930000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '{  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;}    '
      'end;'
      ''
      'procedure DetailData2OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinhaItem.Color := $00EBEBEB'
      '  else'
      '   mmoLinhaItem.Color := clWhite;       '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 752
    Top = 82
    Datasets = <
      item
        DataSet = frxdbdtstREL_CUPOM
        DataSetName = 'frxDBDatasetREL_CUPOM'
      end
      item
        DataSet = frxdbdtstREL_CUPOM_ITEM
        DataSetName = 'frxDBDatasetREL_CUPOM_ITEM'
      end
      item
        DataSet = frxdbdtstREL_CUPOM_PGTO
        DataSetName = 'frxDBDatasetREL_CUPOM_PGTO'
      end
      item
        DataSet = frxdbREL_CUPOM_RESUMO
        DataSetName = 'frxDBDatasetREL_CUPOM_RESUMO'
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
        Name = 'vTipoRel'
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
    object RelCupomFiscalAnalitico: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 4.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 642.520100000000000000
        Width = 759.685530000000000000
        object Memo4: TfrxMemoView
          Top = 1.000000000000000000
          Width = 506.457020000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baRight
          Left = 684.094930000000000000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 245.669450000000000000
        Width = 759.685530000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstREL_CUPOM
        DataSetName = 'frxDBDatasetREL_CUPOM'
        PrintIfDetailEmpty = True
        RowCount = 0
        object Memo29: TfrxMemoView
          Align = baClient
          Width = 759.685530000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 759.685530000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = 13106174
          ParentFont = False
        end
        object frxDBDatasetREL_CUPOMCFI_SITUACAO: TfrxMemoView
          Top = 1.889769879999990000
          Width = 71.811070000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_CUPOM
          DataSetName = 'frxDBDatasetREL_CUPOM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_CUPOM."CFI_SITUACAO"]')
          ParentFont = False
        end
        object frxDBDatasetREL_CUPOMCFI_ID: TfrxMemoView
          Left = 73.000000000000000000
          Top = 1.889769879999990000
          Width = 67.275590550000000000
          Height = 15.118110240000000000
          DataField = 'CFI_ID'
          DataSet = frxdbdtstREL_CUPOM
          DataSetName = 'frxDBDatasetREL_CUPOM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_CUPOM."CFI_ID"]')
          ParentFont = False
        end
        object frxDBDatasetREL_CUPOMCFI_COO: TfrxMemoView
          Left = 141.523809520000000000
          Top = 1.889769879999990000
          Width = 64.251968500000000000
          Height = 15.118110240000000000
          DataField = 'CFI_COO'
          DataSet = frxdbdtstREL_CUPOM
          DataSetName = 'frxDBDatasetREL_CUPOM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_CUPOM."CFI_COO"]')
          ParentFont = False
        end
        object frxDBDatasetREL_CUPOMCFI_DT_EMISSAO: TfrxMemoView
          Left = 208.000000000000000000
          Top = 1.889769880000020000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataField = 'CFI_DT_EMISSAO'
          DataSet = frxdbdtstREL_CUPOM
          DataSetName = 'frxDBDatasetREL_CUPOM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_CUPOM."CFI_DT_EMISSAO"]')
          ParentFont = False
        end
        object frxDBDatasetREL_CUPOMCLI_RSOCIAL_NOME: TfrxMemoView
          Left = 402.000000000000000000
          Top = 1.889769879999990000
          Width = 354.113482380000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_CUPOM
          DataSetName = 'frxDBDatasetREL_CUPOM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetREL_CUPOM."CFI_CLIENTE">] - [<frxDBDatasetREL_CUPO' +
              'M."CLI_RSOCIAL_NOME">]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          Left = 290.000000000000000000
          Top = 1.889769879999990000
          Width = 109.606370000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_CUPOM
          DataSetName = 'frxDBDatasetREL_CUPOM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_CUPOM."VDR_FANTASIA_APELIDO"]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 597.165740000000000000
        Width = 759.685530000000000000
        object Memo28: TfrxMemoView
          Left = 541.984230000000000000
          Top = 3.779530000000020000
          Width = 113.385900000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total do Per'#237'odo:')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 655.653680000000000000
          Top = 3.779530000000020000
          Width = 100.858380000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_CUPOM
          DataSetName = 'frxDBDatasetREL_CUPOM'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetREL_CUPOM."CFI_VALOR_TOTAL">,MasterData1)]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 204.094620000000000000
        Width = 759.685530000000000000
        Condition = 'frxDBDatasetREL_CUPOM."ECF_DESCRICAO"'
        object frxDBDatasetREL_CUPOMECF_NUMERO_CX: TfrxMemoView
          Align = baClient
          Width = 759.685530000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_CUPOM
          DataSetName = 'frxDBDatasetREL_CUPOM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Fill.BackColor = 13106174
          Memo.UTF8W = (
            
              'ECF: [<frxDBDatasetREL_CUPOM."ECF_NUMERO_SERIE">] - [<frxDBDatas' +
              'etREL_CUPOM."ECF_DESCRICAO">]')
          ParentFont = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 125.480314960000000000
        Top = 18.897650000000000000
        Width = 759.685530000000000000
        object Memo2: TfrxMemoView
          Align = baClient
          Width = 759.685530000000000000
          Height = 125.480314960000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Align = baClient
          Width = 759.685530000000000000
          Height = 125.480314960000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          Align = baBottom
          Left = 1.000000000000000000
          Top = 106.582664960000000000
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 397.850193540000000000
          Top = 34.818775590000000000
          Width = 359.055350000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vEndEmpresa1]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 397.850193540000000000
          Top = 64.054996060000000000
          Width = 359.055350000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vEndEmpresa2]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 1.000000000000000000
          Top = 4.534940950000000000
          Width = 389.291590000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 1.000000000000000000
          Top = 37.818800000000000000
          Width = 389.291590000000000000
          Height = 45.354360000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          Left = 1.000000000000000000
          Top = 87.834570000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo15: TfrxMemoView
          Left = 156.740260000000000000
          Top = 87.834613940000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo16: TfrxMemoView
          Left = 60.811070000000000000
          Top = 87.834613940000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo18: TfrxMemoView
          Left = 397.850637800000000000
          Top = 7.582560000000000000
          Width = 359.055118110000000000
          Height = 18.897637800000000000
          Memo.UTF8W = (
            '[vNomeEmpresa]')
        end
        object Memo17: TfrxMemoView
          Left = 194.535560000000000000
          Top = 87.834570000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo6: TfrxMemoView
          Top = 108.795149880000000000
          Width = 71.811070000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_CUPOM
          DataSetName = 'frxDBDatasetREL_CUPOM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Status')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 73.000000000000000000
          Top = 108.795149880000000000
          Width = 67.275590551181100000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_CUPOM
          DataSetName = 'frxDBDatasetREL_CUPOM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 141.000000000000000000
          Top = 108.795149880000000000
          Width = 64.251968500000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_CUPOM
          DataSetName = 'frxDBDatasetREL_CUPOM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'N'#186' COO')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 208.000000000000000000
          Top = 108.795149880000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_CUPOM
          DataSetName = 'frxDBDatasetREL_CUPOM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Data Venda')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 402.000000000000000000
          Top = 108.795149880000000000
          Width = 357.893012380000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_CUPOM
          DataSetName = 'frxDBDatasetREL_CUPOM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Cliente')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo3: TfrxMemoView
          Left = 290.000000000000000000
          Top = 108.795149880000000000
          Width = 109.606370000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_CUPOM
          DataSetName = 'frxDBDatasetREL_CUPOM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Vendedor')
          ParentFont = False
        end
      end
      object DetailData2: TfrxDetailData
        FillType = ftBrush
        Height = 18.897637800000000000
        Top = 370.393940000000000000
        Width = 759.685530000000000000
        OnBeforePrint = 'DetailData2OnBeforePrint'
        DataSet = frxdbdtstREL_CUPOM_ITEM
        DataSetName = 'frxDBDatasetREL_CUPOM_ITEM'
        Filter = 
          '<frxDBDatasetREL_CUPOM."CFI_ID"> = <frxDBDatasetREL_CUPOM_ITEM."' +
          'CFII_CUPOM_FISCAL">'
        RowCount = 0
        object mmoLinhaItem: TfrxMemoView
          Align = baClient
          Width = 759.685530000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Top = 1.330550000000020000
          Width = 37.795300000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_CUPOM_ITEM."CFII_SEQUENCIAL"]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 40.000000000000000000
          Top = 1.330550000000020000
          Width = 98.267780000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_CUPOM_ITEM."CFII_PRODUTO_DIGITADO"]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Left = 141.000000000000000000
          Top = 1.330550000000000000
          Width = 325.039084490000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_CUPOM_ITEM."PRD_DESCRICAO"]')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Left = 510.000000000000000000
          Top = 1.330364490000000000
          Width = 30.236240000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_CUPOM_ITEM."CFII_UNIDADE"]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          Left = 542.000000000000000000
          Top = 1.330550000000000000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_CUPOM_ITEM."CFII_QUANTIDADE"]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 612.141930000000000000
          Top = 1.330550000000000000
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
            '[frxDBDatasetREL_CUPOM_ITEM."CFII_VALOR_UNITARIO"]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 674.551330000000000000
          Top = 1.330550000000020000
          Width = 81.960730000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_CUPOM
          DataSetName = 'frxDBDatasetREL_CUPOM'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_CUPOM_ITEM."CFII_VALOR_TOTAL"]')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          Left = 468.953000000000000000
          Top = 1.330550000000000000
          Width = 37.795300000000000000
          Height = 15.118110240000000000
          DataField = 'CFII_TRIBUTACAO'
          DataSet = frxdbdtstREL_CUPOM_ITEM
          DataSetName = 'frxDBDatasetREL_CUPOM_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_CUPOM_ITEM."CFII_TRIBUTACAO"]')
          ParentFont = False
        end
      end
      object DetailData1: TfrxDetailData
        FillType = ftBrush
        Height = 18.897637800000000000
        Top = 287.244280000000000000
        Width = 759.685530000000000000
        DataSet = frxdbdtstREL_CUPOM_PGTO
        DataSetName = 'frxDBDatasetREL_CUPOM_PGTO'
        Filter = 
          '<frxDBDatasetREL_CUPOM."CFI_ID"> = <frxDBDatasetREL_CUPOM_PGTO."' +
          'CFIP_CUPOM_FISCAL">'
        RowCount = 0
        object Memo45: TfrxMemoView
          Align = baClient
          Width = 759.685530000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Fill.BackColor = 13106174
          ParentFont = False
        end
        object frxDBDatasetREL_CUPOM_PGTOCFIP_VALOR: TfrxMemoView
          Left = 73.000000000000000000
          Top = 1.657080479999990000
          Width = 67.275590550000000000
          Height = 15.118110240000000000
          DataField = 'CFIP_VALOR'
          DataSet = frxdbdtstREL_CUPOM_PGTO
          DataSetName = 'frxDBDatasetREL_CUPOM_PGTO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_CUPOM_PGTO."CFIP_VALOR"]')
          ParentFont = False
        end
        object frxDBDatasetREL_CUPOM_PGTOECFF_DESCRICAO: TfrxMemoView
          Top = 1.657080479999990000
          Width = 71.811070000000000000
          Height = 15.118110240000000000
          DataField = 'ECFF_DESCRICAO'
          DataSet = frxdbdtstREL_CUPOM_PGTO
          DataSetName = 'frxDBDatasetREL_CUPOM_PGTO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_CUPOM_PGTO."ECFF_DESCRICAO"]')
          ParentFont = False
        end
      end
      object Header2: TfrxHeader
        FillType = ftBrush
        Height = 18.897637800000000000
        Top = 328.819110000000000000
        Width = 759.685530000000000000
        object Memo33: TfrxMemoView
          Align = baClient
          Width = 759.685530000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Top = 2.264531400000010000
          Width = 37.795300000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Seq.')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 40.000000000000000000
          Top = 2.264531400000010000
          Width = 98.267780000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Produto Digitado')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 141.000000000000000000
          Top = 2.264531400000000000
          Width = 325.039084490000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Descri'#231#227'o do produto')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 542.000000000000000000
          Top = 2.264531400000000000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Quantidade')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 612.141930000000000000
          Top = 2.264531400000000000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Unit'#225'rio')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 674.551330000000000000
          Top = 2.264531400000010000
          Width = 81.960730000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_CUPOM
          DataSetName = 'frxDBDatasetREL_CUPOM'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total do Item')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 510.000000000000000000
          Top = 2.264531400000000000
          Width = 30.236240000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Unid.')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 468.953000000000000000
          Top = 2.264531400000000000
          Width = 37.795300000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Trib.')
          ParentFont = False
        end
      end
      object Footer2: TfrxFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 411.968770000000000000
        Width = 759.685530000000000000
        object Memo22: TfrxMemoView
          Left = 585.793753810000000000
          Top = 3.901359520000030000
          Width = 69.576376190000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Total:')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 655.653680000000000000
          Top = 3.901359520000030000
          Width = 100.858380000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_CUPOM
          DataSetName = 'frxDBDatasetREL_CUPOM'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetREL_CUPOM."CFI_VALOR_TOTAL">,MasterData1)]')
          ParentFont = False
        end
      end
      object DetailData3: TfrxDetailData
        FillType = ftBrush
        Height = 18.897637800000000000
        Top = 517.795610000000000000
        Width = 759.685530000000000000
        OnBeforePrint = 'DetailData2OnBeforePrint'
        DataSet = frxdbREL_CUPOM_RESUMO
        DataSetName = 'frxDBDatasetREL_CUPOM_RESUMO'
        Filter = 
          '<frxDBDatasetREL_CUPOM."CFI_ID"> = <frxDBDatasetREL_CUPOM_ITEM."' +
          'CFII_CUPOM_FISCAL">'
        RowCount = 0
        object Memo42: TfrxMemoView
          Align = baClient
          Width = 759.685530000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          Top = 1.330550000000000000
          Width = 37.795300000000000000
          Height = 15.118110240000000000
          DataField = 'CFII_TRIBUTACAO'
          DataSet = frxdbREL_CUPOM_RESUMO
          DataSetName = 'frxDBDatasetREL_CUPOM_RESUMO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_CUPOM_RESUMO."CFII_TRIBUTACAO"]')
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          Left = 40.000000000000000000
          Top = 1.330550000000000000
          Width = 98.267780000000000000
          Height = 15.118110240000000000
          DataField = 'CFII_VALOR_TOTAL'
          DataSet = frxdbREL_CUPOM_RESUMO
          DataSetName = 'frxDBDatasetREL_CUPOM_RESUMO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_CUPOM_RESUMO."CFII_VALOR_TOTAL"]')
          ParentFont = False
        end
      end
      object Header1: TfrxHeader
        FillType = ftBrush
        Height = 37.795287800000000000
        Top = 457.323130000000000000
        Width = 759.685530000000000000
        object Memo54: TfrxMemoView
          Align = baClient
          Width = 759.685530000000000000
          Height = 37.795287800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
        end
        object Memo55: TfrxMemoView
          Top = 20.264531400000000000
          Width = 37.795300000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Trib.')
          ParentFont = False
        end
        object Memo56: TfrxMemoView
          Left = 40.000000000000000000
          Top = 20.264531400000000000
          Width = 98.267780000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Tributa'#231#227'o')
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          Top = 1.779530000000000000
          Width = 759.685530000000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Fill.BackColor = 13106174
          HAlign = haCenter
          Memo.UTF8W = (
            'Resumo Tributa'#231#227'o')
          ParentFont = False
        end
      end
    end
  end
  object fdqryREL_CUPOM_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCupomFiscal
    SQL.Strings = (
      'select '
      '    tb_cupom_fiscal_item.cfii_empresa,'
      '    tb_cupom_fiscal_item.cfii_cupom_fiscal,'
      '    tb_cupom_fiscal_item.cfii_sequencial,'
      '    tb_cupom_fiscal_item.cfii_produto,'
      '    tb_cupom_fiscal_item.cfii_produto_digitado,'
      '    tb_produto.prd_descricao,'
      '    tb_cupom_fiscal_item.cfii_unidade,'
      '    tb_cupom_fiscal_item.cfii_quantidade,'
      '    tb_cupom_fiscal_item.cfii_volumes,'
      '    tb_cupom_fiscal_item.cfii_valor_unitario,'
      '    tb_cupom_fiscal_item.cfii_valor_total,'
      '    tb_cupom_fiscal_item.cfii_tributacao,'
      '    tb_cupom_fiscal_item.cfii_situacao,'
      '    tb_cupom_fiscal_item.cfii_sub_total,'
      '    tb_cupom_fiscal_item.cfii_aliquota,'
      '    tb_cupom_fiscal_item.cfii_valor_desconto,'
      '    tb_cupom_fiscal_item.cfii_valor_acrescimo,'
      '    tb_cupom_fiscal_item.cfii_desconto_rateado,'
      '    tb_cupom_fiscal_item.cfii_acrescimo_rateado,'
      '    tb_cupom_fiscal_item.cfii_indicador_desconto,'
      '    tb_cupom_fiscal_item.cfii_indicador_acrescimo,'
      
        '    (coalesce(tb_cupom_fiscal_item.cfii_sub_total, 0) - coalesce' +
        '(tb_cupom_fiscal_item.cfii_valor_total, 0)) as cfii_desc_acre,'
      
        '    case when (coalesce(tb_cupom_fiscal_item.cfii_sub_total, 0) ' +
        '- coalesce(tb_cupom_fiscal_item.cfii_valor_total, 0)) >= 0 then ' +
        #39'D'#39
      
        '                                                                ' +
        '                                                           else ' +
        #39'A'#39
      '    end as cfii_tipo'
      'from tb_cupom_fiscal_item'
      
        '   left outer join tb_cupom_fiscal on (tb_cupom_fiscal_item.cfii' +
        '_empresa = tb_cupom_fiscal.cfi_empresa) and (tb_cupom_fiscal_ite' +
        'm.cfii_cupom_fiscal = tb_cupom_fiscal.cfi_id)'
      
        '   left outer join tb_ecf on (tb_cupom_fiscal.cfi_empresa = tb_e' +
        'cf.ecf_empresa) and (tb_cupom_fiscal.cfi_ecf = tb_ecf.ecf_id)'
      
        '   left outer join tb_produto on (tb_cupom_fiscal_item.cfii_empr' +
        'esa = tb_produto.prd_empresa) and (tb_cupom_fiscal_item.cfii_pro' +
        'duto = tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_cupom_fiscal_item.cfii_empresa = :cfii_empresa)'
      '   )'
      'order by tb_cupom_fiscal_item.cfii_sequencial')
    Left = 584
    Top = 82
    ParamData = <
      item
        Name = 'CFII_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryREL_CUPOM_ITEMCFII_EMPRESA: TIntegerField
      FieldName = 'CFII_EMPRESA'
      Origin = 'CFII_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_CUPOM_ITEMCFII_CUPOM_FISCAL: TIntegerField
      FieldName = 'CFII_CUPOM_FISCAL'
      Origin = 'CFII_CUPOM_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_CUPOM_ITEMCFII_SEQUENCIAL: TIntegerField
      FieldName = 'CFII_SEQUENCIAL'
      Origin = 'CFII_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_CUPOM_ITEMCFII_PRODUTO: TIntegerField
      FieldName = 'CFII_PRODUTO'
      Origin = 'CFII_PRODUTO'
    end
    object fdqryREL_CUPOM_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_CUPOM_ITEMCFII_UNIDADE: TStringField
      FieldName = 'CFII_UNIDADE'
      Origin = 'CFII_UNIDADE'
      Size = 3
    end
    object fdqryREL_CUPOM_ITEMCFII_QUANTIDADE: TFMTBCDField
      FieldName = 'CFII_QUANTIDADE'
      Origin = 'CFII_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryREL_CUPOM_ITEMCFII_VOLUMES: TIntegerField
      FieldName = 'CFII_VOLUMES'
      Origin = 'CFII_VOLUMES'
    end
    object fdqryREL_CUPOM_ITEMCFII_VALOR_UNITARIO: TBCDField
      FieldName = 'CFII_VALOR_UNITARIO'
      Origin = 'CFII_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryREL_CUPOM_ITEMCFII_VALOR_TOTAL: TBCDField
      FieldName = 'CFII_VALOR_TOTAL'
      Origin = 'CFII_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryREL_CUPOM_ITEMCFII_TRIBUTACAO: TStringField
      FieldName = 'CFII_TRIBUTACAO'
      Origin = 'CFII_TRIBUTACAO'
      Size = 5
    end
    object fdqryREL_CUPOM_ITEMCFII_SITUACAO: TStringField
      FieldName = 'CFII_SITUACAO'
      Origin = 'CFII_SITUACAO'
      Size = 1
    end
    object fdqryREL_CUPOM_ITEMCFII_SUB_TOTAL: TBCDField
      FieldName = 'CFII_SUB_TOTAL'
      Origin = 'CFII_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryREL_CUPOM_ITEMCFII_ALIQUOTA: TBCDField
      FieldName = 'CFII_ALIQUOTA'
      Origin = 'CFII_ALIQUOTA'
      Precision = 18
      Size = 2
    end
    object fdqryREL_CUPOM_ITEMCFII_VALOR_DESCONTO: TBCDField
      FieldName = 'CFII_VALOR_DESCONTO'
      Origin = 'CFII_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_CUPOM_ITEMCFII_VALOR_ACRESCIMO: TBCDField
      FieldName = 'CFII_VALOR_ACRESCIMO'
      Origin = 'CFII_VALOR_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_CUPOM_ITEMCFII_DESCONTO_RATEADO: TBCDField
      FieldName = 'CFII_DESCONTO_RATEADO'
      Origin = 'CFII_DESCONTO_RATEADO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_CUPOM_ITEMCFII_ACRESCIMO_RATEADO: TBCDField
      FieldName = 'CFII_ACRESCIMO_RATEADO'
      Origin = 'CFII_ACRESCIMO_RATEADO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_CUPOM_ITEMCFII_INDICADOR_DESCONTO: TStringField
      FieldName = 'CFII_INDICADOR_DESCONTO'
      Origin = 'CFII_INDICADOR_DESCONTO'
      Size = 1
    end
    object fdqryREL_CUPOM_ITEMCFII_INDICADOR_ACRESCIMO: TStringField
      FieldName = 'CFII_INDICADOR_ACRESCIMO'
      Origin = 'CFII_INDICADOR_ACRESCIMO'
      Size = 1
    end
    object fdqryREL_CUPOM_ITEMCFII_DESC_ACRE: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'CFII_DESC_ACRE'
      Origin = 'CFII_DESC_ACRE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_CUPOM_ITEMCFII_TIPO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CFII_TIPO'
      Origin = 'CFII_TIPO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 1
    end
    object fdqryREL_CUPOM_ITEMCFII_PRODUTO_DIGITADO: TStringField
      FieldName = 'CFII_PRODUTO_DIGITADO'
      Origin = 'CFII_PRODUTO_DIGITADO'
    end
  end
  object frxdbdtstREL_CUPOM_ITEM: TfrxDBDataset
    UserName = 'frxDBDatasetREL_CUPOM_ITEM'
    CloseDataSource = False
    FieldAliases.Strings = (
      'CFII_EMPRESA=CFII_EMPRESA'
      'CFII_CUPOM_FISCAL=CFII_CUPOM_FISCAL'
      'CFII_SEQUENCIAL=CFII_SEQUENCIAL'
      'CFII_PRODUTO=CFII_PRODUTO'
      'PRD_DESCRICAO=PRD_DESCRICAO'
      'CFII_UNIDADE=CFII_UNIDADE'
      'CFII_QUANTIDADE=CFII_QUANTIDADE'
      'CFII_VOLUMES=CFII_VOLUMES'
      'CFII_VALOR_UNITARIO=CFII_VALOR_UNITARIO'
      'CFII_VALOR_TOTAL=CFII_VALOR_TOTAL'
      'CFII_TRIBUTACAO=CFII_TRIBUTACAO'
      'CFII_SITUACAO=CFII_SITUACAO'
      'CFII_SUB_TOTAL=CFII_SUB_TOTAL'
      'CFII_ALIQUOTA=CFII_ALIQUOTA'
      'CFII_VALOR_DESCONTO=CFII_VALOR_DESCONTO'
      'CFII_VALOR_ACRESCIMO=CFII_VALOR_ACRESCIMO'
      'CFII_DESCONTO_RATEADO=CFII_DESCONTO_RATEADO'
      'CFII_ACRESCIMO_RATEADO=CFII_ACRESCIMO_RATEADO'
      'CFII_INDICADOR_DESCONTO=CFII_INDICADOR_DESCONTO'
      'CFII_INDICADOR_ACRESCIMO=CFII_INDICADOR_ACRESCIMO'
      'CFII_DESC_ACRE=CFII_DESC_ACRE'
      'CFII_TIPO=CFII_TIPO'
      'CFII_PRODUTO_DIGITADO=CFII_PRODUTO_DIGITADO')
    DataSet = fdqryREL_CUPOM_ITEM
    BCDToCurrency = False
    Left = 584
    Top = 292
  end
  object frxrprtREL_CUPOM_SINTETICO: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 42495.603213634260000000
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
      '               '
      'begin'
      ''
      'end.')
    Left = 752
    Top = 32
    Datasets = <
      item
        DataSet = frxdbdtstREL_CUPOM
        DataSetName = 'frxDBDatasetREL_CUPOM'
      end
      item
        DataSet = frxdbdtstREL_CUPOM_ITEM
        DataSetName = 'frxDBDatasetREL_CUPOM_ITEM'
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
    object RelCupomFiscalSintetico: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 4.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 415.748300000000000000
        Width = 759.685530000000000000
        object Memo4: TfrxMemoView
          Top = 1.000000000000000000
          Width = 506.457020000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baRight
          Left = 684.094930000000000000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 245.669450000000000000
        Width = 759.685530000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstREL_CUPOM
        DataSetName = 'frxDBDatasetREL_CUPOM'
        PrintIfDetailEmpty = True
        RowCount = 0
        object Memo29: TfrxMemoView
          Align = baClient
          Width = 759.685530000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 759.685530000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object frxDBDatasetREL_CUPOMCFI_SITUACAO: TfrxMemoView
          Top = 1.889769880000017000
          Width = 71.811070000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_CUPOM
          DataSetName = 'frxDBDatasetREL_CUPOM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_CUPOM."CFI_SITUACAO"]')
          ParentFont = False
        end
        object frxDBDatasetREL_CUPOMCFI_ID: TfrxMemoView
          Left = 75.000000000000000000
          Top = 1.889769880000017000
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          DataField = 'CFI_ID'
          DataSet = frxdbdtstREL_CUPOM
          DataSetName = 'frxDBDatasetREL_CUPOM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_CUPOM."CFI_ID"]')
          ParentFont = False
        end
        object frxDBDatasetREL_CUPOMCFI_COO: TfrxMemoView
          Left = 141.000000000000000000
          Top = 1.889769880000017000
          Width = 64.251968500000000000
          Height = 15.118110240000000000
          DataField = 'CFI_COO'
          DataSet = frxdbdtstREL_CUPOM
          DataSetName = 'frxDBDatasetREL_CUPOM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_CUPOM."CFI_COO"]')
          ParentFont = False
        end
        object frxDBDatasetREL_CUPOMCFI_DT_EMISSAO: TfrxMemoView
          Left = 208.000000000000000000
          Top = 1.889769880000017000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataField = 'CFI_DT_EMISSAO'
          DataSet = frxdbdtstREL_CUPOM
          DataSetName = 'frxDBDatasetREL_CUPOM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_CUPOM."CFI_DT_EMISSAO"]')
          ParentFont = False
        end
        object frxDBDatasetREL_CUPOMCFI_VALOR_TOTAL: TfrxMemoView
          Left = 674.551330000000000000
          Top = 1.889769880000017000
          Width = 81.960730000000000000
          Height = 15.118110240000000000
          DataField = 'CFI_VALOR_TOTAL'
          DataSet = frxdbdtstREL_CUPOM
          DataSetName = 'frxDBDatasetREL_CUPOM'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_CUPOM."CFI_VALOR_TOTAL"]')
          ParentFont = False
        end
        object frxDBDatasetREL_CUPOMCLI_RSOCIAL_NOME: TfrxMemoView
          Left = 290.000000000000000000
          Top = 1.889769880000017000
          Width = 381.732530000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_CUPOM
          DataSetName = 'frxDBDatasetREL_CUPOM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetREL_CUPOM."CFI_CLIENTE">] - [<frxDBDatasetREL_CUPO' +
              'M."CLI_RSOCIAL_NOME">]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 370.393940000000000000
        Width = 759.685530000000000000
        object Memo28: TfrxMemoView
          Left = 541.984230000000000000
          Top = 3.779530000000079000
          Width = 113.385900000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total do Per'#237'odo:')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 655.653680000000000000
          Top = 3.779530000000022000
          Width = 100.858380000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_CUPOM
          DataSetName = 'frxDBDatasetREL_CUPOM'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetREL_CUPOM."CFI_VALOR_TOTAL">,MasterData1)]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 204.094620000000000000
        Width = 759.685530000000000000
        Condition = 'frxDBDatasetREL_CUPOM."ECF_DESCRICAO"'
        object frxDBDatasetREL_CUPOMECF_NUMERO_CX: TfrxMemoView
          Top = 1.700680000000005000
          Width = 751.456710000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_CUPOM
          DataSetName = 'frxDBDatasetREL_CUPOM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            
              'ECF: [<frxDBDatasetREL_CUPOM."ECF_NUMERO_SERIE">] - [<frxDBDatas' +
              'etREL_CUPOM."ECF_DESCRICAO">]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 287.244280000000000000
        Width = 759.685530000000000000
        object Memo2: TfrxMemoView
          Align = baClient
          Width = 759.685530000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 541.984230000000000000
          Top = 4.771490000000028000
          Width = 113.385900000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Total:')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 655.653680000000000000
          Top = 4.771490000000028000
          Width = 100.858380000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_CUPOM
          DataSetName = 'frxDBDatasetREL_CUPOM'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetREL_CUPOM."CFI_VALOR_TOTAL">,MasterData1)]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 125.480314960000000000
        Top = 18.897650000000000000
        Width = 759.685530000000000000
        object Memo7: TfrxMemoView
          Align = baClient
          Width = 759.685530000000000000
          Height = 125.480314960000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Align = baClient
          Width = 759.685530000000000000
          Height = 125.480314960000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          Left = 1.000000000000000000
          Top = 106.629870000000000000
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 397.850193540000000000
          Top = 34.818775590000000000
          Width = 359.055350000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vEndEmpresa1]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 397.850193540000000000
          Top = 64.054996059999990000
          Width = 359.055350000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vEndEmpresa2]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 1.000000000000000000
          Top = 3.582560000000001000
          Width = 389.291590000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 1.000000000000000000
          Top = 37.818800000000000000
          Width = 389.291590000000000000
          Height = 45.354360000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          Left = 1.000000000000000000
          Top = 87.834570000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo15: TfrxMemoView
          Left = 156.740260000000000000
          Top = 87.834613940000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo16: TfrxMemoView
          Left = 60.811070000000000000
          Top = 87.834613940000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo18: TfrxMemoView
          Left = 397.850637800000000000
          Top = 7.582560000000001000
          Width = 359.055118110000000000
          Height = 18.897637800000000000
          Memo.UTF8W = (
            '[vNomeEmpresa]')
        end
        object Memo17: TfrxMemoView
          Left = 194.535560000000000000
          Top = 87.834570000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo6: TfrxMemoView
          Top = 108.795149880000000000
          Width = 71.811070000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_CUPOM
          DataSetName = 'frxDBDatasetREL_CUPOM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Status')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 75.000000000000000000
          Top = 108.795149880000000000
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_CUPOM
          DataSetName = 'frxDBDatasetREL_CUPOM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 141.000000000000000000
          Top = 108.795149880000000000
          Width = 64.251968500000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_CUPOM
          DataSetName = 'frxDBDatasetREL_CUPOM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'N'#186' COO')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 208.000000000000000000
          Top = 108.795149880000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_CUPOM
          DataSetName = 'frxDBDatasetREL_CUPOM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Data Venda')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 674.551330000000000000
          Top = 108.795149880000000000
          Width = 81.960730000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_CUPOM
          DataSetName = 'frxDBDatasetREL_CUPOM'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Cupom')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 290.000000000000000000
          Top = 108.795149880000000000
          Width = 381.732530000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_CUPOM
          DataSetName = 'frxDBDatasetREL_CUPOM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Cliente')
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
  object fdqryREL_CUPOM_PGTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCupomFiscal
    SQL.Strings = (
      'select '
      '    tb_cupom_fiscal_parcela.cfip_empresa,'
      '    tb_cupom_fiscal_parcela.cfip_ecf,'
      '    tb_cupom_fiscal_parcela.cfip_cupom_fiscal,'
      '    tb_cupom_fiscal_parcela.cfip_parcela,'
      '    tb_cupom_fiscal_parcela.cfip_forma_pagto,'
      '    tb_cupom_fiscal_parcela.cfip_valor,'
      '    tb_cupom_fiscal_parcela.cfip_status,'
      '    tb_cupom_fiscal_parcela.cfip_especie_moeda,'
      '    tb_ecf_forma_pgto.ecff_descricao'
      'from tb_cupom_fiscal_parcela'
      
        '   left outer join tb_ecf_forma_pgto on (tb_cupom_fiscal_parcela' +
        '.cfip_empresa = tb_ecf_forma_pgto.ecff_empresa) and (tb_cupom_fi' +
        'scal_parcela.cfip_ecf = tb_ecf_forma_pgto.ecff_ecf)'
      'where'
      '   ('
      '      (tb_cupom_fiscal_parcela.cfip_empresa = :cfip_empresa)'
      '   )')
    Left = 584
    Top = 134
    ParamData = <
      item
        Name = 'CFIP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryREL_CUPOM_PGTOCFIP_EMPRESA: TIntegerField
      FieldName = 'CFIP_EMPRESA'
      Origin = 'CFIP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_CUPOM_PGTOCFIP_ECF: TIntegerField
      FieldName = 'CFIP_ECF'
      Origin = 'CFIP_ECF'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_CUPOM_PGTOCFIP_CUPOM_FISCAL: TIntegerField
      FieldName = 'CFIP_CUPOM_FISCAL'
      Origin = 'CFIP_CUPOM_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_CUPOM_PGTOCFIP_PARCELA: TIntegerField
      FieldName = 'CFIP_PARCELA'
      Origin = 'CFIP_PARCELA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_CUPOM_PGTOCFIP_FORMA_PAGTO: TIntegerField
      FieldName = 'CFIP_FORMA_PAGTO'
      Origin = 'CFIP_FORMA_PAGTO'
    end
    object fdqryREL_CUPOM_PGTOCFIP_VALOR: TBCDField
      FieldName = 'CFIP_VALOR'
      Origin = 'CFIP_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryREL_CUPOM_PGTOCFIP_STATUS: TStringField
      FieldName = 'CFIP_STATUS'
      Origin = 'CFIP_STATUS'
      Size = 2
    end
    object fdqryREL_CUPOM_PGTOCFIP_ESPECIE_MOEDA: TStringField
      FieldName = 'CFIP_ESPECIE_MOEDA'
      Origin = 'CFIP_ESPECIE_MOEDA'
      Size = 2
    end
    object fdqryREL_CUPOM_PGTOECFF_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ECFF_DESCRICAO'
      Origin = 'ECFF_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
  end
  object frxdbdtstREL_CUPOM_PGTO: TfrxDBDataset
    UserName = 'frxDBDatasetREL_CUPOM_PGTO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'CFIP_EMPRESA=CFIP_EMPRESA'
      'CFIP_ECF=CFIP_ECF'
      'CFIP_CUPOM_FISCAL=CFIP_CUPOM_FISCAL'
      'CFIP_PARCELA=CFIP_PARCELA'
      'CFIP_FORMA_PAGTO=CFIP_FORMA_PAGTO'
      'CFIP_VALOR=CFIP_VALOR'
      'CFIP_STATUS=CFIP_STATUS'
      'CFIP_ESPECIE_MOEDA=CFIP_ESPECIE_MOEDA'
      'ECFF_DESCRICAO=ECFF_DESCRICAO')
    DataSet = fdqryREL_CUPOM_PGTO
    BCDToCurrency = False
    Left = 584
    Top = 345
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
    Left = 752
    Top = 186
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
  object fdqryIMP_PROMISSORIAS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCupomFiscal
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_empresa,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_cliente,'
      '    tb_recebimento.rec_dt_vencimento,'
      '    tb_recebimento.rec_dt_emissao,'
      '    tb_recebimento.rec_origem,'
      '    tb_recebimento.rec_id_origem,'
      '    tb_recebimento.rec_documento,'
      
        '    ( coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_recebi' +
        'mento.rec_valor_desc_cartao, 0)- coalesce(tb_recebimento.rec_val' +
        'or_desconto, 0) + coalesce(tb_recebimento.rec_valor_acrescimo, 0' +
        ') ) as VALOR_DOCUMENTO,'
      '    tb_recebimento.rec_vendedor,'
      '    tb_vendedor.vdr_fantasia_apelido'
      'from tb_recebimento'
      
        '   left outer join tb_vendedor on (tb_recebimento.rec_empresa = ' +
        'tb_vendedor.vdr_empresa) and (tb_recebimento.rec_vendedor = tb_v' +
        'endedor.vdr_id)'
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_origem = '#39'CP.FISCAL'#39')'
      '   and '
      '      (tb_recebimento.rec_id_origem = :rec_id_origem)'
      '   and '
      '      (tb_recebimento.rec_status = '#39'AB'#39')'
      '   )'
      'order by tb_recebimento.rec_id')
    Left = 752
    Top = 134
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REC_ID_ORIGEM'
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
    object fdqryIMP_PROMISSORIASREC_DT_EMISSAO: TDateField
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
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
    object fdqryIMP_PROMISSORIASREC_VENDEDOR: TIntegerField
      FieldName = 'REC_VENDEDOR'
      Origin = 'REC_VENDEDOR'
    end
    object fdqryIMP_PROMISSORIASVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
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
    Left = 752
    Top = 240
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
    ReportOptions.LastChange = 42600.726432592600000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      ''
      'begin'
      ''
      'end.')
    ShowProgress = False
    Left = 752
    Top = 293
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
        Value = ''
      end
      item
        Name = 'vDadosEmpresa'
        Value = ''
      end
      item
        Name = 'vRazaoSocial'
        Value = ''
      end
      item
        Name = 'vCNPJ'
        Value = ''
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
          Width = 468.661720000001000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            
              'pagarei por esta '#250'nica via de NOTA PRONISS'#211'RIA emitida por compu' +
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
  object fdqryLISTA_CUPOM_PGTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCupomFiscal
    SQL.Strings = (
      'select '
      '    tb_cupom_fiscal_parcela.cfip_empresa,'
      '    tb_cupom_fiscal_parcela.cfip_ecf,'
      '    tb_cupom_fiscal_parcela.cfip_cupom_fiscal,'
      '    tb_cupom_fiscal_parcela.cfip_parcela,'
      '    tb_cupom_fiscal_parcela.cfip_forma_pagto,'
      '    tb_cupom_fiscal_parcela.cfip_valor,'
      '    tb_cupom_fiscal_parcela.cfip_status,'
      '    tb_cupom_fiscal_parcela.cfip_especie_moeda,'
      '    upper(tb_ecf_forma_pgto.ecff_descricao) as ecff_descricao'
      'from tb_cupom_fiscal_parcela'
      
        '   left outer join tb_ecf_forma_pgto on (tb_cupom_fiscal_parcela' +
        '.cfip_empresa = tb_ecf_forma_pgto.ecff_empresa) and (tb_cupom_fi' +
        'scal_parcela.cfip_ecf = tb_ecf_forma_pgto.ecff_ecf) and (tb_cupo' +
        'm_fiscal_parcela.cfip_forma_pagto = tb_ecf_forma_pgto.ecff_id)'
      'where'
      '   ('
      '      (tb_cupom_fiscal_parcela.cfip_empresa = :cfip_empresa)'
      '    and'
      
        '      (tb_cupom_fiscal_parcela.cfip_cupom_fiscal = :cfiP_cupom_f' +
        'iscal)'
      '   )')
    Left = 240
    Top = 240
    ParamData = <
      item
        Name = 'CFIP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CFIP_CUPOM_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CUPOM_PGTOECFF_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Forma Pgto'
      FieldName = 'ECFF_DESCRICAO'
      Origin = 'ECFF_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_CUPOM_PGTOCFIP_VALOR: TBCDField
      DisplayLabel = 'Valor R$'
      FieldName = 'CFIP_VALOR'
      Origin = 'CFIP_VALOR'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_CUPOM_PGTO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CUPOM_PGTO
    Left = 240
    Top = 293
  end
  object fdqryREL_CUPOM_RESUMO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCupomFiscal
    SQL.Strings = (
      'select'
      '    tb_cupom_fiscal_item.cfii_tributacao,'
      '    tb_cupom_fiscal_item.cfii_situacao,'
      
        '    sum(coalesce(tb_cupom_fiscal_item.cfii_sub_total, 0)) as cfi' +
        'i_sub_total,'
      
        '    sum(coalesce(tb_cupom_fiscal_item.cfii_valor_total, 0)) as c' +
        'fii_valor_total'
      'from tb_cupom_fiscal_item'
      
        '   left outer join tb_cupom_fiscal on (tb_cupom_fiscal_item.cfii' +
        '_empresa = tb_cupom_fiscal.cfi_empresa) and (tb_cupom_fiscal_ite' +
        'm.cfii_cupom_fiscal = tb_cupom_fiscal.cfi_id)'
      'where '
      '   ('
      '      (tb_cupom_fiscal_item.cfii_empresa = :cfii_empresa)'
      '   )'
      'group by tb_cupom_fiscal_item.cfii_tributacao,'
      '         tb_cupom_fiscal_item.cfii_situacao'
      '')
    Left = 584
    Top = 186
    ParamData = <
      item
        Name = 'CFII_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryREL_CUPOM_RESUMOCFII_TRIBUTACAO: TStringField
      FieldName = 'CFII_TRIBUTACAO'
      Origin = 'CFII_TRIBUTACAO'
      Size = 5
    end
    object fdqryREL_CUPOM_RESUMOCFII_SITUACAO: TStringField
      FieldName = 'CFII_SITUACAO'
      Origin = 'CFII_SITUACAO'
      Size = 1
    end
    object fdqryREL_CUPOM_RESUMOCFII_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'CFII_VALOR_TOTAL'
      Origin = 'CFII_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object frxdbREL_CUPOM_RESUMO: TfrxDBDataset
    UserName = 'frxDBDatasetREL_CUPOM_RESUMO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'CFII_TRIBUTACAO=CFII_TRIBUTACAO'
      'CFII_SITUACAO=CFII_SITUACAO'
      'CFII_VALOR_TOTAL=CFII_VALOR_TOTAL')
    DataSet = fdqryREL_CUPOM_RESUMO
    BCDToCurrency = False
    Left = 584
    Top = 396
  end
end
