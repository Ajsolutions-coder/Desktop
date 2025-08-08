object DMTransfEstoque: TDMTransfEstoque
  OldCreateOrder = False
  Height = 377
  Width = 695
  object fdtrnsTransfEstoque: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 56
    Top = 40
  end
  object fdqryLISTA_TRANSF_ESTOQUE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsTransfEstoque
    SQL.Strings = (
      'select '
      '    tb_transf_estoque.tre_empresa,'
      '    tb_transf_estoque.tre_id,'
      '    tb_transf_estoque.tre_dt_emissao,'
      '    tb_transf_estoque.tre_dt_lancamento,'
      '    tb_transf_estoque.tre_usuario,'
      '    tb_transf_estoque.tre_status,'
      '    tb_transf_estoque.tre_empresa_destinada,'
      '    tb_empresa.emp_fantasia,'
      '    tb_usuario.usu_nome'
      'from tb_transf_estoque'
      
        '   left outer join tb_empresa on (tb_transf_estoque.tre_empresa_' +
        'destinada = tb_empresa.emp_id)'
      
        '   left outer join tb_usuario on (tb_transf_estoque.tre_usuario ' +
        '= tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_transf_estoque.tre_empresa = :tre_empresa)'
      '    and'
      '      (tb_transf_estoque.tre_status <> '#39'C'#39')'
      '   )'
      'order by tb_transf_estoque.tre_id desc')
    Left = 88
    Top = 104
    ParamData = <
      item
        Name = 'TRE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_TRANSF_ESTOQUETRE_EMPRESA: TIntegerField
      FieldName = 'TRE_EMPRESA'
      Origin = 'TRE_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_TRANSF_ESTOQUETRE_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'TRE_ID'
      Origin = 'TRE_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_TRANSF_ESTOQUETRE_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'TRE_DT_EMISSAO'
      Origin = 'TRE_DT_EMISSAO'
    end
    object fdqryLISTA_TRANSF_ESTOQUETRE_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'TRE_USUARIO'
      Origin = 'TRE_USUARIO'
    end
    object fdqryLISTA_TRANSF_ESTOQUETRE_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'TRE_STATUS'
      Origin = 'TRE_STATUS'
      Size = 1
    end
    object fdqryLISTA_TRANSF_ESTOQUETRE_EMPRESA_DESTINADA: TIntegerField
      DisplayLabel = 'Empresa Dest.'
      FieldName = 'TRE_EMPRESA_DESTINADA'
      Origin = 'TRE_EMPRESA_DESTINADA'
    end
    object fdqryLISTA_TRANSF_ESTOQUEEMP_FANTASIA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Fantasia Empresa Destinada'
      FieldName = 'EMP_FANTASIA'
      Origin = 'EMP_FANTASIA'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_TRANSF_ESTOQUETRE_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'TRE_DT_LANCAMENTO'
      Origin = 'TRE_DT_LANCAMENTO'
    end
    object fdqryLISTA_TRANSF_ESTOQUEUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object fdqryTB_TRANSF_ESTOQUE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsTransfEstoque
    SQL.Strings = (
      'select '
      '    tb_transf_estoque.tre_empresa,'
      '    tb_transf_estoque.tre_id,'
      '    tb_transf_estoque.tre_dt_emissao,'
      '    tb_transf_estoque.tre_dt_lancamento,'
      '    tb_transf_estoque.tre_usuario,'
      '    tb_transf_estoque.tre_status,'
      '    tb_transf_estoque.tre_empresa_destinada'
      'from tb_transf_estoque'
      'where '
      '   ('
      '      (tb_transf_estoque.tre_id = :tre_id)'
      '   )')
    Left = 296
    Top = 104
    ParamData = <
      item
        Name = 'TRE_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_TRANSF_ESTOQUETRE_EMPRESA: TIntegerField
      FieldName = 'TRE_EMPRESA'
      Origin = 'TRE_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_TRANSF_ESTOQUETRE_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'TRE_ID'
      Origin = 'TRE_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_TRANSF_ESTOQUETRE_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt.Emiss'#227'o'
      FieldName = 'TRE_DT_EMISSAO'
      Origin = 'TRE_DT_EMISSAO'
    end
    object fdqryTB_TRANSF_ESTOQUETRE_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'TRE_USUARIO'
      Origin = 'TRE_USUARIO'
    end
    object fdqryTB_TRANSF_ESTOQUETRE_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'TRE_STATUS'
      Origin = 'TRE_STATUS'
      Size = 1
    end
    object fdqryTB_TRANSF_ESTOQUETRE_EMPRESA_DESTINADA: TIntegerField
      DisplayLabel = 'Empresa Destinada'
      FieldName = 'TRE_EMPRESA_DESTINADA'
      Origin = 'TRE_EMPRESA_DESTINADA'
    end
    object fdqryTB_TRANSF_ESTOQUETRE_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'TRE_DT_LANCAMENTO'
      Origin = 'TRE_DT_LANCAMENTO'
    end
  end
  object fdqryLISTA_TRANSF_ESTOQUE_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsTransfEstoque
    SQL.Strings = (
      'select '
      '    tb_transf_estoque_item.trei_empresa,'
      '    tb_transf_estoque_item.trei_transf_estoque,'
      '    tb_transf_estoque_item.trei_sequencia,'
      '    tb_transf_estoque_item.trei_produto,'
      '    tb_transf_estoque_item.trei_quantidade,'
      '    tb_transf_estoque_item.trei_empresa_destinada,'
      '    tb_transf_estoque_item.trei_produto_detinado,'
      '    tb_produto.prd_descricao,'
      '    tb_produto_dest.prd_descricao as prd_descricao_dest'
      'from tb_transf_estoque_item'
      
        '   left outer join tb_produto on (tb_transf_estoque_item.trei_em' +
        'presa = tb_produto.prd_empresa) and (tb_transf_estoque_item.trei' +
        '_produto = tb_produto.prd_id)'
      
        '   left outer join tb_produto tb_produto_dest on (tb_transf_esto' +
        'que_item.trei_empresa_destinada = tb_produto_dest.prd_empresa) a' +
        'nd (tb_transf_estoque_item.trei_produto_detinado = tb_produto_de' +
        'st.prd_id)'
      'where '
      '   ('
      
        '      (tb_transf_estoque_item.trei_transf_estoque = :trei_transf' +
        '_estoque)'
      '   )'
      'order by tb_transf_estoque_item.trei_sequencia')
    Left = 88
    Top = 230
    ParamData = <
      item
        Name = 'TREI_TRANSF_ESTOQUE'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
    object fdqryLISTA_TRANSF_ESTOQUE_ITEMTREI_EMPRESA: TIntegerField
      FieldName = 'TREI_EMPRESA'
      Origin = 'TREI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_TRANSF_ESTOQUE_ITEMTREI_TRANSF_ESTOQUE: TIntegerField
      FieldName = 'TREI_TRANSF_ESTOQUE'
      Origin = 'TREI_TRANSF_ESTOQUE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_TRANSF_ESTOQUE_ITEMTREI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'TREI_SEQUENCIA'
      Origin = 'TREI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_TRANSF_ESTOQUE_ITEMTREI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'TREI_PRODUTO'
      Origin = 'TREI_PRODUTO'
    end
    object fdqryLISTA_TRANSF_ESTOQUE_ITEMTREI_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'TREI_QUANTIDADE'
      Origin = 'TREI_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_TRANSF_ESTOQUE_ITEMTREI_EMPRESA_DESTINADA: TIntegerField
      FieldName = 'TREI_EMPRESA_DESTINADA'
      Origin = 'TREI_EMPRESA_DESTINADA'
    end
    object fdqryLISTA_TRANSF_ESTOQUE_ITEMTREI_PRODUTO_DETINADO: TIntegerField
      DisplayLabel = 'Prod. outra Emp.'
      FieldName = 'TREI_PRODUTO_DETINADO'
      Origin = 'TREI_PRODUTO_DETINADO'
    end
    object fdqryLISTA_TRANSF_ESTOQUE_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_TRANSF_ESTOQUE_ITEMPRD_DESCRICAO_DEST: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Produto outra Emp.'
      FieldName = 'PRD_DESCRICAO_DEST'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object fdqryTB_TRANSF_ESTOQUE_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsTransfEstoque
    SQL.Strings = (
      'select '
      '    tb_transf_estoque_item.trei_empresa,'
      '    tb_transf_estoque_item.trei_transf_estoque,'
      '    tb_transf_estoque_item.trei_sequencia,'
      '    tb_transf_estoque_item.trei_produto,'
      '    tb_transf_estoque_item.trei_quantidade,'
      '    tb_transf_estoque_item.trei_empresa_destinada,'
      '    tb_transf_estoque_item.trei_produto_detinado'
      'from tb_transf_estoque_item'
      'where '
      '   ('
      
        '      (tb_transf_estoque_item.trei_transf_estoque = :trei_transf' +
        '_estoque)'
      '   and '
      '      (tb_transf_estoque_item.trei_sequencia = :trei_sequencia)'
      '   )')
    Left = 296
    Top = 230
    ParamData = <
      item
        Name = 'TREI_TRANSF_ESTOQUE'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TREI_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_TRANSF_ESTOQUE_ITEMTREI_EMPRESA: TIntegerField
      FieldName = 'TREI_EMPRESA'
      Origin = 'TREI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_TRANSF_ESTOQUE_ITEMTREI_TRANSF_ESTOQUE: TIntegerField
      FieldName = 'TREI_TRANSF_ESTOQUE'
      Origin = 'TREI_TRANSF_ESTOQUE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_TRANSF_ESTOQUE_ITEMTREI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'TREI_SEQUENCIA'
      Origin = 'TREI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_TRANSF_ESTOQUE_ITEMTREI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'TREI_PRODUTO'
      Origin = 'TREI_PRODUTO'
    end
    object fdqryTB_TRANSF_ESTOQUE_ITEMTREI_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'TREI_QUANTIDADE'
      Origin = 'TREI_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_TRANSF_ESTOQUE_ITEMTREI_EMPRESA_DESTINADA: TIntegerField
      FieldName = 'TREI_EMPRESA_DESTINADA'
      Origin = 'TREI_EMPRESA_DESTINADA'
    end
    object fdqryTB_TRANSF_ESTOQUE_ITEMTREI_PRODUTO_DETINADO: TIntegerField
      DisplayLabel = 'Prod. outra Emp.'
      FieldName = 'TREI_PRODUTO_DETINADO'
      Origin = 'TREI_PRODUTO_DETINADO'
    end
  end
  object dsLISTA_TRANSF_ESTOQUE: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_TRANSF_ESTOQUE
    Left = 88
    Top = 152
  end
  object dsTB_TRANSF_ESTOQUE: TDataSource
    DataSet = fdqryTB_TRANSF_ESTOQUE
    Left = 296
    Top = 152
  end
  object dsLISTA_TRANSF_ESTOQUE_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_TRANSF_ESTOQUE_ITEM
    Left = 88
    Top = 282
  end
  object dsTB_TRANSF_ESTOQUE_ITEM: TDataSource
    DataSet = fdqryTB_TRANSF_ESTOQUE_ITEM
    Left = 296
    Top = 282
  end
  object fdqryPESQUISA_PRODUTO_ESTOQUE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsTransfEstoque
    FetchOptions.AssignedValues = [evMode, evRecsSkip, evRecsMax, evRowsetSize, evAutoClose, evRecordCountMode, evUnidirectional, evCursorKind, evAutoFetchAll]
    FetchOptions.RecsSkip = 1
    SQL.Strings = (
      'select '
      '    tb_produto.prd_empresa,'
      '    tb_produto.prd_id,'
      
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
      '    tb_produto.prd_status,'
      
        '    case :Estoque when '#39'F'#39' then (select coalesce (produto_estoqu' +
        'e, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_pro' +
        'duto.prd_id, current_date) )'
      
        '                  when '#39'R'#39' then (select coalesce (produto_estoqu' +
        'e, 0) from sp_produto_estoque (tb_produto.prd_empresa, tb_produt' +
        'o.prd_id, current_date) )'
      '    end as estoque_produto'
      'from tb_produto'
      'where'
      '  (tb_produto.prd_empresa = :prd_empresa)'
      ' and '
      '  (tb_produto.prd_status <> '#39'I'#39')  '
      'order by tb_produto.prd_descricao')
    Left = 524
    Top = 104
    ParamData = <
      item
        Name = 'PRD_EMPRESA'
        DataType = ftString
        ParamType = ptInput
        Value = '1'
      end
      item
        Name = 'ESTOQUE'
        DataType = ftString
        ParamType = ptInput
        Value = 'F'
      end>
    object fdqryPESQUISA_PRODUTO_ESTOQUEPRD_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      DisplayWidth = 10
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_PRODUTO_ESTOQUEPRD_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      DisplayWidth = 60
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqry5: TStringField
      DisplayLabel = 'C'#243'digo Barras'
      DisplayWidth = 18
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
    end
    object fdqryPESQUISA_PRODUTO_ESTOQUEPRD_TIPO_PRODUTO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo Produto'
      DisplayWidth = 20
      FieldName = 'PRD_TIPO_PRODUTO'
      Origin = 'PRD_TIPO_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 13
    end
    object fdqry6: TStringField
      DisplayLabel = 'UN '
      DisplayWidth = 4
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 3
    end
    object fdqry7: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Estoque'
      DisplayWidth = 10
      FieldName = 'ESTOQUE_PRODUTO'
      Origin = 'ESTOQUE_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
  end
  object dsPESQUISA_PRODUTO_ESTOQUE: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_PRODUTO_ESTOQUE
    Left = 524
    Top = 160
  end
end
