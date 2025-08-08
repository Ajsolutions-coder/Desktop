object DMNotaSerieD: TDMNotaSerieD
  OldCreateOrder = False
  Height = 471
  Width = 912
  object fdtrnsNotaSerieD: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 48
    Top = 32
  end
  object fdqryTB_NOTA_SERIE_D: TFDQuery
    OnCalcFields = fdqryTB_NOTA_SERIE_DCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaSerieD
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_consumidor.nfc_empresa,'
      '    tb_nota_fiscal_consumidor.nfc_id,'
      '    tb_nota_fiscal_consumidor.nfc_dt_venda,'
      '    tb_nota_fiscal_consumidor.nfc_sub_total,'
      '    tb_nota_fiscal_consumidor.nfc_valor_total,'
      '    tb_nota_fiscal_consumidor.nfc_valor_desconto,'
      '    tb_nota_fiscal_consumidor.nfc_valor_acrescimo,'
      '    tb_nota_fiscal_consumidor.nfc_situacao,'
      '    tb_nota_fiscal_consumidor.nfc_numero'
      'from tb_nota_fiscal_consumidor'
      'where '
      '   ('
      '      (tb_nota_fiscal_consumidor.nfc_empresa = :nfc_empresa)'
      '   and '
      '      (tb_nota_fiscal_consumidor.nfc_id = :nfc_id)'
      '   )')
    Left = 55
    Top = 104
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
    object fdqryTB_NOTA_SERIE_DNFC_VALOR_ACRESCIMO: TBCDField
      FieldName = 'NFC_VALOR_ACRESCIMO'
      Origin = 'NFC_VALOR_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERIE_DNFC_NUMERO: TIntegerField
      FieldName = 'NFC_NUMERO'
      Origin = 'NFC_NUMERO'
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
    object fdqryTB_NOTA_SERIE_DFC_VALOR_ACRESCIMO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_ACRESCIMO'
    end
  end
  object dsTB_NOTA_SERIE_D: TDataSource
    DataSet = fdqryTB_NOTA_SERIE_D
    Left = 55
    Top = 160
  end
  object fdqryTB_NOTA_SERIE_D_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaSerieD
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
      '    tb_nota_fiscal_consumidor_item.nfci_valor_acrescimo,'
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
    Left = 216
    Top = 105
    ParamData = <
      item
        Name = 'NFCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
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
    object fdqryTB_NOTA_SERIE_D_ITEMNFCI_VALOR_ACRESCIMO: TBCDField
      FieldName = 'NFCI_VALOR_ACRESCIMO'
      Origin = 'NFCI_VALOR_ACRESCIMO'
      Precision = 18
      Size = 2
    end
  end
  object dsTB_NOTA_SERIE_D_ITEM: TDataSource
    DataSet = fdqryTB_NOTA_SERIE_D_ITEM
    Left = 216
    Top = 161
  end
  object fdqryPESQUISA_SERIE_D_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaSerieD
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_consumidor_item.nfci_empresa,'
      '    tb_nota_fiscal_consumidor_item.nfci_numero_nota,'
      '    tb_nota_fiscal_consumidor_item.nfci_sequencia'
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
    Left = 400
    Top = 104
    ParamData = <
      item
        Name = 'NCFI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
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
  end
end
