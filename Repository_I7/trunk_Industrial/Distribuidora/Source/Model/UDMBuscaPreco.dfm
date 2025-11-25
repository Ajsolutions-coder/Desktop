object DMBuscaPreco: TDMBuscaPreco
  OldCreateOrder = False
  Height = 465
  Width = 753
  object fdtrnsBuscaPreco: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 88
    Top = 48
  end
  object fdqryLISTA_BUSCA_PRECO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBuscaPreco
    SQL.Strings = (
      'select '
      '    tb_prod_carga_busca_preco.cbp_empresa,'
      '    tb_prod_carga_busca_preco.cbp_id,'
      '    tb_prod_carga_busca_preco.cbp_usuario,'
      '    tb_prod_carga_busca_preco.cbp_dt_lancamento,'
      '    tb_prod_carga_busca_preco.cbp_dt_emissao,'
      '    tb_prod_carga_busca_preco.cbp_caminho_arquivo,'
      '    tb_usuario.usu_nome'
      'from tb_prod_carga_busca_preco'
      
        '   left outer join tb_usuario on (tb_prod_carga_busca_preco.cbp_' +
        'usuario = tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_prod_carga_busca_preco.cbp_empresa = :cbp_empresa)'
      '   )'
      'order by tb_prod_carga_busca_preco.cbp_id desc')
    Left = 104
    Top = 128
    ParamData = <
      item
        Name = 'CBP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_BUSCA_PRECOCBP_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'CBP_EMPRESA'
      Origin = 'CBP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BUSCA_PRECOCBP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CBP_ID'
      Origin = 'CBP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BUSCA_PRECOCBP_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'CBP_USUARIO'
      Origin = 'CBP_USUARIO'
    end
    object fdqryLISTA_BUSCA_PRECOCBP_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e Hora Carga'
      FieldName = 'CBP_DT_LANCAMENTO'
      Origin = 'CBP_DT_LANCAMENTO'
    end
    object fdqryLISTA_BUSCA_PRECOCBP_DT_EMISSAO: TDateField
      DisplayLabel = 'Data Carga'
      FieldName = 'CBP_DT_EMISSAO'
      Origin = 'CBP_DT_EMISSAO'
    end
    object fdqryLISTA_BUSCA_PRECOCBP_CAMINHO_ARQUIVO: TStringField
      DisplayLabel = 'Caminho do Arquivo'
      FieldName = 'CBP_CAMINHO_ARQUIVO'
      Origin = 'CBP_CAMINHO_ARQUIVO'
      Size = 500
    end
    object fdqryLISTA_BUSCA_PRECOUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object fdqryTB_BUSCA_PRECO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBuscaPreco
    SQL.Strings = (
      'select '
      '    tb_prod_carga_busca_preco.cbp_empresa,'
      '    tb_prod_carga_busca_preco.cbp_id,'
      '    tb_prod_carga_busca_preco.cbp_usuario,'
      '    tb_prod_carga_busca_preco.cbp_dt_lancamento,'
      '    tb_prod_carga_busca_preco.cbp_dt_emissao,'
      '    tb_prod_carga_busca_preco.cbp_caminho_arquivo,'
      '    tb_usuario.usu_nome'
      'from tb_prod_carga_busca_preco'
      
        '   left outer join tb_usuario on (tb_prod_carga_busca_preco.cbp_' +
        'usuario = tb_usuario.usu_id)'
      'where '
      '   ('
      '     (tb_prod_carga_busca_preco.cbp_empresa = :cbp_empresa)   '
      '    and'
      '     (tb_prod_carga_busca_preco.cbp_id = :cbp_id)'
      '   )')
    Left = 288
    Top = 128
    ParamData = <
      item
        Name = 'CBP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CBP_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_BUSCA_PRECOCBP_EMPRESA: TIntegerField
      FieldName = 'CBP_EMPRESA'
      Origin = 'CBP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BUSCA_PRECOCBP_ID: TIntegerField
      FieldName = 'CBP_ID'
      Origin = 'CBP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BUSCA_PRECOCBP_USUARIO: TIntegerField
      FieldName = 'CBP_USUARIO'
      Origin = 'CBP_USUARIO'
    end
    object fdqryTB_BUSCA_PRECOCBP_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'CBP_DT_LANCAMENTO'
      Origin = 'CBP_DT_LANCAMENTO'
    end
    object fdqryTB_BUSCA_PRECOCBP_DT_EMISSAO: TDateField
      FieldName = 'CBP_DT_EMISSAO'
      Origin = 'CBP_DT_EMISSAO'
    end
    object fdqryTB_BUSCA_PRECOCBP_CAMINHO_ARQUIVO: TStringField
      FieldName = 'CBP_CAMINHO_ARQUIVO'
      Origin = 'CBP_CAMINHO_ARQUIVO'
      Size = 500
    end
    object fdqryTB_BUSCA_PRECOUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dsLISTA_BUSCA_PRECO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_BUSCA_PRECO
    Left = 112
    Top = 192
  end
  object dsTB_BUSCA_PRECO: TDataSource
    DataSet = fdqryTB_BUSCA_PRECO
    Left = 288
    Top = 192
  end
  object fdqryLISTA_PRODUTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBuscaPreco
    SQL.Strings = (
      'select'
      '    tb_produto.prd_empresa,'
      '    tb_produto.prd_id,'
      '    tb_produto.prd_status,'
      '    tb_produto.prd_descricao,'
      '    (tb_prod_codigo_barras.prdc_cod_barras) as prd_cod_barras,'
      '    tb_produto.prd_grupo,'
      '    tb_produto.prd_subgrupo,'
      '    tb_produto.prd_marca,'
      '    tb_produto.prd_un_compra,'
      '    tb_produto.prd_preco_custo,'
      '    tb_produto.prd_un_venda,'
      '    tb_produto.prd_lucro,'
      
        '    (case when tb_produto.prd_status = '#39'P'#39' then Cast(tb_produto.' +
        'prd_valor_prom as Numeric(15,4))'
      
        '          else Cast(tb_produto.prd_preco_venda as Numeric(15,4))' +
        '                                                                ' +
        '                                                         '
      '    end) as prd_preco_venda,'
      '    tb_produto.prd_foto,'
      '    tb_produto.prd_ncm,'
      '    tb_produto.prd_ligacao,'
      '    tb_produto.prd_peso_liquido,'
      '    tb_produto.prd_peso_bruto,'
      '    tb_produto.prd_controla_estoque,'
      '    tb_produto.prd_estoque_minimo,'
      '    tb_produto.prd_tipo_produto,'
      '    tb_produto.prd_dt_ini_prom,'
      '    tb_produto.prd_dt_fim_prom,'
      '    tb_produto.prd_valor_prom'
      'from tb_prod_codigo_barras'
      
        '  left outer join tb_produto on (tb_prod_codigo_barras.prdc_empr' +
        'esa = tb_produto.prd_empresa) and (tb_prod_codigo_barras.prdc_pr' +
        'oduto = tb_produto.prd_id)'
      'where'
      '   ('
      '      (tb_prod_codigo_barras.prdc_empresa = :prd_empresa)'
      '    and'
      '      (char_length(tb_prod_codigo_barras.prdc_cod_barras) < 14)'
      '    and'
      '      (tb_produto.prd_status <> '#39'I'#39')'
      '   )'
      'order by tb_produto.prd_descricao ')
    Left = 464
    Top = 128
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
      AutoGenerateValue = arDefault
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PRODUTOPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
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
      Size = 3
    end
    object fdqryLISTA_PRODUTOPRD_PRECO_CUSTO: TBCDField
      FieldName = 'PRD_PRECO_CUSTO'
      Origin = 'PRD_PRECO_CUSTO'
      Precision = 18
    end
    object fdqryLISTA_PRODUTOPRD_UN_VENDA: TStringField
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 3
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
  end
end
