object DMProduto: TDMProduto
  Height = 714
  Width = 1438
  object fdtrnsProduto: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 85
    Top = 24
  end
  object fdqryLISTA_PRODUTO: TFDQuery
    FilterOptions = [foCaseInsensitive]
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    FetchOptions.AssignedValues = [evMode]
    SQL.Strings = (
      
        ' select                                                         ' +
        '                       '
      
        '     tb_produto.prd_empresa,                                    ' +
        '                       '
      
        '     tb_produto.prd_id,                                         ' +
        '                       '
      
        '     tb_produto.prd_referencia,                                 ' +
        '                       '
      
        '     tb_produto.prd_status,                                     ' +
        '                       '
      
        '     tb_produto.prd_selecionado,                                ' +
        '                       '
      
        '     (select first 1 tb_prod_codigo_barras.prdc_cod_barras from ' +
        'tb_prod_codigo_barras  '
      
        '         where (tb_prod_codigo_barras.prdc_empresa = :prd_empres' +
        'a)                     '
      
        '            and (tb_prod_codigo_barras.prdc_produto = tb_produto' +
        '.prd_id)               '
      
        '            and (tb_prod_codigo_barras.prdc_principal =  '#39'S'#39')   ' +
        '                     '
      
        '      ) as prd_cod_barras,                                      ' +
        '                       '
      
        '     tb_produto.prd_descricao,                                  ' +
        '                       '
      
        '     tb_produto.prd_limite_desconto,                            ' +
        '                       '
      
        '     tb_produto.prd_grupo,                                      ' +
        '                       '
      
        '     tb_produto.prd_subgrupo,                                   ' +
        '                       '
      
        '     tb_produto.prd_marca,                                      ' +
        '                       '
      
        '     tb_produto.prd_un_compra,                                  ' +
        '                       '
      
        '     tb_produto.prd_preco_custo,                                ' +
        '                       '
      
        '     tb_produto.prd_un_venda,                                   ' +
        '                       '
      
        '     tb_produto.prd_lucro,                                      ' +
        '                       '
      
        '     tb_produto.prd_preco_venda,                                ' +
        '                       '
      
        '     tb_produto.prd_exportar,                                   ' +
        '                       '
      
        '     tb_produto.prd_foto,                                       ' +
        '                       '
      
        '     tb_produto.prd_ncm,                                        ' +
        '                       '
      
        '     tb_produto.prd_ligacao,                                    ' +
        '                       '
      
        '     tb_produto.prd_peso_liquido,                               ' +
        '                       '
      
        '     tb_produto.prd_peso_bruto,                                 ' +
        '                       '
      
        '     tb_produto.prd_metragem_cubica,                            ' +
        '                       '
      
        '     tb_produto.prd_fator_volume,                               ' +
        '                       '
      
        '     tb_produto.prd_volume,                                     ' +
        '                       '
      
        '     tb_produto.prd_controla_estoque,                           ' +
        '                       '
      
        '     tb_produto.prd_caixa_master,                               ' +
        '                       '
      
        '     case tb_produto.prd_controla_estoque when '#39'N'#39' then 0       ' +
        '                     '
      
        '                                              else tb_produto.pr' +
        'd_estoque_nf           '
      
        '     end as prd_estoque_nf,                                     ' +
        '                       '
      
        '     case tb_produto.prd_controla_estoque when '#39'N'#39' then 0       ' +
        '                     '
      
        '                                          else tb_produto.prd_es' +
        'toque                  '
      
        '     end as prd_estoque,                                        ' +
        '                       '
      
        '     tb_produto.prd_estoque_minimo,                             ' +
        '                       '
      
        '     tb_produto.prd_tipo_produto,                               ' +
        '                       '
      
        '     tb_produto.prd_balanca_tecla,                              ' +
        '                       '
      
        '     tb_produto.prd_balanca_tipo,                               ' +
        '                       '
      
        '     tb_produto.prd_balanca_codigo,                             ' +
        '                       '
      
        '     tb_prod_grupo.pgru_descricao,                              ' +
        '                       '
      
        '     tb_prod_marca.pmar_descricao,                              ' +
        '                       '
      
        '     tb_produto_tributo.prdt_cest,                              ' +
        '                       '
      
        '     tb_produto_tributo.prdt_icms_cst,                          ' +
        '                       '
      
        '     tb_produto_tributo.prdt_icms_csosn,                        ' +
        '                       '
      
        '     tb_produto_tributo.prdt_icms_aliq,                         ' +
        '                       '
      
        '     tb_produto_tributo.prdt_grupo_trib,                        ' +
        '                       '
      
        '     tb_produto_tributo.prdt_tipo_produto,                      ' +
        '                       '
      
        '     tb_prod_ligacao.plig_descricao,                            ' +
        '                       '
      
        '     tb_unidade_medida.un_descricao,                            ' +
        '                       '
      
        '     tb_produto_tributo.prdt_pis_nat,                           ' +
        '                       '
      
        '     tb_produto_tributo.prdt_confins_nat,                       ' +
        '                       '
      
        '     tb_produto_tributo.prdt_pis_cst_sai,                       ' +
        '                       '
      
        '     tb_produto_tributo.prdt_pis_aliq_sai,                      ' +
        '                       '
      
        '     tb_produto_tributo.prdt_pis_cst_ent,                       ' +
        '                       '
      
        '     tb_produto_tributo.prdt_pis_aliq_ent,                      ' +
        '                       '
      
        '     tb_produto_tributo.prdt_confins_cst_sai,                   ' +
        '                       '
      
        '     tb_produto_tributo.prdt_confins_aliq_sai,                  ' +
        '                       '
      
        '     tb_produto_tributo.prdt_confins_cst_ent,                   ' +
        '                       '
      
        '     tb_produto_tributo.prdt_confins_aliq_ent,                  ' +
        '                       '
      
        '     tb_produto_tributo.prdt_fcp_st_aliq,                       ' +
        '                       '
      
        '     tb_produto_tributo.prdt_fcp_aliq,                          ' +
        '                       '
      
        '     tb_produto_tributo.prdt_fcp_st_bc_ret,                     ' +
        '                       '
      
        '     tb_produto_tributo.prdt_fcp_st_valor_ret,                  ' +
        '                       '
      
        '     tb_produto_tributo.prdt_st_bc_ret,                         ' +
        '                       '
      
        '     tb_produto_tributo.prdt_st_valor_ret,                      ' +
        '                       '
      
        '     tb_produto_tributo.prdt_icms_valor_ret,                    ' +
        '                       '
      
        '     tb_produto_tributo.prdt_fcp_st_aliq_ret,                   ' +
        '                       '
      '     tb_ncm.ncm_status,'
      
        '     case when tb_tabela_preco.tbp_tipo = '#39'A'#39' then cast(tb_produ' +
        'to.prd_preco_venda + (tb_produto.prd_preco_venda * (tb_tabela_pr' +
        'eco.tbp_desconto_acrescimo / 100)) as numeric(15,4))'
      
        '          when tb_tabela_preco.tbp_tipo = '#39'D'#39' then cast(tb_produ' +
        'to.prd_preco_venda - (tb_produto.prd_preco_venda * (tb_tabela_pr' +
        'eco.tbp_desconto_acrescimo / 100)) as numeric(15,4))'
      '     end as prd_preco_tabela,'
      
        '     case when (tb_tabela_preco.tbp_tipo = '#39'A'#39') and (coalesce(tb' +
        '_produto.prd_preco_custo, 0) > 0) then cast((((cast(tb_produto.p' +
        'rd_preco_venda + (tb_produto.prd_preco_venda * (tb_tabela_preco.' +
        'tbp_desconto_acrescimo / 100)) as numeric(15,4))'
      
        '                                                                ' +
        '                                        - tb_produto.prd_preco_c' +
        'usto) / tb_produto.prd_preco_custo * 100)) as numeric(15,2))'
      
        '          when (tb_tabela_preco.tbp_tipo = '#39'D'#39') and (coalesce(tb' +
        '_produto.prd_preco_custo, 0) > 0) then cast((((cast(tb_produto.p' +
        'rd_preco_venda - (tb_produto.prd_preco_venda * (tb_tabela_preco.' +
        'tbp_desconto_acrescimo / 100)) as numeric(15,4))'
      
        '                                                                ' +
        '                                        - tb_produto.prd_preco_c' +
        'usto) / tb_produto.prd_preco_custo * 100)) as numeric(15,2))'
      '          else 0'
      '     end as prd_markup_tabela,'
      '     coalesce(tb_produto.prd_especial, '#39'N'#39') as prd_especial,'
      '     tb_produto.prd_preco_venda_atacado,'
      '     tb_produto.prd_preco_venda_varejo,'
      '     tb_produto.prd_preco_venda_shopping,'
      '     tb_produto.prd_valor_prom,'
      '     tb_produto.prd_custo1,'
      '     tb_produto.prd_custo2,'
      '     tb_produto.prd_fornecedor,'
      '     tb_produto.prd_codigo_imendes,'
      '     tb_fornecedor.for_rsocial_nome'
      '  from tb_produto'
      
        '    left outer join tb_prod_grupo on (tb_produto.prd_grupo = tb_' +
        'prod_grupo.pgru_id) and (tb_produto.prd_empresa = tb_prod_grupo.' +
        'pgru_empresa) '
      
        '    left outer join tb_prod_marca on (tb_produto.prd_marca = tb_' +
        'prod_marca.pmar_id) and (tb_produto.prd_empresa = tb_prod_marca.' +
        'pmar_empresa) '
      
        '    left outer join tb_produto_tributo on (tb_produto.prd_empres' +
        'a = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb' +
        '_produto_tributo.prdt_produto) '
      
        '    left outer join tb_prod_ligacao on (tb_produto.prd_empresa =' +
        ' tb_prod_ligacao.plig_empresa) and (tb_produto.prd_ligacao = tb_' +
        'prod_ligacao.plig_id) '
      
        '    left outer join tb_tabela_preco on (tb_tabela_preco.tbp_empr' +
        'esa = :prd_empresa) and (tb_tabela_preco.tbp_id = cast(:pTabela ' +
        'as integer))'
      
        '    left outer join tb_ncm on (tb_produto.prd_ncm = tb_ncm.ncm_c' +
        'odigo)                                                          ' +
        '            '
      
        '    left outer join tb_unidade_medida on (tb_produto.prd_un_vend' +
        'a = tb_unidade_medida.un_sigla)                                 ' +
        '            '
      
        '    left outer join tb_fornecedor on (tb_produto.prd_empresa = t' +
        'b_fornecedor.for_empresa) and (tb_produto.prd_fornecedor = tb_fo' +
        'rnecedor.for_id)'
      ' where '
      
        '     (tb_produto.prd_empresa = :prd_empresa)                    ' +
        '                                                                ' +
        '          '
      '   and '
      '     (tb_produto.prd_status <> '#39'I'#39') '
      ' order by tb_produto.prd_descricao')
    Left = 85
    Top = 74
    ParamData = <
      item
        Name = 'PRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PTABELA'
        DataType = ftInteger
        ParamType = ptInput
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
      DisplayWidth = 120
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 120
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
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 4
    end
    object fdqryLISTA_PRODUTOPRD_UN_VENDA: TStringField
      DisplayLabel = 'UN Venda'
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 3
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
    end
    object fdqryLISTA_PRODUTOPRD_PRECO_VENDA: TBCDField
      DisplayLabel = 'Pre'#231'o Venda'
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 2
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
    object fdqryLISTA_PRODUTOPRD_LIMITE_DESCONTO: TBCDField
      DisplayLabel = 'Limite Desconto'
      FieldName = 'PRD_LIMITE_DESCONTO'
      Origin = 'PRD_LIMITE_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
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
    object fdqryLISTA_PRODUTOPRD_EXPORTAR: TStringField
      DisplayLabel = 'Exportar'
      FieldName = 'PRD_EXPORTAR'
      Origin = 'PRD_EXPORTAR'
      Size = 1
    end
    object fdqryLISTA_PRODUTONCM_STATUS: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Sts. NCM'
      FieldName = 'NCM_STATUS'
      Origin = 'NCM_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_CAIXA_MASTER: TBCDField
      DisplayLabel = 'Cx Master'
      FieldName = 'PRD_CAIXA_MASTER'
      Origin = 'PRD_CAIXA_MASTER'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRD_PRECO_TABELA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PRECO_TABELA'
      Origin = 'PRD_PRECO_TABELA'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PRODUTOPRD_MARKUP_TABELA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_MARKUP_TABELA'
      Origin = 'PRD_MARKUP_TABELA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRD_ESPECIAL: TStringField
      Alignment = taCenter
      DisplayLabel = 'Especial'
      FieldName = 'PRD_ESPECIAL'
      Origin = 'PRD_ESPECIAL'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_PRECO_VENDA_ATACADO: TBCDField
      DisplayLabel = 'Pre'#231'o Atacado'
      FieldName = 'PRD_PRECO_VENDA_ATACADO'
      Origin = 'PRD_PRECO_VENDA_ATACADO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PRODUTOPRD_PRECO_VENDA_VAREJO: TBCDField
      DisplayLabel = 'Pre'#231'o Varejo'
      FieldName = 'PRD_PRECO_VENDA_VAREJO'
      Origin = 'PRD_PRECO_VENDA_VAREJO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PRODUTOPRD_PRECO_VENDA_SHOPPING: TBCDField
      DisplayLabel = 'Pre'#231'o Shop'
      FieldName = 'PRD_PRECO_VENDA_SHOPPING'
      Origin = 'PRD_PRECO_VENDA_SHOPPING'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PRODUTOPRD_VALOR_PROM: TBCDField
      DisplayLabel = 'Promo'#231#227'o (R$)'
      FieldName = 'PRD_VALOR_PROM'
      Origin = 'PRD_VALOR_PROM'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PRODUTOPRD_CUSTO1: TBCDField
      DisplayLabel = 'Custo Bruto'
      FieldName = 'PRD_CUSTO1'
      Origin = 'PRD_CUSTO1'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PRODUTOPRD_CUSTO2: TBCDField
      DisplayLabel = 'Custo Banho'
      FieldName = 'PRD_CUSTO2'
      Origin = 'PRD_CUSTO2'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PRODUTOPRD_FORNECEDOR: TIntegerField
      DisplayLabel = 'C'#243'd. For.'
      FieldName = 'PRD_FORNECEDOR'
      Origin = 'PRD_FORNECEDOR'
    end
    object fdqryLISTA_PRODUTOFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Fornecedor'
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PRODUTOPRD_CODIGO_IMENDES: TIntegerField
      DisplayLabel = 'C'#243'd. iMendes'
      FieldName = 'PRD_CODIGO_IMENDES'
      Origin = 'PRD_CODIGO_IMENDES'
    end
  end
  object fdqryTB_PRODUTO: TFDQuery
    OnCalcFields = fdqryTB_PRODUTOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select tb_produto.*,'
      
        '    (coalesce(tb_produto.prd_preco_custo, 0) * coalesce(tb_produ' +
        'to.prd_caixa_master, 1)) as prd_custo_cx_master,'
      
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
        'e (tb_produto.prd_empresa, tb_produto.prd_id, current_date) ) as' +
        ' estoque_produto,'
      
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
    Left = 264
    Top = 24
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
    object fdqryTB_PRODUTOFC_VALOR_ESTOQUE: TCurrencyField
      DisplayLabel = 'Valor Estoque'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_ESTOQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_PRODUTOFC_PRECO_ATACADO: TCurrencyField
      Alignment = taCenter
      FieldKind = fkInternalCalc
      FieldName = 'FC_PRECO_ATACADO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_PRODUTOFC_PRECO_VAREJO: TCurrencyField
      Alignment = taCenter
      FieldKind = fkInternalCalc
      FieldName = 'FC_PRECO_VAREJO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_PRODUTOFC_PRECO_SHOPPING: TCurrencyField
      Alignment = taCenter
      FieldKind = fkInternalCalc
      FieldName = 'FC_PRECO_SHOPPING'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_PRODUTOFC_CUSTO_TOTAL: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_CUSTO_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_PRODUTOFC_PERC_ATACADO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_PERC_ATACADO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_PRODUTOFC_PERC_VAREJO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_PERC_VAREJO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_PRODUTOFC_VALOR_ESTOQUE_NF: TCurrencyField
      AutoGenerateValue = arDefault
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_ESTOQUE_NF'
      ProviderFlags = []
    end
    object fdqryTB_PRODUTOFC_PERC_SHOPPING: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_PERC_SHOPPING'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_PRODUTOPRD_EMPRESA: TIntegerField
      FieldName = 'PRD_EMPRESA'
      Origin = 'PRD_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTOPRD_ID: TIntegerField
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTOPRD_STATUS: TStringField
      FieldName = 'PRD_STATUS'
      Origin = 'PRD_STATUS'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_COD_BARRAS: TStringField
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
    end
    object fdqryTB_PRODUTOPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 120
    end
    object fdqryTB_PRODUTOPRD_GRUPO: TIntegerField
      FieldName = 'PRD_GRUPO'
      Origin = 'PRD_GRUPO'
    end
    object fdqryTB_PRODUTOPRD_SUBGRUPO: TIntegerField
      FieldName = 'PRD_SUBGRUPO'
      Origin = 'PRD_SUBGRUPO'
    end
    object fdqryTB_PRODUTOPRD_MARCA: TIntegerField
      FieldName = 'PRD_MARCA'
      Origin = 'PRD_MARCA'
    end
    object fdqryTB_PRODUTOPRD_UN_COMPRA: TStringField
      FieldName = 'PRD_UN_COMPRA'
      Origin = 'PRD_UN_COMPRA'
      Size = 4
    end
    object fdqryTB_PRODUTOPRD_PRECO_CUSTO: TBCDField
      FieldName = 'PRD_PRECO_CUSTO'
      Origin = 'PRD_PRECO_CUSTO'
      Precision = 18
    end
    object fdqryTB_PRODUTOPRD_UN_VENDA: TStringField
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 4
    end
    object fdqryTB_PRODUTOPRD_LUCRO: TBCDField
      FieldName = 'PRD_LUCRO'
      Origin = 'PRD_LUCRO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTOPRD_PRECO_VENDA: TBCDField
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      Precision = 18
    end
    object fdqryTB_PRODUTOPRD_FOTO: TStringField
      FieldName = 'PRD_FOTO'
      Origin = 'PRD_FOTO'
      Size = 500
    end
    object fdqryTB_PRODUTOPRD_NCM: TStringField
      FieldName = 'PRD_NCM'
      Origin = 'PRD_NCM'
      Size = 8
    end
    object fdqryTB_PRODUTOPRD_LIGACAO: TIntegerField
      FieldName = 'PRD_LIGACAO'
      Origin = 'PRD_LIGACAO'
    end
    object fdqryTB_PRODUTOPRD_PESO_LIQUIDO: TBCDField
      FieldName = 'PRD_PESO_LIQUIDO'
      Origin = 'PRD_PESO_LIQUIDO'
      Precision = 18
      Size = 3
    end
    object fdqryTB_PRODUTOPRD_PESO_BRUTO: TBCDField
      FieldName = 'PRD_PESO_BRUTO'
      Origin = 'PRD_PESO_BRUTO'
      Precision = 18
      Size = 3
    end
    object fdqryTB_PRODUTOPRD_CONTROLA_ESTOQUE: TStringField
      FieldName = 'PRD_CONTROLA_ESTOQUE'
      Origin = 'PRD_CONTROLA_ESTOQUE'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_ESTOQUE_MINIMO: TIntegerField
      FieldName = 'PRD_ESTOQUE_MINIMO'
      Origin = 'PRD_ESTOQUE_MINIMO'
    end
    object fdqryTB_PRODUTOPRD_TIPO_PRODUTO: TStringField
      FieldName = 'PRD_TIPO_PRODUTO'
      Origin = 'PRD_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_LOCAL: TStringField
      FieldName = 'PRD_LOCAL'
      Origin = 'PRD_LOCAL'
      Size = 30
    end
    object fdqryTB_PRODUTOPRD_COMISSAO_PERC: TBCDField
      FieldName = 'PRD_COMISSAO_PERC'
      Origin = 'PRD_COMISSAO_PERC'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTOPRD_CALCULA_COMISSAO: TStringField
      FieldName = 'PRD_CALCULA_COMISSAO'
      Origin = 'PRD_CALCULA_COMISSAO'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_EDITADO: TStringField
      FieldName = 'PRD_EDITADO'
      Origin = 'PRD_EDITADO'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_APLICA_DESCONTO: TStringField
      FieldName = 'PRD_APLICA_DESCONTO'
      Origin = 'PRD_APLICA_DESCONTO'
      Size = 10
    end
    object fdqryTB_PRODUTOPRD_COD_FILIAL: TStringField
      FieldName = 'PRD_COD_FILIAL'
      Origin = 'PRD_COD_FILIAL'
    end
    object fdqryTB_PRODUTOPRD_COD_BARRAS_CAIXA: TStringField
      FieldName = 'PRD_COD_BARRAS_CAIXA'
      Origin = 'PRD_COD_BARRAS_CAIXA'
    end
    object fdqryTB_PRODUTOPRD_COD_ATACADO: TStringField
      FieldName = 'PRD_COD_ATACADO'
      Origin = 'PRD_COD_ATACADO'
    end
    object fdqryTB_PRODUTOPRD_PRECO_CUSTO_ARMOL: TBCDField
      FieldName = 'PRD_PRECO_CUSTO_ARMOL'
      Origin = 'PRD_PRECO_CUSTO_ARMOL'
      Precision = 18
    end
    object fdqryTB_PRODUTOPRD_CAIXA_MASTER: TBCDField
      FieldName = 'PRD_CAIXA_MASTER'
      Origin = 'PRD_CAIXA_MASTER'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTOPRD_QTDE_CAIXA: TBCDField
      FieldName = 'PRD_QTDE_CAIXA'
      Origin = 'PRD_QTDE_CAIXA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTOPRD_EXPORTAR: TStringField
      FieldName = 'PRD_EXPORTAR'
      Origin = 'PRD_EXPORTAR'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_QTDE_ARMOL: TBCDField
      FieldName = 'PRD_QTDE_ARMOL'
      Origin = 'PRD_QTDE_ARMOL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTOPRD_ESTOQUE_MINIMO_NF: TBCDField
      FieldName = 'PRD_ESTOQUE_MINIMO_NF'
      Origin = 'PRD_ESTOQUE_MINIMO_NF'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTOPRD_DT_CADASTRO: TDateField
      FieldName = 'PRD_DT_CADASTRO'
      Origin = 'PRD_DT_CADASTRO'
    end
    object fdqryTB_PRODUTOPRD_REFERENCIA: TStringField
      FieldName = 'PRD_REFERENCIA'
      Origin = 'PRD_REFERENCIA'
      Size = 50
    end
    object fdqryTB_PRODUTOPRD_DT_ULTIMO_LANCAMENTO: TDateField
      FieldName = 'PRD_DT_ULTIMO_LANCAMENTO'
      Origin = 'PRD_DT_ULTIMO_LANCAMENTO'
    end
    object fdqryTB_PRODUTOPRD_OBSERVACAO: TBlobField
      FieldName = 'PRD_OBSERVACAO'
      Origin = 'PRD_OBSERVACAO'
    end
    object fdqryTB_PRODUTOPRD_CATALOGO: TIntegerField
      FieldName = 'PRD_CATALOGO'
      Origin = 'PRD_CATALOGO'
    end
    object fdqryTB_PRODUTOPRD_METRAGEM_CUBICA: TBCDField
      FieldName = 'PRD_METRAGEM_CUBICA'
      Origin = 'PRD_METRAGEM_CUBICA'
      Precision = 18
    end
    object fdqryTB_PRODUTOPRD_DT_INI_PROM: TDateField
      FieldName = 'PRD_DT_INI_PROM'
      Origin = 'PRD_DT_INI_PROM'
    end
    object fdqryTB_PRODUTOPRD_DT_FIM_PROM: TDateField
      FieldName = 'PRD_DT_FIM_PROM'
      Origin = 'PRD_DT_FIM_PROM'
    end
    object fdqryTB_PRODUTOPRD_VALOR_PROM: TBCDField
      FieldName = 'PRD_VALOR_PROM'
      Origin = 'PRD_VALOR_PROM'
      Precision = 18
    end
    object fdqryTB_PRODUTOPRD_BALANCA_TECLA: TIntegerField
      FieldName = 'PRD_BALANCA_TECLA'
      Origin = 'PRD_BALANCA_TECLA'
    end
    object fdqryTB_PRODUTOPRD_BALANCA_VALIDADE: TIntegerField
      FieldName = 'PRD_BALANCA_VALIDADE'
      Origin = 'PRD_BALANCA_VALIDADE'
    end
    object fdqryTB_PRODUTOPRD_BALANCA_TIPO: TIntegerField
      FieldName = 'PRD_BALANCA_TIPO'
      Origin = 'PRD_BALANCA_TIPO'
    end
    object fdqryTB_PRODUTOPRD_BALANCA_CODIGO: TIntegerField
      FieldName = 'PRD_BALANCA_CODIGO'
      Origin = 'PRD_BALANCA_CODIGO'
    end
    object fdqryTB_PRODUTOPRD_PRECO_TABLET: TBCDField
      FieldName = 'PRD_PRECO_TABLET'
      Origin = 'PRD_PRECO_TABLET'
      Precision = 18
    end
    object fdqryTB_PRODUTOPRD_PRECO_CUSTO_LIQ: TBCDField
      FieldName = 'PRD_PRECO_CUSTO_LIQ'
      Origin = 'PRD_PRECO_CUSTO_LIQ'
      Precision = 18
    end
    object fdqryTB_PRODUTOPRD_SELECIONADO: TStringField
      FieldName = 'PRD_SELECIONADO'
      Origin = 'PRD_SELECIONADO'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_FRACIONADO: TStringField
      FieldName = 'PRD_FRACIONADO'
      Origin = 'PRD_FRACIONADO'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_SITE_DESCRICAO: TStringField
      FieldName = 'PRD_SITE_DESCRICAO'
      Origin = 'PRD_SITE_DESCRICAO'
      Size = 255
    end
    object fdqryTB_PRODUTOPRD_SITE_ALTURA: TBCDField
      FieldName = 'PRD_SITE_ALTURA'
      Origin = 'PRD_SITE_ALTURA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTOPRD_SITE_LARGURA: TBCDField
      FieldName = 'PRD_SITE_LARGURA'
      Origin = 'PRD_SITE_LARGURA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTOPRD_SITE_COMPRIMENTO: TBCDField
      FieldName = 'PRD_SITE_COMPRIMENTO'
      Origin = 'PRD_SITE_COMPRIMENTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTOPRD_SITE_IMAGEM1: TStringField
      FieldName = 'PRD_SITE_IMAGEM1'
      Origin = 'PRD_SITE_IMAGEM1'
      Size = 255
    end
    object fdqryTB_PRODUTOPRD_SITE_IMAGEM2: TStringField
      FieldName = 'PRD_SITE_IMAGEM2'
      Origin = 'PRD_SITE_IMAGEM2'
      Size = 255
    end
    object fdqryTB_PRODUTOPRD_SITE_IMAGEM3: TStringField
      FieldName = 'PRD_SITE_IMAGEM3'
      Origin = 'PRD_SITE_IMAGEM3'
      Size = 255
    end
    object fdqryTB_PRODUTOPRD_APLICA_DESCONTO_TABLET: TStringField
      FieldName = 'PRD_APLICA_DESCONTO_TABLET'
      Origin = 'PRD_APLICA_DESCONTO_TABLET'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_LOCAL_PREPARO: TIntegerField
      FieldName = 'PRD_LOCAL_PREPARO'
      Origin = 'PRD_LOCAL_PREPARO'
    end
    object fdqryTB_PRODUTOPRD_ESTOQUE: TBCDField
      FieldName = 'PRD_ESTOQUE'
      Origin = 'PRD_ESTOQUE'
      Precision = 18
    end
    object fdqryTB_PRODUTOPRD_ESTOQUE_NF: TBCDField
      FieldName = 'PRD_ESTOQUE_NF'
      Origin = 'PRD_ESTOQUE_NF'
      Precision = 18
    end
    object fdqryTB_PRODUTOPRD_SITE_UN_VENDA: TStringField
      FieldName = 'PRD_SITE_UN_VENDA'
      Origin = 'PRD_SITE_UN_VENDA'
      Size = 3
    end
    object fdqryTB_PRODUTOPRD_SITE_QTDE_CAIXA: TBCDField
      FieldName = 'PRD_SITE_QTDE_CAIXA'
      Origin = 'PRD_SITE_QTDE_CAIXA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTOPRD_SITE_PRECO_VENDA: TBCDField
      FieldName = 'PRD_SITE_PRECO_VENDA'
      Origin = 'PRD_SITE_PRECO_VENDA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTOPRD_FATOR_VOLUME: TStringField
      FieldName = 'PRD_FATOR_VOLUME'
      Origin = 'PRD_FATOR_VOLUME'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_VOLUME: TIntegerField
      FieldName = 'PRD_VOLUME'
      Origin = 'PRD_VOLUME'
    end
    object fdqryTB_PRODUTOPRD_UTILIZAR_GRADE: TStringField
      FieldName = 'PRD_UTILIZAR_GRADE'
      Origin = 'PRD_UTILIZAR_GRADE'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_CODIGO_CARDAPIO: TIntegerField
      FieldName = 'PRD_CODIGO_CARDAPIO'
      Origin = 'PRD_CODIGO_CARDAPIO'
    end
    object fdqryTB_PRODUTOPRD_LIMITE_DESCONTO: TBCDField
      FieldName = 'PRD_LIMITE_DESCONTO'
      Origin = 'PRD_LIMITE_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTOPRD_CUSTO_PRATELEIRA: TBCDField
      FieldName = 'PRD_CUSTO_PRATELEIRA'
      Origin = 'PRD_CUSTO_PRATELEIRA'
      Precision = 18
    end
    object fdqryTB_PRODUTOPRD_CODIGO_ANP: TIntegerField
      FieldName = 'PRD_CODIGO_ANP'
      Origin = 'PRD_CODIGO_ANP'
    end
    object fdqryTB_PRODUTOPRD_PERCENTUAL_GLP: TBCDField
      FieldName = 'PRD_PERCENTUAL_GLP'
      Origin = 'PRD_PERCENTUAL_GLP'
      Precision = 18
      Size = 3
    end
    object fdqryTB_PRODUTOPRD_PERCENTUAL_GAS_NACIONAL: TBCDField
      FieldName = 'PRD_PERCENTUAL_GAS_NACIONAL'
      Origin = 'PRD_PERCENTUAL_GAS_NACIONAL'
      Precision = 18
      Size = 3
    end
    object fdqryTB_PRODUTOPRD_PERCENTUAL_GAS_IMPORTADO: TBCDField
      FieldName = 'PRD_PERCENTUAL_GAS_IMPORTADO'
      Origin = 'PRD_PERCENTUAL_GAS_IMPORTADO'
      Precision = 18
      Size = 3
    end
    object fdqryTB_PRODUTOPRD_PRECO_KG_ICMS: TBCDField
      FieldName = 'PRD_PRECO_KG_ICMS'
      Origin = 'PRD_PRECO_KG_ICMS'
      Precision = 18
      Size = 3
    end
    object fdqryTB_PRODUTOPRD_KG_UNID_GLP: TBCDField
      FieldName = 'PRD_KG_UNID_GLP'
      Origin = 'PRD_KG_UNID_GLP'
      Precision = 18
      Size = 3
    end
    object fdqryTB_PRODUTOPRD_DESC_PROD_ANP: TStringField
      FieldName = 'PRD_DESC_PROD_ANP'
      Origin = 'PRD_DESC_PROD_ANP'
      Size = 255
    end
    object fdqryTB_PRODUTOPRD_CONGELADOR: TIntegerField
      FieldName = 'PRD_CONGELADOR'
      Origin = 'PRD_CONGELADOR'
    end
    object fdqryTB_PRODUTOPRD_GELADEIRA: TIntegerField
      FieldName = 'PRD_GELADEIRA'
      Origin = 'PRD_GELADEIRA'
    end
    object fdqryTB_PRODUTOPRD_FORNECEDOR: TIntegerField
      FieldName = 'PRD_FORNECEDOR'
      Origin = 'PRD_FORNECEDOR'
    end
    object fdqryTB_PRODUTOPRD_CUSTO1: TBCDField
      FieldName = 'PRD_CUSTO1'
      Origin = 'PRD_CUSTO1'
      Precision = 18
    end
    object fdqryTB_PRODUTOPRD_CUSTO2: TBCDField
      FieldName = 'PRD_CUSTO2'
      Origin = 'PRD_CUSTO2'
      Precision = 18
    end
    object fdqryTB_PRODUTOPRD_CUSTO3: TBCDField
      FieldName = 'PRD_CUSTO3'
      Origin = 'PRD_CUSTO3'
      Precision = 18
    end
    object fdqryTB_PRODUTOPRD_PERC1: TBCDField
      FieldName = 'PRD_PERC1'
      Origin = 'PRD_PERC1'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTOPRD_PERC2: TBCDField
      FieldName = 'PRD_PERC2'
      Origin = 'PRD_PERC2'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTOPRD_STATUS_CIRCULACAO: TStringField
      FieldName = 'PRD_STATUS_CIRCULACAO'
      Origin = 'PRD_STATUS_CIRCULACAO'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_ESPECIAL: TStringField
      FieldName = 'PRD_ESPECIAL'
      Origin = 'PRD_ESPECIAL'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_PRECO_VENDA_ATACADO: TBCDField
      FieldName = 'PRD_PRECO_VENDA_ATACADO'
      Origin = 'PRD_PRECO_VENDA_ATACADO'
      Precision = 18
    end
    object fdqryTB_PRODUTOPRD_PRECO_VENDA_VAREJO: TBCDField
      FieldName = 'PRD_PRECO_VENDA_VAREJO'
      Origin = 'PRD_PRECO_VENDA_VAREJO'
      Precision = 18
    end
    object fdqryTB_PRODUTOPRD_PRECO_VENDA_SHOPPING: TBCDField
      FieldName = 'PRD_PRECO_VENDA_SHOPPING'
      Origin = 'PRD_PRECO_VENDA_SHOPPING'
      Precision = 18
    end
    object fdqryTB_PRODUTOPRD_MEDICAMENTO: TStringField
      FieldName = 'PRD_MEDICAMENTO'
      Origin = 'PRD_MEDICAMENTO'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_PRECO_MAX_CONSUMIDOR: TBCDField
      FieldName = 'PRD_PRECO_MAX_CONSUMIDOR'
      Origin = 'PRD_PRECO_MAX_CONSUMIDOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTOPRD_CODIGO_ANVISA: TStringField
      FieldName = 'PRD_CODIGO_ANVISA'
      Origin = 'PRD_CODIGO_ANVISA'
      Size = 15
    end
    object fdqryTB_PRODUTOPRD_RET: TStringField
      FieldName = 'PRD_RET'
      Origin = 'PRD_RET'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_RET_BASE_CFINAL_FORA: TBCDField
      FieldName = 'PRD_RET_BASE_CFINAL_FORA'
      Origin = 'PRD_RET_BASE_CFINAL_FORA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTOPRD_RET_BASE_REVENDA_FORA: TBCDField
      FieldName = 'PRD_RET_BASE_REVENDA_FORA'
      Origin = 'PRD_RET_BASE_REVENDA_FORA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTOPRD_RET_BASE_CFINAL_DENTRO: TBCDField
      FieldName = 'PRD_RET_BASE_CFINAL_DENTRO'
      Origin = 'PRD_RET_BASE_CFINAL_DENTRO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTOPRD_RET_BASE_REVENDA_DENTRO: TBCDField
      FieldName = 'PRD_RET_BASE_REVENDA_DENTRO'
      Origin = 'PRD_RET_BASE_REVENDA_DENTRO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTOPRD_DT_CONSULTA_IMENDES: TDateField
      FieldName = 'PRD_DT_CONSULTA_IMENDES'
      Origin = 'PRD_DT_CONSULTA_IMENDES'
    end
    object fdqryTB_PRODUTOPRD_STATUS_CONSULTA_IMENDES: TStringField
      FieldName = 'PRD_STATUS_CONSULTA_IMENDES'
      Origin = 'PRD_STATUS_CONSULTA_IMENDES'
      Size = 2000
    end
    object fdqryTB_PRODUTOPRD_HR_CONSULTA_IMENDES: TTimeField
      FieldName = 'PRD_HR_CONSULTA_IMENDES'
      Origin = 'PRD_HR_CONSULTA_IMENDES'
    end
    object fdqryTB_PRODUTOPRD_CONTROLE_IMENDES: TIntegerField
      FieldName = 'PRD_CONTROLE_IMENDES'
      Origin = 'PRD_CONTROLE_IMENDES'
    end
    object fdqryTB_PRODUTOPRD_CODIGO_IMENDES: TIntegerField
      FieldName = 'PRD_CODIGO_IMENDES'
      Origin = 'PRD_CODIGO_IMENDES'
    end
    object fdqryTB_PRODUTOPRD_IMAGEM: TBlobField
      FieldName = 'PRD_IMAGEM'
      Origin = 'PRD_IMAGEM'
    end
    object fdqryTB_PRODUTOPRD_CONTROLA_LOTE: TStringField
      FieldName = 'PRD_CONTROLA_LOTE'
      Origin = 'PRD_CONTROLA_LOTE'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_CODIGO: TStringField
      FieldName = 'PRD_CODIGO'
      Origin = 'PRD_CODIGO'
    end
    object fdqryTB_PRODUTOPRD_GERENCIAL: TStringField
      FieldName = 'PRD_GERENCIAL'
      Origin = 'PRD_GERENCIAL'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_INFORMAR_TOTAL: TStringField
      FieldName = 'PRD_INFORMAR_TOTAL'
      Origin = 'PRD_INFORMAR_TOTAL'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_SISTEMA: TStringField
      FieldName = 'PRD_SISTEMA'
      Origin = 'PRD_SISTEMA'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_SETOR: TIntegerField
      FieldName = 'PRD_SETOR'
      Origin = 'PRD_SETOR'
    end
    object fdqryTB_PRODUTOPRD_IMPRIMIR_RESTAURANTE: TStringField
      FieldName = 'PRD_IMPRIMIR_RESTAURANTE'
      Origin = 'PRD_IMPRIMIR_RESTAURANTE'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_STATUS_RESTAURANTE: TStringField
      FieldName = 'PRD_STATUS_RESTAURANTE'
      Origin = 'PRD_STATUS_RESTAURANTE'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_ATUAL_FORN: TStringField
      FieldName = 'PRD_ATUAL_FORN'
      Origin = 'PRD_ATUAL_FORN'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_OBS_RESUMIDA: TStringField
      FieldName = 'PRD_OBS_RESUMIDA'
      Origin = 'PRD_OBS_RESUMIDA'
      Size = 200
    end
    object fdqryTB_PRODUTOPRD_ALTERAR_PRECO: TStringField
      FieldName = 'PRD_ALTERAR_PRECO'
      Origin = 'PRD_ALTERAR_PRECO'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_OBRIGAR_VALIDADE_LOTE: TStringField
      FieldName = 'PRD_OBRIGAR_VALIDADE_LOTE'
      Origin = 'PRD_OBRIGAR_VALIDADE_LOTE'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_VALIDAR_QTDE_LOTE: TStringField
      FieldName = 'PRD_VALIDAR_QTDE_LOTE'
      Origin = 'PRD_VALIDAR_QTDE_LOTE'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_USAR_LIGACAO: TStringField
      FieldName = 'PRD_USAR_LIGACAO'
      Origin = 'PRD_USAR_LIGACAO'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_PRODUTO_NF: TIntegerField
      FieldName = 'PRD_PRODUTO_NF'
      Origin = 'PRD_PRODUTO_NF'
    end
    object fdqryTB_PRODUTOPRD_VASILHAME: TIntegerField
      FieldName = 'PRD_VASILHAME'
      Origin = 'PRD_VASILHAME'
    end
    object fdqryTB_PRODUTOPRD_STATUS_VASILHAME: TStringField
      FieldName = 'PRD_STATUS_VASILHAME'
      Origin = 'PRD_STATUS_VASILHAME'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_MOEDA: TIntegerField
      FieldName = 'PRD_MOEDA'
      Origin = 'PRD_MOEDA'
    end
    object fdqryTB_PRODUTOPRD_IFOOD: TStringField
      FieldName = 'PRD_IFOOD'
      Origin = 'PRD_IFOOD'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_WORDPRESS: TStringField
      FieldName = 'PRD_WORDPRESS'
      Origin = 'PRD_WORDPRESS'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_PRECO_MINIMO: TFMTBCDField
      FieldName = 'PRD_PRECO_MINIMO'
      Origin = 'PRD_PRECO_MINIMO'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTOPRD_FAVORITO: TStringField
      FieldName = 'PRD_FAVORITO'
      Origin = 'PRD_FAVORITO'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_TIPO_VALIDADE: TStringField
      FieldName = 'PRD_TIPO_VALIDADE'
      Origin = 'PRD_TIPO_VALIDADE'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_VALOR_VALIDADE: TIntegerField
      FieldName = 'PRD_VALOR_VALIDADE'
      Origin = 'PRD_VALOR_VALIDADE'
    end
    object fdqryTB_PRODUTOPRD_FORN_LOTE: TStringField
      FieldName = 'PRD_FORN_LOTE'
      Origin = 'PRD_FORN_LOTE'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_INFADPROD: TStringField
      FieldName = 'PRD_INFADPROD'
      Origin = 'PRD_INFADPROD'
      Size = 500
    end
    object fdqryTB_PRODUTOPRD_TIPO_VALOR_PROM: TStringField
      FieldName = 'PRD_TIPO_VALOR_PROM'
      Origin = 'PRD_TIPO_VALOR_PROM'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_CASAS_DECIMAIS_PRECO: TIntegerField
      FieldName = 'PRD_CASAS_DECIMAIS_PRECO'
      Origin = 'PRD_CASAS_DECIMAIS_PRECO'
    end
    object fdqryTB_PRODUTOPRD_ID_IFOOD: TStringField
      FieldName = 'PRD_ID_IFOOD'
      Origin = 'PRD_ID_IFOOD'
      Size = 100
    end
    object fdqryTB_PRODUTOPRD_PRECO_MINIMO_PERC: TBCDField
      FieldName = 'PRD_PRECO_MINIMO_PERC'
      Origin = 'PRD_PRECO_MINIMO_PERC'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTOPRD_CODIGO_FISCAL: TStringField
      FieldName = 'PRD_CODIGO_FISCAL'
      Origin = 'PRD_CODIGO_FISCAL'
      Size = 60
    end
    object fdqryTB_PRODUTOPRD_DT_CODIGO: TDateField
      FieldName = 'PRD_DT_CODIGO'
      Origin = 'PRD_DT_CODIGO'
    end
    object fdqryTB_PRODUTOPRD_CODIGO_FISCAL_ANT: TStringField
      FieldName = 'PRD_CODIGO_FISCAL_ANT'
      Origin = 'PRD_CODIGO_FISCAL_ANT'
      Size = 60
    end
    object fdqryTB_PRODUTOPRD_DT_CODIGO_ANT: TDateField
      FieldName = 'PRD_DT_CODIGO_ANT'
      Origin = 'PRD_DT_CODIGO_ANT'
    end
    object fdqryTB_PRODUTOPRD_VENDER_AREA_VOLUME: TStringField
      FieldName = 'PRD_VENDER_AREA_VOLUME'
      Origin = 'PRD_VENDER_AREA_VOLUME'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_QUARENTENA_AO_PRODUZIR: TStringField
      FieldName = 'PRD_QUARENTENA_AO_PRODUZIR'
      Origin = 'PRD_QUARENTENA_AO_PRODUZIR'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_QUARENTENA_DIAS: TIntegerField
      FieldName = 'PRD_QUARENTENA_DIAS'
      Origin = 'PRD_QUARENTENA_DIAS'
    end
    object fdqryTB_PRODUTOPRD_TRAY: TStringField
      FieldName = 'PRD_TRAY'
      Origin = 'PRD_TRAY'
      Size = 100
    end
    object fdqryTB_PRODUTOPRD_LARGURA: TFMTBCDField
      FieldName = 'PRD_LARGURA'
      Origin = 'PRD_LARGURA'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTOPRD_ALTURA: TFMTBCDField
      FieldName = 'PRD_ALTURA'
      Origin = 'PRD_ALTURA'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTOPRD_PROFUNDIDADE: TFMTBCDField
      FieldName = 'PRD_PROFUNDIDADE'
      Origin = 'PRD_PROFUNDIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTOPRD_PIZZA: TStringField
      FieldName = 'PRD_PIZZA'
      Origin = 'PRD_PIZZA'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_NR_PEDACOS: TIntegerField
      FieldName = 'PRD_NR_PEDACOS'
      Origin = 'PRD_NR_PEDACOS'
    end
    object fdqryTB_PRODUTOPRD_MAX_SABORES: TIntegerField
      FieldName = 'PRD_MAX_SABORES'
      Origin = 'PRD_MAX_SABORES'
    end
    object fdqryTB_PRODUTOPRD_MONTAR_PRECO_SABORES: TStringField
      FieldName = 'PRD_MONTAR_PRECO_SABORES'
      Origin = 'PRD_MONTAR_PRECO_SABORES'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_TIPO_CASHBACK: TStringField
      FieldName = 'PRD_TIPO_CASHBACK'
      Origin = 'PRD_TIPO_CASHBACK'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_VALOR_CASHBACK: TBCDField
      FieldName = 'PRD_VALOR_CASHBACK'
      Origin = 'PRD_VALOR_CASHBACK'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTOPRD_SOLICITA_COD_DEV_VASILHAME: TStringField
      FieldName = 'PRD_SOLICITA_COD_DEV_VASILHAME'
      Origin = 'PRD_SOLICITA_COD_DEV_VASILHAME'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_AREA_CAIXA: TFMTBCDField
      FieldName = 'PRD_AREA_CAIXA'
      Origin = 'PRD_AREA_CAIXA'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTOPRD_ID_WORDPRESS: TStringField
      FieldName = 'PRD_ID_WORDPRESS'
      Origin = 'PRD_ID_WORDPRESS'
      Size = 100
    end
    object fdqryTB_PRODUTOPRD_URL_BBIMG: TStringField
      FieldName = 'PRD_URL_BBIMG'
      Origin = 'PRD_URL_BBIMG'
      Size = 2000
    end
    object fdqryTB_PRODUTOPRD_APLICAR_TX_SERVICO: TStringField
      FieldName = 'PRD_APLICAR_TX_SERVICO'
      Origin = 'PRD_APLICAR_TX_SERVICO'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_TIPO_VARIACAO: TIntegerField
      FieldName = 'PRD_TIPO_VARIACAO'
      Origin = 'PRD_TIPO_VARIACAO'
    end
    object fdqryTB_PRODUTOPRD_ID_MELI: TStringField
      FieldName = 'PRD_ID_MELI'
      Origin = 'PRD_ID_MELI'
      Size = 50
    end
    object fdqryTB_PRODUTOPRD_SKU: TStringField
      FieldName = 'PRD_SKU'
      Origin = 'PRD_SKU'
      Size = 100
    end
    object fdqryTB_PRODUTOPRD_ULTIMO_ENVIO_ECOMMERCE: TSQLTimeStampField
      FieldName = 'PRD_ULTIMO_ENVIO_ECOMMERCE'
      Origin = 'PRD_ULTIMO_ENVIO_ECOMMERCE'
    end
    object fdqryTB_PRODUTOPRD_IFOOD_SERVES: TStringField
      FieldName = 'PRD_IFOOD_SERVES'
      Origin = 'PRD_IFOOD_SERVES'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_QTD_MAX_SENHA: TFMTBCDField
      FieldName = 'PRD_QTD_MAX_SENHA'
      Origin = 'PRD_QTD_MAX_SENHA'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTOPRD_PRECO_COMPRA: TFMTBCDField
      FieldName = 'PRD_PRECO_COMPRA'
      Origin = 'PRD_PRECO_COMPRA'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTOPRD_CUSTO_AQUISICAO: TFMTBCDField
      FieldName = 'PRD_CUSTO_AQUISICAO'
      Origin = 'PRD_CUSTO_AQUISICAO'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTOPRD_CUSTO_CONTABIL: TFMTBCDField
      FieldName = 'PRD_CUSTO_CONTABIL'
      Origin = 'PRD_CUSTO_CONTABIL'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTOPRD_INF_ADC_C177: TStringField
      FieldName = 'PRD_INF_ADC_C177'
      Origin = 'PRD_INF_ADC_C177'
      Size = 30
    end
    object fdqryTB_PRODUTOPRD_CESTA_BASICA: TStringField
      FieldName = 'PRD_CESTA_BASICA'
      Origin = 'PRD_CESTA_BASICA'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_REFEICAO: TStringField
      FieldName = 'PRD_REFEICAO'
      Origin = 'PRD_REFEICAO'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_CUSTO_CX_MASTER: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_CUSTO_CX_MASTER'
      Origin = 'PRD_CUSTO_CX_MASTER'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTOCUSTO_MEDIO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'CUSTO_MEDIO'
      Origin = 'CUSTO_MEDIO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryTB_PRODUTOCUSTO_MEDIO_NF: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'CUSTO_MEDIO_NF'
      Origin = 'CUSTO_MEDIO_NF'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryTB_PRODUTOESTOQUE_RESERVADO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'ESTOQUE_RESERVADO'
      Origin = 'ESTOQUE_RESERVADO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryTB_PRODUTOESTOQUE_PRODUTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'ESTOQUE_PRODUTO'
      Origin = 'ESTOQUE_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryTB_PRODUTOESTOQUE_PRODUTO_NF: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'ESTOQUE_PRODUTO_NF'
      Origin = 'ESTOQUE_PRODUTO_NF'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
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
      '    tb_produto_movimento.prdm_usuario,'
      '    tb_produto_movimento.prdm_grade,'
      '    tb_produto_movimento.prdm_historico,'
      '    tb_produto_movimento.prdm_custo_dia,'
      '    tb_produto_movimento.prdm_custo_dia_total,'
      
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
    Left = 808
    Top = 24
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
    object fdqryLISTA_PRODUTO_MOVPRDM_CUSTO_DIA: TBCDField
      DisplayLabel = 'Custo Dia'
      FieldName = 'PRDM_CUSTO_DIA'
      Origin = 'PRDM_CUSTO_DIA'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_MOVPRDM_CUSTO_DIA_TOTAL: TBCDField
      DisplayLabel = 'Total Custo'
      FieldName = 'PRDM_CUSTO_DIA_TOTAL'
      Origin = 'PRDM_CUSTO_DIA_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
  end
  object dsLISTA_PRODUTO: TDataSource
    DataSet = fdqryLISTA_PRODUTO
    Left = 165
    Top = 90
  end
  object dsTB_PRODUTO: TDataSource
    DataSet = fdqryTB_PRODUTO
    Left = 264
    Top = 74
  end
  object dsLISTA_PRODUTO_MOV: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PRODUTO_MOV
    Left = 808
    Top = 74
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
      
        '    case when tb_produto.prd_status = '#39'P'#39' then tb_produto.prd_va' +
        'lor_prom'
      
        '                                          else tb_produto.prd_pr' +
        'eco_venda'
      '    end as prd_preco_venda,'
      '    tb_produto.prd_utilizar_grade,    '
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
      '    tb_produto.prd_status,'
      '    case tb_produto.prd_controla_estoque when '#39'N'#39' then 0    '
      
        '                                         else tb_produto.prd_est' +
        'oque_nf                '
      '    end as estoque_produto,'
      '    case tb_produto.prd_controla_estoque when '#39'N'#39' then 0    '
      
        '                                         else tb_produto.prd_est' +
        'oque'
      '    end as estoque_deposito,'
      '    tb_produto.prd_especial,'
      '    tb_produto.prd_preco_venda_atacado,'
      '    tb_produto.prd_preco_venda_varejo'
      'from tb_produto'
      'where'
      '  (tb_produto.prd_empresa = :prd_empresa)'
      ' and '
      '  (tb_produto.prd_status <> '#39'I'#39')  '
      'order by tb_produto.prd_descricao')
    Left = 1168
    Top = 24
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
    object fdqryPESQUISA_PRODUTOPRD_COD_BARRAS: TStringField
      DisplayLabel = 'C'#243'digo Barras'
      DisplayWidth = 15
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
    end
    object fdqryPESQUISA_PRODUTOPRD_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      DisplayWidth = 56
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryPESQUISA_PRODUTOPRD_TIPO_PRODUTO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo Produto'
      DisplayWidth = 12
      FieldName = 'PRD_TIPO_PRODUTO'
      Origin = 'PRD_TIPO_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 7
    end
    object fdqryPESQUISA_PRODUTOPRD_UN_VENDA: TStringField
      DisplayLabel = 'UN '
      DisplayWidth = 4
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 3
    end
    object fdqryPESQUISA_PRODUTOPRD_PRECO_VENDA: TBCDField
      DisplayLabel = 'Pre'#231'o Venda'
      DisplayWidth = 12
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryPESQUISA_PRODUTOPRD_REFERENCIA: TStringField
      DisplayLabel = 'Refer'#234'ncia'
      DisplayWidth = 15
      FieldName = 'PRD_REFERENCIA'
      Origin = 'PRD_REFERENCIA'
    end
    object fdqryPESQUISA_PRODUTOESTOQUE_PRODUTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Estoque'
      DisplayWidth = 12
      FieldName = 'ESTOQUE_PRODUTO'
      Origin = 'ESTOQUE_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.000'
      Precision = 18
    end
    object fdqryPESQUISA_PRODUTOPRD_GRUPO: TIntegerField
      FieldName = 'PRD_GRUPO'
      Origin = 'PRD_GRUPO'
      Visible = False
    end
    object fdqryPESQUISA_PRODUTOPRD_SUBGRUPO: TIntegerField
      FieldName = 'PRD_SUBGRUPO'
      Origin = 'PRD_SUBGRUPO'
      Visible = False
    end
    object fdqryPESQUISA_PRODUTOPRD_MARCA: TIntegerField
      FieldName = 'PRD_MARCA'
      Origin = 'PRD_MARCA'
      Visible = False
    end
    object fdqryPESQUISA_PRODUTOPRD_UN_COMPRA: TStringField
      FieldName = 'PRD_UN_COMPRA'
      Origin = 'PRD_UN_COMPRA'
      Visible = False
      Size = 3
    end
    object fdqryPESQUISA_PRODUTOPRD_PRECO_CUSTO: TBCDField
      FieldName = 'PRD_PRECO_CUSTO'
      Origin = 'PRD_PRECO_CUSTO'
      Visible = False
      Precision = 18
    end
    object fdqryPESQUISA_PRODUTOPRD_UTILIZAR_GRADE: TStringField
      FieldName = 'PRD_UTILIZAR_GRADE'
      Origin = 'PRD_UTILIZAR_GRADE'
      Visible = False
      Size = 1
    end
    object fdqryPESQUISA_PRODUTOPRD_STATUS: TStringField
      FieldName = 'PRD_STATUS'
      Origin = 'PRD_STATUS'
      Visible = False
      Size = 1
    end
    object fdqryPESQUISA_PRODUTOPRD_ESPECIAL: TStringField
      FieldName = 'PRD_ESPECIAL'
      Origin = 'PRD_ESPECIAL'
      Visible = False
      Size = 1
    end
    object fdqryPESQUISA_PRODUTOPRD_PRECO_VENDA_ATACADO: TBCDField
      FieldName = 'PRD_PRECO_VENDA_ATACADO'
      Origin = 'PRD_PRECO_VENDA_ATACADO'
      Visible = False
      Precision = 18
    end
    object fdqryPESQUISA_PRODUTOPRD_PRECO_VENDA_VAREJO: TBCDField
      FieldName = 'PRD_PRECO_VENDA_VAREJO'
      Origin = 'PRD_PRECO_VENDA_VAREJO'
      Visible = False
      Precision = 18
    end
    object fdqryPESQUISA_PRODUTOESTOQUE_DEPOSITO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = ' Dep'#243'sito'
      DisplayWidth = 12
      FieldName = 'ESTOQUE_DEPOSITO'
      Origin = 'ESTOQUE_DEPOSITO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
    end
  end
  object dsPESQUISA_PRODUTO: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_PRODUTO
    Left = 1168
    Top = 74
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
    Left = 440
    Top = 24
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
      FieldName = 'PRDT_TIPO_PRODUTO'
      Origin = 'PRDT_TIPO_PRODUTO'
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CST: TStringField
      FieldName = 'PRDT_ICMS_CST'
      Origin = 'PRDT_ICMS_CST'
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ALIQ: TBCDField
      FieldName = 'PRDT_ICMS_ALIQ'
      Origin = 'PRDT_ICMS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_CST: TStringField
      FieldName = 'PRDT_IPI_CST'
      Origin = 'PRDT_IPI_CST'
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_ALIQ: TBCDField
      FieldName = 'PRDT_IPI_ALIQ'
      Origin = 'PRDT_IPI_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_CST_SAI: TStringField
      FieldName = 'PRDT_PIS_CST_SAI'
      Origin = 'PRDT_PIS_CST_SAI'
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_NAT: TStringField
      FieldName = 'PRDT_PIS_NAT'
      Origin = 'PRDT_PIS_NAT'
      Size = 3
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_ALIQ_SAI: TBCDField
      FieldName = 'PRDT_PIS_ALIQ_SAI'
      Origin = 'PRDT_PIS_ALIQ_SAI'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_CST_ENT: TStringField
      FieldName = 'PRDT_PIS_CST_ENT'
      Origin = 'PRDT_PIS_CST_ENT'
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_ALIQ_ENT: TBCDField
      FieldName = 'PRDT_PIS_ALIQ_ENT'
      Origin = 'PRDT_PIS_ALIQ_ENT'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_CONFINS_CST_SAI: TStringField
      FieldName = 'PRDT_CONFINS_CST_SAI'
      Origin = 'PRDT_CONFINS_CST_SAI'
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_CONFINS_NAT: TStringField
      FieldName = 'PRDT_CONFINS_NAT'
      Origin = 'PRDT_CONFINS_NAT'
      Size = 3
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_CONFINS_ALIQ_SAI: TBCDField
      FieldName = 'PRDT_CONFINS_ALIQ_SAI'
      Origin = 'PRDT_CONFINS_ALIQ_SAI'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_CONFINS_CST_ENT: TStringField
      FieldName = 'PRDT_CONFINS_CST_ENT'
      Origin = 'PRDT_CONFINS_CST_ENT'
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_CONFINS_ALIQ_ENT: TBCDField
      FieldName = 'PRDT_CONFINS_ALIQ_ENT'
      Origin = 'PRDT_CONFINS_ALIQ_ENT'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ORIGEM: TStringField
      FieldName = 'PRDT_ICMS_ORIGEM'
      Origin = 'PRDT_ICMS_ORIGEM'
      Size = 1
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN: TStringField
      FieldName = 'PRDT_ICMS_CSOSN'
      Origin = 'PRDT_ICMS_CSOSN'
      Size = 4
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ALIQ_CRED: TBCDField
      FieldName = 'PRDT_ICMS_ALIQ_CRED'
      Origin = 'PRDT_ICMS_ALIQ_CRED'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_MVA: TBCDField
      FieldName = 'PRDT_ICMS_MVA'
      Origin = 'PRDT_ICMS_MVA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_TRIBUTACAO_ECF: TStringField
      FieldName = 'PRDT_TRIBUTACAO_ECF'
      Origin = 'PRDT_TRIBUTACAO_ECF'
      Size = 1
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ST_MOD_BC: TIntegerField
      FieldName = 'PRDT_ICMS_ST_MOD_BC'
      Origin = 'PRDT_ICMS_ST_MOD_BC'
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ST_ALIQ: TBCDField
      FieldName = 'PRDT_ICMS_ST_ALIQ'
      Origin = 'PRDT_ICMS_ST_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ST_RED_BC: TBCDField
      FieldName = 'PRDT_ICMS_ST_RED_BC'
      Origin = 'PRDT_ICMS_ST_RED_BC'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_RED_BC: TBCDField
      FieldName = 'PRDT_ICMS_RED_BC'
      Origin = 'PRDT_ICMS_RED_BC'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_GRUPO_TRIB: TIntegerField
      FieldName = 'PRDT_GRUPO_TRIB'
      Origin = 'PRDT_GRUPO_TRIB'
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_CEST: TStringField
      FieldName = 'PRDT_CEST'
      Origin = 'PRDT_CEST'
      Size = 7
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_CEST_NCM: TStringField
      FieldName = 'PRDT_CEST_NCM'
      Origin = 'PRDT_CEST_NCM'
      Size = 8
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_CALCULA_FCI: TStringField
      FieldName = 'PRDT_CALCULA_FCI'
      Origin = 'PRDT_CALCULA_FCI'
      Size = 1
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_CODIGO_FCI: TStringField
      FieldName = 'PRDT_CODIGO_FCI'
      Origin = 'PRDT_CODIGO_FCI'
      Size = 50
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_CONTEUDO_IMPORTACAO: TBCDField
      FieldName = 'PRDT_CONTEUDO_IMPORTACAO'
      Origin = 'PRDT_CONTEUDO_IMPORTACAO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_ULTIMO_FCI: TIntegerField
      FieldName = 'PRDT_ULTIMO_FCI'
      Origin = 'PRDT_ULTIMO_FCI'
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_DT_FCI: TSQLTimeStampField
      FieldName = 'PRDT_DT_FCI'
      Origin = 'PRDT_DT_FCI'
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_FCP_ALIQ: TBCDField
      FieldName = 'PRDT_FCP_ALIQ'
      Origin = 'PRDT_FCP_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_FCP_ST_ALIQ: TBCDField
      FieldName = 'PRDT_FCP_ST_ALIQ'
      Origin = 'PRDT_FCP_ST_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_FCP_ST_BC_RET: TBCDField
      FieldName = 'PRDT_FCP_ST_BC_RET'
      Origin = 'PRDT_FCP_ST_BC_RET'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_FCP_ST_VALOR_RET: TBCDField
      FieldName = 'PRDT_FCP_ST_VALOR_RET'
      Origin = 'PRDT_FCP_ST_VALOR_RET'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_ST_BC_RET: TBCDField
      FieldName = 'PRDT_ST_BC_RET'
      Origin = 'PRDT_ST_BC_RET'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_ST_VALOR_RET: TBCDField
      FieldName = 'PRDT_ST_VALOR_RET'
      Origin = 'PRDT_ST_VALOR_RET'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_VALOR_RET: TBCDField
      FieldName = 'PRDT_ICMS_VALOR_RET'
      Origin = 'PRDT_ICMS_VALOR_RET'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_FCP_ST_ALIQ_RET: TBCDField
      FieldName = 'PRDT_FCP_ST_ALIQ_RET'
      Origin = 'PRDT_FCP_ST_ALIQ_RET'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_MOT_DESON: TIntegerField
      FieldName = 'PRDT_MOT_DESON'
      Origin = 'PRDT_MOT_DESON'
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_COD_BENEF: TStringField
      FieldName = 'PRDT_COD_BENEF'
      Origin = 'PRDT_COD_BENEF'
      Size = 10
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_DIF_ALIQ: TBCDField
      FieldName = 'PRDT_DIF_ALIQ'
      Origin = 'PRDT_DIF_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_CST_ENT: TStringField
      FieldName = 'PRDT_IPI_CST_ENT'
      Origin = 'PRDT_IPI_CST_ENT'
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_ALIQ_ENT: TBCDField
      FieldName = 'PRDT_IPI_ALIQ_ENT'
      Origin = 'PRDT_IPI_ALIQ_ENT'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_IRRF_ALIQ: TBCDField
      FieldName = 'PRDT_IRRF_ALIQ'
      Origin = 'PRDT_IRRF_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_AMPARO_LEGAL_IMENDES: TBlobField
      FieldName = 'PRDT_AMPARO_LEGAL_IMENDES'
      Origin = 'PRDT_AMPARO_LEGAL_IMENDES'
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_ENQ: TStringField
      FieldName = 'PRDT_IPI_ENQ'
      Origin = 'PRDT_IPI_ENQ'
      Size = 3
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_BC: TBCDField
      FieldName = 'PRDT_ICMS_BC'
      Origin = 'PRDT_ICMS_BC'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_MONO: TBCDField
      FieldName = 'PRDT_ICMS_MONO'
      Origin = 'PRDT_ICMS_MONO'
      Precision = 18
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_MONO_RETEN: TBCDField
      FieldName = 'PRDT_ICMS_MONO_RETEN'
      Origin = 'PRDT_ICMS_MONO_RETEN'
      Precision = 18
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_RED_MONO: TBCDField
      FieldName = 'PRDT_ICMS_RED_MONO'
      Origin = 'PRDT_ICMS_RED_MONO'
      Precision = 18
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_MOT_RED_MONO: TStringField
      FieldName = 'PRDT_ICMS_MOT_RED_MONO'
      Origin = 'PRDT_ICMS_MOT_RED_MONO'
      Size = 1
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_MONO_RET: TBCDField
      FieldName = 'PRDT_ICMS_MONO_RET'
      Origin = 'PRDT_ICMS_MONO_RET'
      Precision = 18
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_MONO_DIF_ALIQ: TBCDField
      FieldName = 'PRDT_MONO_DIF_ALIQ'
      Origin = 'PRDT_MONO_DIF_ALIQ'
      Precision = 18
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_COD_CRED_PRESUMIDO: TStringField
      FieldName = 'PRDT_COD_CRED_PRESUMIDO'
      Origin = 'PRDT_COD_CRED_PRESUMIDO'
      Size = 10
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_CRED_PRESUMIDO_ALIQ: TBCDField
      FieldName = 'PRDT_CRED_PRESUMIDO_ALIQ'
      Origin = 'PRDT_CRED_PRESUMIDO_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_REGRA_TRIBUTARIA: TIntegerField
      FieldName = 'PRDT_REGRA_TRIBUTARIA'
      Origin = 'PRDT_REGRA_TRIBUTARIA'
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_TIPO_CREDITO: TStringField
      FieldName = 'PRDT_TIPO_CREDITO'
      Origin = 'PRDT_TIPO_CREDITO'
      Size = 3
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_CONTRIB_SOCIAL: TStringField
      FieldName = 'PRDT_CONTRIB_SOCIAL'
      Origin = 'PRDT_CONTRIB_SOCIAL'
      Size = 2
    end
    object fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_MOD_BC: TIntegerField
      FieldName = 'PRDT_ICMS_MOD_BC'
      Origin = 'PRDT_ICMS_MOD_BC'
    end
  end
  object dsTB_PRODUTO_TRIBUTO: TDataSource
    DataSet = fdqryTB_PRODUTO_TRIBUTO
    Left = 440
    Top = 74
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
    Left = 1168
    Top = 217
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
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select'
      
        '   tb_produto.prd_status,                                       ' +
        '                                                                ' +
        '                                      '
      '   tb_produto.prd_id,'
      
        '   tb_produto.prd_grupo,                                        ' +
        '                                                                ' +
        '                                  '
      '   tb_produto.prd_ncm,'
      '   tb_produto.prd_un_venda,'
      
        '   case when not (tb_produto.prd_cod_barras is null) then tb_pro' +
        'duto.prd_cod_barras                                             ' +
        '                                      '
      
        '        when (tb_produto.prd_cod_barras is null) then tb_produto' +
        '.prd_id                                                         ' +
        '                                      '
      '   end as prd_codigo,'
      '   tb_produto.prd_descricao,'
      '   tb_prod_grupo.pgru_descricao,'
      '   (select first 1 tb_produto_custo.prdc_preco_venda'
      '   from tb_produto_custo'
      '   where'
      '       ((tb_produto_custo.prdc_empresa = 1)'
      '     and'
      '       (tb_produto_custo.prdc_dt_movimento <= :data)'
      '     and'
      '       (tb_produto_custo.prdc_produto = tb_produto.prd_id))'
      
        '   order by tb_produto_custo.prdc_dt_movimento desc, tb_produto_' +
        'custo.prdc_origem_id) as prd_valor_venda,'
      
        '   (select first 1 (tb_produto_custo.prdc_preco_custo_novo + tb_' +
        'produto_custo.prdc_custo_adicional) as prdc_preco_custo'
      '   from tb_produto_custo'
      '   where'
      '       ((tb_produto_custo.prdc_empresa = 1)'
      '     and'
      '       (tb_produto_custo.prdc_dt_movimento <= :data)'
      '     and'
      '       (tb_produto_custo.prdc_produto = tb_produto.prd_id))'
      
        '   order by tb_produto_custo.prdc_dt_movimento desc, tb_produto_' +
        'custo.prdc_origem_id) as prd_valor_custo,'
      
        '   case :exibe_estoque when '#39'L'#39' then (select coalesce (produto_e' +
        'stoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, t' +
        'b_produto.prd_id, :data))             '
      
        '                       when '#39'D'#39' then (select coalesce (produto_e' +
        'stoque, 0) from sp_produto_estoque (tb_produto.prd_empresa, tb_p' +
        'roduto.prd_id, :data))                '
      '   end as estoque_produto,'
      
        '   (select coalesce (estoque_reservado, 0) from sp_produto_estoq' +
        'ue_reservado (tb_produto.prd_empresa, tb_produto.prd_id, :data))' +
        ' as estoque_reservado,'
      
        '   (tb_produto_tributo.prdt_icms_origem || tb_produto_tributo.pr' +
        'dt_icms_cst) as prdt_icms_cst,'
      
        '   (tb_produto_tributo.prdt_icms_origem ||  tb_produto_tributo.p' +
        'rdt_icms_csosn) as prdt_icms_csosn,'
      '   tb_produto.prd_preco_venda,'
      '   tb_produto.prd_preco_custo,'
      
        '   case :exibe_estoque when '#39'L'#39' then (select coalesce (custo_med' +
        'io, 0) from sp_produto_custo_medio_nf (tb_produto.prd_empresa, t' +
        'b_produto.prd_id, :data) )             '
      
        '                       when '#39'D'#39' then (select coalesce (custo_med' +
        'io, 0) from sp_produto_custo_medio (tb_produto.prd_empresa, tb_p' +
        'roduto.prd_id, :data) )                '
      '   end as custo_medio'
      'from tb_produto'
      
        '   left outer join tb_produto_tributo on (tb_produto.prd_empresa' +
        ' = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_' +
        'produto_tributo.prdt_produto)         '
      
        '   left outer join tb_prod_grupo on (tb_produto.prd_empresa = tb' +
        '_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_gr' +
        'upo.pgru_id)'
      'where'
      '   ('
      '      (tb_produto.prd_empresa = :prd_empresa)'
      '   )'
      'group by tb_produto.prd_grupo,'
      '         tb_produto.prd_status,'
      '         tb_produto.prd_id,'
      '         tb_produto.prd_ncm,'
      '         prd_codigo,'
      '         tb_produto.prd_descricao ,'
      '         tb_prod_grupo.pgru_descricao,'
      '         prd_valor_venda,'
      '         prd_valor_custo,'
      '         estoque_produto,'
      '         tb_produto.prd_empresa,'
      '         estoque_reservado,'
      '         tb_produto_tributo.prdt_icms_origem,'
      '         prdt_icms_cst,'
      '         prdt_icms_csosn,'
      '         tb_produto.prd_preco_venda,'
      '         tb_produto.prd_preco_custo,'
      '         custo_medio,'
      '         tb_produto.prd_un_venda'
      'order by tb_prod_grupo.pgru_descricao, tb_produto.prd_descricao')
    Left = 1168
    Top = 358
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
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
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
    object fdqryRel_Prod_Estoque_ValorPRD_UN_VENDA: TStringField
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 4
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
    Left = 264
    Top = 121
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
    Left = 264
    Top = 169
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
    Left = 85
    Top = 121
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
    Left = 85
    Top = 169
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
    Left = 440
    Top = 121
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
    Left = 440
    Top = 169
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
    Left = 1168
    Top = 266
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
    Left = 440
    Top = 266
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
    Left = 440
    Top = 217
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
      '    tb_produto_grade.prdg_referencia'
      'from tb_produto_grade'
      'where '
      '   ('
      '      (tb_produto_grade.prdg_empresa = :prdg_empresa)'
      '   and '
      '      (tb_produto_grade.prdg_produto = :prdg_produto)'
      '   and '
      '      (tb_produto_grade.prdg_grade = :prdg_grade)'
      '   )')
    Left = 264
    Top = 217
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
  end
  object dsTB_PRODUTO_GRADE: TDataSource
    DataSet = fdqryTB_PRODUTO_GRADE
    Left = 264
    Top = 266
  end
  object dsLISTA_PRODUTO_GRADE: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PRODUTO_GRADE
    Left = 85
    Top = 266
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
      '    tb_grade.gra_descricao,'
      
        '    (select coalesce (produto_estoque, 0) from sp_produto_grade_' +
        'estoque (tb_produto_grade.prdg_empresa, tb_produto_grade.prdg_pr' +
        'oduto, tb_produto_grade.prdg_grade, current_date) ) as estoque_g' +
        'rade'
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
    Left = 85
    Top = 217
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
      '    tb_produto_movimento_nf.pmnf_custo_dia,'
      '    tb_produto_movimento_nf.pmnf_custo_dia_total,'
      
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
    Left = 624
    Top = 24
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
    object fdqryLISTA_PRODUTO_MOV_NFPMNF_CUSTO_DIA: TBCDField
      FieldName = 'PMNF_CUSTO_DIA'
      Origin = 'PMNF_CUSTO_DIA'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_MOV_NFPMNF_CUSTO_DIA_TOTAL: TBCDField
      FieldName = 'PMNF_CUSTO_DIA_TOTAL'
      Origin = 'PMNF_CUSTO_DIA_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
  end
  object dsLISTA_PRODUTO_MOV_NF: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PRODUTO_MOV_NF
    Left = 624
    Top = 74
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
    Left = 992
    Top = 24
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
    Left = 992
    Top = 74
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
      
        '   left outer join tb_fornecedor on (tb_produto_custo.prdc_empre' +
        'sa = tb_fornecedor.for_empresa) and (tb_produto_custo.prdc_forne' +
        'cedor = tb_fornecedor.for_id)'
      'where '
      '   ('
      '      (tb_produto_custo.prdc_empresa = :prdc_empresa)'
      '   and '
      '      (tb_produto_custo.prdc_produto = :prdc_produto)'
      '   )'
      
        'order by tb_produto_custo.prdc_dt_movimento desc, tb_produto_cus' +
        'to.prdc_sequencia desc')
    Left = 992
    Top = 121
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
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_CUSTO_ADICIONAL: TBCDField
      DisplayLabel = 'Custo Adicional'
      FieldName = 'PRDC_CUSTO_ADICIONAL'
      Origin = 'PRDC_CUSTO_ADICIONAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_NOTA: TBCDField
      DisplayLabel = 'Pre'#231'o Nota'
      FieldName = 'PRDC_PRECO_NOTA'
      Origin = 'PRDC_PRECO_NOTA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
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
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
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
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_NOVO: TBCDField
      DisplayLabel = 'Custo Novo'
      FieldName = 'PRDC_PRECO_CUSTO_NOVO'
      Origin = 'PRDC_PRECO_CUSTO_NOVO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_SUG: TBCDField
      DisplayLabel = 'Venda Sugerido'
      FieldName = 'PRDC_PRECO_VENDA_SUG'
      Origin = 'PRDC_PRECO_VENDA_SUG'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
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
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_LIQ: TBCDField
      DisplayLabel = 'Custo Liq.'
      FieldName = 'PRDC_PRECO_CUSTO_LIQ'
      Origin = 'PRDC_PRECO_CUSTO_LIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
  end
  object dsLISTA_PRODUTO_CUSTO: TDataSource
    DataSet = fdqryLISTA_PRODUTO_CUSTO
    Left = 992
    Top = 169
  end
  object dsPESQUISA_PRODUTO_ESTOQUE: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_PRODUTO_ESTOQUE
    Left = 1168
    Top = 169
  end
  object fdqryRel_Prod_Estoque: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select'
      '    tb_produto.prd_status,'
      '    tb_produto.prd_id,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_un_venda,'
      ''
      
        '    (select coalesce (produto_estoque, 0) from sp_produto_estoqu' +
        'e (tb_produto.prd_empresa, tb_produto.prd_id, :data)) as estoque' +
        '_produto,'
      
        '    (select coalesce (produto_estoque, 0) from sp_produto_estoqu' +
        'e_nf (tb_produto.prd_empresa, tb_produto.prd_id, :data)) as esto' +
        'que_produto_nf'
      'from tb_produto'
      'where '
      '   ('
      '      (tb_produto.prd_empresa = :prd_empresa)'
      '   )'
      'order by tb_produto.prd_id')
    Left = 1168
    Top = 412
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
    object fdqryRel_Prod_EstoquePRD_UN_VENDA: TStringField
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 4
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
      '    tb_produto.prd_un_venda,'
      '    tb_produto.prd_caixa_master,'
      '    tb_produto.prd_qtde_caixa,'
      '    tb_produto.prd_preco_venda,    '
      '    tb_produto.prd_dt_ini_prom,'
      '    tb_produto.prd_dt_fim_prom,'
      '    tb_produto.prd_valor_prom,'
      '    tb_produto.prd_aplica_desconto,'
      '    tb_prod_grupo.pgru_descricao,'
      '    tb_prod_marca.pmar_descricao,'
      '    tb_produto_tributo.prdt_icms_cst'
      'from tb_produto'
      
        '    left outer join tb_prod_grupo on (tb_produto.prd_empresa = t' +
        'b_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_g' +
        'rupo.pgru_id)'
      
        '    left outer join tb_prod_marca on (tb_produto.prd_empresa = t' +
        'b_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_m' +
        'arca.pmar_id)'
      
        '    left outer join tb_produto_tributo on (tb_produto.prd_empres' +
        'a = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb' +
        '_produto_tributo.prdt_produto)'
      'where '
      '   ('
      '      (tb_produto.prd_empresa = :prd_empresa)'
      '   )'
      'order by tb_produto.prd_descricao '
      '')
    Left = 808
    Top = 412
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
    object fdqryRel_Prod_Tabela_PrecoPRD_UN_VENDA: TStringField
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 4
    end
    object fdqryRel_Prod_Tabela_PrecoPRDT_ICMS_CST: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_ICMS_CST'
      Origin = 'PRDT_ICMS_CST'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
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
      '    tb_produto_composicao.prdc_porcentagem,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_un_venda,'
      '    tb_produto.prd_preco_venda,'
      '    tb_produto.prd_preco_custo,'
      
        '    (tb_produto_composicao.prdc_quantidade * tb_produto.prd_prec' +
        'o_venda) as valor_total,'
      
        '    (tb_produto_composicao.prdc_quantidade * tb_produto.prd_prec' +
        'o_custo) as valor_total_custo,'
      '    coalesce(tb_produto.prd_estoque, 0) as prd_estoque,'
      '    coalesce(tb_produto.prd_estoque_nf, 0) as prd_estoque_nf,'
      '    tb_produto_composicao.prdc_ordem'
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
      
        'order by tb_produto_composicao.prdc_ordem, tb_produto_composicao' +
        '.prdc_dt_inicio, tb_produto.prd_descricao ')
    Left = 624
    Top = 121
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
    object fdqryLISTA_PRODUTO_COMPOSICAOPRDC_DT_INICIO: TDateField
      DisplayLabel = 'Inicio Comp.'
      FieldName = 'PRDC_DT_INICIO'
      Origin = 'PRDC_DT_INICIO'
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRDC_UNIDADE: TStringField
      DisplayLabel = 'Unid.'
      FieldName = 'PRDC_UNIDADE'
      Origin = 'PRDC_UNIDADE'
      Size = 4
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRDC_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'PRDC_TIPO_PRODUTO'
      Origin = 'PRDC_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRDC_PORCENTAGEM: TBCDField
      DisplayLabel = 'Representa(%)'
      FieldName = 'PRDC_PORCENTAGEM'
      Origin = 'PRDC_PORCENTAGEM'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Mat'#233'ria Prima'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 120
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRD_UN_VENDA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Un V'
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      ProviderFlags = []
      ReadOnly = True
      Size = 4
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRD_PRECO_VENDA: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Pre'#231'o'
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRD_PRECO_CUSTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Pr. Custo'
      FieldName = 'PRD_PRECO_CUSTO'
      Origin = 'PRD_PRECO_CUSTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOVALOR_TOTAL: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Total'
      FieldName = 'VALOR_TOTAL'
      Origin = 'VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOVALOR_TOTAL_CUSTO: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Total Custo'
      FieldName = 'VALOR_TOTAL_CUSTO'
      Origin = 'VALOR_TOTAL_CUSTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRD_ESTOQUE: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dep'#243'sito'
      FieldName = 'PRD_ESTOQUE'
      Origin = 'PRD_ESTOQUE'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRD_ESTOQUE_NF: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Loja'
      FieldName = 'PRD_ESTOQUE_NF'
      Origin = 'PRD_ESTOQUE_NF'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRDC_ORDEM: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'Ordem'
      FieldName = 'PRDC_ORDEM'
      Origin = 'PRDC_ORDEM'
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
      '    tb_produto_composicao.prdc_tipo_produto,'
      '    tb_produto_composicao.prdc_ordem'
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
    Left = 808
    Top = 121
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
    object fdqryTB_PRODUTO_COMPOSICAOPRDC_ORDEM: TIntegerField
      FieldName = 'PRDC_ORDEM'
      Origin = 'PRDC_ORDEM'
    end
  end
  object dsLISTA_PRODUTO_COMPOSICAO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PRODUTO_COMPOSICAO
    Left = 624
    Top = 169
  end
  object dsTB_PRODUTO_COMPOSICAO: TDataSource
    DataSet = fdqryTB_PRODUTO_COMPOSICAO
    Left = 808
    Top = 169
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
    Left = 85
    Top = 317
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
    Left = 85
    Top = 364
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
    Left = 264
    Top = 317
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
    Left = 264
    Top = 364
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
    Left = 992
    Top = 217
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
    Left = 992
    Top = 266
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
    Left = 1168
    Top = 461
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
    Left = 440
    Top = 317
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
    Left = 624
    Top = 317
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
    Left = 440
    Top = 364
  end
  object dsTB_PROD_TABELA_SERV: TDataSource
    DataSet = fdqryTB_PROD_TABELA_SERV
    Left = 624
    Top = 364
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
      '    tb_produto_tributo.prdt_tributacao_ecf,     '
      '    tb_produto_tributo.prdt_fcp_aliq,   '
      
        '    tb_produto_tributo.prdt_fcp_st_aliq,                        ' +
        '                    '
      '    tb_produto_tributo.prdt_pis_cst_sai,'
      '    tb_produto_tributo.prdt_pis_cst_ent,'
      '    tb_produto_tributo.prdt_confins_cst_sai,'
      '    tb_produto_tributo.prdt_confins_cst_ent,'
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
    Left = 624
    Top = 217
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
    object fdqryLISTA_PRODUTO_ALTERARPRDT_FCP_ALIQ: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'FCP (%)'
      FieldName = 'PRDT_FCP_ALIQ'
      Origin = 'PRDT_FCP_ALIQ'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ALTERARPRDT_FCP_ST_ALIQ: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'FCP ST (%)'
      FieldName = 'PRDT_FCP_ST_ALIQ'
      Origin = 'PRDT_FCP_ST_ALIQ'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ALTERARPRDT_PIS_CST_SAI: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'PIS S'
      FieldName = 'PRDT_PIS_CST_SAI'
      Origin = 'PRDT_PIS_CST_SAI'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ALTERARPRDT_PIS_CST_ENT: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'PIS E'
      FieldName = 'PRDT_PIS_CST_ENT'
      Origin = 'PRDT_PIS_CST_ENT'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ALTERARPRDT_CONFINS_CST_SAI: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'COFINS S'
      FieldName = 'PRDT_CONFINS_CST_SAI'
      Origin = 'PRDT_CONFINS_CST_SAI'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ALTERARPRDT_CONFINS_CST_ENT: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'COFINS E'
      FieldName = 'PRDT_CONFINS_CST_ENT'
      Origin = 'PRDT_CONFINS_CST_ENT'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
  end
  object dsLISTA_PRODUTO_ALTERAR: TDataSource
    DataSet = fdqryLISTA_PRODUTO_ALTERAR
    Left = 808
    Top = 217
  end
  object fdmtbPRODUTO_ALTERAR: TFDMemTable
    FieldDefs = <>
    IndexDefs = <>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Left = 624
    Top = 266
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
    object fdmtbPRODUTO_ALTERARPRDT_IPI_CST: TStringField
      DisplayLabel = 'IPI CST'
      FieldName = 'PRDT_IPI_CST'
      Origin = 'PRDT_IPI_CST'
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
    object fdmtbPRODUTO_ALTERARPRDT_PIS_CST_ENT: TStringField
      DisplayLabel = 'PIS CST Entrada'
      FieldName = 'PRDT_PIS_CST_ENT'
      Origin = 'PRDT_PIS_CST_ENT'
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
    object fdmtbPRODUTO_ALTERARPRDT_CONFINS_CST_ENT: TStringField
      DisplayLabel = 'COFINS CST Entrada'
      FieldName = 'PRDT_CONFINS_CST_ENT'
      Origin = 'PRDT_CONFINS_CST_ENT'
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
    object fdmtbPRODUTO_ALTERARPRDT_ICMS_ST_MOD_BC: TIntegerField
      DisplayLabel = 'Mod. BC. ST'
      FieldName = 'PRDT_ICMS_ST_MOD_BC'
      Origin = 'PRDT_ICMS_ST_MOD_BC'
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
    object fdmtbPRODUTO_ALTERARPRD_COMISSAO: TCurrencyField
      FieldName = 'PRD_COMISSAO'
    end
    object fdmtbPRODUTO_ALTERARPRD_TIPO_PRODUTO: TStringField
      FieldName = 'PRD_TIPO_PRODUTO'
      Size = 1
    end
    object fdmtbPRODUTO_ALTERARPRD_UN_COMPRA: TStringField
      FieldName = 'PRD_UN_COMPRA'
      Size = 4
    end
    object fdmtbPRODUTO_ALTERARPRD_UN_VENDA: TStringField
      FieldName = 'PRD_UN_VENDA'
      Size = 4
    end
    object fdmtbPRODUTO_ALTERARPRD_PRECO_VENDA: TCurrencyField
      FieldName = 'PRD_PRECO_VENDA'
    end
    object fdmtbPRODUTO_ALTERARPRD_PRECO_CUSTO: TCurrencyField
      FieldName = 'PRD_PRECO_CUSTO'
    end
    object fdmtbPRODUTO_ALTERARPRD_MARKUP: TCurrencyField
      FieldName = 'PRD_MARKUP'
    end
    object fdmmPRODUTO_ALTERARPRDT_IRRF_ALIQ: TCurrencyField
      FieldName = 'PRDT_IRRF_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbPRODUTO_ALTERARPRDT_ICMS_ALIQ: TCurrencyField
      FieldName = 'PRDT_ICMS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbPRODUTO_ALTERARPRDT_IPI_ALIQ: TCurrencyField
      FieldName = 'PRDT_IPI_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbPRODUTO_ALTERARPRDT_PIS_ALIQ_SAI: TCurrencyField
      FieldName = 'PRDT_PIS_ALIQ_SAI'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbPRODUTO_ALTERARPRDT_PIS_ALIQ_ENT: TCurrencyField
      FieldName = 'PRDT_PIS_ALIQ_ENT'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbPRODUTO_ALTERARPRDT_CONFINS_ALIQ_SAI: TCurrencyField
      DisplayLabel = 'COFINS Al'#237'quota Sa'#237'da'
      FieldName = 'PRDT_CONFINS_ALIQ_SAI'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbPRODUTO_ALTERARPRDT_CONFINS_ALIQ_ENT: TCurrencyField
      FieldName = 'PRDT_CONFINS_ALIQ_ENT'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbPRODUTO_ALTERARPRDT_ICMS_ST_RED_BC: TCurrencyField
      FieldName = 'PRDT_ICMS_ST_RED_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbPRODUTO_ALTERARPRDT_ICMS_ST_ALIQ: TCurrencyField
      FieldName = 'PRDT_ICMS_ST_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbPRODUTO_ALTERARPRDT_ICMS_RED_BC: TCurrencyField
      FieldName = 'PRDT_ICMS_RED_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbPRODUTO_ALTERARPRDT_ICMS_MVA: TCurrencyField
      FieldName = 'PRDT_ICMS_MVA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbPRODUTO_ALTERARPRDT_ICMS_ALIQ_CRED: TCurrencyField
      FieldName = 'PRDT_ICMS_ALIQ_CRED'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbPRODUTO_ALTERARPRDT_FCP_ALIQ: TCurrencyField
      FieldName = 'PRDT_FCP_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbPRODUTO_ALTERARPRDT_FCP_ST_ALIQ: TCurrencyField
      FieldName = 'PRDT_FCP_ST_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
  end
  object dsPRODUTO_ALTERAR: TDataSource
    DataSet = fdmtbPRODUTO_ALTERAR
    Left = 808
    Top = 266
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
    Left = 1168
    Top = 509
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
      'select'
      '  p.prd_empresa,'
      '  p.prd_id,'
      '  p.prd_referencia,'
      '  cb.prd_cod_barras,'
      '  p.prd_descricao,'
      '  p.prd_limite_desconto,'
      '  p.prd_grupo,'
      '  p.prd_subgrupo,'
      '  p.prd_marca,'
      '  p.prd_un_compra,'
      '  p.prd_preco_custo,'
      '  p.prd_un_venda,'
      '  p.prd_preco_venda,'
      '  p.prd_tipo_produto,'
      '  p.prd_status,'
      '  p.prd_lucro,'
      '  p.prd_estoque,'
      '  p.prd_estoque_nf,'
      '  p.prd_estoque_minimo,'
      '  g.pgru_descricao,'
      '  m.pmar_descricao,'
      '  p.prd_ncm,'
      '  coalesce(p.prd_especial, '#39'N'#39') as prd_especial,'
      '  p.prd_preco_venda_atacado,'
      '  p.prd_preco_venda_varejo,'
      '  p.prd_preco_venda_shopping'
      'from tb_produto p'
      'left join tb_prod_grupo g'
      
        '  on (p.prd_grupo = g.pgru_id) and (p.prd_empresa = g.pgru_empre' +
        'sa)'
      'left join tb_prod_marca m'
      
        '  on (p.prd_marca = m.pmar_id) and (p.prd_empresa = m.pmar_empre' +
        'sa)'
      'left join ('
      
        '    -- derive table com o c'#243'digo de barras "principal" por produ' +
        'to'
      '    select prdc_produto,'
      '           min(prdc_cod_barras) as prd_cod_barras'
      '    from tb_prod_codigo_barras'
      '    where prdc_empresa = :prd_empresa'
      '      and prdc_principal = '#39'S'#39
      '    group by prdc_produto'
      ') cb on cb.prdc_produto = p.prd_id'
      'where'
      '  p.prd_empresa = :prd_empresa'
      '  and ( :incluir_inativos = '#39'I'#39' OR p.prd_status <> '#39'I'#39' )'
      'order by p.prd_descricao'
      '')
    Left = 1168
    Top = 121
    ParamData = <
      item
        Name = 'PRD_EMPRESA'
        DataType = ftString
        ParamType = ptInput
        Value = '1'
      end
      item
        Name = 'INCLUIR_INATIVOS'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 1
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
    object fdqryPESQUISA_PRODUTO_ESTOQUEPRD_TIPO_PRODUTO: TStringField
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
    object fdqryPESQUISA_PRODUTO_ESTOQUEPRD_NCM: TStringField
      Alignment = taCenter
      DisplayLabel = 'NCM SH'
      FieldName = 'PRD_NCM'
      Origin = 'PRD_NCM'
      Size = 8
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
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryPESQUISA_PRODUTO_ESTOQUEPRD_ESTOQUE: TBCDField
      DisplayLabel = 'Estoque Dep'#243'sito'
      FieldName = 'PRD_ESTOQUE'
      Origin = 'PRD_ESTOQUE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryPESQUISA_PRODUTO_ESTOQUEPRD_ESTOQUE_NF: TBCDField
      DisplayLabel = 'Estoque Loja'
      FieldName = 'PRD_ESTOQUE_NF'
      Origin = 'PRD_ESTOQUE_NF'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryPESQUISA_PRODUTO_ESTOQUEPRD_LIMITE_DESCONTO: TBCDField
      FieldName = 'PRD_LIMITE_DESCONTO'
      Origin = 'PRD_LIMITE_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_PRODUTO_ESTOQUEPRD_GRUPO: TIntegerField
      FieldName = 'PRD_GRUPO'
      Origin = 'PRD_GRUPO'
    end
    object fdqryPESQUISA_PRODUTO_ESTOQUEPRD_SUBGRUPO: TIntegerField
      FieldName = 'PRD_SUBGRUPO'
      Origin = 'PRD_SUBGRUPO'
    end
    object fdqryPESQUISA_PRODUTO_ESTOQUEPRD_MARCA: TIntegerField
      FieldName = 'PRD_MARCA'
      Origin = 'PRD_MARCA'
    end
    object fdqryPESQUISA_PRODUTO_ESTOQUEPRD_ESPECIAL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_ESPECIAL'
      Origin = 'PRD_ESPECIAL'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryPESQUISA_PRODUTO_ESTOQUEPRD_PRECO_VENDA_ATACADO: TBCDField
      FieldName = 'PRD_PRECO_VENDA_ATACADO'
      Origin = 'PRD_PRECO_VENDA_ATACADO'
      Precision = 18
    end
    object fdqryPESQUISA_PRODUTO_ESTOQUEPRD_PRECO_VENDA_VAREJO: TBCDField
      FieldName = 'PRD_PRECO_VENDA_VAREJO'
      Origin = 'PRD_PRECO_VENDA_VAREJO'
      Precision = 18
    end
    object fdqryPESQUISA_PRODUTO_ESTOQUEPRD_PRECO_VENDA_SHOPPING: TBCDField
      FieldName = 'PRD_PRECO_VENDA_SHOPPING'
      Origin = 'PRD_PRECO_VENDA_SHOPPING'
      Precision = 18
    end
    object fdqryPESQUISA_PRODUTO_ESTOQUEPRD_EMPRESA: TIntegerField
      FieldName = 'PRD_EMPRESA'
      Origin = 'PRD_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
  end
  object fdqryLISTA_PRODUTO_CORES: TFDQuery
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
        'uto, tb_produto_cores.prdc_prod_cor, current_date) ) as estoque_' +
        'cor'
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
    Left = 85
    Top = 412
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
    object fdqryLISTA_PRODUTO_CORESPRDC_EMPRESA: TIntegerField
      FieldName = 'PRDC_EMPRESA'
      Origin = 'PRDC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_CORESPRDC_PRODUTO: TIntegerField
      FieldName = 'PRDC_PRODUTO'
      Origin = 'PRDC_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_CORESPRDC_PROD_COR: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PRDC_PROD_COR'
      Origin = 'PRDC_PROD_COR'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_CORESPCOR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PCOR_DESCRICAO'
      Origin = 'PCOR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryLISTA_PRODUTO_CORESPCOR_STATUS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status'
      FieldName = 'PCOR_STATUS'
      Origin = 'PCOR_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CORESESTOQUE_COR: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Estoque'
      FieldName = 'ESTOQUE_COR'
      Origin = 'ESTOQUE_COR'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
  end
  object dsLISTA_PRODUTO_CORES: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PRODUTO_CORES
    Left = 85
    Top = 461
  end
  object fdqryTB_PRODUTO_VEIC_CHASSI: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select '
      '    tb_produto_veic_chassi.pvch_empresa,'
      '    tb_produto_veic_chassi.pvch_produto,'
      '    tb_produto_veic_chassi.pvch_chassi,'
      '    tb_produto_veic_chassi.pvch_prod_cor,'
      '    tb_produto_veic_chassi.pvch_status,'
      '    tb_produto_veic_chassi.pvch_condicao_chassi,'
      '    tb_produto_veic_chassi.pvch_cor_montadora,'
      '    tb_produto_veic_chassi.pvch_cor_descricao,'
      '    tb_produto_veic_chassi.pvch_cor_denatran,'
      '    tb_produto_veic_chassi.pvch_tipo_pintura,'
      '    tb_produto_veic_chassi.pvch_ano_fabricacao,'
      '    tb_produto_veic_chassi.pvch_ano_modelo,'
      '    tb_produto_veic_chassi.pvch_serie,'
      '    tb_produto_veic_chassi.pvch_numero_motor,'
      '    tb_produto_veic_chassi.pvch_origem,'
      '    tb_produto_veic_chassi.pvch_origem_numero,'
      '    tb_produto_veic_chassi.pvch_saida,'
      '    tb_produto_veic_chassi.pvch_saida_numero,'
      '    tb_produto_veic_chassi.pvch_dt_origem,'
      '    tb_produto_veic_chassi.pvch_dt_saida'
      'from tb_produto_veic_chassi'
      'where '
      '   ('
      '      (tb_produto_veic_chassi.pvch_empresa = :pvch_empresa)'
      '   and '
      '      (tb_produto_veic_chassi.pvch_produto = :pvch_produto)'
      '   and '
      '      (tb_produto_veic_chassi.pvch_chassi = :pvch_chassi)'
      '   )')
    Left = 85
    Top = 509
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
        Name = 'PVCH_CHASSI'
        DataType = ftString
        ParamType = ptInput
        Size = 17
      end>
    object fdqryTB_PRODUTO_VEIC_CHASSIPVCH_EMPRESA: TIntegerField
      FieldName = 'PVCH_EMPRESA'
      Origin = 'PVCH_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTO_VEIC_CHASSIPVCH_PRODUTO: TIntegerField
      FieldName = 'PVCH_PRODUTO'
      Origin = 'PVCH_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTO_VEIC_CHASSIPVCH_CHASSI: TStringField
      DisplayLabel = 'Chassi'
      FieldName = 'PVCH_CHASSI'
      Origin = 'PVCH_CHASSI'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 17
    end
    object fdqryTB_PRODUTO_VEIC_CHASSIPVCH_PROD_COR: TIntegerField
      DisplayLabel = 'Cor'
      FieldName = 'PVCH_PROD_COR'
      Origin = 'PVCH_PROD_COR'
    end
    object fdqryTB_PRODUTO_VEIC_CHASSIPVCH_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PVCH_STATUS'
      Origin = 'PVCH_STATUS'
      Size = 1
    end
    object fdqryTB_PRODUTO_VEIC_CHASSIPVCH_CONDICAO_CHASSI: TStringField
      DisplayLabel = 'Condi'#231#227'o Chassi'
      FieldName = 'PVCH_CONDICAO_CHASSI'
      Origin = 'PVCH_CONDICAO_CHASSI'
      Size = 1
    end
    object fdqryTB_PRODUTO_VEIC_CHASSIPVCH_COR_MONTADORA: TStringField
      DisplayLabel = 'Cor Montadora'
      FieldName = 'PVCH_COR_MONTADORA'
      Origin = 'PVCH_COR_MONTADORA'
      Size = 4
    end
    object fdqryTB_PRODUTO_VEIC_CHASSIPVCH_COR_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o da Cor Montadora'
      FieldName = 'PVCH_COR_DESCRICAO'
      Origin = 'PVCH_COR_DESCRICAO'
      Size = 40
    end
    object fdqryTB_PRODUTO_VEIC_CHASSIPVCH_COR_DENATRAN: TStringField
      DisplayLabel = 'Cor DENATRAN'
      FieldName = 'PVCH_COR_DENATRAN'
      Origin = 'PVCH_COR_DENATRAN'
      Size = 2
    end
    object fdqryTB_PRODUTO_VEIC_CHASSIPVCH_TIPO_PINTURA: TStringField
      DisplayLabel = 'Tipo Pintura'
      FieldName = 'PVCH_TIPO_PINTURA'
      Origin = 'PVCH_TIPO_PINTURA'
      Size = 1
    end
    object fdqryTB_PRODUTO_VEIC_CHASSIPVCH_ANO_FABRICACAO: TIntegerField
      DisplayLabel = 'Ano Fabrica'#231#227'o'
      FieldName = 'PVCH_ANO_FABRICACAO'
      Origin = 'PVCH_ANO_FABRICACAO'
    end
    object fdqryTB_PRODUTO_VEIC_CHASSIPVCH_ANO_MODELO: TIntegerField
      DisplayLabel = 'Ano Modelo'
      FieldName = 'PVCH_ANO_MODELO'
      Origin = 'PVCH_ANO_MODELO'
    end
    object fdqryTB_PRODUTO_VEIC_CHASSIPVCH_SERIE: TStringField
      DisplayLabel = 'S'#233'rie'
      FieldName = 'PVCH_SERIE'
      Origin = 'PVCH_SERIE'
      Size = 9
    end
    object fdqryTB_PRODUTO_VEIC_CHASSIPVCH_NUMERO_MOTOR: TStringField
      DisplayLabel = 'N'#250'mero Motor'
      FieldName = 'PVCH_NUMERO_MOTOR'
      Origin = 'PVCH_NUMERO_MOTOR'
      Size = 21
    end
    object fdqryTB_PRODUTO_VEIC_CHASSIPVCH_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'PVCH_ORIGEM'
      Origin = 'PVCH_ORIGEM'
      Size = 10
    end
    object fdqryTB_PRODUTO_VEIC_CHASSIPVCH_ORIGEM_NUMERO: TIntegerField
      DisplayLabel = 'Origem N'#250'mero'
      FieldName = 'PVCH_ORIGEM_NUMERO'
      Origin = 'PVCH_ORIGEM_NUMERO'
    end
    object fdqryTB_PRODUTO_VEIC_CHASSIPVCH_SAIDA: TStringField
      DisplayLabel = 'Sa'#237'da'
      FieldName = 'PVCH_SAIDA'
      Origin = 'PVCH_SAIDA'
      Size = 10
    end
    object fdqryTB_PRODUTO_VEIC_CHASSIPVCH_SAIDA_NUMERO: TIntegerField
      DisplayLabel = 'Sa'#237'da N'#250'mero'
      FieldName = 'PVCH_SAIDA_NUMERO'
      Origin = 'PVCH_SAIDA_NUMERO'
    end
    object fdqryTB_PRODUTO_VEIC_CHASSIPVCH_DT_ORIGEM: TDateField
      DisplayLabel = 'Dt. Origem'
      FieldName = 'PVCH_DT_ORIGEM'
      Origin = 'PVCH_DT_ORIGEM'
    end
    object fdqryTB_PRODUTO_VEIC_CHASSIPVCH_DT_SAIDA: TDateField
      DisplayLabel = 'Dt.Sa'#237'da'
      FieldName = 'PVCH_DT_SAIDA'
      Origin = 'PVCH_DT_SAIDA'
    end
  end
  object dsTB_PRODUTO_VEIC_CHASSI: TDataSource
    DataSet = fdqryTB_PRODUTO_VEIC_CHASSI
    Left = 85
    Top = 553
  end
  object fdqryTB_PRODUTO_VEIC: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select '
      '    tb_produto_veic.prdv_empresa,'
      '    tb_produto_veic.prdv_produto,'
      '    tb_produto_veic.prdv_tipo_veiculo,'
      '    tb_produto_veic.prdv_especie_veiculo,'
      '    tb_produto_veic.prdv_marca_modelo,'
      '    tb_produto_veic.prdv_tipo_combustivel,'
      '    tb_produto_veic.prdv_potencia,'
      '    tb_produto_veic.prdv_cilindradas,'
      '    tb_produto_veic.prdv_cmt,'
      '    tb_produto_veic.prdv_lotacao,'
      '    tb_produto_veic.prdv_dist_entre_eixos'
      'from tb_produto_veic'
      'where '
      '   ('
      '      (tb_produto_veic.prdv_empresa = :prdv_empresa)'
      '   and '
      '      (tb_produto_veic.prdv_produto = :prdv_produto)'
      '   )')
    Left = 264
    Top = 412
    ParamData = <
      item
        Name = 'PRDV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRDV_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_PRODUTO_VEICPRDV_EMPRESA: TIntegerField
      FieldName = 'PRDV_EMPRESA'
      Origin = 'PRDV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTO_VEICPRDV_PRODUTO: TIntegerField
      FieldName = 'PRDV_PRODUTO'
      Origin = 'PRDV_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTO_VEICPRDV_TIPO_VEICULO: TIntegerField
      DisplayLabel = 'Tipo  Ve'#237'culo'
      FieldName = 'PRDV_TIPO_VEICULO'
      Origin = 'PRDV_TIPO_VEICULO'
    end
    object fdqryTB_PRODUTO_VEICPRDV_ESPECIE_VEICULO: TIntegerField
      DisplayLabel = 'Esp'#233'cie Ve'#237'culo'
      FieldName = 'PRDV_ESPECIE_VEICULO'
      Origin = 'PRDV_ESPECIE_VEICULO'
    end
    object fdqryTB_PRODUTO_VEICPRDV_MARCA_MODELO: TStringField
      DisplayLabel = 'Marca Modelo'
      FieldName = 'PRDV_MARCA_MODELO'
      Origin = 'PRDV_MARCA_MODELO'
      Size = 6
    end
    object fdqryTB_PRODUTO_VEICPRDV_TIPO_COMBUSTIVEL: TStringField
      DisplayLabel = 'Tipo Combust'#237'vel'
      FieldName = 'PRDV_TIPO_COMBUSTIVEL'
      Origin = 'PRDV_TIPO_COMBUSTIVEL'
      Size = 2
    end
    object fdqryTB_PRODUTO_VEICPRDV_CMT: TCurrencyField
      DisplayLabel = 'CMT'
      FieldName = 'PRDV_CMT'
      Origin = 'PRDV_CMT'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
    end
    object fdqryTB_PRODUTO_VEICPRDV_LOTACAO: TIntegerField
      DisplayLabel = 'Lota'#231#227'o'
      FieldName = 'PRDV_LOTACAO'
      Origin = 'PRDV_LOTACAO'
    end
    object fdqryTB_PRODUTO_VEICPRDV_POTENCIA: TStringField
      DisplayLabel = 'Pot'#234'ncia'
      FieldName = 'PRDV_POTENCIA'
      Origin = 'PRDV_POTENCIA'
      Size = 4
    end
    object fdqryTB_PRODUTO_VEICPRDV_CILINDRADAS: TStringField
      DisplayLabel = 'Cilindradas'
      FieldName = 'PRDV_CILINDRADAS'
      Origin = 'PRDV_CILINDRADAS'
      Size = 4
    end
    object fdqryTB_PRODUTO_VEICPRDV_DIST_ENTRE_EIXOS: TStringField
      DisplayLabel = 'Dist'#226'ncia Eixos'
      FieldName = 'PRDV_DIST_ENTRE_EIXOS'
      Origin = 'PRDV_DIST_ENTRE_EIXOS'
      Size = 4
    end
  end
  object dsTB_PRODUTO_VEIC: TDataSource
    DataSet = fdqryTB_PRODUTO_VEIC
    Left = 264
    Top = 461
  end
  object fdqryLISTA_PRODUTO_CHASSI: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select '
      '    tb_produto_veic_chassi.pvch_empresa,'
      '    tb_produto_veic_chassi.pvch_produto,'
      '    tb_produto_veic_chassi.pvch_chassi,'
      '    tb_produto_veic_chassi.pvch_prod_cor,'
      '    tb_produto_veic_chassi.pvch_condicao_chassi,'
      '    tb_produto_veic_chassi.pvch_cor_montadora,'
      '    tb_produto_veic_chassi.pvch_cor_descricao,'
      '    tb_produto_veic_chassi.pvch_cor_denatran,'
      '    tb_produto_veic_chassi.pvch_tipo_pintura,'
      '    tb_produto_veic_chassi.pvch_ano_fabricacao,'
      '    tb_produto_veic_chassi.pvch_ano_modelo,'
      '    tb_produto_veic_chassi.pvch_serie,'
      '    tb_produto_veic_chassi.pvch_numero_motor,'
      '    tb_produto_veic_chassi.pvch_status,'
      '    tb_produto_veic_chassi.pvch_origem,'
      '    tb_produto_veic_chassi.pvch_origem_numero,'
      '    tb_produto_veic_chassi.pvch_saida,'
      '    tb_produto_veic_chassi.pvch_saida_numero,'
      '    tb_produto_veic_chassi.pvch_dt_origem,'
      '    tb_produto_veic_chassi.pvch_dt_saida,'
      '    tb_prod_cor.pcor_descricao'
      'from tb_produto_veic_chassi'
      
        '   left outer join tb_prod_cor on (tb_produto_veic_chassi.pvch_e' +
        'mpresa = tb_prod_cor.pcor_empresa) and (tb_produto_veic_chassi.p' +
        'vch_prod_cor = tb_prod_cor.pcor_id)'
      ''
      'where '
      '   ('
      '      (tb_produto_veic_chassi.pvch_empresa = :pvch_empresa)'
      '   and '
      '      (tb_produto_veic_chassi.pvch_produto = :pvch_produto)'
      '   )'
      
        'order by tb_produto_veic_chassi.pvch_status, tb_produto_veic_cha' +
        'ssi.pvch_chassi desc')
    Left = 264
    Top = 509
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
      end>
    object fdqryLISTA_PRODUTO_CHASSIPVCH_EMPRESA: TIntegerField
      FieldName = 'PVCH_EMPRESA'
      Origin = 'PVCH_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_CHASSIPVCH_PRODUTO: TIntegerField
      FieldName = 'PVCH_PRODUTO'
      Origin = 'PVCH_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_CHASSIPVCH_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PVCH_STATUS'
      Origin = 'PVCH_STATUS'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CHASSIPVCH_CHASSI: TStringField
      DisplayLabel = 'Chassi'
      FieldName = 'PVCH_CHASSI'
      Origin = 'PVCH_CHASSI'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 17
    end
    object fdqryLISTA_PRODUTO_CHASSIPVCH_PROD_COR: TIntegerField
      DisplayLabel = 'Cor'
      FieldName = 'PVCH_PROD_COR'
      Origin = 'PVCH_PROD_COR'
    end
    object fdqryLISTA_PRODUTO_CHASSIPVCH_CONDICAO_CHASSI: TStringField
      DisplayLabel = 'Condi'#231#227'o'
      FieldName = 'PVCH_CONDICAO_CHASSI'
      Origin = 'PVCH_CONDICAO_CHASSI'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CHASSIPVCH_COR_MONTADORA: TStringField
      DisplayLabel = 'Cor Montadora'
      FieldName = 'PVCH_COR_MONTADORA'
      Origin = 'PVCH_COR_MONTADORA'
      Size = 4
    end
    object fdqryLISTA_PRODUTO_CHASSIPVCH_COR_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Cor'
      FieldName = 'PVCH_COR_DESCRICAO'
      Origin = 'PVCH_COR_DESCRICAO'
      Size = 40
    end
    object fdqryLISTA_PRODUTO_CHASSIPVCH_TIPO_PINTURA: TStringField
      DisplayLabel = 'Tipo Pintura'
      FieldName = 'PVCH_TIPO_PINTURA'
      Origin = 'PVCH_TIPO_PINTURA'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CHASSIPVCH_ANO_FABRICACAO: TIntegerField
      DisplayLabel = 'Ano Fab.'
      FieldName = 'PVCH_ANO_FABRICACAO'
      Origin = 'PVCH_ANO_FABRICACAO'
    end
    object fdqryLISTA_PRODUTO_CHASSIPVCH_ANO_MODELO: TIntegerField
      DisplayLabel = 'Ano Mod.'
      FieldName = 'PVCH_ANO_MODELO'
      Origin = 'PVCH_ANO_MODELO'
    end
    object fdqryLISTA_PRODUTO_CHASSIPVCH_SERIE: TStringField
      DisplayLabel = 'S'#233'rie'
      FieldName = 'PVCH_SERIE'
      Origin = 'PVCH_SERIE'
      Size = 9
    end
    object fdqryLISTA_PRODUTO_CHASSIPVCH_NUMERO_MOTOR: TStringField
      DisplayLabel = 'Motor'
      FieldName = 'PVCH_NUMERO_MOTOR'
      Origin = 'PVCH_NUMERO_MOTOR'
      Size = 21
    end
    object fdqryLISTA_PRODUTO_CHASSIPVCH_COR_DENATRAN: TStringField
      DisplayLabel = 'Cor DENATRAN'
      FieldName = 'PVCH_COR_DENATRAN'
      Origin = 'PVCH_COR_DENATRAN'
      Size = 2
    end
    object fdqryLISTA_PRODUTO_CHASSIPVCH_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'PVCH_ORIGEM'
      Origin = 'PVCH_ORIGEM'
      Size = 10
    end
    object fdqryLISTA_PRODUTO_CHASSIPVCH_ORIGEM_NUMERO: TIntegerField
      DisplayLabel = 'C'#243'digo Origem'
      FieldName = 'PVCH_ORIGEM_NUMERO'
      Origin = 'PVCH_ORIGEM_NUMERO'
    end
    object fdqryLISTA_PRODUTO_CHASSIPCOR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Cor'
      FieldName = 'PCOR_DESCRICAO'
      Origin = 'PCOR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryLISTA_PRODUTO_CHASSIPVCH_SAIDA: TStringField
      DisplayLabel = 'Sa'#237'da'
      FieldName = 'PVCH_SAIDA'
      Origin = 'PVCH_SAIDA'
      Size = 10
    end
    object fdqryLISTA_PRODUTO_CHASSIPVCH_SAIDA_NUMERO: TIntegerField
      DisplayLabel = 'C'#243'digo Sa'#237'da'
      FieldName = 'PVCH_SAIDA_NUMERO'
      Origin = 'PVCH_SAIDA_NUMERO'
    end
    object fdqryLISTA_PRODUTO_CHASSIPVCH_DT_ORIGEM: TDateField
      DisplayLabel = 'Dt. Origem'
      FieldName = 'PVCH_DT_ORIGEM'
      Origin = 'PVCH_DT_ORIGEM'
    end
    object fdqryLISTA_PRODUTO_CHASSIPVCH_DT_SAIDA: TDateField
      DisplayLabel = 'Dt.Sa'#237'da'
      FieldName = 'PVCH_DT_SAIDA'
      Origin = 'PVCH_DT_SAIDA'
    end
  end
  object dsLISTA_PRODUTO_CHASSI: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PRODUTO_CHASSI
    Left = 264
    Top = 558
  end
  object frxTabela_Preco: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 43928.656196909700000000
    ReportOptions.LastChange = 45124.461183020830000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      ' if Frac(<Line> / 2) = 0.5 then'
      '    mmoLinha.Color := $00EBEBEB'
      '  else'
      '    mmoLinha.Color := clWhite;  '
      'end;'
      ''
      'begin'
      '   '
      'end.'
      ''
      '  ')
    Left = 808
    Top = 517
    Datasets = <
      item
        DataSet = frxdbdtstRel_Tabela_Preco
        DataSetName = 'frxdbdtstRel_Tabela_Preco'
      end>
    Variables = <>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 256
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 21.543309530000000000
        Top = 411.968770000000000000
        Width = 718.110700000000000000
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 1.000000000000000000
          Width = 423.307360000000000000
          Height = 15.118110240000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 642.520100000000000000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Left = 1.779530000000000000
          Top = 4.504329999999982000
          Width = 786.142240000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            
              '________________________________________________________________' +
              '__________________________________________')
          ParentFont = False
          VAlign = vaBottom
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 186.551010240000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Picture1: TfrxPictureView
          AllowVectorExport = True
          Left = 2.118120000000000000
          Top = 1.779530000000001000
          Width = 419.527830000000000000
          Height = 139.842610000000000000
          Center = True
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Picture.Data = {
            0A544A504547496D6167652B4A0200FFD8FFE000104A46494600010101000000
            000000FFDB004300030202020202030202020303030304060404040404080606
            050609080A0A090809090A0C0F0C0A0B0E0B09090D110D0E0F101011100A0C12
            131210130F101010FFDB00430103030304030408040408100B090B1010101010
            1010101010101010101010101010101010101010101010101010101010101010
            10101010101010101010101010FFC000110801F5050003012200021101031101
            FFC4001E0001000104030101000000000000000000000805060709010304020A
            FFC4006A1000010205010504050804070B0609080B0102030004050611070812
            2131411322516109143271811523425291A1B1C1336272D11624438292A2E117
            385363737693B2B3B4F025347583C2F118353739547494C3D31946568485A3A4
            B5C426364445576677D2E255FFC4001C01010001050101000000000000000000
            00000502030406070108FFC4004A110001030104050906040307040105010101
            00020304051121310612415161132232718191A1B1D1071423C1E1F015334252
            6272F11624538292A2C23443B2D2E217445493F225A3FFDA000C030100021103
            11003F00DA9C2108224210822421082242108224210822421082242108224210
            8224210822421082242108224210822421082242108224210822421082242108
            2242108224210822421082242108224210822421082242108224210822421082
            2421082242108224210822421082242108224210822421082242108224210822
            4210822421082242108224210822421082242108224210822421082242108224
            2108224210822421082242108224210822421082242108224210822421082242
            1082242108224210822421082242108224210822459FABF7FC9E956975D5A8F3
            CD875AB729333500D138ED56DB64A1BCF4DE5EEA7E317845BD7F58369EA7DA55
            0B16F9A48A9D0EAA94A27250BCE341D4A561601536A4A80DE483C08E5028A096
            C6BAAD40734675536A8B92E1B8EE1D40A5C84CAEB73154591232F80B75893934
            6F1010375BDEE5C5400E188BC7D1A752A56A8512E7D6FB86BF71D7F5067A6574
            DACCED49C3EAB2CD297DAA25A5119C040486D4AC01C4800604486A0ECB1A0D6C
            69B56F4868360312768DC73026AA94E44ECC9132E7CDF12E170B807CCB7C0280
            E1CB89CDC3A53A31A69A21417ED8D2EB599A15326261536EB0DBEEBBBEE90015
            153AB52B9240C671C22901544ABD49C7131A76DA4AA37C6D23B7F55B4AEC9BD2
            7E92C3B5366DD9571B9974332FEACC00FACA10A19C38978F08DBF566A2CD2291
            3B5699504B5252EE4C3849C009424A8FDC23537E8D2A1B9AA5B61DD5AB151497
            534994A8D5D2E2867F8D4E3DD9A33EF6DC7CFC2051B85E555753360BDAAB42AC
            CA9EA7D99AFF003F5872DD975CFCC4B484ECE4B4C760D8DE714805642F752092
            9EA01E7CA24D7A39F6ADB8B686B0AA96DEA03C898BAAD25B49767523067E55CC
            F66EAC0E01C052A4A88E07BA7993122B5BAE6A4D9BA3B7B5CF5C710892A75067
            9E742F92F0CAB081E25448481D4902357DE8C9B91DD34A4EB66AFCD305CA75B3
            6BA1F527E8B8F24B8E211EF3B98F8C322BDE90C56D2AFCD5ED2DD2F9744CEA26
            A0DBF6E25DFD126A53EDB0B77F610A214AF8031CD83AB9A5FAA72CECDE9C5FF4
            1B91B6383DF26CF36FA9AFDB4A4EF23E2046A0367B9ED08D78D4EBA75636DCD5
            4054A792A93A5CCCCBED09C5ACA89EF33DE6D96804A528414F3E8060FB98B974
            B34376E3B2AADB27DDEAA859F569EA74BCC30CBEEBADA5132F9626650A9DEF2C
            0490B4956482A49C9221AC9A9B16DEAF0D49D3AD3C4CB2EFEBF6DDB6933A5425
            8D62A8C4987CA71BC11DAA93BD8C8CE396445558AFD0A6A86DDCF2D5A917A8EE
            CA89E6EA0DCC2152CB9628DF0F0741DD2DEEF7B7B38C71CE23573E956AB4C5F7
            B42E9E691531DDF79991686E0E3BAFCECCEE2723C775B49F711132B6C7AD4969
            0EC657853E8F89569AB7DBB724500E3750F2532C00F736A57D91EDEBCBB25992
            CFD50D34D425CCB760EA15B572AA4C24CCA691556270B2159DD2B0D295BB9C1C
            67C22937DEBDE8AE98CD264350354ED8A0CE28644ACED49A44C63C7B2CEFE3CF
            18885FE8AEB22B744D9C35135068D2D8ACD7E79F96A56F0F6FD565BE6C8F22F3
            AB4FBD110E3416ECD9F28FA8F74276D8B0EE8B86A550990DFAD9997C2A426379
            5DBAA61B438DBAA2494F1054460E13C731E6B2F75715BA9B1355B4CF54251C9D
            D3ABF68371B4D7E94D367DB7CB47C169492507DE045D71047649D97F67997D57
            5EBAECD9AF13F3D48945A926812E42834C3AD905899ED70F14E7253BE907291C
            491989DBC847A315491715D3393B274F9676727E6D9969765256E3AF2C210848
            E64A8F003CCC41FDABEB5A6FB54DD36BE90D2F6A6D3AA25992F3897EB92CD569
            B5CE545F0AEEB4D9CF647740EE82A3DF567077403877D291AEF70D7B5468FB38
            52AE2144B765D12D315A7D4B296DD79F2374BC53C4B4D20EF6E8E654490709C5
            A1AD5A63E8E9A5E824FB1A51A9CC4D6A1522512FCACF7AE4DADCAA3E9237DB5B
            2AF9A4850DEC6EA5241C713C73E13B15405D8ADA6E98E9B58FA4F6653ECAD3CA
            24B52E8D24DE1A6D9192E13CDC5AB9AD6AE6547898B8AA351A7D1E9F3356AB4F
            4BC948C932B98999998752DB4CB48054B5AD6A20252002492700024C452F4626
            A15CB7EECC526CDCF517E7DEB76A7334996987D656B54B24216DA4A8F13B81C2
            91E094A4748929A8766D0F50AC6AE58F732E65348AE48BB253DEACF169C2C2D3
            8580A1CB29C83E44C7A3254DD8DCB54BB766B2C9ED13B5051748683AA94C96D3
            C925C848AAA8CD49B5D2BB778071E9B538161A5F661C08C956016D43238C6677
            7654B474C766EAFDA763ED836CCBD2EFFAAC93D4DAFD62B0DC9C8A58942E1719
            965B6F290B5A964EF146382707D988C3B22ECD9A77B42ED3F73D913F2D3E2C6A
            133519D4A199A29754D21F4B32E8ED719CE5C0ACF508317FFA4D69345B2AADA4
            9B3669E4BBE29369D19D5CA4A970B8E29D9A79284851FA4B3D8E73E2E1F18A38
            957368016C2B647D36FEE3FA0B44B6A7AFA91BB1C52A62A0F576526D4FCB4D87
            5C5292B6DC5139406F7120E71DD8ABCF6D51B36D32B86DC9ED73B219A805F64A
            68D698C2179C6EA9415BA939E18241883DE91ED56AEE8CE9969DECB166555DA6
            A1DA0CBBB597A5DC2DA9D9568760DB7BC38EE2D6DBAA578EE01C898B126749FD
            1C14FD9FE769A8D5995A86A4228EB9A6AAC2766D2A55403454194320067B32BE
            E7149560E77B3155F760153ABB4ADB4CACE4ACF4B373B2332D4C4BBC90B6DD69
            61685A4F2208E047988D53E9F57EE6D71F4A2CEB92F5DA92A874BB826E6DC61B
            9A7030996A7B05B6B2807770A71A68118E6B8C9DE8C8D6AAAC9ECD1A932F74CF
            3AF5334E3B4A8CA3AE2C92D4AAA59C754D027E8A54C294074DFF0074591E88CB
            7E66E3D51D49D56A8A37DF449224FB4233F3934F979CFF0062985F7DC805D7AD
            A3C41BF4AD8B8CE92DB7316EDE2C52972B5819906A6D6D4ED45D730DB686508E
            2A09DE5A959E0377C48113922C2B9342F4AAF1D44A56AA5D767CA55AE5A1CB26
            529B3538B71D44AA12E29C050C9576417BCB277F737B971E031E917854837150
            5F6DFB26F3B1F644D22B629F7D269B3B6FB12A89E9133CE8A955EA2EB4846EB2
            94F79CC2D730A564F01889C9B3F59554D3AD13B2ACBAEBCEBB54A5D1659AA829
            C70B8A3345014F6544927E714A198EDB874334AAEDD43A66AA5CD67CAD52E6A2
            B025E9D3734B71C4CAA428A8143455D905E493BFBBBDCB8F08BEF940042705CC
            2108F57890842089084208908420890842089084208908420890842089084208
            9084208908420890842089084208908420890842089084208908420890842089
            0842089084208908420890842089084208908420890842089084208908420890
            8420890842089084208908420890842089084208908420890842089084208908
            4208908420890842089084208908420890842089084208908420890842089084
            20890842089084208908420890842089084208908E323C6191E3045CC238C8F1
            86478C117308E323C6191E3045CC238C8F186478C117308E323C6191E3045CC2
            38C8F18411730842089084208908420890842089084208908420890842089084
            20890842089084208B076DB57F9D37D96B50EBED2CA6666690BA4CB63DAED671
            425811E690E957F36358FB0C6D8360ECA321759B9ACAAE56AA370BB2DD9BB20A
            6928432D257DD56FA81CEF2C9E11B9DAAD1A915D93553EB74B93A84AA8851626
            984BAD923912950232228834BB4D01C8D3CB641FFA225FFF00F18A48C6F55020
            0B8AD59EBAED69AD9B78BB2FA27A23A595391A14CBA87675A42CBCFCCEEAB295
            4C3A006D865270704E32012A3C044C6D34D8B6534DF63FBA342E5261876E6BC2
            9332BAB4F83DC72A0E3586D209FE4DB21091E3851E6A312869946A45165FD528
            D4A93906339ECE5984B48CF8E12008F647A06F42EDCB4C5B335F1B3B682BD756
            986D83A1289AAF48CF95CB4DCE511134F358484A9852578504E405A543292144
            F813203646AF591B406B84E4FD8DB1CD8544D3FB7E6FD6E4AE55D24B33B2AEB7
            DE60058CB6B78B894AB7538DC1C4938199F173E9AE9F5EAFB7337759142ACBCD
            0DD6DC9FA7B4FAD23C02949271E5159A4D1E9342916A9744A64A53E4D8186A5E
            5594B4DA0792520011E0085D7AD42ED5F72AF4DBD244350753E933AAA0536A94
            8A8B01A6F25E906A5DA014D6701585A17919F692A1CE2AFB7DED92EED07A7F4A
            A069B5AB5993D3FF0094C199ADD465CB1F294EB682A4B0D273ECB60EF28F1395
            233BBC37B69F7469FD8D7B160DE167D1AB465492C99F916DF2DE7EA958388EC9
            9B1ACB9C9095A54DDA1447E4A44112B2CED3DA534C03CF7105384E70397842E2
            BDD618289564CFEB0ECE9B005915AD18B1A9D71D6A4A9A8AA546426DB756A0C4
            CA96FBAEA10DA92A71492E02539CEEE4F1C623003FB666C7FAF160A5FDABB480
            AAFD97438CBD3746A66E38E80A3D9F64F858711DDC0DC71440209E51B4C625D8
            9661B969661B69969210DB68484A50903000038000748B46A9A33A495BA81AB5
            5F4CAD69C9C52B7D4FBD49616B52BC4929C93EF85CBCBD6B73D141A75783FAC3
            72EA9D1E9552A758ADC84C539A76673BB34E2DD4A9A682B003AA6D29CA881804
            8E5911B548E890A7C852A51A90A6494BCA4B329DD6D961A4B6DA07825290001E
            E8F447A05CBC26F2B55DE913D31AB69B6D396F6D1D59B11375D893CE487CA92A
            E37BEC2D6C612E4B3DC084768D8EE950C139E78C4537527696D8F2A52945A2EC
            E1B23DB3725D5549B69B5CAD5ADA486D293C0B494B4ADF71C5120020E0713C63
            6B750A7485564DDA7D4E4A5E6E55F4EE3ACBED25C6D69F052540823DF16FDB9A
            5DA6F684F2AA76AD856FD227179DE9892A6B2CB873CC6F2520C7972F75950B40
            6CE6ACBD2EA3C92F4E6DFB1A7E75BF5EA8D12849C4ACB4CB806F00703795BA12
            147C410090013CED137CA74D7426FCBE3B5087693409C7658F8CC16CA191F171
            481F18C891E6A95329D5892769B56A7CB4ECA3C0071899692EB6B00823792A04
            1E201E3E1152A56B8FD0E967A914BD45D407DA3BD3131294969C575DC4A9D580
            7F9E8CFC22C1BFF735BFD2AF4EA401EB3216F57E4A5D408CA7729ED875C491E1
            DAA16931B54A3D02856ECB2A4E814590A630B5F68A6A4E590CA14BC01BC52800
            138038F9479A5ACFB4A4AACBAF49DAF4862A6E296B5CEB724D25F5295ED12E04
            EF12727273C7314DCAAD6C6F5AEEF4B068CDCD3172DA1B40D2684E55E9147916
            E9159692D95A1843730B75A53800386D65E71049E00EE8EA22C5BE36A7D87956
            14B2B4A7650B76A57DCF06908A7546DD6C4ACBBA48DF0A536ADE77A848471248
            E51B5F7D8666595CBCC34875A71250B42D21495248C1041E622D7A4692E975BF
            55F97287A776DC85473BC26A5A96C36E83E21494E41F7408C6F4D6C31509F58E
            66634B7D1E772D5E6F46EDDD2EB86FBF57929AA351582C80979C48F9D491BC97
            0B2970149C94EF60F1CC5D9E89BB11DB6B66E9CBBA659DC76EDAECC4CB4AC637
            A59809613FFDE21FFB626555E8544B8254495768F2352970A0B0CCDCBA1E4050
            E4775408CF9C76536994DA3C9374DA453E5A4A5190436C4B3496DB4649270948
            007124F0F18F6E5E5F85CBD508423D5E2444CA4EDD339706D76F6CBB44D316E6
            5895A83D23315E357237032C971D5F61D89E4A494637F9F5896714896B46D492
            AAAEBB276C5258A938A529738D493697D4A57B44B806F127AF1E305E85561CB8
            C730841789084208908420890842089084208908420890842089084208908420
            8908420890842089084208908420890842089084208908420890842089084208
            9084208908420890842089084208908420890842089084208908420890842089
            0842089084208908420890842089084208908420890842089084208908420890
            84208908420890842089084208908420890842089084719C733045CC23A5F9B9
            7964EFBEFB6D247D25A8247DF16D56B5634BEDB6D4EDC3A8D6C53128F68CDD5E
            5D903FA4B11E12066AA6B1CE37345EAEB84607B976E5D95ED6516E7757A9936E
            744D3587E7B3FCE650A4FDA631C56BD285B39D3D4B452A52E8AA94F25374E4B4
            857B8B8B07ED116DD3C6DCDC1664766D64BD089DDC54BF8E2201D6FD2D36A349
            5FF07747EAB34A1ECFAE549B601F7EEA1788C7171FA57F56E7729B5B4DED5A62
            4F59C5CC4E280F2295B43EE3168D64236ACC8F47ED07FE8BBAC85B43DE102408
            D3A573D231B54565C5298BC69D4B6D5FC9C8D258007B8AC295F7C58B57DAF769
            7AD95FAF6B2DC612BE6962603207BB700C45A35F18C8159ACD15AB7749CD1DFE
            8B78BBC229D54B96DEA1A0B95AAED3E4109192A9A9943400F7A888D0A5575535
            3EBA142B5A8D73CF05FB4262AD30E03F052E2D7716E3AB2E3AE296A51C92A392
            4FBE283688D8D594CD1277EB97B87D56F7EA1B4768152D4A44EEB3D968523DA4
            A6B92CB50F82564C5B151DB5765CA628A1FD63A238A1D18ED1DFBD2922348D0C
            08A0DA0FD802C96E89C03A521F0FAADCBCFF00A42365490049D4472631FF00A3
            D36617FF006228337E932D9765B3D8D56E29A23A354858CFF4CA6350D886228F
            7F9782BE345A8866E71ED1E8B6BB3BE950D9D65C912F6EDF5347A16E9D2A91FD
            69807EE8A24DFA57F48519F51D36BC1EF0ED4CAB7F838A8D5EC229F7D955D1A3
            5403307BD6CA273D2D56A233F27E8BD59EF0EDAAED35F836A8A3BDE9725E4F61
            A069C742BB9FF212B1AEF84526B263B55D1A3D670FD1E27D56C1D7E970AA9FD1
            E84CAA7DF70A8FFF00A388E857A5B6E33EC688D380F3AE387FF731AFF8479EF7
            36F557E01677F87E27D54FC57A5AEEA3ECE8AD287BEB2E1FFDD4703D2D577678
            E8C5271FF4C3BFFC28809087BDCDBD7BF80D9FFE1F89F553F87A5B2E6FA5A294
            C3EEADB9FF00C18EC4FA5B6E007BDA214F3EEAEAC7FEE235FB087BDCDBD79F80
            59DFE1F89F55B096FD2E15203E7741E595FB37191FFE8C63D2D7A5CB880F6817
            0EA5373FE465235DB08F7DEE6DFE4BC3A3F671FF00B7E27D56CA24BD2D5692F1
            F28E8CD5D9F1EC6AED3B8FB5B4C5665FD2C1A44AC7ADE9ADDEDF8F666557F8B8
            2357D08F456CC36AB67472CF3FA4F795B5893F4AAECF8F1099AB4AFC96279932
            128B4FDD339FBA2B52BE939D98E6002F3F744B1F076939C7F4566351B08A8574
            BC15B3A314272BC76ADC44A7A47F6549A212ABC2A8C13FE168F3007DA124457A
            536F3D9566C02355255ACF47A51F463FA91A59F8C22AF7F937056CE8AD19C9CE
            EF1E8B78321B63ECC352204B6B45BA927FC33CA6BFD7488B864768AD04A8A928
            93D67B296A57B2935D964A8FC0AC18D0EC311E8B41FB42B2ED1380F4643E1F45
            FA0DA75E568D6005522E8A4CF057232D3AD3A0FBB75462AE16957231F9DB8AB5
            2AEDBAE84026897455A9E07212B3AE3407F4488AC5A3BDAB1DDA25FB65F0FAAF
            D07EF086F468669BB40EBA5208F93F57EF06C0E40D61F581F052888BAA99B666
            D3D495054B6B2579C03925F5A1D1F629262B16833682AC3B44EA0746407BFEAB
            779910CE634DF4CF4896D594D524AEFB939D48FA1354996503EF294057DF17A5
            23D29FB41C92D22A96CD95526C7B5992986967DC52FE07F44C562BA239DEB19F
            A315CDCAE3DBF45B5D846B7E91E96DACA4A535DD1593707D25CA56548FB12A68
            FE3179D2BD2C7A6AFA929ACE985C5280F353330CBC07DA5262E0AB84ED58AFB0
            6D06671F88F553B61111A91E93CD9AE7D494544DCF4CCF353F4BED123FD1AD47
            EE8BF2DEDBBB653B91C0CCA6AE484A39D535093999303F9EEB694FDF1704F19C
            9C162BECCAC8FA513BB8ACFB08B2689ADDA3972242A81AAD685473D25AB52CE1
            FB02F222EA94ABD327D21521519599079169E4AC1FB0C5C0E072588E8DECC1C0
            85EC847CEF663EA3D54242108224210822421082242108224210822421082242
            1082242108224210822421082242108224210822421082242108224210822421
            0822421082242108224210822421082242108224210822421082242108224210
            8224210822421082242108224210822421082242108224210822423CD50A8C85
            2A51C9FA9CEB1292CD0CB8F3EE043681CB2547801EF8EB91ACD22A6D8769B539
            49B41E4A61E4B80FC4182F6E39AF6C238DE061BC20BC5CC2380731CC11210841
            1210841121084112108411210841121084112108411210841121084112108411
            21084112108411211C66191045CC238CC70A710819528003C4C117D422875ABE
            2CBB6D854D5C57751A96CA0654E4ECFB4C2523CCAD4008C63716D9FB2F5B1913
            FACD6FCC2B96ED39D54F67E2C2563EF8A4BDADCCABD1D3CD2FE5B49EA0566A8E
            2227D77D263B33D2D4B453A7ABF565279196A6292957B8B85318E2E0F4B35932
            C850B5B486B73EBE4933D516A513EFEE25D3168D4C4DCDCB363B1ABE4E8C47B7
            0F353DE191E31AB6B93D2B3AC73EE14DAF60DA949648E1EB3DBCDBA3F9C16DA7
            FAB18D6BBE90CDA9EB695A5BBE65A9A95F21234D65053EE2524C5A7574432C56
            747A315CFE95C3ACFA5EB727911E0AAD7E854260CCD6EB5234F692325C9A9943
            4903DEA20468D6E0DA6B685BA01456B59AEE75B57B4DB5547586CFBD0D94A4FD
            918E6727676A332B9CA8CDBD34FBA7796EBCE15AD47C4A8F13165D680D8D59D1
            E89487F3251D82FF0045BCEAEED41B3DDB609ABEB15AEDE3A375043C7EC41318
            E6E0F4896CAF41DF4B57C4E555D47D0A7D2DF5E7DCA52528FEB469C61169D5F2
            1C8059D1E8A52B7A6F71EE1F25B3DB8BD2C5A5B28958B574CAE9A92C1C24CF3B
            2F2693E79429D3F74638AE7A596F57D4A16E693D1E5127919C9F75E23FA29408
            81308B46B263B56747A3D67C7FA2FEB254B0AFFA4D369BAB05A299396ED142BD
            954A5292E2D3F178AC1FB2317DC9B5F6D357613F2BEB3DC8849E69919812293E
            F4CB8403EE8C3F08B66791D9B8ACD8ECDA48BA11B476055DAADF77BD75C53D5A
            BC2B73EB5FB4A999F75C27DFBCA3143512A254A2493CC98E211689273598D6B5
            B80098108420BD484219822423B58949A995044BCABCEA8F2084151FBA2EEB7F
            457586EB0156CE95DDB5441FA72B46987103DEA08C0F898F4349C82A1F2323C5
            E405664233BD1361ADAA2BCDA5E97D23A8CAB6AEB3B30C4B11EF4B8B0AFBA2F9
            A47A333698A884AA7656DDA705730FD4C28A7DE10931704123B269588FB4E8E3
            E94ADEF0A27C2274523D139AA330506B7A9F6CC924FB425D87E6143E04201FB6
            2FDA1FA24EDA654855C9AD1539C4FD34C8D1DB963EE0A5BAE7E1158A498FE958
            AFB7ECF67FDCBFA81F45ADA846D8A97E8B6D9D2454954ED5AF1A881CC3F51690
            0FFA365262F1A57A3CB657A6292A5582FCE6EF49AA93EB07DFDE1174504A73B9
            623F4A289B9071ECFAAD364237854DD8F3663A5292A95D15B65453CBD6258BFF
            00ED0AB317952346B48EDF525542D2DB469CA47B2A95A2CB3447C5281158B3DD
            B4AC67E96423A1193D640F55A1693A4D56A27769D4C9B9A27800CB2A59FB845C
            F4FD18D5FAA84AA9DA5B75CC255C948A3CC149F8EE6237DEDB0DB280DB4DA109
            48C04A538007BA3B00C4562CF1B5CB19DA5AFF00D310EFFA2D19D3764CDA4EAE
            90B92D18BA1493D57265B1FD6C45C74FD84B6ACA91019D269D6B3FFA44DCB323
            FAEE08DD5422B167B3692B1DDA57527A2C6F8FAAD3D487A36F6AA9C23D62D6A3
            C967FC3D65838FF4655173C87A2BF6889A485CE5C963498EA95D42696A1FD097
            23EF8DAF422AF7189597693D71CAE1D9F55AC091F44E6A9BA40A9EA85AD2E3AF
            60C4C3D8FE92511704B7A246AE40339ADF280F50D50947EF2F7E51B1F8E09C45
            628A1DCAC9D22B40FEBF01E8B5EB2BE894A7023D7B59E6563AF65474A7F170C5
            5A5FD13361A7FE75AB55F51FD491653F89312EB5475C74A74669C8A8EA45E921
            474BC775961C515CC3C7AEE328056A03A90303AE23054D7A4C76629799530D54
            6E1984038ED5BA52B74F98C907EE8A1D0D333075DDEAF45685B552DD688B88E0
            D1E8AC867D13FA549FD36A55CEBF732C27F28F635E8A6D184FE9AFABB17EE530
            3FEC464FB73D207B2B5C4E36CAB514D2DC74848151907D900F9AC24A53EF2408
            CDF6B5F7655EF229A9D9B76522B928BE4F53A75B9847DA82707CA2B6C34EEE88
            05599AD0B5A0FCD738758BBE4A26B5E8AFD0547E96E8BC1CF74D329FFDD47A53
            E8B5D9D87B55BBCCFF00F6831FFC1898B911CC57EED0FED0B17F18AFFF0014A8
            7A3D16FB380F6AAB7A1FFED267FF00831C9F45CECDE7954EF41FFDA6CFFF0006
            260C21EED17ED09F8BD7FF008A7BD43B3E8B5D9D0FB359BD07FF0068B3FF00C1
            8E873D163B3F2BF45715E28F7CEB2AFF00DD44CB843DDA2FDA13F18AFF00F14A
            850F7A2A74455FA1BD2ED47BDD60FF00EEE3C6EFA28B4915FA1D44BA51EF4307
            FECC4E38479EEB0FED550B6ABC7FDD2A083DE89AD39567B0D55B8D07A6F4A30A
            FDD14B9BF44ADBE73EA3AC95249E9DAD290AFC1623607087BA43FB5562DDB407
            FDCF01E8B5CD31E8919939F55D6F6C787694227F0784516A1E897BF1B07E4BD5
            DA0CC1E9EB14E799FF00554B8D99C22934709D8AE0D21B447EBF01E8B5573BE8
            A7D796813237B58B318E4173536D93FF00E1C8FBE2D9A87A3376A1925112D4DB
            727F1C8CBD5D233FE91298DBD422934311575BA4D5C33B8F62D3054BD1FF00B5
            853012BD2F2FA47596A9CA3B9F825CCFDD16DCF6C75B4ED3C153FA3171292399
            6D84B9FEA931BC384506CF8F612AFB74AEAC749AD3DFEAB42B50D03D6FA59227
            7492EE6F73991487D58FB12628CB96D43B555B8E4BDC547537F45487E5CA7E1C
            311FA022331C16D27988A7F0F03272BE34ADE7A7103DBF45A1FA26D13AF56D29
            B551358AF0950D7B2D8ABBEA6FDC50A5149F711192EDFF00485ED5D41212EEA2
            3355692383750A54AAFF00AC942567FA51B74AE69CE9FDCCA2BB8EC6B7EAAA57
            333D4C65F27FA69316455764DD9B2B2A2A9DD12B4924F3F56A7225BFD904C052
            4ADE8BD0DBF4337E7538F03F20A03D0FD2ABADD2494A6BB66DA95323996DB7A5
            C9FB16A1190E83E96B942B6D173E8D3E94FF0028E48558123DC85B633FD21121
            AADB006CAD56248D354C967FF449F986FF00ED98B32AFE8BFD9B6A2A2A917EEB
            A583C84B54D0B03FD2B6B8F793AA6E4EBFEFA95B357614DD2888FBE057C5B5E9
            42D9C2B3845664EEBA0ABAAA6A9C8751F02C38B3FD51193ADFDB5F65FB9373D4
            757A90C29CF6533A972555F63A94E223CD77D12D644C2D46D9D5FAE4823E8A67
            A9ACCD91EF285359FB231F56BD133A8AC297F206ABDBB3A91ECFADC9BD2CA57C
            125C03ED8F43EA9B9B41541A6B0E6E84AE6F5DFE9F35B13B7B52F4F2ECC0B66F
            AA055147E8CA5459755F62544C5C991E22351D57F4646D2D4EDE5C8376DD4427
            976352DC2AF705A4479E4F407D213A5AC24DB3297C4A4B31C12D51EBC1D6F03A
            762DBC723F9B157BCC8DE930AB6EB1A924FC9AA6F6E1F3F92DBCE478C2351ABD
            A47D209A6240B99BBC5A6C1EE9ADDB6A524FB96A6867DF98B96DCF4A56BB511E
            43777D8D6CD5D948C2F7597E4DE57F382D491FD08F456C7FA810ADBB472AEEBE
            22D7751F55B4DC8864440CB6BD2C9614DA5B45DBA535CA62C9C295233AD4DA07
            9F78367EE8CA76E7A47765CAD9027AEAA951947A4F52DEC0F8B617175B5313B2
            72C292C7AF8BA511ECC7CAF5286118F6D1DA1343AFC286ED2D58B5EA2F2C6F09
            7454DA4BF8FF0024A2163EC8BF9A9861F485B0F21C49E20A1408FBA2F0707645
            603E37C66E7823AD764238C886447AA85CC21082242108224210822421082242
            1082242108224211C6608B98461CD5FDADB42344679745BDEF46C561090B5532
            49A54CCCA01008DF4A382320823788C8E2231653BD26DB354E4E265A61FB8E49
            B52B1DBBB4CCA079909513F745A74D1B4DC5C166476755CCDD78E32475296D08
            B574F754B4FB55E848B934F2EB90AE482F817259CCA9B57D571070A6D5FAAA00
            C5D517010710B15CD730EAB85C5210847AA94842104484210448421044842104
            4842104484210448421044842104484210448421044842104484210448421044
            84210448421045F2A48502950C83CC18C4B7FECB1A35A83DBCDCCDBCED0AAAF0
            FF00C6D6FCCAE9D36957D62A6884ACFEDA543CA32E4229734385C42B91CB2427
            5A3241E0A18DC3B296D61642D535A1FB55562699687CD485C6E158C786F14B88
            2790E281F08C6357DA33D235A2A7B0D44D3393AFCBB47BD3CBA387D0E27C9D91
            5A503878A723A88D8DE238284A86143222CBA9FF0063885231DAA72A889AFEB1
            71EF0B5C342F4B2D7659D2CDDDA372A4A382BD4AA2B6D59EBDD71071F6C646A1
            FA56B4526C369B82C5BBE9AB5602CB0DCBCCA11E79ED5048FE6E7CA24E5FDA0B
            A33A9CD2937D69A502ACEA801EB2EC9A513000E81E461C03C82A23DDE5E8C1D9
            FAE0ED1CB6A76E0B69E564A44BCD0986924F2EEBA09C0FDAF8C5A2CA96F45C0A
            CD65458D37E6C4E61E06F1F7D8AF7B7FD207B295C0A4343530539E58FD1D429B
            34C01EF596CA07F4A321D17690D05B887FC8DABD69CC9F01546927EC2411102E
            F7F4516A3D34ADEB0352A875B68277BB2A8CB3922E93F546EF6A93EF253184EE
            9D8436A3B5CB85DD3299A9B6D0C9729930D4C823C8255BC7DD88A0D45433A4C5
            92DB2AC9A8C61A8BBAEEF980B7234BBBAD6ADA42E8F7252A781EB2D38DBA3FAA
            4C557781E4447E7FEE3B2351B4FDF12D765A970DBCE9E2113F24F4A93E637C0C
            8F311DB46D55D4FB71B4B36FEA45D14C6D3ECA24EB130CA47C12B114FE21760E
            6AB874535C5F14C08EAF42B7F991D619079468DA8DB5BED3141484C86B6DD6E0
            1CBD6E7D537FEDB7A2EBA77A4036AFA79015A9E66C0E9334C9557DE1B062B168
            47B41561DA29543A2F69EFF45B9F846A025BD255B51CBE37EB7417F1FE12928F
            C888AECA7A51F68760013348B4E671CCAA45C4E7EC722AF7F8B8AB27462B865A
            BDFF0045B62846AB99F4AC6B8A3F4B64D9EE7BD9981F83B1EA6FD2C1AC63F49A
            73672BDC2687FEF62AF7D877AB7FD9BB43F68EF0B68F08D6023D2C7AA83F4BA6
            16A2BF65E984FF00DA3073D2C9AAA7F45A5F6AA7F69E9857FDA10F7D877AF3FB
            39687ED1DE16CFE11AB85FA58358C9EE69CD9C07BA68FF00EF63CAF7A5675C17
            FA3B26CF6FFEAA60FE2EC3DF61DEBD1A37687ED1DE16D4611A9E9BF4A4ED08F0
            225A8D6A4BF98927158FB5C8A1CCFA4B76A19827B3AC501807976749470FB498
            A7DFA2E2AB1A315C73BBBFE8B6FB1C6F08D33D47D211B5754321BD476E4C1FFD
            1E972A31FD2418B62A9B64ED4357416E6F5AAE26C2B9FAABA8963F6B49498F0D
            A11EC055E6E8AD59CDEDF1F45BBEDEF18E89AA953E452573B3D2F2E90324BAEA
            5007DA6343351D72D6AAC2548AB6AFDEB3885F0525FAFCD2D27E05CC45A73156
            AACD294B9AA9CDBCA51CA8B8FA9449F324C5B3688D8D592CD1279E9CA3B07D56
            FB2A5ABFA57470A354D48B665823DAED2AAC023DFDE8B2AADB626CC7454AD53B
            AD16DAB739A65E60CC2BEC682898D1F1249C9392638C4506D076C6AC96689C23
            A7213D807AADC1D7FD24BB2BD1DA5AE42E9ABD6D69E4DC8519F4957B8BE1B4FD
            F18EEB5E962D2A9749FE0FE99DD33AAE9EB6E4BCB0FEAADC8D6043116CD74A72
            5971E8CD0B3A579EB3E972D82573D2D35A5288B734764D09E8A9DA9A9447C108
            1F8C63DB83D28BB44D5038DD1A9568D190AE0853320EBCE27E2E3A524FF3621E
            C22D1AA98FEA598CB0ECF8F28876DE7CD673AEEDC1B555C485353DAC755650A3
            9C48CBCBC991E40B2DA4FDF18F6B7AC9AB772ACAEBDA9973CF12307B6AA3C47D
            9BD167422D991EECC959B1D253C5D0601D817DBEFBF32EA9F9979C75C59CA96B
            515289F3263E3108450B206192421082242115AB7AC9BCEED7D3296A5A55AACB
            CAE4DD3E41D9851F82126001392F1CE6B45EE372A2C2330D0F63EDA6AE100C8E
            8CDC8D27C6725BD57EE74A4C641A27A3776A2AC250B98B7A8F4B4AFACE551B05
            3EF08DE31704323B26958925A349174E56F785176113B2DAF44E6A4CDB89FE17
            6AA5B94C6C8CABE4F947E7563CB0BEC47DF193A81E89DD359440FE126A8DC552
            701E3EAB2ACCAA0FC15DA1FBE2EB68E63B160C9A4167C7FAEFEA056B14C33E51
            B7EA17A367660A5766A9DA0D66ACA47B5EB75470257EF0DEEFDD192ADBD91F66
            8B555BD4AD15B596BC7054EC989D50F305FDFC1F38BADA090E642C2934AA91BD
            06B8F70F9AD1ECAC9CE4F3A1892947A61C3C025A6CAC9F808BCA89A1BACD722D
            2DD0B4B2E99D52F88ECE94F71FB531BD9A4DA96BD065D12743B6E974E611ECB5
            2928DB284FB8240115308481803022EB6CF1FA9CB064D2D77FDB8BBCFD169568
            1B0A6D59716152BA473D288EAA9F9B9694C7F35D712A3F006327503D169B4154
            9A6DFAD5C167D1C2FDA69738F3CEA3DE1B68A0FC151B5DC43022E8A088677AC2
            934A2B5FD10D1D9EA56B9289E8969E2B49B8F58D84A3E9892A52891EE2B588C8
            341F45268B499DEB86FBBBAA447D16172F2C93EFCB6B3F611136B02398BA2921
            1FA561BEDDB424CE4BBA801F251C2DFF0047B6CA34169B4B9A72E551E4737EA1
            549A714AF7A52E251FD58C8746D99F67FB7D485D2347AD3614DFB2AF931A52BE
            D5024FC6326422E0898DC80584FADA997A7238F6954AA5DA96C50CEF516DDA64
            81E5995936DA3FD5022A7BA23EA1172EB963124E2571BB0C473082F121084112
            1084112108411210841121084112108411230F6D57ADD27A0DA315BBC7B54FCA
            AF37EA147673DE7271D04208F240DE70F920F522330C6BF3D2CB42AFBD40B12E
            36A6DD346969A9A937D81EC2661C4A54DACF9EEA1622CD43CC7197052165D3B2
            AAB238A4C89F2C6EED5AEEB86E5B86EEAB3F5DBA2B73B55A8CCA8A9D999B794E
            B8A24E79A8FDDCA29B8844AAD9F34A7677D52B5A5E5A77D6D773CBB64CFCAAE7
            54DAC9CFB6DA46014631CB38EB1A26905BD0E8F52FBED4B1EE6DF71D517DDC4E
            22E1C5756630745B828AB88A850EE0AF5B33E8AA5BB5A9EA64E378DD7E51F534
            B1FCE490626A57B620D339F6D46875AACD2DD23BA4AD2FA01F30A0091F111856
            FCD8DF53AD54BD396F392D72C937950F5505B98C0F1695CCF9254A881B2FDA3E
            8F5A8E11B27D471D8F1ABE3D1F1553A2375C45EB22E867A49757B4F1E6691A98
            7F86F430402E3E43750613FAAE81873C70E027F5846C9746B5E34D75DEDB45C7
            A795F6E71294A7D6A4DC1D9CD49ACFD075B3C41CF51949E6091C63441352D332
            530EC9CECBB8C3ECA8A1C69D414AD0A1C0820F1047845C5A6FA957A692DD9277
            AD875B7A9B5392564290728751D5B713C9683D5263A2D3D6B9B75E6F0B5BB4B4
            7A9EA817C0351FE07AC2DFFC2303EC9FB54DB3B4A59FDB82C53EEBA6369158A5
            057B079079ACF1534A3EF293C0F4273C44C31E1E359B92D027824A690C528B88
            48421152B4908420890842089084208908420890842089084208908420890842
            089084208B88E370663EA1045F3BA229155B32D2AEA8AEB56C5267D4AE055332
            4D3A4FC54931598408BF35E825A6F0B1556F656D9D2E24B82AFA376B3A5CF696
            DC82595FC14DE08F818C6D727A387656AFA3F895A152A139C72E536AEFE4FF00
            35E53891F01127A116CC51BB3685951D7D545D091C3B4A82D5DF44EE974C2D6A
            B6F536E7914E3BA99B65899C1F7A52DFE116DB7E8E3D76B370EE9A6D20E4A299
            FD0B4A54D4A240F7B6B501FD18D86C718116CD2C5B02CB6DB95C05CE7DE38807
            E4B5FC8D38F4A369AADB45BDA874DBC659B3BC5A5CF4ACC6F0FAAA54EB6DAC7F
            355F18AC4B6D4FB75594929D46D963E536D9561C7E992EF238753BCDADE413E6
            302274E043020202DE8B8A1B51B2FE740C3D42E3E0543090F497DB1495259D4D
            D11BEEDA512015A6592EA3CCFCE16CE0796632A5A7B74ECB77784A24F55A4241
            E38CB35461E922927A6F3A8083F0518CEAFC949CC8C4CCAB4E8FD74057E31635
            CBB3EE865DE1D3726915A33CE3DEDBCBA4301E27C7B44A42C1F718F75656FEA0
            7B15B32D0499C6E6F53AFF00023E6AE3B7EFAB2EEB6C3B6CDD947AAA4807F89C
            EB6F1FB124C56F7A239563D1FDB31D41EF58A659F3F427739DFA555661A20F43
            8529407C23B247653BCED44A869E6D47A9549008ECD8A9CC355796401D036FA7
            80F7284541D20CDBDC55A3152BBA1211D6DF9827C948A1C466398C162DFDB12D
            95814CD42D3BBD25D382455E93314A788EA019753A9CF991F08AE52B52F59A45
            2137CE824D20EF6EF6D6ED725AA0823EB143BD82D23C80518A83F782AD1A639B
            5C0F6FC8DC5658845952DAAF4020FCAF4AB8689BBEDAAA346986DA40F153C94A
            9A03CCAB1172516E1A15C72827A815A91A94B1E4F4A4C21D41F8A49115070392
            B2E639BD20AA308423D54A4210822E09C446BDB436B4A66CEF687C916F3ECCCD
            F15B6949A74BE02C49B7820CD3A39601F6527DA574202A328EBD6B3DB3A0FA6D
            53D40B95E41F57496A46577B0B9C9B503D9B29F324127C12147A46B1F47ACEBA
            7699D50AA6BAEACBA676444DF68865C1F3730F271B8CA1278065B4E063AF01C7
            2A31AEE93690D2E8DD03EB2A4DC1A3B49D80713B3BF20B62B02C73684BCACA39
            83C4EEF5549B07657BE7586597A8BA8B76BF22F56DD54D12FB45E9B980A39ED5
            79200DECE40F0F08EDD40D88EE6A0D29FAAD9570A2B86591BEA93759EC5F581C
            F7304A547C8E33EFE1135C0090024000700074847CA727B57D217569A863C065
            FD0D5175DBAFBB5BB6F5D31B0B1A35405AC6D27D5BBFF42EF796BBACAA9BD213
            D26E84CD4AB99ECA69093DE65E47D249E20F22339041E31BB9D19D50A46B2699
            D0351E888DC97ACCA8754D6F64B2F24943AD93E295A543E11A5FDA685146B6DC
            DF2216CB7EB09EDFB3C6EFAC6E0ED7975DECE7CF31B2EF46CDBB5DB7F663A7BF
            5A4AD0DD5EAB39519042F9A659452849C740A536B50F10A07AC7D57A3B5EEB42
            962A82D2D12343AE3B2F00DCB4BD2AA58B916CFF00A81BBAC295108423635A2A
            42108224210822421082242108224210822421082242108224211C1388226408
            4467DAFB6CDA36CD4D53E8547A4B15EBAAA892F2649C7CA1A95971901D74A78E
            54AE0948C64051C8C0CC1CB8FD255B4F562A8DCED1EB545A14AB4B2AF5395A5B
            4EA1C1F556A782D47F9A5318D2D5C711D539A98A3B0EB2B58256001A7224ADBD
            E418E635A1A4BE951BB64EA2CC8EB2DA12550A7B8B09727E8E92CBECA7AA8B4A
            252E63C0149F0F08D83E9DEA6D8FAAD6DB176D8370CAD5E98FF0ED595779B5E0
            1285A4F790A19194A80315C53B26E8958D5B6654D01F8CDC378C42BA211C0391
            98E62F2C04842104484210448421044842104484210448421044842104484210
            45D5312EC4D32A979965B75A58DD5A1690A4A8781079C58170ECF3A1B7570AFE
            935AD344E72AF931A428FBCA4026322423C2D0ECC2AD923E337B091D4A385C1E
            8F8D95ABE1C50D3B5D35D739394FA8CC33B9EE4EF947DA9318C6E1F45268C4EA
            4AADABF2EFA5B84F2995CBCD363DC90DA15FD689BB08B469E2766D0B363B5ABA
            2E8CA7BEFF0035AE1AD7A252A885936EEB2CB3A9E827692A6C8FE838A8B2EAFE
            8AAD709559147BCAD39F4F4538EBCC9FB37151B52845A34509D8B319A4568333
            783D602D3ED5FD1AFB54535453276DD12AA07D294ACB2907FD31418B46B3B0DE
            D594205539A3953780FF00D0E6A5A6C9F832E28C6EC238C7BA2834119C89592D
            D29AC19B5A7B0FAAD12CEECCDB4453C154D6885F094A79A934398581F14A088B
            7E6B49F546454513BA6F73B0A1CC394898491F6A237F588E374797D9147E1EDF
            DCB21BA5937EA8C7795F9F57ACABCA5CE1FB4AB4DFEDC83A3F14C789DA1D698F
            D351E79BFDA9758FCA3F42CA65B58C2D0950F02018F33947A4BDFA6A64A2FF00
            69849FC4479F870FDCAE0D2D76D8BC7E8BF3D6A929C4FB528F0F7B663E4B0F8E
            6C383F9A63F420AB6ADD573A0534FBE51BFDD1F06D4B60F3B76967FF00A9B7FB
            A3CFC3FF00895634B46D8BC7E8BF3E25A7473697FD131C861F3C9959FE698FD0
            67F04AD6EB6D528FFF00526FF743F8296C0E56E52C7FF536FF00743F0FFE2F04
            FED68FF0BC7E8BF3E825664F29674FF30C7622995274E1BA7CCAFF0065951FCA
            3F4122D7B6472B7A983FFAA37FBA3B116FD09BE2DD16413FB32C81F943F0EFE2
            F05E1D2DDD178FD17E7EDBB6AE37BF436FD497FB328E1FC047B19B02FB98FF00
            9BD955E733F569CF1FFB31FA0044848B5FA293611FB2D811DDBA00C003EC8F7F
            0E1FB95074B5DB22F1FA2D0649E8D6AF5408121A5B76CC13FE0A8D30AFC1115D
            93D98768B9FC196D0FBDC85722BA24C360FC54911BD6DDFF008C473BA23D167B
            76956CE964DB231DE5693E91B0E6D595AC193D1CAA340FFE97352D2BFED5D4C5
            C921E8E4DAC2716943F62D3A481E6A7EB52840F7EE38A31B8CC08E62B14118DA
            5597695561C9AD1D87D56A724BD16FB453E12672AF67CAEF731EBEEAC8FB1AFC
            E2E8A7FA273529D40554F546DD97279A5B9679CC7C4E2367708AC5142362C776
            9257BB2701D8B5DF49F449CB940557B5A5D0AEA894A3023FA4B77F28BDE8BE8A
            5D11954035DBE6F3A83839F60F4B4BA0FF0037B159FEB44D9845629611FA563B
            EDCB41F9C87C07C945FA2FA387657A4202666D0A9D5563F949DABBF93F06D484
            FDD17D523639D9968884A24B46EDF5147254C325E57C4AC9CC666845C10C6326
            8588FB42AE4E94AE3DA55A548D24D2EA06E7C8BA736CC929BF654C52984287C4
            273175A1B4369084202520600030047D422B000C96339EE7E2E37A42108F5529
            0842089084208908420890842089084208908420890842089084208908420890
            842089084208908420890842089084208918CB68BD15A6EBEE92D674E67E67D5
            1F9B0898909BDDDEF579A6D5BCDAF1E078A55D7756AC718C9B143BDAEEA35876
            955EF2B826532F4EA34A393930B51C77109CE0799E000EA488A5C01690EC95C8
            5EF8E46BA3E903875AD0BEA0D8174E97DE354B12F3A6392156A4BE597DA58E0A
            1CD2B49E4A428614950E0410629346A854A935594A8D1E6DE959D61D4A997595
            94AD2ACF0C111706ABEA2D6B56B51ABFA895F754B9BADCEAE63749E0D35C9A68
            7EAA101291E498B8B672B015A87AAF48A7BED154853DC1519D38C82DB442824F
            ED2B753EE2634EB5AAE0B3E8E6A99FF2D8D24DFB401976E4BAF41AEE63794E95
            C2FBB7AD9769FB6F4E2648549B4B8EB924954C05273DFDD19FBE2E7A85A52332
            92B913D839CF19CA0FEE8F3597285297E794319C369E1F13F9451DCAB4EC9546
            6172534B4B7DAAF09CE52464F43C23E5981F434164C4FB461D612B9C45D9B46C
            BBFA858F20967AA7720EBB540EA2B10EB9ECE16C6A6CABC27A4D14BB85B4E65A
            A6CA065640E09731FA441E5E23A1E91AF8BD6CBB874FEE49BB5AE79154B4ECA2
            B1E287107D95A0FD2491C41FCF846DEDBAAC8DC52FEA152425998FE4DC1C8ABF
            2F74466DAEF4818BC2C89AB8E5A5776BB6C256F25491C5D971C5C6CF88006F0F
            0C1F131B96866959B0EAE2A274DCAD14A755A4E71BB603B870CB68DB7E546F74
            80B64173878F10A1C68C6ADDD1A23A874AD42B5264A26241D0261851F9B9A972
            4768CAC750A4F0F1070471023799A7B7BD13522CAA35F76DBE1EA756E4DB9B61
            59E20287149FD649CA48E84111F9FBE71B31F4556A8CD556CFB9B49EA336A73E
            42984D4E9E852B250C3C70E253FAA1C015EF70F8C7D2143296BB50E456AFA4F4
            2D920154D1CE6E7D47D0A9E08792B5ADBE4A41C111DB148A9BC642A12939BDBA
            DBCAF567474E3C527E073F6C55A2463975DCE61CC1FE8B4673354076F5CC2108
            BCA848470481CE29F5BB82896D539CABDC35792A648B232E4CCE4C2196903CD4
            A20082F4024DC15461180EEDDBA765FB3D6A6A7753E4E79D4A8A4B74C61D9B39
            1E6DA4A7E39C4638A8FA52F66F92985332D47BDE7D09E4F4BD3184A15EE0E3E9
            57DD168CF1B737059B1D995928BDB13BB94C38444CA17A4E3663AB0FF94262E7
            A29CE313D49DEFF60B72335D83B46688EA7BAD4AD93A9543A8CDBDC1B94F590D
            4C28E3380D2F0A271E023D6CD1BFA242A26A0AA805F24640EA2B24423E77A3EA
            2E2C448421044842104484210448421044842104484210448421044842104484
            210448421044842104484210448F3394F927A65138EC9B0B7D00A52EA9B05691
            E00F311E9841170062398420891D530FB32D2EE4CBEEA1B69A415AD6A384A520
            64927A0023B630F6D6F6CDFD786CF9785B9A6889872B93D2896DB665D7B8EBED
            7689ED9A49E1C54DEF8C678824758A5C755A485721609646B09B81205FB96B87
            6A3D719CDAC75F69965516A6894B429F5014BA52B7BBAEA94ADD726D5D0A95C9
            3FAA13D49CCABA152ED6D3BB6A46DF9276529B4DA732969BED5C4A070E6A24F3
            513924F524C402A1ECB7B46D62A1EA94AD1FBA5330D2BDA76456C25241E7BEBC
            0FB0C676B43D1ADB4A5E8A69DBF6E2A4DB9284A77C4ECFAE766427C52DB79412
            3C14E26392E9AE845669ACB10350638D97DEDD5BEF276E632180BF2C77AEA30D
            65059708883C0006FC7C164CBD76A2D1DB2D2B65572A2B1389E52D4B1DBF1F37
            07CDA7E2ACF94604B8B681D6ED7AAA0B2B46AD2A94B33327B32DD39B53D36E03
            D56E818693E24631C72AC44BBD39F45CE8A5B6B666EFCAE562ED7D04294C95FA
            94B288F14B677F1E5BF12C6D1B0ECCB06968A2D956B52A8722D80033212A8652
            71D4EE8EF1F339262E68F7B24B16C67B6695A6578DAFB8DDD4DE8F7DE544D669
            6C4D1753B4B8F1C07AF92827B3BFA31D329392D766D093EDCE389C3C2DE937B7
            905678E261F07BF8EA947027E911C0EC02974CA7D169D2D48A549B3292726D25
            897619484A1A6D23094A40E40011E911CC7538A16422E605A65657D457BF5E77
            5FC360EC4842117561A421082242108224210822421082242108224210822421
            0822479E7E69A90927E79F386A5DA5BAB3FAA9049FB847A23C757906EAB4A9CA
            63A7089C9771851F25A4A4FE31E15E8BAFC5683B547502E5D52BF6B37CDD93EA
            9BA8D4E656E2D5C928403843681F450948000F01144A5D0EB75C53CDD168F3D5
            054B345E784ACBADD2D3639AD5BA0E13C799E11E8BB68150B52EAAC5B15660B3
            3B489F9892986CFD171B714850FB418CB7B205ED2769EACB34DA8BA96A5EE097
            54807147012F6429B07DEA1BBEF508D1EDDAE9ECDA09AB2066BBD80BB577DD9F
            85EBB142D68635ACCB62C1EA4A92A295829503820F3117E68DEB7EA2E845D09B
            A74F6B6A947565099B95732A969C6D27821D6F3DE1C4E0F023270444C4D6DD97
            ED5D4E69DAD5012C516E20927B74230C4D1F0792073FD71C7C73C31056EAB4EE
            0B26B7316EDCF4C72467E59585B4BC1C8E8A491C1493D08E0621B4534D2834A6
            2D6A63AB2B7A4C398E2378E23B40554D035ED2C905E0ADD1ECCDB5358DB495B2
            A9DA22BE4EAF482102A9477960B8C28FD341FA6D13C95D39100C66C8FCFF0069
            D6A25D9A557853AF9B2AA8EC85529AE871B5A09DD713F49B58FA4850E0527988
            DD26CCDB42DB7B4669D4BDDD490994A9CB912F57A76FEF2A52631F6942B1BC93
            D470E60C746A5A9E586ABB35CEADBB18D03B958B18CF87DEC59761084662D7D2
            1084112108411210841121084112108411210841121084112108411210841121
            0841121084112108411210841121084112108411210841121084112108411210
            841121084112108411210841121084112108411211C120738B335435874DF46E
            826E3D45BAA4E8F2BC7B24B84A9E7D407B2DB69CAD67C808F090D17955318E91
            C1AC1792AF4846BB350FD2C094CCBB2DA5BA625C6124A51375B98DD52BC15D8B
            44E0796FF2F08C3758F499ED3D53CFA84F5B5480738F54A485E3FD329C8C5756
            C4DC8DEA6E1D1CAF945E5A1BD67D2F5B778469E69DE923DAAA49E0E4CDD547A8
            241CF67314661293FE8C20FDF17E5B9E958D6392504DD161DAB5446471950FCA
            AB1F15AC13F011E0AE88E6AE3F466BD995C7A8FADCB6950885DA6DE946D17B9E
            69AA75FD6FD62D079C38F5B5244E4A0FDA537F389CFF00932075312C2CBD40B2
            750E949ADD9174D32B722AC7CF494C25D0927A2B07293E470632192B24E89513
            534353467E3B08F2EFC95C308E331CC5C5889084208908479A7EA1234C937AA3
            529C66565659B53AF3CF2C210DA00C952947800075822F4C70480324C412D7FF
            0049D5B56ACF4C5B5A214862E39C6096DDAC4EEF26452AC1FD12010B7707A9DD
            49E848E3107EFDDAB3685D49987DDB9F54EB9D83E4E64E49FF0054964A739090
            DB3BA9C0E59393C3893187256C6C370C56C147A395754DD77DCC1C73EEF55BC5
            72A320D1C393AC20FEB38911DCDB8970650A0A1D088FCF64CDC15E9D56FCE56E
            A0FA81CE5D995A8E7E262E9B435D3592C19F6AA568EA5DC34F79920A426756E3
            671D14DAC9428791044591680BF16ACF76893C0E6CA2FEAFA95BED846BD7670F
            49B0AAD4656D3DA0A52524BB7DD69AB8A49A28682F96661A19DD04F35A3BA09E
            2903246C0A427E4AA924C54A9B36D4CCACCB6975979A58521C42864292470208
            EB19B14CC985ED2B5CACA09E81FA9336EDC7615E8842117561A4210822421082
            2421082246B9BD27BB4334FAE5767EB5EA255B85B9FB8CB4BE19F698965639E3
            BAE11FE4FAF298FB486B7D1B4034AEAB7F54436FCE369F57A5C9A958F5A9C583
            D9A3F647152B1F4526347B72DC759BC2E1A8DD370CEAE6EA55599726A69E5F35
            B8B2493E438F01D0708C0AE9B55BC98CCADA346ACEE5E5F7A90735B9713F4F35
            4D89F9B1FE93AACEB15BB8276548ACDD050F778779B96FE491E59C959FDA1E11
            16F66DD257754EFF006133B2C5543A414CDD4564775601EE33E656472FAA151B
            3EB369094835053612840ECD94E30074240F0E91C23DA35AAEB4AA22D1AA43D2
            B9D291B1A3103B73EEDEB7C96514F1194F675AAD3BD950E8642081D8B781E6A3
            D7ED318FF39E3E31725E3510EBE8A7B6ACA5AEF398FADD07D9F8C5B71C634C2B
            E39EADB49074221AA3AF6F7603B1516644E644647E6EC523AE6E6055D733293C
            84BA9ECC34BDE19ED10538C2BC786447647824D7BF559EC72486D3F718D6E073
            C31F71C2E07B411779A930C0EBC9D8B5757C5BE2D5BCEB96DA4928A654262550
            4F328438424FC4011227D1B576BF6E6D434AA425DDD66E5A6CF535D0791DD68C
            C27E3BD2E07C7CE30D6BF141D67BBFB3E5F29B9F6F0CFDF17BEC301C3B57E9EF
            65CFD76633EEF547B3F7663EE1B0E77D452D3CEFCDCD613D6405076A303E8E56
            9FDA7C96E52ED6FB4A23E7AA0A563ED8F751E68CED365E649C95B609F7F231F7
            509245424DC9371652974004A798E31D4B5D2EDFA5ADE7E6199492936CB8EBAE
            B81286D00654A528F0039924C6C8217B6ACCBFA4B40ED04FC972ED7698447B6F
            F92F7C583AB7AE7A61A2343557B516EA95A6A1408625B3BF3332A1F45A687794
            7CF181D488881B4D7A4AE9D417A72CBD004B1539D40534F5C4FA37A5995F23EA
            EDA87CE91F5D43733C828718D76DD3775CF7C56A62E3BBEBD3B58A9CD1DE766A
            71E2E38AF2C9E43C870114CF5AD673598953F66E8DCD5204953CD6EEDA7D14D4
            D6EF4A35EB5F71CA3E89DBED5BF21C52AAA545297E71DF3437FA3687BF7CFECC
            438BE3522FDD4AA9FCB17F5DF55AF4D8CEE2E76654E06C1E610927750380E090
            045BA842DC5A5B6D0A5AD4404A523249F00232EE9EECB3AB17E944D39494D0A9
            CB1BDEB75325B2A1FAAD00564FBC01E71AEDAB6E52D9B172F684C18DE26EEE19
            9EA0B73A4B369E905D03003BF6F7AC41886226BDB5B0B5952A94AAE8BA6AD527
            786512A944BA09F8852B1F11191A4F642D146194B634E9D7C8182E3B3936A52B
            CCFCE63EC0239ED47B57B0A376AD3B64978B5987FB883E0B3CB357A4405AE28F
            A42D6D2D2E36B5216920A54938208E4418D845C1B1AE8C5419DC66DAA95157FE
            165275EC9F83A569FBA3086A26C477351651EA9E9F56D15C434378C8CC243332
            478215EC28F91DDF2C9E119766FB4EB02BE410C8F742E3FE236E1DE0903B484D
            4245E314D09DBF75AF48A7A5A4AE4AABF7A5B89C21E91A9BE57308478B33072A
            491D02B793D303811B3DD09DA1B4DF683B6BE5FB16AE953ECE133D4D7C84CDC9
            AC8E01C46791E3858CA4E0E0E410346353A5D4A8B3CF52EB120FC9CDCBAB71D6
            1F6CA1683E0418AE69CEA45E5A5176495EB62D69FA6D4E45C0A4A9B5775D4E78
            B6E2792D0A1C0A4F0223A652D71001BF59A7EF05AEDA76041580BE21AAFE191E
            B1F35FA0084611D95F69FB5F694B28D564DB4D3AE1A604B557A5A9792D2CF271
            BEAA695C707982083CB273744CB5C1E359B92E7D342FA790C528B8848421152B
            490842089084208908420890842089084208908420890847190208B98471BC3C
            62C1BFB5E74734C12B17D6A3D0E92E360EF30ECD05BFCB380D232B27C827263C
            243712AB646F94EAB012782BFE11087507D2A3A47437DE92D3FB3EBB732DB384
            CDBE13252ABE1CD3BD9748CF0C290988F97AFA5135F6BCDB92F69522DDB5DB5A
            70975B963373083E214E92DFDAD98C67D644DDB7A978347EBE7C753547137786
            6B6C04E0479DE9F939619989C65A03AAD613F8C68DAE7DA9F68BBC5C7175FD61
            B95D4BC30B6989B32CD63C9B677503E0231F546E7B92B00A6AD7054A741E6262
            6DC707F5898B06D06EC6A948F44A523E248075027D16FEDCBC2D3655BAF5CF49
            6D5E0A9D687E2A8FB62E9B6A68812D71531ECF2ECE6DB57E063F3DF931CA56B4
            28290A2920E410704451F889FDBE2AF7F649BFE2FF00B7EABF440D3CDBC029A7
            12B49EA9398EC8D00D0754F52ED67D1336E6A05C54D71030932D5279BC0F2C2A
            33CE9B7A467692B11C6D8AE5764EF090404A7B0AC4BA7B5091F55F6F75649F15
            95C5D657B0F485CB126D15A860BE2787787AADC2C718E188887A27E925D1BD47
            7DAA1DF4CBF6455DCC250B9C5F6B22F2FC12F24770FF00944A472EF13C225AC8
            CFC8D4E5199FA6CE31352B3080E32F32E05A1C49E4A4A87023CC4663246482F6
            9BD6BF53493D1BB5276907EF6AEFC0F08607847308AD63242108224210822421
            08224210822421082242108224210822421082242108224210822470AE31CC53
            6E3B82916A50A7EE4AFCF37274EA6CBAE6A69F70E12DB6804A89F80864BD0093
            705AA7F499695CA58DAE32F79D394C258BDA50CE3ACA14379132CEEB6EA8A798
            0A05073D4EF7506223CB4CBF2730D4DCABAA6DE616971B5A4E0A540E411F18CA
            3B4C6B8D4B681D5AAADF7309718A767D52932AB392C49A09DC07F59592A579A8
            C5936159F53BFAEFA5DA349694B7EA33096C903F46DF35ACF9252093EE8D62BE
            78626C93C86E60049BF2B8665758B362961A48E397A407DF764B655A375FA8DF
            D60DB15FAA4B9979CAAC9B6A7873CAB9158F2563787911143DA0341295AA3447
            29B3CD352B5D9242954DA804710798428F32DA88E23A731C6329E9C5B72D4B62
            469B24D044951E55B976801C004242523EC115EADBB2B549B7690E84A261B00C
            BB84FB4AC64A4FBE3E4CA2A7E418EB6A81DC8C8653C96E231B9BDB88C73C8E6B
            224AA2DA8E4B36818F0E2B4E35FA1556D7AD4E5BD5B945CB4FC83AA65F695CD2
            A1F91E60F5044651D95B5F6A9B3CEABC85D6979F550E714993AE4AB649EDA514
            A19504F22B41EF27AF023E918CE3B68E908AAD153A9D4792027E9412CD51284F
            79D97C84A5C3E2504807F54F82621698FA4B4474919A476732BE3C1E3070DCE1
            98EA398E057B514EC9D86278BDA57E8668F56A757A95295BA44E3735233EC373
            32CFB672975A5A4292A07C0820C7A50EA579039A4E08F0310DBD197AD6E5F3A4
            F39A6559982BAA596EA532EA59C97241D24B7F14282D3EE28897932F993A8B2B
            3FA29AF9A27C1638A7ED191F011D044E0B049B0FDF9AE515548EA5A87D39CC78
            8FE8AA308422FAC4484210448421044842104484210448421044842104484210
            448421044842104484210448421044842104484210448423E1C750D24B8E2D29
            4A464A947000F13045F71C644462D75F480E89E8EBCF50A933AABC2E06B295C9
            D29C4965850E8ECC7B00FEAA779431C40E1105F55BD227B43EA33EECBD06AF2F
            6652D470896A3A3E788CF0DF985E564FECEE03E118D255C51E17DE54C51D8559
            580383755BBCE1E19ADBF4D4F49C8B4A989D9A6A5DA4F1538EAC2123DE4F08B3
            A735DB4469D34A91A86B15912D329F6997AE09442C7BD25CCC68A2E2BBAEBBBA
            6BD76E9B9AA9577F255DA4F4DB8F904F3C6F938F84527118A6D03B1AA723D121
            77C497B87D57E84A8B745B7724BA672DDAFD36A8C2C6F25D929A6DF411E20A09
            062A79F28FCF153EA350A4CDB73F4A9F98939A68E5B7A5DD536E20F885248223
            3CE946DCFB44695CDCBA1179BD71525A23B4A6D6F33285A3C03A7E7507C08563
            3CC1E515B2D069E90562A3452568BE1901E045DEAB74838C73119B671DBBB4AB
            5E1C6ADDA8285A97528008A6CF3C0B7347FC43DC02CFEA9015E00F1C497073C6
            3358F6C82F695AC54534B4AFE4E66DC57D42108AD59484210448421044842104
            48421045656B2EA950745F4DEB7A8F71214ECAD225CB89610A095CC3A4E1B692
            4F22A51033D389E91A44D60D5FBDF5BEF59CBDEF8AA3B3332FA8A65D8DF25993
            6724A59693C92919E9CCE49C924C6C27D2BF724EC8E96D9D6C31BE962AD5A766
            1F50380430CF7507C725DCFF003235802226BA425FA9B02DF3462898CA735247
            39C4F600915DA35897BDC6D76F6FD9D5BA9B7F5E529EEBC9FB5292226AECD3A1
            164D02C4A3DE557A549D52B55A966E7FB79840712C21C4EF210D83C010923279
            E73E0224751A8CAAB38E32DBC96BB3483C5398E1F6AFB55E4EBDD675954DCA38
            12DBDCED5048CEE17659E248EA5B63836366BBCDC16AAE6B49754E49954C4DE9
            B5D0CB481952D7497C2523CCEEF08B5DF97989570B332C38CB8938297105247C
            0C6E44D93318EECF379F3418A1DC1A612F5A60B159A1D36AED0046E3CD25CC0E
            B80B1F84791FB46B6A0C6B2CD25BFC0EBCF75C5586D4D33F06BD6A1B9C5CDA7D
            A957DE95DC2CDD3A7F73CF516A2CF02E4B3A425C4E7250E27D95A0E0652A0470
            89B1A91B1C69B5CADB8ED0E4DEB5AA6012954B825859FD7695C31FB253F1886F
            AA7A4777E91D6C526E6954A987B2A949D67259984FEA9E847549E23DD831B968
            E69CD97A44FE469DC5930FD0E173BB361EC37F05724883DB7385E0F685B37D8E
            F6E8A3EBB298B02FE698A4DF0841EC7B3EECBD51294E4A9BFA8E00092DF2C0CA
            4F30997198FCF252AA951A1D4E56B3489D7A527A45E44C4BCC32B295B4E24829
            5248E44100C6EF3655D69675E3456877CB8EB66AA94AA46AED27F939C6B017C3
            A6F0DD70793823A3D25499798ECC2E7F6FD8EDA122780730E046E3E8B30423C8
            89D4FAF2E4564073703881F593C8FD863D0B712D24ADC504A523249380046635
            E1D92D6C823354EB92E4A25A5439EB92E3A9314FA6535854C4D4CBEADD434DA4
            64926351BB5FEDA7736BF55A66D2B4E666695614ABB8665C12876A452783AFF9
            678A5BE43813C795C9B7D6D70FEADDCEFE95D855358B3A87305B9B79A5613549
            B41C1567E93482084F451CAB8F7621DC45D5D5179D4664B7AB06C5103455540E
            71C86EFAF92728BE2C1D15D4AD4B47ACDA96CCC3D261450671E21A97C8E602D5
            80AC75C67119CB671D95515A6656FCD4C925FA9B803B214A5F02F0FA2E3C3984
            F509E19E04F0E0670D02C843726C345A448CA3690869869013BA81C801C92238
            F5BFED0A46553ACDB022134ADE938F41BC30BAF3DA075ADA5EF8E06EBCA6E0B5
            FF002BB0DEA93F2E1E98B82DB97708CF64A7DE511EF296C8FB3318FF00513677
            D52D34945D52B9431334D68FCE4EC8AFB669B1D0AF037923CC803946D8516AD1
            508DD32AA5F9A96ACFDC6281725A2C3528EADA6C4C4A2D252F32E80A1BA781E7
            CC7918D78E97E96D97FDEAADB1CB18C5CD682081B6E3C3B5588ABA9E676A0BC1
            E2B4E513B3D1DDB5ACEDB15F94D0AD43AD2DCA1544F656FCC4C2B3EA5324F097
            2A3C9B592777A25440E4AE18236A8D10674C6E46AE3B7257B3B7AB6B56E369F6
            6526071537E49238A7DC4748C1F2D35312532D4E4A3CA69F616975A71070A42D
            272083E2088EC960DB705AF491DA3466F63C768DE0F107054D7D132B61741276
            703BD7E8802B233880208C88C41B28EB20D73D0FB7EF599DC1544B5EA155424F
            29B67BAB57905E02C0E8178E919458985333EEC83A7814F6AD1F149E63E07F18
            DBF951CD3B0AE55240F89EE8DD9B735EF842117559484210448F875D6D9696F3
            AB4A108495294A38090399263E8C443F48AED1274AF4C869DDB9341371DE4DAD
            852D0BC2A52407075CF7AFF463DEA3D0451248236971591494CFAC99B0B333F7
            7A847B706D1EEEBEEAABB2D43A82DDB46DA5B927484A4F71F564076671FAE523
            74FD54A7964C47AA753E72AD3F2F4BA74BADF9A9B750CB2D2064AD6A38007C4C
            79E257EC5BA3E269F7755EBD2396D952A5E8E9713CD7C9C780F2E2907C77BC23
            41D28D218B47ECF92D19F123A237B8E43D785E5758A4A6653C6D823180522B67
            CD1C97D37B3E42D5637575199C4D552600F69E206F63F553EC8F767AC67A9D99
            97A1D30A909012D2771B4F89E823CD6DD245364FB579203EF0055FAA3A08B76E
            5AAFCA13A596959618CA538FA4AEA63E7B96AE5B1A865B56B0DF55506FC7317F
            C8677750D8B11FFF00FA150236F41AA94EB8B79C5BCE1CA96A2A27C498F88423
            95B9C5E4B9D9A9D0001705C2941292A3C80C98A55055DA266A756701D749C9F0
            FF00831DF5C9AF56905849EFBBDC4FC79FDD1656AD5C22C1D1BAF5603BD9BE99
            05B4D2B3C7B677B89C7982A1F644AD9F46FABD4A78FA52B9AD1DFEA42BBD1889
            DEB5E57FD71172DF3705C0D2B79AA8D4E6661B3FA8A71453F762241FA372D876
            BFB5351AA686F79BB7A9B3F5377C002C99707FA530988BBCA2586C4FAC3626CE
            56D5F9ABD76AC4D55269A628944A5327E7E71CC975CC7D46C61B2A59E03000C9
            201FB7E82165388E21835A00EC016BD6AEBBA91ED8C5EE70B80EBC16D1354F56
            EC4D19B4E62F3D40AD374EA7307711F49D7DD2090D3481C56B383C0781270013
            1A98DA8F6D3D40DA1A72628322E3D41B290EE58A534BC2E6424F75732A1ED9E0
            0EE8EEA4E399198C6BADBAEBA81AFB773B765F7532E614A12520D1225A45A27F
            46D20938E432A3951C71262C09761F9B7DB9695656F3CEA8210DB69DE52944E0
            0007124C65D4D619306E0D51B645831D1012CDCE7F80EAE3C575C64DD25D9F2F
            DD5B751354D9414FA36FEEB9539A490D601E21B1CDC23C070CF3223366846C7E
            0895BB35625C92A01D97A283E3C8BE47DBB83F9DD53134283674A49C932261A6
            69F20C2025A61B486C2503900392479471CD21F686F7CAEB3F479A249074A43D
            06756C376FCB75EB6191EC81BAD21ECDA561FD22D99EC4D3D536F50E8BF2AD5D
            091BD539D405B883D4A33DD6BE1C71C32633A53ECD6500395174B8A3F411C123
            E3CCC76FF092854E4896926D6A427FC1A3033EF3CFDF14FABDFCA95652B90A5B
            8EFD75288EE0F1C0E2639B0FC29F31AAB62ABDE26E26F1D4065F2E01613E4ADA
            83AB0B3541EC2AE8959091921BB2D2CDB7E60713F1E71C3D54A74B1DD7A75941
            1D0AC67EC8B0A6AB350A80DE7A6D6A42864252709C7B8478F11893E9DC507C3A
            1800037E1E03D552CB1DCF37CCFC7EF6AC842BB457387AFB1C7EB1C0FBE3C93D
            6DD32A4D17A494869678A54DF149F78FDD1644774B4DCCC9AFB4967D6DABF54F
            38C07E98C55E392B4A99AE6F0CC755FEA15E1663A1E74121078AC65AEFB3CD03
            54241C97A94B3721704BB644954D09E3E495E3DB413F11C718E20EBBEEFB4ABB
            635C5396BDC72665A7E497BAE24F10A0788524F5491820F846DF1AA9CADC52E2
            9D524A5A9AC7CD3C0702AFCA239ED4FA17FDD16D87AA54D94426E6A1214B6081
            DE9969392A633D73C4A7CFC326376D0CD2D1A3F50CA57CA5F4329B9A4E713B71
            DC37ECFD436AC98DEE939B20B9E3C78850C745358AEBD0BD42A76A0DA330A0FC
            AABB39A962B21B9C96511BECB98E6938047828248E2046F074C351ED9D59B169
            1A81694D17E9B57970F37BD80B6D5C94DAC0E4B4A81491E223408A4290A285A4
            A54938208C107C226FFA3275EA72D7BF26744EB93C5547B982A62969715C25E7
            90925494F93880723C509C7339FA4A8A7D576A1C8AD6B48ECD1530FBCB0739B9
            F11F4CFBD6D1A11E79C754C326600C86FBCA1E29EBFBE3B5B5871216920A48C8
            23A88960E04EAAD02EC2F5F708422A5E24210822421082242108224211C1200C
            9822E63827118AF59B69BD1CD09905CCDF776CBA2777496697287B79D78E3906
            93C523F597BA919E26201EB67A4EF536F24BD46D26A4B567D3979499E7313150
            713E448DC6BE00AB961422C4B511C599C549D1591575F8C6DB9BBCE03EBD8B64
            BA85AABA77A5349F96F512EFA650A50E436A9B7C256E9033BADA3DA715E4904C
            43CD5BF4A859345ED69BA3F67CD5C334329150A9932B2893D1496C65C73DC773
            DF1ADCB92E8B92F0AABB5DBAEBD3F57A83E72B999D9853CE1F2CA89E1E5CA297
            CA23E4AF7BB0660B6BA4D17A78AE7541D73BB21EBE2B3B6A6EDB7B47EA8A1F93
            A9DFF3548A73D9064A8BFC49053C7BAA523E714307182A20F58C16B5B8EACADC
            5A96A3CCA8E498B8ED2D35BF2FA7D12F69DAB50A8EF903B46DAC349F3538AC21
            23CC9119E2CFD866EC9F4B7317ADCF274A42B0552F288F5874791570483EEC8F
            7C6A76C696D93637FD7D4343B75F7BBFD22F3E0B638296381BAB0B401C05CA31
            47AE9749AAD6E6D14FA35326E7E69CE086659953AE2BDC94824C6C26CAD91348
            EDD4A0A2D798AFCD27897EA2B2F7F5120363FA39F38CD541D366E912FEAD4BA4
            C8525838CB6C34940FB10311A1CFED4DB524B6C7A3925E279ADF9F8DCAE3DF14
            5F98E016B4687B336B757528719B127251B59E0A9E5265F1EF4AC850FB22F5A6
            EC43AB3389DE9EA9DBF21E297265C59FEA208FBE3630C5952E3066675C578842
            40FC731EE6AD4A33630A616E1F152CFE5888B7E956995674238A11C6F27CC8F0
            58AEB4695B91256BDE5B60DBA548CCDEA052DB5F83728E2C7DA4A63A273610BD
            D00FA85F14478F4ED5A75BFC02A362E2814648E120D7C4663E576F515C18548B
            63DC48FC22C8B5B4D01BFDEA33C3505DFF008AB7F8A53FED2B57B5DD8EF5A68E
            95AE529B4FAB250787A9CE0CABDC1C093189AE4B4AE8B3E7BE4EBA6DF9FA54C9
            194B734C29BDE19C65248C2870E6322371D3367531D04CBB8EB27A60EF0FBF8F
            DF16B5D3A6F2D57907242B34993AC48AC77997990BF8EE9EBE638C6543A75A49
            659BED2A56CB18CCC7783D77637F70EB5911D6534D835D71E2B50919CB678DAF
            F55F6789E66568F515D62D92E6F4C50A75D5164827BC595712CACF8A4633C4A5
            5195358762E909B4CC5734A5CF5399482A552261796964730D2D5C504F828919
            EA04443AA52AA744A83F49ACC83F25392CA287987DB285A1439820F18E95A39A
            5767E9147CB5049CE19B4E0E6F58F98BC2AAA29A39D9C9CCD0415BD0D09DA0B4
            EB682B55372D8B53DE799094CFD39E2133324E11ECB89F03C70A1DD38383C081
            92E341BA4BAB97BE8A5E7277BD8B5672527259403CD6496669ACF79A753C9493
            F773182018DD06CEDAFF00696D0FA7D2D795B4AF579A6C862A74E5AB2E494C01
            C507C5279A55D4781C81BD53548986A9CD73BB66C5759CEE523C633E1C0FAACA
            7084232D41242108224210822421082242108224210822421082242108224210
            8224211C6441114786446B2FD235B5726E9A8BBA0DA7F5652A934F742AE19A61
            5DD9A9849C896047B4841C15742B007D18CEBB796D7ACE8D5B8E69A5835341BD
            EB2C7CEBADF78D2A555905C27907543210398F68FD1CEA6DC75D79C5BCFB8A71
            C71456B5A8E54A51E249279988DACA8BBE1B7B56DFA39646B115938C3F48F9FA
            2F989C3B1CE8C3B6B504EA0D725B156AF361122D293DE66549041FDA59E3FB21
            3E27183F660D0C77536E5171D7E4C9B6A90E254E858EECDBC38A591E291CD5E5
            81D6364D6850D0D251507194A1091BB2E803000E59C74F28E17ED06DD7DA738D
            19B3DD8BAE32B87E96E7ABD676F60DA56EB2CADA68CCAEEC559A5C93544A661C
            50CA53DA3AAF3C71FDD1634E4DAE7271D9C56417165438F2F08B96EEAAEE2052
            D857795853A478741169C721D2FAE89AF8ECCA5E843E7F41E24AB36642E20D44
            99BBC979EE09391B96427293526838D4FCB29898411C149524A49F88FBE35617
            9DB53766DDB57B56741EDA9738ECB13F5825442543C88C11EF8DA73ABDC9F653
            9FD22149F88C1FDF102F6C9A2A297ACF313ADA37535491979951F1500504FF00
            5046EBEC82D49196A4D46F384ACD6FF334DDE209BFA967CB186B45CAE5F478EA
            1FF017697A1D3A65F2DC8DD2CBD457B8F0ED169DE63E3DAA109FE798DBD5C2CA
            9CA43E5B385B403A823A149CC683F4EAB4F5B7A836C5C32EB29769958939C428
            1C10A6DE4287E11BFBEE4EC96527287DAC83E4447D354C39681F17DE2173ED27
            8C43551CE368F23F55F34C9C4CFC8B136387688048F03D447AE2DBB1E67B4A73
            92AA3DE61C3F007FB7317246550CFEF34EC94E6478ED5ACD447C94AE66E29084
            232D594842104484210448421044842104484210448421044842104484210448
            421044842104484210448E323C61BC2224ED6DB785ABA2089BB1EC154B57AF72
            DEEA80505CAD3144702F11ED2C0E3D98F2DEC678D1248D8DBACE2B2296965AC9
            04508BCACDDADBB41698E815BDF2EEA05752C38F21664E9EC61C9B9C50FA2D37
            919E240DE2424646488D59ED17B746ACEBBAA62834F9B76D6B4D4B3BB4C91788
            76613C71EB0E8C17063E80C233D0E018C1B7CDFB77EA55CB3577DF35D99AB556
            70FCE3EFAB3848E4848E4948E89180228F23213D549C6A9F4D937A6A69F50434
            CB282B5AD4790091C49887A9AD2F071B9BF79ADFECCB060A201F2F39FE03ABD5
            747998A8D06DBAFDD33E9A5DB7469CA9CDAB8F652ACA9C501E270380F33C224D
            6916C593B3858AE6ABCD2A518202D3489658ED57E01D701C27CD29C9F31130AC
            4D29A45B34C4D3AD5A049D1A47867B36C24B98FA4A3ED2CF998E4F6CFB4BA582
            534763466A651B474075BB6F661C54FB8B626EB486E0A055AFB19EAFD7D097EA
            89A5D09A50071393054EE3F61B0AC1F22445FCD6C10B2D82F6A780E63884D238
            03E1FA689E12B68D31848F58DF7D7E24E07D83F7C7B4506909184C835F646B12
            5B5A695A75F968E11FB4341F121DE6B09D69D3B7068256B6EEAD87750E9485BF
            6BDC34AAE369190DAC2A55E57B92ADE47DAB11826EAB36E8B22A3F24DD7429BA
            64CE32943ED94858F149E4A1E6098DC94D5AD49984908654CABA29B572F81E11
            8F75134B28973D1DCA2DDD4762AB4C70E415278B6AE5BC9238A15E60C6453E9C
            690D8443AD88DB3C3B5CCC1C38DD80F01D6AF43570541D569B8EE2B530D3AE32
            E25E65C536E2141485A0E1492391047231B0FD89F6F89A7A6A9FA45AE55753A5
            6112B47AFBE464AB8043334AEBE0974E49380ACE77A2296BF6CED59D219D358A
            629DA85B334EEEB132477E5D47936EE3867C15C8F91E1186F9C761B16DAA6B52
            9DB5D40FD663BEEE23611B959AFB3E2AF8CC528EA3B42FD1224E46731F51063D
            1E3B5BBB7E535BD11D44A938F5C34D64AA8F3CFAF7953D2A81C5A528F12E2072
            27DA4F9A78CE611B6C523656EB35730ADA39286630C998F11BD7308422E2C548
            42104484210448423830450FBD275A6F3B78E854A5DD20F202ACDA809D7DB590
            37D8740695827A85141C75198D4DC6C2FD289AF6A7A6299A076FCD771A28AA57
            948573511F30C70F0195A879A3C0C6BD2212B5CD329B9748D1C8E58E85BCA6D2
            48EA597F66DB6AE2D40D4DA3528D467D548A22C542651DBAFB26DB6D4084819C
            0DE5EE8C75C9F38D9D59D28E21A98A82870237103C71C4FE511BF647D2798B23
            4FE5E6E7A5822B37329136F248EF36C91F3283E6124A88E854474895130A6285
            465047269BDD4E7E928FF6C7CE56BDA115B7A432D736E14F4A0B41191763ACEE
            3B7B86F52768485B1885BD27792A21BD9E071F27A387EB9FDD1DACDECD156262
            41691E285857DC71F8C5AA493C4F33C6388E66DD2FB5D8EBC4B7F586FA2C9366
            531176AF8957C2AAD6ED619EC265E6C056061DEE104F2C13D63026D396951EB3
            A5774C8D452DB829B2EB9C96794065B75BEF2483D0F349F1048EB1755C0E1797
            2F4E6CF79E58247972118676CABD516C696376BCB3B89BB89F4CB019E225DBC2
            9C3F6EE27F9D1B15975D53A416A503430367E501D66E07541BCDFDC4F62AE2A1
            146D2E6B8969D8A070E51B2BF44C54A69CB3AFEA42DCCCB315294986D3E0B5B4
            A4A8FC4213F646B5236D3E8C9D389AB3F405CBB6A2DEE3F78D49C9E652460895
            68762DE7DEA4BAA1E4A49EB1F5C510265042D7B495ED6D010ECC91777DEA5AAA
            51833299C52076A841424F80273F9443AF489ED3AE697598349ECCAA06AE7BA2
            5D4271C695F39234F5652A23EAADCE2949E60051183831283557526DED23B02B
            3A85743A5121469653EA4248DF797C90D233CD4A51091EFF0008D17EA86A2DC1
            AB37F56B50AE77B7EA1599953EB4824A5A4724369CFD14A42523C846655CA216
            EAB732B5CD1EB37DF26E5A5E833C4EEF9AB589CF13123F64FD034DE7524EA1DD
            D241544A73A0C930E8CA671F49CE48EADA481907828F0E2018C4DA3DA6751D57
            BE64AD6930E22589EDE79F48FD04BA48DE567964E42479911B45D3CB2E954A90
            94A4D2E4112D49A5B496586523BB81C879F893D73C79C719F681A493D3EA5856
            61FEF136647E866D3C09F017EDB974273DB130CAFC82B82D8B790D211509C686
            71965B238247891F8455AAD5C94A5230BEFBC4775B1CCFBFC047CD6EB0DD2257
            29C179630DA3F33E5161BEFBB32EA9F7DC2B71672493CE3955A76AC1A2B4E2CE
            B3EE32ED3B89DA789D8320146D3D3BED17F2F3747605559ABAAB0FA8F66F2584
            F40848FC4C7CCADCF5464EECC38265B3C148581C47BC452611A1FE3B68993953
            33AFEB377765770B94BFBA41ABABA82E563EBCD892BA8BA715FB764D216FF60A
            9A90DE1DE4BED8DF427CB246E93E0A31AC85052494A81041C107A46D9DB56271
            E60F25212E0FBC1FC046B1F582809B5F542E7A1A11BA896A93C5B1FA8A3BE9FB
            9423B6FB1CB55CF353673B2C2468D82FC1D770E8AAA566A80A68FA2875284AD7
            2F0D269C7CEECF4BB55C90493C02DA3D93E07990E347F98636137138A935C9D5
            13FC83DB8BF342B818D39EC2574AAD5DA8ECB7BB4DD6EA4FBB4C738F021E6949
            03FA5BB1B94B865C4CD166DBC714B6563DE9E3F947D040BA4A3706E6DCBB310B
            9CDBD0B60B483F63C0BFC8AA9254952429241046447D452EDC9BF5CA44B3C4F7
            823715EF4F0FCA2A91230CA268DB20DA015ADBD8637161D8908422EAA552EE6B
            8E9168DBD52BA2BF3ADCA53A932AECE4D3CB380DB4DA4A947EC11A30D7DD60AD
            6BA6AA56F50EB0E2C3738F765212E4F765A4D1C1A6C0E984F13E2A528F589BDE
            941D7F6E4A9923A036E4F13333E1BA8D7B70F0430159618511D54A4EF91E0947
            D68D6F444D74DACEE4C6416F7A3367F2311AA78C5D9757D55D1A656154B52EF6
            A659F4D250671D1DBBD8C86181C5C70FB939C0EA703AC6D474DACCA6D1A42468
            B4C96ECA9947650CB48039EE8E19F3EA6238EC6DA462D9B445EF51923F2C5C89
            4FAB0527BCD4A67B80786F9EF1F11BB13224A598A252C256400D24ADC5789EB1
            F3BE92DA434A6DE3083FDD6933DCE7EDEC17781DEB62AD9CD3C5AADE93978AE8
            AB7A8CAFAA32AC3CF8C70FA29EA62C98F4D4279DA8CE3936E9F68F747D54F411
            E68E41A456BBAD8AD7483A03068E1BFB73595454C29A20DDA7348423CB539C12
            328B7B86F630807C4F28848D8647863732B35A0B8DC152E6D5F2A565B934F16A
            5F8ACF9F5FDD11A36E7BF5496A8BA6F24F0014AF94E7803C703296927CB8ACE3
            C93E1125A49E95A151672E1AABC1A65A69730EB8AE012DA41249FB098D6B6A6D
            F13FA8D7D55EEF9F513EBD304B08FF0004C27BADA07B9013EF393D63B17B31B1
            3F10B67DEC8F854C30E2F3977627B02F2ADE1B746367D956BC0F1183CA115DB2
            EC9B8B506E196B66D8A7AE6A72655D0612DA7AAD6AE4948EA4C7D1934D1D346E
            9A6706B5A2F24E000DE56166BC76F5B95ABB2B12D40B7A9CF4F4FCDAF71A65A1
            927C49F00399278089E7B3E6CC348D354B15AAC34DD5AEB79BE2E6EEF35279E6
            96B3D71C0AF9F3C6045CFA0BB3F50B4B698DCA53D96E7ABF34D813F5252304F5
            2947D46C7875C64F965E99A8CA51185CA52D60BB8C3F347EF09F01E71F3EE97E
            9CC96F87414AE31D1837170E94A773787F576E5E9258755A2F779712BB929A7D
            B802DDDD9AA863D9FA0D1FDF189F57F686B2B4E12A5DD75854CD44A7799A5CA6
            16F1F0EEE4040F3511F18C25AFBB5DB14A54D5A3A5B328999F0A2D4D563DA6D9
            3F4833D16ACFD3E291D339C887B50A84F55679EA954E71E9B9B995971E79E595
            AD6A3CC927893195A35ECFEAADB85B2DA20C14B9B621D277179E3C71DC02A5AC
            6C6ED738BB7FA2CFD75EDB1A9D567D62D891A6D0A5893B9F34265D03A654BEE9
            3FCD8C8FB34ED33765FD760B16FA4CB4D3D332EE3B293AD341A595A064A1694F
            74E5392080388F3E10CA337EC734976A5AD72732807729D253332E1C721BA103
            EF588DCF49F43AC0A2B02A5D15331A58C24380E702061CECCE3BCE2AE35EE2E1
            8AD808490904270390F0845759900EDA6F4C29237D0F17507CB803F9C50A3E62
            ADA17D108DCFFD6D0E1DAAE453094B80D86E48421180AF279C7BE6664546512E
            3BFF003997012A57F846FA13E63F38F04744FB8B6651C79B514A9037B23C33C7
            EE8CBA599CCBE2FD2EC08F23D60FA6D5418C3DC0ED0A00ED65A6F2F61EA73B51
            A631D9536E2419F6900775B78AB0EA4796F7780E9BD8E9189ED7B8EA967DCB4A
            BAE8732A97A851E7599E95753CD0EB6B0B49FB408997B725BEDD434E68F72210
            0BD4CA9A5A2AF069E6D59FEB21BFB6210C7D6BECF2D692D6D1F82594DEF65EC2
            7F94DC3C2E58D2B0125A722BF411655CD277C59746BB24C0F57AD53D89D40073
            80E36158F86711DB6E3EA0DCC535D565722E96C6799467BBF74618D83EE15DC9
            B29D8932F3856EC9CB4C53D79E8189975B48FE825319650F193BCDD681C266DA
            191E78E1F87DF1D267979374336F371FF30F5017277C1A924D07EDBFC0FA2B9E
            11C0CE38C73124B0121084112108411238C8F18E89FA848D2E4DEA854A718949
            5974171D79F7021B6D2064A94A38000F131033696F497D2689EB967ECFE86AA7
            504A94CBB70BE8DE95688383EAED91F3A7C167B9D4058316E499910BDC565D1D
            0CF5CFD481B7F1D83AD4BDD5AD73D30D10A30AD6A35D32D4D4389519796CEFCC
            CC91CC34D0EF2BDFC8678911AE4D7CF495EA55FC672DFD269672CEA1BBBCD09D
            DE0BA93CD9E1BDBE3BAC123A232A1D17D6225DDF795D57F57E66E8BCEBF3B58A
            A4D9CBB3536E95AC8E8919E491D00C01D2290DB6E3CB4B4CB6A716B384A52324
            9F0022266AD73F06E016F167E8ED3D2DCF9B9EEF01D9EABB67A7E7AA936ECFD4
            E75F9C9A7D456EBEFB8A71C5A8F32A528924FBE3ADA69D98750C30D2DC71C504
            A10804A944F2000E6633CE97EC7F7F5EA897AADD4BFE0D529DC2807D1BD36E27
            C9AC8DDCF8A88F1C1EB30B4B3677B12C3ECD768DB085CE3630AA94DE1D7F38C1
            3BE47773C78240F74732B77DA3D9966486968C1A89FF006B3117F1765DD7AD8F
            5431B7B8DC142ED3BD923546F67199AAC4A26DAA62F0A53F3C93DB6EFEAB23BC
            4FED148F3893DA73B20697DACF3532FD21EB9AA2D60F693E37D907C4323B9FD2
            DE892B4FB3A55901CA8385E57D44F048FCCC575B6A5649ADD6D0DB2D8F0C011A
            2D657E93690826B67F7688FE86606EE2EBEFF1EC5832DA714675621AC7C159D4
            9B11C6594B4A4B324C24612D3281C07860701170C9DB14994215D876CB1D5D3B
            C3ECE51D53B765325894325530A1F53D9FB7F7450672ECAA4C9218299741E89E
            27ED31AC3A6D1AB0CE1F1641FE637F59E68EC56436BEB33E68EEFAABCDC72564
            DBDE716DB281E2424453266EAA44BE421D5BC7C1B4FE662C879E7A617DA3EEAD
            C578A8E4C7C4465669ED43B9B491068E389F90F35911D8EC18CAEBD5CD317ABC
            A244B492523A15AB27EE8F03B75565C394BE96FF006103F3CC52211AE54692DA
            B5279F3387561E572CE650D3B3260EDC7CD7B1CAC559D395D4663F9AE148FBA3
            E454EA4388A84CFF00A557EF8F2C2235D5F54E37991DDE7D55F10C63268EE552
            66E2ACB18099E5A80E8B015F8F18A9CA5E8FA54133B2A95A7AA9BE047C0F38B6
            A119F4BA4369D1906399DD44DE3B8DEACC94504BD2685794CC9D1EE668BB26EA
            513291CF183FCE1F9C477DA1B676A56A8D35D710C334FBA245B57AA4E6EE03DD
            434E91ED209E4AE2539C8EA0E5969E758712F32B285A4E4281E222BE89B66E49
            612535BADCFA07CD39C82FC8F846C3456D9AAA96D6D1FC1AC6E208E8C9C08DE7
            8E072DD763B637D1E04EB47E23E8B4F55BA2D52DCAB4DD0AB526E4ACF48BA597
            D9706148508C9BB326D015FD9D75364EEFA7B8FBF48992996AD53D0AE1352A54
            37B00F0ED13ED249EBC32013122B6BED0D375515DD40A048A535CA33644F3694
            E15352C9E67CD68E63C5391D0088371F4B688E9345A4B40DAC8F9B23707B7F6B
            87C8E63871057B510326618A417B4AFD085AB7450EF4B769D755B5506E769954
            9744D4ACC20F071B50C83E47CBA18AB46BA3D183B42CD29F9CD9FAE69E0B6B75
            750B78B87BC9C654FCB82798C7CE2474C39D396C45E70B43B5CF747B5EEF18E8
            914C248F5D72BB4289D4152E81DD9C46C5DD08E01CF18B26FABA6BFF0029CB58
            562A59FE10D45854C3B36FA7798A54A056E9995A7E9A8AB296DBE1BCA0724252
            A317960AACDD37D59F6532C3D75DC7214C134BECA590FBC03930E633B8D23DA7
            15FAA904F94513FBB159B9FF009BDC7B98CEFF00F072A1BBFEC62D4BF6AFA5DB
            2E58D53D62BBA52A3537E592CCB542B2B409BA9CC071C4A4277D44611BC41ECD
            1BA81D122312FF00F29CE83A501D72D1D456DAC64B86DF3BB8F1F6E3CBD7A05E
            A505AD7DD9D7B36FB96A5C72153328AECE65B61E05D975FD475BF6DB57EAA803
            15E8C2F63DDFA0FB54D11BBFB4EABE262A34F065854E4732756A628F1EC97BC3
            7C249E3B8B0A6978CE1422EDB1AEBAE35587B4EAFC7D972E390971352F3CCB3D
            8B35893DEDCF586D19210E24EE875B04EE294823BAB44178AFB84211EA242108
            224210822421082242108224603DADF6A5B7B66FB254FB2B6276ECAAA148A3D3
            89CF7B917DD039369FEB1C01D48BAB689DA06CFD9DEC198BC2E6783D36E85334
            BA7215F3B3B338E081E091C0A95C80F3C03A58D54D51BC3592F7A85FB7C54953
            7519F5F01C9B97687B0D369E494247003DE4E492630EAAA7911AADCD6C161D8E
            6BDFCACA3E18F13BBD551AE8B9EBF7A5C33F755D3557EA555A9BEA999A9978E5
            4E2D4724F0E0078018006000008B9347F4A6BBAB977316FD2DB53728D90E4FCE
            63BB2CCF53E6A3C923A93E009143B26CBB83502E494B5ADA9354C4E4DAB03A25
            B40F696B3D1207127F3C46CAB43F4628FA716EB16B505B0B79787AA33C53DE7D
            DEAA3E5D129E83E2639569BE977E0308A4A3E755CB8306775F86B1F96F3C015D
            19A191B6F38342BA34CB4EA8D6DD1A4ADAA148895A4531B0D8039B87A927AA94
            7249F38C8B56A8B147912E0037B1B8D20753FBA3B10892A3486061B6594E49EA
            7F798B1AAD5376AB365F5E420706D3F54471AACA96E8AD0905DAD552E249C4DE
            732780D9BCA8C635D69CFACEC18D5E479E7261D5BEF28A96B254A27A98F88423
            9639C5E4B9C6F254F8000B82F04F2B15290039EF2FFD58869B75B684EA1501C1
            8DE5D1FBDF07971319F576B5F976C7265B52D5F1047EE8857B6FD41335AA9212
            40E4C9D25B491E1BCB5ABF38EA7ECB6371D2282ED91BC9EDBFD425460C6851FA
            414513D2CA4F30F208FB447E832D952976DD296BF69524C139F1DC11F9FCB7A5
            173F5FA648B692A54C4E32D240E64A9607E71FA0AA730242952B2A787ABB086C
            FF0035207E51F59D9FFA8AD034B4FE50EBF92B66CB7376AB3CC0E4A1BDF62BFB
            62F28B22CA69F5D4DE9BEC95D9290A0578E1BC4838CC5EF16AC324D18BF79F35
            AD5A2009CDDB8792422CBD4DD64D33D1DA47CB5A8D78D3A8AC2C1EC5B79D05E7
            C8E61A68656E1E233BA0E3AE22166AD7A55E9B28B729BA2F62AA7960E3E53AE2
            8B6D7F325DB3BCAE1D54B4E3C0C49C93C71748A5259B555BF92C246FC877AD83
            1388E3784695EF3DBAB6A0BD14EA5FD4E9CA430E8292CD1DB449848FD55A0768
            3DFBD1896BDA8FA857514AAE8BF2E2AC141CA4CFD51F98DD3E5BEA388C475A0C
            19053B1689CEE17C9201D579F45FA02DF100A06340142D4DD48B59EF58B67506
            E4A4BA4637E46AAFB048F0CA142336E9E7A41F697B0DC42672ED6AE7954E32C5
            6D8EDC9007F85494B9F1DE8F5B5EC3D2172F26D14A860BE2787787AADCA4222E
            6CF7B7FE92EB4BF256DD7946D1BA6688691253AF054B4C3A792597F0012A3C02
            5412A2780C9C665124E40398CC63DB20D669BD6B9514D3523F9399B715CC2108
            AD5848421044842104484210448421044842104484210448EB79E6D86D4EBAB4
            A108495294A3809039927C23A2AD55A750E9D3357ABCEB1272526D29E98987D6
            10DB4DA4654A528F000011AB2DB376EFA96AB3B3BA67A4F3AF4959C32C4ECF80
            50F55B8F103AA18FD5E6AEBC384599A66C2DBCA90B3ACD9AD293523CB69D83EF
            72C87B647A42141550D2DD05A9E0E0CBD4AE56483E4B6E50FBB292EFBF73A2A3
            5E2F3CF4C3CB9898756EBAE28AD6B5A8952944E4924F324F58F8E1198741F676
            AFEAF4F22AB3FDAD3AD961CC3F384614F91CDB673CCF8AB90F33C2355B66DAA6
            B329DD5B5EF0D637EEE03693DEBA4D9F6745411F2508EB3B4F5AB474C349AF0D
            59ADA6916CC97CD2143D6A75DC8625927AA958E7E09192627D6896CEB6AE994A
            A5AA1C88A8565C4E266A8FA46FF1E613D1B4790E27A9317FE9C698D1ADAA2CB5
            02D9A6229B4995E1DD1DE715D5449E2A51EAA3FD9193A5A524E992DD9B284B4D
            A064A89E7E64C70AB4ED9B4B4E1C6F260A1DD939E06D3C3C071CD57555ACA5E6
            3317792A7D26DA93A780EBC03EFE3DA50E09F708F64FD5A46989CCD3C02B1C10
            38A8FC228558BB78997A57B8BC47E03F38B61C71C7565C756A5AD47254A3924C
            6B15DA4F436247EE764301236ECF571FBBD63C567CD56795A93770DBF45704ED
            E536EE5324CA591D14AEF2BF74521EAB54DF24BB3CF1CF3EF903EC11E48468B5
            96E5A15CED69A53D40DC3B860A5E2A48611CC685EA6AA75264E5A9E793FCF388
            ACC85DAE1C3155692EB6AE0A5848CE3CC72316E423DA2B6EBA81FAD1486EDC71
            07AC15E4B490CC2E737D57AAF5B3E8D59A4CC49CD4AB33F45A9B6A69D6963793
            83CC71FB8F30446B375DF47A7F47EF2729795BF489DCBF4D9923DA6FAA15FAE9
            3C0F8F03D6366F4CA97A9EF4B4C24B928FF75D6CF9FD21E6231BEBFE9249EA65
            953B6E290854F32933749993C375D00EEF1F050EE91E7E51BFE8769632C2AF15
            0CE6D3CA40919B18E393C70F95E3605431AF1F0DF89191DE3D56B6EDAB96B967
            5C14FBAADAA8BD2154A54C226A5265A38536E20E411D0F2E20F02320F08DE0EC
            DDADD48D7CD27A45F94F7194CE2D1EAD559541E32B388C071047300F05273CD2
            A498D18CE49CD53E6DFA7CFCBB8C4CCB38A65E69C4E14DAD270A490791041112
            ABD1D9AF29D2AD604D915C9A2DD02F628925A94AC2189E1FA070F9124B67F6C1
            E423EABA2A80D70C79A56BDA41677BE53F2AC1CF663D6368F9ADB98580BDC3CC
            8C88FB8F3CD257D976AC8CADBEF2478F97D91D8C3C97DB4BAD9CA56320C4C877
            3B54AE757617AEC8421152F1210841122D0D59D46A369369CD7F50EBAB4895A2
            49AE63709C175CE4DB63CD4B2948F7C5DD1AD1F4A26BAA6B17053342A8150DE9
            6A39454AB696D5C0CCA93F32D2B1CF750ADF23C569EA38599E5E4585CB3ECCA2
            35F52D846599EAFBC1425BE6F3AEEA25E158BE2E69A33153ADCE393932B3C829
            673BA91D12918481D00022F5D9C74BD7AA1A93272736D9349A5913D505638290
            92375BF7A9581EEDE8C5A78708D8A6CA3A4A6C5B02484C4B94D6AE2299C9C2A4
            F790923E6DBF7250727CD4A8E53A7FA40EB0ECA7080FC798EA337DE733D83C48
            5D5E36B582EC9A3C829076652909067D4D80940ECD900701E27F2FB63AAEFA97
            6F309A7B4AEE33C57E6A3FBA2E09B798A152496D200651B8D8F1574FBF8C63F7
            1C5BAE29D71454A592A513D4C702D2091B61D991D9111E7BB179FBDE7C02C2A3
            69ACA8754BB21805F3084786B53665241C524E16E7713EF31A0C51999E18332A
            6DAD2E21A17869DFF28561F9E3C50CF751E1E1FBE20DED7B7CB776EAC4C5264E
            603B276EB42412527BA5EF69DFB14774FEC44CFBAEE493D38D38AB5D93CB4A04
            8CA2DF19FA6EA861B47BCA8A523CCC6B1E7A7662A53D31519B70B8FCD3AB79D5
            13C54B51249FB4C774F64D640A9AF9AD570E6C43936759CCF60FFC95156FBDDA
            A325EFB4ADAA9DE574D1ED1A2B0A7A7EB33CC484B207D271D58427EF3CE37E56
            35A7216259944B3A9684A6568B20C48B58180436809CFC719F8C6AE7D193A5A6
            F2D6F9ABF27257B490B2E4CBC95A9394FADBE14DB43DE121D50FD98D82ED4BAE
            94DD00D21AB5E2FBE8F959F4992A2CB9E25F9D5A4EE70FAA900AD47C13E2408F
            A4A89A238CC8E5CEF4926755D5B28E2C48F33F45073D269B423B75DE32FA1D6D
            D401A4DB8B13158EC95C1F9F23BADA8F83492787D659CF148C41C482A5042524
            927000EA63D152A94F566A53757AA4D39333B3CFAE6661F715BCB75D5A8A94A5
            13CC924927CE3346C9DA4C8D42BF457AAF2C5CA2DBAA44C3A08EEBD31CDA6CF8
            8C8DE23C063AC6B96F5B30D93492DA35479AC17F5EE0389382DBACFA36D1C0D8
            19B3C4ED2A506CABA36E69ED932EA9E9748AFDC3B93337C38B28232DB59FD549
            C9FD627C225038E485B34653CF2F7189546F28F551FDE4C52ED0A5F64D1A93A8
            EF39DD6B23927A98A1DE93FF002DD43E4A49FE2526AF9DC1FD23BE1EE4FE263E
            7586B9F4D04DA4568E334C6F0370FD2070BBC00544A3DFAA453B7A0DCFEFC150
            CDDA8AF4FAD6FA54D2D670DA49C8C7403C23D716B506EDB06EBAB54ADFB76AB2
            5373D44584CDB6C0C1655923DAC60F104702788C45D31CD2D50FF782E95AE6BD
            D890ECF1C41C77837A9BBA3680231704842111A8BC8F1DCA94BA87D36D693F0C
            18817B64D1452B5B66E700C0ABC84ACE7BC84964FF00B189E939DD9B93578AD4
            3FAA7F74434DBBA5022FAB6E780E2ED254D13E3B8F28FF00DB8EABECA2A0C3A4
            31B07EB8DE3B8DFF00254CE39A0AC25A455E55ADAAB675C817B82995E909A51F
            D543E82A1EEC031BF298487255D41E214850FB447E7852A521495A4905241047
            3063F42B439D4D5A854FA902089B9569FCFED201FCE3EB2A0E735CD5CFF4B1B7
            3E278E3F2548B19E2649F963FC93B9FB47F645CF168598ADCA85418CF5CE3DCA
            222EF858CED6A360DD78EE2B5AAF6DD50EE38F8245AFA9BA8344D2DB0EB77FDC
            4E6EC85124DC99712080A7140775B4E7E9295848F3317446B8FD293AEAFBB354
            AD04A14E00CB61156AE841E2A5FF00FBBB27C80CB847525B3D233E797926172A
            ACDA235F52D8465B7AB6A833A917ED77542FAAD5FF00723BBF50ADCDAE69C009
            296C13DD6D39FA294E123C845C7A05A60FEAA6A2C8D15C614AA5CA1F5CA9B9D1
            2C24FB3EF52B091EF27A46388D85EC97A4AE58D60CACD4E318AD5CA5137300A7
            8B4D11F34DFC12778F9A88E91CAF4F7489D60D94E7427E34A751836DE733D83C
            6E5D5E26358001834790521ACAA334DEECDA594B6CCBA434C2123091818E03C0
            0C08EFBC2A8094D2D95F2C2DDC78F41F9FD915B7172D41A5777D8611848FACAF
            ED31603EF3930F2DF75595AD4544F9C702B6E5160594CB2E23F124C5E7AF3EF3
            87505854A0D6D49A8774464BAE108473A536916F4E28D66AC9936D47B164F788
            FBCFE5150ADD43D4E54A1070EBBDD4F90EA62933956A55876A4FDD7703DD84B4
            9B0A997D5F48240E0903A927000EA48112D430BDADD760BDEE3AAD1B49382BEC
            F86C321EC58376D1D4E4DBF6BCAE9AD226B726EB403D3A1078A25127824F86FA
            863CC248E4621445C3A817A54B50EF1AA5DF5551EDAA0F15A504E434D8E0840F
            24A401F08E9B32CEAFDFD714A5AF6D492A66766D5848FA2848F696A3D1207126
            3EB2D14B121D12B15B0CC40201748E396B1C4E3B80C3A828D7BB5DD7AEDB16C5
            B93516E296B66D89133134FA86F28F06D947D2716AE891FD8327846C6743742E
            85A5F43451A8AD25FA83E02EA35270614E1FFB281D13F1E278C71A13A1745D2E
            A1A68B476DB98A9CCA52BA9D4949C17543CF984272709F3CF331916BD5FA5D0E
            9730844DB72B4E956CBB3734E2824282471513D12238DE98E98BB495E638896D
            1B4DC00C1D3387FC7CB338DC0784907519D2F25F759AED36894D7DA6269B9792
            6105C9A9C754101400C92547924440EDA2B6A39EBCDD99B334FE6DD94A0A145B
            989D428A5C9EC7303AA5BF2E6AEBC38452768DDA467F5326DEB52D57DC96B5D9
            5E14A1DD5CFA81F6D5D4233C427E27CB0346EBA17A0663732D6B69A3941D08EE
            E6C6365E3F779666F3978008C6AB7B4EF4E515E5D8D75336726FF99A43D2F417
            66C48CBCE3C371332FE09286B3C57BA06544701C3272408953B1A6C2754D5F72
            5352354E5A629B65A4876564D49536FD5F07860F02867C57CD5C93C0EF0B636F
            FD4AA5DC7AB2C69659AC4B495A7A712E69125252880861B99E1EB05294F0C829
            437FF567C4C764E44B63E51FD8A305A2D9AAFDD60C6EC5C760E1D7E4A2FC4CFD
            862CBF51B6EB77CCCB3F3B547D3252CA238869AE2BC7BD6A1FD0110EA974D9CA
            CD4A56914F64BB353AF21865039A96A2001F698DABE8D5832566DBD42B3E4921
            4CD22593DAAF1FA470715ACFED2C93F18E4DED4AD122822B1E13F12A1C07F941
            049EFBBB2F529AC236991D90590AA2DFC9D6A7AB1185142504799233F9C59917
            5DEB349086249278925C50F2E43F38B52383E9848CF7F6D347D189AD6FCFE6AD
            598D3C8991D9B8929084235352291E2AD2C374C7CF8809FB4811ED8A55C2B259
            62541E2F3A062326919AF3B471F255C42F7858976BD2D8D079FED3DA33525BBE
            FED53F96635FD138B6E2ACA2474C6934342F0E546AC85119E6DB4DACABFACA6E
            20EC7D3DEC921747A3DAE72748E23AB01E6161CC6F72DBE7A3503BFF0082D533
            B4CEE9ABD4373F67B5FDF98CF15A74B57849AC7F8B1F6923F38C61B06508DBFB
            295892EE2375C9B979A9F57EB76D34EAD27FA0A4C645AE39DA5DCD247D07594F
            DE3F7C755B55DA94916FD66AE626E92D09C8CB9DE6AFB07238C731C27947313E
            A0D2108411231D6B56BC69CE82DACBBA2FFACA65D2A4AFD4E49AEFCCCEB807E8
            DA47539201270919C920718C73B576D8F66ECE34972912659ACDED36CEF49528
            2BB8C039DD7A608E2947509E0A563860711A8DD4CD50BDF57AED99BD2FFADBD5
            3A9CC77429670865B0494B6DA79210327091E24F324C61D45588B9ADC4AD82C8
            B0A4AFBA5979ACF13D5EAB2B6D2DB64EA5ED133EE53DE98728369B4B3EAD4695
            74EEB83A2E6143F4AAF23DD1D073270079477C8C8CED4E719A7D3A55E9A9A985
            86DA659415ADC59E4001C498973A23B1BB0CA19B8F569AED9F5614CD150ACA13
            FE59493DE3FAA380EA4F21A3E91E955068EC3EF1683F9C7268C5CEEA1F3380DE
            BA0D352C74EC1142DB80582B49F402FDD5A996DDA5497A8D237B0ED4E69252D0
            039840E6E2BA6070CF3239C4DDD1DD9A2C9D394A1746A4FCAD59E1DA54E6D014
            B49FD4CF0687BB89EA4F08CCB6ED90D312ACB2B976E4A4D8404332CCA0202523
            900070481E1177B4CCA53E5F71B4B6CB481927901E64C71EB42D2B6F4C2F356E
            34D4BFB01E7387F11F5C386D562A2D08E0E645CE7782A2D32D19597DD7A7D41F
            58FA23D81FBE2B4EBF2B20CEF3AB6D96D3CB901F64502A977B6DE59A62438AE5
            DA287747B8758B626A726675DEDA69E538AF33CBDDE11ADD4690D93A3EC34F65
            C61CEDFB3B5D99ECEF561945535A75EA0DC3EF66C573542F242496A9CCEFE387
            68BE03E039C5B939519E9F5EFCD4CAD7E59E03DC39479A11A35A56F57DA87E3B
            CEAFED180EEDBDB7A96828E1A71CC18EFDA908409038938887CD652423C1335B
            A7CB6417BB450E184718A63F734C38776525D291D0AB893F08CC8A82A26C436E
            1C70575B03DF90571475B9332ECFE95E4231E2AC45BBD95C33FED975095789DC
            1F6738EC66D7797C6626929F24827F745FF72863FCD947662ABE458DE9B95517
            5BA637CE6927F64131D0BB969C924252F2BCC247E663A8D0A952C9CCCCC1E1CC
            ADC09116FCE5FBA37487572F51BF2DA61E6CE16DBB56642D27C0A77F317E0A38
            2737431BDFD42FF25E5F037795717F09E4BFC03FF60FDF1F49B9A409C16DF4F9
            948FDF1623FAE5B3FCB28A1CBF28AAC73DC5A9C1F6A4111DF25AC7A0B523862F
            FB791FE5A6C33FEB9119A6C49C0BCD1CC06FD577A2F35E0DC7BD5FAD5669AEFB
            334907C1408FC63DADBA93871A701C1C8524C5B34B98B22E663D66DEAF53EA0D
            138ED246750F273E1949223D26853928A2ED3A7543F54F0CFE462324A5818ED5
            D62C76E70B935627F44DDD6AEBA829BAACA99A71A4A9C03B39949190B0780511
            E7C8C6B5B692D2E4E976A3CD4A53D928A455419EA7F8212A3DF6C7EC2B80F2DD
            8D87D2EA8EA1DF559E4764FEE9490793893CF118876B5D3C66F4D2C9BAA4B4BA
            5CA85B84D425DC03BDD901F3C9F7148DE3E681E11BE6816913EC6B719CB9E64D
            731FB893D17F7E67893B561BA1318D4D832504ECABB6B1615DD47BD28132B97A
            8D1275A9D975A158EF2140E0F8838208E44120F38DF169ADF347D51D3EA15F94
            5710E48D7641B9B40073BA543BE83E6956F248E8418D01C6CC3D157AAA6AB68D
            C7A41519BDE7686F7CAB4E6D4AE2259E561D091E097304F9BBE71F59D0C9AAFD
            43915A8693D1F2B4E2A5B9B3C8FD54E7A7BDB81D925AB2B963BA3278941F64FD
            9C3E116668F49267E46B1A8534A5BB3F76D49E9A2B59CF6528CA8B12ACA3EAA0
            34DA5781C37DD755CD462ECAA84CACECB4F67750EE659D3E4AF649F71FC62DDD
            1458FEE6746963C1C910FC8BA3C1D61F71A58F82906242176719CDBE5B3EF82D
            15E3270DAB097A4C3FBD02EDFF00D669DFEF4DC48CB51B43B6851DB710952554
            D970411904764988E7E930FEF40BB7FF0059A77FBD371E6DB02EFD7FD36D9EE8
            9A8FA1B5C6E593449264D765CC822657EA6B6903D611BC091D91E2AC7D151278
            262EDF7154E6159BF2552B49BD26541A2E9A4BB32121A836ACD3F73D3651212C
            071B6DD5B7305B1DD428A986F8E064A97D567327759948A1D1699A8491BAE5A5
            53979D796071F52716199B1EE0CB8B5E3912DA7C230E6C61A0546A14B39B48D7
            B52DFD49BD350A9ED3CEDC0FB7B8866594107D5DA49528A7050949E58ECC2425
            21388CC3B4336A9DD1BB9E82C8CCCDC12A9A14AA47354C4EB89966C0FE73A0FC
            23D427159107211CC709F644731EAA521084112108411210841122C9D60D5CB3
            B44EC4A8DFD7ACE9664A45186D9460BB34F107719681E6B51E5D071270013159
            BDAF5B6F4F2D6A95E57754DB90A452582FCD4C2CF04A79000755124000712481
            D634C3B53ED3572ED277D2AAD325F92B6E9AA5B545A5A9790CB44FE95C038175
            6002A3C71C120903271AA6A040DE254C591653ED2971C18333F21C55BDAFDAF1
            78ED077FCD5EB754C2D0C025AA6D3D2B2599197CF06D03C7AA95CC9F80161D12
            8955B8EAD2B43A1C8B9393D3AE069861B1DE5A8FDC3DE7808F34A4ACCCF4D352
            524C2DF98985A5B69B40CA96B51C0007524C4FDD98F6766F4DA9AD576BB28DCC
            5D953461581BC249B3C43483F5B18DE50F70E03279CE97E95C3A3349CB3F9F33
            F06336B8FA0DBDC312BA5C30B22606305CD0AE1D9DF406474B288DCA25A666EE
            3A880AA84EA78848FF00048279213E3CC9E27A0124A9B4F96A44986918181BCE
            2CF53E263AA89466A932F82029F5805C5FE43CA2837357CCCA954F9270F64938
            7143E99F01E51C49F33AC86496DDB0ED7AA9366EDCD1B80DBB86038C74B23ED1
            979187060DBF3F45E5B86B8AA9BDD8B0A2259B3DD1F5CF89FCA28F08472CAFAE
            9AD19DD5139BDC7EEE1C14E430B606063320902703308A7D7273D5249412AC2D
            DEE27F38B10C665786376ABEC697B8342F351C99BA84E4F73493B893E5FF0000
            46BCB68EB9DBBAF59AE59F97702D8969AF5068839043203648F22A4A8FC6278D
            ED7231A71A6358BA661610B92935BA9CF579584B69F8A94911AC77DE7261E726
            1E59538EA8AD6A3C4924E498EF5EC8ACDE56AEAAD3BB9AD0236F813E43BD5AAB
            7873AE0B29ECAD65BD7FED13605B6D345C42AB4C4E4C0FF112E7B777FA8D2A37
            9AA425682858C823047946AEFD15DA7CBACEA95C5A8B312DBD2F6ED3449B2E11
            C04C4C9E9E7D9A17F0579C4AFDA776E2D38D01626ADEA4B8DDC97A253BA8A64B
            B83B295511ED4CB83D8C73DC1959C8E001DE1F46526AC5097BF22B9CDBE25AFA
            F14F00BCB4789C7D1677BB2F1B3B4E2DE7EE1BBABB2144A4C9A72B7E65C0DA07
            90FAC4F40324F411AF8DA0FD27D56A989BB6340699F27CB2B2D1B827D9CCC293
            F59864F7519E8A70138FA293CA216B26BC6A6EBBDC4AB8750AE27A6C20912B22
            D928949349FA2D359C27381957B470324E231F718B1356177363C0294B3B46E2
            82E92AB9CEDDB07AAAA5CB755C97955DEAFDD95D9EABD466092E4CCE3EA75C57
            1CF351E038F2E514BF8465FD2BD98351B537B0A8BD2DF21511E015EBF3883BCB
            41EAD35C14BC8E20F049F18979A61B29E9AD98E36FCA500D7EA8DE3F8DD4501D
            083E296CF7107C0E323C639BDBDED0AC9B16434EC2669BF633137F1390F13C16
            D0D606B7700A08DABA4DA937B291FC18B32A73ADB8400F064A1919E44B8BC200
            F326326D2F62CD669F960FCE0A1D3567F91999E2A58F7F6495A7EF8D8C48590E
            EE244D3ADB0903836D27240FC07DF1546ECFA521202CBCB3E3BF88D365D33D2D
            AFE75253C70B7F8892EF3FF8858CFAEA58CDD7DFD4B5A159D8C35A2992FEB124
            CD1AAAACF16A527B757EFF009D4A13F7C620B96CEBAACD9BF50BA6DE9EA5BE73
            84CCB251BDEE27811E62371AED9D4B5A48696F367C77B31655F7A654AAFD2262
            91735225AAF4B7C614971BCEEF9F8A143A281C8F1843A79A45641D7B5A9DB2C5
            B5D1DE1C06FB89F90EB5545574F39D569B8F15A904A948505A090A49C820E083
            13EB622DBC27A933B25A47ADF5B766A42656997A3D76695954AA8F04B0FACF15
            364F04ACE4A4900F778A63A6D0FB384FE934C7F08ADE5B93B6BCC2C242D7C5D9
            3709E0873C52786EABAF238EB83C730418EBD61DB94D6B5336BA81FACC77D904
            6C215AAFA08ABA3314C3A8ED1D4BF44895A540149C83C8C7D4428F4746D44F6A
            55B0AD1DBD67D4EDC76D4B2554E9879795CF4827BB827995B5DD073C4A4A4F1C
            2A26AEF0C6636F8E46CAD0F0B975652494531864CC78F15F508422E2C6484210
            448421044842104484210448A45D976DB963DBF3B74DD95996A5D2A9ED17A626
            A617BA84247E27C00E24F011E3D40D40B4B4BED49FBD6F6AC334DA4D391BEF3C
            E1E64F00848E6A513C0247124C69F36AFDAEAEFDA4AE154A30A98A4D994F7D4A
            A6527780539D03D31BBC14E11D32528C9033C49C79EA1B00E2A5ACAB265B4A4C
            3060CCFC871570ED7FB6B5C9B40D49DB4ED25CCD1EC59470844BEF94BB52503C
            1D7F1C93D52DF21CCE4F28BD9C43C844ACD9CB6555D44CB5F7A9F20512A0A5D9
            1A43C8E2F750B7D279279610471EBC381D2748F4928EC0A635B5EEEA1B5C7701
            F606D5D2692923A58C4308B80FBC55B7B3B6CBF3D7EB92D78DF52EF49DBA8587
            18963DD767F1C7DE968F22799E38C738D805A3654A4B494B30D49B7274E96406
            E5E59A46E277072000E423DF6E5AA86D0DCCCEB0942100764C018000E591F945
            7AA95695A4B1BEF10544771B1CD47F7470CAB9AAB4925FC62DF3A90B71647B00
            DE7793DE7AB058F535A6FE429B1276FA2EC999A93A5CAF68EA92D3481848039F
            901165566BD3555594025B971C903AF998F3546A735547CBF32BFD948E491E51
            E48D1B4874AA5B4AFA6A5E6C23B09EBE1C3BD64D159CD839F262EF248423A66E
            765E49BED2617BA3A0EA7DD1A8358E79D568BCA930093705DD1E39CAB48C9821
            C77797F513C4C51262AD51AAACCBC936A420F44F323CCF48F4CADB6DA13DACFB
            DCB894A4E00F798936D0C7000EA975C770CD64722D66329EC5F0F5D0E93BB2D2
            83C8ACE7EE11F02AD5D778B52FC3F55927F18B26E8DA3F446C35B928E5C4CCF4
            CB594A99A637EB2A2474DF1DDCFBD518BEB3B79D0D99908B7B4EE7E6E5F1FA49
            C9F44B2F3FB084383FAD1B4D0689DAF68343A8E81C5BBDDCDBFF00D44782A0D4
            42DC1AD5224566B2C9CBF22081CF28503156A75C52F536853DE429A7DBCA99CF
            104754E7EFFB6230D176F2A03F32517169E5424D823F49273C899567F65696C7
            F5A32F58FAE9A45A9530D4B50EE161AA8A882DCACE27D5E60ABC13BDC147C924
            C795FA2F6BD92C73EB689CD6DD896F385DC754918678AA1D2C528BAEB8A8D1B6
            86991B6EF297BFE9CC6242E1CA66774706E6D03893FB69E3EF4AA23B4B4CCC49
            4CB53928F29A7D85A5C6DC41C292A072083E2088D8B6D4347A655F44AE35548A
            10645944E4BAD5F45E4AC6E81EFC94FC635C91DD3D97DB52DAD61359362E84EA
            5FBC000B7B8103B161CADB8ADE66CB7ABC9D6FD10B6EFA7404D41C97F52A9A07
            D19B64EE387C82880B03C162323C8BE25EA1334D7380FD3B5E695731F039FB62
            16FA286A33531A4D77D35C0B2CCA5792A689F672B613BC07F441F88897D71CCF
            C9F5BA6CF03C0EF36B1E29C8CFE31D626A8E4A06543B6117F51371F5EC5CAEAE
            91B156CB4CCCB1BBCC7A2B9E11C24E464473124A292108E09C411593ACFA9F44
            D1BD34AFEA3579C48629128A71A6C9E2FCC1EEB4D27CD6B294F9673C846896EC
            B9AAD79DCF55BB6BD32A98A8D626DD9C99709CEF38B5151F871C0F289BFE943D
            7615AB9699A17419826568BBB52ACAD2AE0B9A58C34C91FA883BC7CDC1F56205
            F3E0221EB65D77EA0C82E83A3541EEF4FCBB8739FE5B3BF35977661D301A95A9
            52AA9F94EDA8F44DD9E9E0A4E50BC1F9B68F8EF2872EA12A8D9F59B4DDC42EA4
            E231BDDC6B874EA7F28C07B2D693BD61E9ED3E9D352C19AC56D427A7F793DE6C
            A87750AFD946323A12A8925509A66874925BE1D9A436D0F1574FDF1F37DAB6AB
            3482DD9AD390FF0076A505ACDC48E93BEFF854CD7C85AC14ECE93BC95B976D4B
            D667049B6BCB72FED63915FF00672FB62831CA9456A2B51C951C93E26388E376
            9D7BED3AB7D5499B8F70D83B0293A78441188C6C48A14FFF00CA5596A4B9B4C7
            158FBCFE422B137309959672615F4139F8C5228C5993919AADD41E4B68DD538E
            3AB3808427254A27A0E04FC22AA3698D8E986790EB2B323E634C8A366DCB7F21
            890A3E9C494C7CE4C2BE529D424F26D394B40FBD5BC7F9A221F728BB755AF677
            51350AB576AD6A2DCE4C912E15F4584F75B1E5DD488B9F660D275EB4EB7DB363
            392EA7641D9913752C0E09936BBEEE7C32004FBD423EBFD0CB0BF02B1E0A1BB9
            F75EEFE67627BB2EA0A2AA266C4D74AEC80BFB96D0F608D27FEE59B3BD1573B2
            9D8552E726BB3A549C2F0EA476293D783411C3A127C4C40DF4846BD9D5DD6576
            D6A2CCEFDBB6515D3A5CA5594CC4DE7E7DEF0C6F0081E48CFD2C46C376C1D6B6
            F40B42EAB5EA5ADA6AB53E9149A23780025F7011BE0783680A5E318CA40E4634
            9EEBAEBEEADF79C538E38A2A5AD472544F1249EA6377AC788D8216AD4747E9DD
            575125A336D26EF9F764BBA9D4E9DABD425A954D9672626E71D4B0C34D8CA96E
            28E12079926367DA0FA512DA7F6752ECC96437DBA53EB1517D23F48FAB056ACF
            5E891E40444FD8B34BCD7AE999D47AA323D4A87F3326143F4934A1C543C909FB
            D43C0C6C46D6A6A64A9FEB4E801D981BE73D13D3F7C702D3BAF3A416C4760C47
            E0C3CF9789D8DEC1E6772DAAA66F7684BC66700BEAE3AA268549DD96294BEEE1
            8964FEB639FB80E3F088C9B4AEAB7F728D3D5B14A9909AED682E56489395A323
            E71FF7A41E07EB284668AED6D9AB54662A6B74224A4D2A6D9528E12129F6DCF2
            C91F608D676BDEA62F54B51EA15D61E52E992C7D4E9A93C07608270AC74DE24A
            BE3E510D62D9C34C348446E17D2D3627739DB07691DC0EF555241EEB05CEE93B
            12B206C4B547D9D5F9D955B8A509FA43E17939DE5A5C6D4147CF82BED89F2E48
            0F921AA8B63F95534E0FC0C6BE362F415EB534A1F429734A3FD51F9C6C65846F
            5A0F12393D91F688C6F691451546914CDBBFEC0776B49BBC05CAE3E431B5A47E
            E03BD5BF084238BACD5E2A8F07E48FF8FC7F54C447DBD1B1F2D5A0E8E66566D2
            7FA6DC4B7A97E9E447F8FF00C8C44BDBD0FF00CA7680FF001137FEB371D27D99
            E1A494976E7FFE2E5E4DF963EF6A8A2637FDA5AF999D33B4A64F3768720BFB65
            D063402637F3A440A74A2CC4A87116FD381FFD99B8FAFACFCDCB43D2DE845D67
            E4BA2D556EDCB3A8CF02973EE588BD22C7B715FF00EB5CC79F6BF8C5EE4E22D5
            866FA670FE2779AD62D1FCD078056F6A1DE948D3AB22B77CD79D4B7214491767
            5E24E3782139091E6A3803CC88D0E6A15EF5BD4ABE2B77E5C532A7AA15C9D727
            1E24E42778F7509F04A538481D02408D85FA54358D54BB6A83A2B499DDD7AB4A
            156AAA10AE2655B510CA15E4A752A57BDA11AD38AABA5D676A0D8B6ED18A2E4A
            0352ECDD9750F52B28ECE5A67FDD3B532464271B26954D227E7CE3829B411BAD
            FF003D584FBB31B46B2E9884255502D80948EC99007003AE3F0FB62356C7DA60
            2D3D3B96ABBF2D8AB5D2A44D38A238A58FE451EEC12BFE7F90896132EB342A47
            740019404207D657FDFC63E72B6ED365BFA432D63CFF0077A405ADDC5C3A47BF
            C9AA7ABE42C8C42CE93D5BD77548BF329A7B4AEE31C578EAAFEC8B7A3E96B5B8
            B538E28A94B25449EA4C7CC719B56D07DA956FA97ED38701B0291A78453C6231
            B12385AD2DA0AD470948C93E02398A45C532A4B2DC9B4495CC2B181CC8FED318
            B4F099E411EF592C6EBB835792510BADD51536EFE8193C07E03F388B3B686AF1
            9FA8B5A53447C7ABC929331555A0FB6F63286BDC90778F991E112175635029FA
            39A6F395F756833C53D848B47897E6960EE8C780C151F2498D73CACA5C57CDCA
            25A55A99AA566B1344E0779C79E59C924FBC9249E03898ED5ECCF47D95D54EB7
            2A45D0C3832FCB580C5DFE51B779E0A8AA9438EAB725F36CDB55BBBEB9296EDB
            D20E4E4FCEB81B69B40CFBC9F0007124F211B16D9F740E99A57454C84A844E57
            679215519F29C79EE27C1B4FDE789E8053B673D9EE4B4B692871E6513974549B
            4FAE4C0E296473EC9B3D123A9EA47860466FA94ECAD1A51CA6C93E9CEE933530
            4E397300F4022D69AE98FF00688BA9E0716D130DC48CE576C0387FFD1D816238
            9610C6748F8712BA6B557A7D1A9EF4AB132DB328C24B93736B504850032493D1
            238C6BE7692DA326F52E79CB4ED398765ED9947085AD2A29350583ED287D41F4
            53D799E8054F6A0DA3977C4CBF60593398B7D85E26E69B57FCF960F2047F240F
            F488CF2C4471E51B6E826853A3736D9B59974977C38F646DD86EFDDE599C7200
            231AADED3BD3CA2746C3DB0ABD7CAE4357F59294B6EDD4A83D49A3BBDD55448F
            65E78730CE7884F02B238F73DAF9D84F62137EBB27AC9AB94A1FC1B69487E8D4
            9986B22A6A0721D7527876030309208733C7BA3BDB3C6DA6D9692D3484A10801
            294A460240E80476EA5A4BFE248B4EB76DCE4EFA5A538ED3BB80F99589769AD5
            E90D00D10AD5DF2AA625E7199714FA3300000CDB80A5A4A53D42402BC7D5418D
            1E4DCD4CCFCD3D3D3AFB8FCC4C38A75D75C51529C5A8E54A24F32492498973E9
            22D766B523569BD39A0D43B7A2591BF2EE96D5F36ED4158ED8F9EE60379E842F
            1CF8C4596977E7265A9395694EBCFAD2D36848C9529470001E2498B15B307BF3
            C0291D1EA034B4BCA3C739F8F66C1F3ED521B630D3645CB7CBF7CD4982B92B71
            3FC5F23BAA9B58C27FA29CABDE526363969C87AA53CCD389C2E63BD93F5472FD
            F18734034B18B06CAA359CD329131B9EB35270735BEAC17093E5C123C922333D
            C93C9A7D2CB2D9095BC3B3401C3875FBBF18F9A6B2D76DB16B556904BF93082C
            8F8DDB475FFCB8292AF7176AD2B33766AD2ACCEFAFD49E980728DEDD47EC8E51
            E284238E54CEFAA99D3499B8927B54BC6C11B431B90484211615691434ABE53A
            F6F736A5070F0C8FEDFC22A1569CF52925B89385ABBA8F798A33F5390B36D2A8
            5D357752D31272CE4E3CA51FA0949207BCF4F12624E8E276A17305EE7735A379
            3F772BCCE630BCF50511B6E0BB1AAA5FB4BB525DDDE4D124FB4780390975E215
            8F7EE2507E22238CB4BBD3734D4A4BA14E3AFAD2DB6848C9529470001E393153
            BB6E49FBC2E7AA5D153714A99AA4D3932BC9CE378E42479018007808CE3B0669
            41D52DA2A82B9B952F532D750AF4EE465396540B293EF777381E6018FB2745EC
            7FC1ACCA7B3866D001EB38BBC4950D5750DA789F33B202F5B74D30B4D36269C5
            B5678484FC8D4A9593501CB790D80AFBC18A14B386A174A1E0721735BC3F641E
            1F708BDAB93C990A5BEF1383B8529F351E022CEB365CBF590E1190CA14B3F80F
            C626ED8772B534F4ADDE09FBEF5CDA8AFE4E5A876DBD64111CC70062398D9144
            2E09039C44CDB3B6DAA4E85C8BD62584F4B54AFA9B6483C42DAA4A143838E81C
            0B9D5283E455C300FA36D9DB1E4341288AB2ACA9A626AFCA9B596D2405A298CA
            81F9F70722B3F41079F33C39EA3EA954A956EA53558AC4F3F3B3D3AEA9F98987
            D656E3AE28E54A513C4926302AAAB5398CCD6D161D87EF5754D40E66C1BFE9E6
            BB6BB5EAD5D1599CB86E3AA4CD46A550754FCCCD4CB856E3AB3CC927FE31154B
            0B4FEE8D49B819B6ED4A72A6665C20B8B3DD6D84755B8AE4948FB4F2009C08A9
            E93E92DCFABB71A2894064B72CD292A9E9E5A096A55B27DA3E2A38384E7248F0
            C91B19D1ED18B7B4FE88DDB769C90420615393CEA4175F5F552D4399F04F21D2
            39669869B32C1228689BCAD5BF26EC6DFB5DE776DE0315BF00D63759D8342B47
            42366FB734BE5DB54A4BA6AD713C9FE31517503E6F3CD2D0FA08F3E67A9E4048
            AA35BB2B4C01E730F4C7D73C93EE11EC90A74A52A5FB36121239AD6799F32628
            55ABAF74AA5696A04F253DE1FB3FBE393CB1C566B8DAF6F4BCAD43B7E377068E
            1D806CB945C951357BB91A71737EF3556AAD7A4E969DD52BB47BA3693C7E3E11
            66D4AB13D5470AA61CC233DD6D3C123F7C7894A52D456B51529472493926388D
            0EDAD27ABB5C965FAB1FED1F3DFE5C1495259F1530BF376FF44842385AD2DA4A
            96A0900649270235B00937059EB98F875F658495BCE25091D49C451E7EE36DB2
            5B924F68AEAB3C87BBC63C4D532A95573B79A5A9093D57E1E422463B3C86F293
            9D56F8F72BED830D679B82F6CDDCAD2328936BB43F595C07D91E10CD6AAE72B2
            B0D9EAAEEA7ECEB1E6B9EEBD3DD3192151BBABB29224A4A9B0FAC29D771CFB36
            C7795D39088EFA89B71AFB5769FA656E80DA780A8D4B9A8FEAB2390E582A5678
            FB22369B0F472D2B64DD64D312DFDEEC1BDE7E579E0BC754470E0C0A4E0A1D3A
            9ECAA6EAD3A94B4D8DE5A96B0DB691E64C63DBB769AD12B0F7E5DBAEA2A93883
            832F4A6BB7238E38B9C1B18EA37B3E51062F4D50BFF50A68CD5DD74CF4F8CF71
            92E6E30DFECB49C213EF0327AC5AC0623A9599EC89AFBA4B62A4BCFED660DEF3
            89EE0B15F54F7A95373EDDB5B7429BB36C99396E2375DA93AA78F9F710523FAD
            1886E0DA475AAE45A8CEDF73B2EDA8AB0D492512C8483D3E6C0247BC93E718D0
            024E12324F01E71946CAD97F680D4269A9AB5F4A2E07E55E4A56DCD3F2A65995
            A55C9495BBBA143CC663A1599A136159977BB52B49DE46B1EF75EB0E5A86C435
            A4700389B963BA9572B559525757AC4ECF293C8CCCC2DD23DDBC4C78B944AE94
            F46F6B84A531DAE5FB73D8D65D365F05E7EAF5920212799DE6D0A40F8AC479AA
            3B36ECA968295FC2DDB224AA0E30007E5A854054C12AF04389756950F3C46D4C
            A4318B9AD0D1D8160FE294AE3731DADFCA09F20545ACC2247D42D5D81E9E0067
            54F556A671926568D2C81FFDEEE453956BEC435468B54FD56D50A23E7D97AA56
            F4B4CB49F7A587428FDB1EF24778EF558AE69C751DFE92B02CBCCCCCA3C89994
            7DC65E6CE50E36B29524F8823888C9D626D2BAB7624C35D85C8ED56450405C95
            4897DB524740A3DF49F30A1D339E5156A8684E9E560A5CD2FDA2ED0AD05F04CA
            D7997A8534A575003C14C81E6A75398C55725B75BB46B3316FDC320B949E9550
            0B6D4428104652A4A8642924104281208208311D685934768C662AD89AF69DE0
            1EE3B3B1644552C90DCC38EE2083DC56C6B4BF556CFD6BB71351A3BFD84FCB80
            26E496AC3D28E78FEB24F30A1C0F2E04102F39769D7D97E9B55690F214928512
            9CA5D6C8C1C8FB8FBE3573675E571D855F96B96D7A939273B2CAC8524F75C4F5
            42D3C9493D4189E5A21B4A5A9AAD2ACD2AA4E3549B94270E492D7844C11CD4CA
            8FB5E3BBCC798198F9C74DFD9FD568FEB55D9C0BE9F3DEE8FE7ABC7BF79908E6
            BDBA8E507754ECF3616A1576D309506A466D69637B9964F79B3FD122320EC6BA
            92BD2EDA2ED0AEB93459929E9AF9267867095B131F37857905942BDE807A45E3
            B745A92F4FBBE8577CBA529555E5172D300755B246EA8F994B807F30446669E7
            65DD43EC2D4871B505A14938295039047C63BE6895AE6D7B229ABCF48B45FF00
            CC3077882B06AA11346F84E4411DEBF42B569313F4F7E587B4A41DD3E0A1C47D
            F18CA8954674E6EC76667DF5B56D5F1322612F399EC69F59DD0871A52B936898
            084AD39C27B6ED06779D48378E975CD357A6995A578CEA52262BB4290A93A13E
            C85BD2E87158F2CA8C7552E4E9B57456AD7ABC931392330A5A5D967D016DB885
            70524A4F023946EB24823A98DDFBC11DD88F9AE4E187937B0FE93F43F2589F6F
            7B12EFD4AD98EE5B4AC3A04DD6EB136FC8A98939548538E044C214A201F00098
            CD949A3B3356649D06B522975A7A96DC9CDCB3A9CA5492D04AD0A1D41190445A
            5FC11D4BB1E53D5F4EEE091AF53D9C265E8F73BEF254DA3A211506D2E3A1291C
            BB569E56001BC39C768BDF55FD53B03A26FF00CA38C645C1286477BC7B6FD36E
            F9F619FD58CE58CB08ECB9A7DA9FB37EAADDBA19336FD4EA5A5B3EF395AB4AB6
            94EFB14F538779C9274E728EB838C15273CDC8CCEA9D3A9B7F4AB14D4A576C59
            B366626673394CF5552929430D745218DE2B5AB97685B48C942F1C9B4B536FA9
            554B6A257A42DFA73E0A2628F6CCC3AEADD6F914AEA0E21A730AEBD934D28711
            BC79C5FB49A452A834D96A3D129B2B212326DA59979696692D34D200C04A5290
            0003C0400426F5EC84211EAF12108411210841123CB52A8C95224262A9529B66
            565251A53CFBEF2C250DB691952944F000004E63D2A200E31AC5F485ED7ABBC2
            A337A15A7550FF0090E41D08AECFB0E709D9849E32E9239B4838DE3F49431C93
            936A699B0B758ACEB3E824B46611332DA77058BF6D7DADA7B683BAFF008356BB
            CF4B58D4478FAA37BC41A83C320CCB83C3890849E4389E27023204924048249E
            4075870895DB266CF5EBAB95D54BD64BE610A0E51E4DD4643A7A4C281FA23E88
            EA78F86745D25D23A6D1FA37DA1587801B5C76347DE0315D4692923A58C4308B
            805776CABB399B525E5F506F2910BAE4DA12AA749AD19326850F6C83FCA281FE
            68F33C2675BF43452D9ED9F01532B1C4FD41E023CF6D503D4D027E6D1F3EA1DC
            491EC0FDF1CDCB5EF524191935FCFAC77943E80FDF1C1DD5123E47E925BC79E7
            A0DFDA360037F9624E37AC4A99DD54FF0075A7CB69FBD8BCF73D7F777A9B24BE
            F727560F2FD5116A472492727AC711CC2D7B5A7B62A0CF365B06C0377AEF52F4
            D4CDA58F51A908422296421200C9E422DE49F96EB031932F2FCBC0807F331E8A
            FD44A1229F2DC5C7382B1CC03D3E3146BC2ECA3E93D893F75D6D4312AD9506C1
            EF3EF1184349F79C0F2E26266869653AAD89B7CB21D560DB8ED57DBF099AE733
            928E7B706A4B6F3D4DD30A6CD03D81150A9250AE4A20869B579E09563CD26226
            98A9DCD70D4AEDB82A172D61EED672A530B98795E6A3C87901803C808A647D79
            A2D61B3472CA8A81B9B45EE3BDC7127BF01C2E518E76B1BD67EB636ADAEE94E8
            74BE9168F32ED167EA6FBB3F70DC1C04CBCEAF094B4C7F834A5B4A13BFED120E
            377249C08F3CF4CBCB9899756EBAEA8AD6B5A8A94A51392493C4927AC7C70119
            BB43F660BA35456D572BDDAD1ADBE0A0FAD387A68783492397EB9E1E19891B5E
            DAA4B1A98D557C818C6F8F003327A9588696388B8C63171BC9DA5632B1EC0BB3
            51AB4DD06D2A43B3932B237D4061B653D54E2CF048F7F3E4327844D7D17D91AD
            4B20B155BA1B45C75FDE0A40537996973C382107DA39FA4AF801D735E9AE9450
            6D1A33342B4A90D5369AC8F9C77195BAA1CD4B51E2B51F13F7728BE3E54A25BE
            D9629CDFACBDF4960F33E6AFC8470BB7B4CABF4898755FEEB47BCFE648385D8D
            C770C379392AA4984675231ACEF01D6B8A559C94EEBB535670061A41E03DE7F7
            45C3892A74BF36A5D9475242522319DDBAB34AB699F58B92E8A75119524A921E
            792DA94073C67BC798E516753B58B4D3506A0DD069D7E53EAB36BC96A5C4C9DF
            51FD50799F7440D0DA7476640E92CCA391EC19C9AA6EEB2EDDDCB15D435154E0
            6A1F70DC16669CBC29CC129954AA648EA3824FC628D3177555E57CD766CA7A04
            A727E24C5BD272E65590C76856941C209E78F031DD1A95A1A5769D5BC86C9AAD
            FE1C3C73F159B1D9B4F16CBF895531725681C89D57B8A463F08A848DE0E81D95
            5184BA8230549183F11C8C5B908C2A6D21B4E95FACD99C781378EE37AB8FA282
            417168ECC17A6F4B568D5BA54C4A4C4B353B46AA34A65D694329C28714907979
            7846B0B5AB4BE7B49AFB9CB6DF0A7249CFE314F7CFF2B2EA27773FAC38A4F98F
            022367F2338190E4B3F954B3E30B4F81E8A1E6223FED81A648BC34E5DB864DA0
            6A96C28CCA1491C5C973C1D47D9858FD9F38E83A03A54CB2ED76B47361A83AAE
            6EC6BF63870270E009BF20BC6C6E6B751C6FBB23BC285DA5DA8D70692DFD45D4
            3B61EDC9FA34D21F08513B8F379EFB4BC734AD3949F23E31BDCB22EFA3EA159B
            47BCE84EF694FADC93538C9CE484AD20EE9F30720F988FCFC9E51B3EF4596AD3
            F7069F57749AAF385C7ED99913B4D0B3C5326F9EF207925D0A3FF5BE51F54D0C
            9738C6722B53D28A212C02A5B9B703D47D0F9A9BD26FA94172EEFE9183BAAF31
            D15F11F7C7A62973CE2A4AA72D380FCD3FFC5DDF79E283F6E47C62A839448C2F
            BEF61CC7D85A33DB75CE1915CC2108BCA84842104484210448B57533532CED24
            B3A7EF8BE2AED53E994F6CA94A51EFBABFA2DB69E6B5A8F0091C63B351751AD0
            D2AB467EF7BE2B0DD3A954E6F7DC715C54A3F450848E2A5A8F0091C498D356D4
            1B505E1B49DE26A35053B216E53D4A45229015DD6519FD2398E0A754399E9C87
            0E78D5150211C54C59364C9694979C18333F21C57DED47B52DE3B4A5DAA9B9F2
            E53AD8A7BAAF9228E9709434318ED5CE8B7543393D01C0E192709210B71696DB
            4296B59094A5232493C8011F4D34ECC3A8625DA5B8EB8A0842109254A5138000
            1CC989B1B336CC28B5532B7D5F9201EAF3A37A4A9EE24284983C94A1D5DFF57D
            FCB41D29D2AA4D1BA535556759EEC1AD19B8EE1C379D9D7705D2A9A999046228
            85CD0A9DB366CB28A57AA5F9A914F4BD3EB09769D4B7064304F10E3A3AAF9613
            C875E3CA6B5BD6D265776767D20BBC0A1B3C91E67CE3B6DFB7512094CDCE242A
            608C84F30DFF006C76D76E06A9682C31BAB9950E03A23CCFEE8E233BE5AC94DB
            FA46EC47419B18360037FF00538E5835354F9DDEED4BDA7EF62EDACD6E5E92DE
            E9C38FA877119FBCF808B1A6E6E6279F54C4CB856B578F41E023E1E79D98754F
            3EE15AD672547AC7C473BB7B4867B6A4BBA318C9BF33BCF9292A3A2652377BB7
            A421148AC56932B99695214F7227EA7F6C41C103EA1FA8C59EC6179B9ABBEA95
            8669E3B34E16F11C13D07BE291294D9DAC3BEB738E292D9FA47991E0078477D3
            68DBD99FAA1C0F6F7567A78AA2386BEED708A7AA62CDD289A42DF482D4D56120
            290D9E452C7427F5F90E9E31B75856155DAF53EE3653759DFA9E7A2D1D7F64F1
            575F2B69C5CCCF7ACAFAADAFBA7FA312DF27B8AF946B2B492DD365560AC7829D
            571081EFE27A0310C353B681D47D5279E66AF563254A71477299264A1909CF00
            AEAE1F12AFB0728C773335333B30E4DCE4C3AFBEF28ADC71D595296A3CC92789
            315BB1EC0BCF52ABECDB1625B93B5AA9BDC52C4AB7BC523AA9479253FAC4811F
            4468C7B3FB3347C095CDE567DAF70BF1FE118DDE7C5464B3E05CF37056FE211B
            0BD28F46251691464DD5B45DF8DC836DA3B698A7D3A610D352E9C670ECD38319
            F1DD18E7851E71945359F467E8F4AAA92897B066552EBC2C9935D6A637BFCA29
            2EAC8F71C7847446D23AEBDE437AD404B6FC3ADA94EC7487F8461DEB5471C825
            2429248238820F28D97DDFA9BE8B9D4392349AAD368F20A749089BA75B93B4E7
            9B59180AED596524E339C2B29E1C418C05746C63605EB36B98D98B5F6D4BAB7D
            584512A93E8959F24F14A1A51012EAB1D084631CFA452FA623A241EA57A0B618
            FF00CF8DD1FF00303777FAA8D756BFAF7AF52DBA256AEDAB4F4836ADE4CBCC4D
            ADC467A1209E3F18A08049000249E40448E96F479ED6531386515A6EC33BA53B
            CEB95993ECC03D410E9CE3AE01312BF66BF46A50EC6A84A5E3ADF5094B86AF28
            E07E5A9324B5FA832B49CA54E29412A788C03BB809CF03BC39DAA6B3B931A90B
            0346780B82AAAADBA2A666B6B871DC0DE5654D817476B5A41A0522D5CAC097AA
            DC8F9AD3D2E4616C36E2121A42FC17B80123A1560F10632BDE935DA55D0D2159
            0CB6070E8A2493F945DB56A8B148905BE42414A775B472C9E8231D3097EA5524
            0565C71F746F7C4F18B36ECED644CA28F3377DF695A65197D4CEFAD978FDF605
            942554552CD288C12804FD91DB1F284EEA4240E03847D46CED17000A8338948B
            435675168FA4DA755ED43AEE0CAD124D731D9EF6E979CE486C1F1528A53F18BB
            E35D3E94ED6C74AA87A13459A096C84D66B41078A8F112ED1F2F6D6478EE1E91
            6E793926172CDB368CD754B61D9B7AB6A80F78DD95ABEEEAAB5E571CCFAC54AB
            336E4E4D39C815AD449007403901D00023236CC1A62BD47D4C94726D80AA4D0F
            76A13A54382CA4FCDB7EF52B1FCD4AA310C6C5364FD2B5D91A75202659DDABDC
            4A4CF4D64716D2A1F368FE6A389F352A3937B41B79F62D90E6C07E34C7519BEF
            399EC1E242EB11B5AC1B80521ECDA68436BA9389E2AF9B6FC87531E0BB2A5EB7
            3C251B3F372FC0F9ABAFEE8B927E61AA1520F6200EC901B681EAAFF8E3160152
            94A2A512493924C702D2395B6359D158F11E711ACFFBE27C0058742D3553BAA9
            D96417108470A504A4A947000C98D0062A6551ABEEA9F758A6347BCE28295EEE
            43F7C623DAE2FB66C9D275DB924F844EDC47D41A403DEEC00CBCAF763093FB71
            96A8E933D507EA6E0C849DD467A7FC0FC6207ED5BA802F8D589D959498ED6428
            03E4D6374E525693F3AA1FCFC8CF5DD1E51D3F402C2FC56DB86170F8700E51DF
            CDB077DDD80AAAA5DA8D118586F946CDBD165A429A2D935CD65A9498137703A6
            994E7149EF094655F3A53E4A7460FF00921E11AE3B2ED4AA5F57751ACDA2B2A7
            67AB73CCC8B0948C9DE716120FB86727C818DC1EBBDF144D91B65A4C8DB8E352
            B374EA6B36FD050900297365BDD0E01D48016EA89E641CF38FACE8D80132BB20
            B4CD229DEE8D945174A43E1FD7E6A05FA4475C5DD53D6C7AD0A54F7696FD93BF
            4E65085650E4E13FC61DF339096FC837C39988BF4CA6CE562A32B49A7B2A766A
            71E430CB69E6A5A88007DA63A1C71C79C5BCF38A71C71454B5A8E4A89E2493D4
            C48FD8B74C91715DF33A815497DF93B7FE6E5028775536B1CFCF71049F7A927A
            46B7A4B6E476259F35A537E9180DE4E0D1DA6E539474ADA589B033203FA95307
            43F4C64AC6B528B654A80B126C87275D031DB3C78B8AF7151C0F0181D2324DF7
            5872994A453A495BB35503D8B78FA28FA4AFB387C63D96AD3C49D3FD65C4E1C9
            8EFE4F309E9FBE2C39EA99B86E39AA9856F4B4B7F1796F0C7523DFC4FC63E74F
            7896C9B264AFA837D45412E276E3FD7C552C02B6B2FF00D11F9FF5F00B086D65
            A8A8B034BCDBD4E7B72A571664590938286001DB2FEC213EF5F918807197F6A5
            D434DFBAAD3ED493C574DA17FC9B2DC7829483F3ABF8AF780F109118823B4FB3
            DB0BF03B123120F892F3DDBEF390EC1776DEB36476B3AF521F61D960EEACD466
            08C86286F63C8A9E647E198D8732376CD70FD6593FD61101B61197DFBDAE49AC
            7E8E96847F49D07FECC4FA73E6ECB6FF005D5FF6CC730D377EB692D69FDB4F77
            80F558F51D18C7F1056CC2108E22A49782A1C67A413FE3147EC4C445DBCDDCDC
            369319F664E657F6AD03F289713877AAD228FAA1C57DD10DF6EC99DED40B7A50
            1FD1D1FB4C7ED3CB1FF623A7FB308F5B48E98EE63CF8387CD793FE58FBDAA341
            8FD0269D4B993D3EB66508E2CD1E4DB3F06503F28FCFEB6DADD710D3692A52D4
            12903A927847E86A992A991A6CAC8A3D997650D0F725207E51F5CD9D9B9683A5
            A70887F37C95AF6C48CCB95C99A96E6194ADC4EF1FA449E917355EAD4CA15366
            2B159A84BC8C8CA36A75F9898752DB6D200C95294A20003C4C536F1BC6D5D39B
            5E7EEEBB6AB2F4AA3D31A2F4C4C3A70940E8001C49248000E24900718D436D67
            B655DDB45565DA2D1DC9BA358D28F13294DDE09726B0783D33BA4EF2B1C42325
            29E993DE2858CB321D406F2493DA5435250CD6D4D781AAD1813F7B5638DA2B54
            A6359759AE8D4071F5B92D3F38A6E4413C1128DF719481D3B8907DE49EB14CD1
            AB0D7A91A8F46B554852A59E783B3853D25D1DE738F4C818CF89116544C9D872
            C012746ABEA24ECA9EDEA0B14F91591C432939708FDA56E8FE64689A6B6E7E05
            634F580F3C8D56FF0033B01DD9F62E934F0B626B626E405DD814C7B1A92D347B
            66994B6C4AA032CA523013C31803A60708E6F0A876F348906D594B1DE5FED1FD
            C3F18AF4A36DD0A8614EF02D37BEBF351E9F6F08B0DE756FBAB79C39538A2A27
            CCC7CE56DBFF0006B1E2B347E649CE7EFF00BBF0EC58B4A3DEAA9D39C9B80FBF
            BCD7C42108E7EA6523C0FC9A9DABB132A465B6DB383FAD93FBE3DF08BB148622
            48DA2EEF5EB5C5B92871B574A5F3A9DAB54CD39B5A853F3ADD32550A48434A0D
            76AEF794E2967BA9484EE0DE27038C669D9E766EA66964B2276690D54EE99C4E
            EBB3413DC9749E6DB59E43C55CCFBB8467C96B3A71D5256E3ECA5B50042864A8
            8233CBFB62A736646D591289401534F0C254AE2A3E67C87847577575A93D8B1D
            99337DDA9226F3C83CE90E67FD4766579CCE4A2E4AC8F5B561E73CE5F554D9B7
            19B7A54C84A2C2E75D1F3EE8FA03EA8F08843B576D17EB4A9AD2EB16A014CA49
            6AB13CCAB3BE7ACBA143A67DB23A8DDF1CDEFB576D02E5934F72C7B56A00DC35
            36CFAE3E93954932A1F738A07875038F84418512A254A2493C4927898DAB4074
            485A7232DAAF8F56267E4C7FF33BF78DE71C80579ADE485D7DEE3995C7BA2656
            C2BB17BFABB5197D56D4AA7BAD59920F132526EA374D5DE4FBFF009049E6A1ED
            1052392B167EC59B2354B684BA45C9744ACCCB58947747ADBE3B867DD183EACD
            2BFD750F6470E0488DBC4ACA51AD4A23121212AC48D3A9ECA596186501286DB4
            8C250903CB0311DF69A01772B260D0B55B76D930FF0074A63CF399DDC071F25E
            F9797625586E5A59A4B4D348086D08002509030000390023126D55AD929A0DA2
            F5BBCCAC1AA3CDFA8521ACF17271D0420FB9032B3E4823991193E8D36FD424C4
            F3C8DC0F125B4782790FC2358FE949D593716A7D1B4A69D3055276B4989B9D00
            F033B303201FD96823E2E28748CD92A0721CA376E5DAB58B2A84D5D6B617E431
            3D9F77284F373733509B7E7E75E53D3132E29D75C59CA96B51C927CC9262406C
            6DA606EBBE9CBDAA52A574DB6F756D15A7BAB9C567731E25006F791DCF1111F5
            861E9A7DB95966D4E3AF2C36DA123254A27000F8C6D0B4034B9161D9345B3371
            02610D898A8AD1F49F571738F5C1EE83E004721F6916DC96759A28294FC6A83A
            8DDF77EA3E3776DFB175205AC05CEC82CBD69537D564CCEB83E72638A7C91D3E
            DE7F64502E3A80A85457B8ACB4CF711E7E27ED8BA2E1A822974C2867BAE383B3
            6C0E83A9F808B0E385E94CF1D9B49158B4E7A2017713F538F72C3B3D86791D54
            FDB9242108D054C24211E4AACE091935BB9EF9EEA07998B91B0CAF0C6E657AD6
            971B82A5CE1F95EB089449CB2C677B1CBCFF0074476DB77525B92A3D3F4BE9B3
            1F3D3E533D504A0FB2CA55F3483EF5A77B1FA83C4448666769F6BDBD3B72D6DF
            12F2D2EC2E6A61D57D169209FF0081EE8D6A6A25E93DA857AD5AEF9F0A4AEA13
            0A5A104E7B36870423E09004760F669608B52D7F7B78F854D97179CBBB13D812
            ADE0731BB15B8636E7E8E3D154E9B688B77A54A4BB3AD5F0A45416B5A70B4C90
            044BA3DC41539E7DA0F011AE5D96F466675D75AA83649975B94C4BBEBD575A73
            86E49A20B993D378EEA079AC46EFDD5C951699869A4332D28D04B6DB69094A52
            9184A520700390023EA1A26068333F20B42D28ADE6B68D999C4FC82B5EF7A887
            5F6A9ADAB21AEFB98FAC790FB3F18F7D8D25D9493B38A1C5F5613FB23FB498B4
            7F8C55AA3CB2ECCB9D3C498C9D252CDC9CB352AD2709690123E1115656B5A15C
            FAD764301E43C3CD4156DD4B4CDA7199CFEFAD77C60BDAD369BA16CE1A7CE548
            2DA9AB9EAA172F44A7AB8EFB98E2F2C746D19049EA70073E193B51AFFB674BEC
            CAADF577541B93A65225D4FBCB51E2B3C92848EAB52B09481CC911A42D79D6BB
            A75F351AA37F5CEFAC25E576521279F9B929549EE3491EEE24F55127AC6C1555
            1C8B6E19955D87657E2136BC9D06E7C787AAB46E9BA2BF7ADC53F765D5547EA3
            56AA3EA989A997959538B3F801C801C00000E115DD2AD2DB8F56AE96ADCA0B5B
            8D8F9C9C9B58F9B966B3C54AF13D027993F1228D685A75CBE6E292B5EDC93333
            3D3CE06DB4F24A475528F4481C49F08D95E8768BD234E2DC97B5A86D25730AC3
            D529E29EF3EE91C544FD51C929E8078924F2BD36D2E3A3F0B69A906BD54B831B
            9DDFC4780D9BCF0057496B58C6DE7068556D24D24A0D934197B56D6932C49CBE
            153332B1971F731C56B3D547C390E8008CC0D33274A94DC46EB4CB432493F79F
            38F961992A4496E2486D968654A3F89F38B32B95D76AAE96D1944BA0F753F5BC
            CC71E9678745A175555BB94AB971249C49F93478A8A3CA5A926AB7060FBEF5DD
            5CB8DEA8A8CBCB15372C3E057EFF002F28A24211CC6BED0A8B4A633D43AF27C3
            80DC14EC30B2066A30609084522AD5C4CAE65E530B7B9157309FED8B1040FA87
            EA3062AFB18E90DCD5EC9FA9CB53D1970EF2CFB281CCC504AAA95F74A53DD681
            E5C929FDE63BE9F447A717EB75152B755C7749EF2BDFE02310EB46D596B69CA5
            CB72CA6E5EB55C4650BDC57F159423EBA87B6ACFD107DE4723B3591645457D40
            A4B323E525DA7F4B789390FBEA579D2474FD1C4ACAB5EACD99A714772BF77566
            5A49864125E7CF151FAADA0654A579241311775576D6ABD53B5A4697C82A992E
            729554E6921530A1FA88F651EF393EE88F579DF7766A0561CAE5DD5A7EA134B2
            7777CE10D8FAA840EEA07901141E67039C775D1CF65F43404555AE7979B71E80
            EA1FABB70E0B0249DD21BCAF6D66B758B86A0ED5ABB539AA84E3C72B7E61D2E2
            CF964F4F2E91E2C6780C93124B41B60CD6BD6A5B156A853BF8236DAC6F9A8D55
            A525C7939E4CB1C16B27A156EA703DAE40EC2346B622D9FB42A5C571DA3355DA
            C4AA0BAE562BA52E0640192A4367E69A0304EF637871EF623AE53D0BB5435835
            5A32FA05AF575BD4B444B41D676E1F32B597A3FB216BDEB5293356B59333294A
            246F556ABFC52571C78A0AFBCEF2FE4C2B079E2263699FA2CEC5B79B4D6B5A6F
            E99AB864071C92A6E24E512073ED1E5656A491F57B323C4C5F3AF1E91BD24D30
            4396FE9B348BD2B8D65BCCB2FB3A7CB607D27B1F38738EEB608E7950C71D7B6B
            46D55AD7AED36B379DD8FB34B3C1BA3D3C9979240F3403F3879F7965478F3038
            45F229E0FE22B058FB5AD4C47C261EFF005F2539EE0DA03615D95E6154BD33B3
            E935FB8A47037A8D2E9985B6B000EF4F39900E09CEE294720820188E5AABE92B
            D79BE5E7252CA12164D2D5908449203F36A1C3DA7DC1CF20E37108E7C73CE224
            C7AE9748AAD6E7114EA3536667A69CF61997694E2CFC00CC5896B5CD692486B4
            7678A90A7B0E9623AF2DEF76F763E192A85D97BDE37DCF9AA5E974D56B735951
            0ECFCDADE29C9C909DE277467A0C08A2604671B3363ED5EBA1497AAD25296ECA
            1C12BA83B9748CF1DD6919391E0ADD1E71986DFD852CE950855C9785527D4077
            D32ADA25D24F4C6778C68769FB43D1EB31C5B25407B86C65EEF11878A99643AA
            2E68B8285B886236234BD8DB456518DC7ACBA8545478F6B313D33BC7FD1A929F
            BA3B67F63BD1398975B69B0A724D447E9999E9BDE4F9F79653F688823ED6AC7B
            F0866BB7EA0BBFF2556A8CAF0B5D3810F0F2E5132EEED85ADD9861C76C7BB272
            4E63E833514875B271C8AD002871EB838F03118F50F49EFAD2EA87A8DDD45725
            DB5ACA599B6FBF2EFF009A163871E78383E2046D361E99D8DA42EE4E8A6E7FED
            7735DDC73ECBD1CC2DCD5A11F4DB8E34E25D69C521685052549241491C883D0C
            7CC5CDA77A7970EA8DCCC59B699925D667011272D3534897F5A58FE4D0B5E11B
            F8C9014A19C1032700ED206B60AD3DED8DA5CE3700BC570DE575DD88946EE6B8
            67EA8990416E5BD69F539D9A4E338CF8E071E7C047167DA957BE6EAA4D9D4163
            B5A856671A92974F4DF5A82413E43393E40C66EA26C09B53D62E216EBBA6EBA6
            E1403B3D3B38CA651B49206F768952B7C0CE7080A563903137765BF47CD1742A
            ED91D48BBAEDFE105C522CAC4BB12F2FD9C9CB3AB46EA9692A254E100AC02427
            9E7008117696835008E366AB46C02E1DCA26B6DBA4A58C96BC39D7600638ECC9
            4A1B06D397D3FB0ADDB1E5A6DC9962DCA4CA52DB7DC0029C430CA5B0A2072242
            73148B7E692F5D6F3AC93D9BFDA7C473FCA2B577547D4A985A42B0E4CFCD8F1C
            753F67E316F5972AEBB5613091DC6104A8FBC600FF008F08B768D46B57C14D1F
            E9209FBEA5A45330FBBCB3BF68FBF1590238C47308D9144A4210822421082242
            1082242118AB691D79B7F67BD31A85F157287A7543D5A95239EF4DCDABD848FD
            51C54A3D1293D700F8E7068BCAB9144F99E2360BC9582BD205B59AB492DC5E94
            5893EA45DF5E97CCD4CB4BC2A9926A041502388757C93E032AE78CEA8F97C62B
            178DDF70DFF7454AF2BAAA2ECFD56AD30A98997DD564A944F21E000C00070000
            03808B8F46B4A6AFABB79CBDBB224B126D61FA84DEEE430C83C7F9CAE491E27C
            018D5ED4B4E1A585F5952ED58D80924EC03E6BA85956732CE8046DC5C733BCFA
            057D6CC3A0ABD4FAE0B9EE3608B6694EE1C4A93FF3D78608681FAA320A8F1E18
            1D72363F695BADA1B6A75E652865B004BB4138000E471E03A45074E6C3A4D1A9
            52543A3C92256914B6D2D36D246338E9E649C927AE4F8C5FB56A9B14894ED080
            578DD6DBF13FBA3E77A9B41FA5158EB7AD2E6D3477F26D3BBF71DE4F89B86402
            B95B5041F7687171CFD179EE0ADA294CF64D60CCB83B83EA8F131632D6B716A7
            1C5152944924F531F73332F4DBEB99985952D6724C754734B7EDC96DAA8D7383
            07447CCF12B3E8E91B4ACBB69CCA4210880598914EABD5914F6F71BC29F58EE8
            F0F331DB54A8A29CC6F9C29C570427C4FEE8A4D2A9AB9E70D4A7FBC9277803F4
            8F8FBA246969DA1BCBCFD11B379DCAF44C00728FCBCD7651E47737AAF51504F0
            2B05C38007551279441CDA835BD5AA1747C85419BDEB6A8CE292C141EECD3DC9
            4F1F11D13E593D63206D4FB4889DF5AD30B067D265812D55A7D957E93C586CF8
            74511CF181C3398A11F407B37D0E92170B76D36DCF23E1B4FE907F51DC48CB70
            BCEDC312A2632B923D121213F559D669B4B927E6E6E6161B65861B2B71C51380
            1291C49F2117269C697DDFAA55C4516D5A6A9D0143D626560A589647D65ABA7B
            B99E80C4F8D0DD9C6D7D2E9741A7CB22A9703A9FE3153790014F8A5B07F468FB
            CF53C80DC34A74DA8B46C720D1CA543BA318CFADDB8789D836AB01B85E700B12
            E846C7F2B4B53173EAACBB5393A70B97A38EFB4D1E85E2382D5FAA3BA31C739C
            097D294891A430DBF58C200480D4A3638E3A671C87940CCC950C1449144CCE63
            0A7C8CA1BFD91D4F9C471D71DACADCB01D7E8B6DA9AB86E2C10E61CDE979657F
            8C503DE57EA24FBC88E192CF6AE965A43941EF151B1A3F2A21C761BBAEEBF32E
            382F39D20B8735BBF69F4F359AF50F5528168515CAB5D55896A3D2DBC210DE78
            ACF4425238ACF901E7D221AEAAEDA571565D7695A6529F24480CA4CFCC242E65
            DE1CD29F65B1F69E5C4728C05795F5766A055D75BBBAB731509A513BBBE7086C
            1FA2840C2523C808A08049C01C4C75AB07D9B52D33C565B4EF789F71E837806E
            DBB88BB7008DD58C6AC62E0BD956ACD5EBF5076AD5CA9CD54275F39726265E53
            8E2F8638A94493C38473429A9990AD53E7645C5B7312D34D3ACAD070A4AD2B05
            241F10408F145F3A2367BF7D6AA5BB6FB68DE6953A8999938E0186BE71CCF865
            292079911D02BA586828A491E008D8D24EEB80F441895B3CA1C9CC55A5D3D1E1
            2C1E231CCF0C8FBE3AA2E8B265BBD313447000363F13F945B93212265D08F642
            D58F7663E33AEB3DB059F05664642EC380387DF52AE29CBE77C7B05CBAA10844
            1ACA48F3CE4BCBD45898A6CEB61E6261A2D388572536A05253EEC47A23CB30BE
            CA7A5BC1C0B41FB323F08BD0976B734E39F762BD02F5ABCD46B45FB0EFAADDA2
            F28A853271C65B591C56D672DABE28293F18CBFB08EA43BA71B4B5ACB5BC5121
            70B8AA14EA7380A4CC0C364FB9E0D1CF803E31D5B6A51514CD5E6E7DB4802A94
            C6261581CD49529B3FEA08C3368555CA15D945ADB4BDC5C85425E652AF028712
            AFCA3ED8D18B49D69D974B5CECDCD693D7B7C6F51559009A17C2768216FF002B
            D2E662933284FB4946FA48E853C7F28EEA44F7CA14F6268F35A06F792BAC7D4A
            3C99EA733318CA66594AF1E4A483F9C50EC998225E664147BD2EEE47B8FF0068
            3F6C6DB23F92AC66E7823B4623C095CA5ADD681DFC2478E0AE78421120B19210
            8411228979DE76E69F5AF51BC6EDA9B54FA4D2992FCCCC38701291D078927000
            1C492047BAB158A650299355AACCFB1252322CAE626261F58436D3691952944F
            20008D3EEDA1B5C553687BA8DBF6E3AF49D8F4679424A5F78833EE0247ACBA3C
            FE827E88F3262C4F3885B7ED5296559925A536A8C1A333F7B4AA06D63B54DCDB
            49DE2A5A5731216852DE57C8F4A2BE1CB1EB0F01C14EA867C774129079956096
            DB71E710D32DA9C716A094A5232544F2004700124000926268ECB7B357C82895
            D44BEA9E1CAABE90BA6D3DD464CA83C9C583FCA11C87D107C79683A53A4F4BA3
            7486B2ACDEE3835BB5C770E1BCEC5D369A9994F188A217342F66CC5B32A6D34C
            ADF57CD3C3D703D85C849286F0920792943ABA7FABEFE5326DFB7D14E4099994
            854C91F040F01E7E71C5BD6FA69E813736906656380FF063C3DF1C5C37089049
            9393503304715746C7EF8E1AF9647C8ED22D2177C43D16EC68D800DFE599C6F2
            B0AA2A1D54FF0076A6CB69DFF45CDC170A69E932B2A42A648E27A37EFF0038B2
            D6E2DD5A9C71654B51CA893924C70A5296A2B5A8A94A3924F326388E6D6DDB95
            16D4DAF260D193760F53BCA94A4A4652B2E6E7B4A421146ACD67B0CCA4A1CBA7
            829438EEF90F388B8207D43F518B358C321B82E6B359F57CCA4A1CBC782943E8
            FF006C744953E5A9B2CE566B4FB6CA1949756B754025A48E254A2780849C9CA5
            2251DAD56E61B61B6505D5B8F28250D240C95289E5C22166D21B494E6A44DBB6
            8DA130F4ADB32EB2971D4A8A555050FA4AF06FC13D799E806F1A33A3553A4753
            EE3418463F324D8380DE770F95E55C9A66C2DD48D54368CDA866EF77266CAB02
            6DC97B7865A9A9B4829727FA103AA5AF2E6AEBC384471844B4D96763A92BAE8C
            AD71D7E9B36EE9BD253EB81130E762BA9A11C7893C52C138048EF2F242319DE1
            F51581A3F4961D2B68A819734667693BDC769FB0A12B2B23A5672B29EADE4EE0
            ACAD99B641BCF5FE61571D42605B962C8399A8572680485253C569637B829407
            351EEA73C73CA33DDDBB6168A6CC76E4D696EC876A48D42749ECE76E69A1DA34
            F389C8ED37B82A69432774921B19EE850388C35B4FED8756D5B6D1A71A6928BB
            534DA949F5694A6CAFCCAA7509E095BC138C2786437C8678E4F28D58113C656C
            3CD8B3DFE8A35B472DA044B5D83763367F9B79E192BD753B5A354758EA49A9EA
            3DE952ACA9B51530C3CE912F2E4F3ECD94E108F32064F5CC5940622FED35D0DD
            46D547D26DAA296E449C39519B3D94B207ED632B3D30904FBB89891B6D6C236D
            34DA5777DE9519B748E2DD3DB430907C94B0B27EC11A5DB5A7162587218EB270
            64FDADBDCEEDBB2ED214CC500634363170EE50D39C065242924820E722277CC6
            C3BA48A64044F5CEC103DB136D1C9F13BCD11F662314EA2EC4B73D0A49EAA585
            5A4D750C8DF324F361A9950FD439DD59F2EEE71C3270222E83DA668ED7CA21E5
            4C64E5AED2D1DF881DA42ACC6577E80FA40759B4867A5A9B7655266F5B61386D
            C93A8CC154D328F16661595023A257BC9238777811B4AD1CD6AD3FD72B459BBE
            C0AD373B2EAC22665D4426624DDC716DE47342BEE238824718D0DCEC94E53A69
            D91A84ABB2D32C28A1D69D4142D0A1CC107888C85A0BAF17AECFB7DCADE368CE
            294C9506EA34F5ABE627A5F3DE6D63C7AA5438A4F1F107A552D696DD79BDA56B
            56B583155B4C900D57F81EBF55BADBC68D32A59AA34E2DC6C0C2D04E773CC794
            76D9B455329554E65052B58DD6811C427A9F8C74E946A8DA5ACD61D2EFEB3E75
            3334FA9B414A41FD24BBB8F9C65C1D1695641E9C32320831788188ADB64C1EF7
            EF80F1BB8EF5A5C957332234CF1711871EA419EB1CC2112EB01532E6AFD3AD4B
            7AA573561F0CC8D2A55D9C99709C04B6DA0A947EC11A1BD5CD46AC6AD6A55C5A
            895C794B99ADCF38FA524E434C8EEB4D0F24361091E498D957A4E3581EB3347E
            534D69537D9CFDE931B933BA70A122C90A707B94BECD27C46F0EB1AA688AAF92
            F7060D8B7AD16A3E4E2754B862EC0750FAF92C91B3E69CFF0074BD4FA5D1A610
            4D3A515EBD3E4722CB641DCFE72B09F898DA75954D4277E78B4025B1D93400C0
            1C38E3F088A7B1669B7F07EC576F19A60FCA3733A03391C532C824200FDA5152
            8F88DDF0898EA2D5068BC31F30DE07EB2CFF00698F9CF482D16DB9A4924CF3F0
            28C10376B7EA3D87FF0010B61AF90B221137A4FF00256EDDD503333A2490AF9B
            97E7E6A3CFFE3DF1408FA5AD4E2D4E2D454A512493CC931F31C56D4AE7DA556F
            A97FEA3DC360EC0A4A08441188C6C48A6D7E68B1225A41EFBE7707BBAFFC79C5
            4A286F7FCA55E4B478B52A324798FEDC7D916E8980C9AEEC9B8F72CB8402EBCE
            CC55B5AAB7833A5BA5157B88BC96E69A972D4AF1C15CCB9DD401E38273EE493D
            235A4B5ADD5A9D71454B592A513CC9312976E5BEC4E56A8DA7928F85229E8F94
            271293C9D58296C1F308DE3EE58F188B0013C00E71F4EFB2CB18D9F63FBECA3E
            2541D6FF0028C1A3CCF6AC299FACEBCA9BFE8B9D211726A3D5F56EA729BF296A
            B064E416B4F77D75F490A23CD2D157BBB41E51697A4675C9AD51D64364D0E7FD
            62856387244142B28727891EB0A1E3BA521BCF8A15D0C4AB96AA486C43B0E49B
            8E30866E9A94A6F36C9012B76AD3833BCAFF00248C67F559039E2354D3132FCE
            4C3B3934EA9D79F714EB8B51C952D47249F324C75A98F23108866712B55B399F
            8857495EEE8B79ADF99FBDEBEE464A6AA53B2F4E91614F4CCD3A86596D03256B
            5101200F124C6D1B42B4C256C5B428B65CB349DE966C3D3EE247E91E5717144F
            5E3DD1E400E910FB630D335DC97ABF7E546577A9F6EE04BA969EEAE6D43863C4
            A1395791298D8CDA94D32923EB6EA70B98E3EE474FDF1C1B4F2B8DBD6CC36146
            6F8A1E7C9BAFD8D3D43FF2E0B60A99BDDA12FDA700BC9A855A146B75C6585EE3
            D37F30DE3984E3BC47C3F18C2FA9B77B1A63A5158B95C504CC312AA44B8EAA99
            73BAD8FE92813E40C5ED78547E5FBA9A9541DE9795E0074207127E3114B6EABD
            5286683A7F2CF779655539B403C93C50D67DE7B43F08D3638C695E9153D03718
            81BCFF002B713DF71EF0AFD243EE748D69E93B13F25119D75C7DD5BEF2CADC71
            456A51E649E663E6108FA740BB00A852CB60C943EB976CFE3F9395673F15989C
            D541D95A3268FAC507ED04C435D83E4F72D5BA27C8FD2D419681FD96C9FF00B7
            1332E6F9AA1C84BF86E7DC8C7E71F35E97C9AF6DDAD2EE631BDE1A15B9F17C2D
            E37F72B56108471E524A9AE9DEAF343A21827EF310736D5A8A67759932C9567D
            42912D2E47812A71CFFDE089C4CF7EBCFABA36C84FC635EDB50CF1A86BB5D4EE
            F6434F30C0F2DC976D27EF063B1FB268394B78BCFE884F896FAAF2A700070567
            E9AD2CD7351AD5A2846F1A856E465777C77DF4271F7C6FAAEABB2DEB1ADB9FBB
            2EAAA4BD36954B615313532FAC25284247DE4F200712480324C68F7667664DDD
            A02C072A332CCBCA4A5765A75F79E584A1B6D9576AA5289E000082493E119676
            DCDAF67F5F2E65D9B684D2D8B128CF90C0492935479271EB0E7EA0C7713D01C9
            E2703EA0A698411B9C735A65B367C969D5C51370680493BAF3E66E56EED77B59
            5C5B495D6A94932F53EC9A53E4D269A55C5D50053EB2F0E45C20AB039212ADD1
            93BCA547D00921290493C001D60013C00C9898BB2F6CD28A73729A93A832199B
            580ED329AFA383239A5E7127E9754A4F2E678F2D4F4A349E9746E91D5B5A6F27
            A2DDAE3B87CCEC0B62A5A5653C621845C02F06CF1B2732F30C5EBAAB4FDF4BA1
            2EC9521CCE31CC2DF1F823EDF0899769D29876758966594352D268052DA12025
            2138094803801CB879453723945DF664B06E49F9B570ED178CF90FFBE3E698AD
            8ADD34B75935A0EBD82F706FE9681B00EBBAF39955D73FDDE9C96E670EF5F179
            CF6EB4D53D0A1959ED163CBA7DFF00845A71EBAA4F2AA33CECD2B928E13E491C
            A3C91AC6905A3F89DA124E3A390EA1977E7DAAE5141EEF0B59B76A4210885596
            9084526BD53F5567D59857CF3A3A73488BD042E9DE18DDAAA630BDDAA15CF4AD
            490DCC9A5CC492E60206EA1D68807239E41E9E718BF683D6E94D30B5E62E0985
            34FD627B798A549A95C14E63DA2071DC46413F0190488AD4D5429161DB53D74D
            C332997969364BF30E1E6948E491E249C003A92046BAB57B546AFAB5794D5CD5
            10A665FF0045252BBD912EC03DD4FBCF327A9263AE688D8F55A6554D8AA9C4D2
            4046B1FDEED8DBF6F1DC3AC2C5920829E42E845C4AB5AB559A9DC5569BAE5666
            D7353D3CEA9E7DE59C95AC9C931947662D9DAE2DA3B51A5ED6A725E96A349EEC
            CD6EA494F76565B7B1804F0ED17C42079138212631FD8963DC9A917752EC8B46
            9CE4ED56AD3099761A40CE33CD4A3D129195127800098DD9ECE1A056CECF1A6D
            2765D131313AB0262AB5152405CE4D1F695E484FB284F44819C9249FA6E8A95A
            EB9A05CD6EECB0D8B5EB72D5167C5AAC3CF765C38FA2BCECBB32D4D30B4642D0
            B529CCD368D476034C3493C1291C4A944F12A272493C4924C5B75DAD3D5C9C4B
            2D644BA55BAD27C4F2DE3E71EBBB2BC675D34E945FCC367BEA07DB57EE11E6B5
            E8EF542751327BAC30B0A52BEB11D04475A55AFAF9C50D3746FC6EDBF40B52A5
            8040C3573F4B3C7EF32AFD976DB93946994E021A404FC008D0B6B65EEBD48D5C
            BBAF753A5C455AAD30F32A273F33BE437FD4098DD26D27753D64681DFD734B3A
            5B9894A04E09758382979C6CB6D9F82D6931A2589BAF21A1B18C8297D1386FE5
            673C07CCFC9657D97ED11786B2D159759ED25E9855537F23800D6377FAE503E3
            1B46B2E4C225DE9E50E2B3B89F2039FDFF0084419D83680D955D57438D82B018
            906958E438AD63E3847D913BD0EFC936AA5C4F070B20A7F695CBF18F9D74A6B9
            B57A592C92742923F122F3E77762DA2BC9E4446DCDC6E56EDC552350A8AF74FC
            D33F3681F89F898A5C3CE11C32B6ADF5D50FA893371BFEFA949C51B616063720
            908423155C48A04FA8D5AAEDC8A325A64F7CF4F3FDD156A8CD8929471FFA4061
            23C5479452245F95A1D1A72E1AABC1A65A69730EB8AFA2DA4124FDC4FD912544
            D31B4CC05EE3837ACABD1F31A643D8B016DADA9A9A35B727A674B7313557C4CC
            F149FD1CB20F7507CD6A19F720F8C42C8BAB546FB9ED4ABEAAB77CF652271E22
            5DA2721A613C1B47C12067C4E4F58B9F669D1AA86BB6B1D06C29705324E3DEB7
            547B1C19926BBCE9F7A80DC4FEB2D3D23EBCD0AD1E1A3F64C54577C43CE7F171
            CFBB2EC513513B626BA579C062B61FE8D7D0C774F3499ED49AEC8F6359BD8A5F
            602D385B54F467B1F76F925CF3050624A5EF5424A296D2BC1C77F21FF1E51713
            4D53EDEA3B72B28CA25E4E425D2D34D20602108480948F800231D3AE4CD5AA05
            646F3D32E7003C49E03DD1B4DB751EED4EDA48FA4EF2FA95CE69DEEAFAB7D64B
            967E9DC15C163D342DE5D4DD4706FE6DBCFD6EA7ECFC62F42711E5A749374E92
            6A51BE4DA40CF89EA623CED9FB5250B41B4F67A8F48AD37FC39AD4B2D9A4CA35
            DE7658281499A5F44A519CA73ED2B180405624E8299B6752863B3CCF5AC17092
            D2AAD58C5E49B8757DE2A1D7A47B69473512F7FEE376BCE036EDACF9F9416857
            09BA88C850E1C375A1DD1FAC57E0221800544240249E000EB1F4F3CF4CBCE4C4
            C3AB75D75456B5AD44A94A2724927992633FEC89A3A9BE6EC55ED5C637A8F6FB
            892D2149CA6666B9A53EE47051F3DDF38D67482DB86C6A396D2AA3CD68CB79D8
            D1D670F15D36868D9470B608F6789DEB3EECA7A1074FEDE6ABF59A71FE145710
            92A4AC77A51838296B1F449E055F01D225A52A98C51E48363777B1BCEACF53FB
            A29969D2032CFCA2FA7E71D186C1FA29F1F8C79EEAAD924D2E556401FA650EBF
            ABFBE3E796D6BA06CBA4B6B6334BD16EE1FA5A3761DC3B558A97BAB6614B0F44
            665782E1AEAAA6E99797514CB20F01F5CF898A34211CB6BEBA6B4677544E6F71
            F0E038299861640C0C60C12108A6D6AA7EA2CF64D2BE79C1DDFD51E3162189D3
            BC3199957D8D2F3AA179EB5585344C9492B2E9E0A50E9E43CE3A25E4E428922E
            D6EBF34CCBB52CD979C71E584B6CA00C95289E031F7473252F2746917ABD5B98
            6D86996D4F38E3A709690064A893E5107F68ADA2EA5AA75172DDB71F7E52D695
            7084A33BAA9D503FA473F57EAA7E278F2DF3463462A7492A7DCA8B9B137F324F
            90DE4EC1F255CD33616EA33B55C9AFBB5954AEB7262D3D349A7A428C32DBF514
            1287E73A108E45B6FF00AC7CB9446B844BDD927608B9359C4B5F7A9899BA0D9A
            1495B0CEEEE4D5513CCF679E2DB4796F9193F479647D416068ED1D874E28ECE8
            EE1B4ED277B8ED3FD0285ACAD8A92332CEEB87DE4B05689ECFBA9FAFD5F344D3
            EA0ADE65829F5CA8BE0B7272893C8B8E63193C7091951C1C0E071B3DD9E3608D
            24D14664ABF70CA35775D8C61E54FCF34152F2CE8E23D5D93909DD3C96ACAB3C
            414F003245D57AE85EC99A74D267974DB668922DA8495365100BF34B03D969B1
            DE716AE19528F3395280C98D71ED11E90CD53D5B5BF6F584E3D665B2A2A494CA
            BB89E9B49CFE95E1EC271F4118EB92AE18DA0321A4C5F8B96A4EA9B42DE71653
            8D48B7EFEDDBD43B54E9DA076E1D1CD0733145F5DFE125D0CA4FFC914E7527B2
            5F40FBDC52D78E30A5638EEF119D686BC6D77ACDAFEE3D2573D77E4FB7D6B0A4
            50E9C4B52B80729ED38EF3A4703959232010046155A94E294E38B2A5A895294A
            39249E64C552DAB56E3BC2A6DD1ED8A2CD54A71C3C1A976F7B03C49E491E6702
            306AEBEE617CAE0D60CF1B801C4A9CB3EC3A6A1B9D76B3B79F96E54AE5CE2E3B
            2B4EEF3D44A8FC9967DBF355071382E2D09C34C83D56B3DD48F79E3D22506956
            C4B292AA97ABEAA543D6DDE0BF9264964360FD575DE6AF308C71EA4739736969
            BC9D229CD53A914A95A353DB1DC65864207BC247E263935AFED2E2321A4B0223
            5127EEC983B70BFC06E2A65EE642DD694DC1448D35D87E9D2BD9D4753EB4A9C7
            78114EA79286C1F05BA7BCAF72427DE625258DA4745B529E29F695B32545945E
            0ACA1A0853A7C547DA59E3CD44C64991A35329680B6DA495279BAE1C9FECF847
            5CDDCB4994C8F58ED543E8B437BEFE5F7C68968C55969FC7D25ACE6FEC075583
            B36F75FC547BAD17C87569597F15E493B3A9EC80669C5CC2BA8F653F60E3F7C5
            5E5A9F2127FF00369469B23A848CFDBCE2D5A95E33EEA548A634DB008C071C4E
            FABECC81F8C501BA8579D5389A954DC984AB05247771E230384459B7EC1B25B7
            50441CE1B85DFEE22F5E0A0ABA91AD33EEE1F4182C94F4FC8CB9F9F9C65B27A2
            9C00C747CBB47DEC7CA0CE7F6B8463B844749ED02A49F870B40E249F4571B62C
            7FA9C56417E528B5904ABB07947E9B6A0543E222C0D40D38A45728D3344B869A
            D54E9136375687539DD3D0F9287450C71F08E12548214851491C4107062B54EB
            91F692652A60CCCB2C6EAB7B8A80FCE31DD6ED05B0E06A19C8CC316C8DD8765F
            91BBBEEE0AEB2967A3C6376B3771F92D64EBFE87547472E41EAEA5CD502A4A52
            A9F3279A71CDA5FEB27C7A8E3E20632A75467E915095AB52E6DE949D92791312
            F30CACA5C65D428292B491C4104020F888DA3EB3698D27506D2A8DA53A96DC66
            75A2F484C1192CBA3D8583CC10781F2247231ABCABD267E85559CA25525D4C4E
            483EB967DB50C14AD0A208FB4477CD00D2896DDA57D2D69FEF10DC1DFC4363BB
            76F7ED592E0D70D61915BA9D9035F18DA0747A42E49D99695705308A756D94E0
            11328030E6EF44B89C281E59DE1F4481952E5AECCD190DFABCB2545DC80B51E0
            923CA3539E8EBD634699EBCCADB3549C2CD1EF748A53B93DD4CD64996511E6B3
            D9FF00D646DAEE3924D4292F36065681DA20F811FF00063A8CB24B351B8C46E7
            81E5EAB9ADA5431D057EAB8731D88EA3E8563F9FA94E54DE0F4E3A56A030918C
            003CA2FAB569824296852861D98F9C5FE43EC8F3512D6A37ABB738A2A9A2E242
            9257C1233E5FBF31718000000E02306C7B325864355526F7118637F6DEB1EBAA
            D92344310B805CC2108D89452421082242108224211C138822EB999866559726
            661D4B4D3492B716B561294819249E8008D2F6DA1B46CE6D05AAD30ED366D46D
            4B7D4B92A2349384B89CF7E60F8A9C23E09091E24CDAF493ED009D3DD356F4A6
            DF9E28AEDE6DAD135D9ABBCC53470709F0ED09DC1E2039E11AA588BAE9B1E4C7
            6ADD7462CE0D69AC9062706FCCFC97AA954AA8572A72B47A4CAAE667275D4B0C
            3481DE5AD470046CB767CD1795D34B4E52D996434E5526F131559B48CEFBB819
            015CCA13C923DE70093180B62DD1D6CB6E6ACD7654A96A2A97A3A16380C1C38F
            0F139EEA4FED7962795BB494D364C38EA70FBA02964FD11D131F3F69A5A8ED27
            B53F02A63FDDE137CA46D77EDECF3BF705B5D4D47BA45ADFA8E4BD6049D1A9FD
            10CB09F893FBC98B0EA9527AA936A997780E484FD51E11EFB96B26A132659851
            F5764FF4D5E31458E59A576EB6B1E286930859861B48F90D9DEBCB3A90C4DE5A
            4E91484211A629448F975C432DA9D59C250093EE8FA8F354D95BF20F34D9EF29
            3C3CFCA2E44039E03B2BD7AD00900AA24A4BBB5C9E54E4C821841E5D3C93FBE3
            016D57B43AADA65ED32B167BB3A9BA82DD4E6D9E72AD91FA241E8B20F1238A47
            2E278658D6BBEA634974A6A15EA5B7BD50DD4CACA129DE097DCE01C23F578AB1
            E40441FB2B45356356EA8E4F485166CB732EA9C99AA54379A67789C9256A1959
            24F248278F41C63B06825874356E75BB6B39ADA684DCC0E2002E1B4DF9DD861B
            4F5634D4CA5C755B92C70724E4F127998CF9A29B285D1A80B97AF5E087A896F2
            D21D46F0DD999B49E237127D9491F48F43C01E6242E8DEC9366D86E3152AD342
            E5AF8214971D6BE61857F8B6FA907E92B8F801C624399292A361752299899232
            99641CA53FB647E02364D23F699255B1D0583CD60C1D3385C07F20CC9DD813B8
            6D5884B63203B13B95B56269D5B7655018A55BF4E97A45218E6A4A7BCF2BAA89
            E6E2CE399F0F2C47B6E9BD2896B512667EA13CCD228F2A379F7DE5E0ABC378F3
            24F448F7718B075A7682B4F4B6483F5F9CF5CAA3A9224E952E4768A18E048E4D
            A39713CFA66203EAA6B25E9AB95554E5C73C5B926D6552B4E6490C30390E1F49
            58E6A3C789E43846A5A33A1F686943CCED2E642EE94AEE9C9BC3781EEDE4E4BD
            2DBCDF267BB60F52B2B6B9ED715ABBCCD5B1A72B7E9545565B767B25333369EB
            BBD5A41E5C3BC473233888DE4E4924E49E24C720124240249E0044C1D953D1F7
            76EAE2A46F8D526E6ADCB454A4BAD4AAD05B9DA9379CF75278B4DABEB91920E5
            23042A3E86B074768AC48051D9D1EA8DA7693BDC769FB0B12B2B62A4672B3BAE
            1F792C05A2DA03A9FAFB5F342D3CA0AA65B65481393EF6512926951E05D73071
            C0121232A383807112E359B41F497626D0A7EA3F37736A6DD4834990A8CE3692
            8912A00CC3D2ED1CF67B88C84ACE57BCB4F100911B07B2EC5B3B4CAD997B5ACA
            A14A51A91229250C309DD48F15289E2A51C71512498D3D6DB1AF4F6BB6B4D426
            A9F33BF6DDBA554BA32527BAB424FCE3DE65C5E483F542074CC6CB242CA58EF3
            8B8AD6A96D09EDBABD46F3626E246D3BAFEBDDB9600112F361BD3D75B6AAFA95
            3CC6EA5EFF009369E48E2A00853AB1E59DC4E7C42BC222ADB56F54EECAFD3EDA
            A333DACED4A6112ECA7A6F28E324F403993E00C6D5348AC0A7DA742A3DA3209C
            CA51E5D095AF18ED1638A9447EB2B27E31C7BDA75AAE6514762D31F8B526EEA6
            0389ED38755EB6FD61134C8EC82C8B20C8A2D00AD5C1696CBAAFDA23FEE11627
            13C4C5E1794F7652ADC820E14F1DE5FEC8E9F6FE1167C70CD319A364F159F0F4
            61681DA6EF900B1ECC6B8B1D33B371484211A6A9448A7D45589E904E7F9427EE
            8A8452E6CF6B5C94687F26852CFDF1954A2F793B81F25723CFB0A887B78B6817
            75ACE0C6F9A6BC93EE0EF0FC4C45FE3D39C48FDB96A2267532914F4AB224E909
            2A1E0A5BAB3F804C47AA5C9AAA35493A7A06553530DB207895280FCE3EBAF67C
            C73346A903BF6DFDE490A3E537124AFD01D9EB53968D11C73DB553A58AB3E3D9
            273146B597B970D41A1C9457C3DCB8B8E8D2E6528B232A463B19669B23DC803F
            28B52D15F69703CE73DF4AD5F7C6FB683B56AA98713E4B94D38D68A63C3E6AFA
            8421134A3923E56A094939E51CE44411F4886D70AB3A9D31A13A775009ADD45A
            1F2ECF32BE3252CB1FF374E3938B0467EAA0F8A8116E595B13759CB2A8A8E4AE
            98431667C06F58736FBDB117A9F5598D1CD38A90369535EC54A7987322A93083
            ECA48E059410318E0A50CF202215F0021121365BD9F4EA154917C5D92CA16ED3
            DDF996169E13EF0E9C7F9349E67A918F1C6996FDBD4D62D23ED0AD75CD6ECDA4
            EC68E27EB92EA543451D1C42088603C78ABBF652D9CC4C193D52BE24BB994BF4
            691751ED754CC2C1E9C8A075F6BC2277DB76FF00A9A44F4EA3E7D4328491EC0F
            DFF84796D5B7508437509968252903B06F18000E471F8454EBF5C452D9EC9921
            532E0EE8FAA3C4C70192AA4B4E676925BA6E03F2D9B1ADD970DA4F89C7AACD5D
            43A677BAD3F69FBF15D570D7D34E41959520CCA8713F5078FBE2CA5294B515AD
            454A51C924E4931CB8B5BAB538E28A94A3924F3263E639A5B96DCF6D54728FC1
            A3A2370F5DEA4A929194ACD519ED29084522B557F55065258E5E57350FA23F7C
            454103EA1E18C59AC6179B82F9ACD67B1CC9C9AB2E9E0A50E3BBE43CE3A25652
            4A8724F576BB32D4BB72CDA9E71C754021940192A5131F5252729489476B55A7
            DB610CA0BAB5BAA012D240C95289E5109B68FDA3E7353675CB56D4987A5AD797
            514ACFB2A9F583EDABF53EAA7E27CB7AD19D19A8D23A9F71A1E6C6DFCC937701
            BC9D83E57AAE699B0B7518BEB690DA42775326DEB4AD37DC97B5E5DCC2963295
            CFA87D2578233C93F13E0302422716C47B108BC7D575A35AA9E652D696066697
            4C9A211F286EF27DE078A581824038DFC03EC7B7F535856152D8F4ACA0A066AB
            47793B493B49FBC141D7574745199A63D5BCF00BC5B1C6C614EB829835E75F10
            D536C8A733EBF25233DF3689F6D237BD61F2AC04CB803207F299FABED587B646
            D713FAF35CFE0659AA34FD3EA23C13232CDA7B3F5E5A06E87DC4F448E3B88E49
            1C799E175EDCDB632B562A2E6936984F966C6A539D9CD3EC0DD1557907031FE2
            118EE8180A3DE391BB88771332BDAC1C94796D3BD46D0D2CB5327BF5674BF4B7
            F68F54E5129F67BD937E5B625EF5D519471B927025D92A4AB295BC93C42DEE45
            293C3091C4F5C723DFB2BECDBF28195D4DBFA9EAF5707B4A4D3DE463B539E0FB
            893C777EA83CF82B96333C6DCB712C2533F3EDE5C3C5B6C8F63CCF9FE11C5B4B
            34BEAAD1AA758760BAE2309251FA77B5A77EC246DC06D226669594CCE524EC1B
            D52EDCB21A6651964CBA246499404332ECA020252390007048F28BB64E974F91
            4EECB4AB68FD6C6547E278C74D5AB7294A40ED495BAA1DD6D278FC7C0459F50A
            FD4AA0A3BEF96DB3C9B6CE063F38D066AAB1B457E1B5BCA4DB4E66FE24E5D43B
            946B5955697389D56F87D55F0F4DD399516DF999742BAA56B483F7C52AA56DC8
            545A33121B8D3A78A4A3D857D9F888B2A3BA566E664DC0E4ABEB6D5E479FBC44
            2CFA634D68030D6D282C3B8E2388C33EE594CB31F073A292E3E0B04ED35B39CB
            6A253262BF42A7A25EEDA7B7C37709F5E40E3D9AFA1563D957B8138E5009E65D
            9679C9798694DBAD2CA16850C292A070411D0E6370B3F3ACD6A4FD61C425B9D9
            7037F1C9C4788F746BD36C7D3897B3F515BB9A98D6E495CAD2A616803096E652
            40700F2502957BCAA3A57B34D2531D4FE05249AF1B86B42E39803361EAC70D97
            1D842CC05CF6EB385C466B23FA3735FA774FF54D3A53579B06DEBC97BAD25678
            4BD4129F9B527C02C0DC23A9DC3D38ED6E69C71B60BCD8C947788F10398FB23F
            3D749AA4FD0EA9275AA54CAE5E769F30DCD4B3C838536EA1414950F304031BF4
            D37BC25B5134FADDBDE55B086ABB4C979EDC1C905C402A4FC0923E11F4151485
            EC31DF92D0F4A29045336A5A3A581EB1EA3C95C6CBA879A4BADA814AC0524F88
            31F6AE478C512DD985255374A7324C9BAA08FD8278459DB48EA80D1DD13BB2FD
            69C4267646416DD3C2B92A6DCEE33C3A80B5024780319304E258449DFD6335AD
            F20E33085B9922EEDC96A9F6E7D597B563688AFCC3335DAD2ADC22854D483DD0
            8649ED15EF53AA70E7C374741186AC8B5676F7BBA9369C8643D539A6D8DE033B
            8927BCAF82727E11467DF7A65E726261C538EBAA2B5AD47254A272493E398933
            B0FD85F2A5D754BFE71BCB14767D5257239CC3BED287ECA011FF0059E51A3695
            5B42C5B2EA2D171E7341BBF98E0DF121759A4A76C11B216E4000A7269C5B7214
            9664E994E970DC951E59B618474484A77523DF819F7C55AF39EDE75AA7A15C11
            F38BF79E5F77E3154B7A5914EA287DD012560BCB3E58E1F745993B32B9C9B766
            9678B8A2AF8748F992D390D9561474C4FC59CEB38EDBB3F41DEAD41FDEAB1D2F
            E96E03EFBD7442108D014C2EA9A7C4B4B38FAB92124C51E98EB14DA54E576A0E
            0421285BEEB8A3C12DA01249FBCC77DC4EA8B0D4937EDCC2C0C797FDF88C4FB5
            8DDDFC0BD199AA549BDD9CCD7148A63641C1ECCF177ED40293FB51B158B66BED
            29A1A08FA533C0EA68CCF99EC5709E4E1BF7A83DA8375CC5F17B56AEB9A5A94A
            A94DADE4E7E8B79C213F04848F84655D89F4A5BD5BDA1EDBA4CF4A098A5D1DCF
            96AA0852728532C10A4A55FAAA70B6923A8511D6304C4DBD9B2B8C6CCFB24DED
            AFEA4B6D5D179CD7C836DA9C482A1B81402D20F301656B3D0F629CC7DA9414D1
            D3B590B05CC6002EE0060B5DB5257B29CB63E93B9A3ACFA66AD6F48B6BC2B53F
            580D8745990AB7EC9DF934EE2B297E78FE9DCFE6E0363F6147AC45490919BAA4
            F4BD369EC29F9A9B752CB2D24654B5A8E1291EF263E26262626E61D9B9B796F3
            EFAD4E3AE2CE54B51392A27A924F38915B18E96FF09AF07EFF00AA339A7DBFDD
            960A1C1C9B50E07DC84E4FBCA6227492DB8EC5A09AD29FF48C06F27068ED3705
            93454ADA585903367D92A5E6846973161D9D46B29ADC53AC361F9F751C96FAB0
            5C20F519EE8F2023305CB52452A94A42084ADC0508C7D14E389FB23AED3A6894
            91336E270E4C711E48E9FBFEC8B36FDAD7ACF6EA42BB83E61A1E3E27F1FBA3E6
            F74F359F66BEAA737D4D5BAFBF6DC7D01BF812AD86FE215A231D062A15092665
            F9AA93838B8BDD4F90FF008C46B9B5DEEFFE1C6ABDC35D43C5C9713465658E72
            3B26BB89C791DDCFC62776AEDD2BD39D1DAE57187BB29C449A99965038299877
            BA823CC1567E11AD3E2789398DD3D91599CA4D556B3861846DEA1713FF001F15
            2D56FD67DC12117ACA5A4DCBE8F546FD9A6FE766ABF2B45922A1C3712C3AF4C1
            1E6089619FD6578C5951DC88B96131E1F7DDB0DCA786C414A32DA48FCD2871A8
            D69F7127C529436DFE29544A7BD15BA249A1C301671F6460DD93291F27E8DD9D
            2DBB854C072655C39F6930B583F611F6466CBD1799F651F55AFC4C7CA9A4151C
            B3ED7A8FDD286FFA5C7E4152F17D544DDC0956F42103CA39A8524A994CEFD42A
            0E9FAE940F86635A5AC351155D54BAEA015BDDAD5A6707C82C8FCA36534A792D
            D366A79C21214B71D24F40046ACAB13C6A7589EA91CE66E65D7F8FEB289FCE3B
            DFB1FA7BEBAB26FDAD637CFF00F554559E75CBC8952927792A20E08C83D238E0
            2119D3664D027B53EB89B9EE4957116BD31D1BE08DDF5E78710D24FD51C0A88E
            871C09C8ECF6C5AF4B61D1BEBAB1D731BDE4EC03793B16281AC6E0AF3D94F674
            357725B53EF99050926D49769126EA783EA1C43EB07E80E1BA3AF3E58CCB8B86
            E0A3DA9459BB86BF3CDC9C848B65D7DE70F0481F89270001C492047A5C729F46
            A7A9D75C624E4A4DAC95288436D3691E3C80004405DA476809AD56AC9A0DBD30
            EB56B4839F329C1499C701FD32C1E38FAA93CB99193C3E6FA5A6B4FDA9DB8669
            896C2DCF731BFB46F71F138E42E5904889AA4DE826A1D67582B974DFB3085CBD
            1655F452A912BD12948DF716AF15AB79B27C3381CA24EBA3E49B5F70705F6383
            FB4AE7F8988F3B25DAE8A368F5AF2A1ADD7AA6573EF1C7B45D709493FCC081F0
            8CFB7A4CEE312F2493ED28B87DC380FC7EE8543A9A8AA2D2AAA56EAB23F84CBB
            8736FEB24024F6A8FAB06596284ED379EC56942108E58A55210841174CE4D372
            72EB9873924701E27A08A2D1E51D9F9A55566C6520E519E44FEE11F35075758A
            8A69F2EBF9A6CF788E59EA63176D45AC08D2DB2536E5BD3496ABD5B6D4CB1BA7
            2B9663938EF9120EEA4F89247B31B3D9164D457CF1D9D4A3E2CA7FD2DDA4F662
            55F71E423E2560ADADF5B45ED5FF00E00DB936A55128CEE665C42B099A9B1907
            DE947103CF27C0C477C78472A51528A944924E493CC98993E8EFD9755A9F788D
            5CBCA9C872D6B66607A9B2FA7299F9F4E0A7BA7829B6F828E78156E8E3DEC7D7
            9A3D614162D14767520C1A313BCED71E24FA282AEAC651C2E9E5C878F05273D1
            FDB2AA747ACF4EA65E725BB785C92E3B369C46154E92560A5AE3C438BE0A572C
            7753D09326AEDAF7A93469D2ABC3EE8EFA81F613FBCC552B354668F24A985715
            9EEB68FACAFDD18E54666A33654779D7DF5FC4931276C577B9C42920E93BCBD4
            AE7D007DA33BAAEA32FBF00BBA954C7EAD3899560601E2B57D54F53192A46498
            919644AB08094206079F9C78E81466A8F261BC02F2FBCEAC753E1EE11548CBB1
            ACC14316BBFA673E1C16157D59A97EAB7A23EEF51B7D21955552F656BA929514
            FAE3D272A7CC2A61071F7469AE36EBE935794DECC532D8270ED6A4127FA4A3F9
            46A2A2AAF3F17B16E5A2CDBA889DEE3E414EFD8869819D27989C09C2E7AAEF71
            F1094A123EFCC4AFBC5D0CC8CB4A238052B38F248FED111BB6306529D18A09C0
            F9D9F9951FFDA143F2890B7AB8553EC359E086B7BE249FDD1F27690D496D45B1
            36D74819D8091E416C12B75EA216EEBCAB76108472D52490847C3CEA58656F2F
            D9424931E805C6E0831C1516B05750A8B34B6FD949DE59FC7EC1F8C60FDB3B51
            956BD8B2B61D2DE0DCDDC270FE0F79328D9191E5BCADD4FB828758CE5426CB8A
            98AB4C100AC9C13D07327FE3C235D9AF5A80F6A46A7D62BA1F2E4932EFA9C827
            3DD4CBB64818FDA3BCAF7A8C758F675610B56DB6178BE3A61AC78BF678E3FE55
            ED53B5008C6C58F6369FE8C9D0E16669A4E6AE56A5F76A9782BB3920A4F16A9E
            D9EE91E6E2F789FD54A3CE35CFA29A6151D64D52B774E29AA5B6AAC4E25B7DE4
            8C9625C779D73F9A80A3EFC46F768141A6DAF4290B728728895A7D3259B94956
            53C9B6909094A7EC023EACA08AF7190EC5A2E9456F2713695A717627A87A9F25
            45BCA75D794CD1A55254B74852D29E67C07E71ECB72DB6E9681353585CD287C1
            1E43CFCE3DD23496E5A61DA84C90ECD3CA24AF1EC8E894F962231ED8FB6C5074
            1A9CFD9164CC4BD4EFC9C64EEB78ED19A5255C03AF742BE652DF3E00AB09237A
            96D1B797756D567FA46E1B3B7C96B30F2B521B474A33CF8EFEC55ADAEF6C5B67
            674A13943A3A98AB5F33ECE6469FBE0A2552AE01F98C71091C4A53CD4401C065
            4350F795E573EA05CD3F785E35999AA55EA4E97A6265F56F2944F203A2520600
            48C00000000008F35C571572EDAE4EDCB7254E62A354A8BC5F9A9A7D7BCB7567
            9927EEC74022ADA79A77736A75C8C5B36C49971E73BCEBCA04352EDF5716AE80
            7DA4E008C3B42D08E28DD3D43836368BC939003695BED9564C766C770C5E733F
            21C1792CBB2AE4D40B825EDAB5A9CB9C9C9839EEF04B68EAB5AB92523A93F898
            D9EE8C69953ACAB669365535A4F614F642A69D038BCE9E2E2C9EA54A27DC3039
            08A2687685D074D28CDD0EDF974BD3EF242AA15271185BCAF33D123A247E3931
            9E29D4C94A4CB766C803865C70F351F131C02DAB665D3CAC6B621AB4313AFBCE
            064236DDBBC8137E270CCACAA6D2B0B1BD33E0BA2BB544D26472DEE8757DC693
            E1E7F08B054A52D456B24A947249EB1EFAE544D4EA0B7924F648EE363CBC7E31
            4F8E5BA516C1B56B0861F86CC1BF33DBE572BF414BEEF15E7A473484211ACACF
            5F2EB8965B53AB384A01262814C617569F5D4A653F368577527967A0F847B2E1
            7D6259B946BDB985EEE3C47FDF88B0F5E3503FB91E94CED469EF04552653EA34
            F570C87DC49F9C03AEE80A57C044F59345355BE3A6A71F16676AB780DA7EF62B
            C1DC9465DB4A8FBB5E6BA2EBF52774B6D69C50A648383E55790AC0989849CF65
            C39A104027C55FB2098C463EDD75D7DD5BEFB8A71C71456B5A8E4A9478924F8C
            64BD07FEE4D47BA537B6B24C2A6E894321E62832CDF693158991C50D11ECA1A0
            7056A59008EE8DE24E3EBFD1DB069B47E863A0A6C866779DAE3D7E02E0A26797
            51A5E413C02949B0D6C38C5D6CC9EB46B45350686026668B47980409C0388989
            80703B1E452839DFE25437701597F692F48AD87A672EF59DA2CDC9DCD7035961
            53893FF26C86EF0E053FA750C6025242473DE38DD30DF686DB7355B5CD4FD024
            663F82B6714762D5169CBDDED5BC11F3EE800B99071BA3080001BBCC98ED1B29
            A811375211DAB5F6D912574BEF3689EA60C875AB9350751EF6D54B9A62EFBFAE
            29BAC55264F79D7D5C109E88424775091D1290045BCCB0F4CBCDCB4B32B75D75
            41086D092A52D44E0000712498BD74C3472F8D59AA091B669AA12AD91EB3507C
            14CBB03CD58E2AF048C938F004C4E9D11D99ED1D334B2F48C97CB17091976A4F
            A065B24710D0E4DA7CFDA39E27A473FD27D39A0D1E3C87E6D41CA36E26FD9AC7
            679EE0B628E36C6DB860D0A39E926C6772DC4A66B3A92F3943A710169916F066
            DE1E0AE8D0F7E55D3039C4CDD37D21A059F486E8F67D0A5E9723CD6EEEF7DE3D
            54A51EF2D5E64F97011912936ACA4980ECE00FBDCF07D94FC3AFC63DF53AB49D
            259DE795951F61B4F33FD91CA6D2369DBE0D5E91CFC9C231E4DA6E68EBDE7BCE
            E2325832DA379E4E945E77FA2E9A7D0E9B4841782429691C5D731C3F7453EA77
            84BB04B54E40797F5D5C123DDE318E754F58ADBB2292ED6EF3ADB5232A3F412A
            83BCEBCAE896D038AD5F70E6702210EADED717C5F2EB94BB416EDB94521483D8
            AFF8DBE0F55383D8F7231CF893C30B2296D2D201EEDA3D10869C606570B87F94
            6D3DE7790AA8E82F3CA551D676E52F353F68FD3EB0DD725EEBBA92F4FB5FFF00
            0E93F9E79271900A13C104E7E911CFC2234DE5B73DCD3AF3AC58D6B49D3A5812
            1B989E517DE50CF051427094E474CABDF1181C5ADD714EBAB52D6B24A94A392A
            27A93D4C7CC742B2FD98D9148796B42FA8976979C2FE0DBFCC959E1DAA35582E
            0B22D77683D69B9665B7267506B12E52B25B6E41F3289193CB0D6EEF796F6636
            396148D7AA36ED1A5AACB2E555520D2A6D6BE04BA1B0559F3CFDE62076CA1A50
            7506FF006EBD54932E512DD52265E2A4F71D98CE5A6FCF88DE23C1383CE365F6
            7534B2C2EA0EA705EEEB79FABD4FDBF8469BA7749675A16AD358543135A2305D
            216802E06EB9B80DDE615A9E734F09936EC56938DADA714D389295A094A81E84
            47CC7B2B2B6DCAACD2DBC6E9755CBAF898F1C70BAA89B0CEF8DA6F00917F5159
            B1B8BD81C76A42108B0AB5CBB39D9B2DCBBA49417308FD5247E788823B6A59CD
            D0353A5AE3966421AB8A503AB2060179AC217F1DDDC27DF137EB0E766C3473C4
            BE8C7DB988DBB784830E5A16C551491DAB15275849EBBAE35BC7EF6D31D2BD99
            D7C949A434F8E120730F55D78F10151230065E143AA454A668D5692AC4938A6E
            624661B99656938295A1414920F4390237FB6457DABBACCA15CEC90A6EAF4D96
            9D071CC3ADA57F9C7E7DCC6F236479F7AA3B3369BCCBEA52949B7E559CAB9E1B
            4EE0FB9223EBBB3CF39CD5A3696460C71C9B4123EFB95FF6CBFD919BA4139326
            F28233F509E115E1169C8BBD85EB34D8E4F023EE062ED8B96649AD0967ED25BD
            C70F05A955B35640EDE01EF09084224562A42108224210822479AA55093A5484
            C54EA1308625651A5BEFBAB384A1B424A94A3E400263D3117BD223AB7FDCD367
            B9FA2C8BE5BAB5E4F268D2DBA7BC864F7E617EEECD251EF7531448F11B4B8EC5
            7E969DD5533616E6E372D63ED1FAC137AE7AC3706A03BDA224E6A60B14C65678
            B324DF759491D0948DE3FACA316EE9758550D4ABE69768C825589B782A65C1C9
            9974F17167DC9CE3CC81D62D489A3B0FE9CAE9F6F5435167A5F0FD5DC3252048
            E3D820F7D43C94BE1FF57E71CD74D2DFFECFD9135683F10F359FCCECBBB3EC5D
            729E16C6D6C6CC001E0A5869EDAB234D96939090954B14EA4B2DB0C349184809
            00247C008B92EAABFA9CB7A930BC3CF8EF639A51FDBFBE3D922C3343A40ED4FE
            8D3DA387C55FF1C22C69E9C727E6DC9B77DA70E40F01D047CF568CE7472C96D3
            03F1E6C5C768BF3F41DA561C4DF7FAA32BBA0DCBEFC579E10847365389084208
            9084754CCCB128D179F702523EFF00211535A5C6E6E6805F8055196B69DAF4AB
            9F312EFB49584A9B780393CF3823115994B2C34DEFCFCD21B6D03D9687000799
            E5F645A56CDED3B2754712C4817E55D484A9B0ADD29C1F6F3823C7847D6A36A9
            512D8A34C57AEAAB334CA531C82D5C5C5744848E2B59E8911BBD1535954F4D18
            96374B507011824DE76603B37F52C0A98AB44DA8080DDFB55C750AF4852E5D72
            D454A18692925C9951E381CCE4FE311135CF6C191A12DFB674BDC6EA152EF21F
            AB2805B0C2B97CD03C1C573EF1EE8E1ED71C61FD72DA86E5D4E71FA05B65EA3D
            B246E1642B0FCE0F17543924FD41C3C498C1A001CA3ADE8DFB3C7D539B5FA420
            61D184741BFCC0604F0EF2725531AD845CCCF69DA57AEA955A956EA0FD56B13E
            FCECE4CACB8F3EFACAD6B51EA498A8D97645D9A89714ADA764D066AAF569D56E
            B52D2E8DE51039A89E4948EAA3802329ECE1B246A6ED1F52ED6892FF00245B52
            EF06E76B936D92CA0F328693C0BAE608EE838191923233B68D0CD9DB4CB67BB7
            8D12C2A3EECC3E9489DA9CCE17393853C8B8E0038672425202464E0476AA5A2D
            668005CD1F78282B52DD8682F6339CFDDBBAFD1601D957D1E769E96991BEB56D
            B94B8AEC6C07999152439234E591D01E0F389FAE46EA48CA4640544CB4A12848
            4A40000C000708A24F5C493368A552807A656ADD2AFA2DF89F3C47BEA55491A0
            D2666AF589D44BC9C830B98999870E12DB684952944F80009893A69213ACC872
            6E678F5AD0EB66A9AA7896A0DE4E438701B028B7E90FDA08E93692AAC9B7EA5D
            8DCB7A21C936FB25E1C9791C61F778714E41ECC1E795123D9E1A8B8CA5B4B6B4
            CE6BD6B056EFE74BA9A7ADCF55A4B2E7B4CC936486811D09C9591F59662CFD3D
            B2EA5A877952ECFA52145EA83C10A58190D3638AD67C92904C435A35B1C4D7D4
            4A6E630124EE03125743B1ACFF0070A60C3D2389EBDDD8A48EC4FA52975D9AD5
            6AC3070D95495292A1C09E4EBBF0F607BD5E513EADEA726974D0B7404B8E8ED1
            C27A0F0F80FCE2C8D32B2A9941A753E8349944B34CA330869B401CF1CB3E249C
            A89EA73E31775D953F5593126D2F0E4C7B583C423AFDBCBED8F9AA4B58DA3535
            3A535839A2F6C40EC68C077F9972C8AD7199EDA38FB55B1579F55467DD9927BB
            9DD40F048E51E2842391D4CEFAA95D3486F738DE7B54C31823686B720908422C
            2AD22914D3EB5579B9BE6940ECD3EEFF0081F7C7B6A93824A49C77E911BA81E6
            628352ACCBD9563552E89E20264A55D9C567AEEA7291F1C0FB624A9207BE3218
            2F73C868E249575BCD8CB8EDC140DDA86E04DC1ADB712DA5EF3720EA29E920F5
            69212A1F056F0F8453F672B51DBDF5E2C3B65B68B8272BB285C00670D2161C70
            FC10851F84583519F9AAAD4266A93CE9726671E5BEF2CF352D6A2A51F8926261
            7A2EEC0FE116B9D42F99863798B5294E96564704CCCC7CD278FF00932F0F8C7D
            B36259E282920A16FE86B5BDC00501694E29E9649781EFD8B6A352784B53A61F
            CE0A1A511EFC708B3EC641554DD581ECB47EF222BB784D097A329BCF79F506C0
            F2E67F08A75852E4266A648E04A5B1F0E27F1119D56EE5AD68621FA413F7DC17
            3A807274523CEDC15DF0845BBA817E5B7A6767D56F9BBA7D3274AA3CBAA6261C
            3C490392523E929470903A92046C24DC2F2A31AD2F21ADCCAC47B626D334ED9C
            F4E1C9B9153531765682E5A8928A230957D39858FA8D839C755148E4491A62AB
            556A55DA9CDD6AB13AF4E4F4F3CB98999879654B75C51CA94A2789249317D6BE
            EB55C9AF9A9752D40B89D712879459A7CA15E532528924B6D27A0E649F152947
            AC5A966DA35ABEEE590B56812FDACECFBA1B467D940FA4B51E8903249F28D7EB
            EB58D6BA694DCC682493900332574DB1ACC1674373BA6ECFD3B15E7A09A353FA
            C577A64165C628921BAED4A69238A51C775B49E5BCAC11E4327A60ECD2C2B329
            D212129232324895A5539B4B32EC21384E13C80F2F1F18B4345B49695615B323
            6650D3F352E03D3B35B9853EF1002DC3E670001C70001D23333EF4A51E437C80
            86994EEA523AF90F38F9D6D2B50E99D79B42A4EAD1424EA039388CDC7EF70DEB
            36B6A4C23908BA67C174D62ACCD26537F8175430DA33CCF8FBA2C1987DD9A797
            30FACAD6B3924C76D427DFA94D2A69F3C4FB29E891D008F34734D24B79F6CCFA
            ACC226F447CCF1F20B26868C52B2F3D239FA24211E2AA54914E60AB81755C109
            F3F1F746BD1C6E95C18C189520D6971B82EAAC5593228EC5A20BEB1C3F5478C7
            8E974F6E55A5D62AAE25B4B692E153AAC250903256A27970C9E31F348A6AE65C
            354A812413BC90AEBE67CA2256D4DB46AAE59899D37B16787C8ECA94D54A75A5
            7FCF160E0B6850FE4C11C48F68F2E038EEBA3BA3B536F550B3687019C8FD8D1F
            7801B7BCABB2C8206EA373DAA8FB4D6D18FEA24F3D655A132B6ADA94730EBC85
            60D41C4F53FE2C1E43AE327A011F21136B615D8997A97332BABDAAB4D526D497
            5EFD329AFB78F951C49E0E2C1FE40107863BE7C81CFD57605834D62D2B2CFA16
            DCD1DE4ED713B49FA0C14157574747119A63F5E017BB619D874DF0A91D65D61A
            5816E214898A351DF49CD448EF25F7927F90CE375273DA71C8DCF6EA3B7B6D98
            DD544E68269054FB2A4B1FC5ABD52942121F293C651950E4D8C00B231BD828F6
            77B7AF5DBD36CF4D9F2D37A1BA47542D56949EC2B7539556EFA8B6460CBB4A1C
            9D23DA50F60701C4F0D68C4FCB23616F23176950767D2CB694A2D0AC187E86EE
            E3F7D69E7123B65DD9CD77BCDB37F5EB22A4D0259617252CE0C7AFB80F323FC1
            8238FD63C3966283B36ECF937AAB574DC570B0B6AD6907476A49DD33AE0FE490
            7EAFD657C071E5B1CB3AD394979597DD936E5E4255096E5A5D09DD404A780000
            E4900471CD37D2D99D31B02C577C6774DE328DBB71FDDBF7759C3657C8C819CA
            4992F65AD6DA194373B32C842520760D63000E871F808F6DC975C850772554F2
            0CDBDC1B41FA23C55E11D35BBA5B96DE95A694ADC1C14E7D14FBBC4FDD189257
            5134F2EFBB67ED093B8E4AA15F944972698412569C70237F1BA4A738290491D4
            708E652DA34F63D23E82CA6B9EE68BDEF68BF5761713F60657DEB0A0A57D6CA2
            7AAC1BB07DECF3577BCF3B30EA9E79656B59C927AC7C47094EEA42724E063279
            C731CBDEE2F71738DE4A9A000C0242108A17ABCB53756C48B8F36A2952304107
            CC447ADB8A94DCDE99526B21195C955908071C421C6D79FBD2989015D56ED31D
            19F68A53F7C612DB3DD435A26942F9B95494427DFBAB3F8031BAE833DD15B942
            F6E664BBB0800F9A483E15FD7F2502E3747B05D61CAD6CAD64BAEB8566559989
            307C036FB8903EE8D2E46E3BD1D2D2DAD942D60B4E37A6AA2B1EE336E623ECEA
            03F108E1E8B4BD2A00D1B4FF0010F22A424948763569E9E29C76DB894FC13C7E
            F8827E95AD4EF52B7ED2D24917C76B527DCAD4FA5278865AF9B6411E0A5A9C3F
            F54227FF0001C634BBB78DFDFC3DDA6EEC5B2F7692B41753436307201971BAE0
            FF0049DA464543453C25ADDA4F89BCA81D1E84D557091D9305FDD8051F2364BB
            2B69F2ED4D2DB7E9732D6E4E5587CA535C30476BDE483E61BDC1EFCC6BFB4DED
            776F4BF6836BB4D95FCA13CD34B18CE1BCE567DC12147E11B6BB1A9CDB6F29D4
            230D4AB61A6C7870C70F701F7C70CF69D526B67A2B0D993DDAEEFE56E5DF8F72
            E872C9C8C2E9370556BB2684AD2D32ADF74BE77001F5473FCA2CA8ACDD538666
            AAA682BB8C27700F3E67FE3CA28D1C334AEBBDFAD37EAF459CD1D99F8DEBDB3A
            1E4A017E67148423852821254790198D6C0BF059CA8EA1EB97081CD12A8C9F0C
            FF00DE7EE886DB6E5E8E5675069F6730E66568129BEB00F3987B0559F7212DE3
            C32AF1899542290D4D541E50487165454A38000E3F6718D66EA5DD46F6BFABD7
            48512DD4279D759CF30D6F61B1FD1098ED3ECA6CB1536D3EA5C39B032E1FCCEC
            3CB5979566EB98362A15329D3958A94A5229CC9766A79F6E59840E6A716A0948
            F8922335ED557D53A72B36F68D5A53E262D7D2FA726892EE347E6E6A7C01EB93
            3E04ADD0467C13C381E386E815A9BB72B12D5C90C09A935175857D47307757EF
            49C1F847814A529454A24927249EA63E8E0EB9A40DAA2DD0EBCCD91D9372EB3B
            7BBCD7A29B4E9CABD4656954F614F4D4E3C86196D3CD6B5101207C4C6D174334
            B64AC3B468F6549A778CB37DB4F3BD5D795DE7144FED1C0F0000E9113362BD2D
            F96EE299D4AAB4A6F49D18997902B4F7573453DE50F1DC49FB543A88D86DAF4D
            F51A7F6EE8C3B31851CF44F41F9C710D39AFFED0DB31D8711BE1879F26E2ED8D
            EC1E6772AAA66F7684BC66700BB2E4A80A6D34B6C90971E1D9A00E83A91F08C5
            555FE375495901C424EFAFFE3DC22EBB82A42A3505B89565A6FB88F0C0EBF18B
            528C0CD5426EA078827713EEFF00B808E4F6EDA9F88D749333A118D56F95FDBE
            402CAB2A9FDDA1D739E7DF928D5B755EA58A75BFA7F2AE0CCCB8AA9CD807884A
            3B8D0F712A59FE68887B1943693BC937AEB0D7A765DDED25241EF9365C839052
            CF75447915EF11E44452F4274F66F557586D1B0651A2E0AB551943F819DC9741
            DF797FCD6D0B3F08FA67416C8FC22C2A6A622E711ACEFE6763E1781D8AD4F2B6
            30E91D90C7B965CDA52CE3A5BB3F688580FA772A150939FBA6A49C60F6D365AD
            C0A1E286D2947BD26233F3E112F3D2735A626B5FA9F6C49E12C5BD6F4A4BA500
            F06CACAD7BBFD12888A342A7BB57ADD3A94C0CBB3B36CCBA0639A96B091F798D
            BEADCD88B9C7268F20A3ECA739F48D91D9BAF3DE495B4CD09A47C9968DA14ADD
            DDF55A5CBE47861A07F18BBEED737EB2B4FD44253F767F38FAB0E49B97980D34
            9C372B2C1B47901803EE11E3AEBA1EAC4DAC7470A7ECE1F947C735D2EB588E98
            E734CE7765C7E6B35BCEADFE56FCD7823A671CECA51E73EAA09FBA3BA3C35C73
            B3A63C7AAB091F131A940DD795ADDE429360BDC02B4B506ABFC1CD1CB96AC15B
            8E33469B53673FCA29B5047F58A635951B07DABAA3F22E82D4E502B75538A959
            3F7FCE2547FD53106F4FAC2B87526E894B56DB9553B3130ACB8E11DC97687B4E
            2CF448FBCE00E2408FA37D93F254964555A33B835A643793900D031F12B1EA0E
            B3EF57168868ED5F586ED6E94CA5D62912A52E54A7427834DFD50796FAB0401E
            F3C846C66DEA051AD1A149DBF43946E529F4F6434CB63804A40E64F527992799
            C98A3698E9BD034AED396B5A80D775B0173330A1DF997881BCE2BDFD07418118
            036B1DA18D31B99D2EB22A0A4CEB83B3ABCE34AFD1208E2C24FD623DA3D070E7
            9C6916CDA55FED3ADA6D0505E2061C3701B647713B0750CC95EB408DB79CD59F
            B546D12ABB66DFD39B2679428B2ABDDA84D3670275C078A127AB693FD223C002
            6350054A091CC9C4700623D94695F5EAC48C9671EB132D35FD2501F9C77EB16C
            5A4D1BB3C51D20B9AD1793B5C7693C4FD060AC39C5C6F2B6BFA3B464D2E8B6ED
            2C23029F4C65247986803F798AFDDAFF006B575379C865094FDBC7F38EDB25B0
            99E77740010CE0790C88A5D55E2FD4E69D27397558F703811F2B565411608273
            965738F67D55A68D6AD27F6B7CD792108469CA45229F5A9FF52942107E75DEEA
            7CBC4C540900649C08B79806B55753EBC99763903E0390F8F38CDA289AE71924
            E8B713F20AEC2D04EB3B20BAE66A74AB1AD89EBA6E078312D28C2A61F5E32420
            0E091E24F41E2446B73532FEAA6A65E951BC2AB942A6D78659DEC86191C10D8F
            70FBF27AC485DB5B561C999E634A28D340312DBB3556283ED38402D347C803BC
            47894F84452E7CBAC7D21ECBB46CD1D21B66A87C59BA3C19B3FD59F55CB0E794
            C8EC55F3A29A4B70EB76A551F4EADC657DAD45ECCCBE124A656593C5D795E012
            9FB49039911BC5D3DB0ED7D29B1E95645AD28993A4D16552C360FB4AC0CA9C59
            EAB51CA947A926238FA3D36725690E998BF6E5934A2E8BC5A43EA4A93DF9490E
            0A6993E0A570715EF483C531226F3AC9423E49615C55853A41E43A263B3BA56D
            9B4C6A24CFEEE0B9CDB156EB56AC5344798DF3DA7E43EAA835FABAEAD3CA7028
            865BEEB49F2F1F798B86CFA186102A9348F9C58F9A49FA293D7DE7F08A1DB346
            3559DDF7527D5D9214BFD63D131911294A5200180396222AC5A37D5CA6BEA31C
            70EBDFD990589684ED8182962ED5F5084236C508A29FA4BA55531B2F541E009F
            56ABC8387DDDA14FFDA8D42C6E976F2A2AAB7B2BDEE86D3BCB926189D03C9B7D
            049F80C9F84696A21EBC7C40782E81A2AEBE8DC3738F905B07D8B66D2BD1AA4A
            41FF009B54A650AF23DAEF7E0A11212F03FF002B0F2693F9C454D866AA2634EA
            AF4ADFEF48D54B98EA038DA78FF54C4A9BA161F9C6260727A590BFB731F21E97
            B0C15B69C073E55AEEC75E7E616CD77C78DDC08F254684211CE166A452AE17D4
            99644A37C56FA80C797FDF88AAC51DC1EBB702500E512A8C9F7FFC11F6466508
            024E51D9345FE9E2AE43D2BCECC563BDA42F4569C68DD44494C7653F5247C992
            AA49C2829C077D43CC237C8F0388D75C493DB7AF75D5EF9A6D932EE7F16A1CB7
            6EF0079CC3D8273EE42518FDA5447391929AA94ECBD3A45953B3134EA1965B4F
            35AD440481EF2447D4BECC2C7FC36C264EF1F1273AE7A8E0DF0C7B560CCFBDC4
            95B0EF456E8D321AB875CAAD2C4BAA2689482A1C129E0B987079921B403D0058
            EB1B102703318F34474F68FA23A336DD93DB32C3544A6A0CF4CAD410854C286F
            BEEA89E40B8A59E3C86074883FB617A435DAB22774CF40AA8E35284A98A8DC8D
            1C29E4F22DCA9E893C72EF323D9C0EF1EBED7369621ACB994B14F6ED73DD10C2
            FCF601B164BDB376F5A7699A26F4CF47E765EA175A92B667AA6DA838CD2BA14A
            7985BFCF872475C9E0357751A8D42B13F3155AB4F4C4ECECDB8A79F9898714E3
            AEAD47254A52892A24F5263CEB529C5A9C5A8A94B254A5139249EA632368CE87
            DD3AC759F56A6A5527499750F5DA938D928681FA28E5BEBC724E7DF811AFDAB6
            B414503AB2B5E191B7124E43D4F895BCD9B66456747A91624E6769FBDCA95A5B
            A55746ACDC4DD0ADD9621A414AA6E7163E6A55BCF1528F8F3C2471263633A3BA
            356EE9BD0116EDB52E1284E1D9FA83A0768F2F1C56B3F0E09E407C4C54F4B349
            EDDB2A88D5B96953D3254F630A98985E0B8F2F1C56E2BE928E3E1E422E7AD55E
            4D860536416966490A0952C9C76AB270327CCE31E31F36E96E96CDA4BF165BD9
            460F31993A52369E1E5B2F2A40B8EB725174B69DDF5E0ABB6F4F4A075F94934A
            512B2E8DEED15CD673C547CA299705C6B9E2A949252932E0E14AE457FD91E7B7
            A444FBAFB6E3AA0CA11BCB4038DFF007CB31493CCC6A55D6E577E15144D1A8C7
            9765B81C86E68BEEDE71EDB515245EF2E71C48BBFAF5AE2108469CA4D210847A
            8A9736D17EB72A93C52D365C3FF1F64438DB92EC7EA37D522D06DDFE2D489233
            0A403CDE78F127DC94231EF3E3135D4C24CC26633DE4A0A3E0483F94419DB36C
            BB864B5395761A74C3B4AAA4AB296A65082A425C427754D92392B86707983C39
            18EA5ECB1D4F2E90C4662016B1DAB7FEEE1C6E25533BAF6003628F308ABD0AD0
            BAEE79B4C85B96E54AA730AE3D9CACAADC20789C0E038F33C233EE9DEC4D7956
            9E667350AA4D50A4B3BCE4ACBA92F4D287D50465083E79563C0C7D0F6BE92595
            61B0BEBA76B785F7B8F53463E0B1434BB251DE9348AA576A0CD2A8D4E989E9C9
            856EB4C4BB656B59F2038FEE894BA3FB173D32962BBAB2F2996D585A28F2CE77
            C8F079C1CBA1DD49CE3A83C049ED2DD0DB4AC494F56B2ADB6A54AD210F4FBA37
            9E747829C3C4F8EE8E1E51976956D4953B75D7076EF8E3BEA1C01F211CB2D2D3
            4B6749AF82C56182039C8EE911FC236765E7885627AA869BA46F76E0AD3B4B4F
            A4E9D20C4853A992F49A630901A9797683600F24818117D4B4AC952E58A5A421
            96903794A271EF24C53EE1BAE916E33BD3AF853C4650C238AD5F0E83CCC5813B
            5AABDD8B2ECFA8CB53B396E550782FC0A8F58D69CEB3345633213AF31CC9C5C4
            F5ECBFBD61B21AAB4F9EFE6C7E1D9BD5D353BD83CA2C50805207054CA86524F8
            2075F79E1EF88E5AF9B4FD0F4C92F52292E375ABA57805952C96E573F49D50EB
            E081C7C7022C9DA2F6A797B6C4CD89A6738D3B544E599CA934A0A44A63816DBC
            70539D09E49C11C4FB30CA6261F9B7DC9A9A7DC79F7965C71C71454B5A89C952
            89E2493C4931B168DE87566943DB6A6905ED87364595FC5DC3C4F019C8C70C54
            C35621DBB555EEFBCEE6BF2B6FDC375D5DF9F9C7D44EF38AEEB63EAA13C9091D
            00E1144FDF88C83A2DA15A8DAF774A6D6D3FA32A6148C2E7275DEE4AC9364E37
            DD5F21E491951E3807063306D69A45A6BB345BB6EE8FDBFB95DBD2A4D8AA5C35
            E98400A69A0486A5D84710D254A0A51E25442139385111DC60A46C1086C4D0D6
            370000B87500B164AD8993B69C1BDE760D8379DCA2F4556D5B66B1795C3216C5
            065BB79EA83C19693D0679A89E800C927C0452A2756C85A1EAB4682D5F55C910
            AAED79A49944286552D2AAC148F252F813D40C0F111ABE9769247A33673AA4E3
            23B9AC6EF71CBB0667BB3216635B7959A345349E9B615B14FB2A9277DB9605D9
            C9ADDC29F74FB6B23CCF0038E0003A465FABCEB547A628B60255BBD9B491E3FD
            91CD1A98D52247715BBDA11BCEAFCFF708B42BD55555270A907E61BEEB63C7C4
            FC638354CF268FD0495552ED6ABA82493B4139FF00A6FEFE0A36FF00C46A401D
            06FDF8AA6924924F331C4211CB09BF353A9084754D4CB728C2E61D384A067DE7
            C23D6B4B880335E8179B82A5D59CF58A9C9C8238EEA82D5FF1EE06231EDE75E4
            066D3B61B502A2A999F746790012847DB973EC8933426D73130FD56638151212
            4FDFF908D7EED27A80CEA1EABD52A120F7694EA7914E94503C1686F214B1E4A5
            EF11E588EB5ECCECA75569046F039B4ED249FE270200F13DCBDAA2180306C58B
            637BBB37D05CB6740B4FA88F20A5D95B72403A08C10E1652A57F5898D28E90D8
            950D4ED50B5EC2A630A75EAD54D89656E8CEE34540BAE1F24B616A3E4931BEA6
            9A96A352DB6194EE4BC9301084F82109C01F608FAAE80068748725CFF4B25044
            500CF13F2569B0F7697C1527FC32D3F6248FCA2F98C776C6FCD5C4D3EB39512B
            7147CC83FBE32188C6B05E648A4937BC9F25AEDA6DD47B5BB9A173084227546A
            42108224210822E0F28D597A53AFC359D61A15852EF6F336E5244C3C90782662
            6145441F3ECD0D9FE746D34F28D1B6D6F7439786D29A875A5BA5C4FCB4F49B4A
            273F372E0308FEAB4230ABDD74776F5B268BC224AC321FD23CF0F558A2565662
            7A6999295694E3D30E25A6D09192A528E001E64911B63D20B325ED9A250AD761
            09EC68F26DA178E4A5A52327E2A24C6B87671A122E0D6AB5A55D405372F38275
            408CFE841713FD64A636A365300353334475081F0193F888E05ED127F7FB6E86
            CA3D16DF23BE5FF89EF5BED4BCC54EF78CF2EF5CDE550294374E6CE37FBEE7BB
            A0FF008F08B4E3D9569C54F545F9827815109FD91C0478E384E905A26D3B4249
            AFE6DF70EA1977E7DAB228A0F7785ADDBB521084422CA484229B55AC37220B2D
            616F91C0744F998BB0C2F9DE18C18AA9AD2F373577D42A6C539BDE70EF2CFB28
            1CCFF6450D9979FAF4C76CF2B75A079F403C00F18FBA7525FA939EBB5052B715
            C4679ABF708C35AFBB535234F9B7ECFB0172F3F70232D3CFA48531207A8E1C16
            E0FABC81E7C462369B1AC7A9B42A450D98CD794E6ED8D1BC9D807DDE70579CF6
            530C313BD5F1AB5AD96568951FB27D699CAC3C9FE2D4D697F3AE1FAEE1FA08F3
            3CF9007A40FD4AD52BBF552B8BAD5D35052D209F57946C90C4B23A2509FC4F33
            D62DCAC562AB7054E62B55BA83F3D3D36B2E3F30FACA96B57993F872022AD606
            9EDE5AA3744A59B61D026AAF569C277196119DC48E6B5AB92103232A3803223E
            90D10D05A2D196894FC4A8766F3E4D1B0789DB860A2E69F02E79B82A032CBD32
            F372F2ED2DD75D50436DA1254A5A8F2000E249F089E3B28FA3927EE64C96A06B
            ECB3D214A590F4B5B814A6E666120F74CCA860B483F51277C8E6531213651D84
            ACCD0C6252F1BD84ADC57BEE8703EA46F4B53564714B0957350E5DA119F00989
            3358AF4951DBC3842DE2329692789F7F808E8ED823A7672D526E01693696903E
            A1DEEF41DFB7B3775AE6424281685158A5D2A4A52974C916C34C4BB0D86DA690
            3925291C07C22D5AE5D9313FBD2D23BCCCB9E04FD25FEE114BA9D5E72ACF76B3
            4E7747B081ECA63D944B6E6EAE52F2C1665B3C5647157ECFEF881ABB56A2D37F
            BB51020789EBDC14743471D23796A9379FBEF2AB163D330972A8EA7DAEE37EEE
            A7F288B5E931D775D8BA6B2BA4D4298DCAB5E2499D525585314F6C8DE1EF7158
            4FEC85F944C74A2528F4E39586A5E55B2A52947D94A464931A3CDA8B582735C3
            5B2E2BDDC78AA9FEB064A94DE721B926494B58F3560ACFEB2CC4EB21167D1B60
            19EDEBDAAF58D07E255E6778E6B71F41F358A226BEC53A54E51ADE98D47AA4AE
            276B9FC5E9E923BC9950AE2AF2DF58FB120F588A3A61634EEA45F549B3E48948
            9E7C07DD033D9309E2E2FE09071E270236B5A796DC8D3D9959291970D48D2994
            30C360700123091F00331C6BDA65AB24AD8747A94F3E737BF8307A91DC08DAB7
            F748218DD2BB62BBE9B28CD129603AA037125C755E7D7F7458F529E5D4675C9B
            5E46F1EE83D13D045C578D4CA109A6324657DF74F9741169C717D30B418D732C
            AA6C238863D777C87892B1ECC84906A1F9BBC921084690A592108F0D627C48CA
            15255871CEEA3C7DF17228DD33C31B995EB5A5C6E0A9B3CA5562AA8916CFCCB2
            7BC47DFF00BA3016DAFA9228D6CC969AD2DF0998AB91333C1278A65907BA9F2D
            E5807DC823AC67AF5EA7DA16D4F5CF5B7D2C4BCACBAE69F71471BADA4138F79F
            BC911AD7D47BE2A5A8D7AD52F0AA2D4573CF12D209E0D32383681E002401F69E
            B1D7FD9B68F8B5AD6156E1F069B2E2F397767D837AF2AA40398DD8ADA8DBC7A3
            7F4915A75A06D5CF5264A2A97ACC9AA38149C29B9548DC9741F780A73FEB7CA3
            5ABB37E8DCF6BBEAFD0B4FD8ED1124FBC262A6FA0716649B20BAA1E048EEA7F5
            942378F2D294DB6A8AC48C8CBB72D234E964B2CB48184B6DA1202523DC0011F5
            150B00BE57641689A5159731B48CCCE27AB678F92B5EF99CEDA7DA9449C86119
            3FB4AFECC457ED296F56A2B39F69D25C3F1E5F70116365FAC553249DF9977ECC
            9FC8464F65A4B0CA196C6128484A479088DB1C9ACAC96B0E590FBEA0B5FAF020
            A76538CF32BED4401C63563E91EDA61EBFAF1FEE2B69D401B7ED97C9AA38CAB2
            99CA80E0524F54B5C463EB15673BA313276D9DA298D02D24995D2A68A2EAB882
            A428A841EF34A23E7260F806D2720F55940F1234C2E38E3CE2DE75656B5A8A94
            A51C9513C4927C625EBA7B8726DED52DA3366F28EF7C90603A3D7BFB17001510
            948249E000EB13EB64DD0C72C2B71BB92B5209FE1257DB490950CAE565CF14B7
            9E84F052BE00F28C03B24E8E26FEBB157857250B943A03A0A52A4F72626C6148
            41F109C8511FB20F031B21B4A90186BE527D1871C186811C93E3F18E11A7F6CC
            96BD63746685D737074CE1B0661BF33C6E1BD6EB34CDA588CAECF62AB52E9EC5
            1E47B3DE4E40DF757E27A9F7459F5FAC2EAB35DCC861BE0D8F1F33154BB2B3BC
            4D2E595C0717883FD58B5E393E95DB11B1A2C8A2C236606EDA46CECDBBCF52B1
            6753389F799BA47248423852825254A200032498D1462A5D754DCD3524C29F74
            F04F21E27C22832328F56A7153D360F6293CBC7F5479470FB8F57EA0196B2186
            FAF80F1F8C635DA475C65B486D945BF6E3ED1B92A4D112C8E0A32AD1C82FA878
            E72139E6413D0C6CF64D9553593B2828DB7CF27FB46D2776F2AFB88A767F11F0
            562ED5DB430A432FE9758D3C9136E23B3AB4DB278B083FC8208E4A231BC7A038
            E64E21C7BE3EE6261F9A7DC9B9A796EBCF2CB8E38B56F296A2724927992633E6
            C83B2CD6768FBDC2A79A9894B368EEA55589F47777CF312CD2BAB8A1CF19DD49
            C9E69CFD5FA2DA334FA3944DA1A517B8E2E76D73B693C370D81435555329E374
            D29B8057C6C39B1BCD6B7D71BD42BFE45F62C6A53E148688DC35779273D924F3
            EC81037D439E7741CE4A64FEDBBB6153743E80AD1ED287D845D7332A1875D96C
            0451258A404EE81C03A53EC8FA2307C22A9B59ED4D68ECAB62CAE936954BC822
            EBF5244B484932016A8F2B8C25E7123E991EC24F124EF2B23DAD4FD52A751ADD
            4A6AB1579D7A727A79E5CC4CCC3CB2B71D7544952D4A3C49249398DBA47B6999
            C947D2DA56B3494D25B53FBED50BA31D16EFE27EF1EA5D330FBF34FB93334FAD
            E79D5971C75C515296A2725449E2493C726328681E86D5B58EE2C3BBF2B6FC82
            82AA1398237B96196FC5679F80193E00D27467486BDAC374A68D4C065E4258A5
            CA8CF14E532ED127ED5AB04253D707A031B2CD31D36A35B54493B62DD924CA52
            A9C9DD240EF38AE6A24F55A8F127CE394E9BE983ECC22C9B2B9D5727FB01FD47
            8EEEF3B2FDAC96C6D2F7E002A8D8763D2A974D95A653241A91A3D39B0D34CB63
            75381D3F79E662A574DDB2D2D2AF219996E5646550A5BF30A504A4212324E7A2
            40078C2E9B8E4E4E51D94977D99690956CA9F794A0942529193951E012002498
            D786D2BB47CD6A4CE3D66DA332B66D79670071C49215505A4E7795E0D823BA9E
            A4051E8072AB16C6A9B66A1D64D96E37673CD9E27300EDDB70BF1C765E558630
            CEE15138FE51BB89E2AB7B40ED633F72B9336769A4D3B27484A8B733534F75E9
            B03810D9E686CF8F051C0E4320DB7B19C84DCDEB3B334C85767274F9871E50F0
            202467E24460A89B9B0FD8A9A5D9952BDA619CCDD76644BB191C44BB5C387ED2
            CAB3FB298E99A4F4567686689CF4B46CBB5C6A71739D8124ED375E7B2E0B2DA4
            BDD7952A1349DFA01AA0077D0F1078F34701F8C52E2F5AAB48A75AEA9538C842
            51EF5150CFE716547CF9A45674766490C2DE9726D2EFE6C6F56A86733B5CE395
            E6EEA484211AEACE54BAF1ED132D2639BCF01F01FF007C478DBAEAC962C8B7A8
            815DE9BA92A60A7C9B6C8FFDE4483715EB57021038A659193EFF00F82221BEDC
            573B552D45A55B2C39BC9A35382DE00FB2F3CADEC1FE625B3FCE8E97ECE684D4
            E90D232EC230E79EE3778DCBDA8E6C61AA3798DDAEC4D43550365FB065569295
            BF4E336A07FC6B8A5FE0A11A52A7C84DD567E5A9720C9766671E44BB2D8E6B71
            6A09481EF2447E806C5B698B32CAA0DA32C416A8B4D96A7A481ED069B4A33F1D
            DCFC63EBAB3DBCE2E5A1E964A0451C5BC93DDFD5717E5CF2F655955DBBA6B77B
            2A353A6279415C8F66D9501F1200F8C6806A9529CAC54E6EAF517D4FCD4F3EE4
            CBEEA8E54B716A2A528F992498DC87A406F24D9DB2E5D610E944C56CCBD1E5C6
            71BC5E747683FD125D3F08D32C2D07DEE0D55689C3AB0BE63B4DDDDFD548BD88
            AD74D5352A7EE579ADE45124141B247B2EBC7701FE86F8F8C6C6ADC4A69F4154
            E389C6F053A7DC397E110EF61AB65C90D3BA9DC2E35BAE56AA65B68FD6699484
            83FD35383E11312E17053EDF44AA0E0A821903C80E3F847CD3A416872DA495F6
            813CDA760637AEEFFDAF1DAB62AE05ED8E01FA8AB35D756FBAB79C3952D4544F
            998F8842388B9C5CE2E39952C05C2E091E5AABDD853DF7073DCDD1EF3C3F38F5
            452EE02552AD3039BAEA5317A91A1F3341DEAE462F780ACED5DAE1B3B456E1AA
            36BDC74535C6D0470216F0DC18F3CAE35A913AB6DAAFFC95A4F254369585D5EA
            6D34A1E2D34952CFF5837F6C4158FA5FD90D1F2763CB58E18CB213D8DC3CEF58
            B3BB59E4A454ED9B72AB775C1216CD125FB69EA93E897653C86F28E324F40399
            3D00314C897DB14E9286A5E6355EB2C1ED1EDE94A4A549E48CE1D77DE4F747B9
            5E31BAE955BF1E8DD972573F170C1A37B8E43E67802AD35BAC6E528F47F4E29D
            685BD49B369C9065294C27B67318ED579CAD47CD4A24FC63245CF521214F32ED
            1C3AF8DC4E3A27A9FCBE31DB40A726954E05D1BAEAC6FBA4F4F2F8459F5AA8AA
            A73CE3FC9B1DD6C78247EFE71F3BD64F258564BA498DF53524971DB8E27B81EF
            2A3DBFDFEAEFFD0C544AC4CFAAC83AA49C2943713F18B5EF9B89BD3DD2CAD5CE
            E2C2172522E3A827865E5F75B1EFDE524456EB0A33B5096A6A7903BEBFF8F767
            ED88EFB735E4646D8A258B28FEEAEA53067665093CD9686100F915AB3EF40884
            D17B27F16B4696CFBB07BB59DFCADC4F802A7E43C9C406FC543475C5BCE2DE71
            454B5A8A944F5279989C7E8ACD39F963522E4D4B9A97259B7A413212CE14F00F
            CC13BD8F30DA143DCBF38833C7C2370FB13D972DA2FB25C9DC13ECA589BAA4AC
            D5CF3EB50C6429196F3E4196DBFBCF58FB3E8A30641B82D4748AA0C344583379
            BBD56B6B6C0BC0DF1B4BEA0D6C39BEDB758729CD1CF02DCAA532E923C886B3F1
            8A36CE34315FD6BB525548DE44BCE89D57976292E03FD24A62C4AF551DADD72A
            35A98515393F34ECCACAB992B5951CFDB19EB621A21A86A84FD614DE514BA62C
            EF740B714948FBB7BEC8D574C6B7DCAC4ABA9BF10C75DD6701E254D52C5C8C6C
            8C6C00772D89D96D843137327964273EE198B61F70BAF38E9E6B5151F898BB29
            09F51B55D983C0B8971C3F80FC0459F1F2ADBA3DDECDA2A6DBAA5C7FCC6F0BCA
            3E7CF2C9C6EEE48A5D74F68652547F28F027DC3FEF8AA452A6B2F57255AE8DA0
            ACC6BD4784BAFB813E0A5A2E95FB960BDB2256B772D1AD2D3FB6E45D9DA9572A
            8B71B61BE6A4B48C1249E0002EA492780C45FF00A1BA2945D1BB644934513559
            9C017519E03DB5F44233C909E83A9C93CF8642F9224662A88ABAA4DB5CEB0CA9
            943EA19536D2882A00F404A539C73DD1E022D6D58D4CA2E9459D377455D69538
            905A9397CF7A666083BA81E5C324F400C6CCCB62BED0B2E9F47281A755CE3781
            9BDE5D78EC02EEDC4ECBAC5C012E2AC0DA6B5E5AD2DA01B7ADF9906E7AAB4432
            5383EA6C9E05E57EB7448F1C9E9C601BEFBD32F393132F2DD75D515AD6B512A5
            289C9249E673153BB2EAADDED714F5CF714E2E667A7DD2E38B51E091D1291D12
            06001D0011766846895D9AFBA8921615AACEEF6A7B69E9C583D9C9CAA48DF755
            F801D54408FA5F42F44A1D16A06D3B05F2BAE2F76F3B8701B3BF6AC39E76C6D3
            2486E0163C8A9DAEF265EE6A43EAC6EB73F2EB39F00E24C4A2F48468B5ADA295
            CD3DB7ECCA6A65A968B7D52BBFBBDF9879B79456EB8AFA4B517324FC07000444
            C6D65B710E03C52A0AFB0C6DB5309D574473BAEEF0AC5254B6B216CECC8ADC7D
            98ADD9C98FF259FBE282E9DE756A3D544FDF1D9A65596EAF294CAA2160A6A920
            87411E2A405C753830E287998F8AED125B664109CD8F901EBE6FAACA89B754BC
            EF03E6BE610846BEB31532E09CF5793EC507BEFF007401CF1D62DDBE2EEA7694
            E9DD4AEBA8A92172AC9536D93C5E985706DB1E395103DD931576BFE55AE29DF6
            9996E5E071CBEF8895B6CEA5A2AF71C8E9B535FDE97A381353F83C0CCAD3DD47
            F35073EF591D237AD13B00DBB69416611CDE9C9FCA3676E03ACAB93BB928C306
            79A8DD58AB4FD7AAD395BAA4C29F9C9F7D730FB8A392A5A8924FDA62406C2FB3
            FA35D359259CADCA29EB66D6ECEA75404775E5057CCB04F82D49391D52954474
            0952D410804A9470001924C6EBB632D0D4E856885268950924B15FAC62A9592A
            4FCE09871230D28F3F9B404A71C81DEF139FB0A869DA486B45CD6FD80B52B7AB
            FDC694869E73B01F32B34D4A758A45396FEEA52969212DA07004F2004637FE35
            549DEAE3F30BFB49FCA2B178D57D72744932BCB52C78F9AFAFD9CBED8F7D9548
            1BAAAABC9E2ACA5ACF8753F9446D739D6BD70A58CF31B9FCCFC82D4A980A1A63
            3BBA47EC7AAB8A934D6A97248956C0CA78A95F595D4C7B6380311CC6DB1C6D89
            818C1700A11CE2F25CECCA42108AD52AD7D4FB3DBD41D39B9EC675494A6BF489
            BA705AB9214EB4A4255F0241F84681A6A55F92997A4A69A534F4BB8A69C42871
            4A927041F7111FA218D23ED9FA74F699ED1F77D1FD58B529529AF96248E3095B
            331DFC8F72F7D3EF4988EB419807ADBF44EA2E7C901DB711D99ABAB619BADBA7
            5EF5AB4661CDD4D6249330C0279BAC2B8A479942D47F9913AA7D5EB14B909807
            25B0B615F0208FB8C6A9F4B6F15D83A8343BB0157672136853E13CCB2AEEB83F
            A24C6D1E4AA32D3B4B0ECB3E87A5A652DCC30E20E52B0470503E0527F08F97BD
            AAD9C68AD63520732A1977F9D847C801DAB7A035AE3B8FD17108738471659491
            4AA20DF76726D5CD6E919F21FF007C5562D9AB3EE536C9AECD3590ECBCA4E389
            C7D64A1447E119F48DE51A6319B8B47795583731CB5BFAA7747F0D351AE2B992
            E15B53D50794C13FE042B75BFEA04C5CBB354FD8B44D68B76E9D49AA37236EDB
            AEAEAF364A0AD6FA98415B4CB681C56A5BA1B4E3C0927001318C339847DC3470
            B28A18E1887358001D405CA2E68F9663984DD7E0A4C6D4BB705F9B40BAEDB542
            0FDB765255C29CDB83B79DF054CAD3CC78360EE8EBBC402233C7DB0CBD32FB72
            D2CCADD79D50436DA1254A5A89C0000E649E18895BA13B203F32B66E9D5A942D
            3230B97A31242D7D72FE3D91FA838F8E3918AD22D27A1D1F80D55A1263B1A3A4
            E3B9A3EC0DA55149491D33045036E03EF158EB41766BB8355E6515CAD76D4AB6
            5A502A9829C3B37FAAC823978ACF01918CF1C6C274FF004E68F43A44AD12814C
            6A9746924EE36DB40F1F89C951F1512493CC98ADDB767B2D4BB3EB12C8969465
            012CCB212100240C0181EC800728E6E6B9E5D996725651E6D8946504BCF64250
            12071C1E41200E26381DBF6CD55BAE168DB77B2007E1C20E2E3B09F5EEB86674
            E5EFE429B13B4EC0BA2E7B8E429F22ECB4BBEDCA53E510A5BEFA95BA8DD03249
            27A0EA62036B0ED3EFDE37FD1E9F6CCD3B2F69D0EAD2F32B501BAAA829A792AE
            D55D4206E9294F0E7950CE00E8DA6B69172FE987AC7B266DC6EDD617BB353295
            63E50583E5FC90206075233E111DBDF1BDE876854931FC5EDB6FC470B98CD91B
            48B861FBAEC86CEBCAF318D81BA8CED3BD6E3ACF793EB33090A0438C123CE284
            7998B47677BD937469D5AB7129EED16B9344A4D2B39F9C40ECD79F3CA731783C
            82DBCB6CFD1511F7C706B5E37D340DA193A50BE469EF1F557636DD339DBC05F1
            084235E5929084208915B367FCA926DBB2EF30EB0FA01536F0E5E20F020C5122
            AB47B866A920B5B81E649CEE13820F9189AB164B3C4C596883A8768BEF69DF86
            CDF9AC5AA13EADF01C776F5E993B0E625D01B4B9292ED0E48692787B86008ADC
            85AB4D94216F24CC383AAFD91F0FDF1E737AD3F732252637B1CBBB8CFBF314E9
            BBC67DE1BB2ACA181E27BCAFDDF746ECC9F456CCF8ADF88EE37B8F8DC14516DA
            351CD380EEFAABB2626A4E41ADF9875B650070CF0FB0459374EA2193694C52D1
            BAE2F8256AE78F1C748B7EB75C725C17A61E53D32B1DD0A39F8FBA28F4BA63B3
            EF7CA13F92951CA41FA7FD918B59A575156C2E8C72517FB9DC2FD83ABBD48515
            8D144396A8E7792FBA753E62A4F1AA555C5B9BE77BBE72567C4F94469DA5F6A1
            2C99BD3AD359F21432C546A8C91C3A29A64FDC55EF03C638DA83698ECBD6F4D3
            4F27B0AEF3154A930BF67A298688EBCC295D390EB1114927893931BFE826823E
            ADCDB6ADA6F18E33E0E70F21DA762CB9E72F370C97249512A512493924C678D9
            6B64ABD7692B802DA0ED22D392700A8565C6B29E1CD9641E0B748F82799E80D5
            F640D8FAE2DA2EBC8AED692FD36C5A73FB93D3C3BAB9A58E265D8F15711BCAE4
            907A9C08DBDD9F67DB560DB92168DA34797A652698D0665A5984E128481E3CC9
            3CCA8E492492498EFD4B4BCA739D92D42DAB7451DF053E2FDA777D55134D74BF
            4FB43ECA6AD7B2E912F4AA5C8B5DA3EE9C171E5253DE79E739AD4704927E181C
            234ABB436A8CCEB26B2DD3A80EA95EAF509E5A2450AFE4E51BEE329F7EE2524F
            9931B76DB2EFD1A73B36DED5E69F0D4D4C487C9B29C70A2ECCAD2C8C7980B52B
            DC931A438B95EEBB563192C5D1684C9CA55C98926EBFC4FC95F9A1F603BA95A9
            946B68A3329DAFAD4F2BA265DBEF2F3FB58091E6A11B57B2294D2099A0D04B72
            E90D329030070E9EE1C2215EC27671448DC37DCC33C5E7514C95511CC2405B98
            F8A9B1F03E113BE543743A085A8716DBDF579ACF4FB4E23E77D29AD6DAFA50E6
            C87E0D1B6FE1AE7127B3FE2B67AE90B210C6E6E372A6DD9590849A5CB2BBC78B
            A41E9F562D38FB75D71F756F3AADE5AD454A3E24C7C4716B6AD592D7AB7543F2
            C80DC367D78ACDA5A76D346183B7AD2108444AC94240E262DC9F9972B33C9909
            53F3293C4F43E27DD1DF5BAA2947E4E933BCB51DD594FF00AA229F5FB8281A5F
            694EDD772CC8658966F79C238A96AFA2DA075513C044D5152BD9AA5ADD695F83
            1BB6F3B7D16434085BCA3B3D9EAB1F6D3BAB0C696E9F2A8548740ADD71B54ACA
            00AE2CB58C38F1F70381FACAF231AFD249392724C5D3A99A875AD50BC67AEDAD
            B8ADE9856E4BB1BC4A65D81EC369F00399F1249E663B74974C2E4D63D42A3E9D
            DAACEF4F555F082EA924A25DA1C5C7978FA294824FBA3EABD07D171A3366B607
            6333F9CF3C4ECEA1975DE76A8A9E600191E7018A9A1E8B4D139A9CADD635D6B1
            24512922855268CB58FD23CB03D61C4F92538467C56A1D0C6C16F3A8895A6894
            42BE7264E3DC91CFF747974D34FEDED26B068D615B6DF674EA24A25842940053
            84715B8BC7D2528951F331479F33F73D596B92614B6D1DC41FA294F893E7CE37
            9B4E434B48208B17BF0C3C57367CFF0089D73AA5F830790CBD57BAC5952A9A7E
            748EEB69084FBCF1FCBEF8BDA29941A61A4D3932CB295384952C8E44C78EF4BF
            2CDD3AA13D735F372D3A874B60E15333AFA5B415609084E78A94707091927A08
            CCB2E98D1D23637E0733D6546D5CA6AAA09663B02AF66191E3102F5A3D29B6B5
            194E51F452D45D7A670526AB542A625507860A191F38EF5F68A3181ED6621D5F
            DB676D2DA86EACD53556B14D97528912B4578D3DB008C149EC7754A18E8A511C
            62F495B1B3018A94A4D1CACA801CF01838E7DDEAB773BC9F18020F28FCF9485E
            578D2AAE8B829775D624EA8870BA99D979E75B984ACF350712A0A07CF312DB66
            7F48BEA0D8B5A94B735AAA53774DB530B4326A0F1DF9F901C82F7F9BC91CD416
            4AB99049E06DC75EC71B9C2E59153A2F510B0BE27075DB2EB8F62DAC423CD4FA
            849D56465EA54F986E62566DA43EC3CDAB792E36A00A540F5041063D1BC233D6
            B1922BD931A00D4E987A6F526EA9A980438ED6A754A07C4BEB8DFF00AB918D19
            ED5D65BF606D177EDB8F3450815776725F8702C4C61F6C8F1EEB83E20C47DA00
            EA82B6CD13781348CDA40F03F555BD8CDA69CD6B97538A1BCDD3A694807A9DD0
            3F0263651447532B6BCCBE93C4170FC7000FCA354DB3F5D6D59BABF6DD5E69D0
            D4B39362526164E025B786E124F802A04FBA36832134A143A84967EA380796F0
            07F28F9BFDA1B9F676918AA764F81C1A78B758FDF5ADDAA23E5620DFE20A9708
            42382937A91484228D59ACF61993943978F05287D1F21E717A081F50FD462A98
            C2F3705F558AD096CCACA10A78F02AE7BBFDB1E6A75210DA5552AB2825201708
            70E001CF7944C24E46529128ED6AB6F36CB72EDA9E716EAB09690064A944F80E
            3E510DF68CDA7676FC7A66CCB1269D95B712ADC989948DD727C8E7E696F3D39A
            BAF846EDA37A3755A4351EE56760C1D390E43AB8EE1B780C55C9666C2DD4677A
            B9F688DABD734A9BB1B4BA74B6CA54599CAC34AE2E74521823E8F4DFEBD38713
            1454A52D456B51529472493924F8C71D224EEC8FB13DD7B41CFB374DCC266896
            230B3DA4E6E10F5408382DCB83C319C8539C8608193CBE9ED1CD19A3D1EA6147
            40CEB27371DE4FCB21B142D5D6474D199A73700B1EECF1B336A2ED1B730A4DAB
            26A94A4CB106A359986CFAB4AA3C33F4DC3D10389E2780048DBC682ECEBA73B3
            CDAC8A15994D4AA71D6D3F28555F483353AB1CD4B5744E7920701F79BC2CAB26
            CDD2EB524ED3B3A8D2947A3531A0869965380001C54B51E2B51E656A254A3924
            92628F705D6ECE15CA5394A6D8E4A58E0A5FEE11B44F3D3D931EBC98BB60DBFD
            38AD0AB2D0A9B6E4E4E3E6C63EF1DFD4AA75FBB1B94DE94A714B8F72539CD28F
            77898B316B7E6DF2A595BAEB87893C4931DB234F9BA93E25E51B2B51E67A2478
            9317ED0EDB95A424384076608EF38472F21E11AFB23ACB7E5D779B983B8756F2
            8E7C1663355B8B8FDE3C152683678494CD55521479A59E83F6BF745DA9425002
            52000380023981E51B6D1D14344CD488759DA7AD41CF512543B5A42A39EDF1AB
            4F6956CEF5914B98ECAAD7311439350385212E83DB2C798682C03D14A498D330
            89C7E953D49359D4DB734C64DECCBDB94E33F3601FFF007A99570491FAAD3682
            3FCA9883F2EC3D34F372B2EDA9C75E586D08038A944E001EF311F5D28321BF20
            BA0E8E537BBD1071CDF8FA7DF1530361DD3B12F4EAAEA54F359766D5F2748647
            B2DA705D58F7AB753FCD578C4ECA630D5168C953A024A105D74F8923FEE118AF
            44AC266CEB5EDEB39294ABE4B9447ACA92382DE0379C57B8AC9F84643BCA7CB4
            C3720DAB8BBDF58FD51CBEFF00C23E5E9ED8F7BAAAED25931179647D4301DF85
            FDAA4AB419A4652B7ACAB5E7269C9D9A7269D39538A27DC3A08E98423924B23A
            57991E6F24DE54C35A1A2E0908422DAA90900127908B7520D72AFBF8CCBB3E3C
            88FED8F6D7E78CBCB0966CFCE3FC3873098A15E375D374AAC0A95DB54C2BD4D9
            2B0DE705D7CF06DB07CD581F69898A0A690868845F248755A3AF0FA2BEDF84C3
            21CCE4A3D6DAFAAED844B693D1A64951DC9CAB149E00672D327CF86F91FB1F08
            8D152B8EE0A9DD75E9FB92B2FF006D3B517D730F2BA6F28E703C00E407808CD1
            B186804CEBE6B1C8D3E7A50B96D508A6A55B708EE96927B8CF997160271F542C
            F48FAFF44F4799A3F66C567458BB371DEE399F90E00286AAA86411BA690E014E
            CF4726CFE8D31D2CFEE915EA796EE2BD1087D05C4E172F4F1C5940F0DFCF687C
            41467D989217B557BA8A534BE270B7707EC1F9FD9171CECD4B5229CA7B71296D
            940084246070E012231AA9533549E27DB7A61CFBCC4FDB753EED0368E2E93BCB
            EBEAB9DD31757D4BAB26CBEFC82AFD934C2F4CAEA4E0EE35DC479A8F33F01F8C
            5E73332C494ABB3734EA5A6586D4E38B51C04A5232493E0008E8A5C8B54D916A
            51B1EC0E27C4F53113FD243AE6E69A690A6C1A1547B0AE5EE5C945766AC38D53
            D2076EAF20BDE0DF9852B1CB84950D38B369034E799EBFBC161EABED4AC0C66D
            370E037FCD400DAEB5E6735FF592A771B4FABE41A6A8D3A88CE7BA99641C769F
            B4E2B2B3E440E82314DAB6CD5EF2B8A9F6BD098EDA7AA4FA586874049E2A51E8
            903249E8018A544C3D89B4A44B49CD6AA55E5C97A6B7A4E94950F65B07E71D1E
            648DD1E415E31A5E97690B347ACC96D07E2FC9A37B8E43E67805D469A9D9046D
            8582E002939A3FA6B4DB3ADDA5D9B4B6C094A6B40BEE04E0BAE1E2B59F352B27
            DDEE8CA15BA9B7489125BC0757DC693E78E7EE10A1D3D149A68ED3095A8768EA
            8F438E5EE022CFAD54D7549E5BDC9B4F75B1E0911F3DD4D4BF47ACC74F29BEAA
            A0924EDC733D97F79DCB0C0FC46A7F81BF7E3E4BC2A5A9C515AD454A51C92799
            31C4211CC092E37953A9144AFCF2D4534D96395B846FE3CF908AA4ECD264E59C
            9857D11C0789E822914597DE2ED6679413ED28295C001D55EE890A26060350F1
            78190DE55E88068323B679AA35F97A51347EC59CBA6B0A4AD4CA775A6B7B0A99
            7D5EC369F8FD80131AE0BCAEFAE5F771CF5D5714D76F3B3EE17164704A074424
            744A46001E02323ED35AC4AD54BDD72B4A7D66814552E5E4413C1E5FD37B1FAC
            4607EA81CB244628A5D32A15BA94A51A9326ECDCF4F3E8969661A4952DD756A0
            94A120732490008FA7BD9D6899B0E8FDF6AC7F799B13BDA3637E678E1B1604D2
            EB124957AE86E8C5D9AF3A894EB02D49656F4CABB49C9C2825A92964F15BCE1E
            400E407D2514A47131B1DD6BD6ED35D84B4929FA43A572F2F3175AE508949758
            0E16D6A1854F4D918CA94AE213C378F000244634178D95E8EDD1B4DA74A44A56
            B596EA61B9BA8A3295229FBC9CA439E0DB60F751CD6A254709C62015CF745C17
            A57E7AE9BAAAD3353AAD49E54C4CCD4C2CA96E2D4727DC3A003801803004753D
            614ACB9BD23E0B5930BADA984927E43721FB8EFEADCBE2E2B8AB776D7276E5B9
            2A6FD42A951794FCD4CBEADE5BAB3CC93FF188B834B34BEE4D58BA19B7682C10
            DE42E6E6D493D94B35D54A3F701CC98F3E9BE9BDCDAA373316D5B32BBEE2F0B9
            87D7C1A966B3C5C59F01E1CC9E023649A31A3342D3CA0316B5B2C12010E4F4F2
            C7CE3EE638AD47EE4A7901F1279B699E990B09A28A886BD5C9D16E7AB7FEA77C
            86DEA0B6101B1B759D8342F6690E9250EC6B7E5AD2B665CB7292C02E66654076
            8FB840DE71647351C7C070E42321D7EA4CD265451E9B842B77BE41F613FBCC54
            275F95B6E961B9740DEC6EB60F352BC4C448DACB5D9DB0A84AB5283380DC75C6
            D45C702BBD292E7214E79295C427C389E8238E32CFAB3522CCA577295B518C8F
            3FA5A7138ECFBE0162C44D73F9678F86DC86F2B166D65B41AEB73531A5F66CF2
            7E4E9759455A6DA567D61C1FC8A48E1B893ED78918E40E62EC7249512A512493
            924F58E23E85D1FB0697472859434A30199DAE3B49EBF0182CC71D637AED9595
            989D9A664A51B2E3D30E25A6D039A94A3803ED31B5FD1BB265ED1A0502D2630B
            6E8D26DA1C581C16E247797F15927E31AEAD9AAD7375EB3DBD26A6B7D9937953
            EF70C8096925433FCE091EF22369B65CA84313138A1C56A0D8F70E27F1FBA39A
            FB43A83685B745648E8B2F95DE43C8F7AB35327234EE7ED3805D77A4DE54C482
            4F21DAAB1F60FCE2D78F655E68CED4A6263390A5909F70E03F08F1C707B7EB8D
            A368CB36CBEE1D4300B228E1E4206B123E5D712D36A7567BA80498FA8A5DC132
            5A930C23DB7D5BA0797588CA788CD2060DAB318DD7700BAA820AD333537CE0BA
            A3C4F40389FF008F28D6A6AC5D1FC35D48B8AE70BDF44ECF385A39FE493DC47F
            552989E1AFF761D3AD17ABCCCBBDD94ECDCBFC9F2CA07043AF7754A1E6125447
            9811AE38FA0FD90D9BAC6AAD670C1C446DEA189FF8F72B354FD67E0B39EC4B62
            2B503697B329AA60BB2F4D9B35898E1C128961DA027F9E103DE446EC790CC6BD
            3D145A64DB529776AFCF4B7CEBEA450A9EE11C9B043AF91EF50647F30C4C8D7B
            D67B6F4234CEADA83703816655B2DC8CA83DF9B9B5021A693EF56327A2428F48
            FA168DA238759DB715CCF482575657F231E3AB701D67FAA863E959D53A3CD49D
            ABA3F213A1D9F969A35CA8349390C8ECD4DB015FAC42DC38F0C1EB1AEC8AE5F1
            79D7F512EEAB5EF744E2E6AA9599A5CD4C38A39EF28F04A7C12918481C80000E
            51736866954DEADDF72B40C388A64BE262A4FA07E8D807903C82947BA3DF9E91
            036ADA505143257549D5630124F01F3F9ADD2CCA2F71A66C17DE76F59CD4F7D9
            92DFF92B4B2CAA5146E954A2261631D5C529D57FAC632E5EAF954C4BCB678212
            5647993FD91E4B02872D24965326CA5994A73499761B4F24809DD03DC131D573
            BDDB565FE390DE103E03F7C7C995F50F363CF5AFC0D4CA4F65E4F982B23096B8
            01FA478AA542108D094A24536A89ED27241AE9DAEF7D91528F14DA3350915740
            A58FEA98C8A53AB25FC0F9155C783BBFC944BDBD2A4A5D4AD1A405F06989A992
            9F35290907FA862284495DBA54B3A814149CEEA69471FE955988DACB2F4CBEDC
            B4B34A75D756108420654A5138000EA498FADFD9DC6D8346296EDC4F7B895832
            748ABC74874DAA3AA97D485AD24DB825D6AEDA79F48E0C4BA78AD44F4278247E
            B2846D374F6D3A7D325652429D26DCB53694D2189765230901230903DD8CC616
            D98743CE99DA8D3538C855C55CDC7A7958FD08C652C83E0904E7C4E7CA24EB4D
            CA50E99BB9C34C272A3D547F798E6F6E5AADD2EB64CA0FF73A5BEE3B1CEDAEEA
            1E438AC3AE9CC31F24CE93BC9532EDAA7ABCA890657871F1DE23A23FB62CC5A9
            28415A8E1291927CA3D33D38E4FCDB936EFB4E1CE3C0741143B826FB093EC107
            E71F3BA079758E536C5A0FB76D12F1D1C9BC00DBDB9959D4149C8B0463339AE8
            A2054DCE4CD5163009DD467FE3C311AF8DA3EFA5DFBAB95A9F6DEDF92A7B9F26
            C90072034D70247ED2F7D5FCE89B9AC179A74B3496AD5D42809E0C7AB4A0F199
            77BA93E7BB92AF72635ACA5AD6A538E294A528952944E493E31D87D91D93CB4F
            516C387347C3678177CBBCABD552073AE192BD345B4E26B56F556D8D3B9652D0
            2B7516A5DF710325A97CE5D58FD94051F788DB76DA375CA695ECA37633494265
            84C539AB7A419470094BE52C94A7C375A2B23F66226FA2BB48D756BC2E1D64A9
            31FC5A86C0A5538A87B532F0DE7563F61B007FD6F945F9E960BD932767599A7C
            CBD872A53CFD4DE6C1FA0CA02124FF0039D38F718FA1611C953BA4DA568968C9
            EFD6BC54A32667E67C005AD289ABB0ADB224ECBAF5D2E230E5527D12A824736D
            946787F39D50FE6C42A8D98ECB969AA87A5568529D6F75C9B6133EF271FE1497
            3FD5223907B56AA732C6650B0F3A791ADEC18F980B72690CBDC76059C2BAAF51
            B69A951C0AC21BFCCFE116745D17ABF932D2C0FD659FC045AF1C074C250EB479
            16E51B5AD1D82FF9AB7660F81AE7692523C4B69994987EA930E019484A7C93E1
            EF263DB16FCDA9558AB264DB512C307BD8E5E67F2881A38CC84DE6E6DD8F57D5
            4A44DD626FCB6AB9E767E4E4A92DA94B4B28EC04CCDBAE280DD1BBBD82790091
            CE35BBB446B14DEAD5ECEBB2AF29341A5A952F4D68700A4E7BCF2BF5947EC484
            8F12641ED99AB82DEB79AD33A24D113F596FB49F28560B3299E0827C564118FA
            A939E7109E3E85F65FA36354DBD52CB8BB9B10FDAC181775BB7F59DAB01DCDE6
            85EDA2512AD725624A8141A7BD3D51A8BE8969596653BCE3AEACE12948F124C6
            E97647D9AA8FB39E9C334B75861FB9EAA94CC572793DE2B771C1942BFC1B79C0
            C733957588D3E8D1D99199794FFC216F29051987F7D8B6D8753C10D7B2E4D60F
            53C5283D06F1EA313D6AF5C97A4AA5DA590A53CB008FAA8CF154776A76C74B1F
            2F31B9687A4168BAAE5F7283219F13E83CD435F4A9580FD73496DDBFE4982B55
            B3552C4D103D996994EEEF1F20EA1A1FCF8D5C46FCB58F4F24B5674BAE4D3D9C
            2809ADD3DC976D6AE4877196D7F05849F846872BD42AB5B15C9FB6EBB24E49D4
            69732EC9CDCBB830A69D6D452A49F710628AF66ABC3C6D525A2F5424A6301CDA
            7C0FD6F5B02D912FF6AE5D29A4A7B5DE9EB71D34F994E78E13C5B57B8B6A48CF
            8857846659C08136F766414159293E4788FB888D766CC1ABADE975FA25EAEEEE
            50EB8132B38A27832BCFCDBBEE04E0FEAA89E9889FD32F3B2CA4D418F9E97580
            5C4A4E78638293F08F913DA1583258F6B491347C295C6461D979E937AEFF000B
            B7ADC226879BC6792F7C792AB35EA922EBA0E158DD4FBCC77CBCCB134D875870
            2D27C3A4526B44CDCF4AD3872277D43FE3CB31A0D2C3AD300FC8627B164C6CBD
            F73B62A7D4ABB4FB0EC8A95DB563BAC484AB938E01CD5BA9EEA07993803CCC6B
            2AE2AF4FDD15EA85C553737E6EA330B9974FEB28E71EE1CA263EDBD7CA291665
            32C3937B1335A7FD6261293ECCB35CB3FB4B231FB06213C7D21EC96C8E46CF92
            D69473E6761FCADC3C4DFDC162543F5DE4A927B0268BAB5735EA9F3F5192ED68
            56884D627D4B4E5B5389500C347CD4E77B1F55B57846E0AB5514D2E9CECCFD20
            37503C54794467F473691AF4DF40656E4A9C9F6354BD5DF95DCDE1DE12B82996
            07C8A3E707F948CE17BD47B79C453DB3DC606F2FCD47FB3F18ECD533FE1F4264
            FD472EB3E99AE6F694DF89DA5A83A2DC3BB3EF2A8B4F937AAB516E581254EAB2
            B5780E64C64E9761B97650CB290942004A40E822DBB2699D8CB2EA2E270B7BBA
            8FD81D7E27F08BA62DD8147C853F2CFE93F1ECD9EAA36D3A8E565D46E4D48421
            13CA352108411220AFA527471CB86C5A36B0D2648B9356C39EA3525A13957A93
            CAEE295FAA874E3CBB53E713AA297745B949BBEDCA9DAD5D9444D53AAD2AEC9C
            D32A190B69C494A87D862DCD1895858565D0D53A8AA1B38D871EADABF3DB139B
            63DD5796BBACA3A7D5698FF95680DEEB2167F4F2678271FB1EC91E1BBF08C1B4
            168ADC1A09AA156B06B8DA94CB0E17A9D358EECD49AC92D383CF1C143A2811C7
            198B52C9BCAB9605CF23765BB34599C91737C0E69713C94850EA950C83FBE39A
            E99E8CB7496CD7D19C246E2C3B9C3E4723D77AEB34F335ED12B0DE0ADA4CB4C2
            90E9929938753C50A3FCA27C7DFE31EB8B074CF52AD7D67B519ADD1E603538D0
            489A96DEF9D937B1C41F149E383C888B9D3559990704BD59A38E49790382BE11
            F23D5D9B3D3CCFA795BAB2B0DCE69CEFE1BC7D8C14906F282F62ABC79E66465E
            6E526645F6F7999A429B713E214307EE8FB979B969A1961F42FC81E3F647AE4C
            4BAA69B44D6434A56EA8838C03D630A263C4A180EA9BC6782B6FBD809216B075
            23486F0D3ABB276DC9BA44ECCB2D384CA4D372EA52265927BAB040239731D0E4
            456B4EB66DD54D447D0E4BD01DA553891BD3D514299463F51246F2FE031E2446
            CFE62CA9A2BCCB4CCBB8DF3497320E3E00C7AA4ECB6D242A766B7FC50D8C0FB4
            C7D0234E74A65A714D151B5B2817190BAF6F581E3991C1461ACA568D62EEC580
            B457665B3F4D3B198929335AB80F15D4A61B196FC9B4F26C79F33D4F20243D26
            DC95A5A3D6E796871D48CE55EC23DDFBE3D6F4CD26DF970DE10D0C64211ED2BF
            E3C4C634D49D55A0DAB4776B97755D9A653592771055953AAE894A4715AB8721
            1A6D51652D50A8B45E6AAB5DD168C6E3B001B3861D4163F293D7F3631AB1EFDE
            AE4BB2F2956651F71538DCA53E5D2A5BF32F2C213BA39924F24C6BEF68EDA6E6
            7509C7ACDB21F725EDB6D452FCC8050E5431E20E0A5BF04E013D7C05BBAEDB47
            5C7AB932BA448076976DB2E12D4A25785CC6392DE239F884F21E678C61CE11D3
            344F42266CE2D9B7EE74FF00A59FA63F917780CF1388CE8D8C819C9C430F34C4
            22696C55B0ACF6A94C4A6A7EAE539F93B41A297A9F4E706E395639C8528734B1
            E7CD7C870C9385F6BED11FEE11ADF5AB62425D4DD0A7D5F29D18E3004ABA49EC
            C7F9356F23CC241EB1D61D03DACE508C160456953CD5269586F7017F0EA592B6
            1BD41536ED5F4D679F1B8BFF0094A9E09E214004BA91F008563C947AC4BF75D0
            F3A57C94A00A879F53F9C6A9EC9BB6A762DD94CBB68EE944D536612F000F05A7
            92D07C9492A49F22636716CDCD4DBC6D9A6DE142743D2B3EC25E460E781F6907
            F592411EF0447CCDED6347DD41697E2310F873E7C1E07CC63D77A9786E761B55
            7611F2DAD0EA12E36A0A4A864111F51C788BB02AF242108F11210841123C753A
            9B54E6B795853AAF611E3E7EE8E2A753669ED64E14E287751F99F28A453E9EFD
            59F33D3C496C9C8FD6F21E022469695A5BCBCF83078F057A38C11AEFCBCD29B4
            E7AA8F9A84F925B27383F4BFB223C6D3FB4B0A4A26B4D74EE7D266C8ECAA7506
            4F060638B2D2870DEE8A50CE388E79DDF5ED3BB4AA2DA6A674E34F2771545A54
            C54A7D92312692305A6CFF0084E7923D8E18EF7B30C14A52D456B51529472493
            924C76ED01D057573996CDAECB98318E33E0E70DDB86DCCE175F8D513990DC32
            5C1F124C48FD8FB642AF6D19718ACD6D3314DB1E96F27D7A7420854E2C1C9966
            09E05447B4AE21008E64807C7B236C9771ED1F75266A791334EB2A98E8F94EA4
            9182E91C7D5D9278170F53C424713C700EE16D6B5ED8D3BB564AD8B6A9D2F4BA
            35225D2CCBB0D8C25B42478F324F324F124927898FA0E9A983C72927442D3EDB
            B6BDD07BBD3E321F0FAF92FBB7EDFB66C1B6A52DFB7A9B2B49A3D2D90CCBCBB0
            8096DA40F0039927249E64924E498F8A1565EAD4FCCB890512ECA529424F3249
            3C4FD916B5C1703B577CB6D9289641EEA73ED7998AF58ACA912330F1491DA3A0
            038E600FED8C68AD4F7DAF6C107405F79DF8792D4E4A330533A597A47EFBD43D
            F4B05CEE4A698D9B68B4E948A9D6DC9D7520FB4961952467CB2F67DE046B1227
            E7A5A2A0A55D7A7F4A0AEEA29F3B3047997109FC8C403317AB0DF315BBE8F335
            2CF671BCF8AD95ECAD6CA291A4968D3C37BAA9C6FD71DE1C497565649F8103E0
            23395E736512ECC8A4E37CEFABDC397DFF008459BA354E4C850EDB910384A529
            847C4329115DBAA63B6AC3880721A4A503ECC9FC63E43AEAD3F8756D65FCE9E6
            23B2FBFD42947B794AD634E4D17AA3C2108E7AA5122975AAB7A9A0CBB0A05F58
            FE88F1F7C77D52A4DD3E5F7B20BABE0849FC629948A797566AB503C32569DFE4
            7F58F94485240D637DE26E88C86F2AFC4C00728FCBCD24D992A1C83F5FAE4CB5
            2ED30DA9E71D79584B480325449E5103F68AD769CD5EB8FD5294F3ACDB34E514
            C9304149795D5F58E793C803C87993177ED4FB432AF59D7B4FACC9F57C8128E0
            13930D9C09E7927D907AB693F05119E40188E1EEE71F447B3BD0B7D1016D5A6D
            F8CE1CC69FD0D3B7F988EE1C49BB0A798C8E5D92F2F3136FB72B28C2DE79E586
            DB6D092A52D44E000071249E91B7AD85365646845902EBBB641937B5C6CA1C9A
            24052E9F2C40526541E87915E39A8019212230A7A3CF63A536A92D7CD50A4616
            087AD9A74C0CE32384E388F8FCD83D7BF8F60C6C47792071C08EE3474FABF11F
            D8B9FE915AFCA934901C0748EF3BBB1744DC9A2759F57754A0DABDB0938DE1E1
            9F08F1D56AB6E59D477AAB5AA948D229B289DF7A6269E4B2CB69F1529440111A
            B68CF480695E8CA66EDDB4D6D5E175B454D195947B12B28E0C83DBBC0119047B
            08C93C894F38D686B5ED1BAB1AF959F94AFF00B91D7655A244AD325BE6A4E593
            9FA2D0E055E2B56547871C000573544513B580BDDF7B560D9D6154D680E7F359
            C76F50F9A9C1AFBE93FA0510CE5B7A0F4A6EB5389CB42BB3ED2932883C8A9A68
            E14E11D0AB7539E8A1CF5F9A85AA5A85AAD59557F50AECA856E709252661DEE3
            40F30DB630940E038240E422D5E119074D342751B54DD4396F518B34E52B0BA8
            CDE5B9748CE090719591C78241E2220ED2B5A1A388D456C818C1B49B87DF8ADD
            A82CAA6A01742DC779C4FDF52C7DCB8C5DD65E926A46A13813695A53D3AD9E6F
            9486981EF75C211F0CE4F489A3A5BB1E69E5A2F313759965DD5564608334DFF1
            74ABC433920F3FA65588CECE535BA62132A94B2D14F00CB4061B1E071C07B847
            1DB73DADC7135DF83C3AE061AEFBC36FE03027BC1E0A50346B6AB8E3B96B9EFC
            D97B5434F2D47EF0AD2296F494A147ACA65668ADC68288014414804024038279
            E7964C622898FB61EB7D359A33DA4F6E4D35333934A4FCAEE215BC25D0921419
            C8FA64819F0031CCF08711BBE845A76ADB1650ACB59A1AE7125B70BAF6E17122
            F399BEEDE2E2BC7800DC16DEFD1B5A853F7CECE2C532AB38B989AB56A6FD1D2A
            70E55D804A1D6BE012E940F2444927EA0646E044A3A7E6A71B0527C16387DFFB
            A2357A352C19EB2F66E62AD5367B37AEBAA4C565A07DA12FBADB2DE7DE192B1E
            4B119DEEF9C0D57A596939F574A1440F7E637DADA934948C96FC411F7DCB98D4
            42C9ED0998CCAF3DFF00D55EC7946B43D2B3A6AAA7DDB6AEAB4A4B619AACB2A8
            F38E2470ED99256D67CCA14A03C91E51B308C3FB58E91235AF42AE4B35A954BD
            52431F28528E32A44E33DE46EF9A86F23DCB3123531F2B196AC7B26AFDCEB192
            1CB23D4568E412082938238831B3BD07BFDBBFB4D6897197C38FB92DEA73E339
            21E40DC5E7CCE02BE20C6B19C6D6D38A69D4290B428A54950C1047307CE247EC
            5DA9CCDB9764D69FD566837277010E4A15AB094CDA47B3E4569E1E65291E11C6
            7DA7D86FB52C8F7B805F240758716FEA1DD8F62EACC20E0722A6F9E788474074
            3331D8B8709738B64F2CF51F9C79EAF534D3D8EE905D5F040FCE3E596C0E9240
            C60CF259AD6171006D5D15BABFAA27D5658E5E57323E88FDF1E6919394A449BB
            5BAD4C352EDB082F2DC7D6108650064A94A3C06071C9E50A4D3D294AAAF52584
            8482E6567000E6547310DB69EDA2DEBF679FB16CE9C29B7251CC4C4C3671EBEE
            27CFFC183C87D2E7CB11BA68D68DD4690D57E1D458306323F601B871DC36F502
            55734AD85BA8CED5E0DA436909CD4E9B72D4B4DE765AD69750DE5714AEA0B073
            BEB1D10081BA93D464F1C0181B943AC4E7D86F61B72F9724758357E98E356FB4
            B4BD49A43EDE0D448E21E741E4CE790FA7FB3CFEAAB0AC2A5B1E9594140CD568
            EF276927693FD305055D5D151446698F571E0152762DD84A7B551C92D50D5B92
            7652CF07B590A728943D5520F052BAA18CF5E6BE981C4ED098628D6AD1D89292
            9662429F22CA596186501086D09184A1091C000380023EE6E6E9F42914929432
            CB490869A6D200C01809481CB8458158ACCD56263B578EEB69F61B1C923F3313
            15B5F0D931EA33179FBBCAD06592A2DB9B9497060C86C1D5C7795DF5CB8266B0
            E140CB72C93DD6F3CFCCC7C51683375877B9F36CA4F79C2387B87898F55BD6C3
            B53226A6C2912A39742E7BBC079C5F8C4BB32CD25961010848C0481C0444D059
            735A4FF7AAC381F1F40AAA9AD8E91BC8D3E7E5EA574D3A99294B60312AD048FA
            47AA8F8931EB842370631B1B43582E0140B9C5E759C6F291C13811CC7C3CE25A
            696E2D584A4124F80115AF168E36B4BAD579ED1F7FD6CBBDA213587A4DB39CE1
            0C61903E1B9148D9EADD4DD1AC96BD31C6F7DB44E09B7063E8B292E1FF00562C
            9AFD51DAE57AA55A7944B9509B7A6964F3DE716547F18CF3B0F529339AAD51A9
            388C8A7D19D520F82D6E3691FD52B8E75A5F5CEA1B16AEA5B9863AEEB22E1E25
            762A588471B231B001DCB625654A808989D50E64369FC4FE5143ADCE19EA9BEF
            67290ADC4F924708B8A92EFA85AAE4C8E0ADD5A87ED1381167E73C63E5BB7241
            4B645250B768D73DB979954D23794A99663B0DC12108469AA4D2385A928495A9
            402523249E91CC522E29B28974C9B472E3E7181CF1FDB17E9E133C8231B554C6
            6BB83579A9E8357AA393EF0CB4D1EE03F70FCE21FED99AACAB96EB6B4EE9339B
            D4DA0AB7E7021594BB3847107C7701DDF2255E11277566FB93D21D31A85C0B5A
            44E86FB09247576697C13EF038A8F924C6B5E6E6A627A69E9D9B754EBF30E29D
            756A392B5A8E4927C4931DC3D96580DAFAC7DB52B7E1C5CC8FF9B69EC1E2782B
            7552871D56E4BE1A69D7DD430CA14B71C5042129192A51380079C6E9B62ED006
            741346E9F4FA8329FE11D7426A559731C52EA877191E4DA309F356F1EB81027D
            1D5A06DEAB6AE7F0E2E0A7F6F6F5945B9B29713F36FCF9C9611E7BA476847EAA
            73C0E0ED92AB36E4A4A1F57415CC39DC6900712A3FBB9C7D1F48C1130CEE5CFF
            0049AB8C8F6D146789EBD83B3356ADE1545CE4E26992F9521A3DE09E3BCBF0F8
            454ED9B68C8284FCE81DB91DC47D4CFE71E9A15B6DD37F8DCE10ECDAF8957309
            CF3C79F9C614DAB76C2B33671A22A9F2C59ACDE538DFF12A4A1CE0C82383D304
            71423C07B4AE18C0CA862D350DF29AFADE91C86EDDDAA175DF386D1518BFE7BF
            A82B97692DA76C3D9BED4356B81E4CF56E712A14BA332E80F4D2C0F695CF71B0
            7195918E38193C234E1AB9ABB7C6B75E9357DDFD5313550981D9B6DB60A58956
            41252CB4924EEA1254AC0C9249249249269FA83A87786A9DD73D7ADF55B7EA95
            59F70ADC75D3DD4273C1084F24213C82460011E0B66D8AF5E35A96B7ADBA6BD3
            D3F36ADD6DA6C7DA49E4948EA4F011E56D6B754BE43AAC6E26FC0003692B75B2
            6C78ECD66B1C5E733F21F78AF5D85684FDFB7852AD1A68576D52984B45406771
            1CD6BF704827E11B5CD35B469D459490A3D2E552CD3A8CC36CB081C8048C27DE
            78649F1F7C61DD9EB673A5E95C921D286EA5734EA00999CDDEEB293CDB6F3C93
            E2799FB04498A6C93343A694BAE03B80B8EAF1CCF58F9F6DDB659A676BB1D05F
            EE74F79D638073F7F50C33D97E57A91AD9C53C4583A4E54EBBAA7D84B8A7B2BE
            FBDC578E89F0F8C59F1E89F9C5CFCE3B36BCE5C5640F01D0479E390DBF6A3AD7
            AD74FF00A460DEA1EB9ACBA3A714D1066DDBD69084221165AA256D4B9C9C97A5
            B4AC6F1DE5F97FDC230FED6FA9CAD3FD3D6ED6A2BFD8D4EE10A964A927BCD4AA
            71DAA8799C84E7F58F58CCB20D76D589C9A5FF0025F369FF008F87DF1AFADA6E
            F47EF4D61AD385E2B94A4AC5325539E0943790AC7BD6567E31D4BD9E586CB66D
            989920BE3806BB86F76170EFBBB015554BF55A18162A8CA5A2FA9548D17F5ED4
            4919396A95EA942A52DD69F68AD9A629430E4EB80F052C2494B68FAC4A95C000
            BC5B08FA95AE2C3785172C4D99BA8EC8E7C782F7D7EBF5ABA6B73B71DC75398A
            854EA2F29F9A9A7D654E3AE2B9924C56F4DF4DAE7D52B959B6AD895DF715DF7D
            F5821A966B3C56B2390F01CC9E023DBA51A4775EAE5C08A3D0258A255A20CECF
            383E6A591E24F551E891C4FBB246C6346F46685A7B4266D8B5A5B08185CECF38
            91DA3EE755A8FE09E407DB1CFF004C74D5961FF71A11CA55BF26E7AB7FEA77A7
            69C15C01B1B759D8342E8D15D15A0E9CD05AB6ADA970A71412BA854169C3930E
            01C54AF2E7BA9CE003EF319BE56564E912650D80DB6D8DE5ACF5F12612D2F234
            69229494B4D349DE5AD479F89262C5ABDD0BAF3AB54BA94D53992770AB876C47
            359FD5F01F13E5CA5E59A3B0BED2B41DCA5549993992760DC06D3F40A34996D4
            935598463EFBD5AFACFAAD4AB12DAA85E95A512CCAA7B39496DEC29E74FB081E
            64F127A0C9E91AC0BB2E8AC5EB71CFDD15E992FCF541D2EBAA3C874091E09000
            007801194F6A2D635EA6DEABA4522737EDEA12D4CCA841EE3EEE70B7BCF38C27
            C864733187A9F213B559F97A5D3655C999B9B752C30CB69DE5B8B51C25207524
            98EA3ECFB46A4B2E95D69570BEA67C5DFC2D3886F0DE7B06C526756368637001
            566CFB1ABB7B1AC2E90C665E854B98ABD426143B8C30D279A8F8A945081E2542
            2DE8D8FDFF00A1B2DB2DEC0B735367434ABA6E93222B7308009ED1C7918974AB
            99436323CCEF1EB1AE0C4749962E4AE073B947D0568AE0F7B3A20DC38DD75E7C
            54A9D842DE4BB5CB9EEA711932F2AD4834AC72ED15BEBFF668FB627DCAAFE4BB
            503C0E165A2A1FB4AE5F888889B0ED1FD5B4BE76A7BB85D46ACE007C52842123
            EF2A896F76AD32D4A97934700A50481E491FF747CD9A435C5D6E5A95F7FE5344
            6DE06E03CC2BF5635DD143BCDFDCACF84211C63352C914357FCA55E091C5A951
            93EF1FDBF8455676653292AE4C28FB2938F33D228D29372B41A0CEDC35473B26
            1969732F2CF46D00927EE312146C7358E91A313CD1D655E6731A5FD8A26EDC57
            E2AA5735274FE4DDFE2F4968CE4D007829F738201FD940FEB988C6D34EBEEA18
            61B52DC7141084A464A944E001E262B97DDDB397DDE357BBA7C6EBB549A5BE11
            9CF66827B881E494E07C232F6C41A44E6AF6D0B6FC8CCCBF6948A02FE5BA9923
            292DB241420FEDBA5B4FB8A8F48FB23452C5162D954F6781CE006B7F31C5DE24
            A87AAA86C11BA67E405EB6A7B33E98CAE8A684DAF663FB8D4C4A4809BA9B8A20
            0F5A74768F127C12A51483F55223589B726D32FEBE6A5AE916F4F95D996D38B9
            7A62507B934EF10E4D1F1DEE49F04818E6732A7D23BB5126CCB795A1565CE62B
            75C602AB530D2F064E4D5C9918FA6E8E7E08FDA18D61728DB6AE600722CC866B
            57D1FA073DC6D19FA4EBEEEDDBE8BBA4E4E6AA138CC848CBADF9899712D34D20
            654B5A8E0003C4931B1ED9FF004925F48EC5669930DB6AACCFEECCD4DE471CBB
            8E0D83D5280703CF78F58C15B1B68A89B7FF00BACDCB244B4CA94DD19A707052
            F929FC75038A53E793CC0895B735CF45B3E893370DC13A9969295482B59E6493
            84A40EA4920011F347B53D297DA754347ECF3ACD691AF77EA7EC68DF77FE5D4B
            748DB70D62AF9B5271329273EEAC121A487303C818B7A61E5CCCC3B30E7B4EAC
            ACFC4E62AD6D1ED133F2FF00E12595FF001F7C516398DA35123ECBA4889E68D7
            EFD6F42158818D15123B6E1E49084235E59A91F0EB4970A147816D5BC0FDDF81
            31F708F412D3784C945EDB3B4A6EBBB5543BB6D4A24DD55524DB92736C49B2A7
            5E4A54A0A4282120A9433BC0E070E11F7B32ECC13969CEB17F6A1C9205553855
            3A9CA01665547F955F31DA72C27E89E3CF189754AB799AB4907DA9B2D389514A
            D25391E47EC8AFD2ADA93A6AC3EA5179E1C94A1C07B8475FB2ED0D22ABB0E2B1
            61D5640463203CE2C26FD5CF890701BB0DB193D7410937E2E1B17C5B744F9358
            331309FE30E8E5F513E1FBE29175D5CCCBDF27B0BF9A68F7C83ED2BC3E1155B8
            EB89A7B26525D40CC383A1F6078FBE2C9E27893C620B496D182CCA5162D0643A
            47E5D6733DCB1E8207D449EF53762728A0344D5EB65D032C4B72F3C7EF3C63DB
            5D9EF53942841F9C77BA9F21D4C516BF70D3F4DEC5A95DB572372465D530B4E7
            056BC610D8F32481F18D4A869E42D1C98BDF21D568E270FA2D859F0D85E76E01
            458DB7351BE56B969FA734F77F8B51D1EB73A527DB9858EEA4FECA38FBD67C22
            3236D38FB886596D4B71C504A509192A2780007531EFB8EBF52BAABD50B92AEF
            76B3952985CCBCA1CB7947381E007203A00233F6C15A28EEB0EBC5366E7A5C2A
            85696ED66A2549CA5C52143B167DEA73048FAA85F947D8DA2F61B6C3B360B363
            CDA313BDC7171EFF00050D5752DA789D3BF202F5B36D9434886896865B7664CB
            494D5172FEBF54231C66DEEFAD39EBB9908CF5DCCF58D6B7A45350577CED2F57
            A7B4F6FC9DAD2AC515800F0DE482E3A7DFDA3AA1EE488DB95D97252ECCB5EAD7
            6569EECA428D22F4F4CAFC1A69056AC79E046826F0B9A7EF4BAEB177550E66EB
            33CFCF3DC72029C595103C8671F08DBAB488E36C63EEE5A768D31D5357255C99
            FCCAE6CCB7DDBB2EDA3DB4C83BD529D6A5891CC254A0147E032636E36353D966
            60225DA0DB326C06DB4A47048C6001F011AECD8D6CF55C5AB69ADBADE656DE94
            726D471C3B65FCDB69F7F794AFE646CB2D46112948726DCE1DA12B24FD503FEF
            8F9FF4E2A45A3A4F4D457F369D85EEE04FF46F7ADC2B1FC9D33AECCE0A85744C
            FACD61D19EEB20363E1CFEF262931D930F2A61F71F57371455F6C75C702B46A4
            D655C939FD4E27C567C31F251B59B82F9715B8DA97F5413140969D94A0DBD3F7
            24F921A9769D9A7481C771B049C7D862AD577BB0A73EBEA53BA3E3C3F38C75AF
            354FE0EE83DC73217BAA5D3C4B83FACEA928FC5719B64D29AC963A51FF007646
            B7B2FF00AAC8BF562277A801A837A54750AF1AA5E1531BAED46614E21BDEC869
            BE486C7925381F08BDB662D10A96BF6AFD1EC7976D629A85FAED6260726249B2
            0ACE7C5448427F5963CE31446CBFD13969B2C58D7B5F2E4AA7B69CAB354B69E2
            9EF6E32CA5C5241F0CBC9FB23EDDB3E92288329E21731A0003701905AE5B158E
            A3A47CADE9643ACA9C9232549B56832D4DA74AB7274EA5CAA25E5D86C00869A6
            D21284247800000231F54A79EAA4F2E69CCEF387094F3C0E822E5BE67DD4A58A
            7367095FCE2FCF1C008F1D9D47137326A2FA32D327B99E457FD918B6B3E4B42B
            1B4116433FBE0169144D6D2C06AA4CCFDF8ABB69089A45365DB9DC76C1002BF2
            F8E235CBE92ED9A2669D57FF00C20ED193DF929DDC97B8596D3C5A7C775B99E1
            F4543095782824FD2E1B257379282A40CA80C81E314FA8D3E8F7551A6A915790
            627E9D3ECAE5E665A61B0B438DA861485A4F97020C6CAE85AE8C424E430EC587
            435EFA1A8150D186D1C0ECF45F9EC8949B36ED4ACDBD2D2D606A54E2FD411BAC
            D3EA8E28ABD593C836EFEA0E1857D1C60F0E21B626C5971E82D5DFBBECE9598A
            A5893AE296DBA9495B94B24F065FFD5FAAE75E47079C5BE078C697A45A39476F
            D29A1B41B86608CDA7783F77E4574FA4AC8EAA313426F07EF15B55548B734DA2
            A96FCF37B8F242D2A69614DB893C41491C31F747D5264A744F3B3B5149ED3777
            52491F68C7908D77698EBEEA3E952BD5E85561354D57B54E9D05D63DE9190507
            F648CF0CE6324DCDB6F5F75AA1CC52A916DD3A91353282D99C43AB716D82304A
            01C00AF027388E0D5BECB6DF867F77A62C923761AF7DC40E20E3DD7A94157CDB
            8AB2B6A4BC51786B1D6152EF87256924531920E47CD642F1FCF2B8B4B492C69B
            D4DD4EB62C1926D4B72B9536255581ECB6540B8AF725014A3E422D352D6E28B8
            E28A94A24A944E49279931393D16DA41335CD43ABEB0D46489A7DB92EBA7C83A
            A4F033AF270B29F12968A81F0ED447D0F62598CB3E961A08BA2C686F70C4F6E6
            A16D2ABF74A67CC73030EBD8B6612529236F519890946833274E96432D200C04
            36DA404803DC008C7A90FD62A98E6E4CBBF664FE43F08BCEF29D4CAD24CB8561
            730A0803CB99FF008F38A358F225D9C767949EEB29DD49FD63FD9F8C5EB5FF00
            BED6C544DC8627EFABCD73FA13EEF4EFA9399CBEFAD5E92F2E89661B976C610D
            A4247B8476C702398DA1A0345C1439379BCA42108F578908420891D6EBA96D49
            0B384A8EE83D33D23B23ADF690FB4A6963BAA1831E3AFBB041C5606DAF765FA3
            ED2360996964B3297651D2B7A8B3CBE0378FB4C387FC1AF1FCD383E20E9AAE8B
            5EE0B26E09FB56EBA4CC532AD4C7952F352AFA70B6D69383E447504641041048
            2237FB273EB6664D2E7D603E07CD2F90793E23CFC4460CDAA763BB2B690A526A
            2DA9AA25E126D9449D5D0D67B54F46A6123F488CF23ED278E38120C7CB136A9B
            AF1F48663E5D6B66B1AD83671E42A3F2CE4777D16A06C7BF2EAD39AEB770DA55
            4724E691C160716DE4754389E4A4F91F860C4D3D2EDAD74F6FD96669179AD9B7
            6ACB484AC4CAFF008A3ABC712874F0467980BC639649E7113567457527446E27
            2DAD44B6E629EE8510C4C80572D3491F4DA7470583CFC47500F08B1F11CFF49F
            42ACDD2617D534B65193DB83875EF1C0F65CB7F8670E687C66F0772DAA394091
            9B6D3334D9A010BEF24A141683EE223A5547ADB7C1A9EC81FE354235A96D6A35
            F967292AB62EEAAD392920F66C4CA8367073828CEE91E44464DA46D8FADD4C18
            9CAA532A83A7ADD3D09C7FA2DC8E4F59ECA6DC80DD493C72B7F88169F23E6B39
            B5AE19AD84DB1735C34965325526DA9B9748C254A7087123C338391E47ED8A85
            66FC5B12EE3EA758A7CB2012B75D700DD1E25470046BAEADB676B5D499ECA4E6
            E8F4B3FE1252402947FD2958FBA3165D1A877D5EAE172EABAEA7530493B8FBEA
            2DA7273C103BA919E806224A874074A276086B2ADB147FC3CE75DD770FFC9604
            90533E432EA0BFC3B94CBD59DB2ECDB615354FB3142E7AC0DE47AC059F536D7C
            812BE6E8F247038E0A110DAFBD44BC3522AFF2CDE1597A75E4E434D93869849F
            A2DA07048E5CB9E0662DBC45FDA43A13AA3AE55C45134EAD7989F1DA044C4E2F
            E6E52547553AE9EEA7038E0654790049023A3E8DE85D99A39CEA56174A737BB1
            71EA3B0755DC6F49666C6DD69080D1DCAC465A7A65E44BCB32B75D7141284212
            54A528F2000E24C6C2B63CF4793AB724B5375FE95B8DEE25FA7DB2FA30AC9E29
            726C1E581FC8919C9EF631BA73CECC1B0AE9E68276573D7CB373DE3BA313EFB5
            F31247A8976D5C8FF8C3DEC701BA090645566E094A3B4428871E3ECB40F1F79F
            011BDB618E959CB549B805A55A76FBEA8FBB50DF71DBB4F56E1C57B5BF549243
            328D25A652006DA6D3848000E0123C001C84463F480ECF83597489CB96834F2F
            5D1670727A4FB34E5C9895C65F63038AB2005A473DE4607B4739526EAF3D393C
            27DD78F688565007247908C894D9B33F22D4CADA2DA969C94A875FDD16E8AD38
            AD473E202E032E237A85314B65C91D434E3F7876AFCF3711C0F3892BB1F6B535
            6B5615A6B71CD14536AEEEF53DD5ABBB2F3279A0E79257C3DCA1E64C57F6FF00
            D98263476FD73512D69002D0BA6616E04B49C264274E54B648E410AE2A47F387
            0DD1989885AD0A4B88514A92729503820F8C6BBA4760C16E514966D58C1D91DC
            7638757960BA4D155B2AA26CF1647EEE5B622E7C9CF77F1EAAEAB81FF06A3F91
            FBA3DA083C44478D98F68494D43A4B561DE73605C528D06D975E3FF8C1A039E7
            AB800EF03C4FB433DEC6712ECCD155B8E053F264F75438A9BF23E223E40B6AC1
            ABB22B1F4354DBA46F7386C20EDBFEF152ED225178CD55A11D52F372F3490A97
            792B07C0F1FB23B16B4B692B5A82523992702204B1CD3AA462BCB883715CC53A
            A9586A4125B4616F91C13D07998F254EE009265E9FDE51E05CE83DD1D74DA293
            FC7AA8AC0195EEACFDEA262461A36C4D12D4E0360DA55F6441835E5EE5D74EA5
            BF517BD7EA05450788079AFF00708C07B4AED38C5B6D4CE9E69C4F21754FD0CF
            54585829931D5B6C8E6E74273DDE23DAE548DA336AB6C226EC2D2E9EE241667A
            B0D1E007D26D83F715FBF77C622328A944A94A2A278924F131DB741FD9FBEADE
            CB56DB65CD18B233E05C3C86DDB860B127A8321B864B95AD6B5A96E28A94A249
            24E4927A98CEBB296CAD756D277686D01CA7DA74C7506AF5423181CFB167A29D
            50CF924713D01E3657D94EEFDA4EEA0DB497E996A53D60D52B05BCA46307B16B
            3C14EA87C120E4F4077136158568694D9F236759D4B629947A5B21084200193F
            49C5AB9A96A3C4A8F1263E81A5A5D7E7BF0685A8DB76D0A31C8406F90F87D782
            ECB2AC9B474BED292B4AD1A54BD2A8D4A6771A691C001CCA944F15289E254789
            316F5C570B95677B06494CAA0F747559F131F771DC6BAA3865A594532A83EEED
            0F89F28E8A0505EAC3F956512E83DF5E39F90F3886B4AD07DA120A2A3E8E586D
            FA2D7296985383535271CF1FBCD7DDBD6FBB577BB477289641EF2BEB7908C82C
            CBB52CD25961B4A108180903808E25A59996652C308086D030120728ED3CA360
            B36CD8ECF8EE18B8E67EF628BABAB7D53AF396C0B591E9646969D45B15E20EEA
            E8D3291EF0F0CFE222089C758D89FA5A688E6E69EDC611DC0A9E912AC723F36B
            03F1FB235D9189583E2B82E8560383ACF8EEE3E656DEB4B9D43B2D4B7118DD72
            9CD94FB8A1261545972A534B279BCBFC4C5ADB3F579154B16CCAA85EF07E992E
            CA8FEB06F70FDE22E7A80299F9949E61D5FF00AC63E2BB575A2A034CECD93480
            F70FAA9A636EAA2EFE11E6BCF1D730FB72CCADF74E1281931D9140AD3CE4FCEB
            74B973900F7FC33FD8235EA583979354E4313D4B3E366BBAE392EA939776B93C
            A9C994E1941E5D3C923F388F3B5A6D01F24B2FE95D953CA44E38908AB4D3271D
            8A08FD0248FA441EF11C81C73CE327ED01AB929A3161EE52DE6FE5EA8A552F4D
            68E1452AC779F23C139078F024811AEF9A9B9A9F9A7A767661C7E61F5971D75C
            56F296B272492799263B57B37D126DB138B66B5BF0633746D39123F51E03C4F5
            636EA67D63AADC97544C6D83B63A77576B0C6AA6A2533FFD4BA63C7D5255D047
            CAB30823863AB293ED1FA446EF20A8C4BB306804BEB15CB315DBD6A8CD074F6D
            ADD99B82B132F065B09CF765D0B3FCA2FEE009E7BA0C9DD6AF48EDBF68523FB9
            A6CB96FCB4AC853981252B5A7A5821861094E07AACBA87103A29C1827E891C4F
            D190318DF892E5B06F5ABDA7515131F73A21CE399D8D1D7BCF7DCA676B1EBFE9
            3ECF96EA2A57D5798925146E48D32592173530523825B693C424631BC7081C32
            46467597B476DF7AA7AD4E4DDBD6A3AF5A368BA14D7AA4ABBFC6A6DB2083DBBC
            3070A078A1384E3812AE66385CD74DC97A56662E2BB2BB3B56A9CD28A9E9A9B7
            94E38A39CF33C871E438478652526E7E69B929195766261E504B6D3482B5AD47
            A0038931ED456B9E0EC6AB76768FD3D15CF939EFF01D43E6BA78F3262E2B234F
            EEFD45ABA28B68D126279F3FA45A5386994FD67167BA81EF3C790C9C08CFBA41
            B18D62B6862BBAA2FB94A93577D34C655FC65C1FE315C9B07C0655FB31342C7D
            33A45B7496A996F51E528B4A64700DA3777BCCF551FD6278F8C726B7BDA3C14F
            29A2B119CBCDBC741BC49DBD86EE2B60716C6DD690DC1472D23D8C6D8B73B2A9
            EA12D370D5720A64DB07D51AF2239BAACF5384FEAF5894F4DB46569B26DAAA05
            9A7C9B2809430D809C240E0900704FB847AD555A450D058A3B0261FC779F5F2F
            B7AFC384611D63DA5AC9D384BA8AB550D5EB5C4374C935852D27F5CFB2D27C73
            C7C018E49533D5DBD5A1B52E756549C98DFCB675DD85C36DD70DE5501D2CC39B
            CC6EFDA7A86C5976B17553E9322F2E55C629920CA0ADF9979611848E6A52C9C2
            401D498861AEDB608986E62D4D2698580A25B98AD118247221807FD73F01D630
            9EACEBD5F7AB73651579D3254842B2CD3255452C8F02BEAE2BCCFC008C6F1D47
            46FD9CEAC8DAEB7C891E3A318FCB676647AB2DF7AADA1B10D5677ED2BE9D75D7
            DD5BCFB8A71C71454B5ACE54A279924F3319BF64ED99AE0DA3F5058A7763312D
            6B52DC6DEAE54529C04359CF62DA8F0ED5601039E0654410306BBB2DEC597F6D
            0B5066B7526DEB7ECB695BCFD55E6C85CD0078B72C93ED93F5CF7471E24E1276
            D7A71A6D64E8FD9D2765D91496A9B49A7A380CE56E2B1DE71C59E2B59C64A8FE
            1811D969A935B9CFC1AB5AB66DC65234C101BE43E1F5559A753A91695025A974
            C966A4E9B4B964B0C32D8C25B690901291F0022C15BAE55EAE16B04AA65E031E
            009E5F01152B9EE1F951DF5495244B36AE63F943E3EE8EFB3294A7E68D49D186
            D9EEA387B4A3D7E1F9C43D7D4FE2D58CA48716038FCCF500B5CA788D1C0E9E4E
            9157CC70AE2311CC704E38C6E2A056A1BD21DA04F693EAFBB7B5169E5BB6EF57
            1C9D694DA7E6D99DCE5F6B8704E49DF03A851C7B2711664E72669F36CCFC93CA
            66625DC4BAD38838285A4E411EE2237B5AFBA2F6FEBE6995574F6BC4326691DA
            C8CE04EF2A4E6D20F66E81D707811D5254386731A45D4AD3ABA749EF4A9D8779
            53D72952A5BC5A5820EE3A8FA2E20FD24286083E06216B69C35C4DDCD2BA2E8F
            DA42B2010BCF3DBE2361F553CB42358295AD165B626DC6D9AF53D086AA52E957
            782C704BC81CF7558CF91C8E9937D4BD1265D9F2ED45CED508C609392BC728D6
            1DAD75DC5655699B82D6AABD4F9F63D975A2388EA920E429271C410418CCB5CD
            B4356EB36F2E8ACCBD1E9B30EB7D9B950946161FC63894EF2CA524F1E2070CF0
            C708F9E2DCF6595ECAE73AC57344321C9C6E31DF9DDBC6EBB1E185EB6B8EA4B1
            A42BF36B5DA0374BFA55655400032DD6A6993FFE1D27FD7C7ECF8888911F6EBA
            EBEEADE7DC538E38A2A5AD472544F324F53123F62BD94E7B687BDC55EE29479A
            B1E82EA1CA9BD928F5D7339128DA871EF01DF29F653D415263B068C68DD3E8F5
            13282905E7371DAE76D27E5B828FABAB653466694DC02C81B096C5CBD539E97D
            5AD51A5B89B4251CDEA6493A377E557927DA50E7D82483FB64639039DA24E4E4
            850E402D69434D349086DB4000701C1291F08F89696A35AB4566464255891A74
            8329658619404A1B4246128481CBC008B0AB15798AC4D17DD3BA81C1B40E491F
            BE364AFAE8EC9875198BCFDDE573C9249ADBA832C9830643770EBDE57CD56AB3
            5579A2FCC2B091C108078204566DBB58CDEECF5450433CD0D9FA7E67CA3EAD7B
            67D68A2A33EDFCD0E2DB67E9799F28BD52909012060088EB2ACA754BBDF2B31B
            F100EDE27E4153595AD89BC853E176D442129484A52001C001E11F50846DC05C
            A11210841123C15E438ED12A0DB4095AE55D4A71CF250711EF8F958CA48F181C
            57A0DC6F5F9DBEB12776105205E97320FB4AA5B647B83A33F8888FF7DD0176AD
            EF70DB2E20A154AAA4D49107A766EA93F9465DD8B6BA8A4EB27C9EEAF09AC532
            6251393C37D252E8FB9B50F8C72DD3D81D3E8E5631B9EA13DC413E4BB2C4E0EB
            9C36AD8E4C38116732949F69413FD6316CC56D6EF6D6AA51D5A99DD3F8FE7144
            8F956DE9B96740465C93079FCD7B46CD40FF00E6290842201662138E26283229
            F94EB2ECE9196993847E5FBE2A35999F56A7BAB070A50DC4FBCC5B3775D12BA6
            9A6F55BBA71092646514FA1B271DA3CA186D1F15148896B3E092501908BDF210
            C6F59FB0AF34EA465FBF0511F6CAD4C1755F6D5954D78AA42DA050F10783936A
            F6CFF353BA9F7EF460191929BA9CECBD3A9F2CE4C4D4D3A865865A4EF2DC7144
            04A520732490008E6A3509BAB4FCCD527DE53B3336EADF796AE6A5A8E49FB4C4
            AEF46EE8A2F51F5A0DF754940BA2590DA670A94382E797912E81E38C2D7E5B89
            F111F65E8E58B1D8D410D9B0E4D0013BCE6E3DA6F2A0EBAA9B4B0BE77EC1FD16
            C5B65DD1796D09D19A1D8A596C54BB3F5DAB388C1ED275D00B873D77709403E0
            811960A504EF14824758F2556AF4CA0D35FAB56A7E5E464A51B2EBF3130E06DB
            69039A94A3C008D6EED6FE9149DB8D33BA75A0738F49534A94C4EDC40143D329
            1C0A658736D07EB9014472DDE67737C91D3B002B9A52D1D4DAF392D1893793B0
            5FF792CCFB60EDE742D206E774F74BA618AB5EA096666638392D4A3D77FA2DE1
            F5390FA5CB74EAC6E0B86B77656A76E4B96A93151A9D45E54C4D4D4C2CADC75C
            51C92498F02D6B716A75D5A96B592A529472493CC98BEF49346AECD60AE269B4
            263B0916540CED41D1F352E9F0FD659E891C7DC32635DB4ED48692175555BC32
            36E249C87D5742B36CB86CE66AC62F71CCED3F4545B0AC1B9B526E266D9B5641
            53134E8DF5A8E436CB608CB8B57D148C8E3E2401C4C6C3742767FA0E96D3448D
            2194CED6A6903D7EA4B4E0AF1CD29FA8D83D3AF0CE4E22BDA3BA2D6EE9ED15BB
            76D392DDC84AA767DD00BB30B1F4967E27091C07DA632154AA12D4A60D22907B
            DC9F7FAA8F8031F3A696697CBA4CC7124C540D3964E948D9D5E03338E520E935
            1DC9C78BFC075AB86872121232CA128B4B8AC94B8E0EAA1CC7BA2897357DB984
            AA9D24ADE467E71C0781F2114F667EA0288B959649432D12A79DCF13BC701314
            A8D4AD5D25BA823A1A266A35CDC70DF981E209DA6F58F4D41F18CD29BC8387D5
            2108468AA5D210841179A558EC1D99247071CDF07E0235657B3534C5E55D6678
            284C22A5321D0AE7BDDAAB3F7C6D61B6D6EAD2DB692A528E12075311D35B3646
            92D44B9DCBB2D8AD35459E9B399F61F68ADA71C1FCA271C52A3D4723CF81CE7A
            B7B31D28A3B02B263689D5648000EB8900B761BB783E4AD4B7BFAD4188CC3A23
            B375D7AB332CD5A792ED26DA0BF9C9E5A3BEF81CD2CA4FB47A6F7B23CC8C448A
            D30D8BECAB5A71AA9DD936EDCF3C8C16E5D4D7672A8578EE0CA967F68E3CA253
            D06CB430D3426994312ED2406E59B0121291C8607048F211D02D8F68B2DA64D1
            68CB0B9C7032B85CD6F50399EB1D40AC59648E9DBAD29ECDAAD3D32D2BA15A74
            597B7AD6A5B74FA64B9CAD6077DD5FD25295CD6B3D49F21C801194D9664A9729
            BA8DD6996864927EF27C60FCC49D32577DD525A6903801F80118D2F8BBA62793
            EA2C153687392073C789F331A55F4BA360BDEEE56AA4C492713BC9DCDF13E51D
            1B27B6250D18307DF7AEBBA2E899BB2A068F20B2DD35A5654473731D4F97808C
            01B5B6B0A2C2B49361D01FDCAC571A2871483832D2782147F695EC8F2DE3D067
            2CD7EE1A3699D9750BB2BEEA5B6A4D92F2C13C56BFA0D27C544E001E2635B57E
            5E959D41BAEA376D75F539333CF1584E7BAD37C90DA7C1294E00F7465E8458D2
            E96DAE6D3ACC6084E1B9CFD8070199EC1B54E3C470304308B80FBBD50044F8F4
            69ECCC9AED515AFF007952D4A90A738A66DC6DE4F71E9804A5C9900FB4107294
            9E5BFBC79A6228ECF3A295BD7ED52A569FD214A665DE5F6F529BDDC895944717
            17EFC77523AA949F7C6F12D1B5A8964DB34CB4ADC9244A532932C89495652382
            5B40C0F79EA4F524C7D314506BBB94764169DA4969FBBC7EEB19E73B3E03EAA2
            C7A50E7552BB374B4BA4E04E5C924C9F301B797FF6235311B5CF4A836A5ECF14
            75A41C22EB9451F77AB4D0FC488D51C515DF9BD8AF68C0FEE3DA56C6763A914B
            1A2B6A77706666265E579E669C03EE488CF57ABC5538C319E086CABE24FF0064
            610D911D4B9A2F652C6300BE93EF136E83F84666BB544D6140FD16D223E42B7E
            52D6DA84E6EA823B9CE3F253E5BAD551F005516108473C520A8D5F714FBB2F4D
            68F79D5052BC874FCFEC8C35B61DF89B3F4B916AC839BB3971BA2500078A6590
            029C57C7BA9FE71F08CC74EFE3B59989D3C52D7711F87E198829B5B5F62F1D5A
            9BA74A3DBF236F20539AC1E05D1C5D57F4C94FF323A77B3EB17F14B72089E2F6
            42394775EC1DF77715554BB51819F78AC2A2279ECBB72513649D972BBAF97332
            DAEE4BEE617276CC89F6E61B6414A09EA11DA768B51FAA94638A80882526CB33
            138C31313299769C752871E50252DA4900A881938038F0117D6B26AC543542B3
            20CB1DA4ADB76E493549B7E9C70132B28D2424120702E38415ACF1E2AC0E0001
            F5644F11DEFDBB14057531AC0D80F46FBDDD436769F00AD4BAAE8AEDEB7254AE
            DB9AA2ECF556AD32B9B9B98755952DC51C9F701C80E40000701178685E924F6A
            F5EEC519256D52E50A662A73007B0C83EC03F5978DD1E1C4F1C622C9A0D0AAD7
            3D664E8143935CD4F4F3A9658691CD4A27EE1D493C008D92E8BE94D2F48ECB97
            B7A552DBB3CE61EA8CD24717DF238F1E7BA3924787BCC73AF685A5E346A80C70
            1FEF125E1BC06D71EAD9C7A8A928A3190C82BCA994D91A353656934D9644BCA4
            9348618690309421200007C04423DAEB5A57785CFF00C01A04E0551A84F1F595
            36722626C641E3D528E43CF78F8633DED43ACE8D31B39546A44C62E1AE214CCB
            6E9EF4B35C96F1F3E89F339E8635F6A2544A89C93C4931A17B28D1374F21B7EB
            85F988EFDA76BFE438DE760572577E90B6C3A397435715B76F5C097029156A73
            5BEAFD752067FAC22A0E24A5C524F451111A3624D46356B426EC19D7C7ADD05D
            3312793C4CB38ACE3F9AE6F7C14074892CECCA26265E50E0A2ADE23C33C7F7FD
            91CCF4A681F6455CD663C7E5BDC5BFCAFB88F003B4A46DBDFCA0DA3CBFAAE210
            846A4AFA4210822F5D36A9374B78BB2CA183ED20FB2AF7C55662F2A83ADEE32C
            B4CA88E2A1927E116FC22569ADBAFA384C104A5AD3B3D37762C79292195DAEF6
            DE57D2DC5BAB53AEACA96A39249E24C75B8E2196D4EB8A094A46493D047D45BF
            599E7279F4D2E4BBC0AB0A20F33E1EE118B4F0BAAE4C4E1992B2E38F5CDC325F
            32685D6EA8A9B741EC5A237474F21F9C455DB5755FE52AACB696D1A70196A729
            33553DC5705BE4771B27F5527247891D44483D62D4AA668B69EBF56250E545E0
            65E9EC757A6143DA3FAA9E67C8639911AE0A84FCE5567E66A9507D6FCD4DBAB7
            DE7567256B512544FBC931DABD97E8E7E2359F8D4CDF8517363076BB6BBB3CCF
            056AAA5D63AADC979C024800649E188DC96C1DA109D16D13929CAAB1B9715D7B
            B55A96F0C29A4A87CCB3FCD4104FEB2D5E5100F60DD9F3FBB6EB03157AEC817A
            D6B496DD42A3BC9F9B7DE072C4B9F10A50DE50EA94287589A3B6E6D9D21A2348
            7B4E34EE69899BDAA32E52B750A0A4D1DA50C0714070ED48F652797051E1807E
            90A46B626999FD8B48B7A596B656D9B4F8938BBE57F9F72B43D22FB56506856B
            D4B67EB49F13B5DAB210DD69F6D7DC9097385F6448E6E2C6EF0E893C79811AC7
            8EE9D9E9DA9CECC546A334ECD4D4D38A79E7DE595ADD71472A52947892492493
            190344B45EBBAC7728A7CA6FCAD265085D427CA721B4FD44F8ACF41D399E5115
            6ADA905142FADAB76AC6C1792760F99F353B6659ECB3E110C789DA7795287622
            B3574BD399AB99C670FDC33A43448E2A69A2509F86FF00691302B4534AB77D55
            B3C7712C8F3F1FCE2D2D35B2A42814EA751E8D2825E9547652CB29CE782470F7
            9EA4FEF8ADDE939BEFB32293C1B4F68AF79E5F87DF1F31565A2FA88ABEDF9010
            673AACBF3D5C878792B9391354C700C9B8956D42108E5BB54C2A55C0A2A61996
            1CDE7523118236DFAF8A5E98532DE69785D5AA68DE1E2D348528FF0058B719DA
            731335C9497E696925D57BFA7E02221EDD75D13377DBD6E217912322B9958CF2
            53ABC0FB9B8E8DECF687DEEDFA38C8C1BAD21EC06EF1017B39D588051863735E
            8FEB45169ECAF689535B93159F59AB3E718DE2EBCADC3FE892D7D91A6869B53C
            EA1940CA96A0903CCC6FDF4B2D9166699DAF6A06F73E49A44A4A293E0A43490A
            FBF31F5F59EDBDE5CB45D2C975608E21B4DFDDFD5526F078BF5C5B49E3D9A528
            03CF9FE717C53649B90916651B030DA707CCF53160B47E52B9828F10E4D67F9A
            0FEE1191C728C2B1409E79EA779B87DF72D6AD02638E3877043CA28B51333487
            D55495429C615C665A1FEB8F3F18ADC7CA86F0C633989D9A2E55B70371191DC5
            46C6FD43791785E0229371D2DE977D962724A6DB532F32EA02D0B4118521693C
            0820E083E3104768EF464D36B4EBF756CFF38C532696A2B7ADF9C5112CBCF1CB
            0EF12DFEC2814F1E0A4E3066A5528B3F487D554A02CA5278B8C0E23E03A8F2FB
            23BA9B79C94CE19A824CB39C8AB9A33F94469AC8CBB90AD1AAED8761EA3F22A5
            2964A8A33CBD13AF1B47A8F985A2FD42D1ED51D28A8FC9BA8962D5E86E29452D
            39332CA0CBC4633D9BA328731919DD51C459E94A94775292A3E0047E86569A6D
            56594CBA9979B61D4E148500B4281E841E0628F21A75A7D4A9C151A658D6FCA4
            DA4EF07D8A632DB80F8850483173DC03B16BB0536CD2C735B74B163C0DDF25A8
            6D9EF621D5FD729E91A94E5226AD9B49E505BB589E60A4B8D78B0D2B0A7491C9
            5C11E7C311B71D35D3AB4B482C6A6D8967C9264E934964A519C6F2D44E56E2CF
            552944A89F1315F9CAB53A9CD95CCCCA138FA20E547C80116557AE77EA80CBCB
            05332DD47D25FBFF007459A8ACA5B2D84DF7BF76DFA05195355576DBC070D560
            EEFA95E7B8EAFF002B540ADB27B1686E379EBE27E3178DAB2464E8ED6F0C2DDC
            BA7E3CBEEC459F6E519CAACEA4AD3FC5DA214E1E87F57E3191D0025202400074
            8C1B0A192A257D7CD9BB2F9F66C0AC5A523236369A3D99AFA84211B428748421
            04484210448421045E0ABD299A9CB764A250E20EF34E279A15E314792B8A629B
            31F265C08285A7D97C0C850F13FBE2E78F155295295660B134DE7EAA87349F11
            181534D21772F4C6E7F83B81F915930CAC0393945EDF11D4A9778593656A4DB8
            FDB7795BF4EAE52671237E5E69A0E209E8A4F54A8730A0410788310B3583D161
            685694ED5746AF17A81324950A65512A989451E812EA7E71B1CF9873A7289713
            1255FB61C2E4A3CB725F39CA4653FCE1D23DD277DA08099F94524FD668E47D87
            F7C607E274EF3C9563751DC72EC214953FBE51FC4A27DEDE1F3056A52EFF0047
            DED476A3AB4B161A6BACA77887A9338D3A081D775452BE3D063318AAA9A19AD9
            4442DDAC68FDEB24DB67754B7E813484E7F68B788DED4BDCB44981944FA124F4
            73BA7EF8F609D927065332D107F5C464B69E9A5C6392FED05493349AB22C268C
            1EF0B4234AD1BD5FAEE7E44D2ABC2A18383EAB439A771FD1418CB5646C03B505
            E8E34A72C13409673755DB5666112FBA93D4B792E0C7505398DCA19B934F1332
            D003F5C47926AE3A2CAA72E4FB6A23E8A3BC7EE83A9E9E2C647DC3AC047E93D5
            CB8431807B4A857A37E8B8B06DBEC2ADAC372BF744F270A553A482A5A4507877
            4ABF4AEF11CFB9C0FB31332DDB6AD5B0A812F40B628D4FA2D26411BACCB4AB29
            6596C75C0181927893CC9393C62973B7D24029A7C9927A29DFDC3F7C5B33B539
            FA8AF7E72654E71E09E407C23027B728E906AD38D63E1DEB01F0D75A2ED6AA76
            1BBD02B96B379800B149193C8BCA1F808B5097E6DEC92E3AF387DEA518F752E8
            350AB2C762D1435D5D5F048FDF17BD1EDD92A4201427B47B1DE755CFE1E11171
            D3575B6F124C6E678760F9AB8E9A9ACE6EAC78BBEF3549B7ED20C94CE551014E
            73435CC27DFE27CA2E39ADE640986D2A211ED2523394FEF8F4C7046636CA6A28
            A8E2E4E11771DBDAA126A87CEFD790AB63506C2B4F55ACAA8D9377539AA8522A
            EC766E20F34F543883F4569500A4A872204696F692D9D6EFD9CEFC7ADAAEB4A9
            9A4CD296ED1EA694FCDCE300F0CFD5712080A4F43CB20827766F3CAA24C6F3A4
            FA8BEAE78FD0ACFF00D927EC8B7F573482C5D6FB2A6ACBBE29689C939949530F
            A701E95771DD79A5FD150FB0F2208E11448C1540B4E0F6FDF71D8A56CAB4DF65
            C82FC63767F7BC6DFE8B42F2939374E9B667E9F34ECB4CCB38975979A594ADB5
            A4E42924710411906262E886D834AAA4B336C6ACBE8939C186DAAB14FCCBE397
            CF0FA0AFD6F64F5C638E27DA5B648D46D9C6B4B5D4659CABDACFB8448D725DA3
            D92867821E033D939E4781FA24F1C60DE7CA349D25D14A0D2483DDEBD9CE1D17
            0C1CDEA3BB8645746A6AA64CC12C2EBC15B53551A9F516513F489C4169E4871B
            5B6A0B6D692320A48E84751C23A156F545D500E4CA140752A2635B5696A76A0D
            8A376D3BB6A34E6F3BDD8B6EE5A2739E2856527EC8BD9CDAC75EDC64B26F74A4
            1182A4D36542BE0437C238F547B29B6E17EAD254C6F66C2EBC38783BCD48B6B5
            E062A76562A36A69E51DEB8EE8AB4BC9CB303BCFBEA0067A25039951E8064988
            65AF3B5357351FD66D7B40BD4BB69596DC57B3313A9EBBE47B283F5473EBE118
            72E6BCAEBBCA6C4EDD5704F551E4FB2A9978AC27DC0F01F08A32412A084A492A
            200007326373D16F66D4B634A2B6D1772D38CB0E6B7A81CCF13D801C563CB3BA
            437929C2247EC95B1BDDBB45561AAF559B7E936349BFBB3951230B9A29E6CCB8
            3ED2BA15724F99E11947648F47956EFB724750B5BE4E62916E05A5F95A293B93
            55148C105DEAD347C382D4338DD0428ECC6424283685118A652E4A569B4C9068
            34C4BB0D8436D20724A5223AE414B87292E016A16BE90086FA7A3C5FBF7756F2
            BC365D97696985A525695A54B97A551A94D6E32CB63000E654A278A944E4951E
            2498A05C77239545996952A44AA4F2EAE1F13E5E51D55FB8A62B0E764DE5B964
            9EEA3AA8F898F8A1505FAC3D9396E5D07BEBF1F21E7109685A525A2FF73A21CD
            3E3F45054D4ADA606A6A4E39FDF14A1509FAC3E0E1489741F9C731F70F38C872
            92AC4A30896976C210D8C00212928C4932897966C21B40C0023BE27ACCB31967
            B37B8E67E43828CACAC7553B86C09084225161A8ABE926D3E5DE9B364ED6E51B
            DE9AB4AA12F57000E2A6892CBA3DC12F6F9FD88D4188FD05DED6B53EF7B42B36
            7D552152959917E45EE19C25C414E7E19CFC234237D59F57D3EBCEB76457E5CB
            350A1CF3D22FA7A1521446F03D5240041EA0831156832E707EF5BD68AD487C2F
            A739837F61FAA9A3B135F09ACE9ABB6D3AEFF1CB6E754940CF12C387B441FE97
            683E02247558A173EE3EDFB0F80E8FE70C9FBF31AE1D977525BD3BD51934D45E
            2DD2EB8053A6893C10A511D9B87C82F19F00498D88393382D217EC9CA52AF03C
            F1F8C7C8FED2AC975936C4C1A3E1CC448DEBC43877927B96E51B758870D98238
            A0842964F04824C5128FD94BCBCD56E75694230B5A96A3C1281C547EEFBA2B13
            6952E55E423DA536A03DF88C71ADF5472DED08B967A5894B829859491CC17549
            6F3FD7CC69365539AC91948C37195ED67795941DA919B941AD71D4C99D54D43A
            8DC456B120D28CAD39A51F625904849C742AE2A3E6AC45810847DA743450D9D4
            D1D2538B98C0001C028F26F3795599EBC6E3A85B92367BF5475344A738B7D890
            6CEEB21E5FB6F2923DB7080015AB27000180008A370C708B86CBD3FBBF50AAA9
            A3DA343989F789016A4270DB43EB2D67BA91EF3131B477639B66D4759AC5F65B
            B8AAE002DCA2524C9B2AF1DD232E11E2AC0FD5EB101A47A656668DB2EAA7EB48
            72637171DD86C1C4DDC2F464787345C146AD27D9D350B5596D4F4A491A5D154A
            C2AA7388296D49EA5A4F377963870CF0247189C3A3BB3B597A6AD836D524CE55
            37375FAACD80A7B1D405630DA4F82719EB9C464966424296D36D4C04FCDA4251
            2AC600401C8123827DC3EE8B4F51358ECED3EA6AE62ECB825A9CC84953522C9C
            BAEF921B1DE513C389E1E2408E136EE975ABA5337BABF59AC39431E2E77F39F9
            5DFE519AA85E7F2FBCE5D9BFC95F6DAE8B464EF1DDA84D0E58FD120FE718FB55
            35DAD0B06543F7ADC4D30E2D256C53D83BEF3BFB2D8E38FD6381E711235476D1
            BAAE269DA4E9DC91A0C9A89499D7775736B4FEAF34B7F0C9E582223A542A350A
            B4E3B51AA4EBF3734F1DE71E7DC2B5ACF8927898DA6C3F66D6857C605A8EF778
            7FC36748FF0033B1F1BFA82A0318D76B9E73B79F96E59E355B6C1BDEF25BF4BB
            2BB5B6A90ACA12E36BFE38EA7C54E0F633E08E23EB18C00B5ADC5A9C756A5AD6
            4A94A51C927C498ED93949BA84CB725212CECCCC3CA086DA69056B5ABC001C49
            8985B3F7A36B52751912F716AACC3B6650DC216994284AAA530DF03908390C83
            CBBFDE18CEE6319ECB6268FD158F0FBB59B1060DB766789399ED2B1EAEBA1A46
            EBD43AEFBD81451B3ACABB3506E095B56C9B7E76B3569C56EB52B28D15ACF893
            D1291CCA8E001C4911B15D9A3D1A544B7BD5EEED7E5B158A8821C6680C289946
            7FCBAC1F9E3FAA30918E2559E12EB4A34474C344686287A756ACA52DA2901F98
            E2B999923E93AEAB2A51CE4F1381D001C22B759BBE4E4896247130F0E04E7B89
            3EFEBF08D85CCA7A1672B52EFBF9AD32B6DDA9B41C61A305ADDFB7E9F78AA929
            CA55BF4E6DA4B6C4A4ACBA034D34DA421294818094A4720072022CAAEDCB3156
            5161ACB52C0F04678ABCCFEE8A74ED426EA0F76D36F29C574F01E40748AB50ED
            599A914CC4D85332FCF8F052FDDE03CE202A6D1A9B59FEEF4ADB9BE7D7B82C58
            6921A16F2D39BCFDE5C578E894498AC4C6EA014B2823B473C3C879C645939462
            4E5D12D2ED84A1B1800473292AC493299797692DA13C808EE8D82CBB2D967B37
            B8E67E4145D6563AADDB80C82470794730895586BC026BD4E69328FF00043A7E
            6567913D51EFF0F2F74620DA63654B0F694B79B97AD28D32BF4F428536B0C361
            4E339E25B5A78768D93C4A490473044664A848B350965CABE0E15C411CD27A11
            16FB55F9DA13FF0027571B538D8FD1CC2471527C4F8FE311F3CEDA63AB51D039
            1DDC0FC8ACDA6320709698DCF1F787CC2D36EAE6C7BAF9A393531F2F58F3952A
            630A514D5690DAA6A554819EFA8A46F363033DF09C461A96949B9C996E4E5255
            E7E61E586DB69B4152D6A270121238924F0C47E85252A54F9D4F692D34DB80F3
            EF608F78E623D01A96412E06DB04F35600262D8A38E4E746FC3BD6C51E954D1B
            75668AF775DDE1715A80D01D803597562AF293B79D1A6ACDB5D2B0B9A9AA8B45
            A9B751F559614378A8F2CAF752064F1E093B59D3AD3AB3B486C9A7D9166D39B9
            0A4D29ADD48272A59E6A71C57D25A8E4951FC3022B13D5CA553924BF348DE1F4
            1077947E022CEAE5CD3356CB0D02CCB754E78ABDFF00BA2C545752D96C371D67
            EEDBDBB828FA8A8ACB69E35C6AB0777D4AF9B8EBAAAB4CF66CAB12CD13B83EB1
            FAC63D36B5BBF282C4F4E27F8BA0F753FE10FEE8F150288E55E6B0A0532ED905
            C578F90F38C8CCB2DB0D21A6D012840DD481C80889B2E85F694C6B6AB11B38FD
            02A6B6A1B4918A7873FBF15F61213C00C011CC211B8E4A092108411210841123
            83CA398411697B6F5B05EB0B69CBA11EAE5B95AF96AB72871C1687877C8F73A8
            713FCD8C39A777539645F344BAD19C53675B79C03996F3858F8A498D90FA5234
            85CB934E68FAB34A932E4D5AAF1959F5213957A93EA0028F925DDDF77684F8C6
            AF3988D72D2A464C2482417B5E083D4735D42C4AA15544C76D181EB1F45B74A4
            D52567E90B764E610F4ACEB2DCCB0E25594AD38DE4A81F029398EB88E9B1CEAB
            4BDD365AB4F6A9318AA501186028F17A4CF04E3F609DD23C0A62414B3EA0E194
            7CFCE206527EBA7C7F7C7C53A4564CF63D6BECE9F388900EF6937B4F8AD82368
            37B86D5E984211AF2AD522B69F58999293E8B5EF28790FF8311DF6E7BC0485AB
            43B2A5DDC39549954E3E01E4D3400483EF52F3FCC3124261B2AABCA387925B5E
            3DFF00F0620EEDB13CECCEAFB328B27724E932EDA074C294B51FBD51D37D9AD1
            32BB482983F28DAE7F68C077120F624EEF860058023673B3EEA7692EC5BB3251
            263506A88375DD6D1B8174593C393CF21E03D5C14E46E27B20DE4AF0012A0338
            8D63476CD4DCD4F4C2E6E7A65D987DD395BAEACAD6A3E64F131F56C32F224B80
            C5415A1422D06B627BAE6DF79BB6F059BF68EDB0354368D9C3275798F916D865
            C2E4B50E4DD25ACF453CBC02F2C0EA4048E891939C179C47AE9348AA576A0CD2
            A8B4E989E9C9850434C4BB656B59F2038C4BFD0FD8EA5694B62E5D546DB9C9D1
            85B1484282D968F305D23F48797747779E73D359D24D2CB3F4762E5EBDF7BCF4
            5A3173BA86EE2705974D4B1C0C11C2DB9A1625D08D992E1D51798AFDC297A956
            C0EFF6C538766C7D5681FA3E2B3C3C331B00D3CD35A45BF4695A15BD4C6E9B47
            934EEA1284F15F89CF35289E2547AC5C742B4DB6596DFA8210C30D246E303090
            123967C0794755C7764BB32AE3528FB72D26C24975F52821210071E278048F18
            E116FDB1556E3857DBA752107E1C0332765FC7793E191A5D3BA477254D89DAED
            8177562B52D4F9734AA36EA1B4821C7527EDC1F1F1311F6DCDA0A897B6B27F73
            7B57B29AA74A493EF4CD442B297DF4148DC6B1C0A40272ACF13CB80C9C0DB476
            D4AE5D6266C6D3A9B53547254D4ED4120A5738391437D52DF3C9E6AF21CF186C
            E374B3686B35B55199584CBCCCC99078938003E92D827C8294927DD1354FA0B5
            969597516ADAADBA4E4DDC944300CB85E2F1BF70ED38E02FC2C6D3F359DA77AD
            A3B241B31FC6321E00FF00493FBE2DE8ABC8BFBD40A8CA13C5250E81E5BC33F8
            08A44722B62513474CE1B2303B439C1554CD2D7480FEE3E4121084422CB48421
            045CA54A4282D048524E411D0C5E92028D71321D989668CCA53F3A0652ACF8F0
            E622CA8FA6DC5B4B0E34B521438829382226EC5B60596F2248C491BB369E1911
            7ED0B12AA9BDE00D53738645649969093931896956DA1FAA9E27DE7AC782A972
            C853D2A436B0FBE380420F007CCF48B31DA9541F46E3B3AF2D3E0567063CC484
            8249C01D4C6CF57A72445C8D9D086713761D4061F792C08AC8BDDAD3BAF5D95C
            AEBCFA573D3CEE423D840E00790116DD1E59DA8CE2EAB35C403DC07967F708EB
            9A79CAED4132B2F90C37F4BCBA98C5DB4F6B3B1A5B678B5EDE9AECEE1AC34A6D
            8ECCF7A558E4A789E84F24F9E4F488AB3ECFADB5EAD94715EE9E63893B06D27B
            312A7EE6D245AA05C7C82C13B5CEB3FF000DAE6FE0250A63345A13A43EB4AB84
            CCD8C851FD947B23CF78F8447C436B756969B4296B59094A5232493C801D4C7C
            92A564A8924F124C4CBF4746CCEAD4ABDFFBAEDD7279B72D5980649B713DD9CA
            80C14F3E686F828FEB6E8F18FADB47EC382C5A38ACDA41CD68CF79DAE3C49C7C
            1425756328E174F26CFBB94C1D85766D468469722AD70D3433785D086E6EA65C
            1F392CD712D4B7EAEE8512A1F59473EC8C485F965A556C525B20E1A52967C15C
            303ECCC7DD72AA8A44829F382E2BBADA7C55163DBF30F2ABF2CF9DE5AD6E1DEF
            1390727EFCC4E56DA0DA39A2A58F3245FD57FCD73711C968192AE6E3DFE8161F
            F494D1D754D97EA332846F2A9955919BE0390DF2D93F638635071BD3DA86CA7B
            50367EBEAD79460BD34FD19F7A59B1CD6F343B54247995200F8C68B045DB41B7
            480EF0B69D15943A95D1ED0EF30B601B15D69333A39232FBDDEA4D4E61923C8A
            C3A3FDA18911757FE387159C828411F6442AD84AEC6913371D92F3B871C43752
            97493CC24EE398FE922266551DF596E4E67392580DA8FEB24E3F0C47C89A734E
            EA1B52D0A577EA7B641D46FBFC5CB6A03E231FC08F2F45E08E89E78CBC9BCF03
            8294123DFD23BE3C15D27E4C780EB81F7C73CA7687CAD69DA42CD60BDC02A2D5
            2B32F66D8555B9A6884A64249F9D567A94A0948F79C003CCC6AFE7E7662A53F3
            3519B595BD34EADE7147AA94493F7989EBB60D5D745D1098A6B2B29554A6E5A4
            CE3AA12AED0FFB303E3100E3E91F641421B415168BBA523EEEC68F527B963D4B
            F5DF7A40024E00C93C840C49FD94367A5DC1352FA9B7B53C8A5CBAB7E9728E8C
            7AD380FE9943EA248E03A919E438F45B7EDDA5D1CA17D7559C06436B8EC0389F
            018AB2D6971B9648D943417F80D494DFB7548EEDC1536B12CCB838C94BAB8F2E
            8B570CF503875508CD97CDE943D3EB5E7AEBB8668332724D9563E93AE1E09424
            75528E00115A9898979397726269F6D965A495B8E2D4129424712493C00F131A
            FADA5B5D1ED57B9052688FA936CD296532A9008F597391795E5D123A0F3263E7
            1B1ECEAFF6916EBAA2AC9D4BEF79D8D6EC63789C87693B55F243060B1E6A2DFB
            5BD4BBBA7AEEAEBA4BD36BC36D039430D0E086D3E000FB4E49E24C5B51F6CB0F
            CD3EDCB4AB2B75E75410DB6DA4A94B51380001C4927A44E4AD7A39EBD4ED97DB
            BB1995987752E58AAB1354E42B789942DF1934A47B4EA40DEE19255BC919C88F
            A968E89B04220A66DCC60B8019003628BAAAE8690B44C6ED6370FBDCA21698EA
            055B4C6F4A75DF495152A557BAFB39E0FB0AE0B6CFBC72F0201E91B26A0DC54A
            BD2DF90BBED59B6E665E6D90E34A49E0A1F49B5782811823A111AB0525485142
            D252A49C1046083E06333ECEBB40CE691D58D1EB65C99B627DCDE986D20A972C
            E1E1DAB63FD64F5F788E67ED1B435D6FC02BE85B7D44632FDEDFDBD6367591B9
            484526A15B01949C6A71BDF68E0838524F349F031DF1439498A7DC5232F72DAB
            526661A9A6C38D3CCAF79B790797FC1E3E31DEC579B4AFD5EA4D2A5DD1C0923B
            B1F334948E24F263119B4E63B166EA6B8BD8AAB08F86DE69E1BCD3A8583C8A48
            31F71844169B8AB645C908EA7E6E5A59254F3E8401E278FD91439FB81731FC5E
            9C850DEE1BF8E27DC23269E8E5A83CD186FD8AE32274992F456AAFD9032728AC
            BAAE0A23E8F90F38F2AE629366D0E6EE6B8E6DB94979568BCFBCE1E0D2074F32
            7C071270047649C8CAD2259DAC569F69943082EAD6EA804B4903254A2784423D
            A536877F54AA26D9B5DF75AB5E49CC8382954F383938A1CC247D149F79E38C6E
            DA2FA313692D50A1A5BC42DB8C8FE1B8713B076E4934AD89BC9B3FAAB375C757
            6A7ABF79BD59794E354B95CB14C9551E0D339F688E5BEAE64FB872022D1B56D7
            AEDEB7253AD2B669EE4F552AB308959561B1C56E28E07B87527A004C52B04901
            2324F00044AAD3EA9527636B1D37FD6A4199BD60BB6437ADEA73C90B16FC83A9
            E136FA7E8BAE24E5283DEDDE0400540FD5D66D9F4F67D3B2929DBAB1B05C3ABD
            4F895095750626F305EF390E3E836ACFDA83AB5696C07A2321A1FA75372554D4
            99D67D66A4FA13BC8967DD48ED265C1E3C025B41E3BA949200E075C557AB54EB
            D549AADD6A7DF9D9F9E754FCC4C3EB2A71D71472A5289E64931D95FAF566E9AC
            CE5C571549FA854EA0F29F9A9A7D654E3AE28E4924C5C7A57A59736AD5CCDDBD
            6FB052DA70B9B9C58F9A966B3C54A3D4F8247127E245DB42D086961754543832
            360BC93900ACD9F40290171E73DD8B8EF3E9B97A3483492E2D5FB9DBA25210A6
            2499295D427CA0A912AD13CFC0A8E0EEA73C48F0C91B28D29D2DA25A34194B56
            DB9312D4E921F3AEE3BEF2CF3528FD251F1E9EE00479348748A8762D025ED4B5
            E594D4AB185CD4D2F05C7DCC715ACF551F0E40701802330A11274992DD186996
            46493FF1C4C7CFD6ADA93E9D5572D2DECA088DED070D723F51E1E43018DE55EA
            CABF761C9C78BCF87D572B5C9D224B78E1A6594E318FF8C98C7F529D3509D766
            C8C768780CF21D23D35BAD3B567F8650C20F711F99F38A6C73CD28B7DB69B852
            D30BA1665C48C2FEADDF775CB3E8CD383249D22908475CC3C1861C795C9092AF
            B2352682E37052605EA994EFE31589D99E61186C7FC7C235EFB4CDCC2E8D6BB9
            269A5EF3124FA69CD7800CA42158FE7859F8C4FF006675BA25B13F5D99504A58
            65E9C7147A2509249FB8C6AE6AB5076AD549CAA3E49727261C7D64F3CA94547F
            18EEFEC8A844968D556EC8DAD60EDC4FFE3E2A9AB3CED51B1642D99ACAFEE87A
            FD625A8E35DA31335A977A6938C832ECABB5741F7A1B50F8C6F42A4F095A7CC3
            F9FD1B4A3F746A97D17F66AABFAFD3B73B8C95336D519E7B7C8E0975E506903D
            FBA5C3F031B45BCE6CB1465B40F17D6947C399FC23E8B63FDDE8E49B815CE748
            9FEF1683201B00F1C7CAE56E59CC17EB69708CF6485387F0FCE3208E51695852
            C3B39A9A50E2549403EEC93F888BBA28B022E4E89A4FEA24FCBE4A0ED37EBD41
            1BB048421134B0170403144AC5AB235325E47CC3E7E9A4703EF115C84599E9E2
            A966A4ADBC2B91CAF85DACC37158DE72DCADD3D44A585B881F4D924E7E038C53
            DC9A9EFD13B32FF0E1BAA59E1F08CAF8063E54CB4BF6DB4ABDE331AFCBA38DBF
            E0485A3767E8A4D96B3BFEE3015899B69E985EE34DB8E2CF44824C5769567D42
            71495CE8F5767AE7DB3EE1D3E317EA5B6D3ECA00F708E7023DA6D1A86376B4CE
            D6E190496D791C2E8C5DE2BCF25232D212E996956C2109FB49F127AC7A6108D8
            DAC6B006B45C028924B8DE52108454BC48421044842104484210448421045F25
            208C1E4628D51B4E953CA2EA5B2C38789537800FC39456E11626A68AA5BAB2B4
            11C55C8E57C46F61B9587396454DA24CABAD3E9E9C7755F672FBE298EDBF5967
            3BF4E7881D5237BF08C9D802181E110B2E8DD2BCDEC25BF7C7D54832D69DB83A
            E2B151A6D4F919099FF44AFDD1D8D516ACF1EE53A63F9C823F18CA3BA3C2181E
            116068C457E321EE0AE1B624D8D0AC094B32AEF90663B3974752A3957C00FDE2
            2E2A759F4B935075E0661C1F5C7773EE8AEE0784731254D6251D31BC36F3BCE3
            F458935A13CD81370E0BE528090024000720047D42112CB09210841175BCCB73
            0D29979014858DD502381116DAA626ED57C32F85BF4C5AB085F3535E5EE8BA23
            ADF976665A532FB616858C149E46316A69CCB73E33AAF191F91DE15E8A50CE6B
            85ED398F4E2BC1392741BAE92FD3AA5252753A6CE36A69F9798692EB4EA08C29
            2B42810410788222166B77A2F6C5B9DC9AAE68DDC0AB5A7DCDE7134C9C4A9F90
            5AF8E129503DA329CE3A2C0E89F09653F44AA501E5CF50DD59679A9B1C48F78E
            A23BA46F968808A94AA92B1C0A9BE23EC3CA234DA115FC8D73751DBF61E20A93
            A63534A795A17DE377A85A86BC3611DA8ACF995B2E69ACC55D946F1131497D13
            2DA920F30010AE3CC02907CA2C76766FDA05F9B124DE8ADEBDA9FAD44984A7FA
            45213F7C6F2E5EE1A2CDA77915064792CEE1FBE3D06A54E0378CF4BE3C7B54FE
            F8BE29E9A41ACC905DD6149B749AB582E7C62FED0B4F361FA3D769ABDA69B44E
            5A52F6CCA2958726AB33496C207886D1BCB579613CF991CE2786CF1B00E93688
            4E4ADD159755775CF2DDE6A767580897975FD6658CA8050E8A51511D31122E6A
            E6A2CA7054EA16AF06FBFF0078E1141A95F0F3A92D5359ECB3FCA2F89F808B32
            55D050E2E7DE77667EFAD63CF68DA7690D40355A7761E39AB8AAB5B92A3B597D
            79591DC6D3ED1FDC22C2AB56272AEF76930AC213EC363D94FF006C795C71F9B7
            8B8E2D6EBAB3CCF124C5D142B3D4A299BAAA7039A59F1FDAFDD10535555DBB27
            2308B99F7893F254C704166B75E437BBEF254EB7EDA7EAAA1313214DCAF8F55F
            90FDF17ECBCB332CCA5861B08420600023B1084A12128484A52300018C08FA8D
            9ACEB362B3D9737171CCFDEC50F5556FAA75EECB72421089258A9084208B8233
            1ACCF4A1E84CCD1AEAA76B9D0E4F7A9F5A4A29D595207E8A6D030CAD5E4B40DD
            CF8B63C446CD22D3D53D37B7356EC3ACE9F5D4C1729F5896530B5231BECAF9A1
            D413C94956143CC4599E2E5985AA42CCAD34152D9B6647A96814129214924107
            208E863609B32EB04BEAAD8E9A15666526E0A2B4962693BD853ED0E087C0E79E
            415E0AE3D40885FAC3A537468AEA0D574F2EC97299BA73B86DE0921134C1E2DB
            C8CF34A871F2391CC18A35997957EC0B8A52E8B6670CB4ECA2B20F34AD279A16
            3AA4F511CC74D74559A514060BF56661BD8EDC771E076F61D8BAAC130701230D
            E0ADA1A2A464DCF53A99DD3F41EC77563CFC0C532FCB4A4350AC6ABD9CB994B6
            CD4E58B09751DEECD79050AC7928038F28B1349B687D3FD5F906E9D38FB34AAE
            0465DA7CCB9BBBC7A965670163C8778751D632DDBF2523469B7DD7DB3352EFB7
            BBB87829273C083F6FDB1F304B67CF635708EAAF8266104120EADE31045D7E17
            EEBC2CF7BD8E6173463BB7A80EBD8D35B0545524892A4A990BDD137EBE90D14F
            D6C637F1E5BB98CB3A7FB0E50A44B539A8B70B9547B00AA4A40169807A82E1EF
            AC7B823F38962EBD48C92C494C1F00B7863EE19FBE2D9BAB526CFB1E4D73D72D
            CB4CA3B6D8270B780755E494F15ACF924131B8567B43D23B500A4866009C3E0B
            1C5C7B4E5D972C56819EAF7FD17BEDEB42DFB429CD5228F4A94A448B03099696
            6420FD83993D4AB89E7C63E6E5BDADEB3290ED52BB5594A34827095BEFB80296
            7A241E649FAA91C7C222E6A46DC320D34FD3F4C688B987D40A5351A824A5B47E
            B25AE6AF2DE23CC1E51172F1BEEEEBFEA46AB77D7666A4F8CEE76AAEE360F308
            40EEA47B8448581ECD2D7B51FEF16813031D89279D2BBFF5EDB8EF051C46DC7C
            9490D59DB566E656F51B4A24CCBB3C52AAB4DB60B8A3E2D3672123C14AC9FD51
            D62E55AAF55AECFBD54AD54A667E7261454EBF30EA9C7167C4A8F18F263C2244
            ECFBB0E6B16BB86AB2648DB16C2D7BA6AD516882EA7A9619E0A77F6B8273C37B
            818EE5A3FA2D675811F2367457139BB371EB3F2C06E0B16A6AE3A76F293B800A
            3BA10B71C4B4D214B5AC84A52919249E4008951A13E8F1D68D567E56AD794A9B
            26DC5E16B7A7DB3EBAEA08C8ECA5F8104F01970A40CE7BD8C46C2B42F639D14D
            076A5A76816F26A95F6520AEB5534876677F182A6C6375A1E4800E3993C4C660
            A95769B4941EDDF057D1B47151FDDF18DAC534703794A875C16A359A4B24C792
            A16F69CFB07AAC57A17B2668CE80CB25DB46DE44DD6948097AB55001E9C5E39E
            EA88C3493D4200CF0CE702328D52E1A752B790EB9DA3A07E8D1C4E7CFC22D5AA
            DDF3F3C4B52A7D5993C3BA7BE7DE7A7C2288DB2FCD3A1B65B5BAB59E49192622
            AAB481ACF8544DBCEFBBC86D514DA096A1DCB563AF3D7F3553AADCB51AAE5B2B
            EC593FC9A0F3F79EB1E191A7CE545DEC64D92E11CCF41EF3D22E2A4D92B590ED
            557BA9E7D920F1F89FDD176CACA4B4A341896612DA07448C463D3D8D555EFE5A
            B5C479FD1552DA10D2B793A717F97D55128D684A4894CC4E10FBE38F11DC49F2
            1D7E31708188E611B5D352C348CD485B7050B2CCF9DDAD21BCA42108C8569210
            841123C950A74AD49832F36C85A4F23D527C41E91EB8452F6364696B85E0AF5A
            E2D378CD58553B3AA326A2E489F586FCB82C7C3AFC228CFB75063BB30998460E
            3BFBC046552331C6EF1CF08D7A7D1C85E6F85C5BC330A523B56468BA4682B14B
            52934FA8259967564F2DD41315DA5D993B3243B50F986FEA8E2B57EE8BE77447
            206214FA37044ED695C5DE0125B5A578B982E5D32728C48B0997966836DA4700
            23BE108D89AD0C1AAD1705164926F2908423D5E2421082242108224210822A5D
            CD6ED2AEDB7EA56C572511354EAACABB2734CAC642DA71252A1F618D1AED07A2
            D5ED04D51ABE9FD69B529861C2FD3A6B1DD9A935925A701F1C7050E8A0446F69
            C712D94EF1C051C67CE23F6D91B30D3B68DD3E29A6B6D3177D112B7A8D347805
            93ED4BB87EA2F1C0FD1560F88389570F2CDBDB98539615A7F87CFAB2741D9F0D
            C7D569EEC7BCEB9A7F74485D96FBFD9CDC8B81783ECBA8FA4850EA950C83FBF1
            1B1DD3CD40B7B576D194B9EDE9A4A1E000799DECB928FE3BCDAC7FC0230635A5
            5CA2562DAAC4E5BF5FA64C53EA54F7D72F352B3082871971270A4A81E4418BA7
            49F566E7D22B9115CA0BBDA4BBB844EC92C9ECE65BF03E0A1C70AE63DD911C93
            4F342DBA4D009E9AE6D4C7D13B1C3F69F96E3C095D36297508705B2C93A8F68E
            1959B4866653C0A4F257988F74589A7FA8F646B3501356B7677E79A091312CB2
            04C4A2CF450F0E07047038E062BEA9AABD2784CB7EB4C0E4B1CF1E67F7C7CC35
            766CB0CCE8256EA4AD3716BB0C785EB3835B28BD99EEF455A536952D2B238A09
            20FBC62227ED9BA4170D6EA54FD45B6A9AFCFA1B9612550665DB2B71BDD24A1C
            091C4821441C72C0F1893ADDC94F50EFF6883E69CFE117652695277153113D49
            9B487104B6EA159C6F0FBC6444EE88CF6A58D6936B28A3D67341BDA70D669C08
            07C7D563D511036F9701BD6A26996E5C1599932549A1CFCECC24EEA9B625D6B5
            24F98038466DD36D8E7512EC71B9DBBB76DAA6F321E1BF34E7ECB63827DEA23D
            C636208B32A4558538C24679E49FCA3DEDDBB46A5A3B6AACE25C239051DD07E1
            CCC754ADD3AD24AF8CB29699B4C36BDEEBEEEABC01E0547BAAE9DB91D63B82C5
            1A4BA1168E9E49892B328490FAF84C54A63BEFBBFB4E1E43F55381E5C4C65D97
            A7D22DA644D4DBA1C7C8E0A2327DC911E39FBB9A61AF57A4B0942523016A1809
            1E422386B26D6365D86A9990A74DA6E4B8120A7B061D059657E0EB8380C1E694
            E4F4E11A3D203555A4500756D63B379C5ADE379C2E1BEFBB71D8A931CF55F99C
            C66EDA5665D42D4EA35BB477AB773D599A55258E65C57159E8001C56A38E0900
            C6BFF5E3698B83555D7283420F52ADA42F832158766F1C94E91D3C103878E4F2
            C7BA89A9F796A955C55EEEAAAE60B7BC25E5D1DD625D279842390CE064F33819
            262D66DB5BAE25A690A5AD64252948C924F200758EBDA2FA04DB3E6169DB0EE5
            AAB67ED67F28DFC766C1B564343626EA462E0BE63ED979C97750FB2A295B6A0B
            4A873041C8313034BBD1C7A9376E9656EFDBB953145ABAE98B98B7A84A6C0989
            87B1BC93319FD1852410118DECA812538C187CF34ECBBAB977DA5B6EB6A285A1
            69214950382083C411E11D2E485CC68D719AC6A7AC82A9CE6C2EBCB735B3ED16
            D4397D41D3BA45D32EF05BB312BEAD3C8078A1F40DD7127F9C37879107AC5DE8
            5A5690B41C82320C415D903579AB2AEB72C8AE4C76749B85690C2D47BAC4E700
            927C02C774F9EEC4E053864DFEFF00E81E5703F5167F23F8C7C7DA6FA3D25816
            ABE900F8649747FCA76761C3FAA9488078BC66BD7084234755A4210822421082
            24506B7525BEE7C99279529470B29EA7C0476566B3D9664E4D5974F05287D1F2
            1E71E741A65A94999B8AE09B6A51895694F3CF3AAC2596C0C924F8FF00DD12D4
            94DC88133DB7B8E0D6ED256431A221CA3FB153AF2BBEDFD23B2A72E9AF3C9018
            4771BDEC2E61E23B8D23C493F764F211AE2BEEF6AE6A25D53F76DC0F6FCD4EB9
            BC103D86503825B48E8948C0FBCF1262F3DA035B2A3AC37497192B62834E529B
            A6CB1E048E45D5FEB2B1F0181E24E33A7D3E7AAB3F2F4BA649BD373936EA1897
            9761B2B71D714709425238A8924000738FA6BD9F6879B0298D6D60BEA6518FF0
            8D8D1F3E386C51D34A5E492AF6D0FD1DB9F5D351E95A7D6C3077E71C0B9B9923
            B9292C93F38F2CF8019C0EA7007131BBFD3BB0AD9D27B1695635AD24893A5516
            592CB60000AC8195B8B3D56A5654A3D493187362DD97E4B678D3D13359974397
            9579087AAEFE42BB04F344B20FD546789FA4AC9E4001972F1AEF3A4CAAF9FE98
            83FD58EA8F919665399E4CFEEE0B9D5AB5AEB5EA84109E637EC9F4544AFD5D55
            79E53A92432DF75A07C3C7E3172D9D4532CC7CA5308C38F0C20754A7FB62DFB6
            68C6AB3A14EA0FABB2429CF027A263232404A4240C01C0088AB1291F5529AFA8
            C4ECF5ECC82C4B4676C2C14B176AE16014149008230731A2FDA834BDDD20D74B
            AECB12C59936E755374F1BB8499478F68DEEF900ADDFE698DE8C427F498ECFF3
            17D58529AC16DD38BF57B45A2DD44349CB8ED34A8A8AB039869454BF24A967A4
            6C15B17291DE330AEE8ED68A5ABD479E6BF0EDD9E9DAB5C1A4F7D3DA6FA8347B
            BDB2B2D49BE133284F35B0AEEB89F3EE93F102366B2F5A96A852656AD4C9844D
            C84CA1330DB8D9DE0A6D49042D3F0C1F846A739C4ADD9135E9AA79674A2EE9B4
            2187178A34CB8AC04AD478CBA89E1824F77CC91D44709F6A7A2D25A54EDB5A91
            B7BE217380FD4CCFBDA71EA27705D2E27006E2A612169712168505050C823A88
            EA9D60CCCB38C8E6A1C3DE394785EF59A428BAC214ECA13953639B7E2479477B
            159A73E9044CA504F459DD3F7C7CE5C848DBA4885E3EF359BA8E1CE6E2160CDB
            5E93373FA46CD425DB529BA754D975FC7D142829193FCE5247C6207E7846D9E6
            A914EBAA8F3F4E999662A322EB4599B6382C29B5820E478738C3B40D90B47283
            5B35A553276A212E768D4A4F3E1C976FCB7401BC3C944C761D06D3EA4D17B24D
            15A31BEF04B9970E90398C6EBAE20E2B11EDD6760A3FECDFB33CEEA04D3178DE
            F26E4BDB4CA92B6185E52BA81E781D437E2AE19E43A913998625A4A59B969665
            B61861010842004A109030001C80023E94A625592A529B6596939249094A1207
            D800110EF690DAA13586A66C3D329E509356F353F546CE3B71C8B6C9FAA7AABA
            F4E1C4EBF2CD6D7B52B5C35835636FFA636EF3BDC7BCF0030AB0882F3ED53B46
            7CBEB98D34B167D2AA636ADCA9CEB27FE72A07F4283F501F688E6463967317B9
            43CCC4ACD88F63C9FD77B85ABE6F7907E5EC2A53FDF246E9AA3E9E3D8A0FF830
            71BEA1E69073929FA474734769AC0A3659F4430199DAE3B5C7EF0C828FACAB8E
            96333CC6E03EEE5957D1D9B232AA7352BAFDA8F4A58949756FDB724FA701E5F2
            F5B524F348FA1E27BDD046C882938DCC8CE394784FC9B6E5290CB2CB52D2926D
            25A65A6D21294A523094240E5C0000458EAB92A06AA6A89560FB21BCF7773EAC
            6CB535F05921B1BB1273EADEB9D4EEA8B6A674EEC00CBD3D5428DBD76249A969
            A9FD70D20A3B8F4BBCA54C57E912E9CA9A57354D3291C4A4E32B40CE09DE1C33
            8D7CF2383CE3F42D4CAA4A55A5F7DA3DE4F071B57B493E044423DAC7D1D54CBD
            5F9ABFB431A95A556DD52DE9DA1901B959C51E254C9E4CAC9CE53EC9CFD1C71A
            E581B3B796831054D58F6EF23752D6E17600FC8FAA81DA3FAF37A6904F114B7F
            D7A90F2B3314D9859EC8FEB23EA2BCC73EA0C4CFD3EDA0F4A755A559974D49AA
            754D602554FA82834E857EA2B3BAB1E1839E5903946BF6E9B52E6B1EB9356CDD
            F429DA45524965B7E566DA2DB883EE3CC1E608E0471071149C4735D26F67F65E
            91BCD410629BF7B76FF30C8F81E2B758E6200730E0B6A8EDB401DE939B523C95
            FBC4742A8559CE04DA08FF0028AFDD1AE9B5B5B355ACD97449DBF7CD519956D2
            1289771DED9A40F04A579091EEC45ECD6D89AE0DB41B35AA7AC818DE553DBC9F
            7C733A8F6596FC2FBA09A37B779BC1EEB8F99598DAE70CD4E16ED97D4ADE999A
            481D77724FDA628F78EA2E9B693492E6EE6AE4BCBBE10549970AED269DF0096C
            71E2786780F131066BBB4CEB6D7D2E36FDF33726DB9CD32294CB91EE520050F8
            18C673333333930E4DCDCC3AFBEEA8ADC71D5952D6A3C4924F126246CEF64B59
            3BC1B5EA4067ED8F6F6902EEE2A892B1EF172CC3AE3B4ADCDAB6A551A9C8728F
            6EA1794CA257F39318E4A79439FEC8E03CCF18C339188EE94949A9F9A6A46465
            9E99997D61B69965056B7147804A5238927C0467099D2BA66CF74696BAB59646
            5A6EF19F63B7A2598FA77FB007D99AA8807BA818EECBFB4B3ED60020F66B26C7
            A4B1E985250B03236FDDE4E649EF51D354363201C5C721B4FDEFC82A159B4EA4
            690D364F536F6A54B542BD3290FDB14099E29CE329A84DA3FC0A4E0B6D9C768A
            19237077B1BDC170D6EEBADCEDC771D4E62A152A83CA7E6665F5952DC593C492
            7EE1C80C08E6E2B86B375D6E72E2B827DC9CA84F385D7DE70F152B96001C0000
            0000E00000701159D37D37B9754AE662D9B6A54A96BEFCC4C281ECE59ACE0AD6
            7A0FBC9C0119557570D242E9A7706B1A2F24E570DA5228883AEFC5C7C380E1E6
            BEF4C74CAE4D56B9D9B6EDD63990B9999583D9CB35D56A3F80E64F08D91E8EE8
            ED074FE80C5AF6C4B0436DE1C9D9D5A4768FB9D56B3D4F80E40708EAD19D1AA0
            E9D501AB62DA686061D9F9F71202DF731C56A3F6EEA73C3ED317CD7EE2A6D229
            8F312D32DCAD3E550A7266656A090A00654A2AF0C08F9C34B34B1DA4F26BBEF6
            D130DCC60C1D2B87CBCBACE175EE703C9C5D2DA777DEE5587AE1A6D15B1214B6
            3B6DCF6979EEE7DFD4C502AD5BA8D5DF4F6AA4372C94F06923E97893D620C6BA
            ED715DB8279EB734BEA0FD2E92C9285D49A251313473CD0AE6DA3C31851E7C39
            44A3D9EE4AE49CD2FB559B9AA13539539C960F38FCCB8A71D295A8AD3BCA51C9
            C208E67A447E915976F51D9714D58E11B66706B6103102EBC5FE185FB71BB25E
            434F0424BC8BC8CC957BC23BE7651D909A7251E1DE6CE33E23A18E88E632C6F8
            5E63905C46042CD6B838070C8A4536E07BB2A79403DE7541007DFF009454A28D
            503EB5599594CE52D7CE287DFF00908BF44D0660E39371EE57A11CFBCEC58CF6
            A2B99566E86D525A5DDDC99AA86A96DE0F1C387E77FF00BB0B1F18D7A44B1DBB
            2ED42E72DCB218732A69B72A73290796F1DC6FFD573EE889C789C47D45ECAECE
            345A3ED9DE39D339CF3D590F017F6AC299DACFBD6D27D15B612289A45715FAFB
            3BB33735584BB6B239CBCAA309FF00EF1D77EC112A6FB9A0A7A5A501F6525C3F
            1381F818A06CC3A7AEE98E82593684D31D8CECB52597A75B2305332E8ED5D49F
            30A594FC23D15E79550AEBE1273970349F8708E976D3F90A06C2337103E65734
            6C9EF969493EC17FA0F05785A12C65E8AD150C174973ED3C3EEC456E3A65194C
            BCBB6C20603684A07B808EE89CA58B9085916E0028499FCA485FBCA42108BEAD
            A421082242108224210822421082242108224210822421082242108224210822
            4210822421082242108224210822421082242108224210822E088A3D4ED8A6D4
            C970B5D8BA7E9B7C33EF1D62B308B33411543752568238AAE391F11D661B8AB0
            672C9AA304AA554DCC27A0CEEABEC3C3EF8A72E83586C90AA73DC3C1398C9F1F
            3BB1092E8DD2BCDEC25BE3E6A4596B4CD173802B1926855870809A73DC7C5388
            A949593537C854DA912E8F0CEF2BEEE1F7C5F7BB1C8E108746E9586F792EF0F2
            47DAD3B85CD002A5526DDA7D2B0B69ADF77AB8BE27E1E1156842272186381BA9
            10B87051CF91D23B59E6F2908422EAA12108411210841123CAE3FEAF3096DDE0
            8778215D02BC0FBFA47AA3A26E51A9D6172EF0CA163071C08F31E7143C3AEE6E
            6BD6DD7E392C1DB56ECB16CED2B682655E75BA6DCD4B4AD748AA6E67709E6CBB
            D54D28F31CC1E23A83A7AD49D30BE348EE899B3EFEA04C52EA32C4E12E0CA1E4
            6701C6D6382D07A111BDE95AC394E99F92AB6ADD57F23307D9713E7E06289AA9
            A31A6BADB6F8B7B516D894AACB20A952EEA86EBF2CA238A9A7477904F0CE0E0E
            067311E5B1D682E660E198DA3AFD56C5665B12D9774528D68CE5F4F45A144A94
            950521452A0720838222EFA36B16AADBECA65A91A815D9765BF65AF5C5A903DC
            95123EE899DAAFE8A8B824E6DEA868DDF52D3D26ACA914EAD02D3E8F04A5F402
            85F5F6928C70E7CE302D63605DAB69132A974E97B93E94F27A4EA12CB41F765C
            07EE88BABB2D952352A620F1C4070F1BD6E105B14538D6648075E07C5631A9EB
            6EAE561B5333FA8B5E5B6B18521338B6D2A1E612408B3A666E6E75E54CCECD3B
            30EABDA71D595A8FBC9E319F297B056D5B5398430AD2A98934A8E0BB353F2A84
            27DF8709FBA32D58BE8ADD5CACBAD397E5E942B7258E7B44CB2573CF81E491B8
            8E3E3BFC3C0C514964C54B8534219D4D0DF2B9552DAF4510BDF28EFBFCAF5093
            2233068B6CA1AD9AED32C2ACEB55C97A4BAAC2EB351DE62490073217825CF720
            28FDF1B2ED2BF47D6CEBA64B667A6EDE76ECA9324284CD75497D015C7886400D
            F5E1949E9D78C48C989AA7D2A5D25F71A61B40DD4A7970F00044A368C306BCCE
            B80FBCD6BF57A520F328D979DE7E4145ED9FFD1E9A47A40EB1705DA84DE97134
            0290FCF32049CBAFC5A60E4139E4A5EF11D31127A6EA34DA3CB80FB886909184
            3691C703900045B755BD96BCB34A6F70722EAC71F808B5DE7E6265D2EBCE2DD7
            147892724C4755DBD0530E4E906B1DFB3EAA23DD2A6BDFCAD638FDF8055DAB5E
            33B3996A4819668F5CF7C8F7F4F84509087A65DDD4256EB8B3C80C9315DA4DA1
            393BBAECF665D9E7823BE47BBA7C62F1A7D2246988DC94612927829478A8FBCC
            60C566575AAEE56A9D7378FC86C553EB29A886A422F3F799569D2ECA9A98C3B5
            15F628FF00069E2B3EFF0008BB64297254E683728C25BF138CA8FBCC7AC0C473
            1B2D1D994D423E1B71DE7351151572D49E79C376C48421120B19210841121084
            1121084112108411210841121084112108411210841121084112108411210841
            175BED21E6CB6B1C14311E2939C5A1F553A708EDDB194ABA3A8FAC3CFC62A31E
            0AAD344FB40B6B2D4C34779974734ABF7458983C73E3CC6CDE3EF257185A79AE
            CBC945ADB4B629A66BC482EFBB0DA97A7DF722C9041210D55900775A70F20E0C
            610BE1CF0A38C14EA76BF6FD72D5ACCDDBB7252A669B539070B3332B32D9438D
            2C7420FDBEE2237F74AADF6CF7C9B534866751C083C97E698C4FB476C91A65B4
            6D3FB7AECBAA9771CBB45B93ADCA2076C81C484389E01D464E774F1193823263
            0DD14758DE56138ED1F23B8AD92CAB6DF67114F558B361DDEA1697EDBB9AE0B4
            2ACD572D8ABCC53A7983DC798560E3C08E4470E4722253E9DEDC6D762CD3F536
            80E171290855429A9077CFD65B448C79EE9F1C0E918C75D3640D6AD057E626EE
            2B7D753A0B2AEED6E98953B2BB99E05CE1BCD1E590B0067802781384E34DD20D
            12B2F481BA968C57B864E18387511B381BC705BD53D4B266EBC2E04705B2DA26
            AE68A5E2842E9779D19C5B9C9B75EF5677E285EEA87D917651AE9B6284F2A6A9
            574D39AED06143D79B52543CC131AA68E77958F68FDB1CF1DEC863864D7A3AE9
            18365E0123B416F92CA74E5EDD47E216D52BFAF365D15B2BADEA451E5404956E
            A66DBDE2078251C4FE3184EF8DB734E692A719B5652A171CD01DD78A0CBCB938
            FACE0DF383FA9EE3105B81E3038EB1214BECAACF2F125A55124FC09B8770C7C5
            5A6EAB306340596352B699D50D4853928ED53E46A52C6EFA853896D2A1FAEBF6
            D67E3BBE004627E7CCC5C36469EDF1A95584D02C2B56A55D9F5609664A5D4E6E
            27EB2C8E084FEB2881137341FD1755BA8A99AFEBD57053A5B829144A5B816FAC
            7F8D7BD947ECA028F1F686311D26CAB1A9ACE8853D9F106306E17779DA789BCA
            C0ACB4A9E885F3BF1DDB7B9432D30D23D44D63B8DAB634EED99AAB4DA8A7B452
            004B32E93F4DD71584A13CF99E3D3263691B2D6C1162687966EDBD152D745E38
            4AD0FADACCA53D58E2184287157F8C571F009E3990960E9C587A4F6DB36C5876
            E48D12972C33D9B09C159C715B8B3DE5A8F552893E71F35ABC9B68197A500E2F
            91748EE8F778C4CC869ECD6F2939C7EF20B4DADB62AAD5261A71AACF13D67E5E
            6AE8CA09280AE239811AA5F48D6CDAFE9BEA09D5CB6A4C7F06EED7D4A9B4B69E
            12750E6B07A04B9C5493E2163C33B18A156E6A52A9DB3EE38F2660EEBA0E544F
            81F8456F51F4F6D4D5BB22A762DDD2289DA4D5E5CB6B4FD242B9A1C41E8B4A80
            503E2229A5AB8ED784968B88D9E5DEB1296592C4AA6BCE2D39F11F45A054AD4D
            AD2E21452A49DE4907041F189E3B31EBBCA6A6DBC9B2EEB9C4AAE3A732119778
            19E600C0701EAB1C37873E47C71167682D07BBB67CD429BB2EE6975392CA2A7A
            993E94FCDCECAE7BAE24FD61C949E60FC09B028B5AAADBB5595AE50E79E929E9
            2712F30FB4AC290A1C8FF6723D6349D30D148349E88D34BCD91B8B1DFB4FA1DB
            DF980BA4D3D4364689623782B6A2DCD394C704ACEA8A9951C34F1E9E4AFDF151
            4A8280524820F222305684ED256EEAB48B36C5D4B629F7284EE1696425A9DC7D
            2689E4AF1473F0CF4CB8B94A9D28EF53965F639F64AE247BA3E53B5AC5A9B32A
            9D475ADE4E51BFA2EE20E58F776A93696CC2F06E2AB508A335734BE376665DC6
            D6381038FEE8E5DB9E4929F9A65D5ABC0800445FE1F537DDAABDE424BEEB9560
            A82415288007124C502A75D538A3294E24951DD2B039F908F2AE6AAB5C5F62D2
            375B078A53C123DE615BACDA9A6D437AE5BAAAAC4A30C8C29D74F152BA2109E6
            A51F01C633A9E8842F6B08D794E4D18E2AE6A360E7499EE5E96256428124F572
            BD34CCBB52ED975C75E584A1948E254A262116D21B454DEAA4FAADAB65D718B5
            E4DC2527052B9F583C1C583C42463BA9E1CF278E00F16BD6D1F5ED5B9B728B4A
            0F536D865DCB52DBDF39358E4B788FB423881E646630CE408FA07417405D673C
            5AD6C0067FD2DCC33FF9780EBCB02798CA531C462365BE8F6D8F176CB129AF1A
            994C5A2AD32DEF5029B308C195695FFEF4B49E21C50F601E4924E32462C4D84F
            61F7AE89891D66D60A438DD1992899A1D29F4E0CEA81CA5F7527F921C0A527DA
            E67BBCF64755A9CB51E4CBEE6380DD6DB1C378E38011DA6089B0B4CF360063F5
            5A35BB6B990FB9529BC9C091E43E6BCD71D7134894DC688330E8C213E1E662C2
            979798A8CE2586F2B75E57127CF99309D9C98A94DAE65F3BCE387801D3C008BE
            2D6A08A631EB33291EB2F0E3FA89F0FDF1AF9325BF5800C236F97A9518032CB8
            2F38BCFDF70552A4D399A649A251AE3BA32A57D657531ED8423738D8D89A18C1
            700A01CE2F25CECCAE0F28E89A9795A84B3D2536CA1E61E429A79A58052A4918
            2923A820C7A229F3EA72495EBEDA14B6C707909E7BBF58798FC2123F931AC724
            682E370CD6A0B6DAD9467F67EBD1770DB52CFBF64D79E5BB24F0492241D24932
            AB23A0FA04F34F983119C29492149510527208E60C7E80EF1B3ED5D4CB467ED2
            BAA9AC54E8D5660B4FB2B190A49E4A49E6140E0823882018D4AED57B115F3A05
            509AB92DB626ABF6328F68DD4108DE7A4527E84CA53CB19E0E0EE9E1C8F088AA
            9A5D5E7C78B4FDF72DF6C4B6DB50D14F526E78C89DBF5550D0CDB07E499495B4
            B5554EBD2ED61962B08415B884F40FA471501CB792338C641E71286993566DE5
            2A9A8DB75A939D69437BB4937D2B1C7C40CE3EE8D5A708EF939F9EA7B9DB484E
            BF2CE0FA4CB8507ED0638FDBFECB686D19CD5D9D2181EECC017B49EABC5DD86E
            E0B6D8E774792DB15BEDBD6BCD393B293790B6CA169713DDC789F7458DA95B48
            69B58CC3AED7AEA627A79232DC84810EBAB578613DD47BD440F7C6B9276EDBAA
            A4D86AA37355A69006375E9D71631EE262944E4E49CE62368BD9448F023B4EB5
            CF8C7E968D507B493E4A97C81EFE508E76F598F59B699BCB55B7E91299A2D038
            8F5261795BE3C5E5F357EC8C27C8F38C3988F552E9354AED4A5A8F44A74D4FCF
            CDB81A979595694EBAEACF24A50904A89F0113EB65BF46CCF4E3D2F7B6D0AC99
            6964A92ECADB8DB9F38EF5CCD2C7B29E5DC49C9EA4723D66C7B1296CC805259F
            186306EF32732789C547575A3050B35E77750DA7A961DD8FB62BB8B5FAA8CDDD
            77B5314AB0E51D05C7CE50ED4D40F1698EA13C30A73863384E4E7776D745A2DB
            B63DBB2B44A153E5A9549A6329665E5D84EEB6D3691C001FF0498EF69AA35B14
            8664E525E5E46424DB4B2C30CB610DB6848C250848E000030008B22BB5F98AC3
            BBBC5B9749EE37E3E67CE25AB2B21B222B862F3B3D782D167A8A8B726D6760C1
            E1EA5715EAE3D5A98DEE2861BE0DA3F33E7151B4EDF332E26A5368F9941F9B49
            1ED9F1F74796DCB75755744C4C24A6510789FAE7C046416DB43484B6DA025290
            0000600111764D9F256CBEFD578EEBF6FD06C5456D5369D9EED076FDEF542ACD
            1A603DF2AD197D94DA465491C9D1E07CE38A4DD52D36AF569F1EAB3293BA52AE
            0927C8F4F718AF98A356EDA94AB02EA476530070700E7EFF00189B9E9A681C66
            A3CCE6D391EADC547472C72011CFD8768F50ADCD52D0CD29D69A51A66A359D23
            574EEEEB530A05B9867A82DBC82169E3C700E3C41CC41FD4DF451CFA1C7A7348
            7519975B2496E46BC82950E5DDEDDA4907AF1ECC74F7C4DFF5CB8ED85065F054
            CE7090AEF20FB8F48AB49DF122EA426758719578A7BC9FDFF746336D3A39CEA5
            40D47EE3878A92A792BE805F4AFD6670C4777A2D395DDB136D4366BEA6A7F492
            AB3CD05A9087E94A6E750B03E97CD294A483D37824F9458D31A1BACD28F7AB4C
            E955D6DBB9DDDD3497F39FE8C6F718B828AFFB351647EDAB77F18F4A6A34E5FB
            33D2E7DCE08C86D3D3C98B2407B42916E93D5B05D2442FED0B46F41D95368EB9
            661A96A4E8D5D0A2F1C216FC91976FE2E3BBA84FC488903A65E8B7D5DB84B139
            A9771D26D4965E0AE5585FAECE2471C83B9F340F2E4B546D3CE319E111F76B8D
            AC6D9D9C2D35312AA97A8DE554649A5530B9EC0271EB0F01C52DA4E71F5CA4A4
            638917BDCE1886B3CE0ADFF686D0AE788699A013BB13E38782C15A95FF0083AF
            A3DAD26A52C2B7D9B87542A4CABD4A72A8A4BF32C839FE30E724B2D8E494A129
            2A20673DE546B9AEABAAE2BE2E09EBAAECABCC54EAD5174BD333530ADE5AD47F
            003A01C00E023B6F2BC6E4D40B9EA178DDD557AA356AA3C5F989879592A51E40
            78240C00070000023D3A7F605CBA9772CBDAF6B4A07665EEF2DC5921B61B0465
            C5900E12323CF880324C44D756C50C6E9A52191B45E49C0003695B5D9F41EEAD
            D691DAD23B327C8705D9A75A7572EA7DCD2F6CDB3265D75D20BCF2B8372ED7D2
            7167A01F693C064C6C7F45F46681A676EB76EDBEDF7B01DA8D45D002DE5F5528
            F403884A7A0F3C93D5A2BA2B40D31A00A0D01B4A9E500ED4AA4EA70B79407152
            8F1C2471DD4F21C7A9262B9785E54B96919995667D14FA0D3D05E9F9C715BA16
            07324F8780EB1F38694694C9A5B36A36F6D130E0D1D295C386EDDBBF9B2956B5
            C4EA333DA7601EBB82ABD6EEAA649D3A603136DC9D12452A5CC4DBAB080F6E8E
            2A24F248FBE202ED19B494EEA64DBB6A5A6F3D296CCBACA56A04A5750503C14B
            F047827E27A01E2DA0F6899FD4F9A55AF6CA9C92B4E516036DE375738A4F271C
            FD5EA13F13C796128DEF43B420C3236D7B5DA39503E1C7B231B30FDDE5D7953C
            D60D5665E27AD5DBA4F64AF50B50E8769EEABB19D9A4FAC94F34B09EF387CBBA
            0E3CC88DB158D4D69A70BAD3494332AD869A4A4602786303DC04424D866C00B7
            AB3A933CD7E8C7C9B2191C327BCF2FFD448F7AA27BD259451E841D7060841797
            EF23FEE1101A595CDB634A0437FC2A46DE776B9C4F761DC562574863A7D519BB
            056DDD2F21EACBA10721B4A504F98E7F8FDD1488FB75C53CEADE5F152D4544F9
            98F88E1368D4FBED54951FB893DE548C31F251B59B821200249C01146A28F5B9
            D9BA92BA9DC47BBFEE023D9599912B4F7559EF2C6E27DE7FB331696A05CFFDCE
            74AAB573A5411332B24B5B19FF000EB1BADFF58A7EC8C9A0A592A008621CF95C
            183B4FF45943991976F503F686BAC5E1AC371D51B7BB461899F5260E7202191B
            9C3CB209F8C766CDB609D4DD75B2ECD533DAB1395569C994E320B0D1ED5DCF96
            E21598C6CB5ADC5A9C71454A592A5289C924F589D9E8A9D354556FCB9F54E798
            DE6E85249A648A88E0261F397140F886D1BBEE70C7DB363D0328A0868A3E8B1A
            1BD805CB5EB52A7DD6924976DD8759C02D97CFCD091917A655C9A6CAB1E3C380
            8B02DB9654FD7192AE212A2EACFBB8FE388B96F69CEC6989961C14FAF18F21C4
            FE51E2B0A578CCCE91C383693F79FCA2F579F7BB4E2A7D8DC4F9FC877AE7F4DF
            028DF2ED382BC131CC211B328848421044847191CF30C8822E611C6478C323C6
            08B984744C4F494A20B93736CB081F49C70247DF1499ABE6D094E0EDC7219F04
            3C17FEAE630AA6D2A2A3FF00A899ACFE6701E655D8E0965FCB693D40955D8459
            D31AAD644B9C7CACA771FE0DA52BF28A73FAD969B448698A83DE6969207DEA11
            0351A73A374BF995D1F6381F2BD6632C8AF93A30BBB8AC8508C5331AEF269511
            276EBEE27A1726023EE09314E7B5D6ACA27D5E852AD8FD7754BFC3110551ED67
            44A9FF00FBAD6EA63CFF00C5663346ED27FF00DBBBAC8F5599E11825ED6BBADC
            FD0CBC8B5EE6D47F131E47B57EF7741099D61AFD8613F9E62266F6D9A311F439
            4775307CDC164B744ED0767AA3B7D02903088E4E6A7DF4E7035E713FB2D363FE
            CC789DBE6F178E5772D401FD57D49FC22365F6EF6237F2E9E53D7AA3FE455F6E
            87D59E93DA3BFD149A8F92A03AC45E72E8B99D1876E1A9AC7819B70FE71E55D4
            AA4E125CA84CA89FACEA8FE711D27B7CA31F9744E3D6F03FE255F6E86CA7A528
            EE3EAA557683EB08F8332CA7DA79B1EF5088A866A655ED4C3A7DEB31F25E74F3
            757FD23188EF6FC3F4D0FF00FF004FFE0AE0D0C3B66FF6FD54ABF5E941CE6D91
            FCF1FBE3E7E5290070A9F971FF005A9FDF1157B470F35ABED8E3795F58FDB16C
            FB7E7ECA01FF00ECFF00E0AA1A183FC6FF006FD54ABF94E9FD27E5CFFD6A7F7C
            7227E4D5C5336C9F72C4453DE57D63F6C721C58E4B57DB1E0F6FD26DA01FFECF
            FE0BDFEC60FF001BFDBF552BD2FB4BF65D41F7111F6163C4444EEDDE1C9E58FE
            718FB4CE4E27D99A787B9C3179BEDF5BFAA80FFF00B3FF0082A0E863B64DFEDF
            AA95E0831CC4566AB75A63F41579D6FF00626163F031EB45E576B5C5172D4F87
            8CD2CFE2633A2F6F7407F368DE3A9CD3F20ACBB43671D194771FAA93D088DEC6
            A55F0C0C22E07D43F5D2857E223DAC6AEDEECF054F32EFEDB09FCB11290FB73D
            1F7FE6452B7B1A7FE4B1DDA215C3A2E69ED3E8A41C2305B1AD97435FA794917B
            DE8527F0315396D7899480272DC6D67C5B9929FB8A4FE31334FED874527C1D33
            99FCCC77C8158B268C5A4CC980F511F3B96618463793D70B6DD004DD3AA12EA3
            CF094AD23E3907EE8ABCAEAB59335C0D54B39FF0AD293F946C749A79A355BF93
            5B1F6BB54F73AE583258F5F174A17775FE4AF18452A42E8B72A5BA246B724EA9
            5C909793BDF6673154DE078831B2D3D5D3D5B75E9DE1E378208F0580F8DF19B9
            E083C57308E323C6191190A85CC238C831CC1121084112108411210841121084
            11210841178AA94A95AA4B2A5E651E6950E693E222D25CC5C16A3DD993DBCAF2
            4950CA48FC418BEA3E1D69B7905B71B4AD2AE042864188EACA015079589C5920
            DA3E7BC2CA82A4C4351E359BB8FC95B7297CD3DDC267197193D481BC9FDFF745
            49BB8E86E0CA6A2D0FDACA7F18A7CFD9321304AE51C54BA8F1C63793F6748A1B
            F65D69A57CDA1A7467814AF1F8C45BEAAD7A4C1EC0F1BC7D3D166361A19F16B8
            B781FBF9ABB5CB8E86D0C9A8B247EAE55F8453E6AF7A535912C875F239109DD1
            F7F1FBA2D936BD701C7C9EBF811FBE3B5BB3EB8E100CBA100F32A58FCA319F6A
            5AB2F3590DDD87E6AF368A8998BA4BFB42EF9FBD6A53292DCA2112E93D47795F
            698A1BCF3F32E768F38B7567AA8E4C5D327619E0A9F9CF7A1A1F99FDD15FA7D0
            6994D2152F2A9DF1F4D7DE57DA797C22D0B2AD2B40DF54EB871F4182AFDF6929
            45D0B6F3F7B4AB32996AD4EA042DC47ABB5F59C1C4FB845E14AB729D4B48521B
            ED1EEAEAF89F8784553023989EA2B1E9A8B9C05EEDE7E5B946D457CD5181370D
            C1700011CC2112AB092108411210841121084112108411210841121084112108
            411210841121084112108411210841121084112108411210841152AB54262ACC
            E490DBE8FD1BA398F7F945125AE2A8D11FF93EBAC29694FB2E8E6478F988BC23
            CB3D4E94A832589B642D27ED07C41E911B5544E73B97A676ABFC0F58F9ACA86A
            001C9CA2F6F88EA5D6C4DD36AEC2834B69F6DC4EEA9070723A820FE7183F5276
            1AD9B7538BD333F61B3469F781FE39445FA9AD2A3F4B7123B327F69044644A85
            A751A7B9EB149756E2071EE9DD5A7F7C744BDD95B9157653252E947029751850
            F8F38C075AFC87C3AF88B788C47DF7ACE869E469E52865F1B8A873737A2568CE
            3EE39676B0CECBB047CDB153A621E583E6E36A403FD01166ABD133A93BF84EAB
            5B6539E6651FCE3DD1B0A6AFEE03B6A6E4F52873F788EEFE1EC8E3FE62FE7DE3
            F7C562BACB7E3AF777ACE6DA16CC62EBEFEC0A08D0BD126F294DAEE6D6742121
            43B46E4690544A7A80A5B8307CCA4FBA338585E8DED9AACB2998AA51AA9754CA
            0EF769599CCA3DDD93410823F6813E719E5CBF91FC95395EF539FD91E099BDAA
            AF6430DB2CF984EF1FBE2875AB66438B4DFD87E6A87D45AF53CD73C81D83C95C
            36E5A96958D4A4522D5A0532894F6F88624A5D0C379F12120027CCF18EAA95E1
            4D94CB72B999707D53DDFB7F74593353F3B3AA2A9A9A71C3E0A3C07B87211DB2
            348A8D408F55955A927E91184FDA623E6D209EA0F2746CBBC4F77F5569966319
            F12A5D7FDEF5D953AE546AAA2261DC379E0DA3827FB63E299479EAABBB92CCF7
            47B4E1E091F18B9E97644BB452ED4DCED9438EE20E123E3CCC5CCD32D3080DB2
            DA5084F00948C011ED35855156FE5AB9C7AB6FD17935A51C0DE4E987A2A5516D
            B93A4A4384075FEAE2872F778476B8FF00C993403DC255F5612AFF0004B3D0F9
            1FB8C5523AA625D999656C3C80B42C1041EB1B30A564318640356ECBEBD6A20C
            CE91FAD29BEFCD634D7ED01B1F686B19FB4AED954A261014E536A484E5E917C8
            E0B41EA0F00A49E0A1F0234DFAE7A0D7FE805E2F5A77BD3484125723506924CB
            4EB5D16DA8F5F149E20F3E91BBD6AA0FDBF309A7D4D4A5CA2F831307E88FAAA8
            F1EA4E97D87AC769CCDA37ED0A5EAD4C9A4E53BDC16D2BA38D383BC850E841FB
            B846390CAD06EC1E331F7B37153366DAB2D94ED5773A33F778F985A0A6DC7597
            52F32E29B710A0A4AD2705247220F4312134AF6C6BCECF69BA45EF2C6E3A6A00
            4A1E52F726DA1FB7C9C1E4A19FD6E917EED11E8E4D4BD36987EBFA5697EF1B73
            8ACB0DA47CA32A3C14D8E0EA7F591C79E5231931066A566A4669D929E96765E6
            185A9B75A75050B6D60E0A5493C41047106359B6F47A86D98BDDED2843C6CDE3
            A88C47615BF52574356CE52075FF007B42D84DB5B4E685DE486D33171B34B995
            F02CD51A2C6EF0FF00087E6F1FCE8B926354344A49954D3D7FDAFB881BC776A6
            D2C9F7252A24FB808D66E2188E6B2FB1FB34BEF82A6463775E0F8DC3E6B3C544
            805C14E3BEB6D1D3AB7987252C4927EBF3612436BECD52F2A957892A0167E091
            9F1EB111B50B53AF3D4FAB1AB5DD565CC1493D84BA329625C1E884721EFE24F5
            262D5C45F1A55A2BA9BAD55B4D0F4E6D59AAA381403EF81B92F2E0F575D3DD40
            F79C9E80C6E3A39A1164E8E3B5E8E3D690FEB762EECDDD802B134E18D2F90DC0
            2B25A69C79C4B2C36A71C59094A1232544F2000E663613B19FA3F1E79C91D54D
            78A504B212998A65B9309214A278A5D9A49E43A868F1FADE119C365CD82EC3D0
            B54BDDB772D8B9EF24B6089971BFE2B20A3C4F60DAB9A872ED1437BC02724449
            6ACD764E8EC9DF56FBC4771A0789F7F808DF190474CCE5AA0DC02D2AD4B7DF54
            7DDA876EDDA7AB775AED9E9E91A249052C25B6DB48434D20019C0E09488C7955
            AA4C55A69532F9C0E48403C123C23E6A3529AAA4C198997324FB291C923C045C
            16CDB05E28A8D45BC3638B6D91ED799F28D7AA6AA7B727E429C5CC1F779F9058
            10C31D9D1F2B2E2E3F7705DB6A5BA53BB549E471E6D208E5FAC7F28BBC08E024
            000623EA36BA2A38E8621147DA779509513BEA5E5EF48421196ACA47CA93BC30
            7947D4208ADB9B1376D3E66A590A769CE1CB8D0E6D13D47945565E729B5A9450
            6CB6FB2E24A1C6D601C8230429263DAB6D0E24A1690A4A86083C8C5A356B626E
            45E33F405AD1C725A4AB047BBC479444CC27A025F08D68F6B768EAE1C3B96647
            C9D4F35E755DBF61EBF5580359FD1CBA1FA9EE3B56B55B7AC7AC384A8BB4D405
            CA384FD797510075F6148F3CC45BB9FD15DADB4D797FC17BBAD8ACB214773B67
            5D95594F4C82950CFC63637297BCFCB1ECA7E512E94F0247715F1115766F6A3B
            BFA40FB5FB48C8FB898B0CAFB36A7376A9E387D14BC55B6B510D569D61DFF55A
            B195F461ED2AFBC943EE5A72ED93C5C55514A007B92D93195EC0F44E4C2A65A9
            9D4ED5148974AB2ECA51657BEB18E41E778278F5DC544FB55E14348243EB51F0
            0DABF38F0CD5F92C91894927167C5C21207D998A9D5366C2359D203DB7F92B8E
            B5ED79C6AB45DD9779AB6F49366FD1BD1097DCD3EB2E4E4A68A77573EF65F9B7
            33CF2EAF2A00F80C0F28BD2AF734852C1692A0FBF8E0841E03DE7A45A550B9EA
            D50050A7BB16CFD06F867DE79C53A5E566271D0D4B32B7567A2466236A7486F1
            C951371DFE816332CE7C8EE56ADF79EBF32BBAA5559CAABDDB4DB99C7B291ECA
            47908AA5BD6C3D535266A6D25B960720722E7BBCBCE2A944B35B64A266A98716
            388687148F7F8C5D294848C24600E423DB3EC49267FBC5762771CFB7D1515368
            B636F254DDFE9EABE5965B61B4B4D202109184A472023B2108DAC0005C142669
            08423D45D6EB2D3E82DBCDA5695734A86418A0542CAA7CC92E4A2D52CBF01C53
            F645C708C6A8A382A85D334157629E484DF19B963F9AB2EB0C92590DBE07D55E
            0FDF156B6AD754B284F549B1DB0FD1B678EE799F38BA7023106D2DB485A1B37D
            8AEDC35B589BAC4DA54D51E96857CE4DBF8E67EAB69C82A5741C064900C6C562
            51D2C9CBE386C26F0B385655565D4ECC49DD9AA6ED51B51DABB3759A67A654CC
            FDCD51429148A4EF7175607E95CC714B4938C9E04F21C788D355F97E5D7A9976
            542F6BD6ACED46AF5270B8FBCBE00782520704A40E01238011ECD4FD4EBC757E
            F4A85F77CD55C9DA9541CDEE3C1B61B1ECB4DA7925091C001EF3924934DB42D0
            B82FAB8256D9B66417373D36BDD4A53C903AAD47E8A47324C59AEAE606BA595D
            AAC68BC9380006D2B7AB22C9659D1DE7179CCFC870F35DD62D8D70EA2DCB296B
            DB324B7E6A655DE560EE328FA4E2CFD1481D4FBB998D8EE88689D074B6DE450E
            8E10E4DBA90E54EA4E2705E50EA7C10324253F8924C79742B43689A516F8A5D3
            B75FA94C243953A8AC637C81C87D540E83F3317B5CD7135272DF24D296529272
            55F4947EB2BF211F34698E983F4A26F77809148D380C8CA46D3B9A3EF9D7013C
            C639CEE4E3E9792A7EA05F54BA1D22665DA9B449D3249B2ECE4CACE378019249
            FCA2006B76BBD5753664D1690B7A4ADB965E5B637B0A9A58FE55DC7DC9E9EF8B
            9369DD5FFE12549560D02609A7483999E752AE131303E8F9A53F7ABDC2301018
            8E8BA0DA24CA589969D736F908E68D8D1B2E1B0EEDC38DEAE4AE6C4DE462CB69
            DE523B65656627A699929468B8FCC38969B40E6A528E001F131D519D3643D37F
            E1A6A5B75F9E6B7A9B6D244E2F2321C98270D23E072BFE663AC6F56D5A9158B6
            7CB5F364C693D6760ED37058C06B1B94DCD0AD3797B1ED0A05988095AA4D84B9
            3AB03838F1EF3A7DC54481E588CA378CEF6326DC925582F2B2A03EA8FED859F2
            1D8C9AE7968EF3E709CF448FED8B7EBF3BEBF5375D0ACA107711EE1FDB98F98A
            AEA64A1B15F5339F8D56E249DB71C4F87FE4B0C7F7AADBBF4B3CFEFC953A108E
            16B4B68538A384A4124F9473B02F37299545AB9F5DA9CB5392721277D63FE3CB
            F188EBB72DF5EA340A2E9EC9B9872A2E99F9BC1E4D37DD6D27F69449FF00AB89
            154349999999AA3BF49452927A7FC708D796D0D7E2750B55EB35795777E4655C
            F509339E0A69AEEEF0F252B795EE223AD7B35B1BDFEDD639C2F653B758EED739
            789BFF00CABDAA76A811EE58DCC6E7360AD2D5697ECE16FA67D8ECEA77185576
            7011C407F05949F7321BC8E84AA353BA1BA6F3FAB9AB96AE9EC832A5FCAD5169
            13040FD1CB24EFBEB3FB2D2567E188DECB8A90B66847B3406E529B2DBA840E18
            42138091F00047D5148590B5F5121B9AD189E1992B42D29A825B1D233326FF00
            90F15695E739EB5562C24E532E90903CCF13F97D9175DB72824A8F2EDEEF7963
            B457BCF1FDD182A735026E6661C99122DEF38B2B3BEB27893F08F4CD6AF5E8FA
            42589A969448E8D3093FEB66391C5ED6B4768EAA5AA7B9EF272D56FF00EC5BC1
            53368ED6CD0B2160000CEF3E97A901BC23A1F9F929604CCCDB2D01C495B8138F
            B62344EDDB73D44ABD72BF3CE05734F6CA4A7EC1C2296E3AEBCADE75D5ACF8A9
            44C47567B7CA76E147464F173C0F000F9A45A1B21FCD940EA17FA29233DA8366
            5387F18B865147C1A576A7FA998A0CEEB55A4C6F2655B9D992396EB5BA0FF488
            3F74609862353ADF6E56FCE6EA68E38C75171EF26EF0527168851B3F31CE7768
            1F259726B5D9A1C24ADF5ABCDD7C0FB8031449CD6CBADFCA6565A42581E4436A
            5287DA71F7463E846A959ED434AEB70755968FE10D6F8800F8A918B47ACD8B28
            81EB24ABA26B532F79B395D71C6FC9A4251F808A54CDCD714DE7D66B93CB0798
            2FAB07E198A642359AAD21B5EB7FEA6AA4775BDC7E6B3E3A1A58BA11B47500B9
            5294B3BCB51513D49CC710844439CE71BC9594000908423C009C97A908F74A50
            AB53DBBEA7499B782B91432A20FC7188AC4AE9B5ED37FA3A13C8FF002AA4A3F1
            312B4960DAB5FF00F4B4D23FF958E3E416349594D0FE648D1D642B661190A4F4
            4EEA7F74CD4D484B24F305C52D43E0063EF8ACCAE853607F1DB8547FC9318FC4
            98DA68FD97E95D6E2CA42D1FC45ADF320F828E97486CD8B3941EA04F90589211
            9CA5744ED66F77D666679F239FCE0483F60FCE2B129A5B62C9AB7D143438AFF1
            AEAD63EC271F746CD49EC3F48E7C667C6C1C5C49F0691E2B024D2EA1674038F6
            0F9951D63B1B97987465A977563F5504C49F96B62DD921894A1C8B5FB12E807F
            08F7372B2EC8C34CA103F552046C74FEC0A63FF515A07F2B09F370F2582FD336
            FE887BCFD145F62DCB8664054BD06A0E83C8A25967F0115497D38BDE65214DDB
            D3001FF08A4A0FD8A2224804810C089CA7F60D6533FEA2AA477506B7CC3961BF
            4C6A4F42368EBBCFA28FEC6905EEF0057252ECE7A39309FF00B398F633A27752
            CFCF4D4837FF0058A57E519D37443022661F627A311F4B94775BFD1A162BB4B2
            D0765AA3B3D4AC2E8D0BAD9C6FD66487B92A31E96F41E648F9DB89A49FD5609F
            CE330422463F641A24CCE9C9EB7BFE442B0ED26B4CFEBF01E8B120D051D6E623
            DD2BFF00FB47DA741981EDDCAE1F74A81FF6A32C42329BECAB449BFF00DA0FF5
            3FFF00656CE915A47FEEF80F458AC683C8F5B85FFF00403F7C70741E4FE8DC4F
            7C65C7EF8CAB08B9FF00D2ED12FF00F0C7FA9FFF00B2F3FB43697F8A7B87A2C4
            E74199E972AFE32A3FFF0028F856837D5B97ED95FF00FDA32DC22DBBD956893B
            FF00B41FEA7FFECBD1A47698FF00BBE03D161E7741E700F99B85957ED3047E71
            E556855707B3599257BD2A8CD708C493D906893F2808EA7BFE64AB8349ED31FA
            C770F45829ED14BAD070CCCC839FF58A4FE51E37F482F76412891977BC91309F
            CF112030218F0311D2FB12D1893A1CA37A9E3E6D2AFB74B2D06E7AA7B3D0A8DB
            31A737B4AA4A9CB766481FE0CA5CFB924C7532C5F344485B2C56A4D20E7821D4
            27F74497C086E888D3EC3A86076BD0D6CB19DF81F2D557FF00B5D33C5D344D70
            FBDF7A8F927A9D7E52C8EDA714F241F66658041F8E01FBE2E5A76BABA004D5A8
            4927AAE5DC23FAAAFDF1965D93967C61E61B58FD64031E099B56DB9D189AA148
            3BFB52E827F0892A6D07D2EB2BFE86D92E1BA466B0F12EBBB15892D6B36A7F3A
            940E2D377C82A052756ACDA894A1D9E724DC5606261B294E7F68640F891175CA
            D42467901D929B65F41190A6D6143EE8B6A6F4AAC69B5159A3764A3D5A796803
            E00E3EE8A6FF00720A34A39DB522B15491741C8536F0E1F6011B0D1D469AD0F3
            6B608671BD8F731DDCE696F88583232CA97189EF61E2011E06F57FEF08E62DAA
            7D22ECA66EB62E46AA0CA3801372F85FF4D247DE0C5C12EA985363D65B6D0E75
            085950F81207E11B851564952DF8D0BA376E76A9F16970F1EC5192C6D8CF35C1
            C385FF00300AED842119CAD24210822421082242108224210822421082242108
            2242108224210822421082242108224210822421082242108224210822421082
            24210822421082242108224210822470794730822F23E8A870F55996871C90EB
            45591E008231F7C79D5375C689CD259793E2D4CF1FB1491F8C54E118D25397E2
            C7B9A785C7C0821561F76601FBE0A84F5CCFC982A9DB72AC800E32D349787F50
            93F747993A8969EFF65315354AB9D5130C38D14FBF78708B94C74BF272F329DC
            999769D49E8B4823EF88F9A9AD46634F50D3FCECBFC5AE6792BCD7D39E9B0F61
            F5057924EE2A0CF1C49D6E41F27906E610A3F6031504B8DAC650B4A8791CC50A
            76C5B4A7F2666DF9324FD242370FDA9C18A3BFA4F41CEF5367EA74FF0000C4D1
            29FEB64FDF185255690D38BFDDE297F964734F739847FB95D6C744FF00D6E6F5
            B41F23F257B64438463E5E9E5DB283FE49D419E481C92F02A1F8C753B4FD66A6
            0DE97ABD3AA484F24A9094A95F6A53F8C61BF4A2BE9BFEAECC987166A483FDAF
            BFC15D167C327E5CECEDD66F98BBC5646E1E51E59CA6C8CFA7766A59B731C891
            C47B8C63B55E5AA94F23E51B29A74752CA547EF4A9423ABFBB2CFC9FFE35B466
            19C1C121653FEB2630E4F68960B46A570922E124520FF890AF32C4AC275A1D57
            7F2B9BEAAF099B2294E925871E64F805023EF8F0AEC1733DCA9A4FBDA23F38A3
            CBEB8DB8E01EB34CA8327F552858FF005845625756EC698482BAAB8C28FD1765
            D631F1008FBE2DC5A49A19681E655460F176A781B95D34D6C538C58EEEBFD570
            2C17CF1554903DCD93F9C7A58B0E51073333AF39E480123F38F6317DD9F30016
            AE292E3D14E6E9FB0C5459ADD1E631D855251CCF2DD7927F389CA586C198DF04
            8C7F53C3BE6B125A9AF6E0FBC765DF25E695B6E8D28A051248591D5CEF7E3154
            094A46024003C209710A194A8107C239C88D8218A289B744001C147BE47C86F7
            9BD7308E378086445E542E611C64473045E79D93979E9754B4CB61685F307F18
            B55C5562D27308DE9AA7157007E8F967A1FBA2F28F871A6DD4943880A4A86083
            C888C1ABA2150448C3AAF1911E4778E0B2219F92E6B85ED398FBC8AA6D36E0A6
            D5004B2F043B8FD1AF82BE1E3165EA86CEDA2FAC4AEDF502C0A5D4A7373704F0
            6FB29A09C600ED91859033C0124794576AF65256A54C52561B573EC94787C0F4
            8A2A6AB715117D93CB75207D0793BC93EE3FB8C46BED39A8F995F1DE3F70C415
            9B153879E528E4B8EEC8F7A8E573FA2BB432AAE38FDB5765D742528775AEDD99
            96527C70B4059FE9C5A523E894B59B9B0BA9EB4D55F96EADB1476D973FA6A756
            3FAB1325ABF26D230F48B4A3E29514FEF8ED37E2F1DDA78CFF0094FEC80B52CB
            7624DDD85678A9B6583543CF87CD605B23D1B1B355A4E2262AB4EAD5CEF2389F
            95A7BE6CFF003194B631EFCC494A05BB6BD934462876DD1E9F45A549A70D4B4A
            3286196C75C252001EFEB16DCC5F15471250C32CB20F5C151FBF845126EA13B3
            CADE9B9971DEB82780F8458974829201753B6F3DC3D55975256561BEAA4F1BFE
            8AEAACDE8DA52A62923794781754380F70EB1692DC989B7CADC52DD79C3C4F32
            498F65328551AA2C0619296CF37163091FBE2F6A35B725494870243AF9E6E287
            2F70E911CCA7AEB71FAF29B99E1D836FDE2AB74B4D6737563C5DE3DAA956F5A5
            D96ECE55100AF9A1AE83CCF9F945D600F08FA846DD494715147C9C43D4A849E7
            7D43B5DE521084652B29084208908420891C100F38E610454EA8D0E9D53199A9
            74EFF2DF4F057DB16FCDD8673BD233BC3EABA9FCC7EE8BC61181536652D51BE4
            60BF7E47C164C357341831D82C7EAB26B0158416143C77BFB23EDBB1EAAAE2E3
            CC207BC9FCA2FD84608D1DA206FB8F7AC8FC56A378EE56BC9D8D24D6173930E3
            E7EAA7BA9FDF17049C8CA48B5D94ACBA1B4F5DD1CFDFE31E8844953D0D3D27E4
            B00F3EF5892D44B37E63AF5C47308465AB29084208908E330DE1045CC238E714
            2BE2F6B734F2D4A9DE7765451234AA4B0A9899797D1239003AA89C003A920409
            BB12BD6B4B886B7356CEBAEB7D9DA0560CE5F777CC1521BF9993936D403D3B30
            41296919EA70493C80049E51A56D66D63BCF5D2FB9DBF6F59E53B33307B39697
            4A896A4E5C1250CB60F248C9F79249E262E6DA7368CB9B68FD417AE6A976B274
            693DE628F4C2E6F26558CF33D0B8AC02A3EE1C808C514DA74F55E7E5E954C947
            26A6E69C4B4CB2DA72A5AC9C000441D65587DF79B9A3EEF5D1EC4B205047CA48
            3E21F0E1EABD76DDB75ABBAB9276E5BD22B9B9F9E7036CB49EA7A927A0038927
            908D896CFDA0749D28A2265DA43535704EB61552A863801CCA124FB2DA7EF232
            7A014CD9BF67A95D2DA4A26E7996672E9A9207ACBE0644B20F1EC504F203E92B
            A91E004665AD552528F26A9597585241F9C7073795E03F5447CD5A73A667485E
            68A8C914AD37123032BB70FE11F53B02D89A1DAC18CE91F05E6B82B92D4D94F5
            29224A55D7ABAA1F48F90E82231ED1DAC6AB1E8AAA1D2274FF00086AC8385A0F
            7A59A3C0B99E8A3C93F13D23216A56A153AC8B7A76EBADBA93D90DD619DEC179
            D3ECB69FF8E00131006EAB9EAF795C1397156DF2F4DCEB85671ECA07D1424744
            81800465FB3FD1536A547BFD637E1B366C2464D1FC236EF3D6566C9AB451F26D
            E91CCAA580E3AE0480A5AD67000E249315EBCEC7AED815096A2DCEC895AA3D28
            CCE3F22A3F3B2A975216DA5D1F4565052BDD3C4050CE0E40991A0BB3A5BFB3D6
            964EED5DB4153995CE48CB17EDAB7A69193EB2AE12EB75079B8A563751C77127
            7D5823BB0AEE9B96AF795CB54BB2BD34B99A8D5E6DD9C997567254E38A2A3F0E
            3C07411F42BA2E4DA35B32A029EB055CAE6C5D16E04EF3B8756D54C009200192
            78011B20D9774A7F805A794CA63CC94D5AB4A13F3EA238A54A1DD47B908C0F7E
            F1EB10F765FD2F1A91A952CED425CB948A16ECFCE823BAB20FCDB67C94A1C475
            09546CF2CDA6EE217527118DEF9B6F874EA7F28E2FED16D036B57C1A3901E6E0
            F97A8643E7DAD59734BEEF0BA5DBB3AD54AB5348A4518A18C20EE869A1E1C39F
            D9161456EEB9FF005AA87AB215944B777872DE3CFF007451238BE96DA2DADAF3
            147D08F9A3E7E38762F2CD80C50EB3B3762914AB8664B52825907BEF9DDC0F0F
            F8C4554C5058C556B8A7CF79996F67C3872FBF8C41D0B06B995D9371F4F152D0
            8C758E4159FAE37A31A5FA4155A8A5E0DCEBEC7A8C900705530E82323DC3795E
            E4C6B7892A254A3927893124B6D9D434572F291B0E9F31BF2F416FB59BC1E1EB
            4E0CEEFF00351BBF1511D2237B4CBB30EA25D8694E3AEA8210840CA94A270001
            D4E63EA0F661629B32C615528F8939D73D5FA47763DAB0667EB3AF2A7DFA2A34
            A1C9DAFDCDAC95094FE2F4E6C5169CE28737D602DF29FD947663FEB3DF13935A
            2BC29F6FB54865603B515E1783C9B4F13F69C0FB629DB32E9537A31A236BD8AB
            612DCF4BCA099A8E3999B77BEEE7C70A3BBEE488B2B53ABE2BD754C762ACCBC9
            FF00166BC0EE9EF1F89CFDD133ED4ADBFC03465F030DD24FCC1D47171FF4DE3B
            42D1681BF8C5B267CD8CC7BB01DE71569C21CA3EDA65E7D5B8C34B715E084927
            EE8F8EC31CF37345E5742240C4AF88456252D0BA27B0656833AB0AE47B2207DA
            62BB23A437ACEFE96525E4C78BEF8E3F046F44ED168ADB96891EEB4923B8863A
            EEFBAE5872DA54707E64AD1DA159508CA929A113AAC19EAF3291D434D157DE48
            8ADC9687DB8C14AA727E76648E60292849FB067EF8DBA8FD90E95D5F4A0118FE
            27B478024F828C9749ECD8B2793D40FCEE5842394A54AE09493EE19891B25A6B
            65480F9AA030E1F178A9C3FD6262B72D47A5C963D529D2CCE38771A4A7F08DBA
            8BD82DA2FB8D655B1BFCAD2EF3D55192E99423F2A227AC81EAA35C8DAB72D48A
            7D46853CE857250614127F9C463EF8AF49E91DED34029C906A581FF0AF2723EC
            CC481031D23EA36FA1F61562C401AB9E479E1AAD1E44F8A8C974C2ADDF96C68E
            F3F30B0BC9E85D59C3FC7AB72CC8FF0016DA9C3F7E22BF23A216EB3BAA9EA84E
            CCA80C100A5B49F8004FDF192611B6D0FB2BD14A1C452879DEF2E7781377828D
            9B48AD29B392EEA002B46574BAC994C01474BA41E6EB8A57E715D91B7A854D3B
            D2146929757D66D84A4FDA0454611B651D816559FF00F494D1B3F958D07BC051
            B2D6544FF99213D64AE3747402181E11CC225EEB9632E2181E11CC208B88E610
            8224210822421082242108224210822421082242108224210822421082242108
            224210822421082247181E11CC208B8C0F086047308224210822421082242108
            2242108224210822421082242108224210822421082242108224210822421082
            2421082242108224210822421082242108224210822421082242108224210822
            42108224210822421082247046639841171BA23E14CB6BE0B42543CC663B211E
            16870B8A2A44EDA56D5454573B42917547E92984EF7DB8CC5166B496C8990776
            98B609EAD3CA1F893178C221AAF46EC7AFBCD552C6F3C58D27BEEBD65455D550
            FE5C8E1D44AC6F37A1D6E39932B519E63C894AC7DE228737A173E80554EB8197
            0F40EB251F7827F08CC91C6046B157ECB7452AF13481A7F85CE6F91BBC14847A
            43694594B7F5807CC2C14E6945FD2042A4E61A591C72C4D149FBF11F0AA56B15
            34E12ED65613CB7264B83ECC98CF181E10C0F088777B20B2E237D1554F11FE19
            3E97F8ACA1A4D50EFCD8D8EEB6AC02EDEBAA54A1BD3CECFB494F59893007DA53
            1F4D6B25E6DF05BB28E63EB33FB8C67C294918204792628F499CFF009D53255E
            FDB692AFC4462C9ECE34869FFE86DB940DCEBCFF00CFE4AE36DDA27FE75237B2
            E1F258719D70B8923E7A9920E0F20B4FE7151635E5E00099B6907C4A2688FB8A
            62FF0099B0ECF9B3BCF5BD279F14B7BBF8452A67496C898248A638C93D5B7D63
            EE2488C6768DFB48A3FF00A7B4D8FF00E61EAC3E6AB15F614BD3A723ABFF00E8
            2A2CBEBB5195FF003AA1CEB7FE4D695FE388F6B5AD969387E7199F6BF69907F0
            518F2CC686DBCBC995AAD41A2788DE28581FD5114C7F421C00FAADC2927A6FCB
            E3F0318AFA8F6AD479C71CBD5A9EAD570334725FD4E6F7FA1574B7ABD6439C0C
            F3C8FDA6151DEAD46B0A71BECDEAC4B942B9A5C69583F688C7D31A1F71201F57
            A948BBE44A93F918A6CCE8FDECC0DE6E4E59FF0026E6120FF5B118D2698FB47A
            517545981C3831C7FF00179571B65D852742A08ED03CC0591573DA653C496EBB
            28C93E0FEE0FEB708E134DB2DE3F3177CA11D07ACB47F38C5133A777B4AA779D
            B76688FF0017BAE7FAA4C539EB6EE1961BD31429F6C0FAD2EB1F9442CDED1EDA
            80DF5D6301FE5919F22B3A3B1A9DC2E86AFC5A567496B5ADE7882DD683E0FF00
            8375073F645624EDAA1CA90A44B25D50E45C3BDF77288D0A939C6C7CE4A3C91F
            AC8223E12EBA8E097169F71223C87DB343487E259601FE73F361493466598615
            26EEAF42A5861291848188E77B844536EA3506BF453D308FD97543F38EF4D7AB
            88F66B33C3DD30BFDF12CCF6FB4BFAA85C3A9E0FFC42C33A1926C98777D54A5C
            F8437BDD11785CD712795767FF00F685FEF8EC4DDB73A7D9AFCFFF00A757EF8C
            86FB7BB38F4A8DFF00EA6AA0E86CFB251DC549DC9F28E77844644DE97627D9B8
            67BFD318FB17D5E03FF9C53DFE94C5D1EDEACADB4B277B7D552743AA7648DF15
            2637A1BC22347F0F2F1FFE91CEFF00A487F0EEF13FFCE39DFF00491EFF00F5E6
            C8FF00F164FF006FAAF3FB1D55FE237C7D1497DE8E327C22339BE2EF3CEE29EF
            F4A63E4DE9762B81B867BFD298A4FB7AB2B652C9DEDF55EFF63AA7FC46F8A935
            BC61BC7CA230AAECB9D5ED57E7FF00D3ABF7C7C1B96E2573AE4FFF00ED0BFDF1
            69DEDEECFF00D346FF00F5355434367DB28EE2A509578437BC622CAEB95A73DB
            ABCEABDF30BFDF1D0B9D9C738B936F2BDEE1318EFF006FB4E3A142E3D7201FF1
            2AB1A1926D98777D54AB53EDA0654E213EF31E476BB4560E1FABC93647D77D03
            F1311694B5AFDA513EF31F31852FB7D94FE5508ED93FF8ABCDD0C6FEA9BFDBF5
            5271DBCED467F49725301F0F5A413F6031E47351ECA6CF7AE1953FB3957E0223
            74223A5F6F56ABBF2A9631D65C7E615F6E86D38E948E3DDF55219ED57B21AE02
            AA57FB0D2CFE51E37F59ECE687CDAA71DF24B38FC488C0B088D97DB8E91BFA0C
            89BFE571F372BEDD11A119B9C7B47A2CD8FEBA5BE807D5E933EE1E9BDB891F89
            8A6BFAF2A20896B6867A15CD7E413189611113FB5FD2C9F01386F5319F30564B
            3462CD666C27AC95921ED71B8579EC69720DFBF7D5F9C74C96A85FD5D9F62974
            E54A87E616108DD67979F1CF0118F6333E8EDA224644DCB3CCFF00189B1BB2E1
            438A1AF1FE77E1EF893D10B6B4BB4DAD76509AE9047D2790756E68CFA2062721
            C4AB16A5259964D319B9269390071C7B7BCAC892287E4E41A44FCE76EEB6DFCE
            BCA012147A9E1C008D4DEDF5B562F5A2F03A73664FAFF81B6E4C10A710AC26A3
            389C853C71CD09C94A3C78ABA8C4A1F48B6D34AD31B2D3A4B66D54B573DCEC13
            38EB2AF9C91A793851CFD153BDE48EBBA16787031AA7C75EB1F51D4C82360A78
            CE006FBCF7E7D6A23472CCD6FEFD30FE5F5F44E5CA273ECA7B3D9B2E418BEEE9
            920AB8AA28C49CBAD1C649950E1CF938A078F8038EA6317EC8DA142E8A92352E
            E9934AA954F7714E61C4E44CCC27F9420F3420FDAAF744F047674090F5F7F744
            DBE925A0AFE491D567CFC23817B44D2B35523EC3A27EAC6DC6678DDFB0713911
            B4E1BD6E77EA0040BC9C82E9A94D4BD0249C960EA7B6527F8CBA3E8FF8B4FE71
            8DAB3560EF6B3F38EA5997610A592A5612DA00C924FB86498F5562AAE545F3BA
            A3D924F0C9E2A3E2622BED45ABE00734D2DE993938355790AE18E61807EF57C0
            78C687A3B614D6F573208DBAA3C18CDA7ACEDDE4A948626D146647E2E3E6B17E
            BA6ABBFA9B7429326B526894D529A916FEBFD6755E6AC70F0181E31303605D8A
            84CFC9FAEDAB34B3D902DCDDBB49986B82FE9226DD49E9C8B69C71F6BC22C4D8
            1F63B3AAB566357351E9CE0B4A96FE69D26F2309AACC23A9CF365079E3DA50DD
            E414225DEDC7B4ACB681698AA856D4FA19BC2E4657294B4378DF93671872671F
            47741C273CD446321271F56D9165D3D9748D8D82E630603E67893DEB43B6AD59
            6AE7F70A537BDD99DDC3D7B9439F48DED169D4CD4346955B337BD6F59EEA9132
            B42B299AA8F10B3C3E8B63B83F5B7CF8443D69B71E710CB28538E38A094A5232
            5449C000753075D75E716FBCE29C71C5152D6A392A51392493CCC487D8FB4795
            77DD27502B4C7FC9341707AB214384C4DF31F047B47CF77CE22348ADC86C5A29
            6D2AA383460379D8D1D670F153D4346CA485B047B3EC95287669D215E9D58B21
            417E5D28AC54D4272A6AC0252E280EE13D4213C3C339F1890F509966894A25BC
            27B3486DA1E2AE9FBE3C169D2BD5A58D41E4FCE3C3B99FA28FED8A45D35313B3
            BEACD2B2D4BF0F7ABA9FCA3E707D6CD67D04D6CD61FEF3526F1C2FCBB00C7B82
            B327F7EAA1137A0DCFEFC1514A94B5152892A27249F18E21027032639713AC6F
            536A9F5B9D12724A093871DEE27F33141B8AE4A769B58553BBAADC1B919754C2
            93C8B8B3C1B6C7995148F8C7B8135AACE40CCBCBFD871FBCC460DB735412F3F2
            3A594B7B219DD9EA9A92786F1FD135F01951F7A6374D18B05F6D5A305960604E
            B49C1A3EEE1C4857667725186ED2A2ED76B53D71D6A7ABD5377B49BA84C2E61E
            578A94493F8C48BF47CE8DBBAA7AFB4FAD4F491768B6604D62716A4E51DBA55F
            C59B3D325C1BC07836AF088CBE0008DC96C13A26EE8EE84C84CD5E4FB0AEDD65
            1589F4A8616DA169F98695E052D9048E8A5A847D8F434EDD66B1A2E6B7C86416
            A76FD77B9D2100F39D80F9F8290170CE8A7D2261D0BDD71492DB6473DE3C01F8
            73F84627B7B4F69552AA36C4C2A61E4925C7495E323AF28BCAF5A90989C44836
            7B92FC55E6A3FB8454EC8A776324B9F711853E709CFD51FDB1AFDAD64D0E93DA
            B1C7571091B15F9E2365F86589B82D5296796CDA273D86E73FEC7AAFA92D3AB2
            E4B8B56FCAACF8BC9ED7FD6CC5765E424A512112B2AD3291C006D0123EE8EF1C
            A398DBA8EC9A0B3C5D490319FCAD03C828596A269B191E4F59257CE13E30C0F1
            8D4A7A59EBB5BA66BF5058A6D627A51B55B8D28A18985B6927B6778E011C6316
            6C57A0B57DAB6F3AFDAB55D58B86DE6E8D4C4CFA5E975A9F2E12EA51BA42969C
            0E39CC675FB15B0DC2F5BBFC8F186F78911AE6B8BD141773126E3F676D355872
            75232D373F2AE3682AF35B6F123FA3113EEAD40DB37633D4455A35CD44AFC94E
            CA84BCC25F9D54FD3E798CF05B61EDE4AD0788C601072080617DD9A0683915BC
            A84457D89B6DDA3ED454B99B72E0A7B146BE290C25E9B946547B09C673BA5F63
            249001202904929DE1C48312A23D06F5E11760908423D5E24210822421082242
            108224210822839787A57B4A2CEBD6B5644E699DD8FCCD12A9334A75E6972DB8
            E38CBAA6CA9395E774949233C71136695506EAB4B93AA3485211392EDCC252AE
            690B485007CF8C7E7A75C0E75FEFE3E378557FDF5C8FD0459BFF00EC850FFE8D
            96FF006498A5A6F553800AB108422A54A4210822421082242108224210822421
            0822421082242108224719E62398D3FF00A56EBD5DA6ED39272F4EAD4FCAB46D
            6915766C4CAD09CF6D31C700E331E1372F40BF05B7FCF1C1C4731A34D8CF6BFB
            93678D506A72E6AC54AA567D6CA256B52CE3CA78B49CF7665B4A8FB68C9381ED
            2491E11BBEA3562997052A52B9459E6676427D944C4B4C32ADE43ADAC652A49E
            A0820C01BD0B7557B63831CC471F487CDCDC86C77A87372334ECBBEDB74DDC71
            A5942939A8CB0382388E063D5E0C548D073D447310B7D13951A854F669AACC54
            A7A626DD1774EA02DF754E2827D5A578649E5C4C4D28F062BD22E37242108F57
            890842089084208908420890842089084208908420890842089084432DA6FD24
            F676CFFA92EE98D2AC69CB9AA34D0D9AA3C99B4CBB52EA5A428369CA5456A092
            09E438F38F09B97A0139299B08B1F457572D8D74D33A26A85A05D14EAD34A525
            A7800EB2E216A6DC6D60754AD0A1E07191C088BE23D5E2421082242108224210
            8224210822421082242108224210822421082242108224210822421082242108
            2242108224210822421082242108224210822421082242108224210822421082
            24210822421082242108224210822EB5CBB4B185B6857BD20C799DA3D2DE1F3B
            4C945FED3293F947B61165F4F14A2E7B41EB00AA83DCDC8AA1BB65DA6F925DB6
            A9A49E644B201FB8453E634BAC6983BCBA0A127FC5BAE207D81588BB211193E8
            E58F53F9D491BBAD8D3F2590CADA98FA1238769563BDA3964BA30894996BCD13
            0AFCF31E47344AD5503D9CCCF23FEB127F28C87088A974074626E950C7D8D03C
            AE590DB66D06E533BBD6317342A8CAE2DD66753E452931E67741E588F98B85D4
            FED300FE0446578447C9ECBF44E5CE8C0EA73C79395F6E905A4DCA53DC3D161E
            5E834D8FD1DC8D1F7CB11FF6A3CAF6855753FA0ACC8AFF006D2B4FE46335C230
            24F641A252654E4753DFEA55E6E935A4DFD77F60F4582D5A217703DD9BA62BDC
            F2FF00FF0008E87345EF440CA7D457FB2F9FCC467B8460C9EC5745DFD1120EA7
            FA82AF374AED11B47728F8BD22BE51CA9ACABF66611F998EB3A4F7D0E74849F7
            3E8FDF121E118AEF61DA38729251FE66FF00E8AE0D2EAF1B1BDC7D54753A5B7C
            A79D14FC1D47EF8EB5699DEC9FFF00813A7DCB49FCE2469198E37631DDEC26C0
            394F2F7B3FF4558D30ADFD8DEE3EAA379D39BD47FF0037E60FBB1FBE38FEE797
            A7FF0047A6BEC1FBE2496E8863CE28FF00E84587FF00E44BDECFFD57BFDB1ACF
            D8DF1F551AFF00B9F5E9FF00D1D9BFE88FDF1F434F2F43FF00CDE9AFB07EF892
            3BBE30DD8F3FFA11627FF912FF00B7FF0054FED8567EC6F8FAA8DFFDCE6F5FFE
            8FCCFDDFBE3ED3A697B2B9509D1EF5247E71237744377CE2A1EC22C2DB512F7B
            3FF54FED8567EC6F8FAA8EE9D2DBE55CA8A7E2EA07E71F634A2FA57FFC1D23DE
            FA3F7C4860311CC5E6FB0BD1E6E72CA7FCCDFF00D15074BEBBF6B7B8FAAC0F46
            D1EBA9DA8CB8AB4A34C4A7680BCAED92A3B8398001E6797C63285FD7ADBDA596
            1D5AF5B81C0C52E8324A987129C02A091DD6D3FACA38481E2445CE4E235EBE94
            ED6C7E5A4A85A19469908138055EB3BA7BC509244BB47C8A82D6478A511BB68D
            687597A1304BF87EB12FBAF2E209C321801867DEB14D554E91554714D75C3761
            70DA5410D56D49AFEAF6A056B512E57333B589953DD98512965BE48693FAA948
            091EECC7AB47F4D2A3AAD7CC8DAD2697132C55DB4F3E91C1897491BCAF79E007
            991164C6C13646D245D936231569D600AD5CFB932E02305A60FE89B3F03BC7CD
            58E91AE69C6921D1EB31D2C58CD21D560FE23B7B33EBB86D5D1628DAC686B706
            81E01670B26D7A2DB7479694939244AD1E8CCA1961948E07746129F33D493CCF
            3E716E5D370BD589C70257F3655C483C0E3901E422AF7C579B9709B6696E7CD4
            B707D60FB4E758C6B745CB4AB4283397156A612CCA49365C59278A8F448F124E
            001E263E79651BF5DB4A2F73AFBCED2E90EDE37643B4ED5254105FFDEA4DB970
            1F55656B96AB4B6995B0A54A3A8556EA014DC83446777C5D50F04FDE703C6309
            EC93B3856B69BD4E522AEF4DA2DCA638272BD50C92B5EF12432951E6E3841E3D
            06F1F006C759BE3690D5B94A452658CC552BB34994909619ECE599CF0CF82529
            CA94AF2263705A6562E9CEC95A20DD2E72AB2B234AA1CBAA76B1537F0DFACCC9
            48ED5D3D495101294F1380948C98FA63427459962D20E5073DD8BCF1D8D1C079
            AD6B496DA30379287A6EC070E3D7B9576FFBE34FB673D2A7AE0A9A65E9741B7A
            5112F2726CE105C504EEB52ED27AA958C7DA4F22634A9AD3ABF74EB96A1D4F50
            AEC747AC4F2F75897413D9CA4BA7F46CA3C923AF52493CE321ED73B53577692B
            D8AA5C392568D1DC5228F204F1574330EF8B8AE3FB29C278F1270330C3F34F37
            2D2CCADD79D50436DA1254A5A89C0000E2493D2369ABA912603A2161D8764FB8
            B3969BF31DE1C3AF7AAFD8163D6B51AEC90B4A82C15CC4E3802D78EEB2D0F6DC
            51E81238FDDCCC6D1349F4DE9169D0A9B6951258374DA5B402D58E2EACF15294
            7AA94AC93EF8C4DB30682FF733B7D13752970E5CF5A4A55344E0FAB37CC323DD
            CD47A9F202253C8494B5164373780084EFB8B3D4F531F3CE90DADFDB4B57918C
            FF0072A7389D8F78DBD43670BCED52F5951EED1EAB7A4E5D17054C52E4086B01
            D706E363C3CFE1161649393CCC7BAB1525D5275730721B1DD6D27A263C31CA74
            9AD9FC5AB098FF002DB837D7B7CAE591414BEED163D239A4532BD3E6565BB16C
            FCE3DDD1E2075315175D432DA9D75412940C93140A7B6BAC54D73CF24969B3DD
            1F80FCE22A8A26DE6693A2DF13B029489A317BB20BC771DC54DD34B16A576D5C
            8DC9260BEA4E7056B3C10D8F32A207C635A1745C954BC2E1A85CF5A7BB59DA94
            C2E61D23902A3EC8F203801E02242ED9DAB49AFD7D9D34A24EEFC8D1961DA816
            D594B9358E082473DC0788E8A27A888CE12A5A821292A2A38000E24C7D2DECC3
            475D66D01B4EA47C69F1E219FA476E7D576E5833C86475E567AD8AB429FD73D6
            EA5C84ECB6F5BF40526AB585A87754D215DC6BCCAD7BA9C7D5DF3D311B9DA8CE
            3549A73931BA025A461091C067900223EEC2BA00DE8768D49CC55A5CA2E5BA02
            2A7542A1853208F996079210413FACA5794657BD6A85F994D35A5FCDB3DE73CD
            5FD823AED44C2CCA3321E91CBAF67766B9BDA5506D6AFD46F41B87A9ED544966
            662AD514B592A7261CCA8FDE4C64F9665B97610C343096D21207908B56C7A610
            1CA9BA9F6BB8D7BBA9FCA2EE03116347E90C3099DFD27F97D7351F69CE1F208D
            B937CD730842360518B509E975FEF83A07F9B4D7FB7762B3E877FF00CAFDF3FE
            6EB7FEF288A37A5D7FBE0E81FE6D35FEDDD8ACFA1DFF00F2BF7CFF009BADFF00
            BCA228FD4AE7E85B62883FE967B06955ED9F29F7CB92ADFCA76C56594B2FEE8D
            F0C4C02871BCFD52A0DAB1E281138220AFA5A35428342D0FA76987AF34BAD5CD
            54666532C9502B44ACB92A5BAA1D125650919E6738E47151C950DCD6B9B647BD
            EA9A7BB4969F5C74B985B4AF96E5E4A6024E0392F30AEC5D41F1050B57C707A4
            7E808728D06EC5DA6F57D50DA5EC5A1532556EB123546AAD50700EEB32B2CA0E
            AD4A3D33BA103F59691D62436D73B6F6D2FA67B46DF162D99A86A90A2D22790C
            C9CB7A930BECD0586D446F29049E2A3CCC52D372B8E179C16DB3308D7FE9F5AB
            E924D47D3DA1EA2507687B6112D5FA7B55196967E45297129713BC12A218201F
            BA30F5DFB71EDCFB2F6A222CDD6E90A2567B3097FB09992421B9C96271DA3130
            C6EF811920EE9E0A4F48F75951AB7E4B6C508C51B366D1567ED31A72CDFD69B2
            F4A2D0E994A853DF5053B27329009412382810A042B0320F21C44470DB77D224
            C68854E674B3481A92A9DE4CA40A8CFCC27B495A5950CEE0482038F60838CEEA
            73DE04E523DBD7971BEE53949039C39C6BA340342F6CBDA36DB93D55D58DA72F
            1B32995747AC5369F4DCB730FB0AF65D294A908690A1829CA544A483800831D5
            ADD54DB5F619449DF925ABEAD51B04CCA25E6515C93CBB2C547BA878851580AE
            41C4AF9E3206403E5EBDD55B1D84610D96F6AFB076A3B45DACDB295D3AB54EDC
            455A8D30E053B2AA5725248C768D9E385803960807845EDACBACB626845893BA
            85A8353F54A74A61086D0379E99795ECB4D27E92CFD80024E00262ABD5375D82
            BE211AB746DDBB5F6D51A86ED87B30DA7276FC8E0AFB453487DF6581C3B69998
            77E6DB1E0129072700ACC65E94D9EFD250584CEBFB57D11A992378CB29952D20
            F8643188F2FBF2556AEF5AC9D6DE3AF97E1FFF00ABEA9FEFAE47E826CDFF00F6
            4287FF0046CB7FB24C7E782FE95AEC8EA8DC72574CF373B5962BF38D54665B18
            43D34998587569181C14B0A2380E71BE4D44B8EB167ECD55ABAADE9BF55A9D26
            D154E4A3DBA15D9BA895DE4AB0781C11D6296AA9FB1653846A3764EDB87698D4
            9DA2EC5B1AF1D4454FD1AB152EC2725BD45847688EC967194A011C40E4636E51
            5037AA08B9238CC44AF491EB7EA5E846915B773697DC268F519FB91B907DE0C3
            6EEFB0659F594E16081DE424E7CA2E8D7FB336BCBC2AD42A8ECFBAA744B66949
            A5A1350627D80B5BD34544EF8F9B570DD291CC7285E97291B9846A07686DA776
            E7D9C3508E9C5DFACD233D50122CCFF6B2320C29ADC737B032A681CF74F48CBF
            A18EFA4675EF4DA9BA9D6B6BE5BB274EAA29E434CCE49B61D496DC520E425923
            9A4F586B2F756E5B208E3318A2A7A95FF83FE82CBDE9B405D32D3151A253DB4D
            56725D3FF3E9C3C02194606F296AC00303A9380091AF197DAEF6BDDB4757869C
            E86D4FF811487F7DD09931DF949349014FCD4CE0AB3C40C20246549481939226
            E5E06DEB6CB911CC42B7B62CDA6E8141153B476DEBCE66E8650561BA8B6B5483
            EBC7B1BAA756503A6F10AF74637D0FF48C5F9A7DA9137A1DB5FD2D9959FA7CEF
            C9CAAF4BB41A54B399C033281DD5B6AC821D401C082411C42FDEBDD5BF25B1C8
            4795CA9D3DAA6AAAEE4EB09924326655305C01B0D04EF15EF72DDC71CF2C46B2
            2F8DBCF681DA4F59A5B45F64D12F43909C7DC6256A4EB693353486C294E4CAD6
            E02965A084950484EF6073248481372F00256D032239883B29B20EDB6E4BA6A1
            3DB70D459A9A93BCA61B9171C612AF0DE2B4E47F33E1125367DB3B57AC6B1554
            3D6AD4262F3AFA675D7115365A28065C84EE208294F1042BA75E700508593A10
            847ABC48D48FA49ADC96BC76E0B3ED39D7DC665EB54AA353DD71BC6F210ECE3E
            82A19E1901598DB746AA36F6FF00CE17A6BFE4ADEFFF0030763C72A999A873AF
            7A25766CFBA9B55D35BB51BEEC92F7E526D29296E765544F66FA33C8280E23A1
            047489ABE8C6DB155439D97D9CF52AB38A7CDB87F82F3932AE0C3CA3932655D1
            2A24946792894F548896FB6EECA14EDA674CD68A4CBCBB37A5050B7E8736BC27
            B43CD52AB57D45E3867825583E31A3F9E91AD5AB5C7A9F3F2F334DAB52A64B6E
            B6B050ECBBEDAB047885050FBA28E89558B9E17E9401C8C888DBE91AFEF33D45
            FF00254DFF00F32958B7FD1FDB5D33B44581FC14BBEA0C0BF2D8610DCF209095
            542581DD44D253D4F24B98E4A20F00B022E0F48D7F799EA2FF0092A6FF00F994
            AC577DE15005C6E58E3D11DFDEC756FF003C277FDD65226D4425F4477F7B1D5B
            FCF09DFF0075948989765C94AB36D7ABDDD5C980C53A8922FD466DD3F41965B2
            B59FE8A4C0648ECD55722398D22EAAED51B645EA856BC31755D16D59350AC3D4
            FA39A74C96249A71B1BC18DD4905C2138CA9408510A19C8206C0BD1DBB555C1B
            46E9E552917F4D3331765A4EB4D4D4CA101B3392CE85764EA92386FE50B4A88E
            0700F331E075E85B70BD4B88E331887691B63682BA2DBA54A6CF17CD32D8ABB5
            3C5C9E989F682D0ECB766A1B83285F1DF293C8728805B4D6B26DF5B2D4C50A5A
            F7D6FA554155F43CB9734F91694101A29077B7DA1F58728F49B97805EB6B70CC
            6AFB669BEBD20FB505AD54BB2CAD75A2C84AD26A1F273A8A8493495A9CECD2E6
            46EB24630B11276F5AD6D13A27B19DEB736A1DFB2353D42A332F4D4B55A4584F
            6686CBAD86C6E9424120150E29EB0BEF5E96DD8294B08D53EC4DB68ED1DAB3B4
            95AD61DF97FAAA544A889B3312DEA6C37BFB92CE2D3DE4A01185241E71B58803
            7AF08B92111036FAD74D4FD19AC693CAE9D5C6696DDC95E5C9D492186DCED9A0
            A6004F7C1C705AB9639C5FFB71EA6DEBA45B37576FBB06B069B5B937E4D0CCC8
            692E6E85BC94ABBAA047104F485E972CFF009846A1F671DA5B6E5DA5B5097A75
            696B648D367914F7AA25E9FA7B3D9EE36A424A7B8D139F9C1D3A4669D5492F4A
            1E8DDB3397CB7A9D41BB29F4A695333AD48C932B75B693C54BEC96D24A801927
            74E700F08F3597BAB760B62108D6FECA9E94BAA5DF76D374F35FE934C955D5A6
            1B9492B829E92C34979677509996892002A2076892903AA7192363F9E198F41B
            D784119A7286418D6BEDCDB48ED0D73EB3D5F41B6739AAB4B3166D21554AF394
            5504CD39BADA5D7545C077821B42D03750725448E2700591B01EDD7A98356691
            A4BAC178CDDC143BA1D1232339515F6931273AAFD08ED0F79485AB08C289C152
            4F0C18F3597BAA6EBD6D822076D59E8CE98D75D569BD53B2750A5284FD6D4D2A
            AD293F28B752169484175A520E492948EE100647B42278C6ACB6E7DB2B68AD20
            DA36BB62E9FDFCAA65164E5A4DC665849B2E6EA96CA54A3BCA493C493D60EBB6
            A36FBF05B08D9F746289B3FE9350B4AA8338ECEB3486DC2ECDBA9DD5CCBEE38A
            71C70A727772A59C0C9C00064E2322C61AD92B50AE2D42D9A6CCD44BF6B099BA
            AD469CF4CCFCE2D296C28A5E753BC40012004A47D9109F53B6FDD73D7AD6596D
            14D937D5E91273936A9196AA3CD2553338539DF7CA9794B2C8092A0374AB1C49
            E3BA3DBEE5E5C495B3CC8F18E620E496C83B6ECC4B26A354DB86A12D5350DE53
            0CC8B8E3095786F15A73FD0891BB3AD91AD3615A33B46D70D4A62F6ABAA794EC
            AD41A68B7BB2C509010A0529E3BC147AF3E700508B965684211EAF1210841121
            0841121084112108411210841121084112108411210841121084112108411210
            8411210841121084112108411210841121084112108411210841121084112108
            4112108411210841121084112108411210841121084112108411210841121084
            112108411210841121084112108411210841121084117C3AE21A6D4EB8A09420
            152893C001CCC689F692D4B9AD5CD70BBEF879D2A626AA2E31223A225193D9B2
            3FA08493E649EB1B9FD78B91567E8B5F173A1612BA6D0279F6C9FAE1956EFDF8
            8D0B294A5A8A947249C93E26232D07E4C5B9689C0099273C07CCFC95F9A1760F
            F747D50A2DB8F24993EDBD6A74FF00886BBCA1FCEC04FBD51B45A576546A34F5
            70369426499ECE5C01809511818FB40F8C429D842DC0F556E8BADD6B3EACCB12
            2CA8F8ACA96BC7B8211F6C4D0BE89A759521248E0669E4ADCF3182AFC777EC8F
            9C34DAB5D686923D84F32923BC0FE37006FF0011FE95BA386B6A45FBC81D9995
            8D96E296A53AE2F2544A9449EBD4C430DA3357557DD78DB7457FFE43A4B84052
            4F09A78702BFD91C427E27AF0CA7B4DEAF0B7296BB0ADF9922A7516FF8E38856
            0CBCBA87B39E8A58FB067C444496D41B710E140584A8129572560F231B2FB3ED
            19D502D6AB189E803FF97A77EE5255D51FF699DBE8B631B1158361ECDDA4D35B
            4EEB54DCBD266EBAC1451C4C8CBC892E63B16F9A9C7880460677027905188D3B
            56ED7F786D255B122C07A8F66C8385521490A1BCEABA3D3047B6BC63032529E9
            C492715EA4EACDF9AB35497A95ED5C7671322CA656425523725A49848012DB2D
            8EEA12001CB89C71262D269B71E750CB2DA9C71C504A109192A279003AC75F92
            7E6726DC1A16AD4D6606CE6B2A0EB4872DCD1B87AAF900921290493C001133B6
            53D9C9CA1896D4ABDE4162A6E8DEA5C83A9E32E93C9D58E7BE7E88E80E79E31D
            3B37ECACAA43B2D7D6A5C8054F029769F4A58CF6279871D1D57E09E9D78F0136
            6DDB77D4C09E9D47CF9F611F53FB6388696E95CBA412BAC2B0DDCCCA5906576D
            6B4EDE276E430BCA949A6652B35DF9EC0BBEDCA18A6B3EB0F8FE30E0E23EA0F0
            8A65D75A0F2CD365560A127E7543A9FAB150B8EBA29ED1939658330B1C483EC0
            F1F7C596492492724C736D23B520B2E9858B67E43A47E5D676F72C4A1A77D449
            EF53767DF92E2108A7D66A62418DD6CFCF38309F2F38E7F144E99E18CCCA9C6B
            4BDDAA1782B736E4E4C229529C4EF77C83D7C3E11676B7EA748E8C69D3F3EC29
            0BAACD832D4E689F6DE50E2E1FD540EF1F701D62F093F51B7E97337156E65B96
            658654FBAF3AAC25A69232A513D38718D7AEBBEACCEEAE5F0FD63B47134A93CC
            BD325D5C021907DA23EB28F13F01D0474BD08D171A4568B6270FEED0905E7F71
            D8DEDDBC2FE0AAA99030726DD9E6B1F4DCD4C4F4D3D3B38F29E7E61C53AEB8A3
            92B5A8E493E6498947E8FBD9E0EB16AB22F0B869A5EB5ACE71B9B7FB44FCD4CC
            E672CB1FAD8237D43961201F686637D9D68D76FDBA29966DB124A9BAA55E6512
            B2AD27AAD471927A01CC9E8018DE36CFDA3344D05D2DA3E9ED214875C946FB59
            F9A4A777D6A6D40175DF1C13C003C92123A47D61454E1EE06EE685A7E905A5EE
            74FC930F3DFE036957BD66A2DD229EE4C123780DD6D3E2AE918EE525DFAACFA1
            84A8A9C7D7DE51F3E64C546E9AC7CA73DD9347E625CEEA7F595D4C566CAA4F62
            C9A9BC9EFBBDD6F3D13E3F1889AA79B66BC40CE8373F99F905ABC2059F4A6477
            48FD8F557249CB37272EDCAB43086D21223BE108DC1AD0D01A320A08924DE521
            0847ABC5A84F4BAFF7C1D03FCDA6BFDBBB18CB614D42D78D3BBE6E3A8682697B
            57BD526A948667655CDEC30C76A921CE0A4FD2007C6326FA5D7FBE0E81FE6D35
            FEDDD8ACFA1DFF00F2BF7CFF009BADFF00BCA22DED574741655B8F689F4A055A
            45E93A16CD3254475D494A6691225F71AFD64871E28CFED248F288ECCEC1FB71
            6D077C3973EABC92A9D333CA0A9AACDC75268EEA73ECA1964AD63033BA8084A4
            72C88DCB422AD5BD501D764B00EC9BB1F587B2C5B930CD2261758B96AA13F2A5
            65F404A9C03934D247E8DA078E32493C493C00D4DEDEDFDF7BA97FF4A35FEECD
            46F8A343BB7B7F7DEEA5FF00D28D7FBB351E3B05EB0DE56E2364AFEF66D32FF3
            6647FD98884BE9913462EE998416BE55C5477C7D3F57F99DDCF96F6F465AB935
            2358F47FD1F9A7DA93A3ADC8393545A0D3975344DCA198DD935B6105C4272305
            0A2924F11BB93D2209E8CDC745DAF769BA5CAED6177D767935D6CC8D3DF94986
            E5DA6A601CB32E53BA436CABBE9C23077D49249C930276234637ACEDE8D4B9EB
            7A45A03AF7AC9392AB5D2295272CFD3DB7321B989D9662654A40F79765D248F1
            1E110E74828350D6EDA0ED6A1DC530ECF4CDDB72CBFCA2F2F8A9C0EBC14F28FF
            00377CFBA3703B4CE93DAFA7DB10EA0E9F699DBEC52E954CB79E7DA969707D96
            D4975D5A89C9528A50A254724C6AAF615999694DADF4C9D9B29085560B6378F0
            DF5B2E251FD652604641540DE095BE39394979094664A5194B4C4BB6969A6D23
            0942123000F2000116BEADD8B47D4DD32B9EC1AECB25F93AE52E62516149CEEA
            9483B8B4F8292ADD524F429062ED1CA3AE654844BBAB5E375282559F0C456AD2
            D03ECC7AB35ED9EB682A05CD2F3AECBB12D5214CACB215843F28B5F66F216391
            03DA19E4A4A4F3119C3D2A5ABB54BD35F1BD396A75CF916CD926928970AEE19B
            7D01C71D23AAB714DA41E8070E67312AF7509BBF6E05C98DE0F55E68B413C739
            7958C7DD197F6EEA554E93B52DE4DD5828BD30241FDE57D30649819FB411F08B
            5B15EBB1BD6CABD18FA4948D3FD9A6957726511F2CDECF3B549C9829EFF62145
            B61B07EA84277B1F59C544B98C2DB17BB2EF6CADA62A95502D8B7A593C3C4020
            8FB418CD317064AD1CD7E77B5B3FF2F97E7F9DF54FF7D723779AD5FDE9175FF9
            8EF7FBA4690F5B8635FAFD1FFF0058557FDF5C8DDE6B57F7A45D7FE63BDFEE91
            4B556ED8B4F7B0A7F7DC6997FD307FD8B91BE98D0B6C2BFDF71A65FF004C1FF6
            2E46FA63D6E4BC7E6A077A60BFF20967FF009E0D7FB9CD44E6A47FE2A93FFD5D
            BFF544419F4C111FDC16CF19E3FC2F68FF00F839989CD48FFC5527FF00ABB7FE
            A88F76AF0E4169C7D2B9FDF56BFF003729FF008BB13DFD1A9FDE83687F979FFF
            007A722047A573FBEAD7FE6E53FF0017627BFA353FBD06D0FF002F3FFEF4E452
            DCCAF5DD10A267A5F355E7AA17FDABA372530A4D3E934E15A9D4255C1C997D6B
            436143F51B6C91FE5632E7A21B4F64A95A3D72EA3B92C9F5EAFD60C821D29EF7
            ABCB213800F815B8BF8888B3E954A5CE486D5F3539348525AA95029D332E48E0
            A6C05B471FCF6971393D165312EF6C934B699237D8ACD49B7707E99777867F9A
            A4C07497A706A9771AA8F4C069DD3E93A81666A548CA2197EBD20F53E7968481
            DB392EA05B52BC55B8E6EE79E1091D236AF1AE4F4C94C302D4D3596C8ED8D427
            DCC678EEF66D0FC62A764A9666BEF636D49BCB5B3614D50D28969998A85C76A5
            1A76954E1BDBCF3B2D312AE997681E64E52EB69F2091C846BFB40359AE2D9DB5
            728DA9D44916E626690E38CCD494C0290FB0E24B6EB47AA55BA4E0F450070718
            3373D0D0C4E9ACEAACCA77BD504B521B5F8170AE68A7EE0BFB632F6D65E8D1B3
            F58E767EFF00D279E97B5EEE9A5AA626659D49F93EA0E1E2A2A09E2CB84F1DE4
            8209E69E398A7122F555E0120ACF5B3DED5FA3DB47D15A9CB1EE1435570D85CD
            D0E7086E76555D414670B4F5DF4150C781C819963F3CB7FE99EB3ECCB7F4BC95
            D54DAADA95F925FACD3E7A5DD280E049E0EB0FA0E1433D41C8E471CA3669E8F0
            DB7EBDAEEECD6936A9A90FDD94D943372554424205465D380B0E206007539072
            382813C011C7D0ED85785B76214E68421152A123551B7B7FE70BD35FF256F7FF
            00983B1B578D546DEDFF009C2F4D7FC95BDFFE60EC78E553335B561CA35C7E93
            9D8EFE599498DA334D68B99F9540FE14494B278BEC8E02742473524612BC7348
            0AC70518D8E0E51D7332D2F3B2EECA4DB28799790A6DC6D690A4AD2460820F30
            4748117AF01B8AFCE96936A95D9A31A8148D47B2E73B0A9D21F0EA52ACF66FB7
            C96D3807342D390479F0E388DACED35AE16AED09E8E5BC3522D47025138C535B
            9D942B0A724A6935195ED185F9824107AA483D6214FA4036437B675BFCDD9685
            3DE3615CCFA9524B00A934F9A20A9728A5741C14A6F3CD208E3BA4C47DB57552
            ECB42C8BC34EE99384D0AF6969662A52AB24A37E5E61B7DA7523A2C16CA73F55
            6A1E1140371B95D3CEB885B57F4477F7B1D5BFCF09DFF75948BBBD25FA866C5D
            95EBB4E61FECE6AEB9997A1B401C152564ADD03DEDB6B07C898B47D11DFDEC75
            6FF3C277FDD65231C7A44AFDB3AE7DA7B48347EFAAF4BD36CFA03EDD6EE379F2
            AECB71D74650B00139EC58291C3F968AB62A2EE72C89A8FB37A0FA34E5F4D9A9
            109ABDBB6F3172349DDEF09D41334F8C7D65256F23F9F10ABD199A96BD3FDA8E
            934A7E64B7217849BF4498495774B8AC3AC9C72CF68D2520F82D5E31B2EA86DB
            FB1DD4E9B334A9BD6DA02E5E6D85CBBA8DC7F050A49491FA3F031A50F9693A6F
            AB0AAFD9155667116D57D5354A9C6721B984313054D383383BAA0949C1E863C3
            82A9B790415FA328D627A64BFF001B69A7FEAF50FF0059A8D90D937652EFCB3E
            897AD117BD215DA7B1509724F1ECDD6C2C03E601C1F311ADEF4C97FE37D34FFD
            5EA1FEB351EBB25433A4B217A1E7FF002297AFF9D3FF00E88CC480DBBBFBD1F5
            33FE881FED9B88FF00E879FF00C8A5EBFE74FF00FA23312036EEFEF47D4CFF00
            A207FB66E0325E9E92D597A37FFBF06C8FD99FFF007376378F1A38F46FFF007E
            0D91FB33FF00EE6EC6F1E3C6648FCD403F4A5FFF00B41A15FE7439FEBCB4653F
            496FF79FDCDFFAD53FFDE1118AFD29647F087428678FF09DC3FD7968CA9E92DF
            EF3FB9BFF5AA7FFBC223DDE9B9417F44D7F7D2CC7F9AD3FF00ED65E37153BEA8
            9937CCF96FD5836AEDBB5C6E6E63BDBD9E18C67398D3A7A26FFBE9267FCD69FF
            00F6B2F1726DEDB50ED5367EA15D7A0D5CB8A4E976ECCE5728ED324FB0727E98
            F025B0A7492AF672858491DE4A8728F01B82F5C2F7285AF539156D40729566CB
            B93089CAC2A5E94D3292A5B8953DBACA523992414811FA246EA02D6B25153B89
            FC7C934B0F4F384E7F44D65C567F9A62117A35F67AD9D2A9A7B43D78A153E6AA
            B794AADC939C5549F4BA9A6CF200DFEC5B4A404E52A4A92A20A825638F58CD3E
            907D4D6B4C3656BB665A99ECEA17021BB7E4067054E4C1C398F30CA5E57F3603
            017AF1C6F372C2DE8CAA1CCDFF005ED5FDA5AE3970E4FDE75E724E596B19DC67
            7D4FBC94E7E892E329C7832235D5AD16B4E6846D1B7250698954BAED5B8D5314
            FC70296D2E875820FEC94718D946C6DB49ECA7A25B39D9F63D6B5968529594CA
            99EAAB250F6F3736FA8B8B42B08C65014941C7D48863E91EBAF4835175C25352
            3482F5A757E5EB74965BAA7AA0582D4DB04B60AB7923DA6BB203CD0A8F0E4AA6
            DFACB725A7577495FD60DBB7BD39C4AE5ABD4B96A8B653CB0EB695E3E19C469A
            3D267FDF7773FF00EA74FF00F774C4EEF456EA62EF4D9B53684ECC97672CBA93
            F4F4EF2B2A12CE9ED9AF802B5A4792408823E933FEFBBB9FFF0053A7FF00BBA6
            0E37854B45C6E5B09D9969756ADFA3B28947A0851A8CEDA353625423DA2EA973
            012079926351DA2BAAB71680EAD51751E932087A7EDF9A576D27319487504143
            AD2BAA494950CF431BA0D81867641D35FF00A35EFF00797A316ED69E8DBB2B5C
            27A7EFFD349D62D5BCE694A7E650A6FF00E4FA8BA789538948CB6E28F12E2739
            2495249398F48BC2020120ACCFB3AED75A3DB48D1D976CFAEA252BC1ADE9CA0C
            EA822725D4077B0393A8EA168C8C73C1C819B23F3CFA97A47ACDB335F12B2579
            522A56CD6259C1334DA8CB38A4A1D283C1D977D070AC1C72391C32046C8FD1DF
            B72DC7AD5517746B56665B99B9E56515354BAA84842AA0D360768DBA070ED523
            BDBC07792159E23883B6142DBB10A7AC2108AD50908420890842089084208908
            4208908420890842089084208908420890842089084208908420890842089084
            2089084208908420890842089084208908420890842089084208908420890842
            0890842089084208908420890842089084208908420890842089084208908420
            89084208908420890842089084208B086DB2A791B2BEA296012A34B00FEC979B
            0AFBB31A488DF1ED0D6C2AF3D0CBEED86DB2B767E8338DB491CFB40D2948FEB0
            11A1D2952494A86083823C222AD01CF056F5A26E06091BB41F97D14DFD8550C8
            D33ADB89C76AAAEAC2FC7744BB38FC5512A350E48CFD36932E838017BCA3E09D
            D884BB095D6862A172D98FBA01994335096493CCA32873EE523EC89AF569E4CE
            C853C85779B6D4858F318FEC8F9534C247D976CDA8C3D278639BD46EF2BFC16D
            843B958A41B09F25AD9DABE86FD175B2B2B71A28667DB979960E38147649470F
            8A0C620CC6CF3573422D2D5392956AEFA73C87A58154A4FCB2B75C42558C80AC
            61493C0EE9FBA31E5B3B16692D2E710FCE3155ADAD2A043330FE1B3EF4B6013F
            6C6EB60FB4EB36CFB2A1A4AF63C4D1B4375436FBEE17020DFB46F570B75B9E0E
            0A1969FE975EFA9B534536D2A23D323387665437186478ADC3C07BB893D0189B
            FA17B2DDB7A68E35549C426BB72AB044CA91F352C7C1A49E5FB478F86233BDB3
            A76C5324D9A7C8D3A569320CA4250C4BB496C01E012918117B485324A98D7672
            CD04FD651F695EF311569DB76EE980315C69A94E63F5B871E1C301D6B067AF8A
            9F06739DE0A9D43B6DAA762626B75C98E9E08F779F9C7DD7ABED52DB2C3242E6
            54380E611E67F74796B774B72E152F4E21C77929CFA29F77898B456B5BAB2E3A
            B2A5A8E5449C92634FB5ADFA4B129FF0EB22ED6DAE1B3B76BBC958A6A392ADFC
            BD4E5BBEF62E5D75C79C53AEACAD6A392A3CC98F884754D4D3326C979F56123E
            D27C04737E7CCFDE4A9E03605F13D3AD48B0A79D3CBD94F551F08A253251DAB4
            D9A84E64B6957007913D07B8475B6899B8277B477286107E091E03CE314ED35A
            F52DA5F43FE06DA8FB6AB8E7DADD250A1FC41923F487F5CFD11E7BDD06767B22
            C7A9AFA9659B442F99F99D8D1B49DC06DFE8AFBDC299B77EA3E0B1AED81AE9F2
            9CC39A516B4DA4CACB2C1ABCC36ACF68E0E4C023A24F1579803A1CC568FA5AD6
            EAD4EBAB52D6B254A528E49279931277619D961ED7BBEBF84D744A3A9B2ADC79
            2E4E2B1813D3230A44AA4F8710A5E3884E070DE047D65A33A3D0581431D9F4A3
            2CCED73B6B8FDE0305095956CA589D3CA701F772937E8DDD978DA341FEEEB7BD
            28A2B35A64A286CBE9C2A564CF37F07929DE879EE72F68C4CABB6B424653D4A5
            D787DF18E1CD29EA7E31529A7E4A874DDE0DA1A665D010D36801200030948039
            7846389B9A99A9CE2E61DEF3AEAB82474F002276D7AD14100A687A4EF2DFDAB9
            EC664B52A9D553643EC0EC5E9A1D297569F43183D9A7BEE2BC13192DB6D0DA12
            DA12129480001D0452EDCA322952090A1F3EEF79D3E7E1F08ABC6558D67FB941
            7BC739D89F9058368557BCCBCDE88C9210844C2C048421045A84F4BAFF007C1D
            03FCDA6BFDBBB159F43BFF00E57EF9FF00375BFF0079444B1DAB7605A36D4B7E
            C8DF551D489DB7DC91A7269E25D8A721F4AC256A56F6F15A71ED72C748F5EC91
            B0AD23652BB6B77553750E72E15D669E990532FD3D12E1B01C0BDE052B564F0C
            6229B8DEABD61AB7294D08422A542468776F6FEFBDD4BFFA51AFF766A37C5107
            B5CBD1816FEB6EAC5C7AA737AB951A53D70CCA665526DD29B752CE1B4A30145C
            04FB19E5D62970BD54D201C5678D9A2894DB9764AB0ADDACCAA26642A9684B49
            CD32B194B8D38C6E2D247810488D2A6BAE97DC5B3B6B7D76C571C7E5666DFA88
            7E99369252A5CB921C96790AF129293E4A04730637D3A5561B3A5FA6F6DE9DCB
            D4573EDDBB4E669C89A5B61B53C1B4EEEF1482719F0CC60ADAD7613B476A9B82
            8B74CDDDB356D552952AB9375F97934CC7AD3255BC84A815271BA4AF078FB460
            45EBD6BAE2AEAD95F59E91B53ECF5215DAE332D313B3128E516E494C0DC33011
            B8F029E89712ADE03C178E91A90D5BD2DBC7631DA4A44CD48CC2A52855862B34
            19D527B93D28DBA168295722A006EA8745031B46D93362B98D942B55A9BA36AD
            4FD7A955E61089AA5CC5350CB7DB364F66F2541C5614029693C388571E431977
            5B341F4CF681B49767EA5DBEDCFCB03DA4ACC20F673326EF471A707149F11C88
            E04110B890BC0403C15C1A7D7D5BBA976651EFBB4EA0D4ED2AB528DCDCBBADAC
            1185272527C149394A81E20820F1118FF6B1D6DA3E82E875CB7A4FBE81505CA3
            9254897246F4C4F3A9296801D4249DF57EAA4F9447CB5762BDA8767733923B2F
            6D194DF90275D2F1A25D74F2A65A5FD64AD08770A3D4A108CF0CE7022DAB9FD1
            F3B4BED0D744AD7B6A4DA1A97312925DD6242812EE3AD3483ED0690B432DB4A3
            C32BDC528E0673810BCA5C2FCD426D8AB422BDAFFAF743A7B724E3B44A34D375
            7AECDA87CDB52EDAC282093CD4E2C25013CCE49E49244D6F4A26C9D5BBDE4E57
            5F74FE9AECECFD1A50495764586CA9C76552496E61007125192143EAE0FD1399
            91A1FA07A6BB3DD9EDD99A6D441272E55DACD4D38ADF999C7BAB8EB878A8F80E
            000E0008C88A48502950041E04186AE172F4BB1BC2D767A3076B3B4CD8AD6CF9
            7F572569555A33CEAE82F4DBA1B44E4B38B2B2C8528E3B442D4AC0EA9231EC98
            D890585A429241046410622F6B47A39B673D61ABCC5CCDD1E72D3ADCDABB47E6
            E84E8650EB9F5D4C905BDEEA4A4272789C9E318F24BD1A776511A1256C6D87A9
            74A92470430CBAE25291EE43E91F7405E1786E38AD636B8FF7C05FFF00E78D57
            FDF5C8DEEDC76ABB7CE824F59D2F8EDAB56AAA45AC9C0DF7257753F79110B663
            D0FB439CA839569FD7DADCDCDBEF9987DE7E9085B8F3855BCA52945E24A89249
            278926361148A7A6954892A525D2E093966E5C2C8C1504242738F841A0AF5CE0
            6EB97E7BB476F49BD08D75B66F2ADD2E603B68579B72A12653BAF0436E6E3EDE
            15C97BBBE3071C79C6FF00ACABF2CFD45B764EECB2AE092AB52E79A4BCD4C4B3
            A14375433850E69578A4E083C0C45EDA93D1C5A73B415C1357EDBB5C76CFBAA7
            0033730D4B07E567560602DD6B79242C80015A4F1E6413116E4FD131B4C53279
            5294BD5CB3A5698E2B0B7599F9F6DC28F12D258DD27CB7FE31E0BC2F490E5903
            D2637AD3B59B50B4C7668B0AA4C552AAF563D62A0995703A259D77759692A29E
            00A50A796A1D060C6C818690C32865B184B690948F21CA22C6CA3E8FFD3FD9BA
            AC6F8AB569DBBAF3536A6DBA94C31D9352615EDF60D152B0A23815A89563206E
            82419571501B5504EC0B4CDE95CFEFAB5FF9B94FFC5D89EFE8D4FEF41B43FCBC
            FF00FBD39142DA87D1E344DA6B5415A9950D4E9EA0BA69EC53FD519A6A1F4E1A
            2A3BDBC5C49C9DFE58E919CF674D1495D9EF49E93A55255F7AB2CD296FAD338E
            B019539DA3AA738A4120637B1CFA4780637AA8905B728D3E943D9AEB1AB1A7D4
            ED52B2E94B9DAED948744DCBB29CBB314E590A5EE8FA45B502BC73DD2BC71E11
            8CBD113AD5489496B9F422B53CDCB4FBF33F2DD21B715BBDBF7528986D39E6B1
            BADAB1CC8DE3F44C6CB5684AD250B0083C08310FF5A7D1BFA7B7C5E0753B48EE
            99FD32BBD331EB8999A5B7BD2A6601CF681A0A416944F328501C49DD3939118D
            E1780DE2E2A60E7CA34E3E949D6DA4EA7EB8C958B6CCD09B90B1655522FBCD9C
            A1D9F75414F0491CC2006D19FAC16225A5C7A27E933AFD1DDB3DCDA3EC06A993
            0D961EAA4B4BBB2B515B64609CB72BDC563AA1693FAD1DBB3C7A30F4D74A6E09
            4BE7526E076FCB8251D132CA1E97EC64597F390B2D95294F281E20ACE33C7773
            037946DC31570FA35B41EAFA31A0C2AD74482E4ABB7ACC26ACFCBBA9C38C4B84
            6ECBA163A1DD257BA788ED30707204B4C9F08F2D4E9E8A952E6A965D5B489A61
            6C15B670A405248C8F0233C221FB7B086B2DBCC091D3FDB8F532932491844BCE
            95CEA5B1E091DBA00F8011EE4BCCF12ABBE92FA5E9F4EECB5704EDE289215292
            7585D05D70A43E99D2EA06EB5D4E50541407D1C93CB22107A286C8AE57768F7A
            F094967452EDCA3CC99C98DD3B81C780436DE796F1EF1C78249E9127E77D17D3
            97E5658ABEB96D3D7B5F5D81EEA1E6CB6427AA52A75E7B7079240896FA45A33A
            77A1968316469ADBED52E9AD28B8BC12B7661D3CDC75C3DE5ACF89E430060002
            3CBAF37AAB58017057BC2108A95091AA8DBDBFF385E9AFF92B7BFF00CC1D8DAB
            C45FD72D87291ADBAFB6EEBB4DEA0CE52A62DE4C82514E6E410EA1EF557D4F0C
            B85608DE2AC72E188F0AA9A6E2A4F8E51CC702398F552ACFD5AD2CB4F59F4FEB
            1A737A49F6F4CABB05A52938ED195FD075B2792D0AC281F11C723223429AFF00
            A2175ECF7A9D54D36BADB52D728AED24A7020A5B9D95513D9BC8F223811D1408
            E91FA1B8C15B56EC95656D556C53E915F9F728D56A43FDAC855E5E5D2EBAD215
            FA468A491BC850038678100C5245EAA6BAE5867D11F8FF00C18AAD9FFE97CF7F
            BACA4639D9F6C0B336BFDB235A755EFCB764AE3B3E80F0A3D2D89C6FB461D585
            96997120F3F9A975AFCBB54C4AAD9D365E46CE9A355BD24A05F535505D5E7272
            75BAAB926969C9671F61B6810D8590777B30A1C46731EFD95B667A26CB9604E5
            9148AFBD5B72A15272A5353EF4BA595B8B5252909DD0A5704A50073F185C84E7
            72E3FF0002ED953FFE43DA3FFB0263585E92DD08B5F4575B29AFD896E4AD12DD
            B8A90DCC312928DEE32DBED12DBA123A67B8A23C559EB1BA5F28C03B5CEC8B6D
            ED6341A052EAD724C50276DF9C76625E798954BEA2D3880971A292A4F0252DAB
            39E1B9E70211AEB8E2AC6F4616A5A2FDD97A9D447E64393D67CFBF4679055DE0
            D7075938F0DC73741F141F088F7E991FFC6DA69FFABD43FD66A252EC89B17B3B
            2654AE398A56A54EDC32772332E87A51F904B096DD654B287010B564E1C58C63
            AF947DED75B17D2B6B29BB766AA57E4DDBBFC1E6E61B406245331DB76A52493B
            CB4E31B9F7C31B90101D7AC33E879FFC8A5EBFE74FFF00A23312C3694B1A6B52
            B40EFDB1E9E82B9CAAD066DB9548FA4FA5056D0F8AD298B5364AD96A9FB29D9D
            58B3E9B77CC5C2DD62A7F2929F7E5132E5B3D921BDC094A9591DCCE7CE33A119
            8F46572F09C6F5F9FAD96F53A4B43B685B46FDB8D0EB52348A8966A3DC256D32
            E254D3A7779E52164E39F08DF8DBD74DB9765198B8AD9AE48D52993280EB3372
            8FA5D696923208524E39443CDA5FD189A77ACD71CFDF9A7F709B2ABF51597E71
            94CA07A4269E3ED385B0A49694A3C5452482493BA49311D697E89ADA5E4A6FE4
            F4EAFDA125495AB0E2E567E7CACA7C7B1EC52927CB7FE3148BDAAB37395F5B6C
            5E748D7BDADF47B4434F6A2CD65EA0D4DB98A93B26B0EB6C3AB750B5A0A93C32
            86992A578050EA0E2407A4BC6EEC857424749B901FFE211155D94361DD3CD978
            CCD7E5EA4FDC976CF33D84C5666994B7D9B6482A6D86F2AECC12064EF151C0C9
            C708C89B47E884A6D0DA4F53D2C9DAFBD4666A4EB0EAA71A603CA4766E058012
            480738C738F6E54DE2F0B57BE89AFEFA598FF35A7FFDACBC4A5F4AC6807F0EB4
            B24F59A832DBD57B2545B9E4A53DE7E9CEA8051F7B6BDD57ECA97E022F0D967D
            1ED45D9875357A934ED4C9EAF3AE531FA69957A9A8612038A6D457BC1C51C8EC
            F963AC4ABB868149BAA8350B6ABB2689BA755259D939A617C9C69C494A927DE0
            980185CBD2EC6F0B4D9E8D4DA1D3A37ADCDD997054BB0B66FB2DD39EED158698
            9ECE259D3D139528B64F2C2C6780C8949E9115B9AB1AEDA23B354A1ED5155A90
            AAD4191C7E656E76614A1E01B6E60E7A0CC5215E872B51334A9892D72ACB094B
            856C83476D4A6C6729EF074648E1C702243D8BB1F1A06D0525B445EBA9739765
            729B436A8D24CBD4F4B0860A25D2C17C282D477949ED891F59E518F00392F491
            7DE15CA9D8B76544A427FB845A2703193209CC463F4886C87A496A6CEF397EE9
            4E9AD1E8151B6E7E5A6671CA74B06D6ECA38AEC960E3980A710AF20098D83C5B
            FA8166D33512C7AFD89591991B829B334D7CEE8252879B282A00F51BD91E6045
            572A0120AD507A26B54FF827AED54D389D7F724EF4A5A83009E1EBB2D9711F6B
            45F1E67762C5F499FF007DDDCFFF00A9D3FF00DDD3132749FD1634BD24D47B77
            5268BADB547A72DE9F6E750CAA8EDA52E849EF36487780524919C758B8B68EF4
            6E50B688D57A96A9CF6AA4FD15EA8B2C3464D9A621E4A3B26C201DF2E02738CF
            28A2E375CABD617DEB26EC0BFDE85A6BFF0046BBFEF2F44818C79A31A432DA3D
            A3745D1E96ADBF51628D24EC9267D4D069C702D6B56F6E824248DFF13CA23CFF
            00E023AC1414AE5F4F36DED4BA2C995128969C2B9C6DBCF448EDD007C008AF10
            151B55D1E921A669FCEECA7754CDEC25913526197686E2B1DB267FB540406BA9
            DE0541407D02A279646BFF00D16D6057EE7DA8A9D7748CB3829768D3E726E7E6
            3077017985B0DB79FACA53B9C782147A44B3A97A30AADA815562A5AE1B535EF7
            C258394B6F325BDD1D424BAF3C100FEA8112C746B43B4D7412D26ECDD33B75AA
            6496F768FB8545C7E69DEAE3AE2BBCB57DC070000E11E5D79BD557802E0AFD84
            21152A1210841121084112108411210841121084112108411210841121084112
            1084112108411210841121084112108411210841121084112108411210841121
            0841121084112108411210841121084112108411210841121084112108411210
            8411210841121084112108411210841121084112108411210841121084117C3A
            DA1D6D4D3890A4AC14A92464107988D1C6D57A4135A27AE3725A0A42BE4E7665
            550A5384705C9BC4ADB19EA539283E6831BC988BDB776CC1FDDE74F5170DB129
            9BC2D76DC7A4529E73AC1197258F89380A4782811F48C6255C3CAB30CC29CB02
            D06D0D4DD21E6BB03F22B53FA777CD574E2F2A6DE148565D9178171B27BAF347
            82DB3E4A4E479703D2364F6C5D548D44B5E9F765AB504B8CCC23B46F078A17F4
            9B58E841E047946AE2665E624E61D939B61C65F616A6DD6DC494A90B07052A07
            8820F02232168CEB7DD3A395854C534FAE52A688F5DA73AAC21CC7D249FA0B1E
            3F020C71ED3FD0A769244DABA2B854462E17E4F6FED3F2BF0CC1CEF1D3A29350
            DEB68368DED26A6C516B404ABE83BA8ED3D923C3317B36EC984EFB6E321278E5
            2A1888E5616A869EEB252D3356ED4D1EB694053D26E9089A973D42939E23CC64
            79C5CA535AA4F06D466E5C72078903F18E394DA4557648F71AB86E91985CEBDA
            476DC6F1BB86D2AC4F64C354ED789DAA4E636762CB33D7252E47BBDB8797D12D
            F1FB4F28B5EA971CF54779B07B164F0DC49E27DE7AC5A4C5CB26AEECCB6B6543
            81E191FBE3D62B14C233EB681EFC8883B5F482D6B40189C35187636FC7ACEDF2
            5720B2594C6F2DBCEF5EC8453DDAF531B070F959F04A4C53266E2997CF6522C1
            413C01C655F646BB1504F29E8DC38E0A45B048ED8AB13F5296A7B7BCEAB2A3EC
            A07331426DA9EB826BB474EE3293CFA24780F131DD254198995FACD496A00F1D
            DCE54AF7F84621D73DA8ADDD369776D7B1D72F54B8305B529042A5E48F8AC8F6
            97FAA3E3E067AC8B26A2D0A814765B39494E6EFD2D1BC9C80E3FD156E7B29C73
            713BD5775E35DE85A2F41F92A92599AB8E6DA3EA9299DE0C83C3B6771C86790E
            0544780246BFAB359A9DC3559AADD6A71C9A9E9D74BAFBCE1CA96A31CD6AB757
            B8EA9315BAED41E9D9E9B5971E7DE5654B51FF008E43808BA747F482F5D6FBDA
            4EC7B1E9AB989A985054C3E527B193673853CEABE8A47DA4E00C931F4D687687
            D3E8BD36A339F33FA6FDA4EE1B9A3C733C22A79C006490DC02AC6CF5A09766D0
            FA852B655B6954BCAA70FD4EA2A6CA9B9296046F2CF2054792539193F12375BA
            6FA7969E91D8F4DB16D1924C9D2A90CEE23246F2CF3538B3C32A51C927C4C5B3
            B3E681D9FB3CD812F675B0DF6D30B21EA8D45C480ECECC638AD5E091C929E407
            9E49ACDD770FAD2954D925FCD24FCE2C1F6CF87BA37D9A68ECA80CB2748E43E5
            EAB9E5A15D25B750228B08DBF779F92F05C75B555E6F0D1225DA3840F13F5A2A
            767510AD42AD329EE8E0CA4F53F5BF7452ADEA239579B01408976CE5C57E4232
            334D219425B6D012948C048E40444D91472574E6BEA7B3AFD02B15D3B69A314B
            0F6FDF15F423984236E50690842089084208B8C663984208908420891C604730
            8224718CC73082242108224711CC208908E09C718E02D27A8822FA8E3021907A
            C73045C6008E6108224210822E311CC23E4A80383045CC73084112108F9DF4EF
            6EF5822FA84210448E302398411718C47308411211C29413CCC01C8C8822E638
            C08E6104484238528279C117308E010464473045C6008E63E77939C661BE9F18
            22FA8E3198E0A80C64F38E41C8CC1131884705412706390723220898EB1CC704
            81C4C7085A5C485A082923208EA208B9C758E611D533352D26CAE666DF6D969B
            1BCB71C504A523C493C041176C23CD2151A7D5181354D9E626D851C0718712B4
            1F882447A608B8C08E610822E300C311CC2089084208B8C086311CC20891C601
            8E61045C60473084112108411210841121084112108411210841121084112108
            4112108411210841121084112108411210841121084112108411210841121084
            1121084112108411210841121084112108411210841121084112108411210841
            1210841121084112108411210841121084112108411210841121084112108411
            210841121084117CAC6524663CB2F361D75C9477097DAE63EB27A287918F6453
            2B14D726D09989273B29C678B6BF1F149F2316662F60D760BEED9BFEAAB606B8
            EABB050EB6D0D83A5B555C9CD50D24976A56EE502ECFD3B210CD5303DA493C10
            F799E0AEB83C6357D5BA2562DAAB4D506E1A5CCD3AA324EA9998959968B6E34B
            1C0A5493C418DFF52AE1666DC3253A8F569C41DD5215C013E518DF5F3656D26D
            A1698B6EEDA32656B286F7656B725844DB0472C9E4E27A6EAC118E58382304C5
            156379580FDFC8AD9ECDB765B3EEA7AB17B761DA3D42D23D26AD54A0D418AB51
            6A331233B2CADF65F9770B6E20F8850E3123F4DB6D9B9A8DD9D3B516949AD4AA
            404FAECB61A9A4F9A93EC2FF00AA7CCC71AEFB026B668EB8F5568B4D55E36EA7
            244F52DB2A7994FF008D63DB4F0FA49DE4F891CA2343AD3AC3AA65F6D4DB8825
            2A42C10A49F020F28D56DCD19B3ADC672569421DB8E4E1D4E18F8ADD696B22A9
            6EBC0E042D8CDB7B416885F49425BBAE464E65607CCD48FAAB80F86F2F0927DC
            A317CB34CB7E75B4CC49CF21C6D7C52B69F4A924791E31AAB8EE62726E57265A
            69E673FE0DC29FC239955FB1F835AFA0AC7B06E700EF22D59EDAA7B76ADA6BF4
            FB729CD2A667A7DA65A47152DE7D28481E64E0463EBAB693D13B0D0E36CDC32F
            549A40FD052809824F81701DCFEB46BCDF9B9B9A20CCCD3CF11D5C5957E31D31
            551FB20A7D6BED0AB7C83701AA3CDC8EAA7B8625677D56DAE2FCBF12FD26DA06
            DCA3B80A0A587099A75079EFB831BB91D138F0C98C10724924E49EB1E9A7536A
            3589D6A9B4990989D9B7D410D312ED971C5ABC0253C4C4CED9D7D1AF7CDF2A95
            B9B5A1E7ED5A22941C4D31047CA1328E7DEE61807977B2BFD51C0C754B16C0A3
            B221F76B3620C6F0DBC49CC9EB2A36B2BE1A36EBD43AEF33D41476D06D9EB513
            685BA85B964D38A6598295542A6FA4896926C9E6B57551C1C247138F0048DC26
            CFFB3C585B3B59C8B6AD093DF9B7C25752A9BC07AC4EBA0637947A2471DD40E0
            33E24937759161593A5B6C4BDAF655064E8B48934F759606067AA94A39529470
            32A5124F5314EB86EC54CEF495356A4B4782DDE455E43C044ECB3416547CA4A6
            F76C1E9EAB46ADB46A2DB93928C6AC63EEF3E8BBAE8B9B3BD4DA739E4EBA93F7
            0FDF16ED2E9933559A4CB4B8F35A8F248F18E29D4E99A9CCA65A591927DA51E4
            91E26322D22932D49950C32905478AD647151881A6A79EDDA8E5E7C183EEE1F3
            2A99A58ECD8B938BA47EEF2BB69F4E97A6CAA25659384A799EA4F5263D50846E
            8C6363686345C02D7DCE2E379CD2108454BC4842104484210448421044842104
            484210448421044842104484210448D67E846C91A71B4B6A7EBC573506B57331
            3144D46AAC94AA69B51EC101B54C3AAE20A559398D9798D64E846D7167ECE7AA
            1AF543B92C5BCEBCED5F51EAB36D3942A7A261B6D2998753BAB2A71385678E30
            78452E55372372B9359B4AEFEF47DC9D2359F467566E9ACD96D5525E4EE0B62B
            F37EB2CA9A75580B6F01291CB77213BC0949DE232226F0D64D3262669D4CAA5E
            D46A7546A54815C664E6E710D3BEA5B9BEA788511842464951E030620F6AE6A7
            EA87A4099A4689E99E8DDCF6C59CED5189EB82E1B819F574A186893BA9032339
            3909054A2A09E0064C766D23A3340D4DDBB749748AACECCA280BB4BB29D65879
            4D2A6252583CB2C95248212B0D049C1E4617DCBD22FCD4F3B2AFCB3B516DF6EE
            BB1EE391ADD1DE71C69B9D93737D95A9B514AF755C8E1408C8E118B6F4DB6F65
            AB02BCEDB372EB151915197596DF6A512ECD86540E0A56A650B4A540F0209C83
            CC461BDAC50F58749D33D8CF6759762CF5EA5549E977D74ECA3D469A82954C2C
            1CEF657BEB5120E486D633C633969B6C8FB3EE99DA92D6B52B4C6833C1B65289
            99DA8C8B7333336BC779C716E024951C9C0C01C8000623DBCAA6E1B55FD616A5
            583AA34145CDA797752EE0A62CEEFAC484C25D0857D5581C50AFD55007CA2E17
            E618956973132F21A69B495AD6B504A5291CC9278011033694D3AA7EC497AD03
            6A6D1095551EDD7EA6C52EF3B625145329392EEE70F368CEEA15C08C720A2823
            1DECD7369EAADC3B4C6D0569EC8B695CB3548B4DCA3A6E8BC27651652E4CCA28
            FCDCB8F2237381E19752483BB82BD7B72CD753DB6B652A45655419DD72B67D6D
            0E766A2D3EA7994AB38E2F2125B1FD28C3FB6B5CF48B8EEED98ABB6A5C12952A
            65435329CA6A6E42692F30FB65F638A568252A1F18CED43D93B670B7EDB45AB2
            1A356B2A412D06942629E879C706304ADC582B528F524E6206EBFECE2F6CEDB5
            3689CAD91549C4E9B5CF7FD2E7E428CE3EB71AA5D451392E1D4A3789212A42D2
            52739385039DD063C37A36EBD6CB266FEB2E4EF293D3C9AB9A9CD5CD3F2AA9E9
            5A52DF48997A5D39DE7128E6523755C7C8C5C11102F9FF00CE71A6F8FF00F97D
            3DFEBCCC4BF8F42F085635435CB47E928B91CA96A450259367B8D355F2ECEA12
            29AB7561B6D2FF001EE152C848CF32621D6946D1BA274BDB9B5BAF6AAEADDBB2
            F6CD6693446A95507AA2812B32E37292E9752D289C12952540E3A83159D9D2CC
            B5750769CDAA6D1BDA83275AA2CFD669DEB32338D87197771C71C46F24F3C2D0
            950F302283A4FB39E8555F6E9D70B06A9A556E4D5BB41A4D11EA6531C9249979
            45BB292EA714DA7924A94A513E64C79795E80029E151B9EDDA3D09CB9EAF5D90
            91A434C09A727E66612D4BA19C677D4E288484E38E498C24C6DEFB234CD6BE42
            6F5B28C1F2E7661D5B4FA25F7BFCB29B0DE3F5B7B1E71842F3A13FB5F6D7151D
            06ABCE3F2BA4FA3F292CF54E9328E1691539D504EE36E293C777E88008C25B5E
            082ACC4A298D99B67C9BB7CDAEF68DDA469BD9F621914B69242718E0B03781F3
            CE63DCF25E5C066B2253AA54EAC48B153A54F4BCEC9CD3697589897752E36EA0
            8C852549242811C888F4C41BD196EADB23ED71FF008314955E6E7F4DEFEA7B95
            9B665E71C2E3949984EF9532851E683B8B490789C3679EF154E3300845CB85AD
            0DA4AD6A094819249C00230B5C5B696CB36AD6DCB7AB5ADB6DA279A5F66E2187
            953086D79C14A9C692A42483CC13C3AC620DB52E7BDB52F55F4FB63BB1ABF314
            266F70ED46E4A84B1C3C29AD05953493D010DB8A3E2528078120E69B33644D9C
            2C6B659B5693A476ECC4B36D069C7A7E4D13531307182B71D7015294799E43C0
            01C217DE986D580BD2157A5BF77E94E94DCB645CF2556A5CEEA0537B29DA74DA
            5E65D4EEB990168241E3CC78889B2A79996962FCC3C869A6D1BCB5AD41294803
            8924F211AAFDB6B66190D01BF6C7AFE98CDCDC8587765D724E4D5BE1D2A9592A
            9B6B1BAE340F24A9B52F8124821401DDDD09CE9B64DE13BAABAEF646C886F316
            ADA5529335CBBE784CA25DC98964856E4B87167090420F0EAA5A720EEE0F97DD
            9AAAEBC0B966AAE6DD1B26DBB585D0AA5ADD41334DAFB359950F4D349572C175
            9429BFEB465CB42F5B42FF00A1B17359173536BB4A991F35394F9943ED28F51B
            C9240239107883CE310D034BB62FB6ADF6ED8A550B4C1320DB61BDD79D937D6B
            18C654E38A2B513D4924988CF5A5D9DB1DED516557343EE8A7AF4EB54677E48A
            F5B9255144CCBC9CD1294A1E6D214A2DF15A543C30B48EE9090BCAF2E0725B11
            88A7E93871E6B647B814C3CB6966A74C1BC8510466691D444AB073114FD275FD
            E8D5FF00FA5297FEF488F4E4BC19AA5FA3BAE3AF5B76F5E1B36DEF38B72BBA6B
            53CCA9754779FA64DE5D65D4E7894124ABC83891D444C03C2213EB434EE83ED2
            BA3DB46CB7F17B7EEE9266C7BA5DCE1B429D424CB38E796539CF4EC7CE24F6B9
            6A852746B496E9D4AABBA94B543A73AFB28271DB4C11BACB43CD6E2909FE7402
            1C710B5B5E906BBEB7AB7AB570542DEA9BCDDABA40F53684EADA59DD99AACDBE
            0BA9183F4129524F816BC15C24EFA40DE79897D06EC5E5B7BFA9D484AB75446F
            0C2B81C4600D49D2CA869E7A3BA4AE1B9815DD17F5E14DBA6B2E2C77FB499754
            A6DB3D7BADEEE474529719F3D20FFF0037D03FFF00B9F47FC1514AAF72B6FD25
            568D76FF00BB7456C6B6AB2ED2EA75BACCECB49CCA1653B931D920B44E08E1BE
            13C7A466ED8E75F27F5AF4DDDA75E52FEA37E59732AA15D124BE0B4CD344A03C
            527880E04127A050581C0463FDB25CECF687D9915E379A93F6F643F38A6ED354
            6AB6CCBAD947DB12CC947576DD48B544D45A7CB27F492CAC25A9DDC1C14A4109
            04F3DE08E8A547BB6F54E62E573FA4BD6F35B255C6F30EADB5A2A14D21485104
            7F1A40E63DF121F4F49360DB4A51249A449924F5F9944470F488D5A9772EC597
            0DC1439E66769F3CBA4CDCACCB2A0A43CD2E6D9295A4F50410624769EE3F8016
            D63FFF008F27FEC511EED5E6C58FB6AAD53734AF47AAD53909AEC2AD531F26D3
            9695614979C072B4F9A5014A1E60450762DD564EA2E90CAD2A7A60AEAF6B94D3
            A6828E54B680F9973DC51DDF7A0C459DBAB54557AEAB0B42426B7E9969A0CAEE
            A55DD54DAB05E57BC6128F2DD3E7140D8EB5553A67AC1232D517CA29171E2993
            793DD42D47E69C3EE5E013E0A31AABED8BAD50DBF9839BF5EFF05DBE9F4075F4
            20CDABFDE0FC61BEE0306F6B2F376F2B68838888175DB4A6B6DADAD2FED30D44
            B96AB2FA6BA528966934290992C267E75D07E75D2389C14B9C7980120632499E
            89208C88881AC1B356BA593AD754DA4F653B92922B75C61B457ED8AC0DD95AA6
            E003BABE0013BA0E0A9041C90B00911B515C41AADC9ED9AEE5D9235A2C3BC366
            190BA676D0B8EA4297795BE85B93AC372E71BB3473928DD054778F2291C70A20
            CE28885A57B794EBDA9123A31B49694D474D2EDA8AC3124F3AA2E484D3C4E129
            0B3EC851E09502B49240DEEB12FA02ED886FDA908423D5E24210822421082242
            1082242108224210822421082242108224210822421082242108224210822421
            0822421082242108224210822421082242108224210822421082242108224210
            8224210822421082242108224210822421082242108224210822421082242108
            2242108224210822421082242108224210822421082242108224210822421082
            2421082242108224210822A3D76DD97ABA7B54E1A9948EEB8073F2314162BD59
            B7DD4C9D5D853CD8E0144F1C7883D7E317B479E6A4A5A7592C4D3297107A11CB
            DD119536797BF97A676A3FC0F585970D56AB793946B37C4752F34856E9B534E2
            5A653BC47E8D5C143E118DB553659D09D65DE98BDAC0A7BB502302A3269F559B
            F8B8DE0AF1D02F780F08B9EA764BCD28BD497B78730DA8E143DC629CDD7AE1A4
            2FB17D6B3BBC371F4E7EFE7F7C60BAD49697995F1768C42CC8A9AF3CA514971D
            D7DC544EBCBD13F634FADC7EC5D51ABD209C9431509244E20796F254DA87BF8C
            626AA7A28F5B98788A35FB65CE339E0A7DD9A61647EC86563FAD1B1D97BF3000
            9AA7F1F16D7F918F6A6FAA591DE977C7C01FCE2B6D6D972E3AE077859ECB46D9
            830BEFEB00AD6BD23D145AD730F015BBFECC9264F354BB93530B1FCD2CA07F5A
            32FD93E8A3D3AA5B8DBF7DEA456ABA460A999295448B47C464A9C57C41113257
            7D52C0EECBCC2BE007E71E199BED4A044A48007A17179FB87EF83ABACB8B1D7B
            FBCA3ED0B627C2FBBB00FAAA5E966CFBA3BA312BEAFA7962D3A98F286EB93A5B
            ED66DDFDA7979591E59C7808BBEA972D329A1492E875D1C3B347139F33D22CA9
            DB8AAF3C0A5D9B2841FA2DF74478A5E56666DC0DCB32B7564F248CC60546915F
            F0E8D98EF3E8B1DB66B9EEE56ADF7F6FCCAF6D5ABF3F5756EBABDC641C8693CB
            E3E31C51E873958742594EE340E16E11C07EF315CA45947783D5558F1EC927F1
            3FBA2ED6186A5DB4B4CB69421230129180228A4B167AC9397AE27AB69F40BC9E
            D08A06F274C3D3EABCD4BA54AD2A5C312C8C75528F351F131ED84236D8E36C4D
            0C60B80508E7179D671BCA42108AD52908420890842089084208908420890842
            089084208908420890842089084208910EF60669A72F6DA3CADB4A88D51A9F34
            83FCABB130CC637D21D06B4345AA97AD5AD6A855A65EBEEBCFDC55213EF36B4B
            732EA94A5259DC424A51951C05151F331E10BD0702B24252948C2400074110CF
            50FF00F39FE967F99F51FF0063351336319563402CEAE6BB5076849BA8D61371
            DBB4E7A97292EDBCD8935B2EA5C4A8AD05B2B2AC3AAC10B03970F11406E51EF6
            E5F5BD28D68D14DAA0C8BF3543B42A2FD1EE02DA4A8CB4A4D0080E803C12E3FE
            F56E0EB12FEDEB8A8775D0E46E4B72A92D51A654984CCCACD4BAC2DB75B50C85
            248E62171DB742BBA873B6D5CD4995A9D2EA2CA989A94996C2DB75B3CC281FF8
            1CE229CD7A3AA87429C984E8FEBE6A4E9FD1E71D53AED1E9D52ED255049E3D90
            3BAA47C4A8F9C314CD51BD22374CB6A6C8DAFB23D8AFB750BD2F4ADCA3D312ED
            F7C53A49B2545F7F1EC0CE1401E694A8F86695A973323B2B6DCB68EABDCEA5B3
            625F16B3569BF54707CDC84DB094A11DA1E8921A6093E0B59FA262426836C99A
            53B3FBF375BB719A856AE6A90227EE2AE4C7AD54263272A1BF801209E6120670
            324C640D48D33B1F56ED49BB2750ADD95ACD22700DF61F4F14A8725A1438A163
            A2810447976D5EDF72B8E5E665E6D86E6659F43AD3A80E36E2141495A48C8208
            E0411D635E9B69EBB5A7796D61A0FA396BCEB53F336A5F94C9DACBED28290CCC
            B9392E844B823E9A5216563A6F24730719419F4764AD1D0AA159FB4CEAD50AD4
            51205165EAA92969B3CDB6DCDD1BA9E83BA7CF3177D33601D9F6832F65B56F48
            55A98FD955F97B91A9C6265B54CD4A71952548F5C71C6D45C4653ECA3731BCAC
            6330C4A0B82B135D2AB29A7FE909D13BDABCEA656915DA0D42DDF5A70EEA1130
            A0F766924F0E2B75B4FF003A2634CCDCAC94B3B393930DB0C308538EBAE28250
            840192A513C000012498C7FAE3A03A6DB435A49B4352294ECC30C39DBC9CDCB3
            BD94D493D8C768CB983BA71CC1041EA0C6064FA3B24AA28450EF1DA57562E1B5
            1042554399AB04B6F343934E2C03BC9E40E00F2C47ABCC0AB53608BC68FA81B4
            9ED1D78DBF34999A6D52AD2AECABE8F65D6C38FA52B1E208191E462EDD16FF00
            CE2FB437FD096FFF00B94B465CD0FD9634BF67BB92E9B8B4E135295175997F58
            9079E6D52B2A96428212C24202923BC73BCA513E315AB63426D2B4F5A2F2D74A
            6D42ACE57AF8959394A8B0F3ADAA51B44B34DB6D969210169252DA73BCB571CE
            31CA3C017B78517EC9AFC9ECE3E901D41A35FCEA29945D6596959FA154A64EE3
            0ECDB671D8EF9EE851538E2719CE4A07D2199CA568092A5280006498B0B59B42
            F4D75F2D5368EA65BE8A8CA2545C97752A2DCC4A38463B469C1C50AFB8E38822
            23D7FF00275975AFE0F4E6D49AB6FDA58ECCD18D5123799FF045CC60A71C31B9
            8C431098154096ABCAED25E90CA3DCB61B89A8DA9A3D46765AA158973BF2CB9E
            77B401942C7051DE591C0F26D6472E338E2CBD26D1ED3DD10B499B2B4DADE669
            34C68EFAC2495B8FB84005C716AEF2D471CC98BD23D0BC26F50836B1A8B9A19B
            60691ED2D5D61D167B92AFDAF579C082A449A9D4BA12A5E397074A878F66AF08
            9AB4CAAD32B54E96ABD1EA12F3D233AD21F9699977038D3CDA8652B429390A49
            0410470314DBD6C9B57512D99EB3AF4A24B55A8F526FB299949846F21633907C
            41040208E20804445D47A3B29B6FADDA6E99ED19AA767DB6F2D4A34592AA05B2
            D051E2969440281EFDE3E24C324C0AC57E92AD6FB4AAF7969B68850AA72F3F57
            A6DD32756ABA58585FA990A0869A591C96438A514F303749E623D5B60E9BE9D5
            236C3B0B5375DADB6AA5A6775D2BF83D3D3730E3ADCB48CFA02CB2A75C6D4928
            E60E49C10167E89C66847A3AB67866D8A65BD28D57E5E6A42B4C57662B4275B7
            2A350996B7B743EEB8DA81412B24A50940CF18CFB7E69ED9DA9D6A4E5937DD06
            5AB1469F4043F2D309C838E4A04714A81E2140820F28F2EBD7B780B0BCBEC0BB
            1A4DB0DCD4AE8CD29E65E405B6E22A338A4AD24641043D8208EB18897A67B0DD
            03691A0686D85A029AFDDACA854676729952985B141EC941417324BFC140849D
            DC1E2A403C54045D0BF4773349DEA4585B4CEAB5B36C28909A2CBD5038DB283C
            D0D2F86E27C3209F126335683ECCFA53B3AD2A66474FA92F99DA810AA855A7DE
            EDE7A7540E72E3981C3273BA90139E38CC2E4ED59540C0C4452F49D7F7A357FF
            00E94A5FFBD22257463ED75D13B57682D3B9BD33BCE7AA9294B9D7D89871DA6B
            ADB6F8532E05A4053885A71948CF7797847A725E0C0AB57685D221AE1B3255F4
            F58652E5426A8CD4CD333D275940719C1E99524273E0A310F3FBAD4E6D9D6CE8
            2ECE2275D72A8FCD7CA5A841590E312F4C56E10EF50B78A54467928A09E62364
            F2328DC8494BC8B454A6E5DA4B482AE64246067CF84620D2ED9434AB48B562ED
            D63B4DBA97CB978A96A9A6A61D6D52D2BDA39DA3825D296D2A4052F89DE52B97
            0C408406E58B3D2672EC4A6CB6CCACB34969966E4A3B6DA12301290E10001E00
            478BD20FFA0D04FF00FB9F48FC15120B5D743ED3DA0EC61A7F79CFD56529C27A
            5EA1DA535D6DB7BB4655BC919710B1BB93C7BB9F311D1AC3A07686B6A2D145D9
            50AB4B0B32BB2D70C87A83CDB7DA4CB3EC25DDF6D7BC8E3C42774F988F2E5E83
            75CB036DB0E765B406CC4AF1BE509FB5C647E712B6ECB56857C5B353B42E7A7B
            73B4AABCB3927372EBE4E34B4904791E3C08E20E088B2B553406CED5EBB6C4BC
            AE5A8D625E7B4F6AC8ACD31124F36869D7D2A42825E0B6D4548CB63824A4F3E3
            192C47B72F2F5AA0D67B9EB9A1FA19AA7B14EA1CDB8F268EBA7D62C4A93E70A9
            FA4AEA2D12CF8153785118F070700911B06BA35165B4AF67497BD5F7109764AD
            F944CAA147F4930B65096D2075EF107DC0C78768FD9374AF6A191A3CAEA17CA9
            293143756E4A4F525E699994A5606FB654E36B0504849C639818238C56B52767
            EB3B54ED1A259372D4AB2DD2E821BEC112B3286CB8A437D9A54E65042884E790
            1ED18B13893937723D2BB0521659A4F7D88D792220E05D70BCDC330071C96A6A
            76766AA33AFD4679E5BD3334EA9E79C59CA96B51CA944F524931D6DB8E34E25D
            69452B428292A070411C888D8EFF00F27CE85FFE9B73FF00EDEDFF00F0A1FF00
            C9F3A17FFA6DCFFF00B7B7FF00C28D24E8E56937E1DFF45F480F6B7A361BAA03
            EEFE41EAB22ECD7AA8DEADE9351EE17563E52956FD42A48CF1130D0092AF72C6
            163F6B1D22D7D00DA4E7F53B53F53F48AF6A75368F7158B5C765E465582B4AA7
            697921A98C2D47795C0156EF01BE8E1C62F3D1BD03B3B4399A94AD9B50AC3B2F
            54536E3CCCF4C25D4A5690405240427048383EE11626BDEC53A6BAE7724BEA03
            55BAF5997A4B20369AFDBD33D83EEA00C04BA31DEC0E008295638648E11BB528
            99B0B44DD20315F39DB4EA192D099F67DFC8924B6F17100E375DC325897D268D
            D02B927A496852D0D3D7D542F79355290DE3D6112BBAB4BAA18E2105C2C7C53E
            5136D84A90CA10B39504804F9E223A6876C37A6BA3D780D4AAC5C9715FB79A12
            50C566E39AEDD72A3047CCA71DD56091BCA2A23270464C48F8BE37A8B2762421
            08F5789084208908420890842089084208908420890842089084208908420890
            8420890842089084208908420890842089084208908420890842089084208908
            4208908420890842089084208908420890842089084208908420890842089084
            2089084208908420890842089084208908420890842089084208908420890842
            089084208908420890842089084208908420890842089084208B82331D4FCA4B
            4CA4A261943893D14906108F1CD0E1710BD048C42A1CE59D48789532971827EA
            2B23EC31459FB4932995227CA87816FF00B610883AFB3293535C3003C30F259F
            4B593EB6AEB60A9269F85EEF6DD719DD8A9D3ED64CE80A54E9483D037FDB0844
            0D0D1412CBAAF6DE3ACA94A9A8918CBDA55764ECCA4B4A05F2EBE471C29581F7
            45725E525A511D9CB3086923A25204211B8D3D1C14C3E130050124F2CC79EE25
            76E0473084652B49084208908420890842089084208908420890842089084208
            9084208908420890842089084208908420890842089084208908420890842089
            0842089084208908420890842089084208908420890842089084208908420890
            8420890842089084208908420890842089084208908420890842089084208908
            4208908420890842089084208908420890842089084208BFFFD9}
          HightQuality = False
          Transparent = False
          TransparentColor = clWhite
        end
        object vDescFiltro: TfrxMemoView
          AllowVectorExport = True
          Left = 421.905690000000000000
          Top = 1.779530000000001000
          Width = 294.803340000000000000
          Height = 109.606370000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -27
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftTop]
          HAlign = haBlock
          Memo.UTF8W = (
            '             TABELA '
            '                 DE'
            '            PRE'#199'OS')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 167.653360240000000000
          Width = 718.110700000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 0.559060000000000000
          Top = 168.991960000000000000
          Width = 56.692913390000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 60.346173540000000000
          Top = 168.991960000000000000
          Width = 352.251968500000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Descri'#231#227'o do Produto')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 415.141759130000000000
          Top = 168.991960000000000000
          Width = 26.456692910000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Unid.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 601.275820000000000000
          Top = 168.991960000000000000
          Width = 56.692950000000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Prc Venda')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 428.866420000000000000
          Top = 123.283550000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'EMITIDA EM: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 620.827150000000000000
          Top = 123.283550000000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'HORA: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Date: TfrxMemoView
          AllowVectorExport = True
          Left = 502.897960000000000000
          Top = 123.283550000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Time: TfrxMemoView
          AllowVectorExport = True
          Left = 663.181510000000000000
          Top = 123.283550000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo46: TfrxMemoView
          AllowVectorExport = True
          Left = 768.228820000000000000
          Top = 3.236239999999999000
          Width = 7.559060000000000000
          Height = 139.842610000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftRight]
          Memo.UTF8W = (
            
              '                                                                ' +
              '                                                                ' +
              '                                                                ' +
              '                                     .')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 421.905690000000000000
          Top = 96.559370000000000000
          Width = 294.803340000000000000
          Height = 45.354360000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -27
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haBlock
          Memo.UTF8W = (
            '           ')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 443.866420000000000000
          Top = 168.991960000000000000
          Width = 154.960712910000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Descri'#231#227'o do Grupo')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 660.299630000000000000
          Top = 168.991960000000000000
          Width = 56.692950000000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Prc 21 dias')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 20.787401570000000000
        Top = 264.567100000000000000
        Width = 718.110700000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRel_Tabela_Preco
        DataSetName = 'frxdbdtstRel_Tabela_Preco'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 718.110700000000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 60.346173540000000000
          Top = 1.889763780000010000
          Width = 352.251968500000000000
          Height = 17.007874020000000000
          DataSet = DMPedidoCompra.frxdbdtstRel_Pedido_Compra
          DataSetName = 'frxdbdtstRel_Pedido_Compra'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxdbdtstRel_Tabela_Preco."PRD_DESCRICAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxdbdtstRel_Pedido_CompraPDCI_UNIDADE: TfrxMemoView
          AllowVectorExport = True
          Left = 0.559060000000000000
          Top = 1.889763777401583000
          Width = 56.692913390000000000
          Height = 17.007874020000000000
          DataSet = DMPedidoCompra.frxdbdtstRel_Pedido_Compra
          DataSetName = 'frxdbdtstRel_Pedido_Compra'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxdbdtstRel_Tabela_Preco."PRD_ID"]')
          ParentFont = False
        end
        object frxdbdtstRel_Pedido_CompraPDCI_REFERENCIA: TfrxMemoView
          AllowVectorExport = True
          Left = 601.275820000000000000
          Top = 1.889763780000010000
          Width = 56.692950000000000000
          Height = 17.007874020000000000
          DataSet = DMPedidoCompra.frxdbdtstRel_Pedido_Compra
          DataSetName = 'frxdbdtstRel_Pedido_Compra'
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxdbdtstRel_Tabela_Preco."PRD_PRECO_VENDA"]')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 415.141759130000000000
          Top = 1.889763777401583000
          Width = 26.456692910000000000
          Height = 17.007874020000000000
          DataSet = DMPedidoCompra.frxdbdtstRel_Pedido_Compra
          DataSetName = 'frxdbdtstRel_Pedido_Compra'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxdbdtstRel_Tabela_Preco."PRD_UN_VENDA"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 443.866420000000000000
          Top = 1.889763780000010000
          Width = 154.960712910000000000
          Height = 17.007874020000000000
          DataField = 'PGRU_DESCRICAO'
          DataSet = frxdbdtstRel_Tabela_Preco
          DataSetName = 'frxdbdtstRel_Tabela_Preco'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxdbdtstRel_Tabela_Preco."PGRU_DESCRICAO"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 660.299630000000000000
          Top = 1.889763780000010000
          Width = 56.692950000000000000
          Height = 17.007874020000000000
          DataSet = DMPedidoCompra.frxdbdtstRel_Pedido_Compra
          DataSetName = 'frxdbdtstRel_Pedido_Compra'
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[(<frxdbdtstRel_Tabela_Preco."PRD_PRECO_VENDA">) + (((<frxdbdtst' +
              'Rel_Tabela_Preco."PRD_PRECO_VENDA"> * 3) / 100)) ]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 41.574817800000000000
        Top = 347.716760000000000000
        Width = 718.110700000000000000
        object Memo3: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 718.110700000000000000
          Height = 41.574817800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
      end
    end
  end
  object frxdbdtstRel_Tabela_Preco: TfrxDBDataset
    UserName = 'frxdbdtstRel_Tabela_Preco'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PRD_STATUS=PRD_STATUS'
      'PRD_ID=PRD_ID'
      'PRD_CODIGO=PRD_CODIGO'
      'PRD_DESCRICAO=PRD_DESCRICAO'
      'PRD_PRECO_VENDA=PRD_PRECO_VENDA'
      'PGRU_DESCRICAO=PGRU_DESCRICAO'
      'PMAR_DESCRICAO=PMAR_DESCRICAO'
      'PRD_CAIXA_MASTER=PRD_CAIXA_MASTER'
      'PRD_QTDE_CAIXA=PRD_QTDE_CAIXA'
      'PRD_DT_INI_PROM=PRD_DT_INI_PROM'
      'PRD_DT_FIM_PROM=PRD_DT_FIM_PROM'
      'PRD_VALOR_PROM=PRD_VALOR_PROM'
      'PRD_APLICA_DESCONTO=PRD_APLICA_DESCONTO'
      'PRD_REFERENCIA=PRD_REFERENCIA'
      'PRD_UN_VENDA=PRD_UN_VENDA')
    DataSet = fdqryRel_Prod_Tabela_Preco
    BCDToCurrency = False
    DataSetOptions = []
    Left = 808
    Top = 464
  end
  object fdqryTB_PROD_COMPLEMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select '
      '    tb_prod_complemento.pco_empresa,'
      '    tb_prod_complemento.pco_produto,'
      '    tb_prod_complemento.pco_complemento'
      'from tb_prod_complemento'
      'where '
      '   ('
      '      (tb_prod_complemento.pco_empresa = :pco_empresa)'
      '   and '
      '      (tb_prod_complemento.pco_produto = :pco_produto)'
      '   and '
      '      (tb_prod_complemento.pco_complemento = :pco_complemento)'
      '   )')
    Left = 992
    Top = 313
    ParamData = <
      item
        Name = 'PCO_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PCO_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PCO_COMPLEMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_PROD_COMPLEMENTOPCO_EMPRESA: TIntegerField
      FieldName = 'PCO_EMPRESA'
      Origin = 'PCO_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PROD_COMPLEMENTOPCO_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'PCO_PRODUTO'
      Origin = 'PCO_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PROD_COMPLEMENTOPCO_COMPLEMENTO: TIntegerField
      DisplayLabel = 'Complemento'
      FieldName = 'PCO_COMPLEMENTO'
      Origin = 'PCO_COMPLEMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
  end
  object dsTB_PROD_COMPLEMENTO: TDataSource
    AutoEdit = False
    DataSet = fdqryTB_PROD_COMPLEMENTO
    Left = 992
    Top = 364
  end
  object fdqryLISTA_PROD_COMPlEMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select '
      '    tb_prod_complemento.pco_empresa,'
      '    tb_prod_complemento.pco_produto,'
      '    tb_prod_complemento.pco_complemento,    '
      '    coalesce(tb_complemento.com_valor, 0) as com_valor,'
      '    tb_complemento.com_status,'
      '    tb_complemento.com_descricao'
      'from tb_prod_complemento'
      
        '   left outer join tb_complemento on (tb_prod_complemento.pco_em' +
        'presa = tb_complemento.com_empresa) and (tb_prod_complemento.pco' +
        '_complemento = tb_complemento.com_id)'
      'where '
      '   ('
      '      (tb_prod_complemento.pco_empresa = :pco_empresa)'
      '   and '
      '      (tb_prod_complemento.pco_produto = :pco_produto)'
      '   )'
      'order by tb_complemento.com_status, tb_complemento.com_descricao')
    Left = 808
    Top = 317
    ParamData = <
      item
        Name = 'PCO_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PCO_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PROD_COMPlEMENTOPCO_EMPRESA: TIntegerField
      FieldName = 'PCO_EMPRESA'
      Origin = 'PCO_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PROD_COMPlEMENTOPCO_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'PCO_PRODUTO'
      Origin = 'PCO_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PROD_COMPlEMENTOPCO_COMPLEMENTO: TIntegerField
      DisplayLabel = 'Complemento'
      FieldName = 'PCO_COMPLEMENTO'
      Origin = 'PCO_COMPLEMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PROD_COMPlEMENTOCOM_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Complemento'
      FieldName = 'COM_DESCRICAO'
      Origin = 'COM_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PROD_COMPlEMENTOCOM_STATUS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status'
      FieldName = 'COM_STATUS'
      Origin = 'COM_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_PROD_COMPlEMENTOCOM_VALOR: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Pre'#231'o Unit'#225'rio'
      FieldName = 'COM_VALOR'
      Origin = 'COM_VALOR'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
  end
  object dsLISTA_PROD_COMPLEMENTO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PROD_COMPlEMENTO
    Left = 808
    Top = 364
  end
  object fdqryLISTA_MODO_PREPARO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select '
      '    tb_produto_modo_preparo.prmp_empresa,'
      '    tb_produto_modo_preparo.prmp_produto,'
      '    tb_produto_modo_preparo.prmp_modo_preparo,'
      '    tb_modo_preparado.mdp_descricao'
      'from tb_produto_modo_preparo'
      
        '   left outer join tb_modo_preparado on (tb_produto_modo_preparo' +
        '.prmp_empresa = tb_modo_preparado.mdp_empresa) and (tb_produto_m' +
        'odo_preparo.prmp_modo_preparo = tb_modo_preparado.mdp_id)'
      'where'
      '   ('
      '      (tb_produto_modo_preparo.prmp_empresa = :prmp_empresa)'
      '   and '
      '      (tb_produto_modo_preparo.prmp_produto = :prmp_produto)'
      '   )'
      'order by tb_modo_preparado.mdp_descricao')
    Left = 440
    Top = 412
    ParamData = <
      item
        Name = 'PRMP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PRMP_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_MODO_PREPAROPRMP_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'PRMP_PRODUTO'
      Origin = 'PRMP_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MODO_PREPAROPRMP_MODO_PREPARO: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PRMP_MODO_PREPARO'
      Origin = 'PRMP_MODO_PREPARO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MODO_PREPAROMDP_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'MDP_DESCRICAO'
      Origin = 'MDP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsLISTA_MODO_PREPARO: TDataSource
    DataSet = fdqryLISTA_MODO_PREPARO
    Left = 440
    Top = 461
  end
  object fdqryTB_PROD_MODO_PREPARO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select '
      '    tb_produto_modo_preparo.prmp_empresa,'
      '    tb_produto_modo_preparo.prmp_produto,'
      '    tb_produto_modo_preparo.prmp_modo_preparo'
      'from tb_produto_modo_preparo'
      'where '
      '   ('
      '      (tb_produto_modo_preparo.prmp_empresa = :prmp_empresa)'
      '   and '
      '      (tb_produto_modo_preparo.prmp_produto = :prmp_produto)'
      '   and '
      
        '      (tb_produto_modo_preparo.prmp_modo_preparo = :prmp_modo_pr' +
        'eparo)'
      '   )')
    Left = 624
    Top = 412
    ParamData = <
      item
        Name = 'PRMP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PRMP_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PRMP_MODO_PREPARO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_PROD_MODO_PREPAROPRMP_EMPRESA: TIntegerField
      FieldName = 'PRMP_EMPRESA'
      Origin = 'PRMP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PROD_MODO_PREPAROPRMP_PRODUTO: TIntegerField
      FieldName = 'PRMP_PRODUTO'
      Origin = 'PRMP_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PROD_MODO_PREPAROPRMP_MODO_PREPARO: TIntegerField
      FieldName = 'PRMP_MODO_PREPARO'
      Origin = 'PRMP_MODO_PREPARO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
  end
  object dsTB_PROD_MODO_PREPARO: TDataSource
    DataSet = fdqryTB_PROD_MODO_PREPARO
    Left = 624
    Top = 461
  end
  object fdqryTB_HERANCA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select '
      '    tb_produto.*,'
      
        '    (coalesce(tb_produto.prd_preco_custo, 0) * coalesce(tb_produ' +
        'to.prd_caixa_master, 1)) as prd_custo_cx_master'
      'from tb_produto'
      'where '
      '   ('
      '      (tb_produto.prd_empresa = :prd_empresa)'
      '   and '
      '      (tb_produto.prd_id = :prd_id)'
      '   )'
      '   order by tb_produto.prd_descricao')
    Left = 440
    Top = 509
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
    object fdqryTB_HERANCAPRD_EMPRESA: TIntegerField
      FieldName = 'PRD_EMPRESA'
      Origin = 'PRD_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_HERANCAPRD_ID: TIntegerField
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_HERANCAPRD_DT_CADASTRO: TDateField
      FieldName = 'PRD_DT_CADASTRO'
      Origin = 'PRD_DT_CADASTRO'
    end
    object fdqryTB_HERANCAPRD_STATUS: TStringField
      FieldName = 'PRD_STATUS'
      Origin = 'PRD_STATUS'
      Size = 1
    end
    object fdqryTB_HERANCAPRD_COD_BARRAS: TStringField
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
    end
    object fdqryTB_HERANCAPRD_COD_ATACADO: TStringField
      FieldName = 'PRD_COD_ATACADO'
      Origin = 'PRD_COD_ATACADO'
    end
    object fdqryTB_HERANCAPRD_COD_FILIAL: TStringField
      FieldName = 'PRD_COD_FILIAL'
      Origin = 'PRD_COD_FILIAL'
    end
    object fdqryTB_HERANCAPRD_COD_BARRAS_CAIXA: TStringField
      FieldName = 'PRD_COD_BARRAS_CAIXA'
      Origin = 'PRD_COD_BARRAS_CAIXA'
    end
    object fdqryTB_HERANCAPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 120
    end
    object fdqryTB_HERANCAPRD_GRUPO: TIntegerField
      FieldName = 'PRD_GRUPO'
      Origin = 'PRD_GRUPO'
    end
    object fdqryTB_HERANCAPRD_SUBGRUPO: TIntegerField
      FieldName = 'PRD_SUBGRUPO'
      Origin = 'PRD_SUBGRUPO'
    end
    object fdqryTB_HERANCAPRD_MARCA: TIntegerField
      FieldName = 'PRD_MARCA'
      Origin = 'PRD_MARCA'
    end
    object fdqryTB_HERANCAPRD_UN_COMPRA: TStringField
      FieldName = 'PRD_UN_COMPRA'
      Origin = 'PRD_UN_COMPRA'
      Size = 4
    end
    object fdqryTB_HERANCAPRD_PRECO_CUSTO_LIQ: TBCDField
      FieldName = 'PRD_PRECO_CUSTO_LIQ'
      Origin = 'PRD_PRECO_CUSTO_LIQ'
      Precision = 18
    end
    object fdqryTB_HERANCAPRD_PRECO_CUSTO: TBCDField
      FieldName = 'PRD_PRECO_CUSTO'
      Origin = 'PRD_PRECO_CUSTO'
      Precision = 18
    end
    object fdqryTB_HERANCAPRD_CUSTO_CX_MASTER: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_CUSTO_CX_MASTER'
      Origin = 'PRD_CUSTO_CX_MASTER'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 6
    end
    object fdqryTB_HERANCAPRD_PRECO_CUSTO_ARMOL: TBCDField
      FieldName = 'PRD_PRECO_CUSTO_ARMOL'
      Origin = 'PRD_PRECO_CUSTO_ARMOL'
      Precision = 18
    end
    object fdqryTB_HERANCAPRD_UN_VENDA: TStringField
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 4
    end
    object fdqryTB_HERANCAPRD_LUCRO: TBCDField
      FieldName = 'PRD_LUCRO'
      Origin = 'PRD_LUCRO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_HERANCAPRD_PRECO_VENDA: TBCDField
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      Precision = 18
    end
    object fdqryTB_HERANCAPRD_FOTO: TStringField
      FieldName = 'PRD_FOTO'
      Origin = 'PRD_FOTO'
      Size = 500
    end
    object fdqryTB_HERANCAPRD_NCM: TStringField
      FieldName = 'PRD_NCM'
      Origin = 'PRD_NCM'
      Size = 8
    end
    object fdqryTB_HERANCAPRD_LIGACAO: TIntegerField
      FieldName = 'PRD_LIGACAO'
      Origin = 'PRD_LIGACAO'
    end
    object fdqryTB_HERANCAPRD_PESO_LIQUIDO: TBCDField
      FieldName = 'PRD_PESO_LIQUIDO'
      Origin = 'PRD_PESO_LIQUIDO'
      Precision = 18
      Size = 3
    end
    object fdqryTB_HERANCAPRD_PESO_BRUTO: TBCDField
      FieldName = 'PRD_PESO_BRUTO'
      Origin = 'PRD_PESO_BRUTO'
      Precision = 18
      Size = 3
    end
    object fdqryTB_HERANCAPRD_METRAGEM_CUBICA: TBCDField
      FieldName = 'PRD_METRAGEM_CUBICA'
      Origin = 'PRD_METRAGEM_CUBICA'
      Precision = 18
    end
    object fdqryTB_HERANCAPRD_CONTROLA_ESTOQUE: TStringField
      FieldName = 'PRD_CONTROLA_ESTOQUE'
      Origin = 'PRD_CONTROLA_ESTOQUE'
      Size = 1
    end
    object fdqryTB_HERANCAPRD_ESTOQUE_MINIMO: TIntegerField
      FieldName = 'PRD_ESTOQUE_MINIMO'
      Origin = 'PRD_ESTOQUE_MINIMO'
    end
    object fdqryTB_HERANCAPRD_ESTOQUE_MINIMO_NF: TBCDField
      FieldName = 'PRD_ESTOQUE_MINIMO_NF'
      Origin = 'PRD_ESTOQUE_MINIMO_NF'
      Precision = 18
      Size = 2
    end
    object fdqryTB_HERANCAPRD_TIPO_PRODUTO: TStringField
      FieldName = 'PRD_TIPO_PRODUTO'
      Origin = 'PRD_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryTB_HERANCAPRD_COMISSAO_PERC: TBCDField
      FieldName = 'PRD_COMISSAO_PERC'
      Origin = 'PRD_COMISSAO_PERC'
      Precision = 18
      Size = 2
    end
    object fdqryTB_HERANCAPRD_CALCULA_COMISSAO: TStringField
      FieldName = 'PRD_CALCULA_COMISSAO'
      Origin = 'PRD_CALCULA_COMISSAO'
      Size = 1
    end
    object fdqryTB_HERANCAPRD_LOCAL: TStringField
      FieldName = 'PRD_LOCAL'
      Origin = 'PRD_LOCAL'
      Size = 30
    end
    object fdqryTB_HERANCAPRD_EDITADO: TStringField
      FieldName = 'PRD_EDITADO'
      Origin = 'PRD_EDITADO'
      Size = 1
    end
    object fdqryTB_HERANCAPRD_APLICA_DESCONTO: TStringField
      FieldName = 'PRD_APLICA_DESCONTO'
      Origin = 'PRD_APLICA_DESCONTO'
      Size = 10
    end
    object fdqryTB_HERANCAPRD_CAIXA_MASTER: TBCDField
      FieldName = 'PRD_CAIXA_MASTER'
      Origin = 'PRD_CAIXA_MASTER'
      Precision = 18
      Size = 2
    end
    object fdqryTB_HERANCAPRD_QTDE_ARMOL: TBCDField
      FieldName = 'PRD_QTDE_ARMOL'
      Origin = 'PRD_QTDE_ARMOL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_HERANCAPRD_QTDE_CAIXA: TBCDField
      FieldName = 'PRD_QTDE_CAIXA'
      Origin = 'PRD_QTDE_CAIXA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_HERANCAPRD_EXPORTAR: TStringField
      FieldName = 'PRD_EXPORTAR'
      Origin = 'PRD_EXPORTAR'
      Size = 1
    end
    object fdqryTB_HERANCAPRD_FATOR_VOLUME: TStringField
      FieldName = 'PRD_FATOR_VOLUME'
      Origin = 'PRD_FATOR_VOLUME'
      Size = 1
    end
    object fdqryTB_HERANCAPRD_VOLUME: TIntegerField
      FieldName = 'PRD_VOLUME'
      Origin = 'PRD_VOLUME'
    end
    object fdqryTB_HERANCAPRD_REFERENCIA: TStringField
      FieldName = 'PRD_REFERENCIA'
      Origin = 'PRD_REFERENCIA'
    end
    object fdqryTB_HERANCAPRD_OBSERVACAO: TBlobField
      FieldName = 'PRD_OBSERVACAO'
      Origin = 'PRD_OBSERVACAO'
    end
    object fdqryTB_HERANCAPRD_DT_INI_PROM: TDateField
      FieldName = 'PRD_DT_INI_PROM'
      Origin = 'PRD_DT_INI_PROM'
    end
    object fdqryTB_HERANCAPRD_DT_FIM_PROM: TDateField
      FieldName = 'PRD_DT_FIM_PROM'
      Origin = 'PRD_DT_FIM_PROM'
    end
    object fdqryTB_HERANCAPRD_VALOR_PROM: TBCDField
      FieldName = 'PRD_VALOR_PROM'
      Origin = 'PRD_VALOR_PROM'
      Precision = 18
    end
    object fdqryTB_HERANCAPRD_BALANCA_TECLA: TIntegerField
      FieldName = 'PRD_BALANCA_TECLA'
      Origin = 'PRD_BALANCA_TECLA'
    end
    object fdqryTB_HERANCAPRD_BALANCA_VALIDADE: TIntegerField
      FieldName = 'PRD_BALANCA_VALIDADE'
      Origin = 'PRD_BALANCA_VALIDADE'
    end
    object fdqryTB_HERANCAPRD_BALANCA_TIPO: TIntegerField
      FieldName = 'PRD_BALANCA_TIPO'
      Origin = 'PRD_BALANCA_TIPO'
    end
    object fdqryTB_HERANCAPRD_BALANCA_CODIGO: TIntegerField
      FieldName = 'PRD_BALANCA_CODIGO'
      Origin = 'PRD_BALANCA_CODIGO'
    end
    object fdqryTB_HERANCAPRD_ESTOQUE: TBCDField
      FieldName = 'PRD_ESTOQUE'
      Origin = 'PRD_ESTOQUE'
      Precision = 18
    end
    object fdqryTB_HERANCAPRD_ESTOQUE_NF: TBCDField
      FieldName = 'PRD_ESTOQUE_NF'
      Origin = 'PRD_ESTOQUE_NF'
      Precision = 18
    end
    object fdqryTB_HERANCAPRD_LIMITE_DESCONTO: TBCDField
      FieldName = 'PRD_LIMITE_DESCONTO'
      Origin = 'PRD_LIMITE_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_HERANCAPRD_DT_ULTIMO_LANCAMENTO: TDateField
      FieldName = 'PRD_DT_ULTIMO_LANCAMENTO'
      Origin = 'PRD_DT_ULTIMO_LANCAMENTO'
    end
    object fdqryTB_HERANCAPRD_CATALOGO: TIntegerField
      FieldName = 'PRD_CATALOGO'
      Origin = 'PRD_CATALOGO'
    end
    object fdqryTB_HERANCAPRD_PRECO_TABLET: TBCDField
      FieldName = 'PRD_PRECO_TABLET'
      Origin = 'PRD_PRECO_TABLET'
      Precision = 18
    end
    object fdqryTB_HERANCAPRD_SELECIONADO: TStringField
      FieldName = 'PRD_SELECIONADO'
      Origin = 'PRD_SELECIONADO'
      Size = 1
    end
    object fdqryTB_HERANCAPRD_FRACIONADO: TStringField
      FieldName = 'PRD_FRACIONADO'
      Origin = 'PRD_FRACIONADO'
      Size = 1
    end
    object fdqryTB_HERANCAPRD_SITE_DESCRICAO: TStringField
      FieldName = 'PRD_SITE_DESCRICAO'
      Origin = 'PRD_SITE_DESCRICAO'
      Size = 255
    end
    object fdqryTB_HERANCAPRD_SITE_ALTURA: TBCDField
      FieldName = 'PRD_SITE_ALTURA'
      Origin = 'PRD_SITE_ALTURA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_HERANCAPRD_SITE_LARGURA: TBCDField
      FieldName = 'PRD_SITE_LARGURA'
      Origin = 'PRD_SITE_LARGURA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_HERANCAPRD_SITE_COMPRIMENTO: TBCDField
      FieldName = 'PRD_SITE_COMPRIMENTO'
      Origin = 'PRD_SITE_COMPRIMENTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_HERANCAPRD_SITE_IMAGEM1: TStringField
      FieldName = 'PRD_SITE_IMAGEM1'
      Origin = 'PRD_SITE_IMAGEM1'
      Size = 255
    end
    object fdqryTB_HERANCAPRD_SITE_IMAGEM2: TStringField
      FieldName = 'PRD_SITE_IMAGEM2'
      Origin = 'PRD_SITE_IMAGEM2'
      Size = 255
    end
    object fdqryTB_HERANCAPRD_SITE_IMAGEM3: TStringField
      FieldName = 'PRD_SITE_IMAGEM3'
      Origin = 'PRD_SITE_IMAGEM3'
      Size = 255
    end
    object fdqryTB_HERANCAPRD_APLICA_DESCONTO_TABLET: TStringField
      FieldName = 'PRD_APLICA_DESCONTO_TABLET'
      Origin = 'PRD_APLICA_DESCONTO_TABLET'
      Size = 1
    end
    object fdqryTB_HERANCAPRD_LOCAL_PREPARO: TIntegerField
      FieldName = 'PRD_LOCAL_PREPARO'
      Origin = 'PRD_LOCAL_PREPARO'
    end
    object fdqryTB_HERANCAPRD_SITE_UN_VENDA: TStringField
      FieldName = 'PRD_SITE_UN_VENDA'
      Origin = 'PRD_SITE_UN_VENDA'
      Size = 3
    end
    object fdqryTB_HERANCAPRD_SITE_QTDE_CAIXA: TBCDField
      FieldName = 'PRD_SITE_QTDE_CAIXA'
      Origin = 'PRD_SITE_QTDE_CAIXA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_HERANCAPRD_SITE_PRECO_VENDA: TBCDField
      FieldName = 'PRD_SITE_PRECO_VENDA'
      Origin = 'PRD_SITE_PRECO_VENDA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_HERANCAPRD_UTILIZAR_GRADE: TStringField
      FieldName = 'PRD_UTILIZAR_GRADE'
      Origin = 'PRD_UTILIZAR_GRADE'
      Size = 1
    end
    object fdqryTB_HERANCAPRD_CODIGO_CARDAPIO: TIntegerField
      FieldName = 'PRD_CODIGO_CARDAPIO'
      Origin = 'PRD_CODIGO_CARDAPIO'
    end
    object fdqryTB_HERANCAPRD_CUSTO_PRATELEIRA: TBCDField
      FieldName = 'PRD_CUSTO_PRATELEIRA'
      Origin = 'PRD_CUSTO_PRATELEIRA'
      Precision = 18
    end
    object fdqryTB_HERANCAPRD_CODIGO_ANP: TIntegerField
      FieldName = 'PRD_CODIGO_ANP'
      Origin = 'PRD_CODIGO_ANP'
    end
    object fdqryTB_HERANCAPRD_PERCENTUAL_GLP: TBCDField
      FieldName = 'PRD_PERCENTUAL_GLP'
      Origin = 'PRD_PERCENTUAL_GLP'
      Precision = 18
      Size = 3
    end
    object fdqryTB_HERANCAPRD_PERCENTUAL_GAS_NACIONAL: TBCDField
      FieldName = 'PRD_PERCENTUAL_GAS_NACIONAL'
      Origin = 'PRD_PERCENTUAL_GAS_NACIONAL'
      Precision = 18
      Size = 3
    end
    object fdqryTB_HERANCAPRD_PERCENTUAL_GAS_IMPORTADO: TBCDField
      FieldName = 'PRD_PERCENTUAL_GAS_IMPORTADO'
      Origin = 'PRD_PERCENTUAL_GAS_IMPORTADO'
      Precision = 18
      Size = 3
    end
    object fdqryTB_HERANCAPRD_PRECO_KG_ICMS: TBCDField
      FieldName = 'PRD_PRECO_KG_ICMS'
      Origin = 'PRD_PRECO_KG_ICMS'
      Precision = 18
      Size = 3
    end
    object fdqryTB_HERANCAPRD_KG_UNID_GLP: TBCDField
      FieldName = 'PRD_KG_UNID_GLP'
      Origin = 'PRD_KG_UNID_GLP'
      Precision = 18
      Size = 3
    end
    object fdqryTB_HERANCAPRD_DESC_PROD_ANP: TStringField
      FieldName = 'PRD_DESC_PROD_ANP'
      Origin = 'PRD_DESC_PROD_ANP'
      Size = 255
    end
    object fdqryTB_HERANCAPRD_CONGELADOR: TIntegerField
      FieldName = 'PRD_CONGELADOR'
      Origin = 'PRD_CONGELADOR'
    end
    object fdqryTB_HERANCAPRD_GELADEIRA: TIntegerField
      FieldName = 'PRD_GELADEIRA'
      Origin = 'PRD_GELADEIRA'
    end
    object fdqryTB_HERANCAPRD_FORNECEDOR: TIntegerField
      FieldName = 'PRD_FORNECEDOR'
      Origin = 'PRD_FORNECEDOR'
    end
    object fdqryTB_HERANCAPRD_CUSTO1: TBCDField
      FieldName = 'PRD_CUSTO1'
      Origin = 'PRD_CUSTO1'
      Precision = 18
    end
    object fdqryTB_HERANCAPRD_CUSTO2: TBCDField
      FieldName = 'PRD_CUSTO2'
      Origin = 'PRD_CUSTO2'
      Precision = 18
    end
    object fdqryTB_HERANCAPRD_CUSTO3: TBCDField
      FieldName = 'PRD_CUSTO3'
      Origin = 'PRD_CUSTO3'
      Precision = 18
    end
    object fdqryTB_HERANCAPRD_PERC1: TBCDField
      FieldName = 'PRD_PERC1'
      Origin = 'PRD_PERC1'
      Precision = 18
      Size = 2
    end
    object fdqryTB_HERANCAPRD_PERC2: TBCDField
      FieldName = 'PRD_PERC2'
      Origin = 'PRD_PERC2'
      Precision = 18
      Size = 2
    end
    object fdqryTB_HERANCAPRD_STATUS_CIRCULACAO: TStringField
      FieldName = 'PRD_STATUS_CIRCULACAO'
      Origin = 'PRD_STATUS_CIRCULACAO'
      Size = 1
    end
    object fdqryTB_HERANCAPRD_ESPECIAL: TStringField
      FieldName = 'PRD_ESPECIAL'
      Origin = 'PRD_ESPECIAL'
      Size = 1
    end
    object fdqryTB_HERANCAPRD_PRECO_VENDA_ATACADO: TBCDField
      FieldName = 'PRD_PRECO_VENDA_ATACADO'
      Origin = 'PRD_PRECO_VENDA_ATACADO'
      Precision = 18
    end
    object fdqryTB_HERANCAPRD_PRECO_VENDA_VAREJO: TBCDField
      FieldName = 'PRD_PRECO_VENDA_VAREJO'
      Origin = 'PRD_PRECO_VENDA_VAREJO'
      Precision = 18
    end
    object fdqryTB_HERANCAPRD_PRECO_VENDA_SHOPPING: TBCDField
      FieldName = 'PRD_PRECO_VENDA_SHOPPING'
      Origin = 'PRD_PRECO_VENDA_SHOPPING'
      Precision = 18
    end
    object fdqryTB_HERANCAPRD_MEDICAMENTO: TStringField
      FieldName = 'PRD_MEDICAMENTO'
      Origin = 'PRD_MEDICAMENTO'
      Size = 1
    end
    object fdqryTB_HERANCAPRD_PRECO_MAX_CONSUMIDOR: TBCDField
      FieldName = 'PRD_PRECO_MAX_CONSUMIDOR'
      Origin = 'PRD_PRECO_MAX_CONSUMIDOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_HERANCAPRD_CODIGO_ANVISA: TStringField
      FieldName = 'PRD_CODIGO_ANVISA'
      Origin = 'PRD_CODIGO_ANVISA'
      Size = 15
    end
  end
  object fdqryLISTA_ESTOQUES: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select '
      '    tb_tipo_movimento.tipm_descricao,'
      '    tb_tipo_movimento.tipm_id,'
      '    (select'
      '         coalesce (produto_estoque, 0)'
      
        '     from sp_produto_estoque_setor (tb_tipo_movimento.tipm_empre' +
        'sa,'
      '                                    :tipm_produto,'
      '                                    tb_tipo_movimento.tipm_id,'
      '                                    current_date)'
      '    ) as estoque_produto'
      'from tb_tipo_movimento'
      ''
      'where '
      '   ('
      '      (tb_tipo_movimento.tipm_empresa = :tipm_empresa)'
      '   and '
      '      (tb_tipo_movimento.tipm_status = '#39'A'#39')'
      '   )'
      'order by tb_tipo_movimento.tipm_descricao')
    Left = 80
    Top = 605
    ParamData = <
      item
        Name = 'TIPM_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'TIPM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_ESTOQUESTIPM_DESCRICAO: TStringField
      DisplayLabel = 'Setor'
      FieldName = 'TIPM_DESCRICAO'
      Origin = 'TIPM_DESCRICAO'
      Size = 255
    end
    object fdqryLISTA_ESTOQUESTIPM_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'TIPM_ID'
      Origin = 'TIPM_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
    object fdqryLISTA_ESTOQUESESTOQUE_PRODUTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Saldo'
      FieldName = 'ESTOQUE_PRODUTO'
      Origin = 'ESTOQUE_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
  end
  object dsLISTA_ESTOQUES: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_ESTOQUES
    Left = 80
    Top = 653
  end
  object fdqryLISTA_SETOR_MOV: TFDQuery
    Connection = DMBase.fdconBase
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
      '    tb_produto_movimento.prdm_usuario,'
      '    tb_produto_movimento.prdm_grade,'
      '    tb_produto_movimento.prdm_historico,'
      '    tb_produto_movimento.prdm_custo_dia,'
      '    tb_produto_movimento.prdm_custo_dia_total,'
      
        '    (select coalesce (produto_estoque, 0) from sp_produto_estoqu' +
        'e_setor (tb_produto_movimento.prdm_empresa,'
      
        '                                                                ' +
        '         tb_produto_movimento.prdm_produto,'
      
        '                                                                ' +
        '         coalesce(tb_produto_movimento.prdm_setor_mov, 0),'
      
        '                                                                ' +
        '         tb_produto_movimento.prdm_dt_movimento)'
      '    ) as estoque_atual,'
      '    tb_usuario.usu_nome'
      'from tb_produto_movimento'
      
        '   left outer join tb_usuario on (tb_produto_movimento.prdm_usua' +
        'rio = tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_produto_movimento.prdm_empresa = :prdm_empresa)'
      '   and '
      '      (tb_produto_movimento.prdm_produto = :prdm_produto)'
      '   and '
      '      (tb_produto_movimento.prdm_setor_mov = :prdm_setor)'
      '   and'
      
        '      (tb_produto_movimento.prdm_dt_movimento between :dt_inicia' +
        'l and :dt_final)'
      '   )'
      
        'order by tb_produto_movimento.prdm_dt_movimento desc, tb_produto' +
        '_movimento.prdm_sequencia desc')
    Left = 264
    Top = 605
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
      end
      item
        Name = 'PRDM_SETOR'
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
    object fdqryLISTA_SETOR_MOVPRDM_EMPRESA: TIntegerField
      FieldName = 'PRDM_EMPRESA'
      Origin = 'PRDM_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_SETOR_MOVPRDM_PRODUTO: TIntegerField
      FieldName = 'PRDM_PRODUTO'
      Origin = 'PRDM_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_SETOR_MOVPRDM_SEQUENCIA: TIntegerField
      FieldName = 'PRDM_SEQUENCIA'
      Origin = 'PRDM_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_SETOR_MOVPRDM_TIPO: TStringField
      FieldName = 'PRDM_TIPO'
      Origin = 'PRDM_TIPO'
      Size = 3
    end
    object fdqryLISTA_SETOR_MOVPRDM_DT_MOVIMENTO: TDateField
      FieldName = 'PRDM_DT_MOVIMENTO'
      Origin = 'PRDM_DT_MOVIMENTO'
    end
    object fdqryLISTA_SETOR_MOVPRDM_QUANTIDADE: TBCDField
      FieldName = 'PRDM_QUANTIDADE'
      Origin = 'PRDM_QUANTIDADE'
      Precision = 18
    end
    object fdqryLISTA_SETOR_MOVPRDM_ORIGEM_NUMERO: TIntegerField
      FieldName = 'PRDM_ORIGEM_NUMERO'
      Origin = 'PRDM_ORIGEM_NUMERO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_SETOR_MOVPRDM_ORIGEM_MOVIMENTO: TStringField
      FieldName = 'PRDM_ORIGEM_MOVIMENTO'
      Origin = 'PRDM_ORIGEM_MOVIMENTO'
      Size = 30
    end
    object fdqryLISTA_SETOR_MOVPRDM_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'PRDM_DT_LANCAMENTO'
      Origin = 'PRDM_DT_LANCAMENTO'
    end
    object fdqryLISTA_SETOR_MOVPRDM_CUSTO_UN: TBCDField
      FieldName = 'PRDM_CUSTO_UN'
      Origin = 'PRDM_CUSTO_UN'
      Precision = 18
    end
    object fdqryLISTA_SETOR_MOVPRDM_CUSTO: TBCDField
      FieldName = 'PRDM_CUSTO'
      Origin = 'PRDM_CUSTO'
      Precision = 18
    end
    object fdqryLISTA_SETOR_MOVPRDM_USUARIO: TIntegerField
      FieldName = 'PRDM_USUARIO'
      Origin = 'PRDM_USUARIO'
    end
    object fdqryLISTA_SETOR_MOVPRDM_GRADE: TIntegerField
      FieldName = 'PRDM_GRADE'
      Origin = 'PRDM_GRADE'
    end
    object fdqryLISTA_SETOR_MOVPRDM_HISTORICO: TStringField
      FieldName = 'PRDM_HISTORICO'
      Origin = 'PRDM_HISTORICO'
      Size = 100
    end
    object fdqryLISTA_SETOR_MOVPRDM_CUSTO_DIA: TBCDField
      FieldName = 'PRDM_CUSTO_DIA'
      Origin = 'PRDM_CUSTO_DIA'
      Precision = 18
    end
    object fdqryLISTA_SETOR_MOVPRDM_CUSTO_DIA_TOTAL: TBCDField
      FieldName = 'PRDM_CUSTO_DIA_TOTAL'
      Origin = 'PRDM_CUSTO_DIA_TOTAL'
      Precision = 18
    end
    object fdqryLISTA_SETOR_MOVESTOQUE_ATUAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'ESTOQUE_ATUAL'
      Origin = 'ESTOQUE_ATUAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryLISTA_SETOR_MOVUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dsLISTA_SETOR_MOV: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_SETOR_MOV
    Left = 264
    Top = 653
  end
  object fdqryLISTA_AGENDAMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select     '
      '    tb_agendamento.agd_empresa,'
      '    (tb_agendamento.agd_id) as agd_id_age,'
      '    tb_agendamento.agd_cliente,'
      '    (tb_cliente.cli_rsocial_nome) as agd_caption,'
      '    ('#39#39') as agd_location,'
      '    tb_agendamento.agd_actualstart,'
      '    tb_agendamento.agd_actualfinish,'
      '    tb_agendamento.agd_resourceid,'
      '    tb_agendamento.agd_parentid,'
      '    tb_agendamento.agd_tempo_estimado,   '
      
        '    cast(tb_agendamento.agd_dt_agendamento || '#39' '#39' || tb_agendame' +
        'nto.agd_hr_agendamento as timestamp) as agd_start_age,'
      
        '    cast(tb_agendamento.agd_dt_agendamento || '#39' '#39' || (tb_agendam' +
        'ento.agd_hr_agendamento + (60 * tb_agendamento.agd_tempo_estimad' +
        'o)) as timestamp) as agd_finish,'
      '    tb_agendamento.agd_state,'
      '    tb_agendamento.agd_eventtype,'
      '    tb_agendamento.agd_labelcolor,'
      '    tb_agendamento.agd_message,'
      '    tb_agendamento.agd_options,'
      '    tb_agendamento.agd_recurrenceindex,'
      '    tb_agendamento.agd_recurrenceinfo,'
      '    tb_agendamento.agd_reminderdate,'
      '    tb_agendamento.agd_reminderminutesbeforestart,'
      '    tb_agendamento.agd_reminderresourcesdata,'
      '    tb_agendamento.agd_taskcompletefield,'
      '    tb_agendamento.agd_taskindexfield,'
      '    tb_agendamento.agd_tasklinksfield,'
      '    tb_agendamento.agd_taskstatusfield,'
      '    tb_agendamento.agd_tipo'
      'from tb_agendamento'
      
        '   left outer join tb_cliente on (tb_agendamento.agd_empresa = t' +
        'b_cliente.cli_empresa) and (tb_agendamento.agd_cliente = tb_clie' +
        'nte.cli_id)'
      'where '
      '   ('
      '      (tb_agendamento.agd_empresa = :agd_empresa)'
      '    and'
      '      (tb_agendamento.agd_origem_id = :agd_origem_id)'
      '    and'
      
        '      (tb_agendamento.agd_dt_agendamento between :dt_inicial and' +
        ' :dt_final)'
      '   )'
      
        'order by tb_agendamento.agd_dt_agendamento, tb_agendamento.agd_h' +
        'r_agendamento')
    Left = 440
    Top = 558
    ParamData = <
      item
        Name = 'AGD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'AGD_ORIGEM_ID'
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
    object fdqryLISTA_AGENDAMENTOAGD_EMPRESA: TIntegerField
      FieldName = 'AGD_EMPRESA'
      Origin = 'AGD_EMPRESA'
      Required = True
    end
    object fdqryLISTA_AGENDAMENTOAGD_ID_AGE: TIntegerField
      FieldName = 'AGD_ID_AGE'
      Origin = 'AGD_ID'
      Required = True
    end
    object fdqryLISTA_AGENDAMENTOAGD_CLIENTE: TIntegerField
      FieldName = 'AGD_CLIENTE'
      Origin = 'AGD_PACIENTE'
      Required = True
    end
    object fdqryLISTA_AGENDAMENTOAGD_CAPTION: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'AGD_CAPTION'
      Origin = 'PAC_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 255
    end
    object fdqryLISTA_AGENDAMENTOAGD_LOCATION: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'AGD_LOCATION'
      Origin = 'PRO_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 255
    end
    object fdqryLISTA_AGENDAMENTOAGD_ACTUALSTART: TIntegerField
      FieldName = 'AGD_ACTUALSTART'
      Origin = 'AGD_ACTUALSTART'
    end
    object fdqryLISTA_AGENDAMENTOAGD_ACTUALFINISH: TIntegerField
      FieldName = 'AGD_ACTUALFINISH'
      Origin = 'AGD_ACTUALFINISH'
    end
    object fdqryLISTA_AGENDAMENTOAGD_RESOURCEID: TIntegerField
      FieldName = 'AGD_RESOURCEID'
      Origin = 'AGD_RESOURCEID'
    end
    object fdqryLISTA_AGENDAMENTOAGD_PARENTID: TIntegerField
      FieldName = 'AGD_PARENTID'
      Origin = 'AGD_PARENTID'
    end
    object fdqryLISTA_AGENDAMENTOAGD_TEMPO_ESTIMADO: TIntegerField
      FieldName = 'AGD_TEMPO_ESTIMADO'
      Origin = 'AGD_TEMPO_ESTIMADO'
    end
    object fdqryLISTA_AGENDAMENTOAGD_START_AGE: TSQLTimeStampField
      AutoGenerateValue = arDefault
      FieldName = 'AGD_START_AGE'
      Origin = 'AGD_START_AGE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_AGENDAMENTOAGD_FINISH: TSQLTimeStampField
      AutoGenerateValue = arDefault
      FieldName = 'AGD_FINISH'
      Origin = 'AGD_FINISH'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_AGENDAMENTOAGD_STATE: TIntegerField
      FieldName = 'AGD_STATE'
      Origin = 'AGD_STATE'
    end
    object fdqryLISTA_AGENDAMENTOAGD_EVENTTYPE: TIntegerField
      FieldName = 'AGD_EVENTTYPE'
      Origin = 'AGD_EVENTTYPE'
    end
    object fdqryLISTA_AGENDAMENTOAGD_LABELCOLOR: TIntegerField
      FieldName = 'AGD_LABELCOLOR'
      Origin = 'AGD_LABELCOLOR'
    end
    object fdqryLISTA_AGENDAMENTOAGD_MESSAGE: TStringField
      FieldName = 'AGD_MESSAGE'
      Origin = 'AGD_MESSAGE'
      Size = 255
    end
    object fdqryLISTA_AGENDAMENTOAGD_OPTIONS: TIntegerField
      FieldName = 'AGD_OPTIONS'
      Origin = 'AGD_OPTIONS'
    end
    object fdqryLISTA_AGENDAMENTOAGD_RECURRENCEINDEX: TIntegerField
      FieldName = 'AGD_RECURRENCEINDEX'
      Origin = 'AGD_RECURRENCEINDEX'
    end
    object fdqryLISTA_AGENDAMENTOAGD_RECURRENCEINFO: TBlobField
      FieldName = 'AGD_RECURRENCEINFO'
      Origin = 'AGD_RECURRENCEINFO'
    end
    object fdqryLISTA_AGENDAMENTOAGD_REMINDERDATE: TSQLTimeStampField
      FieldName = 'AGD_REMINDERDATE'
      Origin = 'AGD_REMINDERDATE'
    end
    object fdqryLISTA_AGENDAMENTOAGD_REMINDERMINUTESBEFORESTART: TIntegerField
      FieldName = 'AGD_REMINDERMINUTESBEFORESTART'
      Origin = 'AGD_REMINDERMINUTESBEFORESTART'
    end
    object fdqryLISTA_AGENDAMENTOAGD_REMINDERRESOURCESDATA: TBlobField
      FieldName = 'AGD_REMINDERRESOURCESDATA'
      Origin = 'AGD_REMINDERRESOURCESDATA'
    end
    object fdqryLISTA_AGENDAMENTOAGD_TASKCOMPLETEFIELD: TIntegerField
      FieldName = 'AGD_TASKCOMPLETEFIELD'
      Origin = 'AGD_TASKCOMPLETEFIELD'
    end
    object fdqryLISTA_AGENDAMENTOAGD_TASKINDEXFIELD: TIntegerField
      FieldName = 'AGD_TASKINDEXFIELD'
      Origin = 'AGD_TASKINDEXFIELD'
    end
    object fdqryLISTA_AGENDAMENTOAGD_TASKLINKSFIELD: TBlobField
      FieldName = 'AGD_TASKLINKSFIELD'
      Origin = 'AGD_TASKLINKSFIELD'
    end
    object fdqryLISTA_AGENDAMENTOAGD_TASKSTATUSFIELD: TIntegerField
      FieldName = 'AGD_TASKSTATUSFIELD'
      Origin = 'AGD_TASKSTATUSFIELD'
    end
    object fdqryLISTA_AGENDAMENTOAGD_TIPO: TStringField
      FieldName = 'AGD_TIPO'
      Origin = 'AGD_TIPO'
      Size = 1
    end
  end
  object dsLISTA_AGENDAMENTO: TDataSource
    DataSet = fdqryLISTA_AGENDAMENTO
    Left = 440
    Top = 605
  end
  object fdqryREL_SEM_MOVIMENTACAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select distinct '
      '    tb_prod_grupo.pgru_descricao,'
      '    tb_prod_marca.pmar_descricao,'
      '    tb_produto.prd_id,'
      '    tb_produto.prd_status,'
      '    tb_produto.prd_grupo,'
      '    tb_produto.prd_marca,'
      '    tb_produto.prd_cod_filial,'
      
        '    coalesce(tb_produto.prd_cod_atacado,tb_produto.prd_id) as pr' +
        'd_cod_atacado,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_un_venda,'
      '    tb_produto.prd_qtde_caixa,'
      '    tb_produto.prd_estoque_minimo,'
      '    tb_produto.prd_preco_custo,'
      '    tb_produto.prd_preco_custo_armol,'
      '    tb_produto.prd_lucro,'
      '    tb_produto.prd_preco_venda,'
      '    tb_produto.prd_caixa_master,'
      '    tb_produto.prd_un_compra,'
      '    tb_produto.prd_qtde_armol,'
      '    tb_produto.prd_exportar,'
      '    tb_produto.prd_ncm,'
      '    tb_produto.prd_referencia,'
      '    tb_produto.prd_estoque,'
      '    tb_produto.prd_estoque_nf,'
      '    tb_produto_tributo.prdt_icms_cst,'
      '    tb_produto_tributo.prdt_icms_aliq,'
      '    (select first 1'
      '     tb_produto_movimento_nf.pmnf_dt_movimento'
      '     from tb_produto_movimento_nf'
      '     where'
      '        (tb_produto_movimento_nf.pmnf_empresa = :prd_empresa)'
      '      and'
      
        '        (tb_produto_movimento_nf.pmnf_dt_movimento <= :data_inic' +
        'ial)'
      '      and'
      
        '        (tb_produto_movimento_nf.pmnf_produto = tb_produto.prd_i' +
        'd)'
      '      and'
      
        '        ((tb_produto_movimento_nf.pmnf_tipo = '#39'ENT'#39') or (tb_prod' +
        'uto_movimento_nf.pmnf_tipo = '#39'SAI'#39'))'
      '      order by tb_produto_movimento_nf.pmnf_dt_movimento desc'
      '    ) as ultima_data_nf,'
      '    (select first 1'
      '     tb_produto_movimento.prdm_dt_movimento'
      '     from tb_produto_movimento'
      '     where'
      '        (tb_produto_movimento.prdm_empresa = :prd_empresa)'
      '      and'
      
        '        (tb_produto_movimento.prdm_dt_movimento <= :data_inicial' +
        ')'
      '      and'
      '        (tb_produto_movimento.prdm_produto = tb_produto.prd_id)'
      '      and'
      
        '        ((tb_produto_movimento.prdm_tipo = '#39'ENT'#39') or (tb_produto' +
        '_movimento.prdm_tipo = '#39'SAI'#39'))'
      '      order by tb_produto_movimento.prdm_dt_movimento desc'
      '    ) as ultima_data_dep'
      'from tb_produto'
      
        '   left outer join tb_prod_grupo on (tb_produto.prd_grupo = tb_p' +
        'rod_grupo.pgru_id) and (tb_produto.prd_empresa = tb_prod_grupo.p' +
        'gru_empresa)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_marca = tb_p' +
        'rod_marca.pmar_id) and (tb_produto.prd_empresa = tb_prod_marca.p' +
        'mar_empresa)'
      
        '   left outer join tb_produto_tributo on (tb_produto.prd_empresa' +
        ' = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_' +
        'produto_tributo.prdt_produto)'
      'where'
      '   (tb_produto.prd_empresa = :prd_empresa)'
      ' and'
      '   (tb_produto.prd_status = '#39'A'#39')'
      ' and'
      
        '   not (tb_produto.prd_id in (select tb_produto_movimento_nf.pmn' +
        'f_produto from tb_produto_movimento_nf'
      '                              where'
      
        '                                  (tb_produto_movimento_nf.pmnf_' +
        'empresa = :prd_empresa)'
      '                                and'
      
        '                                  (tb_produto_movimento_nf.pmnf_' +
        'dt_movimento between :data_inicial and :data_final)'
      '                                and'
      
        '                                  ((tb_produto_movimento_nf.pmnf' +
        '_tipo = '#39'ENT'#39')'
      '                                or'
      
        '                                  (tb_produto_movimento_nf.pmnf_' +
        'tipo = '#39'SAI'#39'))'
      '                             ))'
      ' and'
      
        '   not (tb_produto.prd_id in (select tb_produto_movimento.prdm_p' +
        'roduto from tb_produto_movimento'
      '                              where'
      
        '                                  (tb_produto_movimento.prdm_emp' +
        'resa = :prd_empresa)'
      '                                and'
      
        '                                  (tb_produto_movimento.prdm_dt_' +
        'movimento between :data_inicial and :data_final)'
      '                                and'
      
        '                                  ((tb_produto_movimento.prdm_ti' +
        'po = '#39'ENT'#39')'
      '                                or'
      
        '                                  (tb_produto_movimento.prdm_tip' +
        'o = '#39'SAI'#39'))'
      '                             ))')
    Left = 992
    Top = 412
    ParamData = <
      item
        Name = 'PRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DATA_INICIAL'
        DataType = ftTimeStamp
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftTimeStamp
        ParamType = ptInput
      end>
    object fdqryREL_SEM_MOVIMENTACAOPGRU_DESCRICAO: TStringField
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      Size = 100
    end
    object fdqryREL_SEM_MOVIMENTACAOPMAR_DESCRICAO: TStringField
      FieldName = 'PMAR_DESCRICAO'
      Origin = 'PMAR_DESCRICAO'
      Size = 100
    end
    object fdqryREL_SEM_MOVIMENTACAOPRD_ID: TIntegerField
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_SEM_MOVIMENTACAOPRD_STATUS: TStringField
      FieldName = 'PRD_STATUS'
      Origin = 'PRD_STATUS'
      Size = 1
    end
    object fdqryREL_SEM_MOVIMENTACAOPRD_GRUPO: TIntegerField
      FieldName = 'PRD_GRUPO'
      Origin = 'PRD_GRUPO'
    end
    object fdqryREL_SEM_MOVIMENTACAOPRD_MARCA: TIntegerField
      FieldName = 'PRD_MARCA'
      Origin = 'PRD_MARCA'
    end
    object fdqryREL_SEM_MOVIMENTACAOPRD_COD_FILIAL: TStringField
      FieldName = 'PRD_COD_FILIAL'
      Origin = 'PRD_COD_FILIAL'
    end
    object fdqryREL_SEM_MOVIMENTACAOPRD_COD_ATACADO: TStringField
      FieldName = 'PRD_COD_ATACADO'
      Origin = 'PRD_COD_ATACADO'
    end
    object fdqryREL_SEM_MOVIMENTACAOPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 120
    end
    object fdqryREL_SEM_MOVIMENTACAOPRD_UN_VENDA: TStringField
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 3
    end
    object fdqryREL_SEM_MOVIMENTACAOPRD_QTDE_CAIXA: TBCDField
      FieldName = 'PRD_QTDE_CAIXA'
      Origin = 'PRD_QTDE_CAIXA'
      Precision = 18
      Size = 2
    end
    object fdqryREL_SEM_MOVIMENTACAOPRD_ESTOQUE_MINIMO: TIntegerField
      FieldName = 'PRD_ESTOQUE_MINIMO'
      Origin = 'PRD_ESTOQUE_MINIMO'
    end
    object fdqryREL_SEM_MOVIMENTACAOPRD_PRECO_CUSTO: TBCDField
      FieldName = 'PRD_PRECO_CUSTO'
      Origin = 'PRD_PRECO_CUSTO'
      Precision = 18
    end
    object fdqryREL_SEM_MOVIMENTACAOPRD_PRECO_CUSTO_ARMOL: TBCDField
      FieldName = 'PRD_PRECO_CUSTO_ARMOL'
      Origin = 'PRD_PRECO_CUSTO_ARMOL'
      Precision = 18
    end
    object fdqryREL_SEM_MOVIMENTACAOPRD_LUCRO: TBCDField
      FieldName = 'PRD_LUCRO'
      Origin = 'PRD_LUCRO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_SEM_MOVIMENTACAOPRD_PRECO_VENDA: TBCDField
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      Precision = 18
    end
    object fdqryREL_SEM_MOVIMENTACAOPRD_CAIXA_MASTER: TBCDField
      FieldName = 'PRD_CAIXA_MASTER'
      Origin = 'PRD_CAIXA_MASTER'
      Precision = 18
      Size = 2
    end
    object fdqryREL_SEM_MOVIMENTACAOPRD_UN_COMPRA: TStringField
      FieldName = 'PRD_UN_COMPRA'
      Origin = 'PRD_UN_COMPRA'
      Size = 3
    end
    object fdqryREL_SEM_MOVIMENTACAOPRD_QTDE_ARMOL: TBCDField
      FieldName = 'PRD_QTDE_ARMOL'
      Origin = 'PRD_QTDE_ARMOL'
      Precision = 18
      Size = 2
    end
    object fdqryREL_SEM_MOVIMENTACAOPRD_EXPORTAR: TStringField
      FieldName = 'PRD_EXPORTAR'
      Origin = 'PRD_EXPORTAR'
      Size = 1
    end
    object fdqryREL_SEM_MOVIMENTACAOPRD_NCM: TStringField
      FieldName = 'PRD_NCM'
      Origin = 'PRD_NCM'
      Size = 8
    end
    object fdqryREL_SEM_MOVIMENTACAOPRD_REFERENCIA: TStringField
      FieldName = 'PRD_REFERENCIA'
      Origin = 'PRD_REFERENCIA'
    end
    object fdqryREL_SEM_MOVIMENTACAOPRDT_ICMS_CST: TStringField
      FieldName = 'PRDT_ICMS_CST'
      Origin = 'PRDT_ICMS_CST'
      Size = 2
    end
    object fdqryREL_SEM_MOVIMENTACAOPRDT_ICMS_ALIQ: TBCDField
      FieldName = 'PRDT_ICMS_ALIQ'
      Origin = 'PRDT_ICMS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryREL_SEM_MOVIMENTACAOULTIMA_DATA_NF: TDateField
      FieldName = 'ULTIMA_DATA_NF'
      Origin = 'ULTIMA_DATA_NF'
    end
    object fdqryREL_SEM_MOVIMENTACAOULTIMA_DATA_DEP: TDateField
      FieldName = 'ULTIMA_DATA_DEP'
      Origin = 'ULTIMA_DATA_DEP'
    end
    object fdqryREL_SEM_MOVIMENTACAOPRD_ESTOQUE: TBCDField
      FieldName = 'PRD_ESTOQUE'
      Origin = 'PRD_ESTOQUE'
      Precision = 18
    end
    object fdqryREL_SEM_MOVIMENTACAOPRD_ESTOQUE_NF: TBCDField
      FieldName = 'PRD_ESTOQUE_NF'
      Origin = 'PRD_ESTOQUE_NF'
      Precision = 18
    end
  end
  object fdqryLISTA_CONSULTA_IMENDES: TFDQuery
    FieldOptions.UpdatePersistent = True
    FilterOptions = [foCaseInsensitive]
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    FetchOptions.AssignedValues = [evRecsMax]
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select'
      
        '    (select first 1 tb_prod_codigo_barras.prdc_cod_barras from t' +
        'b_prod_codigo_barras   '
      
        '        where  (tb_prod_codigo_barras.prdc_produto = tb_produto.' +
        'prd_id)'
      '           order by prdc_principal desc'
      '     ) as prd_cod_barras,'
      '    tb_produto.prd_status,'
      '    tb_produto.prd_id,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_un_venda,'
      '    tb_produto.prd_tipo_produto,'
      '    tb_prod_grupo.pgru_descricao,'
      '    tb_prod_sub_grupo.psgr_descricao,    '
      '    tb_prod_marca.pmar_descricao,'
      '    tb_produto.prd_ncm,'
      '    tb_produto.prd_status_consulta_imendes,'
      '    tb_produto.prd_codigo_imendes, '
      '    tb_produto_tributo.prdt_cest,'
      '    tb_produto_tributo.prdt_pis_cst_ent,'
      '    tb_produto_tributo.prdt_pis_cst_sai,'
      '    tb_produto_tributo.prdt_pis_aliq_sai,'
      '    tb_produto_tributo.prdt_confins_aliq_sai,'
      '    tb_produto_tributo.prdt_pis_aliq_ent,'
      '    tb_produto_tributo.prdt_confins_aliq_ent,'
      '    tb_produto_tributo.prdt_pis_nat,'
      '    tb_produto_tributo.prdt_ipi_cst,'
      '    tb_produto_tributo.prdt_ipi_cst_ent,'
      '    tb_produto_tributo.prdt_ipi_aliq,'
      '    tb_produto_tributo.prdt_ipi_enq,'
      '    tb_produto_tributo.prdt_icms_origem,'
      '    tb_produto_tributo.prdt_icms_cst,'
      '    tb_produto_tributo.prdt_icms_aliq,'
      '    tb_produto_tributo.prdt_icms_csosn,'
      '    tb_produto_tributo.prdt_dif_aliq,'
      '    tb_produto_tributo.prdt_cod_benef,'
      '    tb_produto_tributo.prdt_icms_red_bc,'
      '    tb_produto_tributo.prdt_fcp_aliq,'
      '    tb_produto_tributo.prdt_icms_st_red_bc,'
      '    tb_produto_tributo.prdt_icms_st_aliq,'
      '    tb_produto_tributo.prdt_amparo_legal_imendes,'
      '    tb_ncm.ncm_status'
      'from tb_produto'
      
        '   left outer join tb_empresa on (tb_produto.prd_empresa = tb_em' +
        'presa.emp_id) '
      
        '   left outer join tb_prod_grupo on (tb_produto.prd_grupo = tb_p' +
        'rod_grupo.pgru_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_marca = tb_p' +
        'rod_marca.pmar_id) '
      
        '   left outer join tb_prod_sub_grupo on (tb_produto.prd_subgrupo' +
        ' = tb_prod_sub_grupo.psgr_id) '
      
        '   left outer join tb_produto_tributo on (:prd_empresa = tb_prod' +
        'uto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_produto_tr' +
        'ibuto.prdt_produto)'
      
        '   left outer join tb_ncm on (tb_ncm.ncm_codigo = tb_produto.prd' +
        '_ncm)'
      'where '
      '  (tb_produto.prd_controle_imendes = :prd_controle_imendes)'
      'order by tb_produto.prd_descricao ')
    Left = 624
    Top = 520
    ParamData = <
      item
        Name = 'PRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRD_CONTROLE_IMENDES'
        DataType = ftLargeint
        ParamType = ptInput
      end>
    object fdqryLISTA_CONSULTA_IMENDESPRD_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PRD_STATUS'
      Origin = 'PRD_STATUS'
      Size = 1
    end
    object fdqryLISTA_CONSULTA_IMENDESPRD_ID: TIntegerField
      DisplayLabel = 'ID'
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONSULTA_IMENDESPRD_COD_BARRAS: TStringField
      DisplayLabel = 'C'#243'digo Barras'
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
    end
    object fdqryLISTA_CONSULTA_IMENDESPRD_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_CONSULTA_IMENDESPRD_UN_VENDA: TStringField
      DisplayLabel = 'Unidade'
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 6
    end
    object fdqryLISTA_CONSULTA_IMENDESPRD_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'PRD_TIPO_PRODUTO'
      Origin = 'PRD_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryLISTA_CONSULTA_IMENDESPGRU_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Grupo'
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_CONSULTA_IMENDESPSGR_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Sub Grupo'
      FieldName = 'PSGR_DESCRICAO'
      Origin = 'PSGR_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_CONSULTA_IMENDESPMAR_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Marca'
      FieldName = 'PMAR_DESCRICAO'
      Origin = 'PMAR_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_CONSULTA_IMENDESPRD_NCM: TStringField
      DisplayLabel = 'NCM'
      FieldName = 'PRD_NCM'
      Origin = 'PRD_NCM'
      Size = 10
    end
    object fdqryLISTA_CONSULTA_IMENDESPRD_NCM_NOVO: TStringField
      DisplayLabel = '(*) NCM'
      FieldKind = fkInternalCalc
      FieldName = 'PRD_NCM_NOVO'
      Size = 10
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_CEST: TStringField
      DisplayLabel = 'CEST'
      FieldName = 'PRDT_CEST'
      Origin = 'PRDT_CEST'
      Size = 7
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_CEST_NOVO: TStringField
      DisplayLabel = '(*) CEST'
      FieldKind = fkInternalCalc
      FieldName = 'PRDT_CEST_NOVO'
      Size = 10
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_PIS_CST_ENT: TStringField
      DisplayLabel = 'CST PIS/COFINS Entrada'
      FieldName = 'PRDT_PIS_CST_ENT'
      Origin = 'PRDT_PIS_CST_ENT'
      Size = 2
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_PIS_CST_ENT_NOVO: TStringField
      DisplayLabel = '(*) CST PIS/COFINS Entrada'
      FieldKind = fkInternalCalc
      FieldName = 'PRDT_PIS_CST_ENT_NOVO'
      Size = 10
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_PIS_CST_SAI: TStringField
      DisplayLabel = 'CST PIS/COFINS Sa'#237'da'
      FieldName = 'PRDT_PIS_CST_SAI'
      Origin = 'PRDT_PIS_CST_SAI'
      Size = 2
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_PIS_CST_SAI_NOVO: TStringField
      DisplayLabel = '(*) CST PIS/COFINS Sa'#237'da'
      FieldKind = fkInternalCalc
      FieldName = 'PRDT_PIS_CST_SAI_NOVO'
      Size = 10
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_PIS_ALIQ_SAI: TBCDField
      DisplayLabel = 'PIS ALIQ Sa'#237'da'
      FieldName = 'PRDT_PIS_ALIQ_SAI'
      Origin = 'PRDT_PIS_ALIQ_SAI'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_PIS_ALIQ_SAI_NOVO: TCurrencyField
      DisplayLabel = '(*) PIS ALIQ Sa'#237'da'
      FieldKind = fkInternalCalc
      FieldName = 'PRDT_PIS_ALIQ_SAI_NOVO'
      DisplayFormat = ',0.00'
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_CONFINS_ALIQ_SAI: TBCDField
      DisplayLabel = 'COFINS ALIQ Sa'#237'da'
      FieldName = 'PRDT_CONFINS_ALIQ_SAI'
      Origin = 'PRDT_CONFINS_ALIQ_SAI'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_CONFINS_ALIQ_SAI_NOVO: TCurrencyField
      DisplayLabel = '(*) COFINS ALIQ Sa'#237'da'
      FieldKind = fkInternalCalc
      FieldName = 'PRDT_CONFINS_ALIQ_SAI_NOVO'
      DisplayFormat = ',0.00'
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_PIS_ALIQ_ENT: TBCDField
      DisplayLabel = 'PIS ALIQ Ent.'
      FieldName = 'PRDT_PIS_ALIQ_ENT'
      Origin = 'PRDT_PIS_ALIQ_ENT'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_PIS_ALIQ_ENT_NOVO: TCurrencyField
      DisplayLabel = '(*) PIS ALIQ Ent.'
      FieldKind = fkInternalCalc
      FieldName = 'PRDT_PIS_ALIQ_ENT_NOVO'
      DisplayFormat = ',0.00'
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_CONFINS_ALIQ_ENT: TBCDField
      DisplayLabel = 'COFINS ALIQ Ent.'
      FieldName = 'PRDT_CONFINS_ALIQ_ENT'
      Origin = 'PRDT_CONFINS_ALIQ_ENT'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_CONFINS_ALIQ_ENT_NOVO: TCurrencyField
      DisplayLabel = '(*) COFINS ALIQ Ent.'
      FieldKind = fkInternalCalc
      FieldName = 'PRDT_CONFINS_ALIQ_ENT_NOVO'
      DisplayFormat = ',0.00'
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_PIS_NAT: TStringField
      DisplayLabel = 'Nat. PIS/COFINS'
      FieldName = 'PRDT_PIS_NAT'
      Origin = 'PRDT_PIS_NAT'
      Size = 3
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_PIS_NAT_NOVO: TStringField
      DisplayLabel = '(*) Nat. PIS/COFINS'
      FieldKind = fkInternalCalc
      FieldName = 'PRDT_PIS_NAT_NOVO'
      Size = 10
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_IPI_CST: TStringField
      DisplayLabel = 'CST IPI'
      FieldName = 'PRDT_IPI_CST'
      Origin = 'PRDT_IPI_CST'
      Size = 2
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_IPI_CST_NOVO: TStringField
      DisplayLabel = '(*) CST IPI'
      FieldKind = fkInternalCalc
      FieldName = 'PRDT_IPI_CST_NOVO'
      Size = 10
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_IPI_CST_ENT: TStringField
      DisplayLabel = 'CST IPI Entrada'
      FieldName = 'PRDT_IPI_CST_ENT'
      Origin = 'PRDT_IPI_CST_ENT'
      Size = 2
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_IPI_CST_ENT_NOVO: TStringField
      DisplayLabel = '(*) CST IPI Entrada'
      FieldKind = fkInternalCalc
      FieldName = 'PRDT_IPI_CST_ENT_NOVO'
      Size = 10
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_IPI_ALIQ: TBCDField
      DisplayLabel = 'Aliq. IPI'
      FieldName = 'PRDT_IPI_ALIQ'
      Origin = 'PRDT_IPI_ALIQ'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_IPI_ALIQ_NOVO: TCurrencyField
      DisplayLabel = '(*) Aliq. IPI'
      FieldKind = fkInternalCalc
      FieldName = 'PRDT_IPI_ALIQ_NOVO'
      DisplayFormat = ',0.00'
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_IPI_ENQ: TStringField
      DisplayLabel = 'IPI Enq.'
      FieldName = 'PRDT_IPI_ENQ'
      Origin = 'PRDT_IPI_ENQ'
      Size = 3
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_IPI_ENQ_NOVO: TStringField
      DisplayLabel = '(*) IPI Enq.'
      FieldKind = fkInternalCalc
      FieldName = 'PRDT_IPI_ENQ_NOVO'
      Size = 10
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_ICMS_ORIGEM: TStringField
      DisplayLabel = 'ICMS Origem'
      FieldName = 'PRDT_ICMS_ORIGEM'
      Origin = 'PRDT_ICMS_ORIGEM'
      Size = 1
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_ICMS_ORIGEM_NOVO: TStringField
      DisplayLabel = '(*) ICMS Origem'
      FieldKind = fkInternalCalc
      FieldName = 'PRDT_ICMS_ORIGEM_NOVO'
      Size = 10
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_ICMS_CST: TStringField
      DisplayLabel = 'CST'
      FieldName = 'PRDT_ICMS_CST'
      Origin = 'PRDT_ICMS_CST'
      Size = 2
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_ICMS_CST_NOVO: TStringField
      DisplayLabel = '(*) CST'
      FieldKind = fkInternalCalc
      FieldName = 'PRDT_ICMS_CST_NOVO'
      Size = 10
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_ICMS_ALIQ: TBCDField
      DisplayLabel = 'ICMS Aliq'
      FieldName = 'PRDT_ICMS_ALIQ'
      Origin = 'PRDT_ICMS_ALIQ'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_ICMS_ALIQ_NOVO: TCurrencyField
      DisplayLabel = '(*) ICMS Aliq'
      FieldKind = fkInternalCalc
      FieldName = 'PRDT_ICMS_ALIQ_NOVO'
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_ICMS_CSOSN: TStringField
      DisplayLabel = 'CSOSN'
      FieldName = 'PRDT_ICMS_CSOSN'
      Origin = 'PRDT_ICMS_CSOSN'
      Size = 4
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_ICMS_CSOSN_NOVO: TStringField
      DisplayLabel = '(*) CSOSN'
      FieldKind = fkInternalCalc
      FieldName = 'PRDT_ICMS_CSOSN_NOVO'
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_DIF_ALIQ: TBCDField
      DisplayLabel = 'Dif. Aliq'
      FieldName = 'PRDT_DIF_ALIQ'
      Origin = 'PRDT_DIF_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_DIF_ALIQ_NOVO: TCurrencyField
      DisplayLabel = '(*) Dif. Aliq'
      FieldKind = fkInternalCalc
      FieldName = 'PRDT_DIF_ALIQ_NOVO'
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_COD_BENEF: TStringField
      DisplayLabel = 'C'#243'digo Benef'#237'cio'
      FieldName = 'PRDT_COD_BENEF'
      Origin = 'PRDT_COD_BENEF'
      Size = 10
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_COD_BENEF_NOVO: TStringField
      DisplayLabel = '(*) C'#243'digo Benef'#237'cio'
      FieldKind = fkInternalCalc
      FieldName = 'PRDT_COD_BENEF_NOVO'
      Size = 10
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_ICMS_RED_BC: TBCDField
      DisplayLabel = 'Red. BC ICMS'
      FieldName = 'PRDT_ICMS_RED_BC'
      Origin = 'PRDT_ICMS_RED_BC'
      DisplayFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_ICMS_RED_BC_NOVO: TCurrencyField
      DisplayLabel = '(*) Red. BC ICMS'
      FieldKind = fkInternalCalc
      FieldName = 'PRDT_ICMS_RED_BC_NOVO'
      DisplayFormat = ',0.00'
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_FCP_ALIQ: TBCDField
      DisplayLabel = 'FCP(%)'
      FieldName = 'PRDT_FCP_ALIQ'
      Origin = 'PRDT_FCP_ALIQ'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_FCP_ALIQ_NOVO: TCurrencyField
      DisplayLabel = '(*) FCP(%)'
      FieldKind = fkInternalCalc
      FieldName = 'PRDT_FCP_ALIQ_NOVO'
      DisplayFormat = ',0.00'
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_ICMS_ST_RED_BC: TBCDField
      DisplayLabel = 'Red. BC ST'
      FieldName = 'PRDT_ICMS_ST_RED_BC'
      Origin = 'PRDT_ICMS_ST_RED_BC'
      DisplayFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_ICMS_ST_RED_BC_NOVO: TCurrencyField
      DisplayLabel = 'Red. BC ST'
      FieldKind = fkInternalCalc
      FieldName = 'PRDT_ICMS_ST_RED_BC_NOVO'
      DisplayFormat = ',0.00##'
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_ICMS_ST_ALIQ: TBCDField
      DisplayLabel = 'Aliq. ST'
      FieldName = 'PRDT_ICMS_ST_ALIQ'
      Origin = 'PRDT_ICMS_ST_ALIQ'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_ICMS_ST_ALIQ_NOVO: TCurrencyField
      DisplayLabel = '(*) Aliq. ST'
      FieldKind = fkInternalCalc
      FieldName = 'PRDT_ICMS_ST_ALIQ_NOVO'
      DisplayFormat = ',0.00'
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_AMPARO_LEGAL_IMENDES: TBlobField
      DisplayLabel = 'Amparo Legal iMendes'
      FieldName = 'PRDT_AMPARO_LEGAL_IMENDES'
      Origin = 'PRDT_AMPARO_LEGAL_IMENDES'
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_AMPARO_LEGAL_IMENDES_NOVO: TBlobField
      DisplayLabel = '(*) Amparo Legal iMendes'
      FieldKind = fkInternalCalc
      FieldName = 'PRDT_AMPARO_LEGAL_IMENDES_NOVO'
    end
    object fdqryLISTA_CONSULTA_IMENDESNCM_STATUS: TStringField
      FieldName = 'NCM_STATUS'
      Origin = 'NCM_STATUS'
      Size = 1
    end
    object fdqryLISTA_CONSULTA_IMENDESPRD_STATUS_CONSULTA_IMENDES: TStringField
      DisplayLabel = 'Status Consulta iMendes'
      FieldName = 'PRD_STATUS_CONSULTA_IMENDES'
      Origin = 'PRD_STATUS_CONSULTA_IMENDES'
      Size = 2000
    end
    object fdqryLISTA_CONSULTA_IMENDESPRD_CODIGO_IMENDES: TIntegerField
      DisplayLabel = 'C'#243'digo iMendes'
      FieldName = 'PRD_CODIGO_IMENDES'
      Origin = 'PRD_CODIGO_IMENDES'
    end
  end
  object dsLISTA_CONSULTA_IMENDES: TDataSource
    DataSet = fdqryLISTA_CONSULTA_IMENDES
    Left = 624
    Top = 568
  end
  object fdqryLISTA_PRODUTO_ANALISE: TFDQuery
    FieldOptions.UpdatePersistent = True
    FilterOptions = [foCaseInsensitive]
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    FetchOptions.AssignedValues = [evMode]
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select DISTINCT'
      '    tb_produto.prd_empresa,'
      '    tb_produto.prd_id,'
      '    tb_produto.prd_referencia,'
      '    tb_produto.prd_codigo,'
      '    tb_produto.prd_status,'
      '    tb_produto.prd_tipo_produto,'
      
        '    (select first 1 tb_prod_codigo_barras.prdc_cod_barras from t' +
        'b_prod_codigo_barras   '
      
        '        where (tb_prod_codigo_barras.prdc_produto = tb_produto.p' +
        'rd_id)'
      '           and (tb_prod_codigo_barras.prdc_principal =  '#39'S'#39')'
      '     ) as prd_cod_barras,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_un_venda,'
      '    tb_produto.prd_un_compra,'
      '    tb_produto.prd_preco_custo,'
      '    tb_produto.prd_preco_custo_liq,'
      '    tb_produto.prd_preco_venda,'
      '    tb_produto.prd_selecionado,'
      '    tb_produto.prd_fracionado,'
      '    cast(:dias as Integer) as dias_comprar,'
      
        '    (cast(:dt_final as Date) - cast(:dt_inicial as Date)) as dia' +
        's_diferenca, '
      
        '    case :QualEstoque when '#39'C'#39' then (select coalesce (custo_medi' +
        'o, 0) from sp_produto_custo_medio_nf (:prd_empresa, tb_produto.p' +
        'rd_id, :data))'
      
        '                      when '#39'I'#39' then (select coalesce (custo_medi' +
        'o, 0) from sp_produto_custo_medio (:prd_empresa, tb_produto.prd_' +
        'id, :data))'
      
        '    end as prd_custo_medio,                                     ' +
        '                                                                ' +
        '                    '
      
        '    case :QualEstoque when '#39'C'#39' then (select coalesce (produto_es' +
        'toque, 0) from sp_produto_estoque_nf (:prd_empresa, tb_produto.p' +
        'rd_id, :data))'
      
        '                      when '#39'I'#39' then (select coalesce (produto_es' +
        'toque, 0) from sp_produto_estoque (:prd_empresa, tb_produto.prd_' +
        'id, :data))'
      '    end as prd_estoque,'
      '    (select'
      
        '        coalesce(sum(coalesce(tb_pedido_venda_item.pevi_qtde_est' +
        'oque, 0)), 0) as qtde_vendida'
      '    from tb_pedido_venda_item'
      
        '       left outer join tb_pedido_venda on (tb_pedido_venda_item.' +
        'pevi_empresa = tb_pedido_venda.pev_empresa) and (tb_pedido_venda' +
        '_item.pevi_pedido_venda = tb_pedido_venda.pev_id)'
      '    where'
      
        '          (tb_pedido_venda_item.pevi_empresa = tb_produto.prd_em' +
        'presa)'
      '       and '
      
        '          (tb_pedido_venda_item.pevi_produto = tb_produto.prd_id' +
        ')'
      '        and '
      '          (tb_pedido_venda.pev_status = '#39'F'#39')'
      '       and '
      
        '          (tb_pedido_venda.pev_dt_faturamento between :dt_inicia' +
        'l and :dt_final)'
      '     ) as qtde_vendida '
      'from tb_produto'
      
        'inner join tb_produto_custo on tb_produto_custo.prdc_produto = t' +
        'b_produto.prd_id'
      'where'
      '   ('
      ''
      '      (tb_produto.prd_status <> '#39'I'#39')'
      '    )'
      '      and'
      
        '                 (                                              ' +
        '          '
      
        '                   ((coalesce(:pFornecedor, 0) > 0) and (tb_prod' +
        'uto_custo.prdc_fornecedor = :pFornecedor))'
      '                   or'
      
        '                   ((coalesce(:pFornecedor, 0) = 0) and (coalesc' +
        'e(tb_produto_custo.prdc_fornecedor, 0) >= 0))'
      '                 )'
      ''
      'order by tb_produto.prd_descricao ')
    Left = 995
    Top = 464
    ParamData = <
      item
        Name = 'DIAS'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DT_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DT_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'QUALESTOQUE'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 1
      end
      item
        Name = 'PRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATA'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'PFORNECEDOR'
        DataType = ftLargeint
        ParamType = ptInput
      end>
    object fdqryLISTA_PRODUTO_ANALISEPRD_EMPRESA: TIntegerField
      FieldName = 'PRD_EMPRESA'
      Origin = 'PRD_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_ANALISEPRD_ID: TIntegerField
      DisplayLabel = 'ID'
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_ANALISEPRD_CODIGO: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PRD_CODIGO'
      Origin = 'PRD_CODIGO'
    end
    object fdqryLISTA_PRODUTO_ANALISEPRD_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PRD_STATUS'
      Origin = 'PRD_STATUS'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ANALISEPRD_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'PRD_TIPO_PRODUTO'
      Origin = 'PRD_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ANALISEPRD_COD_BARRAS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo Barras'
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PRODUTO_ANALISEPRD_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o do Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_PRODUTO_ANALISEPRD_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'PRD_SELECIONADO'
      Origin = 'PRD_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ANALISEPRD_ESTOQUE: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Estoque'
      FieldName = 'PRD_ESTOQUE'
      Origin = 'PRD_ESTOQUE'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_ANALISEPRD_FRACIONADO: TStringField
      FieldName = 'PRD_FRACIONADO'
      Origin = 'PRD_FRACIONADO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ANALISEPRD_CUSTO_MEDIO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Custo M'#233'dio'
      FieldName = 'PRD_CUSTO_MEDIO'
      Origin = 'PRD_CUSTO_MEDIO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_ANALISEQTDE_VENDIDA: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Qtde Vendida'
      FieldName = 'QTDE_VENDIDA'
      Origin = 'QTDE_VENDIDA'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_ANALISEDIAS_DIFERENCA: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dias Analisados'
      FieldName = 'DIAS_DIFERENCA'
      Origin = 'DIAS_DIFERENCA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PRODUTO_ANALISEFC_MEDIA_DIARIA: TCurrencyField
      DisplayLabel = 'M'#233'dia Di'#225'ria'
      FieldKind = fkInternalCalc
      FieldName = 'FC_MEDIA_DIARIA'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
    end
    object fdqryLISTA_PRODUTO_ANALISEDIAS_COMPRAR: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dias Comprar'
      FieldName = 'DIAS_COMPRAR'
      Origin = 'DIAS_COMPRAR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PRODUTO_ANALISEFC_QTDE_COMPRAR: TCurrencyField
      DisplayLabel = 'Qtde Comprar'
      FieldKind = fkInternalCalc
      FieldName = 'FC_QTDE_COMPRAR'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
    end
    object fdqryLISTA_PRODUTO_ANALISEPRD_PRECO_VENDA: TFMTBCDField
      DisplayLabel = 'Pre'#231'o Venda'
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_ANALISEPRD_UN_VENDA: TStringField
      DisplayLabel = 'Unid.'
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 3
    end
    object fdqryLISTA_PRODUTO_ANALISEFC_QTDE_DIAS: TCurrencyField
      DisplayLabel = 'Qtde Previsto'
      FieldKind = fkInternalCalc
      FieldName = 'FC_QTDE_DIAS'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
    end
    object fdqryLISTA_PRODUTO_ANALISEPRD_PRECO_CUSTO: TFMTBCDField
      DisplayLabel = 'Pre'#231'o Custo'
      FieldName = 'PRD_PRECO_CUSTO'
      Origin = 'PRD_PRECO_CUSTO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_ANALISEPRD_REFERENCIA: TStringField
      FieldName = 'PRD_REFERENCIA'
      Origin = 'PRD_REFERENCIA'
    end
    object fdqryLISTA_PRODUTO_ANALISEPRD_UN_COMPRA: TStringField
      FieldName = 'PRD_UN_COMPRA'
      Origin = 'PRD_UN_COMPRA'
      Size = 6
    end
    object fdqryLISTA_PRODUTO_ANALISEPRD_PRECO_CUSTO_LIQ: TFMTBCDField
      DisplayLabel = 'Pre'#231'o de Compra'
      FieldName = 'PRD_PRECO_CUSTO_LIQ'
      Origin = 'PRD_PRECO_CUSTO_LIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_ANALISEFC_QTDE_DIGITADA: TFloatField
      DisplayLabel = 'Qtde Digitada'
      FieldKind = fkInternalCalc
      FieldName = 'FC_QTDE_DIGITADA'
    end
  end
  object dsLISTA_PRODUTO_ANALISE: TDataSource
    DataSet = fdqryLISTA_PRODUTO_ANALISE
    Left = 995
    Top = 517
  end
  object fdqryTB_PRODUTO_SERVICO: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    UpdateOptions.KeyFields = 'PRDS_PRODUTO;PRDS_EMPRESA'
    SQL.Strings = (
      'select '
      '    tb_produto_servico.*'
      'from tb_produto_servico'
      'where '
      '   ('
      '      (tb_produto_servico.prds_empresa = :prds_empresa)'
      '   and '
      '      (tb_produto_servico.prds_produto = :prds_produto)'
      '   )')
    Left = 624
    Top = 624
    ParamData = <
      item
        Name = 'PRDS_EMPRESA'
        ParamType = ptInput
      end
      item
        Name = 'PRDS_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_PRODUTO_SERVICOPRDS_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'PRDS_PRODUTO'
      Origin = 'PRDS_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTO_SERVICOPRDS_EMPRESA: TIntegerField
      FieldName = 'PRDS_EMPRESA'
      Origin = 'PRDS_EMPRESA'
    end
    object fdqryTB_PRODUTO_SERVICOPRDS_COD_NACIONAL: TStringField
      DisplayLabel = 'LC116'
      FieldName = 'PRDS_COD_NACIONAL'
      Origin = 'PRDS_COD_NACIONAL'
      Size = 10
    end
    object fdqryTB_PRODUTO_SERVICOPRDS_COD_MUNICIPAL: TStringField
      DisplayLabel = 'C'#243'digo Municipal'
      FieldName = 'PRDS_COD_MUNICIPAL'
      Origin = 'PRDS_COD_MUNICIPAL'
      Size = 10
    end
    object fdqryTB_PRODUTO_SERVICOPRDS_NBS: TStringField
      DisplayLabel = 'NBS'
      FieldName = 'PRDS_NBS'
      Origin = 'PRDS_NBS'
      Size = 10
    end
    object fdqryTB_PRODUTO_SERVICOPRDS_CNAE: TStringField
      DisplayLabel = 'CNAE'
      FieldName = 'PRDS_CNAE'
      Origin = 'PRDS_CNAE'
      Size = 10
    end
    object fdqryTB_PRODUTO_SERVICOPRDS_RESP_RETENCAO: TIntegerField
      DisplayLabel = 'Respons'#225'vel Reten'#231#227'o'
      FieldName = 'PRDS_RESP_RETENCAO'
      Origin = 'PRDS_RESP_RETENCAO'
    end
    object fdqryTB_PRODUTO_SERVICOPRDS_EXIGENCIA_ISS: TIntegerField
      DisplayLabel = 'Exig'#234'ncia ISS'
      FieldName = 'PRDS_EXIGENCIA_ISS'
      Origin = 'PRDS_EXIGENCIA_ISS'
    end
    object fdqryTB_PRODUTO_SERVICOPRDS_NR_PROCESSO: TStringField
      DisplayLabel = 'Nr Processo'
      FieldName = 'PRDS_NR_PROCESSO'
      Origin = 'PRDS_NR_PROCESSO'
      Size = 30
    end
    object fdqryTB_PRODUTO_SERVICOPRDS_ISS_RETIDO: TStringField
      DisplayLabel = 'Reter ISS'
      FieldName = 'PRDS_ISS_RETIDO'
      Origin = 'PRDS_ISS_RETIDO'
      Size = 1
    end
    object fdqryTB_PRODUTO_SERVICOPRDS_ALIQ_PIS: TBCDField
      DisplayLabel = 'Aliq. PIS'
      FieldName = 'PRDS_ALIQ_PIS'
      Origin = 'PRDS_ALIQ_PIS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_SERVICOPRDS_PIS_RETIDO: TStringField
      DisplayLabel = 'Reter PIS'
      FieldName = 'PRDS_PIS_RETIDO'
      Origin = 'PRDS_PIS_RETIDO'
      Size = 1
    end
    object fdqryTB_PRODUTO_SERVICOPRDS_ALIQ_COFINS: TBCDField
      DisplayLabel = 'Aliq. COFINS'
      FieldName = 'PRDS_ALIQ_COFINS'
      Origin = 'PRDS_ALIQ_COFINS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_SERVICOPRDS_COFINS_RETIDO: TStringField
      DisplayLabel = 'Reter COFINS'
      FieldName = 'PRDS_COFINS_RETIDO'
      Origin = 'PRDS_COFINS_RETIDO'
      Size = 1
    end
    object fdqryTB_PRODUTO_SERVICOPRDS_ALIQ_CSLL: TBCDField
      DisplayLabel = 'Aliq.CSLL'
      FieldName = 'PRDS_ALIQ_CSLL'
      Origin = 'PRDS_ALIQ_CSLL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_SERVICOPRDS_CSLL_RETIDO: TStringField
      DisplayLabel = 'Reter CSLL'
      FieldName = 'PRDS_CSLL_RETIDO'
      Origin = 'PRDS_CSLL_RETIDO'
      Size = 1
    end
    object fdqryTB_PRODUTO_SERVICOPRDS_ALIQ_IR: TBCDField
      DisplayLabel = 'Aliq. IR'
      FieldName = 'PRDS_ALIQ_IR'
      Origin = 'PRDS_ALIQ_IR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_SERVICOPRDS_IR_RETIDO: TStringField
      DisplayLabel = 'Reter IR'
      FieldName = 'PRDS_IR_RETIDO'
      Origin = 'PRDS_IR_RETIDO'
      Size = 1
    end
    object fdqryTB_PRODUTO_SERVICOPRDS_ALIQ_INSS: TBCDField
      DisplayLabel = 'Aliq. INSS'
      FieldName = 'PRDS_ALIQ_INSS'
      Origin = 'PRDS_ALIQ_INSS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_SERVICOPRDS_INSS_RETIDO: TStringField
      DisplayLabel = 'Reter INSS '
      FieldName = 'PRDS_INSS_RETIDO'
      Origin = 'PRDS_INSS_RETIDO'
      Size = 1
    end
    object fdqryTB_PRODUTO_SERVICOPRDS_INCENTIVADOR_CULTURAL: TStringField
      DisplayLabel = 'Incentivador Cultural'
      FieldName = 'PRDS_INCENTIVADOR_CULTURAL'
      Origin = 'PRDS_INCENTIVADOR_CULTURAL'
      Size = 1
    end
    object fdqryTB_PRODUTO_SERVICOPRDS_CST_PIS_COFINS: TStringField
      DisplayLabel = 'CST Pis/Cofins servi'#231'o'
      FieldName = 'PRDS_CST_PIS_COFINS'
      Origin = 'PRDS_CST_PIS_COFINS'
      Size = 2
    end
    object fdqryTB_PRODUTO_SERVICOPRDS_COD_SIT_TRIB: TStringField
      DisplayLabel = 'C'#243'digo Situa'#231#227'o Tribut'#225'ria'
      FieldName = 'PRDS_COD_SIT_TRIB'
      Origin = 'PRDS_COD_SIT_TRIB'
      Size = 1
    end
    object fdqryTB_PRODUTO_SERVICOPRDS_ALIQ_DEDUCAO: TBCDField
      DisplayLabel = 'Aliq. Dedu'#231#227'o'
      FieldName = 'PRDS_ALIQ_DEDUCAO'
      Origin = 'PRDS_ALIQ_DEDUCAO'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryTB_PRODUTO_SERVICOPRDS_TIPO_MARCADOR: TStringField
      FieldName = 'PRDS_TIPO_MARCADOR'
      Origin = 'PRDS_TIPO_MARCADOR'
      Size = 1
    end
    object fdqryTB_PRODUTO_SERVICOPRDS_CALCULA_AUT_MARCADOR: TStringField
      FieldName = 'PRDS_CALCULA_AUT_MARCADOR'
      Origin = 'PRDS_CALCULA_AUT_MARCADOR'
      Size = 1
    end
    object fdqryTB_PRODUTO_SERVICOPRDS_OBRIGA_CODIGO_MARCADOR: TStringField
      FieldName = 'PRDS_OBRIGA_CODIGO_MARCADOR'
      Origin = 'PRDS_OBRIGA_CODIGO_MARCADOR'
      Size = 1
    end
    object fdqryTB_PRODUTO_SERVICOPRDS_ALIQ_ISS: TBCDField
      FieldName = 'PRDS_ALIQ_ISS'
      Origin = 'PRDS_ALIQ_ISS'
      Precision = 18
    end
  end
  object dsTB_PRODUTO_SERVICO: TDataSource
    DataSet = fdqryTB_PRODUTO_SERVICO
    Left = 624
    Top = 672
  end
  object fdqryPESQUISA_EMPRESA: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_empresa.emp_id,'
      '    tb_empresa.emp_fantasia,'
      '    tb_empresa.emp_razao_social,'
      '    tb_empresa.emp_cnpj,'
      '    tb_empresa.emp_ie,'
      '    tb_empresa.emp_endereco,'
      '    tb_empresa.emp_complemento,'
      '    tb_empresa.emp_numero,'
      '    tb_empresa.emp_bairro,'
      '    tb_empresa.emp_cidade,'
      '    tb_empresa.emp_cep,'
      '    tb_empresa.emp_telefone,'
      '    tb_empresa.emp_fax,'
      '    tb_empresa.emp_celular,'
      '    tb_empresa.emp_email,'
      '    tb_empresa.emp_contato,'
      '    tb_empresa.emp_dt_instituicao,'
      '    tb_empresa.emp_observacao'
      'from tb_empresa'
      'where'
      '   tb_empresa.emp_status = '#39'A'#39
      '   order by tb_empresa.emp_fantasia')
    Left = 806
    Top = 575
    object fdqryPESQUISA_EMPRESAEMP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'EMP_ID'
      Origin = 'EMP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_EMPRESAEMP_FANTASIA: TStringField
      DisplayLabel = 'nome Fantasia'
      DisplayWidth = 40
      FieldName = 'EMP_FANTASIA'
      Origin = 'EMP_FANTASIA'
      Size = 80
    end
    object fdqryPESQUISA_EMPRESAEMP_RAZAO_SOCIAL: TStringField
      DisplayLabel = 'Raz'#227'o Social'
      DisplayWidth = 40
      FieldName = 'EMP_RAZAO_SOCIAL'
      Origin = 'EMP_RAZAO_SOCIAL'
      Size = 80
    end
    object fdqryPESQUISA_EMPRESAEMP_CNPJ: TStringField
      DisplayLabel = 'CNPJ'
      FieldName = 'EMP_CNPJ'
      Origin = 'EMP_CNPJ'
      Size = 18
    end
    object fdqryPESQUISA_EMPRESAEMP_IE: TStringField
      DisplayLabel = 'Insc. Estadual'
      FieldName = 'EMP_IE'
      Origin = 'EMP_IE'
      Size = 18
    end
    object fdqryPESQUISA_EMPRESAEMP_ENDERECO: TStringField
      FieldName = 'EMP_ENDERECO'
      Origin = 'EMP_ENDERECO'
      Visible = False
      Size = 80
    end
    object fdqryPESQUISA_EMPRESAEMP_COMPLEMENTO: TStringField
      FieldName = 'EMP_COMPLEMENTO'
      Origin = 'EMP_COMPLEMENTO'
      Visible = False
    end
    object fdqryPESQUISA_EMPRESAEMP_NUMERO: TStringField
      FieldName = 'EMP_NUMERO'
      Origin = 'EMP_NUMERO'
      Visible = False
      Size = 10
    end
    object fdqryPESQUISA_EMPRESAEMP_BAIRRO: TStringField
      FieldName = 'EMP_BAIRRO'
      Origin = 'EMP_BAIRRO'
      Visible = False
      Size = 50
    end
    object fdqryPESQUISA_EMPRESAEMP_CIDADE: TIntegerField
      FieldName = 'EMP_CIDADE'
      Origin = 'EMP_CIDADE'
      Visible = False
    end
    object fdqryPESQUISA_EMPRESAEMP_CEP: TStringField
      FieldName = 'EMP_CEP'
      Origin = 'EMP_CEP'
      Visible = False
      Size = 10
    end
    object fdqryPESQUISA_EMPRESAEMP_TELEFONE: TStringField
      FieldName = 'EMP_TELEFONE'
      Origin = 'EMP_TELEFONE'
      Visible = False
    end
    object fdqryPESQUISA_EMPRESAEMP_FAX: TStringField
      FieldName = 'EMP_FAX'
      Origin = 'EMP_FAX'
      Visible = False
    end
    object fdqryPESQUISA_EMPRESAEMP_CELULAR: TStringField
      FieldName = 'EMP_CELULAR'
      Origin = 'EMP_CELULAR'
      Visible = False
    end
    object fdqryPESQUISA_EMPRESAEMP_EMAIL: TStringField
      FieldName = 'EMP_EMAIL'
      Origin = 'EMP_EMAIL'
      Visible = False
      Size = 50
    end
    object fdqryPESQUISA_EMPRESAEMP_CONTATO: TStringField
      FieldName = 'EMP_CONTATO'
      Origin = 'EMP_CONTATO'
      Visible = False
      Size = 50
    end
    object fdqryPESQUISA_EMPRESAEMP_DT_INSTITUICAO: TDateField
      FieldName = 'EMP_DT_INSTITUICAO'
      Origin = 'EMP_DT_INSTITUICAO'
      Visible = False
    end
    object fdqryPESQUISA_EMPRESAEMP_OBSERVACAO: TStringField
      FieldName = 'EMP_OBSERVACAO'
      Origin = 'EMP_OBSERVACAO'
      Visible = False
      Size = 100
    end
  end
  object dsPESQUISA_EMPRESA: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_EMPRESA
    Left = 806
    Top = 631
  end
end
