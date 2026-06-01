object DMNCM: TDMNCM
  Height = 379
  Width = 543
  object dsLISTA_NCM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_NCM
    Left = 63
    Top = 159
  end
  object dsTB_NCM: TDataSource
    DataSet = fdqryTB_NCM
    Left = 223
    Top = 159
  end
  object dsPESQUISA_NCM: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_NCM
    Left = 379
    Top = 159
  end
  object fdtrnsNCM: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 63
    Top = 24
  end
  object fdqryLISTA_NCM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNCM
    SQL.Strings = (
      'select'
      '    tb_ncm.ncm_codigo,'
      '    tb_ncm.ncm_descricao,'
      '    tb_ncm.ncm_status,'
      '    tb_ncm.ncm_tipo,'
      '    tb_ncm.ncm_aliq_nac,'
      '    tb_ncm.ncm_aliq_imp,'
      '    tb_ncm.ncm_aliq_est,'
      '    tb_ncm.ncm_aliq_mun'
      'from tb_ncm'
      'order by tb_ncm.ncm_codigo')
    Left = 63
    Top = 104
    object fdqryLISTA_NCMNCM_CODIGO: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'NCM_CODIGO'
      Origin = 'NCM_CODIGO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 8
    end
    object fdqryLISTA_NCMNCM_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'NCM_DESCRICAO'
      Origin = 'NCM_DESCRICAO'
      Size = 2000
    end
    object fdqryLISTA_NCMNCM_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'NCM_TIPO'
      Origin = 'NCM_TIPO'
      Size = 1
    end
    object fdqryLISTA_NCMNCM_ALIQ_NAC: TBCDField
      DisplayLabel = 'Aliq. Nacional'
      FieldName = 'NCM_ALIQ_NAC'
      Origin = 'NCM_ALIQ_NAC'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NCMNCM_ALIQ_IMP: TBCDField
      DisplayLabel = 'Aliq. Importada'
      FieldName = 'NCM_ALIQ_IMP'
      Origin = 'NCM_ALIQ_IMP'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NCMNCM_ALIQ_EST: TBCDField
      DisplayLabel = 'Aliq. Estadual'
      FieldName = 'NCM_ALIQ_EST'
      Origin = 'NCM_ALIQ_EST'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NCMNCM_ALIQ_MUN: TBCDField
      DisplayLabel = 'Aliq. Municipal'
      FieldName = 'NCM_ALIQ_MUN'
      Origin = 'NCM_ALIQ_MUN'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NCMNCM_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'NCM_STATUS'
      Origin = 'NCM_STATUS'
      Size = 1
    end
  end
  object fdqryTB_NCM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNCM
    SQL.Strings = (
      'select '
      '    tb_ncm.ncm_codigo,'
      '    tb_ncm.ncm_descricao,'
      '    tb_ncm.ncm_status,'
      '    tb_ncm.ncm_tipo,'
      '    tb_ncm.ncm_genero,'
      '    tb_ncm.ncm_aliq_nac,'
      '    tb_ncm.ncm_aliq_imp,'
      '    tb_ncm.ncm_aliq_est,'
      '    tb_ncm.ncm_aliq_mun'
      'from tb_ncm'
      'where '
      '   ('
      '      (tb_ncm.ncm_codigo = :ncm_codigo)'
      '   )')
    Left = 223
    Top = 104
    ParamData = <
      item
        Name = 'NCM_CODIGO'
        DataType = ftString
        ParamType = ptInput
        Size = 8
        Value = Null
      end>
    object fdqryTB_NCMNCM_CODIGO: TStringField
      FieldName = 'NCM_CODIGO'
      Origin = 'NCM_CODIGO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 8
    end
    object fdqryTB_NCMNCM_DESCRICAO: TStringField
      DisplayWidth = 2000
      FieldName = 'NCM_DESCRICAO'
      Origin = 'NCM_DESCRICAO'
      Size = 2000
    end
    object fdqryTB_NCMNCM_TIPO: TStringField
      FieldName = 'NCM_TIPO'
      Origin = 'NCM_TIPO'
      Size = 1
    end
    object fdqryTB_NCMNCM_ALIQ_NAC: TBCDField
      FieldName = 'NCM_ALIQ_NAC'
      Origin = 'NCM_ALIQ_NAC'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NCMNCM_ALIQ_IMP: TBCDField
      FieldName = 'NCM_ALIQ_IMP'
      Origin = 'NCM_ALIQ_IMP'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NCMNCM_GENERO: TStringField
      FieldName = 'NCM_GENERO'
      Origin = 'NCM_GENERO'
      Size = 2
    end
    object fdqryTB_NCMNCM_ALIQ_EST: TBCDField
      FieldName = 'NCM_ALIQ_EST'
      Origin = 'NCM_ALIQ_EST'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NCMNCM_ALIQ_MUN: TBCDField
      FieldName = 'NCM_ALIQ_MUN'
      Origin = 'NCM_ALIQ_MUN'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NCMNCM_STATUS: TStringField
      FieldName = 'NCM_STATUS'
      Origin = 'NCM_STATUS'
      Size = 1
    end
  end
  object fdqryPESQUISA_NCM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNCM
    SQL.Strings = (
      'select '
      '    tb_ncm.ncm_codigo,'
      '    tb_ncm.ncm_descricao,'
      '    tb_ncm.ncm_tipo,'
      '    tb_ncm.ncm_aliq_nac,'
      '    tb_ncm.ncm_aliq_imp'
      'from tb_ncm')
    Left = 379
    Top = 104
    object fdqryPESQUISA_NCMNCM_CODIGO: TStringField
      DisplayLabel = 'NCM'
      DisplayWidth = 10
      FieldName = 'NCM_CODIGO'
      Origin = 'NCM_CODIGO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 8
    end
    object fdqryPESQUISA_NCMNCM_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      DisplayWidth = 80
      FieldName = 'NCM_DESCRICAO'
      Origin = 'NCM_DESCRICAO'
      Size = 100
    end
  end
  object AcBrIBPT: TACBrIBPTax
    ProxyPort = '8080'
    ContentsEncodingCompress = []
    NivelLog = 0
    Left = 223
    Top = 24
  end
  object fdqryLISTA_NCM_USADOS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNCM
    SQL.Strings = (
      '    select'
      '        count(*) as prd_qtde,'
      '        tb_produto.prd_ncm,'
      '        tb_ncm.ncm_status,'
      '        tb_ncm.ncm_descricao'
      '    from tb_produto'
      
        '       left outer join tb_ncm on (tb_produto.prd_ncm = tb_ncm.nc' +
        'm_codigo)'
      '    where'
      '       ('
      '          (tb_produto.prd_empresa = :prd_empresa)'
      '        and'
      '          (tb_produto.prd_status <> '#39'I'#39')'
      '       )'
      'group by tb_produto.prd_ncm,'
      '         tb_ncm.ncm_status,'
      '         tb_ncm.ncm_descricao'
      ''
      'order by prd_qtde desc, tb_ncm.ncm_descricao')
    Left = 63
    Top = 224
    ParamData = <
      item
        Name = 'PRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_NCM_USADOSPRD_QTDE: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Qtde'
      FieldName = 'PRD_QTDE'
      Origin = 'PRD_QTDE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NCM_USADOSPRD_NCM: TStringField
      DisplayLabel = 'C'#243'd. NCM'
      FieldName = 'PRD_NCM'
      Origin = 'PRD_NCM'
      Size = 8
    end
    object fdqryLISTA_NCM_USADOSNCM_STATUS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status'
      FieldName = 'NCM_STATUS'
      Origin = 'NCM_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_NCM_USADOSNCM_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'NCM_DESCRICAO'
      Origin = 'NCM_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsLISTA_NCM_USADOS: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_NCM_USADOS
    Left = 63
    Top = 279
  end
  object fdqryLISTA_PRODUTO: TFDQuery
    FieldOptions.UpdatePersistent = True
    FilterOptions = [foCaseInsensitive]
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNCM
    FetchOptions.AssignedValues = [evMode]
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_produto.prd_empresa,'
      '    tb_produto.prd_id,'
      '    tb_produto.prd_codigo,'
      '    tb_produto.prd_status,'
      
        '    (select first 1 tb_prod_codigo_barras.prdc_cod_barras from t' +
        'b_prod_codigo_barras   '
      
        '        where  (tb_prod_codigo_barras.prdc_produto = tb_produto.' +
        'prd_id)'
      '           and (tb_prod_codigo_barras.prdc_principal =  '#39'S'#39')'
      '     ) as prd_cod_barras,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_grupo,'
      '    tb_produto.prd_subgrupo,'
      '    tb_produto.prd_marca,'
      '    tb_produto.prd_setor,'
      '    tb_produto.prd_preco_custo,'
      '    tb_produto.prd_preco_custo_liq,'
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
      '    tb_produto.prd_sistema,'
      
        '    tb_prod_grupo.pgru_descricao,                               ' +
        '                      '
      '    tb_prod_sub_grupo.psgr_descricao,    '
      '    tb_prod_marca.pmar_descricao'
      'from tb_produto'
      
        '   left outer join tb_prod_grupo on (tb_produto.prd_grupo = tb_p' +
        'rod_grupo.pgru_id)  '
      
        '   left outer join tb_prod_marca on (tb_produto.prd_marca = tb_p' +
        'rod_marca.pmar_id) '
      
        '   left outer join tb_prod_sub_grupo on (tb_produto.prd_subgrupo' +
        ' = tb_prod_sub_grupo.psgr_id)'
      'where'
      '    (tb_produto.prd_empresa = :prd_empresa)'
      '  and '
      '    (tb_produto.prd_ncm = :prd_ncm)'
      'and'
      '  (tb_produto.prd_id > 0)'
      'order by tb_produto.prd_descricao ')
    Left = 224
    Top = 232
    ParamData = <
      item
        Name = 'PRD_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRD_NCM'
        DataType = ftString
        ParamType = ptInput
        Size = 8
        Value = Null
      end>
    object fdqryLISTA_PRODUTOPRD_EMPRESA: TIntegerField
      FieldName = 'PRD_EMPRESA'
      Origin = 'PRD_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object fdqryLISTA_PRODUTOPRD_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PRD_STATUS'
      Origin = 'PRD_STATUS'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_ID: TIntegerField
      DisplayLabel = 'ID'
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTOPRD_CODIGO: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PRD_CODIGO'
      Origin = 'PRD_CODIGO'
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
    object fdqryLISTA_PRODUTOPRD_UN_VENDA: TStringField
      DisplayLabel = 'Unidade'
      DisplayWidth = 6
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 6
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
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_PRODUTOPRD_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'PRD_PESO_BRUTO'
      Origin = 'PRD_PESO_BRUTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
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
    object fdqryLISTA_PRODUTOPRD_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'PRD_SELECIONADO'
      Origin = 'PRD_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_PRECO_CUSTO_LIQ: TFMTBCDField
      DisplayLabel = 'Pre'#231'o Compra'
      FieldName = 'PRD_PRECO_CUSTO_LIQ'
      Origin = 'PRD_PRECO_CUSTO_LIQ'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTOPRD_PRECO_CUSTO: TFMTBCDField
      DisplayLabel = 'Custo Atual'
      FieldName = 'PRD_PRECO_CUSTO'
      Origin = 'PRD_PRECO_CUSTO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTOPRD_PRECO_VENDA: TFMTBCDField
      DisplayLabel = 'Pre'#231'o Venda'
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTOPRD_SISTEMA: TStringField
      DisplayLabel = 'Sistema'
      FieldName = 'PRD_SISTEMA'
      Origin = 'PRD_SISTEMA'
      Size = 1
    end
    object fdqryLISTA_PRODUTOPRD_SETOR: TIntegerField
      DisplayLabel = 'Setor'
      FieldName = 'PRD_SETOR'
      Origin = 'PRD_SETOR'
    end
    object fdqryLISTA_PRODUTOPSGR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Sub Grupo'
      FieldName = 'PSGR_DESCRICAO'
      Origin = 'PSGR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsLISTA_PRODUTO: TDataSource
    DataSet = fdqryLISTA_PRODUTO
    Left = 224
    Top = 280
  end
end
