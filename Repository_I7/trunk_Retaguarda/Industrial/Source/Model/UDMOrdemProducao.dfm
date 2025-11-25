object DMOrdemProducao: TDMOrdemProducao
  Height = 597
  Width = 1172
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
      '    tb_ordem_producao_item.opi_fornecedor,'
      '    tb_ordem_producao_item.opi_lote,'
      '    tb_produto.prd_descricao,'
      '    tb_ordem_producao_item.opi_unidade,'
      '    tb_ordem_producao_item.opi_tipo_produto,'
      '    tb_colaborador.col_nome'
      'from tb_ordem_producao_item'
      
        '   left outer join tb_produto on (tb_ordem_producao_item.opi_emp' +
        'resa = tb_produto.prd_empresa) and (tb_ordem_producao_item.opi_p' +
        'roduto = tb_produto.prd_id)'
      
        '   left outer join tb_colaborador on (tb_ordem_producao_item.opi' +
        '_colaborador = tb_colaborador.col_id)'
      'where'
      '   ( '
      '      (tb_ordem_producao_item.opi_empresa = :opi_empresa)'
      '   and '
      
        '      (tb_ordem_producao_item.opi_ordem_producao = :opi_ordem_pr' +
        'oducao)'
      '   )'
      ''
      '   order by tb_produto.prd_descricao ')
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
      Alignment = taLeftJustify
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
      Alignment = taCenter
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
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_FORNECEDOR: TIntegerField
      Alignment = taCenter
      FieldName = 'OPI_FORNECEDOR'
      Origin = 'OPI_FORNECEDOR'
    end
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_LOTE: TStringField
      Alignment = taCenter
      FieldName = 'OPI_LOTE'
      Origin = 'OPI_LOTE'
    end
    object fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'OPI_QUANTIDADE'
      Origin = 'OPI_QUANTIDADE'
      DisplayFormat = ',0.0000'
      Precision = 18
    end
  end
  object dsLISTA_ORDEM_PRODUCAO_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_ORDEM_PRODUCAO_ITEM
    Left = 95
    Top = 212
  end
  object fdqryTB_ORDEM_PRODUCAO: TFDQuery
    OnCalcFields = fdqryTB_ORDEM_PRODUCAOCalcFields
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
      '    tb_ordem_producao.op_valor_total,'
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
      '    tb_ordem_producao.op_seq_lote,'
      '    tb_ordem_producao.op_qtd_total_envasado,'
      '    tb_ordem_producao.op_restante_a_envasar,'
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
      Alignment = taCenter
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
    object fdqryTB_ORDEM_PRODUCAOOP_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'OP_VALOR_TOTAL'
      Origin = 'OP_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORDEM_PRODUCAOFC_VALOR_TOTAL: TCurrencyField
      DisplayLabel = 'Valor Total'
      DisplayWidth = 10
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_ORDEM_PRODUCAOOP_SEQ_LOTE: TIntegerField
      Alignment = taCenter
      FieldName = 'OP_SEQ_LOTE'
      Origin = 'OP_SEQ_LOTE'
      EditFormat = '000000'
    end
    object fdqryTB_ORDEM_PRODUCAOOP_QTD_TOTAL_ENVASADO: TBCDField
      FieldName = 'OP_QTD_TOTAL_ENVASADO'
      Origin = 'OP_QTD_TOTAL_ENVASADO'
      Precision = 18
    end
    object fdqryTB_ORDEM_PRODUCAOOP_RESTANTE_A_ENVASAR: TBCDField
      FieldName = 'OP_RESTANTE_A_ENVASAR'
      Origin = 'OP_RESTANTE_A_ENVASAR'
      Precision = 18
    end
    object fdqryTB_ORDEM_PRODUCAOFC_QTD_ENVASADA: TFloatField
      FieldKind = fkInternalCalc
      FieldName = 'FC_QTD_ENVASADA'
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
      '    tb_ordem_producao.op_valor_total,'
      '    tb_ordem_producao.op_seq_lote,'
      '    tb_colaborador.col_nome,'
      '    tb_produto.prd_descricao,'
      '    tb_usuario.usu_nome'
      'from tb_ordem_producao'
      
        '   left outer join tb_produto on (tb_ordem_producao.op_empresa =' +
        ' tb_produto.prd_empresa) and (tb_ordem_producao.op_produto = tb_' +
        'produto.prd_id)'
      
        '   left outer join tb_colaborador on (tb_ordem_producao.op_colab' +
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
    object fdqryLISTA_ORDEM_PRODUCAOOP_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'OP_VALOR_TOTAL'
      Origin = 'OP_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'OP_DESCRICAO'
      Origin = 'OP_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_ORDEM_PRODUCAOOP_SEQ_LOTE: TIntegerField
      Alignment = taCenter
      FieldName = 'OP_SEQ_LOTE'
      Origin = 'OP_SEQ_LOTE'
      EditFormat = '000000'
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
      '    tb_ordem_producao_item.opi_produto, '
      '    tb_ordem_producao_item.opi_fornecedor,'
      '    tb_ordem_producao_item.opi_lote,   '
      '    tb_ordem_producao_item.opi_unidade,'
      '    tb_ordem_producao_item.opi_codigo_barras,'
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
    object fdqryTB_ORDEM_PRODUCAO_ITEMOPI_FORNECEDOR: TIntegerField
      FieldName = 'OPI_FORNECEDOR'
      Origin = 'OPI_FORNECEDOR'
    end
    object fdqryTB_ORDEM_PRODUCAO_ITEMOPI_LOTE: TStringField
      FieldName = 'OPI_LOTE'
      Origin = 'OPI_LOTE'
    end
    object fdqryTB_ORDEM_PRODUCAO_ITEMOPI_QUANTIDADE: TBCDField
      FieldName = 'OPI_QUANTIDADE'
      Origin = 'OPI_QUANTIDADE'
      DisplayFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_ORDEM_PRODUCAO_ITEMOPI_CODIGO_BARRAS: TStringField
      Alignment = taCenter
      FieldName = 'OPI_CODIGO_BARRAS'
      Origin = 'OPI_CODIGO_BARRAS'
      Size = 100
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
      
        '   left outer join tb_colaborador on (tb_ordem_producao.op_colab' +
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
      '    tb_ordem_producao_item.opi_fornecedor,'
      '    tb_ordem_producao_item.opi_lote,'
      '    tb_produto.prd_descricao,'
      '    tb_ordem_producao_item.opi_unidade,'
      '    tb_ordem_producao_item.opi_tipo_produto,'
      '    tb_colaborador.col_nome'
      'from tb_ordem_producao_item'
      
        '   left outer join tb_produto on (tb_ordem_producao_item.opi_emp' +
        'resa = tb_produto.prd_empresa) and (tb_ordem_producao_item.opi_p' +
        'roduto = tb_produto.prd_id)'
      
        '   left outer join tb_colaborador on (tb_ordem_producao_item.opi' +
        '_colaborador = tb_colaborador.col_id)'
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
    object fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_FORNECEDOR: TIntegerField
      FieldName = 'OPI_FORNECEDOR'
      Origin = 'OPI_FORNECEDOR'
    end
    object fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_LOTE: TStringField
      FieldName = 'OPI_LOTE'
      Origin = 'OPI_LOTE'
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
        Value = Null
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
        Value = Null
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
  object fdqryLISTA_MOVIMENTO_CONTA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrdemProducao
    SQL.Strings = (
      'select '
      '    tb_movimento_conta.mov_empresa,'
      '    tb_movimento_conta.mov_id,'
      '    tb_movimento_conta.mov_conta_debito,'
      '    tb_movimento_conta.mov_conta_credito,'
      '    tb_movimento_conta.mov_dt_emissao,'
      '    tb_movimento_conta.mov_valor,'
      '    tb_movimento_conta.mov_compensado,'
      '    tb_movimento_conta.mov_dt_compensado,'
      '    tb_movimento_conta.mov_dt_agendado,'
      '    tb_movimento_conta.mov_usuario,'
      '    tb_movimento_conta.mov_dt_lancamento,'
      '    tb_movimento_conta.mov_historico,'
      '    tb_movimento_conta.mov_observacao,'
      '    tb_movimento_conta.mov_status,'
      '    tb_movimento_conta.mov_origem,'
      '    tb_movimento_conta.mov_id_origem,'
      '    tb_usuario.usu_nome,'
      '    tb_plano_conta_debito.plc_codigo as plc_codigo_db,'
      '    tb_plano_conta_debito.plc_descricao as plc_descricao_db,'
      '    tb_plano_conta_credito.plc_codigo as plc_codigo_cr,'
      '    tb_plano_conta_credito.plc_descricao as plc_descricao_cr'
      'from tb_movimento_conta'
      
        '   left outer join tb_usuario on (tb_movimento_conta.mov_usuario' +
        ' = tb_usuario.usu_id)'
      
        '   left outer join tb_plano_conta tb_plano_conta_debito on (tb_m' +
        'ovimento_conta.mov_conta_debito = tb_plano_conta_debito.plc_id)'
      
        '   left outer join tb_plano_conta tb_plano_conta_credito on (tb_' +
        'movimento_conta.mov_conta_credito = tb_plano_conta_credito.plc_i' +
        'd)'
      'where'
      '   ('
      '     (tb_movimento_conta.mov_empresa = :mov_empresa)'
      '    and'
      '     (tb_movimento_conta.mov_origem = :mov_origem)'
      '    and'
      '     (tb_movimento_conta.mov_id_origem = :mov_id_origem)'
      '   '
      '   )'
      '   order by tb_movimento_conta.mov_id desc'
      '')
    Left = 960
    Top = 286
    ParamData = <
      item
        Name = 'MOV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MOV_ORIGEM'
        DataType = ftString
        ParamType = ptInput
        Size = 30
      end
      item
        Name = 'MOV_ID_ORIGEM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_MOVIMENTO_CONTAMOV_EMPRESA: TIntegerField
      FieldName = 'MOV_EMPRESA'
      Origin = 'MOV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'MOV_ID'
      Origin = 'MOV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_DT_EMISSAO: TDateField
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'MOV_DT_EMISSAO'
      Origin = 'MOV_DT_EMISSAO'
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'MOV_VALOR'
      Origin = 'MOV_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_COMPENSADO: TStringField
      DisplayLabel = 'Compensado'
      FieldName = 'MOV_COMPENSADO'
      Origin = 'MOV_COMPENSADO'
      Size = 1
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_DT_COMPENSADO: TDateField
      DisplayLabel = 'Dt. Compensa'#231#227'o'
      FieldName = 'MOV_DT_COMPENSADO'
      Origin = 'MOV_DT_COMPENSADO'
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_DT_AGENDADO: TDateField
      DisplayLabel = 'Dt. Agendamento'
      FieldName = 'MOV_DT_AGENDADO'
      Origin = 'MOV_DT_AGENDADO'
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'MOV_USUARIO'
      Origin = 'MOV_USUARIO'
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data hora lan'#231'amento'
      FieldName = 'MOV_DT_LANCAMENTO'
      Origin = 'MOV_DT_LANCAMENTO'
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_HISTORICO: TStringField
      DisplayLabel = 'Hist'#243'rico'
      FieldName = 'MOV_HISTORICO'
      Origin = 'MOV_HISTORICO'
      Size = 100
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_OBSERVACAO: TBlobField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'MOV_OBSERVACAO'
      Origin = 'MOV_OBSERVACAO'
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'MOV_STATUS'
      Origin = 'MOV_STATUS'
      Size = 1
    end
    object fdqryLISTA_MOVIMENTO_CONTAUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'MOV_ORIGEM'
      Origin = 'MOV_ORIGEM'
      Size = 30
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_ID_ORIGEM: TIntegerField
      DisplayLabel = 'C'#243'd. Origem'
      FieldName = 'MOV_ID_ORIGEM'
      Origin = 'MOV_ID_ORIGEM'
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_CONTA_DEBITO: TIntegerField
      DisplayLabel = 'Conta D'#233'bito'
      FieldName = 'MOV_CONTA_DEBITO'
      Origin = 'MOV_CONTA_DEBITO'
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_CONTA_CREDITO: TIntegerField
      DisplayLabel = 'Conta Cr'#233'dito'
      FieldName = 'MOV_CONTA_CREDITO'
      Origin = 'MOV_CONTA_CREDITO'
    end
    object fdqryLISTA_MOVIMENTO_CONTAPLC_CODIGO_DB: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'd. Conta D'#233'bito'
      FieldName = 'PLC_CODIGO_DB'
      Origin = 'PLC_CODIGO'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryLISTA_MOVIMENTO_CONTAPLC_DESCRICAO_DB: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Conta D'#233'bito'
      FieldName = 'PLC_DESCRICAO_DB'
      Origin = 'PLC_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_MOVIMENTO_CONTAPLC_CODIGO_CR: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'd. Conta Cr'#233'dito'
      FieldName = 'PLC_CODIGO_CR'
      Origin = 'PLC_CODIGO'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryLISTA_MOVIMENTO_CONTAPLC_DESCRICAO_CR: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Conta Cr'#233'dito'
      FieldName = 'PLC_DESCRICAO_CR'
      Origin = 'PLC_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dsLISTA_MOVIMENTO_CONTA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_MOVIMENTO_CONTA
    Left = 960
    Top = 334
  end
  object dsLISTA_ENVASAMENTO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_ENVASAMENTO
    Left = 127
    Top = 536
  end
  object fdqryLISTA_ENVASAMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrdemProducao
    SQL.Strings = (
      'select '
      '    tb_ordem_producao_envasamento.ope_empresa,'
      '    tb_ordem_producao_envasamento.ope_ordem_producao,'
      '    tb_ordem_producao_envasamento.ope_sequencia,'
      '    tb_ordem_producao_envasamento.ope_quantidade,'
      '    tb_ordem_producao_envasamento.ope_dt_emissao,'
      '    tb_ordem_producao_envasamento.ope_colaborador,'
      '    tb_ordem_producao_envasamento.ope_valor_unitario,'
      '    tb_ordem_producao_envasamento.ope_valor_total,'
      '    tb_ordem_producao_envasamento.ope_produto,'
      '    tb_ordem_producao_envasamento.ope_produto_envasamento,'
      '    tb_ordem_producao_envasamento.ope_unidade,'
      '    tb_ordem_producao_envasamento.ope_tipo_produto,'
      '    tb_ordem_producao_envasamento.ope_fornecedor,'
      '    tb_ordem_producao_envasamento.ope_lote,'
      '    tb_ordem_producao_envasamento.ope_codigo_barras,'
      '    tb_produto.prd_descricao'
      'from tb_ordem_producao_envasamento'
      
        '   left outer join tb_produto on (tb_ordem_producao_envasamento.' +
        'ope_empresa = tb_produto.prd_empresa) and (tb_ordem_producao_env' +
        'asamento.ope_produto_envasamento = tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_ordem_producao_envasamento.ope_empresa = :ope_empresa)'
      '   and '
      '      (tb_ordem_producao_envasamento.ope_produto = :ope_produto)'
      '   and '
      
        '      (tb_ordem_producao_envasamento.ope_ordem_producao = :ope_o' +
        'rdem_producao)'
      '   )'
      'order by tb_ordem_producao_envasamento.ope_ordem_producao desc')
    Left = 127
    Top = 472
    ParamData = <
      item
        Name = 'OPE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OPE_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'OPE_ORDEM_PRODUCAO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_ENVASAMENTOOPE_EMPRESA: TIntegerField
      FieldName = 'OPE_EMPRESA'
      Origin = 'OPE_EMPRESA'
      Required = True
    end
    object fdqryLISTA_ENVASAMENTOOPE_ORDEM_PRODUCAO: TIntegerField
      FieldName = 'OPE_ORDEM_PRODUCAO'
      Origin = 'OPE_ORDEM_PRODUCAO'
      Required = True
    end
    object fdqryLISTA_ENVASAMENTOOPE_SEQUENCIA: TIntegerField
      FieldName = 'OPE_SEQUENCIA'
      Origin = 'OPE_SEQUENCIA'
      Required = True
    end
    object fdqryLISTA_ENVASAMENTOOPE_QUANTIDADE: TBCDField
      Alignment = taCenter
      FieldName = 'OPE_QUANTIDADE'
      Origin = 'OPE_QUANTIDADE'
      Precision = 18
    end
    object fdqryLISTA_ENVASAMENTOOPE_DT_EMISSAO: TDateField
      FieldName = 'OPE_DT_EMISSAO'
      Origin = 'OPE_DT_EMISSAO'
    end
    object fdqryLISTA_ENVASAMENTOOPE_COLABORADOR: TIntegerField
      FieldName = 'OPE_COLABORADOR'
      Origin = 'OPE_COLABORADOR'
    end
    object fdqryLISTA_ENVASAMENTOOPE_VALOR_UNITARIO: TBCDField
      FieldName = 'OPE_VALOR_UNITARIO'
      Origin = 'OPE_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryLISTA_ENVASAMENTOOPE_VALOR_TOTAL: TBCDField
      FieldName = 'OPE_VALOR_TOTAL'
      Origin = 'OPE_VALOR_TOTAL'
      Precision = 18
    end
    object fdqryLISTA_ENVASAMENTOOPE_PRODUTO: TIntegerField
      Alignment = taCenter
      FieldName = 'OPE_PRODUTO'
      Origin = 'OPE_PRODUTO'
    end
    object fdqryLISTA_ENVASAMENTOOPE_UNIDADE: TStringField
      Alignment = taCenter
      FieldName = 'OPE_UNIDADE'
      Origin = 'OPE_UNIDADE'
      Size = 3
    end
    object fdqryLISTA_ENVASAMENTOOPE_TIPO_PRODUTO: TStringField
      FieldName = 'OPE_TIPO_PRODUTO'
      Origin = 'OPE_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryLISTA_ENVASAMENTOOPE_FORNECEDOR: TIntegerField
      FieldName = 'OPE_FORNECEDOR'
      Origin = 'OPE_FORNECEDOR'
    end
    object fdqryLISTA_ENVASAMENTOOPE_LOTE: TStringField
      Alignment = taCenter
      FieldName = 'OPE_LOTE'
      Origin = 'OPE_LOTE'
      EditMask = '000000;1;_'
    end
    object fdqryLISTA_ENVASAMENTOOPE_CODIGO_BARRAS: TStringField
      FieldName = 'OPE_CODIGO_BARRAS'
      Origin = 'OPE_CODIGO_BARRAS'
      Size = 100
    end
    object fdqryLISTA_ENVASAMENTOPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ENVASAMENTOOPE_PRODUTO_ENVASAMENTO: TIntegerField
      Alignment = taCenter
      FieldName = 'OPE_PRODUTO_ENVASAMENTO'
      Origin = 'OPE_PRODUTO_ENVASAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ENVASAMENTOQTD_FALTA: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'QTD_FALTA'
      Calculated = True
    end
  end
  object fdqryTB_ENVASAMENTO: TFDQuery
    OnCalcFields = fdqryTB_ENVASAMENTOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrdemProducao
    SQL.Strings = (
      'select '
      '    tb_ordem_producao_envasamento.ope_empresa,'
      '    tb_ordem_producao_envasamento.ope_ordem_producao,'
      '    tb_ordem_producao_envasamento.ope_produto_envasamento,'
      '    tb_ordem_producao_envasamento.ope_sequencia,'
      '    tb_ordem_producao_envasamento.ope_quantidade,'
      '    tb_ordem_producao_envasamento.ope_dt_emissao,'
      '    tb_ordem_producao_envasamento.ope_colaborador,'
      '    tb_ordem_producao_envasamento.ope_valor_unitario,'
      '    tb_ordem_producao_envasamento.ope_valor_total,'
      '    tb_ordem_producao_envasamento.ope_produto,'
      '    tb_ordem_producao_envasamento.ope_unidade,'
      '    tb_ordem_producao_envasamento.ope_tipo_produto,'
      '    tb_ordem_producao_envasamento.ope_fornecedor,'
      '    tb_ordem_producao_envasamento.ope_lote,'
      '    tb_ordem_producao_envasamento.ope_codigo_barras'
      'from tb_ordem_producao_envasamento'
      ''
      'where '
      ''
      '   ('
      
        '      (tb_ordem_producao_envasamento.ope_empresa = :ope_empresa)' +
        '      '
      '      and'
      
        '      (tb_ordem_producao_envasamento.ope_ordem_producao = :ope_o' +
        'rdem_producao)'
      '      and'
      
        '      (tb_ordem_producao_envasamento.ope_sequencia = :ope_sequen' +
        'cia)'
      '   )')
    Left = 276
    Top = 472
    ParamData = <
      item
        Name = 'OPE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OPE_ORDEM_PRODUCAO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'OPE_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_ENVASAMENTOOPE_EMPRESA: TIntegerField
      FieldName = 'OPE_EMPRESA'
      Origin = 'OPE_EMPRESA'
      Required = True
    end
    object fdqryTB_ENVASAMENTOOPE_ORDEM_PRODUCAO: TIntegerField
      FieldName = 'OPE_ORDEM_PRODUCAO'
      Origin = 'OPE_ORDEM_PRODUCAO'
      Required = True
    end
    object fdqryTB_ENVASAMENTOOPE_SEQUENCIA: TIntegerField
      FieldName = 'OPE_SEQUENCIA'
      Origin = 'OPE_SEQUENCIA'
      Required = True
    end
    object fdqryTB_ENVASAMENTOOPE_QUANTIDADE: TBCDField
      FieldName = 'OPE_QUANTIDADE'
      Origin = 'OPE_QUANTIDADE'
      Precision = 18
    end
    object fdqryTB_ENVASAMENTOOPE_DT_EMISSAO: TDateField
      FieldName = 'OPE_DT_EMISSAO'
      Origin = 'OPE_DT_EMISSAO'
    end
    object fdqryTB_ENVASAMENTOOPE_COLABORADOR: TIntegerField
      FieldName = 'OPE_COLABORADOR'
      Origin = 'OPE_COLABORADOR'
    end
    object fdqryTB_ENVASAMENTOOPE_VALOR_UNITARIO: TBCDField
      FieldName = 'OPE_VALOR_UNITARIO'
      Origin = 'OPE_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryTB_ENVASAMENTOOPE_VALOR_TOTAL: TBCDField
      FieldName = 'OPE_VALOR_TOTAL'
      Origin = 'OPE_VALOR_TOTAL'
      Precision = 18
    end
    object fdqryTB_ENVASAMENTOOPE_PRODUTO: TIntegerField
      FieldName = 'OPE_PRODUTO'
      Origin = 'OPE_PRODUTO'
    end
    object fdqryTB_ENVASAMENTOOPE_PRODUTO_ENVASAMENTO: TIntegerField
      FieldName = 'OPE_PRODUTO_ENVASAMENTO'
      Origin = 'OPE_PRODUTO_ENVASAMENTO'
      Required = True
    end
    object fdqryTB_ENVASAMENTOOPE_UNIDADE: TStringField
      FieldName = 'OPE_UNIDADE'
      Origin = 'OPE_UNIDADE'
      Size = 3
    end
    object fdqryTB_ENVASAMENTOOPE_TIPO_PRODUTO: TStringField
      FieldName = 'OPE_TIPO_PRODUTO'
      Origin = 'OPE_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryTB_ENVASAMENTOOPE_FORNECEDOR: TIntegerField
      FieldName = 'OPE_FORNECEDOR'
      Origin = 'OPE_FORNECEDOR'
    end
    object fdqryTB_ENVASAMENTOOPE_LOTE: TStringField
      Alignment = taCenter
      FieldName = 'OPE_LOTE'
      Origin = 'OPE_LOTE'
      EditMask = '000000;1;_'
    end
    object fdqryTB_ENVASAMENTOOPE_CODIGO_BARRAS: TStringField
      FieldName = 'OPE_CODIGO_BARRAS'
      Origin = 'OPE_CODIGO_BARRAS'
      Size = 100
    end
  end
  object dsTB_ENVASAMENTO: TDataSource
    DataSet = fdqryTB_ENVASAMENTO
    Left = 276
    Top = 535
  end
  object ACBrETQ: TACBrETQ
    Unidade = etqMilimetros
    Porta = 'LPT1'
    Ativo = False
    Device.HandShake = hsRTS_CTS
    Device.HardFlow = True
    Device.SendBytesCount = 300
    Device.SendBytesInterval = 300
    Left = 480
    Top = 18
  end
  object dsETIQUETA_ENVASAMENTO: TDataSource
    AutoEdit = False
    DataSet = fdqryETIQUETA_ENVASAMENTO
    Left = 511
    Top = 544
  end
  object fdqryETIQUETA_ENVASAMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrdemProducao
    SQL.Strings = (
      'select '
      '    tb_ordem_producao_envasamento.ope_empresa,'
      '    tb_ordem_producao_envasamento.ope_ordem_producao,'
      '    tb_ordem_producao_envasamento.ope_sequencia,'
      '    tb_ordem_producao_envasamento.ope_quantidade,'
      '    tb_ordem_producao_envasamento.ope_dt_emissao,'
      '    tb_ordem_producao_envasamento.ope_colaborador,'
      '    tb_ordem_producao_envasamento.ope_valor_unitario,'
      '    tb_ordem_producao_envasamento.ope_valor_total,'
      '    tb_ordem_producao_envasamento.ope_produto,'
      '    tb_ordem_producao_envasamento.ope_produto_envasamento,'
      '    tb_ordem_producao_envasamento.ope_unidade,'
      '    tb_ordem_producao_envasamento.ope_tipo_produto,'
      '    tb_ordem_producao_envasamento.ope_fornecedor,'
      '    tb_ordem_producao_envasamento.ope_lote,'
      '    tb_ordem_producao_envasamento.ope_codigo_barras,'
      '    tb_produto.prd_descricao,'
      '    tb_produto_envasamento.prde_quantidade'
      'from tb_ordem_producao_envasamento'
      
        '   left outer join tb_produto_envasamento on (tb_ordem_producao_' +
        'envasamento.ope_empresa = tb_produto_envasamento.prde_empresa) a' +
        'nd (tb_ordem_producao_envasamento.ope_produto_envasamento = tb_p' +
        'roduto_envasamento.prde_produto_envasamento)'
      
        '   left outer join tb_produto on (tb_produto_envasamento.prde_em' +
        'presa = tb_produto.prd_empresa) and (tb_produto_envasamento.prde' +
        '_produto_envasamento = tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_ordem_producao_envasamento.ope_empresa = :ope_empresa)'
      '   and '
      '      (tb_ordem_producao_envasamento.ope_produto = :ope_produto)'
      '   and '
      
        '      (tb_ordem_producao_envasamento.ope_ordem_producao = :ope_o' +
        'rdem_producao)'
      '   )'
      'order by tb_ordem_producao_envasamento.ope_ordem_producao desc')
    Left = 511
    Top = 480
    ParamData = <
      item
        Name = 'OPE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OPE_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'OPE_ORDEM_PRODUCAO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryETIQUETA_ENVASAMENTOOPE_EMPRESA: TIntegerField
      FieldName = 'OPE_EMPRESA'
      Origin = 'OPE_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryETIQUETA_ENVASAMENTOOPE_ORDEM_PRODUCAO: TIntegerField
      FieldName = 'OPE_ORDEM_PRODUCAO'
      Origin = 'OPE_ORDEM_PRODUCAO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryETIQUETA_ENVASAMENTOOPE_SEQUENCIA: TIntegerField
      FieldName = 'OPE_SEQUENCIA'
      Origin = 'OPE_SEQUENCIA'
      Required = True
    end
    object fdqryETIQUETA_ENVASAMENTOOPE_QUANTIDADE: TBCDField
      FieldName = 'OPE_QUANTIDADE'
      Origin = 'OPE_QUANTIDADE'
      Precision = 18
    end
    object fdqryETIQUETA_ENVASAMENTOOPE_DT_EMISSAO: TDateField
      FieldName = 'OPE_DT_EMISSAO'
      Origin = 'OPE_DT_EMISSAO'
    end
    object fdqryETIQUETA_ENVASAMENTOOPE_COLABORADOR: TIntegerField
      FieldName = 'OPE_COLABORADOR'
      Origin = 'OPE_COLABORADOR'
    end
    object fdqryETIQUETA_ENVASAMENTOOPE_VALOR_UNITARIO: TBCDField
      FieldName = 'OPE_VALOR_UNITARIO'
      Origin = 'OPE_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryETIQUETA_ENVASAMENTOOPE_VALOR_TOTAL: TBCDField
      FieldName = 'OPE_VALOR_TOTAL'
      Origin = 'OPE_VALOR_TOTAL'
      Precision = 18
    end
    object fdqryETIQUETA_ENVASAMENTOOPE_PRODUTO: TIntegerField
      FieldName = 'OPE_PRODUTO'
      Origin = 'OPE_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryETIQUETA_ENVASAMENTOOPE_PRODUTO_ENVASAMENTO: TIntegerField
      FieldName = 'OPE_PRODUTO_ENVASAMENTO'
      Origin = 'OPE_PRODUTO_ENVASAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryETIQUETA_ENVASAMENTOOPE_UNIDADE: TStringField
      FieldName = 'OPE_UNIDADE'
      Origin = 'OPE_UNIDADE'
      Size = 3
    end
    object fdqryETIQUETA_ENVASAMENTOOPE_TIPO_PRODUTO: TStringField
      FieldName = 'OPE_TIPO_PRODUTO'
      Origin = 'OPE_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryETIQUETA_ENVASAMENTOOPE_FORNECEDOR: TIntegerField
      FieldName = 'OPE_FORNECEDOR'
      Origin = 'OPE_FORNECEDOR'
    end
    object fdqryETIQUETA_ENVASAMENTOOPE_LOTE: TStringField
      FieldName = 'OPE_LOTE'
      Origin = 'OPE_LOTE'
    end
    object fdqryETIQUETA_ENVASAMENTOOPE_CODIGO_BARRAS: TStringField
      FieldName = 'OPE_CODIGO_BARRAS'
      Origin = 'OPE_CODIGO_BARRAS'
      Size = 100
    end
    object fdqryETIQUETA_ENVASAMENTOPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryETIQUETA_ENVASAMENTOPRDE_QUANTIDADE: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDE_QUANTIDADE'
      Origin = 'PRDE_QUANTIDADE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
  end
  object dsENVASAMENTO_OP_AUTOMATICA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_ENVASAMENTO_OP_AUTOMATICA
    Left = 735
    Top = 541
  end
  object fdqryLISTA_ENVASAMENTO_OP_AUTOMATICA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrdemProducao
    SQL.Strings = (
      'select '
      '    tb_ordem_producao_envasamento.ope_empresa,'
      '    tb_ordem_producao_envasamento.ope_ordem_producao,'
      '    tb_ordem_producao_envasamento.ope_produto_envasamento,'
      '    tb_ordem_producao_envasamento.ope_sequencia,'
      '    tb_ordem_producao_envasamento.ope_quantidade,'
      '    tb_ordem_producao_envasamento.ope_dt_emissao,'
      '    tb_ordem_producao_envasamento.ope_colaborador,'
      '    tb_ordem_producao_envasamento.ope_valor_unitario,'
      '    tb_ordem_producao_envasamento.ope_valor_total,'
      '    tb_ordem_producao_envasamento.ope_produto,'
      '    tb_ordem_producao_envasamento.ope_unidade,'
      '    tb_ordem_producao_envasamento.ope_tipo_produto,'
      '    tb_ordem_producao_envasamento.ope_fornecedor,'
      '    tb_ordem_producao_envasamento.ope_lote,'
      '    tb_ordem_producao_envasamento.ope_codigo_barras,'
      '    tb_produto_envasamento.prde_quantidade'
      'from tb_ordem_producao_envasamento'
      
        '   left outer join tb_produto_envasamento on (tb_ordem_producao_' +
        'envasamento.ope_empresa = tb_produto_envasamento.prde_empresa) a' +
        'nd (tb_ordem_producao_envasamento.ope_produto_envasamento = tb_p' +
        'roduto_envasamento.prde_produto_envasamento)'
      'where '
      '   ('
      '      (tb_ordem_producao_envasamento.ope_empresa = :ope_empresa)'
      '   and '
      
        '      (tb_ordem_producao_envasamento.ope_ordem_producao = :ope_o' +
        'rdem_producao)'
      '   )')
    Left = 735
    Top = 480
    ParamData = <
      item
        Name = 'OPE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OPE_ORDEM_PRODUCAO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_ENVASAMENTO_OP_AUTOMATICAOPE_EMPRESA: TIntegerField
      FieldName = 'OPE_EMPRESA'
      Origin = 'OPE_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ENVASAMENTO_OP_AUTOMATICAOPE_ORDEM_PRODUCAO: TIntegerField
      FieldName = 'OPE_ORDEM_PRODUCAO'
      Origin = 'OPE_ORDEM_PRODUCAO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ENVASAMENTO_OP_AUTOMATICAOPE_PRODUTO_ENVASAMENTO: TIntegerField
      FieldName = 'OPE_PRODUTO_ENVASAMENTO'
      Origin = 'OPE_PRODUTO_ENVASAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ENVASAMENTO_OP_AUTOMATICAOPE_SEQUENCIA: TIntegerField
      FieldName = 'OPE_SEQUENCIA'
      Origin = 'OPE_SEQUENCIA'
      Required = True
    end
    object fdqryLISTA_ENVASAMENTO_OP_AUTOMATICAOPE_QUANTIDADE: TBCDField
      FieldName = 'OPE_QUANTIDADE'
      Origin = 'OPE_QUANTIDADE'
      Precision = 18
    end
    object fdqryLISTA_ENVASAMENTO_OP_AUTOMATICAOPE_DT_EMISSAO: TDateField
      FieldName = 'OPE_DT_EMISSAO'
      Origin = 'OPE_DT_EMISSAO'
    end
    object fdqryLISTA_ENVASAMENTO_OP_AUTOMATICAOPE_COLABORADOR: TIntegerField
      FieldName = 'OPE_COLABORADOR'
      Origin = 'OPE_COLABORADOR'
    end
    object fdqryLISTA_ENVASAMENTO_OP_AUTOMATICAOPE_VALOR_UNITARIO: TBCDField
      FieldName = 'OPE_VALOR_UNITARIO'
      Origin = 'OPE_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryLISTA_ENVASAMENTO_OP_AUTOMATICAOPE_VALOR_TOTAL: TBCDField
      FieldName = 'OPE_VALOR_TOTAL'
      Origin = 'OPE_VALOR_TOTAL'
      Precision = 18
    end
    object fdqryLISTA_ENVASAMENTO_OP_AUTOMATICAOPE_PRODUTO: TIntegerField
      FieldName = 'OPE_PRODUTO'
      Origin = 'OPE_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ENVASAMENTO_OP_AUTOMATICAOPE_UNIDADE: TStringField
      FieldName = 'OPE_UNIDADE'
      Origin = 'OPE_UNIDADE'
      Size = 3
    end
    object fdqryLISTA_ENVASAMENTO_OP_AUTOMATICAOPE_TIPO_PRODUTO: TStringField
      FieldName = 'OPE_TIPO_PRODUTO'
      Origin = 'OPE_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryLISTA_ENVASAMENTO_OP_AUTOMATICAOPE_FORNECEDOR: TIntegerField
      FieldName = 'OPE_FORNECEDOR'
      Origin = 'OPE_FORNECEDOR'
    end
    object fdqryLISTA_ENVASAMENTO_OP_AUTOMATICAOPE_LOTE: TStringField
      FieldName = 'OPE_LOTE'
      Origin = 'OPE_LOTE'
    end
    object fdqryLISTA_ENVASAMENTO_OP_AUTOMATICAOPE_CODIGO_BARRAS: TStringField
      FieldName = 'OPE_CODIGO_BARRAS'
      Origin = 'OPE_CODIGO_BARRAS'
      Size = 100
    end
    object fdqryLISTA_ENVASAMENTO_OP_AUTOMATICAPRDE_QUANTIDADE: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDE_QUANTIDADE'
      Origin = 'PRDE_QUANTIDADE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
  end
  object fdqryLISTA_OP_AUTOMATICA: TFDQuery
    OnCalcFields = fdqryTB_ORDEM_PRODUCAOCalcFields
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
      '    tb_ordem_producao.op_valor_total,'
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
      '    tb_ordem_producao.op_seq_lote,'
      '    tb_ordem_producao.op_qtd_total_envasado,'
      '    tb_ordem_producao.op_restante_a_envasar,'
      '    tb_ordem_producao.op_observacao'
      'from tb_ordem_producao'
      'where '
      '   ('
      '      (tb_ordem_producao.op_empresa = :op_empresa)'
      '      and'
      '      (tb_ordem_producao.op_id = :op_id)'
      '   )')
    Left = 964
    Top = 480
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
    object fdqryLISTA_OP_AUTOMATICAOP_EMPRESA: TIntegerField
      FieldName = 'OP_EMPRESA'
      Origin = 'OP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_OP_AUTOMATICAOP_ID: TIntegerField
      FieldName = 'OP_ID'
      Origin = 'OP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_OP_AUTOMATICAOP_NR_CONTROLE: TStringField
      FieldName = 'OP_NR_CONTROLE'
      Origin = 'OP_NR_CONTROLE'
    end
    object fdqryLISTA_OP_AUTOMATICAOP_PRODUTO: TIntegerField
      FieldName = 'OP_PRODUTO'
      Origin = 'OP_PRODUTO'
    end
    object fdqryLISTA_OP_AUTOMATICAOP_DESCRICAO: TStringField
      FieldName = 'OP_DESCRICAO'
      Origin = 'OP_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_OP_AUTOMATICAOP_DT_EMISSAO: TDateField
      FieldName = 'OP_DT_EMISSAO'
      Origin = 'OP_DT_EMISSAO'
    end
    object fdqryLISTA_OP_AUTOMATICAOP_QUANTIDADE: TBCDField
      FieldName = 'OP_QUANTIDADE'
      Origin = 'OP_QUANTIDADE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_OP_AUTOMATICAOP_VALOR_TOTAL: TBCDField
      FieldName = 'OP_VALOR_TOTAL'
      Origin = 'OP_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_OP_AUTOMATICAOP_STATUS: TStringField
      FieldName = 'OP_STATUS'
      Origin = 'OP_STATUS'
      Size = 1
    end
    object fdqryLISTA_OP_AUTOMATICAOP_ORIGEM: TStringField
      FieldName = 'OP_ORIGEM'
      Origin = 'OP_ORIGEM'
      Size = 10
    end
    object fdqryLISTA_OP_AUTOMATICAOP_ID_ORIGEM: TIntegerField
      FieldName = 'OP_ID_ORIGEM'
      Origin = 'OP_ID_ORIGEM'
    end
    object fdqryLISTA_OP_AUTOMATICAOP_USUARIO: TIntegerField
      FieldName = 'OP_USUARIO'
      Origin = 'OP_USUARIO'
    end
    object fdqryLISTA_OP_AUTOMATICAOP_COLABORADOR: TIntegerField
      FieldName = 'OP_COLABORADOR'
      Origin = 'OP_COLABORADOR'
    end
    object fdqryLISTA_OP_AUTOMATICAOP_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'OP_DT_LANCAMENTO'
      Origin = 'OP_DT_LANCAMENTO'
    end
    object fdqryLISTA_OP_AUTOMATICAOP_DT_PRODUCAO: TDateField
      FieldName = 'OP_DT_PRODUCAO'
      Origin = 'OP_DT_PRODUCAO'
    end
    object fdqryLISTA_OP_AUTOMATICAOP_TIPO_PRODUTO: TStringField
      FieldName = 'OP_TIPO_PRODUTO'
      Origin = 'OP_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryLISTA_OP_AUTOMATICAOP_UNIDADE: TStringField
      FieldName = 'OP_UNIDADE'
      Origin = 'OP_UNIDADE'
      Size = 3
    end
    object fdqryLISTA_OP_AUTOMATICAOP_SEQ_ORIGEM: TIntegerField
      FieldName = 'OP_SEQ_ORIGEM'
      Origin = 'OP_SEQ_ORIGEM'
    end
    object fdqryLISTA_OP_AUTOMATICAOP_SEQ_LOTE: TIntegerField
      FieldName = 'OP_SEQ_LOTE'
      Origin = 'OP_SEQ_LOTE'
    end
    object fdqryLISTA_OP_AUTOMATICAOP_QTD_TOTAL_ENVASADO: TBCDField
      FieldName = 'OP_QTD_TOTAL_ENVASADO'
      Origin = 'OP_QTD_TOTAL_ENVASADO'
      Precision = 18
    end
    object fdqryLISTA_OP_AUTOMATICAOP_RESTANTE_A_ENVASAR: TBCDField
      FieldName = 'OP_RESTANTE_A_ENVASAR'
      Origin = 'OP_RESTANTE_A_ENVASAR'
      Precision = 18
    end
    object fdqryLISTA_OP_AUTOMATICAOP_OBSERVACAO: TStringField
      FieldName = 'OP_OBSERVACAO'
      Origin = 'OP_OBSERVACAO'
      Size = 2000
    end
  end
  object dsLISTA_OP_AUTOMATICA: TDataSource
    DataSet = fdqryLISTA_OP_AUTOMATICA
    Left = 964
    Top = 543
  end
  object fdqryLISTA_ORDEM_PROD_ENVASA_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrdemProducao
    SQL.Strings = (
      'select '
      '    tb_ordem_prod_envasa_item.opei_empresa,'
      '    tb_ordem_prod_envasa_item.opei_ordem_producao,'
      '    tb_ordem_prod_envasa_item.opei_sequencia,'
      '    tb_ordem_prod_envasa_item.opei_quantidade,'
      '    tb_ordem_prod_envasa_item.opei_dt_emissao,'
      '    tb_ordem_prod_envasa_item.opei_colaborador,'
      '    tb_ordem_prod_envasa_item.opei_valor_unitario,'
      '    tb_ordem_prod_envasa_item.opei_valor_total,'
      '    tb_ordem_prod_envasa_item.opei_produto,'
      '    tb_ordem_prod_envasa_item.opei_produto_envasa,'
      '    tb_ordem_prod_envasa_item.opei_fornecedor,'
      '    tb_ordem_prod_envasa_item.opei_lote,'
      '    tb_produto.prd_descricao,'
      '    tb_ordem_prod_envasa_item.opei_unidade,'
      '    tb_ordem_prod_envasa_item.opei_tipo_produto,'
      '    tb_colaborador.col_nome'
      ''
      'from tb_ordem_prod_envasa_item'
      ''
      
        '   left outer join tb_produto on (tb_ordem_prod_envasa_item.opei' +
        '_empresa = tb_produto.prd_empresa) and (tb_ordem_prod_envasa_ite' +
        'm.opei_produto = tb_produto.prd_id)'
      
        '   left outer join tb_colaborador on (tb_ordem_prod_envasa_item.' +
        'opei_colaborador = tb_colaborador.col_id)'
      'where'
      '   ( '
      '      (tb_ordem_prod_envasa_item.opei_empresa = :opei_empresa)'
      '   and '
      
        '      (tb_ordem_prod_envasa_item.opei_ordem_producao = :opei_ord' +
        'em_producao)'
      '   and '
      '      (tb_ordem_prod_envasa_item.opei_produto = :opei_produto)'
      '  '
      '   )'
      ''
      '   order by tb_produto.prd_descricao')
    Left = 93
    Top = 276
    ParamData = <
      item
        Name = 'OPEI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OPEI_ORDEM_PRODUCAO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'OPEI_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_ORDEM_PROD_ENVASA_ITEMOPEI_EMPRESA: TIntegerField
      FieldName = 'OPEI_EMPRESA'
      Origin = 'OPEI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORDEM_PROD_ENVASA_ITEMOPEI_ORDEM_PRODUCAO: TIntegerField
      FieldName = 'OPEI_ORDEM_PRODUCAO'
      Origin = 'OPEI_ORDEM_PRODUCAO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORDEM_PROD_ENVASA_ITEMOPEI_SEQUENCIA: TIntegerField
      FieldName = 'OPEI_SEQUENCIA'
      Origin = 'OPEI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORDEM_PROD_ENVASA_ITEMOPEI_QUANTIDADE: TBCDField
      FieldName = 'OPEI_QUANTIDADE'
      Origin = 'OPEI_QUANTIDADE'
      Precision = 18
    end
    object fdqryLISTA_ORDEM_PROD_ENVASA_ITEMOPEI_DT_EMISSAO: TDateField
      FieldName = 'OPEI_DT_EMISSAO'
      Origin = 'OPEI_DT_EMISSAO'
    end
    object fdqryLISTA_ORDEM_PROD_ENVASA_ITEMOPEI_COLABORADOR: TIntegerField
      FieldName = 'OPEI_COLABORADOR'
      Origin = 'OPEI_COLABORADOR'
    end
    object fdqryLISTA_ORDEM_PROD_ENVASA_ITEMOPEI_VALOR_UNITARIO: TBCDField
      FieldName = 'OPEI_VALOR_UNITARIO'
      Origin = 'OPEI_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryLISTA_ORDEM_PROD_ENVASA_ITEMOPEI_VALOR_TOTAL: TBCDField
      FieldName = 'OPEI_VALOR_TOTAL'
      Origin = 'OPEI_VALOR_TOTAL'
      Precision = 18
    end
    object fdqryLISTA_ORDEM_PROD_ENVASA_ITEMOPEI_PRODUTO: TIntegerField
      FieldName = 'OPEI_PRODUTO'
      Origin = 'OPEI_PRODUTO'
    end
    object fdqryLISTA_ORDEM_PROD_ENVASA_ITEMOPEI_FORNECEDOR: TIntegerField
      FieldName = 'OPEI_FORNECEDOR'
      Origin = 'OPEI_FORNECEDOR'
    end
    object fdqryLISTA_ORDEM_PROD_ENVASA_ITEMOPEI_LOTE: TStringField
      FieldName = 'OPEI_LOTE'
      Origin = 'OPEI_LOTE'
    end
    object fdqryLISTA_ORDEM_PROD_ENVASA_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ORDEM_PROD_ENVASA_ITEMOPEI_UNIDADE: TStringField
      FieldName = 'OPEI_UNIDADE'
      Origin = 'OPEI_UNIDADE'
      Size = 3
    end
    object fdqryLISTA_ORDEM_PROD_ENVASA_ITEMOPEI_TIPO_PRODUTO: TStringField
      FieldName = 'OPEI_TIPO_PRODUTO'
      Origin = 'OPEI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryLISTA_ORDEM_PROD_ENVASA_ITEMCOL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'COL_NOME'
      Origin = 'COL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ORDEM_PROD_ENVASA_ITEMOPEI_PRODUTO_ENVASA: TIntegerField
      FieldName = 'OPEI_PRODUTO_ENVASA'
      Origin = 'OPEI_PRODUTO_ENVASA'
    end
  end
  object dsLISTA_ORDEM_PROD_ENVASA_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_ORDEM_PROD_ENVASA_ITEM
    Left = 93
    Top = 322
  end
  object fdqryTB_ORDEM_PROD_ENVASA_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrdemProducao
    SQL.Strings = (
      'select '
      '    tb_ordem_prod_envasa_item.opei_empresa,'
      '    tb_ordem_prod_envasa_item.opei_ordem_producao,'
      '    tb_ordem_prod_envasa_item.opei_sequencia,'
      '    tb_ordem_prod_envasa_item.opei_quantidade,'
      '    tb_ordem_prod_envasa_item.opei_dt_emissao,'
      '    tb_ordem_prod_envasa_item.opei_colaborador,'
      '    tb_ordem_prod_envasa_item.opei_valor_unitario,'
      '    tb_ordem_prod_envasa_item.opei_valor_total,'
      '    tb_ordem_prod_envasa_item.opei_produto, '
      '    tb_ordem_prod_envasa_item.opei_produto_envasa,'
      '    tb_ordem_prod_envasa_item.opei_fornecedor,'
      '    tb_ordem_prod_envasa_item.opei_lote,   '
      '    tb_ordem_prod_envasa_item.opei_unidade,'
      '    tb_ordem_prod_envasa_item.opei_codigo_barras,'
      '    tb_ordem_prod_envasa_item.opei_tipo_produto'
      'from tb_ordem_prod_envasa_item'
      'where '
      '   ('
      '      (tb_ordem_prod_envasa_item.opei_empresa = :opei_empresa)'
      '   and '
      
        '      (tb_ordem_prod_envasa_item.opei_ordem_producao = :opei_ord' +
        'em_producao)'
      '   and '
      
        '      (tb_ordem_prod_envasa_item.opei_sequencia = :opei_sequenci' +
        'a)'
      '   )'
      ' ')
    Left = 306
    Top = 274
    ParamData = <
      item
        Name = 'OPEI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OPEI_ORDEM_PRODUCAO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'OPEI_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_EMPRESA: TIntegerField
      FieldName = 'OPEI_EMPRESA'
      Origin = 'OPEI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_ORDEM_PRODUCAO: TIntegerField
      FieldName = 'OPEI_ORDEM_PRODUCAO'
      Origin = 'OPEI_ORDEM_PRODUCAO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_SEQUENCIA: TIntegerField
      FieldName = 'OPEI_SEQUENCIA'
      Origin = 'OPEI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_QUANTIDADE: TBCDField
      FieldName = 'OPEI_QUANTIDADE'
      Origin = 'OPEI_QUANTIDADE'
      Precision = 18
    end
    object fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_DT_EMISSAO: TDateField
      FieldName = 'OPEI_DT_EMISSAO'
      Origin = 'OPEI_DT_EMISSAO'
    end
    object fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_COLABORADOR: TIntegerField
      FieldName = 'OPEI_COLABORADOR'
      Origin = 'OPEI_COLABORADOR'
    end
    object fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_VALOR_UNITARIO: TBCDField
      FieldName = 'OPEI_VALOR_UNITARIO'
      Origin = 'OPEI_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_VALOR_TOTAL: TBCDField
      FieldName = 'OPEI_VALOR_TOTAL'
      Origin = 'OPEI_VALOR_TOTAL'
      Precision = 18
    end
    object fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_PRODUTO: TIntegerField
      FieldName = 'OPEI_PRODUTO'
      Origin = 'OPEI_PRODUTO'
    end
    object fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_FORNECEDOR: TIntegerField
      FieldName = 'OPEI_FORNECEDOR'
      Origin = 'OPEI_FORNECEDOR'
    end
    object fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_LOTE: TStringField
      FieldName = 'OPEI_LOTE'
      Origin = 'OPEI_LOTE'
    end
    object fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_UNIDADE: TStringField
      FieldName = 'OPEI_UNIDADE'
      Origin = 'OPEI_UNIDADE'
      Size = 3
    end
    object fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_CODIGO_BARRAS: TStringField
      FieldName = 'OPEI_CODIGO_BARRAS'
      Origin = 'OPEI_CODIGO_BARRAS'
      Size = 100
    end
    object fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_TIPO_PRODUTO: TStringField
      FieldName = 'OPEI_TIPO_PRODUTO'
      Origin = 'OPEI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_PRODUTO_ENVASA: TIntegerField
      FieldName = 'OPEI_PRODUTO_ENVASA'
      Origin = 'OPEI_PRODUTO_ENVASA'
    end
  end
  object dsTB_ORDEM_PROD_ENVASA_ITEM: TDataSource
    DataSet = fdqryTB_ORDEM_PROD_ENVASA_ITEM
    Left = 306
    Top = 320
  end
end
