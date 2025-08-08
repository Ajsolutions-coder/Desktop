object DMReducaoZ: TDMReducaoZ
  OldCreateOrder = False
  Height = 463
  Width = 712
  object fdtrnsReducaoZ: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 64
    Top = 40
  end
  object fdqryLISTA_REDUCAO_Z: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsReducaoZ
    SQL.Strings = (
      'select '
      '    tb_ecf_reducao_z.rdz_empresa,'
      '    tb_ecf_reducao_z.rdz_id,'
      '    tb_ecf_reducao_z.rdz_ecf,'
      '    tb_ecf_reducao_z.rdz_crz,'
      '    tb_ecf_reducao_z.rdz_data_movimento,'
      '    tb_ecf_reducao_z.rdz_grande_total,'
      '    tb_ecf_reducao_z.rdz_venda_bruta,'
      '    tb_ecf_reducao_z.rdz_icms_total,'
      '    tb_ecf_reducao_z.rdz_icms_cancelamento,'
      '    tb_ecf_reducao_z.rdz_icms_desconto,'
      '    tb_ecf_reducao_z.rdz_icms_acrescimo,'
      '    tb_ecf_reducao_z.rdz_venda_liquida,'
      '    tb_ecf.ecf_descricao,'
      '    tb_ecf.ecf_numero_serie,'
      '    tb_ecf.ecf_modelo,'
      '    tb_ecf.ecf_status,'
      '    tb_ecf_reducao_z.rdz_coo_inicial,'
      '    tb_ecf_reducao_z.rdz_coo_final,'
      '    tb_ecf_reducao_z.rdz_coo'
      'from tb_ecf_reducao_z'
      
        '   left outer join tb_ecf on (tb_ecf_reducao_z.rdz_empresa = tb_' +
        'ecf.ecf_empresa) and (tb_ecf_reducao_z.rdz_ecf = tb_ecf.ecf_id)'
      'where '
      '   ('
      '      (tb_ecf_reducao_z.rdz_empresa = :rdz_empresa)'
      '   )'
      
        'order by tb_ecf_reducao_z.rdz_data_movimento desc, tb_ecf.ecf_de' +
        'scricao, tb_ecf.ecf_numero_serie ')
    Left = 240
    Top = 32
    ParamData = <
      item
        Name = 'RDZ_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_REDUCAO_ZRDZ_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'RDZ_EMPRESA'
      Origin = 'RDZ_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_REDUCAO_ZRDZ_ID: TIntegerField
      DisplayLabel = 'C'#243'd. Redu'#231#227'o'
      FieldName = 'RDZ_ID'
      Origin = 'RDZ_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_REDUCAO_ZRDZ_ECF: TIntegerField
      DisplayLabel = 'C'#243'd. ECF'
      FieldName = 'RDZ_ECF'
      Origin = 'RDZ_ECF'
      Required = True
    end
    object fdqryLISTA_REDUCAO_ZRDZ_CRZ: TStringField
      Alignment = taRightJustify
      DisplayLabel = 'Crz'
      FieldName = 'RDZ_CRZ'
      Origin = 'RDZ_CRZ'
      Size = 6
    end
    object fdqryLISTA_REDUCAO_ZRDZ_DATA_MOVIMENTO: TDateField
      Alignment = taCenter
      DisplayLabel = 'Data Movimento'
      FieldName = 'RDZ_DATA_MOVIMENTO'
      Origin = 'RDZ_DATA_MOVIMENTO'
      Required = True
    end
    object fdqryLISTA_REDUCAO_ZRDZ_GRANDE_TOTAL: TBCDField
      DisplayLabel = 'Grande Total'
      FieldName = 'RDZ_GRANDE_TOTAL'
      Origin = 'RDZ_GRANDE_TOTAL'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REDUCAO_ZRDZ_VENDA_BRUTA: TBCDField
      DisplayLabel = 'Venda Bruta'
      FieldName = 'RDZ_VENDA_BRUTA'
      Origin = 'RDZ_VENDA_BRUTA'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REDUCAO_ZRDZ_ICMS_TOTAL: TBCDField
      DisplayLabel = 'Total ICMS'
      FieldName = 'RDZ_ICMS_TOTAL'
      Origin = 'RDZ_ICMS_TOTAL'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REDUCAO_ZRDZ_ICMS_CANCELAMENTO: TBCDField
      DisplayLabel = 'Cancelados'
      FieldName = 'RDZ_ICMS_CANCELAMENTO'
      Origin = 'RDZ_ICMS_CANCELAMENTO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REDUCAO_ZRDZ_ICMS_DESCONTO: TBCDField
      DisplayLabel = 'Descontos'
      FieldName = 'RDZ_ICMS_DESCONTO'
      Origin = 'RDZ_ICMS_DESCONTO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REDUCAO_ZRDZ_ICMS_ACRESCIMO: TBCDField
      DisplayLabel = 'Acr'#233'scimo'
      FieldName = 'RDZ_ICMS_ACRESCIMO'
      Origin = 'RDZ_ICMS_ACRESCIMO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REDUCAO_ZRDZ_VENDA_LIQUIDA: TBCDField
      DisplayLabel = 'Venda L'#237'quida'
      FieldName = 'RDZ_VENDA_LIQUIDA'
      Origin = 'RDZ_VENDA_LIQUIDA'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REDUCAO_ZECF_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'ECF_DESCRICAO'
      Origin = 'ECF_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_REDUCAO_ZECF_NUMERO_SERIE: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'N'#250'mero de S'#233'rie'
      FieldName = 'ECF_NUMERO_SERIE'
      Origin = 'ECF_NUMERO_SERIE'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryLISTA_REDUCAO_ZECF_MODELO: TIntegerField
      Alignment = taLeftJustify
      AutoGenerateValue = arDefault
      DisplayLabel = 'Modelo'
      FieldName = 'ECF_MODELO'
      Origin = 'ECF_MODELO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_REDUCAO_ZECF_STATUS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status'
      FieldName = 'ECF_STATUS'
      Origin = 'ECF_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_REDUCAO_ZRDZ_COO_INICIAL: TStringField
      Alignment = taCenter
      DisplayLabel = 'COO Inicial'
      FieldName = 'RDZ_COO_INICIAL'
      Origin = 'RDZ_COO_INICIAL'
      Size = 6
    end
    object fdqryLISTA_REDUCAO_ZRDZ_COO_FINAL: TStringField
      Alignment = taCenter
      DisplayLabel = 'COO Final'
      FieldName = 'RDZ_COO_FINAL'
      Origin = 'RDZ_COO_FINAL'
      Size = 6
    end
    object fdqryLISTA_REDUCAO_ZRDZ_COO: TStringField
      Alignment = taCenter
      DisplayLabel = 'N'#186' COO'
      FieldName = 'RDZ_COO'
      Origin = 'RDZ_COO'
      Size = 6
    end
  end
  object dsLISTA_REDUCAO_Z: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_REDUCAO_Z
    Left = 240
    Top = 88
  end
  object fdqryTB_REDUCAO_Z: TFDQuery
    OnCalcFields = fdqryTB_REDUCAO_ZCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsReducaoZ
    SQL.Strings = (
      'select '
      '    tb_ecf_reducao_z.rdz_empresa,'
      '    tb_ecf_reducao_z.rdz_id,'
      '    tb_ecf_reducao_z.rdz_ecf,'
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
      '    tb_ecf_reducao_z.rdz_coo_final,'
      '    tb_ecf_reducao_z.rdz_status_importacao'
      'from tb_ecf_reducao_z'
      'where'
      '   ('
      '      (tb_ecf_reducao_z.rdz_empresa = :rdz_empresa)      '
      '   and      '
      '      (tb_ecf_reducao_z.rdz_id = :rdz_id)'
      '   )')
    Left = 240
    Top = 152
    ParamData = <
      item
        Name = 'RDZ_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'RDZ_ID'
        DataType = ftInteger
        ParamType = ptInput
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
      Alignment = taCenter
      FieldName = 'RDZ_COO'
      Origin = 'RDZ_COO'
      Size = 6
    end
    object fdqryTB_REDUCAO_ZRDZ_CRZ: TStringField
      Alignment = taCenter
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
      Alignment = taCenter
      FieldName = 'RDZ_COO_INICIAL'
      Origin = 'RDZ_COO_INICIAL'
      Size = 6
    end
    object fdqryTB_REDUCAO_ZRDZ_COO_FINAL: TStringField
      Alignment = taCenter
      FieldName = 'RDZ_COO_FINAL'
      Origin = 'RDZ_COO_FINAL'
      Size = 6
    end
    object fdqryTB_REDUCAO_ZRDZ_STATUS_IMPORTACAO: TStringField
      FieldName = 'RDZ_STATUS_IMPORTACAO'
      Origin = 'RDZ_STATUS_IMPORTACAO'
      Size = 1
    end
    object fdqryTB_REDUCAO_ZFC_ICMS_TOTAL: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_ICMS_TOTAL'
      DisplayFormat = ',0.00'
    end
  end
  object dsTB_REDUCAO_Z: TDataSource
    DataSet = fdqryTB_REDUCAO_Z
    Left = 240
    Top = 208
  end
  object fdqryLISTA_REDUCAO_Z_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsReducaoZ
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
      '   and '
      '      (tb_ecf_reducao_z_item.rdzi_red = :rdzi_red)'
      '   and'
      '      (tb_ecf_reducao_z_item.rdzi_descricao = '#39'ALIQUOTA'#39')'
      '   and'
      '      (tb_ecf_reducao_z_item.rdzi_total > 0)'
      '   )'
      'order by tb_ecf_reducao_z_item.rdzi_indice')
    Left = 424
    Top = 32
    ParamData = <
      item
        Name = 'RDZI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'RDZI_RED'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_REDUCAO_Z_ITEMRDZI_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'RDZI_EMPRESA'
      Origin = 'RDZI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_REDUCAO_Z_ITEMRDZI_RED: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'RDZI_RED'
      Origin = 'RDZI_RED'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_REDUCAO_Z_ITEMRDZI_ID: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'RDZI_ID'
      Origin = 'RDZI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_REDUCAO_Z_ITEMRDZI_INDICE: TStringField
      DisplayLabel = 'Ind'#237'ce'
      FieldName = 'RDZI_INDICE'
      Origin = 'RDZI_INDICE'
      Size = 40
    end
    object fdqryLISTA_REDUCAO_Z_ITEMRDZI_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'RDZI_TIPO'
      Origin = 'RDZI_TIPO'
      Size = 40
    end
    object fdqryLISTA_REDUCAO_Z_ITEMRDZI_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'RDZI_DESCRICAO'
      Origin = 'RDZI_DESCRICAO'
      Size = 40
    end
    object fdqryLISTA_REDUCAO_Z_ITEMRDZI_ALIQUOTA: TBCDField
      DisplayLabel = 'Al'#237'quota'
      FieldName = 'RDZI_ALIQUOTA'
      Origin = 'RDZI_ALIQUOTA'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REDUCAO_Z_ITEMRDZI_TOTAL: TBCDField
      DisplayLabel = 'Total'
      FieldName = 'RDZI_TOTAL'
      Origin = 'RDZI_TOTAL'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_REDUCAO_Z_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_REDUCAO_Z_ITEM
    Left = 424
    Top = 88
  end
  object fdqryTB_REDUCAO_Z_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsReducaoZ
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
      '   and '
      '      (tb_ecf_reducao_z_item.rdzi_red = :rdzi_red)'
      '   and '
      '      (tb_ecf_reducao_z_item.rdzi_id = :rdzi_id)'
      '   )')
    Left = 424
    Top = 144
    ParamData = <
      item
        Name = 'RDZI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'RDZI_RED'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'RDZI_ID'
        DataType = ftInteger
        ParamType = ptInput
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
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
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
  object dsTB_REDUCAO_Z_ITEM: TDataSource
    DataSet = fdqryTB_REDUCAO_Z_ITEM
    Left = 424
    Top = 192
  end
  object fdqryPESQUISA_ECF: TFDQuery
    Connection = DMBase.fdconBase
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
      '    end as ecf_modelo,'
      '    tb_ecf.ecf_numero_serie   '
      'from tb_ecf'
      'where '
      '   ('
      '      (tb_ecf.ecf_empresa = :ecf_empresa)'
      '   )')
    Left = 427
    Top = 256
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
    object fdqryPESQUISA_ECFECF_NUMERO_SERIE: TStringField
      DisplayLabel = 'N'#250'mero de S'#233'rie'
      FieldName = 'ECF_NUMERO_SERIE'
      Origin = 'ECF_NUMERO_SERIE'
      Size = 30
    end
  end
end
