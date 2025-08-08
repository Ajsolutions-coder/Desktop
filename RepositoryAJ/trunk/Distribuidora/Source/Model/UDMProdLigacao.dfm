object DMProdLigacao: TDMProdLigacao
  OldCreateOrder = False
  Height = 258
  Width = 724
  object fdtrnsLigacao: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 40
    Top = 32
  end
  object fdqryLISTA_LIGACAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsLigacao
    SQL.Strings = (
      'select '
      '    tb_prod_ligacao.plig_empresa,'
      '    tb_prod_ligacao.plig_id,'
      '    tb_prod_ligacao.plig_descricao,'
      '    tb_prod_ligacao.plig_preco_venda'
      'from tb_prod_ligacao'
      'where '
      '   ('
      '      (tb_prod_ligacao.plig_empresa = :plig_empresa)'
      '   )'
      'order by tb_prod_ligacao.plig_descricao')
    Left = 72
    Top = 112
    ParamData = <
      item
        Name = 'PLIG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_LIGACAOPLIG_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PLIG_ID'
      Origin = 'PLIG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_LIGACAOPLIG_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      DisplayWidth = 60
      FieldName = 'PLIG_DESCRICAO'
      Origin = 'PLIG_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_LIGACAOPLIG_PRECO_VENDA: TBCDField
      DisplayLabel = 'Pre'#231'o Venda'
      FieldName = 'PLIG_PRECO_VENDA'
      Origin = 'PLIG_PRECO_VENDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_LIGACAOPLIG_EMPRESA: TIntegerField
      FieldName = 'PLIG_EMPRESA'
      Origin = 'PLIG_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
  end
  object fdqryTB_LIGACAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsLigacao
    SQL.Strings = (
      'select '
      '    tb_prod_ligacao.plig_empresa,'
      '    tb_prod_ligacao.plig_id,'
      '    tb_prod_ligacao.plig_descricao,'
      '    tb_prod_ligacao.plig_preco_venda,'
      '    tb_prod_ligacao.plig_preco_custo,'
      '    tb_prod_ligacao.plig_dt_ini_prom,'
      '    tb_prod_ligacao.plig_dt_fim_prom,'
      '    tb_prod_ligacao.plig_valor_prom'
      'from tb_prod_ligacao'
      'where '
      '   ('
      '      (tb_prod_ligacao.plig_empresa = :plig_empresa)'
      '   and '
      '      (tb_prod_ligacao.plig_id = :plig_id)'
      '   )')
    Left = 192
    Top = 112
    ParamData = <
      item
        Name = 'PLIG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PLIG_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_LIGACAOPLIG_EMPRESA: TIntegerField
      FieldName = 'PLIG_EMPRESA'
      Origin = 'PLIG_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_LIGACAOPLIG_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PLIG_ID'
      Origin = 'PLIG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_LIGACAOPLIG_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PLIG_DESCRICAO'
      Origin = 'PLIG_DESCRICAO'
      Size = 100
    end
    object fdqryTB_LIGACAOPLIG_PRECO_VENDA: TBCDField
      DisplayLabel = 'Pre'#231'o de Venda'
      FieldName = 'PLIG_PRECO_VENDA'
      Origin = 'PLIG_PRECO_VENDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryTB_LIGACAOPLIG_DT_INI_PROM: TDateField
      DisplayLabel = 'Inicio Promo'#231#227'o'
      FieldName = 'PLIG_DT_INI_PROM'
      Origin = 'PLIG_DT_INI_PROM'
    end
    object fdqryTB_LIGACAOPLIG_DT_FIM_PROM: TDateField
      DisplayLabel = 'Final Promo'#231#227'o'
      FieldName = 'PLIG_DT_FIM_PROM'
      Origin = 'PLIG_DT_FIM_PROM'
    end
    object fdqryTB_LIGACAOPLIG_VALOR_PROM: TBCDField
      DisplayLabel = 'Valor Promo'#231#227'o'
      FieldName = 'PLIG_VALOR_PROM'
      Origin = 'PLIG_VALOR_PROM'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryTB_LIGACAOPLIG_PRECO_CUSTO: TBCDField
      DisplayLabel = 'Pre'#231'o Custo'
      FieldName = 'PLIG_PRECO_CUSTO'
      Origin = 'PLIG_PRECO_CUSTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
  end
  object dsLISTA_LIGACAO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_LIGACAO
    Left = 72
    Top = 176
  end
  object dsTB_LIGACAO: TDataSource
    DataSet = fdqryTB_LIGACAO
    Left = 192
    Top = 176
  end
  object fdqryLISTA_PRODUTOS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsLigacao
    SQL.Strings = (
      'select '
      '    tb_produto.prd_status,'
      '    tb_produto.prd_empresa,'
      '    tb_produto.prd_id,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_un_venda,'
      '    tb_produto.prd_preco_venda,'
      '    tb_produto.prd_preco_custo,'
      '    tb_produto.prd_lucro,'
      '    tb_produto.prd_dt_ini_prom,'
      '    tb_produto.prd_dt_fim_prom,'
      '    tb_produto.prd_valor_prom,'
      '    tb_produto.prd_tipo_produto'
      'from tb_produto'
      'where '
      '   ('
      '      (tb_produto.prd_empresa = :prd_empresa)'
      '   and '
      '      (tb_produto.prd_ligacao = :prd_ligacao)'
      '   )'
      'order by tb_produto.prd_descricao')
    Left = 320
    Top = 112
    ParamData = <
      item
        Name = 'PRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRD_LIGACAO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PRODUTOSPRD_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PRD_STATUS'
      Origin = 'PRD_STATUS'
      Size = 1
    end
    object fdqryLISTA_PRODUTOSPRD_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTOSPRD_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_PRODUTOSPRD_UN_VENDA: TStringField
      DisplayLabel = 'UN'
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 3
    end
    object fdqryLISTA_PRODUTOSPRD_PRECO_VENDA: TBCDField
      DisplayLabel = 'Pre'#231'o Venda'
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PRODUTOSPRD_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'PRD_TIPO_PRODUTO'
      Origin = 'PRD_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryLISTA_PRODUTOSPRD_EMPRESA: TIntegerField
      FieldName = 'PRD_EMPRESA'
      Origin = 'PRD_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTOSPRD_DT_INI_PROM: TDateField
      DisplayLabel = 'Inicio Promo'#231#227'o'
      FieldName = 'PRD_DT_INI_PROM'
      Origin = 'PRD_DT_INI_PROM'
    end
    object fdqryLISTA_PRODUTOSPRD_DT_FIM_PROM: TDateField
      DisplayLabel = 'Final Promo'#231#227'o'
      FieldName = 'PRD_DT_FIM_PROM'
      Origin = 'PRD_DT_FIM_PROM'
    end
    object fdqryLISTA_PRODUTOSPRD_VALOR_PROM: TBCDField
      DisplayLabel = 'Valor Promo'#231#227'o'
      FieldName = 'PRD_VALOR_PROM'
      Origin = 'PRD_VALOR_PROM'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PRODUTOSPRD_PRECO_CUSTO: TBCDField
      DisplayLabel = 'Pre'#231'o Custo'
      FieldName = 'PRD_PRECO_CUSTO'
      Origin = 'PRD_PRECO_CUSTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PRODUTOSPRD_LUCRO: TBCDField
      DisplayLabel = 'Lucro (%)'
      FieldName = 'PRD_LUCRO'
      Origin = 'PRD_LUCRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_PRODUTOS: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PRODUTOS
    Left = 320
    Top = 176
  end
end
