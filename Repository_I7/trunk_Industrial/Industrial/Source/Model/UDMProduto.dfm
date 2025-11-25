object DMProduto: TDMProduto
  OldCreateOrder = False
  Height = 738
  Width = 1592
  object fdtrnsProduto: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 96
    Top = 16
  end
  object fdqryLISTA_PRODUTO: TFDQuery
    FilterOptions = [foCaseInsensitive]
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    FetchOptions.AssignedValues = [evMode]
    SQL.Strings = (
      'select distinct'
      '    tb_produto.prd_empresa,'
      '    tb_produto.prd_id,'
      '    tb_produto.prd_referencia,'
      '    tb_produto.prd_status,'
      '    tb_produto.prd_utilizar_grade,'
      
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
      '    tb_produto.prd_un_compra,'
      '    tb_produto.prd_preco_custo,'
      '    tb_produto.prd_custo_prateleira,'
      '    tb_produto.prd_custo_reposicao,'
      '    tb_produto.prd_un_venda,'
      '    tb_produto.prd_lucro,'
      '    tb_produto.prd_preco_venda,'
      '    tb_produto.prd_foto,'
      '    tb_produto.prd_ncm,'
      '    tb_produto.prd_selecionado,'
      '    tb_produto.prd_ligacao,'
      '    tb_produto.prd_fator_volume,'
      '    tb_produto.prd_volume,'
      '    tb_produto.prd_peso_liquido,'
      '    tb_produto.prd_peso_bruto,'
      '    tb_produto.prd_controla_estoque,'
      '    tb_produto.prd_estoque_minimo,'
      '    tb_produto.prd_estoque,'
      '    tb_produto.prd_estoque_nf,'
      '    tb_produto.prd_tipo_produto,'
      '    tb_produto.prd_balanca_tecla,'
      '    tb_produto.prd_balanca_tipo,'
      '    tb_produto.prd_balanca_codigo, '
      '    tb_produto.prd_metragem_cubica, '
      
        '    tb_prod_grupo.pgru_descricao,                               ' +
        '                      '
      '    tb_prod_marca.pmar_descricao, '
      '    tb_produto_tributo.prdt_cest,'
      '    tb_produto_tributo.prdt_icms_origem,'
      '    tb_produto_tributo.prdt_icms_cst,'
      '    tb_produto_tributo.prdt_icms_csosn,'
      '    tb_produto_tributo.prdt_icms_aliq,'
      '    tb_produto_tributo.prdt_grupo_trib,'
      
        '    tb_produto_tributo.prdt_tipo_produto,                       ' +
        '                               '
      '    tb_prod_ligacao.plig_descricao,'
      '    tb_unidade_medida.un_descricao,'
      '    tb_produto_tributo.prdt_pis_cst_sai,'
      '    tb_produto_tributo.prdt_pis_aliq_sai,'
      '    tb_produto_tributo.prdt_pis_nat,'
      '    tb_produto_tributo.prdt_pis_cst_ent,'
      '    tb_produto_tributo.prdt_pis_aliq_ent,'
      '    tb_produto_tributo.prdt_confins_nat,'
      '    tb_produto_tributo.prdt_confins_cst_sai,'
      '    tb_produto_tributo.prdt_confins_aliq_sai,'
      '    tb_produto_tributo.prdt_confins_cst_ent,'
      '    tb_produto_tributo.prdt_confins_aliq_ent,'
      
        '    tb_produto_tributo.prdt_fcp_st_aliq,                        ' +
        '                       '
      '    tb_produto_tributo.prdt_fcp_aliq,    '
      '    tb_produto_tributo.prdt_fcp_st_bc_ret,'
      '    tb_produto_tributo.prdt_fcp_st_valor_ret,'
      '    tb_produto_tributo.prdt_st_bc_ret,'
      '    tb_produto_tributo.prdt_st_valor_ret,'
      '    tb_produto_tributo.prdt_icms_valor_ret,'
      
        '    tb_produto_tributo.prdt_fcp_st_aliq_ret                     ' +
        '                              '
      'from tb_produto'
      
        '   left outer join tb_prod_ligacao on (tb_produto.prd_empresa = ' +
        'tb_prod_ligacao.plig_empresa) and (tb_produto.prd_ligacao = tb_p' +
        'rod_ligacao.plig_id)                                            ' +
        '                  '
      
        '   left outer join tb_prod_grupo on (tb_produto.prd_grupo = tb_p' +
        'rod_grupo.pgru_id) and (tb_produto.prd_empresa = tb_prod_grupo.p' +
        'gru_empresa) '
      
        '   left outer join tb_prod_marca on (tb_produto.prd_marca = tb_p' +
        'rod_marca.pmar_id) and (tb_produto.prd_empresa = tb_prod_marca.p' +
        'mar_empresa) '
      
        '   left outer join tb_produto_tributo on (tb_produto.prd_empresa' +
        ' = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_' +
        'produto_tributo.prdt_produto)'
      
        '   left outer join tb_unidade_medida on (tb_produto.prd_un_venda' +
        ' = tb_unidade_medida.un_sigla)'
      ' where'
      '   ('
      '      (tb_produto.prd_empresa = :prd_empresa)'
      '     and'
      '      (tb_produto.prd_status <> '#39'I'#39')'
      '   )'
      'order by tb_produto.prd_descricao ')
    Left = 88
    Top = 69
    ParamData = <
      item
        Name = 'PRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_PRODUTOPRD_EMPRESA: TIntegerField
      FieldName = 'PRD_EMPRESA'
      Origin = 'PRD_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTOPRD_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PRD_STATUS'
      Origin = 'PRD_STATUS'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTOPRD_COD_BARRAS: TStringField
      DisplayLabel = 'C'#243'digo Barras'
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
    end
    object fdqryLISTA_PRODUTOPRD_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_PRODUTOPRD_GRUPO: TIntegerField
      DisplayLabel = 'Grupo'
      FieldName = 'PRD_GRUPO'
      Origin = 'PRD_GRUPO'
    end
    object fdqryLISTA_PRODUTOPRD_SUBGRUPO: TIntegerField
      DisplayLabel = 'Sub Grupo'
      FieldName = 'PRD_SUBGRUPO'
      Origin = 'PRD_SUBGRUPO'
    end
    object fdqryLISTA_PRODUTOPRD_MARCA: TIntegerField
      DisplayLabel = 'Marca'
      FieldName = 'PRD_MARCA'
      Origin = 'PRD_MARCA'
    end
    object fdqryLISTA_PRODUTOPRD_UN_COMPRA: TStringField
      DisplayLabel = 'UN Compra'
      FieldName = 'PRD_UN_COMPRA'
      Origin = 'PRD_UN_COMPRA'
      Size = 3
    end
    object fdqryLISTA_PRODUTOPRD_PRECO_CUSTO: TBCDField
      DisplayLabel = 'Pre'#231'o Custo'
      FieldName = 'PRD_PRECO_CUSTO'
      Origin = 'PRD_PRECO_CUSTO'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_PRODUTOPRD_UN_VENDA: TStringField
      DisplayLabel = 'UN Venda'
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 3
    end
    object fdqryLISTA_PRODUTOPRD_PRECO_VENDA: TBCDField
      DisplayLabel = 'Pre'#231'o Venda'
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_PRODUTOPRD_FOTO: TStringField
      FieldName = 'PRD_FOTO'
      Origin = 'PRD_FOTO'
      Size = 500
    end
    object fdqryLISTA_PRODUTOPRD_LUCRO: TBCDField
      DisplayLabel = 'Markup(%)'
      FieldName = 'PRD_LUCRO'
      Origin = 'PRD_LUCRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRD_NCM: TStringField
      DisplayLabel = 'NCM'
      FieldName = 'PRD_NCM'
      Origin = 'PRD_NCM'
      Size = 8
    end
    object fdqryLISTA_PRODUTOPRD_LIGACAO: TIntegerField
      DisplayLabel = 'Liga'#231#227'o'
      FieldName = 'PRD_LIGACAO'
      Origin = 'PRD_LIGACAO'
    end
    object fdqryLISTA_PRODUTOPRD_PESO_LIQUIDO: TBCDField
      DisplayLabel = 'Peso liq'
      FieldName = 'PRD_PESO_LIQUIDO'
      Origin = 'PRD_PESO_LIQUIDO'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_PRODUTOPRD_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'PRD_PESO_BRUTO'
      Origin = 'PRD_PESO_BRUTO'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_PRODUTOPRD_CONTROLA_ESTOQUE: TStringField
      DisplayLabel = 'Controla Estoque'
      FieldName = 'PRD_CONTROLA_ESTOQUE'
      Origin = 'PRD_CONTROLA_ESTOQUE'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_ESTOQUE_MINIMO: TIntegerField
      DisplayLabel = 'Estoque M'#237'nimo'
      FieldName = 'PRD_ESTOQUE_MINIMO'
      Origin = 'PRD_ESTOQUE_MINIMO'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
    end
    object fdqryLISTA_PRODUTOPRD_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'PRD_TIPO_PRODUTO'
      Origin = 'PRD_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRDT_ICMS_CST: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cst'
      FieldName = 'PRDT_ICMS_CST'
      Origin = 'PRDT_ICMS_CST'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_ICMS_ALIQ: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Icms Aliq'
      FieldName = 'PRDT_ICMS_ALIQ'
      Origin = 'PRDT_ICMS_ALIQ'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_GRUPO_TRIB: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Grupo Trib.'
      FieldName = 'PRDT_GRUPO_TRIB'
      Origin = 'PRDT_GRUPO_TRIB'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PRODUTOPGRU_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Grupo '
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PRODUTOPMAR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Marca'
      FieldName = 'PMAR_DESCRICAO'
      Origin = 'PMAR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PRODUTOPRDT_FCP_ST_ALIQ: TBCDField
      DisplayLabel = 'FCP ST (%)'
      FieldName = 'PRDT_FCP_ST_ALIQ'
      Origin = 'PRDT_FCP_ST_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_FCP_ALIQ: TBCDField
      DisplayLabel = 'FCP (%)'
      FieldName = 'PRDT_FCP_ALIQ'
      Origin = 'PRDT_FCP_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_CEST: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'CEST'
      FieldName = 'PRDT_CEST'
      Origin = 'PRDT_CEST'
      ProviderFlags = []
      ReadOnly = True
      Size = 7
    end
    object fdqryLISTA_PRODUTOPRDT_TIPO_PRODUTO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo Produto'
      FieldName = 'PRDT_TIPO_PRODUTO'
      Origin = 'PRDT_TIPO_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_PRODUTOPLIG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Liga'#231#227'o'
      FieldName = 'PLIG_DESCRICAO'
      Origin = 'PLIG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PRODUTOPRD_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'PRD_SELECIONADO'
      Origin = 'PRD_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRDT_PIS_CST_SAI: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'PIS CST SAIDA'
      FieldName = 'PRDT_PIS_CST_SAI'
      Origin = 'PRDT_PIS_CST_SAI'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_PIS_ALIQ_SAI: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'PIS ALIQ SA'#205'DA'
      FieldName = 'PRDT_PIS_ALIQ_SAI'
      Origin = 'PRDT_PIS_ALIQ_SAI'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_PIS_CST_ENT: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'PIS CST ENT'
      FieldName = 'PRDT_PIS_CST_ENT'
      Origin = 'PRDT_PIS_CST_ENT'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_PIS_ALIQ_ENT: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'PIS ALIQ ENT'
      FieldName = 'PRDT_PIS_ALIQ_ENT'
      Origin = 'PRDT_PIS_ALIQ_ENT'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_CONFINS_CST_SAI: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'COFINS CST SAIDA'
      FieldName = 'PRDT_CONFINS_CST_SAI'
      Origin = 'PRDT_CONFINS_CST_SAI'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_CONFINS_ALIQ_SAI: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'COFINS ALIQ SAIDA'
      FieldName = 'PRDT_CONFINS_ALIQ_SAI'
      Origin = 'PRDT_CONFINS_ALIQ_SAI'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_CONFINS_CST_ENT: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'COFINS CST ENT'
      FieldName = 'PRDT_CONFINS_CST_ENT'
      Origin = 'PRDT_CONFINS_CST_ENT'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_CONFINS_ALIQ_ENT: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'COFINS ALIQ ENT'
      FieldName = 'PRDT_CONFINS_ALIQ_ENT'
      Origin = 'PRDT_CONFINS_ALIQ_ENT'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_ICMS_CSOSN: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'CSOSN'
      FieldName = 'PRDT_ICMS_CSOSN'
      Origin = 'PRDT_ICMS_CSOSN'
      ProviderFlags = []
      ReadOnly = True
      Size = 4
    end
    object fdqryLISTA_PRODUTOPRD_BALANCA_TECLA: TIntegerField
      DisplayLabel = 'Tecla Balan'#231'a'
      FieldName = 'PRD_BALANCA_TECLA'
      Origin = 'PRD_BALANCA_TECLA'
    end
    object fdqryLISTA_PRODUTOPRD_BALANCA_TIPO: TIntegerField
      DisplayLabel = 'Tipo Balan'#231'a'
      FieldName = 'PRD_BALANCA_TIPO'
      Origin = 'PRD_BALANCA_TIPO'
    end
    object fdqryLISTA_PRODUTOPRD_BALANCA_CODIGO: TIntegerField
      DisplayLabel = 'C'#243'digo Balan'#231'a'
      FieldName = 'PRD_BALANCA_CODIGO'
      Origin = 'PRD_BALANCA_CODIGO'
    end
    object fdqryLISTA_PRODUTOUN_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Un Venda'
      FieldName = 'UN_DESCRICAO'
      Origin = 'UN_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_PRODUTOPRD_METRAGEM_CUBICA: TBCDField
      DisplayLabel = 'Metragem C'#250'bica'
      FieldName = 'PRD_METRAGEM_CUBICA'
      Origin = 'PRD_METRAGEM_CUBICA'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PRODUTOPRD_REFERENCIA: TStringField
      DisplayLabel = 'Refer'#234'ncia'
      FieldName = 'PRD_REFERENCIA'
      Origin = 'PRD_REFERENCIA'
    end
    object fdqryLISTA_PRODUTOPRDT_PIS_NAT: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'PIS NAT'
      FieldName = 'PRDT_PIS_NAT'
      Origin = 'PRDT_PIS_NAT'
      ProviderFlags = []
      ReadOnly = True
      Size = 3
    end
    object fdqryLISTA_PRODUTOPRDT_CONFINS_NAT: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'COFINS NAT'
      FieldName = 'PRDT_CONFINS_NAT'
      Origin = 'PRDT_CONFINS_NAT'
      ProviderFlags = []
      ReadOnly = True
      Size = 3
    end
    object fdqryLISTA_PRODUTOPRD_ESTOQUE: TBCDField
      DisplayLabel = 'Estoque Dep'#243'sito'
      FieldName = 'PRD_ESTOQUE'
      Origin = 'PRD_ESTOQUE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PRODUTOPRD_ESTOQUE_NF: TBCDField
      DisplayLabel = 'Estoque Loja'
      FieldName = 'PRD_ESTOQUE_NF'
      Origin = 'PRD_ESTOQUE_NF'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PRODUTOPRDT_ICMS_ORIGEM: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Origem'
      FieldName = 'PRDT_ICMS_ORIGEM'
      Origin = 'PRDT_ICMS_ORIGEM'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_FATOR_VOLUME: TStringField
      DisplayLabel = 'Fator Volume'
      FieldName = 'PRD_FATOR_VOLUME'
      Origin = 'PRD_FATOR_VOLUME'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_VOLUME: TIntegerField
      DisplayLabel = 'Volume'
      FieldName = 'PRD_VOLUME'
      Origin = 'PRD_VOLUME'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_PRODUTOPRD_CUSTO_PRATELEIRA: TBCDField
      DisplayLabel = 'Custo Prateleira'
      FieldName = 'PRD_CUSTO_PRATELEIRA'
      Origin = 'PRD_CUSTO_PRATELEIRA'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_PRODUTOPRD_CUSTO_REPOSICAO: TBCDField
      DisplayLabel = 'Custo Reposi'#231#227'o'
      FieldName = 'PRD_CUSTO_REPOSICAO'
      Origin = 'PRD_CUSTO_REPOSICAO'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_PRODUTOPRDT_FCP_ST_BC_RET: TBCDField
      DisplayLabel = 'Base FCP ST Retido'
      FieldName = 'PRDT_FCP_ST_BC_RET'
      Origin = 'PRDT_FCP_ST_BC_RET'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_FCP_ST_VALOR_RET: TBCDField
      DisplayLabel = 'Valor FCP ST Retido'
      FieldName = 'PRDT_FCP_ST_VALOR_RET'
      Origin = 'PRDT_FCP_ST_VALOR_RET'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_ST_BC_RET: TBCDField
      DisplayLabel = 'Base ST Retido'
      FieldName = 'PRDT_ST_BC_RET'
      Origin = 'PRDT_ST_BC_RET'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_ST_VALOR_RET: TBCDField
      DisplayLabel = 'Valor ST Retido'
      FieldName = 'PRDT_ST_VALOR_RET'
      Origin = 'PRDT_ST_VALOR_RET'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_ICMS_VALOR_RET: TBCDField
      DisplayLabel = 'Valor ICMS Substituto'
      FieldName = 'PRDT_ICMS_VALOR_RET'
      Origin = 'PRDT_ICMS_VALOR_RET'
      DisplayFormat = ',0.00'
      EditFormat = 'v'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_FCP_ST_ALIQ_RET: TBCDField
      DisplayLabel = 'Al'#237'quota FCP ST Retido'
      FieldName = 'PRDT_FCP_ST_ALIQ_RET'
      Origin = 'PRDT_FCP_ST_ALIQ_RET'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRD_UTILIZAR_GRADE: TStringField
      DisplayLabel = 'Utilizar Grade'
      FieldName = 'PRD_UTILIZAR_GRADE'
      Origin = 'PRD_UTILIZAR_GRADE'
      Size = 1
    end
  end
  object fdqryTB_PRODUTO: TFDQuery
    OnCalcFields = fdqryTB_PRODUTOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select '
      '    tb_produto.prd_empresa,'
      '    tb_produto.prd_id,'
      '    tb_produto.prd_dt_cadastro,'
      '    tb_produto.prd_status,'
      '    tb_produto.prd_cod_barras,'
      '    tb_produto.prd_cod_atacado,'
      '    tb_produto.prd_cod_filial,'
      '    tb_produto.prd_cod_barras_caixa,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_fracionado,'
      '    tb_produto.prd_grupo,'
      '    tb_produto.prd_subgrupo,'
      '    tb_produto.prd_marca,'
      '    tb_produto.prd_un_compra,'
      '    tb_produto.prd_preco_custo_liq,'
      '    tb_produto.prd_preco_custo,'
      '    tb_produto.prd_custo_prateleira,'
      '    tb_produto.prd_custo_reposicao,'
      
        '    (coalesce(tb_produto.prd_preco_custo, 0) * coalesce(tb_produ' +
        'to.prd_caixa_master, 1)) as prd_custo_cx_master,'
      '    tb_produto.prd_preco_custo_armol,'
      '    tb_produto.prd_un_venda,'
      '    tb_produto.prd_lucro,'
      '    tb_produto.prd_preco_venda,'
      '    tb_produto.prd_foto,'
      '    tb_produto.prd_ncm,'
      '    tb_produto.prd_ligacao,'
      '    tb_produto.prd_fator_volume,'
      '    tb_produto.prd_volume, '
      '    tb_produto.prd_peso_liquido,'
      '    tb_produto.prd_peso_bruto,'
      '    tb_produto.prd_metragem_cubica,'
      '    tb_produto.prd_controla_estoque,'
      '    tb_produto.prd_estoque_minimo,'
      '    tb_produto.prd_estoque_minimo_nf,'
      '    tb_produto.prd_tipo_produto,'
      '    tb_produto.prd_comissao_perc,'
      '    tb_produto.prd_calcula_comissao,'
      '    tb_produto.prd_local,'
      '    tb_produto.prd_editado,'
      '    tb_produto.prd_aplica_desconto,'
      '    tb_produto.prd_caixa_master,'
      '    tb_produto.prd_qtde_armol,'
      '    tb_produto.prd_qtde_caixa,'
      '    tb_produto.prd_exportar,'
      '    tb_produto.prd_utilizar_grade,'
      '    tb_produto.prd_referencia,'
      '    tb_produto.prd_observacao,'
      '    tb_produto.prd_dt_ini_prom,'
      '    tb_produto.prd_dt_fim_prom,'
      '    tb_produto.prd_valor_prom,'
      '    tb_produto.prd_balanca_tecla,'
      '    tb_produto.prd_balanca_validade,'
      '    tb_produto.prd_balanca_tipo,    '
      '    tb_produto.prd_balanca_codigo,  '
      '    tb_produto.prd_estoque,  '
      '    tb_produto.prd_estoque_nf,'
      '    tb_produto.prd_qtde_etiq_sofa,'
      '    tb_produto.prd_qtde_etiq_sofa_marcacao,'
      '    tb_produto.prd_plano_contas,'
      
        '    (select coalesce (custo_medio, 0) from sp_produto_custo_medi' +
        'o (tb_produto.prd_empresa, tb_produto.prd_id, current_date) ) as' +
        ' custo_medio,'
      
        '    (select coalesce (custo_medio, 0) from sp_produto_custo_medi' +
        'o_nf (tb_produto.prd_empresa, tb_produto.prd_id, current_date) )' +
        ' as custo_medio_nf, '
      
        '    (select coalesce (estoque_reservado, 0) from sp_produto_esto' +
        'que_reservado (tb_produto.prd_empresa, tb_produto.prd_id, curren' +
        't_date)) as estoque_reservado, '
      
        '    (select coalesce (produto_estoque, 0) from sp_produto_estoqu' +
        'e (tb_produto.prd_empresa, tb_produto.prd_id, current_date, 0) )' +
        ' as estoque_produto,'
      
        '    (select coalesce (produto_estoque, 0) from sp_produto_estoqu' +
        'e_nf (tb_produto.prd_empresa, tb_produto.prd_id, current_date) )' +
        ' as estoque_produto_nf'
      'from tb_produto'
      'where '
      '   ('
      '      (tb_produto.prd_empresa = :prd_empresa)'
      '   and '
      '      (tb_produto.prd_id = :prd_id)'
      '   )'
      '   order by tb_produto.prd_descricao')
    Left = 243
    Top = 69
    ParamData = <
      item
        Name = 'PRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRD_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_PRODUTOPRD_EMPRESA: TIntegerField
      FieldName = 'PRD_EMPRESA'
      Origin = 'PRD_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTOPRD_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTOPRD_COD_BARRAS: TStringField
      DisplayLabel = 'C'#243'digo de Barras'
      DisplayWidth = 14
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
    end
    object fdqryTB_PRODUTOPRD_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryTB_PRODUTOPRD_GRUPO: TIntegerField
      DisplayLabel = 'Grupo'
      FieldName = 'PRD_GRUPO'
      Origin = 'PRD_GRUPO'
    end
    object fdqryTB_PRODUTOPRD_SUBGRUPO: TIntegerField
      DisplayLabel = 'Sub Grupo'
      FieldName = 'PRD_SUBGRUPO'
      Origin = 'PRD_SUBGRUPO'
    end
    object fdqryTB_PRODUTOPRD_MARCA: TIntegerField
      DisplayLabel = 'Marca'
      FieldName = 'PRD_MARCA'
      Origin = 'PRD_MARCA'
    end
    object fdqryTB_PRODUTOPRD_UN_COMPRA: TStringField
      DisplayLabel = 'Unidade Compra'
      FieldName = 'PRD_UN_COMPRA'
      Origin = 'PRD_UN_COMPRA'
      Size = 3
    end
    object fdqryTB_PRODUTOPRD_PRECO_CUSTO: TBCDField
      DisplayLabel = 'Pre'#231'o Custo'
      FieldName = 'PRD_PRECO_CUSTO'
      Origin = 'PRD_PRECO_CUSTO'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryTB_PRODUTOPRD_UN_VENDA: TStringField
      DisplayLabel = 'Unidade de Venda'
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 3
    end
    object fdqryTB_PRODUTOPRD_PRECO_VENDA: TBCDField
      DisplayLabel = 'Pre'#231'o de Venda'
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryTB_PRODUTOPRD_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PRD_STATUS'
      Origin = 'PRD_STATUS'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_FOTO: TStringField
      DisplayLabel = 'Foto'
      FieldName = 'PRD_FOTO'
      Origin = 'PRD_FOTO'
      Size = 500
    end
    object fdqryTB_PRODUTOPRD_NCM: TStringField
      DisplayLabel = 'NCM'
      FieldName = 'PRD_NCM'
      Origin = 'PRD_NCM'
      Size = 8
    end
    object fdqryTB_PRODUTOPRD_LIGACAO: TIntegerField
      DisplayLabel = 'Liga'#231#227'o'
      FieldName = 'PRD_LIGACAO'
      Origin = 'PRD_LIGACAO'
    end
    object fdqryTB_PRODUTOPRD_PESO_LIQUIDO: TBCDField
      DisplayLabel = 'Peso L'#237'quido'
      FieldName = 'PRD_PESO_LIQUIDO'
      Origin = 'PRD_PESO_LIQUIDO'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
      Size = 3
    end
    object fdqryTB_PRODUTOPRD_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'PRD_PESO_BRUTO'
      Origin = 'PRD_PESO_BRUTO'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
      Size = 3
    end
    object fdqryTB_PRODUTOPRD_CONTROLA_ESTOQUE: TStringField
      DisplayLabel = 'Controla Estoque'
      FieldName = 'PRD_CONTROLA_ESTOQUE'
      Origin = 'PRD_CONTROLA_ESTOQUE'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_ESTOQUE_MINIMO: TIntegerField
      DisplayLabel = 'Estoque M'#237'nimo'
      FieldName = 'PRD_ESTOQUE_MINIMO'
      Origin = 'PRD_ESTOQUE_MINIMO'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
    end
    object fdqryTB_PRODUTOPRD_LUCRO: TBCDField
      DisplayLabel = 'Lucro (%)'
      FieldName = 'PRD_LUCRO'
      Origin = 'PRD_LUCRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTOPRD_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'PRD_TIPO_PRODUTO'
      Origin = 'PRD_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryTB_PRODUTOESTOQUE_PRODUTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Estoque Produto'
      FieldName = 'ESTOQUE_PRODUTO'
      Origin = 'ESTOQUE_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryTB_PRODUTOPRD_COMISSAO_PERC: TBCDField
      FieldName = 'PRD_COMISSAO_PERC'
      Origin = 'PRD_COMISSAO_PERC'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTOPRD_CALCULA_COMISSAO: TStringField
      DisplayLabel = 'Calcula Comiss'#227'o'
      FieldName = 'PRD_CALCULA_COMISSAO'
      Origin = 'PRD_CALCULA_COMISSAO'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_LOCAL: TStringField
      DisplayLabel = 'Local'
      FieldName = 'PRD_LOCAL'
      Origin = 'PRD_LOCAL'
      Size = 10
    end
    object fdqryTB_PRODUTOPRD_EDITADO: TStringField
      DisplayLabel = 'Editado'
      FieldName = 'PRD_EDITADO'
      Origin = 'PRD_EDITADO'
      Visible = False
      Size = 1
    end
    object fdqryTB_PRODUTOESTOQUE_PRODUTO_NF: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Estoque Loja'
      FieldName = 'ESTOQUE_PRODUTO_NF'
      Origin = 'ESTOQUE_PRODUTO_NF'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryTB_PRODUTOPRD_DT_CADASTRO: TDateField
      DisplayLabel = 'Data Cadastro'
      FieldName = 'PRD_DT_CADASTRO'
      Origin = 'PRD_DT_CADASTRO'
    end
    object fdqryTB_PRODUTOPRD_ESTOQUE_MINIMO_NF: TBCDField
      DisplayLabel = 'Estoque M'#237'nimo Loja'
      FieldName = 'PRD_ESTOQUE_MINIMO_NF'
      Origin = 'PRD_ESTOQUE_MINIMO_NF'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTOPRD_APLICA_DESCONTO: TStringField
      DisplayLabel = 'Aplica Desconto'
      FieldName = 'PRD_APLICA_DESCONTO'
      Origin = 'PRD_APLICA_DESCONTO'
      Size = 10
    end
    object fdqryTB_PRODUTOPRD_CAIXA_MASTER: TBCDField
      DisplayLabel = 'Cx. Master'
      FieldName = 'PRD_CAIXA_MASTER'
      Origin = 'PRD_CAIXA_MASTER'
      DisplayFormat = ',0'
      EditFormat = ',0'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTOPRD_QTDE_CAIXA: TBCDField
      DisplayLabel = 'Qtde Caixa'
      FieldName = 'PRD_QTDE_CAIXA'
      Origin = 'PRD_QTDE_CAIXA'
      DisplayFormat = ',0'
      EditFormat = ',0'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTOPRD_EXPORTAR: TStringField
      DisplayLabel = 'Exportar'
      FieldName = 'PRD_EXPORTAR'
      Origin = 'PRD_EXPORTAR'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_REFERENCIA: TStringField
      DisplayLabel = 'Referencia'
      FieldName = 'PRD_REFERENCIA'
      Origin = 'PRD_REFERENCIA'
    end
    object fdqryTB_PRODUTOPRD_OBSERVACAO: TBlobField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'PRD_OBSERVACAO'
      Origin = 'PRD_OBSERVACAO'
    end
    object fdqryTB_PRODUTOPRD_CUSTO_CX_MASTER: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Custo Cx. Master'
      FieldName = 'PRD_CUSTO_CX_MASTER'
      Origin = 'PRD_CUSTO_CX_MASTER'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTOPRD_METRAGEM_CUBICA: TBCDField
      DisplayLabel = 'Metragem C'#250'bica'
      FieldName = 'PRD_METRAGEM_CUBICA'
      Origin = 'PRD_METRAGEM_CUBICA'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_PRODUTOPRD_DT_INI_PROM: TDateField
      DisplayLabel = 'Data Inicio Promo'#231#227'o'
      FieldName = 'PRD_DT_INI_PROM'
      Origin = 'PRD_DT_INI_PROM'
    end
    object fdqryTB_PRODUTOPRD_DT_FIM_PROM: TDateField
      DisplayLabel = 'Data Fim Promo'#231#227'o'
      FieldName = 'PRD_DT_FIM_PROM'
      Origin = 'PRD_DT_FIM_PROM'
    end
    object fdqryTB_PRODUTOPRD_VALOR_PROM: TBCDField
      DisplayLabel = 'Valor Promo'#231#227'o'
      FieldName = 'PRD_VALOR_PROM'
      Origin = 'PRD_VALOR_PROM'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_PRODUTOPRD_BALANCA_TECLA: TIntegerField
      DisplayLabel = 'Balan'#231'a tecla'
      FieldName = 'PRD_BALANCA_TECLA'
      Origin = 'PRD_BALANCA_TECLA'
    end
    object fdqryTB_PRODUTOPRD_BALANCA_VALIDADE: TIntegerField
      DisplayLabel = 'Balan'#231'a Validade'
      FieldName = 'PRD_BALANCA_VALIDADE'
      Origin = 'PRD_BALANCA_VALIDADE'
    end
    object fdqryTB_PRODUTOPRD_BALANCA_TIPO: TIntegerField
      DisplayLabel = 'Balan'#231'a Tipo'
      FieldName = 'PRD_BALANCA_TIPO'
      Origin = 'PRD_BALANCA_TIPO'
    end
    object fdqryTB_PRODUTOPRD_FRACIONADO: TStringField
      FieldName = 'PRD_FRACIONADO'
      Origin = 'PRD_FRACIONADO'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_BALANCA_CODIGO: TIntegerField
      DisplayLabel = 'C'#243'digo Balan'#231'a'
      FieldName = 'PRD_BALANCA_CODIGO'
      Origin = 'PRD_BALANCA_CODIGO'
    end
    object fdqryTB_PRODUTOPRD_COD_ATACADO: TStringField
      FieldName = 'PRD_COD_ATACADO'
      Origin = 'PRD_COD_ATACADO'
    end
    object fdqryTB_PRODUTOPRD_COD_FILIAL: TStringField
      FieldName = 'PRD_COD_FILIAL'
      Origin = 'PRD_COD_FILIAL'
    end
    object fdqryTB_PRODUTOPRD_COD_BARRAS_CAIXA: TStringField
      FieldName = 'PRD_COD_BARRAS_CAIXA'
      Origin = 'PRD_COD_BARRAS_CAIXA'
    end
    object fdqryTB_PRODUTOPRD_PRECO_CUSTO_ARMOL: TBCDField
      FieldName = 'PRD_PRECO_CUSTO_ARMOL'
      Origin = 'PRD_PRECO_CUSTO_ARMOL'
      Precision = 18
    end
    object fdqryTB_PRODUTOPRD_QTDE_ARMOL: TBCDField
      FieldName = 'PRD_QTDE_ARMOL'
      Origin = 'PRD_QTDE_ARMOL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTOESTOQUE_RESERVADO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Estoque Reservado'
      FieldName = 'ESTOQUE_RESERVADO'
      Origin = 'ESTOQUE_RESERVADO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryTB_PRODUTOPRD_PRECO_CUSTO_LIQ: TBCDField
      DisplayLabel = 'Custo L'#237'quido'
      FieldName = 'PRD_PRECO_CUSTO_LIQ'
      Origin = 'PRD_PRECO_CUSTO_LIQ'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryTB_PRODUTOCUSTO_MEDIO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Custo M'#233'dio'
      FieldName = 'CUSTO_MEDIO'
      Origin = 'CUSTO_MEDIO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryTB_PRODUTOFC_VALOR_ESTOQUE: TCurrencyField
      DisplayLabel = 'Valor Estoque'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_ESTOQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_PRODUTOCUSTO_MEDIO_NF: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Custo M'#233'dio NF'
      FieldName = 'CUSTO_MEDIO_NF'
      Origin = 'CUSTO_MEDIO_NF'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryTB_PRODUTOFC_VALOR_ESTOQUE_NF: TCurrencyField
      DisplayLabel = 'Valor Estoque NF'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_ESTOQUE_NF'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_PRODUTOPRD_ESTOQUE: TBCDField
      DisplayLabel = 'Estoque'
      FieldName = 'PRD_ESTOQUE'
      Origin = 'PRD_ESTOQUE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_PRODUTOPRD_ESTOQUE_NF: TBCDField
      DisplayLabel = 'Estoque Loja'
      FieldName = 'PRD_ESTOQUE_NF'
      Origin = 'PRD_ESTOQUE_NF'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_PRODUTOPRD_FATOR_VOLUME: TStringField
      DisplayLabel = 'Fator Volume'
      FieldName = 'PRD_FATOR_VOLUME'
      Origin = 'PRD_FATOR_VOLUME'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_VOLUME: TIntegerField
      DisplayLabel = 'Volume'
      FieldName = 'PRD_VOLUME'
      Origin = 'PRD_VOLUME'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_PRODUTOPRD_CUSTO_PRATELEIRA: TBCDField
      DisplayLabel = 'Custo Prateleira'
      FieldName = 'PRD_CUSTO_PRATELEIRA'
      Origin = 'PRD_CUSTO_PRATELEIRA'
      DisplayFormat = ',0.00##'#13#10
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryTB_PRODUTOPRD_CUSTO_REPOSICAO: TBCDField
      DisplayLabel = 'Custo Reposi'#231#227'o'
      FieldName = 'PRD_CUSTO_REPOSICAO'
      Origin = 'PRD_CUSTO_REPOSICAO'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryTB_PRODUTOPRD_PLANO_CONTAS: TIntegerField
      DisplayLabel = 'Plano Contas'
      FieldName = 'PRD_PLANO_CONTAS'
      Origin = 'PRD_PLANO_CONTAS'
    end
    object fdqryTB_PRODUTOPRD_UTILIZAR_GRADE: TStringField
      DisplayLabel = 'Utilizar Grade'
      FieldName = 'PRD_UTILIZAR_GRADE'
      Origin = 'PRD_UTILIZAR_GRADE'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_QTDE_ETIQ_SOFA: TIntegerField
      FieldName = 'PRD_QTDE_ETIQ_SOFA'
      Origin = 'PRD_QTDE_ETIQ_SOFA'
    end
    object fdqryTB_PRODUTOPRD_QTDE_ETIQ_SOFA_MARCACAO: TIntegerField
      FieldName = 'PRD_QTDE_ETIQ_SOFA_MARCACAO'
      Origin = 'PRD_QTDE_ETIQ_SOFA_MARCACAO'
    end
  end
  object fdqryLISTA_PRODUTO_MOV: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    FetchOptions.AssignedValues = [evRowsetSize]
    FetchOptions.RowsetSize = 30
    SQL.Strings = (
      'select '
      '    tb_produto_movimento.prdm_empresa,'
      '    tb_produto_movimento.prdm_produto,'
      '    tb_produto_movimento.prdm_sequencia,'
      '    tb_produto_movimento.prdm_tipo,'
      '    tb_produto_movimento.prdm_dt_movimento,'
      '    tb_produto_movimento.prdm_quantidade,'
      '    tb_produto_movimento.prdm_origem_numero,'
      '    tb_produto_movimento.prdm_origem_movimento,'
      '    tb_produto_movimento.prdm_dt_lancamento,'
      '    tb_produto_movimento.prdm_custo_un,'
      '    tb_produto_movimento.prdm_custo,'
      '    tb_produto_movimento.prdm_fornecedor,'
      '    tb_produto_movimento.prdm_lote,'
      '    tb_produto_movimento.prdm_usuario,'
      '    tb_produto_movimento.prdm_grade,'
      '    tb_produto_movimento.prdm_historico,'
      
        '    (select coalesce (produto_estoque, 0) from sp_produto_grade_' +
        'estoque_mov (tb_produto_movimento.prdm_empresa, tb_produto_movim' +
        'ento.prdm_produto, tb_produto_movimento.prdm_grade, tb_produto_m' +
        'ovimento.prdm_dt_movimento, tb_produto_movimento.prdm_sequencia)' +
        ' ) as estoque_grade_atual,'
      
        '    (select coalesce (produto_estoque, 0) from sp_produto_estoqu' +
        'e_mov (tb_produto_movimento.prdm_empresa, tb_produto_movimento.p' +
        'rdm_produto, tb_produto_movimento.prdm_dt_movimento, tb_produto_' +
        'movimento.prdm_sequencia) ) as estoque_atual,'
      '    tb_usuario.usu_nome,'
      '    tb_grade.gra_descricao'
      'from tb_produto_movimento'
      
        '   left outer join tb_usuario on (tb_produto_movimento.prdm_usua' +
        'rio = tb_usuario.usu_id)'
      
        '   left outer join tb_grade on (tb_produto_movimento.prdm_empres' +
        'a = tb_grade.gra_empresa) and (tb_produto_movimento.prdm_grade =' +
        ' tb_grade.gra_id)'
      'where '
      '   ('
      '      (tb_produto_movimento.prdm_empresa = :prdm_empresa)'
      '   and '
      '      (tb_produto_movimento.prdm_produto = :prdm_produto)'
      '   and'
      
        '      (tb_produto_movimento.prdm_dt_movimento between :dt_inicia' +
        'l and :dt_final)'
      '   )'
      
        'order by tb_produto_movimento.prdm_dt_movimento desc, tb_produto' +
        '_movimento.prdm_sequencia desc')
    Left = 751
    Top = 69
    ParamData = <
      item
        Name = 'PRDM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRDM_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DT_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DT_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_PRODUTO_MOVPRDM_EMPRESA: TIntegerField
      FieldName = 'PRDM_EMPRESA'
      Origin = 'PRDM_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_MOVPRDM_PRODUTO: TIntegerField
      FieldName = 'PRDM_PRODUTO'
      Origin = 'PRDM_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_MOVPRDM_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'PRDM_SEQUENCIA'
      Origin = 'PRDM_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_MOVPRDM_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'PRDM_TIPO'
      Origin = 'PRDM_TIPO'
      Size = 3
    end
    object fdqryLISTA_PRODUTO_MOVPRDM_DT_MOVIMENTO: TDateField
      DisplayLabel = 'Dt. Movimento'
      FieldName = 'PRDM_DT_MOVIMENTO'
      Origin = 'PRDM_DT_MOVIMENTO'
    end
    object fdqryLISTA_PRODUTO_MOVPRDM_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'PRDM_QUANTIDADE'
      Origin = 'PRDM_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_MOVPRDM_ORIGEM_NUMERO: TIntegerField
      DisplayLabel = 'C'#243'd. Origem'
      FieldName = 'PRDM_ORIGEM_NUMERO'
      Origin = 'PRDM_ORIGEM_NUMERO'
    end
    object fdqryLISTA_PRODUTO_MOVPRDM_ORIGEM_MOVIMENTO: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'PRDM_ORIGEM_MOVIMENTO'
      Origin = 'PRDM_ORIGEM_MOVIMENTO'
      Size = 10
    end
    object fdqryLISTA_PRODUTO_MOVPRDM_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data Hora Lan'#231'amento'
      FieldName = 'PRDM_DT_LANCAMENTO'
      Origin = 'PRDM_DT_LANCAMENTO'
    end
    object fdqryLISTA_PRODUTO_MOVPRDM_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'PRDM_USUARIO'
      Origin = 'PRDM_USUARIO'
    end
    object fdqryLISTA_PRODUTO_MOVUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_PRODUTO_MOVPRDM_HISTORICO: TStringField
      DisplayLabel = 'Hist'#243'rico'
      FieldName = 'PRDM_HISTORICO'
      Origin = 'PRDM_HISTORICO'
      Size = 100
    end
    object fdqryLISTA_PRODUTO_MOVESTOQUE_ATUAL: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Estoque Geral'
      FieldName = 'ESTOQUE_ATUAL'
      Origin = 'ESTOQUE_ATUAL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_MOVPRDM_CUSTO_UN: TBCDField
      DisplayLabel = 'Custo Unit'#225'rio'
      FieldName = 'PRDM_CUSTO_UN'
      Origin = 'PRDM_CUSTO_UN'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_MOVPRDM_CUSTO: TBCDField
      DisplayLabel = 'Custo Total'
      FieldName = 'PRDM_CUSTO'
      Origin = 'PRDM_CUSTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_MOVPRDM_GRADE: TIntegerField
      DisplayLabel = 'Grade'
      FieldName = 'PRDM_GRADE'
      Origin = 'PRDM_GRADE'
    end
    object fdqryLISTA_PRODUTO_MOVESTOQUE_GRADE_ATUAL: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Estoque Grade'
      FieldName = 'ESTOQUE_GRADE_ATUAL'
      Origin = 'ESTOQUE_GRADE_ATUAL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_MOVGRA_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Grade'
      FieldName = 'GRA_DESCRICAO'
      Origin = 'GRA_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_PRODUTO_MOVPRDM_FORNECEDOR: TIntegerField
      FieldName = 'PRDM_FORNECEDOR'
      Origin = 'PRDM_FORNECEDOR'
    end
    object fdqryLISTA_PRODUTO_MOVPRDM_LOTE: TStringField
      FieldName = 'PRDM_LOTE'
      Origin = 'PRDM_LOTE'
    end
  end
  object dsLISTA_PRODUTO: TDataSource
    DataSet = fdqryLISTA_PRODUTO
    Left = 88
    Top = 118
  end
  object dsTB_PRODUTO: TDataSource
    DataSet = fdqryTB_PRODUTO
    Left = 243
    Top = 118
  end
  object dsLISTA_PRODUTO_MOV: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PRODUTO_MOV
    Left = 751
    Top = 118
  end
  object fdqryPESQUISA_PRODUTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    FetchOptions.AssignedValues = [evMode, evRecsMax, evRecordCountMode, evCursorKind]
    SQL.Strings = (
      'select  '
      '    tb_produto.prd_empresa,'
      '    tb_produto.prd_id,'
      '    tb_produto.prd_referencia,'
      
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
      '    tb_produto.prd_un_compra,'
      '    tb_produto.prd_preco_custo,'
      '    tb_produto.prd_un_venda,'
      '    tb_produto.prd_preco_venda,'
      '    case tb_produto.prd_tipo_produto when '#39'N'#39' then '#39'NORMAL'#39
      '                                     when '#39'V'#39' then '#39'VE'#205'CULO'#39
      '                                     when '#39'S'#39' then '#39'SERVI'#199'O'#39
      '                                     when '#39'G'#39' then '#39'GRADE'#39
      
        '                                     when '#39'M'#39' then '#39'MATERIA PRIM' +
        'A'#39
      '                                     when '#39'B'#39' then '#39'BALAN'#199'A'#39
      
        '                                     when '#39'P'#39' then '#39'PROD. ACABAD' +
        'O'#39
      
        '                                     when '#39'U'#39' then '#39'USO E CONSUM' +
        'O'#39
      '                                     end as prd_tipo_produto,'
      '   '
      '    tb_produto.prd_status'
      'from tb_produto'
      'where'
      '  (tb_produto.prd_empresa = :prd_empresa)'
      ' and '
      '  (tb_produto.prd_status <> '#39'I'#39')  '
      'order by tb_produto.prd_descricao')
    Left = 1111
    Top = 69
    ParamData = <
      item
        Name = 'PRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_PRODUTOPRD_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      DisplayWidth = 10
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_PRODUTOPRD_REFERENCIA: TStringField
      DisplayLabel = 'Refer'#234'ncia'
      FieldName = 'PRD_REFERENCIA'
      Origin = 'PRD_REFERENCIA'
    end
    object fdqryPESQUISA_PRODUTOPRD_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      DisplayWidth = 70
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryPESQUISA_PRODUTOPRD_TIPO_PRODUTO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo Produto'
      DisplayWidth = 15
      FieldName = 'PRD_TIPO_PRODUTO'
      Origin = 'PRD_TIPO_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 7
    end
    object fdqryPESQUISA_PRODUTOPRD_COD_BARRAS: TStringField
      DisplayLabel = 'C'#243'digo Barras'
      DisplayWidth = 18
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
    end
    object fdqryPESQUISA_PRODUTOPRD_UN_VENDA: TStringField
      DisplayLabel = 'UN '
      DisplayWidth = 4
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 3
    end
  end
  object dsPESQUISA_PRODUTO: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_PRODUTO
    Left = 1111
    Top = 118
  end
  object fdqryTB_PRODUTO_TRIBUTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select '
      '    tb_produto_tributo.*'
      'from tb_produto_tributo'
      'where '
      '   ('
      '      (tb_produto_tributo.prdt_empresa = :prdt_empresa)'
      '   and '
      '      (tb_produto_tributo.prdt_produto = :prdt_produto)'
      '   )')
    Left = 383
    Top = 69
    ParamData = <
      item
        Name = 'PRDT_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRDT_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_PRODUTO_TRIBUTOPRDT_EMPRESA: TIntegerField
      FieldName = 'PRDT_EMPRESA'
      Origin = 'PRDT_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_PRODUTO: TIntegerField
      FieldName = 'PRDT_PRODUTO'
      Origin = 'PRDT_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'PRDT_TIPO_PRODUTO'
      Origin = 'PRDT_TIPO_PRODUTO'
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CST: TStringField
      DisplayLabel = 'ICMS CST'
      FieldName = 'PRDT_ICMS_CST'
      Origin = 'PRDT_ICMS_CST'
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ALIQ: TBCDField
      DisplayLabel = 'ICMS Al'#237'quota'
      FieldName = 'PRDT_ICMS_ALIQ'
      Origin = 'PRDT_ICMS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_CST: TStringField
      DisplayLabel = 'IPI CST'
      FieldName = 'PRDT_IPI_CST'
      Origin = 'PRDT_IPI_CST'
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_ALIQ: TBCDField
      DisplayLabel = 'IPI Al'#237'quota'
      FieldName = 'PRDT_IPI_ALIQ'
      Origin = 'PRDT_IPI_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_CST_SAI: TStringField
      DisplayLabel = 'PIS CST Sa'#237'da'
      FieldName = 'PRDT_PIS_CST_SAI'
      Origin = 'PRDT_PIS_CST_SAI'
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_NAT: TStringField
      DisplayLabel = 'Nat. PIS'
      FieldName = 'PRDT_PIS_NAT'
      Origin = 'PRDT_PIS_NAT'
      Size = 3
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_ALIQ_SAI: TBCDField
      DisplayLabel = 'PIS Al'#237'quota Sa'#237'da'
      FieldName = 'PRDT_PIS_ALIQ_SAI'
      Origin = 'PRDT_PIS_ALIQ_SAI'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_CST_ENT: TStringField
      DisplayLabel = 'PIS CST Entrada'
      FieldName = 'PRDT_PIS_CST_ENT'
      Origin = 'PRDT_PIS_CST_ENT'
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_ALIQ_ENT: TBCDField
      DisplayLabel = 'PIS Al'#237'quota Entrada'
      FieldName = 'PRDT_PIS_ALIQ_ENT'
      Origin = 'PRDT_PIS_ALIQ_ENT'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_CONFINS_CST_SAI: TStringField
      DisplayLabel = 'COFINS CST Sa'#237'da'
      FieldName = 'PRDT_CONFINS_CST_SAI'
      Origin = 'PRDT_CONFINS_CST_SAI'
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_CONFINS_NAT: TStringField
      DisplayLabel = 'Nat. COFINS'
      FieldName = 'PRDT_CONFINS_NAT'
      Origin = 'PRDT_CONFINS_NAT'
      Size = 3
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_CONFINS_ALIQ_SAI: TBCDField
      DisplayLabel = 'COFINS Al'#237'quota Sa'#237'da'
      FieldName = 'PRDT_CONFINS_ALIQ_SAI'
      Origin = 'PRDT_CONFINS_ALIQ_SAI'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_CONFINS_CST_ENT: TStringField
      DisplayLabel = 'COFINS CST Entrada'
      FieldName = 'PRDT_CONFINS_CST_ENT'
      Origin = 'PRDT_CONFINS_CST_ENT'
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_CONFINS_ALIQ_ENT: TBCDField
      DisplayLabel = 'COFINS Al'#237'quota Entrada'
      FieldName = 'PRDT_CONFINS_ALIQ_ENT'
      Origin = 'PRDT_CONFINS_ALIQ_ENT'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'PRDT_ICMS_ORIGEM'
      Origin = 'PRDT_ICMS_ORIGEM'
      Size = 1
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN: TStringField
      DisplayLabel = 'CSOSN'
      FieldName = 'PRDT_ICMS_CSOSN'
      Origin = 'PRDT_ICMS_CSOSN'
      Size = 4
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ALIQ_CRED: TBCDField
      DisplayLabel = 'ICMS Al'#237'quota Cr'#233'dito'
      FieldName = 'PRDT_ICMS_ALIQ_CRED'
      Origin = 'PRDT_ICMS_ALIQ_CRED'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_MVA: TBCDField
      DisplayLabel = 'MVA'
      FieldName = 'PRDT_ICMS_MVA'
      Origin = 'PRDT_ICMS_MVA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_TRIBUTACAO_ECF: TStringField
      DisplayLabel = 'Tributa'#231#227'o ECF'
      FieldName = 'PRDT_TRIBUTACAO_ECF'
      Origin = 'PRDT_TRIBUTACAO_ECF'
      Size = 1
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_MOD_BC: TStringField
      DisplayLabel = 'Mod. BC. ICMS'
      FieldName = 'PRDT_ICMS_MOD_BC'
      Origin = 'PRDT_ICMS_MOD_BC'
      Size = 1
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_RED_BC: TBCDField
      DisplayLabel = 'Red. BC ICMS'
      FieldName = 'PRDT_ICMS_RED_BC'
      Origin = 'PRDT_ICMS_RED_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ST_MOD_BC: TIntegerField
      DisplayLabel = 'Mod. BC. ST'
      FieldName = 'PRDT_ICMS_ST_MOD_BC'
      Origin = 'PRDT_ICMS_ST_MOD_BC'
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ST_ALIQ: TBCDField
      DisplayLabel = 'Aliq. ST'
      FieldName = 'PRDT_ICMS_ST_ALIQ'
      Origin = 'PRDT_ICMS_ST_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ST_RED_BC: TBCDField
      DisplayLabel = 'Red. BC. ST'
      FieldName = 'PRDT_ICMS_ST_RED_BC'
      Origin = 'PRDT_ICMS_ST_RED_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_GRUPO_TRIB: TIntegerField
      DisplayLabel = 'Grupo Tributa'#231#227'o'
      FieldName = 'PRDT_GRUPO_TRIB'
      Origin = 'PRDT_GRUPO_TRIB'
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_CEST: TStringField
      FieldName = 'PRDT_CEST'
      Origin = 'PRDT_CEST'
      Size = 7
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_CEST_NCM: TStringField
      DisplayLabel = 'CEST NCM'
      FieldName = 'PRDT_CEST_NCM'
      Origin = 'PRDT_CEST_NCM'
      Size = 8
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_CALCULA_FCI: TStringField
      DisplayLabel = 'Calcula FCI'
      FieldName = 'PRDT_CALCULA_FCI'
      Origin = 'PRDT_CALCULA_FCI'
      Size = 1
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_CODIGO_FCI: TStringField
      DisplayLabel = 'C'#243'digo FCI'
      FieldName = 'PRDT_CODIGO_FCI'
      Origin = 'PRDT_CODIGO_FCI'
      Size = 50
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_CONTEUDO_IMPORTACAO: TBCDField
      DisplayLabel = 'CI (%)'
      FieldName = 'PRDT_CONTEUDO_IMPORTACAO'
      Origin = 'PRDT_CONTEUDO_IMPORTACAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_ULTIMO_FCI: TIntegerField
      DisplayLabel = 'FCI'
      FieldName = 'PRDT_ULTIMO_FCI'
      Origin = 'PRDT_ULTIMO_FCI'
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_DT_FCI: TSQLTimeStampField
      DisplayLabel = 'Data e hora FCI'
      FieldName = 'PRDT_DT_FCI'
      Origin = 'PRDT_DT_FCI'
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_ENQ: TStringField
      DisplayLabel = 'Enq. IPI'
      FieldName = 'PRDT_IPI_ENQ'
      Origin = 'PRDT_IPI_ENQ'
      Size = 3
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_EMITE_RCPE: TStringField
      DisplayLabel = 'Emite RCPE'
      FieldName = 'PRDT_EMITE_RCPE'
      Origin = 'PRDT_EMITE_RCPE'
      Size = 1
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_FCP_ST_ALIQ: TBCDField
      DisplayLabel = 'FCP ST (%)'
      FieldName = 'PRDT_FCP_ST_ALIQ'
      Origin = 'PRDT_FCP_ST_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_FCP_ST_BC_RET: TBCDField
      DisplayLabel = 'Base FCP ST Retido'
      FieldName = 'PRDT_FCP_ST_BC_RET'
      Origin = 'PRDT_FCP_ST_BC_RET'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_FCP_ST_VALOR_RET: TBCDField
      DisplayLabel = 'Valor FCP ST Retido'
      FieldName = 'PRDT_FCP_ST_VALOR_RET'
      Origin = 'PRDT_FCP_ST_VALOR_RET'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_ST_BC_RET: TBCDField
      DisplayLabel = 'Base ST Retido'
      FieldName = 'PRDT_ST_BC_RET'
      Origin = 'PRDT_ST_BC_RET'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_ST_VALOR_RET: TBCDField
      DisplayLabel = 'Valor ST Retido'
      FieldName = 'PRDT_ST_VALOR_RET'
      Origin = 'PRDT_ST_VALOR_RET'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_VALOR_RET: TBCDField
      DisplayLabel = 'Valor ICMS Substituto'
      FieldName = 'PRDT_ICMS_VALOR_RET'
      Origin = 'PRDT_ICMS_VALOR_RET'
      DisplayFormat = ',0.00'
      EditFormat = 'v'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_FCP_ST_ALIQ_RET: TBCDField
      DisplayLabel = 'Al'#237'quota FCP ST Retido'
      FieldName = 'PRDT_FCP_ST_ALIQ_RET'
      Origin = 'PRDT_FCP_ST_ALIQ_RET'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_FCP_ALIQ: TBCDField
      DisplayLabel = 'FCP (%)'
      FieldName = 'PRDT_FCP_ALIQ'
      Origin = 'PRDT_FCP_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_MOT_DESON: TIntegerField
      DisplayLabel = 'Motivo Desonera'#231#227'o'
      FieldName = 'PRDT_MOT_DESON'
      Origin = 'PRDT_MOT_DESON'
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_COD_BENEF: TStringField
      DisplayLabel = 'C'#243'digo Benefici'#225'rio'
      FieldName = 'PRDT_COD_BENEF'
      Origin = 'PRDT_COD_BENEF'
      Size = 10
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_DIF_ALIQ: TBCDField
      DisplayLabel = 'Diferimento Al'#237'quota'
      FieldName = 'PRDT_DIF_ALIQ'
      Origin = 'PRDT_DIF_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_DOLLAR_NET: TStringField
      DisplayLabel = 'Dollar Net'
      FieldName = 'PRDT_DOLLAR_NET'
      Origin = 'PRDT_DOLLAR_NET'
      Size = 1
    end
  end
  object dsTB_PRODUTO_TRIBUTO: TDataSource
    DataSet = fdqryTB_PRODUTO_TRIBUTO
    Left = 383
    Top = 118
  end
  object fdqryRel_Prod_Cores_Estoque: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select '
      '    tb_produto_cores.prdc_empresa,'
      '    tb_produto_cores.prdc_produto,'
      '    tb_produto_cores.prdc_prod_cor,'
      '    tb_prod_cor.pcor_descricao,'
      '    tb_prod_cor.pcor_status,'
      
        '    (select coalesce (produto_estoque, 0) from sp_produto_cor_es' +
        'toque (tb_produto_cores.prdc_empresa, tb_produto_cores.prdc_prod' +
        'uto, tb_produto_cores.prdc_prod_cor, :data) ) as estoque_cor'
      'from tb_produto_cores'
      
        '   left outer join tb_prod_cor on (tb_produto_cores.prdc_empresa' +
        ' = tb_prod_cor.pcor_empresa) and (tb_produto_cores.prdc_prod_cor' +
        ' = tb_prod_cor.pcor_id)'
      'where '
      '   ('
      '      (tb_produto_cores.prdc_empresa = :prdc_empresa)'
      '   and '
      '      (tb_produto_cores.prdc_produto = :prdc_produto)'
      '   )'
      'order by tb_produto_cores.prdc_prod_cor')
    Left = 1111
    Top = 265
    ParamData = <
      item
        Name = 'DATA'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRDC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRDC_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryRel_Prod_Cores_EstoquePRDC_EMPRESA: TIntegerField
      FieldName = 'PRDC_EMPRESA'
      Origin = 'PRDC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRel_Prod_Cores_EstoquePRDC_PRODUTO: TIntegerField
      FieldName = 'PRDC_PRODUTO'
      Origin = 'PRDC_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRel_Prod_Cores_EstoquePRDC_PROD_COR: TIntegerField
      FieldName = 'PRDC_PROD_COR'
      Origin = 'PRDC_PROD_COR'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRel_Prod_Cores_EstoquePCOR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PCOR_DESCRICAO'
      Origin = 'PCOR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryRel_Prod_Cores_EstoquePCOR_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PCOR_STATUS'
      Origin = 'PCOR_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryRel_Prod_Cores_EstoqueESTOQUE_COR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'ESTOQUE_COR'
      Origin = 'ESTOQUE_COR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
  end
  object fdqryRel_Prod_Estoque_Valor: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = DMBase.fdtrnsBase
    SQL.Strings = (
      
        ' select                                                         ' +
        '                                                                ' +
        '                                       '
      
        '    tb_produto.prd_status,                                      ' +
        '                                                                ' +
        '                                       '
      
        '    tb_produto.prd_id,                                          ' +
        '                                                                ' +
        '                                       '
      
        '    tb_produto.prd_ncm,                                         ' +
        '                                                                ' +
        '                                       '
      
        '    case when not (tb_produto.prd_cod_barras is null) then tb_pr' +
        'oduto.prd_cod_barras                                            ' +
        '                                       '
      
        '         when (tb_produto.prd_cod_barras is null) then tb_produt' +
        'o.prd_id                                                        ' +
        '                                       '
      
        '    end as prd_codigo,                                          ' +
        '                                                                ' +
        '                                       '
      
        '    tb_produto.prd_descricao,                                   ' +
        '                                                                ' +
        '                                       '
      
        '             (select first 1                                    ' +
        '                                                                ' +
        '                                       '
      
        '                tb_produto_custo.prdc_preco_venda               ' +
        '                                                                ' +
        '                                       '
      
        '              from tb_produto_custo                             ' +
        '                                                                ' +
        '                                       '
      
        '              where                                             ' +
        '                                                                ' +
        '                                       '
      
        '              (                                                 ' +
        '                                                                ' +
        '                                       '
      
        '                (tb_produto_custo.prdc_empresa = 2)             ' +
        '                                                             '
      
        '               and                                              ' +
        '                                                                ' +
        '                                       '
      
        '                (tb_produto_custo.prdc_dt_movimento <= :data)   ' +
        '                                                                ' +
        '                                       '
      
        '               and                                              ' +
        '                                                                ' +
        '                                       '
      
        '                (tb_produto_custo.prdc_produto = tb_produto.prd_' +
        'id)                                                             ' +
        '                                       '
      
        '              )                                                 ' +
        '                                                                ' +
        '                                       '
      
        '              order by tb_produto_custo.prdc_dt_movimento desc, ' +
        'tb_produto_custo.prdc_origem_id)                                ' +
        '                                       '
      
        '    as prd_valor_venda,                                         ' +
        '                                                                ' +
        '                                       '
      
        '             (select first 1                                    ' +
        '                                                                ' +
        '                                       '
      
        '                (tb_produto_custo.prdc_preco_custo_novo + tb_pro' +
        'duto_custo.prdc_custo_adicional) as prdc_preco_custo            ' +
        '                                       '
      
        '              from tb_produto_custo                             ' +
        '                                                                ' +
        '                                       '
      
        '              where                                             ' +
        '                                                                ' +
        '                                       '
      
        '              (                                                 ' +
        '                                                                ' +
        '                                       '
      
        '                (tb_produto_custo.prdc_empresa = 2 )            ' +
        '                                                             '
      
        '               and                                              ' +
        '                                                                ' +
        '                                       '
      
        '                (tb_produto_custo.prdc_dt_movimento <= :data)   ' +
        '                                                                ' +
        '                                       '
      
        '               and                                              ' +
        '                                                                ' +
        '                                       '
      
        '                (tb_produto_custo.prdc_produto = tb_produto.prd_' +
        'id)                                                             ' +
        '                                       '
      
        '              )                                                 ' +
        '                                                                ' +
        '                                       '
      
        '              order by tb_produto_custo.prdc_dt_movimento desc, ' +
        'tb_produto_custo.prdc_origem_id)                                ' +
        '                                       '
      
        '    as prd_valor_custo,                                         ' +
        '                                                                ' +
        '                                       '
      
        '    case :exibe_estoque when '#39'L'#39' then (select coalesce (produto_' +
        'estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, ' +
        'tb_produto.prd_id, :data))           '
      
        '                        when '#39'D'#39' then (select coalesce (produto_' +
        'estoque, 0) from sp_produto_estoque (tb_produto.prd_empresa, tb_' +
        'produto.prd_id, :data))              '
      
        '    end as estoque_produto,                                     ' +
        '                                                                ' +
        '                                       '
      
        '    (select coalesce (estoque_reservado, 0) from sp_produto_esto' +
        'que_reservado (tb_produto.prd_empresa, tb_produto.prd_id, :data)' +
        ') as estoque_reservado,                '
      
        '    (tb_produto_tributo.prdt_icms_origem || tb_produto_tributo.p' +
        'rdt_icms_cst) as prdt_icms_cst,                                 ' +
        '                                       '
      
        '    (tb_produto_tributo.prdt_icms_origem ||  tb_produto_tributo.' +
        'prdt_icms_csosn) as prdt_icms_csosn,                            ' +
        '                                       '
      
        '    tb_produto.prd_preco_venda,                                 ' +
        '                                                                ' +
        '                                       '
      '    tb_produto.prd_preco_custo,'
      '    tb_produto.prd_custo_prateleira,'
      
        '    coalesce((select coalesce (custo_produto, 0) from sp_produto' +
        '_custo_inventario (tb_produto.prd_empresa, tb_produto.prd_id, :d' +
        'ata, '#39'C'#39')), 0) as prd_preco_custo_sp,   '
      
        '    tb_produto.prd_custo_reposicao,                             ' +
        '                                                                ' +
        '                                       '
      
        '    coalesce((select coalesce (custo_produto, 0) from sp_produto' +
        '_custo_inventario (tb_produto.prd_empresa, tb_produto.prd_id, :d' +
        'ata, '#39'P'#39')), 0) as prd_custo_prateleira_sp, '
      
        '    case :exibe_estoque when '#39'L'#39' then (select coalesce (custo_me' +
        'dio, 0) from sp_produto_custo_medio_nf (tb_produto.prd_empresa, ' +
        'tb_produto.prd_id, :data) )          '
      
        '                        when '#39'D'#39' then (select coalesce (custo_me' +
        'dio, 0) from sp_produto_custo_medio (tb_produto.prd_empresa, tb_' +
        'produto.prd_id, :data) )             '
      
        '    end as custo_medio,                                         ' +
        '                                                                ' +
        '                                       '
      
        '    coalesce(tb_produto.prd_grupo, 0) as prd_grupo,             ' +
        '                                                                ' +
        '                                       '
      
        '    tb_prod_grupo.pgru_descricao,                               ' +
        '                                                                ' +
        '                                       '
      
        '    coalesce(tb_produto.prd_subgrupo, 0) as prd_subgrupo,       ' +
        '                                                                ' +
        '                                       '
      
        '    tb_prod_sub_grupo.psgr_descricao                            ' +
        '                                                                ' +
        '                                       '
      'from tb_produto'
      
        '    left outer join tb_produto_tributo on (tb_produto.prd_empres' +
        'a = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb' +
        '_produto_tributo.prdt_produto)'
      
        '    left outer join tb_prod_grupo on (tb_produto.prd_grupo = tb_' +
        'prod_grupo.pgru_id)'
      
        '    left outer join tb_prod_sub_grupo on (tb_produto.prd_subgrup' +
        'o = tb_prod_sub_grupo.psgr_id)'
      ''
      'where'
      '   ('
      '      (tb_produto.prd_empresa = :prd_empresa)'
      '   )'
      'order by tb_produto.prd_id ')
    Left = 1111
    Top = 411
    ParamData = <
      item
        Name = 'DATA'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'EXIBE_ESTOQUE'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 1
      end
      item
        Name = 'PRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryRel_Prod_Estoque_ValorPRD_STATUS: TStringField
      FieldName = 'PRD_STATUS'
      Origin = 'PRD_STATUS'
      Size = 1
    end
    object fdqryRel_Prod_Estoque_ValorPRD_ID: TIntegerField
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRel_Prod_Estoque_ValorPRD_NCM: TStringField
      FieldName = 'PRD_NCM'
      Origin = 'PRD_NCM'
      Size = 8
    end
    object fdqryRel_Prod_Estoque_ValorPRD_CODIGO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_CODIGO'
      Origin = 'PRD_CODIGO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRel_Prod_Estoque_ValorPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryRel_Prod_Estoque_ValorPRD_VALOR_VENDA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_VALOR_VENDA'
      Origin = 'PRD_VALOR_VENDA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryRel_Prod_Estoque_ValorPRD_VALOR_CUSTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_VALOR_CUSTO'
      Origin = 'PRD_VALOR_CUSTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryRel_Prod_Estoque_ValorESTOQUE_PRODUTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'ESTOQUE_PRODUTO'
      Origin = 'ESTOQUE_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
    end
    object fdqryRel_Prod_Estoque_ValorPRDT_ICMS_CST: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_ICMS_CST'
      Origin = 'PRDT_ICMS_CST'
      ProviderFlags = []
      ReadOnly = True
      Size = 3
    end
    object fdqryRel_Prod_Estoque_ValorPRDT_ICMS_CSOSN: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_ICMS_CSOSN'
      Origin = 'PRDT_ICMS_CSOSN'
      ProviderFlags = []
      ReadOnly = True
      Size = 5
    end
    object fdqryRel_Prod_Estoque_ValorPRD_PRECO_VENDA: TBCDField
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      Precision = 18
    end
    object fdqryRel_Prod_Estoque_ValorPRD_PRECO_CUSTO: TBCDField
      FieldName = 'PRD_PRECO_CUSTO'
      Origin = 'PRD_PRECO_CUSTO'
      Precision = 18
    end
    object fdqryRel_Prod_Estoque_ValorESTOQUE_RESERVADO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Estoque Reservado'
      DisplayWidth = 19
      FieldName = 'ESTOQUE_RESERVADO'
      Origin = 'ESTOQUE_RESERVADO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
    end
    object fdqryRel_Prod_Estoque_ValorCUSTO_MEDIO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Custo M'#233'dio'
      FieldName = 'CUSTO_MEDIO'
      Origin = 'CUSTO_MEDIO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryRel_Prod_Estoque_ValorPRD_GRUPO: TIntegerField
      FieldName = 'PRD_GRUPO'
      Origin = 'PRD_GRUPO'
    end
    object fdqryRel_Prod_Estoque_ValorPGRU_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRel_Prod_Estoque_ValorPRD_CUSTO_REPOSICAO: TBCDField
      DisplayLabel = 'Custo Reposi'#231#227'o'
      FieldName = 'PRD_CUSTO_REPOSICAO'
      Origin = 'PRD_CUSTO_REPOSICAO'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryRel_Prod_Estoque_ValorPRD_CUSTO_PRATELEIRA: TBCDField
      DisplayLabel = 'Custo Prateleira'
      FieldName = 'PRD_CUSTO_PRATELEIRA'
      Origin = 'PRD_CUSTO_PRATELEIRA'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryRel_Prod_Estoque_ValorPRD_SUBGRUPO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_SUBGRUPO'
      Origin = 'PRD_SUBGRUPO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRel_Prod_Estoque_ValorPSGR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PSGR_DESCRICAO'
      Origin = 'PSGR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRel_Prod_Estoque_ValorPRD_PRECO_CUSTO_SP: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PRECO_CUSTO_SP'
      Origin = 'PRD_PRECO_CUSTO_SP'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryRel_Prod_Estoque_ValorPRD_CUSTO_PRATELEIRA_SP: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_CUSTO_PRATELEIRA_SP'
      Origin = 'PRD_CUSTO_PRATELEIRA_SP'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
  end
  object fdqryTB_PRODUTO_UNIDADE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select '
      '    tb_produto_unidade.prdu_empresa,'
      '    tb_produto_unidade.prdu_produto,'
      '    tb_produto_unidade.prdu_sequencia,'
      '    tb_produto_unidade.prdu_unidade,'
      '    tb_produto_unidade.prdu_fator_conversao,'
      '    tb_produto_unidade.prdu_quantidade,'
      '    tb_produto_unidade.prdu_preco_venda,'
      '    tb_produto_unidade.prdu_cod_barras'
      'from tb_produto_unidade'
      'where '
      '   ('
      '      (tb_produto_unidade.prdu_empresa = :prdu_empresa)'
      '   and '
      '      (tb_produto_unidade.prdu_produto = :prdu_produto)'
      '   and '
      '      (tb_produto_unidade.prdu_sequencia = :prdu_sequencia)'
      '   )')
    Left = 403
    Top = 414
    ParamData = <
      item
        Name = 'PRDU_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRDU_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PRDU_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_PRODUTO_UNIDADEPRDU_EMPRESA: TIntegerField
      FieldName = 'PRDU_EMPRESA'
      Origin = 'PRDU_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTO_UNIDADEPRDU_PRODUTO: TIntegerField
      FieldName = 'PRDU_PRODUTO'
      Origin = 'PRDU_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTO_UNIDADEPRDU_SEQUENCIA: TIntegerField
      DisplayLabel = 'Sequ'#234'ncia'
      FieldName = 'PRDU_SEQUENCIA'
      Origin = 'PRDU_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTO_UNIDADEPRDU_UNIDADE: TStringField
      DisplayLabel = 'Unid. Convers'#227'o'
      FieldName = 'PRDU_UNIDADE'
      Origin = 'PRDU_UNIDADE'
      Size = 3
    end
    object fdqryTB_PRODUTO_UNIDADEPRDU_FATOR_CONVERSAO: TStringField
      DisplayLabel = 'Fator Convers'#227'o'
      FieldName = 'PRDU_FATOR_CONVERSAO'
      Origin = 'PRDU_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryTB_PRODUTO_UNIDADEPRDU_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'PRDU_QUANTIDADE'
      Origin = 'PRDU_QUANTIDADE'
      Precision = 18
    end
    object fdqryTB_PRODUTO_UNIDADEPRDU_PRECO_VENDA: TBCDField
      DisplayLabel = 'Pre'#231'o Venda'
      FieldName = 'PRDU_PRECO_VENDA'
      Origin = 'PRDU_PRECO_VENDA'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_PRODUTO_UNIDADEPRDU_COD_BARRAS: TStringField
      DisplayLabel = 'C'#243'd. Barras'
      FieldName = 'PRDU_COD_BARRAS'
      Origin = 'PRDU_COD_BARRAS'
    end
  end
  object dsTB_PRODUTO_UNIDADE: TDataSource
    DataSet = fdqryTB_PRODUTO_UNIDADE
    Left = 243
    Top = 216
  end
  object fdqryLISTA_PRODUTO_UNIDADE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select '
      '    tb_produto_unidade.prdu_empresa,'
      '    tb_produto_unidade.prdu_produto,'
      '    tb_produto_unidade.prdu_sequencia,'
      '    tb_produto_unidade.prdu_unidade,'
      '    tb_produto_unidade.prdu_fator_conversao,'
      '    tb_produto_unidade.prdu_quantidade,'
      '    tb_produto_unidade.prdu_preco_venda,'
      '    tb_produto_unidade.prdu_cod_barras,'
      '    tb_unidade_medida.un_descricao'
      'from tb_produto_unidade'
      
        '   left outer join tb_unidade_medida on (tb_produto_unidade.prdu' +
        '_unidade = tb_unidade_medida.un_sigla)'
      'where '
      '   ('
      '      (tb_produto_unidade.prdu_empresa = :prdu_empresa)'
      '   and '
      '      (tb_produto_unidade.prdu_produto = :prdu_produto)'
      '   '
      '   )'
      'order by tb_produto_unidade.prdu_sequencia')
    Left = 88
    Top = 166
    ParamData = <
      item
        Name = 'PRDU_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRDU_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PRODUTO_UNIDADEPRDU_SEQUENCIA: TIntegerField
      DisplayLabel = 'Sequ'#234'ncia'
      FieldName = 'PRDU_SEQUENCIA'
      Origin = 'PRDU_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_UNIDADEUN_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Uniddade'
      FieldName = 'UN_DESCRICAO'
      Origin = 'UN_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_PRODUTO_UNIDADEPRDU_UNIDADE: TStringField
      DisplayLabel = 'Und. Convers'#227'o'
      FieldName = 'PRDU_UNIDADE'
      Origin = 'PRDU_UNIDADE'
      Size = 3
    end
    object fdqryLISTA_PRODUTO_UNIDADEPRDU_FATOR_CONVERSAO: TStringField
      DisplayLabel = 'Fator de Convers'#227'o'
      FieldName = 'PRDU_FATOR_CONVERSAO'
      Origin = 'PRDU_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_UNIDADEPRDU_QUANTIDADE: TBCDField
      DisplayLabel = 'Qtde convers'#227'o'
      FieldName = 'PRDU_QUANTIDADE'
      Origin = 'PRDU_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_UNIDADEPRDU_PRECO_VENDA: TBCDField
      DisplayLabel = 'Pre'#231'o Venda'
      FieldName = 'PRDU_PRECO_VENDA'
      Origin = 'PRDU_PRECO_VENDA'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_UNIDADEPRDU_EMPRESA: TIntegerField
      FieldName = 'PRDU_EMPRESA'
      Origin = 'PRDU_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_UNIDADEPRDU_PRODUTO: TIntegerField
      FieldName = 'PRDU_PRODUTO'
      Origin = 'PRDU_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_UNIDADEPRDU_COD_BARRAS: TStringField
      DisplayLabel = 'C'#243'd. Barras'
      FieldName = 'PRDU_COD_BARRAS'
      Origin = 'PRDU_COD_BARRAS'
    end
  end
  object dsLISTA_PRODUTO_UNIDADE: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PRODUTO_UNIDADE
    Left = 88
    Top = 216
  end
  object fdqryPESQUISA_UNIDADE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select '
      '    tb_produto_unidade.prdu_empresa,'
      '    tb_produto_unidade.prdu_produto,'
      '    tb_produto_unidade.prdu_sequencia,'
      '    tb_produto_unidade.prdu_unidade,'
      '    tb_produto_unidade.prdu_fator_conversao,'
      '    tb_unidade_medida.un_descricao,'
      
        '    case tb_produto_unidade.prdu_fator_conversao when '#39'M'#39' then '#39 +
        'MULTIPLICAR'#39
      
        '                                                 when '#39'D'#39' then '#39 +
        'DIVIDIR'#39' '
      
        '                                                 end as prdu_des' +
        'c_fator_conversao,'
      '    tb_produto_unidade.prdu_quantidade,'
      '    tb_produto_unidade.prdu_preco_venda'
      'from tb_produto_unidade'
      
        '   left outer join tb_unidade_medida on (tb_produto_unidade.prdu' +
        '_unidade = tb_unidade_medida.un_sigla)'
      'where '
      '   ('
      '      (tb_produto_unidade.prdu_empresa = :prdu_empresa)'
      '   and '
      '      (tb_produto_unidade.prdu_produto = :prdu_produto)'
      '   '
      '   )'
      'order by tb_produto_unidade.prdu_sequencia')
    Left = 383
    Top = 166
    ParamData = <
      item
        Name = 'PRDU_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRDU_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPESQUISA_UNIDADEPRDU_SEQUENCIA: TIntegerField
      DisplayLabel = 'Sequ'#234'ncia'
      DisplayWidth = 10
      FieldName = 'PRDU_SEQUENCIA'
      Origin = 'PRDU_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_UNIDADEUN_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Unidade'
      DisplayWidth = 25
      FieldName = 'UN_DESCRICAO'
      Origin = 'UN_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryPESQUISA_UNIDADEPRDU_UNIDADE: TStringField
      DisplayLabel = 'UN'
      DisplayWidth = 5
      FieldName = 'PRDU_UNIDADE'
      Origin = 'PRDU_UNIDADE'
      Size = 3
    end
    object fdqryPESQUISA_UNIDADEPRDU_FATOR_CONVERSAO: TStringField
      FieldName = 'PRDU_FATOR_CONVERSAO'
      Origin = 'PRDU_FATOR_CONVERSAO'
      Visible = False
      Size = 1
    end
    object fdqryPESQUISA_UNIDADEPRDU_DESC_FATOR_CONVERSAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Fator Convers'#227'o'
      DisplayWidth = 15
      FieldName = 'PRDU_DESC_FATOR_CONVERSAO'
      Origin = 'PRDU_DESC_FATOR_CONVERSAO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 11
    end
    object fdqryPESQUISA_UNIDADEPRDU_QUANTIDADE: TBCDField
      DisplayLabel = 'Qtde Convers'#227'o'
      DisplayWidth = 14
      FieldName = 'PRDU_QUANTIDADE'
      Origin = 'PRDU_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryPESQUISA_UNIDADEPRDU_PRECO_VENDA: TBCDField
      DisplayLabel = 'Pre'#231'o Venda Unid.'
      DisplayWidth = 15
      FieldName = 'PRDU_PRECO_VENDA'
      Origin = 'PRDU_PRECO_VENDA'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryPESQUISA_UNIDADEPRDU_PRODUTO: TIntegerField
      FieldName = 'PRDU_PRODUTO'
      Origin = 'PRDU_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
    object fdqryPESQUISA_UNIDADEPRDU_EMPRESA: TIntegerField
      FieldName = 'PRDU_EMPRESA'
      Origin = 'PRDU_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
  end
  object dsPESQUISA_UNIDADE: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_UNIDADE
    Left = 383
    Top = 216
  end
  object fdqryRel_Prod_Veic_Chassi: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select'
      '    tb_produto_veic_chassi.pvch_empresa,'
      '    tb_produto_veic_chassi.pvch_chassi,'
      
        '    case tb_produto_veic_chassi.pvch_status when '#39'D'#39' then '#39'DISPO' +
        'NIVEL'#39
      
        '                                            when '#39'V'#39' then '#39'VENDI' +
        'DO'#39
      
        '                                            when '#39'M'#39' then '#39'DEMON' +
        'STRACAO'#39
      '    end as pvch_status,'
      '    tb_produto_veic_chassi.pvch_dt_origem,'
      '    tb_produto_veic_chassi.pvch_dt_saida,'
      '    tb_produto_veic_chassi.pvch_origem,'
      '    tb_produto_veic_chassi.pvch_origem_numero,'
      '    tb_produto_veic_chassi.pvch_saida,'
      '    tb_produto_veic_chassi.pvch_saida_numero,'
      '    tb_nota_fiscal.nf_numero as nf_numero_ent,'
      '    tb_nota_fiscal.nf_dt_emissao as nf_dt_ent,'
      '    tb_nota_fiscal_saida.nf_numero as nf_numero_sai,'
      '    tb_nota_fiscal_saida.nf_dt_emissao as nf_dt_sai'
      'from tb_produto_veic_chassi'
      
        '    left outer join tb_nota_fiscal on (tb_produto_veic_chassi.pv' +
        'ch_origem = '#39'NOTA REC'#39') and (tb_produto_veic_chassi.pvch_empresa' +
        ' = tb_nota_fiscal.nf_empresa) and (tb_produto_veic_chassi.pvch_o' +
        'rigem_numero = tb_nota_fiscal.nf_id)'
      
        '   left outer join tb_nota_fiscal tb_nota_fiscal_saida on (tb_pr' +
        'oduto_veic_chassi.pvch_saida = '#39'NOTA EMIT'#39') and (tb_produto_veic' +
        '_chassi.pvch_empresa = tb_nota_fiscal_saida.nf_empresa) and (tb_' +
        'produto_veic_chassi.pvch_saida_numero = tb_nota_fiscal_saida.nf_' +
        'id)'
      'where '
      '    ('
      '      (tb_produto_veic_chassi.pvch_empresa = :pvch_empresa)'
      '   and '
      '      (tb_produto_veic_chassi.pvch_produto = :pvch_produto)'
      '   and '
      '      (tb_produto_veic_chassi.pvch_prod_cor = :pvch_prod_cor)'
      '   and '
      '      (tb_produto_veic_chassi.pvch_status = :pvch_status)'
      '   )'
      'order by tb_produto_veic_chassi.pvch_chassi desc')
    Left = 1111
    Top = 313
    ParamData = <
      item
        Name = 'PVCH_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PVCH_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PVCH_PROD_COR'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PVCH_STATUS'
        DataType = ftString
        ParamType = ptInput
        Size = 1
      end>
    object fdqryRel_Prod_Veic_ChassiPVCH_CHASSI: TStringField
      FieldName = 'PVCH_CHASSI'
      Origin = 'PVCH_CHASSI'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 17
    end
    object fdqryRel_Prod_Veic_ChassiPVCH_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PVCH_STATUS'
      Origin = 'PVCH_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
    end
    object fdqryRel_Prod_Veic_ChassiPVCH_EMPRESA: TIntegerField
      FieldName = 'PVCH_EMPRESA'
      Origin = 'PVCH_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRel_Prod_Veic_ChassiPVCH_DT_ORIGEM: TDateField
      FieldName = 'PVCH_DT_ORIGEM'
      Origin = 'PVCH_DT_ORIGEM'
    end
    object fdqryRel_Prod_Veic_ChassiPVCH_DT_SAIDA: TDateField
      FieldName = 'PVCH_DT_SAIDA'
      Origin = 'PVCH_DT_SAIDA'
    end
    object fdqryRel_Prod_Veic_ChassiPVCH_ORIGEM: TStringField
      FieldName = 'PVCH_ORIGEM'
      Origin = 'PVCH_ORIGEM'
      Size = 10
    end
    object fdqryRel_Prod_Veic_ChassiPVCH_ORIGEM_NUMERO: TIntegerField
      FieldName = 'PVCH_ORIGEM_NUMERO'
      Origin = 'PVCH_ORIGEM_NUMERO'
    end
    object fdqryRel_Prod_Veic_ChassiPVCH_SAIDA: TStringField
      FieldName = 'PVCH_SAIDA'
      Origin = 'PVCH_SAIDA'
      Size = 10
    end
    object fdqryRel_Prod_Veic_ChassiPVCH_SAIDA_NUMERO: TIntegerField
      FieldName = 'PVCH_SAIDA_NUMERO'
      Origin = 'PVCH_SAIDA_NUMERO'
    end
    object fdqryRel_Prod_Veic_ChassiNF_NUMERO_ENT: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_NUMERO_ENT'
      Origin = 'NF_NUMERO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRel_Prod_Veic_ChassiNF_DT_ENT: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'NF_DT_ENT'
      Origin = 'NF_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRel_Prod_Veic_ChassiNF_NUMERO_SAI: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_NUMERO_SAI'
      Origin = 'NF_NUMERO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRel_Prod_Veic_ChassiNF_DT_SAI: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'NF_DT_SAI'
      Origin = 'NF_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object dsPESQUISA_PRODUTO_GRADE: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_PRODUTO_GRADE
    Left = 383
    Top = 313
  end
  object fdqryPESQUISA_PRODUTO_GRADE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select '
      '    tb_produto_grade.prdg_empresa,'
      '    tb_produto_grade.prdg_produto,'
      '    tb_produto_grade.prdg_grade,'
      '    tb_produto_grade.prdg_referencia,'
      '    tb_produto_grade.prdg_preco_venda,'
      '    tb_grade.gra_descricao'
      'from tb_produto_grade'
      
        '   left outer join tb_grade on (tb_produto_grade.prdg_empresa = ' +
        'tb_grade.gra_empresa) and (tb_produto_grade.prdg_grade = tb_grad' +
        'e.gra_id)'
      'where '
      '   ('
      '      (tb_produto_grade.prdg_empresa = :prdg_empresa)'
      '   and '
      '      (tb_produto_grade.prdg_produto = :prdg_produto)'
      '   )'
      'order by tb_grade.gra_descricao')
    Left = 383
    Top = 265
    ParamData = <
      item
        Name = 'PRDG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRDG_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPESQUISA_PRODUTO_GRADEPRDG_GRADE: TIntegerField
      DisplayLabel = 'Grade'
      FieldName = 'PRDG_GRADE'
      Origin = 'PRDG_GRADE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_PRODUTO_GRADEGRA_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'GRA_DESCRICAO'
      Origin = 'GRA_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryPESQUISA_PRODUTO_GRADEPRDG_REFERENCIA: TStringField
      DisplayLabel = 'Refer'#234'ncia'
      FieldName = 'PRDG_REFERENCIA'
      Origin = 'PRDG_REFERENCIA'
    end
    object fdqryPESQUISA_PRODUTO_GRADEPRDG_PRECO_VENDA: TBCDField
      DisplayLabel = 'Pre'#231'o Venda'
      FieldName = 'PRDG_PRECO_VENDA'
      Origin = 'PRDG_PRECO_VENDA'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryPESQUISA_PRODUTO_GRADEPRDG_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'PRDG_PRODUTO'
      Origin = 'PRDG_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
    object fdqryPESQUISA_PRODUTO_GRADEPRDG_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'PRDG_EMPRESA'
      Origin = 'PRDG_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
  end
  object fdqryTB_PRODUTO_GRADE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select '
      '    tb_produto_grade.prdg_empresa,'
      '    tb_produto_grade.prdg_produto,'
      '    tb_produto_grade.prdg_grade,'
      '    tb_produto_grade.prdg_referencia,'
      '    tb_produto_grade.prdg_preco_venda'
      'from tb_produto_grade'
      'where '
      '   ('
      '      (tb_produto_grade.prdg_empresa = :prdg_empresa)'
      '   and '
      '      (tb_produto_grade.prdg_produto = :prdg_produto)'
      '   and '
      '      (tb_produto_grade.prdg_grade = :prdg_grade)'
      '   )')
    Left = 243
    Top = 265
    ParamData = <
      item
        Name = 'PRDG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRDG_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PRDG_GRADE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_PRODUTO_GRADEPRDG_EMPRESA: TIntegerField
      FieldName = 'PRDG_EMPRESA'
      Origin = 'PRDG_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTO_GRADEPRDG_PRODUTO: TIntegerField
      FieldName = 'PRDG_PRODUTO'
      Origin = 'PRDG_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTO_GRADEPRDG_GRADE: TIntegerField
      DisplayLabel = 'Grade'
      FieldName = 'PRDG_GRADE'
      Origin = 'PRDG_GRADE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTO_GRADEPRDG_REFERENCIA: TStringField
      DisplayLabel = 'Refer'#234'ncia'
      FieldName = 'PRDG_REFERENCIA'
      Origin = 'PRDG_REFERENCIA'
    end
    object fdqryTB_PRODUTO_GRADEPRDG_PRECO_VENDA: TBCDField
      DisplayLabel = 'Pre'#231'o Venda'
      FieldName = 'PRDG_PRECO_VENDA'
      Origin = 'PRDG_PRECO_VENDA'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
  end
  object dsTB_PRODUTO_GRADE: TDataSource
    DataSet = fdqryTB_PRODUTO_GRADE
    Left = 243
    Top = 313
  end
  object dsLISTA_PRODUTO_GRADE: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PRODUTO_GRADE
    Left = 88
    Top = 313
  end
  object fdqryLISTA_PRODUTO_GRADE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select '
      '    tb_produto_grade.prdg_empresa,'
      '    tb_produto_grade.prdg_produto,'
      '    tb_produto_grade.prdg_grade,'
      '    tb_produto_grade.prdg_referencia,'
      '    tb_produto_grade.prdg_preco_venda,'
      '    tb_grade.gra_descricao,'
      
        '    (select coalesce (produto_estoque, 0) from sp_produto_grade_' +
        'estoque (tb_produto_grade.prdg_empresa, tb_produto_grade.prdg_pr' +
        'oduto, tb_produto_grade.prdg_grade, current_date) ) as estoque_g' +
        'rade,'
      
        '    (select coalesce (estoque_reservado, 0) from sp_produto_grad' +
        'e_reservado (tb_produto_grade.prdg_empresa, tb_produto_grade.prd' +
        'g_produto, current_date, tb_produto_grade.prdg_grade) ) as estoq' +
        'ue_reservado'
      'from tb_produto_grade'
      
        '   left outer join tb_grade on (tb_produto_grade.prdg_empresa = ' +
        'tb_grade.gra_empresa) and (tb_produto_grade.prdg_grade = tb_grad' +
        'e.gra_id)'
      'where '
      '   ('
      '      (tb_produto_grade.prdg_empresa = :prdg_empresa)'
      '   and '
      '      (tb_produto_grade.prdg_produto = :prdg_produto)'
      '   )'
      'order by tb_grade.gra_descricao')
    Left = 88
    Top = 265
    ParamData = <
      item
        Name = 'PRDG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRDG_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PRODUTO_GRADEPRDG_EMPRESA: TIntegerField
      FieldName = 'PRDG_EMPRESA'
      Origin = 'PRDG_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_GRADEPRDG_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'PRDG_PRODUTO'
      Origin = 'PRDG_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_GRADEPRDG_GRADE: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'Grade'
      FieldName = 'PRDG_GRADE'
      Origin = 'PRDG_GRADE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_GRADEGRA_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Grade'
      FieldName = 'GRA_DESCRICAO'
      Origin = 'GRA_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_PRODUTO_GRADEPRDG_REFERENCIA: TStringField
      DisplayLabel = 'Refer'#234'ncia'
      FieldName = 'PRDG_REFERENCIA'
      Origin = 'PRDG_REFERENCIA'
    end
    object fdqryLISTA_PRODUTO_GRADEESTOQUE_GRADE: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Estoque'
      FieldName = 'ESTOQUE_GRADE'
      Origin = 'ESTOQUE_GRADE'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_GRADEPRDG_PRECO_VENDA: TBCDField
      DisplayLabel = 'Pre'#231'o Venda'
      FieldName = 'PRDG_PRECO_VENDA'
      Origin = 'PRDG_PRECO_VENDA'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_GRADEESTOQUE_RESERVADO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Reservado'
      FieldName = 'ESTOQUE_RESERVADO'
      Origin = 'ESTOQUE_RESERVADO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
  end
  object fdqryLISTA_PRODUTO_MOV_NF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    FetchOptions.AssignedValues = [evRowsetSize]
    FetchOptions.RowsetSize = 30
    SQL.Strings = (
      'select '
      '    tb_produto_movimento_nf.pmnf_empresa,'
      '    tb_produto_movimento_nf.pmnf_produto,'
      '    tb_produto_movimento_nf.pmnf_sequencia,'
      '    tb_produto_movimento_nf.pmnf_tipo,'
      '    tb_produto_movimento_nf.pmnf_dt_movimento,'
      '    tb_produto_movimento_nf.pmnf_quantidade,'
      '    tb_produto_movimento_nf.pmnf_origem_numero,'
      '    tb_produto_movimento_nf.pmnf_origem_movimento,'
      '    tb_produto_movimento_nf.pmnf_dt_lancamento,'
      '    tb_produto_movimento_nf.pmnf_usuario,'
      '    tb_produto_movimento_nf.pmnf_historico,'
      '    tb_produto_movimento_nf.pmnf_prod_cor,'
      '    tb_produto_movimento_nf.pmnf_origem_item,'
      '    tb_produto_movimento_nf.pmnf_custo,'
      '    tb_produto_movimento_nf.pmnf_custo_un,'
      
        '    (select coalesce (produto_estoque, 0) from sp_produto_estoqu' +
        'e_mov_nf(tb_produto_movimento_nf.pmnf_empresa, tb_produto_movime' +
        'nto_nf.pmnf_produto, tb_produto_movimento_nf.pmnf_dt_movimento, ' +
        'tb_produto_movimento_nf.pmnf_sequencia)) as estoque_atual,'
      '    tb_usuario.usu_nome,'
      '    tb_prod_cor.pcor_descricao'
      'from tb_produto_movimento_nf'
      
        '   left outer join tb_usuario on (tb_produto_movimento_nf.pmnf_u' +
        'suario = tb_usuario.usu_id)'
      
        '   left outer join tb_prod_cor on (tb_produto_movimento_nf.pmnf_' +
        'empresa = tb_prod_cor.pcor_empresa) and (tb_produto_movimento_nf' +
        '.pmnf_prod_cor = tb_prod_cor.pcor_id)'
      'where '
      '   ('
      '      (tb_produto_movimento_nf.pmnf_empresa = :pmnf_empresa)'
      '   and '
      '      (tb_produto_movimento_nf.pmnf_produto = :pmnf_produto)'
      '   and'
      
        '      (tb_produto_movimento_nf.pmnf_dt_movimento between :dt_ini' +
        'cial and :dt_final)'
      '   )'
      
        'order by tb_produto_movimento_nf.pmnf_dt_movimento desc, tb_prod' +
        'uto_movimento_nf.pmnf_sequencia desc')
    Left = 567
    Top = 69
    ParamData = <
      item
        Name = 'PMNF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PMNF_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DT_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DT_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_PRODUTO_MOV_NFPMNF_EMPRESA: TIntegerField
      FieldName = 'PMNF_EMPRESA'
      Origin = 'PMNF_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_MOV_NFPMNF_PRODUTO: TIntegerField
      FieldName = 'PMNF_PRODUTO'
      Origin = 'PMNF_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_MOV_NFPMNF_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'PMNF_SEQUENCIA'
      Origin = 'PMNF_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_MOV_NFPMNF_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'PMNF_TIPO'
      Origin = 'PMNF_TIPO'
      Size = 3
    end
    object fdqryLISTA_PRODUTO_MOV_NFPMNF_DT_MOVIMENTO: TDateField
      DisplayLabel = 'Dt. Movimento'
      FieldName = 'PMNF_DT_MOVIMENTO'
      Origin = 'PMNF_DT_MOVIMENTO'
    end
    object fdqryLISTA_PRODUTO_MOV_NFPMNF_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'PMNF_QUANTIDADE'
      Origin = 'PMNF_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_MOV_NFPMNF_ORIGEM_NUMERO: TIntegerField
      DisplayLabel = 'C'#243'd. Origem'
      FieldName = 'PMNF_ORIGEM_NUMERO'
      Origin = 'PMNF_ORIGEM_NUMERO'
    end
    object fdqryLISTA_PRODUTO_MOV_NFPMNF_ORIGEM_MOVIMENTO: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'PMNF_ORIGEM_MOVIMENTO'
      Origin = 'PMNF_ORIGEM_MOVIMENTO'
      Size = 10
    end
    object fdqryLISTA_PRODUTO_MOV_NFPMNF_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e Hora Lan'#231'amento'
      FieldName = 'PMNF_DT_LANCAMENTO'
      Origin = 'PMNF_DT_LANCAMENTO'
    end
    object fdqryLISTA_PRODUTO_MOV_NFPMNF_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'PMNF_USUARIO'
      Origin = 'PMNF_USUARIO'
    end
    object fdqryLISTA_PRODUTO_MOV_NFUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_PRODUTO_MOV_NFPMNF_HISTORICO: TStringField
      DisplayLabel = 'Hist'#243'rico'
      FieldName = 'PMNF_HISTORICO'
      Origin = 'PMNF_HISTORICO'
      Size = 100
    end
    object fdqryLISTA_PRODUTO_MOV_NFPMNF_PROD_COR: TIntegerField
      DisplayLabel = 'Cor'
      FieldName = 'PMNF_PROD_COR'
      Origin = 'PMNF_PROD_COR'
    end
    object fdqryLISTA_PRODUTO_MOV_NFESTOQUE_ATUAL: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Estoque Geral'
      FieldName = 'ESTOQUE_ATUAL'
      Origin = 'ESTOQUE_ATUAL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_MOV_NFPCOR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Cor'
      FieldName = 'PCOR_DESCRICAO'
      Origin = 'PCOR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryLISTA_PRODUTO_MOV_NFPMNF_ORIGEM_ITEM: TIntegerField
      FieldName = 'PMNF_ORIGEM_ITEM'
      Origin = 'PMNF_ORIGEM_ITEM'
    end
    object fdqryLISTA_PRODUTO_MOV_NFPMNF_CUSTO: TBCDField
      DisplayLabel = 'Custo Total'
      FieldName = 'PMNF_CUSTO'
      Origin = 'PMNF_CUSTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_MOV_NFPMNF_CUSTO_UN: TBCDField
      DisplayLabel = 'Custo Unit'#225'rio'
      FieldName = 'PMNF_CUSTO_UN'
      Origin = 'PMNF_CUSTO_UN'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
  end
  object dsLISTA_PRODUTO_MOV_NF: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PRODUTO_MOV_NF
    Left = 567
    Top = 118
  end
  object fdqryLISTA_CODIGO_BARRAS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select '
      '    tb_prod_codigo_barras.prdc_empresa,'
      '    tb_prod_codigo_barras.prdc_produto,'
      '    tb_prod_codigo_barras.prdc_cod_barras,'
      '    tb_prod_codigo_barras.prdc_sequencia,'
      '    tb_prod_codigo_barras.prdc_principal,'
      '    tb_prod_codigo_barras.prdc_conversao'
      'from tb_prod_codigo_barras'
      'where '
      '   ('
      '      (tb_prod_codigo_barras.prdc_empresa = :prdc_empresa)'
      '   and '
      '      (tb_prod_codigo_barras.prdc_produto = :prdc_produto)'
      '   )'
      
        'order by tb_prod_codigo_barras.prdc_principal desc, tb_prod_codi' +
        'go_barras.prdc_sequencia')
    Left = 935
    Top = 69
    ParamData = <
      item
        Name = 'PRDC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRDC_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CODIGO_BARRASPRDC_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'PRDC_PRODUTO'
      Origin = 'PRDC_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CODIGO_BARRASPRDC_COD_BARRAS: TStringField
      DisplayLabel = 'C'#243'digo Barras'
      FieldName = 'PRDC_COD_BARRAS'
      Origin = 'PRDC_COD_BARRAS'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CODIGO_BARRASPRDC_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'PRDC_SEQUENCIA'
      Origin = 'PRDC_SEQUENCIA'
    end
    object fdqryLISTA_CODIGO_BARRASPRDC_PRINCIPAL: TStringField
      DisplayLabel = 'Principal'
      FieldName = 'PRDC_PRINCIPAL'
      Origin = 'PRDC_PRINCIPAL'
      Size = 1
    end
    object fdqryLISTA_CODIGO_BARRASPRDC_CONVERSAO: TStringField
      DisplayLabel = 'Conv.'
      FieldName = 'PRDC_CONVERSAO'
      Origin = 'PRDC_CONVERSAO'
      Size = 1
    end
    object fdqryLISTA_CODIGO_BARRASPRDC_EMPRESA: TIntegerField
      FieldName = 'PRDC_EMPRESA'
      Origin = 'PRDC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
  end
  object dsLISTA_CODIGO_BARRAS: TDataSource
    DataSet = fdqryLISTA_CODIGO_BARRAS
    Left = 935
    Top = 118
  end
  object fdqryLISTA_PRODUTO_CUSTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select '
      '    tb_produto_custo.prdc_empresa,'
      '    tb_produto_custo.prdc_produto,'
      '    tb_produto_custo.prdc_sequencia,'
      '    tb_produto_custo.prdc_dt_movimento,'
      '    tb_produto_custo.prdc_fornecedor,'
      '    tb_produto_custo.prdc_preco_custo,'
      '    tb_produto_custo.prdc_custo_adicional,'
      '    tb_produto_custo.prdc_custo_prateleira,'
      '    tb_produto_custo.prdc_preco_nota,'
      '    tb_produto_custo.prdc_lucro,'
      '    tb_produto_custo.prdc_lucro_novo,'
      '    tb_produto_custo.prdc_preco_venda,'
      '    tb_produto_custo.prdc_origem,'
      '    tb_produto_custo.prdc_origem_id,'
      '    tb_produto_custo.prdc_alterar_preco,'
      '    tb_produto_custo.prdc_selecionado,'
      '    tb_produto_custo.prdc_preco_custo_liq,'
      '    tb_produto_custo.prdc_preco_venda_novo,'
      '    tb_produto_custo.prdc_preco_custo_novo,'
      
        '    (tb_produto_custo.prdc_preco_custo_novo + tb_produto_custo.p' +
        'rdc_custo_adicional) as prdc_preco_custo_total,'
      '    tb_produto_custo.prdc_preco_venda_sug,'
      '    tb_fornecedor.for_rsocial_nome'
      'from tb_produto_custo'
      
        '   left outer join tb_fornecedor on (tb_produto_custo.prdc_forne' +
        'cedor = tb_fornecedor.for_id)'
      'where '
      '   ('
      '      (tb_produto_custo.prdc_empresa = :prdc_empresa)'
      '   and '
      '      (tb_produto_custo.prdc_produto = :prdc_produto)'
      '   )'
      
        'order by tb_produto_custo.prdc_dt_movimento desc, tb_produto_cus' +
        'to.prdc_sequencia desc')
    Left = 935
    Top = 166
    ParamData = <
      item
        Name = 'PRDC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRDC_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PRODUTO_CUSTOPRDC_EMPRESA: TIntegerField
      FieldName = 'PRDC_EMPRESA'
      Origin = 'PRDC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PRODUTO: TIntegerField
      FieldName = 'PRDC_PRODUTO'
      Origin = 'PRDC_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_SEQUENCIA: TIntegerField
      DisplayLabel = 'ID.'
      FieldName = 'PRDC_SEQUENCIA'
      Origin = 'PRDC_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_DT_MOVIMENTO: TDateField
      DisplayLabel = 'Dt. Movimento'
      FieldName = 'PRDC_DT_MOVIMENTO'
      Origin = 'PRDC_DT_MOVIMENTO'
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_FORNECEDOR: TIntegerField
      DisplayLabel = 'Fornecedor'
      FieldName = 'PRDC_FORNECEDOR'
      Origin = 'PRDC_FORNECEDOR'
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO: TBCDField
      DisplayLabel = 'Custo Ant.'
      DisplayWidth = 19
      FieldName = 'PRDC_PRECO_CUSTO'
      Origin = 'PRDC_PRECO_CUSTO'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_CUSTO_ADICIONAL: TBCDField
      DisplayLabel = 'Custo Adicional'
      FieldName = 'PRDC_CUSTO_ADICIONAL'
      Origin = 'PRDC_CUSTO_ADICIONAL'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_NOTA: TBCDField
      DisplayLabel = 'Pre'#231'o Nota'
      FieldName = 'PRDC_PRECO_NOTA'
      Origin = 'PRDC_PRECO_NOTA'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_LUCRO: TBCDField
      DisplayLabel = 'Lucro Ant.(%)'
      FieldName = 'PRDC_LUCRO'
      Origin = 'PRDC_LUCRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_LUCRO_NOVO: TBCDField
      DisplayLabel = 'Lucro Novo (%)'
      FieldName = 'PRDC_LUCRO_NOVO'
      Origin = 'PRDC_LUCRO_NOVO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA: TBCDField
      DisplayLabel = 'Venda Ant.'
      FieldName = 'PRDC_PRECO_VENDA'
      Origin = 'PRDC_PRECO_VENDA'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'PRDC_ORIGEM'
      Origin = 'PRDC_ORIGEM'
      Size = 10
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_ORIGEM_ID: TIntegerField
      DisplayLabel = 'C'#243'digo Origem'
      FieldName = 'PRDC_ORIGEM_ID'
      Origin = 'PRDC_ORIGEM_ID'
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_ALTERAR_PRECO: TStringField
      DisplayLabel = 'Alterado'
      FieldName = 'PRDC_ALTERAR_PRECO'
      Origin = 'PRDC_ALTERAR_PRECO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_SELECIONADO: TStringField
      FieldName = 'PRDC_SELECIONADO'
      Origin = 'PRDC_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_NOVO: TBCDField
      DisplayLabel = 'Venda Novo'
      FieldName = 'PRDC_PRECO_VENDA_NOVO'
      Origin = 'PRDC_PRECO_VENDA_NOVO'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_NOVO: TBCDField
      DisplayLabel = 'Custo Novo'
      FieldName = 'PRDC_PRECO_CUSTO_NOVO'
      Origin = 'PRDC_PRECO_CUSTO_NOVO'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_SUG: TBCDField
      DisplayLabel = 'Venda Sugerido'
      FieldName = 'PRDC_PRECO_VENDA_SUG'
      Origin = 'PRDC_PRECO_VENDA_SUG'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_CUSTOFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Fornecedor'
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Custo Novo'
      FieldName = 'PRDC_PRECO_CUSTO_TOTAL'
      Origin = 'PRDC_PRECO_CUSTO_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_LIQ: TBCDField
      DisplayLabel = 'Custo Liq.'
      FieldName = 'PRDC_PRECO_CUSTO_LIQ'
      Origin = 'PRDC_PRECO_CUSTO_LIQ'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_CUSTO_PRATELEIRA: TBCDField
      DisplayLabel = 'Custo Prateleira'
      FieldName = 'PRDC_CUSTO_PRATELEIRA'
      Origin = 'PRDC_CUSTO_PRATELEIRA'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
  end
  object dsLISTA_PRODUTO_CUSTO: TDataSource
    DataSet = fdqryLISTA_PRODUTO_CUSTO
    Left = 935
    Top = 216
  end
  object dsPESQUISA_PRODUTO_ESTOQUE: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_PRODUTO_ESTOQUE
    Left = 1111
    Top = 216
  end
  object fdqryRel_Prod_Estoque: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = DMBase.fdtrnsBase
    SQL.Strings = (
      'select'
      '    tb_produto.prd_status,'
      '    tb_produto.prd_id,'
      '    tb_produto.prd_descricao,'
      ''
      
        '    (select coalesce (produto_estoque, 0) from sp_produto_estoqu' +
        'e (tb_produto.prd_empresa, tb_produto.prd_id, :data)) as estoque' +
        '_produto,'
      
        '    (select coalesce (produto_estoque, 0) from sp_produto_estoqu' +
        'e_nf (tb_produto.prd_empresa, tb_produto.prd_id, :data)) as esto' +
        'que_produto_nf,'
      '    coalesce(tb_produto.prd_grupo, 0) as prd_grupo,'
      '    tb_prod_grupo.pgru_descricao,'
      '    coalesce(tb_produto.prd_subgrupo, 0) as prd_subgrupo,'
      '    tb_prod_sub_grupo.psgr_descricao'
      'from tb_produto'
      
        '    left outer join tb_prod_grupo on (tb_produto.prd_grupo = tb_' +
        'prod_grupo.pgru_id)'
      
        '    left outer join tb_prod_sub_grupo on (tb_produto.prd_subgrup' +
        'o = tb_prod_sub_grupo.psgr_id)'
      'where '
      '   ('
      '      (tb_produto.prd_empresa = :prd_empresa)'
      '   )'
      'order by tb_produto.prd_id')
    Left = 1111
    Top = 460
    ParamData = <
      item
        Name = 'DATA'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryRel_Prod_EstoquePRD_STATUS: TStringField
      FieldName = 'PRD_STATUS'
      Origin = 'PRD_STATUS'
      Size = 1
    end
    object fdqryRel_Prod_EstoquePRD_ID: TIntegerField
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRel_Prod_EstoquePRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryRel_Prod_EstoqueESTOQUE_PRODUTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'ESTOQUE_PRODUTO'
      Origin = 'ESTOQUE_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryRel_Prod_EstoqueESTOQUE_PRODUTO_NF: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'ESTOQUE_PRODUTO_NF'
      Origin = 'ESTOQUE_PRODUTO_NF'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryRel_Prod_EstoquePRD_GRUPO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_GRUPO'
      Origin = 'PRD_GRUPO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRel_Prod_EstoquePGRU_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRel_Prod_EstoquePRD_SUBGRUPO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_SUBGRUPO'
      Origin = 'PRD_SUBGRUPO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRel_Prod_EstoquePSGR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PSGR_DESCRICAO'
      Origin = 'PSGR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object fdqryRel_Prod_Tabela_Preco: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select '
      '    tb_produto.prd_status,'
      '    tb_produto.prd_id,'
      '    tb_produto.prd_referencia,'
      
        '    case when not (tb_produto.prd_cod_barras is null) then tb_pr' +
        'oduto.prd_cod_barras'
      
        '         when (tb_produto.prd_cod_barras is null) then tb_produt' +
        'o.prd_id'
      '         end prd_codigo,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_caixa_master,'
      '    tb_produto.prd_qtde_caixa,'
      '    tb_produto.prd_preco_venda,    '
      '    tb_produto.prd_dt_ini_prom,'
      '    tb_produto.prd_dt_fim_prom,'
      '    tb_produto.prd_valor_prom,'
      '    tb_produto.prd_aplica_desconto,'
      '    tb_prod_grupo.pgru_descricao,'
      '    tb_prod_marca.pmar_descricao'
      'from tb_produto'
      
        '    left outer join tb_prod_grupo on (tb_produto.prd_empresa = t' +
        'b_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_g' +
        'rupo.pgru_id)'
      
        '    left outer join tb_prod_marca on (tb_produto.prd_empresa = t' +
        'b_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_m' +
        'arca.pmar_id)'
      'where '
      '   ('
      '      (tb_produto.prd_empresa = :prd_empresa)'
      '   )'
      'order by tb_produto.prd_descricao ')
    Left = 1111
    Top = 361
    ParamData = <
      item
        Name = 'PRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryRel_Prod_Tabela_PrecoPRD_STATUS: TStringField
      FieldName = 'PRD_STATUS'
      Origin = 'PRD_STATUS'
      Size = 1
    end
    object fdqryRel_Prod_Tabela_PrecoPRD_ID: TIntegerField
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRel_Prod_Tabela_PrecoPRD_CODIGO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_CODIGO'
      Origin = 'PRD_CODIGO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRel_Prod_Tabela_PrecoPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryRel_Prod_Tabela_PrecoPRD_PRECO_VENDA: TBCDField
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      Precision = 18
    end
    object fdqryRel_Prod_Tabela_PrecoPGRU_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRel_Prod_Tabela_PrecoPMAR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PMAR_DESCRICAO'
      Origin = 'PMAR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRel_Prod_Tabela_PrecoPRD_CAIXA_MASTER: TBCDField
      FieldName = 'PRD_CAIXA_MASTER'
      Origin = 'PRD_CAIXA_MASTER'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Prod_Tabela_PrecoPRD_QTDE_CAIXA: TBCDField
      FieldName = 'PRD_QTDE_CAIXA'
      Origin = 'PRD_QTDE_CAIXA'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Prod_Tabela_PrecoPRD_DT_INI_PROM: TDateField
      FieldName = 'PRD_DT_INI_PROM'
      Origin = 'PRD_DT_INI_PROM'
    end
    object fdqryRel_Prod_Tabela_PrecoPRD_DT_FIM_PROM: TDateField
      FieldName = 'PRD_DT_FIM_PROM'
      Origin = 'PRD_DT_FIM_PROM'
    end
    object fdqryRel_Prod_Tabela_PrecoPRD_VALOR_PROM: TBCDField
      FieldName = 'PRD_VALOR_PROM'
      Origin = 'PRD_VALOR_PROM'
      Precision = 18
    end
    object fdqryRel_Prod_Tabela_PrecoPRD_APLICA_DESCONTO: TStringField
      FieldName = 'PRD_APLICA_DESCONTO'
      Origin = 'PRD_APLICA_DESCONTO'
      Size = 10
    end
    object fdqryRel_Prod_Tabela_PrecoPRD_REFERENCIA: TStringField
      FieldName = 'PRD_REFERENCIA'
      Origin = 'PRD_REFERENCIA'
    end
  end
  object fdqryLISTA_PRODUTO_COMPOSICAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select '
      '    tb_produto_composicao.prdc_empresa,'
      '    tb_produto_composicao.prdc_produto,'
      '    tb_produto_composicao.prdc_materia_prima,'
      '    tb_produto_composicao.prdc_quantidade,'
      '    tb_produto_composicao.prdc_dt_inicio,'
      '    tb_produto_composicao.prdc_unidade,'
      '    tb_produto_composicao.prdc_tipo_produto,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_un_venda,'
      '    tb_produto.prd_preco_venda,'
      '    tb_produto.prd_preco_custo,'
      
        '    (tb_produto_composicao.prdc_quantidade * tb_produto.prd_prec' +
        'o_custo) as valor_total_custo,'
      
        '    (tb_produto_composicao.prdc_quantidade * tb_produto.prd_prec' +
        'o_venda) as valor_total_venda'
      'from tb_produto_composicao'
      
        '   left outer join tb_produto on (tb_produto_composicao.prdc_emp' +
        'resa = tb_produto.prd_empresa) and (tb_produto_composicao.prdc_m' +
        'ateria_prima = tb_produto.prd_id) '
      'where '
      '   ('
      '      (tb_produto_composicao.prdc_empresa = :prdc_empresa)'
      '   and '
      '      (tb_produto_composicao.prdc_produto = :prdc_produto)'
      '   )'
      
        'order by tb_produto_composicao.prdc_dt_inicio, tb_produto.prd_de' +
        'scricao ')
    Left = 567
    Top = 166
    ParamData = <
      item
        Name = 'PRDC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRDC_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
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
    object fdqryLISTA_PRODUTO_COMPOSICAOPRDC_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'PRDC_QUANTIDADE'
      Origin = 'PRDC_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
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
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      ProviderFlags = []
      ReadOnly = True
      Size = 3
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRD_PRECO_VENDA: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Pre'#231'o Venda'
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRDC_DT_INICIO: TDateField
      DisplayLabel = 'Inicio Comp.'
      FieldName = 'PRDC_DT_INICIO'
      Origin = 'PRDC_DT_INICIO'
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRDC_UNIDADE: TStringField
      DisplayLabel = 'Unidade'
      FieldName = 'PRDC_UNIDADE'
      Origin = 'PRDC_UNIDADE'
      Size = 3
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRDC_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'PRDC_TIPO_PRODUTO'
      Origin = 'PRDC_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRD_PRECO_CUSTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Pre'#231'o Custo'
      FieldName = 'PRD_PRECO_CUSTO'
      Origin = 'PRD_PRECO_CUSTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOVALOR_TOTAL_CUSTO: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Total Custo'
      FieldName = 'VALOR_TOTAL_CUSTO'
      Origin = 'VALOR_TOTAL_CUSTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOVALOR_TOTAL_VENDA: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Total Venda'
      FieldName = 'VALOR_TOTAL_VENDA'
      Origin = 'VALOR_TOTAL_VENDA'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      Precision = 18
    end
  end
  object fdqryTB_PRODUTO_COMPOSICAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select '
      '    tb_produto_composicao.prdc_empresa,'
      '    tb_produto_composicao.prdc_produto,'
      '    tb_produto_composicao.prdc_materia_prima,'
      '    tb_produto_composicao.prdc_quantidade,'
      '    tb_produto_composicao.prdc_dt_inicio,'
      '    tb_produto_composicao.prdc_unidade,'
      '    tb_produto_composicao.prdc_tipo_produto'
      'from tb_produto_composicao'
      'where '
      '   ('
      '      (tb_produto_composicao.prdc_empresa = :prdc_empresa)'
      '   and '
      '      (tb_produto_composicao.prdc_produto = :prdc_produto)'
      '   and '
      
        '      (tb_produto_composicao.prdc_materia_prima = :prdc_materia_' +
        'prima)'
      '   )')
    Left = 751
    Top = 166
    ParamData = <
      item
        Name = 'PRDC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRDC_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PRDC_MATERIA_PRIMA'
        DataType = ftInteger
        ParamType = ptInput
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
    object fdqryTB_PRODUTO_COMPOSICAOPRDC_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'PRDC_QUANTIDADE'
      Origin = 'PRDC_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_PRODUTO_COMPOSICAOPRDC_DT_INICIO: TDateField
      DisplayLabel = 'Inicio Comp.'
      FieldName = 'PRDC_DT_INICIO'
      Origin = 'PRDC_DT_INICIO'
    end
    object fdqryTB_PRODUTO_COMPOSICAOPRDC_UNIDADE: TStringField
      DisplayLabel = 'Unidade'
      FieldName = 'PRDC_UNIDADE'
      Origin = 'PRDC_UNIDADE'
      Size = 3
    end
    object fdqryTB_PRODUTO_COMPOSICAOPRDC_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'PRDC_TIPO_PRODUTO'
      Origin = 'PRDC_TIPO_PRODUTO'
      Size = 1
    end
  end
  object dsLISTA_PRODUTO_COMPOSICAO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PRODUTO_COMPOSICAO
    Left = 567
    Top = 216
  end
  object dsTB_PRODUTO_COMPOSICAO: TDataSource
    DataSet = fdqryTB_PRODUTO_COMPOSICAO
    Left = 751
    Top = 216
  end
  object fdqryLISTA_PRODUTO_PROMOCAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select '
      '    tb_produto_promocao.prdm_empresa,'
      '    tb_produto_promocao.prdm_produto,'
      '    tb_produto_promocao.prdm_sequencia,'
      '    tb_produto_promocao.prdm_qtde_ini,'
      '    tb_produto_promocao.prdm_qtde_fim,'
      '    tb_produto_promocao.prdm_valor_prom'
      'from tb_produto_promocao'
      'where '
      '   ('
      '      (tb_produto_promocao.prdm_empresa = :prdm_empresa)'
      '   and '
      '      (tb_produto_promocao.prdm_produto = :prdm_produto)'
      '   )'
      '   order by tb_produto_promocao.prdm_qtde_ini')
    Left = 88
    Top = 361
    ParamData = <
      item
        Name = 'PRDM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRDM_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PRODUTO_PROMOCAOPRDM_EMPRESA: TIntegerField
      FieldName = 'PRDM_EMPRESA'
      Origin = 'PRDM_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_PROMOCAOPRDM_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'PRDM_PRODUTO'
      Origin = 'PRDM_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_PROMOCAOPRDM_SEQUENCIA: TSmallintField
      DisplayLabel = 'Seq.'
      FieldName = 'PRDM_SEQUENCIA'
      Origin = 'PRDM_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_PROMOCAOPRDM_QTDE_INI: TBCDField
      DisplayLabel = 'Qtde Inicial'
      FieldName = 'PRDM_QTDE_INI'
      Origin = 'PRDM_QTDE_INI'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_PROMOCAOPRDM_QTDE_FIM: TBCDField
      DisplayLabel = 'Qtde Final'
      FieldName = 'PRDM_QTDE_FIM'
      Origin = 'PRDM_QTDE_FIM'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_PROMOCAOPRDM_VALOR_PROM: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'PRDM_VALOR_PROM'
      Origin = 'PRDM_VALOR_PROM'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
  end
  object dsLISTA_PRODUTO_PROMOCAO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PRODUTO_PROMOCAO
    Left = 88
    Top = 411
  end
  object fdqryTB_PRODUTO_PROMOCAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select '
      '    tb_produto_promocao.prdm_empresa,'
      '    tb_produto_promocao.prdm_produto,'
      '    tb_produto_promocao.prdm_sequencia,'
      '    tb_produto_promocao.prdm_qtde_ini,'
      '    tb_produto_promocao.prdm_qtde_fim,'
      '    tb_produto_promocao.prdm_valor_prom'
      'from tb_produto_promocao'
      'where '
      '   ('
      '      (tb_produto_promocao.prdm_empresa = :prdm_empresa)'
      '   and '
      '      (tb_produto_promocao.prdm_produto = :prdm_produto)'
      '   and '
      '      (tb_produto_promocao.prdm_sequencia = :prdm_sequencia)'
      '   )'
      '')
    Left = 243
    Top = 361
    ParamData = <
      item
        Name = 'PRDM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRDM_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PRDM_SEQUENCIA'
        DataType = ftSmallint
        ParamType = ptInput
      end>
    object fdqryTB_PRODUTO_PROMOCAOPRDM_EMPRESA: TIntegerField
      FieldName = 'PRDM_EMPRESA'
      Origin = 'PRDM_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTO_PROMOCAOPRDM_PRODUTO: TIntegerField
      FieldName = 'PRDM_PRODUTO'
      Origin = 'PRDM_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTO_PROMOCAOPRDM_SEQUENCIA: TSmallintField
      FieldName = 'PRDM_SEQUENCIA'
      Origin = 'PRDM_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTO_PROMOCAOPRDM_QTDE_INI: TBCDField
      FieldName = 'PRDM_QTDE_INI'
      Origin = 'PRDM_QTDE_INI'
      Precision = 18
    end
    object fdqryTB_PRODUTO_PROMOCAOPRDM_QTDE_FIM: TBCDField
      FieldName = 'PRDM_QTDE_FIM'
      Origin = 'PRDM_QTDE_FIM'
      Precision = 18
    end
    object fdqryTB_PRODUTO_PROMOCAOPRDM_VALOR_PROM: TBCDField
      FieldName = 'PRDM_VALOR_PROM'
      Origin = 'PRDM_VALOR_PROM'
      Precision = 18
    end
  end
  object dsTB_PRODUTO_PROMOCAO: TDataSource
    DataSet = fdqryTB_PRODUTO_PROMOCAO
    Left = 243
    Top = 411
  end
  object fdqryTB_PRODUTO_NUTRICIONAL: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select '
      '    tb_produto_nutricional.prdn_empresa,'
      '    tb_produto_nutricional.prdn_produto,'
      '    tb_produto_nutricional.prdn_porcao_qtde,'
      '    tb_produto_nutricional.prdn_porcao_un,'
      '    tb_produto_nutricional.prdn_part_int,'
      '    tb_produto_nutricional.prdn_part_decimal,'
      '    tb_produto_nutricional.prdn_med_caseria,'
      '    tb_produto_nutricional.prdn_valor_energetico,'
      '    tb_produto_nutricional.prdn_carboidrato,'
      '    tb_produto_nutricional.prdn_proteina,'
      '    tb_produto_nutricional.prdn_gordura_total,'
      '    tb_produto_nutricional.prdn_gordura_saturada,'
      '    tb_produto_nutricional.prdn_gordura_trans,'
      '    tb_produto_nutricional.prdn_fibra,'
      '    tb_produto_nutricional.prdn_sodio,'
      '    tb_produto_nutricional.prdn_descricao'
      'from tb_produto_nutricional'
      'where '
      '   ('
      '      (tb_produto_nutricional.prdn_empresa = :prdn_empresa)'
      '   and '
      '      (tb_produto_nutricional.prdn_produto = :prdn_produto)'
      '   )')
    Left = 935
    Top = 265
    ParamData = <
      item
        Name = 'PRDN_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRDN_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_PRODUTO_NUTRICIONALPRDN_EMPRESA: TIntegerField
      FieldName = 'PRDN_EMPRESA'
      Origin = 'PRDN_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTO_NUTRICIONALPRDN_PRODUTO: TIntegerField
      FieldName = 'PRDN_PRODUTO'
      Origin = 'PRDN_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTO_NUTRICIONALPRDN_PORCAO_QTDE: TIntegerField
      DisplayLabel = 'Por'#231#227'o Qtde'
      FieldName = 'PRDN_PORCAO_QTDE'
      Origin = 'PRDN_PORCAO_QTDE'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_PRODUTO_NUTRICIONALPRDN_PORCAO_UN: TIntegerField
      DisplayLabel = 'Por'#231#227'o UN'
      FieldName = 'PRDN_PORCAO_UN'
      Origin = 'PRDN_PORCAO_UN'
    end
    object fdqryTB_PRODUTO_NUTRICIONALPRDN_PART_INT: TIntegerField
      DisplayLabel = 'Parte inteira'
      FieldName = 'PRDN_PART_INT'
      Origin = 'PRDN_PART_INT'
    end
    object fdqryTB_PRODUTO_NUTRICIONALPRDN_PART_DECIMAL: TIntegerField
      DisplayLabel = 'Parte Decimal'
      FieldName = 'PRDN_PART_DECIMAL'
      Origin = 'PRDN_PART_DECIMAL'
    end
    object fdqryTB_PRODUTO_NUTRICIONALPRDN_MED_CASERIA: TIntegerField
      DisplayLabel = 'Medida Caseira'
      FieldName = 'PRDN_MED_CASERIA'
      Origin = 'PRDN_MED_CASERIA'
    end
    object fdqryTB_PRODUTO_NUTRICIONALPRDN_VALOR_ENERGETICO: TIntegerField
      DisplayLabel = 'Valor Energ'#233'tico'
      DisplayWidth = 10
      FieldName = 'PRDN_VALOR_ENERGETICO'
      Origin = 'PRDN_VALOR_ENERGETICO'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_PRODUTO_NUTRICIONALPRDN_CARBOIDRATO: TBCDField
      DisplayLabel = 'Carboidrato'
      FieldName = 'PRDN_CARBOIDRATO'
      Origin = 'PRDN_CARBOIDRATO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_PRODUTO_NUTRICIONALPRDN_PROTEINA: TBCDField
      DisplayLabel = 'Prote'#237'na'
      FieldName = 'PRDN_PROTEINA'
      Origin = 'PRDN_PROTEINA'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_PRODUTO_NUTRICIONALPRDN_GORDURA_TOTAL: TBCDField
      DisplayLabel = 'Gordura Total'
      FieldName = 'PRDN_GORDURA_TOTAL'
      Origin = 'PRDN_GORDURA_TOTAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_PRODUTO_NUTRICIONALPRDN_GORDURA_SATURADA: TBCDField
      DisplayLabel = 'Gordura Saturada'
      FieldName = 'PRDN_GORDURA_SATURADA'
      Origin = 'PRDN_GORDURA_SATURADA'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_PRODUTO_NUTRICIONALPRDN_GORDURA_TRANS: TBCDField
      DisplayLabel = 'Gordura Trans'
      FieldName = 'PRDN_GORDURA_TRANS'
      Origin = 'PRDN_GORDURA_TRANS'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_PRODUTO_NUTRICIONALPRDN_FIBRA: TBCDField
      DisplayLabel = 'Fibra Alimentar'
      FieldName = 'PRDN_FIBRA'
      Origin = 'PRDN_FIBRA'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_PRODUTO_NUTRICIONALPRDN_SODIO: TBCDField
      DisplayLabel = 'S'#243'dio'
      FieldName = 'PRDN_SODIO'
      Origin = 'PRDN_SODIO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_PRODUTO_NUTRICIONALPRDN_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Nutricional'
      FieldName = 'PRDN_DESCRICAO'
      Origin = 'PRDN_DESCRICAO'
      Size = 100
    end
  end
  object dsTB_PRODUTO_NUTRICIONAL: TDataSource
    DataSet = fdqryTB_PRODUTO_NUTRICIONAL
    Left = 935
    Top = 313
  end
  object fdqryRel_Prod_Promocao_Qtde: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select '
      '    tb_produto_promocao.prdm_empresa,'
      '    tb_produto_promocao.prdm_produto,'
      '    tb_produto_promocao.prdm_qtde_ini,'
      '    tb_produto_promocao.prdm_qtde_fim,'
      '    tb_produto_promocao.prdm_valor_prom'
      'from tb_produto_promocao'
      'where '
      '   ('
      '      (tb_produto_promocao.prdm_empresa = :prdm_empresa)'
      '   and '
      '      (tb_produto_promocao.prdm_produto = :prdm_produto)'
      '   )'
      'order by tb_produto_promocao.prdm_sequencia')
    Left = 1111
    Top = 512
    ParamData = <
      item
        Name = 'PRDM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PRDM_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryRel_Prod_Promocao_QtdePRDM_EMPRESA: TIntegerField
      FieldName = 'PRDM_EMPRESA'
      Origin = 'PRDM_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRel_Prod_Promocao_QtdePRDM_PRODUTO: TIntegerField
      FieldName = 'PRDM_PRODUTO'
      Origin = 'PRDM_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRel_Prod_Promocao_QtdePRDM_QTDE_INI: TBCDField
      FieldName = 'PRDM_QTDE_INI'
      Origin = 'PRDM_QTDE_INI'
      Precision = 18
    end
    object fdqryRel_Prod_Promocao_QtdePRDM_QTDE_FIM: TBCDField
      FieldName = 'PRDM_QTDE_FIM'
      Origin = 'PRDM_QTDE_FIM'
      Precision = 18
    end
    object fdqryRel_Prod_Promocao_QtdePRDM_VALOR_PROM: TBCDField
      FieldName = 'PRDM_VALOR_PROM'
      Origin = 'PRDM_VALOR_PROM'
      Precision = 18
    end
  end
  object fdqryLISTA_PROD_TABELA_SERV: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select '
      '    tb_prod_tabela_serv.pts_empresa,'
      '    tb_prod_tabela_serv.pts_id,'
      '    tb_prod_tabela_serv.pts_produto,'
      '    tb_prod_tabela_serv.pts_sequencia,'
      '    tb_prod_tabela_serv.pts_tipo_servico,'
      '    tb_prod_tabela_serv.pts_valor,'
      '    tb_tipo_servico.tps_descricao'
      'from tb_prod_tabela_serv'
      
        '   left outer join tb_tipo_servico on (tb_prod_tabela_serv.pts_e' +
        'mpresa = tb_tipo_servico.tps_empresa) and (tb_prod_tabela_serv.p' +
        'ts_tipo_servico = tb_tipo_servico.tps_id)'
      'where '
      '   ('
      '      (tb_prod_tabela_serv.pts_empresa = :pts_empresa)'
      '    and'
      '      (tb_prod_tabela_serv.pts_produto = :pts_produto)'
      '   )'
      'order by tb_prod_tabela_serv.pts_sequencia')
    Left = 383
    Top = 361
    ParamData = <
      item
        Name = 'PTS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PTS_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PROD_TABELA_SERVPTS_EMPRESA: TIntegerField
      FieldName = 'PTS_EMPRESA'
      Origin = 'PTS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PROD_TABELA_SERVPTS_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PTS_ID'
      Origin = 'PTS_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PROD_TABELA_SERVPTS_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'PTS_PRODUTO'
      Origin = 'PTS_PRODUTO'
    end
    object fdqryLISTA_PROD_TABELA_SERVPTS_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'PTS_SEQUENCIA'
      Origin = 'PTS_SEQUENCIA'
    end
    object fdqryLISTA_PROD_TABELA_SERVPTS_TIPO_SERVICO: TIntegerField
      DisplayLabel = 'Tipo Servi'#231'o'
      FieldName = 'PTS_TIPO_SERVICO'
      Origin = 'PTS_TIPO_SERVICO'
    end
    object fdqryLISTA_PROD_TABELA_SERVPTS_VALOR: TBCDField
      DisplayLabel = 'Pre'#231'o Servi'#231'o'
      FieldName = 'PTS_VALOR'
      Origin = 'PTS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PROD_TABELA_SERVTPS_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Tipo Servi'#231'o'
      FieldName = 'TPS_DESCRICAO'
      Origin = 'TPS_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object fdqryTB_PROD_TABELA_SERV: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select '
      '    tb_prod_tabela_serv.pts_empresa,'
      '    tb_prod_tabela_serv.pts_id,'
      '    tb_prod_tabela_serv.pts_produto,'
      '    tb_prod_tabela_serv.pts_sequencia,'
      '    tb_prod_tabela_serv.pts_tipo_servico,'
      '    tb_prod_tabela_serv.pts_valor'
      'from tb_prod_tabela_serv'
      'where '
      '   ('
      '      (tb_prod_tabela_serv.pts_empresa = :pts_empresa)'
      '   and '
      '      (tb_prod_tabela_serv.pts_id = :pts_id)'
      '   )')
    Left = 567
    Top = 361
    ParamData = <
      item
        Name = 'PTS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PTS_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_PROD_TABELA_SERVPTS_EMPRESA: TIntegerField
      FieldName = 'PTS_EMPRESA'
      Origin = 'PTS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PROD_TABELA_SERVPTS_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PTS_ID'
      Origin = 'PTS_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PROD_TABELA_SERVPTS_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'PTS_PRODUTO'
      Origin = 'PTS_PRODUTO'
    end
    object fdqryTB_PROD_TABELA_SERVPTS_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'PTS_SEQUENCIA'
      Origin = 'PTS_SEQUENCIA'
    end
    object fdqryTB_PROD_TABELA_SERVPTS_TIPO_SERVICO: TIntegerField
      DisplayLabel = 'Tipo Servi'#231'o'
      FieldName = 'PTS_TIPO_SERVICO'
      Origin = 'PTS_TIPO_SERVICO'
    end
    object fdqryTB_PROD_TABELA_SERVPTS_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'PTS_VALOR'
      Origin = 'PTS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
  end
  object dsLISTA_PROD_TABELA_SERV: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PROD_TABELA_SERV
    Left = 247
    Top = 171
  end
  object dsTB_PROD_TABELA_SERV: TDataSource
    DataSet = fdqryTB_PROD_TABELA_SERV
    Left = 567
    Top = 411
  end
  object fdqryLISTA_PRODUTO_ALTERAR: TFDQuery
    FilterOptions = [foCaseInsensitive]
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    FetchOptions.AssignedValues = [evMode]
    SQL.Strings = (
      'select '
      '    tb_produto.prd_empresa,'
      '    tb_produto.prd_id,'
      '    tb_produto.prd_status,'
      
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
      '    tb_produto.prd_un_compra,'
      '    tb_produto.prd_preco_custo,'
      '    tb_produto.prd_un_venda,'
      '    tb_produto.prd_lucro,'
      '    tb_produto.prd_preco_venda,'
      '    tb_produto.prd_foto,'
      '    tb_produto.prd_ncm,'
      '    tb_produto.prd_selecionado,'
      '    tb_produto.prd_ligacao,'
      '    tb_produto.prd_peso_liquido,'
      '    tb_produto.prd_peso_bruto,'
      '    tb_produto.prd_controla_estoque,'
      '    tb_produto.prd_estoque_minimo,'
      '    tb_produto.prd_tipo_produto,'
      
        '    tb_prod_grupo.pgru_descricao,                               ' +
        '                      '
      '    tb_prod_marca.pmar_descricao, '
      '    tb_produto_tributo.prdt_cest,'
      '    tb_produto_tributo.prdt_icms_cst,'
      '    tb_produto_tributo.prdt_icms_csosn,'
      '    tb_produto_tributo.prdt_icms_aliq,'
      '    tb_produto_tributo.prdt_grupo_trib,'
      '    tb_produto_tributo.prdt_tipo_produto,        '
      
        '    tb_produto_tributo.prdt_tributacao_ecf,                     ' +
        '                         '
      '    tb_prod_ligacao.plig_descricao'
      'from tb_produto'
      
        '   left outer join tb_prod_ligacao on (tb_produto.prd_empresa = ' +
        'tb_prod_ligacao.plig_empresa) and (tb_produto.prd_ligacao = tb_p' +
        'rod_ligacao.plig_id)                                            ' +
        '                  '
      
        '   left outer join tb_prod_grupo on (tb_produto.prd_grupo = tb_p' +
        'rod_grupo.pgru_id) and (tb_produto.prd_empresa = tb_prod_grupo.p' +
        'gru_empresa) '
      
        '   left outer join tb_prod_marca on (tb_produto.prd_marca = tb_p' +
        'rod_marca.pmar_id) and (tb_produto.prd_empresa = tb_prod_marca.p' +
        'mar_empresa) '
      
        '   left outer join tb_produto_tributo on (tb_produto.prd_empresa' +
        ' = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_' +
        'produto_tributo.prdt_produto)'
      ' where'
      '   ('
      '      (tb_produto.prd_empresa = :prd_empresa)'
      '   )'
      'order by tb_produto.prd_descricao ')
    Left = 567
    Top = 265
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
    object fdqryLISTA_PRODUTO_ALTERARPRD_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PRD_STATUS'
      Origin = 'PRD_STATUS'
      Size = 1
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
    object fdqryLISTA_PRODUTO_ALTERARPRD_UN_COMPRA: TStringField
      DisplayLabel = 'UN Compra'
      FieldName = 'PRD_UN_COMPRA'
      Origin = 'PRD_UN_COMPRA'
      Size = 3
    end
    object fdqryLISTA_PRODUTO_ALTERARPRD_PRECO_CUSTO: TBCDField
      DisplayLabel = 'Pre'#231'o Custo'
      FieldName = 'PRD_PRECO_CUSTO'
      Origin = 'PRD_PRECO_CUSTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_ALTERARPRD_UN_VENDA: TStringField
      DisplayLabel = 'UN Venda'
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 3
    end
    object fdqryLISTA_PRODUTO_ALTERARPRD_PRECO_VENDA: TBCDField
      DisplayLabel = 'Pre'#231'o Venda'
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_ALTERARPRD_FOTO: TStringField
      FieldName = 'PRD_FOTO'
      Origin = 'PRD_FOTO'
      Size = 500
    end
    object fdqryLISTA_PRODUTO_ALTERARPRD_LUCRO: TBCDField
      DisplayLabel = 'Markup(%)'
      FieldName = 'PRD_LUCRO'
      Origin = 'PRD_LUCRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ALTERARPRD_NCM: TStringField
      DisplayLabel = 'NCM'
      FieldName = 'PRD_NCM'
      Origin = 'PRD_NCM'
      Size = 8
    end
    object fdqryLISTA_PRODUTO_ALTERARPRD_LIGACAO: TIntegerField
      DisplayLabel = 'Liga'#231#227'o'
      FieldName = 'PRD_LIGACAO'
      Origin = 'PRD_LIGACAO'
    end
    object fdqryLISTA_PRODUTO_ALTERARPRD_PESO_LIQUIDO: TBCDField
      DisplayLabel = 'Peso liq'
      FieldName = 'PRD_PESO_LIQUIDO'
      Origin = 'PRD_PESO_LIQUIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_PRODUTO_ALTERARPRD_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'PRD_PESO_BRUTO'
      Origin = 'PRD_PESO_BRUTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_PRODUTO_ALTERARPRD_CONTROLA_ESTOQUE: TStringField
      FieldName = 'PRD_CONTROLA_ESTOQUE'
      Origin = 'PRD_CONTROLA_ESTOQUE'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ALTERARPRD_ESTOQUE_MINIMO: TIntegerField
      DisplayLabel = 'Estoque M'#237'nimo'
      FieldName = 'PRD_ESTOQUE_MINIMO'
      Origin = 'PRD_ESTOQUE_MINIMO'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
    end
    object fdqryLISTA_PRODUTO_ALTERARPRD_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'PRD_TIPO_PRODUTO'
      Origin = 'PRD_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ALTERARPRDT_ICMS_CST: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cst'
      FieldName = 'PRDT_ICMS_CST'
      Origin = 'PRDT_ICMS_CST'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ALTERARPRDT_ICMS_CSOSN: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'CSOSN'
      FieldName = 'PRDT_ICMS_CSOSN'
      Origin = 'PRDT_ICMS_CSOSN'
      ProviderFlags = []
      ReadOnly = True
      Size = 4
    end
    object fdqryLISTA_PRODUTO_ALTERARPRDT_ICMS_ALIQ: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Icms Aliq'
      FieldName = 'PRDT_ICMS_ALIQ'
      Origin = 'PRDT_ICMS_ALIQ'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ALTERARPRDT_GRUPO_TRIB: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Grupo Trib.'
      FieldName = 'PRDT_GRUPO_TRIB'
      Origin = 'PRDT_GRUPO_TRIB'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PRODUTO_ALTERARPGRU_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Grupo '
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PRODUTO_ALTERARPMAR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Marca'
      FieldName = 'PMAR_DESCRICAO'
      Origin = 'PMAR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PRODUTO_ALTERARPRDT_CEST: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'CEST'
      FieldName = 'PRDT_CEST'
      Origin = 'PRDT_CEST'
      ProviderFlags = []
      ReadOnly = True
      Size = 7
    end
    object fdqryLISTA_PRODUTO_ALTERARPRDT_TIPO_PRODUTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_TIPO_PRODUTO'
      Origin = 'PRDT_TIPO_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ALTERARPLIG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Liga'#231#227'o'
      FieldName = 'PLIG_DESCRICAO'
      Origin = 'PLIG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PRODUTO_ALTERARPRD_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_ALTERARPRD_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'PRD_SELECIONADO'
      Origin = 'PRD_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ALTERARPRDT_TRIBUTACAO_ECF: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tributa'#231#227'o ECF'
      FieldName = 'PRDT_TRIBUTACAO_ECF'
      Origin = 'PRDT_TRIBUTACAO_ECF'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
  end
  object dsLISTA_PRODUTO_ALTERAR: TDataSource
    DataSet = fdqryLISTA_PRODUTO_ALTERAR
    Left = 751
    Top = 265
  end
  object fdmtbPRODUTO_ALTERAR: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 567
    Top = 313
    object fdmtbPRODUTO_ALTERARPRD_STATUS: TStringField
      FieldName = 'PRD_STATUS'
      Size = 1
    end
    object fdmtbPRODUTO_ALTERARPRD_GRUPO: TIntegerField
      FieldName = 'PRD_GRUPO'
    end
    object fdmtbPRODUTO_ALTERARPRD_SUB_GRUPO: TIntegerField
      FieldName = 'PRD_SUB_GRUPO'
    end
    object fdmtbPRODUTO_ALTERARPRD_NCM: TStringField
      DisplayLabel = 'NCM'
      FieldName = 'PRD_NCM'
      Origin = 'PRD_NCM'
      Size = 8
    end
    object fdmtbPRODUTO_ALTERARPRDT_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'PRDT_TIPO_PRODUTO'
      Origin = 'PRDT_TIPO_PRODUTO'
      Size = 2
    end
    object fdmtbPRODUTO_ALTERARPRDT_ICMS_CST: TStringField
      DisplayLabel = 'ICMS CST'
      FieldName = 'PRDT_ICMS_CST'
      Origin = 'PRDT_ICMS_CST'
      Size = 2
    end
    object fdmtbPRODUTO_ALTERARPRDT_ICMS_ALIQ: TBCDField
      DisplayLabel = 'ICMS Al'#237'quota'
      FieldName = 'PRDT_ICMS_ALIQ'
      Origin = 'PRDT_ICMS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdmtbPRODUTO_ALTERARPRDT_IPI_CST: TStringField
      DisplayLabel = 'IPI CST'
      FieldName = 'PRDT_IPI_CST'
      Origin = 'PRDT_IPI_CST'
      Size = 2
    end
    object fdmtbPRODUTO_ALTERARPRDT_IPI_ALIQ: TBCDField
      DisplayLabel = 'IPI Al'#237'quota'
      FieldName = 'PRDT_IPI_ALIQ'
      Origin = 'PRDT_IPI_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdmtbPRODUTO_ALTERARPRDT_PIS_CST_SAI: TStringField
      DisplayLabel = 'PIS CST Sa'#237'da'
      FieldName = 'PRDT_PIS_CST_SAI'
      Origin = 'PRDT_PIS_CST_SAI'
      Size = 2
    end
    object fdmtbPRODUTO_ALTERARPRDT_PIS_NAT: TStringField
      DisplayLabel = 'Nat. PIS'
      FieldName = 'PRDT_PIS_NAT'
      Origin = 'PRDT_PIS_NAT'
      Size = 3
    end
    object fdmtbPRODUTO_ALTERARPRDT_PIS_ALIQ_SAI: TBCDField
      DisplayLabel = 'PIS Al'#237'quota Sa'#237'da'
      FieldName = 'PRDT_PIS_ALIQ_SAI'
      Origin = 'PRDT_PIS_ALIQ_SAI'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdmtbPRODUTO_ALTERARPRDT_PIS_CST_ENT: TStringField
      DisplayLabel = 'PIS CST Entrada'
      FieldName = 'PRDT_PIS_CST_ENT'
      Origin = 'PRDT_PIS_CST_ENT'
      Size = 2
    end
    object fdmtbPRODUTO_ALTERARPRDT_PIS_ALIQ_ENT: TBCDField
      DisplayLabel = 'PIS Al'#237'quota Entrada'
      FieldName = 'PRDT_PIS_ALIQ_ENT'
      Origin = 'PRDT_PIS_ALIQ_ENT'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdmtbPRODUTO_ALTERARPRDT_CONFINS_CST_SAI: TStringField
      DisplayLabel = 'COFINS CST Sa'#237'da'
      FieldName = 'PRDT_CONFINS_CST_SAI'
      Origin = 'PRDT_CONFINS_CST_SAI'
      Size = 2
    end
    object fdmtbPRODUTO_ALTERARPRDT_CONFINS_NAT: TStringField
      DisplayLabel = 'Nat. COFINS'
      FieldName = 'PRDT_CONFINS_NAT'
      Origin = 'PRDT_CONFINS_NAT'
      Size = 3
    end
    object fdmtbPRODUTO_ALTERARPRDT_CONFINS_ALIQ_SAI: TBCDField
      DisplayLabel = 'COFINS Al'#237'quota Sa'#237'da'
      FieldName = 'PRDT_CONFINS_ALIQ_SAI'
      Origin = 'PRDT_CONFINS_ALIQ_SAI'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdmtbPRODUTO_ALTERARPRDT_CONFINS_CST_ENT: TStringField
      DisplayLabel = 'COFINS CST Entrada'
      FieldName = 'PRDT_CONFINS_CST_ENT'
      Origin = 'PRDT_CONFINS_CST_ENT'
      Size = 2
    end
    object fdmtbPRODUTO_ALTERARPRDT_CONFINS_ALIQ_ENT: TBCDField
      DisplayLabel = 'COFINS Al'#237'quota Entrada'
      FieldName = 'PRDT_CONFINS_ALIQ_ENT'
      Origin = 'PRDT_CONFINS_ALIQ_ENT'
      Precision = 18
      Size = 2
    end
    object fdmtbPRODUTO_ALTERARPRDT_ICMS_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'PRDT_ICMS_ORIGEM'
      Origin = 'PRDT_ICMS_ORIGEM'
      Size = 1
    end
    object fdmtbPRODUTO_ALTERARPRDT_ICMS_CSOSN: TStringField
      DisplayLabel = 'CSOSN'
      FieldName = 'PRDT_ICMS_CSOSN'
      Origin = 'PRDT_ICMS_CSOSN'
      Size = 4
    end
    object fdmtbPRODUTO_ALTERARPRDT_ICMS_ALIQ_CRED: TBCDField
      DisplayLabel = 'ICMS Al'#237'quota Cr'#233'dito'
      FieldName = 'PRDT_ICMS_ALIQ_CRED'
      Origin = 'PRDT_ICMS_ALIQ_CRED'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdmtbPRODUTO_ALTERARPRDT_ICMS_MVA: TBCDField
      DisplayLabel = 'MVA'
      FieldName = 'PRDT_ICMS_MVA'
      Origin = 'PRDT_ICMS_MVA'
      Precision = 18
      Size = 2
    end
    object fdmtbPRODUTO_ALTERARPRDT_TRIBUTACAO_ECF: TStringField
      DisplayLabel = 'Tributa'#231#227'o ECF'
      FieldName = 'PRDT_TRIBUTACAO_ECF'
      Origin = 'PRDT_TRIBUTACAO_ECF'
      Size = 1
    end
    object fdmtbPRODUTO_ALTERARPRDT_ICMS_MOD_BC: TStringField
      DisplayLabel = 'Mod. BC. ICMS'
      FieldName = 'PRDT_ICMS_MOD_BC'
      Origin = 'PRDT_ICMS_MOD_BC'
      Size = 1
    end
    object fdmtbPRODUTO_ALTERARPRDT_ICMS_RED_BC: TBCDField
      DisplayLabel = 'Red. BC ICMS'
      FieldName = 'PRDT_ICMS_RED_BC'
      Origin = 'PRDT_ICMS_RED_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdmtbPRODUTO_ALTERARPRDT_ICMS_ST_MOD_BC: TIntegerField
      DisplayLabel = 'Mod. BC. ST'
      FieldName = 'PRDT_ICMS_ST_MOD_BC'
      Origin = 'PRDT_ICMS_ST_MOD_BC'
    end
    object fdmtbPRODUTO_ALTERARPRDT_ICMS_ST_ALIQ: TBCDField
      DisplayLabel = 'Aliq. ST'
      FieldName = 'PRDT_ICMS_ST_ALIQ'
      Origin = 'PRDT_ICMS_ST_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdmtbPRODUTO_ALTERARPRDT_ICMS_ST_RED_BC: TBCDField
      DisplayLabel = 'Red. BC. ST'
      FieldName = 'PRDT_ICMS_ST_RED_BC'
      Origin = 'PRDT_ICMS_ST_RED_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdmtbPRODUTO_ALTERARPRDT_GRUPO_TRIB: TIntegerField
      DisplayLabel = 'Grupo Tributa'#231#227'o'
      FieldName = 'PRDT_GRUPO_TRIB'
      Origin = 'PRDT_GRUPO_TRIB'
    end
    object fdmtbPRODUTO_ALTERARPRDT_CEST: TStringField
      FieldName = 'PRDT_CEST'
      Origin = 'PRDT_CEST'
      Size = 7
    end
    object fdmtbPRODUTO_ALTERARPRDT_CEST_NCM: TStringField
      DisplayLabel = 'CEST NCM'
      FieldName = 'PRDT_CEST_NCM'
      Origin = 'PRDT_CEST_NCM'
      Size = 8
    end
    object fdmtbPRODUTO_ALTERARPRD_MARCA: TIntegerField
      FieldName = 'PRD_MARCA'
    end
    object fdmtbPRODUTO_ALTERARPRD_PRECO_ACAO: TStringField
      FieldKind = fkInternalCalc
      FieldName = 'PRD_PRECO_ACAO'
    end
    object fdmtbPRODUTO_ALTERARPRD_PRECO_VALOR: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'PRD_PRECO_VALOR'
    end
    object fdmtbPRODUTO_ALTERARPRDT_FCP_ST_ALIQ: TBCDField
      DisplayLabel = 'FCP ST (%)'
      FieldName = 'PRDT_FCP_ST_ALIQ'
      Origin = 'PRDT_FCP_ST_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdmtbPRODUTO_ALTERARPRDT_FCP_ALIQ: TBCDField
      DisplayLabel = 'FCP (%)'
      FieldName = 'PRDT_FCP_ALIQ'
      Origin = 'PRDT_FCP_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsPRODUTO_ALTERAR: TDataSource
    DataSet = fdmtbPRODUTO_ALTERAR
    Left = 751
    Top = 313
  end
  object fdqryRel_Prod_Conversao: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select '
      '    tb_produto_unidade.prdu_empresa,'
      '    tb_produto_unidade.prdu_produto,'
      '    tb_produto_unidade.prdu_sequencia,'
      '    tb_produto_unidade.prdu_unidade,'
      '    tb_produto_unidade.prdu_fator_conversao,'
      '    tb_produto_unidade.prdu_quantidade,'
      '    tb_produto_unidade.prdu_preco_venda,'
      '    tb_unidade_medida.un_descricao'
      'from tb_produto_unidade'
      
        '   left outer join tb_unidade_medida on (tb_produto_unidade.prdu' +
        '_unidade = tb_unidade_medida.un_sigla)'
      'where '
      '   ('
      '      (tb_produto_unidade.prdu_empresa = :prdu_empresa)'
      '   and '
      '      (tb_produto_unidade.prdu_produto = :prdu_produto)'
      '   '
      '   )'
      'order by tb_produto_unidade.prdu_sequencia')
    Left = 1111
    Top = 560
    ParamData = <
      item
        Name = 'PRDU_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PRDU_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryRel_Prod_ConversaoPRDU_EMPRESA: TIntegerField
      FieldName = 'PRDU_EMPRESA'
      Origin = 'PRDU_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRel_Prod_ConversaoPRDU_PRODUTO: TIntegerField
      FieldName = 'PRDU_PRODUTO'
      Origin = 'PRDU_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRel_Prod_ConversaoPRDU_SEQUENCIA: TIntegerField
      FieldName = 'PRDU_SEQUENCIA'
      Origin = 'PRDU_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRel_Prod_ConversaoPRDU_UNIDADE: TStringField
      FieldName = 'PRDU_UNIDADE'
      Origin = 'PRDU_UNIDADE'
      Size = 3
    end
    object fdqryRel_Prod_ConversaoPRDU_FATOR_CONVERSAO: TStringField
      FieldName = 'PRDU_FATOR_CONVERSAO'
      Origin = 'PRDU_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryRel_Prod_ConversaoPRDU_QUANTIDADE: TBCDField
      FieldName = 'PRDU_QUANTIDADE'
      Origin = 'PRDU_QUANTIDADE'
      Precision = 18
    end
    object fdqryRel_Prod_ConversaoPRDU_PRECO_VENDA: TBCDField
      FieldName = 'PRDU_PRECO_VENDA'
      Origin = 'PRDU_PRECO_VENDA'
      Precision = 18
    end
    object fdqryRel_Prod_ConversaoUN_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'UN_DESCRICAO'
      Origin = 'UN_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object fdqryPESQUISA_PRODUTO_ESTOQUE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    FetchOptions.AssignedValues = [evMode, evRecsSkip, evRecsMax, evRowsetSize, evAutoClose, evRecordCountMode, evUnidirectional, evCursorKind, evAutoFetchAll]
    FetchOptions.RecsSkip = 1
    SQL.Strings = (
      'select '
      '    tb_produto.prd_empresa,'
      '    tb_produto.prd_id,'
      '    tb_produto.prd_referencia,'
      
        '    (select first 1 tb_prod_codigo_barras.prdc_cod_barras from t' +
        'b_prod_codigo_barras '
      
        '      where (tb_prod_codigo_barras.prdc_empresa = :prd_empresa) ' +
        '                     '
      
        '      and (tb_prod_codigo_barras.prdc_produto = tb_produto.prd_i' +
        'd)                   '
      
        '      and (tb_prod_codigo_barras.prdc_principal =  '#39'S'#39')         ' +
        '                   '
      
        '     ) as prd_cod_barras,                                       ' +
        '                    '
      ''
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_grupo,'
      '    tb_produto.prd_subgrupo,'
      '    tb_produto.prd_marca,'
      '    tb_produto.prd_un_compra,'
      '    tb_produto.prd_preco_custo,'
      '    tb_produto.prd_un_venda,'
      '    tb_produto.prd_preco_venda,'
      '    tb_produto.prd_tipo_produto,   '
      '    tb_produto.prd_status,'
      '    tb_produto.prd_lucro,'
      '    tb_produto.prd_estoque,'
      '    tb_produto.prd_estoque_nf,'
      '    tb_produto.prd_estoque_minimo,'
      '    tb_prod_grupo.pgru_descricao,'
      '    tb_prod_marca.pmar_descricao'
      'from tb_produto'
      
        '  left outer join tb_prod_grupo on (tb_produto.prd_grupo = tb_pr' +
        'od_grupo.pgru_id) and (tb_produto.prd_empresa = tb_prod_grupo.pg' +
        'ru_empresa) '
      
        '  left outer join tb_prod_marca on (tb_produto.prd_marca = tb_pr' +
        'od_marca.pmar_id) and (tb_produto.prd_empresa = tb_prod_marca.pm' +
        'ar_empresa) '
      'where'
      '  (tb_produto.prd_empresa = :prd_empresa)'
      ' and '
      '  (tb_produto.prd_status <> '#39'I'#39')  '
      'order by tb_produto.prd_descricao')
    Left = 1111
    Top = 166
    ParamData = <
      item
        Name = 'PRD_EMPRESA'
        DataType = ftString
        ParamType = ptInput
        Value = '1'
      end>
    object fdqryPESQUISA_PRODUTO_ESTOQUEPRD_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PRD_STATUS'
      Origin = 'PRD_STATUS'
      Size = 1
    end
    object fdqryPESQUISA_PRODUTO_ESTOQUEPRD_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      DisplayWidth = 10
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_PRODUTO_ESTOQUEPRD_REFERENCIA: TStringField
      DisplayLabel = 'Refer'#234'ncia'
      FieldName = 'PRD_REFERENCIA'
      Origin = 'PRD_REFERENCIA'
    end
    object fdqry5: TStringField
      DisplayLabel = 'C'#243'digo Barras'
      DisplayWidth = 18
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
    end
    object fdqryPESQUISA_PRODUTO_ESTOQUEPRD_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      DisplayWidth = 60
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqry4: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo Produto'
      DisplayWidth = 15
      FieldName = 'PRD_TIPO_PRODUTO'
      Origin = 'PRD_TIPO_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 1
    end
    object fdqry6: TStringField
      DisplayLabel = 'UN '
      DisplayWidth = 4
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 3
    end
    object fdqryPESQUISA_PRODUTO_ESTOQUEPRD_PRECO_VENDA: TBCDField
      DisplayLabel = 'Pre'#231'o Venda'
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryPESQUISA_PRODUTO_ESTOQUEPRD_LUCRO: TBCDField
      DisplayLabel = 'Markup(%)'
      FieldName = 'PRD_LUCRO'
      Origin = 'PRD_LUCRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_PRODUTO_ESTOQUEPRD_UN_COMPRA: TStringField
      DisplayLabel = 'Un. Compra'
      FieldName = 'PRD_UN_COMPRA'
      Origin = 'PRD_UN_COMPRA'
      Size = 3
    end
    object fdqryPESQUISA_PRODUTO_ESTOQUEPRD_PRECO_CUSTO: TBCDField
      DisplayLabel = 'Pre'#231'o Compra'
      FieldName = 'PRD_PRECO_CUSTO'
      Origin = 'PRD_PRECO_CUSTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryPESQUISA_PRODUTO_ESTOQUEPGRU_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Grupo'
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryPESQUISA_PRODUTO_ESTOQUEPMAR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Marca'
      FieldName = 'PMAR_DESCRICAO'
      Origin = 'PMAR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryPESQUISA_PRODUTO_ESTOQUEPRD_ESTOQUE_MINIMO: TIntegerField
      DisplayLabel = 'Estoque M'#237'nimo'
      FieldName = 'PRD_ESTOQUE_MINIMO'
      Origin = 'PRD_ESTOQUE_MINIMO'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
    end
    object fdqryPESQUISA_PRODUTO_ESTOQUEPRD_ESTOQUE: TBCDField
      DisplayLabel = 'Estoque Dep'#243'sito'
      FieldName = 'PRD_ESTOQUE'
      Origin = 'PRD_ESTOQUE'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
    end
    object fdqryPESQUISA_PRODUTO_ESTOQUEPRD_ESTOQUE_NF: TBCDField
      DisplayLabel = 'Estoque Loja'
      FieldName = 'PRD_ESTOQUE_NF'
      Origin = 'PRD_ESTOQUE_NF'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
    end
  end
  object fdqryREL_PROD_COMPOSICAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select '
      '    tb_produto_composicao.prdc_empresa,'
      '    tb_produto_composicao.prdc_produto,'
      '    tb_produto_composicao.prdc_materia_prima,'
      '    tb_produto_composicao.prdc_quantidade,'
      '    tb_produto_composicao.prdc_unidade,'
      '    tb_produto_composicao.prdc_tipo_produto,'
      '    tb_produto_composicao.prdc_dt_inicio,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_preco_custo,'
      '    tb_prod_grupo.pgru_descricao,'
      '    tb_prod_marca.pmar_descricao,'
      '    (tb_materia_prima.prd_descricao) as prd_descricao_mat_prima'
      'from tb_produto_composicao'
      
        '   left outer join tb_produto on (tb_produto_composicao.prdc_emp' +
        'resa = tb_produto.prd_empresa) and (tb_produto_composicao.prdc_p' +
        'roduto = tb_produto.prd_id)'
      
        '   left outer join tb_prod_grupo on (tb_produto.prd_grupo = tb_p' +
        'rod_grupo.pgru_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_marca = tb_p' +
        'rod_marca.pmar_id)'
      
        '   left outer join tb_produto tb_materia_prima on (tb_produto_co' +
        'mposicao.prdc_empresa = tb_materia_prima.prd_empresa) and (tb_pr' +
        'oduto_composicao.prdc_materia_prima = tb_materia_prima.prd_id)'
      'where'
      '   ('
      '      (tb_produto_composicao.prdc_empresa = :prdc_empresa)'
      '   )')
    Left = 751
    Top = 361
    ParamData = <
      item
        Name = 'PRDC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryREL_PROD_COMPOSICAOPRDC_EMPRESA: TIntegerField
      FieldName = 'PRDC_EMPRESA'
      Origin = 'PRDC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_PROD_COMPOSICAOPRDC_PRODUTO: TIntegerField
      FieldName = 'PRDC_PRODUTO'
      Origin = 'PRDC_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_PROD_COMPOSICAOPRDC_MATERIA_PRIMA: TIntegerField
      FieldName = 'PRDC_MATERIA_PRIMA'
      Origin = 'PRDC_MATERIA_PRIMA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_PROD_COMPOSICAOPRDC_QUANTIDADE: TBCDField
      FieldName = 'PRDC_QUANTIDADE'
      Origin = 'PRDC_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryREL_PROD_COMPOSICAOPRDC_UNIDADE: TStringField
      FieldName = 'PRDC_UNIDADE'
      Origin = 'PRDC_UNIDADE'
      Size = 3
    end
    object fdqryREL_PROD_COMPOSICAOPRDC_TIPO_PRODUTO: TStringField
      FieldName = 'PRDC_TIPO_PRODUTO'
      Origin = 'PRDC_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryREL_PROD_COMPOSICAOPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_PROD_COMPOSICAOPGRU_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_PROD_COMPOSICAOPMAR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PMAR_DESCRICAO'
      Origin = 'PMAR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_PROD_COMPOSICAOPRD_DESCRICAO_MAT_PRIMA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO_MAT_PRIMA'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_PROD_COMPOSICAOPRD_PRECO_CUSTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PRECO_CUSTO'
      Origin = 'PRD_PRECO_CUSTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryREL_PROD_COMPOSICAOPRDC_DT_INICIO: TDateField
      FieldName = 'PRDC_DT_INICIO'
      Origin = 'PRDC_DT_INICIO'
    end
  end
  object frxdbREL_PROD_COMPOSICAO: TfrxDBDataset
    UserName = 'frxDBREL_PROD_COMPOSICAO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PRDC_EMPRESA=PRDC_EMPRESA'
      'PRDC_PRODUTO=PRDC_PRODUTO'
      'PRDC_MATERIA_PRIMA=PRDC_MATERIA_PRIMA'
      'PRDC_QUANTIDADE=PRDC_QUANTIDADE'
      'PRDC_UNIDADE=PRDC_UNIDADE'
      'PRDC_TIPO_PRODUTO=PRDC_TIPO_PRODUTO'
      'PRD_DESCRICAO=PRD_DESCRICAO'
      'PGRU_DESCRICAO=PGRU_DESCRICAO'
      'PMAR_DESCRICAO=PMAR_DESCRICAO'
      'PRD_DESCRICAO_MAT_PRIMA=PRD_DESCRICAO_MAT_PRIMA'
      'PRD_PRECO_CUSTO=PRD_PRECO_CUSTO'
      'PRDC_DT_INICIO=PRDC_DT_INICIO')
    DataSet = fdqryREL_PROD_COMPOSICAO
    BCDToCurrency = False
    Left = 751
    Top = 411
  end
  object frxREL_PROD_COMPOSICAO: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43258.448902141200000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;  '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 751
    Top = 460
    Datasets = <
      item
        DataSet = frxdbREL_PROD_COMPOSICAO
        DataSetName = 'frxDBREL_PROD_COMPOSICAO'
      end>
    Variables = <
      item
        Name = ' Variav'#233'is Externas'
        Value = Null
      end
      item
        Name = 'vNomeEmpresa'
        Value = Null
      end
      item
        Name = 'vTituloRelatorio'
        Value = Null
      end
      item
        Name = 'vDescFiltros'
        Value = Null
      end
      item
        Name = 'vEndEmpresa1'
        Value = Null
      end
      item
        Name = 'vEndEmpresa2'
        Value = Null
      end>
    Style = <
      item
        Name = 'Title'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -16
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = clBlack
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = clBlack
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = 52479
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelProdutoComposicao: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = [ftBottom]
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 105.826840000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo2: TfrxMemoView
          Top = 83.149660000000000000
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Width = 374.173470000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object vDescFiltro: TfrxMemoView
          Top = 34.236240000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo9: TfrxMemoView
          Top = 64.252010000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo26: TfrxMemoView
          Left = 151.960730000000000000
          Top = 64.252053940000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Date: TfrxMemoView
          Left = 65.031540000000000000
          Top = 64.252053940000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Time: TfrxMemoView
          Left = 194.315090000000000000
          Top = 64.252010000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object vNomeEmpresa: TfrxMemoView
          Left = 393.512060000000000000
          Top = 4.338590000000000000
          Width = 359.055350000000000000
          Height = 71.811070000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 69.000000000000000000
          Top = 84.929190000000000000
          Width = 52.913388270000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 123.692950000000000000
          Top = 84.929190000000000000
          Width = 389.291590000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Descri'#231#227'o Composi'#231#227'o')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 547.386210000000000000
          Top = 84.929190000000000000
          Width = 68.031481420000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Prd. Custo')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 616.858690000000000000
          Top = 84.929190000000000000
          Width = 68.031481420000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Quantidade')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo1: TfrxMemoView
          Left = 687.000000000000000000
          Top = 84.929190000000000000
          Width = 68.031481420000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Custo')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 515.000000000000000000
          Top = 85.102350000000000000
          Width = 30.236181420000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Unid.')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 1.000000000000000000
          Top = 85.039370080000000000
          Width = 65.763779530000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Dt. Inicio')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 24.566943780000000000
        Top = 230.551330000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbREL_PROD_COMPOSICAO
        DataSetName = 'frxDBREL_PROD_COMPOSICAO'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 24.566943780000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object frxDBDataset1PDV_VENDEDOR: TfrxMemoView
          Left = 69.000000000000000000
          Top = 3.889763780000010000
          Width = 52.913388270000000000
          Height = 18.897650000000000000
          DataField = 'PRDC_MATERIA_PRIMA'
          DataSet = frxdbREL_PROD_COMPOSICAO
          DataSetName = 'frxDBREL_PROD_COMPOSICAO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_PROD_COMPOSICAO."PRDC_MATERIA_PRIMA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDataset1VDR_RSOCIAL_NOME: TfrxMemoView
          Left = 123.692950000000000000
          Top = 3.889763780000010000
          Width = 389.291590000000000000
          Height = 18.897650000000000000
          DataField = 'PRD_DESCRICAO_MAT_PRIMA'
          DataSet = frxdbREL_PROD_COMPOSICAO
          DataSetName = 'frxDBREL_PROD_COMPOSICAO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBREL_PROD_COMPOSICAO."PRD_DESCRICAO_MAT_PRIMA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDataset1VALOR_TOTAL: TfrxMemoView
          Left = 547.386210000000000000
          Top = 3.889763780000010000
          Width = 68.031481420000000000
          Height = 18.897650000000000000
          DataField = 'PRD_PRECO_CUSTO'
          DataSet = frxdbREL_PROD_COMPOSICAO
          DataSetName = 'frxDBREL_PROD_COMPOSICAO'
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_PROD_COMPOSICAO."PRD_PRECO_CUSTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDataset1VALOR_COMISSAO: TfrxMemoView
          Left = 616.858690000000000000
          Top = 3.889763780000010000
          Width = 68.031481420000000000
          Height = 18.897650000000000000
          DataField = 'PRDC_QUANTIDADE'
          DataSet = frxdbREL_PROD_COMPOSICAO
          DataSetName = 'frxDBREL_PROD_COMPOSICAO'
          DisplayFormat.FormatStr = '%2.4n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_PROD_COMPOSICAO."PRDC_QUANTIDADE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 687.000000000000000000
          Top = 3.889763780000010000
          Width = 68.031481420000000000
          Height = 18.897650000000000000
          DataSetName = 'frxDBDatasetComissao'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[<frxDBREL_PROD_COMPOSICAO."PRDC_QUANTIDADE"> * <frxDBREL_PROD_C' +
              'OMPOSICAO."PRD_PRECO_CUSTO">]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 515.000000000000000000
          Top = 3.889763780000010000
          Width = 30.236181420000000000
          Height = 18.897650000000000000
          DataField = 'PRDC_UNIDADE'
          DataSet = frxdbREL_PROD_COMPOSICAO
          DataSetName = 'frxDBREL_PROD_COMPOSICAO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_PROD_COMPOSICAO."PRDC_UNIDADE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Left = 1.000000000000000000
          Top = 3.889763780000010000
          Width = 65.763779530000000000
          Height = 18.897650000000000000
          DataField = 'PRDC_DT_INICIO'
          DataSet = frxdbREL_PROD_COMPOSICAO
          DataSetName = 'frxDBREL_PROD_COMPOSICAO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_PROD_COMPOSICAO."PRDC_DT_INICIO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 362.834880000000000000
        Width = 755.906000000000000000
        object Memo5: TfrxMemoView
          Align = baRight
          Left = 680.315400000000000000
          Top = 0.826529999999991200
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
        end
        object Memo4: TfrxMemoView
          Top = 0.826529999999991200
          Width = 640.228510000000000000
          Height = 18.897650000000000000
          AutoWidth = True
          Memo.UTF8W = (
            '[Date] [Time]')
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 185.196970000000000000
        Width = 755.906000000000000000
        Condition = '<frxDBREL_PROD_COMPOSICAO."PRD_DESCRICAO">'
        object Memo3: TfrxMemoView
          Top = 0.803030000000006800
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          Memo.UTF8W = (
            
              'Produto: [frxDBREL_PROD_COMPOSICAO."PRDC_PRODUTO"] - [frxDBREL_P' +
              'ROD_COMPOSICAO."PRD_DESCRICAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 279.685220000000000000
        Width = 755.906000000000000000
        object Memo19: TfrxMemoView
          Left = 1.000000000000000000
          Top = 1.314779999999985000
          Width = 124.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Qtde listado: [COUNT(MasterData1)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Left = 577.543231420000000000
          Top = 1.314779999999985000
          Width = 177.488250000000000000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBREL_PROD_COMPOSICAO."PRDC_QUANTIDADE"> * <frxDBREL_PR' +
              'OD_COMPOSICAO."PRD_PRECO_CUSTO">,MasterData1)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
    end
  end
  object fdqryLISTA_PROD_COMP: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select '
      '    tb_produto_composicao.prdc_empresa,'
      
        '    tb_produto_composicao.prdc_produto || '#39' - '#39' || tb_produto.pr' +
        'd_descricao as produto_pai,'
      '    tb_produto_composicao.prdc_produto,'
      '    tb_produto_composicao.prdc_materia_prima,'
      '    tb_produto_composicao.prdc_quantidade,'
      '    tb_produto_composicao.prdc_dt_inicio,'
      '    tb_produto_composicao.prdc_unidade,'
      '    tb_produto_composicao.prdc_tipo_produto,'
      '    tb_produto.prd_descricao,'
      '    tb_produto_mat.prd_preco_custo,'
      '    tb_produto_mat.prd_descricao as prd_mat_descricao'
      'from tb_produto_composicao'
      
        '   left outer join tb_produto on (tb_produto_composicao.prdc_emp' +
        'resa = tb_produto.prd_empresa) and (tb_produto_composicao.prdc_p' +
        'roduto = tb_produto.prd_id)'
      
        '   left outer join tb_produto tb_produto_mat on (tb_produto_comp' +
        'osicao.prdc_empresa = tb_produto_mat.prd_empresa) and (tb_produt' +
        'o_composicao.prdc_materia_prima = tb_produto_mat.prd_id)'
      'where '
      '   ('
      '      (tb_produto_composicao.prdc_empresa = :prdc_empresa)'
      '   and '
      '      ('
      '         (tb_produto_composicao.prdc_produto = :prdc_produto)'
      '      or '
      
        '         (tb_produto_composicao.prdc_materia_prima = :prdc_produ' +
        'to)'
      '      )'
      
        '   )  order by  produto_pai, tb_produto_composicao.prdc_materia_' +
        'prima')
    Left = 88
    Top = 464
    ParamData = <
      item
        Name = 'PRDC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRDC_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PROD_COMPPRDC_EMPRESA: TIntegerField
      FieldName = 'PRDC_EMPRESA'
      Origin = 'PRDC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PROD_COMPPRDC_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'PRDC_PRODUTO'
      Origin = 'PRDC_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PROD_COMPPRDC_MATERIA_PRIMA: TIntegerField
      DisplayLabel = 'Mat.Prima'
      FieldName = 'PRDC_MATERIA_PRIMA'
      Origin = 'PRDC_MATERIA_PRIMA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PROD_COMPPRDC_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'PRDC_QUANTIDADE'
      Origin = 'PRDC_QUANTIDADE'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_PROD_COMPPRDC_DT_INICIO: TDateField
      DisplayLabel = 'Dt.Inicio'
      FieldName = 'PRDC_DT_INICIO'
      Origin = 'PRDC_DT_INICIO'
    end
    object fdqryLISTA_PROD_COMPPRDC_UNIDADE: TStringField
      DisplayLabel = 'Unid.'
      FieldName = 'PRDC_UNIDADE'
      Origin = 'PRDC_UNIDADE'
      Size = 3
    end
    object fdqryLISTA_PROD_COMPPRDC_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'PRDC_TIPO_PRODUTO'
      Origin = 'PRDC_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryLISTA_PROD_COMPPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PROD_COMPPRD_MAT_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Mat. Prima'
      FieldName = 'PRD_MAT_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PROD_COMPPRODUTO_PAI: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Produto Final'
      FieldName = 'PRODUTO_PAI'
      Origin = 'PRODUTO_PAI'
      ProviderFlags = []
      ReadOnly = True
      Size = 114
    end
    object fdqryLISTA_PROD_COMPPRD_PRECO_CUSTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Pre'#231'o Custo'
      FieldName = 'PRD_PRECO_CUSTO'
      Origin = 'PRD_PRECO_CUSTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
  end
  object dsLISTA_PROD_COMP: TDataSource
    DataSet = fdqryLISTA_PROD_COMP
    Left = 88
    Top = 508
  end
  object frxdbLISTA_PROD_COMP: TfrxDBDataset
    UserName = 'frxDBLISTA_PROD_COMP'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PRDC_EMPRESA=PRDC_EMPRESA'
      'PRDC_PRODUTO=PRDC_PRODUTO'
      'PRDC_MATERIA_PRIMA=PRDC_MATERIA_PRIMA'
      'PRDC_QUANTIDADE=PRDC_QUANTIDADE'
      'PRDC_DT_INICIO=PRDC_DT_INICIO'
      'PRDC_UNIDADE=PRDC_UNIDADE'
      'PRDC_TIPO_PRODUTO=PRDC_TIPO_PRODUTO'
      'PRD_DESCRICAO=PRD_DESCRICAO'
      'PRD_MAT_DESCRICAO=PRD_MAT_DESCRICAO'
      'PRODUTO_PAI=PRODUTO_PAI'
      'PRD_PRECO_CUSTO=PRD_PRECO_CUSTO')
    DataSet = fdqryLISTA_PROD_COMP
    BCDToCurrency = False
    Left = 223
    Top = 467
  end
  object frxIMP_PROD_COMP: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43342.394500868050000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;  '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 223
    Top = 516
    Datasets = <
      item
        DataSet = frxdbLISTA_PROD_COMP
        DataSetName = 'frxDBLISTA_PROD_COMP'
      end>
    Variables = <
      item
        Name = ' Variav'#233'is Externas'
        Value = Null
      end
      item
        Name = 'vNomeEmpresa'
        Value = Null
      end
      item
        Name = 'vTituloRelatorio'
        Value = Null
      end
      item
        Name = 'vDescFiltros'
        Value = Null
      end
      item
        Name = 'vEndEmpresa1'
        Value = Null
      end
      item
        Name = 'vEndEmpresa2'
        Value = Null
      end>
    Style = <
      item
        Name = 'Title'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -16
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = clBlack
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = clBlack
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = 52479
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelProdutoComposicao: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 10
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = [ftBottom]
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 105.826840000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo2: TfrxMemoView
          Top = 83.149660000000000000
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Width = 374.173470000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object vDescFiltro: TfrxMemoView
          Top = 34.236240000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo9: TfrxMemoView
          Top = 64.252010000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo26: TfrxMemoView
          Left = 151.960730000000000000
          Top = 64.252053940000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Date: TfrxMemoView
          Left = 65.031540000000000000
          Top = 64.252053940000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Time: TfrxMemoView
          Left = 194.315090000000000000
          Top = 64.252010000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object vNomeEmpresa: TfrxMemoView
          Left = 393.512060000000000000
          Top = 4.338590000000000000
          Width = 359.055350000000000000
          Height = 71.811070000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 69.000000000000000000
          Top = 84.929190000000000000
          Width = 52.913388270000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 123.692950000000000000
          Top = 84.929190000000000000
          Width = 389.291590000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Descri'#231#227'o Composi'#231#227'o')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 547.386210000000000000
          Top = 84.929190000000000000
          Width = 68.031481420000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Prd. Custo')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 616.858690000000000000
          Top = 84.929190000000000000
          Width = 68.031481420000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Quantidade')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo1: TfrxMemoView
          Left = 687.000000000000000000
          Top = 84.929190000000000000
          Width = 68.031481420000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Custo')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 515.000000000000000000
          Top = 85.102350000000000000
          Width = 30.236181420000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Unid.')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 1.000000000000000000
          Top = 85.039370080000000000
          Width = 65.763779530000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Dt. Inicio')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 24.566943780000000000
        Top = 230.551330000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbLISTA_PROD_COMP
        DataSetName = 'frxDBLISTA_PROD_COMP'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 24.566943780000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object frxDBDataset1PDV_VENDEDOR: TfrxMemoView
          Left = 69.000000000000000000
          Top = 3.889763780000000000
          Width = 52.913388270000000000
          Height = 18.897650000000000000
          DataSet = frxdbLISTA_PROD_COMP
          DataSetName = 'frxDBLISTA_PROD_COMP'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBLISTA_PROD_COMP."PRDC_MATERIA_PRIMA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDataset1VDR_RSOCIAL_NOME: TfrxMemoView
          Left = 123.692950000000000000
          Top = 3.889763780000000000
          Width = 389.291590000000000000
          Height = 18.897650000000000000
          DataSet = frxdbLISTA_PROD_COMP
          DataSetName = 'frxDBLISTA_PROD_COMP'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBLISTA_PROD_COMP."PRD_MAT_DESCRICAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDataset1VALOR_TOTAL: TfrxMemoView
          Left = 547.386210000000000000
          Top = 3.889763780000000000
          Width = 68.031481420000000000
          Height = 18.897650000000000000
          DataSet = frxdbLISTA_PROD_COMP
          DataSetName = 'frxDBLISTA_PROD_COMP'
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBLISTA_PROD_COMP."PRD_PRECO_CUSTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDataset1VALOR_COMISSAO: TfrxMemoView
          Left = 616.858690000000000000
          Top = 3.889763780000000000
          Width = 68.031481420000000000
          Height = 18.897650000000000000
          DataSet = frxdbLISTA_PROD_COMP
          DataSetName = 'frxDBLISTA_PROD_COMP'
          DisplayFormat.FormatStr = '%2.4n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBLISTA_PROD_COMP."PRDC_QUANTIDADE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 687.000000000000000000
          Top = 3.889763780000000000
          Width = 68.031481420000000000
          Height = 18.897650000000000000
          DataSetName = 'frxDBDatasetComissao'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[<frxDBLISTA_PROD_COMP."PRDC_QUANTIDADE"> * <frxDBLISTA_PROD_COM' +
              'P."PRD_PRECO_CUSTO">]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 515.000000000000000000
          Top = 3.889763780000000000
          Width = 30.236181420000000000
          Height = 18.897650000000000000
          DataSet = frxdbLISTA_PROD_COMP
          DataSetName = 'frxDBLISTA_PROD_COMP'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBLISTA_PROD_COMP."PRDC_UNIDADE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Left = 1.000000000000000000
          Top = 3.889763780000000000
          Width = 65.763779530000000000
          Height = 18.897650000000000000
          DataSet = frxdbLISTA_PROD_COMP
          DataSetName = 'frxDBLISTA_PROD_COMP'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBLISTA_PROD_COMP."PRDC_DT_INICIO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 362.834880000000000000
        Width = 755.906000000000000000
        object Memo5: TfrxMemoView
          Align = baRight
          Left = 680.315400000000000000
          Top = 0.826529999999991200
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
        end
        object Memo4: TfrxMemoView
          Top = 0.826529999999991200
          Width = 640.228510000000000000
          Height = 18.897650000000000000
          AutoWidth = True
          Memo.UTF8W = (
            '[Date] [Time]')
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 185.196970000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBLISTA_PROD_COMP."PRODUTO_PAI"'
        object Memo3: TfrxMemoView
          Top = 0.803030000000000000
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          Memo.UTF8W = (
            'Produto: [frxDBLISTA_PROD_COMP."PRODUTO_PAI"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 279.685220000000000000
        Width = 755.906000000000000000
        object Memo19: TfrxMemoView
          Left = 1.000000000000000000
          Top = 1.314780000000000000
          Width = 124.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Qtde listado: [COUNT(MasterData1)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Left = 577.543231420000000000
          Top = 1.314780000000000000
          Width = 177.488250000000000000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBLISTA_PROD_COMP."PRDC_QUANTIDADE"> * <frxDBLISTA_PROD' +
              '_COMP."PRD_PRECO_CUSTO">,MasterData1)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
    end
  end
  object fdqryLISTA_ESTOQUE_LOTE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select '
      '    tb_produto_movimento.prdm_empresa,'
      '    tb_produto_movimento.prdm_produto,'
      '    tb_produto_movimento.prdm_lote,'
      '    tb_produto_movimento.prdm_fornecedor,'
      '    tb_fornecedor.for_rsocial_nome,'
      
        '    (select coalesce(produto_estoque, 0) from sp_estoque_lote(tb' +
        '_produto_movimento.prdm_empresa, tb_produto_movimento.prdm_produ' +
        'to, tb_produto_movimento.prdm_lote, tb_produto_movimento.prdm_fo' +
        'rnecedor, current_date)) as estoque'
      'from tb_produto_movimento'
      
        '  left outer join tb_fornecedor on (tb_produto_movimento.prdm_fo' +
        'rnecedor = tb_fornecedor.for_id)'
      'where '
      '   ('
      '      (tb_produto_movimento.prdm_empresa =  :prdm_empresa)'
      '   and '
      '      (tb_produto_movimento.prdm_produto =  :prdm_produto)'
      '   and '
      '      (coalesce(tb_produto_movimento.prdm_lote, '#39#39') <> '#39#39')'
      '   )'
      '   group by tb_produto_movimento.prdm_empresa,'
      '            tb_produto_movimento.prdm_produto,'
      '            tb_produto_movimento.prdm_lote,'
      '            tb_produto_movimento.prdm_fornecedor,'
      '            tb_fornecedor.for_rsocial_nome')
    Left = 400
    Top = 472
    ParamData = <
      item
        Name = 'PRDM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRDM_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_ESTOQUE_LOTEPRDM_EMPRESA: TIntegerField
      FieldName = 'PRDM_EMPRESA'
      Origin = 'PRDM_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ESTOQUE_LOTEPRDM_PRODUTO: TIntegerField
      FieldName = 'PRDM_PRODUTO'
      Origin = 'PRDM_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ESTOQUE_LOTEPRDM_LOTE: TStringField
      DisplayLabel = 'Lote'
      FieldName = 'PRDM_LOTE'
      Origin = 'PRDM_LOTE'
    end
    object fdqryLISTA_ESTOQUE_LOTEPRDM_FORNECEDOR: TIntegerField
      DisplayLabel = 'Fornecedor'
      FieldName = 'PRDM_FORNECEDOR'
      Origin = 'PRDM_FORNECEDOR'
    end
    object fdqryLISTA_ESTOQUE_LOTEFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Fornecedor'
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ESTOQUE_LOTEESTOQUE: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Estoque'
      FieldName = 'ESTOQUE'
      Origin = 'ESTOQUE'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
  end
  object dsLISTA_ESTOQUE_LOTE: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_ESTOQUE_LOTE
    Left = 400
    Top = 520
  end
  object fdqryLISTA_PRODUTO_ENVASAMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select '
      '    tb_produto_envasamento.prde_empresa,'
      '    tb_produto_envasamento.prde_sequencia,'
      '    tb_produto_envasamento.prde_produto,'
      '    tb_produto_envasamento.prde_produto_envasamento,'
      '    tb_produto_envasamento.prde_unidade,'
      '    tb_produto_envasamento.prde_tipo_produto,'
      '    tb_produto_envasamento.prde_quantidade,'
      '    tb_produto_envasamento.prde_dt_inicio,'
      '    tb_produto.prd_descricao'
      ''
      'from tb_produto_envasamento'
      
        '   left outer join tb_produto on (tb_produto_envasamento.prde_em' +
        'presa = tb_produto.prd_empresa) and (tb_produto_envasamento.prde' +
        '_produto_envasamento = tb_produto.prd_id)'
      ''
      'where '
      '   ('
      '      (tb_produto_envasamento.prde_empresa = :prde_empresa)'
      '   and '
      '      (tb_produto_envasamento.prde_produto = :prde_produto)'
      '   )')
    Left = 935
    Top = 374
    ParamData = <
      item
        Name = 'PRDE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRDE_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PRODUTO_ENVASAMENTOPRDE_PRODUTO_ENVASAMENTO: TIntegerField
      Alignment = taCenter
      FieldName = 'PRDE_PRODUTO_ENVASAMENTO'
      Origin = 'PRDE_PRODUTO_ENVASAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_ENVASAMENTOPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PRODUTO_ENVASAMENTOPRDE_UNIDADE: TStringField
      Alignment = taCenter
      FieldName = 'PRDE_UNIDADE'
      Origin = 'PRDE_UNIDADE'
      Size = 3
    end
    object fdqryLISTA_PRODUTO_ENVASAMENTOPRDE_QUANTIDADE: TBCDField
      Alignment = taCenter
      FieldName = 'PRDE_QUANTIDADE'
      Origin = 'PRDE_QUANTIDADE'
      Precision = 18
    end
  end
  object fdqryTB_PRODUTO_ENVASAMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select '
      '    tb_produto_envasamento.prde_empresa,'
      '    tb_produto_envasamento.prde_sequencia,'
      '    tb_produto_envasamento.prde_produto,'
      '    tb_produto_envasamento.prde_produto_envasamento,'
      '    tb_produto_envasamento.prde_unidade,'
      '    tb_produto_envasamento.prde_quantidade,'
      '    tb_produto_envasamento.prde_dt_inicio,'
      '    tb_produto_envasamento.prde_tipo_produto'
      'from tb_produto_envasamento'
      ''
      'where '
      '   ('
      '      (tb_produto_envasamento.prde_empresa = :prde_empresa)'
      '   and '
      '      (tb_produto_envasamento.prde_produto = :prde_produto)'
      '   and '
      
        '      (tb_produto_envasamento.prde_produto_envasamento = :prde_p' +
        'roduto_envasamento)'
      '   )')
    Left = 935
    Top = 486
    ParamData = <
      item
        Name = 'PRDE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRDE_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PRDE_PRODUTO_ENVASAMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_PRODUTO_ENVASAMENTOPRDE_EMPRESA: TIntegerField
      FieldName = 'PRDE_EMPRESA'
      Origin = 'PRDE_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTO_ENVASAMENTOPRDE_SEQUENCIA: TIntegerField
      FieldName = 'PRDE_SEQUENCIA'
      Origin = 'PRDE_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTO_ENVASAMENTOPRDE_PRODUTO: TIntegerField
      FieldName = 'PRDE_PRODUTO'
      Origin = 'PRDE_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTO_ENVASAMENTOPRDE_PRODUTO_ENVASAMENTO: TIntegerField
      FieldName = 'PRDE_PRODUTO_ENVASAMENTO'
      Origin = 'PRDE_PRODUTO_ENVASAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTO_ENVASAMENTOPRDE_UNIDADE: TStringField
      FieldName = 'PRDE_UNIDADE'
      Origin = 'PRDE_UNIDADE'
      Size = 3
    end
    object fdqryTB_PRODUTO_ENVASAMENTOPRDE_TIPO_PRODUTO: TStringField
      FieldName = 'PRDE_TIPO_PRODUTO'
      Origin = 'PRDE_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryTB_PRODUTO_ENVASAMENTOPRDE_QUANTIDADE: TBCDField
      FieldName = 'PRDE_QUANTIDADE'
      Origin = 'PRDE_QUANTIDADE'
      Precision = 18
    end
    object fdqryTB_PRODUTO_ENVASAMENTOPRDE_DT_INICIO: TDateField
      FieldName = 'PRDE_DT_INICIO'
      Origin = 'PRDE_DT_INICIO'
    end
  end
  object dsLISTA_PRODUTO_ENVASAMENTO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PRODUTO_ENVASAMENTO
    Left = 935
    Top = 432
  end
  object dsTB_PRODUTO_ENVASAMENTO: TDataSource
    DataSet = fdqryTB_PRODUTO_ENVASAMENTO
    Left = 935
    Top = 544
  end
  object fdqryPESQUISA_ENVASAMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select '
      '    tb_produto_envasamento.prde_empresa,'
      '    tb_produto_envasamento.prde_sequencia,'
      '    tb_produto_envasamento.prde_produto,'
      '    tb_produto_envasamento.prde_produto_envasamento,'
      '    tb_produto_envasamento.prde_unidade,'
      '    tb_produto_envasamento.prde_tipo_produto,'
      '    tb_produto_envasamento.prde_quantidade,'
      '    tb_produto_envasamento.prde_dt_inicio,'
      '    tb_produto.prd_descricao'
      'from tb_produto_envasamento'
      
        '   left outer join tb_produto on (tb_produto_envasamento.prde_em' +
        'presa = tb_produto.prd_empresa) and (tb_produto_envasamento.prde' +
        '_produto_envasamento = tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_produto_envasamento.prde_empresa = :prde_empresa)'
      '   and '
      '      (tb_produto_envasamento.prde_produto = :prde_produto)'
      '   )')
    Left = 719
    Top = 550
    ParamData = <
      item
        Name = 'PRDE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRDE_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPESQUISA_ENVASAMENTOPRDE_PRODUTO_ENVASAMENTO: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'Cod'
      FieldName = 'PRDE_PRODUTO_ENVASAMENTO'
      Origin = 'PRDE_PRODUTO_ENVASAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_ENVASAMENTOPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Produto Envasamento'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 120
    end
    object fdqryPESQUISA_ENVASAMENTOPRDE_UNIDADE: TStringField
      Alignment = taCenter
      DisplayLabel = 'Un'
      FieldName = 'PRDE_UNIDADE'
      Origin = 'PRDE_UNIDADE'
      Size = 5
    end
  end
  object dsPESQUISA_ENVASAMENTO: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_ENVASAMENTO
    Left = 719
    Top = 608
  end
end
