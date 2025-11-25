object DMMovProduto: TDMMovProduto
  OldCreateOrder = False
  Height = 495
  Width = 980
  object fdtrnsMovProduto: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 72
    Top = 32
  end
  object fdqryLISTA_MOV_PRODUTO: TFDQuery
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
      '    tb_mov_produto.mvp_valor_entrada,'
      '    tb_mov_produto.mvp_valor_saida,'
      '    tb_mov_produto.mvp_valor_diferenca,'
      '    tb_mov_produto.mvp_observacao,'
      '    tb_mov_produto_tipo.mvpt_descricao,'
      '    tb_mov_produto.mvp_destinatario,'
      '    tb_mov_produto.mvp_dest_id,'
      '    tb_mov_produto.mvp_dest_nome'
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
    Left = 269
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
    Top = 161
  end
  object dsTB_MOV_PRODUTO: TDataSource
    DataSet = fdqryTB_MOV_PRODUTO
    Left = 269
    Top = 161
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
    Top = 214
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
    Left = 269
    Top = 214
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
  end
  object dsLISTA_MOV_PRODUTO_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_MOV_PRODUTO_ITEM
    Left = 80
    Top = 265
  end
  object dsTB_MOV_PRODUTO_ITEM: TDataSource
    DataSet = fdqryTB_MOV_PRODUTO_ITEM
    Left = 269
    Top = 265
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
    Left = 448
    Top = 112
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
    object fdqryREL_MOVIMENTACAOMVP_TIPO: TIntegerField
      FieldName = 'MVP_TIPO'
      Origin = 'MVP_TIPO'
    end
  end
  object frxdbREL_MOVIMENTACAO: TfrxDBDataset
    UserName = 'MOVIMENTACAO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'MVP_ID=MVP_ID'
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
      'MVP_TIPO=MVP_TIPO')
    DataSet = fdqryREL_MOVIMENTACAO
    BCDToCurrency = False
    Left = 448
    Top = 161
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
    ReportOptions.LastChange = 43342.627396539350000000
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
    Left = 448
    Top = 214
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
          Left = 64.211502860000000000
          Top = 2.330549999999988000
          Width = 415.768965410000000000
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
          Top = 2.330549999999988000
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
          Memo.UTF8W = (
            '[MOVIMENTACAO."MVPI_TIPO_MOV"]')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          Left = 483.000000000000000000
          Top = 2.330549999999988000
          Width = 382.488188980000000000
          Height = 15.118110240000000000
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
          Left = 868.322459690000000000
          Top = 2.330549999999988000
          Width = 22.677180000000000000
          Height = 15.118110240000000000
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
          Left = 893.401199850000000000
          Top = 2.330549999999988000
          Width = 75.590600000000000000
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
            '[MOVIMENTACAO."MVPI_QUANTIDADE"]')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          Left = 970.929190950000000000
          Top = 2.330549999999988000
          Width = 73.700780080000000000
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
            '[MOVIMENTACAO."MVPI_VALOR_TOTAL"]')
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
          Left = 64.211502860000000000
          Top = 78.042372140000000000
          Width = 415.768965410000000000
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
          Left = 868.322459690000000000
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
          Left = 893.401199850000000000
          Top = 78.042372140000000000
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
        object Memo4: TfrxMemoView
          Left = 483.000000000000000000
          Top = 78.042372140000000000
          Width = 382.488188980000000000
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
          Memo.UTF8W = (
            'Tipo')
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
          Left = 817.298859610000000000
          Top = 2.873839999999973000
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
          Left = 893.401199850000000000
          Top = 2.873839999999973000
          Width = 75.590600000000000000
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
          Left = 817.298859610000000000
          Top = 2.724179999999990000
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
          Left = 893.401199850000000000
          Top = 2.724179999999990000
          Width = 75.590600000000000000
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
            '[SUM(<MOVIMENTACAO."MVPI_QUANTIDADE">,MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
  object fdqryREL_OUTRAS_MOV: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsMovProduto
    SQL.Strings = (
      'select '
      '    tb_mov_produto.mvp_id,'
      '    tb_mov_produto.mvp_dt_emissao,'
      '    tb_mov_produto.mvp_tipo,'
      '    tb_mov_produto_tipo.mvpt_descricao,'
      '    tb_mov_produto.mvp_valor_entrada,'
      '    tb_mov_produto.mvp_valor_saida,'
      '    tb_mov_produto.mvp_valor_diferenca,'
      '    tb_mov_produto.mvp_observacao,'
      '    tb_mov_produto.mvp_dest_id,'
      '    tb_mov_produto.mvp_dest_nome,'
      '    tb_mov_produto_item.mvpi_empresa,'
      '    tb_mov_produto_item.mvpi_mov_produto,'
      '    tb_mov_produto_item.mvpi_sequencia,'
      '    tb_mov_produto_item.mvpi_produto,'
      '    tb_mov_produto_item.mvpi_quantidade,'
      '    tb_mov_produto_item.mvpi_valor_unitario,'
      '    tb_mov_produto_item.mvpi_valor_total,'
      '    tb_mov_produto_item.mvpi_unidade,'
      '    tb_mov_produto_item.mvpi_tipo_mov,'
      '    tb_produto.prd_descricao'
      'from tb_mov_produto_item'
      
        '   left outer join tb_produto on (tb_mov_produto_item.mvpi_empre' +
        'sa = tb_produto.prd_empresa) and (tb_mov_produto_item.mvpi_produ' +
        'to = tb_produto.prd_id)'
      
        '   left outer join tb_mov_produto on (tb_mov_produto_item.mvpi_e' +
        'mpresa = tb_mov_produto.mvp_empresa) and (tb_mov_produto_item.mv' +
        'pi_mov_produto = tb_mov_produto.mvp_id)'
      
        '   left outer join tb_mov_produto_tipo on (tb_mov_produto.mvp_em' +
        'presa = tb_mov_produto_tipo.mvpt_empresa) and (tb_mov_produto.mv' +
        'p_tipo = tb_mov_produto_tipo.mvpt_id)'
      'where'
      '   ('
      '      (tb_mov_produto_item.mvpi_empresa = :mvpi_empresa)'
      '   and '
      '      (tb_mov_produto_item.mvpi_mov_produto = :mvpi_mov_produto)'
      '   )'
      'order by tb_mov_produto_item.mvpi_sequencia')
    Left = 608
    Top = 112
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
    object fdqryREL_OUTRAS_MOVMVP_ID: TIntegerField
      FieldName = 'MVP_ID'
      Origin = 'MVP_ID'
    end
    object fdqryREL_OUTRAS_MOVMVP_DT_EMISSAO: TDateField
      FieldName = 'MVP_DT_EMISSAO'
      Origin = 'MVP_DT_EMISSAO'
    end
    object fdqryREL_OUTRAS_MOVMVP_TIPO: TIntegerField
      FieldName = 'MVP_TIPO'
      Origin = 'MVP_TIPO'
    end
    object fdqryREL_OUTRAS_MOVMVPT_DESCRICAO: TStringField
      FieldName = 'MVPT_DESCRICAO'
      Origin = 'MVPT_DESCRICAO'
      Size = 30
    end
    object fdqryREL_OUTRAS_MOVMVP_VALOR_ENTRADA: TBCDField
      FieldName = 'MVP_VALOR_ENTRADA'
      Origin = 'MVP_VALOR_ENTRADA'
      Precision = 18
      Size = 2
    end
    object fdqryREL_OUTRAS_MOVMVP_VALOR_SAIDA: TBCDField
      FieldName = 'MVP_VALOR_SAIDA'
      Origin = 'MVP_VALOR_SAIDA'
      Precision = 18
      Size = 2
    end
    object fdqryREL_OUTRAS_MOVMVP_VALOR_DIFERENCA: TBCDField
      FieldName = 'MVP_VALOR_DIFERENCA'
      Origin = 'MVP_VALOR_DIFERENCA'
      Precision = 18
      Size = 2
    end
    object fdqryREL_OUTRAS_MOVMVP_OBSERVACAO: TStringField
      FieldName = 'MVP_OBSERVACAO'
      Origin = 'MVP_OBSERVACAO'
      Size = 2000
    end
    object fdqryREL_OUTRAS_MOVMVP_DEST_ID: TIntegerField
      FieldName = 'MVP_DEST_ID'
      Origin = 'MVP_DEST_ID'
    end
    object fdqryREL_OUTRAS_MOVMVP_DEST_NOME: TStringField
      FieldName = 'MVP_DEST_NOME'
      Origin = 'MVP_DEST_NOME'
      Size = 100
    end
    object fdqryREL_OUTRAS_MOVMVPI_EMPRESA: TIntegerField
      FieldName = 'MVPI_EMPRESA'
      Origin = 'MVPI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_OUTRAS_MOVMVPI_MOV_PRODUTO: TIntegerField
      FieldName = 'MVPI_MOV_PRODUTO'
      Origin = 'MVPI_MOV_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_OUTRAS_MOVMVPI_SEQUENCIA: TIntegerField
      FieldName = 'MVPI_SEQUENCIA'
      Origin = 'MVPI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_OUTRAS_MOVMVPI_PRODUTO: TIntegerField
      FieldName = 'MVPI_PRODUTO'
      Origin = 'MVPI_PRODUTO'
    end
    object fdqryREL_OUTRAS_MOVMVPI_QUANTIDADE: TBCDField
      FieldName = 'MVPI_QUANTIDADE'
      Origin = 'MVPI_QUANTIDADE'
      Precision = 18
    end
    object fdqryREL_OUTRAS_MOVMVPI_VALOR_UNITARIO: TBCDField
      FieldName = 'MVPI_VALOR_UNITARIO'
      Origin = 'MVPI_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryREL_OUTRAS_MOVMVPI_VALOR_TOTAL: TBCDField
      FieldName = 'MVPI_VALOR_TOTAL'
      Origin = 'MVPI_VALOR_TOTAL'
      Precision = 18
    end
    object fdqryREL_OUTRAS_MOVMVPI_UNIDADE: TStringField
      FieldName = 'MVPI_UNIDADE'
      Origin = 'MVPI_UNIDADE'
      Size = 4
    end
    object fdqryREL_OUTRAS_MOVMVPI_TIPO_MOV: TStringField
      FieldName = 'MVPI_TIPO_MOV'
      Origin = 'MVPI_TIPO_MOV'
      Size = 1
    end
    object fdqryREL_OUTRAS_MOVPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 120
    end
  end
  object frxdbREL_OUTRAS_MOV: TfrxDBDataset
    UserName = 'REL_OUTRAS_MOV'
    CloseDataSource = False
    FieldAliases.Strings = (
      'MVP_ID=MVP_ID'
      'MVP_DT_EMISSAO=MVP_DT_EMISSAO'
      'MVP_TIPO=MVP_TIPO'
      'MVPT_DESCRICAO=MVPT_DESCRICAO'
      'MVP_VALOR_ENTRADA=MVP_VALOR_ENTRADA'
      'MVP_VALOR_SAIDA=MVP_VALOR_SAIDA'
      'MVP_VALOR_DIFERENCA=MVP_VALOR_DIFERENCA'
      'MVP_OBSERVACAO=MVP_OBSERVACAO'
      'MVP_DEST_ID=MVP_DEST_ID'
      'MVP_DEST_NOME=MVP_DEST_NOME'
      'MVPI_EMPRESA=MVPI_EMPRESA'
      'MVPI_MOV_PRODUTO=MVPI_MOV_PRODUTO'
      'MVPI_SEQUENCIA=MVPI_SEQUENCIA'
      'MVPI_PRODUTO=MVPI_PRODUTO'
      'MVPI_QUANTIDADE=MVPI_QUANTIDADE'
      'MVPI_VALOR_UNITARIO=MVPI_VALOR_UNITARIO'
      'MVPI_VALOR_TOTAL=MVPI_VALOR_TOTAL'
      'MVPI_UNIDADE=MVPI_UNIDADE'
      'MVPI_TIPO_MOV=MVPI_TIPO_MOV'
      'PRD_DESCRICAO=PRD_DESCRICAO')
    DataSet = fdqryREL_OUTRAS_MOV
    BCDToCurrency = False
    Left = 608
    Top = 161
  end
  object frxREL_OUTRAS_MOV: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 44330.685677662040000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 608
    Top = 214
    Datasets = <
      item
        DataSet = frxdbREL_OUTRAS_MOV
        DataSetName = 'REL_OUTRAS_MOV'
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
    object ImpressaoOutrasMovimentacoes: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 148.500000000000000000
      PaperSize = 256
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      DataSetName = 'frxDBDatasetPedidoCapa'
      object Cabecalho: TfrxPageHeader
        FillType = ftBrush
        Height = 61.087242040000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo38: TfrxMemoView
          Left = 113.385900000000000000
          Top = 0.760226020000001000
          Width = 529.134200000000000000
          Height = 37.393630000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'MOVIMENTA'#199#195'O: [REL_OUTRAS_MOV."MVP_ID"]')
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
            
              'Data Emiss'#227'o: [REL_OUTRAS_MOV."MVP_DT_EMISSAO"] - P'#225'gina: [Page]' +
              ' de [TotalPages#]')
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
        Top = 211.653680000000000000
        Width = 755.906000000000000000
        DataSet = frxdbREL_OUTRAS_MOV
        DataSetName = 'REL_OUTRAS_MOV'
        PrintIfDetailEmpty = True
        RowCount = 0
        object Memo48: TfrxMemoView
          Width = 34.015770000000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_OUTRAS_MOV
          DataSetName = 'REL_OUTRAS_MOV'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[REL_OUTRAS_MOV."MVPI_SEQUENCIA"]')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          Left = 95.047619050000000000
          Width = 324.379716190000000000
          Height = 15.118110240000000000
          DataField = 'PRD_DESCRICAO'
          DataSet = frxdbREL_OUTRAS_MOV
          DataSetName = 'REL_OUTRAS_MOV'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[REL_OUTRAS_MOV."PRD_DESCRICAO"]')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          Left = 456.370078740000000000
          Width = 30.236240000000000000
          Height = 15.118110240000000000
          DataField = 'MVPI_UNIDADE'
          DataSet = frxdbREL_OUTRAS_MOV
          DataSetName = 'REL_OUTRAS_MOV'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[REL_OUTRAS_MOV."MVPI_UNIDADE"]')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          Left = 489.448818900000000000
          Width = 86.929190000000000000
          Height = 15.118110240000000000
          DataField = 'MVPI_QUANTIDADE'
          DataSet = frxdbREL_OUTRAS_MOV
          DataSetName = 'REL_OUTRAS_MOV'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[REL_OUTRAS_MOV."MVPI_QUANTIDADE"]')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          Left = 578.761904760000000000
          Width = 86.929190000000000000
          Height = 15.118110240000000000
          DataField = 'MVPI_VALOR_UNITARIO'
          DataSet = frxdbREL_OUTRAS_MOV
          DataSetName = 'REL_OUTRAS_MOV'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[REL_OUTRAS_MOV."MVPI_VALOR_UNITARIO"]')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          Left = 668.976810000000000000
          Width = 85.039370080000000000
          Height = 15.118110240000000000
          DataField = 'MVPI_VALOR_TOTAL'
          DataSet = frxdbREL_OUTRAS_MOV
          DataSetName = 'REL_OUTRAS_MOV'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[REL_OUTRAS_MOV."MVPI_VALOR_TOTAL"]')
          ParentFont = False
        end
        object Memo90: TfrxMemoView
          Left = 35.842300000000000000
          Width = 56.692950000000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetPedidoItens'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[REL_OUTRAS_MOV."MVPI_PRODUTO"]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 422.527830000000000000
          Width = 30.236240000000000000
          Height = 15.118110240000000000
          DataField = 'MVPI_TIPO_MOV'
          DataSet = frxdbREL_OUTRAS_MOV
          DataSetName = 'REL_OUTRAS_MOV'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[REL_OUTRAS_MOV."MVPI_TIPO_MOV"]')
          ParentFont = False
        end
      end
      object Totais: TfrxFooter
        FillType = ftBrush
        Height = 37.082869520000000000
        Top = 249.448980000000000000
        Width = 755.906000000000000000
        object Memo67: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 37.082869520000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          HAlign = haRight
          ParentFont = False
        end
        object Memo84: TfrxMemoView
          Left = 590.543600000000000000
          Top = 18.236240000000180000
          Width = 77.102347560000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Sa'#237'da:')
          ParentFont = False
        end
        object Memo85: TfrxMemoView
          Left = 668.976810000000000000
          Top = 18.236240000000180000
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
            '[REL_OUTRAS_MOV."MVP_VALOR_SAIDA"]')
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
            'Entrada:')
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
            '[REL_OUTRAS_MOV."MVP_VALOR_ENTRADA"]')
          ParentFont = False
        end
      end
      object ReportObservacao: TfrxReportSummary
        FillType = ftBrush
        Height = 69.175796870000000000
        Top = 347.716760000000000000
        Width = 755.906000000000000000
        Stretched = True
        object Memo66: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 69.175796870000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          Memo.UTF8W = (
            '.'
            '[REL_OUTRAS_MOV."MVP_OBSERVACAO"]')
          ParentFont = False
          WordBreak = True
        end
        object Memo88: TfrxMemoView
          Top = 1.889763779999953000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'OBSERVA'#199#195'O:')
          ParentFont = False
        end
      end
      object Header1: TfrxHeader
        FillType = ftBrush
        Height = 48.968141200000000000
        Top = 139.842610000000000000
        Width = 755.906000000000000000
        object Memo40: TfrxMemoView
          Align = baBottom
          Top = 33.850030960000000000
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
        object Memo41: TfrxMemoView
          Top = 0.283859049999989600
          Width = 86.929138740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'DESTINATARIO:')
          ParentFont = False
        end
        object Memo57: TfrxMemoView
          Align = baBottom
          Top = 33.850030960000000000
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
          Top = 33.850030960000000000
          Width = 324.379716190000000000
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
          Top = 33.850030960000000000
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
          Top = 33.850030960000000000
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
          Top = 33.850030960000000000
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
          Top = 33.850030960000000000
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
          Left = 86.857142860000000000
          Top = 0.045763810000011070
          Width = 418.005205410000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            
              '[REL_OUTRAS_MOV."MVP_DEST_ID"] - [REL_OUTRAS_MOV."MVP_DEST_NOME"' +
              ']')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object TitCep: TfrxMemoView
          Left = 86.795299050000000000
          Top = 15.118120000000010000
          Width = 245.669450000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[REL_OUTRAS_MOV."MVPT_DESCRICAO"]')
          ParentFont = False
        end
        object Memo80: TfrxMemoView
          Align = baBottom
          Left = 35.842300000000000000
          Top = 33.850030960000000000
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
        object TitInsc: TfrxMemoView
          Left = 603.047619050000000000
          Top = 45.188620960000010000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Top = 15.118120000000010000
          Width = 86.929138740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'TIPO MOV:')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Align = baBottom
          Left = 422.527830000000000000
          Top = 33.850030960000000000
          Width = 30.236240000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Tipo')
          ParentFont = False
        end
      end
    end
  end
  object fdqryTB_MOV_PROD_CONF: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select *'
      'from tb_mov_produto_conf'
      'where '
      '   ('
      '      (tb_mov_produto_conf.mvpc_empresa = :mvpc_empresa)'
      '   )')
    Left = 742
    Top = 112
    ParamData = <
      item
        Name = 'MVPC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_MOV_PROD_CONFMVPC_VALIDAR_ESTOQUE: TStringField
      FieldName = 'MVPC_VALIDAR_ESTOQUE'
      Origin = 'MVPC_VALIDAR_ESTOQUE'
      Size = 1
    end
    object fdqryTB_MOV_PROD_CONFMVPC_QUAL_PRECO: TStringField
      FieldName = 'MVPC_QUAL_PRECO'
      Origin = 'MVPC_QUAL_PRECO'
      Size = 1
    end
    object fdqryTB_MOV_PROD_CONFMVPC_EMPRESA: TIntegerField
      FieldName = 'MVPC_EMPRESA'
      Origin = 'MVPC_EMPRESA'
    end
  end
  object dsTB_MOV_PROD_CONF: TDataSource
    AutoEdit = False
    DataSet = fdqryTB_MOV_PROD_CONF
    Left = 742
    Top = 161
  end
end
