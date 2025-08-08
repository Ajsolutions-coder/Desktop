object DMNotaSerieD: TDMNotaSerieD
  OldCreateOrder = False
  Height = 564
  Width = 865
  object fdtrnsNotaSerieD: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 77
    Top = 48
  end
  object fdqryLISTA_SERIE_D: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaSerieD
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_consumidor.nfc_empresa,'
      '    tb_nota_fiscal_consumidor.nfc_id,'
      '    tb_nota_fiscal_consumidor.nfc_dt_venda,'
      '    tb_nota_fiscal_consumidor.nfc_situacao,'
      '    tb_nota_fiscal_consumidor.nfc_sub_total,'
      '    tb_nota_fiscal_consumidor.nfc_valor_total,'
      '    tb_nota_fiscal_consumidor.nfc_valor_desconto,'
      '    tb_nota_fiscal_consumidor.nfc_valor_acrescimo,'
      '    tb_nota_fiscal_consumidor.nfc_usuario,'
      '    tb_nota_fiscal_consumidor.nfc_numero,'
      '    tb_usuario.usu_nome'
      'from tb_nota_fiscal_consumidor'
      
        '   left outer join tb_usuario on (tb_nota_fiscal_consumidor.nfc_' +
        'usuario = tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_nota_fiscal_consumidor.nfc_empresa = :nfc_empresa)'
      '   )'
      'order by tb_nota_fiscal_consumidor.nfc_id desc')
    Left = 77
    Top = 120
    ParamData = <
      item
        Name = 'NFC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_SERIE_DNFC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'NFC_ID'
      Origin = 'NFC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_SERIE_DNFC_DT_VENDA: TDateField
      DisplayLabel = 'Data Venda'
      FieldName = 'NFC_DT_VENDA'
      Origin = 'NFC_DT_VENDA'
    end
    object fdqryLISTA_SERIE_DNFC_SITUACAO: TStringField
      Alignment = taCenter
      DisplayLabel = 'Status'
      FieldName = 'NFC_SITUACAO'
      Origin = 'NFC_SITUACAO'
      Size = 1
    end
    object fdqryLISTA_SERIE_DNFC_SUB_TOTAL: TBCDField
      DisplayLabel = 'SubTotal'
      FieldName = 'NFC_SUB_TOTAL'
      Origin = 'NFC_SUB_TOTAL'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_SERIE_DNFC_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Total'
      FieldName = 'NFC_VALOR_TOTAL'
      Origin = 'NFC_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_SERIE_DNFC_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'NFC_VALOR_DESCONTO'
      Origin = 'NFC_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_SERIE_DNFC_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Acr'#233'scimo'
      FieldName = 'NFC_VALOR_ACRESCIMO'
      Origin = 'NFC_VALOR_ACRESCIMO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_SERIE_DUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_SERIE_DNFC_EMPRESA: TIntegerField
      FieldName = 'NFC_EMPRESA'
      Origin = 'NFC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_SERIE_DNFC_USUARIO: TIntegerField
      FieldName = 'NFC_USUARIO'
      Origin = 'NFC_USUARIO'
    end
    object fdqryLISTA_SERIE_DNFC_NUMERO: TIntegerField
      FieldName = 'NFC_NUMERO'
      Origin = 'NFC_NUMERO'
    end
  end
  object fdqryTB_SERIE_D: TFDQuery
    OnCalcFields = fdqryTB_SERIE_DCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaSerieD
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_consumidor.nfc_empresa,'
      '    tb_nota_fiscal_consumidor.nfc_id,'
      '    tb_nota_fiscal_consumidor.nfc_dt_venda,'
      '    tb_nota_fiscal_consumidor.nfc_situacao,'
      '    tb_nota_fiscal_consumidor.nfc_sub_total,'
      '    tb_nota_fiscal_consumidor.nfc_valor_total,'
      '    tb_nota_fiscal_consumidor.nfc_valor_desconto,'
      '    tb_nota_fiscal_consumidor.nfc_valor_acrescimo,'
      '    tb_nota_fiscal_consumidor.nfc_usuario,'
      '    tb_nota_fiscal_consumidor.nfc_numero'
      'from tb_nota_fiscal_consumidor'
      ''
      'where '
      '   ('
      '      (tb_nota_fiscal_consumidor.nfc_empresa = :nfc_empresa)'
      '   and'
      '      (tb_nota_fiscal_consumidor.nfc_id = :nfc_id)'
      '   )'
      '   ')
    Left = 243
    Top = 120
    ParamData = <
      item
        Name = 'NFC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'NFC_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_SERIE_DNFC_EMPRESA: TIntegerField
      FieldName = 'NFC_EMPRESA'
      Origin = 'NFC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_SERIE_DNFC_ID: TIntegerField
      FieldName = 'NFC_ID'
      Origin = 'NFC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_SERIE_DNFC_DT_VENDA: TDateField
      FieldName = 'NFC_DT_VENDA'
      Origin = 'NFC_DT_VENDA'
    end
    object fdqryTB_SERIE_DNFC_SITUACAO: TStringField
      FieldName = 'NFC_SITUACAO'
      Origin = 'NFC_SITUACAO'
      Size = 1
    end
    object fdqryTB_SERIE_DNFC_SUB_TOTAL: TBCDField
      FieldName = 'NFC_SUB_TOTAL'
      Origin = 'NFC_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_SERIE_DNFC_VALOR_TOTAL: TBCDField
      FieldName = 'NFC_VALOR_TOTAL'
      Origin = 'NFC_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_SERIE_DNFC_VALOR_DESCONTO: TBCDField
      FieldName = 'NFC_VALOR_DESCONTO'
      Origin = 'NFC_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_SERIE_DNFC_VALOR_ACRESCIMO: TBCDField
      FieldName = 'NFC_VALOR_ACRESCIMO'
      Origin = 'NFC_VALOR_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_SERIE_DNFC_USUARIO: TIntegerField
      FieldName = 'NFC_USUARIO'
      Origin = 'NFC_USUARIO'
    end
    object fdqryTB_SERIE_DNFC_NUMERO: TIntegerField
      FieldName = 'NFC_NUMERO'
      Origin = 'NFC_NUMERO'
    end
    object fdqryTB_SERIE_DFC_VALOR_TOTAL: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_TOTAL'
    end
    object fdqryTB_SERIE_DFC_SUB_TOTAL: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_SUB_TOTAL'
    end
    object fdqryTB_SERIE_DFC_BC_ICMS: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_BC_ICMS'
    end
    object fdqryTB_SERIE_DFC_VALOR_ICMS: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_ICMS'
    end
    object fdqryTB_SERIE_DFC_DESCONTO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_DESCONTO'
    end
    object fdqryTB_SERIE_DFC_ACRESCIMO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_ACRESCIMO'
    end
  end
  object dsLISTA_SERIE_D: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_SERIE_D
    Left = 77
    Top = 169
  end
  object dsTB_SERIE_D: TDataSource
    DataSet = fdqryTB_SERIE_D
    Left = 243
    Top = 169
  end
  object fdqryLISTA_SERIE_D_ITENS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaSerieD
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_consumidor_item.nfci_empresa,'
      '    tb_nota_fiscal_consumidor_item.nfci_numero_nota,'
      '    tb_nota_fiscal_consumidor_item.nfci_sequencia,'
      '    tb_nota_fiscal_consumidor_item.nfci_produto,'
      '    tb_nota_fiscal_consumidor_item.nfci_quantidade,'
      '    tb_nota_fiscal_consumidor_item.nfci_unidade,'
      '    tb_nota_fiscal_consumidor_item.nfci_valor_total,'
      '    tb_nota_fiscal_consumidor_item.nfci_valor_desconto,'
      '    tb_nota_fiscal_consumidor_item.nfci_valor_acrescimo,'
      '    tb_nota_fiscal_consumidor_item.nfci_situacao,'
      '    tb_nota_fiscal_consumidor_item.nfci_valor_unitario,'
      '    tb_nota_fiscal_consumidor_item.nfci_sub_total,'
      '    tb_nota_fiscal_consumidor_item.nfci_tributacao,'
      '    tb_nota_fiscal_consumidor_item.nfci_aliquota,'
      '    tb_nota_fiscal_consumidor_item.nfci_icms_valor,'
      '    tb_produto.prd_descricao'
      'from tb_nota_fiscal_consumidor_item'
      
        '   left outer join tb_produto on (tb_nota_fiscal_consumidor_item' +
        '.nfci_empresa = tb_produto.prd_empresa) and (tb_nota_fiscal_cons' +
        'umidor_item.nfci_produto = tb_produto.prd_id)'
      'where '
      '   ('
      
        '      (tb_nota_fiscal_consumidor_item.nfci_empresa = :nfci_empre' +
        'sa)'
      '    and'
      
        '      (tb_nota_fiscal_consumidor_item.nfci_numero_nota = :nfci_n' +
        'umero_nota)'
      '   )'
      'order by tb_nota_fiscal_consumidor_item.nfci_sequencia desc')
    Left = 77
    Top = 218
    ParamData = <
      item
        Name = 'NFCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFCI_NUMERO_NOTA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_SERIE_D_ITENSNFCI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'NFCI_SEQUENCIA'
      Origin = 'NFCI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_SERIE_D_ITENSNFCI_PRODUTO: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'NFCI_PRODUTO'
      Origin = 'NFCI_PRODUTO'
      Required = True
    end
    object fdqryLISTA_SERIE_D_ITENSNFCI_QUANTIDADE: TBCDField
      DisplayLabel = 'Qtde'
      FieldName = 'NFCI_QUANTIDADE'
      Origin = 'NFCI_QUANTIDADE'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_SERIE_D_ITENSNFCI_UNIDADE: TStringField
      Alignment = taCenter
      DisplayLabel = 'Uni.'
      FieldName = 'NFCI_UNIDADE'
      Origin = 'NFCI_UNIDADE'
      Size = 4
    end
    object fdqryLISTA_SERIE_D_ITENSNFCI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Item'
      FieldName = 'NFCI_VALOR_TOTAL'
      Origin = 'NFCI_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_SERIE_D_ITENSNFCI_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'NFCI_VALOR_DESCONTO'
      Origin = 'NFCI_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_SERIE_D_ITENSNFCI_VALOR_ACRESCIMO: TBCDField
      FieldName = 'NFCI_VALOR_ACRESCIMO'
      Origin = 'NFCI_VALOR_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_SERIE_D_ITENSNFCI_SITUACAO: TStringField
      Alignment = taCenter
      DisplayLabel = 'Status'
      FieldName = 'NFCI_SITUACAO'
      Origin = 'NFCI_SITUACAO'
      Size = 1
    end
    object fdqryLISTA_SERIE_D_ITENSNFCI_VALOR_UNITARIO: TBCDField
      DisplayLabel = 'Unit'#225'rio'
      FieldName = 'NFCI_VALOR_UNITARIO'
      Origin = 'NFCI_VALOR_UNITARIO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_SERIE_D_ITENSNFCI_SUB_TOTAL: TBCDField
      DisplayLabel = 'SubTotal'
      FieldName = 'NFCI_SUB_TOTAL'
      Origin = 'NFCI_SUB_TOTAL'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_SERIE_D_ITENSNFCI_TRIBUTACAO: TStringField
      Alignment = taCenter
      DisplayLabel = 'Tributa'#231#227'o'
      FieldName = 'NFCI_TRIBUTACAO'
      Origin = 'NFCI_TRIBUTACAO'
      Size = 5
    end
    object fdqryLISTA_SERIE_D_ITENSNFCI_ALIQUOTA: TBCDField
      Alignment = taCenter
      DisplayLabel = 'Aliq.'
      FieldName = 'NFCI_ALIQUOTA'
      Origin = 'NFCI_ALIQUOTA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_SERIE_D_ITENSNFCI_ICMS_VALOR: TBCDField
      DisplayLabel = 'Valor ICMS'
      FieldName = 'NFCI_ICMS_VALOR'
      Origin = 'NFCI_ICMS_VALOR'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_SERIE_D_ITENSNFCI_NUMERO_NOTA: TIntegerField
      FieldName = 'NFCI_NUMERO_NOTA'
      Origin = 'NFCI_NUMERO_NOTA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_SERIE_D_ITENSPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o do Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsLISTA_SERIE_D_ITENS: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_SERIE_D_ITENS
    Left = 77
    Top = 266
  end
  object fdqryTB_SERIE_D_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaSerieD
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_consumidor_item.nfci_empresa,'
      '    tb_nota_fiscal_consumidor_item.nfci_numero_nota,'
      '    tb_nota_fiscal_consumidor_item.nfci_sequencia,'
      '    tb_nota_fiscal_consumidor_item.nfci_produto,'
      '    tb_nota_fiscal_consumidor_item.nfci_quantidade,'
      '    tb_nota_fiscal_consumidor_item.nfci_unidade,'
      '    tb_nota_fiscal_consumidor_item.nfci_valor_total,'
      '    tb_nota_fiscal_consumidor_item.nfci_valor_desconto,'
      '    tb_nota_fiscal_consumidor_item.nfci_valor_acrescimo,'
      '    tb_nota_fiscal_consumidor_item.nfci_situacao,'
      '    tb_nota_fiscal_consumidor_item.nfci_valor_unitario,'
      '    tb_nota_fiscal_consumidor_item.nfci_sub_total,'
      '    tb_nota_fiscal_consumidor_item.nfci_tributacao,'
      '    tb_nota_fiscal_consumidor_item.nfci_aliquota,'
      '    tb_nota_fiscal_consumidor_item.nfci_icms_valor'
      'from tb_nota_fiscal_consumidor_item'
      'where '
      '   ('
      
        '      (tb_nota_fiscal_consumidor_item.nfci_empresa = :nfci_empre' +
        'sa)'
      '    and'
      
        '      (tb_nota_fiscal_consumidor_item.nfci_numero_nota = :nfci_n' +
        'umero_nota)'
      '    and'
      
        '      (tb_nota_fiscal_consumidor_item.nfci_sequencia = :nfci_seq' +
        'uencia)'
      '   )'
      '')
    Left = 243
    Top = 218
    ParamData = <
      item
        Name = 'NFCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFCI_NUMERO_NOTA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'NFCI_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_SERIE_D_ITEMNFCI_EMPRESA: TIntegerField
      FieldName = 'NFCI_EMPRESA'
      Origin = 'NFCI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_SERIE_D_ITEMNFCI_NUMERO_NOTA: TIntegerField
      FieldName = 'NFCI_NUMERO_NOTA'
      Origin = 'NFCI_NUMERO_NOTA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_SERIE_D_ITEMNFCI_SEQUENCIA: TIntegerField
      FieldName = 'NFCI_SEQUENCIA'
      Origin = 'NFCI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_SERIE_D_ITEMNFCI_PRODUTO: TIntegerField
      FieldName = 'NFCI_PRODUTO'
      Origin = 'NFCI_PRODUTO'
      Required = True
    end
    object fdqryTB_SERIE_D_ITEMNFCI_QUANTIDADE: TBCDField
      FieldName = 'NFCI_QUANTIDADE'
      Origin = 'NFCI_QUANTIDADE'
      Precision = 18
      Size = 3
    end
    object fdqryTB_SERIE_D_ITEMNFCI_UNIDADE: TStringField
      FieldName = 'NFCI_UNIDADE'
      Origin = 'NFCI_UNIDADE'
      Size = 4
    end
    object fdqryTB_SERIE_D_ITEMNFCI_VALOR_TOTAL: TBCDField
      FieldName = 'NFCI_VALOR_TOTAL'
      Origin = 'NFCI_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_SERIE_D_ITEMNFCI_VALOR_DESCONTO: TBCDField
      FieldName = 'NFCI_VALOR_DESCONTO'
      Origin = 'NFCI_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_SERIE_D_ITEMNFCI_VALOR_ACRESCIMO: TBCDField
      FieldName = 'NFCI_VALOR_ACRESCIMO'
      Origin = 'NFCI_VALOR_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_SERIE_D_ITEMNFCI_SITUACAO: TStringField
      FieldName = 'NFCI_SITUACAO'
      Origin = 'NFCI_SITUACAO'
      Size = 1
    end
    object fdqryTB_SERIE_D_ITEMNFCI_VALOR_UNITARIO: TBCDField
      FieldName = 'NFCI_VALOR_UNITARIO'
      Origin = 'NFCI_VALOR_UNITARIO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_SERIE_D_ITEMNFCI_SUB_TOTAL: TBCDField
      FieldName = 'NFCI_SUB_TOTAL'
      Origin = 'NFCI_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_SERIE_D_ITEMNFCI_TRIBUTACAO: TStringField
      Alignment = taCenter
      FieldName = 'NFCI_TRIBUTACAO'
      Origin = 'NFCI_TRIBUTACAO'
      Size = 5
    end
    object fdqryTB_SERIE_D_ITEMNFCI_ALIQUOTA: TBCDField
      Alignment = taCenter
      FieldName = 'NFCI_ALIQUOTA'
      Origin = 'NFCI_ALIQUOTA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_SERIE_D_ITEMNFCI_ICMS_VALOR: TBCDField
      FieldName = 'NFCI_ICMS_VALOR'
      Origin = 'NFCI_ICMS_VALOR'
      Precision = 18
      Size = 2
    end
  end
  object dsTB_SERIE_D_ITEM: TDataSource
    DataSet = fdqryTB_SERIE_D_ITEM
    Left = 243
    Top = 266
  end
  object fdqryPESQUISA_SERIE_D_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaSerieD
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
    Left = 409
    Top = 120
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
  object fdqryREL_ITENS_VENDIDOS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaSerieD
    SQL.Strings = (
      'select'
      '    tb_nota_fiscal_consumidor.nfc_numero,'
      '    tb_nota_fiscal_consumidor.nfc_dt_venda,'
      '    tb_nota_fiscal_consumidor_item.nfci_produto,'
      '    tb_nota_fiscal_consumidor_item.nfci_unidade,'
      '    tb_nota_fiscal_consumidor_item.nfci_tributacao,'
      '    tb_nota_fiscal_consumidor_item.nfci_aliquota,'
      '    tb_nota_fiscal_consumidor_item.nfci_situacao,'
      '    tb_produto.prd_descricao,'
      
        '    sum(tb_nota_fiscal_consumidor_item.nfci_quantidade) as nfci_' +
        'quantidade,'
      
        '    sum(tb_nota_fiscal_consumidor_item.nfci_valor_total) as nfci' +
        '_valor_total,'
      
        '    sum(tb_nota_fiscal_consumidor_item.nfci_valor_desconto) as n' +
        'fci_valor_desconto,'
      
        '    sum(tb_nota_fiscal_consumidor_item.nfci_valor_acrescimo) as ' +
        'nfci_valor_acrescimo,'
      
        '    sum(tb_nota_fiscal_consumidor_item.nfci_sub_total) as nfci_s' +
        'ub_total,'
      
        '    sum(tb_nota_fiscal_consumidor_item.nfci_icms_valor) as nfci_' +
        'icms_valor'
      'from tb_nota_fiscal_consumidor_item'
      
        '   left outer join tb_produto on (tb_nota_fiscal_consumidor_item' +
        '.nfci_empresa = tb_produto.prd_empresa) and (tb_nota_fiscal_cons' +
        'umidor_item.nfci_produto = tb_produto.prd_id)'
      
        '   left outer join tb_nota_fiscal_consumidor on (tb_nota_fiscal_' +
        'consumidor_item.nfci_empresa = tb_nota_fiscal_consumidor.nfc_emp' +
        'resa) and (tb_nota_fiscal_consumidor_item.nfci_numero_nota = tb_' +
        'nota_fiscal_consumidor.nfc_id)'
      'where '
      '   ('
      
        '      (tb_nota_fiscal_consumidor_item.nfci_empresa = :nfci_empre' +
        'sa)'
      '    and'
      
        '      (tb_nota_fiscal_consumidor.nfc_dt_venda between :DataInici' +
        'al and :DataFinal)'
      '    and'
      '      (tb_nota_fiscal_consumidor_item.nfci_valor_total > 0)'
      '    and'
      '      (tb_nota_fiscal_consumidor_item.nfci_quantidade > 0)'
      '   )'
      'group by'
      '    tb_nota_fiscal_consumidor.nfc_dt_venda,'
      '    tb_nota_fiscal_consumidor.nfc_numero,    '
      '    tb_nota_fiscal_consumidor_item.nfci_produto,'
      '    tb_nota_fiscal_consumidor_item.nfci_unidade,'
      '    tb_nota_fiscal_consumidor_item.nfci_tributacao,'
      '    tb_nota_fiscal_consumidor_item.nfci_aliquota,'
      '    tb_nota_fiscal_consumidor_item.nfci_situacao,'
      '    tb_produto.prd_descricao'
      ''
      'order by tb_nota_fiscal_consumidor.nfc_dt_venda,'
      '         tb_nota_fiscal_consumidor.nfc_numero,'
      '         tb_produto.prd_descricao')
    Left = 409
    Top = 169
    ParamData = <
      item
        Name = 'NFCI_EMPRESA'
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
    object fdqryREL_ITENS_VENDIDOSNFCI_PRODUTO: TIntegerField
      FieldName = 'NFCI_PRODUTO'
      Origin = 'NFCI_PRODUTO'
      Required = True
    end
    object fdqryREL_ITENS_VENDIDOSNFCI_UNIDADE: TStringField
      FieldName = 'NFCI_UNIDADE'
      Origin = 'NFCI_UNIDADE'
      Size = 2
    end
    object fdqryREL_ITENS_VENDIDOSNFCI_TRIBUTACAO: TStringField
      FieldName = 'NFCI_TRIBUTACAO'
      Origin = 'NFCI_TRIBUTACAO'
      Size = 5
    end
    object fdqryREL_ITENS_VENDIDOSNFCI_ALIQUOTA: TBCDField
      FieldName = 'NFCI_ALIQUOTA'
      Origin = 'NFCI_ALIQUOTA'
      Precision = 18
      Size = 2
    end
    object fdqryREL_ITENS_VENDIDOSNFCI_SITUACAO: TStringField
      FieldName = 'NFCI_SITUACAO'
      Origin = 'NFCI_SITUACAO'
      Size = 1
    end
    object fdqryREL_ITENS_VENDIDOSPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 120
    end
    object fdqryREL_ITENS_VENDIDOSNFCI_QUANTIDADE: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFCI_QUANTIDADE'
      Origin = 'NFCI_QUANTIDADE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 3
    end
    object fdqryREL_ITENS_VENDIDOSNFCI_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFCI_VALOR_TOTAL'
      Origin = 'NFCI_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_ITENS_VENDIDOSNFCI_VALOR_DESCONTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFCI_VALOR_DESCONTO'
      Origin = 'NFCI_VALOR_DESCONTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_ITENS_VENDIDOSNFCI_VALOR_ACRESCIMO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFCI_VALOR_ACRESCIMO'
      Origin = 'NFCI_VALOR_ACRESCIMO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_ITENS_VENDIDOSNFCI_SUB_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFCI_SUB_TOTAL'
      Origin = 'NFCI_SUB_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_ITENS_VENDIDOSNFCI_ICMS_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFCI_ICMS_VALOR'
      Origin = 'NFCI_ICMS_VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_ITENS_VENDIDOSNFC_NUMERO: TIntegerField
      FieldName = 'NFC_NUMERO'
      Origin = 'NFC_NUMERO'
    end
    object fdqryREL_ITENS_VENDIDOSNFC_DT_VENDA: TDateField
      FieldName = 'NFC_DT_VENDA'
      Origin = 'NFC_DT_VENDA'
    end
  end
  object frxdbREL_ITENS_VENDIDOS: TfrxDBDataset
    UserName = 'frxDBDatasetREL_ITENS_VENDIDOS'
    CloseDataSource = False
    FieldAliases.Strings = (
      'NFCI_PRODUTO=NFCI_PRODUTO'
      'NFCI_UNIDADE=NFCI_UNIDADE'
      'NFCI_TRIBUTACAO=NFCI_TRIBUTACAO'
      'NFCI_ALIQUOTA=NFCI_ALIQUOTA'
      'NFCI_SITUACAO=NFCI_SITUACAO'
      'PRD_DESCRICAO=PRD_DESCRICAO'
      'NFCI_QUANTIDADE=NFCI_QUANTIDADE'
      'NFCI_VALOR_TOTAL=NFCI_VALOR_TOTAL'
      'NFCI_VALOR_DESCONTO=NFCI_VALOR_DESCONTO'
      'NFCI_VALOR_ACRESCIMO=NFCI_VALOR_ACRESCIMO'
      'NFCI_SUB_TOTAL=NFCI_SUB_TOTAL'
      'NFCI_ICMS_VALOR=NFCI_ICMS_VALOR'
      'NFC_NUMERO=NFC_NUMERO'
      'NFC_DT_VENDA=NFC_DT_VENDA')
    DataSet = fdqryREL_ITENS_VENDIDOS
    BCDToCurrency = False
    Left = 409
    Top = 218
  end
  object frxREL_ITENS_VENDIDOS: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43259.581773125000000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;  '
      'end; '
      ''
      'begin'
      ''
      'end.')
    Left = 409
    Top = 266
    Datasets = <
      item
        DataSet = frxdbREL_ITENS_VENDIDOS
        DataSetName = 'frxDBDatasetREL_ITENS_VENDIDOS'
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
    object RelItensSerieDVendidos: TfrxReportPage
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
        Top = 423.307360000000000000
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
        Height = 20.897650000000000000
        Top = 249.448980000000000000
        Width = 759.685530000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbREL_ITENS_VENDIDOS
        DataSetName = 'frxDBDatasetREL_ITENS_VENDIDOS'
        PrintIfDetailEmpty = True
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 759.685530000000000000
          Height = 20.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 1.000000000000000000
          Top = 3.235930000000000000
          Width = 52.913420000000000000
          Height = 15.118110240000000000
          DataField = 'NFCI_PRODUTO'
          DataSet = frxdbREL_ITENS_VENDIDOS
          DataSetName = 'frxDBDatasetREL_ITENS_VENDIDOS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_ITENS_VENDIDOS."NFCI_PRODUTO"]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 57.000000000000000000
          Top = 3.235929999999996000
          Width = 422.811070000000000000
          Height = 15.118110240000000000
          DataField = 'PRD_DESCRICAO'
          DataSet = frxdbREL_ITENS_VENDIDOS
          DataSetName = 'frxDBDatasetREL_ITENS_VENDIDOS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_ITENS_VENDIDOS."PRD_DESCRICAO"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 482.000000000000000000
          Top = 3.235744490000002000
          Width = 30.236240000000000000
          Height = 15.118110240000000000
          DataField = 'NFCI_UNIDADE'
          DataSet = frxdbREL_ITENS_VENDIDOS
          DataSetName = 'frxDBDatasetREL_ITENS_VENDIDOS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_ITENS_VENDIDOS."NFCI_UNIDADE"]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 514.000000000000000000
          Top = 3.235929999999996000
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          DataField = 'NFCI_QUANTIDADE'
          DataSet = frxdbREL_ITENS_VENDIDOS
          DataSetName = 'frxDBDatasetREL_ITENS_VENDIDOS'
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_ITENS_VENDIDOS."NFCI_QUANTIDADE"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 581.141930000000000000
          Top = 3.235929999999996000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_ITENS_VENDIDOS
          DataSetName = 'frxDBDatasetREL_ITENS_VENDIDOS'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[(<frxDBDatasetREL_ITENS_VENDIDOS."NFCI_VALOR_TOTAL"> / <frxDBDa' +
              'tasetREL_ITENS_VENDIDOS."NFCI_QUANTIDADE">)]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 643.551330000000000000
          Top = 3.235930000000000000
          Width = 81.960730000000000000
          Height = 15.118110240000000000
          DataField = 'NFCI_VALOR_TOTAL'
          DataSet = frxdbREL_ITENS_VENDIDOS
          DataSetName = 'frxDBDatasetREL_ITENS_VENDIDOS'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_ITENS_VENDIDOS."NFCI_VALOR_TOTAL"]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 729.000000000000000000
          Top = 3.235929999999996000
          Width = 30.236240000000000000
          Height = 15.118110240000000000
          DataField = 'NFCI_TRIBUTACAO'
          DataSet = frxdbREL_ITENS_VENDIDOS
          DataSetName = 'frxDBDatasetREL_ITENS_VENDIDOS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_ITENS_VENDIDOS."NFCI_TRIBUTACAO"]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 377.953000000000000000
        Width = 759.685530000000000000
        object Memo23: TfrxMemoView
          Align = baClient
          Width = 759.685530000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          HAlign = haRight
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 511.984230000000000000
          Top = 3.779530000000022000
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
          Left = 624.653680000000000000
          Top = 3.779530000000022000
          Width = 100.858380000000000000
          Height = 15.118110240000000000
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
            
              '[SUM(<frxDBDatasetREL_ITENS_VENDIDOS."NFCI_VALOR_TOTAL">,MasterD' +
              'ata1)]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 125.480314960000000000
        Top = 18.897650000000000000
        Width = 759.685530000000000000
        object Memo33: TfrxMemoView
          Align = baClient
          Width = 759.685530000000000000
          Height = 125.480314960000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haRight
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          Align = baBottom
          Top = 106.582664960000000000
          Width = 759.685530000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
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
          Top = 4.582560000000000000
          Width = 359.055118110000000000
          Height = 78.590587800000000000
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
        object Memo26: TfrxMemoView
          Left = 1.000000000000000000
          Top = 108.366881400000000000
          Width = 52.913420000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 57.000000000000000000
          Top = 108.366881400000000000
          Width = 422.811070000000000000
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
          Left = 514.000000000000000000
          Top = 108.366881400000000000
          Width = 64.252010000000000000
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
          Left = 581.141930000000000000
          Top = 108.366881400000000000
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
          Left = 643.551330000000000000
          Top = 108.366881400000000000
          Width = 81.960730000000000000
          Height = 15.118110240000000000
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
          Left = 482.000000000000000000
          Top = 108.366881400000000000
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
        object Memo10: TfrxMemoView
          Left = 729.000000000000000000
          Top = 108.102350000000000000
          Width = 30.236240000000000000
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
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Height = 22.677165350000000000
        Top = 204.094620000000000000
        Width = 759.685530000000000000
        Condition = 'frxDBDatasetREL_ITENS_VENDIDOS."NFC_NUMERO"'
        object Memo22: TfrxMemoView
          Width = 759.685530000000000000
          Height = 21.165354330000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 1.000000000000000000
          Top = 1.905380000000000000
          Width = 290.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Data Venda: [frxDBDatasetREL_ITENS_VENDIDOS."NFC_DT_VENDA"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo3: TfrxMemoView
          Left = 302.000000000000000000
          Top = 1.905380000000000000
          Width = 290.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'N'#250'mero: [frxDBDatasetREL_ITENS_VENDIDOS."NFC_NUMERO"]')
          ParentFont = False
          WordWrap = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 294.803340000000000000
        Width = 759.685530000000000000
        object Memo7: TfrxMemoView
          Left = 536.000000000000000000
          Top = 3.196660000000000000
          Width = 187.960730000000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_ITENS_VENDIDOS
          DataSetName = 'frxDBDatasetREL_ITENS_VENDIDOS'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            
              'Valor Total: [SUM(<frxDBDatasetREL_ITENS_VENDIDOS."NFCI_VALOR_TO' +
              'TAL">,MasterData1)]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 2.000000000000000000
          Top = 4.196660000000000000
          Width = 131.913420000000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_ITENS_VENDIDOS
          DataSetName = 'frxDBDatasetREL_ITENS_VENDIDOS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Qtde Itens: [COUNT(MasterData1)]')
          ParentFont = False
          WordWrap = False
        end
      end
    end
  end
end
