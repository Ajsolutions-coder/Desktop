object DMImendes: TDMImendes
  Height = 652
  Width = 1936
  object fdmtbLISTA_CONSULTA_IMENDES: TFDMemTable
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
    Left = 168
    Top = 192
    object fdmtbLISTA_CONSULTA_IMENDESPRD_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PRD_STATUS'
      Origin = 'PRD_STATUS'
      Size = 1
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRD_ID: TIntegerField
      DisplayLabel = 'ID'
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRD_CODIGO: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PRD_CODIGO'
      Origin = 'PRD_CODIGO'
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRD_COD_BARRAS: TStringField
      DisplayLabel = 'C'#243'digo Barras'
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRD_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRD_UN_VENDA: TStringField
      DisplayLabel = 'Unidade'
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 6
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRD_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'PRD_TIPO_PRODUTO'
      Origin = 'PRD_TIPO_PRODUTO'
      Size = 1
    end
    object fdmtbLISTA_CONSULTA_IMENDESPGRU_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Grupo'
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      Size = 100
    end
    object fdmtbLISTA_CONSULTA_IMENDESPSGR_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Sub Grupo'
      FieldName = 'PSGR_DESCRICAO'
      Origin = 'PSGR_DESCRICAO'
      Size = 100
    end
    object fdmtbLISTA_CONSULTA_IMENDESPMAR_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Marca'
      FieldName = 'PMAR_DESCRICAO'
      Origin = 'PMAR_DESCRICAO'
      Size = 100
    end
    object fdmtbLISTA_CONSULTA_IMENDESSET_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Setor'
      FieldName = 'SET_DESCRICAO'
      Origin = 'SET_DESCRICAO'
      Size = 100
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRD_NCM: TStringField
      DisplayLabel = 'NCM'
      FieldName = 'PRD_NCM'
      Origin = 'PRD_NCM'
      Size = 10
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRD_NCM_NOVO: TStringField
      DisplayLabel = '(*) NCM'
      FieldName = 'PRD_NCM_NOVO'
      Size = 10
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_CEST: TStringField
      DisplayLabel = 'CEST'
      FieldName = 'PRDT_CEST'
      Origin = 'PRDT_CEST'
      Size = 7
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_CEST_NOVO: TStringField
      DisplayLabel = '(*) CEST'
      FieldName = 'PRDT_CEST_NOVO'
      Size = 10
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_PIS_CST_ENT: TStringField
      DisplayLabel = 'CST PIS/COFINS Entrada'
      FieldName = 'PRDT_PIS_CST_ENT'
      Origin = 'PRDT_PIS_CST_ENT'
      Size = 2
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_PIS_CST_ENT_NOVO: TStringField
      DisplayLabel = '(*) CST PIS/COFINS Entrada'
      FieldName = 'PRDT_PIS_CST_ENT_NOVO'
      Size = 10
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_PIS_CST_SAI: TStringField
      DisplayLabel = 'CST PIS/COFINS Sa'#237'da'
      FieldName = 'PRDT_PIS_CST_SAI'
      Origin = 'PRDT_PIS_CST_SAI'
      Size = 2
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_PIS_CST_SAI_NOVO: TStringField
      DisplayLabel = '(*) CST PIS/COFINS Sa'#237'da'
      FieldName = 'PRDT_PIS_CST_SAI_NOVO'
      Size = 10
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_PIS_ALIQ_SAI: TBCDField
      DisplayLabel = 'PIS ALIQ Sa'#237'da'
      FieldName = 'PRDT_PIS_ALIQ_SAI'
      Origin = 'PRDT_PIS_ALIQ_SAI'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_PIS_ALIQ_SAI_NOVO: TCurrencyField
      DisplayLabel = '(*) PIS ALIQ Sa'#237'da'
      FieldName = 'PRDT_PIS_ALIQ_SAI_NOVO'
      DisplayFormat = ',0.00'
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_CONFINS_ALIQ_SAI: TBCDField
      DisplayLabel = 'COFINS ALIQ Sa'#237'da'
      FieldName = 'PRDT_CONFINS_ALIQ_SAI'
      Origin = 'PRDT_CONFINS_ALIQ_SAI'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_CONFINS_ALIQ_SAI_NOVO: TCurrencyField
      DisplayLabel = '(*) COFINS ALIQ Sa'#237'da'
      FieldName = 'PRDT_CONFINS_ALIQ_SAI_NOVO'
      DisplayFormat = ',0.00'
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_PIS_ALIQ_ENT: TBCDField
      DisplayLabel = 'PIS ALIQ Ent.'
      FieldName = 'PRDT_PIS_ALIQ_ENT'
      Origin = 'PRDT_PIS_ALIQ_ENT'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_PIS_ALIQ_ENT_NOVO: TCurrencyField
      DisplayLabel = '(*) PIS ALIQ Ent.'
      FieldName = 'PRDT_PIS_ALIQ_ENT_NOVO'
      DisplayFormat = ',0.00'
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_CONFINS_ALIQ_ENT: TBCDField
      DisplayLabel = 'COFINS ALIQ Ent.'
      FieldName = 'PRDT_CONFINS_ALIQ_ENT'
      Origin = 'PRDT_CONFINS_ALIQ_ENT'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_CONFINS_ALIQ_ENT_NOVO: TCurrencyField
      DisplayLabel = '(*) COFINS ALIQ Ent.'
      FieldName = 'PRDT_CONFINS_ALIQ_ENT_NOVO'
      DisplayFormat = ',0.00'
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_PIS_NAT: TStringField
      DisplayLabel = 'Nat. PIS/COFINS'
      FieldName = 'PRDT_PIS_NAT'
      Origin = 'PRDT_PIS_NAT'
      Size = 3
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_PIS_NAT_NOVO: TStringField
      DisplayLabel = '(*) Nat. PIS/COFINS'
      FieldName = 'PRDT_PIS_NAT_NOVO'
      Size = 10
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_IPI_CST: TStringField
      DisplayLabel = 'CST IPI'
      FieldName = 'PRDT_IPI_CST'
      Origin = 'PRDT_IPI_CST'
      Size = 2
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_IPI_CST_NOVO: TStringField
      DisplayLabel = '(*) CST IPI'
      FieldName = 'PRDT_IPI_CST_NOVO'
      Size = 10
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_IPI_CST_ENT: TStringField
      DisplayLabel = 'CST IPI Entrada'
      FieldName = 'PRDT_IPI_CST_ENT'
      Origin = 'PRDT_IPI_CST_ENT'
      Size = 2
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_IPI_CST_ENT_NOVO: TStringField
      DisplayLabel = '(*) CST IPI Entrada'
      FieldName = 'PRDT_IPI_CST_ENT_NOVO'
      Size = 10
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_IPI_ALIQ: TBCDField
      DisplayLabel = 'Aliq. IPI'
      FieldName = 'PRDT_IPI_ALIQ'
      Origin = 'PRDT_IPI_ALIQ'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_IPI_ALIQ_NOVO: TCurrencyField
      DisplayLabel = '(*) Aliq. IPI'
      FieldName = 'PRDT_IPI_ALIQ_NOVO'
      DisplayFormat = ',0.00'
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_IPI_ENQ: TStringField
      DisplayLabel = 'IPI Enq.'
      FieldName = 'PRDT_IPI_ENQ'
      Origin = 'PRDT_IPI_ENQ'
      Size = 3
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_IPI_ENQ_NOVO: TStringField
      DisplayLabel = '(*) IPI Enq.'
      FieldName = 'PRDT_IPI_ENQ_NOVO'
      Size = 10
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_ICMS_ORIGEM: TStringField
      DisplayLabel = 'ICMS Origem'
      FieldName = 'PRDT_ICMS_ORIGEM'
      Origin = 'PRDT_ICMS_ORIGEM'
      Size = 1
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_ICMS_ORIGEM_NOVO: TStringField
      DisplayLabel = '(*) ICMS Origem'
      FieldName = 'PRDT_ICMS_ORIGEM_NOVO'
      Size = 10
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_ICMS_CST: TStringField
      DisplayLabel = 'CST'
      FieldName = 'PRDT_ICMS_CST'
      Origin = 'PRDT_ICMS_CST'
      Size = 2
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_ICMS_CST_NOVO: TStringField
      DisplayLabel = '(*) CST'
      FieldName = 'PRDT_ICMS_CST_NOVO'
      Size = 10
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_ICMS_ALIQ: TBCDField
      DisplayLabel = 'ICMS Aliq'
      FieldName = 'PRDT_ICMS_ALIQ'
      Origin = 'PRDT_ICMS_ALIQ'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_ICMS_ALIQ_NOVO: TCurrencyField
      DisplayLabel = '(*) ICMS Aliq'
      FieldName = 'PRDT_ICMS_ALIQ_NOVO'
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_ICMS_CSOSN: TStringField
      DisplayLabel = 'CSOSN'
      FieldName = 'PRDT_ICMS_CSOSN'
      Origin = 'PRDT_ICMS_CSOSN'
      Size = 4
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_ICMS_CSOSN_NOVO: TStringField
      DisplayLabel = '(*) CSOSN'
      FieldName = 'PRDT_ICMS_CSOSN_NOVO'
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_DIF_ALIQ: TBCDField
      DisplayLabel = 'Dif. Aliq'
      FieldName = 'PRDT_DIF_ALIQ'
      Origin = 'PRDT_DIF_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_DIF_ALIQ_NOVO: TCurrencyField
      DisplayLabel = '(*) Dif. Aliq'
      FieldName = 'PRDT_DIF_ALIQ_NOVO'
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_COD_BENEF: TStringField
      DisplayLabel = 'C'#243'digo Benef'#237'cio'
      FieldName = 'PRDT_COD_BENEF'
      Origin = 'PRDT_COD_BENEF'
      Size = 10
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_COD_BENEF_NOVO: TStringField
      DisplayLabel = '(*) C'#243'digo Benef'#237'cio'
      FieldName = 'PRDT_COD_BENEF_NOVO'
      Size = 10
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_ICMS_RED_BC: TBCDField
      DisplayLabel = 'Red. BC ICMS'
      FieldName = 'PRDT_ICMS_RED_BC'
      Origin = 'PRDT_ICMS_RED_BC'
      DisplayFormat = ',0.00'
      Precision = 18
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_ICMS_RED_BC_NOVO: TCurrencyField
      DisplayLabel = '(*) Red. BC ICMS'
      FieldName = 'PRDT_ICMS_RED_BC_NOVO'
      DisplayFormat = ',0.00'
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_FCP_ALIQ: TBCDField
      DisplayLabel = 'FCP(%)'
      FieldName = 'PRDT_FCP_ALIQ'
      Origin = 'PRDT_FCP_ALIQ'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_FCP_ALIQ_NOVO: TCurrencyField
      DisplayLabel = '(*) FCP(%)'
      FieldName = 'PRDT_FCP_ALIQ_NOVO'
      DisplayFormat = ',0.00'
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_ICMS_ST_RED_BC: TBCDField
      DisplayLabel = 'Red. BC ST'
      FieldName = 'PRDT_ICMS_ST_RED_BC'
      Origin = 'PRDT_ICMS_ST_RED_BC'
      DisplayFormat = ',0.00##'
      Precision = 18
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_ICMS_ST_RED_BC_NOVO: TCurrencyField
      DisplayLabel = 'Red. BC ST'
      FieldName = 'PRDT_ICMS_ST_RED_BC_NOVO'
      DisplayFormat = ',0.00##'
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_ICMS_ST_ALIQ: TBCDField
      DisplayLabel = 'Aliq. ST'
      FieldName = 'PRDT_ICMS_ST_ALIQ'
      Origin = 'PRDT_ICMS_ST_ALIQ'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_ICMS_ST_ALIQ_NOVO: TCurrencyField
      DisplayLabel = '(*) Aliq. ST'
      FieldName = 'PRDT_ICMS_ST_ALIQ_NOVO'
      DisplayFormat = ',0.00'
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_AMPARO_LEGAL_IMENDES: TBlobField
      DisplayLabel = 'Amparo Legal iMendes'
      FieldName = 'PRDT_AMPARO_LEGAL_IMENDES'
      Origin = 'PRDT_AMPARO_LEGAL_IMENDES'
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRDT_AMPARO_LEGAL_IMENDES_NOVO: TBlobField
      DisplayLabel = '(*) Amparo Legal iMendes'
      FieldName = 'PRDT_AMPARO_LEGAL_IMENDES_NOVO'
    end
    object fdmtbLISTA_CONSULTA_IMENDESNCM_STATUS: TStringField
      FieldName = 'NCM_STATUS'
      Origin = 'NCM_STATUS'
      Size = 1
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRD_STATUS_CONSULTA_IMENDES: TStringField
      DisplayLabel = 'Status Consulta iMendes'
      FieldName = 'PRD_STATUS_CONSULTA_IMENDES'
      Origin = 'PRD_STATUS_CONSULTA_IMENDES'
      Size = 2000
    end
    object fdmtbLISTA_CONSULTA_IMENDESPRD_CODIGO_IMENDES: TIntegerField
      DisplayLabel = 'C'#243'digo iMendes'
      FieldName = 'PRD_CODIGO_IMENDES'
      Origin = 'PRD_CODIGO_IMENDES'
    end
  end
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
        ' = tb_prod_sub_grupo.psgr_id)'
      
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
  end
  object dsLISTA_CONSULTA_IMENDES: TDataSource
    DataSet = fdmtbLISTA_CONSULTA_IMENDES
    Left = 168
    Top = 256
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
    Top = 360
  end
  object fdmtbRETORNO_ALTERADOS: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 499
    Top = 424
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
  end
  object dsRETORNO_ALTERADOS: TDataSource
    DataSet = fdmtbRETORNO_ALTERADOS
    Left = 499
    Top = 488
  end
  object dsRETORNO_DEVOLVIDOS: TDataSource
    DataSet = fdmtbRETORNO_DEVOLVIDOS
    Left = 288
    Top = 472
  end
  object fdmtbRETORNO_DEVOLVIDOS: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 288
    Top = 408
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
end
