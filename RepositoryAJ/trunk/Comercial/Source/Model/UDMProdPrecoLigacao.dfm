object DMProdPrecoLicitacao: TDMProdPrecoLicitacao
  OldCreateOrder = False
  Height = 319
  Width = 602
  object fdtrnsProdPrecoLicitacao: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 32
  end
  object fdqryLISTA_PRECO_LICITACAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProdPrecoLicitacao
    SQL.Strings = (
      'select '
      '    tb_prod_preco_licitacao.prpl_empresa,'
      '    tb_prod_preco_licitacao.prpl_id,'
      '    tb_prod_preco_licitacao.prpl_produto,'
      '    tb_prod_preco_licitacao.prpl_cliente,'
      '    tb_prod_preco_licitacao.prpl_preco_venda,'
      '    tb_prod_preco_licitacao.prpl_data_inicio,'
      '    tb_prod_preco_licitacao.prpl_data_termino,'
      '    tb_produto.prd_descricao'
      'from tb_prod_preco_licitacao'
      
        '   left outer join tb_produto on (tb_prod_preco_licitacao.prpl_e' +
        'mpresa = tb_produto.prd_empresa) and (tb_prod_preco_licitacao.pr' +
        'pl_produto = tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_prod_preco_licitacao.prpl_empresa = :prpl_empresa)'
      '   and '
      '      (tb_prod_preco_licitacao.prpl_cliente = :prpl_cliente)'
      '   )'
      'order by tb_prod_preco_licitacao.prpl_id')
    Left = 80
    Top = 104
    ParamData = <
      item
        Name = 'PRPL_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRPL_CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PRECO_LICITACAOPRPL_EMPRESA: TIntegerField
      FieldName = 'PRPL_EMPRESA'
      Origin = 'PRPL_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRECO_LICITACAOPRPL_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PRPL_ID'
      Origin = 'PRPL_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRECO_LICITACAOPRPL_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'PRPL_PRODUTO'
      Origin = 'PRPL_PRODUTO'
      Required = True
    end
    object fdqryLISTA_PRECO_LICITACAOPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o do Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PRECO_LICITACAOPRPL_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'PRPL_CLIENTE'
      Origin = 'PRPL_CLIENTE'
      Required = True
    end
    object fdqryLISTA_PRECO_LICITACAOPRPL_PRECO_VENDA: TBCDField
      DisplayLabel = 'Pre'#231'o de Venda'
      FieldName = 'PRPL_PRECO_VENDA'
      Origin = 'PRPL_PRECO_VENDA'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRECO_LICITACAOPRPL_DATA_INICIO: TDateField
      DisplayLabel = 'Data de In'#237'cio'
      FieldName = 'PRPL_DATA_INICIO'
      Origin = 'PRPL_DATA_INICIO'
    end
    object fdqryLISTA_PRECO_LICITACAOPRPL_DATA_TERMINO: TDateField
      DisplayLabel = 'Data do T'#233'rmino'
      FieldName = 'PRPL_DATA_TERMINO'
      Origin = 'PRPL_DATA_TERMINO'
    end
  end
  object fdqryTB_PRECO_LICITACAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProdPrecoLicitacao
    SQL.Strings = (
      'select '
      '    tb_prod_preco_licitacao.prpl_empresa,'
      '    tb_prod_preco_licitacao.prpl_id,'
      '    tb_prod_preco_licitacao.prpl_produto,'
      '    tb_prod_preco_licitacao.prpl_cliente,'
      '    tb_prod_preco_licitacao.prpl_preco_venda,'
      '    tb_prod_preco_licitacao.prpl_data_inicio,'
      '    tb_prod_preco_licitacao.prpl_data_termino,'
      '    tb_produto.prd_descricao'
      'from tb_prod_preco_licitacao'
      
        '   left outer join tb_produto on (tb_prod_preco_licitacao.prpl_e' +
        'mpresa = tb_produto.prd_empresa) and (tb_prod_preco_licitacao.pr' +
        'pl_produto = tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_prod_preco_licitacao.prpl_empresa = :prpl_empresa)'
      '   and '
      '      (tb_prod_preco_licitacao.prpl_id = :prpl_id)'
      '   and '
      '      (tb_prod_preco_licitacao.prpl_cliente = :prpl_cliente)'
      '   )'
      'order by tb_prod_preco_licitacao.prpl_id')
    Left = 256
    Top = 104
    ParamData = <
      item
        Name = 'PRPL_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRPL_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PRPL_CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_PRECO_LICITACAOPRPL_EMPRESA: TIntegerField
      FieldName = 'PRPL_EMPRESA'
      Origin = 'PRPL_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRECO_LICITACAOPRPL_ID: TIntegerField
      FieldName = 'PRPL_ID'
      Origin = 'PRPL_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRECO_LICITACAOPRPL_PRODUTO: TIntegerField
      FieldName = 'PRPL_PRODUTO'
      Origin = 'PRPL_PRODUTO'
      Required = True
    end
    object fdqryTB_PRECO_LICITACAOPRPL_CLIENTE: TIntegerField
      FieldName = 'PRPL_CLIENTE'
      Origin = 'PRPL_CLIENTE'
      Required = True
    end
    object fdqryTB_PRECO_LICITACAOPRPL_PRECO_VENDA: TBCDField
      DisplayLabel = 'Pre'#231'o de Venda'
      FieldName = 'PRPL_PRECO_VENDA'
      Origin = 'PRPL_PRECO_VENDA'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRECO_LICITACAOPRPL_DATA_INICIO: TDateField
      DisplayLabel = 'Data de In'#237'cio'
      FieldName = 'PRPL_DATA_INICIO'
      Origin = 'PRPL_DATA_INICIO'
    end
    object fdqryTB_PRECO_LICITACAOPRPL_DATA_TERMINO: TDateField
      DisplayLabel = 'Data de T'#233'rmino'
      FieldName = 'PRPL_DATA_TERMINO'
      Origin = 'PRPL_DATA_TERMINO'
    end
    object fdqryTB_PRECO_LICITACAOPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o do Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsLISTA_PROD_LICITACAO: TDataSource
    DataSet = fdqryLISTA_PRECO_LICITACAO
    Left = 80
    Top = 168
  end
  object dsTB_PRECO_LICITACAO: TDataSource
    DataSet = fdqryTB_PRECO_LICITACAO
    Left = 256
    Top = 168
  end
  object fdqryPESQUISA_PRECO_LICITACAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProdPrecoLicitacao
    SQL.Strings = (
      'select '
      '    tb_produto.prd_empresa,'
      '    tb_produto.prd_id,'
      '    tb_produto.prd_status,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_preco_venda'
      'from tb_produto'
      'where '
      '   ('
      '      (tb_produto.prd_empresa = :prd_empresa)'
      '   and '
      '      (tb_produto.prd_status = '#39'A'#39')'
      '   )')
    Left = 456
    Top = 103
    ParamData = <
      item
        Name = 'PRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_PRECO_LICITACAOPRD_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'PRD_EMPRESA'
      Origin = 'PRD_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_PRECO_LICITACAOPRD_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_PRECO_LICITACAOPRD_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PRD_STATUS'
      Origin = 'PRD_STATUS'
      Size = 1
    end
    object fdqryPESQUISA_PRECO_LICITACAOPRD_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryPESQUISA_PRECO_LICITACAOPRD_PRECO_VENDA: TBCDField
      DisplayLabel = 'Pre'#231'o de Venda'
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      Precision = 18
    end
  end
  object dsPESQUISA_PRECO_LICITACAO: TDataSource
    DataSet = fdqryPESQUISA_PRECO_LICITACAO
    Left = 456
    Top = 167
  end
end
