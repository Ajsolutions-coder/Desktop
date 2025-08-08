object DMPedidoCompra: TDMPedidoCompra
  OldCreateOrder = False
  Height = 421
  Width = 1128
  object fdtrnsPedidoCompra: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 96
    Top = 32
  end
  object fdqryLISTA_PEDIDO_COMPRA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoCompra
    SQL.Strings = (
      'select '
      '    tb_pedido_compra.pdc_empresa,'
      '    tb_pedido_compra.pdc_id,'
      '    tb_pedido_compra.pdc_dt_emissao,'
      '    tb_pedido_compra.pdc_dt_lancamento,'
      '    tb_pedido_compra.pdc_status,'
      '    tb_pedido_compra.pdc_destino,'
      '    tb_pedido_compra.pdc_fornecedor,'
      '    tb_pedido_compra.pdc_usuario,'
      '    tb_pedido_compra.pdc_valor_total,'
      '    tb_pedido_compra.pdc_dt_envio,'
      '    tb_pedido_compra.pdc_dt_recebimento,'
      '    tb_fornecedor.for_rsocial_nome,'
      '    tb_pedido_compra.pdc_valor_desconto,'
      '    tb_pedido_compra.pdc_valor_frete,'
      '    tb_pedido_compra.pdc_valor_despesas,'
      '    tb_pedido_compra.pdc_valor_ipi,'
      '    tb_pedido_compra.pdc_numero_nota'
      'from tb_pedido_compra'
      
        '   left outer join tb_fornecedor on (tb_pedido_compra.pdc_empres' +
        'a = tb_fornecedor.for_empresa) and (tb_pedido_compra.pdc_fornece' +
        'dor = tb_fornecedor.for_id)   '
      'where '
      '   ('
      '      (tb_pedido_compra.pdc_empresa = :pdc_empresa)'
      '   and '
      '      (tb_pedido_compra.pdc_dt_emissao = :pdc_dt_emissao)'
      '   )'
      'order by tb_pedido_compra.pdc_id desc')
    Left = 96
    Top = 81
    ParamData = <
      item
        Name = 'PDC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PDC_DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_PEDIDO_COMPRAPDC_EMPRESA: TIntegerField
      FieldName = 'PDC_EMPRESA'
      Origin = 'PDC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PDC_ID'
      Origin = 'PDC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'PDC_DT_EMISSAO'
      Origin = 'PDC_DT_EMISSAO'
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e Hora lan'#231'amento'
      FieldName = 'PDC_DT_LANCAMENTO'
      Origin = 'PDC_DT_LANCAMENTO'
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PDC_STATUS'
      Origin = 'PDC_STATUS'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_DESTINO: TStringField
      DisplayLabel = 'Destino'
      FieldName = 'PDC_DESTINO'
      Origin = 'PDC_DESTINO'
      Size = 3
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'PDC_USUARIO'
      Origin = 'PDC_USUARIO'
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'PDC_VALOR_TOTAL'
      Origin = 'PDC_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_DT_ENVIO: TDateField
      DisplayLabel = 'Dt. Envio'
      FieldName = 'PDC_DT_ENVIO'
      Origin = 'PDC_DT_ENVIO'
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_DT_RECEBIMENTO: TDateField
      DisplayLabel = 'Dt. Recebimento'
      FieldName = 'PDC_DT_RECEBIMENTO'
      Origin = 'PDC_DT_RECEBIMENTO'
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_FORNECEDOR: TIntegerField
      DisplayLabel = 'Fornecedor'
      FieldName = 'PDC_FORNECEDOR'
      Origin = 'PDC_FORNECEDOR'
    end
    object fdqryLISTA_PEDIDO_COMPRAFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome  do Fornecedor'
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'PDC_VALOR_DESCONTO'
      Origin = 'PDC_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_VALOR_FRETE: TBCDField
      DisplayLabel = 'Valor Frete'
      FieldName = 'PDC_VALOR_FRETE'
      Origin = 'PDC_VALOR_FRETE'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_VALOR_DESPESAS: TBCDField
      DisplayLabel = 'Valor Despesas'
      FieldName = 'PDC_VALOR_DESPESAS'
      Origin = 'PDC_VALOR_DESPESAS'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_VALOR_IPI: TBCDField
      DisplayLabel = 'Valor IPI'
      FieldName = 'PDC_VALOR_IPI'
      Origin = 'PDC_VALOR_IPI'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_NUMERO_NOTA: TIntegerField
      DisplayLabel = 'N'#250'mero NF'
      DisplayWidth = 12
      FieldName = 'PDC_NUMERO_NOTA'
      Origin = 'PDC_NUMERO_NOTA'
      DisplayFormat = ',0'
    end
  end
  object fdqryLISTA_PEDIDO_COMPRA_ITEM: TFDQuery
    OnCalcFields = fdqryLISTA_PEDIDO_COMPRA_ITEMCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoCompra
    SQL.Strings = (
      'select '
      '    tb_pedido_compra_item.pdci_empresa,'
      '    tb_pedido_compra_item.pdci_pedido_compra,'
      '    tb_pedido_compra_item.pdci_status,'
      '    tb_pedido_compra_item.pdci_sequencia,'
      '    tb_pedido_compra_item.pdci_grade,'
      '    tb_pedido_compra_item.pdci_produto,'
      '    tb_pedido_compra_item.pdci_descricao,'
      '    tb_pedido_compra_item.pdci_quantidade,'
      '    tb_pedido_compra_item.pdci_qtde_recebida,'
      '    tb_pedido_compra_item.pdci_valor_unitario,'
      '    tb_pedido_compra_item.pdci_valor_total,'
      '    tb_pedido_compra_item.pdci_unidade,'
      '    tb_pedido_compra_item.pdci_referencia,'
      '    tb_pedido_compra_item.pdci_tipo_produto,'
      '    tb_pedido_compra_item.pdci_qtde_estoque,'
      '    tb_pedido_compra_item.pdci_caixa_master,'
      '    tb_pedido_compra_item.pdci_valor_ipi,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_tipo_produto,'
      '    tb_grade.gra_descricao,'
      '    tb_prod_marca.pmar_descricao,'
      '    tb_produto.prd_estoque_minimo,'
      '    tb_produto.prd_preco_venda, '
      '    tb_produto.prd_qtde_armol,'
      '    tb_produto.prd_caixa_master,'
      '    tb_produto.prd_cod_atacado,'
      '    tb_produto.prd_cod_filial,'
      '    tb_pedido_compra_item.pdci_catalogo,'
      
        '    (select coalesce (estoque_reservado, 0) from sp_produto_esto' +
        'que_reservado(tb_pedido_compra_item.pdci_empresa, tb_pedido_comp' +
        'ra_item.pdci_produto, current_date)) as estoque_reservado, '
      
        '    (select coalesce (produto_estoque, 0) from sp_produto_estoqu' +
        'e(tb_pedido_compra_item.pdci_empresa, tb_pedido_compra_item.pdci' +
        '_produto, current_date) ) as estoque_produto,'
      '    tb_catalogo.cat_descricao'
      'from tb_pedido_compra_item'
      
        '   left outer join tb_catalogo on (tb_pedido_compra_item.pdci_em' +
        'presa = tb_catalogo.cat_empresa) and (tb_pedido_compra_item.pdci' +
        '_catalogo = tb_catalogo.cat_id)'
      
        '   left outer join tb_produto on (tb_pedido_compra_item.pdci_emp' +
        'resa = tb_produto.prd_empresa) and (tb_pedido_compra_item.pdci_p' +
        'roduto = tb_produto.prd_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_empresa = tb' +
        '_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_ma' +
        'rca.pmar_id)'
      
        '   left outer join tb_grade on (tb_pedido_compra_item.pdci_empre' +
        'sa = tb_grade.gra_empresa) and (tb_pedido_compra_item.pdci_grade' +
        ' = tb_grade.gra_id)'
      'where '
      '   ('
      '      (tb_pedido_compra_item.pdci_empresa = :pdci_empresa)'
      '   and '
      
        '      (tb_pedido_compra_item.pdci_pedido_compra = :pdci_pedido_c' +
        'ompra)'
      '   )'
      'order by tb_pedido_compra_item.pdci_sequencia ')
    Left = 96
    Top = 184
    ParamData = <
      item
        Name = 'PDCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PDCI_PEDIDO_COMPRA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_EMPRESA: TIntegerField
      FieldName = 'PDCI_EMPRESA'
      Origin = 'PDCI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_PEDIDO_COMPRA: TIntegerField
      FieldName = 'PDCI_PEDIDO_COMPRA'
      Origin = 'PDCI_PEDIDO_COMPRA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'PDCI_SEQUENCIA'
      Origin = 'PDCI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_PRODUTO: TIntegerField
      DisplayLabel = 'C'#243'digo Prod.'
      FieldName = 'PDCI_PRODUTO'
      Origin = 'PDCI_PRODUTO'
      Required = True
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_COD_ATACADO: TStringField
      Alignment = taRightJustify
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo Matriz'
      FieldName = 'PRD_COD_ATACADO'
      Origin = 'PRD_COD_ATACADO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_COD_FILIAL: TStringField
      Alignment = taRightJustify
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo Filial'
      FieldName = 'PRD_COD_FILIAL'
      Origin = 'PRD_COD_FILIAL'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o do Item'
      FieldName = 'PDCI_DESCRICAO'
      Origin = 'PDCI_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'PDCI_QUANTIDADE'
      Origin = 'PDCI_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO: TFMTBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'PDCI_VALOR_UNITARIO'
      Origin = 'PDCI_VALOR_UNITARIO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 10
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'PDCI_VALOR_TOTAL'
      Origin = 'PDCI_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_UNIDADE: TStringField
      DisplayLabel = 'UN'
      FieldName = 'PDCI_UNIDADE'
      Origin = 'PDCI_UNIDADE'
      Size = 3
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPMAR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Marca'
      FieldName = 'PMAR_DESCRICAO'
      Origin = 'PMAR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_ESTOQUE_MINIMO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'M'#237'nimo'
      FieldName = 'PRD_ESTOQUE_MINIMO'
      Origin = 'PRD_ESTOQUE_MINIMO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_QTDE_ARMOL: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Emb. Compra'
      FieldName = 'PRD_QTDE_ARMOL'
      Origin = 'PRD_QTDE_ARMOL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0'
      EditFormat = ',0'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMESTOQUE_PRODUTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Estoque'
      FieldName = 'ESTOQUE_PRODUTO'
      Origin = 'ESTOQUE_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_PRECO_VENDA: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Pre'#231'o Venda'
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_CATALOGO: TIntegerField
      DisplayLabel = 'Cat'#225'logo'
      FieldName = 'PDCI_CATALOGO'
      Origin = 'PDCI_CATALOGO'
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMCAT_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cat'#225'logo'
      FieldName = 'CAT_DESCRICAO'
      Origin = 'CAT_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_REFERENCIA: TStringField
      DisplayLabel = 'Refer'#234'ncia'
      FieldName = 'PDCI_REFERENCIA'
      Origin = 'PDCI_REFERENCIA'
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_TIPO_PRODUTO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo Produto'
      FieldName = 'PRD_TIPO_PRODUTO'
      Origin = 'PRD_TIPO_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMGRA_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Grade'
      FieldName = 'GRA_DESCRICAO'
      Origin = 'GRA_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_GRADE: TIntegerField
      DisplayLabel = 'Grade'
      FieldName = 'PDCI_GRADE'
      Origin = 'PDCI_GRADE'
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'PDCI_TIPO_PRODUTO'
      Origin = 'PDCI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE: TFMTBCDField
      DisplayLabel = 'Qtde Estoque'
      FieldName = 'PDCI_QTDE_ESTOQUE'
      Origin = 'PDCI_QTDE_ESTOQUE'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_CAIXA_MASTER: TBCDField
      DisplayLabel = 'Caixa Master'
      FieldName = 'PDCI_CAIXA_MASTER'
      Origin = 'PDCI_CAIXA_MASTER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PDCI_STATUS'
      Origin = 'PDCI_STATUS'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA: TFMTBCDField
      DisplayLabel = 'Qtde Recebida'
      FieldName = 'PDCI_QTDE_RECEBIDA'
      Origin = 'PDCI_QTDE_RECEBIDA'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_IPI: TBCDField
      DisplayLabel = 'Valor IPI'
      FieldName = 'PDCI_VALOR_IPI'
      Origin = 'PDCI_VALOR_IPI'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMESTOQUE_RESERVADO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Estoque Reservado'
      FieldName = 'ESTOQUE_RESERVADO'
      Origin = 'ESTOQUE_RESERVADO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMFC_ESTOQUE_DIPONIVEL: TCurrencyField
      DisplayLabel = 'Estoque Dispon'#237'vel'
      FieldKind = fkInternalCalc
      FieldName = 'FC_ESTOQUE_DIPONIVEL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_CAIXA_MASTER: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Caixa Master'
      FieldName = 'PRD_CAIXA_MASTER'
      Origin = 'PRD_CAIXA_MASTER'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryTB_PEDIDO_COMPRA: TFDQuery
    OnCalcFields = fdqryTB_PEDIDO_COMPRACalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoCompra
    SQL.Strings = (
      'select '
      '    tb_pedido_compra.pdc_empresa,'
      '    tb_pedido_compra.pdc_id,'
      '    tb_pedido_compra.pdc_dt_emissao,'
      '    tb_pedido_compra.pdc_dt_lancamento,'
      '    tb_pedido_compra.pdc_status,'
      '    tb_pedido_compra.pdc_destino,'
      '    tb_pedido_compra.pdc_fornecedor,'
      '    tb_pedido_compra.pdc_usuario,'
      '    tb_pedido_compra.pdc_valor_total,'
      '    tb_pedido_compra.pdc_dt_envio,'
      '    tb_pedido_compra.pdc_dt_recebimento,'
      '    tb_pedido_compra.pdc_enviado_email,'
      '    tb_pedido_compra.pdc_valor_desconto,'
      '    tb_pedido_compra.pdc_valor_frete,'
      '    tb_pedido_compra.pdc_valor_despesas,'
      '    tb_pedido_compra.pdc_valor_ipi,'
      '    tb_pedido_compra.pdc_pedido_forn'
      'from tb_pedido_compra'
      'where '
      '   ('
      '      (tb_pedido_compra.pdc_empresa = :pdc_empresa)'
      '   and '
      '      (tb_pedido_compra.pdc_id = :pdc_id)'
      '   )')
    Left = 288
    Top = 32
    ParamData = <
      item
        Name = 'PDC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PDC_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_PEDIDO_COMPRAPDC_EMPRESA: TIntegerField
      FieldName = 'PDC_EMPRESA'
      Origin = 'PDC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PEDIDO_COMPRAPDC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PDC_ID'
      Origin = 'PDC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PEDIDO_COMPRAPDC_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'PDC_DT_EMISSAO'
      Origin = 'PDC_DT_EMISSAO'
    end
    object fdqryTB_PEDIDO_COMPRAPDC_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e Hora Lan'#231'amento'
      FieldName = 'PDC_DT_LANCAMENTO'
      Origin = 'PDC_DT_LANCAMENTO'
    end
    object fdqryTB_PEDIDO_COMPRAPDC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PDC_STATUS'
      Origin = 'PDC_STATUS'
      Size = 1
    end
    object fdqryTB_PEDIDO_COMPRAPDC_DESTINO: TStringField
      DisplayLabel = 'Destino'
      FieldName = 'PDC_DESTINO'
      Origin = 'PDC_DESTINO'
      Size = 3
    end
    object fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR: TIntegerField
      DisplayLabel = 'Fornecedor'
      FieldName = 'PDC_FORNECEDOR'
      Origin = 'PDC_FORNECEDOR'
    end
    object fdqryTB_PEDIDO_COMPRAPDC_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'PDC_USUARIO'
      Origin = 'PDC_USUARIO'
    end
    object fdqryTB_PEDIDO_COMPRAPDC_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'PDC_VALOR_TOTAL'
      Origin = 'PDC_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_COMPRAPDC_DT_ENVIO: TDateField
      DisplayLabel = 'Dt. Envio'
      FieldName = 'PDC_DT_ENVIO'
      Origin = 'PDC_DT_ENVIO'
    end
    object fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO: TDateField
      DisplayLabel = 'Dt. Recebimento'
      FieldName = 'PDC_DT_RECEBIMENTO'
      Origin = 'PDC_DT_RECEBIMENTO'
    end
    object fdqryTB_PEDIDO_COMPRAPDC_ENVIADO_EMAIL: TStringField
      DisplayLabel = 'E-mail Enviado'
      FieldName = 'PDC_ENVIADO_EMAIL'
      Origin = 'PDC_ENVIADO_EMAIL'
      Size = 1
    end
    object fdqryTB_PEDIDO_COMPRAPDC_VALOR_DESCONTO: TBCDField
      FieldName = 'PDC_VALOR_DESCONTO'
      Origin = 'PDC_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_COMPRAPDC_VALOR_FRETE: TBCDField
      FieldName = 'PDC_VALOR_FRETE'
      Origin = 'PDC_VALOR_FRETE'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_COMPRAPDC_VALOR_DESPESAS: TBCDField
      FieldName = 'PDC_VALOR_DESPESAS'
      Origin = 'PDC_VALOR_DESPESAS'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_COMPRAPDC_VALOR_IPI: TBCDField
      FieldName = 'PDC_VALOR_IPI'
      Origin = 'PDC_VALOR_IPI'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_COMPRAFC_VALOR_VENDA: TCurrencyField
      DisplayLabel = 'Valor de Venda'
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_VENDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_PEDIDO_COMPRAFC_TOTAL_IPI: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_IPI'
    end
    object fdqryTB_PEDIDO_COMPRAFC_TOTAL_PEDIDO: TCurrencyField
      DisplayLabel = 'Total Pedido'
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_PEDIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_PEDIDO_COMPRAPDC_PEDIDO_FORN: TStringField
      DisplayLabel = 'Pedido Forn.'
      FieldName = 'PDC_PEDIDO_FORN'
      Origin = 'PDC_PEDIDO_FORN'
    end
  end
  object fdqryTB_PEDIDO_COMPRA_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoCompra
    SQL.Strings = (
      'select '
      '    tb_pedido_compra_item.pdci_empresa,'
      '    tb_pedido_compra_item.pdci_pedido_compra,'
      '    tb_pedido_compra_item.pdci_status,'
      '    tb_pedido_compra_item.pdci_sequencia,'
      '    tb_pedido_compra_item.pdci_produto,'
      '    tb_pedido_compra_item.pdci_grade,'
      '    tb_pedido_compra_item.pdci_referencia,'
      '    tb_pedido_compra_item.pdci_descricao,'
      '    tb_pedido_compra_item.pdci_quantidade,'
      '    tb_pedido_compra_item.pdci_qtde_recebida,'
      '    tb_pedido_compra_item.pdci_fator_conversao,'
      '    tb_pedido_compra_item.pdci_qtde_conversao,'
      '    tb_pedido_compra_item.pdci_qtde_estoque,'
      '    tb_pedido_compra_item.pdci_caixa_master,'
      '    tb_pedido_compra_item.pdci_valor_unitario,'
      '    tb_pedido_compra_item.pdci_valor_total,'
      '    tb_pedido_compra_item.pdci_unidade,'
      '    tb_pedido_compra_item.pdci_tipo_produto,'
      '    tb_pedido_compra_item.pdci_catalogo,'
      '    tb_pedido_compra_item.pdci_valor_ipi'
      'from tb_pedido_compra_item'
      'where '
      '   ('
      '      (tb_pedido_compra_item.pdci_empresa = :pdci_empresa)'
      '   and '
      
        '      (tb_pedido_compra_item.pdci_pedido_compra = :pdci_pedido_c' +
        'ompra)'
      '   and '
      '      (tb_pedido_compra_item.pdci_sequencia = :pdci_sequencia)'
      '   )')
    Left = 288
    Top = 133
    ParamData = <
      item
        Name = 'PDCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PDCI_PEDIDO_COMPRA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PDCI_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_EMPRESA: TIntegerField
      FieldName = 'PDCI_EMPRESA'
      Origin = 'PDCI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_PEDIDO_COMPRA: TIntegerField
      DisplayLabel = 'Pedido Compra'
      FieldName = 'PDCI_PEDIDO_COMPRA'
      Origin = 'PDCI_PEDIDO_COMPRA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'PDCI_SEQUENCIA'
      Origin = 'PDCI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'PDCI_PRODUTO'
      Origin = 'PDCI_PRODUTO'
      Required = True
    end
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o do Item'
      FieldName = 'PDCI_DESCRICAO'
      Origin = 'PDCI_DESCRICAO'
      Size = 100
    end
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'PDCI_QUANTIDADE'
      Origin = 'PDCI_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO: TFMTBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'PDCI_VALOR_UNITARIO'
      Origin = 'PDCI_VALOR_UNITARIO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 10
    end
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'PDCI_VALOR_TOTAL'
      Origin = 'PDCI_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_UNIDADE: TStringField
      DisplayLabel = 'Unidade'
      FieldName = 'PDCI_UNIDADE'
      Origin = 'PDCI_UNIDADE'
      Size = 3
    end
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_CATALOGO: TIntegerField
      DisplayLabel = 'Cat'#225'logo'
      FieldName = 'PDCI_CATALOGO'
      Origin = 'PDCI_CATALOGO'
    end
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PDCI_STATUS'
      Origin = 'PDCI_STATUS'
      Size = 1
    end
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA: TFMTBCDField
      DisplayLabel = 'Qtde Recebida'
      FieldName = 'PDCI_QTDE_RECEBIDA'
      Origin = 'PDCI_QTDE_RECEBIDA'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_GRADE: TIntegerField
      DisplayLabel = 'Grade'
      FieldName = 'PDCI_GRADE'
      Origin = 'PDCI_GRADE'
    end
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_REFERENCIA: TStringField
      DisplayLabel = 'Refer'#234'ncia'
      FieldName = 'PDCI_REFERENCIA'
      Origin = 'PDCI_REFERENCIA'
    end
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'PDCI_TIPO_PRODUTO'
      Origin = 'PDCI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE: TFMTBCDField
      DisplayLabel = 'Qtde Estoque'
      FieldName = 'PDCI_QTDE_ESTOQUE'
      Origin = 'PDCI_QTDE_ESTOQUE'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_CAIXA_MASTER: TBCDField
      DisplayLabel = 'Caixa Master'
      FieldName = 'PDCI_CAIXA_MASTER'
      Origin = 'PDCI_CAIXA_MASTER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_IPI: TBCDField
      DisplayLabel = 'Valor IPI'
      FieldName = 'PDCI_VALOR_IPI'
      Origin = 'PDCI_VALOR_IPI'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_FATOR_CONVERSAO: TStringField
      DisplayLabel = 'Fator Convers'#227'o'
      FieldName = 'PDCI_FATOR_CONVERSAO'
      Origin = 'PDCI_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_CONVERSAO: TBCDField
      DisplayLabel = 'Qtde Convers'#227'o'
      FieldName = 'PDCI_QTDE_CONVERSAO'
      Origin = 'PDCI_QTDE_CONVERSAO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
  end
  object dsLISTA_PEDIDO_COMPRA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PEDIDO_COMPRA
    Left = 96
    Top = 133
  end
  object dsTB_PEDIDO_COMPRA: TDataSource
    DataSet = fdqryTB_PEDIDO_COMPRA
    Left = 288
    Top = 81
  end
  object dsLISTA_PEDIDO_COMPRA_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PEDIDO_COMPRA_ITEM
    Left = 96
    Top = 232
  end
  object dsTB_PEDIDO_COMPRA_ITEM: TDataSource
    DataSet = fdqryTB_PEDIDO_COMPRA_ITEM
    Left = 288
    Top = 184
  end
  object fdqryRel_Pedido_Compra: TFDQuery
    Active = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoCompra
    SQL.Strings = (
      'select '
      '    tb_produto.prd_empresa,'
      '    tb_pedido_compra.pdc_id,'
      '    tb_pedido_compra.pdc_dt_emissao,'
      '    tb_pedido_compra.pdc_responsavel_pedido,'
      '    tb_pedido_compra.pdc_tipo_frete,'
      '    tb_fornecedor.for_id,'
      '    tb_fornecedor.for_rsocial_nome,'
      '    tb_fornecedor.for_email,'
      '    tb_produto.prd_id,'
      
        '    coalesce (tb_produto.prd_cod_atacado, tb_produto.prd_id) as ' +
        'prd_cod_atacado,'
      '    tb_produto.prd_cod_filial,'
      '    tb_pedido_compra_item.pdci_descricao,'
      '    tb_prod_marca.pmar_descricao,'
      '    tb_pedido_compra_item.pdci_unidade,'
      '    tb_produto.prd_qtde_armol,'
      '    tb_produto.prd_caixa_master,'
      '    tb_produto.prd_estoque_minimo,'
      '    tb_pedido_compra_item.pdci_quantidade,'
      '    tb_pedido_compra_item.pdci_valor_unitario,'
      '    tb_pedido_compra_item.pdci_referencia,'
      '    tb_pedido_compra_item.pdci_sequencia,'
      
        '    (select coalesce (produto_estoque, 0) from sp_produto_estoqu' +
        'e (tb_produto.prd_empresa, tb_produto.prd_id, current_date) ) as' +
        ' estoque_produto,'
      
        '    (select coalesce (produto_estoque, 0) from sp_produto_estoqu' +
        'e_nf (tb_produto.prd_empresa, tb_produto.prd_id, current_date) )' +
        ' as estoque_produto_nf,'
      '    tb_pedido_compra.pdc_endereco_entrega,'
      '    tb_produto_tributo.prdt_icms_cst,'
      '    tb_produto_tributo.prdt_icms_csosn,'
      '    tb_produto_tributo.prdt_icms_aliq,'
      '    tb_produto.prd_ncm,'
      
        '    (select first 1 tb_prod_codigo_barras.prdc_cod_barras from t' +
        'b_prod_codigo_barras   '
      
        '     where (tb_prod_codigo_barras.prdc_empresa = :pdci_empresa) ' +
        '                 '
      
        '           and (tb_prod_codigo_barras.prdc_produto = tb_produto.' +
        'prd_id)'
      '           and (tb_prod_codigo_barras.prdc_principal =  '#39'S'#39')'
      '    ) as prd_barras'
      'from tb_pedido_compra_item'
      
        '   left outer join tb_produto on (tb_pedido_compra_item.pdci_emp' +
        'resa = tb_produto.prd_empresa) and (tb_pedido_compra_item.pdci_p' +
        'roduto = tb_produto.prd_id)'
      
        '   left outer join tb_produto_tributo on (tb_pedido_compra_item.' +
        'pdci_empresa = tb_produto_tributo.prdt_empresa) and (tb_pedido_c' +
        'ompra_item.pdci_produto = tb_produto_tributo.prdt_produto)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_empresa = tb' +
        '_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_ma' +
        'rca.pmar_id)'
      
        '   left outer join tb_pedido_compra on (tb_pedido_compra_item.pd' +
        'ci_empresa = tb_pedido_compra.pdc_empresa) and (tb_pedido_compra' +
        '_item.pdci_pedido_compra = tb_pedido_compra.pdc_id)'
      
        '   left outer join tb_fornecedor on (tb_pedido_compra.pdc_empres' +
        'a = tb_fornecedor.for_empresa) and (tb_pedido_compra.pdc_fornece' +
        'dor = tb_fornecedor.for_id)'
      'where '
      '   ('
      '      (tb_pedido_compra_item.pdci_empresa = :pdci_empresa)'
      '   and '
      
        '      (tb_pedido_compra_item.pdci_pedido_compra = :pdci_pedido_c' +
        'ompra)'
      '   )'
      
        'order by tb_prod_marca.pmar_descricao, tb_pedido_compra_item.pdc' +
        'i_descricao')
    Left = 664
    Top = 32
    ParamData = <
      item
        Name = 'PDCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PDCI_PEDIDO_COMPRA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryRel_Pedido_CompraPRD_EMPRESA: TIntegerField
      FieldName = 'PRD_EMPRESA'
      Origin = 'PRD_EMPRESA'
    end
    object fdqryRel_Pedido_CompraPDC_ID: TIntegerField
      FieldName = 'PDC_ID'
      Origin = 'PDC_ID'
    end
    object fdqryRel_Pedido_CompraPDC_DT_EMISSAO: TDateField
      FieldName = 'PDC_DT_EMISSAO'
      Origin = 'PDC_DT_EMISSAO'
    end
    object fdqryRel_Pedido_CompraPDC_RESPONSAVEL_PEDIDO: TStringField
      FieldName = 'PDC_RESPONSAVEL_PEDIDO'
      Origin = 'PDC_RESPONSAVEL_PEDIDO'
      Size = 50
    end
    object fdqryRel_Pedido_CompraPDC_TIPO_FRETE: TStringField
      FieldName = 'PDC_TIPO_FRETE'
      Origin = 'PDC_TIPO_FRETE'
      Size = 3
    end
    object fdqryRel_Pedido_CompraFOR_ID: TIntegerField
      FieldName = 'FOR_ID'
      Origin = 'FOR_ID'
    end
    object fdqryRel_Pedido_CompraFOR_RSOCIAL_NOME: TStringField
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryRel_Pedido_CompraFOR_EMAIL: TStringField
      FieldName = 'FOR_EMAIL'
      Origin = 'FOR_EMAIL'
      Size = 50
    end
    object fdqryRel_Pedido_CompraPRD_ID: TIntegerField
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
    end
    object fdqryRel_Pedido_CompraPRD_COD_ATACADO: TStringField
      FieldName = 'PRD_COD_ATACADO'
      Origin = 'PRD_COD_ATACADO'
    end
    object fdqryRel_Pedido_CompraPRD_COD_FILIAL: TStringField
      FieldName = 'PRD_COD_FILIAL'
      Origin = 'PRD_COD_FILIAL'
    end
    object fdqryRel_Pedido_CompraPDCI_DESCRICAO: TStringField
      FieldName = 'PDCI_DESCRICAO'
      Origin = 'PDCI_DESCRICAO'
      Size = 100
    end
    object fdqryRel_Pedido_CompraPMAR_DESCRICAO: TStringField
      FieldName = 'PMAR_DESCRICAO'
      Origin = 'PMAR_DESCRICAO'
      Size = 100
    end
    object fdqryRel_Pedido_CompraPDCI_UNIDADE: TStringField
      FieldName = 'PDCI_UNIDADE'
      Origin = 'PDCI_UNIDADE'
      Size = 3
    end
    object fdqryRel_Pedido_CompraPRD_QTDE_ARMOL: TBCDField
      FieldName = 'PRD_QTDE_ARMOL'
      Origin = 'PRD_QTDE_ARMOL'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Pedido_CompraPRD_CAIXA_MASTER: TBCDField
      FieldName = 'PRD_CAIXA_MASTER'
      Origin = 'PRD_CAIXA_MASTER'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Pedido_CompraPRD_ESTOQUE_MINIMO: TIntegerField
      FieldName = 'PRD_ESTOQUE_MINIMO'
      Origin = 'PRD_ESTOQUE_MINIMO'
    end
    object fdqryRel_Pedido_CompraPDCI_QUANTIDADE: TFMTBCDField
      FieldName = 'PDCI_QUANTIDADE'
      Origin = 'PDCI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryRel_Pedido_CompraPDCI_VALOR_UNITARIO: TFMTBCDField
      FieldName = 'PDCI_VALOR_UNITARIO'
      Origin = 'PDCI_VALOR_UNITARIO'
      Precision = 18
      Size = 10
    end
    object fdqryRel_Pedido_CompraPDCI_REFERENCIA: TStringField
      FieldName = 'PDCI_REFERENCIA'
      Origin = 'PDCI_REFERENCIA'
    end
    object fdqryRel_Pedido_CompraPDCI_SEQUENCIA: TIntegerField
      FieldName = 'PDCI_SEQUENCIA'
      Origin = 'PDCI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRel_Pedido_CompraESTOQUE_PRODUTO: TBCDField
      FieldName = 'ESTOQUE_PRODUTO'
      Origin = 'ESTOQUE_PRODUTO'
      Precision = 18
    end
    object fdqryRel_Pedido_CompraESTOQUE_PRODUTO_NF: TBCDField
      FieldName = 'ESTOQUE_PRODUTO_NF'
      Origin = 'ESTOQUE_PRODUTO_NF'
      Precision = 18
    end
    object fdqryRel_Pedido_CompraPDC_ENDERECO_ENTREGA: TStringField
      FieldName = 'PDC_ENDERECO_ENTREGA'
      Origin = 'PDC_ENDERECO_ENTREGA'
      Size = 200
    end
    object fdqryRel_Pedido_CompraPRDT_ICMS_CST: TStringField
      FieldName = 'PRDT_ICMS_CST'
      Origin = 'PRDT_ICMS_CST'
      Size = 2
    end
    object fdqryRel_Pedido_CompraPRDT_ICMS_CSOSN: TStringField
      FieldName = 'PRDT_ICMS_CSOSN'
      Origin = 'PRDT_ICMS_CSOSN'
      Size = 4
    end
    object fdqryRel_Pedido_CompraPRDT_ICMS_ALIQ: TBCDField
      FieldName = 'PRDT_ICMS_ALIQ'
      Origin = 'PRDT_ICMS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Pedido_CompraPRD_NCM: TStringField
      FieldName = 'PRD_NCM'
      Origin = 'PRD_NCM'
      Size = 8
    end
    object fdqryRel_Pedido_CompraPRD_BARRAS: TStringField
      FieldName = 'PRD_BARRAS'
      Origin = 'PRD_BARRAS'
    end
  end
  object frxdbdtstRel_Pedido_Compra: TfrxDBDataset
    UserName = 'frxdbdtstRel_Pedido_Compra'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PRD_EMPRESA=PRD_EMPRESA'
      'PRD_ID=PRD_ID'
      'PRD_BARRAS_ID=PRD_BARRAS_ID'
      'PDCI_DESCRICAO=PDCI_DESCRICAO'
      'PMAR_DESCRICAO=PMAR_DESCRICAO'
      'PDCI_UNIDADE=PDCI_UNIDADE'
      'PRD_CAIXA_MASTER=PRD_CAIXA_MASTER'
      'PRD_ESTOQUE_MINIMO=PRD_ESTOQUE_MINIMO'
      'PDCI_QUANTIDADE=PDCI_QUANTIDADE'
      'PDCI_VALOR_UNITARIO=PDCI_VALOR_UNITARIO'
      'PDCI_REFERENCIA=PDCI_REFERENCIA'
      'PDC_ID=PDC_ID'
      'PDC_DT_EMISSAO=PDC_DT_EMISSAO'
      'PDC_RESPONSAVEL_PEDIDO=PDC_RESPONSAVEL_PEDIDO'
      'PDC_TIPO_FRETE=PDC_TIPO_FRETE'
      'FOR_ID=FOR_ID'
      'FOR_RSOCIAL_NOME=FOR_RSOCIAL_NOME'
      'FOR_EMAIL=FOR_EMAIL'
      'PRD_COD_ATACADO=PRD_COD_ATACADO'
      'PRD_COD_FILIAL=PRD_COD_FILIAL'
      'PRD_QTDE_ARMOL=PRD_QTDE_ARMOL'
      'PDCI_SEQUENCIA=PDCI_SEQUENCIA'
      'ESTOQUE_PRODUTO=ESTOQUE_PRODUTO'
      'ESTOQUE_PRODUTO_NF=ESTOQUE_PRODUTO_NF'
      'PDC_ENDERECO_ENTREGA=PDC_ENDERECO_ENTREGA'
      'PRDT_ICMS_CST=PRDT_ICMS_CST'
      'PRDT_ICMS_CSOSN=PRDT_ICMS_CSOSN'
      'PRDT_ICMS_ALIQ=PRDT_ICMS_ALIQ'
      'PRD_NCM=PRD_NCM'
      'PRD_BARRAS=PRD_BARRAS')
    DataSet = fdqryRel_Pedido_Compra
    BCDToCurrency = False
    Left = 664
    Top = 81
  end
  object fdqryTB_PEDIDO_COMPRA_CONF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoCompra
    SQL.Strings = (
      'select '
      '    tb_pedido_compra_config.pdcc_empresa,'
      '    tb_pedido_compra_config.pdcc_host,'
      '    tb_pedido_compra_config.pdcc_email,'
      '    tb_pedido_compra_config.pdcc_senha,'
      '    tb_pedido_compra_config.pdcc_porta,'
      '    tb_pedido_compra_config.pdcc_timeout,'
      '    tb_pedido_compra_config.pdcc_assunto,'
      '    tb_pedido_compra_config.pdcc_mensagem,'
      '    tb_pedido_compra_config.pdcc_email_matriz,'
      '    tb_pedido_compra_config.pdcc_email_filial,'
      '    tb_pedido_compra_config.pdcc_caminho_pedido_enviado '
      'from tb_pedido_compra_config'
      'where '
      '   ('
      '      (tb_pedido_compra_config.pdcc_empresa = :pdcc_empresa)'
      '   )')
    Left = 496
    Top = 133
    ParamData = <
      item
        Name = 'PDCC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_PEDIDO_COMPRA_CONFPDCC_EMPRESA: TIntegerField
      FieldName = 'PDCC_EMPRESA'
      Origin = 'PDCC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PEDIDO_COMPRA_CONFPDCC_HOST: TStringField
      DisplayLabel = 'Host'
      FieldName = 'PDCC_HOST'
      Origin = 'PDCC_HOST'
      Size = 100
    end
    object fdqryTB_PEDIDO_COMPRA_CONFPDCC_EMAIL: TStringField
      DisplayLabel = 'E-mail'
      FieldName = 'PDCC_EMAIL'
      Origin = 'PDCC_EMAIL'
      Size = 100
    end
    object fdqryTB_PEDIDO_COMPRA_CONFPDCC_SENHA: TStringField
      DisplayLabel = 'Senha'
      FieldName = 'PDCC_SENHA'
      Origin = 'PDCC_SENHA'
      Size = 50
    end
    object fdqryTB_PEDIDO_COMPRA_CONFPDCC_PORTA: TIntegerField
      DisplayLabel = 'Porta'
      FieldName = 'PDCC_PORTA'
      Origin = 'PDCC_PORTA'
    end
    object fdqryTB_PEDIDO_COMPRA_CONFPDCC_TIMEOUT: TIntegerField
      DisplayLabel = 'Time out'
      FieldName = 'PDCC_TIMEOUT'
      Origin = 'PDCC_TIMEOUT'
    end
    object fdqryTB_PEDIDO_COMPRA_CONFPDCC_ASSUNTO: TStringField
      DisplayLabel = 'Assunto'
      FieldName = 'PDCC_ASSUNTO'
      Origin = 'PDCC_ASSUNTO'
      Size = 100
    end
    object fdqryTB_PEDIDO_COMPRA_CONFPDCC_MENSAGEM: TBlobField
      DisplayLabel = 'Mensagem'
      FieldName = 'PDCC_MENSAGEM'
      Origin = 'PDCC_MENSAGEM'
    end
    object fdqryTB_PEDIDO_COMPRA_CONFPDCC_EMAIL_MATRIZ: TStringField
      DisplayLabel = 'E-mail Matriz'
      FieldName = 'PDCC_EMAIL_MATRIZ'
      Origin = 'PDCC_EMAIL_MATRIZ'
      Size = 100
    end
    object fdqryTB_PEDIDO_COMPRA_CONFPDCC_EMAIL_FILIAL: TStringField
      DisplayLabel = 'E-mail Filial 02'
      FieldName = 'PDCC_EMAIL_FILIAL'
      Origin = 'PDCC_EMAIL_FILIAL'
      Size = 100
    end
    object fdqryTB_PEDIDO_COMPRA_CONFPDCC_CAMINHO_PEDIDO_ENVIADO: TStringField
      DisplayLabel = 'Caminho Pedido Enviado'
      FieldName = 'PDCC_CAMINHO_PEDIDO_ENVIADO'
      Origin = 'PDCC_CAMINHO_PEDIDO_ENVIADO'
      Size = 100
    end
  end
  object dsPEDIDO_COMPRA_CONF: TDataSource
    DataSet = fdqryTB_PEDIDO_COMPRA_CONF
    Left = 496
    Top = 184
  end
  object fdqryPESQUISA_PEDIDO_COMPRA: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_pedido_compra.pdc_empresa,'
      '    tb_pedido_compra.pdc_id,'
      '    tb_pedido_compra.pdc_dt_emissao,'
      '    tb_pedido_compra.pdc_dt_lancamento,'
      '    tb_pedido_compra.pdc_status,'
      '    tb_pedido_compra.pdc_destino,'
      '    tb_pedido_compra.pdc_fornecedor,'
      '    tb_pedido_compra.pdc_usuario,'
      '    tb_pedido_compra.pdc_valor_total,'
      '    tb_pedido_compra.pdc_dt_envio,'
      '    tb_pedido_compra.pdc_dt_recebimento,'
      '    tb_pedido_compra.pdc_enviado_email'
      'from tb_pedido_compra'
      'where '
      '   ('
      '      (tb_pedido_compra.pdc_empresa = :pdc_empresa)'
      '   and '
      '      (tb_pedido_compra.pdc_id = :pdc_id)'
      '   )')
    Left = 496
    Top = 32
    ParamData = <
      item
        Name = 'PDC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PDC_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_EMPRESA: TIntegerField
      FieldName = 'PDC_EMPRESA'
      Origin = 'PDC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_ID: TIntegerField
      FieldName = 'PDC_ID'
      Origin = 'PDC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_DT_EMISSAO: TDateField
      FieldName = 'PDC_DT_EMISSAO'
      Origin = 'PDC_DT_EMISSAO'
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'PDC_DT_LANCAMENTO'
      Origin = 'PDC_DT_LANCAMENTO'
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_STATUS: TStringField
      FieldName = 'PDC_STATUS'
      Origin = 'PDC_STATUS'
      Size = 1
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_DESTINO: TStringField
      FieldName = 'PDC_DESTINO'
      Origin = 'PDC_DESTINO'
      Size = 3
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_FORNECEDOR: TIntegerField
      FieldName = 'PDC_FORNECEDOR'
      Origin = 'PDC_FORNECEDOR'
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_USUARIO: TIntegerField
      FieldName = 'PDC_USUARIO'
      Origin = 'PDC_USUARIO'
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_VALOR_TOTAL: TBCDField
      FieldName = 'PDC_VALOR_TOTAL'
      Origin = 'PDC_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_DT_ENVIO: TDateField
      FieldName = 'PDC_DT_ENVIO'
      Origin = 'PDC_DT_ENVIO'
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_DT_RECEBIMENTO: TDateField
      FieldName = 'PDC_DT_RECEBIMENTO'
      Origin = 'PDC_DT_RECEBIMENTO'
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_ENVIADO_EMAIL: TStringField
      FieldName = 'PDC_ENVIADO_EMAIL'
      Origin = 'PDC_ENVIADO_EMAIL'
      Size = 1
    end
  end
  object dsPESQUISA_PEDIDO_COMPRA: TDataSource
    DataSet = fdqryPESQUISA_PEDIDO_COMPRA
    Left = 496
    Top = 81
  end
  object fdqryREL_ITENS_COMPRADOS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoCompra
    SQL.Strings = (
      'select '
      '    tb_pedido_compra_item.pdci_empresa,'
      '    tb_pedido_compra_item.pdci_produto,'
      '    tb_produto.prd_descricao,'
      
        '    sum(coalesce(tb_pedido_compra_item.pdci_quantidade,0)) as qt' +
        'de_pedida,'
      
        '    sum(coalesce(tb_pedido_compra_item.pdci_qtde_recebida,0)) as' +
        ' qtde_recebida,'
      
        '    sum(coalesce(tb_pedido_compra_item.pdci_qtde_estoque,0)) as ' +
        'qtde_estoque,'
      
        '    sum(coalesce(tb_pedido_compra_item.pdci_valor_total,0)) as v' +
        'alor_total,'
      '    tb_produto.prd_un_venda,'
      
        '    (select coalesce (produto_estoque, 0) from sp_produto_estoqu' +
        'e(tb_pedido_compra_item.pdci_empresa, tb_pedido_compra_item.pdci' +
        '_produto, current_date) ) as estoque_produto,'
      '    tb_pedido_compra_item.pdci_unidade,'
      
        '    case :quebra when '#39'GRUPO'#39' then coalesce(tb_produto.prd_grupo' +
        ', 0)'
      
        '                 when '#39'MARCA'#39' then coalesce(tb_produto.prd_marca' +
        ', 0)'
      
        '                 when '#39'FORNECEDOR'#39' then coalesce(tb_pedido_compr' +
        'a.pdc_fornecedor, 0)'
      '    end as COD_QUEBRA,'
      
        '    case :quebra when '#39'GRUPO'#39' then coalesce(trim(tb_prod_grupo.p' +
        'gru_descricao), '#39' SEM GRUPO'#39')'
      
        '                 when '#39'MARCA'#39' then coalesce(trim(tb_prod_marca.p' +
        'mar_descricao), '#39' SEM MARCA'#39')'
      
        '                 when '#39'FORNECEDOR'#39' then coalesce(trim(tb_fornece' +
        'dor.for_rsocial_nome), '#39' SEM FORNECEDOR'#39')'
      '    end as DESC_QUEBRA,'
      '    cast(:quebra as varchar(20)) as QUEBRA'
      'from tb_pedido_compra_item'
      
        '   inner join tb_pedido_compra on (tb_pedido_compra_item.pdci_em' +
        'presa = tb_pedido_compra.pdc_empresa) and (tb_pedido_compra_item' +
        '.pdci_pedido_compra = tb_pedido_compra.pdc_id)'
      
        '   left outer join tb_fornecedor on (tb_pedido_compra.pdc_empres' +
        'a = tb_fornecedor.for_empresa) and (tb_pedido_compra.pdc_fornece' +
        'dor = tb_fornecedor.for_id)'
      
        '   inner join tb_produto on (tb_pedido_compra_item.pdci_empresa ' +
        '= tb_produto.prd_empresa) and (tb_pedido_compra_item.pdci_produt' +
        'o = tb_produto.prd_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_empresa = tb' +
        '_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_ma' +
        'rca.pmar_id)'
      
        '   left outer join tb_prod_grupo on (tb_produto.prd_empresa = tb' +
        '_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_gr' +
        'upo.pgru_id)'
      'where '
      '   ('
      '      (tb_pedido_compra_item.pdci_empresa = :empresa)'
      '   and '
      '      (tb_pedido_compra.pdc_status = '#39'R'#39')'
      '   and '
      
        '      (tb_pedido_compra.pdc_dt_recebimento between :dt_inicial a' +
        'nd :dt_final)'
      '   )'
      
        '   group by COD_QUEBRA, DESC_QUEBRA, tb_pedido_compra_item.pdci_' +
        'empresa, tb_pedido_compra_item.pdci_produto, tb_produto.prd_desc' +
        'ricao, tb_pedido_compra_item.pdci_unidade, tb_produto.prd_un_ven' +
        'da'
      '   order by DESC_QUEBRA, tb_produto.prd_descricao')
    Left = 848
    Top = 32
    ParamData = <
      item
        Name = 'QUEBRA'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 10
        Value = Null
      end
      item
        Name = 'EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DT_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DT_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryREL_ITENS_COMPRADOSPDCI_PRODUTO: TIntegerField
      FieldName = 'PDCI_PRODUTO'
      Origin = 'PDCI_PRODUTO'
      Required = True
    end
    object fdqryREL_ITENS_COMPRADOSPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_ITENS_COMPRADOSQTDE_PEDIDA: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'QTDE_PEDIDA'
      Origin = 'QTDE_PEDIDA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 6
    end
    object fdqryREL_ITENS_COMPRADOSQTDE_RECEBIDA: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'QTDE_RECEBIDA'
      Origin = 'QTDE_RECEBIDA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 6
    end
    object fdqryREL_ITENS_COMPRADOSQTDE_ESTOQUE: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'QTDE_ESTOQUE'
      Origin = 'QTDE_ESTOQUE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 6
    end
    object fdqryREL_ITENS_COMPRADOSVALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_TOTAL'
      Origin = 'VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_ITENS_COMPRADOSPDCI_UNIDADE: TStringField
      FieldName = 'PDCI_UNIDADE'
      Origin = 'PDCI_UNIDADE'
      Size = 3
    end
    object fdqryREL_ITENS_COMPRADOSCOD_QUEBRA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'COD_QUEBRA'
      Origin = 'COD_QUEBRA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_ITENS_COMPRADOSDESC_QUEBRA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DESC_QUEBRA'
      Origin = 'DESC_QUEBRA'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_ITENS_COMPRADOSPDCI_EMPRESA: TIntegerField
      FieldName = 'PDCI_EMPRESA'
      Origin = 'PDCI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_ITENS_COMPRADOSPRD_UN_VENDA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      ProviderFlags = []
      ReadOnly = True
      Size = 3
    end
    object fdqryREL_ITENS_COMPRADOSESTOQUE_PRODUTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'ESTOQUE_PRODUTO'
      Origin = 'ESTOQUE_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryREL_ITENS_COMPRADOSQUEBRA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'QUEBRA'
      Origin = 'QUEBRA'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object frxdbdtstREL_ITENS_COMPRADOS: TfrxDBDataset
    UserName = 'frxDBDataset1'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PDCI_PRODUTO=PDCI_PRODUTO'
      'PRD_DESCRICAO=PRD_DESCRICAO'
      'QTDE_PEDIDA=QTDE_PEDIDA'
      'QTDE_RECEBIDA=QTDE_RECEBIDA'
      'QTDE_ESTOQUE=QTDE_ESTOQUE'
      'VALOR_TOTAL=VALOR_TOTAL'
      'PDCI_UNIDADE=PDCI_UNIDADE'
      'COD_QUEBRA=COD_QUEBRA'
      'DESC_QUEBRA=DESC_QUEBRA'
      'PDCI_EMPRESA=PDCI_EMPRESA'
      'PRD_UN_VENDA=PRD_UN_VENDA'
      'ESTOQUE_PRODUTO=ESTOQUE_PRODUTO'
      'QUEBRA=QUEBRA')
    DataSet = fdqryREL_ITENS_COMPRADOS
    BCDToCurrency = False
    Left = 848
    Top = 81
  end
  object frxRelItensComprados: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 42648.454195439820000000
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
    Left = 848
    Top = 141
    Datasets = <
      item
        DataSet = frxdbdtstREL_ITENS_COMPRADOS
        DataSetName = 'frxDBDataset1'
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
    object RelPedidosVenda: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 393.071120000000000000
        Width = 1046.929810000000000000
        object Memo4: TfrxMemoView
          Top = 1.000000000000000000
          Width = 638.740570000000000000
          Height = 15.118110236220500000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Align = baRight
          Left = 971.339210000000000000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 15.118110236220500000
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
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 226.771800000000000000
        Width = 1046.929810000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstREL_ITENS_COMPRADOS
        DataSetName = 'frxDBDataset1'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 1046.929810000000000000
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
          Left = 85.464750000000000000
          Top = 2.000000000000000000
          Width = 337.511811020000000000
          Height = 15.118110240000000000
          DataField = 'PRD_DESCRICAO'
          DataSet = frxdbdtstREL_ITENS_COMPRADOS
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."PRD_DESCRICAO"]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDOPEV_SUB_TOTAL: TfrxMemoView
          Left = 497.645950000000000000
          Top = 2.000000000000000000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_ITENS_COMPRADOS
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDataset1."QTDE_PEDIDA"]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDOPEV_VALOR_TOTAL: TfrxMemoView
          Left = 877.173780000000000000
          Top = 2.000000000000000000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          DataField = 'ESTOQUE_PRODUTO'
          DataSet = frxdbdtstREL_ITENS_COMPRADOS
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDataset1."ESTOQUE_PRODUTO"]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDOPEV_ID: TfrxMemoView
          Left = 1.559060000000000000
          Top = 2.000000000000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDataset1."PDCI_PRODUTO"]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDOFPG_DESCRICAO: TfrxMemoView
          Left = 425.748348820000000000
          Top = 2.000000000000000000
          Width = 68.031491180000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_ITENS_COMPRADOS
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDataset1."PDCI_UNIDADE"]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDOPEV_VALOR_DESCONTO: TfrxMemoView
          Left = 590.984540000000000000
          Top = 2.000000000000000000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_ITENS_COMPRADOS
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDataset1."QTDE_RECEBIDA"]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDOPEV_VALOR_ACRESCIMO: TfrxMemoView
          Left = 686.197280000000000000
          Top = 2.000000000000000000
          Width = 90.708671180000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_ITENS_COMPRADOS
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDataset1."QTDE_ESTOQUE"]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 781.465060000000000000
          Top = 2.000000000000000000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          DataField = 'VALOR_TOTAL'
          DataSet = frxdbdtstREL_ITENS_COMPRADOS
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDataset1."VALOR_TOTAL"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 972.339210000000000000
          Top = 2.000000000000000000
          Width = 71.811021180000000000
          Height = 15.118110240000000000
          DataField = 'PRD_UN_VENDA'
          DataSet = frxdbdtstREL_ITENS_COMPRADOS
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDataset1."PRD_UN_VENDA"]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 102.047310000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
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
        object Memo10: TfrxMemoView
          Left = 687.874460000000000000
          Top = 35.015745590000000000
          Width = 359.055350000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vEndEmpresa1]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 687.874460000000000000
          Top = 64.251966060000000000
          Width = 359.055350000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vEndEmpresa2]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 1.559060000000000000
          Top = 3.779530000000001000
          Width = 374.173470000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 1.559060000000000000
          Top = 36.015770000000010000
          Width = 684.094930000000000000
          Height = 30.236230240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          Left = 1.559060000000000000
          Top = 68.031540000000010000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo15: TfrxMemoView
          Left = 153.519790000000000000
          Top = 68.031583940000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo16: TfrxMemoView
          Left = 66.590600000000000000
          Top = 68.031583940000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo18: TfrxMemoView
          Left = 687.874691890000000000
          Top = 7.779530000000001000
          Width = 359.055118110000000000
          Height = 18.897637800000000000
          Memo.UTF8W = (
            '[vNomeEmpresa]')
        end
        object Memo17: TfrxMemoView
          Left = 194.315090000000000000
          Top = 68.031540000000010000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo6: TfrxMemoView
          Left = 1.559060000000000000
          Top = 85.606370000000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Produto')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 85.464750000000000000
          Top = 85.606370000000000000
          Width = 337.511811020000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Descri'#231#227'o Produto')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 590.984540000000000000
          Top = 85.606370000000000000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Qtde Recebida')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 425.748348820000000000
          Top = 85.606370000000000000
          Width = 68.031491180000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'UN Compra')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 686.197280000000000000
          Top = 85.606370000000000000
          Width = 90.708671180000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Mov. Estoque')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 877.173780000000000000
          Top = 85.606370000000000000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Estoque Atual')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 497.645950000000000000
          Top = 85.606370000000000000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Qtde Pedida')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 781.465060000000000000
          Top = 85.606370000000000000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Total')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 972.339210000000000000
          Top = 85.606370000000000000
          Width = 71.811021180000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'UN Estoque')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 181.417440000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBDataset1."COD_QUEBRA"'
        object Memo31: TfrxMemoView
          Align = baClient
          Width = 1046.929810000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 1.559060000000000000
          Top = 3.000000000000000000
          Width = 900.817319720000000000
          Height = 15.118107800000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            
              '[frxDBDataset1."QUEBRA"]: [frxDBDataset1."COD_QUEBRA"]  -  [frxD' +
              'BDataset1."DESC_QUEBRA"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        Height = 18.897637800000000000
        Top = 268.346630000000000000
        Width = 1046.929810000000000000
        object Memo32: TfrxMemoView
          Left = 497.645950000000000000
          Top = 1.889763780000010000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."QTDE_PEDIDA">,MasterData1)]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 877.173780000000000000
          Top = 1.889763780000000000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."ESTOQUE_PRODUTO">,MasterData1)]')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 359.409710000000000000
          Top = 1.889763780000010000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Totais: ')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 590.984540000000000000
          Top = 1.889763780000010000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."QTDE_RECEBIDA">,MasterData1)]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Left = 686.197280000000000000
          Top = 1.889763780000000000
          Width = 90.708671180000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."QTDE_ESTOQUE">,MasterData1)]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          Left = 77.716450000000000000
          Top = 1.889763780000010000
          Width = 75.590551180000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[COUNT(MasterData1)]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Top = 1.889763780000010000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Listado: ')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 781.465060000000000000
          Top = 1.889763780000010000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."VALOR_TOTAL">,MasterData1)]')
          ParentFont = False
        end
      end
      object Footer1: TfrxFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 309.921460000000000000
        Width = 1046.929810000000000000
        object Memo2: TfrxMemoView
          Left = 497.645950000000000000
          Top = 2.779530000000022000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."QTDE_PEDIDA">,MasterData1)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 291.157700000000000000
          Top = 2.779530000000022000
          Width = 143.622140000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Totais Geral:  ')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 590.984540000000000000
          Top = 2.779530000000022000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."QTDE_RECEBIDA">,MasterData1)]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 686.197280000000000000
          Top = 2.779530000000000000
          Width = 90.708671180000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."QTDE_ESTOQUE">,MasterData1)]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 77.495980000000000000
          Top = 2.779529999999966000
          Width = 75.590551180000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[COUNT(MasterData1)]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = -0.220470000000000000
          Top = 2.779529999999966000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Listado: ')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Left = 781.465060000000000000
          Top = 2.779530000000000000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."VALOR_TOTAL">,MasterData1)]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 877.173780000000000000
          Top = 2.779530000000000000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetRELATORIO_PEDIDO'
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."ESTOQUE_PRODUTO">,MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
  object frxPedidoCompraListagem: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 42828.559046446800000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;'
      ''
      '  if (<vTipoEmpresa> = 1) then'
      '    mmCST.Text := <frxdbdtstRel_Pedido_Compra."PRDT_ICMS_CSOSN">'
      '  else'
      
        '    mmCST.Text := <frxdbdtstRel_Pedido_Compra."PRDT_ICMS_CST">; ' +
        '                     '
      '     '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 664
    Top = 184
    Datasets = <
      item
        DataSet = frxdbdtstRel_Pedido_Compra
        DataSetName = 'frxdbdtstRel_Pedido_Compra'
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
      end
      item
        Name = 'vTipoEmpresa'
        Value = ''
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
    object RelPedidoCompraListagem: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 1.000000000000000000
      RightMargin = 1.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 94.488250000000000000
        Top = 18.897650000000000000
        Width = 786.142240000000000000
        object Memo2: TfrxMemoView
          Align = baBottom
          Left = 1.000000000000000000
          Top = 75.590600000000000000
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
        object Memo10: TfrxMemoView
          Align = baBottom
          Top = 75.590612204724390000
          Width = 56.692913390000000000
          Height = 18.897637795275600000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '  C'#243'digo')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Align = baBottom
          Left = 144.149535510000000000
          Top = 75.590612200000000000
          Width = 432.755881100000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Descri'#231#227'o Produto')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Align = baBottom
          Left = 634.748300000000000000
          Top = 75.590612200000000000
          Width = 98.267780000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Marca')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Align = baBottom
          Left = 59.149535510000000000
          Top = 75.590612204724390000
          Width = 83.149660000000000000
          Height = 18.897637795275600000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'C'#243'digo de Barras')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 1.000000000000000000
          Top = 1.000000000000000000
          Width = 374.173470000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Pedido de Compra LISTAGEM')
          ParentFont = False
        end
        object vDescFiltro: TfrxMemoView
          Left = 1.000000000000000000
          Top = 27.126005000000000000
          Width = 374.173470000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo9: TfrxMemoView
          Left = 1.000000000000000000
          Top = 57.252010000000000000
          Width = 149.472480000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Emiss'#227'o: [Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo26: TfrxMemoView
          Left = 152.960730000000000000
          Top = 57.252010000000000000
          Width = 221.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Hora: [Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object vNomeEmpresa: TfrxMemoView
          Left = 425.512060000000000000
          Top = 3.338590000000000000
          Width = 355.275820000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Align = baBottom
          Left = 736.000000000000000000
          Top = 75.590612200000000000
          Width = 49.133890000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Estoque')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Align = baBottom
          Left = 579.000000000000000000
          Top = 75.590612200000000000
          Width = 52.913420000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'CST/CSON')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 173.858380000000000000
        Width = 786.142240000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRel_Pedido_Compra
        DataSetName = 'frxdbdtstRel_Pedido_Compra'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 786.142240000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object frxdbdtstRel_CatalogoPRD_COD_ATACADO: TfrxMemoView
          Top = 2.000000000000000000
          Width = 56.692950000000000000
          Height = 15.118110240000000000
          DataField = 'PRD_ID'
          DataSet = frxdbdtstRel_Pedido_Compra
          DataSetName = 'frxdbdtstRel_Pedido_Compra'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxdbdtstRel_Pedido_Compra."PRD_ID"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxdbdtstRel_CatalogoPRD_DESCRICAO: TfrxMemoView
          Left = 144.149535510000000000
          Top = 2.000000000000000000
          Width = 432.755881100000000000
          Height = 15.118110240000000000
          DataField = 'PDCI_DESCRICAO'
          DataSet = frxdbdtstRel_Pedido_Compra
          DataSetName = 'frxdbdtstRel_Pedido_Compra'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Memo.UTF8W = (
            '[frxdbdtstRel_Pedido_Compra."PDCI_DESCRICAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxdbdtstRel_CatalogoPMAR_DESCRICAO: TfrxMemoView
          Left = 634.748300000000000000
          Top = 2.000000000000000000
          Width = 98.267701890000000000
          Height = 15.118110240000000000
          DataField = 'PMAR_DESCRICAO'
          DataSet = frxdbdtstRel_Pedido_Compra
          DataSetName = 'frxdbdtstRel_Pedido_Compra'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Memo.UTF8W = (
            '[frxdbdtstRel_Pedido_Compra."PMAR_DESCRICAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxdbdtstRel_Pedido_CompraPDCI_REFERENCIA: TfrxMemoView
          Left = 59.149535510000000000
          Top = 2.000000000000000000
          Width = 83.149660000000000000
          Height = 15.118110240000000000
          DataField = 'PRD_BARRAS'
          DataSet = frxdbdtstRel_Pedido_Compra
          DataSetName = 'frxdbdtstRel_Pedido_Compra'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Memo.UTF8W = (
            '[frxdbdtstRel_Pedido_Compra."PRD_BARRAS"]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 736.000000000000000000
          Top = 2.000000000000000000
          Width = 49.133890000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRel_Pedido_Compra
          DataSetName = 'frxdbdtstRel_Pedido_Compra'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxdbdtstRel_Pedido_Compra."ESTOQUE_PRODUTO_NF"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmCst: TfrxMemoView
          Left = 579.000000000000000000
          Top = 2.000000000000000000
          Width = 52.913420000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRel_Pedido_Compra
          DataSetName = 'frxdbdtstRel_Pedido_Compra'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          HAlign = haCenter
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 20.787401574803100000
        Top = 253.228510000000000000
        Width = 786.142240000000000000
        object Memo4: TfrxMemoView
          Align = baClient
          Width = 786.142240000000000000
          Height = 20.787401574803100000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Align = baRight
          Left = 555.551640000000000000
          Width = 230.590600000000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
    end
  end
  object frxrprtRelPedidoCompraConfere: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 42828.590791250000000000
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
    Left = 664
    Top = 234
    Datasets = <
      item
        DataSet = frxdbdtstRel_Pedido_Compra
        DataSetName = 'frxdbdtstRel_Pedido_Compra'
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
    object RelPedidoCompraConferencia: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 1.000000000000000000
      BottomMargin = 1.000000000000000000
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 98.267780000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Align = baClient
          Width = 1046.929810000000000000
          Height = 98.267780000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Align = baBottom
          Left = 1.000000000000000000
          Top = 79.370130000000000000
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
        object Memo10: TfrxMemoView
          Top = 81.000000000000000000
          Width = 56.692913390000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '  C'#243'digo')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 59.149535510000000000
          Top = 81.000000000000000000
          Width = 440.314941100000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Descri'#231#227'o Produto')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 658.748300000000000000
          Top = 81.000000000000000000
          Width = 98.267780000000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Marca')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 759.362229130000000000
          Top = 81.000000000000000000
          Width = 22.677162910000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Un')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Left = 784.126470000000000000
          Top = 81.000000000000000000
          Width = 34.015770000000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Armol')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 860.213050000000000000
          Top = 81.000000000000000000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'M'#237'nimo')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          Left = 819.906000000000000000
          Top = 81.000000000000000000
          Width = 37.795300000000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Master')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Left = 573.937230000000000000
          Top = 81.000000000000000000
          Width = 83.149660000000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Refer'#234'ncia')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 685.070663540000000000
          Top = 31.126005000000000000
          Width = 359.055350000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vEndEmpresa1]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 685.070663540000000000
          Top = 57.252010000000000000
          Width = 359.055350000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vEndEmpresa2]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 1.000000000000000000
          Top = 1.000000000000000000
          Width = 374.173470000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object vDescFiltro: TfrxMemoView
          Left = 1.000000000000000000
          Top = 31.126005000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo9: TfrxMemoView
          Left = 1.000000000000000000
          Top = 57.252010000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo26: TfrxMemoView
          Left = 152.960730000000000000
          Top = 57.252010000000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Date: TfrxMemoView
          Left = 66.031540000000000000
          Top = 57.252010000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Time: TfrxMemoView
          Left = 195.315090000000000000
          Top = 57.252010000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object vNomeEmpresa: TfrxMemoView
          Left = 685.512060000000000000
          Top = 3.338590000000000000
          Width = 359.055350000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            '[vNomeEmpresa]')
        end
        object Memo14: TfrxMemoView
          Left = 955.000000000000000000
          Top = 81.000000000000000000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Loja')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 1001.575450000000000000
          Top = 81.000000000000000000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Dep'#243'sito')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          Left = 908.000000000000000000
          Top = 81.000000000000000000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Qtde Ped.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Left = 502.000000000000000000
          Top = 81.000000000000000000
          Width = 34.015770000000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'CST')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          Left = 537.764240870000000000
          Top = 81.000000000000000000
          Width = 34.015770000000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Al'#237'q.')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 177.637910000000000000
        Width = 1046.929810000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRel_Pedido_Compra
        DataSetName = 'frxdbdtstRel_Pedido_Compra'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 1046.929810000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object frxdbdtstRel_CatalogoPRD_COD_ATACADO: TfrxMemoView
          Top = 2.000000000000000000
          Width = 56.692950000000000000
          Height = 15.118110240000000000
          DataField = 'PRD_COD_ATACADO'
          DataSet = frxdbdtstRel_Pedido_Compra
          DataSetName = 'frxdbdtstRel_Pedido_Compra'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxdbdtstRel_Pedido_Compra."PRD_COD_ATACADO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxdbdtstRel_CatalogoPRD_DESCRICAO: TfrxMemoView
          Left = 59.149535510000000000
          Top = 2.000000000000000000
          Width = 440.314941100000000000
          Height = 15.118110240000000000
          DataField = 'PDCI_DESCRICAO'
          DataSet = frxdbdtstRel_Pedido_Compra
          DataSetName = 'frxdbdtstRel_Pedido_Compra'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Memo.UTF8W = (
            '[frxdbdtstRel_Pedido_Compra."PDCI_DESCRICAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxdbdtstRel_CatalogoPMAR_DESCRICAO: TfrxMemoView
          Left = 658.748300000000000000
          Top = 2.000000000000000000
          Width = 98.267701890000000000
          Height = 15.118110240000000000
          DataField = 'PMAR_DESCRICAO'
          DataSet = frxdbdtstRel_Pedido_Compra
          DataSetName = 'frxdbdtstRel_Pedido_Compra'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Memo.UTF8W = (
            '[frxdbdtstRel_Pedido_Compra."PMAR_DESCRICAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxdbdtstRel_CatalogoPRD_ESTOQUE_MINIMO: TfrxMemoView
          Left = 860.213050000000000000
          Top = 2.000000000000000000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          DataField = 'PRD_ESTOQUE_MINIMO'
          DataSet = frxdbdtstRel_Pedido_Compra
          DataSetName = 'frxdbdtstRel_Pedido_Compra'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxdbdtstRel_Pedido_Compra."PRD_ESTOQUE_MINIMO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxdbdtstRel_CatalogoPRD_QTDE_ARMOL: TfrxMemoView
          Left = 784.126470000000000000
          Top = 2.000000000000000000
          Width = 34.015745590000000000
          Height = 15.118110240000000000
          DataField = 'PRD_QTDE_ARMOL'
          DataSet = frxdbdtstRel_Pedido_Compra
          DataSetName = 'frxdbdtstRel_Pedido_Compra'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxdbdtstRel_Pedido_Compra."PRD_QTDE_ARMOL"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxdbdtstRel_CatalogoPRD_CAIXA_MASTER: TfrxMemoView
          Left = 819.906000000000000000
          Top = 2.000000000000000000
          Width = 37.795273150000000000
          Height = 15.118110240000000000
          DataField = 'PRD_CAIXA_MASTER'
          DataSet = frxdbdtstRel_Pedido_Compra
          DataSetName = 'frxdbdtstRel_Pedido_Compra'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxdbdtstRel_Pedido_Compra."PRD_CAIXA_MASTER"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxdbdtstRel_Pedido_CompraPDCI_UNIDADE: TfrxMemoView
          Left = 759.362229130000000000
          Top = 2.000000000000000000
          Width = 22.677162910000000000
          Height = 15.118110240000000000
          DataField = 'PDCI_UNIDADE'
          DataSet = frxdbdtstRel_Pedido_Compra
          DataSetName = 'frxdbdtstRel_Pedido_Compra'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxdbdtstRel_Pedido_Compra."PDCI_UNIDADE"]')
          ParentFont = False
        end
        object frxdbdtstRel_Pedido_CompraPDCI_REFERENCIA: TfrxMemoView
          Left = 573.937230000000000000
          Top = 2.000000000000000000
          Width = 83.149660000000000000
          Height = 15.118110240000000000
          DataField = 'PDCI_REFERENCIA'
          DataSet = frxdbdtstRel_Pedido_Compra
          DataSetName = 'frxdbdtstRel_Pedido_Compra'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Memo.UTF8W = (
            '[frxdbdtstRel_Pedido_Compra."PDCI_REFERENCIA"]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 955.000000000000000000
          Top = 2.000000000000000000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRel_Pedido_Compra
          DataSetName = 'frxdbdtstRel_Pedido_Compra'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxdbdtstRel_Pedido_Compra."ESTOQUE_PRODUTO_NF"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 1001.575450000000000000
          Top = 2.000000000000000000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRel_Pedido_Compra
          DataSetName = 'frxdbdtstRel_Pedido_Compra'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxdbdtstRel_Pedido_Compra."ESTOQUE_PRODUTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Left = 908.000000000000000000
          Top = 2.000000000000000000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRel_Pedido_Compra
          DataSetName = 'frxdbdtstRel_Pedido_Compra'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxdbdtstRel_Pedido_Compra."PDCI_QUANTIDADE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          Left = 502.000000000000000000
          Top = 2.000000000000000000
          Width = 34.015770000000000000
          Height = 15.118110240000000000
          DataField = 'PRDT_ICMS_CST'
          DataSet = frxdbdtstRel_Pedido_Compra
          DataSetName = 'frxdbdtstRel_Pedido_Compra'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxdbdtstRel_Pedido_Compra."PRDT_ICMS_CST"]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 537.764240870000000000
          Top = 2.000000000000000000
          Width = 34.015770000000000000
          Height = 15.118110240000000000
          DataField = 'PRDT_ICMS_ALIQ'
          DataSet = frxdbdtstRel_Pedido_Compra
          DataSetName = 'frxdbdtstRel_Pedido_Compra'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxdbdtstRel_Pedido_Compra."PRDT_ICMS_ALIQ"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 20.787401574803100000
        Top = 257.008040000000000000
        Width = 1046.929810000000000000
        object Memo4: TfrxMemoView
          Align = baClient
          Width = 1046.929810000000000000
          Height = 20.787401574803100000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Align = baRight
          Left = 816.339210000000100000
          Width = 230.590600000000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
    end
  end
  object frxPDFExport: TfrxPDFExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    PrintOptimized = False
    Outline = False
    Background = False
    HTMLTags = True
    Quality = 95
    Author = 'FastReport'
    Subject = 'FastReport PDF export'
    ProtectionFlags = [ePrint, eModify, eCopy, eAnnot]
    HideToolbar = False
    HideMenubar = False
    HideWindowUI = False
    FitWindow = False
    CenterWindow = False
    PrintScaling = False
    Left = 496
    Top = 240
  end
  object frxrprtPedidoCompraNormal: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 42828.614877743060000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;'
      ''
      '  if (<vTipoEmpresa> = 1) then'
      '    mmCST.Text := <frxdbdtstRel_Pedido_Compra."PRDT_ICMS_CSOSN">'
      '  else'
      
        '    mmCST.Text := <frxdbdtstRel_Pedido_Compra."PRDT_ICMS_CST">; ' +
        '                     '
      '     '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 664
    Top = 136
    Datasets = <
      item
        DataSet = frxdbdtstRel_Pedido_Compra
        DataSetName = 'frxdbdtstRel_Pedido_Compra'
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
      end
      item
        Name = 'vTipoEmpresa'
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
    object RelatorioPedidoCompraListagem: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 1.000000000000000000
      RightMargin = 1.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 94.488250000000000000
        Top = 18.897650000000000000
        Width = 786.142240000000000000
        object Memo2: TfrxMemoView
          Align = baBottom
          Left = 1.000000000000000000
          Top = 75.590600000000000000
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
        object Memo10: TfrxMemoView
          Align = baBottom
          Top = 75.590612204724390000
          Width = 56.692913390000000000
          Height = 18.897637795275600000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '  C'#243'digo')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Align = baBottom
          Left = 144.149535510000000000
          Top = 75.590612200000000000
          Width = 466.771651100000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Descri'#231#227'o Produto')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Align = baBottom
          Left = 690.748300000000000000
          Top = 75.590612200000000000
          Width = 26.456710000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Un')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Align = baBottom
          Left = 59.149535510000000000
          Top = 75.590612204724390000
          Width = 83.149660000000000000
          Height = 18.897637795275600000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'C'#243'digo de Barras')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 1.000000000000000000
          Top = 1.000000000000000000
          Width = 374.173470000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Pedido de Compra')
          ParentFont = False
        end
        object vDescFiltro: TfrxMemoView
          Left = 1.000000000000000000
          Top = 27.126005000000000000
          Width = 374.173470000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo9: TfrxMemoView
          Left = 1.000000000000000000
          Top = 57.252010000000000000
          Width = 149.472480000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Emiss'#227'o: [Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo26: TfrxMemoView
          Left = 152.960730000000000000
          Top = 57.252010000000000000
          Width = 221.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Hora: [Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object vNomeEmpresa: TfrxMemoView
          Left = 425.512060000000000000
          Top = 3.338590000000000000
          Width = 355.275820000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Align = baBottom
          Left = 719.000000000000000000
          Top = 75.590612200000000000
          Width = 64.252010000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Quantidade')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Align = baBottom
          Left = 613.000000000000000000
          Top = 75.590612200000000000
          Width = 75.590600000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Refer'#234'ncia')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 173.858380000000000000
        Width = 786.142240000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRel_Pedido_Compra
        DataSetName = 'frxdbdtstRel_Pedido_Compra'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 786.142240000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object frxdbdtstRel_CatalogoPRD_COD_ATACADO: TfrxMemoView
          Top = 2.000000000000000000
          Width = 56.692950000000000000
          Height = 15.118110240000000000
          DataField = 'PRD_ID'
          DataSet = frxdbdtstRel_Pedido_Compra
          DataSetName = 'frxdbdtstRel_Pedido_Compra'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxdbdtstRel_Pedido_Compra."PRD_ID"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxdbdtstRel_CatalogoPRD_DESCRICAO: TfrxMemoView
          Left = 144.149535510000000000
          Top = 2.000000000000000000
          Width = 466.771651100000000000
          Height = 15.118110240000000000
          DataField = 'PDCI_DESCRICAO'
          DataSet = frxdbdtstRel_Pedido_Compra
          DataSetName = 'frxdbdtstRel_Pedido_Compra'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Memo.UTF8W = (
            '[frxdbdtstRel_Pedido_Compra."PDCI_DESCRICAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxdbdtstRel_CatalogoPMAR_DESCRICAO: TfrxMemoView
          Left = 690.748300000000000000
          Top = 2.000000000000000000
          Width = 26.456631890000000000
          Height = 15.118110240000000000
          DataField = 'PDCI_UNIDADE'
          DataSet = frxdbdtstRel_Pedido_Compra
          DataSetName = 'frxdbdtstRel_Pedido_Compra'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxdbdtstRel_Pedido_Compra."PDCI_UNIDADE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxdbdtstRel_Pedido_CompraPDCI_REFERENCIA: TfrxMemoView
          Left = 59.149535510000000000
          Top = 2.000000000000000000
          Width = 83.149660000000000000
          Height = 15.118110240000000000
          DataField = 'PRD_BARRAS'
          DataSet = frxdbdtstRel_Pedido_Compra
          DataSetName = 'frxdbdtstRel_Pedido_Compra'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Memo.UTF8W = (
            '[frxdbdtstRel_Pedido_Compra."PRD_BARRAS"]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 719.000000000000000000
          Top = 2.000000000000000000
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          DataField = 'PDCI_QUANTIDADE'
          DataSet = frxdbdtstRel_Pedido_Compra
          DataSetName = 'frxdbdtstRel_Pedido_Compra'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxdbdtstRel_Pedido_Compra."PDCI_QUANTIDADE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmCst: TfrxMemoView
          Left = 613.000000000000000000
          Top = 2.000000000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DataField = 'PDCI_REFERENCIA'
          DataSet = frxdbdtstRel_Pedido_Compra
          DataSetName = 'frxdbdtstRel_Pedido_Compra'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Memo.UTF8W = (
            '[frxdbdtstRel_Pedido_Compra."PDCI_REFERENCIA"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 20.787401574803100000
        Top = 294.803340000000000000
        Width = 786.142240000000000000
        object Memo4: TfrxMemoView
          Align = baClient
          Width = 786.142240000000000000
          Height = 20.787401574803100000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Align = baRight
          Left = 555.551640000000000000
          Width = 230.590600000000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 253.228510000000000000
        Width = 786.142240000000000000
        object Memo1: TfrxMemoView
          Align = baClient
          Width = 786.142240000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          Memo.UTF8W = (
            'Total de Itens: [COUNT(MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
end
