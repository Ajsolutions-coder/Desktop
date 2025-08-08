object DMMovProduto: TDMMovProduto
  OldCreateOrder = False
  Height = 472
  Width = 919
  object fdtrnsMovProduto: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 32
  end
  object fdqryLISTA_MOV_PRODUTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsMovProduto
    SQL.Strings = (
      '   select'
      '    tb_mov_produto.mvp_empresa,'
      '    tb_mov_produto.mvp_id,'
      '    tb_mov_produto.mvp_dt_emissao,'
      '    tb_mov_produto.mvp_dt_lancamento,'
      '    tb_mov_produto.mvp_usuario,'
      '    tb_mov_produto.mvp_tipo,'
      '    tb_mov_produto.mvp_valor_entrada,'
      '    tb_mov_produto.mvp_valor_saida,'
      '    tb_mov_produto.mvp_valor_diferenca,'
      '    tb_mov_produto.mvp_observacao,'
      '    case tb_mov_produto.mvp_status'
      '      when '#39'A'#39' then '#39'ATIVO'#39
      '      when '#39'C'#39' then '#39'CANCELADO'#39
      '    end as mvp_status,'
      '    case tb_mov_produto.mvp_destinatario'
      '      when '#39'C'#39' then '#39'CLIENTE'#39
      '      when '#39'F'#39' then '#39'FORNECEDOR'#39
      '      when '#39'O'#39' then '#39'COMISSIONADO'#39
      '    end as mvp_destinatario,'
      '    tb_mov_produto.mvp_dest_id,'
      '    tb_mov_produto.mvp_dest_nome,'
      '    tb_mov_produto_tipo.mvpt_descricao'
      'from tb_mov_produto'
      
        '   left outer join tb_mov_produto_tipo on (tb_mov_produto.mvp_em' +
        'presa = tb_mov_produto_tipo.mvpt_empresa) and (tb_mov_produto.mv' +
        'p_tipo = tb_mov_produto_tipo.mvpt_id)'
      'where '
      '   ('
      '      (tb_mov_produto.mvp_empresa = :mvp_empresa)'
      '   and '
      '      (tb_mov_produto.mvp_dt_emissao = :mvp_dt_emissao)'
      '   )')
    Left = 80
    Top = 112
    ParamData = <
      item
        Name = 'MVP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MVP_DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_MOV_PRODUTOMVP_EMPRESA: TIntegerField
      FieldName = 'MVP_EMPRESA'
      Origin = 'MVP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MOV_PRODUTOMVP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'MVP_ID'
      Origin = 'MVP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MOV_PRODUTOMVP_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'MVP_DT_EMISSAO'
      Origin = 'MVP_DT_EMISSAO'
    end
    object fdqryLISTA_MOV_PRODUTOMVP_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'MVP_DT_LANCAMENTO'
      Origin = 'MVP_DT_LANCAMENTO'
    end
    object fdqryLISTA_MOV_PRODUTOMVP_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'MVP_USUARIO'
      Origin = 'MVP_USUARIO'
    end
    object fdqryLISTA_MOV_PRODUTOMVP_VALOR_ENTRADA: TBCDField
      DisplayLabel = 'Valor Entrada'
      FieldName = 'MVP_VALOR_ENTRADA'
      Origin = 'MVP_VALOR_ENTRADA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_MOV_PRODUTOMVP_VALOR_SAIDA: TBCDField
      DisplayLabel = 'Valor Sa'#237'da'
      FieldName = 'MVP_VALOR_SAIDA'
      Origin = 'MVP_VALOR_SAIDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_MOV_PRODUTOMVP_VALOR_DIFERENCA: TBCDField
      DisplayLabel = 'Valor Diferen'#231'a'
      FieldName = 'MVP_VALOR_DIFERENCA'
      Origin = 'MVP_VALOR_DIFERENCA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_MOV_PRODUTOMVP_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'MVP_OBSERVACAO'
      Origin = 'MVP_OBSERVACAO'
      Size = 2000
    end
    object fdqryLISTA_MOV_PRODUTOMVP_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'MVP_STATUS'
      Origin = 'MVP_STATUS'
      Size = 1
    end
    object fdqryLISTA_MOV_PRODUTOMVP_TIPO: TIntegerField
      DisplayLabel = 'Tipo'
      FieldName = 'MVP_TIPO'
      Origin = 'MVP_TIPO'
    end
    object fdqryLISTA_MOV_PRODUTOMVPT_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'MVPT_DESCRICAO'
      Origin = 'MVPT_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryLISTA_MOV_PRODUTOMVP_DESTINATARIO: TStringField
      DisplayLabel = 'Destinat'#225'rio'
      FieldName = 'MVP_DESTINATARIO'
      Origin = 'MVP_DESTINATARIO'
      Size = 1
    end
    object fdqryLISTA_MOV_PRODUTOMVP_DEST_ID: TIntegerField
      DisplayLabel = 'C'#243'digo Dest.'
      FieldName = 'MVP_DEST_ID'
      Origin = 'MVP_DEST_ID'
    end
    object fdqryLISTA_MOV_PRODUTOMVP_DEST_NOME: TStringField
      DisplayLabel = 'Nome Destinat'#225'rio'
      FieldName = 'MVP_DEST_NOME'
      Origin = 'MVP_DEST_NOME'
      Size = 100
    end
  end
  object fdqryTB_MOV_PRODUTO: TFDQuery
    OnCalcFields = fdqryTB_MOV_PRODUTOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsMovProduto
    SQL.Strings = (
      'select '
      '    tb_mov_produto.mvp_empresa,'
      '    tb_mov_produto.mvp_id,'
      '    tb_mov_produto.mvp_status,'
      '    tb_mov_produto.mvp_dt_emissao,'
      '    tb_mov_produto.mvp_dt_lancamento,'
      '    tb_mov_produto.mvp_usuario,'
      '    tb_mov_produto.mvp_tipo,'
      '    tb_mov_produto.mvp_destinatario,'
      '    tb_mov_produto.mvp_dest_id,'
      '    tb_mov_produto.mvp_dest_nome,'
      '    tb_mov_produto.mvp_valor_entrada,'
      '    tb_mov_produto.mvp_valor_saida,'
      '    tb_mov_produto.mvp_valor_diferenca,'
      '    tb_mov_produto.mvp_observacao'
      'from tb_mov_produto'
      'where '
      '   ('
      '      (tb_mov_produto.mvp_empresa = :mvp_empresa)'
      '   and '
      '      (tb_mov_produto.mvp_id = :mvp_id)'
      '   )')
    Left = 256
    Top = 112
    ParamData = <
      item
        Name = 'MVP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MVP_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_MOV_PRODUTOMVP_EMPRESA: TIntegerField
      FieldName = 'MVP_EMPRESA'
      Origin = 'MVP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_MOV_PRODUTOMVP_ID: TIntegerField
      FieldName = 'MVP_ID'
      Origin = 'MVP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_MOV_PRODUTOMVP_DT_EMISSAO: TDateField
      FieldName = 'MVP_DT_EMISSAO'
      Origin = 'MVP_DT_EMISSAO'
    end
    object fdqryTB_MOV_PRODUTOMVP_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'MVP_DT_LANCAMENTO'
      Origin = 'MVP_DT_LANCAMENTO'
    end
    object fdqryTB_MOV_PRODUTOMVP_USUARIO: TIntegerField
      FieldName = 'MVP_USUARIO'
      Origin = 'MVP_USUARIO'
    end
    object fdqryTB_MOV_PRODUTOMVP_VALOR_ENTRADA: TBCDField
      FieldName = 'MVP_VALOR_ENTRADA'
      Origin = 'MVP_VALOR_ENTRADA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_MOV_PRODUTOMVP_VALOR_SAIDA: TBCDField
      FieldName = 'MVP_VALOR_SAIDA'
      Origin = 'MVP_VALOR_SAIDA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_MOV_PRODUTOMVP_VALOR_DIFERENCA: TBCDField
      FieldName = 'MVP_VALOR_DIFERENCA'
      Origin = 'MVP_VALOR_DIFERENCA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_MOV_PRODUTOMVP_OBSERVACAO: TStringField
      FieldName = 'MVP_OBSERVACAO'
      Origin = 'MVP_OBSERVACAO'
      Size = 2000
    end
    object fdqryTB_MOV_PRODUTOMVP_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'MVP_STATUS'
      Origin = 'MVP_STATUS'
      Size = 1
    end
    object fdqryTB_MOV_PRODUTOFC_TOTAL_ENTRADAS: TCurrencyField
      DisplayLabel = 'Total Entradas'
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_ENTRADAS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_MOV_PRODUTOFC_TOTAL_SAIDAS: TCurrencyField
      DisplayLabel = 'Total Sa'#237'das'
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_SAIDAS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_MOV_PRODUTOMVP_DESTINATARIO: TStringField
      DisplayLabel = 'Destinat'#225'rio'
      FieldName = 'MVP_DESTINATARIO'
      Origin = 'MVP_DESTINATARIO'
      Size = 1
    end
    object fdqryTB_MOV_PRODUTOMVP_DEST_ID: TIntegerField
      DisplayLabel = 'C'#243'digo Destinat'#225'rio'
      FieldName = 'MVP_DEST_ID'
      Origin = 'MVP_DEST_ID'
    end
    object fdqryTB_MOV_PRODUTOMVP_DEST_NOME: TStringField
      DisplayLabel = 'Nome Destinat'#225'rio'
      FieldName = 'MVP_DEST_NOME'
      Origin = 'MVP_DEST_NOME'
      Size = 100
    end
    object fdqryTB_MOV_PRODUTOMVP_TIPO: TIntegerField
      DisplayLabel = 'Tipo'
      FieldName = 'MVP_TIPO'
      Origin = 'MVP_TIPO'
    end
  end
  object dsLISTA_MOV_PRODUTO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_MOV_PRODUTO
    Left = 80
    Top = 168
  end
  object dsTB_MOV_PRODUTO: TDataSource
    DataSet = fdqryTB_MOV_PRODUTO
    Left = 256
    Top = 168
  end
  object fdqryLISTA_MOV_PRODUTO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsMovProduto
    SQL.Strings = (
      'select '
      '    tb_mov_produto_item.mvpi_empresa,'
      '    tb_mov_produto_item.mvpi_mov_produto,'
      '    tb_mov_produto_item.mvpi_sequencia,'
      '    tb_mov_produto_item.mvpi_produto,'
      '    tb_mov_produto_item.mvpi_quantidade,'
      '    tb_mov_produto_item.mvpi_valor_unitario,'
      '    tb_mov_produto_item.mvpi_valor_total,'
      '    tb_mov_produto_item.mvpi_unidade,'
      '    tb_mov_produto_item.mvpi_dt_emissao,'
      '    tb_mov_produto_item.mvpi_tipo_mov,'
      '    tb_produto.prd_descricao'
      'from tb_mov_produto_item'
      
        '   left outer join tb_produto on (tb_mov_produto_item.mvpi_empre' +
        'sa = tb_produto.prd_empresa) and (tb_mov_produto_item.mvpi_produ' +
        'to = tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_mov_produto_item.mvpi_empresa = :mvpi_empresa)'
      '   and '
      '      (tb_mov_produto_item.mvpi_mov_produto = :mvpi_mov_produto)'
      '   )'
      'order by tb_mov_produto_item.mvpi_sequencia')
    Left = 80
    Top = 232
    ParamData = <
      item
        Name = 'MVPI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MVPI_MOV_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_MOV_PRODUTO_ITEMMVPI_EMPRESA: TIntegerField
      FieldName = 'MVPI_EMPRESA'
      Origin = 'MVPI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MOV_PRODUTO_ITEMMVPI_MOV_PRODUTO: TIntegerField
      FieldName = 'MVPI_MOV_PRODUTO'
      Origin = 'MVPI_MOV_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MOV_PRODUTO_ITEMMVPI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'MVPI_SEQUENCIA'
      Origin = 'MVPI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MOV_PRODUTO_ITEMMVPI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'MVPI_PRODUTO'
      Origin = 'MVPI_PRODUTO'
    end
    object fdqryLISTA_MOV_PRODUTO_ITEMMVPI_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'MVPI_QUANTIDADE'
      Origin = 'MVPI_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_MOV_PRODUTO_ITEMMVPI_VALOR_UNITARIO: TBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'MVPI_VALOR_UNITARIO'
      Origin = 'MVPI_VALOR_UNITARIO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_MOV_PRODUTO_ITEMMVPI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'MVPI_VALOR_TOTAL'
      Origin = 'MVPI_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_MOV_PRODUTO_ITEMMVPI_UNIDADE: TStringField
      DisplayLabel = 'UN'
      FieldName = 'MVPI_UNIDADE'
      Origin = 'MVPI_UNIDADE'
      Size = 3
    end
    object fdqryLISTA_MOV_PRODUTO_ITEMMVPI_TIPO_MOV: TStringField
      DisplayLabel = 'Tipo Mov.'
      FieldName = 'MVPI_TIPO_MOV'
      Origin = 'MVPI_TIPO_MOV'
      Size = 1
    end
    object fdqryLISTA_MOV_PRODUTO_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_MOV_PRODUTO_ITEMMVPI_DT_EMISSAO: TDateField
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'MVPI_DT_EMISSAO'
      Origin = 'MVPI_DT_EMISSAO'
    end
  end
  object fdqryTB_MOV_PRODUTO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsMovProduto
    SQL.Strings = (
      'select '
      '    tb_mov_produto_item.mvpi_empresa,'
      '    tb_mov_produto_item.mvpi_mov_produto,'
      '    tb_mov_produto_item.mvpi_sequencia,'
      '    tb_mov_produto_item.mvpi_produto,'
      '    tb_mov_produto_item.mvpi_quantidade,'
      '    tb_mov_produto_item.mvpi_valor_unitario,'
      '    tb_mov_produto_item.mvpi_valor_total,'
      '    tb_mov_produto_item.mvpi_unidade,'
      '    tb_mov_produto_item.mvpi_tipo_mov,'
      '    tb_mov_produto_item.mvpi_dt_emissao,'
      '    tb_mov_produto_item.mvpi_observacao'
      'from tb_mov_produto_item'
      'where '
      '   ('
      '      (tb_mov_produto_item.mvpi_empresa = :mvpi_empresa)'
      '   and '
      '      (tb_mov_produto_item.mvpi_mov_produto = :mvpi_mov_produto)'
      'and '
      '      (tb_mov_produto_item.mvpi_sequencia = :mvpi_sequencia)'
      '   )')
    Left = 256
    Top = 232
    ParamData = <
      item
        Name = 'MVPI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MVPI_MOV_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'MVPI_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_MOV_PRODUTO_ITEMMVPI_EMPRESA: TIntegerField
      FieldName = 'MVPI_EMPRESA'
      Origin = 'MVPI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_MOV_PRODUTO_ITEMMVPI_MOV_PRODUTO: TIntegerField
      FieldName = 'MVPI_MOV_PRODUTO'
      Origin = 'MVPI_MOV_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_MOV_PRODUTO_ITEMMVPI_SEQUENCIA: TIntegerField
      FieldName = 'MVPI_SEQUENCIA'
      Origin = 'MVPI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_MOV_PRODUTO_ITEMMVPI_PRODUTO: TIntegerField
      FieldName = 'MVPI_PRODUTO'
      Origin = 'MVPI_PRODUTO'
    end
    object fdqryTB_MOV_PRODUTO_ITEMMVPI_QUANTIDADE: TBCDField
      FieldName = 'MVPI_QUANTIDADE'
      Origin = 'MVPI_QUANTIDADE'
      Precision = 18
    end
    object fdqryTB_MOV_PRODUTO_ITEMMVPI_VALOR_UNITARIO: TBCDField
      FieldName = 'MVPI_VALOR_UNITARIO'
      Origin = 'MVPI_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryTB_MOV_PRODUTO_ITEMMVPI_VALOR_TOTAL: TBCDField
      FieldName = 'MVPI_VALOR_TOTAL'
      Origin = 'MVPI_VALOR_TOTAL'
      Precision = 18
    end
    object fdqryTB_MOV_PRODUTO_ITEMMVPI_UNIDADE: TStringField
      FieldName = 'MVPI_UNIDADE'
      Origin = 'MVPI_UNIDADE'
      Size = 3
    end
    object fdqryTB_MOV_PRODUTO_ITEMMVPI_TIPO_MOV: TStringField
      FieldName = 'MVPI_TIPO_MOV'
      Origin = 'MVPI_TIPO_MOV'
      Size = 1
    end
    object fdqryTB_MOV_PRODUTO_ITEMMVPI_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'MVPI_OBSERVACAO'
      Origin = 'MVPI_OBSERVACAO'
      Size = 2000
    end
    object fdqryTB_MOV_PRODUTO_ITEMMVPI_DT_EMISSAO: TDateField
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'MVPI_DT_EMISSAO'
      Origin = 'MVPI_DT_EMISSAO'
    end
  end
  object dsLISTA_MOV_PRODUTO_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_MOV_PRODUTO_ITEM
    Left = 80
    Top = 288
  end
  object dsTB_MOV_PRODUTO_ITEM: TDataSource
    DataSet = fdqryTB_MOV_PRODUTO_ITEM
    Left = 256
    Top = 288
  end
  object fdqryREL_MOV_PRODUTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsMovProduto
    SQL.Strings = (
      'select'
      '    tb_mov_produto.mvp_empresa,'
      '    tb_mov_produto.mvp_id,'
      '    tb_mov_produto.mvp_dt_emissao,'
      '    tb_mov_produto.mvp_dt_lancamento,'
      '    tb_mov_produto.mvp_usuario,'
      '    tb_mov_produto.mvp_tipo,'
      '    tb_mov_produto.mvp_valor_entrada,'
      '    tb_mov_produto.mvp_valor_saida,'
      '    tb_mov_produto.mvp_valor_diferenca,'
      '    tb_mov_produto.mvp_observacao,'
      '    case tb_mov_produto.mvp_status'
      '      when '#39'A'#39' then '#39'ATIVO'#39
      '      when '#39'C'#39' then '#39'CANCELADO'#39
      '    end as mvp_status,'
      '    case tb_mov_produto.mvp_destinatario'
      '      when '#39'C'#39' then '#39'CLIENTE'#39
      '      when '#39'F'#39' then '#39'FORNECEDOR'#39
      '      when '#39'O'#39' then '#39'COMISSIONADO'#39
      '    end as mvp_destinatario,'
      '    tb_mov_produto.mvp_dest_id,'
      '    tb_mov_produto.mvp_dest_nome,'
      '    tb_mov_produto_tipo.mvpt_descricao,'
      
        '    (tb_mov_produto.mvp_empresa || tb_mov_produto.mvp_id) as mvp' +
        '_filtro'
      'from tb_mov_produto'
      
        '   left outer join tb_mov_produto_tipo on (tb_mov_produto.mvp_em' +
        'presa = tb_mov_produto_tipo.mvpt_empresa) and (tb_mov_produto.mv' +
        'p_tipo = tb_mov_produto_tipo.mvpt_id)'
      'where '
      '   ('
      '      (tb_mov_produto.mvp_empresa = :mvp_empresa)'
      '   and '
      '      (tb_mov_produto.mvp_id = :mvp_id)'
      '   )'
      '')
    Left = 456
    Top = 24
    ParamData = <
      item
        Name = 'MVP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MVP_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryREL_MOV_PRODUTOMVP_EMPRESA: TIntegerField
      FieldName = 'MVP_EMPRESA'
      Origin = 'MVP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_MOV_PRODUTOMVP_ID: TIntegerField
      FieldName = 'MVP_ID'
      Origin = 'MVP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_MOV_PRODUTOMVP_DT_EMISSAO: TDateField
      FieldName = 'MVP_DT_EMISSAO'
      Origin = 'MVP_DT_EMISSAO'
    end
    object fdqryREL_MOV_PRODUTOMVP_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'MVP_DT_LANCAMENTO'
      Origin = 'MVP_DT_LANCAMENTO'
    end
    object fdqryREL_MOV_PRODUTOMVP_USUARIO: TIntegerField
      FieldName = 'MVP_USUARIO'
      Origin = 'MVP_USUARIO'
    end
    object fdqryREL_MOV_PRODUTOMVP_TIPO: TIntegerField
      FieldName = 'MVP_TIPO'
      Origin = 'MVP_TIPO'
    end
    object fdqryREL_MOV_PRODUTOMVP_VALOR_ENTRADA: TBCDField
      FieldName = 'MVP_VALOR_ENTRADA'
      Origin = 'MVP_VALOR_ENTRADA'
      Precision = 18
      Size = 2
    end
    object fdqryREL_MOV_PRODUTOMVP_VALOR_SAIDA: TBCDField
      FieldName = 'MVP_VALOR_SAIDA'
      Origin = 'MVP_VALOR_SAIDA'
      Precision = 18
      Size = 2
    end
    object fdqryREL_MOV_PRODUTOMVP_VALOR_DIFERENCA: TBCDField
      FieldName = 'MVP_VALOR_DIFERENCA'
      Origin = 'MVP_VALOR_DIFERENCA'
      Precision = 18
      Size = 2
    end
    object fdqryREL_MOV_PRODUTOMVP_OBSERVACAO: TStringField
      FieldName = 'MVP_OBSERVACAO'
      Origin = 'MVP_OBSERVACAO'
      Size = 2000
    end
    object fdqryREL_MOV_PRODUTOMVP_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'MVP_STATUS'
      Origin = 'MVP_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 9
    end
    object fdqryREL_MOV_PRODUTOMVP_DESTINATARIO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'MVP_DESTINATARIO'
      Origin = 'MVP_DESTINATARIO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 12
    end
    object fdqryREL_MOV_PRODUTOMVP_DEST_ID: TIntegerField
      FieldName = 'MVP_DEST_ID'
      Origin = 'MVP_DEST_ID'
    end
    object fdqryREL_MOV_PRODUTOMVP_DEST_NOME: TStringField
      FieldName = 'MVP_DEST_NOME'
      Origin = 'MVP_DEST_NOME'
      Size = 100
    end
    object fdqryREL_MOV_PRODUTOMVPT_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'MVPT_DESCRICAO'
      Origin = 'MVPT_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryREL_MOV_PRODUTOMVP_FILTRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'MVP_FILTRO'
      Origin = 'MVP_FILTRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 22
    end
  end
  object fdqryREL_MOV_PRODUTO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsMovProduto
    SQL.Strings = (
      'select '
      '    tb_mov_produto_item.mvpi_empresa,'
      '    tb_mov_produto_item.mvpi_mov_produto,'
      '    tb_mov_produto_item.mvpi_sequencia,'
      '    tb_mov_produto_item.mvpi_produto,'
      '    tb_mov_produto_item.mvpi_quantidade,'
      '    tb_mov_produto_item.mvpi_valor_unitario,'
      '    tb_mov_produto_item.mvpi_valor_total,'
      '    tb_mov_produto_item.mvpi_unidade,'
      '    tb_mov_produto_item.mvpi_dt_emissao,'
      '    case tb_mov_produto_item.mvpi_tipo_mov'
      '      when '#39'E'#39' then '#39'ENTRADA'#39
      '      when '#39'S'#39' then '#39'SA'#205'DA'#39
      '    end as mvpi_tipo_mov,'
      '    tb_mov_produto_item.mvpi_observacao,'
      '    tb_produto.prd_descricao,'
      
        '    (tb_mov_produto_item.mvpi_empresa || tb_mov_produto_item.mvp' +
        'i_mov_produto) as mvpi_filtro'
      'from tb_mov_produto_item'
      
        '   left outer join tb_mov_produto on (tb_mov_produto_item.mvpi_e' +
        'mpresa = tb_mov_produto.mvp_empresa) and (tb_mov_produto_item.mv' +
        'pi_mov_produto = tb_mov_produto.mvp_id)'
      
        '   left outer join tb_produto on (tb_mov_produto_item.mvpi_empre' +
        'sa = tb_produto.prd_empresa) and (tb_mov_produto_item.mvpi_produ' +
        'to = tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_mov_produto_item.mvpi_empresa = :mvpi_empresa)'
      '   and '
      
        '      (tb_mov_produto_item.mvpi_mov_produto = :mvpi_movimentacao' +
        ')'
      '   )')
    Left = 448
    Top = 88
    ParamData = <
      item
        Name = 'MVPI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MVPI_MOVIMENTACAO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryREL_MOV_PRODUTO_ITEMMVPI_EMPRESA: TIntegerField
      FieldName = 'MVPI_EMPRESA'
      Origin = 'MVPI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_MOV_PRODUTO_ITEMMVPI_MOV_PRODUTO: TIntegerField
      FieldName = 'MVPI_MOV_PRODUTO'
      Origin = 'MVPI_MOV_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_MOV_PRODUTO_ITEMMVPI_SEQUENCIA: TIntegerField
      FieldName = 'MVPI_SEQUENCIA'
      Origin = 'MVPI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_MOV_PRODUTO_ITEMMVPI_PRODUTO: TIntegerField
      FieldName = 'MVPI_PRODUTO'
      Origin = 'MVPI_PRODUTO'
    end
    object fdqryREL_MOV_PRODUTO_ITEMMVPI_QUANTIDADE: TBCDField
      FieldName = 'MVPI_QUANTIDADE'
      Origin = 'MVPI_QUANTIDADE'
      Precision = 18
    end
    object fdqryREL_MOV_PRODUTO_ITEMMVPI_VALOR_UNITARIO: TBCDField
      FieldName = 'MVPI_VALOR_UNITARIO'
      Origin = 'MVPI_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryREL_MOV_PRODUTO_ITEMMVPI_VALOR_TOTAL: TBCDField
      FieldName = 'MVPI_VALOR_TOTAL'
      Origin = 'MVPI_VALOR_TOTAL'
      Precision = 18
    end
    object fdqryREL_MOV_PRODUTO_ITEMMVPI_UNIDADE: TStringField
      FieldName = 'MVPI_UNIDADE'
      Origin = 'MVPI_UNIDADE'
      Size = 3
    end
    object fdqryREL_MOV_PRODUTO_ITEMMVPI_DT_EMISSAO: TDateField
      FieldName = 'MVPI_DT_EMISSAO'
      Origin = 'MVPI_DT_EMISSAO'
    end
    object fdqryREL_MOV_PRODUTO_ITEMMVPI_TIPO_MOV: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'MVPI_TIPO_MOV'
      Origin = 'MVPI_TIPO_MOV'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 7
    end
    object fdqryREL_MOV_PRODUTO_ITEMMVPI_OBSERVACAO: TStringField
      FieldName = 'MVPI_OBSERVACAO'
      Origin = 'MVPI_OBSERVACAO'
      Size = 2000
    end
    object fdqryREL_MOV_PRODUTO_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_MOV_PRODUTO_ITEMMVPI_FILTRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'MVPI_FILTRO'
      Origin = 'MVPI_FILTRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 22
    end
  end
  object frxREL_MOV_PRODUTO: TfrxDBDataset
    UserName = 'PRODUTO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'MVP_EMPRESA=MVP_EMPRESA'
      'MVP_ID=MVP_ID'
      'MVP_DT_EMISSAO=MVP_DT_EMISSAO'
      'MVP_DT_LANCAMENTO=MVP_DT_LANCAMENTO'
      'MVP_USUARIO=MVP_USUARIO'
      'MVP_TIPO=MVP_TIPO'
      'MVP_VALOR_ENTRADA=MVP_VALOR_ENTRADA'
      'MVP_VALOR_SAIDA=MVP_VALOR_SAIDA'
      'MVP_VALOR_DIFERENCA=MVP_VALOR_DIFERENCA'
      'MVP_OBSERVACAO=MVP_OBSERVACAO'
      'MVP_STATUS=MVP_STATUS'
      'MVP_DESTINATARIO=MVP_DESTINATARIO'
      'MVP_DEST_ID=MVP_DEST_ID'
      'MVP_DEST_NOME=MVP_DEST_NOME'
      'MVPT_DESCRICAO=MVPT_DESCRICAO'
      'MVP_FILTRO=MVP_FILTRO')
    DataSet = fdqryREL_MOV_PRODUTO
    BCDToCurrency = False
    Left = 640
    Top = 24
  end
  object frxREL_MOV_PRODUTO_ITEM: TfrxDBDataset
    UserName = 'ITEM'
    CloseDataSource = False
    FieldAliases.Strings = (
      'MVPI_EMPRESA=MVPI_EMPRESA'
      'MVPI_MOV_PRODUTO=MVPI_MOV_PRODUTO'
      'MVPI_SEQUENCIA=MVPI_SEQUENCIA'
      'MVPI_PRODUTO=MVPI_PRODUTO'
      'MVPI_QUANTIDADE=MVPI_QUANTIDADE'
      'MVPI_VALOR_UNITARIO=MVPI_VALOR_UNITARIO'
      'MVPI_VALOR_TOTAL=MVPI_VALOR_TOTAL'
      'MVPI_UNIDADE=MVPI_UNIDADE'
      'MVPI_DT_EMISSAO=MVPI_DT_EMISSAO'
      'MVPI_TIPO_MOV=MVPI_TIPO_MOV'
      'MVPI_OBSERVACAO=MVPI_OBSERVACAO'
      'PRD_DESCRICAO=PRD_DESCRICAO'
      'MVPI_FILTRO=MVPI_FILTRO')
    DataSet = fdqryREL_MOV_PRODUTO_ITEM
    BCDToCurrency = False
    Left = 640
    Top = 88
  end
  object frxIMPRIME_MOVIMENTACAO: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 43270.552101863400000000
    ReportOptions.LastChange = 43270.591936250000000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'begin'
      ''
      'end.')
    Left = 640
    Top = 144
    Datasets = <
      item
        DataSet = frxREL_MOV_PRODUTO_ITEM
        DataSetName = 'ITEM'
      end
      item
        DataSet = frxREL_MOV_PRODUTO
        DataSetName = 'PRODUTO'
      end>
    Variables = <
      item
        Name = ' Variav'#233'is Externas'
        Value = Null
      end
      item
        Name = 'vNomeEmpresa'
        Value = Null
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelMovimentacaoProduto: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        Height = 65.897650000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo38: TfrxMemoView
          Left = 1.000000000000000000
          Top = 4.102350000000001000
          Width = 755.905511810000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 1.000000000000000000
          Top = 41.042352620000000000
          Width = 755.906000000000000000
          Height = 1.133858270000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 0.047619050000000000
          Top = 43.042372140000000000
          Width = 335.718306190000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Descri'#231#227'o do Produto')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 516.370078740000000000
          Top = 43.042372140000000000
          Width = 22.677180000000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Un.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 541.448818900000000000
          Top = 43.042372140000000000
          Width = 75.590600000000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Quantidade')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Left = 618.761904760000000000
          Top = 43.042372140000000000
          Width = 60.472480000000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Unit'#225'rio')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          Left = 680.976810000000000000
          Top = 43.042372140000000000
          Width = 73.700780080000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Item')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo39: TfrxMemoView
          Left = 0.047619050000000000
          Top = 4.102350000000001000
          Width = 147.401670000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[Date] - [Time]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 0.047619050000000000
          Top = 23.779530000000000000
          Width = 506.456968740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'MOVIMENTA'#199#195'O DE EMPR'#201'STIMOS')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 386.157700000000000000
          Top = 43.042372140000000000
          Width = 60.472480000000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Tipo')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Left = 449.409710000000000000
          Top = 43.042372140000000000
          Width = 64.252010000000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Dt. Emiss'#227'o')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 1.000000000000000000
          Top = 64.425170000000000000
          Width = 755.906000000000000000
          Height = 1.133858270000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 68.763728270000000000
        Top = 166.299320000000000000
        Width = 755.906000000000000000
        DataSet = frxREL_MOV_PRODUTO
        DataSetName = 'PRODUTO'
        RowCount = 0
        object Memo3: TfrxMemoView
          Left = 5.779530000000000000
          Top = 11.795918100000000000
          Width = 755.906000000000000000
          Height = 3.779520240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 2.000000000000000000
          Top = 0.938775240000012400
          Width = 98.267728740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[PRODUTO."MVP_DESTINATARIO"]:')
          ParentFont = False
          WordWrap = False
        end
        object Memo5: TfrxMemoView
          Left = 2.000000000000000000
          Top = 23.795918099999990000
          Width = 98.267728740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Data Emiss'#227'o:')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 229.212740000000000000
          Top = 23.773036190000000000
          Width = 34.015718740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Tipo:')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 2.000000000000000000
          Top = 46.504947149999990000
          Width = 98.267728740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Valor de Entrada:')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 100.211502860000000000
          Top = 0.700680000000005500
          Width = 646.768965410000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[<PRODUTO."MVP_DEST_ID">] -  [<PRODUTO."MVP_DEST_NOME">]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo22: TfrxMemoView
          Left = 99.652442860000000000
          Top = 23.795918099999990000
          Width = 100.524685410000000000
          Height = 15.118110240000000000
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[PRODUTO."MVP_DT_EMISSAO"]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 262.715522860000000000
          Top = 23.773036190000000000
          Width = 70.288445410000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[PRODUTO."MVPT_DESCRICAO"]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 100.211502860000000000
          Top = 46.504947149999990000
          Width = 112.560863980000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[PRODUTO."MVP_VALOR_ENTRADA"]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 231.059059520000000000
          Top = 46.716450000000010000
          Width = 86.929190000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Valor de Sa'#237'da:')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 441.649659520000000000
          Top = 46.693568099999990000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Diferen'#231'a:')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 441.649659520000000000
          Top = 23.773036190000000000
          Width = 41.574830000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Status:')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 317.598639050000000000
          Top = 46.716450000000010000
          Width = 105.826840000000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[PRODUTO."MVP_VALOR_SAIDA"]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 531.590909050000000000
          Top = 46.693568099999990000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[PRODUTO."MVP_VALOR_DIFERENCA"]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Left = 483.173469050000000000
          Top = 23.773036190000000000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[PRODUTO."MVP_STATUS"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = -4.000000000000000000
          Top = 65.629870000000010000
          Width = 755.906000000000000000
          Height = 1.133858270000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Top = 143.622140000000000000
        Width = 755.906000000000000000
        Condition = 'PRODUTO."MVP_ID"'
      end
      object DetailData1: TfrxDetailData
        FillType = ftBrush
        Height = 18.000000000000000000
        Top = 257.008040000000000000
        Width = 755.906000000000000000
        DataSet = frxREL_MOV_PRODUTO_ITEM
        DataSetName = 'ITEM'
        Filter = '<PRODUTO."MVP_FILTRO"> = <ITEM."MVPI_FILTRO">'
        RowCount = 0
        object Memo49: TfrxMemoView
          Left = 0.047619050000000000
          Top = 0.991960000000005900
          Width = 382.488188980000000000
          Height = 15.118110240000000000
          DataField = 'PRD_DESCRICAO'
          DataSet = frxREL_MOV_PRODUTO_ITEM
          DataSetName = 'ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[ITEM."PRD_DESCRICAO"]')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          Left = 516.370078740000000000
          Top = 0.991960000000005900
          Width = 22.677180000000000000
          Height = 15.118110240000000000
          DataField = 'MVPI_UNIDADE'
          DataSet = frxREL_MOV_PRODUTO_ITEM
          DataSetName = 'ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[ITEM."MVPI_UNIDADE"]')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          Left = 541.448818900000000000
          Top = 0.991960000000005900
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DataField = 'MVPI_QUANTIDADE'
          DataSet = frxREL_MOV_PRODUTO_ITEM
          DataSetName = 'ITEM'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[ITEM."MVPI_QUANTIDADE"]')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          Left = 618.761904760000000000
          Top = 0.991960000000005900
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          DataField = 'MVPI_VALOR_UNITARIO'
          DataSet = frxREL_MOV_PRODUTO_ITEM
          DataSetName = 'ITEM'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[ITEM."MVPI_VALOR_UNITARIO"]')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          Left = 680.976810000000000000
          Top = 0.991960000000005900
          Width = 73.700780080000000000
          Height = 15.118110240000000000
          DataField = 'MVPI_VALOR_TOTAL'
          DataSet = frxREL_MOV_PRODUTO_ITEM
          DataSetName = 'ITEM'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[ITEM."MVPI_VALOR_TOTAL"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 386.157700000000000000
          Top = 0.991960000000005900
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          DataField = 'MVPI_TIPO_MOV'
          DataSet = frxREL_MOV_PRODUTO_ITEM
          DataSetName = 'ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[ITEM."MVPI_TIPO_MOV"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 449.409710000000000000
          Top = 0.991960000000005900
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          DataField = 'MVPI_DT_EMISSAO'
          DataSet = frxREL_MOV_PRODUTO_ITEM
          DataSetName = 'ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[ITEM."MVPI_DT_EMISSAO"]')
          ParentFont = False
        end
      end
      object ReportObservacao: TfrxReportSummary
        FillType = ftBrush
        Height = 89.929180240000000000
        Top = 430.866420000000000000
        Width = 755.906000000000000000
        Stretched = True
        object Memo1: TfrxMemoView
          Left = 94.488250000000000000
          Top = 40.719096630000030000
          Width = 139.842610000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Data: ____/____/____')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 348.417440000000000000
          Top = 40.574830000000020000
          Width = 332.598640000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          HAlign = haCenter
          Memo.UTF8W = (
            'Assinatura')
          ParentFont = False
          VAlign = vaBottom
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        Height = 72.677180000000000000
        Top = 298.582870000000000000
        Width = 755.906000000000000000
        Stretched = True
        object Memo66: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 72.677180000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          Memo.UTF8W = (
            'Observa'#231#227'o: '
            '[PRODUTO."MVP_OBSERVACAO"]')
          ParentFont = False
          WordBreak = True
        end
      end
    end
  end
  object frxREL_MOVIMENTACAO: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 43270.552101863400000000
    ReportOptions.LastChange = 43377.379131273150000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure mmoLinhaOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  '
      'end;'
      ''
      'procedure GroupHeader1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if (<MOVIMENTACAO."MVPI_QUEBRA"> = '#39#39') then'
      
        '    mmQuebra.Text := '#39'Destinat'#225'rio: N'#195'O INFORMADO'#39'              ' +
        '                                           '
      '  else'
      
        '    mmQuebra.Text := <MOVIMENTACAO."MVPI_TIT_QUEBRA"> + '#39' '#39' + <M' +
        'OVIMENTACAO."MVPI_QUEBRA">;                                     ' +
        '       '
      'end;'
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;'
      ''
      
        '  if <MOVIMENTACAO."MVP_DEST_NOME"> = '#39#39' then                   ' +
        '                                      '
      '    mmDestinatario.Text := '#39'N'#195'O INFORMADO'#39
      '  else'
      
        '    mmDestinatario.Text := <MOVIMENTACAO."MVP_TIPO_DESTINATARIO"' +
        '> + '#39': '#39' + inttostr(<MOVIMENTACAO."MVP_DEST_ID">) + '#39' - '#39' + <MOV' +
        'IMENTACAO."MVP_DEST_NOME">;                                     ' +
        '                                       '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 744
    Top = 328
    Datasets = <
      item
        DataSet = frxdbREL_MOVIMENTACAO
        DataSetName = 'MOVIMENTACAO'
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
        Name = 'vDescFiltros'
        Value = Null
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelOutrasMovimentacoes: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 20.763728270000000000
        Top = 226.771800000000000000
        Width = 1046.929810000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbREL_MOVIMENTACAO
        DataSetName = 'MOVIMENTACAO'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 1046.929810000000000000
          Height = 20.763728270000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object mmDestinatario: TfrxMemoView
          Left = 193.211502860000000000
          Top = 2.330550000000000000
          Width = 340.913385826771700000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          Formats = <
            item
            end
            item
            end
            item
            end>
        end
        object Memo11: TfrxMemoView
          Left = 2.000000000000000000
          Top = 2.330550000000000000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          DataField = 'MVPI_TIPO_MOV'
          DataSet = frxdbREL_MOVIMENTACAO
          DataSetName = 'MOVIMENTACAO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[MOVIMENTACAO."MVPI_TIPO_MOV"]')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          Left = 536.000000000000000000
          Top = 2.330550000000000000
          Width = 340.913358980000000000
          Height = 15.118110240000000000
          DataSet = frxREL_MOV_PRODUTO_ITEM
          DataSetName = 'ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[MOVIMENTACAO."MVPI_PRODUTO"] - [MOVIMENTACAO."PRD_DESCRICAO"]')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          Left = 879.322459690000000000
          Top = 2.330550000000000000
          Width = 22.677180000000000000
          Height = 15.118110240000000000
          DataSet = frxREL_MOV_PRODUTO_ITEM
          DataSetName = 'ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[MOVIMENTACAO."MVPI_UNIDADE"]')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          Left = 904.401199850000000000
          Top = 2.330550000000000000
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          DataSet = frxREL_MOV_PRODUTO_ITEM
          DataSetName = 'ITEM'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[MOVIMENTACAO."MVPI_QUANTIDADE"]')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          Left = 970.929190950000000000
          Top = 2.330549999999988000
          Width = 73.700780080000000000
          Height = 15.118110240000000000
          DataSet = frxREL_MOV_PRODUTO_ITEM
          DataSetName = 'ITEM'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[MOVIMENTACAO."MVPI_VALOR_TOTAL"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 64.000000000000000000
          Top = 2.228200000000000000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          DataField = 'MVP_ID'
          DataSet = frxdbREL_MOVIMENTACAO
          DataSetName = 'MOVIMENTACAO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[MOVIMENTACAO."MVP_ID"]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 126.000000000000000000
          Top = 2.228200000000000000
          Width = 65.031540000000000000
          Height = 15.118110240000000000
          DataField = 'MVP_DT_EMISSAO'
          DataSet = frxdbREL_MOVIMENTACAO
          DataSetName = 'MOVIMENTACAO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[MOVIMENTACAO."MVP_DT_EMISSAO"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 400.630180000000000000
        Width = 1046.929810000000000000
        object Memo17: TfrxMemoView
          Align = baClient
          Width = 1046.929810000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          ParentFont = False
          VAlign = vaCenter
        end
        object Date: TfrxMemoView
          Top = 1.842300000000023000
          Width = 196.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
        end
        object Page: TfrxMemoView
          Left = 965.779351810000000000
          Top = 1.842300000000023000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Height = 25.000000000000000000
        Top = 177.637910000000000000
        Width = 1046.929810000000000000
        OnBeforePrint = 'GroupHeader1OnBeforePrint'
        Condition = '<MOVIMENTACAO."MVPI_QUEBRA">'
        object mmQuebra: TfrxMemoView
          Align = baClient
          Width = 1046.929810000000000000
          Height = 25.000000000000000000
          DataSet = frxdbREL_MOVIMENTACAO
          DataSetName = 'MOVIMENTACAO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 98.677180000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo38: TfrxMemoView
          Left = 707.000000000000000000
          Top = 0.102350000000001300
          Width = 339.149481810000000000
          Height = 30.236230240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Align = baBottom
          Left = 1.000000000000000000
          Top = 75.543321730000000000
          Width = 1046.906000000000000000
          Height = 23.133858270000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 193.211502860000000000
          Top = 78.042372140000000000
          Width = 340.913385826771700000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Destinat'#225'rio')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 879.322459690000000000
          Top = 78.042372140000000000
          Width = 22.677180000000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Un.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          Left = 970.929190950000000000
          Top = 78.042372140000000000
          Width = 73.700780080000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Item')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          Left = 2.000000000000000000
          Top = 0.102350000000001300
          Width = 702.992580000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Listagem Outras Movimenta'#231#245'es')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 2.000000000000000000
          Top = 30.338590000000010000
          Width = 702.992580000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordBreak = True
        end
        object Memo1: TfrxMemoView
          Left = 2.000000000000000000
          Top = 60.102350000000000000
          Width = 195.401670000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Emiss'#227'o: [Date] - [Time]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 904.401199850000000000
          Top = 78.042372140000000000
          Width = 64.252010000000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Quantidade')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 536.000000000000000000
          Top = 78.042372140000000000
          Width = 340.913358980000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Descri'#231#227'o do Produto')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 2.000000000000000000
          Top = 78.042372140000000000
          Width = 60.472480000000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Tipo')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Left = 64.000000000000000000
          Top = 78.042372140000000000
          Width = 60.472480000000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Left = 126.000000000000000000
          Top = 78.042372140000000000
          Width = 65.031540000000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Emiss'#227'o')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        Height = 21.677180000000000000
        Top = 272.126160000000000000
        Width = 1046.929810000000000000
        object Memo18: TfrxMemoView
          Align = baClient
          Width = 1046.929810000000000000
          Height = 21.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 828.298859610000000000
          Top = 2.873840000000000000
          Width = 73.700780080000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'SubTotal:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 970.929190950000000000
          Top = 2.873839999999973000
          Width = 73.700780080000000000
          Height = 15.118110240000000000
          DataSet = frxREL_MOV_PRODUTO_ITEM
          DataSetName = 'ITEM'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<MOVIMENTACAO."MVPI_VALOR_TOTAL">,MasterData1)]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 904.401199850000000000
          Top = 2.873840000000000000
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          DataSet = frxREL_MOV_PRODUTO_ITEM
          DataSetName = 'ITEM'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<MOVIMENTACAO."MVPI_QUANTIDADE">,MasterData1)]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 355.275820000000000000
        Width = 1046.929810000000000000
        object Memo10: TfrxMemoView
          Left = 828.298859610000000000
          Top = 2.724180000000000000
          Width = 73.700780080000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 970.929190950000000000
          Top = 2.724179999999990000
          Width = 73.700780080000000000
          Height = 15.118110240000000000
          DataSet = frxREL_MOV_PRODUTO_ITEM
          DataSetName = 'ITEM'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<MOVIMENTACAO."MVPI_VALOR_TOTAL">,MasterData1)]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 904.401199850000000000
          Top = 2.724180000000000000
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          DataSet = frxREL_MOV_PRODUTO_ITEM
          DataSetName = 'ITEM'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<MOVIMENTACAO."MVPI_QUANTIDADE">,MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
  object fdqryREL_MOVIMENTACAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsMovProduto
    SQL.Strings = (
      'select'
      '    tb_mov_produto.mvp_id,'
      '    tb_mov_produto.mvp_tipo,'
      '    tb_mov_produto.mvp_dest_id,'
      '    tb_mov_produto.mvp_dest_nome,'
      '    tb_mov_produto.mvp_dt_emissao,'
      '    case tb_mov_produto.mvp_status'
      '      when '#39'A'#39' then '#39'ATIVO'#39
      '      when '#39'C'#39' then '#39'CANCELADO'#39
      '    end as mvp_status,'
      '    case tb_mov_produto.mvp_destinatario'
      '      when '#39'C'#39' then '#39'CLI'#39
      '      when '#39'F'#39' then '#39'FOR'#39
      '      when '#39'O'#39' then '#39'COM'#39
      '    end as mvp_tipo_destinatario,'
      '    case tb_mov_produto_item.mvpi_tipo_mov'
      '      when '#39'E'#39' then '#39'ENTRADA'#39
      '      when '#39'S'#39' then '#39'SA'#205'DA'#39
      '    end as mvpi_tipo_mov,'
      '    tb_mov_produto_tipo.mvpt_descricao,'
      '    tb_mov_produto_item.mvpi_mov_produto,'
      '    tb_mov_produto_item.mvpi_produto,'
      '    tb_mov_produto_item.mvpi_unidade,'
      '    tb_produto.prd_descricao,'
      '    case :pTipoQuebra'
      '      when '#39'0'#39' then tb_mov_produto_tipo.mvpt_descricao'
      '      when '#39'1'#39' then tb_mov_produto.mvp_dest_nome'
      '      when '#39'2'#39' then tb_produto.prd_descricao'
      '    end as mvpi_quebra,'
      '    case :pTipoQuebra'
      '      when '#39'0'#39' then '#39'Tipo:'#39
      '      when '#39'1'#39' then '#39'Destinat'#225'rio:'#39
      '      when '#39'2'#39' then '#39'Produto:'#39
      '    end as mvpi_tit_quebra,'
      
        '    sum(coalesce(tb_mov_produto_item.mvpi_quantidade, 0)) as mvp' +
        'i_quantidade,'
      
        '    sum(coalesce(tb_mov_produto_item.mvpi_valor_total, 0)) as mv' +
        'pi_valor_total'
      'from tb_mov_produto_item'
      
        '   left outer join tb_mov_produto on (tb_mov_produto_item.mvpi_e' +
        'mpresa = tb_mov_produto.mvp_empresa) and (tb_mov_produto_item.mv' +
        'pi_mov_produto = tb_mov_produto.mvp_id)'
      
        '   left outer join tb_mov_produto_tipo on (tb_mov_produto.mvp_em' +
        'presa = tb_mov_produto_tipo.mvpt_empresa) and (tb_mov_produto.mv' +
        'p_tipo = tb_mov_produto_tipo.mvpt_id)'
      
        '   left outer join tb_produto on (tb_mov_produto_item.mvpi_empre' +
        'sa = tb_produto.prd_empresa) and (tb_mov_produto_item.mvpi_produ' +
        'to = tb_produto.prd_id)'
      'where'
      '   ('
      '      (tb_mov_produto.mvp_empresa = :mvp_empresa)'
      '   )'
      ''
      'group by tb_mov_produto.mvp_id,'
      '         tb_mov_produto.mvp_tipo,'
      '         tb_mov_produto.mvp_dest_id,'
      '         tb_mov_produto.mvp_dest_nome,'
      '         tb_mov_produto.mvp_dt_emissao,'
      '         mvp_status,'
      '         mvp_tipo_destinatario,'
      '         mvpi_tipo_mov,'
      '         tb_mov_produto_tipo.mvpt_descricao,'
      '         tb_mov_produto_item.mvpi_mov_produto,'
      '         tb_mov_produto_item.mvpi_produto,'
      '         tb_mov_produto_item.mvpi_unidade,'
      '         tb_produto.prd_descricao,'
      '         mvpi_quebra,'
      '         mvpi_tit_quebra'
      ''
      'order by mvpi_quebra')
    Left = 744
    Top = 232
    ParamData = <
      item
        Name = 'PTIPOQUEBRA'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 1
      end
      item
        Name = 'MVP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryREL_MOVIMENTACAOMVP_ID: TIntegerField
      FieldName = 'MVP_ID'
      Origin = 'MVP_ID'
    end
    object fdqryREL_MOVIMENTACAOMVP_TIPO: TIntegerField
      FieldName = 'MVP_TIPO'
      Origin = 'MVP_TIPO'
    end
    object fdqryREL_MOVIMENTACAOMVP_DEST_ID: TIntegerField
      FieldName = 'MVP_DEST_ID'
      Origin = 'MVP_DEST_ID'
    end
    object fdqryREL_MOVIMENTACAOMVP_DEST_NOME: TStringField
      FieldName = 'MVP_DEST_NOME'
      Origin = 'MVP_DEST_NOME'
      Size = 100
    end
    object fdqryREL_MOVIMENTACAOMVP_STATUS: TStringField
      FieldName = 'MVP_STATUS'
      Origin = 'MVP_STATUS'
      FixedChar = True
      Size = 9
    end
    object fdqryREL_MOVIMENTACAOMVP_TIPO_DESTINATARIO: TStringField
      FieldName = 'MVP_TIPO_DESTINATARIO'
      Origin = 'MVP_TIPO_DESTINATARIO'
      FixedChar = True
      Size = 3
    end
    object fdqryREL_MOVIMENTACAOMVPI_TIPO_MOV: TStringField
      FieldName = 'MVPI_TIPO_MOV'
      Origin = 'MVPI_TIPO_MOV'
      FixedChar = True
      Size = 7
    end
    object fdqryREL_MOVIMENTACAOMVPT_DESCRICAO: TStringField
      FieldName = 'MVPT_DESCRICAO'
      Origin = 'MVPT_DESCRICAO'
      Size = 30
    end
    object fdqryREL_MOVIMENTACAOMVPI_MOV_PRODUTO: TIntegerField
      FieldName = 'MVPI_MOV_PRODUTO'
      Origin = 'MVPI_MOV_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_MOVIMENTACAOMVPI_PRODUTO: TIntegerField
      FieldName = 'MVPI_PRODUTO'
      Origin = 'MVPI_PRODUTO'
    end
    object fdqryREL_MOVIMENTACAOMVPI_UNIDADE: TStringField
      FieldName = 'MVPI_UNIDADE'
      Origin = 'MVPI_UNIDADE'
      Size = 3
    end
    object fdqryREL_MOVIMENTACAOPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryREL_MOVIMENTACAOMVPI_QUEBRA: TStringField
      FieldName = 'MVPI_QUEBRA'
      Origin = 'MVPI_QUEBRA'
      Size = 100
    end
    object fdqryREL_MOVIMENTACAOMVPI_TIT_QUEBRA: TStringField
      FieldName = 'MVPI_TIT_QUEBRA'
      Origin = 'MVPI_TIT_QUEBRA'
      FixedChar = True
      Size = 13
    end
    object fdqryREL_MOVIMENTACAOMVPI_QUANTIDADE: TBCDField
      FieldName = 'MVPI_QUANTIDADE'
      Origin = 'MVPI_QUANTIDADE'
      Precision = 18
    end
    object fdqryREL_MOVIMENTACAOMVPI_VALOR_TOTAL: TBCDField
      FieldName = 'MVPI_VALOR_TOTAL'
      Origin = 'MVPI_VALOR_TOTAL'
      Precision = 18
    end
    object fdqryREL_MOVIMENTACAOMVP_DT_EMISSAO: TDateField
      FieldName = 'MVP_DT_EMISSAO'
      Origin = 'MVP_DT_EMISSAO'
    end
  end
  object frxdbREL_MOVIMENTACAO: TfrxDBDataset
    UserName = 'MOVIMENTACAO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'MVP_ID=MVP_ID'
      'MVP_TIPO=MVP_TIPO'
      'MVP_DEST_ID=MVP_DEST_ID'
      'MVP_DEST_NOME=MVP_DEST_NOME'
      'MVP_STATUS=MVP_STATUS'
      'MVP_TIPO_DESTINATARIO=MVP_TIPO_DESTINATARIO'
      'MVPI_TIPO_MOV=MVPI_TIPO_MOV'
      'MVPT_DESCRICAO=MVPT_DESCRICAO'
      'MVPI_MOV_PRODUTO=MVPI_MOV_PRODUTO'
      'MVPI_PRODUTO=MVPI_PRODUTO'
      'MVPI_UNIDADE=MVPI_UNIDADE'
      'PRD_DESCRICAO=PRD_DESCRICAO'
      'MVPI_QUEBRA=MVPI_QUEBRA'
      'MVPI_TIT_QUEBRA=MVPI_TIT_QUEBRA'
      'MVPI_QUANTIDADE=MVPI_QUANTIDADE'
      'MVPI_VALOR_TOTAL=MVPI_VALOR_TOTAL'
      'MVP_DT_EMISSAO=MVP_DT_EMISSAO')
    DataSet = fdqryREL_MOVIMENTACAO
    BCDToCurrency = False
    Left = 744
    Top = 280
  end
end
