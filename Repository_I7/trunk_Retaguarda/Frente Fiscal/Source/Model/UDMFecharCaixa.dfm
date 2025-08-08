object DMFecharCaixa: TDMFecharCaixa
  OldCreateOrder = False
  Height = 376
  Width = 456
  object fdtrnsFxCaixa: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 64
    Top = 32
  end
  object fdqryTB_FX_CAIXA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFxCaixa
    SQL.Strings = (
      'select '
      '    tb_cupom_fiscal_fecha_cx.cficx_empresa,'
      '    tb_cupom_fiscal_fecha_cx.cficx_id,'
      '    tb_cupom_fiscal_fecha_cx.cficx_ecf,'
      '    tb_cupom_fiscal_fecha_cx.cficx_data_emissao,'
      '    tb_cupom_fiscal_fecha_cx.cficx_operador,'
      '    tb_cupom_fiscal_fecha_cx.cficx_data_lancamento,'
      '    tb_cupom_fiscal_fecha_cx.cficx_status'
      'from tb_cupom_fiscal_fecha_cx'
      'where '
      '   ('
      '      (tb_cupom_fiscal_fecha_cx.cficx_empresa = :cficx_empresa)'
      '   and    '
      '      (tb_cupom_fiscal_fecha_cx.cficx_ecf = :cficx_ecf)'
      '   and    '
      '      (tb_cupom_fiscal_fecha_cx.cficx_id = :cficx_id)'
      '   )')
    Left = 216
    Top = 32
    ParamData = <
      item
        Name = 'CFICX_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CFICX_ECF'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CFICX_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_FX_CAIXACFICX_EMPRESA: TIntegerField
      FieldName = 'CFICX_EMPRESA'
      Origin = 'CFICX_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_FX_CAIXACFICX_ID: TIntegerField
      FieldName = 'CFICX_ID'
      Origin = 'CFICX_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_FX_CAIXACFICX_ECF: TIntegerField
      FieldName = 'CFICX_ECF'
      Origin = 'CFICX_ECF'
      Required = True
    end
    object fdqryTB_FX_CAIXACFICX_DATA_EMISSAO: TDateField
      FieldName = 'CFICX_DATA_EMISSAO'
      Origin = 'CFICX_DATA_EMISSAO'
    end
    object fdqryTB_FX_CAIXACFICX_OPERADOR: TIntegerField
      FieldName = 'CFICX_OPERADOR'
      Origin = 'CFICX_OPERADOR'
    end
    object fdqryTB_FX_CAIXACFICX_DATA_LANCAMENTO: TSQLTimeStampField
      FieldName = 'CFICX_DATA_LANCAMENTO'
      Origin = 'CFICX_DATA_LANCAMENTO'
    end
    object fdqryTB_FX_CAIXACFICX_STATUS: TStringField
      FieldName = 'CFICX_STATUS'
      Origin = 'CFICX_STATUS'
      Size = 1
    end
  end
  object dsTB_FX_CAIXA: TDataSource
    DataSet = fdqryTB_FX_CAIXA
    Left = 216
    Top = 85
  end
  object fdqryLISTA_MEIOS_PGTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFxCaixa
    SQL.Strings = (
      
        ' select                                                         ' +
        '     '
      '     tb_cupom_fiscal_parcela.cfip_especie_moeda,'
      '     sum(tb_cupom_fiscal_parcela.cfip_valor) as Valor'
      ' from tb_cupom_fiscal_parcela'
      
        '    left outer join tb_cupom_fiscal on (tb_cupom_fiscal_parcela.' +
        'cfip_empresa = tb_cupom_fiscal.cfi_empresa) and (tb_cupom_fiscal' +
        '_parcela.cfip_cupom_fiscal = tb_cupom_fiscal.cfi_id)'
      
        ' where                                                          ' +
        '      '
      
        '    (                                                           ' +
        '      '
      '       (tb_cupom_fiscal_parcela.cfip_empresa = :cfip_empresa)'
      '    and'
      '       (tb_cupom_fiscal.cfi_situacao <> '#39'C'#39')'
      '    and'
      
        '       ((tb_cupom_fiscal.cfi_fechamento_caixa = 0) or (tb_cupom_' +
        'fiscal.cfi_fechamento_caixa is null))'
      
        '    )                                                           ' +
        '      '
      'group by tb_cupom_fiscal_parcela.cfip_especie_moeda')
    Left = 64
    Top = 96
    ParamData = <
      item
        Name = 'CFIP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_MEIOS_PGTOCFIP_ESPECIE_MOEDA: TStringField
      FieldName = 'CFIP_ESPECIE_MOEDA'
      Origin = 'CFIP_ESPECIE_MOEDA'
      Size = 2
    end
    object fdqryLISTA_MEIOS_PGTOVALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR'
      Origin = 'VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryTB_FX_CAIXA_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFxCaixa
    SQL.Strings = (
      'select '
      '    tb_cupom_fiscal_fecha_cx.cficx_empresa,'
      '    tb_cupom_fiscal_fecha_cx.cficx_id,'
      '    tb_cupom_fiscal_fecha_cx.cficx_ecf,'
      '    tb_cupom_fiscal_fecha_cx.cficx_data_emissao,'
      '    tb_cupom_fiscal_fecha_cx.cficx_operador,'
      '    tb_cupom_fiscal_fecha_cx.cficx_data_lancamento,'
      '    tb_cupom_fiscal_fecha_cx.cficx_status'
      'from tb_cupom_fiscal_fecha_cx'
      'where '
      '   ('
      '      (tb_cupom_fiscal_fecha_cx.cficx_empresa = :cficx_empresa)'
      '   and    '
      '      (tb_cupom_fiscal_fecha_cx.cficx_ecf = :cficx_ecf)'
      '   and    '
      '      (tb_cupom_fiscal_fecha_cx.cficx_id = :cficx_id)'
      '   )')
    Left = 216
    Top = 139
    ParamData = <
      item
        Name = 'CFICX_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CFICX_ECF'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CFICX_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object IntegerField1: TIntegerField
      FieldName = 'CFICX_EMPRESA'
      Origin = 'CFICX_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object IntegerField2: TIntegerField
      FieldName = 'CFICX_ID'
      Origin = 'CFICX_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object IntegerField3: TIntegerField
      FieldName = 'CFICX_ECF'
      Origin = 'CFICX_ECF'
      Required = True
    end
    object DateField1: TDateField
      FieldName = 'CFICX_DATA_EMISSAO'
      Origin = 'CFICX_DATA_EMISSAO'
    end
    object IntegerField4: TIntegerField
      FieldName = 'CFICX_OPERADOR'
      Origin = 'CFICX_OPERADOR'
    end
    object SQLTimeStampField1: TSQLTimeStampField
      FieldName = 'CFICX_DATA_LANCAMENTO'
      Origin = 'CFICX_DATA_LANCAMENTO'
    end
    object StringField1: TStringField
      FieldName = 'CFICX_STATUS'
      Origin = 'CFICX_STATUS'
      Size = 1
    end
  end
  object dsTB_FX_CAIXA_ITEM: TDataSource
    DataSet = fdqryTB_FX_CAIXA_ITEM
    Left = 216
    Top = 188
  end
end
