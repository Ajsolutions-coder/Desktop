object DMImendesNovo: TDMImendesNovo
  Height = 652
  Width = 1936
  object fdqryPRODUTO_IMENDES: TFDQuery
    FieldOptions.UpdatePersistent = True
    FilterOptions = [foCaseInsensitive]
    Connection = DMBase.fdconBase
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
      '    tb_produto.prd_codigo,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_un_venda,'
      '    tb_produto.prd_tipo_produto,'
      '    tb_produto.prd_refeicao,'
      '    tb_prod_grupo.pgru_descricao,'
      '    tb_prod_sub_grupo.psgr_descricao,    '
      '    tb_prod_marca.pmar_descricao, '
      '    tb_setor.set_descricao,'
      '    tb_produto.prd_ncm,'
      '    tb_produto.prd_status_consulta_imendes,'
      '    tb_produto.prd_codigo_imendes, '
      '    tb_produto_tributo.prdt_regra_tributaria,'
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
      
        '   left outer join tb_setor on (tb_produto.prd_setor = tb_setor.' +
        'set_id) '
      
        '   left outer join tb_produto_tributo on (:prd_empresa = tb_prod' +
        'uto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_produto_tr' +
        'ibuto.prdt_produto)'
      
        '   left outer join tb_ncm on (tb_ncm.ncm_codigo = tb_produto.prd' +
        '_ncm)'
      'where '
      '  (tb_produto.prd_id = :prd_id)'
      'order by tb_produto.prd_descricao ')
    Left = 728
    Top = 208
    ParamData = <
      item
        Name = 'PRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRD_ID'
        DataType = ftLargeint
        ParamType = ptInput
      end>
    object fdqryPRODUTO_IMENDESPRD_COD_BARRAS: TStringField
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
    end
    object fdqryPRODUTO_IMENDESPRD_STATUS: TStringField
      FieldName = 'PRD_STATUS'
      Origin = 'PRD_STATUS'
      Size = 1
    end
    object fdqryPRODUTO_IMENDESPRD_ID: TIntegerField
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPRODUTO_IMENDESPRD_CODIGO: TStringField
      FieldName = 'PRD_CODIGO'
      Origin = 'PRD_CODIGO'
    end
    object fdqryPRODUTO_IMENDESPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryPRODUTO_IMENDESPRD_UN_VENDA: TStringField
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 6
    end
    object fdqryPRODUTO_IMENDESPRD_TIPO_PRODUTO: TStringField
      FieldName = 'PRD_TIPO_PRODUTO'
      Origin = 'PRD_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryPRODUTO_IMENDESPGRU_DESCRICAO: TStringField
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      Size = 100
    end
    object fdqryPRODUTO_IMENDESPSGR_DESCRICAO: TStringField
      FieldName = 'PSGR_DESCRICAO'
      Origin = 'PSGR_DESCRICAO'
      Size = 100
    end
    object fdqryPRODUTO_IMENDESPMAR_DESCRICAO: TStringField
      FieldName = 'PMAR_DESCRICAO'
      Origin = 'PMAR_DESCRICAO'
      Size = 100
    end
    object fdqryPRODUTO_IMENDESSET_DESCRICAO: TStringField
      FieldName = 'SET_DESCRICAO'
      Origin = 'SET_DESCRICAO'
      Size = 100
    end
    object fdqryPRODUTO_IMENDESPRD_NCM: TStringField
      FieldName = 'PRD_NCM'
      Origin = 'PRD_NCM'
      Size = 10
    end
    object fdqryPRODUTO_IMENDESPRD_STATUS_CONSULTA_IMENDES: TStringField
      FieldName = 'PRD_STATUS_CONSULTA_IMENDES'
      Origin = 'PRD_STATUS_CONSULTA_IMENDES'
      Size = 2000
    end
    object fdqryPRODUTO_IMENDESPRD_CODIGO_IMENDES: TIntegerField
      FieldName = 'PRD_CODIGO_IMENDES'
      Origin = 'PRD_CODIGO_IMENDES'
    end
    object fdqryPRODUTO_IMENDESPRDT_CEST: TStringField
      FieldName = 'PRDT_CEST'
      Origin = 'PRDT_CEST'
      Size = 7
    end
    object fdqryPRODUTO_IMENDESPRDT_PIS_CST_ENT: TStringField
      FieldName = 'PRDT_PIS_CST_ENT'
      Origin = 'PRDT_PIS_CST_ENT'
      Size = 2
    end
    object fdqryPRODUTO_IMENDESPRDT_PIS_CST_SAI: TStringField
      FieldName = 'PRDT_PIS_CST_SAI'
      Origin = 'PRDT_PIS_CST_SAI'
      Size = 2
    end
    object fdqryPRODUTO_IMENDESPRDT_PIS_ALIQ_SAI: TBCDField
      FieldName = 'PRDT_PIS_ALIQ_SAI'
      Origin = 'PRDT_PIS_ALIQ_SAI'
      Precision = 18
      Size = 2
    end
    object fdqryPRODUTO_IMENDESPRDT_CONFINS_ALIQ_SAI: TBCDField
      FieldName = 'PRDT_CONFINS_ALIQ_SAI'
      Origin = 'PRDT_CONFINS_ALIQ_SAI'
      Precision = 18
      Size = 2
    end
    object fdqryPRODUTO_IMENDESPRDT_PIS_ALIQ_ENT: TBCDField
      FieldName = 'PRDT_PIS_ALIQ_ENT'
      Origin = 'PRDT_PIS_ALIQ_ENT'
      Precision = 18
      Size = 2
    end
    object fdqryPRODUTO_IMENDESPRDT_CONFINS_ALIQ_ENT: TBCDField
      FieldName = 'PRDT_CONFINS_ALIQ_ENT'
      Origin = 'PRDT_CONFINS_ALIQ_ENT'
      Precision = 18
      Size = 2
    end
    object fdqryPRODUTO_IMENDESPRDT_PIS_NAT: TStringField
      FieldName = 'PRDT_PIS_NAT'
      Origin = 'PRDT_PIS_NAT'
      Size = 3
    end
    object fdqryPRODUTO_IMENDESPRDT_IPI_CST: TStringField
      FieldName = 'PRDT_IPI_CST'
      Origin = 'PRDT_IPI_CST'
      Size = 2
    end
    object fdqryPRODUTO_IMENDESPRDT_IPI_CST_ENT: TStringField
      FieldName = 'PRDT_IPI_CST_ENT'
      Origin = 'PRDT_IPI_CST_ENT'
      Size = 2
    end
    object fdqryPRODUTO_IMENDESPRDT_IPI_ALIQ: TBCDField
      FieldName = 'PRDT_IPI_ALIQ'
      Origin = 'PRDT_IPI_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryPRODUTO_IMENDESPRDT_IPI_ENQ: TStringField
      FieldName = 'PRDT_IPI_ENQ'
      Origin = 'PRDT_IPI_ENQ'
      Size = 3
    end
    object fdqryPRODUTO_IMENDESPRDT_ICMS_ORIGEM: TStringField
      FieldName = 'PRDT_ICMS_ORIGEM'
      Origin = 'PRDT_ICMS_ORIGEM'
      Size = 1
    end
    object fdqryPRODUTO_IMENDESPRDT_ICMS_CST: TStringField
      FieldName = 'PRDT_ICMS_CST'
      Origin = 'PRDT_ICMS_CST'
      Size = 2
    end
    object fdqryPRODUTO_IMENDESPRDT_ICMS_ALIQ: TBCDField
      FieldName = 'PRDT_ICMS_ALIQ'
      Origin = 'PRDT_ICMS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryPRODUTO_IMENDESPRDT_ICMS_CSOSN: TStringField
      FieldName = 'PRDT_ICMS_CSOSN'
      Origin = 'PRDT_ICMS_CSOSN'
      Size = 4
    end
    object fdqryPRODUTO_IMENDESPRDT_DIF_ALIQ: TBCDField
      FieldName = 'PRDT_DIF_ALIQ'
      Origin = 'PRDT_DIF_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryPRODUTO_IMENDESPRDT_COD_BENEF: TStringField
      FieldName = 'PRDT_COD_BENEF'
      Origin = 'PRDT_COD_BENEF'
      Size = 10
    end
    object fdqryPRODUTO_IMENDESPRDT_ICMS_RED_BC: TBCDField
      FieldName = 'PRDT_ICMS_RED_BC'
      Origin = 'PRDT_ICMS_RED_BC'
      Precision = 18
    end
    object fdqryPRODUTO_IMENDESPRDT_FCP_ALIQ: TBCDField
      FieldName = 'PRDT_FCP_ALIQ'
      Origin = 'PRDT_FCP_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryPRODUTO_IMENDESPRDT_ICMS_ST_RED_BC: TBCDField
      FieldName = 'PRDT_ICMS_ST_RED_BC'
      Origin = 'PRDT_ICMS_ST_RED_BC'
      Precision = 18
    end
    object fdqryPRODUTO_IMENDESPRDT_ICMS_ST_ALIQ: TBCDField
      FieldName = 'PRDT_ICMS_ST_ALIQ'
      Origin = 'PRDT_ICMS_ST_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryPRODUTO_IMENDESPRDT_AMPARO_LEGAL_IMENDES: TBlobField
      FieldName = 'PRDT_AMPARO_LEGAL_IMENDES'
      Origin = 'PRDT_AMPARO_LEGAL_IMENDES'
    end
    object fdqryPRODUTO_IMENDESNCM_STATUS: TStringField
      FieldName = 'NCM_STATUS'
      Origin = 'NCM_STATUS'
      Size = 1
    end
    object fdqryPRODUTO_IMENDESPRDT_REGRA_TRIBUTARIA: TIntegerField
      FieldName = 'PRDT_REGRA_TRIBUTARIA'
      Origin = 'PRDT_REGRA_TRIBUTARIA'
    end
    object fdqryPRODUTO_IMENDESPRD_REFEICAO: TStringField
      FieldName = 'PRD_REFEICAO'
      Origin = 'PRD_REFEICAO'
      Size = 1
    end
  end
  object fdmtbRETORNO_PRODUTO: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 499
    Top = 296
    object fdmtbRETORNO_PRODUTOIMENDES_ID: TStringField
      DisplayLabel = 'C'#243'digo iMendes'
      FieldKind = fkInternalCalc
      FieldName = 'IMENDES_ID'
      Size = 50
    end
    object fdmtbRETORNO_PRODUTOIMENDES_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o do Produto'
      FieldKind = fkInternalCalc
      FieldName = 'IMENDES_DESCRICAO'
      Size = 255
    end
    object fdmtbRETORNO_PRODUTOIMENDES_BARRAS: TStringField
      DisplayLabel = 'C'#243'digo de Barras iMendes'
      FieldKind = fkInternalCalc
      FieldName = 'IMENDES_BARRAS'
    end
  end
  object dsRETORNO_PRODUTO: TDataSource
    DataSet = fdmtbRETORNO_PRODUTO
    Left = 499
    Top = 352
  end
  object fdmtbRETORNO_ALTERADOS: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 707
    Top = 296
    object fdmtbRETORNO_ALTERADOSPRD_ID: TStringField
      DisplayLabel = 'C'#243'digo iMendes'
      FieldKind = fkInternalCalc
      FieldName = 'PRD_ID'
      Size = 50
    end
    object fdmtbRETORNO_ALTERADOSPRD_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o do Produto'
      FieldKind = fkInternalCalc
      FieldName = 'PRD_DESCRICAO'
      Size = 255
    end
    object fdmtbRETORNO_ALTERADOSPRD_COD_BARRAS: TStringField
      DisplayLabel = 'C'#243'digo de Barras'
      FieldKind = fkInternalCalc
      FieldName = 'PRD_COD_BARRAS'
    end
    object fdmtbRETORNO_ALTERADOSIMENDES_DTULTCONS: TDateField
      DisplayLabel = #218'ltima Consulta'
      FieldKind = fkInternalCalc
      FieldName = 'IMENDES_DTULTCONS'
    end
    object fdmtbRETORNO_ALTERADOSIMENDES_DTREV: TDateField
      DisplayLabel = 'Data Revis'#227'o'
      FieldKind = fkInternalCalc
      FieldName = 'IMENDES_DTREV'
    end
    object fdmtbRETORNO_ALTERADOSPRD_CODIGO_IMENDES: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'PRD_CODIGO_IMENDES'
    end
    object fdmtbRETORNO_ALTERADOSPRD_REFEICAO: TStringField
      FieldKind = fkInternalCalc
      FieldName = 'PRD_REFEICAO'
      Size = 1
    end
  end
  object dsRETORNO_ALTERADOS: TDataSource
    DataSet = fdmtbRETORNO_ALTERADOS
    Left = 707
    Top = 360
  end
  object dsRETORNO_DEVOLVIDOS: TDataSource
    DataSet = fdmtbRETORNO_DEVOLVIDOS
    Left = 280
    Top = 376
  end
  object fdmtbRETORNO_DEVOLVIDOS: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 280
    Top = 304
    object fdmtbRETORNO_DEVOLVIDOSIMENDES_DTINCLUSAO: TDateField
      DisplayLabel = 'Data Inclus'#227'o'
      FieldKind = fkInternalCalc
      FieldName = 'IMENDES_DTINCLUSAO'
    end
    object fdmtbRETORNO_DEVOLVIDOSIMENDES_DTDEVOLUCAO: TDateField
      DisplayLabel = 'Data Devolu'#231#227'o'
      FieldKind = fkInternalCalc
      FieldName = 'IMENDES_DTDEVOLUCAO'
    end
    object fdmtbRETORNO_DEVOLVIDOSIMENDES_ID: TStringField
      DisplayLabel = 'C'#243'digo iMendes'
      FieldKind = fkInternalCalc
      FieldName = 'IMENDES_ID'
      Size = 50
    end
    object fdmtbRETORNO_DEVOLVIDOSIMENDES_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o do Produto'
      FieldKind = fkInternalCalc
      FieldName = 'IMENDES_DESCRICAO'
      Size = 255
    end
    object fdmtbRETORNO_DEVOLVIDOSIMENDES_BARRAS: TStringField
      DisplayLabel = 'C'#243'digo de Barras iMendes'
      FieldKind = fkInternalCalc
      FieldName = 'IMENDES_BARRAS'
    end
    object fdmtbRETORNO_DEVOLVIDOSIMENDES_MOTIVODEVOLUCAO: TStringField
      DisplayLabel = 'Motivo Devolu'#231#227'o'
      FieldKind = fkInternalCalc
      FieldName = 'IMENDES_MOTIVODEVOLUCAO'
      Size = 10
    end
  end
  object fdqryLISTA_CONSULTA_IMENDES: TFDQuery
    FieldOptions.UpdatePersistent = True
    FilterOptions = [foCaseInsensitive]
    Connection = DMBase.fdconBase
    Transaction = DMProduto.fdtrnsProduto
    FetchOptions.AssignedValues = [evRecsMax]
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    count(*) over () as total_registros, '
      '    ci.prd_empresa,'
      '    ci.prd_id,'
      '    ci.prd_ncm_novo,'
      '    ci.prdt_cest_novo,'
      '    ci.prdt_pis_cst_ent_novo,'
      '    ci.prdt_pis_cst_sai_novo,'
      '    ci.prdt_pis_aliq_sai_novo,'
      '    ci.prdt_confins_aliq_sai_novo,'
      '    ci.prdt_pis_aliq_ent_novo,'
      '    ci.prdt_confins_aliq_ent_novo,'
      '    ci.prdt_pis_nat_novo,'
      '    ci.prdt_ipi_cst_novo,'
      '    ci.prdt_ipi_cst_ent_novo,'
      '    ci.prdt_ipi_aliq_novo,'
      '    ci.prdt_ipi_enq_novo,'
      '    ci.prdt_icms_origem_novo,'
      '    ci.prdt_icms_cst_novo,'
      '    ci.prdt_icms_aliq_novo,'
      '    ci.prdt_icms_csosn_novo,'
      '    ci.prdt_dif_aliq_novo,'
      '    ci.prdt_cod_benef_novo,'
      '    ci.prdt_icms_red_bc_novo,'
      '    ci.prdt_fcp_aliq_novo,'
      '    ci.prdt_icms_st_red_bc_novo,'
      '    ci.prdt_icms_st_aliq_novo,'
      '    ci.prdt_amparo_legal_imendes_novo,'
      '    ci.prd_status_consulta_imendes,'
      '    ci.prdt_regra_tributaria,'
      '    ci.prdt_regra_tributaria_novo,'
      '    ci.rtb_descricao,'
      '    ci.rtb_class_trib_novo,'
      '    ci.rtb_descricao_novo,'
      '    ci.prd_dt_consulta_imendes,'
      '    ci.prd_hr_consulta_imendes,'
      '    tb_produto.prd_status,'
      '    tb_produto.prd_codigo,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_un_venda,'
      '    tb_produto.prd_tipo_produto,'
      '    tb_prod_grupo.pgru_descricao,'
      '    tb_prod_sub_grupo.psgr_descricao,'
      '    tb_prod_marca.pmar_descricao,'
      '    tb_produto.prd_ncm,'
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
      '    tb_ncm .ncm_status,'
      '    tb_produto.prd_codigo_imendes,'
      
        '    cast(tb_produto.prd_dt_consulta_imendes as date) + cast(tb_p' +
        'roduto.prd_hr_consulta_imendes as time) as prd_dt_saneamento,'
      '    --tb_produto_tributo.prdt_regra_tributaria,'
      '    tb_produto.prd_refeicao,'
      
        '    (select first 1 tb_prod_codigo_barras.prdc_cod_barras from t' +
        'b_prod_codigo_barras   '
      
        '        where  (tb_prod_codigo_barras.prdc_produto = tb_produto.' +
        'prd_id)'
      '           order by prdc_principal desc'
      '     ) as prd_cod_barras,'
      '    tb_unidade_medida.un_descricao,'
      '    --tb_regra_tributaria.rtb_descricao,'
      '    tb_regra_tributaria.rtb_class_trib'
      'from tb_consulta_imendes ci'
      
        '   left outer join tb_produto on (ci.prd_empresa = tb_produto.pr' +
        'd_empresa) and (tb_produto.prd_id = ci.prd_id)'
      
        '   left outer join tb_prod_grupo on (tb_produto.prd_empresa = tb' +
        '_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_gr' +
        'upo.pgru_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_empresa = tb' +
        '_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_ma' +
        'rca.pmar_id)'
      
        '   left outer join tb_prod_sub_grupo on (tb_produto.prd_empresa ' +
        '= tb_prod_sub_grupo.psgr_empresa) and (tb_produto.prd_subgrupo =' +
        ' tb_prod_sub_grupo.psgr_id)'
      
        '   left outer join tb_produto_tributo on (tb_produto.prd_empresa' +
        ' = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_' +
        'produto_tributo.prdt_produto)'
      
        '   left outer join tb_regra_tributaria on (tb_regra_tributaria.r' +
        'tb_empresa = tb_produto_tributo.prdt_empresa)  and (tb_regra_tri' +
        'butaria.rtb_id = tb_produto_tributo.prdt_regra_tributaria)'
      
        '   left outer join tb_ncm on (tb_ncm.ncm_codigo = tb_produto.prd' +
        '_ncm)'
      
        '   left outer join tb_unidade_medida on (tb_produto.prd_un_venda' +
        ' = tb_unidade_medida.un_sigla)'
      'where'
      '    ci.prd_empresa = :prd_empresa'
      ' and '
      
        '    (:pdata is null or cast(tb_produto.prd_dt_consulta_imendes a' +
        's date) <> :pdata)'
      'order by tb_produto.prd_descricao')
    Left = 448
    Top = 72
    ParamData = <
      item
        Name = 'PRD_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
      end
      item
        Name = 'PDATA'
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
    object fdqryLISTA_CONSULTA_IMENDESPRD_CODIGO: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PRD_CODIGO'
      Origin = 'PRD_CODIGO'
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
      FieldName = 'PRD_NCM_NOVO'
      Origin = 'PRD_NCM_NOVO'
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
      FieldName = 'PRDT_CEST_NOVO'
      Origin = 'PRDT_CEST_NOVO'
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
      FieldName = 'PRDT_PIS_CST_ENT_NOVO'
      Origin = 'PRDT_PIS_CST_ENT_NOVO'
      Size = 2
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_PIS_CST_SAI: TStringField
      DisplayLabel = 'CST PIS/COFINS Sa'#237'da'
      FieldName = 'PRDT_PIS_CST_SAI'
      Origin = 'PRDT_PIS_CST_SAI'
      Size = 2
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_PIS_CST_SAI_NOVO: TStringField
      DisplayLabel = '(*) CST PIS/COFINS Sa'#237'da'
      FieldName = 'PRDT_PIS_CST_SAI_NOVO'
      Origin = 'PRDT_PIS_CST_SAI_NOVO'
      Size = 2
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_PIS_ALIQ_SAI: TBCDField
      DisplayLabel = 'PIS ALIQ Sa'#237'da'
      FieldName = 'PRDT_PIS_ALIQ_SAI'
      Origin = 'PRDT_PIS_ALIQ_SAI'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_PIS_ALIQ_SAI_NOVO: TBCDField
      DisplayLabel = '(*) PIS ALIQ Sa'#237'da'
      FieldName = 'PRDT_PIS_ALIQ_SAI_NOVO'
      Origin = 'PRDT_PIS_ALIQ_SAI_NOVO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_CONFINS_ALIQ_SAI: TBCDField
      DisplayLabel = 'COFINS ALIQ Sa'#237'da'
      FieldName = 'PRDT_CONFINS_ALIQ_SAI'
      Origin = 'PRDT_CONFINS_ALIQ_SAI'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_CONFINS_ALIQ_SAI_NOVO: TBCDField
      DisplayLabel = '(*) COFINS ALIQ Sa'#237'da'
      FieldName = 'PRDT_CONFINS_ALIQ_SAI_NOVO'
      Origin = 'PRDT_CONFINS_ALIQ_SAI_NOVO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_PIS_ALIQ_ENT: TBCDField
      DisplayLabel = 'PIS ALIQ Ent.'
      FieldName = 'PRDT_PIS_ALIQ_ENT'
      Origin = 'PRDT_PIS_ALIQ_ENT'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_PIS_ALIQ_ENT_NOVO: TBCDField
      DisplayLabel = '(*) PIS ALIQ Ent.'
      FieldName = 'PRDT_PIS_ALIQ_ENT_NOVO'
      Origin = 'PRDT_PIS_ALIQ_ENT_NOVO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_CONFINS_ALIQ_ENT: TBCDField
      DisplayLabel = 'COFINS ALIQ Ent.'
      FieldName = 'PRDT_CONFINS_ALIQ_ENT'
      Origin = 'PRDT_CONFINS_ALIQ_ENT'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_CONFINS_ALIQ_ENT_NOVO: TBCDField
      DisplayLabel = '(*) COFINS ALIQ Ent.'
      FieldName = 'PRDT_CONFINS_ALIQ_ENT_NOVO'
      Origin = 'PRDT_CONFINS_ALIQ_ENT_NOVO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_PIS_NAT: TStringField
      DisplayLabel = 'Nat. PIS/COFINS'
      FieldName = 'PRDT_PIS_NAT'
      Origin = 'PRDT_PIS_NAT'
      Size = 3
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_PIS_NAT_NOVO: TStringField
      DisplayLabel = '(*) Nat. PIS/COFINS'
      FieldName = 'PRDT_PIS_NAT_NOVO'
      Origin = 'PRDT_PIS_NAT_NOVO'
      Size = 3
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_IPI_CST: TStringField
      DisplayLabel = 'CST IPI'
      FieldName = 'PRDT_IPI_CST'
      Origin = 'PRDT_IPI_CST'
      Size = 2
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_IPI_CST_NOVO: TStringField
      DisplayLabel = '(*) CST IPI'
      FieldName = 'PRDT_IPI_CST_NOVO'
      Origin = 'PRDT_IPI_CST_NOVO'
      Size = 2
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_IPI_CST_ENT: TStringField
      DisplayLabel = 'CST IPI Entrada'
      FieldName = 'PRDT_IPI_CST_ENT'
      Origin = 'PRDT_IPI_CST_ENT'
      Size = 2
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_IPI_CST_ENT_NOVO: TStringField
      DisplayLabel = '(*) CST IPI Entrada'
      FieldName = 'PRDT_IPI_CST_ENT_NOVO'
      Origin = 'PRDT_IPI_CST_ENT_NOVO'
      Size = 2
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_IPI_ALIQ: TBCDField
      DisplayLabel = 'Aliq. IPI'
      FieldName = 'PRDT_IPI_ALIQ'
      Origin = 'PRDT_IPI_ALIQ'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_IPI_ALIQ_NOVO: TBCDField
      DisplayLabel = '(*) Aliq. IPI'
      FieldName = 'PRDT_IPI_ALIQ_NOVO'
      Origin = 'PRDT_IPI_ALIQ_NOVO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_IPI_ENQ: TStringField
      DisplayLabel = 'IPI Enq.'
      FieldName = 'PRDT_IPI_ENQ'
      Origin = 'PRDT_IPI_ENQ'
      Size = 3
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_IPI_ENQ_NOVO: TStringField
      DisplayLabel = '(*) IPI Enq.'
      FieldName = 'PRDT_IPI_ENQ_NOVO'
      Origin = 'PRDT_IPI_ENQ_NOVO'
      Size = 3
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_ICMS_ORIGEM: TStringField
      DisplayLabel = 'ICMS Origem'
      FieldName = 'PRDT_ICMS_ORIGEM'
      Origin = 'PRDT_ICMS_ORIGEM'
      Size = 1
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_ICMS_ORIGEM_NOVO: TStringField
      DisplayLabel = '(*) ICMS Origem'
      FieldName = 'PRDT_ICMS_ORIGEM_NOVO'
      Origin = 'PRDT_ICMS_ORIGEM_NOVO'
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
      FieldName = 'PRDT_ICMS_CST_NOVO'
      Origin = 'PRDT_ICMS_CST_NOVO'
      Size = 2
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_ICMS_ALIQ: TBCDField
      DisplayLabel = 'ICMS Aliq'
      FieldName = 'PRDT_ICMS_ALIQ'
      Origin = 'PRDT_ICMS_ALIQ'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_ICMS_ALIQ_NOVO: TBCDField
      DisplayLabel = '(*) ICMS Aliq'
      FieldName = 'PRDT_ICMS_ALIQ_NOVO'
      Origin = 'PRDT_ICMS_ALIQ_NOVO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_ICMS_CSOSN: TStringField
      DisplayLabel = 'CSOSN'
      FieldName = 'PRDT_ICMS_CSOSN'
      Origin = 'PRDT_ICMS_CSOSN'
      Size = 4
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_ICMS_CSOSN_NOVO: TStringField
      DisplayLabel = '(*) CSOSN'
      FieldName = 'PRDT_ICMS_CSOSN_NOVO'
      Origin = 'PRDT_ICMS_CSOSN_NOVO'
      Size = 4
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_DIF_ALIQ: TBCDField
      DisplayLabel = 'Dif. Aliq'
      FieldName = 'PRDT_DIF_ALIQ'
      Origin = 'PRDT_DIF_ALIQ'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_DIF_ALIQ_NOVO: TBCDField
      DisplayLabel = '(*) Dif. Aliq'
      FieldName = 'PRDT_DIF_ALIQ_NOVO'
      Origin = 'PRDT_DIF_ALIQ_NOVO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_COD_BENEF: TStringField
      DisplayLabel = 'C'#243'digo Benef'#237'cio'
      FieldName = 'PRDT_COD_BENEF'
      Origin = 'PRDT_COD_BENEF'
      Size = 10
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_COD_BENEF_NOVO: TStringField
      DisplayLabel = '(*) C'#243'digo Benef'#237'cio'
      FieldName = 'PRDT_COD_BENEF_NOVO'
      Origin = 'PRDT_COD_BENEF_NOVO'
      Size = 10
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_ICMS_RED_BC: TBCDField
      DisplayLabel = 'Red. BC ICMS'
      FieldName = 'PRDT_ICMS_RED_BC'
      Origin = 'PRDT_ICMS_RED_BC'
      DisplayFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_ICMS_RED_BC_NOVO: TBCDField
      DisplayLabel = '(*) Red. BC ICMS'
      FieldName = 'PRDT_ICMS_RED_BC_NOVO'
      Origin = 'PRDT_ICMS_RED_BC_NOVO'
      DisplayFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_FCP_ALIQ: TBCDField
      DisplayLabel = 'FCP(%)'
      FieldName = 'PRDT_FCP_ALIQ'
      Origin = 'PRDT_FCP_ALIQ'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_FCP_ALIQ_NOVO: TBCDField
      DisplayLabel = '(*) FCP(%)'
      FieldName = 'PRDT_FCP_ALIQ_NOVO'
      Origin = 'PRDT_FCP_ALIQ_NOVO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_ICMS_ST_RED_BC: TBCDField
      DisplayLabel = 'Red. BC ST'
      FieldName = 'PRDT_ICMS_ST_RED_BC'
      Origin = 'PRDT_ICMS_ST_RED_BC'
      DisplayFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_ICMS_ST_RED_BC_NOVO: TBCDField
      DisplayLabel = '(*) Red. BC ST'
      FieldName = 'PRDT_ICMS_ST_RED_BC_NOVO'
      Origin = 'PRDT_ICMS_ST_RED_BC_NOVO'
      DisplayFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_ICMS_ST_ALIQ: TBCDField
      DisplayLabel = 'Aliq. ST'
      FieldName = 'PRDT_ICMS_ST_ALIQ'
      Origin = 'PRDT_ICMS_ST_ALIQ'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_ICMS_ST_ALIQ_NOVO: TBCDField
      DisplayLabel = '(*) Aliq. ST'
      FieldName = 'PRDT_ICMS_ST_ALIQ_NOVO'
      Origin = 'PRDT_ICMS_ST_ALIQ_NOVO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_AMPARO_LEGAL_IMENDES: TBlobField
      DisplayLabel = 'Amparo Legal iMendes'
      FieldName = 'PRDT_AMPARO_LEGAL_IMENDES'
      Origin = 'PRDT_AMPARO_LEGAL_IMENDES'
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_AMPARO_LEGAL_IMENDES_NOVO: TBlobField
      DisplayLabel = '(*) Amparo Legal iMendes'
      FieldName = 'PRDT_AMPARO_LEGAL_IMENDES_NOVO'
    end
    object fdqryLISTA_CONSULTA_IMENDESNCM_STATUS: TStringField
      DisplayLabel = 'Status NCM'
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
    object fdqryLISTA_CONSULTA_IMENDESPRDT_REGRA_TRIBUTARIA: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Regra Tribut'#225'ria'
      FieldName = 'PRDT_REGRA_TRIBUTARIA'
      Origin = 'PRDT_REGRA_TRIBUTARIA'
      ProviderFlags = [pfInUpdate]
    end
    object fdqryLISTA_CONSULTA_IMENDESPRDT_REGRA_TRIBUTARIA_NOVO: TIntegerField
      DisplayLabel = '(*) Regra Nova'
      FieldName = 'PRDT_REGRA_TRIBUTARIA_NOVO'
    end
    object fdqryLISTA_CONSULTA_IMENDESRTB_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Regra Tribut'#225'ria'
      FieldName = 'RTB_DESCRICAO'
      Origin = 'RTB_DESCRICAO'
      Size = 1000
    end
    object fdqryLISTA_CONSULTA_IMENDESRTB_DESCRICAO_NOVO: TStringField
      DisplayLabel = '(*) Descri'#231#227'o Regra Nova'
      FieldName = 'RTB_DESCRICAO_NOVO'
      Size = 1000
    end
    object fdqryLISTA_CONSULTA_IMENDESRTB_CLASS_TRIB: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'cClassTrib'
      FieldName = 'RTB_CLASS_TRIB'
      Origin = 'RTB_CLASS_TRIB'
    end
    object fdqryLISTA_CONSULTA_IMENDESRTB_CLASS_TRIB_NOVO: TStringField
      DisplayLabel = '(*) cClassTrib Novo'
      FieldName = 'RTB_CLASS_TRIB_NOVO'
    end
    object fdqryLISTA_CONSULTA_IMENDESPRD_REFEICAO: TStringField
      DisplayLabel = 'Refei'#231#227'o'
      FieldName = 'PRD_REFEICAO'
      Origin = 'PRD_REFEICAO'
      Size = 1
    end
    object fdqryLISTA_CONSULTA_IMENDESPRD_DT_CONSULTA_IMENDES: TDateField
      DisplayLabel = 'Data Consulta'
      FieldName = 'PRD_DT_CONSULTA_IMENDES'
    end
    object fdqryLISTA_CONSULTA_IMENDESPRD_HR_CONSULTA_IMENDES: TTimeField
      DisplayLabel = 'Horas Consulta'
      FieldName = 'PRD_HR_CONSULTA_IMENDES'
    end
    object fdqryLISTA_CONSULTA_IMENDESUN_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Unid.'
      FieldName = 'UN_DESCRICAO'
      Origin = 'UN_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_CONSULTA_IMENDESPRD_EMPRESA: TIntegerField
      FieldName = 'PRD_EMPRESA'
      Origin = 'PRD_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONSULTA_IMENDESTOTAL_REGISTROS: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tot. Reg.'
      FieldName = 'TOTAL_REGISTROS'
      Origin = 'TOTAL_REGISTROS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_CONSULTA_IMENDESPRD_DT_SANEAMENTO: TSQLTimeStampField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DT_SANEAMENTO'
      Origin = 'PRD_DT_SANEAMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object dsLISTA_CONSULTA_IMENDES: TDataSource
    DataSet = fdqryLISTA_CONSULTA_IMENDES
    Left = 448
    Top = 126
  end
  object dsTB_CONSULTA_IMENDES: TDataSource
    DataSet = fdqryTB_CONSULTA_IMENDES
    Left = 688
    Top = 134
  end
  object fdqryTB_CONSULTA_IMENDES: TFDQuery
    FieldOptions.UpdatePersistent = True
    FilterOptions = [foCaseInsensitive]
    Connection = DMBase.fdconBase
    Transaction = DMProduto.fdtrnsProduto
    FetchOptions.AssignedValues = [evRecsMax]
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select * from tb_consulta_imendes')
    Left = 688
    Top = 80
    object IntegerField1: TIntegerField
      DisplayLabel = 'ID'
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
    end
    object StringField36: TStringField
      DisplayLabel = 'Status Consulta iMendes'
      FieldName = 'PRD_STATUS_CONSULTA_IMENDES'
      Origin = 'PRD_STATUS_CONSULTA_IMENDES'
      Size = 2000
    end
    object DateField1: TDateField
      DisplayLabel = 'Data Consulta'
      FieldName = 'PRD_DT_CONSULTA_IMENDES'
      Origin = 'PRD_DT_CONSULTA_IMENDES'
    end
    object TimeField1: TTimeField
      DisplayLabel = 'Horas Consulta'
      FieldName = 'PRD_HR_CONSULTA_IMENDES'
      Origin = 'PRD_HR_CONSULTA_IMENDES'
    end
    object fdqryTB_CONSULTA_IMENDESPRD_NCM_NOVO: TStringField
      FieldName = 'PRD_NCM_NOVO'
      Origin = 'PRD_NCM_NOVO'
      Size = 10
    end
    object fdqryTB_CONSULTA_IMENDESPRDT_CEST_NOVO: TStringField
      FieldName = 'PRDT_CEST_NOVO'
      Origin = 'PRDT_CEST_NOVO'
      Size = 10
    end
    object fdqryTB_CONSULTA_IMENDESPRDT_PIS_CST_ENT_NOVO: TStringField
      FieldName = 'PRDT_PIS_CST_ENT_NOVO'
      Origin = 'PRDT_PIS_CST_ENT_NOVO'
      Size = 2
    end
    object fdqryTB_CONSULTA_IMENDESPRDT_PIS_CST_SAI_NOVO: TStringField
      FieldName = 'PRDT_PIS_CST_SAI_NOVO'
      Origin = 'PRDT_PIS_CST_SAI_NOVO'
      Size = 2
    end
    object fdqryTB_CONSULTA_IMENDESPRDT_PIS_ALIQ_SAI_NOVO: TBCDField
      FieldName = 'PRDT_PIS_ALIQ_SAI_NOVO'
      Origin = 'PRDT_PIS_ALIQ_SAI_NOVO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CONSULTA_IMENDESPRDT_CONFINS_ALIQ_SAI_NOVO: TBCDField
      FieldName = 'PRDT_CONFINS_ALIQ_SAI_NOVO'
      Origin = 'PRDT_CONFINS_ALIQ_SAI_NOVO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CONSULTA_IMENDESPRDT_PIS_ALIQ_ENT_NOVO: TBCDField
      FieldName = 'PRDT_PIS_ALIQ_ENT_NOVO'
      Origin = 'PRDT_PIS_ALIQ_ENT_NOVO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CONSULTA_IMENDESPRDT_CONFINS_ALIQ_ENT_NOVO: TBCDField
      FieldName = 'PRDT_CONFINS_ALIQ_ENT_NOVO'
      Origin = 'PRDT_CONFINS_ALIQ_ENT_NOVO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CONSULTA_IMENDESPRDT_PIS_NAT_NOVO: TStringField
      FieldName = 'PRDT_PIS_NAT_NOVO'
      Origin = 'PRDT_PIS_NAT_NOVO'
      Size = 3
    end
    object fdqryTB_CONSULTA_IMENDESPRDT_IPI_CST_NOVO: TStringField
      FieldName = 'PRDT_IPI_CST_NOVO'
      Origin = 'PRDT_IPI_CST_NOVO'
      Size = 2
    end
    object fdqryTB_CONSULTA_IMENDESPRDT_IPI_CST_ENT_NOVO: TStringField
      FieldName = 'PRDT_IPI_CST_ENT_NOVO'
      Origin = 'PRDT_IPI_CST_ENT_NOVO'
      Size = 2
    end
    object fdqryTB_CONSULTA_IMENDESPRDT_IPI_ALIQ_NOVO: TBCDField
      FieldName = 'PRDT_IPI_ALIQ_NOVO'
      Origin = 'PRDT_IPI_ALIQ_NOVO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CONSULTA_IMENDESPRDT_IPI_ENQ_NOVO: TStringField
      FieldName = 'PRDT_IPI_ENQ_NOVO'
      Origin = 'PRDT_IPI_ENQ_NOVO'
      Size = 3
    end
    object fdqryTB_CONSULTA_IMENDESPRDT_ICMS_ORIGEM_NOVO: TStringField
      FieldName = 'PRDT_ICMS_ORIGEM_NOVO'
      Origin = 'PRDT_ICMS_ORIGEM_NOVO'
      Size = 10
    end
    object fdqryTB_CONSULTA_IMENDESPRDT_ICMS_CST_NOVO: TStringField
      FieldName = 'PRDT_ICMS_CST_NOVO'
      Origin = 'PRDT_ICMS_CST_NOVO'
      Size = 2
    end
    object fdqryTB_CONSULTA_IMENDESPRDT_ICMS_ALIQ_NOVO: TBCDField
      FieldName = 'PRDT_ICMS_ALIQ_NOVO'
      Origin = 'PRDT_ICMS_ALIQ_NOVO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CONSULTA_IMENDESPRDT_ICMS_CSOSN_NOVO: TStringField
      FieldName = 'PRDT_ICMS_CSOSN_NOVO'
      Origin = 'PRDT_ICMS_CSOSN_NOVO'
      Size = 4
    end
    object fdqryTB_CONSULTA_IMENDESPRDT_DIF_ALIQ_NOVO: TBCDField
      FieldName = 'PRDT_DIF_ALIQ_NOVO'
      Origin = 'PRDT_DIF_ALIQ_NOVO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CONSULTA_IMENDESPRDT_COD_BENEF_NOVO: TStringField
      FieldName = 'PRDT_COD_BENEF_NOVO'
      Origin = 'PRDT_COD_BENEF_NOVO'
      Size = 10
    end
    object fdqryTB_CONSULTA_IMENDESPRDT_ICMS_RED_BC_NOVO: TBCDField
      FieldName = 'PRDT_ICMS_RED_BC_NOVO'
      Origin = 'PRDT_ICMS_RED_BC_NOVO'
      Precision = 18
    end
    object fdqryTB_CONSULTA_IMENDESPRDT_FCP_ALIQ_NOVO: TBCDField
      FieldName = 'PRDT_FCP_ALIQ_NOVO'
      Origin = 'PRDT_FCP_ALIQ_NOVO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CONSULTA_IMENDESPRDT_ICMS_ST_RED_BC_NOVO: TBCDField
      FieldName = 'PRDT_ICMS_ST_RED_BC_NOVO'
      Origin = 'PRDT_ICMS_ST_RED_BC_NOVO'
      Precision = 18
    end
    object fdqryTB_CONSULTA_IMENDESPRDT_ICMS_ST_ALIQ_NOVO: TBCDField
      FieldName = 'PRDT_ICMS_ST_ALIQ_NOVO'
      Origin = 'PRDT_ICMS_ST_ALIQ_NOVO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CONSULTA_IMENDESPRDT_AMPARO_LEGAL_IMENDES_NOVO: TBlobField
      FieldName = 'PRDT_AMPARO_LEGAL_IMENDES_NOVO'
      Origin = 'PRDT_AMPARO_LEGAL_IMENDES_NOVO'
    end
    object fdqryTB_CONSULTA_IMENDESPRDT_REGRA_TRIBUTARIA: TIntegerField
      FieldName = 'PRDT_REGRA_TRIBUTARIA'
      Origin = 'PRDT_REGRA_TRIBUTARIA'
    end
    object fdqryTB_CONSULTA_IMENDESPRDT_REGRA_TRIBUTARIA_NOVO: TIntegerField
      FieldName = 'PRDT_REGRA_TRIBUTARIA_NOVO'
      Origin = 'PRDT_REGRA_TRIBUTARIA_NOVO'
    end
    object fdqryTB_CONSULTA_IMENDESRTB_DESCRICAO: TStringField
      FieldName = 'RTB_DESCRICAO'
      Origin = 'RTB_DESCRICAO'
      Size = 1000
    end
    object fdqryTB_CONSULTA_IMENDESRTB_CLASS_TRIB_NOVO: TStringField
      FieldName = 'RTB_CLASS_TRIB_NOVO'
      Origin = 'RTB_CLASS_TRIB_NOVO'
    end
    object fdqryTB_CONSULTA_IMENDESRTB_DESCRICAO_NOVO: TStringField
      FieldName = 'RTB_DESCRICAO_NOVO'
      Origin = 'RTB_DESCRICAO_NOVO'
      Size = 1000
    end
    object fdqryTB_CONSULTA_IMENDESPRD_EMPRESA: TIntegerField
      FieldName = 'PRD_EMPRESA'
      Origin = 'PRD_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
  end
  object fdqryLISTA_PRODUTO: TFDQuery
    FieldOptions.UpdatePersistent = True
    FilterOptions = [foCaseInsensitive]
    Connection = DMBase.fdconBase
    Transaction = DMProduto.fdtrnsProduto
    FetchOptions.AssignedValues = [evRecsMax]
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select'
      '    tb_produto.*,'
      
        '    (select first 1 tb_prod_codigo_barras.prdc_cod_barras from t' +
        'b_prod_codigo_barras   '
      
        '        where  (tb_prod_codigo_barras.prdc_produto = tb_produto.' +
        'prd_id)'
      '           order by prdc_principal desc'
      '     ) as prd_cod_barras,'
      '    tb_prod_grupo.pgru_descricao,'
      '    tb_prod_sub_grupo.psgr_descricao,    '
      '    tb_prod_marca.pmar_descricao, '
      ''
      '    tb_unidade_medida.un_descricao,'
      '    tb_pessoa.pes_rsocial_nome as for_nome,'
      '    tb_produto_tributo.*,'
      '    tb_regra_tributaria.rtb_descricao,'
      '    tb_regra_tributaria.rtb_class_trib,'
      '    tb_produto_med.*,'
      '    tb_ncm.ncm_status,'
      '    tb_empresa.emp_fantasia'
      'from tb_produto'
      
        '   left outer join tb_empresa on (tb_produto.prd_empresa = tb_em' +
        'presa.emp_id) '
      
        '   left outer join tb_prod_grupo on (tb_produto.prd_grupo = tb_p' +
        'rod_grupo.pgru_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_marca = tb_p' +
        'rod_marca.pmar_id) '
      
        '   left outer join tb_prod_sub_grupo on (tb_produto.prd_subgrupo' +
        ' = tb_prod_sub_grupo.psgr_id)'
      
        '   left outer join tb_produto_tributo on (tb_produto.prd_empresa' +
        ' = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_' +
        'produto_tributo.prdt_produto)'
      
        '   left outer join tb_regra_tributaria on (tb_regra_tributaria.r' +
        'tb_id = tb_produto_tributo.prdt_regra_tributaria) '
      
        '   left outer join tb_ncm on (tb_ncm.ncm_codigo = tb_produto.prd' +
        '_ncm)  '
      
        '   left outer join tb_pessoa on (tb_produto.prd_fornecedor = tb_' +
        'pessoa.pes_id)  '
      
        '   left outer join tb_unidade_medida on (tb_produto.prd_un_venda' +
        ' = tb_unidade_medida.un_sigla)'
      
        '   left outer join tb_produto_med on (tb_produto.prd_id = tb_pro' +
        'duto_med.pmed_produto)'
      'where'
      '  (tb_produto.prd_empresa = :prd_empresa)'
      'and'
      '  (tb_produto.prd_id > 0) '
      'order by tb_produto.prd_descricao ')
    Left = 144
    Top = 24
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
    object fdqryLISTA_PRODUTOPRD_ID: TIntegerField
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTOPRD_STATUS: TStringField
      FieldName = 'PRD_STATUS'
      Origin = 'PRD_STATUS'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_COD_BARRAS: TStringField
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
    end
    object fdqryLISTA_PRODUTOPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 120
    end
    object fdqryLISTA_PRODUTOPRD_GRUPO: TIntegerField
      FieldName = 'PRD_GRUPO'
      Origin = 'PRD_GRUPO'
    end
    object fdqryLISTA_PRODUTOPRD_SUBGRUPO: TIntegerField
      FieldName = 'PRD_SUBGRUPO'
      Origin = 'PRD_SUBGRUPO'
    end
    object fdqryLISTA_PRODUTOPRD_MARCA: TIntegerField
      FieldName = 'PRD_MARCA'
      Origin = 'PRD_MARCA'
    end
    object fdqryLISTA_PRODUTOPRD_UN_COMPRA: TStringField
      FieldName = 'PRD_UN_COMPRA'
      Origin = 'PRD_UN_COMPRA'
      Size = 4
    end
    object fdqryLISTA_PRODUTOPRD_PRECO_CUSTO: TBCDField
      FieldName = 'PRD_PRECO_CUSTO'
      Origin = 'PRD_PRECO_CUSTO'
      Precision = 18
    end
    object fdqryLISTA_PRODUTOPRD_UN_VENDA: TStringField
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 4
    end
    object fdqryLISTA_PRODUTOPRD_LUCRO: TBCDField
      FieldName = 'PRD_LUCRO'
      Origin = 'PRD_LUCRO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRD_PRECO_VENDA: TBCDField
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      Precision = 18
    end
    object fdqryLISTA_PRODUTOPRD_FOTO: TStringField
      FieldName = 'PRD_FOTO'
      Origin = 'PRD_FOTO'
      Size = 500
    end
    object fdqryLISTA_PRODUTOPRD_NCM: TStringField
      FieldName = 'PRD_NCM'
      Origin = 'PRD_NCM'
      Size = 8
    end
    object fdqryLISTA_PRODUTOPRD_LIGACAO: TIntegerField
      FieldName = 'PRD_LIGACAO'
      Origin = 'PRD_LIGACAO'
    end
    object fdqryLISTA_PRODUTOPRD_PESO_LIQUIDO: TBCDField
      FieldName = 'PRD_PESO_LIQUIDO'
      Origin = 'PRD_PESO_LIQUIDO'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_PRODUTOPRD_PESO_BRUTO: TBCDField
      FieldName = 'PRD_PESO_BRUTO'
      Origin = 'PRD_PESO_BRUTO'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_PRODUTOPRD_CONTROLA_ESTOQUE: TStringField
      FieldName = 'PRD_CONTROLA_ESTOQUE'
      Origin = 'PRD_CONTROLA_ESTOQUE'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_ESTOQUE_MINIMO: TIntegerField
      FieldName = 'PRD_ESTOQUE_MINIMO'
      Origin = 'PRD_ESTOQUE_MINIMO'
    end
    object fdqryLISTA_PRODUTOPRD_TIPO_PRODUTO: TStringField
      FieldName = 'PRD_TIPO_PRODUTO'
      Origin = 'PRD_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_LOCAL: TStringField
      FieldName = 'PRD_LOCAL'
      Origin = 'PRD_LOCAL'
      Size = 30
    end
    object fdqryLISTA_PRODUTOPRD_COMISSAO_PERC: TBCDField
      FieldName = 'PRD_COMISSAO_PERC'
      Origin = 'PRD_COMISSAO_PERC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRD_CALCULA_COMISSAO: TStringField
      FieldName = 'PRD_CALCULA_COMISSAO'
      Origin = 'PRD_CALCULA_COMISSAO'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_EDITADO: TStringField
      FieldName = 'PRD_EDITADO'
      Origin = 'PRD_EDITADO'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_APLICA_DESCONTO: TStringField
      FieldName = 'PRD_APLICA_DESCONTO'
      Origin = 'PRD_APLICA_DESCONTO'
      Size = 10
    end
    object fdqryLISTA_PRODUTOPRD_COD_FILIAL: TStringField
      FieldName = 'PRD_COD_FILIAL'
      Origin = 'PRD_COD_FILIAL'
    end
    object fdqryLISTA_PRODUTOPRD_COD_BARRAS_CAIXA: TStringField
      FieldName = 'PRD_COD_BARRAS_CAIXA'
      Origin = 'PRD_COD_BARRAS_CAIXA'
    end
    object fdqryLISTA_PRODUTOPRD_COD_ATACADO: TStringField
      FieldName = 'PRD_COD_ATACADO'
      Origin = 'PRD_COD_ATACADO'
    end
    object fdqryLISTA_PRODUTOPRD_PRECO_CUSTO_ARMOL: TBCDField
      FieldName = 'PRD_PRECO_CUSTO_ARMOL'
      Origin = 'PRD_PRECO_CUSTO_ARMOL'
      Precision = 18
    end
    object fdqryLISTA_PRODUTOPRD_CAIXA_MASTER: TBCDField
      FieldName = 'PRD_CAIXA_MASTER'
      Origin = 'PRD_CAIXA_MASTER'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRD_QTDE_CAIXA: TBCDField
      FieldName = 'PRD_QTDE_CAIXA'
      Origin = 'PRD_QTDE_CAIXA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRD_EXPORTAR: TStringField
      FieldName = 'PRD_EXPORTAR'
      Origin = 'PRD_EXPORTAR'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_QTDE_ARMOL: TBCDField
      FieldName = 'PRD_QTDE_ARMOL'
      Origin = 'PRD_QTDE_ARMOL'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRD_ESTOQUE_MINIMO_NF: TBCDField
      FieldName = 'PRD_ESTOQUE_MINIMO_NF'
      Origin = 'PRD_ESTOQUE_MINIMO_NF'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRD_DT_CADASTRO: TDateField
      FieldName = 'PRD_DT_CADASTRO'
      Origin = 'PRD_DT_CADASTRO'
    end
    object fdqryLISTA_PRODUTOPRD_REFERENCIA: TStringField
      FieldName = 'PRD_REFERENCIA'
      Origin = 'PRD_REFERENCIA'
      Size = 50
    end
    object fdqryLISTA_PRODUTOPRD_DT_ULTIMO_LANCAMENTO: TDateField
      FieldName = 'PRD_DT_ULTIMO_LANCAMENTO'
      Origin = 'PRD_DT_ULTIMO_LANCAMENTO'
    end
    object fdqryLISTA_PRODUTOPRD_OBSERVACAO: TBlobField
      FieldName = 'PRD_OBSERVACAO'
      Origin = 'PRD_OBSERVACAO'
    end
    object fdqryLISTA_PRODUTOPRD_CATALOGO: TIntegerField
      FieldName = 'PRD_CATALOGO'
      Origin = 'PRD_CATALOGO'
    end
    object fdqryLISTA_PRODUTOPRD_METRAGEM_CUBICA: TBCDField
      FieldName = 'PRD_METRAGEM_CUBICA'
      Origin = 'PRD_METRAGEM_CUBICA'
      Precision = 18
    end
    object fdqryLISTA_PRODUTOPRD_DT_INI_PROM: TDateField
      FieldName = 'PRD_DT_INI_PROM'
      Origin = 'PRD_DT_INI_PROM'
    end
    object fdqryLISTA_PRODUTOPRD_DT_FIM_PROM: TDateField
      FieldName = 'PRD_DT_FIM_PROM'
      Origin = 'PRD_DT_FIM_PROM'
    end
    object fdqryLISTA_PRODUTOPRD_VALOR_PROM: TBCDField
      FieldName = 'PRD_VALOR_PROM'
      Origin = 'PRD_VALOR_PROM'
      Precision = 18
    end
    object fdqryLISTA_PRODUTOPRD_BALANCA_TECLA: TIntegerField
      FieldName = 'PRD_BALANCA_TECLA'
      Origin = 'PRD_BALANCA_TECLA'
    end
    object fdqryLISTA_PRODUTOPRD_BALANCA_VALIDADE: TIntegerField
      FieldName = 'PRD_BALANCA_VALIDADE'
      Origin = 'PRD_BALANCA_VALIDADE'
    end
    object fdqryLISTA_PRODUTOPRD_BALANCA_TIPO: TIntegerField
      FieldName = 'PRD_BALANCA_TIPO'
      Origin = 'PRD_BALANCA_TIPO'
    end
    object fdqryLISTA_PRODUTOPRD_BALANCA_CODIGO: TIntegerField
      FieldName = 'PRD_BALANCA_CODIGO'
      Origin = 'PRD_BALANCA_CODIGO'
    end
    object fdqryLISTA_PRODUTOPRD_PRECO_TABLET: TBCDField
      FieldName = 'PRD_PRECO_TABLET'
      Origin = 'PRD_PRECO_TABLET'
      Precision = 18
    end
    object fdqryLISTA_PRODUTOPRD_PRECO_CUSTO_LIQ: TBCDField
      FieldName = 'PRD_PRECO_CUSTO_LIQ'
      Origin = 'PRD_PRECO_CUSTO_LIQ'
      Precision = 18
    end
    object fdqryLISTA_PRODUTOPRD_SELECIONADO: TStringField
      FieldName = 'PRD_SELECIONADO'
      Origin = 'PRD_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_FRACIONADO: TStringField
      FieldName = 'PRD_FRACIONADO'
      Origin = 'PRD_FRACIONADO'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_SITE_DESCRICAO: TStringField
      FieldName = 'PRD_SITE_DESCRICAO'
      Origin = 'PRD_SITE_DESCRICAO'
      Size = 255
    end
    object fdqryLISTA_PRODUTOPRD_SITE_ALTURA: TBCDField
      FieldName = 'PRD_SITE_ALTURA'
      Origin = 'PRD_SITE_ALTURA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRD_SITE_LARGURA: TBCDField
      FieldName = 'PRD_SITE_LARGURA'
      Origin = 'PRD_SITE_LARGURA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRD_SITE_COMPRIMENTO: TBCDField
      FieldName = 'PRD_SITE_COMPRIMENTO'
      Origin = 'PRD_SITE_COMPRIMENTO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRD_SITE_IMAGEM1: TStringField
      FieldName = 'PRD_SITE_IMAGEM1'
      Origin = 'PRD_SITE_IMAGEM1'
      Size = 255
    end
    object fdqryLISTA_PRODUTOPRD_SITE_IMAGEM2: TStringField
      FieldName = 'PRD_SITE_IMAGEM2'
      Origin = 'PRD_SITE_IMAGEM2'
      Size = 255
    end
    object fdqryLISTA_PRODUTOPRD_SITE_IMAGEM3: TStringField
      FieldName = 'PRD_SITE_IMAGEM3'
      Origin = 'PRD_SITE_IMAGEM3'
      Size = 255
    end
    object fdqryLISTA_PRODUTOPRD_APLICA_DESCONTO_TABLET: TStringField
      FieldName = 'PRD_APLICA_DESCONTO_TABLET'
      Origin = 'PRD_APLICA_DESCONTO_TABLET'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_LOCAL_PREPARO: TIntegerField
      FieldName = 'PRD_LOCAL_PREPARO'
      Origin = 'PRD_LOCAL_PREPARO'
    end
    object fdqryLISTA_PRODUTOPRD_ESTOQUE: TBCDField
      FieldName = 'PRD_ESTOQUE'
      Origin = 'PRD_ESTOQUE'
      Precision = 18
    end
    object fdqryLISTA_PRODUTOPRD_ESTOQUE_NF: TBCDField
      FieldName = 'PRD_ESTOQUE_NF'
      Origin = 'PRD_ESTOQUE_NF'
      Precision = 18
    end
    object fdqryLISTA_PRODUTOPRD_SITE_UN_VENDA: TStringField
      FieldName = 'PRD_SITE_UN_VENDA'
      Origin = 'PRD_SITE_UN_VENDA'
      Size = 3
    end
    object fdqryLISTA_PRODUTOPRD_SITE_QTDE_CAIXA: TBCDField
      FieldName = 'PRD_SITE_QTDE_CAIXA'
      Origin = 'PRD_SITE_QTDE_CAIXA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRD_SITE_PRECO_VENDA: TBCDField
      FieldName = 'PRD_SITE_PRECO_VENDA'
      Origin = 'PRD_SITE_PRECO_VENDA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRD_FATOR_VOLUME: TStringField
      FieldName = 'PRD_FATOR_VOLUME'
      Origin = 'PRD_FATOR_VOLUME'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_VOLUME: TIntegerField
      FieldName = 'PRD_VOLUME'
      Origin = 'PRD_VOLUME'
    end
    object fdqryLISTA_PRODUTOPRD_UTILIZAR_GRADE: TStringField
      FieldName = 'PRD_UTILIZAR_GRADE'
      Origin = 'PRD_UTILIZAR_GRADE'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_CODIGO_CARDAPIO: TIntegerField
      FieldName = 'PRD_CODIGO_CARDAPIO'
      Origin = 'PRD_CODIGO_CARDAPIO'
    end
    object fdqryLISTA_PRODUTOPRD_LIMITE_DESCONTO: TBCDField
      FieldName = 'PRD_LIMITE_DESCONTO'
      Origin = 'PRD_LIMITE_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRD_CUSTO_PRATELEIRA: TBCDField
      FieldName = 'PRD_CUSTO_PRATELEIRA'
      Origin = 'PRD_CUSTO_PRATELEIRA'
      Precision = 18
    end
    object fdqryLISTA_PRODUTOPRD_CODIGO_ANP: TIntegerField
      FieldName = 'PRD_CODIGO_ANP'
      Origin = 'PRD_CODIGO_ANP'
    end
    object fdqryLISTA_PRODUTOPRD_PERCENTUAL_GLP: TBCDField
      FieldName = 'PRD_PERCENTUAL_GLP'
      Origin = 'PRD_PERCENTUAL_GLP'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_PRODUTOPRD_PERCENTUAL_GAS_NACIONAL: TBCDField
      FieldName = 'PRD_PERCENTUAL_GAS_NACIONAL'
      Origin = 'PRD_PERCENTUAL_GAS_NACIONAL'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_PRODUTOPRD_PERCENTUAL_GAS_IMPORTADO: TBCDField
      FieldName = 'PRD_PERCENTUAL_GAS_IMPORTADO'
      Origin = 'PRD_PERCENTUAL_GAS_IMPORTADO'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_PRODUTOPRD_PRECO_KG_ICMS: TBCDField
      FieldName = 'PRD_PRECO_KG_ICMS'
      Origin = 'PRD_PRECO_KG_ICMS'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_PRODUTOPRD_KG_UNID_GLP: TBCDField
      FieldName = 'PRD_KG_UNID_GLP'
      Origin = 'PRD_KG_UNID_GLP'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_PRODUTOPRD_DESC_PROD_ANP: TStringField
      FieldName = 'PRD_DESC_PROD_ANP'
      Origin = 'PRD_DESC_PROD_ANP'
      Size = 255
    end
    object fdqryLISTA_PRODUTOPRD_CONGELADOR: TIntegerField
      FieldName = 'PRD_CONGELADOR'
      Origin = 'PRD_CONGELADOR'
    end
    object fdqryLISTA_PRODUTOPRD_GELADEIRA: TIntegerField
      FieldName = 'PRD_GELADEIRA'
      Origin = 'PRD_GELADEIRA'
    end
    object fdqryLISTA_PRODUTOPRD_FORNECEDOR: TIntegerField
      FieldName = 'PRD_FORNECEDOR'
      Origin = 'PRD_FORNECEDOR'
    end
    object fdqryLISTA_PRODUTOPRD_CUSTO1: TBCDField
      FieldName = 'PRD_CUSTO1'
      Origin = 'PRD_CUSTO1'
      Precision = 18
    end
    object fdqryLISTA_PRODUTOPRD_CUSTO2: TBCDField
      FieldName = 'PRD_CUSTO2'
      Origin = 'PRD_CUSTO2'
      Precision = 18
    end
    object fdqryLISTA_PRODUTOPRD_CUSTO3: TBCDField
      FieldName = 'PRD_CUSTO3'
      Origin = 'PRD_CUSTO3'
      Precision = 18
    end
    object fdqryLISTA_PRODUTOPRD_PERC1: TBCDField
      FieldName = 'PRD_PERC1'
      Origin = 'PRD_PERC1'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRD_PERC2: TBCDField
      FieldName = 'PRD_PERC2'
      Origin = 'PRD_PERC2'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRD_STATUS_CIRCULACAO: TStringField
      FieldName = 'PRD_STATUS_CIRCULACAO'
      Origin = 'PRD_STATUS_CIRCULACAO'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_ESPECIAL: TStringField
      FieldName = 'PRD_ESPECIAL'
      Origin = 'PRD_ESPECIAL'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_PRECO_VENDA_ATACADO: TBCDField
      FieldName = 'PRD_PRECO_VENDA_ATACADO'
      Origin = 'PRD_PRECO_VENDA_ATACADO'
      Precision = 18
    end
    object fdqryLISTA_PRODUTOPRD_PRECO_VENDA_VAREJO: TBCDField
      FieldName = 'PRD_PRECO_VENDA_VAREJO'
      Origin = 'PRD_PRECO_VENDA_VAREJO'
      Precision = 18
    end
    object fdqryLISTA_PRODUTOPRD_PRECO_VENDA_SHOPPING: TBCDField
      FieldName = 'PRD_PRECO_VENDA_SHOPPING'
      Origin = 'PRD_PRECO_VENDA_SHOPPING'
      Precision = 18
    end
    object fdqryLISTA_PRODUTOPRD_MEDICAMENTO: TStringField
      FieldName = 'PRD_MEDICAMENTO'
      Origin = 'PRD_MEDICAMENTO'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_PRECO_MAX_CONSUMIDOR: TBCDField
      FieldName = 'PRD_PRECO_MAX_CONSUMIDOR'
      Origin = 'PRD_PRECO_MAX_CONSUMIDOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRD_CODIGO_ANVISA: TStringField
      FieldName = 'PRD_CODIGO_ANVISA'
      Origin = 'PRD_CODIGO_ANVISA'
      Size = 15
    end
    object fdqryLISTA_PRODUTOPRD_RET: TStringField
      FieldName = 'PRD_RET'
      Origin = 'PRD_RET'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_RET_BASE_CFINAL_FORA: TBCDField
      FieldName = 'PRD_RET_BASE_CFINAL_FORA'
      Origin = 'PRD_RET_BASE_CFINAL_FORA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRD_RET_BASE_REVENDA_FORA: TBCDField
      FieldName = 'PRD_RET_BASE_REVENDA_FORA'
      Origin = 'PRD_RET_BASE_REVENDA_FORA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRD_RET_BASE_CFINAL_DENTRO: TBCDField
      FieldName = 'PRD_RET_BASE_CFINAL_DENTRO'
      Origin = 'PRD_RET_BASE_CFINAL_DENTRO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRD_RET_BASE_REVENDA_DENTRO: TBCDField
      FieldName = 'PRD_RET_BASE_REVENDA_DENTRO'
      Origin = 'PRD_RET_BASE_REVENDA_DENTRO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRD_DT_CONSULTA_IMENDES: TDateField
      FieldName = 'PRD_DT_CONSULTA_IMENDES'
      Origin = 'PRD_DT_CONSULTA_IMENDES'
    end
    object fdqryLISTA_PRODUTOPRD_STATUS_CONSULTA_IMENDES: TStringField
      FieldName = 'PRD_STATUS_CONSULTA_IMENDES'
      Origin = 'PRD_STATUS_CONSULTA_IMENDES'
      Size = 2000
    end
    object fdqryLISTA_PRODUTOPRD_HR_CONSULTA_IMENDES: TTimeField
      FieldName = 'PRD_HR_CONSULTA_IMENDES'
      Origin = 'PRD_HR_CONSULTA_IMENDES'
    end
    object fdqryLISTA_PRODUTOPRD_CONTROLE_IMENDES: TIntegerField
      FieldName = 'PRD_CONTROLE_IMENDES'
      Origin = 'PRD_CONTROLE_IMENDES'
    end
    object fdqryLISTA_PRODUTOPRD_CODIGO_IMENDES: TIntegerField
      FieldName = 'PRD_CODIGO_IMENDES'
      Origin = 'PRD_CODIGO_IMENDES'
    end
    object fdqryLISTA_PRODUTOPRD_IMAGEM: TBlobField
      FieldName = 'PRD_IMAGEM'
      Origin = 'PRD_IMAGEM'
    end
    object fdqryLISTA_PRODUTOPRD_CONTROLA_LOTE: TStringField
      FieldName = 'PRD_CONTROLA_LOTE'
      Origin = 'PRD_CONTROLA_LOTE'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_CODIGO: TStringField
      FieldName = 'PRD_CODIGO'
      Origin = 'PRD_CODIGO'
    end
    object fdqryLISTA_PRODUTOPRD_GERENCIAL: TStringField
      FieldName = 'PRD_GERENCIAL'
      Origin = 'PRD_GERENCIAL'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_INFORMAR_TOTAL: TStringField
      FieldName = 'PRD_INFORMAR_TOTAL'
      Origin = 'PRD_INFORMAR_TOTAL'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_SISTEMA: TStringField
      FieldName = 'PRD_SISTEMA'
      Origin = 'PRD_SISTEMA'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_SETOR: TIntegerField
      FieldName = 'PRD_SETOR'
      Origin = 'PRD_SETOR'
    end
    object fdqryLISTA_PRODUTOPRD_IMPRIMIR_RESTAURANTE: TStringField
      FieldName = 'PRD_IMPRIMIR_RESTAURANTE'
      Origin = 'PRD_IMPRIMIR_RESTAURANTE'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_STATUS_RESTAURANTE: TStringField
      FieldName = 'PRD_STATUS_RESTAURANTE'
      Origin = 'PRD_STATUS_RESTAURANTE'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_ATUAL_FORN: TStringField
      FieldName = 'PRD_ATUAL_FORN'
      Origin = 'PRD_ATUAL_FORN'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_OBS_RESUMIDA: TStringField
      FieldName = 'PRD_OBS_RESUMIDA'
      Origin = 'PRD_OBS_RESUMIDA'
      Size = 200
    end
    object fdqryLISTA_PRODUTOPRD_ALTERAR_PRECO: TStringField
      FieldName = 'PRD_ALTERAR_PRECO'
      Origin = 'PRD_ALTERAR_PRECO'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_OBRIGAR_VALIDADE_LOTE: TStringField
      FieldName = 'PRD_OBRIGAR_VALIDADE_LOTE'
      Origin = 'PRD_OBRIGAR_VALIDADE_LOTE'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_VALIDAR_QTDE_LOTE: TStringField
      FieldName = 'PRD_VALIDAR_QTDE_LOTE'
      Origin = 'PRD_VALIDAR_QTDE_LOTE'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_USAR_LIGACAO: TStringField
      FieldName = 'PRD_USAR_LIGACAO'
      Origin = 'PRD_USAR_LIGACAO'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_PRODUTO_NF: TIntegerField
      FieldName = 'PRD_PRODUTO_NF'
      Origin = 'PRD_PRODUTO_NF'
    end
    object fdqryLISTA_PRODUTOPRD_VASILHAME: TIntegerField
      FieldName = 'PRD_VASILHAME'
      Origin = 'PRD_VASILHAME'
    end
    object fdqryLISTA_PRODUTOPRD_STATUS_VASILHAME: TStringField
      FieldName = 'PRD_STATUS_VASILHAME'
      Origin = 'PRD_STATUS_VASILHAME'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_MOEDA: TIntegerField
      FieldName = 'PRD_MOEDA'
      Origin = 'PRD_MOEDA'
    end
    object fdqryLISTA_PRODUTOPRD_IFOOD: TStringField
      FieldName = 'PRD_IFOOD'
      Origin = 'PRD_IFOOD'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_WORDPRESS: TStringField
      FieldName = 'PRD_WORDPRESS'
      Origin = 'PRD_WORDPRESS'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_PRECO_MINIMO: TFMTBCDField
      FieldName = 'PRD_PRECO_MINIMO'
      Origin = 'PRD_PRECO_MINIMO'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTOPRD_FAVORITO: TStringField
      FieldName = 'PRD_FAVORITO'
      Origin = 'PRD_FAVORITO'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_TIPO_VALIDADE: TStringField
      FieldName = 'PRD_TIPO_VALIDADE'
      Origin = 'PRD_TIPO_VALIDADE'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_VALOR_VALIDADE: TIntegerField
      FieldName = 'PRD_VALOR_VALIDADE'
      Origin = 'PRD_VALOR_VALIDADE'
    end
    object fdqryLISTA_PRODUTOPRD_FORN_LOTE: TStringField
      FieldName = 'PRD_FORN_LOTE'
      Origin = 'PRD_FORN_LOTE'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_INFADPROD: TStringField
      FieldName = 'PRD_INFADPROD'
      Origin = 'PRD_INFADPROD'
      Size = 500
    end
    object fdqryLISTA_PRODUTOPRD_TIPO_VALOR_PROM: TStringField
      FieldName = 'PRD_TIPO_VALOR_PROM'
      Origin = 'PRD_TIPO_VALOR_PROM'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_CASAS_DECIMAIS_PRECO: TIntegerField
      FieldName = 'PRD_CASAS_DECIMAIS_PRECO'
      Origin = 'PRD_CASAS_DECIMAIS_PRECO'
    end
    object fdqryLISTA_PRODUTOPRD_ID_IFOOD: TStringField
      FieldName = 'PRD_ID_IFOOD'
      Origin = 'PRD_ID_IFOOD'
      Size = 100
    end
    object fdqryLISTA_PRODUTOPRD_PRECO_MINIMO_PERC: TBCDField
      FieldName = 'PRD_PRECO_MINIMO_PERC'
      Origin = 'PRD_PRECO_MINIMO_PERC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRD_CODIGO_FISCAL: TStringField
      FieldName = 'PRD_CODIGO_FISCAL'
      Origin = 'PRD_CODIGO_FISCAL'
      Size = 60
    end
    object fdqryLISTA_PRODUTOPRD_DT_CODIGO: TDateField
      FieldName = 'PRD_DT_CODIGO'
      Origin = 'PRD_DT_CODIGO'
    end
    object fdqryLISTA_PRODUTOPRD_CODIGO_FISCAL_ANT: TStringField
      FieldName = 'PRD_CODIGO_FISCAL_ANT'
      Origin = 'PRD_CODIGO_FISCAL_ANT'
      Size = 60
    end
    object fdqryLISTA_PRODUTOPRD_DT_CODIGO_ANT: TDateField
      FieldName = 'PRD_DT_CODIGO_ANT'
      Origin = 'PRD_DT_CODIGO_ANT'
    end
    object fdqryLISTA_PRODUTOPRD_VENDER_AREA_VOLUME: TStringField
      FieldName = 'PRD_VENDER_AREA_VOLUME'
      Origin = 'PRD_VENDER_AREA_VOLUME'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_QUARENTENA_AO_PRODUZIR: TStringField
      FieldName = 'PRD_QUARENTENA_AO_PRODUZIR'
      Origin = 'PRD_QUARENTENA_AO_PRODUZIR'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_QUARENTENA_DIAS: TIntegerField
      FieldName = 'PRD_QUARENTENA_DIAS'
      Origin = 'PRD_QUARENTENA_DIAS'
    end
    object fdqryLISTA_PRODUTOPRD_TRAY: TStringField
      FieldName = 'PRD_TRAY'
      Origin = 'PRD_TRAY'
      Size = 100
    end
    object fdqryLISTA_PRODUTOPRD_LARGURA: TFMTBCDField
      FieldName = 'PRD_LARGURA'
      Origin = 'PRD_LARGURA'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTOPRD_ALTURA: TFMTBCDField
      FieldName = 'PRD_ALTURA'
      Origin = 'PRD_ALTURA'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTOPRD_PROFUNDIDADE: TFMTBCDField
      FieldName = 'PRD_PROFUNDIDADE'
      Origin = 'PRD_PROFUNDIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTOPRD_PIZZA: TStringField
      FieldName = 'PRD_PIZZA'
      Origin = 'PRD_PIZZA'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_NR_PEDACOS: TIntegerField
      FieldName = 'PRD_NR_PEDACOS'
      Origin = 'PRD_NR_PEDACOS'
    end
    object fdqryLISTA_PRODUTOPRD_MAX_SABORES: TIntegerField
      FieldName = 'PRD_MAX_SABORES'
      Origin = 'PRD_MAX_SABORES'
    end
    object fdqryLISTA_PRODUTOPRD_MONTAR_PRECO_SABORES: TStringField
      FieldName = 'PRD_MONTAR_PRECO_SABORES'
      Origin = 'PRD_MONTAR_PRECO_SABORES'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_TIPO_CASHBACK: TStringField
      FieldName = 'PRD_TIPO_CASHBACK'
      Origin = 'PRD_TIPO_CASHBACK'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_VALOR_CASHBACK: TBCDField
      FieldName = 'PRD_VALOR_CASHBACK'
      Origin = 'PRD_VALOR_CASHBACK'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRD_SOLICITA_COD_DEV_VASILHAME: TStringField
      FieldName = 'PRD_SOLICITA_COD_DEV_VASILHAME'
      Origin = 'PRD_SOLICITA_COD_DEV_VASILHAME'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_AREA_CAIXA: TFMTBCDField
      FieldName = 'PRD_AREA_CAIXA'
      Origin = 'PRD_AREA_CAIXA'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTOPRD_ID_WORDPRESS: TStringField
      FieldName = 'PRD_ID_WORDPRESS'
      Origin = 'PRD_ID_WORDPRESS'
      Size = 100
    end
    object fdqryLISTA_PRODUTOPRD_URL_BBIMG: TStringField
      FieldName = 'PRD_URL_BBIMG'
      Origin = 'PRD_URL_BBIMG'
      Size = 2000
    end
    object fdqryLISTA_PRODUTOPRD_APLICAR_TX_SERVICO: TStringField
      FieldName = 'PRD_APLICAR_TX_SERVICO'
      Origin = 'PRD_APLICAR_TX_SERVICO'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_TIPO_VARIACAO: TIntegerField
      FieldName = 'PRD_TIPO_VARIACAO'
      Origin = 'PRD_TIPO_VARIACAO'
    end
    object fdqryLISTA_PRODUTOPRD_ID_MELI: TStringField
      FieldName = 'PRD_ID_MELI'
      Origin = 'PRD_ID_MELI'
      Size = 50
    end
    object fdqryLISTA_PRODUTOPRD_SKU: TStringField
      FieldName = 'PRD_SKU'
      Origin = 'PRD_SKU'
      Size = 100
    end
    object fdqryLISTA_PRODUTOPRD_ULTIMO_ENVIO_ECOMMERCE: TSQLTimeStampField
      FieldName = 'PRD_ULTIMO_ENVIO_ECOMMERCE'
      Origin = 'PRD_ULTIMO_ENVIO_ECOMMERCE'
    end
    object fdqryLISTA_PRODUTOPRD_IFOOD_SERVES: TStringField
      FieldName = 'PRD_IFOOD_SERVES'
      Origin = 'PRD_IFOOD_SERVES'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_QTD_MAX_SENHA: TFMTBCDField
      FieldName = 'PRD_QTD_MAX_SENHA'
      Origin = 'PRD_QTD_MAX_SENHA'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTOPRD_PRECO_COMPRA: TFMTBCDField
      FieldName = 'PRD_PRECO_COMPRA'
      Origin = 'PRD_PRECO_COMPRA'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTOPRD_CUSTO_AQUISICAO: TFMTBCDField
      FieldName = 'PRD_CUSTO_AQUISICAO'
      Origin = 'PRD_CUSTO_AQUISICAO'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTOPRD_CUSTO_CONTABIL: TFMTBCDField
      FieldName = 'PRD_CUSTO_CONTABIL'
      Origin = 'PRD_CUSTO_CONTABIL'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTOPRD_INF_ADC_C177: TStringField
      FieldName = 'PRD_INF_ADC_C177'
      Origin = 'PRD_INF_ADC_C177'
      Size = 30
    end
    object fdqryLISTA_PRODUTOPRD_CESTA_BASICA: TStringField
      FieldName = 'PRD_CESTA_BASICA'
      Origin = 'PRD_CESTA_BASICA'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_REFEICAO: TStringField
      FieldName = 'PRD_REFEICAO'
      Origin = 'PRD_REFEICAO'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_COD_BARRAS_1: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_COD_BARRAS_1'
      Origin = 'PRDC_COD_BARRAS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PRODUTOPGRU_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PRODUTOPSGR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PSGR_DESCRICAO'
      Origin = 'PSGR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PRODUTOPMAR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PMAR_DESCRICAO'
      Origin = 'PMAR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PRODUTOUN_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'UN_DESCRICAO'
      Origin = 'UN_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_PRODUTOFOR_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FOR_NOME'
      Origin = 'PES_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PRODUTOPRDT_EMPRESA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_EMPRESA'
      Origin = 'PRDT_EMPRESA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PRODUTOPRDT_PRODUTO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_PRODUTO'
      Origin = 'PRDT_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PRODUTOPRDT_TIPO_PRODUTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_TIPO_PRODUTO'
      Origin = 'PRDT_TIPO_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_ICMS_CST: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_ICMS_CST'
      Origin = 'PRDT_ICMS_CST'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_ICMS_ALIQ: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_ICMS_ALIQ'
      Origin = 'PRDT_ICMS_ALIQ'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_IPI_CST: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_IPI_CST'
      Origin = 'PRDT_IPI_CST'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_IPI_ALIQ: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_IPI_ALIQ'
      Origin = 'PRDT_IPI_ALIQ'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_PIS_CST_SAI: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_PIS_CST_SAI'
      Origin = 'PRDT_PIS_CST_SAI'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_PIS_NAT: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_PIS_NAT'
      Origin = 'PRDT_PIS_NAT'
      ProviderFlags = []
      ReadOnly = True
      Size = 3
    end
    object fdqryLISTA_PRODUTOPRDT_PIS_ALIQ_SAI: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_PIS_ALIQ_SAI'
      Origin = 'PRDT_PIS_ALIQ_SAI'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_PIS_CST_ENT: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_PIS_CST_ENT'
      Origin = 'PRDT_PIS_CST_ENT'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_PIS_ALIQ_ENT: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_PIS_ALIQ_ENT'
      Origin = 'PRDT_PIS_ALIQ_ENT'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_CONFINS_CST_SAI: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_CONFINS_CST_SAI'
      Origin = 'PRDT_CONFINS_CST_SAI'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_CONFINS_NAT: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_CONFINS_NAT'
      Origin = 'PRDT_CONFINS_NAT'
      ProviderFlags = []
      ReadOnly = True
      Size = 3
    end
    object fdqryLISTA_PRODUTOPRDT_CONFINS_ALIQ_SAI: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_CONFINS_ALIQ_SAI'
      Origin = 'PRDT_CONFINS_ALIQ_SAI'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_CONFINS_CST_ENT: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_CONFINS_CST_ENT'
      Origin = 'PRDT_CONFINS_CST_ENT'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_CONFINS_ALIQ_ENT: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_CONFINS_ALIQ_ENT'
      Origin = 'PRDT_CONFINS_ALIQ_ENT'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_ICMS_ORIGEM: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_ICMS_ORIGEM'
      Origin = 'PRDT_ICMS_ORIGEM'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRDT_ICMS_CSOSN: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_ICMS_CSOSN'
      Origin = 'PRDT_ICMS_CSOSN'
      ProviderFlags = []
      ReadOnly = True
      Size = 4
    end
    object fdqryLISTA_PRODUTOPRDT_ICMS_ALIQ_CRED: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_ICMS_ALIQ_CRED'
      Origin = 'PRDT_ICMS_ALIQ_CRED'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_ICMS_MVA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_ICMS_MVA'
      Origin = 'PRDT_ICMS_MVA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_TRIBUTACAO_ECF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_TRIBUTACAO_ECF'
      Origin = 'PRDT_TRIBUTACAO_ECF'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRDT_ICMS_ST_MOD_BC: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_ICMS_ST_MOD_BC'
      Origin = 'PRDT_ICMS_ST_MOD_BC'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PRODUTOPRDT_ICMS_ST_ALIQ: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_ICMS_ST_ALIQ'
      Origin = 'PRDT_ICMS_ST_ALIQ'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_ICMS_ST_RED_BC: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_ICMS_ST_RED_BC'
      Origin = 'PRDT_ICMS_ST_RED_BC'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_ICMS_RED_BC: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_ICMS_RED_BC'
      Origin = 'PRDT_ICMS_RED_BC'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_GRUPO_TRIB: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_GRUPO_TRIB'
      Origin = 'PRDT_GRUPO_TRIB'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PRODUTOPRDT_CEST: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_CEST'
      Origin = 'PRDT_CEST'
      ProviderFlags = []
      ReadOnly = True
      Size = 7
    end
    object fdqryLISTA_PRODUTOPRDT_CEST_NCM: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_CEST_NCM'
      Origin = 'PRDT_CEST_NCM'
      ProviderFlags = []
      ReadOnly = True
      Size = 8
    end
    object fdqryLISTA_PRODUTOPRDT_CALCULA_FCI: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_CALCULA_FCI'
      Origin = 'PRDT_CALCULA_FCI'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRDT_CODIGO_FCI: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_CODIGO_FCI'
      Origin = 'PRDT_CODIGO_FCI'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_PRODUTOPRDT_CONTEUDO_IMPORTACAO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_CONTEUDO_IMPORTACAO'
      Origin = 'PRDT_CONTEUDO_IMPORTACAO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_ULTIMO_FCI: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_ULTIMO_FCI'
      Origin = 'PRDT_ULTIMO_FCI'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PRODUTOPRDT_DT_FCI: TSQLTimeStampField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_DT_FCI'
      Origin = 'PRDT_DT_FCI'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PRODUTOPRDT_FCP_ALIQ: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_FCP_ALIQ'
      Origin = 'PRDT_FCP_ALIQ'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_FCP_ST_ALIQ: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_FCP_ST_ALIQ'
      Origin = 'PRDT_FCP_ST_ALIQ'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_FCP_ST_BC_RET: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_FCP_ST_BC_RET'
      Origin = 'PRDT_FCP_ST_BC_RET'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_FCP_ST_VALOR_RET: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_FCP_ST_VALOR_RET'
      Origin = 'PRDT_FCP_ST_VALOR_RET'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_ST_BC_RET: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_ST_BC_RET'
      Origin = 'PRDT_ST_BC_RET'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_ST_VALOR_RET: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_ST_VALOR_RET'
      Origin = 'PRDT_ST_VALOR_RET'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_ICMS_VALOR_RET: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_ICMS_VALOR_RET'
      Origin = 'PRDT_ICMS_VALOR_RET'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_FCP_ST_ALIQ_RET: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_FCP_ST_ALIQ_RET'
      Origin = 'PRDT_FCP_ST_ALIQ_RET'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_MOT_DESON: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_MOT_DESON'
      Origin = 'PRDT_MOT_DESON'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PRODUTOPRDT_COD_BENEF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_COD_BENEF'
      Origin = 'PRDT_COD_BENEF'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_PRODUTOPRDT_DIF_ALIQ: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_DIF_ALIQ'
      Origin = 'PRDT_DIF_ALIQ'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_IPI_CST_ENT: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_IPI_CST_ENT'
      Origin = 'PRDT_IPI_CST_ENT'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_IPI_ALIQ_ENT: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_IPI_ALIQ_ENT'
      Origin = 'PRDT_IPI_ALIQ_ENT'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_IRRF_ALIQ: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_IRRF_ALIQ'
      Origin = 'PRDT_IRRF_ALIQ'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_AMPARO_LEGAL_IMENDES: TBlobField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_AMPARO_LEGAL_IMENDES'
      Origin = 'PRDT_AMPARO_LEGAL_IMENDES'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PRODUTOPRDT_IPI_ENQ: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_IPI_ENQ'
      Origin = 'PRDT_IPI_ENQ'
      ProviderFlags = []
      ReadOnly = True
      Size = 3
    end
    object fdqryLISTA_PRODUTOPRDT_ICMS_BC: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_ICMS_BC'
      Origin = 'PRDT_ICMS_BC'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_ICMS_MONO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_ICMS_MONO'
      Origin = 'PRDT_ICMS_MONO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryLISTA_PRODUTOPRDT_ICMS_MONO_RETEN: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_ICMS_MONO_RETEN'
      Origin = 'PRDT_ICMS_MONO_RETEN'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryLISTA_PRODUTOPRDT_ICMS_RED_MONO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_ICMS_RED_MONO'
      Origin = 'PRDT_ICMS_RED_MONO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryLISTA_PRODUTOPRDT_ICMS_MOT_RED_MONO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_ICMS_MOT_RED_MONO'
      Origin = 'PRDT_ICMS_MOT_RED_MONO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRDT_ICMS_MONO_RET: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_ICMS_MONO_RET'
      Origin = 'PRDT_ICMS_MONO_RET'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryLISTA_PRODUTOPRDT_MONO_DIF_ALIQ: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_MONO_DIF_ALIQ'
      Origin = 'PRDT_MONO_DIF_ALIQ'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryLISTA_PRODUTOPRDT_COD_CRED_PRESUMIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_COD_CRED_PRESUMIDO'
      Origin = 'PRDT_COD_CRED_PRESUMIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_PRODUTOPRDT_CRED_PRESUMIDO_ALIQ: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_CRED_PRESUMIDO_ALIQ'
      Origin = 'PRDT_CRED_PRESUMIDO_ALIQ'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_REGRA_TRIBUTARIA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_REGRA_TRIBUTARIA'
      Origin = 'PRDT_REGRA_TRIBUTARIA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PRODUTOPRDT_TIPO_CREDITO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_TIPO_CREDITO'
      Origin = 'PRDT_TIPO_CREDITO'
      ProviderFlags = []
      ReadOnly = True
      Size = 3
    end
    object fdqryLISTA_PRODUTOPRDT_CONTRIB_SOCIAL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_CONTRIB_SOCIAL'
      Origin = 'PRDT_CONTRIB_SOCIAL'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_PRODUTOPRDT_ICMS_MOD_BC: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_ICMS_MOD_BC'
      Origin = 'PRDT_ICMS_MOD_BC'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PRODUTORTB_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'RTB_DESCRICAO'
      Origin = 'RTB_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1000
    end
    object fdqryLISTA_PRODUTORTB_CLASS_TRIB: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'RTB_CLASS_TRIB'
      Origin = 'RTB_CLASS_TRIB'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PRODUTOPMED_PRODUTO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PMED_PRODUTO'
      Origin = 'PMED_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PRODUTOPMED_EMPRESA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PMED_EMPRESA'
      Origin = 'PMED_EMPRESA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PRODUTOPMED_COD_ANVISA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PMED_COD_ANVISA'
      Origin = 'PMED_COD_ANVISA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PRODUTOPMED_MOTIVO_ISENCAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PMED_MOTIVO_ISENCAO'
      Origin = 'PMED_MOTIVO_ISENCAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 255
    end
    object fdqryLISTA_PRODUTOPMED_PRECO_MAX_CONSUMIDOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PMED_PRECO_MAX_CONSUMIDOR'
      Origin = 'PMED_PRECO_MAX_CONSUMIDOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTONCM_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NCM_STATUS'
      Origin = 'NCM_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_PRODUTOEMP_FANTASIA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_FANTASIA'
      Origin = 'EMP_FANTASIA'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dsLISTA_PRODUTO: TDataSource
    DataSet = fdqryLISTA_PRODUTO
    Left = 144
    Top = 80
  end
end
