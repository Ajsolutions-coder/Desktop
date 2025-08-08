object DMAtualizarDadosProdutos: TDMAtualizarDadosProdutos
  OldCreateOrder = False
  Height = 430
  Width = 834
  object conOrigem: TFDConnection
    Params.Strings = (
      'User_Name=SYSDBA'
      'Password=masterkey'
      'DriverID=FB')
    LoginPrompt = False
    Left = 80
    Top = 96
  end
  object FDPhysFBDriverLink1: TFDPhysFBDriverLink
    Left = 80
    Top = 152
  end
  object fdtrnsImportacao: TFDTransaction
    Connection = conOrigem
    Left = 80
    Top = 40
  end
  object fdqryLISTA_PRODUTO_DESTINO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select'
      '    tb_prod_codigo_barras.prdc_produto,'
      
        '    replace(replace(replace(replace(tb_prod_codigo_barras.prdc_c' +
        'od_barras, '#39#39#39#39', '#39#39'), '#39'-'#39', '#39#39'), '#39'.'#39','#39#39'), '#39','#39','#39#39') as prdc_cod_bar' +
        'ras,'
      '    tb_prod_codigo_barras.prdc_principal'
      'from tb_prod_codigo_barras'
      
        '   left outer join tb_produto on (tb_prod_codigo_barras.prdc_emp' +
        'resa = tb_produto.prd_empresa) and (tb_prod_codigo_barras.prdc_p' +
        'roduto = tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_prod_codigo_barras.prdc_empresa = :prdc_empresa)'
      '   and '
      
        '      ((tb_produto.prd_status <> '#39'I'#39') and (tb_produto.prd_status' +
        ' <> '#39'B'#39'))'
      '   and'
      
        '      (replace(replace(replace(replace(tb_prod_codigo_barras.prd' +
        'c_cod_barras, '#39#39#39#39', '#39#39'), '#39'-'#39', '#39#39'), '#39'.'#39','#39#39'), '#39','#39','#39#39') <> '#39#39')'
      ''
      '   )'
      'order by tb_prod_codigo_barras.prdc_cod_barras')
    Left = 285
    Top = 96
    ParamData = <
      item
        Name = 'PRDC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_PRODUTO_DESTINOPRDC_PRODUTO: TIntegerField
      FieldName = 'PRDC_PRODUTO'
      Origin = 'PRDC_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_DESTINOPRDC_COD_BARRAS: TStringField
      FieldName = 'PRDC_COD_BARRAS'
      Origin = 'PRDC_COD_BARRAS'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_DESTINOPRDC_PRINCIPAL: TStringField
      FieldName = 'PRDC_PRINCIPAL'
      Origin = 'PRDC_PRINCIPAL'
      Size = 1
    end
  end
  object fdtrnsProduto: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 285
    Top = 40
  end
  object fdqryLISTA_PRODUTO_ORIGEM: TFDQuery
    Connection = conOrigem
    Transaction = fdtrnsImportacao
    SQL.Strings = (
      'select'
      '    tb_produto.prd_id,'
      '    tb_produto.prd_status,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_tipo_produto,'
      '    tb_produto.prd_ncm,'
      '    tb_produto.prd_preco_custo,'
      '    tb_produto.prd_preco_venda,'
      '    tb_prod_codigo_barras.prdc_produto,'
      
        '    replace(replace(replace(tb_prod_codigo_barras.prdc_cod_barra' +
        's,'#39'-'#39','#39#39'),'#39'.'#39','#39#39'),'#39','#39','#39#39') as prdc_cod_barras,'
      '    tb_prod_codigo_barras.prdc_principal,'
      '    tb_produto_tributo.prdt_tipo_produto,'
      '    tb_produto_tributo.prdt_icms_cst,'
      '    tb_produto_tributo.prdt_icms_aliq,'
      '    tb_produto_tributo.prdt_ipi_cst,'
      '    tb_produto_tributo.prdt_ipi_aliq,'
      '    tb_produto_tributo.prdt_pis_cst_sai,'
      '    tb_produto_tributo.prdt_pis_nat,'
      '    tb_produto_tributo.prdt_pis_aliq_sai,'
      '    tb_produto_tributo.prdt_pis_cst_ent,'
      '    tb_produto_tributo.prdt_pis_aliq_ent,'
      '    tb_produto_tributo.prdt_confins_cst_sai,'
      '    tb_produto_tributo.prdt_confins_nat,'
      '    tb_produto_tributo.prdt_confins_aliq_sai,'
      '    tb_produto_tributo.prdt_confins_cst_ent,'
      '    tb_produto_tributo.prdt_confins_aliq_ent,'
      '    tb_produto_tributo.prdt_icms_origem,'
      '    tb_produto_tributo.prdt_icms_csosn,'
      '    tb_produto_tributo.prdt_icms_aliq_cred,'
      '    tb_produto_tributo.prdt_icms_mva,'
      '    tb_produto_tributo.prdt_tributacao_ecf,'
      '    tb_produto_tributo.prdt_icms_mod_bc,'
      '    tb_produto_tributo.prdt_icms_st_mod_bc,'
      '    tb_produto_tributo.prdt_icms_st_aliq,'
      '    tb_produto_tributo.prdt_icms_st_red_bc,'
      '    tb_produto_tributo.prdt_icms_red_bc,'
      '    tb_produto_tributo.prdt_grupo_trib,'
      '    tb_produto_tributo.prdt_cest,'
      '    tb_produto_tributo.prdt_cest_ncm,'
      '    tb_produto_tributo.prdt_calcula_fci,'
      '    tb_produto_tributo.prdt_codigo_fci,'
      '    tb_produto_tributo.prdt_conteudo_importacao,'
      '    tb_produto_tributo.prdt_ultimo_fci,'
      '    tb_produto_tributo.prdt_dt_fci,'
      '    tb_produto_tributo.prdt_fcp_aliq,'
      '    tb_produto_tributo.prdt_fcp_st_aliq,'
      '    tb_produto_tributo.prdt_fcp_st_bc_ret,'
      '    tb_produto_tributo.prdt_fcp_st_valor_ret,'
      '    tb_produto_tributo.prdt_st_bc_ret,'
      '    tb_produto_tributo.prdt_st_valor_ret,'
      '    tb_produto_tributo.prdt_icms_valor_ret,'
      '    tb_produto_tributo.prdt_fcp_st_aliq_ret,'
      '    tb_produto_tributo.prdt_mot_deson,'
      '    tb_produto_tributo.prdt_cod_benef,'
      '    tb_produto_tributo.prdt_dif_aliq'
      'from tb_prod_codigo_barras'
      
        '   left outer join tb_produto on (tb_prod_codigo_barras.prdc_emp' +
        'resa = tb_produto.prd_empresa) and (tb_prod_codigo_barras.prdc_p' +
        'roduto = tb_produto.prd_id)'
      
        '   left outer join tb_produto_tributo on (tb_prod_codigo_barras.' +
        'prdc_empresa = tb_produto_tributo.prdt_empresa) and (tb_prod_cod' +
        'igo_barras.prdc_produto = tb_produto_tributo.prdt_produto)'
      'where '
      '   ('
      '      (tb_prod_codigo_barras.prdc_empresa = :prdc_empresa)'
      '   and '
      
        '      (replace(replace(replace(tb_prod_codigo_barras.prdc_cod_ba' +
        'rras,'#39'-'#39','#39#39'),'#39'.'#39','#39#39'),'#39','#39','#39#39') = :prdc_cod_barras)'
      '   )'
      '')
    Left = 85
    Top = 208
    ParamData = <
      item
        Name = 'PRDC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRDC_COD_BARRAS'
        DataType = ftString
        ParamType = ptInput
        Size = 20
      end>
    object fdqryLISTA_PRODUTO_ORIGEMPRD_NCM: TStringField
      FieldName = 'PRD_NCM'
      Origin = 'PRD_NCM'
      Size = 8
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDC_PRODUTO: TIntegerField
      FieldName = 'PRDC_PRODUTO'
      Origin = 'PRDC_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDC_COD_BARRAS: TStringField
      FieldName = 'PRDC_COD_BARRAS'
      Origin = 'PRDC_COD_BARRAS'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDC_PRINCIPAL: TStringField
      FieldName = 'PRDC_PRINCIPAL'
      Origin = 'PRDC_PRINCIPAL'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_TIPO_PRODUTO: TStringField
      FieldName = 'PRDT_TIPO_PRODUTO'
      Origin = 'PRDT_TIPO_PRODUTO'
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_CST: TStringField
      FieldName = 'PRDT_ICMS_CST'
      Origin = 'PRDT_ICMS_CST'
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_ALIQ: TBCDField
      FieldName = 'PRDT_ICMS_ALIQ'
      Origin = 'PRDT_ICMS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_IPI_CST: TStringField
      FieldName = 'PRDT_IPI_CST'
      Origin = 'PRDT_IPI_CST'
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_IPI_ALIQ: TBCDField
      FieldName = 'PRDT_IPI_ALIQ'
      Origin = 'PRDT_IPI_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_PIS_CST_SAI: TStringField
      FieldName = 'PRDT_PIS_CST_SAI'
      Origin = 'PRDT_PIS_CST_SAI'
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_PIS_NAT: TStringField
      FieldName = 'PRDT_PIS_NAT'
      Origin = 'PRDT_PIS_NAT'
      Size = 3
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_PIS_ALIQ_SAI: TBCDField
      FieldName = 'PRDT_PIS_ALIQ_SAI'
      Origin = 'PRDT_PIS_ALIQ_SAI'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_PIS_CST_ENT: TStringField
      FieldName = 'PRDT_PIS_CST_ENT'
      Origin = 'PRDT_PIS_CST_ENT'
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_PIS_ALIQ_ENT: TBCDField
      FieldName = 'PRDT_PIS_ALIQ_ENT'
      Origin = 'PRDT_PIS_ALIQ_ENT'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_CONFINS_CST_SAI: TStringField
      FieldName = 'PRDT_CONFINS_CST_SAI'
      Origin = 'PRDT_CONFINS_CST_SAI'
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_CONFINS_NAT: TStringField
      FieldName = 'PRDT_CONFINS_NAT'
      Origin = 'PRDT_CONFINS_NAT'
      Size = 3
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_CONFINS_ALIQ_SAI: TBCDField
      FieldName = 'PRDT_CONFINS_ALIQ_SAI'
      Origin = 'PRDT_CONFINS_ALIQ_SAI'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_CONFINS_CST_ENT: TStringField
      FieldName = 'PRDT_CONFINS_CST_ENT'
      Origin = 'PRDT_CONFINS_CST_ENT'
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_CONFINS_ALIQ_ENT: TBCDField
      FieldName = 'PRDT_CONFINS_ALIQ_ENT'
      Origin = 'PRDT_CONFINS_ALIQ_ENT'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_ORIGEM: TStringField
      FieldName = 'PRDT_ICMS_ORIGEM'
      Origin = 'PRDT_ICMS_ORIGEM'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_CSOSN: TStringField
      FieldName = 'PRDT_ICMS_CSOSN'
      Origin = 'PRDT_ICMS_CSOSN'
      Size = 4
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_ALIQ_CRED: TBCDField
      FieldName = 'PRDT_ICMS_ALIQ_CRED'
      Origin = 'PRDT_ICMS_ALIQ_CRED'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_MVA: TBCDField
      FieldName = 'PRDT_ICMS_MVA'
      Origin = 'PRDT_ICMS_MVA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_TRIBUTACAO_ECF: TStringField
      FieldName = 'PRDT_TRIBUTACAO_ECF'
      Origin = 'PRDT_TRIBUTACAO_ECF'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_MOD_BC: TStringField
      FieldName = 'PRDT_ICMS_MOD_BC'
      Origin = 'PRDT_ICMS_MOD_BC'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_ST_MOD_BC: TIntegerField
      FieldName = 'PRDT_ICMS_ST_MOD_BC'
      Origin = 'PRDT_ICMS_ST_MOD_BC'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_ST_ALIQ: TBCDField
      FieldName = 'PRDT_ICMS_ST_ALIQ'
      Origin = 'PRDT_ICMS_ST_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_ST_RED_BC: TBCDField
      FieldName = 'PRDT_ICMS_ST_RED_BC'
      Origin = 'PRDT_ICMS_ST_RED_BC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_RED_BC: TBCDField
      FieldName = 'PRDT_ICMS_RED_BC'
      Origin = 'PRDT_ICMS_RED_BC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_GRUPO_TRIB: TIntegerField
      FieldName = 'PRDT_GRUPO_TRIB'
      Origin = 'PRDT_GRUPO_TRIB'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_CEST: TStringField
      FieldName = 'PRDT_CEST'
      Origin = 'PRDT_CEST'
      Size = 7
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_CEST_NCM: TStringField
      FieldName = 'PRDT_CEST_NCM'
      Origin = 'PRDT_CEST_NCM'
      Size = 8
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_CALCULA_FCI: TStringField
      FieldName = 'PRDT_CALCULA_FCI'
      Origin = 'PRDT_CALCULA_FCI'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_CODIGO_FCI: TStringField
      FieldName = 'PRDT_CODIGO_FCI'
      Origin = 'PRDT_CODIGO_FCI'
      Size = 50
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_CONTEUDO_IMPORTACAO: TBCDField
      FieldName = 'PRDT_CONTEUDO_IMPORTACAO'
      Origin = 'PRDT_CONTEUDO_IMPORTACAO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_ULTIMO_FCI: TIntegerField
      FieldName = 'PRDT_ULTIMO_FCI'
      Origin = 'PRDT_ULTIMO_FCI'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_DT_FCI: TSQLTimeStampField
      FieldName = 'PRDT_DT_FCI'
      Origin = 'PRDT_DT_FCI'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_FCP_ALIQ: TBCDField
      FieldName = 'PRDT_FCP_ALIQ'
      Origin = 'PRDT_FCP_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_FCP_ST_ALIQ: TBCDField
      FieldName = 'PRDT_FCP_ST_ALIQ'
      Origin = 'PRDT_FCP_ST_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_FCP_ST_BC_RET: TBCDField
      FieldName = 'PRDT_FCP_ST_BC_RET'
      Origin = 'PRDT_FCP_ST_BC_RET'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_FCP_ST_VALOR_RET: TBCDField
      FieldName = 'PRDT_FCP_ST_VALOR_RET'
      Origin = 'PRDT_FCP_ST_VALOR_RET'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_ST_BC_RET: TBCDField
      FieldName = 'PRDT_ST_BC_RET'
      Origin = 'PRDT_ST_BC_RET'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_ST_VALOR_RET: TBCDField
      FieldName = 'PRDT_ST_VALOR_RET'
      Origin = 'PRDT_ST_VALOR_RET'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_VALOR_RET: TBCDField
      FieldName = 'PRDT_ICMS_VALOR_RET'
      Origin = 'PRDT_ICMS_VALOR_RET'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_FCP_ST_ALIQ_RET: TBCDField
      FieldName = 'PRDT_FCP_ST_ALIQ_RET'
      Origin = 'PRDT_FCP_ST_ALIQ_RET'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_MOT_DESON: TIntegerField
      FieldName = 'PRDT_MOT_DESON'
      Origin = 'PRDT_MOT_DESON'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_COD_BENEF: TStringField
      FieldName = 'PRDT_COD_BENEF'
      Origin = 'PRDT_COD_BENEF'
      Size = 10
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_DIF_ALIQ: TBCDField
      FieldName = 'PRDT_DIF_ALIQ'
      Origin = 'PRDT_DIF_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_ID: TIntegerField
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_STATUS: TStringField
      FieldName = 'PRD_STATUS'
      Origin = 'PRD_STATUS'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 120
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_TIPO_PRODUTO: TStringField
      FieldName = 'PRD_TIPO_PRODUTO'
      Origin = 'PRD_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_PRECO_CUSTO: TBCDField
      FieldName = 'PRD_PRECO_CUSTO'
      Origin = 'PRD_PRECO_CUSTO'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_PRECO_VENDA: TBCDField
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      Precision = 18
    end
  end
  object fdqryLISTA_PRODUTO_INCLUIR: TFDQuery
    Connection = conOrigem
    Transaction = fdtrnsImportacao
    SQL.Strings = (
      'select'
      '    tb_produto.prd_id,'
      '    tb_produto.prd_status,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_tipo_produto,'
      '    tb_produto.prd_ncm,'
      '    tb_prod_codigo_barras.prdc_produto,'
      
        '    replace(replace(replace(tb_prod_codigo_barras.prdc_cod_barra' +
        's,'#39'-'#39','#39#39'),'#39'.'#39','#39#39'),'#39','#39','#39#39') as prdc_cod_barras,'
      '    tb_prod_codigo_barras.prdc_principal,'
      '    tb_prod_codigo_barras.prdc_sequencia,'
      '    tb_prod_codigo_barras.prdc_conversao,'
      '    tb_produto_tributo.prdt_tipo_produto,'
      '    tb_produto_tributo.prdt_icms_cst,'
      '    tb_produto_tributo.prdt_icms_aliq,'
      '    tb_produto_tributo.prdt_ipi_cst,'
      '    tb_produto_tributo.prdt_ipi_aliq,'
      '    tb_produto_tributo.prdt_pis_cst_sai,'
      '    tb_produto_tributo.prdt_pis_nat,'
      '    tb_produto_tributo.prdt_pis_aliq_sai,'
      '    tb_produto_tributo.prdt_pis_cst_ent,'
      '    tb_produto_tributo.prdt_pis_aliq_ent,'
      '    tb_produto_tributo.prdt_confins_cst_sai,'
      '    tb_produto_tributo.prdt_confins_nat,'
      '    tb_produto_tributo.prdt_confins_aliq_sai,'
      '    tb_produto_tributo.prdt_confins_cst_ent,'
      '    tb_produto_tributo.prdt_confins_aliq_ent,'
      '    tb_produto_tributo.prdt_icms_origem,'
      '    tb_produto_tributo.prdt_icms_csosn,'
      '    tb_produto_tributo.prdt_icms_aliq_cred,'
      '    tb_produto_tributo.prdt_icms_mva,'
      '    tb_produto_tributo.prdt_tributacao_ecf,'
      '    tb_produto_tributo.prdt_icms_mod_bc,'
      '    tb_produto_tributo.prdt_icms_st_mod_bc,'
      '    tb_produto_tributo.prdt_icms_st_aliq,'
      '    tb_produto_tributo.prdt_icms_st_red_bc,'
      '    tb_produto_tributo.prdt_icms_red_bc,'
      '    tb_produto_tributo.prdt_grupo_trib,'
      '    tb_produto_tributo.prdt_cest,'
      '    tb_produto_tributo.prdt_cest_ncm,'
      '    tb_produto_tributo.prdt_calcula_fci,'
      '    tb_produto_tributo.prdt_codigo_fci,'
      '    tb_produto_tributo.prdt_conteudo_importacao,'
      '    tb_produto_tributo.prdt_ultimo_fci,'
      '    tb_produto_tributo.prdt_dt_fci,'
      '    tb_produto_tributo.prdt_fcp_aliq,'
      '    tb_produto_tributo.prdt_fcp_st_aliq,'
      '    tb_produto_tributo.prdt_fcp_st_bc_ret,'
      '    tb_produto_tributo.prdt_fcp_st_valor_ret,'
      '    tb_produto_tributo.prdt_st_bc_ret,'
      '    tb_produto_tributo.prdt_st_valor_ret,'
      '    tb_produto_tributo.prdt_icms_valor_ret,'
      '    tb_produto_tributo.prdt_fcp_st_aliq_ret,'
      '    tb_produto_tributo.prdt_mot_deson,'
      '    tb_produto_tributo.prdt_cod_benef,'
      '    tb_produto_tributo.prdt_dif_aliq'
      'from tb_prod_codigo_barras'
      
        '   left outer join tb_produto on (tb_prod_codigo_barras.prdc_emp' +
        'resa = tb_produto.prd_empresa) and (tb_prod_codigo_barras.prdc_p' +
        'roduto = tb_produto.prd_id)'
      
        '   left outer join tb_produto_tributo on (tb_prod_codigo_barras.' +
        'prdc_empresa = tb_produto_tributo.prdt_empresa) and (tb_prod_cod' +
        'igo_barras.prdc_produto = tb_produto_tributo.prdt_produto)'
      'where '
      '   ('
      '      (tb_prod_codigo_barras.prdc_empresa = :prdc_empresa)'
      '    and'
      '      (tb_prod_codigo_barras.prdc_principal = '#39'S'#39')'
      '   )'
      '')
    Left = 86
    Top = 257
    ParamData = <
      item
        Name = 'PRDC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_PRODUTO_INCLUIRPRD_ID: TIntegerField
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_STATUS: TStringField
      FieldName = 'PRD_STATUS'
      Origin = 'PRD_STATUS'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 120
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_TIPO_PRODUTO: TStringField
      FieldName = 'PRD_TIPO_PRODUTO'
      Origin = 'PRD_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_NCM: TStringField
      FieldName = 'PRD_NCM'
      Origin = 'PRD_NCM'
      Size = 8
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDC_PRODUTO: TIntegerField
      FieldName = 'PRDC_PRODUTO'
      Origin = 'PRDC_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDC_COD_BARRAS: TStringField
      FieldName = 'PRDC_COD_BARRAS'
      Origin = 'PRDC_COD_BARRAS'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDC_PRINCIPAL: TStringField
      FieldName = 'PRDC_PRINCIPAL'
      Origin = 'PRDC_PRINCIPAL'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_TIPO_PRODUTO: TStringField
      FieldName = 'PRDT_TIPO_PRODUTO'
      Origin = 'PRDT_TIPO_PRODUTO'
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_CST: TStringField
      FieldName = 'PRDT_ICMS_CST'
      Origin = 'PRDT_ICMS_CST'
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_ALIQ: TBCDField
      FieldName = 'PRDT_ICMS_ALIQ'
      Origin = 'PRDT_ICMS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_IPI_CST: TStringField
      FieldName = 'PRDT_IPI_CST'
      Origin = 'PRDT_IPI_CST'
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_IPI_ALIQ: TBCDField
      FieldName = 'PRDT_IPI_ALIQ'
      Origin = 'PRDT_IPI_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_PIS_CST_SAI: TStringField
      FieldName = 'PRDT_PIS_CST_SAI'
      Origin = 'PRDT_PIS_CST_SAI'
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_PIS_NAT: TStringField
      FieldName = 'PRDT_PIS_NAT'
      Origin = 'PRDT_PIS_NAT'
      Size = 3
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_PIS_ALIQ_SAI: TBCDField
      FieldName = 'PRDT_PIS_ALIQ_SAI'
      Origin = 'PRDT_PIS_ALIQ_SAI'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_PIS_CST_ENT: TStringField
      FieldName = 'PRDT_PIS_CST_ENT'
      Origin = 'PRDT_PIS_CST_ENT'
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_PIS_ALIQ_ENT: TBCDField
      FieldName = 'PRDT_PIS_ALIQ_ENT'
      Origin = 'PRDT_PIS_ALIQ_ENT'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_CONFINS_CST_SAI: TStringField
      FieldName = 'PRDT_CONFINS_CST_SAI'
      Origin = 'PRDT_CONFINS_CST_SAI'
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_CONFINS_NAT: TStringField
      FieldName = 'PRDT_CONFINS_NAT'
      Origin = 'PRDT_CONFINS_NAT'
      Size = 3
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_CONFINS_ALIQ_SAI: TBCDField
      FieldName = 'PRDT_CONFINS_ALIQ_SAI'
      Origin = 'PRDT_CONFINS_ALIQ_SAI'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_CONFINS_CST_ENT: TStringField
      FieldName = 'PRDT_CONFINS_CST_ENT'
      Origin = 'PRDT_CONFINS_CST_ENT'
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_CONFINS_ALIQ_ENT: TBCDField
      FieldName = 'PRDT_CONFINS_ALIQ_ENT'
      Origin = 'PRDT_CONFINS_ALIQ_ENT'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_ORIGEM: TStringField
      FieldName = 'PRDT_ICMS_ORIGEM'
      Origin = 'PRDT_ICMS_ORIGEM'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_CSOSN: TStringField
      FieldName = 'PRDT_ICMS_CSOSN'
      Origin = 'PRDT_ICMS_CSOSN'
      Size = 4
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_ALIQ_CRED: TBCDField
      FieldName = 'PRDT_ICMS_ALIQ_CRED'
      Origin = 'PRDT_ICMS_ALIQ_CRED'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_MVA: TBCDField
      FieldName = 'PRDT_ICMS_MVA'
      Origin = 'PRDT_ICMS_MVA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_TRIBUTACAO_ECF: TStringField
      FieldName = 'PRDT_TRIBUTACAO_ECF'
      Origin = 'PRDT_TRIBUTACAO_ECF'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_MOD_BC: TStringField
      FieldName = 'PRDT_ICMS_MOD_BC'
      Origin = 'PRDT_ICMS_MOD_BC'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_ST_MOD_BC: TIntegerField
      FieldName = 'PRDT_ICMS_ST_MOD_BC'
      Origin = 'PRDT_ICMS_ST_MOD_BC'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_ST_ALIQ: TBCDField
      FieldName = 'PRDT_ICMS_ST_ALIQ'
      Origin = 'PRDT_ICMS_ST_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_ST_RED_BC: TBCDField
      FieldName = 'PRDT_ICMS_ST_RED_BC'
      Origin = 'PRDT_ICMS_ST_RED_BC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_RED_BC: TBCDField
      FieldName = 'PRDT_ICMS_RED_BC'
      Origin = 'PRDT_ICMS_RED_BC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_GRUPO_TRIB: TIntegerField
      FieldName = 'PRDT_GRUPO_TRIB'
      Origin = 'PRDT_GRUPO_TRIB'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_CEST: TStringField
      FieldName = 'PRDT_CEST'
      Origin = 'PRDT_CEST'
      Size = 7
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_CEST_NCM: TStringField
      FieldName = 'PRDT_CEST_NCM'
      Origin = 'PRDT_CEST_NCM'
      Size = 8
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_CALCULA_FCI: TStringField
      FieldName = 'PRDT_CALCULA_FCI'
      Origin = 'PRDT_CALCULA_FCI'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_CODIGO_FCI: TStringField
      FieldName = 'PRDT_CODIGO_FCI'
      Origin = 'PRDT_CODIGO_FCI'
      Size = 50
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_CONTEUDO_IMPORTACAO: TBCDField
      FieldName = 'PRDT_CONTEUDO_IMPORTACAO'
      Origin = 'PRDT_CONTEUDO_IMPORTACAO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_ULTIMO_FCI: TIntegerField
      FieldName = 'PRDT_ULTIMO_FCI'
      Origin = 'PRDT_ULTIMO_FCI'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_DT_FCI: TSQLTimeStampField
      FieldName = 'PRDT_DT_FCI'
      Origin = 'PRDT_DT_FCI'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_FCP_ALIQ: TBCDField
      FieldName = 'PRDT_FCP_ALIQ'
      Origin = 'PRDT_FCP_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_FCP_ST_ALIQ: TBCDField
      FieldName = 'PRDT_FCP_ST_ALIQ'
      Origin = 'PRDT_FCP_ST_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_FCP_ST_BC_RET: TBCDField
      FieldName = 'PRDT_FCP_ST_BC_RET'
      Origin = 'PRDT_FCP_ST_BC_RET'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_FCP_ST_VALOR_RET: TBCDField
      FieldName = 'PRDT_FCP_ST_VALOR_RET'
      Origin = 'PRDT_FCP_ST_VALOR_RET'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_ST_BC_RET: TBCDField
      FieldName = 'PRDT_ST_BC_RET'
      Origin = 'PRDT_ST_BC_RET'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_ST_VALOR_RET: TBCDField
      FieldName = 'PRDT_ST_VALOR_RET'
      Origin = 'PRDT_ST_VALOR_RET'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_VALOR_RET: TBCDField
      FieldName = 'PRDT_ICMS_VALOR_RET'
      Origin = 'PRDT_ICMS_VALOR_RET'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_FCP_ST_ALIQ_RET: TBCDField
      FieldName = 'PRDT_FCP_ST_ALIQ_RET'
      Origin = 'PRDT_FCP_ST_ALIQ_RET'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_MOT_DESON: TIntegerField
      FieldName = 'PRDT_MOT_DESON'
      Origin = 'PRDT_MOT_DESON'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_COD_BENEF: TStringField
      FieldName = 'PRDT_COD_BENEF'
      Origin = 'PRDT_COD_BENEF'
      Size = 10
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_DIF_ALIQ: TBCDField
      FieldName = 'PRDT_DIF_ALIQ'
      Origin = 'PRDT_DIF_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDC_SEQUENCIA: TIntegerField
      FieldName = 'PRDC_SEQUENCIA'
      Origin = 'PRDC_SEQUENCIA'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDC_CONVERSAO: TStringField
      FieldName = 'PRDC_CONVERSAO'
      Origin = 'PRDC_CONVERSAO'
      Size = 1
    end
  end
  object fdqryLISTA_DESTINO_INCLUIR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select'
      '    tb_prod_codigo_barras.prdc_produto,'
      
        '    replace(replace(replace(replace(tb_prod_codigo_barras.prdc_c' +
        'od_barras, '#39#39#39#39', '#39#39'), '#39'-'#39', '#39#39'), '#39'.'#39','#39#39'), '#39','#39','#39#39') as prdc_cod_bar' +
        'ras,'
      '    tb_prod_codigo_barras.prdc_principal'
      'from tb_prod_codigo_barras'
      
        '   left outer join tb_produto on (tb_prod_codigo_barras.prdc_emp' +
        'resa = tb_produto.prd_empresa) and (tb_prod_codigo_barras.prdc_p' +
        'roduto = tb_produto.prd_id)'
      
        '   left outer join tb_produto_tributo on (tb_prod_codigo_barras.' +
        'prdc_empresa = tb_produto_tributo.prdt_empresa) and (tb_prod_cod' +
        'igo_barras.prdc_produto = tb_produto_tributo.prdt_produto)'
      'where '
      '   ('
      '      (tb_prod_codigo_barras.prdc_empresa = :prdc_empresa)'
      '   and '
      
        '      (replace(replace(replace(tb_prod_codigo_barras.prdc_cod_ba' +
        'rras,'#39'-'#39','#39#39'),'#39'.'#39','#39#39'),'#39','#39','#39#39') = :prdc_cod_barras)'
      '   )'
      '')
    Left = 285
    Top = 160
    ParamData = <
      item
        Name = 'PRDC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRDC_COD_BARRAS'
        DataType = ftString
        ParamType = ptInput
        Size = 20
      end>
    object fdqryLISTA_DESTINO_INCLUIRPRDC_PRODUTO: TIntegerField
      FieldName = 'PRDC_PRODUTO'
      Origin = 'PRDC_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_DESTINO_INCLUIRPRDC_COD_BARRAS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDC_COD_BARRAS'
      Origin = 'PRDC_COD_BARRAS'
      ProviderFlags = [pfInKey]
      ReadOnly = True
    end
    object fdqryLISTA_DESTINO_INCLUIRPRDC_PRINCIPAL: TStringField
      FieldName = 'PRDC_PRINCIPAL'
      Origin = 'PRDC_PRINCIPAL'
      Size = 1
    end
  end
end
