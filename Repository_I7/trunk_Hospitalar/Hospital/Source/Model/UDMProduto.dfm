object DMProduto: TDMProduto
  OldCreateOrder = False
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
      '     end as prd_markup_tabela'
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
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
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
      '    tb_produto.prd_grupo,'
      '    tb_produto.prd_subgrupo,'
      '    tb_produto.prd_marca,'
      '    tb_produto.prd_un_compra,'
      '    tb_produto.prd_preco_custo_liq,'
      '    tb_produto.prd_preco_custo,'
      
        '    (coalesce(tb_produto.prd_preco_custo, 0) * coalesce(tb_produ' +
        'to.prd_caixa_master, 1)) as prd_custo_cx_master,'
      '    tb_produto.prd_preco_custo_armol,'
      '    tb_produto.prd_un_venda,'
      '    tb_produto.prd_lucro,'
      '    tb_produto.prd_preco_venda,'
      '    tb_produto.prd_foto,'
      '    tb_produto.prd_ncm,'
      '    tb_produto.prd_ligacao,'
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
      '    tb_produto.prd_fator_volume,'
      '    tb_produto.prd_volume,'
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
      '    tb_produto.prd_limite_desconto,'
      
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
        ' as estoque_produto_nf,'
      '    tb_produto.prd_codigo_anp,'
      '    tb_produto.prd_percentual_glp,'
      '    tb_produto.prd_percentual_gas_nacional,'
      '    tb_produto.prd_percentual_gas_importado,'
      '    tb_produto.prd_preco_kg_icms,'
      '    tb_produto.prd_kg_unid_glp,'
      '    tb_produto.prd_desc_prod_anp,'
      '    tb_produto.prd_selecionado,'
      '    tb_produto.prd_local_preparo,'
      '    tb_produto.prd_congelador,'
      '    tb_produto.prd_geladeira,'
      '    tb_produto.prd_fornecedor,'
      '    tb_produto.prd_custo1,'
      '    tb_produto.prd_custo2,'
      '    tb_produto.prd_custo3,'
      '    tb_produto.prd_perc1,'
      '    tb_produto.prd_perc2'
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
      DisplayWidth = 120
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 120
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
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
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
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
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
    object fdqryTB_PRODUTOPRD_PRECO_CUSTO_LIQ: TBCDField
      DisplayLabel = 'Custo L'#237'quido'
      FieldName = 'PRD_PRECO_CUSTO_LIQ'
      Origin = 'PRD_PRECO_CUSTO_LIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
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
    end
    object fdqryTB_PRODUTOPRD_LIMITE_DESCONTO: TBCDField
      DisplayLabel = 'Limite Desconto'
      FieldName = 'PRD_LIMITE_DESCONTO'
      Origin = 'PRD_LIMITE_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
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
    object fdqryTB_PRODUTOFC_VALOR_ESTOQUE_NF: TCurrencyField
      DisplayLabel = 'Valor Estoque NF'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_ESTOQUE_NF'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_PRODUTOFC_VALOR_ESTOQUE: TCurrencyField
      DisplayLabel = 'Valor Estoque'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_ESTOQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_PRODUTOPRD_CODIGO_ANP: TIntegerField
      Alignment = taCenter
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
    object fdqryTB_PRODUTOPRD_SELECIONADO: TStringField
      FieldName = 'PRD_SELECIONADO'
      Origin = 'PRD_SELECIONADO'
      Size = 1
    end
    object fdqryTB_PRODUTOPRD_LOCAL_PREPARO: TIntegerField
      FieldName = 'PRD_LOCAL_PREPARO'
      Origin = 'PRD_LOCAL_PREPARO'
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
      '    tb_produto.prd_preco_venda,'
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
      '    end as estoque_produto'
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
    object fdqryPESQUISA_PRODUTOESTOQUE_PRODUTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Estoque'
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
    object fdqryPESQUISA_PRODUTOPRD_PRECO_VENDA: TBCDField
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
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
    object fdqryTB_PRODUTO_TRIBUTOPRDT_FCP_ST_ALIQ: TBCDField
      DisplayLabel = 'FCP ST (%)'
      FieldName = 'PRDT_FCP_ST_ALIQ'
      Origin = 'PRDT_FCP_ST_ALIQ'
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
    object fdqryTB_PRODUTO_TRIBUTOPRDT_DT_FCI: TSQLTimeStampField
      DisplayLabel = 'Data e hora FCI'
      FieldName = 'PRDT_DT_FCI'
      Origin = 'PRDT_DT_FCI'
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
    object fdqryTB_PRODUTO_TRIBUTOPRDT_FCP_ST_ALIQ_RET: TBCDField
      DisplayLabel = 'Al'#237'quota FCP ST Retido'
      FieldName = 'PRDT_FCP_ST_ALIQ_RET'
      Origin = 'PRDT_FCP_ST_ALIQ_RET'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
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
      '         custo_medio'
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
      '    coalesce(tb_produto.prd_estoque_nf, 0) as prd_estoque_nf'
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
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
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
      '    tb_prod_marca.pmar_descricao,'
      '    tb_produto.prd_ncm'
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
    Left = 1168
    Top = 121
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
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 43928.656196909700000000
    ReportOptions.LastChange = 43948.459424432900000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 808
    Top = 509
    Datasets = <
      item
        DataSet = frxdbdtstRel_Tabela_Preco
        DataSetName = 'frxdbdtstRel_Tabela_Preco'
      end>
    Variables = <
      item
        Name = ' New Category1'
        Value = Null
      end
      item
        Name = 'vNomeEmpresa'
        Value = Null
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object ImpressaoTabelaPreco: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 256
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 21.543309530000000000
        Top = 336.378170000000000000
        Width = 718.110700000000000000
        object Memo4: TfrxMemoView
          Top = 1.000000000000000000
          Width = 423.307360000000000000
          Height = 15.118110240000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Align = baRight
          Left = 642.520100000000000000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Left = 1.779530000000000000
          Top = 4.504329999999980000
          Width = 786.142240000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            
              '________________________________________________________________' +
              '__________________________________________')
          ParentFont = False
          VAlign = vaBottom
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 101.504020000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object vDescFiltro: TfrxMemoView
          Top = 1.779530000000000000
          Width = 302.362400000000000000
          Height = 41.574830000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -27
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haBlock
          Memo.UTF8W = (
            'TABELA DE PRE'#199'OS')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          Align = baBottom
          Top = 71.267780000000000000
          Width = 718.110700000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 7.559060000000000000
          Top = 78.991960000000000000
          Width = 37.795263390000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'C'#211'D')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 73.346173540000000000
          Top = 78.991960000000000000
          Width = 463.747992440000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'DESCRI'#199#195'O DO PRODUTO')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 556.141759130000000000
          Top = 78.991960000000000000
          Width = 26.456692910000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'UN')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Left = 578.275820000000000000
          Top = 78.991960000000000000
          Width = 105.826840000000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'PRE'#199'O VENDA')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 1.779530000000000000
          Top = 51.472480000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'EMITIDA EM: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo26: TfrxMemoView
          Left = 193.740260000000000000
          Top = 51.472480000000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'HORA: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Date: TfrxMemoView
          Left = 75.811070000000000000
          Top = 51.472480000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Time: TfrxMemoView
          Left = 236.094620000000000000
          Top = 51.472480000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object vNomeEmpresa: TfrxMemoView
          Left = 400.630180000000000000
          Top = 1.779530000000000000
          Width = 302.362400000000000000
          Height = 41.574830000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 30.236240000000000000
        Top = 181.417440000000000000
        Width = 718.110700000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRel_Tabela_Preco
        DataSetName = 'frxdbdtstRel_Tabela_Preco'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 718.110700000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 73.346173540000000000
          Top = 6.000000000000000000
          Width = 464.882190000000000000
          Height = 18.897640240000000000
          DataSet = DMPedidoCompra.frxdbdtstRel_Pedido_Compra
          DataSetName = 'frxdbdtstRel_Pedido_Compra'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Memo.UTF8W = (
            '[frxdbdtstRel_Tabela_Preco."PRD_DESCRICAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxdbdtstRel_Pedido_CompraPDCI_UNIDADE: TfrxMemoView
          Left = 7.559060000000000000
          Top = 6.000000000000000000
          Width = 45.354360000000000000
          Height = 18.897640240000000000
          DataSet = DMPedidoCompra.frxdbdtstRel_Pedido_Compra
          DataSetName = 'frxdbdtstRel_Pedido_Compra'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial Narrow'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxdbdtstRel_Tabela_Preco."PRD_ID"]')
          ParentFont = False
        end
        object frxdbdtstRel_Pedido_CompraPDCI_REFERENCIA: TfrxMemoView
          Left = 612.771800000000000000
          Top = 6.000000000000000000
          Width = 68.031540000000000000
          Height = 18.897640240000000000
          DataSet = DMPedidoCompra.frxdbdtstRel_Pedido_Compra
          DataSetName = 'frxdbdtstRel_Pedido_Compra'
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial Narrow'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxdbdtstRel_Tabela_Preco."PRD_PRECO_VENDA"]')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          Left = 555.141759130000000000
          Top = 6.000000000000000000
          Width = 30.236240000000000000
          Height = 18.897640240000000000
          DataSet = DMPedidoCompra.frxdbdtstRel_Pedido_Compra
          DataSetName = 'frxdbdtstRel_Pedido_Compra'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial Narrow'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxdbdtstRel_Tabela_Preco."PRD_UN_VENDA"]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        Height = 41.574817800000000000
        Top = 272.126160000000000000
        Width = 718.110700000000000000
        object Memo3: TfrxMemoView
          Align = baClient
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
      object Memo46: TfrxMemoView
        Left = 768.228820000000000000
        Top = 22.133890000000000000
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
    Left = 808
    Top = 461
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
      '    tb_produto.prd_grupo,'
      '    tb_produto.prd_subgrupo,'
      '    tb_produto.prd_marca,'
      '    tb_produto.prd_un_compra,'
      '    tb_produto.prd_preco_custo_liq,'
      '    tb_produto.prd_preco_custo,'
      
        '    (coalesce(tb_produto.prd_preco_custo, 0) * coalesce(tb_produ' +
        'to.prd_caixa_master, 1)) as prd_custo_cx_master,'
      '    tb_produto.prd_preco_custo_armol,'
      '    tb_produto.prd_un_venda,'
      '    tb_produto.prd_lucro,'
      '    tb_produto.prd_preco_venda,'
      '    tb_produto.prd_foto,'
      '    tb_produto.prd_ncm,'
      '    tb_produto.prd_ligacao,'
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
      '    tb_produto.prd_fator_volume,'
      '    tb_produto.prd_volume,'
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
      '    tb_produto.prd_limite_desconto'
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
      '     from sp_produto_estoque_nf (tb_tipo_movimento.tipm_empresa,'
      '                                 :tipm_produto,'
      '                                 current_date)'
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
      '    tb_tipo_movimento.tipm_empresa,'
      '    tb_tipo_movimento.tipm_id,'
      '    tb_tipo_movimento.tipm_status,'
      '    tb_tipo_movimento.tipm_descricao'
      'from tb_tipo_movimento'
      'where'
      '   (tb_tipo_movimento.tipm_empresa = :tipm_empresa)'
      ' and'
      '   (tb_tipo_movimento.tipm_status = '#39'A'#39')'
      'order by tb_tipo_movimento.tipm_descricao')
    Left = 264
    Top = 605
    ParamData = <
      item
        Name = 'TIPM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_SETOR_MOVTIPM_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'TIPM_STATUS'
      Origin = 'TIPM_STATUS'
      Size = 1
    end
    object fdqryLISTA_SETOR_MOVTIPM_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'TIPM_ID'
      Origin = 'TIPM_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_SETOR_MOVTIPM_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'TIPM_DESCRICAO'
      Origin = 'TIPM_DESCRICAO'
      Size = 255
    end
  end
  object dsLISTA_SETOR_MOV: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_SETOR_MOV
    Left = 264
    Top = 653
  end
end
