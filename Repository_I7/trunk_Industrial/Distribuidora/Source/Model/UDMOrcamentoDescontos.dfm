object DMOrcamentoDescontos: TDMOrcamentoDescontos
  OldCreateOrder = False
  Height = 534
  Width = 1112
  object fdqryLISTA_ORCAMENTO_BRINDE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = DMOrcamento.fdtrnsOrcamento
    SQL.Strings = (
      'SELECT '
      '    vi.orci_produto_digitado,'
      '    p.prd_descricao,'
      '    SUM(vi.orci_quantidade) AS qtd_total,'
      
        '    (CAST(SUM(vi.orci_quantidade) / p.prd_qtde_comprada AS INTEG' +
        'ER) * p.prd_qtde_brinde) AS total_brindes,'
      
        '    (CAST(SUM(vi.orci_quantidade) / p.prd_qtde_comprada AS INTEG' +
        'ER) * p.prd_qtde_brinde) * AVG(vi.orci_valor_unitario) AS valor_' +
        'brindes'
      'FROM tb_orcamento_item vi'
      'JOIN tb_produto p '
      '  ON p.prd_empresa = vi.orci_empresa '
      ' AND p.prd_id     = vi.orci_produto'
      'WHERE vi.orci_empresa   = :orci_empresa'
      '  AND vi.orci_orcamento = :orci_orcamento'
      '  AND p.prd_qtde_comprada > 0'
      '  AND p.prd_status <> '#39'I'#39
      
        'GROUP BY vi.orci_produto_digitado, p.prd_descricao, p.prd_qtde_c' +
        'omprada, p.prd_qtde_brinde'
      
        'HAVING (CAST(SUM(vi.orci_quantidade) / p.prd_qtde_comprada AS IN' +
        'TEGER) * p.prd_qtde_brinde) > 0;')
    Left = 379
    Top = 73
    ParamData = <
      item
        Name = 'ORCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'ORCI_ORCAMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_ORCAMENTO_BRINDEPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 120
    end
    object fdqryLISTA_ORCAMENTO_BRINDETOTAL_BRINDES: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'TOTAL_BRINDES'
      Origin = 'TOTAL_BRINDES'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORCAMENTO_BRINDEVALOR_BRINDES: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_BRINDES'
      Origin = 'VALOR_BRINDES'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_ORCAMENTO_BRINDEORCI_PRODUTO_DIGITADO: TStringField
      FieldName = 'ORCI_PRODUTO_DIGITADO'
      Origin = 'ORCI_PRODUTO_DIGITADO'
    end
    object fdqryLISTA_ORCAMENTO_BRINDEQTD_TOTAL: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'QTD_TOTAL'
      Origin = 'QTD_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 6
    end
  end
  object dsLISTA_ORCAMENTO_BRINDE: TDataSource
    DataSet = fdqryLISTA_ORCAMENTO_BRINDE
    Left = 379
    Top = 120
  end
  object frxDBOrcamentoBrinde: TfrxDBDataset
    UserName = 'frxDBDatasetBrinde'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PRD_DESCRICAO=PRD_DESCRICAO'
      'TOTAL_BRINDES=TOTAL_BRINDES'
      'VALOR_BRINDES=VALOR_BRINDES'
      'ORCI_PRODUTO_DIGITADO=ORCI_PRODUTO_DIGITADO'
      'QTD_TOTAL=QTD_TOTAL')
    DataSet = fdqryLISTA_ORCAMENTO_BRINDE
    BCDToCurrency = False
    Left = 379
    Top = 182
  end
end
