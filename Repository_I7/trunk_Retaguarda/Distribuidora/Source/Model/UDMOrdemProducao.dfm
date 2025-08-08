object DMOrdemProducao: TDMOrdemProducao
  Height = 502
  Width = 1086
  object fdtrnsOrdemProducao: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 95
    Top = 24
  end
  object dsLISTA_ORDEM_PRODUCAO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_ORDEM_PRODUCAO
    Left = 95
    Top = 119
  end
  object fdqryLISTA_ORDEM_PRODUCAO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrdemProducao
    SQL.Strings = (
      'select '
      '    tb_ordem_producao_item.opi_empresa,'
      '    tb_ordem_producao_item.opi_ordem_producao,'
      '    tb_ordem_producao_item.opi_sequencia,'
      '    tb_ordem_producao_item.opi_quantidade,'
      '    tb_ordem_producao_item.opi_dt_emissao,'
      '    tb_ordem_producao_item.opi_colaborador,'
      '    tb_ordem_producao_item.opi_valor_unitario,'
      '    tb_ordem_producao_item.opi_valor_total,'
      '    tb_ordem_producao_item.opi_produto,'
      '    tb_produto.prd_descricao,'
      '    tb_ordem_producao_item.opi_unidade,'
      '    tb_ordem_producao_item.opi_tipo_produto,'
      '    tb_colaborador.col_nome'
      'from tb_ordem_producao_item'
      
        '   left outer join tb_produto on (tb_ordem_producao_item.opi_emp' +
        'resa = tb_produto.prd_empresa) and (tb_ordem_producao_item.opi_p' +
        'roduto = tb_produto.prd_id)'
      
        '   left outer join tb_colaborador on (tb_ordem_producao_item.opi' +
        '_empresa = tb_colaborador.col_empresa) and (tb_ordem_producao_it' +
        'em.opi_colaborador = tb_colaborador.col_id)'
      'where'
      '   ( '
      '      (tb_ordem_producao_item.opi_empresa = :opi_empresa)'
      '   and '
      
        '      (tb_ordem_producao_item.opi_ordem_producao = :opi_ordem_pr' +
        'oducao)'
      '   )')
    Left = 95
    Top = 166
    ParamData = <
      item
        Name = 'OPI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OPI_ORDEM_PRODUCAO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_EMPRESA: TIntegerField
      FieldName = 'OPI_EMPRESA'
      Origin = 'OPI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_ORDEM_PRODUCAO: TIntegerField
      DisplayLabel = 'Ordem Produ'#231#227'o'
      FieldName = 'OPI_ORDEM_PRODUCAO'
      Origin = 'OPI_ORDEM_PRODUCAO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'OPI_SEQUENCIA'
      Origin = 'OPI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'OPI_QUANTIDADE'
      Origin = 'OPI_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'OPI_DT_EMISSAO'
      Origin = 'OPI_DT_EMISSAO'
    end
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_COLABORADOR: TIntegerField
      DisplayLabel = 'Colaborador'
      FieldName = 'OPI_COLABORADOR'
      Origin = 'OPI_COLABORADOR'
    end
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_VALOR_UNITARIO: TBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'OPI_VALOR_UNITARIO'
      Origin = 'OPI_VALOR_UNITARIO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'OPI_VALOR_TOTAL'
      Origin = 'OPI_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'OPI_PRODUTO'
      Origin = 'OPI_PRODUTO'
    end
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_UNIDADE: TStringField
      DisplayLabel = 'UN'
      FieldName = 'OPI_UNIDADE'
      Origin = 'OPI_UNIDADE'
      Size = 3
    end
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'OPI_TIPO_PRODUTO'
      Origin = 'OPI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMCOL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Colaborador'
      FieldName = 'COL_NOME'
      Origin = 'COL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsLISTA_ORDEM_PRODUCAO_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_ORDEM_PRODUCAO_ITEM
    Left = 95
    Top = 212
  end
  object fdqryTB_ORDEM_PRODUCAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrdemProducao
    SQL.Strings = (
      'select '
      '    tb_ordem_producao.op_empresa,'
      '    tb_ordem_producao.op_id,'
      '    tb_ordem_producao.op_nr_controle,'
      '    tb_ordem_producao.op_produto,'
      '    tb_ordem_producao.op_descricao,'
      '    tb_ordem_producao.op_dt_emissao,'
      '    tb_ordem_producao.op_quantidade,'
      '    tb_ordem_producao.op_status,'
      '    tb_ordem_producao.op_origem,'
      '    tb_ordem_producao.op_id_origem,'
      '    tb_ordem_producao.op_usuario,'
      '    tb_ordem_producao.op_colaborador,'
      '    tb_ordem_producao.op_dt_lancamento,'
      '    tb_ordem_producao.op_dt_producao,'
      '    tb_ordem_producao.op_tipo_produto,'
      '    tb_ordem_producao.op_unidade,'
      '    tb_ordem_producao.op_seq_origem,'
      '    tb_ordem_producao.op_observacao'
      'from tb_ordem_producao'
      'where '
      '   ('
      '      (tb_ordem_producao.op_empresa = :op_empresa)'
      '      and'
      '      (tb_ordem_producao.op_id = :op_id)'
      '   )')
    Left = 284
    Top = 72
    ParamData = <
      item
        Name = 'OP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OP_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_ORDEM_PRODUCAOOP_EMPRESA: TIntegerField
      FieldName = 'OP_EMPRESA'
      Origin = 'OP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ORDEM_PRODUCAOOP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'OP_ID'
      Origin = 'OP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ORDEM_PRODUCAOOP_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'OP_PRODUTO'
      Origin = 'OP_PRODUTO'
    end
    object fdqryTB_ORDEM_PRODUCAOOP_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'OP_DT_EMISSAO'
      Origin = 'OP_DT_EMISSAO'
    end
    object fdqryTB_ORDEM_PRODUCAOOP_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'OP_QUANTIDADE'
      Origin = 'OP_QUANTIDADE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORDEM_PRODUCAOOP_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'OP_STATUS'
      Origin = 'OP_STATUS'
      Size = 1
    end
    object fdqryTB_ORDEM_PRODUCAOOP_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'OP_ORIGEM'
      Origin = 'OP_ORIGEM'
      Size = 10
    end
    object fdqryTB_ORDEM_PRODUCAOOP_ID_ORIGEM: TIntegerField
      DisplayLabel = 'C'#243'digo Origem'
      FieldName = 'OP_ID_ORIGEM'
      Origin = 'OP_ID_ORIGEM'
    end
    object fdqryTB_ORDEM_PRODUCAOOP_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'OP_USUARIO'
      Origin = 'OP_USUARIO'
    end
    object fdqryTB_ORDEM_PRODUCAOOP_COLABORADOR: TIntegerField
      DisplayLabel = 'Respons'#225'vel'
      FieldName = 'OP_COLABORADOR'
      Origin = 'OP_COLABORADOR'
    end
    object fdqryTB_ORDEM_PRODUCAOOP_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora Lan'#231'amento'
      FieldName = 'OP_DT_LANCAMENTO'
      Origin = 'OP_DT_LANCAMENTO'
    end
    object fdqryTB_ORDEM_PRODUCAOOP_DT_PRODUCAO: TDateField
      DisplayLabel = 'Dt. Produ'#231#227'o'
      FieldName = 'OP_DT_PRODUCAO'
      Origin = 'OP_DT_PRODUCAO'
    end
    object fdqryTB_ORDEM_PRODUCAOOP_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'OP_TIPO_PRODUTO'
      Origin = 'OP_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryTB_ORDEM_PRODUCAOOP_UNIDADE: TStringField
      DisplayLabel = 'UN'
      FieldName = 'OP_UNIDADE'
      Origin = 'OP_UNIDADE'
      Size = 3
    end
    object fdqryTB_ORDEM_PRODUCAOOP_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'OP_OBSERVACAO'
      Origin = 'OP_OBSERVACAO'
      Size = 2000
    end
    object fdqryTB_ORDEM_PRODUCAOOP_NR_CONTROLE: TStringField
      Alignment = taCenter
      DisplayLabel = 'Nr. Controle'
      FieldName = 'OP_NR_CONTROLE'
      Origin = 'OP_NR_CONTROLE'
    end
    object fdqryTB_ORDEM_PRODUCAOOP_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'OP_DESCRICAO'
      Origin = 'OP_DESCRICAO'
      Size = 100
    end
    object fdqryTB_ORDEM_PRODUCAOOP_SEQ_ORIGEM: TIntegerField
      FieldName = 'OP_SEQ_ORIGEM'
      Origin = 'OP_SEQ_ORIGEM'
    end
  end
  object dsTB_ORDEM_PRODUCAO: TDataSource
    DataSet = fdqryTB_ORDEM_PRODUCAO
    Left = 284
    Top = 119
  end
  object fdqryLISTA_ORDEM_PRODUCAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrdemProducao
    SQL.Strings = (
      'select '
      '    tb_ordem_producao.op_empresa,'
      '    tb_ordem_producao.op_id,'
      '    tb_ordem_producao.op_nr_controle,'
      '    tb_ordem_producao.op_produto,'
      
        '    coalesce(tb_ordem_producao.op_descricao, tb_produto.prd_desc' +
        'ricao) as op_descricao,'
      '    tb_ordem_producao.op_dt_emissao,'
      '    tb_ordem_producao.op_quantidade,'
      '    tb_ordem_producao.op_status,'
      '    tb_ordem_producao.op_origem,'
      '    tb_ordem_producao.op_id_origem,'
      '    tb_ordem_producao.op_usuario,'
      '    tb_ordem_producao.op_colaborador,'
      '    tb_ordem_producao.op_dt_lancamento,'
      '    tb_ordem_producao.op_dt_producao,'
      '    tb_colaborador.col_nome,'
      '    tb_produto.prd_descricao,'
      '    tb_usuario.usu_nome'
      'from tb_ordem_producao'
      
        '   left outer join tb_produto on (tb_ordem_producao.op_empresa =' +
        ' tb_produto.prd_empresa) and (tb_ordem_producao.op_produto = tb_' +
        'produto.prd_id)'
      
        '   left outer join tb_colaborador on (tb_ordem_producao.op_empre' +
        'sa = tb_colaborador.col_empresa) and (tb_ordem_producao.op_colab' +
        'orador = tb_colaborador.col_id)'
      
        '   left outer join tb_usuario on (tb_ordem_producao.op_usuario =' +
        ' tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_ordem_producao.op_empresa = :op_empresa)'
      '    and '
      '      (tb_ordem_producao.op_status in ('#39'A'#39', '#39'E'#39'))'
      '   )'
      'order by tb_ordem_producao.op_id desc')
    Left = 95
    Top = 72
    ParamData = <
      item
        Name = 'OP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_ORDEM_PRODUCAOOP_EMPRESA: TIntegerField
      FieldName = 'OP_EMPRESA'
      Origin = 'OP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'OP_ID'
      Origin = 'OP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'OP_PRODUTO'
      Origin = 'OP_PRODUTO'
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'OP_DT_EMISSAO'
      Origin = 'OP_DT_EMISSAO'
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'OP_QUANTIDADE'
      Origin = 'OP_QUANTIDADE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'OP_STATUS'
      Origin = 'OP_STATUS'
      Size = 1
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'OP_ORIGEM'
      Origin = 'OP_ORIGEM'
      Size = 10
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_ID_ORIGEM: TIntegerField
      DisplayLabel = 'C'#243'digo Origem'
      FieldName = 'OP_ID_ORIGEM'
      Origin = 'OP_ID_ORIGEM'
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_COLABORADOR: TIntegerField
      DisplayLabel = 'Respons'#225'vel'
      FieldName = 'OP_COLABORADOR'
      Origin = 'OP_COLABORADOR'
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora Lan'#231'amento'
      FieldName = 'OP_DT_LANCAMENTO'
      Origin = 'OP_DT_LANCAMENTO'
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_DT_PRODUCAO: TDateField
      DisplayLabel = 'Dt. Produ'#231#227'o'
      FieldName = 'OP_DT_PRODUCAO'
      Origin = 'OP_DT_PRODUCAO'
    end
    object fdqryLISTA_ORDEM_PRODUCAOCOL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Respons'#225'vel'
      FieldName = 'COL_NOME'
      Origin = 'COL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ORDEM_PRODUCAOPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'OP_USUARIO'
      Origin = 'OP_USUARIO'
    end
    object fdqryLISTA_ORDEM_PRODUCAOUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_NR_CONTROLE: TStringField
      Alignment = taCenter
      DisplayLabel = 'Nr. Controle'
      FieldName = 'OP_NR_CONTROLE'
      Origin = 'OP_NR_CONTROLE'
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'OP_DESCRICAO'
      Origin = 'OP_DESCRICAO'
      Size = 100
    end
  end
  object fdqryTB_ORDEM_PRODUCAO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrdemProducao
    SQL.Strings = (
      'select '
      '    tb_ordem_producao_item.opi_empresa,'
      '    tb_ordem_producao_item.opi_ordem_producao,'
      '    tb_ordem_producao_item.opi_sequencia,'
      '    tb_ordem_producao_item.opi_quantidade,'
      '    tb_ordem_producao_item.opi_dt_emissao,'
      '    tb_ordem_producao_item.opi_colaborador,'
      '    tb_ordem_producao_item.opi_valor_unitario,'
      '    tb_ordem_producao_item.opi_valor_total,'
      '    tb_ordem_producao_item.opi_produto,    '
      '    tb_ordem_producao_item.opi_unidade,'
      '    tb_ordem_producao_item.opi_tipo_produto'
      'from tb_ordem_producao_item'
      'where '
      '   ('
      '      (tb_ordem_producao_item.opi_empresa = :opi_empresa)'
      '   and '
      
        '      (tb_ordem_producao_item.opi_ordem_producao = :opi_ordem_pr' +
        'oducao)'
      '   and '
      '      (tb_ordem_producao_item.opi_sequencia = :opi_sequencia)'
      '   )')
    Left = 284
    Top = 166
    ParamData = <
      item
        Name = 'OPI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OPI_ORDEM_PRODUCAO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'OPI_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_ORDEM_PRODUCAO_ITEMOPI_EMPRESA: TIntegerField
      FieldName = 'OPI_EMPRESA'
      Origin = 'OPI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ORDEM_PRODUCAO_ITEMOPI_ORDEM_PRODUCAO: TIntegerField
      DisplayLabel = 'Ordem Produ'#231#227'o'
      FieldName = 'OPI_ORDEM_PRODUCAO'
      Origin = 'OPI_ORDEM_PRODUCAO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ORDEM_PRODUCAO_ITEMOPI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'OPI_SEQUENCIA'
      Origin = 'OPI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ORDEM_PRODUCAO_ITEMOPI_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'OPI_QUANTIDADE'
      Origin = 'OPI_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_ORDEM_PRODUCAO_ITEMOPI_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'OPI_DT_EMISSAO'
      Origin = 'OPI_DT_EMISSAO'
    end
    object fdqryTB_ORDEM_PRODUCAO_ITEMOPI_COLABORADOR: TIntegerField
      DisplayLabel = 'Colaborador'
      FieldName = 'OPI_COLABORADOR'
      Origin = 'OPI_COLABORADOR'
    end
    object fdqryTB_ORDEM_PRODUCAO_ITEMOPI_VALOR_UNITARIO: TBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'OPI_VALOR_UNITARIO'
      Origin = 'OPI_VALOR_UNITARIO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_ORDEM_PRODUCAO_ITEMOPI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'OPI_VALOR_TOTAL'
      Origin = 'OPI_VALOR_TOTAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_ORDEM_PRODUCAO_ITEMOPI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'OPI_PRODUTO'
      Origin = 'OPI_PRODUTO'
    end
    object fdqryTB_ORDEM_PRODUCAO_ITEMOPI_UNIDADE: TStringField
      DisplayLabel = 'UN'
      FieldName = 'OPI_UNIDADE'
      Origin = 'OPI_UNIDADE'
      Size = 3
    end
    object fdqryTB_ORDEM_PRODUCAO_ITEMOPI_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'OPI_TIPO_PRODUTO'
      Origin = 'OPI_TIPO_PRODUTO'
      Size = 1
    end
  end
  object dsTB_ORDEM_PRODUCAO_ITEM: TDataSource
    DataSet = fdqryTB_ORDEM_PRODUCAO_ITEM
    Left = 284
    Top = 212
  end
  object fdqryIMPRIMIR_ORDEM_PRODUCAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrdemProducao
    SQL.Strings = (
      'select '
      '    tb_ordem_producao.op_empresa,'
      '    tb_ordem_producao.op_id,'
      '    tb_ordem_producao.op_produto,'
      '    tb_ordem_producao.op_dt_emissao,'
      '    tb_ordem_producao.op_quantidade,'
      '    tb_ordem_producao.op_status,'
      '    tb_ordem_producao.op_origem,'
      '    tb_ordem_producao.op_id_origem,'
      '    tb_ordem_producao.op_usuario,'
      '    tb_ordem_producao.op_colaborador,'
      '    tb_ordem_producao.op_dt_lancamento,'
      '    tb_ordem_producao.op_dt_producao,'
      '    tb_ordem_producao.op_unidade,'
      
        '    case tb_ordem_producao.op_tipo_produto when '#39'P'#39' then '#39'PROD.A' +
        'CABADO'#39
      
        '                                           when '#39'S'#39' then '#39'SERVIC' +
        'O'#39
      
        '                                           when '#39'M'#39' then '#39'MAT.PR' +
        'IMA'#39
      '    end as tipo_produto,'
      '    tb_ordem_producao.op_observacao,'
      '    tb_colaborador.col_nome,'
      
        '    coalesce(tb_ordem_producao.op_descricao, tb_produto.prd_desc' +
        'ricao) as prd_descricao,'
      '    tb_usuario.usu_nome'
      'from tb_ordem_producao'
      
        '   left outer join tb_produto on (tb_ordem_producao.op_empresa =' +
        ' tb_produto.prd_empresa) and (tb_ordem_producao.op_produto = tb_' +
        'produto.prd_id)'
      
        '   left outer join tb_colaborador on (tb_ordem_producao.op_empre' +
        'sa = tb_colaborador.col_empresa) and (tb_ordem_producao.op_colab' +
        'orador = tb_colaborador.col_id)'
      
        '   left outer join tb_usuario on (tb_ordem_producao.op_usuario =' +
        ' tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_ordem_producao.op_empresa = :op_empresa)'
      '    and'
      '      (tb_ordem_producao.op_origem = :op_origem)'
      '    and'
      '      (tb_ordem_producao.op_id_origem = :op_id_origem)'
      '   )')
    Left = 480
    Top = 72
    ParamData = <
      item
        Name = 'OP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OP_ORIGEM'
        DataType = ftString
        ParamType = ptInput
        Size = 10
      end
      item
        Name = 'OP_ID_ORIGEM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMPRIMIR_ORDEM_PRODUCAOOP_EMPRESA: TIntegerField
      FieldName = 'OP_EMPRESA'
      Origin = 'OP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAOOP_ID: TIntegerField
      FieldName = 'OP_ID'
      Origin = 'OP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAOOP_PRODUTO: TIntegerField
      FieldName = 'OP_PRODUTO'
      Origin = 'OP_PRODUTO'
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAOOP_DT_EMISSAO: TDateField
      FieldName = 'OP_DT_EMISSAO'
      Origin = 'OP_DT_EMISSAO'
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAOOP_QUANTIDADE: TBCDField
      FieldName = 'OP_QUANTIDADE'
      Origin = 'OP_QUANTIDADE'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAOOP_STATUS: TStringField
      FieldName = 'OP_STATUS'
      Origin = 'OP_STATUS'
      Size = 1
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAOOP_ORIGEM: TStringField
      FieldName = 'OP_ORIGEM'
      Origin = 'OP_ORIGEM'
      Size = 10
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAOOP_ID_ORIGEM: TIntegerField
      FieldName = 'OP_ID_ORIGEM'
      Origin = 'OP_ID_ORIGEM'
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAOOP_USUARIO: TIntegerField
      FieldName = 'OP_USUARIO'
      Origin = 'OP_USUARIO'
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAOOP_COLABORADOR: TIntegerField
      FieldName = 'OP_COLABORADOR'
      Origin = 'OP_COLABORADOR'
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAOOP_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'OP_DT_LANCAMENTO'
      Origin = 'OP_DT_LANCAMENTO'
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAOOP_DT_PRODUCAO: TDateField
      FieldName = 'OP_DT_PRODUCAO'
      Origin = 'OP_DT_PRODUCAO'
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAOCOL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'COL_NOME'
      Origin = 'COL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAOUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAOOP_UNIDADE: TStringField
      DisplayLabel = 'Unidade'
      FieldName = 'OP_UNIDADE'
      Origin = 'OP_UNIDADE'
      Size = 3
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAOOP_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'OP_OBSERVACAO'
      Origin = 'OP_OBSERVACAO'
      Size = 2000
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAOTIPO_PRODUTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TIPO_PRODUTO'
      Origin = 'TIPO_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 12
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAOPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrdemProducao
    SQL.Strings = (
      'select '
      '    tb_ordem_producao_item.opi_empresa,'
      '    tb_ordem_producao_item.opi_ordem_producao,'
      '    tb_ordem_producao_item.opi_sequencia,'
      '    tb_ordem_producao_item.opi_quantidade,'
      '    tb_ordem_producao_item.opi_dt_emissao,'
      '    tb_ordem_producao_item.opi_colaborador,'
      '    tb_ordem_producao_item.opi_valor_unitario,'
      '    tb_ordem_producao_item.opi_valor_total,'
      '    tb_ordem_producao_item.opi_produto,'
      '    tb_produto.prd_descricao,'
      '    tb_ordem_producao_item.opi_unidade,'
      '    tb_ordem_producao_item.opi_tipo_produto,'
      '    tb_colaborador.col_nome'
      'from tb_ordem_producao_item'
      
        '   left outer join tb_produto on (tb_ordem_producao_item.opi_emp' +
        'resa = tb_produto.prd_empresa) and (tb_ordem_producao_item.opi_p' +
        'roduto = tb_produto.prd_id)'
      
        '   left outer join tb_colaborador on (tb_ordem_producao_item.opi' +
        '_empresa = tb_colaborador.col_empresa) and (tb_ordem_producao_it' +
        'em.opi_colaborador = tb_colaborador.col_id)'
      'where'
      '   ( '
      '      (tb_ordem_producao_item.opi_empresa = :opi_empresa)'
      '   and '
      
        '      (tb_ordem_producao_item.opi_ordem_producao = :opi_ordem_pr' +
        'oducao)'
      '   )')
    Left = 480
    Top = 119
    ParamData = <
      item
        Name = 'OPI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OPI_ORDEM_PRODUCAO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_EMPRESA: TIntegerField
      FieldName = 'OPI_EMPRESA'
      Origin = 'OPI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_ORDEM_PRODUCAO: TIntegerField
      FieldName = 'OPI_ORDEM_PRODUCAO'
      Origin = 'OPI_ORDEM_PRODUCAO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_SEQUENCIA: TIntegerField
      FieldName = 'OPI_SEQUENCIA'
      Origin = 'OPI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_QUANTIDADE: TBCDField
      FieldName = 'OPI_QUANTIDADE'
      Origin = 'OPI_QUANTIDADE'
      Precision = 18
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_DT_EMISSAO: TDateField
      FieldName = 'OPI_DT_EMISSAO'
      Origin = 'OPI_DT_EMISSAO'
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_COLABORADOR: TIntegerField
      FieldName = 'OPI_COLABORADOR'
      Origin = 'OPI_COLABORADOR'
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_VALOR_UNITARIO: TBCDField
      FieldName = 'OPI_VALOR_UNITARIO'
      Origin = 'OPI_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_VALOR_TOTAL: TBCDField
      FieldName = 'OPI_VALOR_TOTAL'
      Origin = 'OPI_VALOR_TOTAL'
      Precision = 18
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_PRODUTO: TIntegerField
      FieldName = 'OPI_PRODUTO'
      Origin = 'OPI_PRODUTO'
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_UNIDADE: TStringField
      FieldName = 'OPI_UNIDADE'
      Origin = 'OPI_UNIDADE'
      Size = 3
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_TIPO_PRODUTO: TStringField
      FieldName = 'OPI_TIPO_PRODUTO'
      Origin = 'OPI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMCOL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'COL_NOME'
      Origin = 'COL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object fdqryRel_Prod_Ordem_Producao: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrdemProducao
    SQL.Strings = (
      'select'
      '    tb_produto.prd_descricao,'
      '    tb_ordem_producao_item.opi_valor_unitario,'
      '    tb_produto.prd_preco_custo,'
      '    tb_ordem_producao_item.opi_produto,'
      
        '    Sum(tb_ordem_producao_item.opi_quantidade) as opi_quantidade' +
        ','
      
        '    Cast(Sum(tb_ordem_producao_item.opi_quantidade * tb_ordem_pr' +
        'oducao_item.opi_valor_unitario) as numeric(15,2)) as opi_total_C' +
        'usto,'
      
        '    Cast(Sum(tb_ordem_producao_item.opi_quantidade * tb_produto.' +
        'prd_preco_custo) as numeric(15,2)) as opi_prod_Custo'
      'from tb_ordem_producao_item'
      
        '   left outer join tb_ordem_producao on (tb_ordem_producao_item.' +
        'opi_empresa = tb_ordem_producao.op_empresa) and (tb_ordem_produc' +
        'ao_item.opi_ordem_producao = tb_ordem_producao.op_id)'
      
        '   left outer join tb_produto on (tb_ordem_producao_item.opi_emp' +
        'resa = tb_produto.prd_empresa) and (tb_ordem_producao_item.opi_p' +
        'roduto = tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_ordem_producao_item.opi_empresa = :opi_empresa)'
      '    and'
      '      (tb_ordem_producao.op_status = '#39'P'#39')'
      '    and'
      
        '      (tb_ordem_producao.op_dt_producao between :DataInicial and' +
        ' :DataFinal)'
      '   )'
      'group by tb_produto.prd_descricao,'
      '         tb_ordem_producao_item.opi_valor_unitario,'
      '         tb_produto.prd_preco_custo,'
      '         tb_ordem_producao_item.opi_produto'
      '')
    Left = 691
    Top = 166
    ParamData = <
      item
        Name = 'OPI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DATAINICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATAFINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryRel_Prod_Ordem_ProducaoOPI_PRODUTO: TIntegerField
      FieldName = 'OPI_PRODUTO'
      Origin = 'OPI_PRODUTO'
    end
    object fdqryRel_Prod_Ordem_ProducaoPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryRel_Prod_Ordem_ProducaoOPI_VALOR_UNITARIO: TBCDField
      FieldName = 'OPI_VALOR_UNITARIO'
      Origin = 'OPI_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryRel_Prod_Ordem_ProducaoOPI_QUANTIDADE: TBCDField
      FieldName = 'OPI_QUANTIDADE'
      Origin = 'OPI_QUANTIDADE'
      Precision = 18
    end
    object fdqryRel_Prod_Ordem_ProducaoOPI_TOTAL_CUSTO: TBCDField
      FieldName = 'OPI_TOTAL_CUSTO'
      Origin = 'OPI_TOTAL_CUSTO'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Prod_Ordem_ProducaoPRD_PRECO_CUSTO: TBCDField
      FieldName = 'PRD_PRECO_CUSTO'
      Origin = 'PRD_PRECO_CUSTO'
      Precision = 18
    end
    object fdqryRel_Prod_Ordem_ProducaoOPI_PROD_CUSTO: TBCDField
      FieldName = 'OPI_PROD_CUSTO'
      Origin = 'OPI_PROD_CUSTO'
      Precision = 18
      Size = 2
    end
  end
  object fdqryRel_Prod_Ordem_Prod_Sintetico: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrdemProducao
    SQL.Strings = (
      'select'
      '    tb_ordem_producao.op_produto,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_preco_custo,'
      '    Sum(tb_ordem_producao.op_quantidade) as op_quantidade,'
      
        '    Cast(Sum(tb_ordem_producao.op_quantidade * tb_produto.prd_pr' +
        'eco_custo) as numeric(15,2)) as opi_total_Custo'
      'from tb_ordem_producao'
      
        '   left outer join tb_produto on (tb_ordem_producao.op_empresa =' +
        ' tb_produto.prd_empresa) and (tb_ordem_producao.op_produto = tb_' +
        'produto.prd_id)'
      'where '
      '   ('
      '      (tb_ordem_producao.op_empresa = :op_empresa)'
      '    and'
      '      (tb_ordem_producao.op_status = '#39'P'#39')'
      '    and'
      
        '      (tb_ordem_producao.op_dt_producao between :DataInicial and' +
        ' :DataFinal)'
      '   )'
      'group by tb_produto.prd_descricao,'
      '         tb_produto.prd_preco_custo,'
      '         tb_ordem_producao.op_produto'
      '')
    Left = 691
    Top = 72
    ParamData = <
      item
        Name = 'OP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DATAINICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATAFINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryRel_Prod_Ordem_Prod_SinteticoOP_PRODUTO: TIntegerField
      FieldName = 'OP_PRODUTO'
      Origin = 'OP_PRODUTO'
    end
    object fdqryRel_Prod_Ordem_Prod_SinteticoPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRel_Prod_Ordem_Prod_SinteticoPRD_PRECO_CUSTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PRECO_CUSTO'
      Origin = 'PRD_PRECO_CUSTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryRel_Prod_Ordem_Prod_SinteticoOP_QUANTIDADE: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'OP_QUANTIDADE'
      Origin = 'OP_QUANTIDADE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRel_Prod_Ordem_Prod_SinteticoOPI_TOTAL_CUSTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'OPI_TOTAL_CUSTO'
      Origin = 'OPI_TOTAL_CUSTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryRel_Prod_Ordem_Prod_Analitico: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrdemProducao
    SQL.Strings = (
      'select'
      '    tb_ordem_producao.op_produto,'
      '    (tb_prod_ordem.prd_descricao) as prd_descricao_ordem,'
      '    tb_ordem_producao.op_quantidade,'
      '    tb_ordem_producao_item.opi_produto,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_preco_custo,'
      '    tb_ordem_producao_item.opi_valor_unitario,'
      
        '    Sum(tb_ordem_producao_item.opi_quantidade) as opi_quantidade' +
        ','
      
        '    Cast(Sum(tb_ordem_producao_item.opi_quantidade * tb_ordem_pr' +
        'oducao_item.opi_valor_unitario) as numeric(15,2)) as opi_total_C' +
        'usto,'
      
        '    Cast(Sum(tb_ordem_producao_item.opi_quantidade * tb_produto.' +
        'prd_preco_custo) as numeric(15,2)) as opi_prod_Custo'
      'from tb_ordem_producao_item'
      
        '   left outer join tb_ordem_producao on (tb_ordem_producao_item.' +
        'opi_empresa = tb_ordem_producao.op_empresa) and (tb_ordem_produc' +
        'ao_item.opi_ordem_producao = tb_ordem_producao.op_id)'
      
        '   left outer join tb_produto on (tb_ordem_producao_item.opi_emp' +
        'resa = tb_produto.prd_empresa) and (tb_ordem_producao_item.opi_p' +
        'roduto = tb_produto.prd_id)'
      
        '   left outer join tb_produto tb_prod_ordem on (tb_ordem_produca' +
        'o.op_empresa = tb_prod_ordem.prd_empresa) and (tb_ordem_producao' +
        '.op_produto = tb_prod_ordem.prd_id)'
      'where '
      '   ('
      '      (tb_ordem_producao_item.opi_empresa = :opi_empresa)'
      '    and'
      '      (tb_ordem_producao.op_status = '#39'P'#39')'
      '    and'
      
        '      (tb_ordem_producao.op_dt_producao between :DataInicial and' +
        ' :DataFinal)'
      '   )'
      'group by tb_prod_ordem.prd_descricao,'
      '         tb_ordem_producao.op_produto,'
      '         tb_produto.prd_descricao,'
      '         tb_ordem_producao_item.opi_produto,'
      '         tb_ordem_producao_item.opi_valor_unitario,'
      '         tb_produto.prd_preco_custo,'
      '         tb_ordem_producao.op_quantidade'
      ''
      ''
      ''
      '')
    Left = 691
    Top = 119
    ParamData = <
      item
        Name = 'OPI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DATAINICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATAFINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryRel_Prod_Ordem_Prod_AnaliticoOP_PRODUTO: TIntegerField
      FieldName = 'OP_PRODUTO'
      Origin = 'OP_PRODUTO'
    end
    object fdqryRel_Prod_Ordem_Prod_AnaliticoPRD_DESCRICAO_ORDEM: TStringField
      FieldName = 'PRD_DESCRICAO_ORDEM'
      Origin = 'PRD_DESCRICAO_ORDEM'
      Size = 100
    end
    object fdqryRel_Prod_Ordem_Prod_AnaliticoOP_QUANTIDADE: TBCDField
      FieldName = 'OP_QUANTIDADE'
      Origin = 'OP_QUANTIDADE'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Prod_Ordem_Prod_AnaliticoOPI_PRODUTO: TIntegerField
      FieldName = 'OPI_PRODUTO'
      Origin = 'OPI_PRODUTO'
    end
    object fdqryRel_Prod_Ordem_Prod_AnaliticoPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryRel_Prod_Ordem_Prod_AnaliticoOPI_VALOR_UNITARIO: TBCDField
      FieldName = 'OPI_VALOR_UNITARIO'
      Origin = 'OPI_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryRel_Prod_Ordem_Prod_AnaliticoOPI_QUANTIDADE: TBCDField
      FieldName = 'OPI_QUANTIDADE'
      Origin = 'OPI_QUANTIDADE'
      Precision = 18
    end
    object fdqryRel_Prod_Ordem_Prod_AnaliticoOPI_TOTAL_CUSTO: TBCDField
      FieldName = 'OPI_TOTAL_CUSTO'
      Origin = 'OPI_TOTAL_CUSTO'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Prod_Ordem_Prod_AnaliticoPRD_PRECO_CUSTO: TBCDField
      FieldName = 'PRD_PRECO_CUSTO'
      Origin = 'PRD_PRECO_CUSTO'
      Precision = 18
    end
    object fdqryRel_Prod_Ordem_Prod_AnaliticoOPI_PROD_CUSTO: TBCDField
      FieldName = 'OPI_PROD_CUSTO'
      Origin = 'OPI_PROD_CUSTO'
      Precision = 18
      Size = 2
    end
  end
  object frxdbdtstRel_Prod_Ordem_Prod_Sintetico: TfrxDBDataset
    UserName = 'frxDBRel_Prod_Ordem_Prod_Sintetico'
    CloseDataSource = False
    FieldAliases.Strings = (
      'OP_PRODUTO=OP_PRODUTO'
      'PRD_DESCRICAO=PRD_DESCRICAO'
      'PRD_PRECO_CUSTO=PRD_PRECO_CUSTO'
      'OP_QUANTIDADE=OP_QUANTIDADE'
      'OPI_TOTAL_CUSTO=OPI_TOTAL_CUSTO')
    DataSet = fdqryRel_Prod_Ordem_Prod_Sintetico
    BCDToCurrency = False
    DataSetOptions = []
    Left = 691
    Top = 212
  end
  object frxdbdtstRel_Prod_Ordem_Prod_Analitico: TfrxDBDataset
    UserName = 'frxDBtRel_Prod_Ordem_Prod_Analitico'
    CloseDataSource = False
    FieldAliases.Strings = (
      'OP_PRODUTO=OP_PRODUTO'
      'PRD_DESCRICAO_ORDEM=PRD_DESCRICAO_ORDEM'
      'OP_QUANTIDADE=OP_QUANTIDADE'
      'OPI_PRODUTO=OPI_PRODUTO'
      'PRD_DESCRICAO=PRD_DESCRICAO'
      'OPI_VALOR_UNITARIO=OPI_VALOR_UNITARIO'
      'OPI_QUANTIDADE=OPI_QUANTIDADE'
      'OPI_TOTAL_CUSTO=OPI_TOTAL_CUSTO'
      'PRD_PRECO_CUSTO=PRD_PRECO_CUSTO'
      'OPI_PROD_CUSTO=OPI_PROD_CUSTO')
    DataSet = fdqryRel_Prod_Ordem_Prod_Analitico
    BCDToCurrency = False
    DataSetOptions = []
    Left = 691
    Top = 258
  end
  object frxdbdtstRel_Prod_Ordem_Producao: TfrxDBDataset
    UserName = 'frxDBRel_Prod_Ordem_Producao'
    CloseDataSource = False
    FieldAliases.Strings = (
      'OPI_PRODUTO=OPI_PRODUTO'
      'PRD_DESCRICAO=PRD_DESCRICAO'
      'OPI_VALOR_UNITARIO=OPI_VALOR_UNITARIO'
      'OPI_QUANTIDADE=OPI_QUANTIDADE'
      'OPI_TOTAL_CUSTO=OPI_TOTAL_CUSTO'
      'PRD_PRECO_CUSTO=PRD_PRECO_CUSTO'
      'OPI_PROD_CUSTO=OPI_PROD_CUSTO')
    DataSet = fdqryRel_Prod_Ordem_Producao
    BCDToCurrency = False
    DataSetOptions = []
    Left = 691
    Top = 305
  end
  object frxRel_Prod_Ordem_Prod_Analitico: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 42849.723031296290000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;  '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 879
    Top = 119
    Datasets = <
      item
        DataSet = frxdbdtstRel_Prod_Ordem_Prod_Analitico
        DataSetName = 'frxDBtRel_Prod_Ordem_Prod_Analitico'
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
        Name = 'vTituloRelatorio'
        Value = Null
      end
      item
        Name = 'vDescFiltros'
        Value = Null
      end
      item
        Name = 'vEndEmpresa1'
        Value = Null
      end
      item
        Name = 'vEndEmpresa2'
        Value = Null
      end
      item
        Name = 'vDescFiltros2'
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
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = 52479
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelOrdemProducaoAnalitico: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 306.141930000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 1.000000000000000000
          Width = 680.315400000000100000
          Height = 15.118110240000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 680.315400000000000000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 226.771800000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRel_Prod_Ordem_Prod_Analitico
        DataSetName = 'frxDBtRel_Prod_Ordem_Prod_Analitico'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDOCLI_RSOCIAL_NOME: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 2.000000000000000000
          Width = 60.212598430000000000
          Height = 15.118110240000000000
          DataSet = DMPedidoVenda.frxdbdtstREL_GRUPO_CLIENTE
          DataSetName = 'frxDBDatasetREL_GRUPO_CLIENTE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBtRel_Prod_Ordem_Prod_Analitico."OPI_PRODUTO"]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDOPEV_VALOR_TOTAL: TfrxMemoView
          AllowVectorExport = True
          Left = 669.662078820000000000
          Top = 2.000000000000000000
          Width = 83.267731180000000000
          Height = 15.118110240000000000
          DataSet = DMPedidoVenda.frxdbdtstREL_GRUPO_CLIENTE
          DataSetName = 'frxDBDatasetREL_GRUPO_CLIENTE'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[<frxDBtRel_Prod_Ordem_Prod_Analitico."OP_QUANTIDADE">*<frxDBtRe' +
              'l_Prod_Ordem_Prod_Analitico."OPI_QUANTIDADE">]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 62.000000000000000000
          Top = 2.000000000000000000
          Width = 437.622308430000000000
          Height = 15.118110240000000000
          DataSet = DMPedidoVenda.frxdbdtstREL_GRUPO_CLIENTE
          DataSetName = 'frxDBDatasetREL_GRUPO_CLIENTE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBtRel_Prod_Ordem_Prod_Analitico."PRD_DESCRICAO"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 504.000000000000000000
          Top = 2.000000000000000000
          Width = 83.267731180000000000
          Height = 15.118110240000000000
          DataField = 'OPI_QUANTIDADE'
          DataSet = frxdbdtstRel_Prod_Ordem_Prod_Analitico
          DataSetName = 'frxDBtRel_Prod_Ordem_Prod_Analitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBtRel_Prod_Ordem_Prod_Analitico."OPI_QUANTIDADE"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 587.000000000000000000
          Top = 2.000000000000000000
          Width = 83.267731180000000000
          Height = 15.118110240000000000
          DataField = 'OP_QUANTIDADE'
          DataSet = frxdbdtstRel_Prod_Ordem_Prod_Analitico
          DataSetName = 'frxDBtRel_Prod_Ordem_Prod_Analitico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBtRel_Prod_Ordem_Prod_Analitico."OP_QUANTIDADE"]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 102.803149606299000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo1: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 83.905499606299000000
          Width = 1046.929810000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Top = 3.779530000000001000
          Width = 468.661720000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Top = 34.015770000000000000
          Width = 468.661720000000000000
          Height = 30.236230240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Top = 64.031540000000010000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 153.519790000000000000
          Top = 64.031540000000010000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 59.590600000000000000
          Top = 64.031540000000010000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 473.244821890000000000
          Top = 3.779530000000001000
          Width = 279.684988110000000000
          Height = 75.590587800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 191.315090000000000000
          Top = 64.031540000000010000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo9: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 84.661417326299000000
          Width = 60.212598430000000000
          Height = 18.141732280000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 669.662078820000000000
          Top = 83.905577720000000000
          Width = 83.267731180000000000
          Height = 18.141732280000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 62.000000000000000000
          Top = 84.661417326299000000
          Width = 355.015938429999000000
          Height = 18.141732280000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Descri'#231#227'o da Composi'#231#227'o')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 504.000000000000000000
          Top = 84.661417326299000000
          Width = 83.267731180000000000
          Height = 18.141732280000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Qtde')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 587.000000000000000000
          Top = 84.661417326299000000
          Width = 83.267731180000000000
          Height = 18.141732280000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Sa'#237'da')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 181.417440000000000000
        Width = 755.906000000000000000
        Condition = '<frxDBtRel_Prod_Ordem_Prod_Analitico."PRD_DESCRICAO_ORDEM">'
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Top = 1.889763780000010000
          Width = 59.582625910000000000
          Height = 18.897637800000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Produto: ')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 60.000000000000000000
          Top = 1.889763780000010000
          Width = 693.362155910000000000
          Height = 18.897637800000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBtRel_Prod_Ordem_Prod_Analitico."OP_PRODUTO"] - [frxDBtRel_' +
              'Prod_Ordem_Prod_Analitico."PRD_DESCRICAO_ORDEM"]')
          ParentFont = False
        end
      end
    end
  end
  object frxRel_Prod_Ordem_Prod_Sintetico: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 42849.710149722200000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;  '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 879
    Top = 72
    Datasets = <
      item
        DataSet = frxdbdtstRel_Prod_Ordem_Prod_Sintetico
        DataSetName = 'frxDBRel_Prod_Ordem_Prod_Sintetico'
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
        Name = 'vTituloRelatorio'
        Value = Null
      end
      item
        Name = 'vDescFiltros'
        Value = Null
      end
      item
        Name = 'vEndEmpresa1'
        Value = Null
      end
      item
        Name = 'vEndEmpresa2'
        Value = Null
      end
      item
        Name = 'vDescFiltros2'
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
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = 52479
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelOrdemProducaoSintetico: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 306.141930000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 1.000000000000000000
          Width = 676.535870000000000000
          Height = 15.118110240000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 680.315400000000000000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 181.417440000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRel_Prod_Ordem_Prod_Sintetico
        DataSetName = 'frxDBRel_Prod_Ordem_Prod_Sintetico'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstRel_Prod_Ordem_Prod_Sintetico
          DataSetName = 'frxDBRel_Prod_Ordem_Prod_Sintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDOCLI_RSOCIAL_NOME: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 2.000000000000000000
          Width = 60.212598430000000000
          Height = 15.118110240000000000
          DataField = 'OP_PRODUTO'
          DataSet = frxdbdtstRel_Prod_Ordem_Prod_Sintetico
          DataSetName = 'frxDBRel_Prod_Ordem_Prod_Sintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBRel_Prod_Ordem_Prod_Sintetico."OP_PRODUTO"]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDOPEV_VALOR_TOTAL: TfrxMemoView
          AllowVectorExport = True
          Left = 669.662078820000000000
          Top = 2.000000000000000000
          Width = 83.267731180000000000
          Height = 15.118110240000000000
          DataField = 'OPI_TOTAL_CUSTO'
          DataSet = frxdbdtstRel_Prod_Ordem_Prod_Sintetico
          DataSetName = 'frxDBRel_Prod_Ordem_Prod_Sintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBRel_Prod_Ordem_Prod_Sintetico."OPI_TOTAL_CUSTO"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 504.000000000000000000
          Top = 2.000000000000000000
          Width = 83.267731180000000000
          Height = 15.118110240000000000
          DataField = 'OP_QUANTIDADE'
          DataSet = frxdbdtstRel_Prod_Ordem_Prod_Sintetico
          DataSetName = 'frxDBRel_Prod_Ordem_Prod_Sintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBRel_Prod_Ordem_Prod_Sintetico."OP_QUANTIDADE"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 587.000000000000000000
          Top = 2.000000000000000000
          Width = 83.267731180000000000
          Height = 15.118110240000000000
          DataField = 'PRD_PRECO_CUSTO'
          DataSet = frxdbdtstRel_Prod_Ordem_Prod_Sintetico
          DataSetName = 'frxDBRel_Prod_Ordem_Prod_Sintetico'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBRel_Prod_Ordem_Prod_Sintetico."PRD_PRECO_CUSTO"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 62.000000000000000000
          Top = 2.000000000000000000
          Width = 441.945128430000000000
          Height = 15.118110240000000000
          DataField = 'PRD_DESCRICAO'
          DataSet = frxdbdtstRel_Prod_Ordem_Prod_Sintetico
          DataSetName = 'frxDBRel_Prod_Ordem_Prod_Sintetico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBRel_Prod_Ordem_Prod_Sintetico."PRD_DESCRICAO"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 102.047310000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Top = 83.826840000000000000
          Width = 1046.929810000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Top = 3.779530000000001000
          Width = 468.661720000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Top = 34.015770000000000000
          Width = 468.661720000000000000
          Height = 30.236230240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Top = 64.031540000000010000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 153.519790000000000000
          Top = 64.031540000000010000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 59.590600000000000000
          Top = 64.031540000000010000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 473.244821890000000000
          Top = 3.779530000000001000
          Width = 279.684988110000000000
          Height = 75.590587800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 191.315090000000000000
          Top = 64.031540000000010000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo9: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 83.905577720000000000
          Width = 60.212598430000000000
          Height = 18.141732280000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 669.662078820000000000
          Top = 83.905577720000000000
          Width = 83.267731180000000000
          Height = 18.141732280000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Total')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 62.000000000000000000
          Top = 83.905577720000000000
          Width = 441.945128430000000000
          Height = 18.141732280000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Descri'#231#227'o do Produto')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 504.000000000000000000
          Top = 83.905577720000000000
          Width = 83.267731180000000000
          Height = 18.141732280000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Qtde')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 587.000000000000000000
          Top = 83.905577720000000000
          Width = 83.267731180000000000
          Height = 18.141732280000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Unit'#225'rio')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 260.787570000000000000
        Width = 755.906000000000000000
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 654.662093460000000000
          Top = 4.283239999999978000
          Width = 98.267716540000000000
          Height = 15.118110240000000000
          DataSet = DMPedidoVenda.frxdbdtstREL_GRUPO_CLIENTE
          DataSetName = 'frxDBDatasetREL_GRUPO_CLIENTE'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBRel_Prod_Ordem_Prod_Sintetico."OPI_TOTAL_CUSTO">,Mast' +
              'erData1)]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 560.094930000000000000
          Top = 4.283239999999978000
          Width = 95.133890000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Totais: ')
          ParentFont = False
        end
      end
    end
  end
  object frxRel_Prod_Ordem_Producao: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 42885.550100023160000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;  '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 879
    Top = 166
    Datasets = <
      item
        DataSet = frxdbdtstRel_Prod_Ordem_Producao
        DataSetName = 'frxDBRel_Prod_Ordem_Producao'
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
        Name = 'vTituloRelatorio'
        Value = Null
      end
      item
        Name = 'vDescFiltros'
        Value = Null
      end
      item
        Name = 'vEndEmpresa1'
        Value = Null
      end
      item
        Name = 'vEndEmpresa2'
        Value = Null
      end
      item
        Name = 'vDescFiltros2'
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
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = 52479
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelOrdemProducaoProduzidos: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 306.141930000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 1.000000000000000000
          Width = 680.315400000000000000
          Height = 15.118110240000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 680.315400000000000000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897637795275590000
        Top = 181.417440000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRel_Prod_Ordem_Producao
        DataSetName = 'frxDBRel_Prod_Ordem_Producao'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897637795275590000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDOPEV_VALOR_TOTAL: TfrxMemoView
          AllowVectorExport = True
          Left = 669.662078820000000000
          Top = 2.000000000000000000
          Width = 83.267731180000000000
          Height = 15.118110240000000000
          DataField = 'OPI_TOTAL_CUSTO'
          DataSet = frxdbdtstRel_Prod_Ordem_Producao
          DataSetName = 'frxDBRel_Prod_Ordem_Producao'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBRel_Prod_Ordem_Producao."OPI_TOTAL_CUSTO"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 504.000000000000000000
          Top = 2.000000000000000000
          Width = 83.267731180000000000
          Height = 15.118110240000000000
          DataField = 'OPI_QUANTIDADE'
          DataSet = frxdbdtstRel_Prod_Ordem_Producao
          DataSetName = 'frxDBRel_Prod_Ordem_Producao'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBRel_Prod_Ordem_Producao."OPI_QUANTIDADE"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 587.000000000000000000
          Top = 2.000000000000000000
          Width = 83.267731180000000000
          Height = 15.118110240000000000
          DataField = 'PRD_PRECO_CUSTO'
          DataSet = frxdbdtstRel_Prod_Ordem_Producao
          DataSetName = 'frxDBRel_Prod_Ordem_Producao'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBRel_Prod_Ordem_Producao."PRD_PRECO_CUSTO"]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDOCLI_RSOCIAL_NOME: TfrxMemoView
          AllowVectorExport = True
          Top = 2.000000000000000000
          Width = 60.212598430000000000
          Height = 15.118110240000000000
          DataField = 'OPI_PRODUTO'
          DataSet = frxdbdtstRel_Prod_Ordem_Producao
          DataSetName = 'frxDBRel_Prod_Ordem_Producao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBRel_Prod_Ordem_Producao."OPI_PRODUTO"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 62.000000000000000000
          Top = 2.000000000000000000
          Width = 387.945128430000000000
          Height = 15.118110240000000000
          DataField = 'PRD_DESCRICAO'
          DataSet = frxdbdtstRel_Prod_Ordem_Producao
          DataSetName = 'frxDBRel_Prod_Ordem_Producao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBRel_Prod_Ordem_Producao."PRD_DESCRICAO"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 102.803149606299000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo1: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 83.905499606299000000
          Width = 1046.929810000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Top = 3.779530000000000000
          Width = 468.661720000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Top = 34.015770000000000000
          Width = 468.661720000000000000
          Height = 30.236230240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Top = 64.031540000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 153.519790000000000000
          Top = 64.031540000000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 59.590600000000000000
          Top = 64.031540000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 473.244821890000000000
          Top = 3.779530000000000000
          Width = 279.684988110000000000
          Height = 75.590587800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 191.315090000000000000
          Top = 64.031540000000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo9: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 84.661417326299000000
          Width = 60.212598430000000000
          Height = 18.141732280000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 669.662078820000000000
          Top = 83.905577720000000000
          Width = 83.267731180000000000
          Height = 18.141732280000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Total')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 62.000000000000000000
          Top = 84.661417326299000000
          Width = 355.015938430000000000
          Height = 18.141732280000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Descri'#231#227'o da Composi'#231#227'o')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 504.000000000000000000
          Top = 84.661417326299000000
          Width = 83.267731180000000000
          Height = 18.141732280000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Qtde')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 587.000000000000000000
          Top = 84.661417326299000000
          Width = 83.267731180000000000
          Height = 18.141732280000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Unit'#225'rio')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 260.787570000000000000
        Width = 755.906000000000000000
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 654.662093460000000000
          Top = 4.283240000000000000
          Width = 98.267716540000000000
          Height = 15.118110240000000000
          DataSet = DMPedidoVenda.frxdbdtstREL_GRUPO_CLIENTE
          DataSetName = 'frxDBDatasetREL_GRUPO_CLIENTE'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBRel_Prod_Ordem_Producao."PRD_PRECO_CUSTO">,MasterData' +
              '1)]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 560.094930000000000000
          Top = 4.283240000000000000
          Width = 95.133890000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Totais Geral: ')
          ParentFont = False
        end
      end
    end
  end
  object fdqryTB_ORDEM_PRODUCAO_CONF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrdemProducao
    SQL.Strings = (
      'select *'
      'from tb_ordem_producao_conf'
      'where '
      '   ('
      '      (tb_ordem_producao_conf.opc_empresa = :opc_empresa)'
      '   )')
    Left = 280
    Top = 272
    ParamData = <
      item
        Name = 'OPC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_ORDEM_PRODUCAO_CONFOPC_EMPRESA: TIntegerField
      FieldName = 'OPC_EMPRESA'
      Origin = 'OPC_EMPRESA'
    end
    object fdqryTB_ORDEM_PRODUCAO_CONFOPC_FINALIZAR: TStringField
      FieldName = 'OPC_FINALIZAR'
      Origin = 'OPC_FINALIZAR'
      Size = 1
    end
  end
  object dsTB_ORDEM_PRODUCAO_CONF: TDataSource
    DataSet = fdqryTB_ORDEM_PRODUCAO_CONF
    Left = 284
    Top = 324
  end
end
