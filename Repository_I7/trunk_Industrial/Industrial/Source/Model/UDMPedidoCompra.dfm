object DMPedidoCompra: TDMPedidoCompra
  OldCreateOrder = False
  Height = 621
  Width = 1224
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
      '    tb_pedido_compra.pdc_tipo_frete,'
      '    tb_pedido_compra.pdc_valor_frete,'
      '    tb_pedido_compra.pdc_valor_despesas,'
      '    tb_pedido_compra.pdc_valor_ipi,'
      '    tb_pedido_compra.pdc_numero_nota,'
      '    tb_pedido_compra.pdc_custo_adicional,'
      '    tb_pedido_compra.pdc_total_custo,'
      '    tb_pedido_compra.pdc_total_custo_recebido,'
      '    tb_pedido_compra.pdc_transportador,'
      '    tb_pedido_compra.pdc_forma_pagamento,'
      '    tb_pedido_compra.pdc_condicao_pagamento,'
      '    tb_pedido_compra.pdc_sistema,'
      '    tb_pedido_compra.pdc_observacao,'
      '    tb_pedido_compra.pdc_tipo_pedido'
      ''
      'from tb_pedido_compra'
      
        '   left outer join tb_fornecedor on (tb_pedido_compra.pdc_fornec' +
        'edor = tb_fornecedor.for_id)   '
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
    object fdqryLISTA_PEDIDO_COMPRAPDC_CUSTO_ADICIONAL: TBCDField
      FieldName = 'PDC_CUSTO_ADICIONAL'
      Origin = 'PDC_CUSTO_ADICIONAL'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_TOTAL_CUSTO: TBCDField
      FieldName = 'PDC_TOTAL_CUSTO'
      Origin = 'PDC_TOTAL_CUSTO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_TOTAL_CUSTO_RECEBIDO: TBCDField
      DisplayLabel = 'Total Custo Recebido'
      FieldName = 'PDC_TOTAL_CUSTO_RECEBIDO'
      Origin = 'PDC_TOTAL_CUSTO_RECEBIDO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_TRANSPORTADOR: TIntegerField
      FieldName = 'PDC_TRANSPORTADOR'
      Origin = 'PDC_TRANSPORTADOR'
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_FORMA_PAGAMENTO: TStringField
      FieldName = 'PDC_FORMA_PAGAMENTO'
      Origin = 'PDC_FORMA_PAGAMENTO'
      Size = 30
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_CONDICAO_PAGAMENTO: TStringField
      FieldName = 'PDC_CONDICAO_PAGAMENTO'
      Origin = 'PDC_CONDICAO_PAGAMENTO'
      Size = 80
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_SISTEMA: TStringField
      FieldName = 'PDC_SISTEMA'
      Origin = 'PDC_SISTEMA'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_OBSERVACAO: TStringField
      FieldName = 'PDC_OBSERVACAO'
      Origin = 'PDC_OBSERVACAO'
      Size = 2000
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_TIPO_PEDIDO: TStringField
      FieldName = 'PDC_TIPO_PEDIDO'
      Origin = 'PDC_TIPO_PEDIDO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_TIPO_FRETE: TStringField
      FieldName = 'PDC_TIPO_FRETE'
      Origin = 'PDC_TIPO_FRETE'
      Size = 3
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
      '    tb_pedido_compra_item.pdci_valor_unit_recebido,'
      '    tb_pedido_compra_item.pdci_valor_total,'
      '    tb_pedido_compra_item.pdci_valor_total_recebido,'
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
      '    tb_produto.prd_preco_venda,'
      '    tb_produto.prd_lucro, '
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
      
        '   left outer join tb_prod_marca on (tb_produto.prd_marca = tb_p' +
        'rod_marca.pmar_id)'
      
        '   left outer join tb_grade on (tb_pedido_compra_item.pdci_grade' +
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
    Top = 176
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
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNIT_RECEBIDO: TBCDField
      DisplayLabel = 'Valor Unit. Recebido'
      FieldName = 'PDCI_VALOR_UNIT_RECEBIDO'
      Origin = 'PDCI_VALOR_UNIT_RECEBIDO'
      DisplayFormat = ',0.0000'
      Precision = 18
      Size = 2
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
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_TOTAL_RECEBIDO: TBCDField
      DisplayLabel = 'Valor Total Recebido'
      FieldName = 'PDCI_VALOR_TOTAL_RECEBIDO'
      Origin = 'PDCI_VALOR_TOTAL_RECEBIDO'
      DisplayFormat = ',0.00'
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
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_LUCRO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_LUCRO'
      Origin = 'PRD_LUCRO'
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
      '    tb_pedido_compra.pdc_tipo_frete,'
      '    tb_pedido_compra.pdc_valor_frete,'
      '    tb_pedido_compra.pdc_valor_despesas,'
      '    tb_pedido_compra.pdc_valor_ipi,'
      '    tb_pedido_compra.pdc_pedido_forn,'
      '    tb_pedido_compra.pdc_custo_adicional,'
      '    tb_pedido_compra.pdc_total_custo,'
      '    tb_pedido_compra.pdc_total_custo_recebido,'
      '    tb_pedido_compra.pdc_dt_previsao_entrega,'
      '    tb_pedido_compra.pdc_transportador,'
      '    tb_pedido_compra.pdc_forma_pagamento,'
      '    tb_pedido_compra.pdc_condicao_pagamento,'
      '    tb_pedido_compra.pdc_sistema,'
      '    tb_pedido_compra.pdc_observacao,'
      '    tb_pedido_compra.pdc_tipo_pedido'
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
    object fdqryTB_PEDIDO_COMPRAPDC_CUSTO_ADICIONAL: TBCDField
      DisplayLabel = 'Custo Adicional Unit.'
      FieldName = 'PDC_CUSTO_ADICIONAL'
      Origin = 'PDC_CUSTO_ADICIONAL'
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
    object fdqryTB_PEDIDO_COMPRAFC_TOTAL_PAGAR: TCurrencyField
      DisplayLabel = 'Total '#224' Pagar'
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_PAGAR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_PEDIDO_COMPRAFC_TOTAL_FINANCEIRO: TCurrencyField
      DisplayLabel = 'Total Financeiro'
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_FINANCEIRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_PEDIDO_COMPRAFC_CUSTO_ADICIONAL: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_CUSTO_ADICIONAL'
    end
    object fdqryTB_PEDIDO_COMPRAPDC_TOTAL_CUSTO: TBCDField
      FieldName = 'PDC_TOTAL_CUSTO'
      Origin = 'PDC_TOTAL_CUSTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_COMPRAFC_TOTAL_CUSTO: TCurrencyField
      AutoGenerateValue = arDefault
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_CUSTO'
      ProviderFlags = []
    end
    object fdqryTB_PEDIDO_COMPRAPDC_TOTAL_CUSTO_RECEBIDO: TBCDField
      DisplayLabel = 'Total Custo Recebido'
      FieldName = 'PDC_TOTAL_CUSTO_RECEBIDO'
      Origin = 'PDC_TOTAL_CUSTO_RECEBIDO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_COMPRAFC_TOTAL_CUSTO_RECEBIDO: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_CUSTO_RECEBIDO'
      Calculated = True
    end
    object fdqryTB_PEDIDO_COMPRAFC_CUSTO_ADICIONAL_UNIT: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'FC_CUSTO_ADICIONAL_UNIT'
      Calculated = True
    end
    object fdqryTB_PEDIDO_COMPRAFC_TOTAL_RECEBIDO: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_RECEBIDO'
      Calculated = True
    end
    object fdqryTB_PEDIDO_COMPRAPDC_DT_PREVISAO_ENTREGA: TDateField
      FieldName = 'PDC_DT_PREVISAO_ENTREGA'
      Origin = 'PDC_DT_PREVISAO_ENTREGA'
    end
    object fdqryTB_PEDIDO_COMPRAPDC_TRANSPORTADOR: TIntegerField
      FieldName = 'PDC_TRANSPORTADOR'
      Origin = 'PDC_TRANSPORTADOR'
    end
    object fdqryTB_PEDIDO_COMPRAPDC_FORMA_PAGAMENTO: TStringField
      FieldName = 'PDC_FORMA_PAGAMENTO'
      Origin = 'PDC_FORMA_PAGAMENTO'
      Size = 30
    end
    object fdqryTB_PEDIDO_COMPRAPDC_CONDICAO_PAGAMENTO: TStringField
      FieldName = 'PDC_CONDICAO_PAGAMENTO'
      Origin = 'PDC_CONDICAO_PAGAMENTO'
      Size = 80
    end
    object fdqryTB_PEDIDO_COMPRAPDC_SISTEMA: TStringField
      FieldName = 'PDC_SISTEMA'
      Origin = 'PDC_SISTEMA'
      Size = 1
    end
    object fdqryTB_PEDIDO_COMPRAPDC_OBSERVACAO: TStringField
      FieldName = 'PDC_OBSERVACAO'
      Origin = 'PDC_OBSERVACAO'
      Size = 2000
    end
    object fdqryTB_PEDIDO_COMPRAPDC_TIPO_PEDIDO: TStringField
      FieldName = 'PDC_TIPO_PEDIDO'
      Origin = 'PDC_TIPO_PEDIDO'
      Size = 1
    end
    object fdqryTB_PEDIDO_COMPRAPDC_TIPO_FRETE: TStringField
      FieldName = 'PDC_TIPO_FRETE'
      Origin = 'PDC_TIPO_FRETE'
      Size = 3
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
      '    tb_pedido_compra_item.pdci_valor_unit_recebido,'
      '    tb_pedido_compra_item.pdci_valor_total,'
      '    tb_pedido_compra_item.pdci_valor_total_recebido,'
      '    tb_pedido_compra_item.pdci_unidade,'
      '    tb_pedido_compra_item.pdci_tipo_produto,'
      '    tb_pedido_compra_item.pdci_catalogo,'
      '    tb_pedido_compra_item.pdci_valor_ipi,'
      '    tb_pedido_compra_item.pdci_finaliza_receb_parcial,'
      '    tb_pedido_compra_item.pdci_obs_receb_parcial,'
      '    tb_pedido_compra_item.pdci_dt_recebimento'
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
    Top = 128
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
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNIT_RECEBIDO: TBCDField
      DisplayLabel = 'Valor Unit. Recebido'
      FieldName = 'PDCI_VALOR_UNIT_RECEBIDO'
      Origin = 'PDCI_VALOR_UNIT_RECEBIDO'
      DisplayFormat = ',0.0000'
      Precision = 18
      Size = 2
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
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_TOTAL_RECEBIDO: TBCDField
      DisplayLabel = 'Valor Total Recebido'
      FieldName = 'PDCI_VALOR_TOTAL_RECEBIDO'
      Origin = 'PDCI_VALOR_TOTAL_RECEBIDO'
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
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_FINALIZA_RECEB_PARCIAL: TStringField
      FieldName = 'PDCI_FINALIZA_RECEB_PARCIAL'
      Origin = 'PDCI_FINALIZA_RECEB_PARCIAL'
      Size = 1
    end
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_OBS_RECEB_PARCIAL: TStringField
      FieldName = 'PDCI_OBS_RECEB_PARCIAL'
      Origin = 'PDCI_OBS_RECEB_PARCIAL'
      Size = 100
    end
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_DT_RECEBIMENTO: TDateField
      FieldName = 'PDCI_DT_RECEBIMENTO'
      Origin = 'PDCI_DT_RECEBIMENTO'
    end
  end
  object dsLISTA_PEDIDO_COMPRA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PEDIDO_COMPRA
    Left = 96
    Top = 128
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
    Top = 225
  end
  object dsTB_PEDIDO_COMPRA_ITEM: TDataSource
    DataSet = fdqryTB_PEDIDO_COMPRA_ITEM
    Left = 288
    Top = 176
  end
  object frxrprtPedidoCompra: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43712.455718368060000000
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
      
        '    if (<frxdbdtstRel_Pedido_Compra."PDCI_QTDE_RECEBIDA"> < <frx' +
        'dbdtstRel_Pedido_Compra."PDCI_QUANTIDADE">) then                ' +
        '         '
      '    begin'
      '      mmCodigo.Font.Color   := clRed;'
      '      mmNome.Font.Color     := clRed;'
      '      mmUnidade.Font.Color  := clRed;  '
      '      mmQtde.Font.Color     := clRed;  '
      '      mmRecebido.Font.Color := clRed;  '
      '      mmResta.Font.Color    := clRed;  '
      '    end              '
      '    else'
      '    begin                '
      '      mmCodigo.Font.Color   := clBlack;'
      '      mmNome.Font.Color     := clBlack;'
      '      mmUnidade.Font.Color  := clBlack;  '
      '      mmQtde.Font.Color     := clBlack;  '
      '      mmRecebido.Font.Color := clBlack;  '
      '      mmResta.Font.Color    := clBlack;  '
      '    end  '
      '     '
      'end;'
      ''
      '              '
      ''
      ''
      'procedure mmCodigoOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '   '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 664
    Top = 128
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
      end
      item
        Name = 'vTransportador'
        Value = ''
      end
      item
        Name = 'vFormaPgto'
        Value = ''
      end
      item
        Name = 'vCondicaoPgto'
        Value = ''
      end
      item
        Name = 'vTipoPedido'
        Value = ''
      end
      item
        Name = 'vTipoFrete'
        Value = ''
      end
      item
        Name = 'vDescRecebimento'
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
    object RelPedidoCompraRetaguarda: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 1.000000000000000000
      RightMargin = 1.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 17.763779527559100000
        Top = 362.834880000000000000
        Width = 786.142240000000000000
        object Memo4: TfrxMemoView
          Top = 1.000000000000000000
          Width = 423.307360000000000000
          Height = 15.118110240000000000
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
          Left = 710.551640000000000000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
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
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 160.881870240000000000
        Top = 18.897650000000000000
        Width = 786.142240000000000000
        object Memo1: TfrxMemoView
          Align = baClient
          Width = 786.142240000000000000
          Height = 160.881870240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Align = baBottom
          Left = -78.000000000000000000
          Top = 141.984232440000000000
          Width = 1046.929810000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Top = 143.000000000000000000
          Width = 52.913383390000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'C'#211'D:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 70.149535510000000000
          Top = 143.000000000000000000
          Width = 305.007732440000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'DESCRI'#199#195'O PRODUTO:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 482.519619130000000000
          Top = 143.000000000000000000
          Width = 26.456692910000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'UN:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 548.433063540000000000
          Top = 143.000000000000000000
          Width = 56.692950000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'QTDE:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Left = 621.937230000000000000
          Top = 143.000000000000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'RECEBIDO:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 498.882190000000000000
          Top = 57.252010000000000000
          Width = 272.126160000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[vEndEmpresa1]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 498.882190000000000000
          Top = 76.252010000000000000
          Width = 272.126160000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[vEndEmpresa2]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 195.000000000000000000
          Top = 1.000000000000000000
          Width = 313.700990000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            '<<< [vTituloRelatorio] >>>')
          ParentFont = False
        end
        object vDescFiltro: TfrxMemoView
          Left = 74.000000000000000000
          Top = 31.126005000000000000
          Width = 113.385900000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = '0'
          DisplayFormat.FormatStr = '000000'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo9: TfrxMemoView
          Left = 1.000000000000000000
          Top = 57.252010000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'EMISS'#195'O: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo26: TfrxMemoView
          Left = 209.960730000000000000
          Top = 57.252010000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'HORA: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Date: TfrxMemoView
          Left = 74.000000000000000000
          Top = 57.252010000000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Time: TfrxMemoView
          Left = 261.315090000000000000
          Top = 57.252010000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object vNomeEmpresa: TfrxMemoView
          Left = 498.882190000000000000
          Top = 31.126005000000000000
          Width = 272.126160000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 136.000000000000000000
          Top = 96.267780000000000000
          Width = 241.889920000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[vTransportador]')
          ParentFont = False
          WordWrap = False
        end
        object Memo19: TfrxMemoView
          Left = 136.000000000000000000
          Top = 120.944960000000000000
          Width = 222.992270000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[vFormaPgto]')
          ParentFont = False
          WordWrap = False
        end
        object Memo20: TfrxMemoView
          Left = 498.882190000000000000
          Top = 120.944960000000000000
          Width = 241.889920000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[vCondicaoPgto]')
          ParentFont = False
          WordWrap = False
        end
        object Memo21: TfrxMemoView
          Left = 498.882190000000000000
          Top = 96.267780000000000000
          Width = 124.724490000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[vTipoPedido]')
          ParentFont = False
          WordWrap = False
        end
        object Memo22: TfrxMemoView
          Left = 682.622450000000000000
          Top = 96.267780000000000000
          Width = 166.299320000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[vTipoFrete]')
          ParentFont = False
          WordWrap = False
        end
        object Memo23: TfrxMemoView
          Left = 1.000000000000000000
          Top = 31.126005000000000000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'N'#218'MERO: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo24: TfrxMemoView
          Left = 398.496290000000000000
          Top = 31.126005000000000000
          Width = 98.267780000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'EMPRESA ....: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo25: TfrxMemoView
          Left = 398.496290000000000000
          Top = 57.252010000000000000
          Width = 98.267780000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'ENDERE'#199'O ..: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo27: TfrxMemoView
          Left = 1.000000000000000000
          Top = 98.267780000000000000
          Width = 132.283550000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'TRANSPORTADOR: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo28: TfrxMemoView
          Left = 398.496290000000000000
          Top = 98.267780000000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'TIPO PEDIDO: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo29: TfrxMemoView
          Left = 1.000000000000000000
          Top = 120.944960000000000000
          Width = 132.283550000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'FORMA PGTO ........: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo30: TfrxMemoView
          Left = 398.496290000000000000
          Top = 120.944960000000000000
          Width = 98.267780000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'CONDI'#199#195'O ...: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo31: TfrxMemoView
          Left = 629.961040000000000000
          Top = 98.267780000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'FRETE: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo33: TfrxMemoView
          Left = 710.551640000000000000
          Top = 143.000000000000000000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'RESTAM:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 1.000000000000000000
          Top = 76.252010000000000000
          Width = 151.181200000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'DATA RECEBIMENTO: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo32: TfrxMemoView
          Left = 165.000000000000000000
          Top = 76.252010000000000000
          Width = 136.063080000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[vDescRecebimento]')
          ParentFont = False
          VAlign = vaBottom
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 241.889920000000000000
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
        object mmCodigo: TfrxMemoView
          Top = 2.000000000000000000
          Width = 60.472443390000000000
          Height = 15.118110240000000000
          OnBeforePrint = 'CodigoOnBeforePrint'
          DataSet = frxdbdtstRel_Pedido_Compra
          DataSetName = 'frxdbdtstRel_Pedido_Compra'
          DisplayFormat.DecimalSeparator = '0'
          DisplayFormat.FormatStr = '0000'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxdbdtstRel_Pedido_Compra."PRD_BARRAS_ID"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmNome: TfrxMemoView
          Left = 70.149535510000000000
          Top = 2.000000000000000000
          Width = 399.495982440000000000
          Height = 15.118110240000000000
          DataField = 'PDCI_DESCRICAO'
          DataSet = frxdbdtstRel_Pedido_Compra
          DataSetName = 'frxdbdtstRel_Pedido_Compra'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxdbdtstRel_Pedido_Compra."PDCI_DESCRICAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmQtde: TfrxMemoView
          Left = 545.433063540000000000
          Top = 2.000000000000000000
          Width = 52.913420000000000000
          Height = 15.118110240000000000
          DataField = 'PDCI_QUANTIDADE'
          DataSet = frxdbdtstRel_Pedido_Compra
          DataSetName = 'frxdbdtstRel_Pedido_Compra'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxdbdtstRel_Pedido_Compra."PDCI_QUANTIDADE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmUnidade: TfrxMemoView
          Left = 482.519619130000000000
          Top = 2.000000000000000000
          Width = 22.677180000000000000
          Height = 15.118110240000000000
          DataField = 'PDCI_UNIDADE'
          DataSet = frxdbdtstRel_Pedido_Compra
          DataSetName = 'frxdbdtstRel_Pedido_Compra'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxdbdtstRel_Pedido_Compra."PDCI_UNIDADE"]')
          ParentFont = False
        end
        object mmRecebido: TfrxMemoView
          Left = 635.401980000000000000
          Top = 2.000000000000000000
          Width = 52.913420000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRel_Pedido_Compra
          DataSetName = 'frxdbdtstRel_Pedido_Compra'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxdbdtstRel_Pedido_Compra."PDCI_QTDE_RECEBIDA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmResta: TfrxMemoView
          Left = 721.551640000000000000
          Top = 2.000000000000000000
          Width = 52.913420000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRel_Pedido_Compra
          DataSetName = 'frxdbdtstRel_Pedido_Compra'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[<frxdbdtstRel_Pedido_Compra."PDCI_QUANTIDADE"> - <frxdbdtstRel_' +
              'Pedido_Compra."PDCI_QTDE_RECEBIDA">]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        Height = 18.897637800000000000
        Top = 321.260050000000000000
        Width = 786.142240000000000000
        object Memo3: TfrxMemoView
          Align = baClient
          Width = 786.142240000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Top = 2.000000000000000000
          Width = 113.385863390000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total de Item(ns):')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 119.929190000000000000
          Top = 2.000000000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          DisplayFormat.DecimalSeparator = '0'
          DisplayFormat.FormatStr = '000'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[COUNT(MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
  object fdqryRel_Pedido_Compra: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoCompra
    SQL.Strings = (
      'select '
      '    tb_produto.prd_empresa,'
      '    tb_produto.prd_id,'
      
        '    coalesce ((select first 1 tb_prod_codigo_barras.prdc_cod_bar' +
        'ras from tb_prod_codigo_barras   '
      
        '        where (tb_prod_codigo_barras.prdc_empresa = :prd_empresa' +
        ')'
      
        '           and (tb_prod_codigo_barras.prdc_produto = tb_produto.' +
        'prd_id)'
      
        '           and (tb_prod_codigo_barras.prdc_principal =  '#39'S'#39')), t' +
        'b_produto.prd_id) as prd_barras_id,'
      '    tb_pedido_compra_item.pdci_descricao,'
      '    tb_prod_marca.pmar_descricao,'
      '    tb_pedido_compra_item.pdci_unidade,'
      '    tb_produto.prd_caixa_master,'
      '    tb_produto.prd_estoque_minimo,'
      '    tb_pedido_compra_item.pdci_quantidade,'
      '    tb_pedido_compra_item.pdci_qtde_recebida,'
      '    tb_pedido_compra_item.pdci_valor_unitario,'
      '    tb_pedido_compra_item.pdci_referencia,'
      '    tb_pedido_compra_item.pdci_dt_recebimento'
      'from tb_pedido_compra_item'
      
        '   left outer join tb_produto on (tb_pedido_compra_item.pdci_emp' +
        'resa = tb_produto.prd_empresa) and (tb_pedido_compra_item.pdci_p' +
        'roduto = tb_produto.prd_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_marca = tb_p' +
        'rod_marca.pmar_id)'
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
        Name = 'PRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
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
    object fdqryRel_Pedido_CompraPRD_ID: TIntegerField
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
    end
    object fdqryRel_Pedido_CompraPRD_BARRAS_ID: TStringField
      FieldName = 'PRD_BARRAS_ID'
      Origin = 'PRD_BARRAS_ID'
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
    object fdqryRel_Pedido_CompraPDCI_QTDE_RECEBIDA: TFMTBCDField
      FieldName = 'PDCI_QTDE_RECEBIDA'
      Origin = 'PDCI_QTDE_RECEBIDA'
      Precision = 18
      Size = 6
    end
    object fdqryRel_Pedido_CompraPDCI_DT_RECEBIMENTO: TDateField
      FieldName = 'PDCI_DT_RECEBIMENTO'
      Origin = 'PDCI_DT_RECEBIMENTO'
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
      'PDCI_QTDE_RECEBIDA=PDCI_QTDE_RECEBIDA'
      'PDCI_DT_RECEBIMENTO=PDCI_DT_RECEBIMENTO')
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
      '    tb_pedido_compra_config.pdcc_caminho_pedido_enviado, '
      '    tb_pedido_compra_config.pdcc_obrigar_custos'
      'from tb_pedido_compra_config'
      'where '
      '   ('
      '      (tb_pedido_compra_config.pdcc_empresa = :pdcc_empresa)'
      '   )')
    Left = 480
    Top = 128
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
    object fdqryTB_PEDIDO_COMPRA_CONFPDCC_OBRIGAR_CUSTOS: TStringField
      FieldName = 'PDCC_OBRIGAR_CUSTOS'
      Origin = 'PDCC_OBRIGAR_CUSTOS'
      Size = 1
    end
  end
  object dsPEDIDO_COMPRA_CONF: TDataSource
    DataSet = fdqryTB_PEDIDO_COMPRA_CONF
    Left = 480
    Top = 176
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
    Left = 480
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
    Left = 480
    Top = 81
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
    Left = 664
    Top = 176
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
      
        '   left outer join tb_fornecedor on (tb_pedido_compra.pdc_fornec' +
        'edor = tb_fornecedor.for_id)'
      
        '   inner join tb_produto on (tb_pedido_compra_item.pdci_empresa ' +
        '= tb_produto.prd_empresa) and (tb_pedido_compra_item.pdci_produt' +
        'o = tb_produto.prd_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_marca = tb_p' +
        'rod_marca.pmar_id)'
      
        '   left outer join tb_prod_grupo on (tb_produto.prd_grupo = tb_p' +
        'rod_grupo.pgru_id)'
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
    ReportOptions.LastChange = 43214.600019375000000000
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
    Top = 128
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
    object RelItensComprados: TfrxReportPage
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
          Left = 971.339210000000100000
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
          DataSet = DMPedidoVenda.frxdbdtstRELATORIO_PEDIDO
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
          DataSet = DMPedidoVenda.frxdbdtstRELATORIO_PEDIDO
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
          Top = 1.889763780000010000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          DataSet = DMPedidoVenda.frxdbdtstRELATORIO_PEDIDO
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
          DataSet = DMPedidoVenda.frxdbdtstRELATORIO_PEDIDO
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
          Top = 1.889763780000010000
          Width = 90.708671180000000000
          Height = 15.118110240000000000
          DataSet = DMPedidoVenda.frxdbdtstRELATORIO_PEDIDO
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
          DataSet = DMPedidoVenda.frxdbdtstRELATORIO_PEDIDO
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
          DataSet = DMPedidoVenda.frxdbdtstRELATORIO_PEDIDO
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
          DataSet = DMPedidoVenda.frxdbdtstRELATORIO_PEDIDO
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
          DataSet = DMPedidoVenda.frxdbdtstRELATORIO_PEDIDO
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
          Top = 2.779530000000022000
          Width = 90.708671180000000000
          Height = 15.118110240000000000
          DataSet = DMPedidoVenda.frxdbdtstRELATORIO_PEDIDO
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
          DataSet = DMPedidoVenda.frxdbdtstRELATORIO_PEDIDO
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
          Top = 2.779530000000022000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          DataSet = DMPedidoVenda.frxdbdtstRELATORIO_PEDIDO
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
          Top = 2.779530000000022000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          DataSet = DMPedidoVenda.frxdbdtstRELATORIO_PEDIDO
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
  object fdqryLISTA_PAGAMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoCompra
    SQL.Strings = (
      'select '
      '    tb_pagamento.pag_id,'
      '    tb_pagamento.pag_empresa,'
      '    tb_pagamento.pag_status,'
      '    tb_pagamento.pag_dt_emissao,'
      '    tb_pagamento.pag_dt_vencimento,'
      '    tb_pagamento.pag_documento,'
      
        '    (tb_pagamento.pag_parcela || '#39'/'#39' || tb_pagamento.pag_nr_parc' +
        'elas) as PARCELA,'
      
        '    ( coalesce(tb_pagamento.pag_valor, 0) - - coalesce(tb_pagame' +
        'nto.pag_valor_desconto, 0) + coalesce(tb_pagamento.pag_valor_acr' +
        'escimo, 0) ) as VALOR_DOCUMENTO,'
      
        '    (select coalesce(valor_aberto, 0) from sp_pagamento_aberto(t' +
        'b_pagamento.pag_empresa, tb_pagamento.pag_id, current_date)) as ' +
        'VALOR_ABERTO,'
      '    tb_pagamento.pag_valor,'
      '    tb_pagamento.pag_origem,'
      '    tb_pagamento.pag_id_origem'
      'from tb_pagamento'
      ' '
      'where '
      '   ('
      '      (tb_pagamento.pag_empresa = :pag_empresa)'
      '   and '
      '      (tb_pagamento.pag_origem = '#39'COMPRA'#39')'
      '   and '
      '      (tb_pagamento.pag_id_origem = :ped_compra)'
      '   )'
      'order by tb_pagamento.pag_id')
    Left = 848
    Top = 176
    ParamData = <
      item
        Name = 'PAG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PED_COMPRA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PAGAMENTOPAG_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PAG_ID'
      Origin = 'PAG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PAGAMENTOPAG_EMPRESA: TIntegerField
      FieldName = 'PAG_EMPRESA'
      Origin = 'PAG_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PAGAMENTOPAG_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PAG_STATUS'
      Origin = 'PAG_STATUS'
      Size = 2
    end
    object fdqryLISTA_PAGAMENTOPAG_DT_EMISSAO: TDateField
      DisplayLabel = 'Emiss'#227'o'
      FieldName = 'PAG_DT_EMISSAO'
      Origin = 'PAG_DT_EMISSAO'
    end
    object fdqryLISTA_PAGAMENTOPAG_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Vencimento'
      FieldName = 'PAG_DT_VENCIMENTO'
      Origin = 'PAG_DT_VENCIMENTO'
    end
    object fdqryLISTA_PAGAMENTOPAG_DOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'PAG_DOCUMENTO'
      Origin = 'PAG_DOCUMENTO'
    end
    object fdqryLISTA_PAGAMENTOPARCELA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Parcela'
      FieldName = 'PARCELA'
      Origin = 'PARCELA'
      ProviderFlags = []
      ReadOnly = True
      Size = 23
    end
    object fdqryLISTA_PAGAMENTOVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Documento'
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PAGAMENTOVALOR_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Aberto'
      FieldName = 'VALOR_ABERTO'
      Origin = 'VALOR_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PAGAMENTOPAG_VALOR: TBCDField
      DisplayLabel = 'Valor Pag.'
      FieldName = 'PAG_VALOR'
      Origin = 'PAG_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PAGAMENTOPAG_ORIGEM: TStringField
      FieldName = 'PAG_ORIGEM'
      Origin = 'PAG_ORIGEM'
      Required = True
      Size = 30
    end
    object fdqryLISTA_PAGAMENTOPAG_ID_ORIGEM: TIntegerField
      FieldName = 'PAG_ID_ORIGEM'
      Origin = 'PAG_ID_ORIGEM'
    end
  end
  object dsLISTA_PAGAMENTO: TDataSource
    DataSet = fdqryLISTA_PAGAMENTO
    Left = 848
    Top = 225
  end
  object fdqryLISTA_PRODUTO_CUSTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoCompra
    SQL.Strings = (
      'select '
      '    tb_produto_custo.prdc_empresa,'
      '    tb_produto_custo.prdc_produto,'
      '    tb_produto_custo.prdc_sequencia,'
      '    tb_produto_custo.prdc_dt_movimento,'
      '    tb_produto_custo.prdc_fornecedor,'
      '    tb_produto_custo.prdc_preco_custo,'
      '    tb_produto_custo.prdc_custo_adicional,'
      '    tb_produto_custo.prdc_preco_nota,'
      '    tb_produto_custo.prdc_lucro,'
      '    tb_produto_custo.prdc_lucro_novo,'
      '    tb_produto_custo.prdc_preco_venda,'
      '    tb_produto_custo.prdc_origem,'
      '    tb_produto_custo.prdc_origem_id,'
      '    tb_produto_custo.prdc_origem_item,'
      '    tb_produto_custo.prdc_alterar_preco,'
      '    tb_produto_custo.prdc_selecionado,'
      '    tb_produto_custo.prdc_gondola,'
      '    tb_produto_custo.prdc_preco_venda_novo,'
      '    tb_produto_custo.prdc_preco_custo_novo,'
      '    tb_produto_custo.prdc_preco_custo_liq,'
      '    tb_produto_custo.prdc_preco_venda_sug,'
      
        '    (tb_produto_custo.prdc_preco_custo_novo + tb_produto_custo.p' +
        'rdc_custo_adicional) as prdc_preco_custo_total,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_ligacao,'
      '    tb_produto.prd_preco_venda,'
      '    tb_produto.prd_status'
      'from tb_produto_custo'
      
        '   left outer join tb_produto on (tb_produto_custo.prdc_empresa ' +
        '= tb_produto.prd_empresa) and (tb_produto_custo.prdc_produto = t' +
        'b_produto.prd_id)'
      'where '
      '   ('
      '      (tb_produto_custo.prdc_empresa = :prdc_empresa)'
      '   and '
      '      (tb_produto_custo.prdc_origem = :prdc_origem)'
      '   and '
      '      (tb_produto_custo.prdc_origem_id = :prdc_origem_id)'
      '   )'
      ' order by tb_produto_custo.prdc_origem_item')
    Left = 288
    Top = 225
    ParamData = <
      item
        Name = 'PRDC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRDC_ORIGEM'
        DataType = ftString
        ParamType = ptInput
        Size = 10
      end
      item
        Name = 'PRDC_ORIGEM_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PRODUTO_CUSTOPRDC_EMPRESA: TIntegerField
      FieldName = 'PRDC_EMPRESA'
      Origin = 'PRDC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'PRDC_PRODUTO'
      Origin = 'PRDC_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'PRDC_SEQUENCIA'
      Origin = 'PRDC_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_DT_MOVIMENTO: TDateField
      DisplayLabel = 'Data Movimento'
      FieldName = 'PRDC_DT_MOVIMENTO'
      Origin = 'PRDC_DT_MOVIMENTO'
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_FORNECEDOR: TIntegerField
      DisplayLabel = 'Fornecedor'
      FieldName = 'PRDC_FORNECEDOR'
      Origin = 'PRDC_FORNECEDOR'
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO: TBCDField
      DisplayLabel = 'Custo Atual'
      FieldName = 'PRDC_PRECO_CUSTO'
      Origin = 'PRDC_PRECO_CUSTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_CUSTO_ADICIONAL: TBCDField
      DisplayLabel = 'Custo Adicional'
      FieldName = 'PRDC_CUSTO_ADICIONAL'
      Origin = 'PRDC_CUSTO_ADICIONAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_NOTA: TBCDField
      DisplayLabel = 'Pre'#231'o Pedido'
      FieldName = 'PRDC_PRECO_NOTA'
      Origin = 'PRDC_PRECO_NOTA'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_LUCRO: TBCDField
      DisplayLabel = 'Lucro Atual (%)'
      FieldName = 'PRDC_LUCRO'
      Origin = 'PRDC_LUCRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA: TBCDField
      DisplayLabel = 'Venda Atual'
      FieldName = 'PRDC_PRECO_VENDA'
      Origin = 'PRDC_PRECO_VENDA'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'PRDC_ORIGEM'
      Origin = 'PRDC_ORIGEM'
      Size = 10
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_ORIGEM_ID: TIntegerField
      DisplayLabel = 'Origem Id'
      FieldName = 'PRDC_ORIGEM_ID'
      Origin = 'PRDC_ORIGEM_ID'
    end
    object fdqryLISTA_PRODUTO_CUSTOPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_SELECIONADO: TStringField
      DisplayLabel = 'Alterar'
      FieldName = 'PRDC_SELECIONADO'
      Origin = 'PRDC_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_NOVO: TBCDField
      DisplayLabel = 'Pre'#231'o Venda Novo'
      FieldName = 'PRDC_PRECO_VENDA_NOVO'
      Origin = 'PRDC_PRECO_VENDA_NOVO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_NOVO: TBCDField
      DisplayLabel = 'Pre'#231'o Custo'
      FieldName = 'PRDC_PRECO_CUSTO_NOVO'
      Origin = 'PRDC_PRECO_CUSTO_NOVO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_SUG: TBCDField
      DisplayLabel = 'Venda Sugerido'
      FieldName = 'PRDC_PRECO_VENDA_SUG'
      Origin = 'PRDC_PRECO_VENDA_SUG'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_LUCRO_NOVO: TBCDField
      DisplayLabel = 'Lucro (%)'
      FieldName = 'PRDC_LUCRO_NOVO'
      Origin = 'PRDC_LUCRO_NOVO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_ALTERAR_PRECO: TStringField
      DisplayLabel = 'Alterar'
      FieldName = 'PRDC_ALTERAR_PRECO'
      Origin = 'PRDC_ALTERAR_PRECO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_ORIGEM_ITEM: TIntegerField
      DisplayLabel = 'Origem Item'
      FieldName = 'PRDC_ORIGEM_ITEM'
      Origin = 'PRDC_ORIGEM_ITEM'
    end
    object fdqryLISTA_PRODUTO_CUSTOPRD_STATUS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status'
      FieldName = 'PRD_STATUS'
      Origin = 'PRD_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_GONDOLA: TStringField
      DisplayLabel = 'G'#244'ndola'
      FieldName = 'PRDC_GONDOLA'
      Origin = 'PRDC_GONDOLA'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRD_LIGACAO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Liga'#231#227'o'
      FieldName = 'PRD_LIGACAO'
      Origin = 'PRD_LIGACAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PRODUTO_CUSTOPRD_PRECO_VENDA: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Venda Atual'
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_LIQ: TBCDField
      DisplayLabel = 'Custo Liq.'
      FieldName = 'PRDC_PRECO_CUSTO_LIQ'
      Origin = 'PRDC_PRECO_CUSTO_LIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Custo Total'
      FieldName = 'PRDC_PRECO_CUSTO_TOTAL'
      Origin = 'PRDC_PRECO_CUSTO_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
  end
  object dsLISTA_PRODUTO_CUSTO: TDataSource
    DataSet = fdqryLISTA_PRODUTO_CUSTO
    Left = 288
    Top = 273
  end
  object fdqryTB_PRODUTO_CUSTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoCompra
    SQL.Strings = (
      'select '
      '    tb_produto_custo.prdc_empresa,'
      '    tb_produto_custo.prdc_produto,'
      '    tb_produto_custo.prdc_sequencia,'
      '    tb_produto_custo.prdc_dt_movimento,'
      '    tb_produto_custo.prdc_fornecedor,'
      '    tb_produto_custo.prdc_preco_custo,'
      '    tb_produto_custo.prdc_custo_adicional,'
      '    tb_produto_custo.prdc_preco_nota,'
      '    tb_produto_custo.prdc_lucro,'
      '    tb_produto_custo.prdc_preco_venda,'
      '    tb_produto_custo.prdc_origem,'
      '    tb_produto_custo.prdc_origem_id,'
      '    tb_produto_custo.prdc_alterar_preco,'
      '    tb_produto_custo.prdc_selecionado,'
      '    tb_produto_custo.prdc_preco_venda_novo,'
      '    tb_produto_custo.prdc_preco_custo_novo,'
      '    tb_produto_custo.prdc_lucro_novo,'
      '    tb_produto_custo.prdc_preco_venda_sug'
      'from tb_produto_custo'
      'where '
      '   ('
      '      (tb_produto_custo.prdc_empresa = :prdc_empresa)'
      '   and '
      '      (tb_produto_custo.prdc_produto = :prdc_produto)'
      '   and '
      '      (tb_produto_custo.prdc_sequencia = :prdc_sequencia)'
      '   )')
    Left = 480
    Top = 225
    ParamData = <
      item
        Name = 'PRDC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRDC_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PRDC_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_PRODUTO_CUSTOPRDC_EMPRESA: TIntegerField
      FieldName = 'PRDC_EMPRESA'
      Origin = 'PRDC_EMPRESA'
      Required = True
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_PRODUTO: TIntegerField
      FieldName = 'PRDC_PRODUTO'
      Origin = 'PRDC_PRODUTO'
      Required = True
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_SEQUENCIA: TIntegerField
      FieldName = 'PRDC_SEQUENCIA'
      Origin = 'PRDC_SEQUENCIA'
      Required = True
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_DT_MOVIMENTO: TDateField
      FieldName = 'PRDC_DT_MOVIMENTO'
      Origin = 'PRDC_DT_MOVIMENTO'
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_FORNECEDOR: TIntegerField
      FieldName = 'PRDC_FORNECEDOR'
      Origin = 'PRDC_FORNECEDOR'
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_PRECO_CUSTO: TBCDField
      FieldName = 'PRDC_PRECO_CUSTO'
      Origin = 'PRDC_PRECO_CUSTO'
      Precision = 18
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_CUSTO_ADICIONAL: TBCDField
      FieldName = 'PRDC_CUSTO_ADICIONAL'
      Origin = 'PRDC_CUSTO_ADICIONAL'
      Precision = 18
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_PRECO_NOTA: TBCDField
      DisplayLabel = 'Pre'#231'o Pedido'
      FieldName = 'PRDC_PRECO_NOTA'
      Origin = 'PRDC_PRECO_NOTA'
      Precision = 18
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_LUCRO: TBCDField
      FieldName = 'PRDC_LUCRO'
      Origin = 'PRDC_LUCRO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_PRECO_VENDA: TBCDField
      FieldName = 'PRDC_PRECO_VENDA'
      Origin = 'PRDC_PRECO_VENDA'
      Precision = 18
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_ORIGEM: TStringField
      FieldName = 'PRDC_ORIGEM'
      Origin = 'PRDC_ORIGEM'
      Size = 10
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_ORIGEM_ID: TIntegerField
      FieldName = 'PRDC_ORIGEM_ID'
      Origin = 'PRDC_ORIGEM_ID'
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_SELECIONADO: TStringField
      FieldName = 'PRDC_SELECIONADO'
      Origin = 'PRDC_SELECIONADO'
      Size = 10
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_PRECO_VENDA_NOVO: TBCDField
      FieldName = 'PRDC_PRECO_VENDA_NOVO'
      Origin = 'PRDC_PRECO_VENDA_NOVO'
      Precision = 18
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_PRECO_CUSTO_NOVO: TBCDField
      FieldName = 'PRDC_PRECO_CUSTO_NOVO'
      Origin = 'PRDC_PRECO_CUSTO_NOVO'
      Precision = 18
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_PRECO_VENDA_SUG: TBCDField
      FieldName = 'PRDC_PRECO_VENDA_SUG'
      Origin = 'PRDC_PRECO_VENDA_SUG'
      Precision = 18
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_ALTERAR_PRECO: TStringField
      DisplayLabel = 'Alterar'
      FieldName = 'PRDC_ALTERAR_PRECO'
      Origin = 'PRDC_ALTERAR_PRECO'
      Size = 1
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_LUCRO_NOVO: TBCDField
      DisplayLabel = 'Lucro Novo (%)'
      FieldName = 'PRDC_LUCRO_NOVO'
      Origin = 'PRDC_LUCRO_NOVO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsTB_PRODUTO_CUSTO: TDataSource
    DataSet = fdqryTB_PRODUTO_CUSTO
    Left = 480
    Top = 273
  end
  object AcBrMail: TACBrMail
    Host = '127.0.0.1'
    Port = '25'
    SetSSL = False
    SetTLS = False
    Attempts = 3
    DefaultCharset = UTF_8
    IDECharset = CP1252
    Left = 848
    Top = 273
  end
  object fdqryPESQUISA_PEDIDO_COMPRA_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoCompra
    SQL.Strings = (
      'select '
      '    tb_pedido_compra_item.pdci_empresa,'
      '    tb_pedido_compra_item.pdci_pedido_compra,'
      '    tb_pedido_compra_item.pdci_sequencia,'
      '    tb_pedido_compra_item.pdci_produto,'
      '    tb_pedido_compra_item.pdci_descricao,'
      '    tb_pedido_compra_item.pdci_quantidade,'
      '    tb_pedido_compra_item.pdci_valor_unitario,'
      '    tb_pedido_compra_item.pdci_valor_total,'
      '    tb_pedido_compra_item.pdci_unidade,'
      '    tb_pedido_compra_item.pdci_qtde_recebida,'
      '    tb_pedido_compra_item.pdci_qtde_estoque,'
      '    tb_pedido_compra_item.pdci_valor_ipi,'
      '    tb_pedido_compra_item.pdci_fator_conversao,'
      '    tb_pedido_compra_item.pdci_qtde_conversao,'
      '    tb_pedido_compra.pdc_fornecedor,'
      '    tb_pedido_compra.pdc_dt_envio,'
      '    tb_pedido_compra.pdc_dt_emissao,'
      '    tb_pedido_compra.pdc_valor_total,'
      '    tb_fornecedor.for_rsocial_nome'
      'from tb_pedido_compra_item'
      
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
      '      (tb_pedido_compra_item.pdci_produto = :pdci_produto)'
      '   and '
      '      (tb_pedido_compra.pdc_fornecedor = :pdc_fornecedor)'
      '   and '
      '      (tb_pedido_compra_item.pdci_status in ('#39'P'#39', '#39'A'#39'))'
      '   and '
      '      (tb_pedido_compra.pdc_status in ('#39'E'#39', '#39'P'#39', '#39'A'#39'))'
      '   )')
    Left = 480
    Top = 332
    ParamData = <
      item
        Name = 'PDCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PDCI_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PDC_FORNECEDOR'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPESQUISA_PEDIDO_COMPRA_ITEMPDC_DT_EMISSAO: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'PDC_DT_EMISSAO'
      Origin = 'PDC_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryPESQUISA_PEDIDO_COMPRA_ITEMPDCI_PEDIDO_COMPRA: TIntegerField
      DisplayLabel = 'Pedido Compra'
      FieldName = 'PDCI_PEDIDO_COMPRA'
      Origin = 'PDCI_PEDIDO_COMPRA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_PEDIDO_COMPRA_ITEMPDCI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'PDCI_SEQUENCIA'
      Origin = 'PDCI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Qtde Pedida'
      FieldName = 'PDCI_QUANTIDADE'
      Origin = 'PDCI_QUANTIDADE'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryPESQUISA_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA: TFMTBCDField
      DisplayLabel = 'Qtde Recebida'
      FieldName = 'PDCI_QTDE_RECEBIDA'
      Origin = 'PDCI_QTDE_RECEBIDA'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryPESQUISA_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO: TFMTBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'PDCI_VALOR_UNITARIO'
      Origin = 'PDCI_VALOR_UNITARIO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 10
    end
    object fdqryPESQUISA_PEDIDO_COMPRA_ITEMPDCI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Total Item'
      FieldName = 'PDCI_VALOR_TOTAL'
      Origin = 'PDCI_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_PEDIDO_COMPRA_ITEMPDC_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Total Pedido'
      FieldName = 'PDC_VALOR_TOTAL'
      Origin = 'PDC_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_PEDIDO_COMPRA_ITEMPDCI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'PDCI_PRODUTO'
      Origin = 'PDCI_PRODUTO'
      Required = True
    end
    object fdqryPESQUISA_PEDIDO_COMPRA_ITEMPDCI_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      DisplayWidth = 40
      FieldName = 'PDCI_DESCRICAO'
      Origin = 'PDCI_DESCRICAO'
      Size = 100
    end
    object fdqryPESQUISA_PEDIDO_COMPRA_ITEMPDCI_UNIDADE: TStringField
      DisplayLabel = 'UN'
      FieldName = 'PDCI_UNIDADE'
      Origin = 'PDCI_UNIDADE'
      Size = 3
    end
    object fdqryPESQUISA_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE: TFMTBCDField
      DisplayLabel = 'Qtde Estoque'
      FieldName = 'PDCI_QTDE_ESTOQUE'
      Origin = 'PDCI_QTDE_ESTOQUE'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryPESQUISA_PEDIDO_COMPRA_ITEMPDC_FORNECEDOR: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Fornecedor'
      FieldName = 'PDC_FORNECEDOR'
      Origin = 'PDC_FORNECEDOR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryPESQUISA_PEDIDO_COMPRA_ITEMFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      DisplayWidth = 40
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryPESQUISA_PEDIDO_COMPRA_ITEMPDC_DT_ENVIO: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dt. Envio'
      FieldName = 'PDC_DT_ENVIO'
      Origin = 'PDC_DT_ENVIO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryPESQUISA_PEDIDO_COMPRA_ITEMPDCI_EMPRESA: TIntegerField
      FieldName = 'PDCI_EMPRESA'
      Origin = 'PDCI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
  end
  object dsLISTA_RECEPCAO_COMPRA_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_RECEPCAO_COMPRA_ITEM
    Left = 96
    Top = 352
  end
  object fdqryLISTA_RECEPCAO_COMPRA_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoCompra
    SQL.Strings = (
      'select '
      '    tb_recepcao_compra_item.rcoi_empresa,'
      '    tb_recepcao_compra_item.rcoi_recepcao_compra,'
      '    tb_recepcao_compra_item.rcoi_sequencia,'
      '    tb_recepcao_compra_item.rcoi_produto,'
      '    tb_recepcao_compra_item.rcoi_descricao,'
      '    tb_recepcao_compra_item.rcoi_quantidade,'
      '    tb_recepcao_compra_item.rcoi_valor_unitario,'
      '    tb_recepcao_compra_item.rcoi_valor_total,'
      '    tb_recepcao_compra_item.rcoi_sub_total,'
      '    tb_recepcao_compra_item.rcoi_valor_ipi,'
      '    tb_recepcao_compra_item.rcoi_valor_st,'
      '    tb_recepcao_compra_item.rcoi_pedido_compra,'
      '    tb_recepcao_compra_item.rcoi_seq_pedido,'
      '    tb_recepcao_compra_item.rcoi_unidade,'
      '    tb_recepcao_compra_item.rcoi_tipo_produto,'
      '    tb_recepcao_compra_item.rcoi_caixa_master,'
      '    tb_recepcao_compra_item.rcoi_fator_conversao,'
      '    tb_recepcao_compra_item.rcoi_qtde_conversao,'
      '    tb_recepcao_compra.rcom_dt_recebimento,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_usuario.usu_id,'
      '    tb_usuario.usu_nome'
      'from tb_recepcao_compra_item'
      
        '   left outer join tb_recepcao_compra on (tb_recepcao_compra_ite' +
        'm.rcoi_empresa = tb_recepcao_compra.rcom_empresa) and (tb_recepc' +
        'ao_compra_item.rcoi_recepcao_compra = tb_recepcao_compra.rcom_id' +
        ')'
      
        '   left outer join tb_nota_fiscal on (tb_recepcao_compra.rcom_em' +
        'presa = tb_nota_fiscal.nf_empresa) and (tb_recepcao_compra.rcom_' +
        'nota_fiscal = tb_nota_fiscal.nf_id)'
      
        '   left outer join tb_usuario on (tb_recepcao_compra.rcom_usuari' +
        'o = tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_recepcao_compra_item.rcoi_empresa = :rcoi_empresa)'
      '   and '
      
        '      (tb_recepcao_compra_item.rcoi_pedido_compra = :rcoi_pedido' +
        '_compra)'
      '   and '
      '      (tb_recepcao_compra.rcom_status <> '#39'C'#39')'
      '   )'
      
        'order by tb_recepcao_compra_item.rcoi_pedido_compra, tb_recepcao' +
        '_compra_item.rcoi_sequencia')
    Left = 96
    Top = 304
    ParamData = <
      item
        Name = 'RCOI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'RCOI_PEDIDO_COMPRA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_EMPRESA: TIntegerField
      FieldName = 'RCOI_EMPRESA'
      Origin = 'RCOI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_RECEPCAO_COMPRA: TIntegerField
      DisplayLabel = 'Recep'#231#227'o Compra'
      FieldName = 'RCOI_RECEPCAO_COMPRA'
      Origin = 'RCOI_RECEPCAO_COMPRA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_SEQ_PEDIDO: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'RCOI_SEQ_PEDIDO'
      Origin = 'RCOI_SEQ_PEDIDO'
    end
    object fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'RCOI_SEQUENCIA'
      Origin = 'RCOI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'RCOI_PRODUTO'
      Origin = 'RCOI_PRODUTO'
    end
    object fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'RCOI_DESCRICAO'
      Origin = 'RCOI_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'RCOI_QUANTIDADE'
      Origin = 'RCOI_QUANTIDADE'
      DisplayFormat = ',0.0000##'
      EditFormat = ',0.0000##'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_VALOR_UNITARIO: TFMTBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'RCOI_VALOR_UNITARIO'
      Origin = 'RCOI_VALOR_UNITARIO'
      DisplayFormat = ',0.0000######'
      EditFormat = ',0.0000######'
      Precision = 18
      Size = 10
    end
    object fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'RCOI_VALOR_TOTAL'
      Origin = 'RCOI_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_PEDIDO_COMPRA: TIntegerField
      DisplayLabel = 'Pedido Compra'
      FieldName = 'RCOI_PEDIDO_COMPRA'
      Origin = 'RCOI_PEDIDO_COMPRA'
    end
    object fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'RCOI_TIPO_PRODUTO'
      Origin = 'RCOI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_CAIXA_MASTER: TBCDField
      DisplayLabel = 'Caixa Master'
      FieldName = 'RCOI_CAIXA_MASTER'
      Origin = 'RCOI_CAIXA_MASTER'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_FATOR_CONVERSAO: TStringField
      DisplayLabel = 'Fator Convers'#227'o'
      FieldName = 'RCOI_FATOR_CONVERSAO'
      Origin = 'RCOI_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_QTDE_CONVERSAO: TFMTBCDField
      DisplayLabel = 'Qtde Convers'#227'o'
      FieldName = 'RCOI_QTDE_CONVERSAO'
      Origin = 'RCOI_QTDE_CONVERSAO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_UNIDADE: TStringField
      DisplayLabel = 'UN'
      FieldName = 'RCOI_UNIDADE'
      Origin = 'RCOI_UNIDADE'
      Size = 3
    end
    object fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'RCOI_SUB_TOTAL'
      Origin = 'RCOI_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_VALOR_IPI: TBCDField
      DisplayLabel = 'Valor IPI'
      FieldName = 'RCOI_VALOR_IPI'
      Origin = 'RCOI_VALOR_IPI'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_VALOR_ST: TBCDField
      DisplayLabel = 'Valor ST'
      FieldName = 'RCOI_VALOR_ST'
      Origin = 'RCOI_VALOR_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOM_DT_RECEBIMENTO: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dt. Recebimento'
      FieldName = 'RCOM_DT_RECEBIMENTO'
      Origin = 'RCOM_DT_RECEBIMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RECEPCAO_COMPRA_ITEMNF_NUMERO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'N'#250'mero NF'
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RECEPCAO_COMPRA_ITEMUSU_ID: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'USU_ID'
      Origin = 'USU_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RECEPCAO_COMPRA_ITEMUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object frxdbREL_PED_COMPRA: TfrxDBDataset
    UserName = 'frxdbdtstRel_Ped_Compra'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PDC_EMPRESA=PDC_EMPRESA'
      'PDC_ID=PDC_ID'
      'PDC_DT_EMISSAO=PDC_DT_EMISSAO'
      'PDC_DT_LANCAMENTO=PDC_DT_LANCAMENTO'
      'PDC_STATUS=PDC_STATUS'
      'PDC_DESTINO=PDC_DESTINO'
      'PDC_FORNECEDOR=PDC_FORNECEDOR'
      'PDC_USUARIO=PDC_USUARIO'
      'PDC_VALOR_TOTAL=PDC_VALOR_TOTAL'
      'PDC_DT_ENVIO=PDC_DT_ENVIO'
      'PDC_DT_RECEBIMENTO=PDC_DT_RECEBIMENTO'
      'FOR_RSOCIAL_NOME=FOR_RSOCIAL_NOME'
      'PDC_VALOR_DESCONTO=PDC_VALOR_DESCONTO'
      'PDC_TIPO_FRETE=PDC_TIPO_FRETE'
      'PDC_VALOR_FRETE=PDC_VALOR_FRETE'
      'PDC_VALOR_DESPESAS=PDC_VALOR_DESPESAS'
      'PDC_VALOR_IPI=PDC_VALOR_IPI'
      'PDC_NUMERO_NOTA=PDC_NUMERO_NOTA'
      'PDC_CUSTO_ADICIONAL=PDC_CUSTO_ADICIONAL'
      'PDC_TOTAL_CUSTO=PDC_TOTAL_CUSTO'
      'PDC_TOTAL_CUSTO_RECEBIDO=PDC_TOTAL_CUSTO_RECEBIDO'
      'PDC_TRANSPORTADOR=PDC_TRANSPORTADOR'
      'PDC_FORMA_PAGAMENTO=PDC_FORMA_PAGAMENTO'
      'PDC_CONDICAO_PAGAMENTO=PDC_CONDICAO_PAGAMENTO'
      'PDC_SISTEMA=PDC_SISTEMA'
      'PDC_OBSERVACAO=PDC_OBSERVACAO'
      'PDC_TIPO_PEDIDO=PDC_TIPO_PEDIDO')
    DataSet = fdqryREL_PED_COMPRA
    BCDToCurrency = False
    Left = 687
    Top = 381
  end
  object frxREL_PED_COMPRA: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43721.634172615740000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if (<vTipoRel> <> '#39'A'#39') then'
      '  begin              '
      '    if Frac(<Line> / 2) = 0.5 then'
      '     mmoLinha.Color := $00EBEBEB'
      '    else'
      '     mmoLinha.Color := clWhite;'
      '  end             '
      '  else'
      '  begin'
      '     mmoLinha.Color := $00FFE8E6;                   '
      '  end;            '
      'end;'
      ''
      ''
      ''
      'procedure DetailData2OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      ' if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinhaItem.Color := $00EBEBEB'
      '  else'
      '   mmoLinhaItem.Color := clWhite;  '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 687
    Top = 431
    Datasets = <
      item
        DataSet = frxdbREL_PED_COMPRA
        DataSetName = 'frxdbdtstRel_Ped_Compra'
      end
      item
        DataSet = frxdbREL_PED_ITEM_COMPRA
        DataSetName = 'frxdbdtstRel_Ped_Compra_Item'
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
        Name = 'vTipoRel'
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
    object RelResumoPedidoCompra: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 4.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 457.323130000000000000
        Width = 759.685530000000000000
        object Memo4: TfrxMemoView
          Top = 1.000000000000000000
          Width = 506.457020000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baRight
          Left = 684.094930000000000000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 204.094620000000000000
        Width = 759.685530000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbREL_PED_COMPRA
        DataSetName = 'frxdbdtstRel_Ped_Compra'
        PrintIfDetailEmpty = True
        RowCount = 0
        object Memo29: TfrxMemoView
          Align = baClient
          Width = 759.685530000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 759.685530000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object mmStatus: TfrxMemoView
          Top = 1.889769879999989000
          Width = 71.811070000000000000
          Height = 15.118110240000000000
          DataField = 'PDC_STATUS'
          DataSet = frxdbREL_PED_COMPRA
          DataSetName = 'frxdbdtstRel_Ped_Compra'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxdbdtstRel_Ped_Compra."PDC_STATUS"]')
          ParentFont = False
        end
        object mmCodigo: TfrxMemoView
          Left = 74.000000000000000000
          Top = 1.889769879999989000
          Width = 67.275590550000000000
          Height = 15.118110240000000000
          DataField = 'PDC_ID'
          DataSet = frxdbREL_PED_COMPRA
          DataSetName = 'frxdbdtstRel_Ped_Compra'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxdbdtstRel_Ped_Compra."PDC_ID"]')
          ParentFont = False
        end
        object mmCompra: TfrxMemoView
          Left = 143.000000000000000000
          Top = 1.889769879999989000
          Width = 64.251968500000000000
          Height = 15.118110240000000000
          DataField = 'PDC_DT_EMISSAO'
          DataSet = frxdbREL_PED_COMPRA
          DataSetName = 'frxdbdtstRel_Ped_Compra'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxdbdtstRel_Ped_Compra."PDC_DT_EMISSAO"]')
          ParentFont = False
        end
        object mmValorPedido: TfrxMemoView
          Left = 673.000000000000000000
          Top = 1.889769879999989000
          Width = 86.929190000000000000
          Height = 15.118110240000000000
          DataField = 'PDC_VALOR_TOTAL'
          DataSet = frxdbREL_PED_COMPRA
          DataSetName = 'frxdbdtstRel_Ped_Compra'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxdbdtstRel_Ped_Compra."PDC_VALOR_TOTAL"]')
          ParentFont = False
        end
        object mmFornecedor: TfrxMemoView
          Left = 209.000000000000000000
          Top = 1.889769879999989000
          Width = 462.236220472440900000
          Height = 15.118110240000000000
          DataField = 'FOR_RSOCIAL_NOME'
          DataSet = frxdbREL_PED_COMPRA
          DataSetName = 'frxdbdtstRel_Ped_Compra'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxdbdtstRel_Ped_Compra."FOR_RSOCIAL_NOME"]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 411.968770000000000000
        Width = 759.685530000000000000
        object Memo28: TfrxMemoView
          Left = 543.984230000000000000
          Top = 3.779530000000022000
          Width = 113.385900000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total do Per'#237'odo:')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 659.070810000000000000
          Top = 3.779530000000022000
          Width = 100.858380000000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetREL_CUPOM'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxdbdtstRel_Ped_Compra."PDC_VALOR_TOTAL">,MasterData1)]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 125.480314960000000000
        Top = 18.897650000000000000
        Width = 759.685530000000000000
        object Memo2: TfrxMemoView
          Align = baClient
          Width = 759.685530000000000000
          Height = 125.480314960000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Align = baClient
          Width = 759.685530000000000000
          Height = 125.480314960000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          Align = baBottom
          Left = 1.000000000000000000
          Top = 106.582664960000000000
          Width = 759.685039370000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 1.000000000000000000
          Top = 4.534940949999999000
          Width = 389.291590000000000000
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
          Left = 1.000000000000000000
          Top = 37.818800000000000000
          Width = 389.291590000000000000
          Height = 45.354360000000000000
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
          Left = 1.000000000000000000
          Top = 87.834570000000000000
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
          Left = 156.740260000000000000
          Top = 87.834613940000000000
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
          Left = 60.811070000000000000
          Top = 87.834613940000000000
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
          Left = 397.850637800000000000
          Top = 7.582560000000001000
          Width = 359.055118110000000000
          Height = 74.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 194.535560000000000000
          Top = 87.834570000000000000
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
          Top = 108.795149880000000000
          Width = 71.811070000000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetREL_CUPOM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Status')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 74.000000000000000000
          Top = 108.795149880000000000
          Width = 67.275590550000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetREL_CUPOM'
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
        object Memo9: TfrxMemoView
          Left = 143.000000000000000000
          Top = 108.795149880000000000
          Width = 64.251968500000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetREL_CUPOM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Compra')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 673.000000000000000000
          Top = 108.795149880000000000
          Width = 86.929190000000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetREL_CUPOM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Vlr Pedido')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 209.000000000000000000
          Top = 108.795149880000000000
          Width = 462.236220472440900000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetREL_CUPOM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Fornecedor')
          ParentFont = False
        end
      end
      object Header2: TfrxHeader
        FillType = ftBrush
        Height = 18.897637800000000000
        Top = 245.669450000000000000
        Width = 759.685530000000000000
        object Memo33: TfrxMemoView
          Align = baClient
          Width = 759.685530000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 66.000000000000000000
          Top = 2.264531400000010000
          Width = 37.795300000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Seq.')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 106.000000000000000000
          Top = 2.264531400000010000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 168.000000000000000000
          Top = 2.264531400000010000
          Width = 288.377952755905500000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Descri'#231#227'o do produto')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 491.000000000000000000
          Top = 2.264531400000010000
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Quantidade')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 623.141930000000000000
          Top = 2.264531400000010000
          Width = 52.913420000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Unit'#225'rio')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 677.968460000000000000
          Top = 2.264531400000010000
          Width = 81.960730000000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetREL_CUPOM'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total do Item')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 459.000000000000000000
          Top = 2.264531400000010000
          Width = 30.236240000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Unid.')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 557.000000000000000000
          Top = 2.330549999999988000
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Qtde Rec.')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Top = 2.264531400000010000
          Width = 64.251968500000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetREL_CUPOM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Rbto')
          ParentFont = False
        end
      end
      object Footer2: TfrxFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 328.819110000000000000
        Width = 759.685530000000000000
        object Memo22: TfrxMemoView
          Left = 587.793753810000000000
          Top = 3.901359520000028000
          Width = 69.576376190000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Total:')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 659.070810000000000000
          Top = 3.901359520000028000
          Width = 100.858380000000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetREL_CUPOM'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxdbdtstRel_Ped_Compra."PDC_VALOR_TOTAL">,DetailData2)]')
          ParentFont = False
        end
      end
      object DetailData2: TfrxDetailData
        FillType = ftBrush
        Height = 18.897637800000000000
        Top = 287.244280000000000000
        Width = 759.685530000000000000
        OnBeforePrint = 'DetailData2OnBeforePrint'
        DataSet = frxdbREL_PED_ITEM_COMPRA
        DataSetName = 'frxdbdtstRel_Ped_Compra_Item'
        Filter = 
          '<frxdbdtstRel_Ped_Compra."PDC_ID"> = <frxdbdtstRel_Ped_Compra_It' +
          'em."PDCI_PEDIDO_COMPRA">'
        RowCount = 0
        object mmoLinhaItem: TfrxMemoView
          Align = baClient
          Width = 759.685530000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object mmSeq: TfrxMemoView
          Left = 66.000000000000000000
          Top = 1.330550000000016000
          Width = 37.795300000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxdbdtstRel_Ped_Compra_Item."PDCI_SEQUENCIA"]')
          ParentFont = False
        end
        object mmCodProduto: TfrxMemoView
          Left = 106.000000000000000000
          Top = 1.330550000000016000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxdbdtstRel_Ped_Compra_Item."PDCI_PRODUTO"]')
          ParentFont = False
        end
        object mmDescProduto: TfrxMemoView
          Left = 168.000000000000000000
          Top = 1.330550000000016000
          Width = 288.377952755905500000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxdbdtstRel_Ped_Compra_Item."PRD_DESCRICAO"]')
          ParentFont = False
        end
        object mmUnid: TfrxMemoView
          Left = 458.000000000000000000
          Top = 1.330364490000022000
          Width = 30.236240000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxdbdtstRel_Ped_Compra_Item."PDCI_UNIDADE"]')
          ParentFont = False
        end
        object mmQtde: TfrxMemoView
          Left = 491.000000000000000000
          Top = 1.330550000000016000
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxdbdtstRel_Ped_Compra_Item."PDCI_QUANTIDADE"]')
          ParentFont = False
        end
        object mmUnit: TfrxMemoView
          Left = 623.141930000000000000
          Top = 1.330550000000016000
          Width = 52.913420000000000000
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
            '[frxdbdtstRel_Ped_Compra_Item."PDCI_VALOR_UNITARIO"]')
          ParentFont = False
        end
        object mmTotalItem: TfrxMemoView
          Left = 677.968460000000000000
          Top = 1.330550000000016000
          Width = 81.960730000000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetREL_CUPOM'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxdbdtstRel_Ped_Compra_Item."PDCI_VALOR_TOTAL"]')
          ParentFont = False
        end
        object mmQtdeRec: TfrxMemoView
          Left = 557.000000000000000000
          Top = 1.330550000000016000
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxdbdtstRel_Ped_Compra_Item."PDCI_QTDE_RECEBIDA"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Top = 1.330550000000016000
          Width = 64.251968500000000000
          Height = 15.118110240000000000
          DataField = 'PDCI_DT_RECEBIMENTO'
          DataSet = frxdbREL_PED_ITEM_COMPRA
          DataSetName = 'frxdbdtstRel_Ped_Compra_Item'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxdbdtstRel_Ped_Compra_Item."PDCI_DT_RECEBIMENTO"]')
          ParentFont = False
        end
      end
    end
  end
  object frxdbREL_PED_ITEM_COMPRA: TfrxDBDataset
    UserName = 'frxdbdtstRel_Ped_Compra_Item'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PDCI_EMPRESA=PDCI_EMPRESA'
      'PDCI_PEDIDO_COMPRA=PDCI_PEDIDO_COMPRA'
      'PDCI_STATUS=PDCI_STATUS'
      'PDCI_SEQUENCIA=PDCI_SEQUENCIA'
      'PDCI_GRADE=PDCI_GRADE'
      'PDCI_PRODUTO=PDCI_PRODUTO'
      'PDCI_DESCRICAO=PDCI_DESCRICAO'
      'PDCI_QUANTIDADE=PDCI_QUANTIDADE'
      'PDCI_QTDE_RECEBIDA=PDCI_QTDE_RECEBIDA'
      'PDCI_VALOR_UNITARIO=PDCI_VALOR_UNITARIO'
      'PDCI_VALOR_UNIT_RECEBIDO=PDCI_VALOR_UNIT_RECEBIDO'
      'PDCI_VALOR_TOTAL=PDCI_VALOR_TOTAL'
      'PDCI_VALOR_TOTAL_RECEBIDO=PDCI_VALOR_TOTAL_RECEBIDO'
      'PDCI_UNIDADE=PDCI_UNIDADE'
      'PDCI_REFERENCIA=PDCI_REFERENCIA'
      'PDCI_TIPO_PRODUTO=PDCI_TIPO_PRODUTO'
      'PDCI_QTDE_ESTOQUE=PDCI_QTDE_ESTOQUE'
      'PDCI_CAIXA_MASTER=PDCI_CAIXA_MASTER'
      'PDCI_VALOR_IPI=PDCI_VALOR_IPI'
      'PRD_DESCRICAO=PRD_DESCRICAO'
      'PRD_TIPO_PRODUTO=PRD_TIPO_PRODUTO'
      'GRA_DESCRICAO=GRA_DESCRICAO'
      'PMAR_DESCRICAO=PMAR_DESCRICAO'
      'PRD_ESTOQUE_MINIMO=PRD_ESTOQUE_MINIMO'
      'PRD_PRECO_VENDA=PRD_PRECO_VENDA'
      'PRD_LUCRO=PRD_LUCRO'
      'PRD_QTDE_ARMOL=PRD_QTDE_ARMOL'
      'PRD_CAIXA_MASTER=PRD_CAIXA_MASTER'
      'PRD_COD_ATACADO=PRD_COD_ATACADO'
      'PRD_COD_FILIAL=PRD_COD_FILIAL'
      'PDCI_CATALOGO=PDCI_CATALOGO'
      'ESTOQUE_RESERVADO=ESTOQUE_RESERVADO'
      'ESTOQUE_PRODUTO=ESTOQUE_PRODUTO'
      'CAT_DESCRICAO=CAT_DESCRICAO'
      'PDCI_DT_RECEBIMENTO=PDCI_DT_RECEBIMENTO')
    DataSet = fdqryREL_PED_ITEM_COMPRA
    BCDToCurrency = False
    Left = 847
    Top = 381
  end
  object fdqryREL_PED_COMPRA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoCompra
    SQL.Strings = (
      'select '
      '    tb_pedido_compra.pdc_empresa,'
      '    tb_pedido_compra.pdc_id,'
      '    tb_pedido_compra.pdc_dt_emissao,'
      '    tb_pedido_compra.pdc_dt_lancamento,'
      '    case when tb_pedido_compra.pdc_status = '#39'A'#39' then '#39'ABERTO'#39
      '         when tb_pedido_compra.pdc_status = '#39'E'#39' then '#39'ENVIADO'#39
      '         when tb_pedido_compra.pdc_status = '#39'P'#39' then '#39'PARCIAL'#39
      '         when tb_pedido_compra.pdc_status = '#39'R'#39' then '#39'RCBO'#39
      '         when tb_pedido_compra.pdc_status = '#39'C'#39' then '#39'CANC.'#39
      '    end as pdc_status,'
      '    tb_pedido_compra.pdc_destino,'
      '    tb_pedido_compra.pdc_fornecedor,'
      '    tb_pedido_compra.pdc_usuario,'
      '    tb_pedido_compra.pdc_valor_total,'
      '    tb_pedido_compra.pdc_dt_envio,'
      '    tb_pedido_compra.pdc_dt_recebimento,'
      '    tb_fornecedor.for_rsocial_nome,'
      '    tb_pedido_compra.pdc_valor_desconto,'
      '    tb_pedido_compra.pdc_tipo_frete,'
      '    tb_pedido_compra.pdc_valor_frete,'
      '    tb_pedido_compra.pdc_valor_despesas,'
      '    tb_pedido_compra.pdc_valor_ipi,'
      '    tb_pedido_compra.pdc_numero_nota,'
      '    tb_pedido_compra.pdc_custo_adicional,'
      '    tb_pedido_compra.pdc_total_custo,'
      '    tb_pedido_compra.pdc_total_custo_recebido,'
      '    tb_pedido_compra.pdc_transportador,'
      '    tb_pedido_compra.pdc_forma_pagamento,'
      '    tb_pedido_compra.pdc_condicao_pagamento,'
      '    tb_pedido_compra.pdc_sistema,'
      '    tb_pedido_compra.pdc_observacao,'
      '    tb_pedido_compra.pdc_tipo_pedido'
      'from tb_pedido_compra'
      
        '   left outer join tb_fornecedor on (tb_pedido_compra.pdc_fornec' +
        'edor = tb_fornecedor.for_id)   '
      'where '
      '   ('
      '      (tb_pedido_compra.pdc_empresa = :pdc_empresa)'
      '   )'
      '')
    Left = 687
    Top = 332
    ParamData = <
      item
        Name = 'PDC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryREL_PED_COMPRAPDC_EMPRESA: TIntegerField
      FieldName = 'PDC_EMPRESA'
      Origin = 'PDC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_PED_COMPRAPDC_ID: TIntegerField
      FieldName = 'PDC_ID'
      Origin = 'PDC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_PED_COMPRAPDC_DT_EMISSAO: TDateField
      FieldName = 'PDC_DT_EMISSAO'
      Origin = 'PDC_DT_EMISSAO'
    end
    object fdqryREL_PED_COMPRAPDC_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'PDC_DT_LANCAMENTO'
      Origin = 'PDC_DT_LANCAMENTO'
    end
    object fdqryREL_PED_COMPRAPDC_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PDC_STATUS'
      Origin = 'PDC_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 7
    end
    object fdqryREL_PED_COMPRAPDC_DESTINO: TStringField
      FieldName = 'PDC_DESTINO'
      Origin = 'PDC_DESTINO'
      Size = 3
    end
    object fdqryREL_PED_COMPRAPDC_FORNECEDOR: TIntegerField
      FieldName = 'PDC_FORNECEDOR'
      Origin = 'PDC_FORNECEDOR'
    end
    object fdqryREL_PED_COMPRAPDC_USUARIO: TIntegerField
      FieldName = 'PDC_USUARIO'
      Origin = 'PDC_USUARIO'
    end
    object fdqryREL_PED_COMPRAPDC_VALOR_TOTAL: TBCDField
      FieldName = 'PDC_VALOR_TOTAL'
      Origin = 'PDC_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryREL_PED_COMPRAPDC_DT_ENVIO: TDateField
      FieldName = 'PDC_DT_ENVIO'
      Origin = 'PDC_DT_ENVIO'
    end
    object fdqryREL_PED_COMPRAPDC_DT_RECEBIMENTO: TDateField
      FieldName = 'PDC_DT_RECEBIMENTO'
      Origin = 'PDC_DT_RECEBIMENTO'
    end
    object fdqryREL_PED_COMPRAFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_PED_COMPRAPDC_VALOR_DESCONTO: TBCDField
      FieldName = 'PDC_VALOR_DESCONTO'
      Origin = 'PDC_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_PED_COMPRAPDC_TIPO_FRETE: TStringField
      FieldName = 'PDC_TIPO_FRETE'
      Origin = 'PDC_TIPO_FRETE'
      Size = 3
    end
    object fdqryREL_PED_COMPRAPDC_VALOR_FRETE: TBCDField
      FieldName = 'PDC_VALOR_FRETE'
      Origin = 'PDC_VALOR_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryREL_PED_COMPRAPDC_VALOR_DESPESAS: TBCDField
      FieldName = 'PDC_VALOR_DESPESAS'
      Origin = 'PDC_VALOR_DESPESAS'
      Precision = 18
      Size = 2
    end
    object fdqryREL_PED_COMPRAPDC_VALOR_IPI: TBCDField
      FieldName = 'PDC_VALOR_IPI'
      Origin = 'PDC_VALOR_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryREL_PED_COMPRAPDC_NUMERO_NOTA: TIntegerField
      FieldName = 'PDC_NUMERO_NOTA'
      Origin = 'PDC_NUMERO_NOTA'
    end
    object fdqryREL_PED_COMPRAPDC_CUSTO_ADICIONAL: TBCDField
      FieldName = 'PDC_CUSTO_ADICIONAL'
      Origin = 'PDC_CUSTO_ADICIONAL'
      Precision = 18
      Size = 2
    end
    object fdqryREL_PED_COMPRAPDC_TOTAL_CUSTO: TBCDField
      FieldName = 'PDC_TOTAL_CUSTO'
      Origin = 'PDC_TOTAL_CUSTO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_PED_COMPRAPDC_TOTAL_CUSTO_RECEBIDO: TBCDField
      FieldName = 'PDC_TOTAL_CUSTO_RECEBIDO'
      Origin = 'PDC_TOTAL_CUSTO_RECEBIDO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_PED_COMPRAPDC_TRANSPORTADOR: TIntegerField
      FieldName = 'PDC_TRANSPORTADOR'
      Origin = 'PDC_TRANSPORTADOR'
    end
    object fdqryREL_PED_COMPRAPDC_FORMA_PAGAMENTO: TStringField
      FieldName = 'PDC_FORMA_PAGAMENTO'
      Origin = 'PDC_FORMA_PAGAMENTO'
      Size = 30
    end
    object fdqryREL_PED_COMPRAPDC_CONDICAO_PAGAMENTO: TStringField
      FieldName = 'PDC_CONDICAO_PAGAMENTO'
      Origin = 'PDC_CONDICAO_PAGAMENTO'
      Size = 80
    end
    object fdqryREL_PED_COMPRAPDC_SISTEMA: TStringField
      FieldName = 'PDC_SISTEMA'
      Origin = 'PDC_SISTEMA'
      Size = 1
    end
    object fdqryREL_PED_COMPRAPDC_OBSERVACAO: TStringField
      FieldName = 'PDC_OBSERVACAO'
      Origin = 'PDC_OBSERVACAO'
      Size = 2000
    end
    object fdqryREL_PED_COMPRAPDC_TIPO_PEDIDO: TStringField
      FieldName = 'PDC_TIPO_PEDIDO'
      Origin = 'PDC_TIPO_PEDIDO'
      Size = 1
    end
  end
  object fdqryREL_PED_ITEM_COMPRA: TFDQuery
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
      '    tb_pedido_compra_item.pdci_valor_unit_recebido,'
      '    tb_pedido_compra_item.pdci_valor_total,'
      '    tb_pedido_compra_item.pdci_valor_total_recebido,'
      '    tb_pedido_compra_item.pdci_unidade,'
      '    tb_pedido_compra_item.pdci_referencia,'
      '    tb_pedido_compra_item.pdci_tipo_produto,'
      '    tb_pedido_compra_item.pdci_qtde_estoque,'
      '    tb_pedido_compra_item.pdci_caixa_master,'
      '    tb_pedido_compra_item.pdci_valor_ipi,'
      '    tb_pedido_compra_item.pdci_dt_recebimento,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_tipo_produto,'
      '    tb_grade.gra_descricao,'
      '    tb_prod_marca.pmar_descricao,'
      '    tb_produto.prd_estoque_minimo,'
      '    tb_produto.prd_preco_venda,'
      '    tb_produto.prd_lucro, '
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
      
        '   left outer join tb_pedido_compra on (tb_pedido_compra_item.pd' +
        'ci_empresa = tb_pedido_compra.pdc_empresa) and (tb_pedido_compra' +
        '_item.pdci_pedido_compra = tb_pedido_compra.pdc_id)'
      
        '   left outer join tb_catalogo on (tb_pedido_compra_item.pdci_em' +
        'presa = tb_catalogo.cat_empresa) and (tb_pedido_compra_item.pdci' +
        '_catalogo = tb_catalogo.cat_id)'
      
        '   left outer join tb_produto on (tb_pedido_compra_item.pdci_emp' +
        'resa = tb_produto.prd_empresa) and (tb_pedido_compra_item.pdci_p' +
        'roduto = tb_produto.prd_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_marca = tb_p' +
        'rod_marca.pmar_id)'
      
        '   left outer join tb_grade on (tb_pedido_compra_item.pdci_grade' +
        ' = tb_grade.gra_id)'
      'where '
      '   ('
      '      (tb_pedido_compra_item.pdci_empresa = :pdci_empresa)'
      '   )'
      '')
    Left = 847
    Top = 332
    ParamData = <
      item
        Name = 'PDCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryREL_PED_ITEM_COMPRAPDCI_EMPRESA: TIntegerField
      FieldName = 'PDCI_EMPRESA'
      Origin = 'PDCI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_PED_ITEM_COMPRAPDCI_PEDIDO_COMPRA: TIntegerField
      FieldName = 'PDCI_PEDIDO_COMPRA'
      Origin = 'PDCI_PEDIDO_COMPRA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_PED_ITEM_COMPRAPDCI_STATUS: TStringField
      FieldName = 'PDCI_STATUS'
      Origin = 'PDCI_STATUS'
      Size = 1
    end
    object fdqryREL_PED_ITEM_COMPRAPDCI_SEQUENCIA: TIntegerField
      FieldName = 'PDCI_SEQUENCIA'
      Origin = 'PDCI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_PED_ITEM_COMPRAPDCI_GRADE: TIntegerField
      FieldName = 'PDCI_GRADE'
      Origin = 'PDCI_GRADE'
    end
    object fdqryREL_PED_ITEM_COMPRAPDCI_PRODUTO: TIntegerField
      FieldName = 'PDCI_PRODUTO'
      Origin = 'PDCI_PRODUTO'
      Required = True
    end
    object fdqryREL_PED_ITEM_COMPRAPDCI_DESCRICAO: TStringField
      FieldName = 'PDCI_DESCRICAO'
      Origin = 'PDCI_DESCRICAO'
      Size = 100
    end
    object fdqryREL_PED_ITEM_COMPRAPDCI_QUANTIDADE: TFMTBCDField
      FieldName = 'PDCI_QUANTIDADE'
      Origin = 'PDCI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryREL_PED_ITEM_COMPRAPDCI_QTDE_RECEBIDA: TFMTBCDField
      FieldName = 'PDCI_QTDE_RECEBIDA'
      Origin = 'PDCI_QTDE_RECEBIDA'
      Precision = 18
      Size = 6
    end
    object fdqryREL_PED_ITEM_COMPRAPDCI_VALOR_UNITARIO: TFMTBCDField
      FieldName = 'PDCI_VALOR_UNITARIO'
      Origin = 'PDCI_VALOR_UNITARIO'
      Precision = 18
      Size = 10
    end
    object fdqryREL_PED_ITEM_COMPRAPDCI_VALOR_UNIT_RECEBIDO: TBCDField
      FieldName = 'PDCI_VALOR_UNIT_RECEBIDO'
      Origin = 'PDCI_VALOR_UNIT_RECEBIDO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_PED_ITEM_COMPRAPDCI_VALOR_TOTAL: TBCDField
      FieldName = 'PDCI_VALOR_TOTAL'
      Origin = 'PDCI_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryREL_PED_ITEM_COMPRAPDCI_VALOR_TOTAL_RECEBIDO: TBCDField
      FieldName = 'PDCI_VALOR_TOTAL_RECEBIDO'
      Origin = 'PDCI_VALOR_TOTAL_RECEBIDO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_PED_ITEM_COMPRAPDCI_UNIDADE: TStringField
      FieldName = 'PDCI_UNIDADE'
      Origin = 'PDCI_UNIDADE'
      Size = 3
    end
    object fdqryREL_PED_ITEM_COMPRAPDCI_REFERENCIA: TStringField
      FieldName = 'PDCI_REFERENCIA'
      Origin = 'PDCI_REFERENCIA'
    end
    object fdqryREL_PED_ITEM_COMPRAPDCI_TIPO_PRODUTO: TStringField
      FieldName = 'PDCI_TIPO_PRODUTO'
      Origin = 'PDCI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryREL_PED_ITEM_COMPRAPDCI_QTDE_ESTOQUE: TFMTBCDField
      FieldName = 'PDCI_QTDE_ESTOQUE'
      Origin = 'PDCI_QTDE_ESTOQUE'
      Precision = 18
      Size = 6
    end
    object fdqryREL_PED_ITEM_COMPRAPDCI_CAIXA_MASTER: TBCDField
      FieldName = 'PDCI_CAIXA_MASTER'
      Origin = 'PDCI_CAIXA_MASTER'
      Precision = 18
      Size = 2
    end
    object fdqryREL_PED_ITEM_COMPRAPDCI_VALOR_IPI: TBCDField
      FieldName = 'PDCI_VALOR_IPI'
      Origin = 'PDCI_VALOR_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryREL_PED_ITEM_COMPRAPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_PED_ITEM_COMPRAPRD_TIPO_PRODUTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_TIPO_PRODUTO'
      Origin = 'PRD_TIPO_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryREL_PED_ITEM_COMPRAGRA_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'GRA_DESCRICAO'
      Origin = 'GRA_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryREL_PED_ITEM_COMPRAPMAR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PMAR_DESCRICAO'
      Origin = 'PMAR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_PED_ITEM_COMPRAPRD_ESTOQUE_MINIMO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_ESTOQUE_MINIMO'
      Origin = 'PRD_ESTOQUE_MINIMO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_PED_ITEM_COMPRAPRD_PRECO_VENDA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryREL_PED_ITEM_COMPRAPRD_LUCRO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_LUCRO'
      Origin = 'PRD_LUCRO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_PED_ITEM_COMPRAPRD_QTDE_ARMOL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_QTDE_ARMOL'
      Origin = 'PRD_QTDE_ARMOL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_PED_ITEM_COMPRAPRD_CAIXA_MASTER: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_CAIXA_MASTER'
      Origin = 'PRD_CAIXA_MASTER'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_PED_ITEM_COMPRAPRD_COD_ATACADO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_COD_ATACADO'
      Origin = 'PRD_COD_ATACADO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_PED_ITEM_COMPRAPRD_COD_FILIAL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_COD_FILIAL'
      Origin = 'PRD_COD_FILIAL'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_PED_ITEM_COMPRAPDCI_CATALOGO: TIntegerField
      FieldName = 'PDCI_CATALOGO'
      Origin = 'PDCI_CATALOGO'
    end
    object fdqryREL_PED_ITEM_COMPRAESTOQUE_RESERVADO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'ESTOQUE_RESERVADO'
      Origin = 'ESTOQUE_RESERVADO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryREL_PED_ITEM_COMPRAESTOQUE_PRODUTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'ESTOQUE_PRODUTO'
      Origin = 'ESTOQUE_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryREL_PED_ITEM_COMPRACAT_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CAT_DESCRICAO'
      Origin = 'CAT_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_PED_ITEM_COMPRAPDCI_DT_RECEBIMENTO: TDateField
      FieldName = 'PDCI_DT_RECEBIMENTO'
      Origin = 'PDCI_DT_RECEBIMENTO'
    end
  end
end
