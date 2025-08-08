object DMCupomFiscal: TDMCupomFiscal
  OldCreateOrder = False
  Height = 557
  Width = 1043
  object fdqryTB_CUPOM_FISCAL: TFDQuery
    AutoCalcFields = False
    OnCalcFields = fdqryTB_CUPOM_FISCALCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCupomFiscal
    SQL.Strings = (
      'select '
      '    tb_cupom_fiscal.cfi_empresa,'
      '    tb_cupom_fiscal.cfi_ecf,'
      '    tb_cupom_fiscal.cfi_id,'
      '    tb_cupom_fiscal.cfi_dt_emissao,'
      '    tb_cupom_fiscal.cfi_dt_lancamento,'
      '    tb_cupom_fiscal.cfi_situacao,'
      '    tb_cupom_fiscal.cfi_nrcupom,'
      '    tb_cupom_fiscal.cfi_cliente,'
      '    tb_cupom_fiscal.cfi_nr_itens,'
      '    tb_cupom_fiscal.cfi_nr_parcelas,'
      '    tb_cupom_fiscal.cfi_observacao,'
      '    tb_cupom_fiscal.cfi_ccf,'
      '    tb_cupom_fiscal.cfi_coo,'
      '    tb_cupom_fiscal.cfi_md5,'
      '    tb_cupom_fiscal.cfi_vendedor,'
      '    tb_cupom_fiscal.cfi_indicador_desconto,'
      '    tb_cupom_fiscal.cfi_indicador_acrescimo,'
      '    tb_cupom_fiscal.cfi_sub_total,'
      '    tb_cupom_fiscal.cfi_valor_parcela,'
      '    tb_cupom_fiscal.cfi_valor_parcelado,'
      '    tb_cupom_fiscal.cfi_acrescimo_valor,'
      '    tb_cupom_fiscal.cfi_desconto_valor,'
      '    tb_cupom_fiscal.cfi_valor_total,'
      '    tb_cupom_fiscal.cfi_valor_troco,'
      '    tb_cupom_fiscal.cfi_valor_pago,'
      '    tb_cupom_fiscal.cfi_imposto_total,'
      '    tb_cupom_fiscal.cfi_imposto_estadual,'
      '    tb_cupom_fiscal.cfi_imposto_municipal,'
      '    tb_cupom_fiscal.cfi_nr_comanda,'
      '    tb_cupom_fiscal.cfi_nr_orcamento,'
      '    tb_cupom_fiscal.cfi_nr_nf,'
      '    tb_cupom_fiscal.cfi_nr_nf_data,'
      '    tb_cupom_fiscal.cfi_status_importacao,'
      '    tb_cupom_fiscal.cfi_usuario,'
      '    tb_cupom_fiscal.cfi_desconto_total,'
      '    tb_cupom_fiscal.cfi_acrescimo_total'
      'from tb_cupom_fiscal'
      'where '
      '   ('
      '      (tb_cupom_fiscal.cfi_empresa = :cfi_empresa)'
      '   and '
      '      (tb_cupom_fiscal.cfi_ecf = :cfi_ecf)'
      '   and '
      '      (tb_cupom_fiscal.cfi_id = :cfi_id)'
      '   )')
    Left = 203
    Top = 24
    ParamData = <
      item
        Name = 'CFI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CFI_ECF'
        DataType = ftInteger
        ParamType = ptInput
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
    object fdqryTB_CUPOM_FISCALCFI_ECF: TIntegerField
      FieldName = 'CFI_ECF'
      Origin = 'CFI_ECF'
    end
    object fdqryTB_CUPOM_FISCALCFI_ID: TIntegerField
      FieldName = 'CFI_ID'
      Origin = 'CFI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CUPOM_FISCALCFI_DT_EMISSAO: TDateField
      FieldName = 'CFI_DT_EMISSAO'
      Origin = 'CFI_DT_EMISSAO'
    end
    object fdqryTB_CUPOM_FISCALCFI_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'CFI_DT_LANCAMENTO'
      Origin = 'CFI_DT_LANCAMENTO'
    end
    object fdqryTB_CUPOM_FISCALCFI_SITUACAO: TStringField
      FieldName = 'CFI_SITUACAO'
      Origin = 'CFI_SITUACAO'
      Size = 1
    end
    object fdqryTB_CUPOM_FISCALCFI_NRCUPOM: TStringField
      FieldName = 'CFI_NRCUPOM'
      Origin = 'CFI_NRCUPOM'
      Required = True
      Size = 10
    end
    object fdqryTB_CUPOM_FISCALCFI_CLIENTE: TIntegerField
      FieldName = 'CFI_CLIENTE'
      Origin = 'CFI_CLIENTE'
    end
    object fdqryTB_CUPOM_FISCALCFI_NR_ITENS: TBCDField
      FieldName = 'CFI_NR_ITENS'
      Origin = 'CFI_NR_ITENS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CUPOM_FISCALCFI_NR_PARCELAS: TIntegerField
      FieldName = 'CFI_NR_PARCELAS'
      Origin = 'CFI_NR_PARCELAS'
    end
    object fdqryTB_CUPOM_FISCALCFI_OBSERVACAO: TStringField
      FieldName = 'CFI_OBSERVACAO'
      Origin = 'CFI_OBSERVACAO'
      Size = 100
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
    object fdqryTB_CUPOM_FISCALCFI_MD5: TStringField
      FieldName = 'CFI_MD5'
      Origin = 'CFI_MD5'
      Size = 50
    end
    object fdqryTB_CUPOM_FISCALCFI_VENDEDOR: TIntegerField
      FieldName = 'CFI_VENDEDOR'
      Origin = 'CFI_VENDEDOR'
    end
    object fdqryTB_CUPOM_FISCALCFI_INDICADOR_DESCONTO: TStringField
      FieldName = 'CFI_INDICADOR_DESCONTO'
      Origin = 'CFI_INDICADOR_DESCONTO'
      Size = 1
    end
    object fdqryTB_CUPOM_FISCALCFI_INDICADOR_ACRESCIMO: TStringField
      FieldName = 'CFI_INDICADOR_ACRESCIMO'
      Origin = 'CFI_INDICADOR_ACRESCIMO'
      Size = 1
    end
    object fdqryTB_CUPOM_FISCALCFI_SUB_TOTAL: TBCDField
      FieldName = 'CFI_SUB_TOTAL'
      Origin = 'CFI_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CUPOM_FISCALCFI_VALOR_PARCELA: TBCDField
      FieldName = 'CFI_VALOR_PARCELA'
      Origin = 'CFI_VALOR_PARCELA'
      Precision = 18
      Size = 3
    end
    object fdqryTB_CUPOM_FISCALCFI_VALOR_PARCELADO: TBCDField
      FieldName = 'CFI_VALOR_PARCELADO'
      Origin = 'CFI_VALOR_PARCELADO'
      Precision = 18
      Size = 3
    end
    object fdqryTB_CUPOM_FISCALCFI_ACRESCIMO_VALOR: TBCDField
      FieldName = 'CFI_ACRESCIMO_VALOR'
      Origin = 'CFI_ACRESCIMO_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CUPOM_FISCALCFI_DESCONTO_VALOR: TBCDField
      FieldName = 'CFI_DESCONTO_VALOR'
      Origin = 'CFI_DESCONTO_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CUPOM_FISCALCFI_VALOR_TOTAL: TBCDField
      FieldName = 'CFI_VALOR_TOTAL'
      Origin = 'CFI_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CUPOM_FISCALCFI_VALOR_TROCO: TBCDField
      FieldName = 'CFI_VALOR_TROCO'
      Origin = 'CFI_VALOR_TROCO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CUPOM_FISCALCFI_IMPOSTO_TOTAL: TBCDField
      FieldName = 'CFI_IMPOSTO_TOTAL'
      Origin = 'CFI_IMPOSTO_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CUPOM_FISCALCFI_VALOR_PAGO: TBCDField
      FieldName = 'CFI_VALOR_PAGO'
      Origin = 'CFI_VALOR_PAGO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CUPOM_FISCALCFI_STATUS_IMPORTACAO: TStringField
      FieldName = 'CFI_STATUS_IMPORTACAO'
      Origin = 'CFI_STATUS_IMPORTACAO'
      Size = 1
    end
    object fdqryTB_CUPOM_FISCALCFI_NR_COMANDA: TIntegerField
      FieldName = 'CFI_NR_COMANDA'
      Origin = 'CFI_NR_COMANDA'
    end
    object fdqryTB_CUPOM_FISCALCFI_NR_ORCAMENTO: TIntegerField
      FieldName = 'CFI_NR_ORCAMENTO'
      Origin = 'CFI_NR_ORCAMENTO'
    end
    object fdqryTB_CUPOM_FISCALCFI_NR_NF: TIntegerField
      FieldName = 'CFI_NR_NF'
      Origin = 'CFI_NR_NF'
    end
    object fdqryTB_CUPOM_FISCALCFI_USUARIO: TIntegerField
      FieldName = 'CFI_USUARIO'
      Origin = 'CFI_USUARIO'
    end
    object fdqryTB_CUPOM_FISCALCFI_DESCONTO_TOTAL: TBCDField
      FieldName = 'CFI_DESCONTO_TOTAL'
      Origin = 'CFI_DESCONTO_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CUPOM_FISCALCFI_ACRESCIMO_TOTAL: TBCDField
      FieldName = 'CFI_ACRESCIMO_TOTAL'
      Origin = 'CFI_ACRESCIMO_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CUPOM_FISCALCFI_IMPOSTO_ESTADUAL: TBCDField
      FieldName = 'CFI_IMPOSTO_ESTADUAL'
      Origin = 'CFI_IMPOSTO_ESTADUAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CUPOM_FISCALCFI_IMPOSTO_MUNICIPAL: TBCDField
      FieldName = 'CFI_IMPOSTO_MUNICIPAL'
      Origin = 'CFI_IMPOSTO_MUNICIPAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CUPOM_FISCALFC_TOTAL_CUPOM: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_CUPOM'
    end
    object fdqryTB_CUPOM_FISCALFC_VOLUME: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VOLUME'
    end
    object fdqryTB_CUPOM_FISCALFC_TOTAL_PAGO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_PAGO'
    end
    object fdqryTB_CUPOM_FISCALFC_VALOR_TROCO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_TROCO'
    end
    object fdqryTB_CUPOM_FISCALFC_VALOR_FALTA: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_FALTA'
    end
    object fdqryTB_CUPOM_FISCALFC_SUBTOTAL_CUPOM: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_SUBTOTAL_CUPOM'
    end
    object fdqryTB_CUPOM_FISCALFC_TOTAL_IMPOSTO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_IMPOSTO'
    end
    object fdqryTB_CUPOM_FISCALFC_TOTAL_ESTADUAL: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_ESTADUAL'
    end
    object fdqryTB_CUPOM_FISCALFC_TOTAL_MUNICIPAL: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_MUNICIPAL'
    end
    object fdqryTB_CUPOM_FISCALCFI_NR_NF_DATA: TDateField
      FieldName = 'CFI_NR_NF_DATA'
      Origin = 'CFI_NR_NF_DATA'
    end
  end
  object fdqryTB_CUPOM_FISCAL_ITEM: TFDQuery
    IndexFieldNames = 'CFII_SEQUENCIAL'
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCupomFiscal
    SQL.Strings = (
      'select '
      '    tb_cupom_fiscal_item.cfii_empresa,'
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
      '    tb_cupom_fiscal_item.cfii_imposto_valor,    '
      '    tb_cupom_fiscal_item.cfii_imposto_estadual,'
      '    tb_cupom_fiscal_item.cfii_imposto_municipal,'
      '    tb_cupom_fiscal_item.cfii_icms_valor,'
      '    tb_cupom_fiscal_item.cfii_status_item'
      'from tb_cupom_fiscal_item'
      'where '
      '   ('
      '      (tb_cupom_fiscal_item.cfii_empresa = :cfii_empresa)'
      '   and '
      
        '      (tb_cupom_fiscal_item.cfii_cupom_fiscal = :cfii_cupom_fisc' +
        'al)'
      '   and'
      '      (tb_cupom_fiscal_item.cfii_sequencial = :cfii_sequencial)'
      '   )')
    Left = 203
    Top = 123
    ParamData = <
      item
        Name = 'CFII_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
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
    object fdqryTB_CUPOM_FISCAL_ITEMCFII_VALOR_TOTAL: TBCDField
      FieldName = 'CFII_VALOR_TOTAL'
      Origin = 'CFII_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CUPOM_FISCAL_ITEMCFII_INDICADOR_DESCONTO: TStringField
      FieldName = 'CFII_INDICADOR_DESCONTO'
      Origin = 'CFII_INDICADOR_DESCONTO'
      Size = 1
    end
    object fdqryTB_CUPOM_FISCAL_ITEMCFII_INDICADOR_ACRESCIMO: TStringField
      FieldName = 'CFII_INDICADOR_ACRESCIMO'
      Origin = 'CFII_INDICADOR_ACRESCIMO'
      Size = 1
    end
    object fdqryTB_CUPOM_FISCAL_ITEMCFII_VALOR_DESCONTO: TBCDField
      FieldName = 'CFII_VALOR_DESCONTO'
      Origin = 'CFII_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CUPOM_FISCAL_ITEMCFII_VALOR_ACRESCIMO: TBCDField
      FieldName = 'CFII_VALOR_ACRESCIMO'
      Origin = 'CFII_VALOR_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CUPOM_FISCAL_ITEMCFII_TRIBUTACAO: TStringField
      FieldName = 'CFII_TRIBUTACAO'
      Origin = 'CFII_TRIBUTACAO'
      Size = 5
    end
    object fdqryTB_CUPOM_FISCAL_ITEMCFII_ALIQUOTA: TBCDField
      FieldName = 'CFII_ALIQUOTA'
      Origin = 'CFII_ALIQUOTA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CUPOM_FISCAL_ITEMCFII_PRODUTO_DIGITADO: TStringField
      FieldName = 'CFII_PRODUTO_DIGITADO'
      Origin = 'CFII_PRODUTO_DIGITADO'
    end
    object fdqryTB_CUPOM_FISCAL_ITEMCFII_IMPOSTO_VALOR: TBCDField
      FieldName = 'CFII_IMPOSTO_VALOR'
      Origin = 'CFII_IMPOSTO_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CUPOM_FISCAL_ITEMCFII_ICMS_VALOR: TBCDField
      FieldName = 'CFII_ICMS_VALOR'
      Origin = 'CFII_ICMS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CUPOM_FISCAL_ITEMCFII_IMPOSTO_ESTADUAL: TBCDField
      FieldName = 'CFII_IMPOSTO_ESTADUAL'
      Origin = 'CFII_IMPOSTO_ESTADUAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CUPOM_FISCAL_ITEMCFII_IMPOSTO_MUNICIPAL: TBCDField
      FieldName = 'CFII_IMPOSTO_MUNICIPAL'
      Origin = 'CFII_IMPOSTO_MUNICIPAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CUPOM_FISCAL_ITEMCFII_STATUS_ITEM: TStringField
      FieldName = 'CFII_STATUS_ITEM'
      Origin = 'CFII_STATUS_ITEM'
      Size = 1
    end
  end
  object dsTB_CUPOM_FISCAL: TDataSource
    AutoEdit = False
    DataSet = fdqryTB_CUPOM_FISCAL
    Left = 203
    Top = 73
  end
  object fdqryTB_CUPOM_FISCAL_PARCELA: TFDQuery
    IndexFieldNames = 'CFIP_PARCELA'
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
      '    tb_cupom_fiscal_parcela.cfip_especie_moeda'
      'from tb_cupom_fiscal_parcela'
      'where '
      '   ('
      '      (tb_cupom_fiscal_parcela.cfip_empresa = :cfip_empresa)'
      '   and '
      '      (tb_cupom_fiscal_parcela.cfip_ecf = :cfip_ecf)'
      '   and '
      
        '      (tb_cupom_fiscal_parcela.cfip_cupom_fiscal = :cfip_cupom_f' +
        'iscal)'
      '   )'
      'order by tb_cupom_fiscal_parcela.cfip_empresa,'
      '    tb_cupom_fiscal_parcela.cfip_ecf,'
      '    tb_cupom_fiscal_parcela.cfip_cupom_fiscal,'
      '    tb_cupom_fiscal_parcela.cfip_parcela')
    Left = 203
    Top = 223
    ParamData = <
      item
        Name = 'CFIP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CFIP_ECF'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CFIP_CUPOM_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_CUPOM_FISCAL_PARCELACFIP_EMPRESA: TIntegerField
      FieldName = 'CFIP_EMPRESA'
      Origin = 'CFIP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CUPOM_FISCAL_PARCELACFIP_ECF: TIntegerField
      FieldName = 'CFIP_ECF'
      Origin = 'CFIP_ECF'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CUPOM_FISCAL_PARCELACFIP_CUPOM_FISCAL: TIntegerField
      FieldName = 'CFIP_CUPOM_FISCAL'
      Origin = 'CFIP_CUPOM_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CUPOM_FISCAL_PARCELACFIP_PARCELA: TIntegerField
      FieldName = 'CFIP_PARCELA'
      Origin = 'CFIP_PARCELA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CUPOM_FISCAL_PARCELACFIP_FORMA_PAGTO: TIntegerField
      FieldName = 'CFIP_FORMA_PAGTO'
      Origin = 'CFIP_FORMA_PAGTO'
    end
    object fdqryTB_CUPOM_FISCAL_PARCELACFIP_VALOR: TBCDField
      FieldName = 'CFIP_VALOR'
      Origin = 'CFIP_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CUPOM_FISCAL_PARCELACFIP_STATUS: TStringField
      FieldName = 'CFIP_STATUS'
      Origin = 'CFIP_STATUS'
      Size = 2
    end
    object fdqryTB_CUPOM_FISCAL_PARCELACFIP_ESPECIE_MOEDA: TStringField
      FieldName = 'CFIP_ESPECIE_MOEDA'
      Origin = 'CFIP_ESPECIE_MOEDA'
      Size = 2
    end
  end
  object fdqryPESQUISA_CUPOM_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCupomFiscal
    SQL.Strings = (
      'select '
      '    tb_cupom_fiscal_item.cfii_empresa,'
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
      
        '      (tb_cupom_fiscal_item.cfii_cupom_fiscal = :cfii_cupom_fisc' +
        'al)'
      '   and '
      '      (tb_cupom_fiscal_item.cfii_produto = :cfii_produto) '
      '   and'
      '      (tb_cupom_fiscal_item.cfii_situacao = '#39'A'#39') '
      '   )')
    Left = 375
    Top = 24
    ParamData = <
      item
        Name = 'CFII_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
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
      DisplayFormat = ',0.00##'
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
      DisplayFormat = ',0.00'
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
  object ECFImpressora: TACBrECF
    QuebraLinhaRodape = True
    Porta = 'COM1'
    ReTentar = False
    MsgAguarde = 'Aguardando a resposta da Impressora: %d segundos'
    MsgTrabalhando = 'Impressora est'#225' trabalhando'
    ExibeMensagem = False
    BloqueiaMouseTeclado = False
    MsgRelatorio = 'Imprimindo %s  %d'#170' Via '
    MsgPausaRelatorio = 'Destaque a %d'#170' via, <ENTER> proxima, %d seg.'
    MaxLinhasBuffer = 3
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
    RFD = ECFRFD
    EAD = ECFEAD
    ConfigBarras.MostrarCodigo = True
    ConfigBarras.LarguraLinha = 0
    ConfigBarras.Altura = 0
    ConfigBarras.Margem = 0
    InfoRodapeCupom.Imposto.ModoCompacto = False
    Left = 64
    Top = 73
  end
  object ECFAAC: TACBrAAC
    IdentPAF.Paf.TipoFuncionamento = tpfStandAlone
    IdentPAF.Paf.TipoDesenvolvimento = tpdComercializavel
    IdentPAF.Paf.IntegracaoPAFECF = tpiRetaguarda
    IdentPAF.Paf.RealizaPreVenda = False
    IdentPAF.Paf.RealizaDAVECF = False
    IdentPAF.Paf.RealizaDAVNaoFiscal = False
    IdentPAF.Paf.RealizaDAVOS = False
    IdentPAF.Paf.DAVConfAnexoII = False
    IdentPAF.Paf.RealizaLancamentoMesa = False
    IdentPAF.Paf.IndiceTecnicoProd = False
    IdentPAF.Paf.BarSimilarECFRestaurante = False
    IdentPAF.Paf.BarSimilarECFComum = False
    IdentPAF.Paf.BarSimilarBalanca = False
    IdentPAF.Paf.UsaImpressoraNaoFiscal = False
    IdentPAF.Paf.DAVDiscrFormula = False
    IdentPAF.Paf.ImpedeVendaVlrZero = False
    IdentPAF.Paf.AcumulaVolumeDiario = False
    IdentPAF.Paf.ArmazenaEncerranteIniFinal = False
    IdentPAF.Paf.EmiteContrEncerrAposREDZLEIX = False
    IdentPAF.Paf.IntegradoComBombas = False
    IdentPAF.Paf.CriaAbastDivergEncerrante = False
    IdentPAF.Paf.CadastroPlacaBomba = False
    IdentPAF.Paf.TransportePassageiro = False
    IdentPAF.Paf.TotalizaValoresLista = False
    IdentPAF.Paf.TransfPreVenda = False
    IdentPAF.Paf.TransfDAV = False
    IdentPAF.Paf.RecompoeGT = False
    IdentPAF.Paf.RecompoeNumSerie = False
    IdentPAF.Paf.EmitePED = False
    IdentPAF.Paf.CupomMania = False
    IdentPAF.Paf.MinasLegal = False
    IdentPAF.Paf.NotaLegalDF = False
    IdentPAF.Paf.ParaibaLegal = False
    IdentPAF.Paf.TrocoEmCartao = False
    OnGetChave = ECFAACGetChave
    Left = 64
    Top = 123
  end
  object ECFEAD: TACBrEAD
    OnGetChavePrivada = ECFEADGetChavePrivada
    OnGetChavePublica = ECFEADGetChavePublica
    Left = 64
    Top = 173
  end
  object ECFRFD: TACBrRFD
    ECF = ECFImpressora
    Left = 64
    Top = 223
  end
  object ECFPAF: TACBrPAF
    LinesBuffer = 1000
    Path = 'C:\Program Files (x86)\Embarcadero\RAD Studio\12.0\bin\'
    EAD = ECFEAD
    AAC = ECFAAC
    OnPAFGetKeyRSA = ECFPAFPAFGetKeyRSA
    Left = 64
    Top = 274
  end
  object fdqryPESQUISA_FORMA_PGTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCupomFiscal
    SQL.Strings = (
      'select '
      '    tb_ecf_forma_pgto.ecff_empresa,'
      '    tb_ecf_forma_pgto.ecff_ecf,'
      '    tb_ecf_forma_pgto.ecff_id,'
      '    tb_ecf_forma_pgto.ecff_indice,'
      '    tb_ecf_forma_pgto.ecff_descricao,'
      '    tb_ecf_forma_pgto.ecff_tef,'
      '    tb_ecf_forma_pgto.ecff_status,'
      '    tb_ecf_forma_pgto.ecff_padrao,    '
      '    tb_ecf_forma_pgto.ecff_vinculado,'
      '    tb_ecf_forma_pgto.ecff_especie_moeda,'
      '    tb_ecf_forma_pgto.ecff_parcelar,'
      '    tb_ecf_forma_pgto.ecff_max_parcelar'
      'from tb_ecf_forma_pgto'
      'where '
      '   ('
      '      (tb_ecf_forma_pgto.ecff_empresa = :ecff_empresa)'
      '   and'
      '      (tb_ecf_forma_pgto.ecff_ecf = :ecff_ecf)'
      '   and'
      '      (tb_ecf_forma_pgto.ecff_status = '#39'A'#39')     '
      '   )'
      
        'order by tb_ecf_forma_pgto.ecff_padrao desc, tb_ecf_forma_pgto.e' +
        'cff_descricao')
    Left = 375
    Top = 223
    ParamData = <
      item
        Name = 'ECFF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ECFF_ECF'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPESQUISA_FORMA_PGTOECFF_EMPRESA: TIntegerField
      FieldName = 'ECFF_EMPRESA'
      Origin = 'ECFF_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_FORMA_PGTOECFF_ECF: TIntegerField
      FieldName = 'ECFF_ECF'
      Origin = 'ECFF_ECF'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_FORMA_PGTOECFF_ID: TIntegerField
      FieldName = 'ECFF_ID'
      Origin = 'ECFF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_FORMA_PGTOECFF_DESCRICAO: TStringField
      DisplayWidth = 30
      FieldName = 'ECFF_DESCRICAO'
      Origin = 'ECFF_DESCRICAO'
      Size = 50
    end
    object fdqryPESQUISA_FORMA_PGTOECFF_TEF: TStringField
      FieldName = 'ECFF_TEF'
      Origin = 'ECFF_TEF'
      Size = 1
    end
    object fdqryPESQUISA_FORMA_PGTOECFF_STATUS: TStringField
      FieldName = 'ECFF_STATUS'
      Origin = 'ECFF_STATUS'
      Size = 1
    end
    object fdqryPESQUISA_FORMA_PGTOECFF_PADRAO: TStringField
      FieldName = 'ECFF_PADRAO'
      Origin = 'ECFF_PADRAO'
      Size = 1
    end
    object fdqryPESQUISA_FORMA_PGTOECFF_VINCULADO: TStringField
      FieldName = 'ECFF_VINCULADO'
      Origin = 'ECFF_VINCULADO'
      Size = 1
    end
    object fdqryPESQUISA_FORMA_PGTOECFF_ESPECIE_MOEDA: TStringField
      FieldName = 'ECFF_ESPECIE_MOEDA'
      Origin = 'ECFF_ESPECIE_MOEDA'
      Size = 2
    end
    object fdqryPESQUISA_FORMA_PGTOECFF_PARCELAR: TStringField
      FieldName = 'ECFF_PARCELAR'
      Origin = 'ECFF_PARCELAR'
      Size = 1
    end
    object fdqryPESQUISA_FORMA_PGTOECFF_MAX_PARCELAR: TIntegerField
      FieldName = 'ECFF_MAX_PARCELAR'
      Origin = 'ECFF_MAX_PARCELAR'
    end
    object fdqryPESQUISA_FORMA_PGTOECFF_INDICE: TStringField
      FieldName = 'ECFF_INDICE'
      Origin = 'ECFF_INDICE'
      Required = True
      Size = 2
    end
  end
  object dsPESQUISA_FORMA_PGTO: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_FORMA_PGTO
    Left = 375
    Top = 274
  end
  object dsPESQUISA_CUPOM_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_CUPOM_ITEM
    Left = 375
    Top = 73
  end
  object fdqryPESQUISA_CLIENTE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCupomFiscal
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
      '    tb_cliente.cli_especial,'
      '    tb_cliente.cli_esp_percentual_desconto,'
      
        '    coalesce(tb_vendedor.vdr_fantasia_apelido, tb_vendedor.vdr_f' +
        'antasia_apelido) as vdr_fantasia_apelido,'
      '    (select '
      '         sum(tb_recebimento.rec_valor)'
      '     from tb_recebimento'
      '     where'
      '        ('
      '           (tb_recebimento.rec_empresa = tb_cliente.cli_empresa)'
      '         and'
      '           (tb_recebimento.rec_cliente = tb_cliente.cli_id)'
      '         and'
      '           (tb_recebimento.rec_dt_vencimento < current_date)'
      '         and'
      '           ((tb_recebimento.rec_status = '#39'AB'#39')'
      '         or'
      '            (tb_recebimento.rec_status = '#39'PB'#39')'
      '         or'
      '            (tb_recebimento.rec_status = '#39'BL'#39')'
      '           )'
      '        )'
      '    ) as Valor_Vencido,'
      '    (select '
      '         sum(tb_recebimento.rec_valor)'
      '     from tb_recebimento'
      '     where'
      '        ('
      '           (tb_recebimento.rec_empresa = tb_cliente.cli_empresa)'
      '         and'
      '           (tb_recebimento.rec_cliente = tb_cliente.cli_id)'
      '         and'
      '           ((tb_recebimento.rec_status = '#39'AB'#39')'
      '         or'
      '            (tb_recebimento.rec_status = '#39'PB'#39')'
      '         or'
      '            (tb_recebimento.rec_status = '#39'BL'#39')'
      '           )'
      '        )'
      '    ) as Debito_Cliente'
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
      '      (tb_cliente.cli_id <> :cli_id)      '
      '   and'
      '      (tb_cliente.cli_status = '#39'A'#39')'
      '   )'
      'order by tb_cliente.cli_rsocial_nome')
    Left = 375
    Top = 321
    ParamData = <
      item
        Name = 'CLI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CLI_ID'
        DataType = ftInteger
        ParamType = ptInput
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
    object fdqryPESQUISA_CLIENTEVALOR_VENCIDO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_VENCIDO'
      Origin = 'VALOR_VENCIDO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_CLIENTEDEBITO_CLIENTE: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'DEBITO_CLIENTE'
      Origin = 'DEBITO_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_CLIENTECLI_ESPECIAL: TStringField
      FieldName = 'CLI_ESPECIAL'
      Origin = 'CLI_ESPECIAL'
      Size = 1
    end
    object fdqryPESQUISA_CLIENTECLI_ESP_PERCENTUAL_DESCONTO: TBCDField
      FieldName = 'CLI_ESP_PERCENTUAL_DESCONTO'
      Origin = 'CLI_ESP_PERCENTUAL_DESCONTO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsPESQUISA_CLIENTE: TDataSource
    DataSet = fdqryPESQUISA_CLIENTE
    Left = 375
    Top = 370
  end
  object fdqryTB_REDUCAO_Z: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCupomFiscal
    SQL.Strings = (
      'select '
      '    tb_ecf_reducao_z.rdz_empresa,'
      '    tb_ecf_reducao_z.rdz_id,'
      '    tb_ecf_reducao_z.rdz_ecf,    '
      '    tb_ecf_reducao_z.rdz_data_emissao,'
      '    tb_ecf_reducao_z.rdz_hora_emissao,'
      '    tb_ecf_reducao_z.rdz_coo,'
      '    tb_ecf_reducao_z.rdz_crz,'
      '    tb_ecf_reducao_z.rdz_gnf,'
      '    tb_ecf_reducao_z.rdz_cro,'
      '    tb_ecf_reducao_z.rdz_ccf,'
      '    tb_ecf_reducao_z.rdz_cfd,'
      '    tb_ecf_reducao_z.rdz_cdc,'
      '    tb_ecf_reducao_z.rdz_grg,'
      '    tb_ecf_reducao_z.rdz_gnfc,'
      '    tb_ecf_reducao_z.rdz_cfc,'
      '    tb_ecf_reducao_z.rdz_ncn,'
      '    tb_ecf_reducao_z.rdz_ccdc,'
      '    tb_ecf_reducao_z.rdz_data_movimento,'
      '    tb_ecf_reducao_z.rdz_grande_total,'
      '    tb_ecf_reducao_z.rdz_venda_bruta,'
      '    tb_ecf_reducao_z.rdz_icms_total,'
      '    tb_ecf_reducao_z.rdz_icms_cancelamento,'
      '    tb_ecf_reducao_z.rdz_icms_desconto,'
      '    tb_ecf_reducao_z.rdz_icms_acrescimo,'
      '    tb_ecf_reducao_z.rdz_issqn_total,'
      '    tb_ecf_reducao_z.rdz_issqn_cancelamento,'
      '    tb_ecf_reducao_z.rdz_issqn_desconto,'
      '    tb_ecf_reducao_z.rdz_issqn_acrescimo,'
      '    tb_ecf_reducao_z.rdz_opfn_total,'
      '    tb_ecf_reducao_z.rdz_opfn_cancelamento,'
      '    tb_ecf_reducao_z.rdz_opfn_desconto,'
      '    tb_ecf_reducao_z.rdz_opfn_acrescimo,'
      '    tb_ecf_reducao_z.rdz_troco_total,'
      '    tb_ecf_reducao_z.rdz_venda_liquida,'
      '    tb_ecf_reducao_z.rdz_ccfc,'
      '    tb_ecf_reducao_z.rdz_coo_inicial,'
      '    tb_ecf_reducao_z.rdz_coo_final'
      'from tb_ecf_reducao_z'
      'where '
      '   ('
      '      (tb_ecf_reducao_z.rdz_empresa = :rdz_empresa)'
      '   )'
      '')
    Left = 203
    Top = 274
    ParamData = <
      item
        Name = 'RDZ_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_REDUCAO_ZRDZ_EMPRESA: TIntegerField
      FieldName = 'RDZ_EMPRESA'
      Origin = 'RDZ_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_REDUCAO_ZRDZ_ID: TIntegerField
      FieldName = 'RDZ_ID'
      Origin = 'RDZ_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_REDUCAO_ZRDZ_ECF: TIntegerField
      FieldName = 'RDZ_ECF'
      Origin = 'RDZ_ECF'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_REDUCAO_ZRDZ_DATA_EMISSAO: TDateField
      FieldName = 'RDZ_DATA_EMISSAO'
      Origin = 'RDZ_DATA_EMISSAO'
    end
    object fdqryTB_REDUCAO_ZRDZ_HORA_EMISSAO: TTimeField
      FieldName = 'RDZ_HORA_EMISSAO'
      Origin = 'RDZ_HORA_EMISSAO'
    end
    object fdqryTB_REDUCAO_ZRDZ_COO: TStringField
      FieldName = 'RDZ_COO'
      Origin = 'RDZ_COO'
      Size = 6
    end
    object fdqryTB_REDUCAO_ZRDZ_CRZ: TStringField
      FieldName = 'RDZ_CRZ'
      Origin = 'RDZ_CRZ'
      Size = 6
    end
    object fdqryTB_REDUCAO_ZRDZ_GNF: TStringField
      FieldName = 'RDZ_GNF'
      Origin = 'RDZ_GNF'
      Size = 6
    end
    object fdqryTB_REDUCAO_ZRDZ_CRO: TStringField
      FieldName = 'RDZ_CRO'
      Origin = 'RDZ_CRO'
      Size = 6
    end
    object fdqryTB_REDUCAO_ZRDZ_CCF: TStringField
      FieldName = 'RDZ_CCF'
      Origin = 'RDZ_CCF'
      Size = 6
    end
    object fdqryTB_REDUCAO_ZRDZ_CFD: TStringField
      FieldName = 'RDZ_CFD'
      Origin = 'RDZ_CFD'
      Size = 6
    end
    object fdqryTB_REDUCAO_ZRDZ_CDC: TStringField
      FieldName = 'RDZ_CDC'
      Origin = 'RDZ_CDC'
      Size = 6
    end
    object fdqryTB_REDUCAO_ZRDZ_GRG: TStringField
      FieldName = 'RDZ_GRG'
      Origin = 'RDZ_GRG'
      Size = 6
    end
    object fdqryTB_REDUCAO_ZRDZ_GNFC: TStringField
      FieldName = 'RDZ_GNFC'
      Origin = 'RDZ_GNFC'
      Size = 6
    end
    object fdqryTB_REDUCAO_ZRDZ_CFC: TStringField
      FieldName = 'RDZ_CFC'
      Origin = 'RDZ_CFC'
      Size = 6
    end
    object fdqryTB_REDUCAO_ZRDZ_NCN: TStringField
      FieldName = 'RDZ_NCN'
      Origin = 'RDZ_NCN'
      Size = 6
    end
    object fdqryTB_REDUCAO_ZRDZ_CCDC: TStringField
      FieldName = 'RDZ_CCDC'
      Origin = 'RDZ_CCDC'
      Size = 6
    end
    object fdqryTB_REDUCAO_ZRDZ_DATA_MOVIMENTO: TDateField
      FieldName = 'RDZ_DATA_MOVIMENTO'
      Origin = 'RDZ_DATA_MOVIMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_REDUCAO_ZRDZ_GRANDE_TOTAL: TBCDField
      FieldName = 'RDZ_GRANDE_TOTAL'
      Origin = 'RDZ_GRANDE_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REDUCAO_ZRDZ_VENDA_BRUTA: TBCDField
      FieldName = 'RDZ_VENDA_BRUTA'
      Origin = 'RDZ_VENDA_BRUTA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REDUCAO_ZRDZ_ICMS_TOTAL: TBCDField
      FieldName = 'RDZ_ICMS_TOTAL'
      Origin = 'RDZ_ICMS_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REDUCAO_ZRDZ_ICMS_CANCELAMENTO: TBCDField
      FieldName = 'RDZ_ICMS_CANCELAMENTO'
      Origin = 'RDZ_ICMS_CANCELAMENTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REDUCAO_ZRDZ_ICMS_DESCONTO: TBCDField
      FieldName = 'RDZ_ICMS_DESCONTO'
      Origin = 'RDZ_ICMS_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REDUCAO_ZRDZ_ICMS_ACRESCIMO: TBCDField
      FieldName = 'RDZ_ICMS_ACRESCIMO'
      Origin = 'RDZ_ICMS_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REDUCAO_ZRDZ_ISSQN_TOTAL: TBCDField
      FieldName = 'RDZ_ISSQN_TOTAL'
      Origin = 'RDZ_ISSQN_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REDUCAO_ZRDZ_ISSQN_CANCELAMENTO: TBCDField
      FieldName = 'RDZ_ISSQN_CANCELAMENTO'
      Origin = 'RDZ_ISSQN_CANCELAMENTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REDUCAO_ZRDZ_ISSQN_DESCONTO: TBCDField
      FieldName = 'RDZ_ISSQN_DESCONTO'
      Origin = 'RDZ_ISSQN_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REDUCAO_ZRDZ_ISSQN_ACRESCIMO: TBCDField
      FieldName = 'RDZ_ISSQN_ACRESCIMO'
      Origin = 'RDZ_ISSQN_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REDUCAO_ZRDZ_OPFN_TOTAL: TBCDField
      FieldName = 'RDZ_OPFN_TOTAL'
      Origin = 'RDZ_OPFN_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REDUCAO_ZRDZ_OPFN_CANCELAMENTO: TBCDField
      FieldName = 'RDZ_OPFN_CANCELAMENTO'
      Origin = 'RDZ_OPFN_CANCELAMENTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REDUCAO_ZRDZ_OPFN_DESCONTO: TBCDField
      FieldName = 'RDZ_OPFN_DESCONTO'
      Origin = 'RDZ_OPFN_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REDUCAO_ZRDZ_OPFN_ACRESCIMO: TBCDField
      FieldName = 'RDZ_OPFN_ACRESCIMO'
      Origin = 'RDZ_OPFN_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REDUCAO_ZRDZ_TROCO_TOTAL: TBCDField
      FieldName = 'RDZ_TROCO_TOTAL'
      Origin = 'RDZ_TROCO_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REDUCAO_ZRDZ_VENDA_LIQUIDA: TBCDField
      FieldName = 'RDZ_VENDA_LIQUIDA'
      Origin = 'RDZ_VENDA_LIQUIDA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REDUCAO_ZRDZ_CCFC: TStringField
      FieldName = 'RDZ_CCFC'
      Origin = 'RDZ_CCFC'
      Size = 6
    end
    object fdqryTB_REDUCAO_ZRDZ_COO_INICIAL: TStringField
      FieldName = 'RDZ_COO_INICIAL'
      Origin = 'RDZ_COO_INICIAL'
      Size = 6
    end
    object fdqryTB_REDUCAO_ZRDZ_COO_FINAL: TStringField
      FieldName = 'RDZ_COO_FINAL'
      Origin = 'RDZ_COO_FINAL'
      Size = 6
    end
  end
  object fdqryTB_REDUCAO_Z_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCupomFiscal
    SQL.Strings = (
      'select '
      '    tb_ecf_reducao_z_item.rdzi_empresa,'
      '    tb_ecf_reducao_z_item.rdzi_red,'
      '    tb_ecf_reducao_z_item.rdzi_id,'
      '    tb_ecf_reducao_z_item.rdzi_indice,'
      '    tb_ecf_reducao_z_item.rdzi_tipo,'
      '    tb_ecf_reducao_z_item.rdzi_descricao,'
      '    tb_ecf_reducao_z_item.rdzi_aliquota,'
      '    tb_ecf_reducao_z_item.rdzi_total'
      'from tb_ecf_reducao_z_item'
      'where '
      '   ('
      '      (tb_ecf_reducao_z_item.rdzi_empresa = :rdzi_empresa)'
      '   )')
    Left = 203
    Top = 321
    ParamData = <
      item
        Name = 'RDZI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_REDUCAO_Z_ITEMRDZI_EMPRESA: TIntegerField
      FieldName = 'RDZI_EMPRESA'
      Origin = 'RDZI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_REDUCAO_Z_ITEMRDZI_RED: TIntegerField
      FieldName = 'RDZI_RED'
      Origin = 'RDZI_RED'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_REDUCAO_Z_ITEMRDZI_ID: TIntegerField
      FieldName = 'RDZI_ID'
      Origin = 'RDZI_ID'
      Required = True
    end
    object fdqryTB_REDUCAO_Z_ITEMRDZI_INDICE: TStringField
      FieldName = 'RDZI_INDICE'
      Origin = 'RDZI_INDICE'
      Size = 40
    end
    object fdqryTB_REDUCAO_Z_ITEMRDZI_TIPO: TStringField
      FieldName = 'RDZI_TIPO'
      Origin = 'RDZI_TIPO'
      Size = 40
    end
    object fdqryTB_REDUCAO_Z_ITEMRDZI_DESCRICAO: TStringField
      FieldName = 'RDZI_DESCRICAO'
      Origin = 'RDZI_DESCRICAO'
      Size = 40
    end
    object fdqryTB_REDUCAO_Z_ITEMRDZI_ALIQUOTA: TBCDField
      FieldName = 'RDZI_ALIQUOTA'
      Origin = 'RDZI_ALIQUOTA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REDUCAO_Z_ITEMRDZI_TOTAL: TBCDField
      FieldName = 'RDZI_TOTAL'
      Origin = 'RDZI_TOTAL'
      Precision = 18
      Size = 2
    end
  end
  object ECFBuscaPeso: TACBrBAL
    Modelo = balToledo
    Porta = 'COM4'
    Left = 64
    Top = 321
  end
  object ECFTabelaIBPT: TACBrIBPTax
    ProxyPort = '8080'
    Left = 64
    Top = 370
  end
  object fdqryLISTA_RECEBIMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCupomFiscal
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
      '     tb_recebimento.rec_valor, '
      '    tb_recebimento.rec_valor_desconto,'
      '    tb_recebimento.rec_boleto,   '
      '    tb_recebimento.rec_origem,'
      '    tb_recebimento.rec_id_origem,'
      '    tb_cupom_fiscal.cfi_coo,'
      '    tb_cupom_fiscal.cfi_valor_total'
      'from tb_recebimento'
      
        '   left outer join tb_cupom_fiscal on (tb_recebimento.rec_empres' +
        'a = tb_cupom_fiscal.cfi_empresa) and (tb_recebimento.rec_id_orig' +
        'em = tb_cupom_fiscal.cfi_id)'
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_origem = '#39'CP.FISCAL'#39')'
      '   and '
      '      (tb_recebimento.rec_id_origem = :rec_id_origem)'
      '   )'
      'order by tb_recebimento.rec_id')
    Left = 547
    Top = 24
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
      Alignment = taCenter
      DisplayLabel = 'Status'
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO: TDateField
      Alignment = taCenter
      DisplayLabel = 'Vencimento'
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object fdqryLISTA_RECEBIMENTOREC_DOCUMENTO: TStringField
      Alignment = taCenter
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
      Alignment = taCenter
      FieldName = 'REC_ORIGEM'
      Origin = 'REC_ORIGEM'
      Required = True
      Size = 30
    end
    object fdqryLISTA_RECEBIMENTOREC_ID_ORIGEM: TIntegerField
      Alignment = taCenter
      FieldName = 'REC_ID_ORIGEM'
      Origin = 'REC_ID_ORIGEM'
    end
    object fdqryLISTA_RECEBIMENTOREC_BOLETO: TStringField
      Alignment = taCenter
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
      Alignment = taCenter
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
    end
    object fdqryLISTA_RECEBIMENTOREC_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
    end
    object fdqryLISTA_RECEBIMENTOCFI_COO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CFI_COO'
      Origin = 'CFI_COO'
      ProviderFlags = []
      ReadOnly = True
      Size = 6
    end
    object fdqryLISTA_RECEBIMENTOCFI_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'CFI_VALOR_TOTAL'
      Origin = 'CFI_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_RECEBIMENTO: TDataSource
    DataSet = fdqryLISTA_RECEBIMENTO
    Left = 547
    Top = 73
  end
  object fdqryLISTA_ORCAMENTO_PARCELA: TFDQuery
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
      '    tb_cupom_fiscal_parcela.cfip_especie_moeda'
      'from tb_cupom_fiscal_parcela'
      'where '
      '   ('
      '      (tb_cupom_fiscal_parcela.cfip_empresa = :cfip_empresa)'
      '   and '
      '      (tb_cupom_fiscal_parcela.cfip_ecf = :cfip_ecf)'
      '   and '
      
        '      (tb_cupom_fiscal_parcela.cfip_cupom_fiscal = :cfip_cupom_f' +
        'iscal)'
      '   )'
      'order by tb_cupom_fiscal_parcela.cfip_parcela')
    Left = 547
    Top = 123
    ParamData = <
      item
        Name = 'CFIP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CFIP_ECF'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CFIP_CUPOM_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_ORCAMENTO_PARCELACFIP_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'CFIP_EMPRESA'
      Origin = 'CFIP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORCAMENTO_PARCELACFIP_ECF: TIntegerField
      DisplayLabel = 'C'#243'd. ECF'
      FieldName = 'CFIP_ECF'
      Origin = 'CFIP_ECF'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORCAMENTO_PARCELACFIP_CUPOM_FISCAL: TIntegerField
      DisplayLabel = 'C'#243'd. Venda'
      FieldName = 'CFIP_CUPOM_FISCAL'
      Origin = 'CFIP_CUPOM_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORCAMENTO_PARCELACFIP_PARCELA: TIntegerField
      DisplayLabel = 'Parcela'
      FieldName = 'CFIP_PARCELA'
      Origin = 'CFIP_PARCELA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORCAMENTO_PARCELACFIP_FORMA_PAGTO: TIntegerField
      DisplayLabel = 'C'#243'd. Forma Pgto'
      FieldName = 'CFIP_FORMA_PAGTO'
      Origin = 'CFIP_FORMA_PAGTO'
    end
    object fdqryLISTA_ORCAMENTO_PARCELACFIP_VALOR: TBCDField
      DisplayLabel = 'Valor (R$)'
      FieldName = 'CFIP_VALOR'
      Origin = 'CFIP_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORCAMENTO_PARCELACFIP_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CFIP_STATUS'
      Origin = 'CFIP_STATUS'
      Size = 2
    end
    object fdqryLISTA_ORCAMENTO_PARCELACFIP_ESPECIE_MOEDA: TStringField
      DisplayLabel = 'Forma Pgto'
      FieldName = 'CFIP_ESPECIE_MOEDA'
      Origin = 'CFIP_ESPECIE_MOEDA'
      Size = 2
    end
  end
  object dsLISTA_ORCAMENTO_PARCELA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_ORCAMENTO_PARCELA
    Left = 547
    Top = 173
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
      '    tb_cupom_fiscal_item.cfii_item_importado,'
      '    tb_produto.prd_descricao'
      'from tb_cupom_fiscal_item'
      
        '   left outer join tb_produto on (tb_cupom_fiscal_item.cfii_empr' +
        'esa = tb_produto.prd_empresa) and (tb_cupom_fiscal_item.cfii_pro' +
        'duto = tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_cupom_fiscal_item.cfii_empresa = :cfii_empresa)'
      '   and '
      
        '      (tb_cupom_fiscal_item.cfii_cupom_fiscal = :cfii_cupom_fisc' +
        'al)'
      '   and'
      '      (tb_cupom_fiscal_item.cfii_situacao = '#39'A'#39') '
      '   )')
    Left = 547
    Top = 223
    ParamData = <
      item
        Name = 'CFII_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CFII_CUPOM_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CUPOM_FISCAL_ITEMCFII_EMPRESA: TIntegerField
      FieldName = 'CFII_EMPRESA'
      Origin = 'CFII_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CUPOM_FISCAL_ITEMCFII_CUPOM_FISCAL: TIntegerField
      FieldName = 'CFII_CUPOM_FISCAL'
      Origin = 'CFII_CUPOM_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CUPOM_FISCAL_ITEMCFII_SEQUENCIAL: TIntegerField
      FieldName = 'CFII_SEQUENCIAL'
      Origin = 'CFII_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CUPOM_FISCAL_ITEMCFII_PRODUTO: TIntegerField
      FieldName = 'CFII_PRODUTO'
      Origin = 'CFII_PRODUTO'
    end
    object fdqryLISTA_CUPOM_FISCAL_ITEMCFII_UNIDADE: TStringField
      FieldName = 'CFII_UNIDADE'
      Origin = 'CFII_UNIDADE'
      Size = 3
    end
    object fdqryLISTA_CUPOM_FISCAL_ITEMCFII_QUANTIDADE: TFMTBCDField
      FieldName = 'CFII_QUANTIDADE'
      Origin = 'CFII_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_CUPOM_FISCAL_ITEMCFII_VOLUMES: TIntegerField
      FieldName = 'CFII_VOLUMES'
      Origin = 'CFII_VOLUMES'
    end
    object fdqryLISTA_CUPOM_FISCAL_ITEMCFII_VALOR_UNITARIO: TBCDField
      FieldName = 'CFII_VALOR_UNITARIO'
      Origin = 'CFII_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryLISTA_CUPOM_FISCAL_ITEMCFII_SITUACAO: TStringField
      FieldName = 'CFII_SITUACAO'
      Origin = 'CFII_SITUACAO'
      Size = 1
    end
    object fdqryLISTA_CUPOM_FISCAL_ITEMCFII_SUB_TOTAL: TBCDField
      FieldName = 'CFII_SUB_TOTAL'
      Origin = 'CFII_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CUPOM_FISCAL_ITEMCFII_VALOR_TOTAL: TBCDField
      FieldName = 'CFII_VALOR_TOTAL'
      Origin = 'CFII_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CUPOM_FISCAL_ITEMCFII_INDICADOR_DESCONTO: TStringField
      FieldName = 'CFII_INDICADOR_DESCONTO'
      Origin = 'CFII_INDICADOR_DESCONTO'
      Size = 1
    end
    object fdqryLISTA_CUPOM_FISCAL_ITEMCFII_INDICADOR_ACRESCIMO: TStringField
      FieldName = 'CFII_INDICADOR_ACRESCIMO'
      Origin = 'CFII_INDICADOR_ACRESCIMO'
      Size = 1
    end
    object fdqryLISTA_CUPOM_FISCAL_ITEMCFII_VALOR_DESCONTO: TBCDField
      FieldName = 'CFII_VALOR_DESCONTO'
      Origin = 'CFII_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CUPOM_FISCAL_ITEMCFII_VALOR_ACRESCIMO: TBCDField
      FieldName = 'CFII_VALOR_ACRESCIMO'
      Origin = 'CFII_VALOR_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CUPOM_FISCAL_ITEMCFII_TRIBUTACAO: TStringField
      FieldName = 'CFII_TRIBUTACAO'
      Origin = 'CFII_TRIBUTACAO'
      Size = 5
    end
    object fdqryLISTA_CUPOM_FISCAL_ITEMCFII_ALIQUOTA: TBCDField
      FieldName = 'CFII_ALIQUOTA'
      Origin = 'CFII_ALIQUOTA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CUPOM_FISCAL_ITEMCFII_PRODUTO_DIGITADO: TStringField
      FieldName = 'CFII_PRODUTO_DIGITADO'
      Origin = 'CFII_PRODUTO_DIGITADO'
    end
    object fdqryLISTA_CUPOM_FISCAL_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_CUPOM_FISCAL_ITEMCFII_ITEM_IMPORTADO: TStringField
      FieldName = 'CFII_ITEM_IMPORTADO'
      Origin = 'CFII_ITEM_IMPORTADO'
      Size = 1
    end
  end
  object dsLISTA_CUPOM_FISCAL_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CUPOM_FISCAL_ITEM
    Left = 547
    Top = 274
  end
  object fdqryPESQUISA_PERMISSOES_ECF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCupomFiscal
    SQL.Strings = (
      'select '
      '    tb_ecf_permissoes.per_empresa,'
      '    tb_ecf_permissoes.per_id,'
      '    tb_ecf_permissoes.per_status,'
      '    tb_ecf_permissoes.per_data_cadastro,'
      '    tb_ecf_permissoes.per_abrir_gaveta,'
      '    tb_ecf_permissoes.per_cancelar_item,'
      '    tb_ecf_permissoes.per_cancelar_cupom,'
      '    tb_ecf_permissoes.per_desconto_item,'
      '    tb_ecf_permissoes.per_desconto_cupom,'
      '    tb_ecf_permissoes.per_fechamento_caixa,'
      '    tb_ecf_permissoes.per_leitura_x,'
      '    tb_ecf_permissoes.per_memoria_fiscal,'
      '    tb_ecf_permissoes.per_reducao_z,'
      '    tb_ecf_permissoes.per_sangria,'
      '    tb_ecf_permissoes.per_suprimento,'
      '    tb_ecf_permissoes.per_sair_sistema,'
      '    tb_usuario.usu_nome'
      'from tb_ecf_permissoes'
      
        '   left outer join tb_usuario on (tb_ecf_permissoes.per_id = tb_' +
        'usuario.usu_id)'
      'where '
      '   ('
      '      (tb_ecf_permissoes.per_empresa = :per_empresa)'
      '   )'
      'order by tb_usuario.usu_nome')
    Left = 729
    Top = 123
    ParamData = <
      item
        Name = 'PER_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_PERMISSOES_ECFPER_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PER_STATUS'
      Origin = 'PER_STATUS'
      Size = 1
    end
    object fdqryPESQUISA_PERMISSOES_ECFPER_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PER_ID'
      Origin = 'PER_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_PERMISSOES_ECFUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryPESQUISA_PERMISSOES_ECFPER_DATA_CADASTRO: TDateField
      DisplayLabel = 'Dt. Cadastro'
      FieldName = 'PER_DATA_CADASTRO'
      Origin = 'PER_DATA_CADASTRO'
    end
    object fdqryPESQUISA_PERMISSOES_ECFPER_ABRIR_GAVETA: TStringField
      DisplayLabel = 'Abrir Gaveta'
      FieldName = 'PER_ABRIR_GAVETA'
      Origin = 'PER_ABRIR_GAVETA'
      Size = 1
    end
    object fdqryPESQUISA_PERMISSOES_ECFPER_CANCELAR_CUPOM: TStringField
      DisplayLabel = 'Cancelar Cupom'
      FieldName = 'PER_CANCELAR_CUPOM'
      Origin = 'PER_CANCELAR_CUPOM'
      Size = 1
    end
    object fdqryPESQUISA_PERMISSOES_ECFPER_CANCELAR_ITEM: TStringField
      DisplayLabel = 'Cancelar Item'
      FieldName = 'PER_CANCELAR_ITEM'
      Origin = 'PER_CANCELAR_ITEM'
      Size = 1
    end
    object fdqryPESQUISA_PERMISSOES_ECFPER_DESCONTO_ITEM: TStringField
      DisplayLabel = 'Desconto Item'
      FieldName = 'PER_DESCONTO_ITEM'
      Origin = 'PER_DESCONTO_ITEM'
      Size = 1
    end
    object fdqryPESQUISA_PERMISSOES_ECFPER_DESCONTO_CUPOM: TStringField
      DisplayLabel = 'Cancelar Cupom'
      FieldName = 'PER_DESCONTO_CUPOM'
      Origin = 'PER_DESCONTO_CUPOM'
      Size = 1
    end
    object fdqryPESQUISA_PERMISSOES_ECFPER_FECHAMENTO_CAIXA: TStringField
      DisplayLabel = 'Fechamento Caixa'
      FieldName = 'PER_FECHAMENTO_CAIXA'
      Origin = 'PER_FECHAMENTO_CAIXA'
      Size = 1
    end
    object fdqryPESQUISA_PERMISSOES_ECFPER_LEITURA_X: TStringField
      DisplayLabel = 'Leitura X'
      FieldName = 'PER_LEITURA_X'
      Origin = 'PER_LEITURA_X'
      Size = 1
    end
    object fdqryPESQUISA_PERMISSOES_ECFPER_MEMORIA_FISCAL: TStringField
      DisplayLabel = 'Mem'#243'ria Fiscal'
      FieldName = 'PER_MEMORIA_FISCAL'
      Origin = 'PER_MEMORIA_FISCAL'
      Size = 1
    end
    object fdqryPESQUISA_PERMISSOES_ECFPER_REDUCAO_Z: TStringField
      DisplayLabel = 'Redu'#231#227'o Z'
      FieldName = 'PER_REDUCAO_Z'
      Origin = 'PER_REDUCAO_Z'
      Size = 1
    end
    object fdqryPESQUISA_PERMISSOES_ECFPER_SANGRIA: TStringField
      DisplayLabel = 'Sangria'
      FieldName = 'PER_SANGRIA'
      Origin = 'PER_SANGRIA'
      Size = 1
    end
    object fdqryPESQUISA_PERMISSOES_ECFPER_SUPRIMENTO: TStringField
      DisplayLabel = 'Suprimento'
      FieldName = 'PER_SUPRIMENTO'
      Origin = 'PER_SUPRIMENTO'
      Size = 1
    end
    object fdqryPESQUISA_PERMISSOES_ECFPER_SAIR_SISTEMA: TStringField
      DisplayLabel = 'Sair'
      FieldName = 'PER_SAIR_SISTEMA'
      Origin = 'PER_SAIR_SISTEMA'
      Size = 1
    end
  end
  object fdqryTB_ECF_SANGRIA_SUPRIMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCupomFiscal
    SQL.Strings = (
      'select '
      '    tb_cupom_fiscal_san_sup.cfss_empresa,'
      '    tb_cupom_fiscal_san_sup.cfss_ecf,'
      '    tb_cupom_fiscal_san_sup.cfss_id,'
      '    tb_cupom_fiscal_san_sup.cfss_data_emissao,'
      '    tb_cupom_fiscal_san_sup.cfss_dt_lancamento,'
      '    tb_cupom_fiscal_san_sup.cfss_especie_moeda,'
      '    tb_cupom_fiscal_san_sup.cfss_valor,'
      '    tb_cupom_fiscal_san_sup.cfss_tipo,'
      '    tb_cupom_fiscal_san_sup.cfss_coo,'
      '    tb_cupom_fiscal_san_sup.cfss_gnf,'
      '    tb_cupom_fiscal_san_sup.cfss_con,'
      '    tb_cupom_fiscal_san_sup.cfss_usuario,'
      '    tb_cupom_fiscal_san_sup.cfss_status,'
      '    tb_cupom_fiscal_san_sup.cfss_obs'
      'from tb_cupom_fiscal_san_sup'
      'where '
      '   ('
      '      (tb_cupom_fiscal_san_sup.cfss_empresa = :cfss_empresa)'
      '   and '
      '      (tb_cupom_fiscal_san_sup.cfss_ecf = :cfss_ecf)'
      '   )')
    Left = 203
    Top = 370
    ParamData = <
      item
        Name = 'CFSS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CFSS_ECF'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_ECF_SANGRIA_SUPRIMENTOCFSS_EMPRESA: TIntegerField
      FieldName = 'CFSS_EMPRESA'
      Origin = 'CFSS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ECF_SANGRIA_SUPRIMENTOCFSS_ECF: TIntegerField
      FieldName = 'CFSS_ECF'
      Origin = 'CFSS_ECF'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ECF_SANGRIA_SUPRIMENTOCFSS_ID: TIntegerField
      FieldName = 'CFSS_ID'
      Origin = 'CFSS_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ECF_SANGRIA_SUPRIMENTOCFSS_DATA_EMISSAO: TSQLTimeStampField
      FieldName = 'CFSS_DATA_EMISSAO'
      Origin = 'CFSS_DATA_EMISSAO'
    end
    object fdqryTB_ECF_SANGRIA_SUPRIMENTOCFSS_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'CFSS_DT_LANCAMENTO'
      Origin = 'CFSS_DT_LANCAMENTO'
    end
    object fdqryTB_ECF_SANGRIA_SUPRIMENTOCFSS_ESPECIE_MOEDA: TStringField
      FieldName = 'CFSS_ESPECIE_MOEDA'
      Origin = 'CFSS_ESPECIE_MOEDA'
      Size = 2
    end
    object fdqryTB_ECF_SANGRIA_SUPRIMENTOCFSS_VALOR: TBCDField
      FieldName = 'CFSS_VALOR'
      Origin = 'CFSS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ECF_SANGRIA_SUPRIMENTOCFSS_TIPO: TStringField
      FieldName = 'CFSS_TIPO'
      Origin = 'CFSS_TIPO'
      Size = 1
    end
    object fdqryTB_ECF_SANGRIA_SUPRIMENTOCFSS_COO: TStringField
      FieldName = 'CFSS_COO'
      Origin = 'CFSS_COO'
      Size = 6
    end
    object fdqryTB_ECF_SANGRIA_SUPRIMENTOCFSS_GNF: TStringField
      FieldName = 'CFSS_GNF'
      Origin = 'CFSS_GNF'
      Size = 6
    end
    object fdqryTB_ECF_SANGRIA_SUPRIMENTOCFSS_CON: TIntegerField
      FieldName = 'CFSS_CON'
      Origin = 'CFSS_CON'
    end
    object fdqryTB_ECF_SANGRIA_SUPRIMENTOCFSS_USUARIO: TIntegerField
      FieldName = 'CFSS_USUARIO'
      Origin = 'CFSS_USUARIO'
    end
    object fdqryTB_ECF_SANGRIA_SUPRIMENTOCFSS_STATUS: TStringField
      FieldName = 'CFSS_STATUS'
      Origin = 'CFSS_STATUS'
      Size = 1
    end
    object fdqryTB_ECF_SANGRIA_SUPRIMENTOCFSS_OBS: TStringField
      FieldName = 'CFSS_OBS'
      Origin = 'CFSS_OBS'
      Size = 50
    end
  end
  object fdqryPESQUISA_ORCAMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCupomFiscal
    SQL.Strings = (
      'select'
      '    tb_orcamento_item.orci_empresa,'
      '    tb_orcamento_item.orci_orcamento,'
      '    tb_orcamento_item.orci_sequencial,'
      '    tb_orcamento_item.orci_produto,'
      '    tb_orcamento_item.orci_unidade,'
      '    (tb_orcamento_item.orci_quantidade - (select'
      
        '                                             coalesce(Sum(tb_dev' +
        'olucao_item.devi_quantidade), 0)'
      '                                          from tb_devolucao_item'
      
        '                                             left outer join tb_' +
        'devolucao on (tb_devolucao_item.devi_empresa = tb_devolucao.dev_' +
        'empresa) and (tb_devolucao_item.devi_devolucao = tb_devolucao.de' +
        'v_id)'
      '                                          where'
      
        '                                             ((tb_devolucao_item' +
        '.devi_empresa = :orci_empresa)'
      '                                             and'
      
        '                                             (tb_devolucao.dev_o' +
        'rcamento = :orci_id)'
      '                                             and'
      
        '                                             (tb_devolucao_item.' +
        'devi_produto = tb_orcamento_item.orci_produto))'
      '                                          )) as orci_quantidade,'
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
      '    tb_orcamento_item.orci_desconto_rateado,'
      '    tb_orcamento_item.orci_acrescimo_rateado,'
      '    tb_orcamento_item.orci_importar,'
      '    tb_orcamento_item.orci_comanda,'
      '    tb_orcamento_item.orci_vendedor,'
      '    tb_orcamento_item.orci_fator_conversao,'
      '    tb_orcamento_item.orci_qtde_conversao,'
      '    tb_orcamento_item.orci_qtde_estoque,'
      '    tb_orcamento.orc_status,'
      '    tb_orcamento.orc_indicador_desconto,'
      '    tb_orcamento.orc_indicador_acrescimo,'
      '    tb_orcamento.orc_desconto_valor,'
      '    tb_orcamento.orc_acrescimo_valor,'
      '    tb_produto.prd_descricao'
      'from tb_orcamento_item'
      
        '   left outer join tb_orcamento on (tb_orcamento_item.orci_empre' +
        'sa = tb_orcamento.orc_empresa) and (tb_orcamento_item.orci_orcam' +
        'ento = tb_orcamento.orc_id)'
      
        '   left outer join tb_produto on (tb_orcamento_item.orci_empresa' +
        ' = tb_produto.prd_empresa) and (tb_orcamento_item.orci_produto =' +
        ' tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_orcamento_item.orci_empresa = :orci_empresa)'
      '   and '
      '      (tb_orcamento_item.orci_orcamento = :orci_id)'
      '   and'
      
        '      (tb_orcamento_item.orci_importar <> '#39'N'#39' or (tb_orcamento_i' +
        'tem.orci_importar is null))'
      '   and'
      '      (tb_orcamento_item.orci_quantidade - (select'
      
        '                                             coalesce(Sum(tb_dev' +
        'olucao_item.devi_quantidade), 0)'
      '                                          from tb_devolucao_item'
      
        '                                             left outer join tb_' +
        'devolucao on (tb_devolucao_item.devi_empresa = tb_devolucao.dev_' +
        'empresa) and (tb_devolucao_item.devi_devolucao = tb_devolucao.de' +
        'v_id)'
      '                                          where'
      
        '                                             ((tb_devolucao_item' +
        '.devi_empresa = :orci_empresa)'
      '                                             and'
      
        '                                             (tb_devolucao.dev_o' +
        'rcamento = :orci_id)'
      '                                             and'
      
        '                                             (tb_devolucao_item.' +
        'devi_produto = tb_orcamento_item.orci_produto))'
      '                                          )) > 0'
      '   )'
      'order by tb_orcamento_item.orci_sequencial')
    Left = 729
    Top = 73
    ParamData = <
      item
        Name = 'ORCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORCI_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPESQUISA_ORCAMENTOORCI_EMPRESA: TIntegerField
      FieldName = 'ORCI_EMPRESA'
      Origin = 'ORCI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_ORCAMENTOORCI_ORCAMENTO: TIntegerField
      FieldName = 'ORCI_ORCAMENTO'
      Origin = 'ORCI_ORCAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_ORCAMENTOORCI_SEQUENCIAL: TIntegerField
      FieldName = 'ORCI_SEQUENCIAL'
      Origin = 'ORCI_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_ORCAMENTOORCI_PRODUTO: TIntegerField
      FieldName = 'ORCI_PRODUTO'
      Origin = 'ORCI_PRODUTO'
    end
    object fdqryPESQUISA_ORCAMENTOORCI_QUANTIDADE: TFMTBCDField
      FieldName = 'ORCI_QUANTIDADE'
      Origin = 'ORCI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryPESQUISA_ORCAMENTOORCI_VALOR_UNITARIO: TBCDField
      FieldName = 'ORCI_VALOR_UNITARIO'
      Origin = 'ORCI_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryPESQUISA_ORCAMENTOORCI_SUB_TOTAL: TBCDField
      FieldName = 'ORCI_SUB_TOTAL'
      Origin = 'ORCI_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_ORCAMENTOORCI_VALOR_TOTAL: TBCDField
      FieldName = 'ORCI_VALOR_TOTAL'
      Origin = 'ORCI_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_ORCAMENTOORCI_TRIBUTACAO: TStringField
      FieldName = 'ORCI_TRIBUTACAO'
      Origin = 'ORCI_TRIBUTACAO'
      Size = 5
    end
    object fdqryPESQUISA_ORCAMENTOORCI_ALIQUOTA: TBCDField
      FieldName = 'ORCI_ALIQUOTA'
      Origin = 'ORCI_ALIQUOTA'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_ORCAMENTOORCI_PRODUTO_DIGITADO: TStringField
      FieldName = 'ORCI_PRODUTO_DIGITADO'
      Origin = 'ORCI_PRODUTO_DIGITADO'
    end
    object fdqryPESQUISA_ORCAMENTOORCI_GRADE: TIntegerField
      FieldName = 'ORCI_GRADE'
      Origin = 'ORCI_GRADE'
    end
    object fdqryPESQUISA_ORCAMENTOORCI_STATUS: TStringField
      FieldName = 'ORCI_STATUS'
      Origin = 'ORCI_STATUS'
      Size = 1
    end
    object fdqryPESQUISA_ORCAMENTOORCI_IMPORTAR: TStringField
      FieldName = 'ORCI_IMPORTAR'
      Origin = 'ORCI_IMPORTAR'
      Size = 1
    end
    object fdqryPESQUISA_ORCAMENTOORCI_DESCONTO_RATEADO: TBCDField
      FieldName = 'ORCI_DESCONTO_RATEADO'
      Origin = 'ORCI_DESCONTO_RATEADO'
      Precision = 18
    end
    object fdqryPESQUISA_ORCAMENTOORCI_ACRESCIMO_RATEADO: TBCDField
      FieldName = 'ORCI_ACRESCIMO_RATEADO'
      Origin = 'ORCI_ACRESCIMO_RATEADO'
      Precision = 18
    end
    object fdqryPESQUISA_ORCAMENTOORCI_VALOR_ACRESCIMO: TBCDField
      FieldName = 'ORCI_VALOR_ACRESCIMO'
      Origin = 'ORCI_VALOR_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_ORCAMENTOORCI_VALOR_DESCONTO: TBCDField
      FieldName = 'ORCI_VALOR_DESCONTO'
      Origin = 'ORCI_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_ORCAMENTOORCI_INDICADOR_ACRESCIMO: TStringField
      FieldName = 'ORCI_INDICADOR_ACRESCIMO'
      Origin = 'ORCI_INDICADOR_ACRESCIMO'
      Size = 1
    end
    object fdqryPESQUISA_ORCAMENTOORCI_INDICADOR_DESCONTO: TStringField
      FieldName = 'ORCI_INDICADOR_DESCONTO'
      Origin = 'ORCI_INDICADOR_DESCONTO'
      Size = 1
    end
    object fdqryPESQUISA_ORCAMENTOORCI_VOLUMES: TIntegerField
      FieldName = 'ORCI_VOLUMES'
      Origin = 'ORCI_VOLUMES'
    end
    object fdqryPESQUISA_ORCAMENTOORCI_UNIDADE: TStringField
      FieldName = 'ORCI_UNIDADE'
      Origin = 'ORCI_UNIDADE'
      Size = 3
    end
    object fdqryPESQUISA_ORCAMENTOORC_STATUS: TStringField
      FieldName = 'ORC_STATUS'
      Origin = 'ORC_STATUS'
      Size = 1
    end
    object fdqryPESQUISA_ORCAMENTOORCI_COMANDA: TIntegerField
      FieldName = 'ORCI_COMANDA'
      Origin = 'ORCI_COMANDA'
    end
    object fdqryPESQUISA_ORCAMENTOORC_INDICADOR_DESCONTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ORC_INDICADOR_DESCONTO'
      Origin = 'ORC_INDICADOR_DESCONTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryPESQUISA_ORCAMENTOORC_INDICADOR_ACRESCIMO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ORC_INDICADOR_ACRESCIMO'
      Origin = 'ORC_INDICADOR_ACRESCIMO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryPESQUISA_ORCAMENTOORC_DESCONTO_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'ORC_DESCONTO_VALOR'
      Origin = 'ORC_DESCONTO_VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_ORCAMENTOORC_ACRESCIMO_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'ORC_ACRESCIMO_VALOR'
      Origin = 'ORC_ACRESCIMO_VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_ORCAMENTOORCI_VENDEDOR: TIntegerField
      FieldName = 'ORCI_VENDEDOR'
      Origin = 'ORCI_VENDEDOR'
    end
    object fdqryPESQUISA_ORCAMENTOPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 120
    end
    object fdqryPESQUISA_ORCAMENTOORCI_FATOR_CONVERSAO: TStringField
      FieldName = 'ORCI_FATOR_CONVERSAO'
      Origin = 'ORCI_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryPESQUISA_ORCAMENTOORCI_QTDE_CONVERSAO: TBCDField
      FieldName = 'ORCI_QTDE_CONVERSAO'
      Origin = 'ORCI_QTDE_CONVERSAO'
      Precision = 18
    end
    object fdqryPESQUISA_ORCAMENTOORCI_QTDE_ESTOQUE: TBCDField
      FieldName = 'ORCI_QTDE_ESTOQUE'
      Origin = 'ORCI_QTDE_ESTOQUE'
      Precision = 18
    end
  end
  object fdqryPESQUISA_VENDEDOR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCupomFiscal
    SQL.Strings = (
      'select '
      '    tb_vendedor.vdr_id,'
      '    tb_vendedor.vdr_rsocial_nome,'
      '    tb_vendedor.vdr_fantasia_apelido,'
      '    tb_vendedor.vdr_cnpj_cpf,'
      '    tb_vendedor.vdr_ie_rg'
      '    '
      'from tb_vendedor'
      'where '
      '   ('
      '      (tb_vendedor.vdr_empresa = :vdr_empresa)'
      '   and'
      '      (tb_vendedor.vdr_status = '#39'A'#39' )      '
      '   )'
      'order by tb_vendedor.vdr_rsocial_nome')
    Left = 547
    Top = 321
    ParamData = <
      item
        Name = 'VDR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPESQUISA_VENDEDORVDR_ID: TIntegerField
      FieldName = 'VDR_ID'
      Origin = 'VDR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_VENDEDORVDR_RSOCIAL_NOME: TStringField
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryPESQUISA_VENDEDORVDR_FANTASIA_APELIDO: TStringField
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryPESQUISA_VENDEDORVDR_CNPJ_CPF: TStringField
      FieldName = 'VDR_CNPJ_CPF'
      Origin = 'VDR_CNPJ_CPF'
      Size = 14
    end
    object fdqryPESQUISA_VENDEDORVDR_IE_RG: TStringField
      FieldName = 'VDR_IE_RG'
      Origin = 'VDR_IE_RG'
      Size = 18
    end
  end
  object dsPESQUISA_VENDEDOR: TDataSource
    DataSet = fdqryPESQUISA_VENDEDOR
    Left = 547
    Top = 370
  end
  object fdqryPESQUISA_ECF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCupomFiscal
    SQL.Strings = (
      'select '
      '    tb_ecf.ecf_id,'
      '    tb_ecf.ecf_descricao,'
      '    tb_ecf.ecf_numero_cx,'
      '    case tb_ecf.ecf_modelo when '#39'0'#39' then '#39'Nenhum'#39
      '                           when '#39'1'#39' then '#39'NaoFiscal'#39
      '                           when '#39'2'#39' then '#39'Bematech'#39
      '                           when '#39'3'#39' then '#39'Sweda'#39
      '                           when '#39'4'#39' then '#39'Daruma'#39
      '                           when '#39'5'#39' then '#39'Schalter'#39
      '                           when '#39'6'#39' then '#39'Mecaf'#39
      '                           when '#39'7'#39' then '#39'Yanco'#39
      '                           when '#39'8'#39' then '#39'DataRegis'#39
      '                           when '#39'9'#39' then '#39'Urano'#39
      '                           when '#39'10'#39' then '#39'Cash'#39
      '                           when '#39'11'#39' then '#39'Quattro'#39
      '                           when '#39'12'#39' then '#39'FiscNET'#39
      '                           when '#39'13'#39' then '#39'Epson'#39
      '                           when '#39'14'#39' then '#39'NCR'#39
      '                           when '#39'15'#39' then '#39'SwedaSTX'#39
      '    end as ecf_modelo'
      'from tb_ecf'
      'where '
      '   ('
      '      (tb_ecf.ecf_empresa = :ecf_empresa)'
      '   )')
    Left = 729
    Top = 24
    ParamData = <
      item
        Name = 'ECF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
    object fdqryPESQUISA_ECFECF_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'ECF_ID'
      Origin = 'ECF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_ECFECF_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'ECF_DESCRICAO'
      Origin = 'ECF_DESCRICAO'
      Size = 50
    end
    object fdqryPESQUISA_ECFECF_NUMERO_CX: TStringField
      DisplayLabel = 'N'#176' Caixa'
      DisplayWidth = 10
      FieldName = 'ECF_NUMERO_CX'
      Origin = 'ECF_NUMERO_CX'
      Size = 3
    end
    object fdqryPESQUISA_ECFECF_MODELO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Modelo'
      DisplayWidth = 20
      FieldName = 'ECF_MODELO'
      Origin = 'ECF_MODELO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 9
    end
  end
  object fdqryVerificaUltimoZ: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCupomFiscal
    SQL.Strings = (
      'select first 1'
      '    tb_cupom_fiscal.cfi_dt_emissao,'
      '    (select'
      '        count (*)'
      '     from tb_ecf_reducao_z'
      '     where'
      '        ('
      '           (tb_ecf_reducao_z.rdz_empresa = :cfi_empresa)'
      '         and'
      '           (tb_ecf_reducao_z.rdz_ecf = tb_cupom_fiscal.cfi_ecf)'
      '         and'
      
        '           (tb_ecf_reducao_z.rdz_data_movimento = tb_cupom_fisca' +
        'l.cfi_dt_emissao)'
      '        )'
      '    ) as cfi_ultimo_z'
      'from tb_cupom_fiscal'
      'where'
      '   ('
      '      (tb_cupom_fiscal.cfi_empresa = :cfi_empresa)'
      '    and'
      '      (tb_cupom_fiscal.cfi_ecf = :cfi_ecf)'
      '   )'
      'order by tb_cupom_fiscal.cfi_dt_emissao desc')
    Left = 729
    Top = 173
    ParamData = <
      item
        Name = 'CFI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CFI_ECF'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryVerificaUltimoZCFI_DT_EMISSAO: TDateField
      FieldName = 'CFI_DT_EMISSAO'
      Origin = 'CFI_DT_EMISSAO'
    end
    object fdqryVerificaUltimoZCFI_ULTIMO_Z: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CFI_ULTIMO_Z'
      Origin = 'CFI_ULTIMO_Z'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object fdqryTB_PGTO_EFETUADOS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCupomFiscal
    SQL.Strings = (
      'select '
      '    tb_cupom_fiscal_pgto.cfpg_empresa,'
      '    tb_cupom_fiscal_pgto.cfpg_ecf,'
      '    tb_cupom_fiscal_pgto.cfpg_cupom_fiscal,'
      '    tb_cupom_fiscal_pgto.cfpg_ordem,'
      '    tb_cupom_fiscal_pgto.cfpg_forma_pgto,'
      '    tb_cupom_fiscal_pgto.cfpg_especie_moeda,'
      '    tb_cupom_fiscal_pgto.cfpg_valor,'
      '    tb_cupom_fiscal_pgto.cfpg_tef,'
      '    tb_cupom_fiscal_pgto.cfpg_status_transacao,'
      '    tb_cupom_fiscal_pgto.cfpg_rede_transacao,'
      '    tb_cupom_fiscal_pgto.cfpg_nsu_transacao,'
      '    tb_cupom_fiscal_pgto.cfpg_dt_transacao,'
      '    tb_cupom_fiscal_pgto.cfpg_hora_transacao,'
      '    tb_cupom_fiscal_pgto.cfpg_valor_transacao,'
      '    tb_cupom_fiscal_pgto.cfpg_valor_saque'
      'from tb_cupom_fiscal_pgto'
      'where '
      '   ('
      '      (tb_cupom_fiscal_pgto.cfpg_empresa = :cfpg_empresa)'
      '   and '
      '      (tb_cupom_fiscal_pgto.cfpg_ecf = :cfpg_ecf)'
      '   and '
      '      (tb_cupom_fiscal_pgto.cfpg_cupom_fiscal = :cfpg_cupom)'
      '   )')
    Left = 203
    Top = 420
    ParamData = <
      item
        Name = 'CFPG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CFPG_ECF'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CFPG_CUPOM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_PGTO_EFETUADOSCFPG_EMPRESA: TIntegerField
      FieldName = 'CFPG_EMPRESA'
      Origin = 'CFPG_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PGTO_EFETUADOSCFPG_ECF: TIntegerField
      FieldName = 'CFPG_ECF'
      Origin = 'CFPG_ECF'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PGTO_EFETUADOSCFPG_CUPOM_FISCAL: TIntegerField
      FieldName = 'CFPG_CUPOM_FISCAL'
      Origin = 'CFPG_CUPOM_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PGTO_EFETUADOSCFPG_ORDEM: TIntegerField
      FieldName = 'CFPG_ORDEM'
      Origin = 'CFPG_ORDEM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PGTO_EFETUADOSCFPG_FORMA_PGTO: TIntegerField
      FieldName = 'CFPG_FORMA_PGTO'
      Origin = 'CFPG_FORMA_PGTO'
    end
    object fdqryTB_PGTO_EFETUADOSCFPG_ESPECIE_MOEDA: TStringField
      FieldName = 'CFPG_ESPECIE_MOEDA'
      Origin = 'CFPG_ESPECIE_MOEDA'
      Size = 2
    end
    object fdqryTB_PGTO_EFETUADOSCFPG_VALOR: TBCDField
      FieldName = 'CFPG_VALOR'
      Origin = 'CFPG_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PGTO_EFETUADOSCFPG_TEF: TStringField
      FieldName = 'CFPG_TEF'
      Origin = 'CFPG_TEF'
      Size = 1
    end
    object fdqryTB_PGTO_EFETUADOSCFPG_STATUS_TRANSACAO: TStringField
      FieldName = 'CFPG_STATUS_TRANSACAO'
      Origin = 'CFPG_STATUS_TRANSACAO'
      Size = 8
    end
    object fdqryTB_PGTO_EFETUADOSCFPG_REDE_TRANSACAO: TStringField
      FieldName = 'CFPG_REDE_TRANSACAO'
      Origin = 'CFPG_REDE_TRANSACAO'
      Size = 50
    end
    object fdqryTB_PGTO_EFETUADOSCFPG_NSU_TRANSACAO: TStringField
      FieldName = 'CFPG_NSU_TRANSACAO'
      Origin = 'CFPG_NSU_TRANSACAO'
      Size = 10
    end
    object fdqryTB_PGTO_EFETUADOSCFPG_DT_TRANSACAO: TDateField
      FieldName = 'CFPG_DT_TRANSACAO'
      Origin = 'CFPG_DT_TRANSACAO'
    end
    object fdqryTB_PGTO_EFETUADOSCFPG_HORA_TRANSACAO: TTimeField
      FieldName = 'CFPG_HORA_TRANSACAO'
      Origin = 'CFPG_HORA_TRANSACAO'
    end
    object fdqryTB_PGTO_EFETUADOSCFPG_VALOR_TRANSACAO: TBCDField
      FieldName = 'CFPG_VALOR_TRANSACAO'
      Origin = 'CFPG_VALOR_TRANSACAO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PGTO_EFETUADOSCFPG_VALOR_SAQUE: TBCDField
      FieldName = 'CFPG_VALOR_SAQUE'
      Origin = 'CFPG_VALOR_SAQUE'
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_PGTO_EFETUADOS: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PGTO_EFETUADOS
    Left = 729
    Top = 274
  end
  object fdqryLISTA_PGTO_EFETUADOS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCupomFiscal
    SQL.Strings = (
      'select '
      '    tb_cupom_fiscal_pgto.cfpg_empresa,'
      '    tb_cupom_fiscal_pgto.cfpg_ecf,'
      '    tb_cupom_fiscal_pgto.cfpg_cupom_fiscal,'
      '    tb_cupom_fiscal_pgto.cfpg_ordem,'
      '    tb_cupom_fiscal_pgto.cfpg_forma_pgto,'
      '    tb_cupom_fiscal_pgto.cfpg_especie_moeda,'
      '    tb_cupom_fiscal_pgto.cfpg_valor,'
      '    tb_cupom_fiscal_pgto.cfpg_tef,'
      '    tb_cupom_fiscal_pgto.cfpg_status_transacao,'
      '    tb_cupom_fiscal_pgto.cfpg_rede_transacao,'
      '    tb_cupom_fiscal_pgto.cfpg_nsu_transacao,'
      '    tb_cupom_fiscal_pgto.cfpg_dt_transacao,'
      '    tb_cupom_fiscal_pgto.cfpg_hora_transacao,'
      '    tb_cupom_fiscal_pgto.cfpg_valor_transacao,'
      '    tb_cupom_fiscal_pgto.cfpg_valor_saque,'
      '    tb_ecf_forma_pgto.ecff_indice,'
      '    upper(tb_ecf_forma_pgto.ecff_descricao) as ecff_descricao'
      'from tb_cupom_fiscal_pgto'
      
        '   left outer join tb_ecf_forma_pgto on (tb_cupom_fiscal_pgto.cf' +
        'pg_empresa = tb_ecf_forma_pgto.ecff_empresa) and (tb_cupom_fisca' +
        'l_pgto.cfpg_ecf = tb_ecf_forma_pgto.ecff_ecf) and (tb_cupom_fisc' +
        'al_pgto.cfpg_forma_pgto = tb_ecf_forma_pgto.ecff_id)'
      'where '
      '   ('
      '      (tb_cupom_fiscal_pgto.cfpg_empresa = :cfpg_empresa)'
      '   and '
      '      (tb_cupom_fiscal_pgto.cfpg_ecf = :cfpg_ecf)'
      '   and '
      '      (tb_cupom_fiscal_pgto.cfpg_cupom_fiscal = :cfpg_cupom)'
      '   )'
      'order by tb_cupom_fiscal_pgto.cfpg_ordem')
    Left = 729
    Top = 223
    ParamData = <
      item
        Name = 'CFPG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CFPG_ECF'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CFPG_CUPOM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PGTO_EFETUADOSCFPG_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'CFPG_EMPRESA'
      Origin = 'CFPG_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PGTO_EFETUADOSCFPG_ECF: TIntegerField
      DisplayLabel = 'N'#186' ECF'
      FieldName = 'CFPG_ECF'
      Origin = 'CFPG_ECF'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PGTO_EFETUADOSCFPG_CUPOM_FISCAL: TIntegerField
      DisplayLabel = 'N'#186' Cupom'
      FieldName = 'CFPG_CUPOM_FISCAL'
      Origin = 'CFPG_CUPOM_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PGTO_EFETUADOSCFPG_ORDEM: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'CFPG_ORDEM'
      Origin = 'CFPG_ORDEM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PGTO_EFETUADOSCFPG_FORMA_PGTO: TIntegerField
      DisplayLabel = 'Forma Pgto'
      FieldName = 'CFPG_FORMA_PGTO'
      Origin = 'CFPG_FORMA_PGTO'
    end
    object fdqryLISTA_PGTO_EFETUADOSCFPG_ESPECIE_MOEDA: TStringField
      DisplayLabel = 'Esp'#233'cie Moeda'
      FieldName = 'CFPG_ESPECIE_MOEDA'
      Origin = 'CFPG_ESPECIE_MOEDA'
      Size = 2
    end
    object fdqryLISTA_PGTO_EFETUADOSCFPG_VALOR: TBCDField
      DisplayLabel = 'Valor Cupom'
      FieldName = 'CFPG_VALOR'
      Origin = 'CFPG_VALOR'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PGTO_EFETUADOSCFPG_TEF: TStringField
      DisplayLabel = 'TEF'
      FieldName = 'CFPG_TEF'
      Origin = 'CFPG_TEF'
      Size = 1
    end
    object fdqryLISTA_PGTO_EFETUADOSCFPG_STATUS_TRANSACAO: TStringField
      DisplayLabel = 'Status Transa'#231#227'o'
      FieldName = 'CFPG_STATUS_TRANSACAO'
      Origin = 'CFPG_STATUS_TRANSACAO'
      Size = 8
    end
    object fdqryLISTA_PGTO_EFETUADOSCFPG_REDE_TRANSACAO: TStringField
      DisplayLabel = 'Rede'
      FieldName = 'CFPG_REDE_TRANSACAO'
      Origin = 'CFPG_REDE_TRANSACAO'
      Size = 50
    end
    object fdqryLISTA_PGTO_EFETUADOSCFPG_NSU_TRANSACAO: TStringField
      DisplayLabel = 'NSU'
      FieldName = 'CFPG_NSU_TRANSACAO'
      Origin = 'CFPG_NSU_TRANSACAO'
      Size = 10
    end
    object fdqryLISTA_PGTO_EFETUADOSCFPG_DT_TRANSACAO: TDateField
      DisplayLabel = 'Dt. Transa'#231#227'o'
      FieldName = 'CFPG_DT_TRANSACAO'
      Origin = 'CFPG_DT_TRANSACAO'
    end
    object fdqryLISTA_PGTO_EFETUADOSCFPG_HORA_TRANSACAO: TTimeField
      DisplayLabel = 'Hora Transa'#231#227'o'
      FieldName = 'CFPG_HORA_TRANSACAO'
      Origin = 'CFPG_HORA_TRANSACAO'
    end
    object fdqryLISTA_PGTO_EFETUADOSCFPG_VALOR_TRANSACAO: TBCDField
      DisplayLabel = 'Valor Transa'#231#227'o'
      FieldName = 'CFPG_VALOR_TRANSACAO'
      Origin = 'CFPG_VALOR_TRANSACAO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PGTO_EFETUADOSECFF_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Pgto'
      FieldName = 'ECFF_DESCRICAO'
      Origin = 'ECFF_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_PGTO_EFETUADOSECFF_INDICE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ECFF_INDICE'
      Origin = 'ECFF_INDICE'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_PGTO_EFETUADOSCFPG_VALOR_SAQUE: TBCDField
      FieldName = 'CFPG_VALOR_SAQUE'
      Origin = 'CFPG_VALOR_SAQUE'
      Precision = 18
      Size = 2
    end
  end
  object fdqryPESQUISAR_PRODUTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCupomFiscal
    SQL.Strings = (
      'select'
      '    tb_produto.prd_empresa,'
      '    tb_produto.prd_status,'
      '    tb_produto.prd_id,'
      '    tb_produto.prd_descricao,    '
      '    tb_produto.prd_preco_venda,'
      '    tb_produto.prd_un_venda,'
      '    (select first 1 tb_prod_codigo_barras.prdc_cod_barras '
      '     from tb_prod_codigo_barras   '
      '     where '
      
        '     (tb_prod_codigo_barras.prdc_empresa = :prd_empresa)        ' +
        '          '
      '     and '
      '     (tb_prod_codigo_barras.prdc_produto = tb_produto.prd_id)'
      '     and '
      
        '    (tb_prod_codigo_barras.prdc_principal =  '#39'S'#39')) as prd_cod_ba' +
        'rras,'
      
        '    case when (select coalesce (produto_estoque, 0) from sp_prod' +
        'uto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, curre' +
        'nt_date)) <= 0'
      '         then 0'
      
        '         else (select coalesce (produto_estoque, 0) from sp_prod' +
        'uto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, curre' +
        'nt_date))                     '
      '    end as estoque_produto,'
      ''
      '    case :pPreoPadrao when '#39'C'#39' then tb_produto.prd_preco_custo'
      '                      else tb_produto.prd_preco_venda'
      '    end as prd_preco_padrao,'
      '    tb_produto_tributo.prdt_icms_cst,'
      '    tb_produto_tributo.prdt_icms_aliq   '
      'from tb_produto'
      
        '   left outer join tb_produto_tributo on (tb_produto.prd_empresa' +
        ' = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_' +
        'produto_tributo.prdt_produto)'
      'where'
      '  (tb_produto.prd_empresa = :prd_empresa)'
      ' and '
      '  (tb_produto.prd_status <> '#39'I'#39')  '
      'order by tb_produto.prd_descricao')
    Left = 375
    Top = 123
    ParamData = <
      item
        Name = 'PRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PPREOPADRAO'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 1
      end>
    object fdqryPESQUISAR_PRODUTOPRD_EMPRESA: TIntegerField
      FieldName = 'PRD_EMPRESA'
      Origin = 'PRD_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISAR_PRODUTOPRD_STATUS: TStringField
      Alignment = taCenter
      FieldName = 'PRD_STATUS'
      Origin = 'PRD_STATUS'
      Size = 1
    end
    object fdqryPESQUISAR_PRODUTOPRD_ID: TIntegerField
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISAR_PRODUTOPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryPESQUISAR_PRODUTOPRD_PRECO_VENDA: TBCDField
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      DisplayFormat = ',0.00'
      Precision = 18
    end
    object fdqryPESQUISAR_PRODUTOPRD_UN_VENDA: TStringField
      Alignment = taCenter
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 3
    end
    object fdqryPESQUISAR_PRODUTOPRD_COD_BARRAS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryPESQUISAR_PRODUTOESTOQUE_PRODUTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'ESTOQUE_PRODUTO'
      Origin = 'ESTOQUE_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryPESQUISAR_PRODUTOPRDT_ICMS_CST: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_ICMS_CST'
      Origin = 'PRDT_ICMS_CST'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryPESQUISAR_PRODUTOPRDT_ICMS_ALIQ: TBCDField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_ICMS_ALIQ'
      Origin = 'PRDT_ICMS_ALIQ'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISAR_PRODUTOPRD_PRECO_PADRAO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PRECO_PADRAO'
      Origin = 'PRD_PRECO_PADRAO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      Precision = 18
    end
  end
  object dsPESQUISAR_PRODUTO: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISAR_PRODUTO
    Left = 375
    Top = 173
  end
  object fdtrnsCupomFiscal: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 64
    Top = 24
  end
  object ECFTransacaoTEF: TACBrTEFD
    AutoAtivarGP = False
    ExibirMsgAutenticacao = False
    AutoFinalizarCupom = False
    EsperaSTS = 7
    SuportaReajusteValor = True
    TEFDial.ArqTemp = 'C:\TEF_DIAL\req\intpos.tmp'
    TEFDial.ArqReq = 'C:\TEF_DIAL\req\intpos.001'
    TEFDial.ArqSTS = 'C:\TEF_DIAL\resp\intpos.sts'
    TEFDial.ArqResp = 'C:\TEF_DIAL\resp\intpos.001'
    TEFDial.GPExeName = 'C:\TEF_DIAL\tef_dial.exe'
    TEFDisc.ArqTemp = 'C:\TEF_Disc\req\intpos.tmp'
    TEFDisc.ArqReq = 'C:\TEF_Disc\req\intpos.001'
    TEFDisc.ArqSTS = 'C:\TEF_Disc\resp\intpos.sts'
    TEFDisc.ArqResp = 'C:\TEF_Disc\resp\intpos.001'
    TEFDisc.GPExeName = 'C:\TEF_Disc\tef_Disc.exe'
    TEFHiper.ArqTemp = 'c:\HiperTEF\req\IntPos.tmp'
    TEFHiper.ArqReq = 'C:\HiperTEF\req\IntPos.001'
    TEFHiper.ArqSTS = 'C:\HiperTEF\resp\IntPos.sts'
    TEFHiper.ArqResp = 'C:\HiperTEF\resp\IntPos.001'
    TEFHiper.GPExeName = 'C:\HiperTEF\HiperTEF.exe'
    TEFCliSiTef.OnExibeMenu = ECFTransacaoTEFCliSiTefExibeMenu
    TEFCliSiTef.OnObtemCampo = ECFTransacaoTEFCliSiTefObtemCampo
    TEFVeSPague.EnderecoIP = 'localhost'
    TEFVeSPague.Porta = '60906'
    TEFVeSPague.TemPendencias = False
    TEFVeSPague.TransacaoCRT = 'Cartao Vender'
    TEFVeSPague.TransacaoCHQ = 'Cheque Consultar'
    TEFVeSPague.TransacaoCNC = 'Administracao Cancelar'
    TEFVeSPague.TransacaoReImpressao = 'Administracao Reimprimir'
    TEFVeSPague.TransacaoPendente = 'Administracao Pendente'
    TEFGPU.ArqTemp = 'C:\TEF_GPU\req\intpos.tmp'
    TEFGPU.ArqReq = 'C:\TEF_GPU\req\intpos.001'
    TEFGPU.ArqSTS = 'C:\TEF_GPU\resp\intpos.sts'
    TEFGPU.ArqResp = 'C:\TEF_GPU\resp\intpos.001'
    TEFGPU.GPExeName = 'C:\TEF_GPU\GPU.exe'
    TEFBanese.ArqTemp = 'C:\bcard\req\pergunta.tmp'
    TEFBanese.ArqReq = 'C:\bcard\req\pergunta.txt'
    TEFBanese.ArqSTS = 'C:\bcard\resp\status.txt'
    TEFBanese.ArqResp = 'C:\bcard\resp\resposta.txt'
    TEFBanese.ArqRespBkp = 'C:\bcard\resposta.txt'
    TEFBanese.ArqRespMovBkp = 'C:\bcard\copiamovimento.txt'
    TEFAuttar.ArqTemp = 'C:\Auttar_TefIP\req\intpos.tmp'
    TEFAuttar.ArqReq = 'C:\Auttar_TefIP\req\intpos.001'
    TEFAuttar.ArqSTS = 'C:\Auttar_TefIP\resp\intpos.sts'
    TEFAuttar.ArqResp = 'C:\Auttar_TefIP\resp\intpos.001'
    TEFAuttar.GPExeName = 'C:\Program Files (x86)\Auttar\IntegradorTEF-IP.exe'
    TEFGood.ArqTemp = 'C:\good\gettemp.dat'
    TEFGood.ArqReq = 'C:\good\getreq.dat'
    TEFGood.ArqSTS = 'C:\good\getstat.dat'
    TEFGood.ArqResp = 'C:\good\getresp.dat'
    TEFGood.GPExeName = 'C:\good\GETGoodMed.exe'
    TEFFoxWin.ArqTemp = 'C:\FwTEF\req\intpos.tmp'
    TEFFoxWin.ArqReq = 'C:\FwTEF\req\intpos.001'
    TEFFoxWin.ArqSTS = 'C:\FwTEF\rsp\intpos.sts'
    TEFFoxWin.ArqResp = 'C:\FwTEF\rsp\intpos.001'
    TEFFoxWin.GPExeName = 'C:\FwTEF\bin\FwTEF.exe'
    TEFCliDTEF.ArqResp = ''
    TEFPetrocard.ArqTemp = 'C:\CardTech\req\intpos.tmp'
    TEFPetrocard.ArqReq = 'C:\CardTech\req\intpos.001'
    TEFPetrocard.ArqSTS = 'C:\CardTech\resp\intpos.sts'
    TEFPetrocard.ArqResp = 'C:\CardTech\resp\intpos.001'
    TEFPetrocard.GPExeName = 'C:\CardTech\sac.exe'
    TEFCrediShop.ArqTemp = 'C:\tef_cshp\req\intpos.tmp'
    TEFCrediShop.ArqReq = 'C:\tef_cshp\req\intpos.001'
    TEFCrediShop.ArqSTS = 'C:\tef_cshp\resp\intpos.sts'
    TEFCrediShop.ArqResp = 'C:\tef_cshp\resp\intpos.001'
    TEFCrediShop.GPExeName = 'C:\tef_cshp\vpos_tef.exe'
    TEFTicketCar.ArqTemp = 'C:\TCS\TX\INTTCS.tmp'
    TEFTicketCar.ArqReq = 'C:\TCS\TX\INTTCS.001'
    TEFTicketCar.ArqSTS = 'C:\TCS\RX\INTTCS.RET'
    TEFTicketCar.ArqResp = 'C:\TCS\RX\INTTCS.001'
    TEFTicketCar.GPExeName = 'C:\TCS\tcs.exe'
    TEFTicketCar.NumLoja = 0
    TEFTicketCar.NumCaixa = 0
    TEFTicketCar.AtualizaPrecos = False
    TEFConvCard.ArqTemp = 'C:\ger_convenio\tx\crtsol.tmp'
    TEFConvCard.ArqReq = 'C:\ger_convenio\tx\crtsol.001'
    TEFConvCard.ArqSTS = 'C:\ger_convenio\rx\crtsol.ok'
    TEFConvCard.ArqResp = 'C:\ger_convenio\rx\crtsol.001'
    TEFConvCard.GPExeName = 'C:\ger_convcard\convcard.exe'
    OnAguardaResp = ECFTransacaoTEFAguardaResp
    OnExibeMsg = ECFTransacaoTEFExibeMsg
    OnBloqueiaMouseTeclado = ECFTransacaoTEFBloqueiaMouseTeclado
    OnRestauraFocoAplicacao = ECFTransacaoTEFRestauraFocoAplicacao
    OnComandaECF = ECFTransacaoTEFComandaECF
    OnComandaECFSubtotaliza = ECFTransacaoTEFComandaECFSubtotaliza
    OnComandaECFPagamento = ECFTransacaoTEFComandaECFPagamento
    OnComandaECFAbreVinculado = ECFTransacaoTEFComandaECFAbreVinculado
    OnComandaECFImprimeVia = ECFTransacaoTEFComandaECFImprimeVia
    OnInfoECF = ECFTransacaoTEFInfoECF
    OnAntesFinalizarRequisicao = ECFTransacaoTEFAntesFinalizarRequisicao
    OnDepoisConfirmarTransacoes = ECFTransacaoTEFDepoisConfirmarTransacoes
    OnAntesCancelarTransacao = ECFTransacaoTEFAntesCancelarTransacao
    OnMudaEstadoReq = ECFTransacaoTEFMudaEstadoReq
    OnMudaEstadoResp = ECFTransacaoTEFMudaEstadoResp
    Left = 64
    Top = 420
  end
  object fdqryREALIZA_PGTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCupomFiscal
    SQL.Strings = (
      'select '
      '    tb_cupom_fiscal_pgto.cfpg_empresa,'
      '    tb_cupom_fiscal_pgto.cfpg_ecf,'
      '    tb_cupom_fiscal_pgto.cfpg_cupom_fiscal,'
      '    tb_cupom_fiscal_pgto.cfpg_forma_pgto,'
      '    tb_cupom_fiscal_pgto.cfpg_especie_moeda,'
      '    tb_cupom_fiscal_pgto.cfpg_tef,'
      '    tb_ecf_forma_pgto.ecff_indice,'
      
        '    Sum(coalesce(tb_cupom_fiscal_pgto.cfpg_valor_transacao, 0) +' +
        ' coalesce(tb_cupom_fiscal_pgto.cfpg_valor_saque, 0)) as cfpg_val' +
        'or'
      'from tb_cupom_fiscal_pgto'
      
        '   left outer join tb_ecf_forma_pgto on (tb_cupom_fiscal_pgto.cf' +
        'pg_empresa = tb_ecf_forma_pgto.ecff_empresa) and (tb_cupom_fisca' +
        'l_pgto.cfpg_ecf = tb_ecf_forma_pgto.ecff_ecf) and (tb_cupom_fisc' +
        'al_pgto.cfpg_forma_pgto = tb_ecf_forma_pgto.ecff_id)'
      'where '
      '   ('
      '      (tb_cupom_fiscal_pgto.cfpg_empresa = :cfpg_empresa)'
      '   and '
      '      (tb_cupom_fiscal_pgto.cfpg_ecf = :cfpg_ecf)'
      '   and '
      '      (tb_cupom_fiscal_pgto.cfpg_cupom_fiscal = :cfpg_cupom)'
      '   )'
      'group by tb_cupom_fiscal_pgto.cfpg_empresa,'
      '         tb_cupom_fiscal_pgto.cfpg_ecf,'
      '         tb_cupom_fiscal_pgto.cfpg_cupom_fiscal,'
      '         tb_cupom_fiscal_pgto.cfpg_forma_pgto,'
      '         tb_cupom_fiscal_pgto.cfpg_especie_moeda,'
      '         tb_cupom_fiscal_pgto.cfpg_tef,'
      '         tb_ecf_forma_pgto.ecff_indice'
      ''
      
        'order by tb_cupom_fiscal_pgto.cfpg_tef desc, tb_ecf_forma_pgto.e' +
        'cff_indice')
    Left = 729
    Top = 321
    ParamData = <
      item
        Name = 'CFPG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CFPG_ECF'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CFPG_CUPOM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryREALIZA_PGTOCFPG_EMPRESA: TIntegerField
      FieldName = 'CFPG_EMPRESA'
      Origin = 'CFPG_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREALIZA_PGTOCFPG_ECF: TIntegerField
      FieldName = 'CFPG_ECF'
      Origin = 'CFPG_ECF'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREALIZA_PGTOCFPG_CUPOM_FISCAL: TIntegerField
      FieldName = 'CFPG_CUPOM_FISCAL'
      Origin = 'CFPG_CUPOM_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREALIZA_PGTOCFPG_FORMA_PGTO: TIntegerField
      FieldName = 'CFPG_FORMA_PGTO'
      Origin = 'CFPG_FORMA_PGTO'
    end
    object fdqryREALIZA_PGTOCFPG_ESPECIE_MOEDA: TStringField
      FieldName = 'CFPG_ESPECIE_MOEDA'
      Origin = 'CFPG_ESPECIE_MOEDA'
      Size = 2
    end
    object fdqryREALIZA_PGTOCFPG_TEF: TStringField
      FieldName = 'CFPG_TEF'
      Origin = 'CFPG_TEF'
      Size = 1
    end
    object fdqryREALIZA_PGTOECFF_INDICE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ECFF_INDICE'
      Origin = 'ECFF_INDICE'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryREALIZA_PGTOCFPG_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'CFPG_VALOR'
      Origin = 'CFPG_VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object dsREALIZA_PGTO: TDataSource
    AutoEdit = False
    DataSet = fdqryREALIZA_PGTO
    Left = 729
    Top = 370
  end
  object dsTB_CUPOM_FISCAL_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryTB_CUPOM_FISCAL_ITEM
    Left = 203
    Top = 173
  end
  object fdqryLISTA_CUPOM_ITENS: TFDQuery
    IndexFieldNames = 'CFII_SEQUENCIAL'
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCupomFiscal
    SQL.Strings = (
      'select '
      '    tb_cupom_fiscal_item.cfii_empresa,'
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
      '    tb_cupom_fiscal_item.cfii_imposto_valor,    '
      '    tb_cupom_fiscal_item.cfii_imposto_estadual,'
      '    tb_cupom_fiscal_item.cfii_imposto_municipal,'
      '    tb_cupom_fiscal_item.cfii_icms_valor,'
      '    tb_cupom_fiscal_item.cfii_item_importado,'
      '    tb_produto.prd_descricao'
      'from tb_cupom_fiscal_item'
      
        '   left outer join tb_produto on (tb_cupom_fiscal_item.cfii_empr' +
        'esa = tb_produto.prd_empresa) and (tb_cupom_fiscal_item.cfii_pro' +
        'duto = tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_cupom_fiscal_item.cfii_empresa = :cfii_empresa)'
      '   and '
      
        '      (tb_cupom_fiscal_item.cfii_cupom_fiscal = :cfii_cupom_fisc' +
        'al)'
      '   and'
      '      (tb_cupom_fiscal_item.cfii_situacao = '#39'A'#39') '
      '   )')
    Left = 375
    Top = 420
    ParamData = <
      item
        Name = 'CFII_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CFII_CUPOM_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CUPOM_ITENSCFII_EMPRESA: TIntegerField
      FieldName = 'CFII_EMPRESA'
      Origin = 'CFII_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CUPOM_ITENSCFII_CUPOM_FISCAL: TIntegerField
      FieldName = 'CFII_CUPOM_FISCAL'
      Origin = 'CFII_CUPOM_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CUPOM_ITENSCFII_SEQUENCIAL: TIntegerField
      Alignment = taCenter
      FieldName = 'CFII_SEQUENCIAL'
      Origin = 'CFII_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CUPOM_ITENSCFII_PRODUTO: TIntegerField
      FieldName = 'CFII_PRODUTO'
      Origin = 'CFII_PRODUTO'
    end
    object fdqryLISTA_CUPOM_ITENSCFII_UNIDADE: TStringField
      Alignment = taCenter
      FieldName = 'CFII_UNIDADE'
      Origin = 'CFII_UNIDADE'
      Size = 3
    end
    object fdqryLISTA_CUPOM_ITENSCFII_QUANTIDADE: TFMTBCDField
      FieldName = 'CFII_QUANTIDADE'
      Origin = 'CFII_QUANTIDADE'
      DisplayFormat = ',0.000'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_CUPOM_ITENSCFII_VOLUMES: TIntegerField
      FieldName = 'CFII_VOLUMES'
      Origin = 'CFII_VOLUMES'
    end
    object fdqryLISTA_CUPOM_ITENSCFII_VALOR_UNITARIO: TBCDField
      FieldName = 'CFII_VALOR_UNITARIO'
      Origin = 'CFII_VALOR_UNITARIO'
      DisplayFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_CUPOM_ITENSCFII_SITUACAO: TStringField
      FieldName = 'CFII_SITUACAO'
      Origin = 'CFII_SITUACAO'
      Size = 1
    end
    object fdqryLISTA_CUPOM_ITENSCFII_SUB_TOTAL: TBCDField
      FieldName = 'CFII_SUB_TOTAL'
      Origin = 'CFII_SUB_TOTAL'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CUPOM_ITENSCFII_VALOR_TOTAL: TBCDField
      FieldName = 'CFII_VALOR_TOTAL'
      Origin = 'CFII_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CUPOM_ITENSCFII_INDICADOR_DESCONTO: TStringField
      FieldName = 'CFII_INDICADOR_DESCONTO'
      Origin = 'CFII_INDICADOR_DESCONTO'
      Size = 1
    end
    object fdqryLISTA_CUPOM_ITENSCFII_INDICADOR_ACRESCIMO: TStringField
      FieldName = 'CFII_INDICADOR_ACRESCIMO'
      Origin = 'CFII_INDICADOR_ACRESCIMO'
      Size = 1
    end
    object fdqryLISTA_CUPOM_ITENSCFII_VALOR_DESCONTO: TBCDField
      FieldName = 'CFII_VALOR_DESCONTO'
      Origin = 'CFII_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CUPOM_ITENSCFII_VALOR_ACRESCIMO: TBCDField
      FieldName = 'CFII_VALOR_ACRESCIMO'
      Origin = 'CFII_VALOR_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CUPOM_ITENSCFII_TRIBUTACAO: TStringField
      FieldName = 'CFII_TRIBUTACAO'
      Origin = 'CFII_TRIBUTACAO'
      Size = 5
    end
    object fdqryLISTA_CUPOM_ITENSCFII_ALIQUOTA: TBCDField
      FieldName = 'CFII_ALIQUOTA'
      Origin = 'CFII_ALIQUOTA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CUPOM_ITENSCFII_PRODUTO_DIGITADO: TStringField
      Alignment = taCenter
      FieldName = 'CFII_PRODUTO_DIGITADO'
      Origin = 'CFII_PRODUTO_DIGITADO'
    end
    object fdqryLISTA_CUPOM_ITENSCFII_IMPOSTO_VALOR: TBCDField
      FieldName = 'CFII_IMPOSTO_VALOR'
      Origin = 'CFII_IMPOSTO_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CUPOM_ITENSCFII_IMPOSTO_ESTADUAL: TBCDField
      FieldName = 'CFII_IMPOSTO_ESTADUAL'
      Origin = 'CFII_IMPOSTO_ESTADUAL'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CUPOM_ITENSCFII_IMPOSTO_MUNICIPAL: TBCDField
      FieldName = 'CFII_IMPOSTO_MUNICIPAL'
      Origin = 'CFII_IMPOSTO_MUNICIPAL'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CUPOM_ITENSCFII_ICMS_VALOR: TBCDField
      FieldName = 'CFII_ICMS_VALOR'
      Origin = 'CFII_ICMS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CUPOM_ITENSPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_CUPOM_ITENSCFII_ITEM_IMPORTADO: TStringField
      FieldName = 'CFII_ITEM_IMPORTADO'
      Origin = 'CFII_ITEM_IMPORTADO'
      Size = 1
    end
  end
  object fdqryPESQUISA_CONV_UNIDADE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCupomFiscal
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
    Left = 547
    Top = 420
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
    Left = 547
    Top = 465
  end
  object fdqryLISTA_ORCAMENTO_TOUCH: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCupomFiscal
    SQL.Strings = (
      'select '
      '    tb_orcamento.orc_empresa,'
      '    tb_orcamento.orc_id,'
      '    tb_orcamento.orc_nr_itens,'
      '    tb_orcamento.orc_status,'
      '    tb_orcamento.orc_sub_total,'
      '    tb_orcamento.orc_vendedor,'
      '    tb_orcamento.orc_dt_emissao,'
      '    tb_orcamento.orc_dt_lancamento,'
      '    tb_orcamento.orc_valor_total,'
      '    tb_orcamento.orc_ecf,'
      '    tb_orcamento.orc_comanda,'
      '    tb_orcamento.orc_mesa,'
      '    tb_orcamento.orc_rel_gerencial,'
      '    tb_orcamento.orc_rel_gerencial_coo,'
      '    tb_orcamento.orc_rel_gerencial_cer'
      'from tb_orcamento'
      
        '   left outer join tb_ecf on (tb_orcamento.orc_empresa = tb_ecf.' +
        'ecf_empresa) and (tb_orcamento.orc_ecf = tb_ecf.ecf_id)'
      'where '
      '   ('
      '      (tb_orcamento.orc_empresa = :orc_empresa)'
      '   and '
      
        '      ((tb_orcamento.orc_status = '#39'D'#39') or (tb_orcamento.orc_stat' +
        'us = '#39'S'#39'))'
      '   and'
      '      (tb_orcamento.orc_valor_total > 0)'
      '   and'
      '      (tb_orcamento.orc_tipo_venda <> '#39'D'#39')'
      '   )'
      'order by tb_orcamento.orc_id desc')
    Left = 729
    Top = 417
    ParamData = <
      item
        Name = 'ORC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_ORCAMENTO_TOUCHORC_EMPRESA: TIntegerField
      FieldName = 'ORC_EMPRESA'
      Origin = 'ORC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORCAMENTO_TOUCHORC_ID: TIntegerField
      FieldName = 'ORC_ID'
      Origin = 'ORC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORCAMENTO_TOUCHORC_NR_ITENS: TBCDField
      FieldName = 'ORC_NR_ITENS'
      Origin = 'ORC_NR_ITENS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORCAMENTO_TOUCHORC_STATUS: TStringField
      FieldName = 'ORC_STATUS'
      Origin = 'ORC_STATUS'
      Size = 1
    end
    object fdqryLISTA_ORCAMENTO_TOUCHORC_SUB_TOTAL: TBCDField
      FieldName = 'ORC_SUB_TOTAL'
      Origin = 'ORC_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORCAMENTO_TOUCHORC_VENDEDOR: TIntegerField
      FieldName = 'ORC_VENDEDOR'
      Origin = 'ORC_VENDEDOR'
    end
    object fdqryLISTA_ORCAMENTO_TOUCHORC_DT_EMISSAO: TDateField
      FieldName = 'ORC_DT_EMISSAO'
      Origin = 'ORC_DT_EMISSAO'
    end
    object fdqryLISTA_ORCAMENTO_TOUCHORC_VALOR_TOTAL: TBCDField
      FieldName = 'ORC_VALOR_TOTAL'
      Origin = 'ORC_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORCAMENTO_TOUCHORC_ECF: TIntegerField
      FieldName = 'ORC_ECF'
      Origin = 'ORC_ECF'
    end
    object fdqryLISTA_ORCAMENTO_TOUCHORC_COMANDA: TIntegerField
      FieldName = 'ORC_COMANDA'
      Origin = 'ORC_COMANDA'
    end
    object fdqryLISTA_ORCAMENTO_TOUCHORC_MESA: TIntegerField
      FieldName = 'ORC_MESA'
      Origin = 'ORC_MESA'
    end
    object fdqryLISTA_ORCAMENTO_TOUCHORC_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'ORC_DT_LANCAMENTO'
      Origin = 'ORC_DT_LANCAMENTO'
    end
    object fdqryLISTA_ORCAMENTO_TOUCHORC_REL_GERENCIAL: TStringField
      FieldName = 'ORC_REL_GERENCIAL'
      Origin = 'ORC_REL_GERENCIAL'
      Size = 1
    end
    object fdqryLISTA_ORCAMENTO_TOUCHORC_REL_GERENCIAL_COO: TIntegerField
      FieldName = 'ORC_REL_GERENCIAL_COO'
      Origin = 'ORC_REL_GERENCIAL_COO'
    end
    object fdqryLISTA_ORCAMENTO_TOUCHORC_REL_GERENCIAL_CER: TIntegerField
      FieldName = 'ORC_REL_GERENCIAL_CER'
      Origin = 'ORC_REL_GERENCIAL_CER'
    end
  end
  object dsLISTA_ORCAMENTO_TOUCH: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_ORCAMENTO_TOUCH
    Left = 729
    Top = 464
  end
  object fdqryIMP_CONF_MESA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCupomFiscal
    SQL.Strings = (
      'select'
      '    tb_orcamento.orc_comanda,'
      '    tb_orcamento.orc_id,'
      '    tb_orcamento.orc_vendedor,'
      '    tb_vendedor.vdr_fantasia_apelido,'
      '    tb_orcamento.orc_dt_emissao,'
      '    tb_orcamento.orc_dt_lancamento,'
      '    tb_orcamento.orc_nr_itens,'
      '    tb_orcamento.orc_valor_total,'
      '    tb_orcamento_item.orci_sequencial,'
      '    tb_orcamento_item.orci_quantidade,'
      '    tb_orcamento_item.orci_produto,'
      '    tb_produto.prd_descricao,'
      '    tb_orcamento_item.orci_unidade,'
      '    tb_orcamento_item.orci_sub_total,'
      '    tb_orcamento_item.orci_valor_total,'
      '    tb_orcamento_item.orci_comanda'
      'from tb_orcamento_item'
      
        '   left outer join tb_orcamento on (tb_orcamento_item.orci_empre' +
        'sa = tb_orcamento.orc_empresa) and (tb_orcamento_item.orci_orcam' +
        'ento = tb_orcamento.orc_id)'
      
        '   left outer join tb_produto on (tb_orcamento_item.orci_empresa' +
        ' = tb_produto.prd_empresa) and (tb_orcamento_item.orci_produto =' +
        ' tb_produto.prd_id)'
      
        '   left outer join tb_vendedor on (tb_orcamento.orc_vendedor = t' +
        'b_vendedor.vdr_id) and (tb_orcamento.orc_empresa = tb_vendedor.v' +
        'dr_empresa)'
      'where '
      '   ('
      '      (tb_orcamento_item.orci_empresa = :orci_empresa)'
      '   and '
      '      (tb_orcamento_item.orci_orcamento = :orci_id)'
      '   )')
    Left = 892
    Top = 24
    ParamData = <
      item
        Name = 'ORCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORCI_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMP_CONF_MESAORC_COMANDA: TIntegerField
      FieldName = 'ORC_COMANDA'
      Origin = 'ORC_COMANDA'
    end
    object fdqryIMP_CONF_MESAORC_ID: TIntegerField
      FieldName = 'ORC_ID'
      Origin = 'ORC_ID'
    end
    object fdqryIMP_CONF_MESAORC_VENDEDOR: TIntegerField
      FieldName = 'ORC_VENDEDOR'
      Origin = 'ORC_VENDEDOR'
    end
    object fdqryIMP_CONF_MESAVDR_FANTASIA_APELIDO: TStringField
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryIMP_CONF_MESAORC_DT_EMISSAO: TDateField
      FieldName = 'ORC_DT_EMISSAO'
      Origin = 'ORC_DT_EMISSAO'
    end
    object fdqryIMP_CONF_MESAORC_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'ORC_DT_LANCAMENTO'
      Origin = 'ORC_DT_LANCAMENTO'
    end
    object fdqryIMP_CONF_MESAORCI_SEQUENCIAL: TIntegerField
      FieldName = 'ORCI_SEQUENCIAL'
      Origin = 'ORCI_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_CONF_MESAORCI_QUANTIDADE: TFMTBCDField
      FieldName = 'ORCI_QUANTIDADE'
      Origin = 'ORCI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryIMP_CONF_MESAORCI_PRODUTO: TIntegerField
      FieldName = 'ORCI_PRODUTO'
      Origin = 'ORCI_PRODUTO'
    end
    object fdqryIMP_CONF_MESAPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryIMP_CONF_MESAORCI_SUB_TOTAL: TBCDField
      FieldName = 'ORCI_SUB_TOTAL'
      Origin = 'ORCI_SUB_TOTAL'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_CONF_MESAORCI_VALOR_TOTAL: TBCDField
      FieldName = 'ORCI_VALOR_TOTAL'
      Origin = 'ORCI_VALOR_TOTAL'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_CONF_MESAORC_NR_ITENS: TBCDField
      FieldName = 'ORC_NR_ITENS'
      Origin = 'ORC_NR_ITENS'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_CONF_MESAORC_VALOR_TOTAL: TBCDField
      FieldName = 'ORC_VALOR_TOTAL'
      Origin = 'ORC_VALOR_TOTAL'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_CONF_MESAORCI_UNIDADE: TStringField
      FieldName = 'ORCI_UNIDADE'
      Origin = 'ORCI_UNIDADE'
      Size = 3
    end
    object fdqryIMP_CONF_MESAORCI_COMANDA: TIntegerField
      FieldName = 'ORCI_COMANDA'
      Origin = 'ORCI_COMANDA'
    end
  end
  object fdqryLISTA_ORCAMENTO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCupomFiscal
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
      '    tb_produto.prd_aplica_desconto,'
      '    tb_produto.prd_foto'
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
    Left = 203
    Top = 465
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
    object fdqryLISTA_ORCAMENTO_ITEMPRD_FOTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_FOTO'
      Origin = 'PRD_FOTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 500
    end
  end
  object fdqryINFO_ORCAMENTO_GER: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCupomFiscal
    SQL.Strings = (
      'select'
      '  tb_orcamento.orc_id,'
      '  tb_orcamento.orc_comanda,'
      '  tb_orcamento.orc_rel_gerencial,'
      '  tb_orcamento.orc_rel_gerencial_coo,'
      '  tb_orcamento.orc_rel_gerencial_cer'
      'from tb_orcamento'
      'where '
      '   ('
      '      (tb_orcamento.orc_empresa = :orc_empresa)'
      '   and '
      '      (tb_orcamento.orc_id = :orc_id)'
      '   )')
    Left = 892
    Top = 73
    ParamData = <
      item
        Name = 'ORC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'ORC_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryINFO_ORCAMENTO_GERORC_ID: TIntegerField
      FieldName = 'ORC_ID'
      Origin = 'ORC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryINFO_ORCAMENTO_GERORC_COMANDA: TIntegerField
      FieldName = 'ORC_COMANDA'
      Origin = 'ORC_COMANDA'
    end
    object fdqryINFO_ORCAMENTO_GERORC_REL_GERENCIAL: TStringField
      FieldName = 'ORC_REL_GERENCIAL'
      Origin = 'ORC_REL_GERENCIAL'
      Size = 1
    end
    object fdqryINFO_ORCAMENTO_GERORC_REL_GERENCIAL_COO: TIntegerField
      FieldName = 'ORC_REL_GERENCIAL_COO'
      Origin = 'ORC_REL_GERENCIAL_COO'
    end
    object fdqryINFO_ORCAMENTO_GERORC_REL_GERENCIAL_CER: TIntegerField
      FieldName = 'ORC_REL_GERENCIAL_CER'
      Origin = 'ORC_REL_GERENCIAL_CER'
    end
  end
  object fdqryMENU_FISCAL_S2: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCupomFiscal
    SQL.Strings = (
      'select '
      '    tb_orcamento.orc_empresa,'
      '    tb_orcamento.orc_id,'
      '    tb_orcamento.orc_nr_itens,'
      '    tb_orcamento.orc_status,'
      '    tb_orcamento.orc_sub_total,'
      '    tb_orcamento.orc_vendedor,'
      '    tb_orcamento.orc_dt_emissao,'
      '    tb_orcamento.orc_dt_lancamento,'
      '    tb_orcamento.orc_valor_total,'
      '    tb_orcamento.orc_ecf,'
      '    tb_orcamento.orc_comanda,'
      '    tb_orcamento.orc_mesa,'
      '    tb_orcamento.orc_rel_gerencial,'
      '    tb_orcamento.orc_rel_gerencial_coo,'
      '    tb_orcamento.orc_rel_gerencial_cer'
      'from tb_orcamento'
      
        '   left outer join tb_ecf on (tb_orcamento.orc_empresa = tb_ecf.' +
        'ecf_empresa) and (tb_orcamento.orc_ecf = tb_ecf.ecf_id)'
      'where '
      '   ('
      '      (tb_orcamento.orc_empresa = :orc_empresa)'
      '   and '
      '      (tb_orcamento.orc_status = '#39'D'#39')'
      '   and'
      '      (tb_orcamento.orc_valor_total > 0)'
      '   )'
      'order by tb_orcamento.orc_id desc')
    Left = 892
    Top = 123
    ParamData = <
      item
        Name = 'ORC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryMENU_FISCAL_S2ORC_EMPRESA: TIntegerField
      FieldName = 'ORC_EMPRESA'
      Origin = 'ORC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryMENU_FISCAL_S2ORC_ID: TIntegerField
      FieldName = 'ORC_ID'
      Origin = 'ORC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryMENU_FISCAL_S2ORC_NR_ITENS: TBCDField
      FieldName = 'ORC_NR_ITENS'
      Origin = 'ORC_NR_ITENS'
      Precision = 18
      Size = 2
    end
    object fdqryMENU_FISCAL_S2ORC_STATUS: TStringField
      FieldName = 'ORC_STATUS'
      Origin = 'ORC_STATUS'
      Size = 1
    end
    object fdqryMENU_FISCAL_S2ORC_SUB_TOTAL: TBCDField
      FieldName = 'ORC_SUB_TOTAL'
      Origin = 'ORC_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryMENU_FISCAL_S2ORC_VENDEDOR: TIntegerField
      FieldName = 'ORC_VENDEDOR'
      Origin = 'ORC_VENDEDOR'
    end
    object fdqryMENU_FISCAL_S2ORC_DT_EMISSAO: TDateField
      FieldName = 'ORC_DT_EMISSAO'
      Origin = 'ORC_DT_EMISSAO'
    end
    object fdqryMENU_FISCAL_S2ORC_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'ORC_DT_LANCAMENTO'
      Origin = 'ORC_DT_LANCAMENTO'
    end
    object fdqryMENU_FISCAL_S2ORC_VALOR_TOTAL: TBCDField
      FieldName = 'ORC_VALOR_TOTAL'
      Origin = 'ORC_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryMENU_FISCAL_S2ORC_ECF: TIntegerField
      FieldName = 'ORC_ECF'
      Origin = 'ORC_ECF'
    end
    object fdqryMENU_FISCAL_S2ORC_COMANDA: TIntegerField
      FieldName = 'ORC_COMANDA'
      Origin = 'ORC_COMANDA'
    end
    object fdqryMENU_FISCAL_S2ORC_MESA: TIntegerField
      FieldName = 'ORC_MESA'
      Origin = 'ORC_MESA'
    end
    object fdqryMENU_FISCAL_S2ORC_REL_GERENCIAL: TStringField
      FieldName = 'ORC_REL_GERENCIAL'
      Origin = 'ORC_REL_GERENCIAL'
      Size = 1
    end
    object fdqryMENU_FISCAL_S2ORC_REL_GERENCIAL_COO: TIntegerField
      FieldName = 'ORC_REL_GERENCIAL_COO'
      Origin = 'ORC_REL_GERENCIAL_COO'
    end
    object fdqryMENU_FISCAL_S2ORC_REL_GERENCIAL_CER: TIntegerField
      FieldName = 'ORC_REL_GERENCIAL_CER'
      Origin = 'ORC_REL_GERENCIAL_CER'
    end
  end
  object fdqryMENU_FISCAL_S3: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCupomFiscal
    SQL.Strings = (
      'select'
      '    tb_orcamento.orc_comanda,'
      '    tb_orcamento.orc_id,'
      '    tb_orcamento.orc_vendedor,'
      '    tb_vendedor.vdr_fantasia_apelido,'
      '    tb_orcamento.orc_dt_emissao,'
      '    tb_orcamento.orc_dt_lancamento,'
      '    tb_orcamento.orc_nr_itens,'
      '    tb_orcamento.orc_valor_total,'
      '    tb_orcamento_item.orci_sequencial,'
      '    tb_orcamento_item.orci_quantidade,'
      '    tb_orcamento_item.orci_produto,'
      '    tb_produto.prd_descricao,'
      '    tb_orcamento_item.orci_unidade,'
      '    tb_orcamento_item.orci_valor_unitario,'
      '    tb_orcamento_item.orci_sub_total,'
      '    tb_orcamento_item.orci_valor_total,'
      '    tb_orcamento_item.orci_comanda'
      'from tb_orcamento_item'
      
        '   left outer join tb_orcamento on (tb_orcamento_item.orci_empre' +
        'sa = tb_orcamento.orc_empresa) and (tb_orcamento_item.orci_orcam' +
        'ento = tb_orcamento.orc_id)'
      
        '   left outer join tb_produto on (tb_orcamento_item.orci_empresa' +
        ' = tb_produto.prd_empresa) and (tb_orcamento_item.orci_produto =' +
        ' tb_produto.prd_id)'
      
        '   left outer join tb_vendedor on (tb_orcamento.orc_vendedor = t' +
        'b_vendedor.vdr_id) and (tb_orcamento.orc_empresa = tb_vendedor.v' +
        'dr_empresa)'
      'where '
      '   ('
      '      (tb_orcamento_item.orci_empresa = :orci_empresa)'
      '   and '
      '      (tb_orcamento.orc_status = '#39'D'#39')'
      '   and'
      '      (tb_orcamento.orc_valor_total > 0)'
      '   )'
      'order by tb_orcamento.orc_id desc')
    Left = 892
    Top = 173
    ParamData = <
      item
        Name = 'ORCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryMENU_FISCAL_S3ORC_COMANDA: TIntegerField
      FieldName = 'ORC_COMANDA'
      Origin = 'ORC_COMANDA'
    end
    object fdqryMENU_FISCAL_S3ORC_ID: TIntegerField
      FieldName = 'ORC_ID'
      Origin = 'ORC_ID'
    end
    object fdqryMENU_FISCAL_S3ORC_VENDEDOR: TIntegerField
      FieldName = 'ORC_VENDEDOR'
      Origin = 'ORC_VENDEDOR'
    end
    object fdqryMENU_FISCAL_S3VDR_FANTASIA_APELIDO: TStringField
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryMENU_FISCAL_S3ORC_DT_EMISSAO: TDateField
      FieldName = 'ORC_DT_EMISSAO'
      Origin = 'ORC_DT_EMISSAO'
    end
    object fdqryMENU_FISCAL_S3ORC_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'ORC_DT_LANCAMENTO'
      Origin = 'ORC_DT_LANCAMENTO'
    end
    object fdqryMENU_FISCAL_S3ORC_NR_ITENS: TBCDField
      FieldName = 'ORC_NR_ITENS'
      Origin = 'ORC_NR_ITENS'
      Precision = 18
      Size = 2
    end
    object fdqryMENU_FISCAL_S3ORC_VALOR_TOTAL: TBCDField
      FieldName = 'ORC_VALOR_TOTAL'
      Origin = 'ORC_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryMENU_FISCAL_S3ORCI_SEQUENCIAL: TIntegerField
      FieldName = 'ORCI_SEQUENCIAL'
      Origin = 'ORCI_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryMENU_FISCAL_S3ORCI_QUANTIDADE: TFMTBCDField
      FieldName = 'ORCI_QUANTIDADE'
      Origin = 'ORCI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryMENU_FISCAL_S3ORCI_PRODUTO: TIntegerField
      FieldName = 'ORCI_PRODUTO'
      Origin = 'ORCI_PRODUTO'
    end
    object fdqryMENU_FISCAL_S3PRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryMENU_FISCAL_S3ORCI_UNIDADE: TStringField
      FieldName = 'ORCI_UNIDADE'
      Origin = 'ORCI_UNIDADE'
      Size = 3
    end
    object fdqryMENU_FISCAL_S3ORCI_SUB_TOTAL: TBCDField
      FieldName = 'ORCI_SUB_TOTAL'
      Origin = 'ORCI_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryMENU_FISCAL_S3ORCI_VALOR_TOTAL: TBCDField
      FieldName = 'ORCI_VALOR_TOTAL'
      Origin = 'ORCI_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryMENU_FISCAL_S3ORCI_COMANDA: TIntegerField
      FieldName = 'ORCI_COMANDA'
      Origin = 'ORCI_COMANDA'
    end
    object fdqryMENU_FISCAL_S3ORCI_VALOR_UNITARIO: TBCDField
      FieldName = 'ORCI_VALOR_UNITARIO'
      Origin = 'ORCI_VALOR_UNITARIO'
      Precision = 18
    end
  end
  object fdqryMENU_FISCAL_R01: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCupomFiscal
    SQL.Strings = (
      'select '
      '    tb_ecf_r01.r01_empresa,'
      '    tb_ecf_r01.r01_num_fab,'
      '    tb_ecf_r01.r01_mf_adicional,'
      '    tb_ecf_r01.r01_tipo_ecf,'
      '    tb_ecf_r01.r01_marca_ecf,'
      '    tb_ecf_r01.r01_modelo_ecf,'
      '    tb_ecf_r01.r01_versao_sb,'
      '    tb_ecf_r01.r01_dt_inst,'
      '    tb_ecf_r01.r01_hr_inst_sb,'
      '    tb_ecf_r01.r01_num_seq_ecf,'
      '    tb_ecf_r01.r01_cnpj,'
      '    tb_ecf_r01.r01_ie,'
      '    tb_ecf_r01.r01_cnpj_sh,'
      '    tb_ecf_r01.r01_ie_sh,'
      '    tb_ecf_r01.r01_im_sh,'
      '    tb_ecf_r01.r01_nome_sh,'
      '    tb_ecf_r01.r01_nome_paf,'
      '    tb_ecf_r01.r01_versao_paf,'
      '    tb_ecf_r01.r01_cod_md5,'
      '    tb_ecf_r01.r01_er_paf_ecf'
      'from tb_ecf_r01'
      'where '
      '   ('
      '      (tb_ecf_r01.r01_empresa = :r01_empresa)'
      '   )')
    Left = 892
    Top = 223
    ParamData = <
      item
        Name = 'R01_EMPRESA'
        ParamType = ptInput
      end>
    object fdqryMENU_FISCAL_R01R01_EMPRESA: TIntegerField
      FieldName = 'R01_EMPRESA'
      Origin = 'R01_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryMENU_FISCAL_R01R01_NUM_FAB: TStringField
      FieldName = 'R01_NUM_FAB'
      Origin = 'R01_NUM_FAB'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 40
    end
    object fdqryMENU_FISCAL_R01R01_MF_ADICIONAL: TStringField
      FieldName = 'R01_MF_ADICIONAL'
      Origin = 'R01_MF_ADICIONAL'
      Size = 1
    end
    object fdqryMENU_FISCAL_R01R01_TIPO_ECF: TStringField
      FieldName = 'R01_TIPO_ECF'
      Origin = 'R01_TIPO_ECF'
      Size = 10
    end
    object fdqryMENU_FISCAL_R01R01_MARCA_ECF: TStringField
      FieldName = 'R01_MARCA_ECF'
      Origin = 'R01_MARCA_ECF'
    end
    object fdqryMENU_FISCAL_R01R01_MODELO_ECF: TStringField
      FieldName = 'R01_MODELO_ECF'
      Origin = 'R01_MODELO_ECF'
    end
    object fdqryMENU_FISCAL_R01R01_VERSAO_SB: TStringField
      FieldName = 'R01_VERSAO_SB'
      Origin = 'R01_VERSAO_SB'
      Size = 10
    end
    object fdqryMENU_FISCAL_R01R01_DT_INST: TStringField
      FieldName = 'R01_DT_INST'
      Origin = 'R01_DT_INST'
      Size = 8
    end
    object fdqryMENU_FISCAL_R01R01_HR_INST_SB: TStringField
      FieldName = 'R01_HR_INST_SB'
      Origin = 'R01_HR_INST_SB'
      Size = 6
    end
    object fdqryMENU_FISCAL_R01R01_NUM_SEQ_ECF: TStringField
      FieldName = 'R01_NUM_SEQ_ECF'
      Origin = 'R01_NUM_SEQ_ECF'
      Size = 3
    end
    object fdqryMENU_FISCAL_R01R01_CNPJ: TStringField
      FieldName = 'R01_CNPJ'
      Origin = 'R01_CNPJ'
      Size = 14
    end
    object fdqryMENU_FISCAL_R01R01_IE: TStringField
      FieldName = 'R01_IE'
      Origin = 'R01_IE'
      Size = 14
    end
    object fdqryMENU_FISCAL_R01R01_CNPJ_SH: TStringField
      FieldName = 'R01_CNPJ_SH'
      Origin = 'R01_CNPJ_SH'
      Size = 14
    end
    object fdqryMENU_FISCAL_R01R01_IE_SH: TStringField
      FieldName = 'R01_IE_SH'
      Origin = 'R01_IE_SH'
      Size = 14
    end
    object fdqryMENU_FISCAL_R01R01_NOME_SH: TStringField
      FieldName = 'R01_NOME_SH'
      Origin = 'R01_NOME_SH'
      Size = 40
    end
    object fdqryMENU_FISCAL_R01R01_NOME_PAF: TStringField
      FieldName = 'R01_NOME_PAF'
      Origin = 'R01_NOME_PAF'
      Size = 40
    end
    object fdqryMENU_FISCAL_R01R01_VERSAO_PAF: TStringField
      FieldName = 'R01_VERSAO_PAF'
      Origin = 'R01_VERSAO_PAF'
      Size = 10
    end
    object fdqryMENU_FISCAL_R01R01_COD_MD5: TStringField
      FieldName = 'R01_COD_MD5'
      Origin = 'R01_COD_MD5'
      Size = 32
    end
    object fdqryMENU_FISCAL_R01R01_ER_PAF_ECF: TStringField
      FieldName = 'R01_ER_PAF_ECF'
      Origin = 'R01_ER_PAF_ECF'
      Size = 4
    end
    object fdqryMENU_FISCAL_R01R01_IM_SH: TStringField
      FieldName = 'R01_IM_SH'
      Origin = 'R01_IM_SH'
      Size = 14
    end
  end
  object dsLISTA_CUPOM_ITENS: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CUPOM_ITENS
    Left = 379
    Top = 465
  end
  object fdqryLISTA_ITENS_VENDIDOS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCupomFiscal
    SQL.Strings = (
      'select '
      '    tb_cupom_fiscal_item.cfii_empresa,'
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
      '    tb_cupom_fiscal_item.cfii_imposto_valor,    '
      '    tb_cupom_fiscal_item.cfii_imposto_estadual,'
      '    tb_cupom_fiscal_item.cfii_imposto_municipal,'
      '    tb_cupom_fiscal_item.cfii_icms_valor,'
      '    tb_produto.prd_descricao,'
      '    tb_cupom_fiscal_item.cfii_status_item'
      'from tb_cupom_fiscal_item'
      
        '   left outer join tb_produto on (tb_cupom_fiscal_item.cfii_empr' +
        'esa = tb_produto.prd_empresa) and (tb_cupom_fiscal_item.cfii_pro' +
        'duto = tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_cupom_fiscal_item.cfii_empresa = :cfii_empresa)'
      '   and '
      
        '      (tb_cupom_fiscal_item.cfii_cupom_fiscal = :cfii_cupom_fisc' +
        'al)'
      '   )'
      'order by tb_cupom_fiscal_item.cfii_sequencial desc')
    Left = 892
    Top = 274
    ParamData = <
      item
        Name = 'CFII_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CFII_CUPOM_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_ITENS_VENDIDOSCFII_EMPRESA: TIntegerField
      FieldName = 'CFII_EMPRESA'
      Origin = 'CFII_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ITENS_VENDIDOSCFII_CUPOM_FISCAL: TIntegerField
      FieldName = 'CFII_CUPOM_FISCAL'
      Origin = 'CFII_CUPOM_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ITENS_VENDIDOSCFII_SEQUENCIAL: TIntegerField
      FieldName = 'CFII_SEQUENCIAL'
      Origin = 'CFII_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ITENS_VENDIDOSCFII_PRODUTO: TIntegerField
      FieldName = 'CFII_PRODUTO'
      Origin = 'CFII_PRODUTO'
    end
    object fdqryLISTA_ITENS_VENDIDOSCFII_UNIDADE: TStringField
      Alignment = taCenter
      FieldName = 'CFII_UNIDADE'
      Origin = 'CFII_UNIDADE'
      Size = 3
    end
    object fmtbcdfldLISTA_ITENS_VENDIDOSCFII_QUANTIDADE: TFMTBCDField
      FieldName = 'CFII_QUANTIDADE'
      Origin = 'CFII_QUANTIDADE'
      DisplayFormat = ',0.000'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_ITENS_VENDIDOSCFII_VOLUMES: TIntegerField
      FieldName = 'CFII_VOLUMES'
      Origin = 'CFII_VOLUMES'
    end
    object fdqryLISTA_ITENS_VENDIDOSCFII_VALOR_UNITARIO: TBCDField
      FieldName = 'CFII_VALOR_UNITARIO'
      Origin = 'CFII_VALOR_UNITARIO'
      DisplayFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_ITENS_VENDIDOSCFII_SITUACAO: TStringField
      Alignment = taCenter
      FieldName = 'CFII_SITUACAO'
      Origin = 'CFII_SITUACAO'
      Size = 1
    end
    object fdqryLISTA_ITENS_VENDIDOSCFII_SUB_TOTAL: TBCDField
      FieldName = 'CFII_SUB_TOTAL'
      Origin = 'CFII_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ITENS_VENDIDOSCFII_VALOR_TOTAL: TBCDField
      FieldName = 'CFII_VALOR_TOTAL'
      Origin = 'CFII_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ITENS_VENDIDOSCFII_INDICADOR_DESCONTO: TStringField
      FieldName = 'CFII_INDICADOR_DESCONTO'
      Origin = 'CFII_INDICADOR_DESCONTO'
      Size = 1
    end
    object fdqryLISTA_ITENS_VENDIDOSCFII_INDICADOR_ACRESCIMO: TStringField
      FieldName = 'CFII_INDICADOR_ACRESCIMO'
      Origin = 'CFII_INDICADOR_ACRESCIMO'
      Size = 1
    end
    object fdqryLISTA_ITENS_VENDIDOSCFII_VALOR_DESCONTO: TBCDField
      FieldName = 'CFII_VALOR_DESCONTO'
      Origin = 'CFII_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ITENS_VENDIDOSCFII_VALOR_ACRESCIMO: TBCDField
      FieldName = 'CFII_VALOR_ACRESCIMO'
      Origin = 'CFII_VALOR_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ITENS_VENDIDOSCFII_TRIBUTACAO: TStringField
      Alignment = taCenter
      FieldName = 'CFII_TRIBUTACAO'
      Origin = 'CFII_TRIBUTACAO'
      Size = 5
    end
    object fdqryLISTA_ITENS_VENDIDOSCFII_ALIQUOTA: TBCDField
      FieldName = 'CFII_ALIQUOTA'
      Origin = 'CFII_ALIQUOTA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ITENS_VENDIDOSCFII_PRODUTO_DIGITADO: TStringField
      Alignment = taRightJustify
      FieldName = 'CFII_PRODUTO_DIGITADO'
      Origin = 'CFII_PRODUTO_DIGITADO'
    end
    object fdqryLISTA_ITENS_VENDIDOSCFII_IMPOSTO_VALOR: TBCDField
      FieldName = 'CFII_IMPOSTO_VALOR'
      Origin = 'CFII_IMPOSTO_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ITENS_VENDIDOSCFII_IMPOSTO_ESTADUAL: TBCDField
      FieldName = 'CFII_IMPOSTO_ESTADUAL'
      Origin = 'CFII_IMPOSTO_ESTADUAL'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ITENS_VENDIDOSCFII_IMPOSTO_MUNICIPAL: TBCDField
      FieldName = 'CFII_IMPOSTO_MUNICIPAL'
      Origin = 'CFII_IMPOSTO_MUNICIPAL'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ITENS_VENDIDOSCFII_ICMS_VALOR: TBCDField
      FieldName = 'CFII_ICMS_VALOR'
      Origin = 'CFII_ICMS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ITENS_VENDIDOSPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ITENS_VENDIDOSCFII_STATUS_ITEM: TStringField
      FieldName = 'CFII_STATUS_ITEM'
      Origin = 'CFII_STATUS_ITEM'
      Size = 1
    end
  end
  object dsLISTA_ITENS_VENDIDOS: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_ITENS_VENDIDOS
    Left = 892
    Top = 321
  end
  object fdqryTB_CUPOM_FISCAL_COMANDA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCupomFiscal
    SQL.Strings = (
      'select'
      '   tb_cupom_fiscal_comanda.cfic_empresa,'
      '   tb_cupom_fiscal_comanda.cfic_cupom_fiscal,'
      '   tb_cupom_fiscal_comanda.cfic_orcamento,'
      '   tb_cupom_fiscal_comanda.cfic_comanda,'
      '   tb_cupom_fiscal_comanda.cfic_status_anterior'
      'from tb_cupom_fiscal_comanda'
      'where'
      '     (tb_cupom_fiscal_comanda.cfic_empresa = :cfic_empresa)'
      
        '  and                                                           ' +
        '                                  '
      
        '     (tb_cupom_fiscal_comanda.cfic_cupom_fiscal = :cfic_cupom_fi' +
        'scal)')
    Left = 892
    Top = 370
    ParamData = <
      item
        Name = 'CFIC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CFIC_CUPOM_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_CUPOM_FISCAL_COMANDACFIC_EMPRESA: TIntegerField
      FieldName = 'CFIC_EMPRESA'
      Origin = 'CFIC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CUPOM_FISCAL_COMANDACFIC_CUPOM_FISCAL: TIntegerField
      FieldName = 'CFIC_CUPOM_FISCAL'
      Origin = 'CFIC_CUPOM_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CUPOM_FISCAL_COMANDACFIC_ORCAMENTO: TIntegerField
      FieldName = 'CFIC_ORCAMENTO'
      Origin = 'CFIC_ORCAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CUPOM_FISCAL_COMANDACFIC_COMANDA: TIntegerField
      FieldName = 'CFIC_COMANDA'
      Origin = 'CFIC_COMANDA'
    end
    object fdqryTB_CUPOM_FISCAL_COMANDACFIC_STATUS_ANTERIOR: TStringField
      FieldName = 'CFIC_STATUS_ANTERIOR'
      Origin = 'CFIC_STATUS_ANTERIOR'
      Size = 1
    end
  end
end
