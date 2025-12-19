object DMProdutoComb: TDMProdutoComb
  Height = 480
  Width = 640
  object fdqryTB_PRODUTO_COMB: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = DMProduto.fdtrnsProduto
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_produto_comb.*'
      'from tb_produto_comb'
      'where '
      '   ('
      '      (tb_produto_comb.prdc_produto = :prdc_produto)'
      '   )')
    Left = 136
    Top = 88
    ParamData = <
      item
        Name = 'PRDC_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_PRODUTO_COMBPRDC_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'PRDC_PRODUTO'
      Origin = 'PRDC_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTO_COMBPRDC_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'PRDC_EMPRESA'
      Origin = 'PRDC_EMPRESA'
    end
    object fdqryTB_PRODUTO_COMBPRDC_CFOP: TStringField
      DisplayLabel = 'CFOP Espec'#237'fico'
      FieldName = 'PRDC_CFOP'
      Origin = 'PRDC_CFOP'
      Size = 4
    end
    object fdqryTB_PRODUTO_COMBPRDC_PESO_LIQ: TBCDField
      FieldName = 'PRDC_PESO_LIQ'
      Origin = 'PRDC_PESO_LIQ'
      Precision = 18
    end
    object fdqryTB_PRODUTO_COMBPRDC_ANP: TIntegerField
      DisplayLabel = 'C'#243'digo ANP'
      FieldName = 'PRDC_ANP'
      Origin = 'PRDC_ANP'
    end
    object fdqryTB_PRODUTO_COMBPRDC_PGLP: TBCDField
      DisplayLabel = 'GLP(%)'
      FieldName = 'PRDC_PGLP'
      Origin = 'PRDC_PGLP'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_PRODUTO_COMBPRDC_PGNN: TBCDField
      DisplayLabel = 'GNn(%)'
      FieldName = 'PRDC_PGNN'
      Origin = 'PRDC_PGNN'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_PRODUTO_COMBPRDC_PGNI: TBCDField
      DisplayLabel = 'GNi(%)'
      FieldName = 'PRDC_PGNI'
      Origin = 'PRDC_PGNI'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_PRODUTO_COMBPRDC_DESC_ANP: TStringField
      DisplayLabel = 'Descri'#231#227'o ANP'
      FieldName = 'PRDC_DESC_ANP'
      Origin = 'PRDC_DESC_ANP'
      Size = 100
    end
    object fdqryTB_PRODUTO_COMBPRDC_CFOP_INTER: TStringField
      DisplayLabel = 'CFOP Interestadual'
      FieldName = 'PRDC_CFOP_INTER'
      Origin = 'PRDC_CFOP_INTER'
      Size = 4
    end
    object fdqryTB_PRODUTO_COMBPRDC_QTDE_TRIB: TFMTBCDField
      DisplayLabel = 'Qtde Trib.'
      FieldName = 'PRDC_QTDE_TRIB'
      Origin = 'PRDC_QTDE_TRIB'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_COMBPRDC_UN_TRIB: TStringField
      DisplayLabel = 'Unid. Trib'
      FieldName = 'PRDC_UN_TRIB'
      Origin = 'PRDC_UN_TRIB'
      Size = 6
    end
    object fdqryTB_PRODUTO_COMBPRDC_CFOP_ENT: TStringField
      DisplayLabel = 'CFOP Espec'#237'fico Entrada'
      FieldName = 'PRDC_CFOP_ENT'
      Origin = 'PRDC_CFOP_ENT'
      Size = 4
    end
    object fdqryTB_PRODUTO_COMBPRDC_CFOP_INTER_ENT: TStringField
      DisplayLabel = 'CFOP Interestadual Entrada'
      FieldName = 'PRDC_CFOP_INTER_ENT'
      Origin = 'PRDC_CFOP_INTER_ENT'
      Size = 4
    end
    object fdqryTB_PRODUTO_COMBPRDC_PERC_BIODISEL: TBCDField
      DisplayLabel = 'Biodisel (%)'
      FieldName = 'PRDC_PERC_BIODISEL'
      Origin = 'PRDC_PERC_BIODISEL'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
  end
  object dsTB_PRODUTO_COMB: TDataSource
    DataSet = fdqryTB_PRODUTO_COMB
    Left = 136
    Top = 143
  end
  object fdqryLISTA_PRODUTO_COMB_ORIGEM: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = DMProduto.fdtrnsProduto
    SQL.Strings = (
      'select tb_produto_comb_origem.*,'
      '       tb_estado.est_sigla'
      'from tb_produto_comb_origem'
      
        'left outer join tb_estado on (tb_produto_comb_origem.pcbo_cod_uf' +
        ' = tb_estado.est_id)'
      'where'
      '  tb_produto_comb_origem.pcbo_produto = :pcbo_produto')
    Left = 360
    Top = 88
    ParamData = <
      item
        Name = 'PCBO_PRODUTO'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_PRODUTO_COMB_ORIGEMPCBO_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'PCBO_PRODUTO'
      Origin = 'PCBO_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_COMB_ORIGEMPCBO_COD_UF: TIntegerField
      DisplayLabel = 'Estado'
      FieldName = 'PCBO_COD_UF'
      Origin = 'PCBO_COD_UF'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_COMB_ORIGEMPCBO_ORIGEM: TIntegerField
      DisplayLabel = 'Tipo'
      FieldName = 'PCBO_ORIGEM'
      Origin = 'PCBO_ORIGEM'
    end
    object fdqryLISTA_PRODUTO_COMB_ORIGEMPCBO_PERC_ORIGEM: TFMTBCDField
      DisplayLabel = 'Origem (%)'
      FieldName = 'PCBO_PERC_ORIGEM'
      Origin = 'PCBO_PERC_ORIGEM'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_COMB_ORIGEMEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'UF'
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
  end
  object dsLISTA_PRODUTO_COMB_ORIGEM: TDataSource
    DataSet = fdqryLISTA_PRODUTO_COMB_ORIGEM
    Left = 360
    Top = 144
  end
end
