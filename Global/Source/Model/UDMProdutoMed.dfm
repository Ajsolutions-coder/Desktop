object DMProdutoMed: TDMProdutoMed
  Height = 292
  Width = 386
  object fdqryTB_PRODUTO_MED: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = DMProduto.fdtrnsProduto
    SQL.Strings = (
      'select '
      '    tb_produto_med.*'
      'from tb_produto_med'
      'where'
      '  tb_produto_med.pmed_produto = :pmed_produto')
    Left = 168
    Top = 64
    ParamData = <
      item
        Name = 'PMED_PRODUTO'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_PRODUTO_MEDPMED_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'PMED_PRODUTO'
      Origin = 'PMED_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTO_MEDPMED_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'PMED_EMPRESA'
      Origin = 'PMED_EMPRESA'
    end
    object fdqryTB_PRODUTO_MEDPMED_COD_ANVISA: TStringField
      DisplayLabel = 'C'#243'digo Anvisa'
      FieldName = 'PMED_COD_ANVISA'
      Origin = 'PMED_COD_ANVISA'
    end
    object fdqryTB_PRODUTO_MEDPMED_MOTIVO_ISENCAO: TStringField
      DisplayLabel = 'Motivo Isen'#231#227'o'
      FieldName = 'PMED_MOTIVO_ISENCAO'
      Origin = 'PMED_MOTIVO_ISENCAO'
      Size = 255
    end
    object fdqryTB_PRODUTO_MEDPMED_PRECO_MAX_CONSUMIDOR: TBCDField
      Alignment = taLeftJustify
      DisplayLabel = 'Pre'#231'o M'#225'ximo Consumidor'
      FieldName = 'PMED_PRECO_MAX_CONSUMIDOR'
      Origin = 'PMED_PRECO_MAX_CONSUMIDOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsTB_PRODUTO_MED: TDataSource
    DataSet = fdqryTB_PRODUTO_MED
    Left = 168
    Top = 112
  end
end
