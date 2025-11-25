object DMDelivery: TDMDelivery
  OldCreateOrder = False
  Height = 390
  Width = 666
  object fdtrnsDelivery: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 88
    Top = 24
  end
  object fdqryLISTA_DELIVERY: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDelivery
    SQL.Strings = (
      'select '
      '    tb_delivery.del_empresa,'
      '    tb_delivery.del_id,'
      '    tb_delivery.del_nome,'
      '    tb_delivery.del_imagem,'
      '    tb_delivery.del_status,'
      '    tb_delivery.del_tipo,'
      '    tb_delivery.del_desconto_acrescimo'
      'from tb_delivery'
      'where '
      '    (tb_delivery.del_empresa = :del_empresa)'
      '  and'
      '    (tb_delivery.del_status <> '#39'I'#39')'
      'order by tb_delivery.del_nome')
    Left = 80
    Top = 112
    ParamData = <
      item
        Name = 'DEL_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_DELIVERYDEL_STATUS: TStringField
      Alignment = taCenter
      DisplayLabel = 'Status'
      FieldName = 'DEL_STATUS'
      Origin = 'DEL_STATUS'
      Size = 1
    end
    object fdqryLISTA_DELIVERYDEL_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'DEL_ID'
      Origin = 'DEL_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_DELIVERYDEL_NOME: TStringField
      DisplayLabel = 'Nome Plataforma'
      FieldName = 'DEL_NOME'
      Origin = 'DEL_NOME'
      Size = 100
    end
    object fdqryLISTA_DELIVERYDEL_TIPO: TStringField
      Alignment = taCenter
      DisplayLabel = 'Tipo'
      FieldName = 'DEL_TIPO'
      Origin = 'DEL_TIPO'
      Size = 1
    end
    object fdqryLISTA_DELIVERYDEL_DESCONTO_ACRESCIMO: TBCDField
      DisplayLabel = 'Porcentagem'
      FieldName = 'DEL_DESCONTO_ACRESCIMO'
      Origin = 'DEL_DESCONTO_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object fdqryTB_DELIVERY: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDelivery
    SQL.Strings = (
      'select '
      '    tb_delivery.del_empresa,'
      '    tb_delivery.del_id,'
      '    tb_delivery.del_nome,'
      '    tb_delivery.del_imagem,'
      '    tb_delivery.del_status,'
      '    tb_delivery.del_tipo,'
      '    tb_delivery.del_desconto_acrescimo'
      'from tb_delivery'
      'where '
      '    (tb_delivery.del_empresa = :del_empresa)'
      '  and'
      '    (tb_delivery.del_id = :del_id)'
      '')
    Left = 286
    Top = 112
    ParamData = <
      item
        Name = 'DEL_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DEL_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_DELIVERYDEL_EMPRESA: TIntegerField
      FieldName = 'DEL_EMPRESA'
      Origin = 'DEL_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_DELIVERYDEL_ID: TIntegerField
      FieldName = 'DEL_ID'
      Origin = 'DEL_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_DELIVERYDEL_NOME: TStringField
      FieldName = 'DEL_NOME'
      Origin = 'DEL_NOME'
      Size = 100
    end
    object fdqryTB_DELIVERYDEL_IMAGEM: TStringField
      FieldName = 'DEL_IMAGEM'
      Origin = 'DEL_IMAGEM'
      Size = 255
    end
    object fdqryTB_DELIVERYDEL_STATUS: TStringField
      FieldName = 'DEL_STATUS'
      Origin = 'DEL_STATUS'
      Size = 1
    end
    object fdqryTB_DELIVERYDEL_TIPO: TStringField
      FieldName = 'DEL_TIPO'
      Origin = 'DEL_TIPO'
      Size = 1
    end
    object fdqryTB_DELIVERYDEL_DESCONTO_ACRESCIMO: TBCDField
      FieldName = 'DEL_DESCONTO_ACRESCIMO'
      Origin = 'DEL_DESCONTO_ACRESCIMO'
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_DELIVERY: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_DELIVERY
    Left = 80
    Top = 160
  end
  object dsTB_DELIVERY: TDataSource
    DataSet = fdqryTB_DELIVERY
    Left = 286
    Top = 164
  end
  object fdqryLISTA_PLATAFORMA_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDelivery
    SQL.Strings = (
      'select '
      '    tb_plataforma_item.pli_empresa,'
      '    tb_plataforma_item.pli_plataforma,'
      '    tb_plataforma_item.pli_produto,'
      '    tb_plataforma_item.pli_preco_venda,'
      '    tb_produto.prd_descricao'
      'from tb_plataforma_item'
      
        '   left outer join tb_produto on (tb_plataforma_item.pli_empresa' +
        ' = tb_produto.prd_empresa) and (tb_plataforma_item.pli_produto =' +
        ' tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_plataforma_item.pli_empresa = :pli_empresa)'
      '     and'
      '      (tb_plataforma_item.pli_plataforma = :pli_plataforma)'
      '   )'
      'order by tb_produto.prd_descricao')
    Left = 80
    Top = 215
    ParamData = <
      item
        Name = 'PLI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PLI_PLATAFORMA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PLATAFORMA_ITEMPLI_EMPRESA: TIntegerField
      FieldName = 'PLI_EMPRESA'
      Origin = 'PLI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PLATAFORMA_ITEMPLI_PLATAFORMA: TIntegerField
      FieldName = 'PLI_PLATAFORMA'
      Origin = 'PLI_PLATAFORMA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PLATAFORMA_ITEMPLI_PRODUTO: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PLI_PRODUTO'
      Origin = 'PLI_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PLATAFORMA_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 120
    end
    object fdqryLISTA_PLATAFORMA_ITEMPLI_PRECO_VENDA: TBCDField
      DisplayLabel = 'Pre'#231'o de Venda'
      FieldName = 'PLI_PRECO_VENDA'
      Origin = 'PLI_PRECO_VENDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsTABELA_PLATAFORMA_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PLATAFORMA_ITEM
    Left = 80
    Top = 271
  end
  object fdqryLISTA_PRODUTO_ALTERAR: TFDQuery
    FilterOptions = [foCaseInsensitive]
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDelivery
    FetchOptions.AssignedValues = [evMode]
    SQL.Strings = (
      'select '
      '    tb_produto.prd_empresa,'
      '    tb_produto.prd_selecionado,'
      '    tb_produto.prd_id,'
      
        '    (select first 1 tb_prod_codigo_barras.prdc_cod_barras from t' +
        'b_prod_codigo_barras   '
      
        '        where (tb_prod_codigo_barras.prdc_empresa = :prd_empresa' +
        ')                  '
      
        '           and (tb_prod_codigo_barras.prdc_produto = tb_produto.' +
        'prd_id)'
      '           and (tb_prod_codigo_barras.prdc_principal =  '#39'S'#39')'
      '     ) as prd_cod_barras,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_grupo,'
      '    tb_produto.prd_subgrupo,'
      '    tb_produto.prd_marca,'
      '    tb_produto.prd_preco_venda,'
      '    tb_produto.prd_preco_venda_varejo'
      'from tb_produto'
      
        '   left outer join tb_prod_grupo on (tb_produto.prd_grupo = tb_p' +
        'rod_grupo.pgru_id) and (tb_produto.prd_empresa = tb_prod_grupo.p' +
        'gru_empresa) '
      
        '   left outer join tb_prod_marca on (tb_produto.prd_marca = tb_p' +
        'rod_marca.pmar_id) and (tb_produto.prd_empresa = tb_prod_marca.p' +
        'mar_empresa) '
      ' where'
      '   ('
      '      (tb_produto.prd_empresa = :prd_empresa)'
      '   )'
      'order by tb_produto.prd_descricao ')
    Left = 286
    Top = 215
    ParamData = <
      item
        Name = 'PRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_PRODUTO_ALTERARPRD_EMPRESA: TIntegerField
      FieldName = 'PRD_EMPRESA'
      Origin = 'PRD_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_ALTERARPRD_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'PRD_SELECIONADO'
      Origin = 'PRD_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ALTERARPRD_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_ALTERARPRD_COD_BARRAS: TStringField
      DisplayLabel = 'C'#243'digo Barras'
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
    end
    object fdqryLISTA_PRODUTO_ALTERARPRD_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_PRODUTO_ALTERARPRD_GRUPO: TIntegerField
      DisplayLabel = 'Grupo'
      FieldName = 'PRD_GRUPO'
      Origin = 'PRD_GRUPO'
    end
    object fdqryLISTA_PRODUTO_ALTERARPRD_SUBGRUPO: TIntegerField
      DisplayLabel = 'Sub Grupo'
      FieldName = 'PRD_SUBGRUPO'
      Origin = 'PRD_SUBGRUPO'
    end
    object fdqryLISTA_PRODUTO_ALTERARPRD_MARCA: TIntegerField
      DisplayLabel = 'Marca'
      FieldName = 'PRD_MARCA'
      Origin = 'PRD_MARCA'
    end
    object fdqryLISTA_PRODUTO_ALTERARPRD_PRECO_VENDA: TBCDField
      DisplayLabel = 'Pre'#231'o Venda'
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_ALTERARPRD_PRECO_VENDA_VAREJO: TBCDField
      DisplayLabel = 'Calculado'
      FieldName = 'PRD_PRECO_VENDA_VAREJO'
      Origin = 'PRD_PRECO_VENDA_VAREJO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
  end
  object dsLISTA_PRODUTO_ALTERAR: TDataSource
    DataSet = fdqryLISTA_PRODUTO_ALTERAR
    Left = 286
    Top = 271
  end
end
