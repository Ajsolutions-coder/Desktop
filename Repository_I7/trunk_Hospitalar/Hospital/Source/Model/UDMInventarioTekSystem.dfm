object DMInventarioTekSystem: TDMInventarioTekSystem
  OldCreateOrder = False
  Height = 471
  Width = 647
  object fdtrnsInventarioTK: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 72
    Top = 32
  end
  object fdqryLISTA_INVENTARIO_TK: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsInventarioTK
    SQL.Strings = (
      'select '
      '    tb_exportacao_tek_system.ets_empresa,'
      '    tb_exportacao_tek_system.ets_id,'
      '    tb_exportacao_tek_system.ets_data_inicial,'
      '    tb_exportacao_tek_system.ets_data_final,'
      '    case tb_exportacao_tek_system.ets_tipo when '#39'T'#39' then '#39'TODOS'#39
      
        '                                           when '#39'N'#39' then '#39'NORMAL' +
        #39
      
        '                                           when '#39'M'#39' then '#39'MAT. P' +
        'RIMA'#39
      
        '                                           when '#39'U'#39' then '#39'USO/CO' +
        'NSUMO'#39
      
        '                                           when '#39'P'#39' then '#39'PROD. ' +
        'ACABADO'#39
      '                                           else '#39'TODOS'#39
      '    end as ets_tipo,'
      '    tb_exportacao_tek_system.ets_data_geracao,'
      '    tb_exportacao_tek_system.ets_usuario,'
      '    tb_exportacao_tek_system.ets_caminho,    '
      '    tb_usuario.usu_nome'
      'from tb_exportacao_tek_system'
      
        '   left outer join tb_usuario on (tb_exportacao_tek_system.ets_u' +
        'suario = tb_usuario.usu_id)'
      'where'
      '  ('
      '     (tb_exportacao_tek_system.ets_empresa = :pets_empresa)'
      '   and'
      '     (tb_exportacao_tek_system.ets_arquivo = '#39'I'#39')'
      '  )'
      'Order by tb_exportacao_tek_system.ets_id desc')
    Left = 80
    Top = 112
    ParamData = <
      item
        Name = 'PETS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_INVENTARIO_TKETS_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'ETS_EMPRESA'
      Origin = 'ETS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_INVENTARIO_TKETS_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'ETS_ID'
      Origin = 'ETS_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_INVENTARIO_TKETS_DATA_INICIAL: TDateField
      DisplayLabel = 'Data Estoque'
      FieldName = 'ETS_DATA_INICIAL'
      Origin = 'ETS_DATA_INICIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_INVENTARIO_TKETS_DATA_GERACAO: TSQLTimeStampField
      DisplayLabel = 'Dt. Gera'#231#227'o'
      FieldName = 'ETS_DATA_GERACAO'
      Origin = 'ETS_DATA_GERACAO'
    end
    object fdqryLISTA_INVENTARIO_TKETS_USUARIO: TIntegerField
      DisplayLabel = 'C'#243'd. Usu'#225'rio'
      FieldName = 'ETS_USUARIO'
      Origin = 'ETS_USUARIO'
    end
    object fdqryLISTA_INVENTARIO_TKUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_INVENTARIO_TKETS_CAMINHO: TStringField
      DisplayLabel = 'Caminho do Arquivo'
      FieldName = 'ETS_CAMINHO'
      Origin = 'ETS_CAMINHO'
      Size = 255
    end
    object fdqryLISTA_INVENTARIO_TKETS_TIPO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ETS_TIPO'
      Origin = 'ETS_TIPO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 13
    end
  end
  object dsLISTA_INVENTARIO_TK: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_INVENTARIO_TK
    Left = 80
    Top = 176
  end
  object fdqryTB_INVENTARIO_TK: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsInventarioTK
    SQL.Strings = (
      'select '
      '    tb_exportacao_tek_system.ets_empresa,'
      '    tb_exportacao_tek_system.ets_id,'
      '    tb_exportacao_tek_system.ets_data_inicial,'
      '    tb_exportacao_tek_system.ets_data_final,'
      '    tb_exportacao_tek_system.ets_data_geracao,'
      '    tb_exportacao_tek_system.ets_usuario,'
      '    tb_exportacao_tek_system.ets_caminho,    '
      '    tb_exportacao_tek_system.ets_tipo,'
      '    tb_exportacao_tek_system.ets_arquivo'
      'from tb_exportacao_tek_system   '
      'where'
      '  ('
      '     (tb_exportacao_tek_system.ets_empresa = :pets_empresa)'
      '   and'
      '     (tb_exportacao_tek_system.ets_id = :pets_id)'
      '  )')
    Left = 224
    Top = 110
    ParamData = <
      item
        Name = 'PETS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PETS_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_INVENTARIO_TKETS_EMPRESA: TIntegerField
      FieldName = 'ETS_EMPRESA'
      Origin = 'ETS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_INVENTARIO_TKETS_ID: TIntegerField
      FieldName = 'ETS_ID'
      Origin = 'ETS_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_INVENTARIO_TKETS_DATA_INICIAL: TDateField
      FieldName = 'ETS_DATA_INICIAL'
      Origin = 'ETS_DATA_INICIAL'
      Required = True
    end
    object fdqryTB_INVENTARIO_TKETS_DATA_FINAL: TDateField
      FieldName = 'ETS_DATA_FINAL'
      Origin = 'ETS_DATA_FINAL'
      Required = True
    end
    object fdqryTB_INVENTARIO_TKETS_DATA_GERACAO: TSQLTimeStampField
      FieldName = 'ETS_DATA_GERACAO'
      Origin = 'ETS_DATA_GERACAO'
    end
    object fdqryTB_INVENTARIO_TKETS_USUARIO: TIntegerField
      FieldName = 'ETS_USUARIO'
      Origin = 'ETS_USUARIO'
    end
    object fdqryTB_INVENTARIO_TKETS_CAMINHO: TStringField
      FieldName = 'ETS_CAMINHO'
      Origin = 'ETS_CAMINHO'
      Size = 255
    end
    object fdqryTB_INVENTARIO_TKETS_TIPO: TStringField
      FieldName = 'ETS_TIPO'
      Origin = 'ETS_TIPO'
      Size = 1
    end
    object fdqryTB_INVENTARIO_TKETS_ARQUIVO: TStringField
      FieldName = 'ETS_ARQUIVO'
      Origin = 'ETS_ARQUIVO'
      Size = 1
    end
  end
  object dsTB_INVENTARIO_TK: TDataSource
    DataSet = fdqryTB_INVENTARIO_TK
    Left = 224
    Top = 174
  end
  object fdqryLISTA_ESTOQUE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsInventarioTK
    SQL.Strings = (
      'select'
      '    tb_prod_grupo.pgru_id,'
      '    tb_produto.prd_id,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_un_venda,'
      
        '    (select coalesce (produto_estoque, 0) from sp_produto_estoqu' +
        'e_nf (tb_produto.prd_empresa, tb_produto.prd_id, :data_inventari' +
        'o) ) as estoque_produto,'
      '    tb_produto.prd_preco_custo,'
      '    tb_produto.prd_ncm'
      'from tb_produto'
      
        '  left outer join tb_prod_grupo on (tb_produto.prd_empresa = tb_' +
        'prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_gru' +
        'po.pgru_id)'
      'where '
      '   ('
      '      (tb_produto.prd_empresa = :prd_empresa)'
      '   and '
      
        '      ((select coalesce (produto_estoque, 0) from sp_produto_est' +
        'oque_nf (tb_produto.prd_empresa, tb_produto.prd_id, :data_invent' +
        'ario) )  > 0)'
      '   )'
      'order by tb_produto.prd_id')
    Left = 71
    Top = 248
    ParamData = <
      item
        Name = 'DATA_INVENTARIO'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_ESTOQUEPGRU_ID: TIntegerField
      FieldName = 'PGRU_ID'
      Origin = 'PGRU_ID'
    end
    object fdqryLISTA_ESTOQUEPRD_ID: TIntegerField
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ESTOQUEPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_ESTOQUEPRD_UN_VENDA: TStringField
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 3
    end
    object fdqryLISTA_ESTOQUEESTOQUE_PRODUTO: TBCDField
      FieldName = 'ESTOQUE_PRODUTO'
      Origin = 'ESTOQUE_PRODUTO'
      Precision = 18
    end
    object fdqryLISTA_ESTOQUEPRD_PRECO_CUSTO: TBCDField
      FieldName = 'PRD_PRECO_CUSTO'
      Origin = 'PRD_PRECO_CUSTO'
      Precision = 18
    end
    object fdqryLISTA_ESTOQUEPRD_NCM: TStringField
      FieldName = 'PRD_NCM'
      Origin = 'PRD_NCM'
      Size = 8
    end
  end
  object fdqryLISTA_GRUPO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsInventarioTK
    SQL.Strings = (
      'select'
      '    tb_prod_grupo.pgru_id,'
      '    tb_prod_grupo.pgru_descricao'
      'from tb_produto'
      
        '  left outer join tb_prod_grupo on (tb_produto.prd_empresa = tb_' +
        'prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_gru' +
        'po.pgru_id)'
      'where '
      '   ('
      '      (tb_produto.prd_empresa = :prd_empresa)'
      '   and '
      
        '      ((select coalesce (produto_estoque, 0) from sp_produto_est' +
        'oque_nf (tb_produto.prd_empresa, tb_produto.prd_id, :data_invent' +
        'ario) )  > 0)'
      '   )'
      'group by tb_prod_grupo.pgru_id, tb_prod_grupo.pgru_descricao')
    Left = 71
    Top = 360
    ParamData = <
      item
        Name = 'PRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DATA_INVENTARIO'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_GRUPOPGRU_ID: TIntegerField
      FieldName = 'PGRU_ID'
      Origin = 'PGRU_ID'
    end
    object fdqryLISTA_GRUPOPGRU_DESCRICAO: TStringField
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      Size = 100
    end
  end
  object fdqryLISTA_PRODUTOS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsInventarioTK
    SQL.Strings = (
      'select'
      '    tb_produto.prd_id,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_un_venda,'
      '    tb_produto_tributo.prdt_icms_aliq,'
      '    tb_produto_tributo.prdt_ipi_aliq,'
      '    tb_produto_tributo.prdt_icms_cst,'
      '    tb_produto_tributo.prdt_tipo_produto,'
      '    tb_produto.prd_ncm,'
      
        '    (select first 1 tb_prod_codigo_barras.prdc_cod_barras from t' +
        'b_prod_codigo_barras   '
      
        '        where (tb_prod_codigo_barras.prdc_empresa = :prd_empresa' +
        ')                  '
      
        '           and (tb_prod_codigo_barras.prdc_produto = tb_produto.' +
        'prd_id)'
      '           and (tb_prod_codigo_barras.prdc_principal =  '#39'S'#39')'
      '     ) as prd_cod_barras'
      'from tb_produto'
      
        '  left outer join tb_produto_tributo on (tb_produto.prd_empresa ' +
        '= tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_p' +
        'roduto_tributo.prdt_produto)'
      'where '
      '   ('
      '      (tb_produto.prd_empresa = :prd_empresa)'
      '   and '
      
        '      ((select coalesce (produto_estoque, 0) from sp_produto_est' +
        'oque_nf (tb_produto.prd_empresa, tb_produto.prd_id, :data_invent' +
        'ario) )  > 0)'
      '   )'
      'order by tb_produto.prd_id')
    Left = 71
    Top = 304
    ParamData = <
      item
        Name = 'PRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DATA_INVENTARIO'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_PRODUTOSPRD_ID: TIntegerField
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTOSPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_PRODUTOSPRD_UN_VENDA: TStringField
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 3
    end
    object fdqryLISTA_PRODUTOSPRDT_ICMS_ALIQ: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_ICMS_ALIQ'
      Origin = 'PRDT_ICMS_ALIQ'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOSPRDT_IPI_ALIQ: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_IPI_ALIQ'
      Origin = 'PRDT_IPI_ALIQ'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTOSPRDT_ICMS_CST: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_ICMS_CST'
      Origin = 'PRDT_ICMS_CST'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_PRODUTOSPRDT_TIPO_PRODUTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_TIPO_PRODUTO'
      Origin = 'PRDT_TIPO_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_PRODUTOSPRD_NCM: TStringField
      FieldName = 'PRD_NCM'
      Origin = 'PRD_NCM'
      Size = 8
    end
    object fdqryLISTA_PRODUTOSPRD_COD_BARRAS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
      ProviderFlags = []
      ReadOnly = True
    end
  end
end
