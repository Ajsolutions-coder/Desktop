object DMEtiquetasItens: TDMEtiquetasItens
  OldCreateOrder = False
  Height = 271
  Width = 614
  object fdtrnsETIQUETASITENS: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 32
  end
  object fdqryLISTA_ETIQUETAS_ITENS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsETIQUETASITENS
    SQL.Strings = (
      'select '
      '    tb_etiqueta_itens.etqti_id,'
      '    tb_etiqueta_itens.etqti_etiqueta,'
      '    tb_etiqueta_itens.etqti_barras,'
      '    tb_etiqueta_itens.etqti_recolhida,'
      '    tb_etiqueta_itens.etqti_sequencia,'
      '    tb_etiqueta_itens.etqti_selecionado,'
      '    tb_etiquetas.etiq_pontos,'
      '    tb_etiquetas.etiq_quantidade,'
      '    tb_costureiro.cost_nome,'
      '    tb_produto.prd_descricao'
      'from tb_etiqueta_itens'
      
        '   left outer join tb_etiquetas on (tb_etiqueta_itens.etqti_empr' +
        'esa = tb_etiquetas.etiq_empresa) and (tb_etiqueta_itens.etqti_et' +
        'iqueta = tb_etiquetas.etiq_id)'
      
        '   left outer join tb_produto on (tb_etiquetas.etiq_empresa = tb' +
        '_produto.prd_empresa) and (tb_etiquetas.etiq_produto = tb_produt' +
        'o.prd_id)'
      
        '   left outer join tb_costureiro on (tb_etiquetas.etiq_empresa =' +
        ' tb_costureiro.cost_empresa) and (tb_etiquetas.etiq_costureiro =' +
        ' tb_costureiro.cost_id)'
      'where '
      '   ('
      '      (tb_etiqueta_itens.etqti_empresa = :etqti_empresa)'
      '   and '
      '      (tb_etiqueta_itens.etqti_etiqueta = :etqti_etiqueta)'
      '   )')
    Left = 80
    Top = 104
    ParamData = <
      item
        Name = 'ETQTI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ETQTI_ETIQUETA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_ETIQUETAS_ITENSETQTI_SELECIONADO: TStringField
      FieldName = 'ETQTI_SELECIONADO'
      Origin = 'ETQTI_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_ETIQUETAS_ITENSETQTI_ID: TIntegerField
      Alignment = taCenter
      FieldName = 'ETQTI_ID'
      Origin = 'ETQTI_ID'
    end
    object fdqryLISTA_ETIQUETAS_ITENSETQTI_ETIQUETA: TIntegerField
      Alignment = taCenter
      FieldName = 'ETQTI_ETIQUETA'
      Origin = 'ETQTI_ETIQUETA'
    end
    object fdqryLISTA_ETIQUETAS_ITENSETQTI_BARRAS: TStringField
      Alignment = taCenter
      FieldName = 'ETQTI_BARRAS'
      Origin = 'ETQTI_BARRAS'
      Size = 13
    end
    object fdqryLISTA_ETIQUETAS_ITENSETQTI_RECOLHIDA: TStringField
      FieldName = 'ETQTI_RECOLHIDA'
      Origin = 'ETQTI_RECOLHIDA'
      Size = 1
    end
    object fdqryLISTA_ETIQUETAS_ITENSETQTI_SEQUENCIA: TIntegerField
      Alignment = taCenter
      FieldName = 'ETQTI_SEQUENCIA'
      Origin = 'ETQTI_SEQUENCIA'
    end
    object fdqryLISTA_ETIQUETAS_ITENSETIQ_PONTOS: TCurrencyField
      Alignment = taCenter
      FieldName = 'ETIQ_PONTOS'
      Origin = 'ETIQ_PONTOS'
      DisplayFormat = ',0.00'
      currency = False
    end
    object fdqryLISTA_ETIQUETAS_ITENSETIQ_QUANTIDADE: TIntegerField
      Alignment = taCenter
      FieldName = 'ETIQ_QUANTIDADE'
      Origin = 'ETIQ_QUANTIDADE'
      Required = True
    end
    object fdqryLISTA_ETIQUETAS_ITENSCOST_NOME: TStringField
      FieldName = 'COST_NOME'
      Origin = 'COST_NOME'
      Size = 30
    end
    object fdqryLISTA_ETIQUETAS_ITENSPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 120
    end
  end
  object fdqryTB_ETIQUETA_ITENS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsETIQUETASITENS
    SQL.Strings = (
      'select '
      '    tb_costureiro.cost_nome,'
      '    tb_produto.prd_descricao,'
      '    tb_etiqueta_itens.etqti_empresa,'
      '    tb_etiqueta_itens.etqti_id,'
      '    tb_etiqueta_itens.etqti_barras,'
      '    tb_etiqueta_itens.etqti_recolhida,'
      '    tb_etiqueta_itens.etqti_sequencia,'
      '    tb_etiqueta_itens.etqti_selecionado, '
      '    tb_etiquetas.etiq_quantidade,'
      '    tb_etiquetas.etiq_pontos'
      ''
      'from tb_etiqueta_itens'
      ''
      
        '   inner join tb_etiquetas on (tb_etiqueta_itens.etqti_empresa =' +
        ' tb_etiquetas.etiq_empresa) and (tb_etiqueta_itens.etqti_etiquet' +
        'a = tb_etiquetas.etiq_id)'
      
        '   inner join tb_costureiro on (tb_etiquetas.etiq_empresa = tb_c' +
        'ostureiro.cost_empresa) and (tb_etiquetas.etiq_costureiro = tb_c' +
        'ostureiro.cost_id)'
      
        '   inner join tb_produto on (tb_etiquetas.etiq_empresa = tb_prod' +
        'uto.prd_empresa) and (tb_etiquetas.etiq_produto = tb_produto.prd' +
        '_id)'
      ''
      'where                                             '
      '(tb_etiqueta_itens.etqti_empresa = :etqti_empresa)'
      'and                                               '
      '(tb_etiqueta_itens.etqti_etiqueta = :etqti_etiqueta)'
      '')
    Left = 288
    Top = 104
    ParamData = <
      item
        Name = 'ETQTI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ETQTI_ETIQUETA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_ETIQUETA_ITENSCOST_NOME: TStringField
      FieldName = 'COST_NOME'
      Origin = 'COST_NOME'
      Size = 30
    end
    object fdqryTB_ETIQUETA_ITENSPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 120
    end
    object fdqryTB_ETIQUETA_ITENSETQTI_EMPRESA: TIntegerField
      FieldName = 'ETQTI_EMPRESA'
      Origin = 'ETQTI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ETIQUETA_ITENSETQTI_ID: TIntegerField
      FieldName = 'ETQTI_ID'
      Origin = 'ETQTI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ETIQUETA_ITENSETQTI_BARRAS: TStringField
      FieldName = 'ETQTI_BARRAS'
      Origin = 'ETQTI_BARRAS'
      Size = 13
    end
    object fdqryTB_ETIQUETA_ITENSETQTI_RECOLHIDA: TStringField
      FieldName = 'ETQTI_RECOLHIDA'
      Origin = 'ETQTI_RECOLHIDA'
      Size = 1
    end
    object fdqryTB_ETIQUETA_ITENSETQTI_SEQUENCIA: TIntegerField
      FieldName = 'ETQTI_SEQUENCIA'
      Origin = 'ETQTI_SEQUENCIA'
    end
    object fdqryTB_ETIQUETA_ITENSETIQ_QUANTIDADE: TIntegerField
      FieldName = 'ETIQ_QUANTIDADE'
      Origin = 'ETIQ_QUANTIDADE'
      Required = True
    end
    object fdqryTB_ETIQUETA_ITENSETIQ_PONTOS: TCurrencyField
      FieldName = 'ETIQ_PONTOS'
      Origin = 'ETIQ_PONTOS'
    end
    object fdqryTB_ETIQUETA_ITENSETQTI_SELECIONADO: TStringField
      FieldName = 'ETQTI_SELECIONADO'
      Origin = 'ETQTI_SELECIONADO'
      Size = 1
    end
  end
  object dsLISTA_ETIQUETAS_ITENS: TDataSource
    DataSet = fdqryLISTA_ETIQUETAS_ITENS
    Left = 80
    Top = 168
  end
  object dsTB_ETIQUETA_ITENS: TDataSource
    DataSet = fdqryTB_ETIQUETA_ITENS
    Left = 288
    Top = 168
  end
end
