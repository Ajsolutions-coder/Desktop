object DMInventario: TDMInventario
  OldCreateOrder = False
  Height = 611
  Width = 1120
  object fdtrnsInventario: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 77
    Top = 32
  end
  object fdqryLISTA_INVENTARIO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsInventario
    SQL.Strings = (
      'select '
      '    tb_inventario.inv_empresa,'
      '    tb_inventario.inv_id,'
      '    case tb_inventario.inv_status when '#39'F'#39' then '#39'F'#39
      '                                  else '#39'D'#39
      '    end as inv_status,'
      '    tb_inventario.inv_dt_lancamento,'
      '    tb_inventario.inv_data,'
      '    case tb_inventario.inv_qual_estoque when '#39'L'#39' then '#39'LOJA'#39
      
        '                                        when '#39'D'#39' then '#39'DEPOSITO'#39 +
        ' '
      '    end as inv_qual_estoque,'
      '    tb_inventario.inv_perc_estoque,'
      '    tb_inventario.inv_perc_preco,'
      '    tb_inventario.inv_valor,'
      '    tb_inventario.inv_gerar_acerto,'
      '    tb_inventario.inv_qual_preco,'
      '    tb_inventario.inv_usuario,'
      '    tb_usuario.usu_nome'
      'from tb_inventario'
      
        '   left outer join tb_usuario on (tb_inventario.inv_usuario = tb' +
        '_usuario.usu_id)'
      'where'
      '   (tb_inventario.inv_empresa = :inv_empresa)'
      'order by tb_inventario.inv_data desc')
    Left = 77
    Top = 104
    ParamData = <
      item
        Name = 'INV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_INVENTARIOINV_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'INV_EMPRESA'
      Origin = 'INV_EMPRESA'
    end
    object fdqryLISTA_INVENTARIOINV_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'INV_ID'
      Origin = 'INV_ID'
    end
    object fdqryLISTA_INVENTARIOINV_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Dt. Lan'#231'amento'
      FieldName = 'INV_DT_LANCAMENTO'
      Origin = 'INV_DT_LANCAMENTO'
    end
    object fdqryLISTA_INVENTARIOINV_DATA: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Invent'#225'rio'
      FieldName = 'INV_DATA'
      Origin = 'INV_DATA'
    end
    object fdqryLISTA_INVENTARIOINV_PERC_ESTOQUE: TBCDField
      DisplayLabel = '(%) Estoque'
      FieldName = 'INV_PERC_ESTOQUE'
      Origin = 'INV_PERC_ESTOQUE'
      DisplayFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_INVENTARIOINV_PERC_PRECO: TBCDField
      DisplayLabel = '(%) Custo'
      FieldName = 'INV_PERC_PRECO'
      Origin = 'INV_PERC_PRECO'
      DisplayFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_INVENTARIOINV_VALOR: TBCDField
      DisplayLabel = 'Vlr Invent'#225'rio'
      FieldName = 'INV_VALOR'
      Origin = 'INV_VALOR'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_INVENTARIOINV_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'INV_USUARIO'
      Origin = 'INV_USUARIO'
    end
    object fdqryLISTA_INVENTARIOUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_INVENTARIOINV_GERAR_ACERTO: TStringField
      Alignment = taCenter
      DisplayLabel = 'Acerto?'
      FieldName = 'INV_GERAR_ACERTO'
      Origin = 'INV_GERAR_ACERTO'
      Size = 1
    end
    object fdqryLISTA_INVENTARIOINV_QUAL_PRECO: TStringField
      Alignment = taCenter
      DisplayLabel = 'Pre'#231'o'
      FieldName = 'INV_QUAL_PRECO'
      Origin = 'INV_QUAL_PRECO'
      Size = 1
    end
    object fdqryLISTA_INVENTARIOINV_QUAL_ESTOQUE: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Estoque'
      FieldName = 'INV_QUAL_ESTOQUE'
      Origin = 'INV_QUAL_ESTOQUE'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 8
    end
    object fdqryLISTA_INVENTARIOINV_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'INV_STATUS'
      Origin = 'INV_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 1
    end
  end
  object fdqryTB_INVENTARIO: TFDQuery
    OnCalcFields = fdqryTB_INVENTARIOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsInventario
    SQL.Strings = (
      'select '
      '    tb_inventario.inv_empresa,'
      '    tb_inventario.inv_id,'
      '    tb_inventario.inv_status,'
      '    tb_inventario.inv_dt_lancamento,'
      '    tb_inventario.inv_data,'
      '    tb_inventario.inv_qual_estoque,'
      '    tb_inventario.inv_perc_estoque,'
      '    tb_inventario.inv_perc_preco,'
      '    tb_inventario.inv_valor,'
      '    tb_inventario.inv_usuario,'
      '    tb_inventario.inv_gerar_acerto,'
      '    tb_inventario.inv_qual_preco,'
      '    tb_inventario.inv_importar_estoque_atual'
      'from tb_inventario'
      'where '
      '   ('
      '      (tb_inventario.inv_empresa = :inv_empresa)'
      '   and '
      '      (tb_inventario.inv_id = :inv_id)'
      '   )'
      '')
    Left = 263
    Top = 104
    ParamData = <
      item
        Name = 'INV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'INV_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_INVENTARIOINV_EMPRESA: TIntegerField
      FieldName = 'INV_EMPRESA'
      Origin = 'INV_EMPRESA'
    end
    object fdqryTB_INVENTARIOINV_ID: TIntegerField
      FieldName = 'INV_ID'
      Origin = 'INV_ID'
    end
    object fdqryTB_INVENTARIOINV_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'INV_DT_LANCAMENTO'
      Origin = 'INV_DT_LANCAMENTO'
    end
    object fdqryTB_INVENTARIOINV_DATA: TDateField
      FieldName = 'INV_DATA'
      Origin = 'INV_DATA'
    end
    object fdqryTB_INVENTARIOINV_PERC_ESTOQUE: TBCDField
      FieldName = 'INV_PERC_ESTOQUE'
      Origin = 'INV_PERC_ESTOQUE'
      Precision = 18
    end
    object fdqryTB_INVENTARIOINV_PERC_PRECO: TBCDField
      FieldName = 'INV_PERC_PRECO'
      Origin = 'INV_PERC_PRECO'
      Precision = 18
    end
    object fdqryTB_INVENTARIOINV_VALOR: TBCDField
      FieldName = 'INV_VALOR'
      Origin = 'INV_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_INVENTARIOINV_USUARIO: TIntegerField
      FieldName = 'INV_USUARIO'
      Origin = 'INV_USUARIO'
    end
    object fdqryTB_INVENTARIOINV_QUAL_PRECO: TStringField
      FieldName = 'INV_QUAL_PRECO'
      Origin = 'INV_QUAL_PRECO'
      Size = 1
    end
    object fdqryTB_INVENTARIOINV_GERAR_ACERTO: TStringField
      FieldName = 'INV_GERAR_ACERTO'
      Origin = 'INV_GERAR_ACERTO'
      Size = 1
    end
    object fdqryTB_INVENTARIOINV_QUAL_ESTOQUE: TStringField
      FieldName = 'INV_QUAL_ESTOQUE'
      Origin = 'INV_QUAL_ESTOQUE'
      Size = 1
    end
    object fdqryTB_INVENTARIOINV_IMPORTAR_ESTOQUE_ATUAL: TStringField
      FieldName = 'INV_IMPORTAR_ESTOQUE_ATUAL'
      Origin = 'INV_IMPORTAR_ESTOQUE_ATUAL'
      Size = 1
    end
    object fdqryTB_INVENTARIOINV_STATUS: TStringField
      FieldName = 'INV_STATUS'
      Origin = 'INV_STATUS'
      Size = 1
    end
    object fdqryTB_INVENTARIOFC_VALOR_CALCULADO: TCurrencyField
      Alignment = taCenter
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_CALCULADO'
    end
    object fdqryTB_INVENTARIOFC_VALOR_ATUAL: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_ATUAL'
    end
    object fdqryTB_INVENTARIOFC_REG: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'FC_REG'
    end
    object fdqryTB_INVENTARIOFC_VALOR_INTEIRO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_INTEIRO'
    end
    object fdqryTB_INVENTARIOFC_VALOR_FRACAO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_FRACAO'
    end
  end
  object dsLISTA_INVENTARIO: TDataSource
    DataSet = fdqryLISTA_INVENTARIO
    Left = 77
    Top = 152
  end
  object dsTB_INVENTARIO: TDataSource
    DataSet = fdqryTB_INVENTARIO
    Left = 263
    Top = 152
  end
  object fdqryLISTA_INVENTARIO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsInventario
    SQL.Strings = (
      'select '
      '    tb_inventario_item.invi_empresa,'
      '    tb_inventario_item.invi_inventario,'
      '    tb_inventario_item.invi_sequencia,'
      '    tb_inventario_item.invi_produto,'
      '    (tb_produto.prd_un_venda) as invi_unidade,'
      '    tb_inventario_item.invi_unitario,'
      '    tb_inventario_item.invi_unitario_produto,'
      '    tb_inventario_item.invi_valor_inventario,'
      '    tb_inventario_item.invi_valor_calculado,'
      '    tb_inventario_item.invi_qtde_inventario,'
      '    tb_inventario_item.invi_qtde_calculado,'
      '    tb_inventario_item.invi_fracionado,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_status,'
      '    tb_produto.prd_fracionado,'
      
        '    (coalesce(tb_inventario_item.invi_qtde_calculado, 0) - coale' +
        'sce(tb_inventario_item.invi_qtde_inventario, 0)) as invi_diferen' +
        'ca,'
      '    tb_prod_grupo.pgru_descricao,'
      '    tb_prod_sub_grupo.psgr_descricao,'
      
        '    (select first 1 tb_prod_codigo_barras.prdc_cod_barras from t' +
        'b_prod_codigo_barras   '
      
        '        where (tb_prod_codigo_barras.prdc_empresa = :invi_empres' +
        'a)                  '
      
        '           and (tb_prod_codigo_barras.prdc_produto = tb_inventar' +
        'io_item.invi_produto)'
      '           and (tb_prod_codigo_barras.prdc_principal =  '#39'S'#39')'
      '     ) as prd_cod_barras'
      'from tb_inventario_item'
      
        '   left outer join tb_produto on (tb_inventario_item.invi_empres' +
        'a = tb_produto.prd_empresa) and (tb_inventario_item.invi_produto' +
        ' = tb_produto.prd_id)'
      
        '   left outer join tb_prod_grupo on (tb_prod_grupo.pgru_empresa ' +
        '= tb_produto.prd_empresa) and (tb_prod_grupo.pgru_id = tb_produt' +
        'o.prd_grupo)'
      
        '   left outer join tb_prod_sub_grupo on (tb_prod_sub_grupo.psgr_' +
        'empresa = tb_produto.prd_empresa) and (tb_prod_sub_grupo.psgr_id' +
        ' = tb_produto.prd_subgrupo)'
      'where'
      '   ('
      '      (tb_inventario_item.invi_empresa = :invi_empresa)'
      '   and '
      '      (tb_inventario_item.invi_inventario = :invi_inventario)'
      '   )'
      'order by tb_produto.prd_descricao'
      '')
    Left = 77
    Top = 201
    ParamData = <
      item
        Name = 'INVI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'INVI_INVENTARIO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_INVENTARIO_ITEMINVI_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'INVI_EMPRESA'
      Origin = 'INVI_EMPRESA'
    end
    object fdqryLISTA_INVENTARIO_ITEMINVI_INVENTARIO: TIntegerField
      DisplayLabel = 'C'#243'd. Invent'#225'rio'
      FieldName = 'INVI_INVENTARIO'
      Origin = 'INVI_INVENTARIO'
    end
    object fdqryLISTA_INVENTARIO_ITEMINVI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'INVI_SEQUENCIA'
      Origin = 'INVI_SEQUENCIA'
    end
    object fdqryLISTA_INVENTARIO_ITEMINVI_PRODUTO: TIntegerField
      DisplayLabel = 'C'#243'd. Produto'
      FieldName = 'INVI_PRODUTO'
      Origin = 'INVI_PRODUTO'
    end
    object fdqryLISTA_INVENTARIO_ITEMINVI_UNIDADE: TStringField
      Alignment = taCenter
      DisplayLabel = 'Unid.'
      DisplayWidth = 10
      FieldName = 'INVI_UNIDADE'
      Origin = 'INVI_UNIDADE'
      Size = 10
    end
    object fdqryLISTA_INVENTARIO_ITEMINVI_UNITARIO: TBCDField
      DisplayLabel = 'Unit'#225'rio'
      FieldName = 'INVI_UNITARIO'
      Origin = 'INVI_UNITARIO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_INVENTARIO_ITEMINVI_VALOR_INVENTARIO: TBCDField
      DisplayLabel = 'Vlr Atual'
      FieldName = 'INVI_VALOR_INVENTARIO'
      Origin = 'INVI_VALOR_INVENTARIO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_INVENTARIO_ITEMINVI_VALOR_CALCULADO: TBCDField
      DisplayLabel = 'Vlr Calculado'
      FieldName = 'INVI_VALOR_CALCULADO'
      Origin = 'INVI_VALOR_CALCULADO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_INVENTARIO_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o do Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_INVENTARIO_ITEMPRD_STATUS: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status'
      FieldName = 'PRD_STATUS'
      Origin = 'PRD_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_INVENTARIO_ITEMINVI_QTDE_INVENTARIO: TBCDField
      DisplayLabel = 'Estoque Atual'
      FieldName = 'INVI_QTDE_INVENTARIO'
      Origin = 'INVI_QTDE_INVENTARIO'
      DisplayFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_INVENTARIO_ITEMINVI_QTDE_CALCULADO: TBCDField
      DisplayLabel = 'Estoque Calculado'
      FieldName = 'INVI_QTDE_CALCULADO'
      Origin = 'INVI_QTDE_CALCULADO'
      DisplayFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_INVENTARIO_ITEMPRD_FRACIONADO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Fracionado'
      FieldName = 'PRD_FRACIONADO'
      Origin = 'PRD_FRACIONADO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_INVENTARIO_ITEMINVI_DIFERENCA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'INVI_DIFERENCA'
      Origin = 'INVI_DIFERENCA'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_INVENTARIO_ITEMPGRU_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Grupo'
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_INVENTARIO_ITEMPSGR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Sub_Grupo'
      FieldName = 'PSGR_DESCRICAO'
      Origin = 'PSGR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_INVENTARIO_ITEMPRD_COD_BARRAS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'd. Barras'
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_INVENTARIO_ITEMINVI_FRACIONADO: TStringField
      FieldName = 'INVI_FRACIONADO'
      Origin = 'INVI_FRACIONADO'
      Size = 1
    end
    object fdqryLISTA_INVENTARIO_ITEMINVI_UNITARIO_PRODUTO: TBCDField
      FieldName = 'INVI_UNITARIO_PRODUTO'
      Origin = 'INVI_UNITARIO_PRODUTO'
      Precision = 18
    end
  end
  object dsLISTA_INVENTARIO_ITEM: TDataSource
    DataSet = fdqryLISTA_INVENTARIO_ITEM
    Left = 77
    Top = 252
  end
  object fdqryTB_INVENTARIO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsInventario
    SQL.Strings = (
      'select '
      '    tb_inventario.inv_empresa,'
      '    tb_inventario.inv_id,'
      '    tb_inventario.inv_dt_lancamento,'
      '    tb_inventario.inv_status,'
      '    tb_inventario.inv_data,'
      '    tb_inventario.inv_perc_estoque,'
      '    tb_inventario.inv_perc_preco,'
      '    tb_inventario.inv_valor,'
      '    tb_inventario.inv_usuario'
      'from tb_inventario'
      'where '
      '   ('
      '      (tb_inventario.inv_empresa = :inv_empresa)'
      '   and '
      '      (tb_inventario.inv_id = :inv_inventario)'
      '   )'
      '')
    Left = 263
    Top = 201
    ParamData = <
      item
        Name = 'INV_EMPRESA'
        ParamType = ptInput
      end
      item
        Name = 'INV_INVENTARIO'
        ParamType = ptInput
      end>
    object fdqryTB_INVENTARIO_ITEM0: TIntegerField
      FieldName = 'INV_EMPRESA'
      Origin = 'INV_EMPRESA'
    end
    object fdqryTB_INVENTARIO_ITEM1: TIntegerField
      FieldName = 'INV_ID'
      Origin = 'INV_ID'
    end
    object fdqryTB_INVENTARIO_ITEM2: TSQLTimeStampField
      FieldName = 'INV_DT_LANCAMENTO'
      Origin = 'INV_DT_LANCAMENTO'
    end
    object fdqryTB_INVENTARIO_ITEM3: TStringField
      FieldName = 'INV_STATUS'
      Origin = 'INV_STATUS'
      Size = 1
    end
    object fdqryTB_INVENTARIO_ITEM4: TDateField
      FieldName = 'INV_DATA'
      Origin = 'INV_DATA'
    end
    object fdqryTB_INVENTARIO_ITEM5: TBCDField
      FieldName = 'INV_PERC_ESTOQUE'
      Origin = 'INV_PERC_ESTOQUE'
      Precision = 18
    end
    object fdqryTB_INVENTARIO_ITEM6: TBCDField
      FieldName = 'INV_PERC_PRECO'
      Origin = 'INV_PERC_PRECO'
      Precision = 18
    end
    object fdqryTB_INVENTARIO_ITEM7: TBCDField
      FieldName = 'INV_VALOR'
      Origin = 'INV_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_INVENTARIO_ITEM8: TIntegerField
      FieldName = 'INV_USUARIO'
      Origin = 'INV_USUARIO'
    end
  end
  object dsTB_INVENTARIO_ITEM: TDataSource
    DataSet = fdqryTB_INVENTARIO_ITEM
    Left = 263
    Top = 252
  end
  object fdqrySEL_PRODUTO: TFDQuery
    FilterOptions = [foCaseInsensitive]
    Connection = DMBase.fdconBase
    Transaction = fdtrnsInventario
    FetchOptions.AssignedValues = [evMode]
    SQL.Strings = (
      ' select'
      
        '     tb_produto.prd_empresa,                                    ' +
        '                                                                ' +
        '                '
      
        '     tb_produto.prd_id,                                         ' +
        '                                                                ' +
        '                '
      
        '     tb_produto.prd_status,                                     ' +
        '                                                                ' +
        '                '
      
        '     tb_produto.prd_tipo_produto,                               ' +
        '                                                                ' +
        '                '
      
        '     (select first 1 tb_prod_codigo_barras.prdc_cod_barras from ' +
        'tb_prod_codigo_barras                                           ' +
        '                '
      
        '         where (tb_prod_codigo_barras.prdc_empresa = :prd_empres' +
        'a)                                                              ' +
        '                '
      
        '            and (tb_prod_codigo_barras.prdc_produto = tb_produto' +
        '.prd_id)                                                        ' +
        '                '
      
        '            and (tb_prod_codigo_barras.prdc_principal =  '#39'S'#39')   ' +
        '                                                                ' +
        '              '
      
        '      ) as prd_cod_barras,                                      ' +
        '                                                                ' +
        '                '
      
        '     tb_produto.prd_descricao,                                  ' +
        '                                                                ' +
        '                '
      
        '     tb_produto.prd_un_venda,                                   ' +
        '                                                                ' +
        '                '
      
        '     tb_produto.prd_preco_venda,                                ' +
        '                                                                ' +
        '                '
      
        '     tb_produto.prd_selecionado,                                ' +
        '                                                                ' +
        '                '
      
        '     tb_produto.prd_fracionado,                                 ' +
        '                                                                ' +
        '                '
      '     tb_produto.prd_preco_custo,'
      '     tb_produto.prd_custo_prateleira,'
      
        '     coalesce((select coalesce (custo_produto, 0) from sp_produt' +
        'o_custo_inventario (tb_produto.prd_empresa, tb_produto.prd_id, :' +
        'data, :QualCusto)), 0) as prd_preco_custo_sp,'
      
        '     case :QualEstoque when '#39'L'#39' then (select coalesce (custo_med' +
        'io, 0) from sp_produto_custo_medio_nf (tb_produto.prd_empresa, t' +
        'b_produto.prd_id, :data))                '
      
        '                        when '#39'D'#39' then (select coalesce (custo_me' +
        'dio, 0) from sp_produto_custo_medio (tb_produto.prd_empresa, tb_' +
        'produto.prd_id, :data)) '
      
        '     end as prd_custo_medio,                                    ' +
        '                                                                ' +
        '                      '
      
        '     case :QualEstoque when '#39'L'#39' then (select coalesce (produto_e' +
        'stoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, t' +
        'b_produto.prd_id, :data)) '
      
        '                       when '#39'D'#39' then (select coalesce (produto_e' +
        'stoque, 0) from sp_produto_estoque (tb_produto.prd_empresa, tb_p' +
        'roduto.prd_id, :data)) '
      '     end as prd_estoque,'
      '     tb_prod_sub_grupo.psgr_descricao'
      ' from tb_produto'
      
        '    left outer join tb_prod_sub_grupo on (tb_prod_sub_grupo.psgr' +
        '_id = tb_produto.prd_subgrupo)'
      ' where  (tb_produto.prd_empresa = :prd_empresa) '
      
        '   and  (tb_produto.prd_controla_estoque <> '#39'N'#39')                ' +
        '             '
      ' and '
      
        '   (                                                            ' +
        '                      '
      
        '      not exists                                                ' +
        '                        '
      
        '           (select '#39#39' from tb_inventario_item                   ' +
        '                      '
      
        '            where (tb_inventario_item.invi_empresa = tb_produto.' +
        'prd_empresa) and        '
      
        '                  (tb_inventario_item.invi_inventario = :invi_in' +
        'ventario) and           '
      
        '                  (tb_inventario_item.invi_produto = tb_produto.' +
        'prd_id))                '
      
        '                                                                ' +
        '                       '
      '   )'
      'order by tb_produto.prd_descricao ')
    Left = 451
    Top = 104
    ParamData = <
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
        Name = 'QUALCUSTO'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 1
      end
      item
        Name = 'QUALESTOQUE'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 1
      end
      item
        Name = 'INVI_INVENTARIO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqrySEL_PRODUTOPRD_EMPRESA: TIntegerField
      FieldName = 'PRD_EMPRESA'
      Origin = 'PRD_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqrySEL_PRODUTOPRD_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqrySEL_PRODUTOPRD_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PRD_STATUS'
      Origin = 'PRD_STATUS'
      Size = 1
    end
    object fdqrySEL_PRODUTOPRD_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'PRD_TIPO_PRODUTO'
      Origin = 'PRD_TIPO_PRODUTO'
      Size = 1
    end
    object fdqrySEL_PRODUTOPRD_COD_BARRAS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo Barras'
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqrySEL_PRODUTOPRD_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o do Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqrySEL_PRODUTOPRD_PRECO_CUSTO: TBCDField
      DisplayLabel = 'Custo Atual'
      FieldName = 'PRD_PRECO_CUSTO'
      Origin = 'PRD_PRECO_CUSTO'
      DisplayFormat = ',0.0000'
      Precision = 18
    end
    object fdqrySEL_PRODUTOPRD_PRECO_VENDA: TBCDField
      DisplayLabel = 'Pre'#231'o Venda'
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      DisplayFormat = ',0.00'
      Precision = 18
    end
    object fdqrySEL_PRODUTOPRD_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'PRD_SELECIONADO'
      Origin = 'PRD_SELECIONADO'
      Size = 1
    end
    object fdqrySEL_PRODUTOPRD_UN_VENDA: TStringField
      DisplayLabel = 'Unid.'
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 3
    end
    object fdqrySEL_PRODUTOPRD_ESTOQUE: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Estoque'
      FieldName = 'PRD_ESTOQUE'
      Origin = 'PRD_ESTOQUE'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.000'
      Precision = 18
    end
    object fdqrySEL_PRODUTOPRD_FRACIONADO: TStringField
      FieldName = 'PRD_FRACIONADO'
      Origin = 'PRD_FRACIONADO'
      Size = 1
    end
    object fdqrySEL_PRODUTOPRD_CUSTO_MEDIO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_CUSTO_MEDIO'
      Origin = 'PRD_CUSTO_MEDIO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.0000'
      Precision = 18
    end
    object fdqrySEL_PRODUTOPRD_CUSTO_PRATELEIRA: TBCDField
      DisplayLabel = 'Prateleira Atual'
      FieldName = 'PRD_CUSTO_PRATELEIRA'
      Origin = 'PRD_CUSTO_PRATELEIRA'
      DisplayFormat = ',0.0000'
      Precision = 18
    end
    object fdqrySEL_PRODUTOPRD_PRECO_CUSTO_SP: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Custo Dia'
      FieldName = 'PRD_PRECO_CUSTO_SP'
      Origin = 'PRD_PRECO_CUSTO_SP'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.0000'
      Precision = 18
    end
    object fdqrySEL_PRODUTOPSGR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Sub-Grupo'
      FieldName = 'PSGR_DESCRICAO'
      Origin = 'PSGR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsSEL_PRODUTO: TDataSource
    DataSet = fdqrySEL_PRODUTO
    Left = 451
    Top = 152
  end
  object fdqryPESQUISA_INVENTARIO: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_inventario.inv_id,'
      '    tb_inventario.inv_data,'
      '    tb_inventario.inv_perc_estoque,'
      '    tb_inventario.inv_perc_preco,'
      '    tb_inventario.inv_valor,'
      '    case tb_inventario.inv_gerar_acerto when '#39'S'#39' then '#39'SIM'#39
      '                                        when '#39'N'#39' then '#39'N'#195'O'#39
      '    end as inv_gerar_acerto,'
      '    case tb_inventario.inv_qual_preco when '#39'C'#39' then '#39'CUSTO'#39
      '                                      when '#39'V'#39' then '#39'VENDA'#39
      '                                      when '#39'M'#39' then '#39'M'#201'DIO'#39
      '    end as inv_qual_preco'
      'from tb_inventario'
      'where'
      '    ((tb_inventario.inv_empresa = :inv_empresa)'
      '  and '
      '   (tb_inventario.inv_qual_estoque = '#39'L'#39'))'
      'order by tb_inventario.inv_data desc')
    Left = 451
    Top = 201
    ParamData = <
      item
        Name = 'INV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPESQUISA_INVENTARIOINV_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      DisplayWidth = 8
      FieldName = 'INV_ID'
      Origin = 'INV_ID'
    end
    object fdqryPESQUISA_INVENTARIOINV_DATA: TDateField
      DisplayLabel = 'Dt. Invent'#225'rio'
      DisplayWidth = 13
      FieldName = 'INV_DATA'
      Origin = 'INV_DATA'
    end
    object fdqryPESQUISA_INVENTARIOINV_VALOR: TBCDField
      DisplayLabel = 'Vlr Invent'#225'rio'
      DisplayWidth = 16
      FieldName = 'INV_VALOR'
      Origin = 'INV_VALOR'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_INVENTARIOINV_PERC_ESTOQUE: TBCDField
      Alignment = taCenter
      DisplayLabel = 'Estoque(%)'
      DisplayWidth = 10
      FieldName = 'INV_PERC_ESTOQUE'
      Origin = 'INV_PERC_ESTOQUE'
      DisplayFormat = ',0.00'
      Precision = 18
    end
    object fdqryPESQUISA_INVENTARIOINV_QUAL_PRECO: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Unit'#225'rio'
      DisplayWidth = 10
      FieldName = 'INV_QUAL_PRECO'
      Origin = 'INV_QUAL_PRECO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 5
    end
    object fdqryPESQUISA_INVENTARIOINV_PERC_PRECO: TBCDField
      DisplayLabel = 'Pre'#231'o(%)'
      DisplayWidth = 10
      FieldName = 'INV_PERC_PRECO'
      Origin = 'INV_PERC_PRECO'
      Precision = 18
    end
    object fdqryPESQUISA_INVENTARIOINV_GERAR_ACERTO: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Acerto?'
      DisplayWidth = 10
      FieldName = 'INV_GERAR_ACERTO'
      Origin = 'INV_GERAR_ACERTO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 3
    end
  end
  object dsPESQUISA_INVENTARIO: TDataSource
    DataSet = fdqryPESQUISA_INVENTARIO
    Left = 451
    Top = 252
  end
  object fdqryLIVRO_INVENTARIO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsInventario
    SQL.Strings = (
      'select '
      '    tb_produto.prd_id,'
      '    tb_produto_tributo.prdt_icms_cst,'
      '    tb_produto.prd_descricao,'
      '    tb_inventario_item.invi_unidade,'
      '    tb_inventario_item.invi_qtde_calculado,'
      '    tb_inventario_item.invi_valor_calculado,'
      '    tb_inventario_item.invi_unitario'
      'from tb_inventario_item'
      
        '   left outer join tb_inventario on (tb_inventario_item.invi_emp' +
        'resa = tb_inventario.inv_empresa) and (tb_inventario_item.invi_i' +
        'nventario = tb_inventario.inv_id)'
      
        '   left outer join tb_produto on (tb_inventario_item.invi_empres' +
        'a = tb_produto.prd_empresa) and (tb_inventario_item.invi_produto' +
        ' = tb_produto.prd_id)'
      
        '   left outer join tb_produto_tributo on (tb_produto.prd_empresa' +
        ' = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_' +
        'produto_tributo.prdt_produto)'
      'where'
      '   ('
      '      (tb_inventario_item.invi_empresa = :invi_empresa)'
      '   and '
      '      (tb_inventario_item.invi_inventario = :invi_inventario)'
      '   )'
      'order by tb_produto_tributo.prdt_icms_cst'
      '')
    Left = 629
    Top = 104
    ParamData = <
      item
        Name = 'INVI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'INVI_INVENTARIO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLIVRO_INVENTARIOPRD_ID: TIntegerField
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
    end
    object fdqryLIVRO_INVENTARIOPRDT_ICMS_CST: TStringField
      FieldName = 'PRDT_ICMS_CST'
      Origin = 'PRDT_ICMS_CST'
      Size = 2
    end
    object fdqryLIVRO_INVENTARIOPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryLIVRO_INVENTARIOINVI_UNIDADE: TStringField
      FieldName = 'INVI_UNIDADE'
      Origin = 'INVI_UNIDADE'
      Size = 3
    end
    object fdqryLIVRO_INVENTARIOINVI_QTDE_CALCULADO: TBCDField
      FieldName = 'INVI_QTDE_CALCULADO'
      Origin = 'INVI_QTDE_CALCULADO'
      DisplayFormat = ',0.00'
      Precision = 18
    end
    object fdqryLIVRO_INVENTARIOINVI_UNITARIO: TBCDField
      FieldName = 'INVI_UNITARIO'
      Origin = 'INVI_UNITARIO'
      DisplayFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLIVRO_INVENTARIOINVI_VALOR_CALCULADO: TBCDField
      FieldName = 'INVI_VALOR_CALCULADO'
      Origin = 'INVI_VALOR_CALCULADO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object frxdbdtstLIVRO_INVENTARIO: TfrxDBDataset
    UserName = 'frxDBDatasetLIVRO_INVENTARIO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PRD_ID=PRD_ID'
      'PRDT_ICMS_CST=PRDT_ICMS_CST'
      'PRD_DESCRICAO=PRD_DESCRICAO'
      'INVI_UNIDADE=INVI_UNIDADE'
      'INVI_QTDE_CALCULADO=INVI_QTDE_CALCULADO'
      'INVI_UNITARIO=INVI_UNITARIO'
      'INVI_VALOR_CALCULADO=INVI_VALOR_CALCULADO')
    DataSet = fdqryLIVRO_INVENTARIO
    BCDToCurrency = False
    Left = 629
    Top = 152
  end
  object frxLIVRO_REGISTRO: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 44007.365908263890000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'var'
      '  vTransportar: string;'
      '    '
      'procedure ColumnHeader1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  mmTransporte.Text := vTransportar;                            ' +
        '                                                            '
      'end;'
      ''
      'procedure ColumnFooter1OnAfterCalcHeight(Sender: TfrxComponent);'
      'begin'
      '  vTransportar := mmTransportar.Text;  '
      'end;'
      ''
      'begin'
      ''
      '  vTransportar := '#39'0,00'#39';   '
      ''
      'end.')
    Left = 629
    Top = 201
    Datasets = <
      item
        DataSet = frxdbdtstLIVRO_INVENTARIO
        DataSetName = 'frxDBDatasetLIVRO_INVENTARIO'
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
        Name = 'vIE'
        Value = Null
      end
      item
        Name = 'vCNPJ'
        Value = Null
      end
      item
        Name = 'vFolha'
        Value = Null
      end
      item
        Name = 'vLivro'
        Value = Null
      end
      item
        Name = 'vData'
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
    object RelLivroInventarioP7: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      ResetPageNumbers = True
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 17.007874015748000000
        Top = 275.905690000000000000
        Width = 1046.929810000000000000
        DataSet = frxdbdtstLIVRO_INVENTARIO
        DataSetName = 'frxDBDatasetLIVRO_INVENTARIO'
        RowCount = 0
        object Memo26: TfrxMemoView
          Width = 75.590600000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetLIVRO_INVENTARIO."PRDT_ICMS_CST"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo27: TfrxMemoView
          Left = 76.000000000000000000
          Width = 412.488250000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight]
          Memo.UTF8W = (
            '[frxDBDatasetLIVRO_INVENTARIO."PRD_DESCRICAO"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo28: TfrxMemoView
          Left = 488.000000000000000000
          Width = 30.236240000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetLIVRO_INVENTARIO."INVI_UNIDADE"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo29: TfrxMemoView
          Left = 518.000000000000000000
          Width = 71.811070000000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetLIVRO_INVENTARIO."INVI_QTDE_CALCULADO"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo30: TfrxMemoView
          Left = 594.000000000000000000
          Width = 86.929131420000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.4n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetLIVRO_INVENTARIO."INVI_UNITARIO"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo31: TfrxMemoView
          Left = 684.708778580000000000
          Width = 86.929131420000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetLIVRO_INVENTARIO."INVI_VALOR_CALCULADO"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo32: TfrxMemoView
          Left = 775.000000000000000000
          Width = 90.708661420000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo33: TfrxMemoView
          Left = 866.000000000000000000
          Width = 90.708661420000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo34: TfrxMemoView
          Left = 957.173404090000000000
          Width = 89.952755910000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 133.913420000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo14: TfrxMemoView
          Align = baClient
          Width = 1046.929810000000000000
          Height = 133.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          Top = 2.102350000000000000
          Width = 1046.929810000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Livro Registro de Invent'#225'rio - RI - Modelo P7')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Top = 28.102350000000000000
          Width = 41.574803149606300000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Firma: ')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 41.748610000000000000
          Top = 28.102350000000000000
          Width = 1004.181200000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Top = 47.102350000000000000
          Width = 115.299320000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Inscri'#231#227'o Estadual:')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 302.748610000000000000
          Top = 47.102350000000000000
          Width = 41.574803150000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'CNPJ:')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 115.000000000000000000
          Top = 47.102350000000000000
          Width = 153.094620000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[vIE]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 344.000000000000000000
          Top = 47.102350000000000000
          Width = 190.889920000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[vCNPJ]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Top = 66.102350000000000000
          Width = 41.574803150000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Folha:')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 131.000000000000000000
          Top = 66.102350000000000000
          Width = 41.574803150000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Livro:')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 172.748610000000000000
          Top = 66.102350000000000000
          Width = 53.299320000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[vLivro]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 303.000000000000000000
          Top = 66.102350000000000000
          Width = 132.283523150000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Estoque existente em:')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 434.748610000000000000
          Top = 66.102350000000000000
          Width = 135.299320000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[vData]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Align = baBottom
          Top = 85.826840000000000000
          Width = 75.590600000000000000
          Height = 48.086580000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftTop]
          HAlign = haCenter
          Memo.UTF8W = (
            'Classifica'#231#227'o'
            'Fiscal')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Align = baBottom
          Left = 76.000000000000000000
          Top = 85.826840000000000000
          Width = 412.488250000000000000
          Height = 48.086580000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftTop]
          HAlign = haCenter
          Memo.UTF8W = (
            'Discrimina'#231#227'o')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          Align = baBottom
          Left = 488.000000000000000000
          Top = 85.826840000000000000
          Width = 30.236240000000000000
          Height = 48.086580000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftTop]
          HAlign = haCenter
          Memo.UTF8W = (
            'UN')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Align = baBottom
          Left = 518.000000000000000000
          Top = 85.826840000000000000
          Width = 75.590600000000000000
          Height = 48.086580000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftTop]
          HAlign = haCenter
          Memo.UTF8W = (
            'Quantidade')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 594.000000000000000000
          Top = 85.826840000000000000
          Width = 181.417440000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'VALOR')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Align = baBottom
          Left = 594.000000000000000000
          Top = 104.724490000000000000
          Width = 90.708661420000000000
          Height = 29.188930000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight]
          HAlign = haCenter
          Memo.UTF8W = (
            'Unit'#225'rio')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Align = baBottom
          Left = 684.708778580000000000
          Top = 104.724490000000000000
          Width = 90.708661420000000000
          Height = 29.188930000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight]
          HAlign = haCenter
          Memo.UTF8W = (
            'Total')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          Left = 775.000000000000000000
          Top = 85.826840000000000000
          Width = 272.126160000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Observa'#231#245'es')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          Align = baBottom
          Left = 775.000000000000000000
          Top = 104.724490000000000000
          Width = 90.708661420000000000
          Height = 29.188930000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight]
          HAlign = haCenter
          Memo.UTF8W = (
            'ICMS'
            'Recuper'#225'vel')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Align = baBottom
          Left = 866.000000000000000000
          Top = 104.724490000000000000
          Width = 90.708661420000000000
          Height = 29.188930000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight]
          HAlign = haCenter
          Memo.UTF8W = (
            'PIS-PASEP'
            'N'#227'o cumulativo')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          Align = baBottom
          Left = 957.173404090000000000
          Top = 104.724490000000000000
          Width = 89.952755910000000000
          Height = 29.188930000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'PIS-PASEP'
            'N'#227'o cumulativo')
          ParentFont = False
          VAlign = vaCenter
        end
        object SysMemo1: TfrxSysMemoView
          Left = 42.000000000000000000
          Top = 66.102350000000000000
          Width = 60.472453150000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[(<Page#>)+ (<vFolha> - 1)]')
          ParentFont = False
        end
      end
      object ColumnFooter1: TfrxColumnFooter
        FillType = ftBrush
        Height = 22.677167800000000000
        Top = 355.275820000000000000
        Width = 1046.929810000000000000
        OnAfterCalcHeight = 'ColumnFooter1OnAfterCalcHeight'
        object Memo37: TfrxMemoView
          Align = baClient
          Width = 1046.929810000000000000
          Height = 22.677167800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object mmTransportar: TfrxMemoView
          Left = 684.708778580000000000
          Top = 2.755905509999991000
          Width = 86.929131420000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetLIVRO_INVENTARIO."INVI_VALOR_CALCULADO">,Maste' +
              'rData1,2)]')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          Left = 335.000000000000000000
          Top = 2.755905509999991000
          Width = 350.346630000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'A Transportar ==>')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        Height = 22.677165354330700000
        Top = 400.630180000000000000
        Width = 1046.929810000000000000
        object Memo36: TfrxMemoView
          Align = baClient
          Width = 1046.929810000000000000
          Height = 22.677165354330700000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo38: TfrxMemoView
          Left = 685.708778580000000000
          Top = 2.834645667165375000
          Width = 86.929131420000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetLIVRO_INVENTARIO."INVI_VALOR_CALCULADO">,Maste' +
              'rData1)]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 336.000000000000000000
          Top = 2.834645667165375000
          Width = 350.346630000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Geral')
          ParentFont = False
        end
      end
      object ColumnHeader1: TfrxColumnHeader
        FillType = ftBrush
        Height = 19.653543310000000000
        Top = 173.858380000000000000
        Width = 1046.929810000000000000
        OnBeforePrint = 'ColumnHeader1OnBeforePrint'
        object Memo40: TfrxMemoView
          Top = 0.755905509999991000
          Width = 1046.929133860000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object mmTransporte: TfrxMemoView
          Left = 684.708778580000000000
          Top = 1.889763780000010000
          Width = 86.929131420000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          Left = 335.000000000000000000
          Top = 1.889763780000010000
          Width = 350.346630000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Transporte ==>')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Top = 253.228510000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBDatasetLIVRO_INVENTARIO."PRDT_ICMS_CST"'
        StartNewPage = True
      end
    end
    object AberturaLivroRegistro: TfrxReportPage
      Visible = False
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        Height = 1027.677180000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo9: TfrxMemoView
          Align = baWidth
          Top = 18.102350000000000000
          Width = 718.110700000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Folha: 0001')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Align = baWidth
          Top = 132.102350000000000000
          Width = 718.110700000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Livro Registro de Invent'#225'rio - RI - Modelo P7')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Align = baWidth
          Top = 209.102350000000000000
          Width = 718.110700000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'T E R M O     D E     A B E R T U R A')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          Align = baWidth
          Top = 285.102350000000000000
          Width = 718.110700000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Livro N'#186' 0003 (Tr'#234's)')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          Align = baWidth
          Top = 362.102350000000000000
          Width = 718.110700000000000000
          Height = 73.747990000000130000
          Visible = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haBlock
          Memo.UTF8W = (
            
              '      Cont'#233'm este livro 0010 (Dez) folhas numeradas automaticame' +
              'nte por processamento de dados do n'#186' 0001 ao n'#186' 0010 que servir'#225 +
              ' para o lan'#231'amento das opera'#231#245'es pr'#243'prias do estabelecimento do ' +
              'contribuinte abaixo identifiacado')
          ParentFont = False
        end
      end
    end
  end
  object frxLIVRO_REGISTRO_RET: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 44007.365264745370000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'var'
      '  vTransportar: string;'
      '    '
      'procedure ColumnHeader1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  mmTransporte.Text := vTransportar;                            ' +
        '                                                            '
      'end;'
      ''
      'procedure ColumnFooter1OnAfterCalcHeight(Sender: TfrxComponent);'
      'begin'
      '  vTransportar := mmTransportar.Text;  '
      'end;'
      ''
      'begin'
      ''
      '  vTransportar := '#39'0,00'#39';   '
      ''
      'end.')
    Left = 629
    Top = 252
    Datasets = <
      item
        DataSet = frxdbdtstLIVRO_INVENTARIO
        DataSetName = 'frxDBDatasetLIVRO_INVENTARIO'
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
        Name = 'vIE'
        Value = Null
      end
      item
        Name = 'vCNPJ'
        Value = Null
      end
      item
        Name = 'vFolha'
        Value = Null
      end
      item
        Name = 'vLivro'
        Value = Null
      end
      item
        Name = 'vData'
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
    object RelLivroInventarioP7Retrato: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      ResetPageNumbers = True
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 17.007874015748000000
        Top = 275.905690000000000000
        Width = 755.906000000000000000
        DataSet = frxdbdtstLIVRO_INVENTARIO
        DataSetName = 'frxDBDatasetLIVRO_INVENTARIO'
        RowCount = 0
        object Memo26: TfrxMemoView
          Width = 41.574830000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetLIVRO_INVENTARIO."PRDT_ICMS_CST"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo27: TfrxMemoView
          Left = 42.000000000000000000
          Width = 283.984230000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight]
          Memo.UTF8W = (
            '[frxDBDatasetLIVRO_INVENTARIO."PRD_DESCRICAO"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo28: TfrxMemoView
          Left = 326.000000000000000000
          Width = 22.677180000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetLIVRO_INVENTARIO."INVI_UNIDADE"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo29: TfrxMemoView
          Left = 349.000000000000000000
          Width = 60.472480000000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetLIVRO_INVENTARIO."INVI_QTDE_CALCULADO"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo30: TfrxMemoView
          Left = 410.000000000000000000
          Width = 64.251951420000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.4n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetLIVRO_INVENTARIO."INVI_UNITARIO"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo31: TfrxMemoView
          Left = 472.708778580000000000
          Width = 64.251951420000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetLIVRO_INVENTARIO."INVI_VALOR_CALCULADO"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo32: TfrxMemoView
          Left = 537.000000000000000000
          Width = 71.811011420000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo33: TfrxMemoView
          Left = 609.000000000000000000
          Width = 71.811011420000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo34: TfrxMemoView
          Left = 681.173404090000000000
          Width = 74.456695350000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 133.913420000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo14: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 133.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          Left = 0.527210000000000000
          Top = 2.102350000000000000
          Width = 755.906000000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Livro Registro de Invent'#225'rio - RI - Modelo P7')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Top = 28.102350000000000000
          Width = 41.574803149606300000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Firma: ')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 41.748610000000000000
          Top = 28.102350000000000000
          Width = 713.196850393700700000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Top = 47.102350000000000000
          Width = 115.299320000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Inscri'#231#227'o Estadual:')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 302.748610000000000000
          Top = 47.102350000000000000
          Width = 41.574803150000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'CNPJ:')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 115.000000000000000000
          Top = 47.102350000000000000
          Width = 153.094620000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[vIE]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 344.000000000000000000
          Top = 47.102350000000000000
          Width = 190.889920000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[vCNPJ]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Top = 66.102350000000000000
          Width = 41.574803150000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Folha:')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 131.000000000000000000
          Top = 66.102350000000000000
          Width = 41.574803150000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Livro:')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 172.748610000000000000
          Top = 66.102350000000000000
          Width = 53.299320000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[vLivro]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 303.000000000000000000
          Top = 66.102350000000000000
          Width = 132.283523150000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Estoque existente em:')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 434.748610000000000000
          Top = 66.102350000000000000
          Width = 135.299320000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[vData]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Align = baBottom
          Top = 85.826840000000000000
          Width = 41.574830000000000000
          Height = 48.086580000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftTop]
          HAlign = haCenter
          Memo.UTF8W = (
            'Classif.'
            'Fiscal')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Align = baBottom
          Left = 42.000000000000000000
          Top = 85.826840000000000000
          Width = 283.984230000000000000
          Height = 48.086580000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftTop]
          HAlign = haCenter
          Memo.UTF8W = (
            'Discrimina'#231#227'o')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          Align = baBottom
          Left = 326.000000000000000000
          Top = 85.826840000000000000
          Width = 22.677180000000000000
          Height = 48.086580000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftTop]
          HAlign = haCenter
          Memo.UTF8W = (
            'UN')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Align = baBottom
          Left = 349.000000000000000000
          Top = 85.826840000000000000
          Width = 60.472480000000000000
          Height = 48.086580000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftTop]
          HAlign = haCenter
          Memo.UTF8W = (
            'Quantidade')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 409.000000000000000000
          Top = 85.826840000000000000
          Width = 127.748031500000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'VALOR')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Align = baBottom
          Left = 410.000000000000000000
          Top = 104.724490000000000000
          Width = 64.251951420000000000
          Height = 29.188930000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight]
          HAlign = haCenter
          Memo.UTF8W = (
            'Unit'#225'rio')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Align = baBottom
          Left = 472.708778580000000000
          Top = 104.724490000000000000
          Width = 64.251951420000000000
          Height = 29.188930000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight]
          HAlign = haCenter
          Memo.UTF8W = (
            'Total')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          Left = 537.000000000000000000
          Top = 85.826840000000000000
          Width = 219.212740000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Observa'#231#245'es')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          Align = baBottom
          Left = 537.000000000000000000
          Top = 104.724490000000000000
          Width = 71.811011420000000000
          Height = 29.188930000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight]
          HAlign = haCenter
          Memo.UTF8W = (
            'ICMS'
            'Recuper'#225'vel')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Align = baBottom
          Left = 609.000000000000000000
          Top = 104.724490000000000000
          Width = 71.811011420000000000
          Height = 29.188930000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight]
          HAlign = haCenter
          Memo.UTF8W = (
            'PIS-PASEP'
            'N'#227'o cumulativo')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          Align = baBottom
          Left = 681.173404090000000000
          Top = 104.724490000000000000
          Width = 74.456695350000000000
          Height = 29.188930000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'PIS-PASEP'
            'N'#227'o cumulativo')
          ParentFont = False
          VAlign = vaCenter
        end
        object SysMemo1: TfrxSysMemoView
          Left = 42.000000000000000000
          Top = 66.102350000000000000
          Width = 60.472453150000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[(<Page#>)+ (<vFolha> - 1)]')
          ParentFont = False
        end
      end
      object ColumnFooter1: TfrxColumnFooter
        FillType = ftBrush
        Height = 22.677167800000000000
        Top = 355.275820000000000000
        Width = 755.906000000000000000
        OnAfterCalcHeight = 'ColumnFooter1OnAfterCalcHeight'
        object Memo37: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 22.677167800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object mmTransportar: TfrxMemoView
          Left = 442.472538580000000000
          Top = 2.755905509999991000
          Width = 94.488191420000010000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetLIVRO_INVENTARIO."INVI_VALOR_CALCULADO">,Maste' +
              'rData1,2)]')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          Left = 91.905321420000010000
          Top = 2.755905509999991000
          Width = 350.346630000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'A Transportar ==>')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        Height = 22.677165350000000000
        Top = 400.630180000000000000
        Width = 755.906000000000000000
        object Memo36: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 22.677165350000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo38: TfrxMemoView
          Left = 442.472538580000000000
          Top = 2.834645669999986000
          Width = 94.488191420000010000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetLIVRO_INVENTARIO."INVI_VALOR_CALCULADO">,Maste' +
              'rData1)]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 91.905321420000010000
          Top = 2.834645669999986000
          Width = 350.346630000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Geral')
          ParentFont = False
        end
      end
      object ColumnHeader1: TfrxColumnHeader
        FillType = ftBrush
        Height = 19.653543310000000000
        Top = 173.858380000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'ColumnHeader1OnBeforePrint'
        object Memo40: TfrxMemoView
          Top = 0.755905509999991000
          Width = 755.905323859998300000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object mmTransporte: TfrxMemoView
          Left = 442.472538580000000000
          Top = 1.889763780000010000
          Width = 94.488191420000010000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          Left = 91.905321420000010000
          Top = 1.889763780000010000
          Width = 350.346630000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Transporte ==>')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Top = 253.228510000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetLIVRO_INVENTARIO."PRDT_ICMS_CST"'
        StartNewPage = True
      end
    end
    object AberturaLivroRegistro: TfrxReportPage
      Visible = False
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        Height = 1027.677180000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo9: TfrxMemoView
          Align = baWidth
          Top = 18.102350000000000000
          Width = 718.110700000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Folha: 0001')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Align = baWidth
          Top = 132.102350000000000000
          Width = 718.110700000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Livro Registro de Invent'#225'rio - RI - Modelo P7')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Align = baWidth
          Top = 209.102350000000000000
          Width = 718.110700000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'T E R M O     D E     A B E R T U R A')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          Align = baWidth
          Top = 285.102350000000000000
          Width = 718.110700000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Livro N'#186' 0003 (Tr'#234's)')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          Align = baWidth
          Top = 362.102350000000000000
          Width = 718.110700000000000000
          Height = 73.747990000000100000
          Visible = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haBlock
          Memo.UTF8W = (
            
              '      Cont'#233'm este livro 0010 (Dez) folhas numeradas automaticame' +
              'nte por processamento de dados do n'#186' 0001 ao n'#186' 0010 que servir'#225 +
              ' para o lan'#231'amento das opera'#231#245'es pr'#243'prias do estabelecimento do ' +
              'contribuinte abaixo identifiacado')
          ParentFont = False
        end
      end
    end
  end
  object fdqryTB_INVENTARIO_TXT: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsInventario
    SQL.Strings = (
      'select '
      '    tb_inventario_txt.invt_empresa,'
      '    tb_inventario_txt.invt_id,'
      '    tb_inventario_txt.invt_produto,'
      '    tb_inventario_txt.invt_qtde'
      'from tb_inventario_txt'
      'where '
      '   ('
      '      (tb_inventario_txt.invt_empresa = :invt_empresa)'
      '   and '
      '      (tb_inventario_txt.invt_id = :invt_id)'
      '   )'
      '')
    Left = 783
    Top = 96
    ParamData = <
      item
        Name = 'INVT_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'INVT_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_INVENTARIO_TXTINVT_EMPRESA: TIntegerField
      FieldName = 'INVT_EMPRESA'
      Origin = 'INVT_EMPRESA'
    end
    object fdqryTB_INVENTARIO_TXTINVT_ID: TIntegerField
      FieldName = 'INVT_ID'
      Origin = 'INVT_ID'
    end
    object fdqryTB_INVENTARIO_TXTINVT_PRODUTO: TStringField
      FieldName = 'INVT_PRODUTO'
      Origin = 'INVT_PRODUTO'
    end
    object fdqryTB_INVENTARIO_TXTINVT_QTDE: TStringField
      FieldName = 'INVT_QTDE'
      Origin = 'INVT_QTDE'
      Size = 10
    end
  end
  object dsTB_INVENTARIO_TXT: TDataSource
    DataSet = fdqryTB_INVENTARIO
    Left = 791
    Top = 152
  end
end
