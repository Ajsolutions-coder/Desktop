object DMProdutoComposicao: TDMProdutoComposicao
  Height = 480
  Width = 640
  object fdqryTB_PRODUTO_COMPOSICAO: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = DMProduto.fdtrnsProduto
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_produto_composicao.*'
      ''
      'from tb_produto_composicao'
      'where '
      '   ('
      '      (tb_produto_composicao.prdc_id = :prdc_id)'
      '   )')
    Left = 328
    Top = 96
    ParamData = <
      item
        Name = 'PRDC_ID'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_PRODUTO_COMPOSICAOPRDC_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'PRDC_EMPRESA'
      Origin = 'PRDC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTO_COMPOSICAOPRDC_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'PRDC_PRODUTO'
      Origin = 'PRDC_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTO_COMPOSICAOPRDC_MATERIA_PRIMA: TIntegerField
      DisplayLabel = 'Mat'#233'ria Prima'
      FieldName = 'PRDC_MATERIA_PRIMA'
      Origin = 'PRDC_MATERIA_PRIMA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTO_COMPOSICAOPRDC_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'PRDC_QUANTIDADE'
      Origin = 'PRDC_QUANTIDADE'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_COMPOSICAOPRDC_DT_INICIO: TDateField
      DisplayLabel = 'Inicio Comp.'
      FieldName = 'PRDC_DT_INICIO'
      Origin = 'PRDC_DT_INICIO'
    end
    object fdqryTB_PRODUTO_COMPOSICAOPRDC_UNIDADE: TStringField
      DisplayLabel = 'Unidade'
      DisplayWidth = 6
      FieldName = 'PRDC_UNIDADE'
      Origin = 'PRDC_UNIDADE'
      Size = 6
    end
    object fdqryTB_PRODUTO_COMPOSICAOPRDC_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'PRDC_TIPO_PRODUTO'
      Origin = 'PRDC_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryTB_PRODUTO_COMPOSICAOPRDC_FATOR_RENDIMENTO: TFMTBCDField
      DisplayLabel = 'Fator Rendimento'
      FieldName = 'PRDC_FATOR_RENDIMENTO'
      Origin = 'PRDC_FATOR_RENDIMENTO'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_COMPOSICAOPRDC_SABOR: TIntegerField
      DisplayLabel = 'Sabor'
      FieldName = 'PRDC_SABOR'
      Origin = 'PRDC_SABOR'
    end
    object fdqryTB_PRODUTO_COMPOSICAOPRDC_ID: TIntegerField
      DisplayLabel = 'ID'
      FieldName = 'PRDC_ID'
      Origin = 'PRDC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTO_COMPOSICAOPRDC_TIPO_VALOR: TStringField
      FieldName = 'PRDC_TIPO_VALOR'
      Origin = 'PRDC_TIPO_VALOR'
      Size = 1
    end
    object fdqryTB_PRODUTO_COMPOSICAOPRDC_VALOR_SERVICO: TBCDField
      FieldName = 'PRDC_VALOR_SERVICO'
      Origin = 'PRDC_VALOR_SERVICO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_COMPOSICAOPRDC_TIPO_TP: TStringField
      FieldName = 'PRDC_TIPO_TP'
      Origin = 'PRDC_TIPO_TP'
      Size = 1
    end
    object fdqryTB_PRODUTO_COMPOSICAOPRDC_TP: TIntegerField
      FieldName = 'PRDC_TP'
      Origin = 'PRDC_TP'
    end
    object fdqryTB_PRODUTO_COMPOSICAOPRDC_NAO_PRODUZIR_LOTE: TStringField
      FieldName = 'PRDC_NAO_PRODUZIR_LOTE'
      Origin = 'PRDC_NAO_PRODUZIR_LOTE'
      Size = 1
    end
    object fdqryTB_PRODUTO_COMPOSICAOPRDC_VALOR_UNITARIO: TFMTBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'PRDC_VALOR_UNITARIO'
      Origin = 'PRDC_VALOR_UNITARIO'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
      Size = 6
    end
  end
  object dsTB_PRODUTO_COMPOSICAO: TDataSource
    DataSet = fdqryTB_PRODUTO_COMPOSICAO
    Left = 328
    Top = 144
  end
  object fdqryLISTA_PRODUTO_COMPOSICAO: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = DMProduto.fdtrnsProduto
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_produto_composicao.*,'
      '    mat.prd_descricao,'
      '    mat.prd_codigo,'
      '    mat.prd_un_venda,'
      '    mat.prd_preco_custo,'
      
        '    iif(prod.prd_tipo_kit = '#39'C'#39', tb_produto_composicao.prdc_valo' +
        'r_unitario, mat.prd_preco_venda) as prd_preco_venda,'
      '    tb_sabor.sab_descricao,'
      
        '    case when tb_sabor.sab_id > 0 then '#39'Sabor: '#39' || tb_sabor.sab' +
        '_descricao'
      '         when mat.prd_tipo_produto = '#39'T'#39' then '#39' Todos sabores'#39
      '         else '#39' Principal'#39
      '    end as agrupar,'
      
        '    iif(mat.prd_tipo_produto = '#39'S'#39', tb_produto_composicao.prdc_v' +
        'alor_servico,  tb_produto_composicao.prdc_quantidade * mat.prd_p' +
        'reco_custo) as total_custo,'
      
        '    (tb_produto_composicao.prdc_quantidade * iif(prod.prd_tipo_k' +
        'it = '#39'C'#39', tb_produto_composicao.prdc_valor_unitario, mat.prd_pre' +
        'co_venda)) as total_venda,'
      '    mat.prd_tipo_produto'
      'from tb_produto_composicao'
      
        '   inner join tb_produto prod on (tb_produto_composicao.prdc_pro' +
        'duto = prod.prd_id)'
      
        '   left outer join tb_produto mat on (tb_produto_composicao.prdc' +
        '_materia_prima = mat.prd_id)'
      
        '   left outer join tb_sabor on (tb_produto_composicao.prdc_sabor' +
        ' = tb_sabor.sab_id)  '
      'where '
      '   ('
      '      (tb_produto_composicao.prdc_produto = :prdc_produto)'
      '    and'
      
        '      case when (:TipoProduto = '#39'S'#39') then (mat.prd_tipo_produto ' +
        '= '#39'S'#39')'
      
        '           when (:TipoProduto = '#39'N'#39') then (mat.prd_tipo_produto ' +
        '<> '#39'S'#39')'
      '           else (coalesce(mat.prd_tipo_produto, '#39'N'#39') <> '#39#39')'
      '      end'
      '   )'
      
        'order by coalesce(tb_sabor.sab_id, 0), tb_produto_composicao.prd' +
        'c_dt_inicio, mat.prd_descricao')
    Left = 120
    Top = 96
    ParamData = <
      item
        Name = 'PRDC_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TIPOPRODUTO'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 1
      end>
    object fdqryLISTA_PRODUTO_COMPOSICAOPRDC_EMPRESA: TIntegerField
      FieldName = 'PRDC_EMPRESA'
      Origin = 'PRDC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRDC_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'PRDC_PRODUTO'
      Origin = 'PRDC_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRDC_MATERIA_PRIMA: TIntegerField
      DisplayLabel = 'Prod. Mat. Priima'
      FieldName = 'PRDC_MATERIA_PRIMA'
      Origin = 'PRDC_MATERIA_PRIMA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Mat'#233'ria Prima'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRD_UN_VENDA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'UN'
      DisplayWidth = 6
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      ProviderFlags = []
      ReadOnly = True
      Size = 6
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRDC_DT_INICIO: TDateField
      DisplayLabel = 'Inicio Comp.'
      FieldName = 'PRDC_DT_INICIO'
      Origin = 'PRDC_DT_INICIO'
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRD_PRECO_CUSTO: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Pre'#231'o Custo'
      FieldName = 'PRD_PRECO_CUSTO'
      Origin = 'PRD_PRECO_CUSTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRDC_UNIDADE: TStringField
      DisplayLabel = 'Unidade'
      DisplayWidth = 6
      FieldName = 'PRDC_UNIDADE'
      Origin = 'PRDC_UNIDADE'
      Size = 6
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRDC_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'PRDC_TIPO_PRODUTO'
      Origin = 'PRDC_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRD_CODIGO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PRD_CODIGO'
      Origin = 'PRD_CODIGO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRD_PRECO_VENDA: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Pre'#231'o Venda'
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOTOTAL_CUSTO: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Total Custo'
      FieldName = 'TOTAL_CUSTO'
      Origin = 'TOTAL_CUSTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 10
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOTOTAL_VENDA: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Total Venda'
      FieldName = 'TOTAL_VENDA'
      Origin = 'TOTAL_VENDA'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 10
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRDC_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'PRDC_QUANTIDADE'
      Origin = 'PRDC_QUANTIDADE'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRDC_SABOR: TIntegerField
      DisplayLabel = 'Sabor'
      FieldName = 'PRDC_SABOR'
      Origin = 'PRDC_SABOR'
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRDC_FATOR_RENDIMENTO: TFMTBCDField
      DisplayLabel = 'Fator Rendimento'
      FieldName = 'PRDC_FATOR_RENDIMENTO'
      Origin = 'PRDC_FATOR_RENDIMENTO'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOSAB_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Sabor'
      FieldName = 'SAB_DESCRICAO'
      Origin = 'SAB_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOAGRUPAR: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Agrupamento'
      FieldName = 'AGRUPAR'
      Origin = 'AGRUPAR'
      ProviderFlags = []
      ReadOnly = True
      Size = 107
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRDC_ID: TIntegerField
      DisplayLabel = 'ID'
      FieldName = 'PRDC_ID'
      Origin = 'PRDC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRDC_TIPO_VALOR: TStringField
      DisplayLabel = 'Tipo Valor'
      FieldName = 'PRDC_TIPO_VALOR'
      Origin = 'PRDC_TIPO_VALOR'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRDC_VALOR_SERVICO: TBCDField
      DisplayLabel = 'Valor Servi'#231'o'
      FieldName = 'PRDC_VALOR_SERVICO'
      Origin = 'PRDC_VALOR_SERVICO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRDC_TIPO_TP: TStringField
      DisplayLabel = 'Tipo Tempo'
      FieldName = 'PRDC_TIPO_TP'
      Origin = 'PRDC_TIPO_TP'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRDC_TP: TIntegerField
      DisplayLabel = 'Tempo Produ'#231#227'o'
      FieldName = 'PRDC_TP'
      Origin = 'PRDC_TP'
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRDC_NAO_PRODUZIR_LOTE: TStringField
      FieldName = 'PRDC_NAO_PRODUZIR_LOTE'
      Origin = 'PRDC_NAO_PRODUZIR_LOTE'
      Size = 1
    end
  end
  object dsLISTA_PRODUTO_COMPOSICAO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PRODUTO_COMPOSICAO
    Left = 120
    Top = 144
  end
  object fdmtbPRODUTO_COMPOSICAO: TFDMemTable
    FieldOptions.UpdatePersistent = True
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 120
    Top = 224
    object fdmtbPRODUTO_COMPOSICAOPRDC_MATERIA_PRIMA: TIntegerField
      DisplayLabel = 'Prod. Mat. Priima'
      FieldName = 'PRDC_MATERIA_PRIMA'
      Origin = 'PRDC_MATERIA_PRIMA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object fdmtbPRODUTO_COMPOSICAOPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Mat'#233'ria Prima'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      Size = 100
    end
    object fdmtbPRODUTO_COMPOSICAOPRD_UN_VENDA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'UN'
      DisplayWidth = 6
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      ProviderFlags = []
      Size = 6
    end
    object fdmtbPRODUTO_COMPOSICAOPRDC_DT_INICIO: TDateField
      DisplayLabel = 'Inicio Comp.'
      FieldName = 'PRDC_DT_INICIO'
      Origin = 'PRDC_DT_INICIO'
    end
    object fdmtbPRODUTO_COMPOSICAOPRDC_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'PRDC_QUANTIDADE'
      Origin = 'PRDC_QUANTIDADE'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdmtbPRODUTO_COMPOSICAOPRD_PRECO_CUSTO: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Pre'#231'o Custo'
      FieldName = 'PRD_PRECO_CUSTO'
      Origin = 'PRD_PRECO_CUSTO'
      ProviderFlags = []
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdmtbPRODUTO_COMPOSICAOPRDC_UNIDADE: TStringField
      DisplayLabel = 'Unidade'
      DisplayWidth = 6
      FieldName = 'PRDC_UNIDADE'
      Origin = 'PRDC_UNIDADE'
      Size = 6
    end
    object fdmtbPRODUTO_COMPOSICAOPRDC_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'PRDC_TIPO_PRODUTO'
      Origin = 'PRDC_TIPO_PRODUTO'
      Size = 1
    end
    object fdmtbPRODUTO_COMPOSICAOPRD_CODIGO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PRD_CODIGO'
      Origin = 'PRD_CODIGO'
      ProviderFlags = []
    end
    object fdmtbPRODUTO_COMPOSICAOPRD_PRECO_VENDA: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Pre'#231'o Venda'
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      ProviderFlags = []
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdmtbPRODUTO_COMPOSICAOTOTAL_CUSTO: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Total Custo'
      FieldName = 'TOTAL_CUSTO'
      Origin = 'TOTAL_CUSTO'
      ProviderFlags = []
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 10
    end
    object fdmtbPRODUTO_COMPOSICAOTOTAL_VENDA: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Total Venda'
      FieldName = 'TOTAL_VENDA'
      Origin = 'TOTAL_VENDA'
      ProviderFlags = []
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 10
    end
    object fdmtbPRODUTO_COMPOSICAOPRDC_TIPO_VALOR: TStringField
      FieldName = 'PRDC_TIPO_VALOR'
      Size = 1
    end
    object fdmtbPRODUTO_COMPOSICAOPRDC_VALOR_SERVICO: TCurrencyField
      FieldName = 'PRDC_VALOR_SERVICO'
    end
    object fdmtbPRODUTO_COMPOSICAOPRDC_TIPO_TP: TStringField
      FieldName = 'PRDC_TIPO_TP'
      Size = 1
    end
    object fdmtbPRODUTO_COMPOSICAOPRDC_TP: TIntegerField
      FieldName = 'PRDC_TP'
    end
    object fdmtbPRODUTO_COMPOSICAOPRDC_FATOR_RENDIMENTO: TCurrencyField
      FieldName = 'PRDC_FATOR_RENDIMENTO'
    end
  end
  object dsPRODUTO_COMPOSICAO: TDataSource
    DataSet = fdmtbPRODUTO_COMPOSICAO
    Left = 120
    Top = 280
  end
end
