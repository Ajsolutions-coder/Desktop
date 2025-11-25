object DMTransfEstoque: TDMTransfEstoque
  OldCreateOrder = False
  Height = 530
  Width = 749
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
      '    tb_transf_estoque.tre_setor_origem,'
      '    (tb_tip_ent.tipm_descricao) as tipm_descricao_ent,'
      '    tb_transf_estoque.tre_setor_destino,'
      '    (tb_tip_sai.tipm_descricao) as tipm_descricao_sai,'
      '    tb_empresa.emp_fantasia,'
      '    tb_usuario.usu_nome,'
      '    (select'
      
        '        sum(tb_transf_estoque_item.trei_quantidade * coalesce(tb' +
        '_produto.prd_preco_venda, 0))'
      '     from tb_transf_estoque_item'
      
        '        left outer join tb_produto on (tb_transf_estoque_item.tr' +
        'ei_empresa = tb_produto.prd_empresa) and (tb_transf_estoque_item' +
        '.trei_produto = tb_produto.prd_id)'
      '     where'
      
        '         (tb_transf_estoque_item.trei_empresa = tb_transf_estoqu' +
        'e.tre_empresa)'
      '       and'
      
        '         (tb_transf_estoque_item.trei_transf_estoque = tb_transf' +
        '_estoque.tre_id)'
      '    ) as trei_total_item'
      'from tb_transf_estoque'
      
        '   left outer join tb_empresa on (tb_transf_estoque.tre_empresa_' +
        'destinada = tb_empresa.emp_id)'
      
        '   left outer join tb_usuario on (tb_transf_estoque.tre_usuario ' +
        '= tb_usuario.usu_id)'
      
        '   left outer join tb_tipo_movimento tb_tip_ent on (tb_tip_ent.t' +
        'ipm_empresa = tb_transf_estoque.tre_empresa) and (tb_tip_ent.tip' +
        'm_id = tb_transf_estoque.tre_setor_origem)'
      
        '   left outer join tb_tipo_movimento tb_tip_sai on (tb_tip_sai.t' +
        'ipm_empresa = tb_transf_estoque.tre_empresa) and (tb_tip_sai.tip' +
        'm_id = tb_transf_estoque.tre_setor_destino)'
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
    object fdqryLISTA_TRANSF_ESTOQUETRE_SETOR_ORIGEM: TIntegerField
      DisplayLabel = 'Origem'
      FieldName = 'TRE_SETOR_ORIGEM'
      Origin = 'TRE_SETOR_ORIGEM'
    end
    object fdqryLISTA_TRANSF_ESTOQUETIPM_DESCRICAO_ENT: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Setor Origem'
      FieldName = 'TIPM_DESCRICAO_ENT'
      Origin = 'TIPM_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 255
    end
    object fdqryLISTA_TRANSF_ESTOQUETRE_SETOR_DESTINO: TIntegerField
      DisplayLabel = 'Destino'
      FieldName = 'TRE_SETOR_DESTINO'
      Origin = 'TRE_SETOR_DESTINO'
    end
    object fdqryLISTA_TRANSF_ESTOQUETIPM_DESCRICAO_SAI: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Setor Destino'
      FieldName = 'TIPM_DESCRICAO_SAI'
      Origin = 'TIPM_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 255
    end
    object fdqryLISTA_TRANSF_ESTOQUETREI_TOTAL_ITEM: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Total'
      FieldName = 'TREI_TOTAL_ITEM'
      Origin = 'TREI_TOTAL_ITEM'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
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
      '    tb_transf_estoque.tre_empresa_destinada,'
      '    tb_transf_estoque.tre_setor_origem,'
      '    tb_transf_estoque.tre_setor_destino,'
      '    tb_transf_estoque.tre_observacao'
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
    object fdqryTB_TRANSF_ESTOQUETRE_SETOR_ORIGEM: TIntegerField
      FieldName = 'TRE_SETOR_ORIGEM'
      Origin = 'TRE_SETOR_ORIGEM'
    end
    object fdqryTB_TRANSF_ESTOQUETRE_SETOR_DESTINO: TIntegerField
      FieldName = 'TRE_SETOR_DESTINO'
      Origin = 'TRE_SETOR_DESTINO'
    end
    object fdqryTB_TRANSF_ESTOQUETRE_OBSERVACAO: TStringField
      FieldName = 'TRE_OBSERVACAO'
      Origin = 'TRE_OBSERVACAO'
      Size = 2000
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
      '    tb_produto_dest.prd_descricao as prd_descricao_dest,'
      
        '     (select first 1 tb_prod_codigo_barras.prdc_cod_barras from ' +
        'tb_prod_codigo_barras  '
      
        '         where (tb_prod_codigo_barras.prdc_empresa = tb_transf_e' +
        'stoque_item.trei_empresa)                     '
      
        '            and (tb_prod_codigo_barras.prdc_produto = tb_produto' +
        '.prd_id)               '
      
        '            and (tb_prod_codigo_barras.prdc_principal =  '#39'S'#39')   ' +
        '                     '
      '      ) as prd_cod_barras'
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
    object fdqryLISTA_TRANSF_ESTOQUE_ITEMPRD_COD_BARRAS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo Barras'
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
      ProviderFlags = []
      ReadOnly = True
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
      '    tb_transf_estoque_item.trei_produto_detinado,'
      '    tb_transf_estoque_item.trei_referencia'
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
    object fdqryTB_TRANSF_ESTOQUE_ITEMTREI_REFERENCIA: TStringField
      FieldName = 'TREI_REFERENCIA'
      Origin = 'TREI_REFERENCIA'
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
  object fdqryREL_TRANS: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_transf_estoque.tre_id,'
      '    tb_transf_estoque.tre_dt_emissao,'
      '    case when tb_transf_estoque.tre_status = '#39'A'#39' then '#39'ATIVO'#39
      '                                                 else '#39'CANC.'#39
      '    end as tre_status,'
      '    tb_transf_estoque.tre_empresa_destinada,'
      '    tb_transf_estoque_item.trei_empresa,'
      '    tb_transf_estoque_item.trei_transf_estoque,'
      '    tb_transf_estoque_item.trei_sequencia,'
      '    tb_transf_estoque_item.trei_produto,'
      '    tb_transf_estoque_item.trei_quantidade,'
      '    tb_transf_estoque_item.trei_empresa_destinada,'
      '    tb_transf_estoque_item.trei_produto_detinado,'
      '    tb_produto.prd_descricao,'
      '    tb_produto_dest.prd_descricao as prd_descricao_dest,'
      '    tb_produto_dest.prd_preco_custo,'
      '    tb_produto_dest.prd_un_venda,'
      '    emp_destino.emp_fantasia,'
      '    emp_origem.emp_fantasia as emp_fantasia_origem'
      'from tb_transf_estoque_item'
      
        '   left outer join tb_transf_estoque on (tb_transf_estoque_item.' +
        'trei_empresa = tb_transf_estoque.tre_empresa) and (tb_transf_est' +
        'oque_item.trei_transf_estoque = tb_transf_estoque.tre_id)'
      
        '   left outer join tb_produto on (tb_transf_estoque_item.trei_em' +
        'presa = tb_produto.prd_empresa) and (tb_transf_estoque_item.trei' +
        '_produto = tb_produto.prd_id)'
      
        '   left outer join tb_produto tb_produto_dest on (tb_transf_esto' +
        'que_item.trei_empresa_destinada = tb_produto_dest.prd_empresa) a' +
        'nd (tb_transf_estoque_item.trei_produto_detinado = tb_produto_de' +
        'st.prd_id)'
      
        '   left outer join tb_empresa emp_destino on (tb_transf_estoque_' +
        'item.trei_empresa_destinada = emp_destino.emp_id)'
      
        '   left outer join tb_empresa emp_origem on (tb_transf_estoque_i' +
        'tem.trei_empresa = emp_origem.emp_id)'
      'where'
      '   ('
      '      (tb_transf_estoque_item.trei_empresa = :trei_empresa)'
      '   and '
      
        '      (tb_transf_estoque_item.trei_transf_estoque = :trei_transf' +
        '_estoque)'
      '   )'
      'order by tb_transf_estoque_item.trei_sequencia')
    Left = 520
    Top = 224
    ParamData = <
      item
        Name = 'TREI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'TREI_TRANSF_ESTOQUE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryREL_TRANSTRE_ID: TIntegerField
      FieldName = 'TRE_ID'
      Origin = 'TRE_ID'
    end
    object fdqryREL_TRANSTRE_DT_EMISSAO: TDateField
      FieldName = 'TRE_DT_EMISSAO'
      Origin = 'TRE_DT_EMISSAO'
    end
    object fdqryREL_TRANSTRE_STATUS: TStringField
      FieldName = 'TRE_STATUS'
      Origin = 'TRE_STATUS'
      Required = True
      FixedChar = True
      Size = 5
    end
    object fdqryREL_TRANSTRE_EMPRESA_DESTINADA: TIntegerField
      FieldName = 'TRE_EMPRESA_DESTINADA'
      Origin = 'TRE_EMPRESA_DESTINADA'
    end
    object fdqryREL_TRANSTREI_EMPRESA: TIntegerField
      FieldName = 'TREI_EMPRESA'
      Origin = 'TREI_EMPRESA'
      Required = True
    end
    object fdqryREL_TRANSTREI_TRANSF_ESTOQUE: TIntegerField
      FieldName = 'TREI_TRANSF_ESTOQUE'
      Origin = 'TREI_TRANSF_ESTOQUE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_TRANSTREI_SEQUENCIA: TIntegerField
      FieldName = 'TREI_SEQUENCIA'
      Origin = 'TREI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_TRANSTREI_PRODUTO: TIntegerField
      FieldName = 'TREI_PRODUTO'
      Origin = 'TREI_PRODUTO'
    end
    object fdqryREL_TRANSTREI_QUANTIDADE: TBCDField
      FieldName = 'TREI_QUANTIDADE'
      Origin = 'TREI_QUANTIDADE'
      Precision = 18
    end
    object fdqryREL_TRANSTREI_EMPRESA_DESTINADA: TIntegerField
      FieldName = 'TREI_EMPRESA_DESTINADA'
      Origin = 'TREI_EMPRESA_DESTINADA'
    end
    object fdqryREL_TRANSTREI_PRODUTO_DETINADO: TIntegerField
      FieldName = 'TREI_PRODUTO_DETINADO'
      Origin = 'TREI_PRODUTO_DETINADO'
    end
    object fdqryREL_TRANSPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 120
    end
    object fdqryREL_TRANSPRD_DESCRICAO_DEST: TStringField
      FieldName = 'PRD_DESCRICAO_DEST'
      Origin = 'PRD_DESCRICAO_DEST'
      Size = 120
    end
    object fdqryREL_TRANSPRD_PRECO_CUSTO: TBCDField
      FieldName = 'PRD_PRECO_CUSTO'
      Origin = 'PRD_PRECO_CUSTO'
      Precision = 18
    end
    object fdqryREL_TRANSPRD_UN_VENDA: TStringField
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 4
    end
    object fdqryREL_TRANSEMP_FANTASIA: TStringField
      FieldName = 'EMP_FANTASIA'
      Origin = 'EMP_FANTASIA'
      Size = 80
    end
    object fdqryREL_TRANSEMP_FANTASIA_ORIGEM: TStringField
      FieldName = 'EMP_FANTASIA_ORIGEM'
      Origin = 'EMP_FANTASIA_ORIGEM'
      Size = 80
    end
  end
  object frxdbREL_TRANS: TfrxDBDataset
    UserName = 'REL_TRANS'
    CloseDataSource = False
    FieldAliases.Strings = (
      'TRE_ID=TRE_ID'
      'TRE_DT_EMISSAO=TRE_DT_EMISSAO'
      'TRE_STATUS=TRE_STATUS'
      'TRE_EMPRESA_DESTINADA=TRE_EMPRESA_DESTINADA'
      'TREI_EMPRESA=TREI_EMPRESA'
      'TREI_TRANSF_ESTOQUE=TREI_TRANSF_ESTOQUE'
      'TREI_SEQUENCIA=TREI_SEQUENCIA'
      'TREI_PRODUTO=TREI_PRODUTO'
      'TREI_QUANTIDADE=TREI_QUANTIDADE'
      'TREI_EMPRESA_DESTINADA=TREI_EMPRESA_DESTINADA'
      'TREI_PRODUTO_DETINADO=TREI_PRODUTO_DETINADO'
      'PRD_DESCRICAO=PRD_DESCRICAO'
      'PRD_DESCRICAO_DEST=PRD_DESCRICAO_DEST'
      'PRD_PRECO_CUSTO=PRD_PRECO_CUSTO'
      'PRD_UN_VENDA=PRD_UN_VENDA'
      'EMP_FANTASIA=EMP_FANTASIA'
      'EMP_FANTASIA_ORIGEM=EMP_FANTASIA_ORIGEM')
    DataSet = fdqryREL_TRANS
    BCDToCurrency = False
    Left = 520
    Top = 273
  end
  object frxREL_TRANS: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 45491.678166273140000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 520
    Top = 328
    Datasets = <
      item
        DataSet = frxdbREL_TRANS
        DataSetName = 'REL_TRANS'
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
        Name = 'vDataPedido'
        Value = Null
      end
      item
        Name = 'vEndereco'
        Value = Null
      end
      item
        Name = 'vBairro'
        Value = Null
      end
      item
        Name = 'vCidade'
        Value = Null
      end
      item
        Name = 'vCEP'
        Value = Null
      end
      item
        Name = 'vTelefone'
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
    object ImpressaoTransferenciaEmpresa: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 148.500000000000000000
      PaperSize = 256
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      object Cabecalho: TfrxPageHeader
        FillType = ftBrush
        Height = 61.087242040000000000
        Top = 18.897650000000000000
        Width = 755.905999999999900000
        object Memo38: TfrxMemoView
          Left = 113.385900000000000000
          Top = 0.760226020000001100
          Width = 529.134200000000000000
          Height = 37.393630000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'TRANSFER'#202'NCIA: [REL_TRANS."TRE_ID"]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo2: TfrxMemoView
          Top = 57.252010000000000000
          Width = 755.905511810000000000
          Height = 3.779530000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Left = 113.385900000000000000
          Top = 37.795300000000000000
          Width = 529.134200000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            
              'Data Emiss'#227'o: [REL_TRANS."TRE_DT_EMISSAO"] - P'#225'gina: [Page] de [' +
              'TotalPages#]')
          ParentFont = False
          VAlign = vaBottom
          Formats = <
            item
            end
            item
            end
            item
            end>
        end
      end
      object Itens: TfrxMasterData
        FillType = ftBrush
        Height = 15.118110240000000000
        Top = 219.212740000000000000
        Width = 755.905999999999900000
        DataSet = frxdbREL_TRANS
        DataSetName = 'REL_TRANS'
        PrintIfDetailEmpty = True
        RowCount = 0
        object Memo48: TfrxMemoView
          Width = 34.015770000000000000
          Height = 15.118110240000000000
          DataField = 'TREI_SEQUENCIA'
          DataSet = frxdbREL_TRANS
          DataSetName = 'REL_TRANS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[REL_TRANS."TREI_SEQUENCIA"]')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          Left = 95.047619050000000000
          Width = 358.395486190000000000
          Height = 15.118110240000000000
          DataField = 'PRD_DESCRICAO_DEST'
          DataSet = frxdbREL_TRANS
          DataSetName = 'REL_TRANS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[REL_TRANS."PRD_DESCRICAO_DEST"]')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          Left = 456.370078740000000000
          Width = 30.236240000000000000
          Height = 15.118110240000000000
          DataField = 'PRD_UN_VENDA'
          DataSet = frxdbREL_TRANS
          DataSetName = 'REL_TRANS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[REL_TRANS."PRD_UN_VENDA"]')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          Left = 489.448818900000000000
          Width = 86.929190000000000000
          Height = 15.118110240000000000
          DataField = 'TREI_QUANTIDADE'
          DataSet = frxdbREL_TRANS
          DataSetName = 'REL_TRANS'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[REL_TRANS."TREI_QUANTIDADE"]')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          Left = 578.761904760000000000
          Width = 86.929190000000000000
          Height = 15.118110240000000000
          DataField = 'PRD_PRECO_CUSTO'
          DataSet = frxdbREL_TRANS
          DataSetName = 'REL_TRANS'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[REL_TRANS."PRD_PRECO_CUSTO"]')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          Left = 668.976810000000000000
          Width = 85.039370080000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_TRANS
          DataSetName = 'REL_TRANS'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[<REL_TRANS."TREI_QUANTIDADE"> * <REL_TRANS."PRD_PRECO_CUSTO">]')
          ParentFont = False
        end
        object Memo90: TfrxMemoView
          Left = 35.842300000000000000
          Width = 56.692950000000000000
          Height = 15.118110240000000000
          DataField = 'TREI_PRODUTO'
          DataSet = frxdbREL_TRANS
          DataSetName = 'REL_TRANS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[REL_TRANS."TREI_PRODUTO"]')
          ParentFont = False
        end
      end
      object Totais: TfrxFooter
        FillType = ftBrush
        Height = 21.964749520000000000
        Top = 257.008040000000000000
        Width = 755.905999999999900000
        object Memo67: TfrxMemoView
          Align = baClient
          Width = 755.905999999999900000
          Height = 21.964749520000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          HAlign = haRight
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          Left = 590.543600000000000000
          Top = 2.000000000000000000
          Width = 77.102347560000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total:')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 668.976810000000000000
          Top = 2.000000000000000000
          Width = 85.795275590000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<REL_TRANS."TREI_QUANTIDADE"> * <REL_TRANS."PRD_PRECO_CUSTO' +
              '">,Itens)]')
          ParentFont = False
        end
      end
      object Header1: TfrxHeader
        FillType = ftBrush
        Height = 56.527201200000000000
        Top = 139.842610000000000000
        Width = 755.905999999999900000
        object Memo40: TfrxMemoView
          Align = baBottom
          Top = 41.409090960000000000
          Width = 755.906000000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo57: TfrxMemoView
          Align = baBottom
          Top = 41.409090960000000000
          Width = 34.015770000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Seq.')
          ParentFont = False
        end
        object Memo58: TfrxMemoView
          Align = baBottom
          Left = 95.047619050000000000
          Top = 41.409090960000000000
          Width = 358.395486190000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Descri'#231#227'o do Produto')
          ParentFont = False
        end
        object Memo59: TfrxMemoView
          Align = baBottom
          Left = 456.370078740000000000
          Top = 41.409090960000000000
          Width = 30.236240000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Unid')
          ParentFont = False
        end
        object Memo60: TfrxMemoView
          Align = baBottom
          Left = 489.448818900000000000
          Top = 41.409090960000000000
          Width = 86.929190000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Quantidade')
          ParentFont = False
        end
        object Memo61: TfrxMemoView
          Align = baBottom
          Left = 578.761904760000000000
          Top = 41.409090960000000000
          Width = 86.929190000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Unit'#225'rio')
          ParentFont = False
        end
        object Memo62: TfrxMemoView
          Align = baBottom
          Left = 668.976810000000000000
          Top = 41.409090960000000000
          Width = 85.039370080000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Item')
          ParentFont = False
        end
        object Memo63: TfrxMemoView
          Left = 1.471242860000000000
          Top = 0.045763810000011060
          Width = 576.745465410000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'EMPRESA ORIGEM: [REL_TRANS."EMP_FANTASIA_ORIGEM"]')
          ParentFont = False
        end
        object Memo80: TfrxMemoView
          Align = baBottom
          Left = 35.842300000000000000
          Top = 41.409090960000000000
          Width = 56.692950000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 582.047620000000000000
          Top = 0.220470000000005900
          Width = 173.858328740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'STATUS: [REL_TRANS."TRE_STATUS"]')
          ParentFont = False
        end
        object TitInsc: TfrxMemoView
          Left = 603.047619050000000000
          Top = 45.188620959999980000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 1.471242860000000000
          Top = 18.897650000000000000
          Width = 576.745465410000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'EMPRESA DESTINO: [REL_TRANS."EMP_FANTASIA"]')
          ParentFont = False
        end
      end
    end
  end
end
