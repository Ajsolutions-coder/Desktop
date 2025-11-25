object DMRecepcaoPedidoCompra: TDMRecepcaoPedidoCompra
  OldCreateOrder = False
  Height = 469
  Width = 817
  object fdtrnsRecepcaoPedidoCompra: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 96
    Top = 32
  end
  object fdqryLISTA_PEDIDO_COMPRA_RECEPCAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecepcaoPedidoCompra
    SQL.Strings = (
      'select '
      '    tb_pedido_compra_recepcao.pcr_empresa,'
      '    tb_pedido_compra_recepcao.pcr_id,'
      '    tb_pedido_compra_recepcao.pcr_pedido_compra,'
      '    tb_pedido_compra_recepcao.pcr_dt_recebimento,'
      '    tb_pedido_compra_recepcao.pcr_dt_lancamento,'
      '    tb_pedido_compra_recepcao.pcr_usuario,'
      '    tb_pedido_compra_recepcao.pcr_valor_total,'
      '    tb_pedido_compra_recepcao.pcr_status,'
      '    tb_pedido_compra.pdc_dt_emissao,'
      '    tb_pedido_compra.pdc_destino,'
      '    tb_pedido_compra.pdc_fornecedor,'
      '    tb_pedido_compra.pdc_valor_total,'
      '    tb_fornecedor.for_rsocial_nome'
      'from tb_pedido_compra_recepcao'
      
        '   left outer join tb_pedido_compra on (tb_pedido_compra_recepca' +
        'o.pcr_empresa = tb_pedido_compra.pdc_empresa) and (tb_pedido_com' +
        'pra_recepcao.pcr_pedido_compra = tb_pedido_compra.pdc_id)'
      
        '   left outer join tb_fornecedor on (tb_pedido_compra.pdc_empres' +
        'a = tb_fornecedor.for_empresa) and (tb_pedido_compra.pdc_fornece' +
        'dor = tb_fornecedor.for_id)'
      'where '
      '   ('
      '      (tb_pedido_compra_recepcao.pcr_empresa = :pcr_empresa)'
      '   and '
      
        '      (tb_pedido_compra_recepcao.pcr_dt_recebimento = :pcr_dt_re' +
        'cebimento)'
      '   )'
      'order by tb_pedido_compra_recepcao.pcr_id desc')
    Left = 112
    Top = 112
    ParamData = <
      item
        Name = 'PCR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PCR_DT_RECEBIMENTO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_PEDIDO_COMPRA_RECEPCAOPCR_EMPRESA: TIntegerField
      FieldName = 'PCR_EMPRESA'
      Origin = 'PCR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_COMPRA_RECEPCAOPCR_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PCR_ID'
      Origin = 'PCR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_COMPRA_RECEPCAOPCR_PEDIDO_COMPRA: TIntegerField
      DisplayLabel = 'Pedido Compra'
      FieldName = 'PCR_PEDIDO_COMPRA'
      Origin = 'PCR_PEDIDO_COMPRA'
    end
    object fdqryLISTA_PEDIDO_COMPRA_RECEPCAOPCR_DT_RECEBIMENTO: TDateField
      DisplayLabel = 'Dt. Recebimento'
      FieldName = 'PCR_DT_RECEBIMENTO'
      Origin = 'PCR_DT_RECEBIMENTO'
    end
    object fdqryLISTA_PEDIDO_COMPRA_RECEPCAOPCR_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data Hoa Lan'#231'amento'
      FieldName = 'PCR_DT_LANCAMENTO'
      Origin = 'PCR_DT_LANCAMENTO'
    end
    object fdqryLISTA_PEDIDO_COMPRA_RECEPCAOPCR_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'PCR_USUARIO'
      Origin = 'PCR_USUARIO'
    end
    object fdqryLISTA_PEDIDO_COMPRA_RECEPCAOPCR_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Recebido'
      FieldName = 'PCR_VALOR_TOTAL'
      Origin = 'PCR_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_COMPRA_RECEPCAOPCR_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PCR_STATUS'
      Origin = 'PCR_STATUS'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_COMPRA_RECEPCAOPDC_DT_EMISSAO: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dt. Pedido'
      FieldName = 'PDC_DT_EMISSAO'
      Origin = 'PDC_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PEDIDO_COMPRA_RECEPCAOPDC_DESTINO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Destino'
      FieldName = 'PDC_DESTINO'
      Origin = 'PDC_DESTINO'
      ProviderFlags = []
      ReadOnly = True
      Size = 3
    end
    object fdqryLISTA_PEDIDO_COMPRA_RECEPCAOPDC_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Pedido'
      FieldName = 'PDC_VALOR_TOTAL'
      Origin = 'PDC_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_COMPRA_RECEPCAOPDC_FORNECEDOR: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Fornecedor'
      FieldName = 'PDC_FORNECEDOR'
      Origin = 'PDC_FORNECEDOR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PEDIDO_COMPRA_RECEPCAOFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome do Fornecedor'
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object fdqryTB_PEDIDO_COMPRA_RECEPCAO: TFDQuery
    OnCalcFields = fdqryTB_PEDIDO_COMPRA_RECEPCAOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecepcaoPedidoCompra
    SQL.Strings = (
      'select '
      '    tb_pedido_compra_recepcao.pcr_empresa,'
      '    tb_pedido_compra_recepcao.pcr_id,'
      '    tb_pedido_compra_recepcao.pcr_pedido_compra,'
      '    tb_pedido_compra_recepcao.pcr_dt_recebimento,'
      '    tb_pedido_compra_recepcao.pcr_dt_lancamento,'
      '    tb_pedido_compra_recepcao.pcr_usuario,'
      '    tb_pedido_compra_recepcao.pcr_valor_total,'
      '    tb_pedido_compra_recepcao.pcr_status'
      'from tb_pedido_compra_recepcao'
      'where '
      '   ('
      '      (tb_pedido_compra_recepcao.pcr_empresa = :pcr_empresa)'
      '   and '
      '      (tb_pedido_compra_recepcao.pcr_id = :pcr_id)'
      '   )')
    Left = 336
    Top = 112
    ParamData = <
      item
        Name = 'PCR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PCR_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_PEDIDO_COMPRA_RECEPCAOPCR_EMPRESA: TIntegerField
      FieldName = 'PCR_EMPRESA'
      Origin = 'PCR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PEDIDO_COMPRA_RECEPCAOPCR_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PCR_ID'
      Origin = 'PCR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PEDIDO_COMPRA_RECEPCAOPCR_PEDIDO_COMPRA: TIntegerField
      DisplayLabel = 'Pedido Compra'
      FieldName = 'PCR_PEDIDO_COMPRA'
      Origin = 'PCR_PEDIDO_COMPRA'
    end
    object fdqryTB_PEDIDO_COMPRA_RECEPCAOPCR_DT_RECEBIMENTO: TDateField
      DisplayLabel = 'Dt. Recebimento'
      FieldName = 'PCR_DT_RECEBIMENTO'
      Origin = 'PCR_DT_RECEBIMENTO'
    end
    object fdqryTB_PEDIDO_COMPRA_RECEPCAOPCR_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data Hora Lan'#231'amento'
      FieldName = 'PCR_DT_LANCAMENTO'
      Origin = 'PCR_DT_LANCAMENTO'
    end
    object fdqryTB_PEDIDO_COMPRA_RECEPCAOPCR_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'PCR_USUARIO'
      Origin = 'PCR_USUARIO'
    end
    object fdqryTB_PEDIDO_COMPRA_RECEPCAOPCR_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Recebido'
      FieldName = 'PCR_VALOR_TOTAL'
      Origin = 'PCR_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_COMPRA_RECEPCAOPCR_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PCR_STATUS'
      Origin = 'PCR_STATUS'
      Size = 1
    end
    object fdqryTB_PEDIDO_COMPRA_RECEPCAOFC_VALOR_TOTAL: TCurrencyField
      DisplayLabel = 'Valor Total'
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
  end
  object dsLISTA_PEDIDO_COMPRA_RECEPCAO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PEDIDO_COMPRA_RECEPCAO
    Left = 112
    Top = 168
  end
  object dsTB_PEDIDO_COMPRA_RECEPCAO: TDataSource
    DataSet = fdqryTB_PEDIDO_COMPRA_RECEPCAO
    Left = 336
    Top = 168
  end
  object fdqryIMPORTAR_PEDIDO_COMPRA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecepcaoPedidoCompra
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
    Left = 336
    Top = 264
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
    object fdqryIMPORTAR_PEDIDO_COMPRAPDC_EMPRESA: TIntegerField
      FieldName = 'PDC_EMPRESA'
      Origin = 'PDC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPORTAR_PEDIDO_COMPRAPDC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PDC_ID'
      Origin = 'PDC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPORTAR_PEDIDO_COMPRAPDC_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'PDC_DT_EMISSAO'
      Origin = 'PDC_DT_EMISSAO'
    end
    object fdqryIMPORTAR_PEDIDO_COMPRAPDC_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e Hora Lan'#231'amento'
      FieldName = 'PDC_DT_LANCAMENTO'
      Origin = 'PDC_DT_LANCAMENTO'
    end
    object fdqryIMPORTAR_PEDIDO_COMPRAPDC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PDC_STATUS'
      Origin = 'PDC_STATUS'
      Size = 1
    end
    object fdqryIMPORTAR_PEDIDO_COMPRAPDC_DESTINO: TStringField
      DisplayLabel = 'Destino'
      FieldName = 'PDC_DESTINO'
      Origin = 'PDC_DESTINO'
      Size = 3
    end
    object fdqryIMPORTAR_PEDIDO_COMPRAPDC_FORNECEDOR: TIntegerField
      DisplayLabel = 'Fornecedor'
      FieldName = 'PDC_FORNECEDOR'
      Origin = 'PDC_FORNECEDOR'
    end
    object fdqryIMPORTAR_PEDIDO_COMPRAPDC_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'PDC_USUARIO'
      Origin = 'PDC_USUARIO'
    end
    object fdqryIMPORTAR_PEDIDO_COMPRAPDC_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'PDC_VALOR_TOTAL'
      Origin = 'PDC_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_PEDIDO_COMPRAPDC_DT_ENVIO: TDateField
      DisplayLabel = 'Dt. Envio'
      FieldName = 'PDC_DT_ENVIO'
      Origin = 'PDC_DT_ENVIO'
    end
    object fdqryIMPORTAR_PEDIDO_COMPRAPDC_DT_RECEBIMENTO: TDateField
      DisplayLabel = 'Dt. Recebimento'
      FieldName = 'PDC_DT_RECEBIMENTO'
      Origin = 'PDC_DT_RECEBIMENTO'
    end
    object fdqryIMPORTAR_PEDIDO_COMPRAFC_TOTAL_PEDIDO: TCurrencyField
      DisplayLabel = 'Total Pedido'
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_PEDIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryIMPORTAR_PEDIDO_COMPRAFC_VALOR_VENDA: TCurrencyField
      DisplayLabel = 'Valor de Venda'
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_VENDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryIMPORTAR_PEDIDO_COMPRAPDC_ENVIADO_EMAIL: TStringField
      DisplayLabel = 'E-mail Enviado'
      FieldName = 'PDC_ENVIADO_EMAIL'
      Origin = 'PDC_ENVIADO_EMAIL'
      Size = 1
    end
  end
  object dsIMPORTAR_PEDIDO_COMPRA: TDataSource
    AutoEdit = False
    DataSet = fdqryIMPORTAR_PEDIDO_COMPRA
    Left = 336
    Top = 312
  end
  object fdqryLISTA_PEDIDO_COMPRA_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecepcaoPedidoCompra
    SQL.Strings = (
      'select '
      '    tb_pedido_compra_item.pdci_empresa,'
      '    tb_pedido_compra_item.pdci_status,'
      '    tb_pedido_compra_item.pdci_pedido_compra,'
      '    tb_pedido_compra_item.pdci_sequencia,'
      '    tb_pedido_compra_item.pdci_produto,'
      '    tb_pedido_compra_item.pdci_grade,'
      '    tb_pedido_compra_item.pdci_descricao,'
      '    tb_pedido_compra_item.pdci_quantidade,'
      '    tb_pedido_compra_item.pdci_qtde_recebida,'
      '    tb_pedido_compra_item.pdci_qtde_estoque,'
      '    tb_pedido_compra_item.pdci_valor_unitario,'
      '    tb_pedido_compra_item.pdci_valor_total,'
      '    tb_pedido_compra_item.pdci_unidade,'
      '    tb_produto.prd_descricao,'
      '    tb_prod_marca.pmar_descricao,'
      '    tb_produto.prd_estoque_minimo,'
      '    tb_produto.prd_preco_venda, '
      '    tb_produto.prd_qtde_armol,'
      '    tb_produto.prd_caixa_master,'
      '    tb_pedido_compra_item.pdci_referencia,'
      '    tb_grade.gra_descricao,'
      
        '    (select first 1 tb_prod_codigo_barras.prdc_cod_barras from t' +
        'b_prod_codigo_barras'
      
        '        where (tb_prod_codigo_barras.prdc_empresa = tb_pedido_co' +
        'mpra_item.pdci_empresa)'
      
        '           and (tb_prod_codigo_barras.prdc_produto = tb_pedido_c' +
        'ompra_item.pdci_produto)'
      
        '           and (tb_prod_codigo_barras.prdc_principal =  '#39'S'#39')) as' +
        ' prd_cod_barras,'
      
        '    (select coalesce (produto_estoque, 0) from sp_produto_estoqu' +
        'e (tb_pedido_compra_item.pdci_empresa, tb_pedido_compra_item.pdc' +
        'i_produto, current_date) ) as estoque_produto'
      'from tb_pedido_compra_item'
      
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
      'order by tb_pedido_compra_item.pdci_sequencia desc')
    Left = 96
    Top = 272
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
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o do Item'
      FieldName = 'PDCI_DESCRICAO'
      Origin = 'PDCI_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Qtde Pedida'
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
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_CAIXA_MASTER: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cx Master'
      FieldName = 'PRD_CAIXA_MASTER'
      Origin = 'PRD_CAIXA_MASTER'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0'
      EditFormat = ',0'
      Precision = 18
      Size = 2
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
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_COD_BARRAS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo Barras'
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
      ProviderFlags = []
      ReadOnly = True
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
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_REFERENCIA: TStringField
      DisplayLabel = 'Refer'#234'ncia'
      FieldName = 'PDCI_REFERENCIA'
      Origin = 'PDCI_REFERENCIA'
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
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE: TFMTBCDField
      DisplayLabel = 'Qtde Estoque'
      FieldName = 'PDCI_QTDE_ESTOQUE'
      Origin = 'PDCI_QTDE_ESTOQUE'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_GRADE: TIntegerField
      DisplayLabel = 'Grade'
      FieldName = 'PDCI_GRADE'
      Origin = 'PDCI_GRADE'
    end
  end
  object dsLISTA_PEDIDO_COMPRA_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PEDIDO_COMPRA_ITEM
    Left = 96
    Top = 320
  end
  object fdqryPESQUISA_PEDIDO_COMPRA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecepcaoPedidoCompra
    SQL.Strings = (
      'select '
      '    tb_pedido_compra.pdc_empresa,'
      '    tb_pedido_compra.pdc_id,'
      '    tb_pedido_compra.pdc_dt_emissao,'
      '    case tb_pedido_compra.pdc_destino when '#39'MAT'#39' then '#39'MATRIZ'#39
      
        '                                      when '#39'FIL'#39' then '#39'FILIAL 02' +
        #39
      
        '                                      when '#39'FOR'#39' then '#39'FORNECEDO' +
        'R'#39
      '                                      end as pdc_destino,'
      '    tb_pedido_compra.pdc_fornecedor,'
      '    tb_pedido_compra.pdc_valor_total,'
      '    tb_pedido_compra.pdc_dt_envio,'
      '    tb_fornecedor.for_rsocial_nome'
      'from tb_pedido_compra'
      
        '   left outer join tb_fornecedor on (tb_pedido_compra.pdc_empres' +
        'a = tb_fornecedor.for_empresa) and (tb_pedido_compra.pdc_fornece' +
        'dor = tb_fornecedor.for_id)'
      'where '
      '   ('
      '      (tb_pedido_compra.pdc_empresa = :pdc_empresa)'
      '   and'
      '     (tb_pedido_compra.pdc_status = '#39'E'#39')'
      '   )')
    Left = 576
    Top = 104
    ParamData = <
      item
        Name = 'PDC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      DisplayWidth = 12
      FieldName = 'PDC_DT_EMISSAO'
      Origin = 'PDC_DT_EMISSAO'
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      DisplayWidth = 12
      FieldName = 'PDC_ID'
      Origin = 'PDC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_DT_ENVIO: TDateField
      DisplayLabel = 'Dt. Envio'
      DisplayWidth = 12
      FieldName = 'PDC_DT_ENVIO'
      Origin = 'PDC_DT_ENVIO'
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      DisplayWidth = 15
      FieldName = 'PDC_VALOR_TOTAL'
      Origin = 'PDC_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_DESTINO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Destino'
      DisplayWidth = 12
      FieldName = 'PDC_DESTINO'
      Origin = 'PDC_DESTINO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 10
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_FORNECEDOR: TIntegerField
      DisplayLabel = 'Fornecedor'
      FieldName = 'PDC_FORNECEDOR'
      Origin = 'PDC_FORNECEDOR'
    end
    object fdqryPESQUISA_PEDIDO_COMPRAFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome  do Fornecedor'
      DisplayWidth = 50
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_EMPRESA: TIntegerField
      FieldName = 'PDC_EMPRESA'
      Origin = 'PDC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
  end
  object fdqryPESQUISA_PEDIDO_COMPRA_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecepcaoPedidoCompra
    SQL.Strings = (
      'select'
      '    tb_pedido_compra_item.pdci_produto,'
      '    tb_pedido_compra_item.pdci_descricao,'
      '    tb_pedido_compra_item.pdci_valor_unitario,'
      '    tb_pedido_compra_item.pdci_unidade,'
      '    tb_produto.prd_qtde_armol,'
      '    tb_produto.prd_caixa_master,'
      
        '    (select first 1 tb_prod_codigo_barras.prdc_cod_barras from t' +
        'b_prod_codigo_barras'
      
        '        where (tb_prod_codigo_barras.prdc_empresa = :pdci_empres' +
        'a)'
      
        '           and (tb_prod_codigo_barras.prdc_produto = tb_pedido_c' +
        'ompra_item.pdci_produto)'
      
        '           and (tb_prod_codigo_barras.prdc_principal =  '#39'S'#39')) as' +
        ' prd_cod_barras'
      'from tb_pedido_compra_item'
      
        '   left outer join tb_produto on (tb_pedido_compra_item.pdci_emp' +
        'resa = tb_produto.prd_empresa) and (tb_pedido_compra_item.pdci_p' +
        'roduto = tb_produto.prd_id)'
      ''
      'where '
      '   ('
      '      (tb_pedido_compra_item.pdci_empresa = :pdci_empresa)'
      '   and '
      
        '      (tb_pedido_compra_item.pdci_pedido_compra = :pdci_pedido_c' +
        'ompra)'
      '   and '
      '      (tb_pedido_compra_item.pdci_status <> '#39'R'#39')'
      '   )'
      'group by'
      '         tb_pedido_compra_item.pdci_produto,'
      '         tb_pedido_compra_item.pdci_descricao,'
      '         tb_pedido_compra_item.pdci_valor_unitario,'
      '         tb_pedido_compra_item.pdci_unidade,'
      '         tb_produto.prd_qtde_armol,'
      '         tb_produto.prd_caixa_master'
      'order by tb_pedido_compra_item.pdci_descricao')
    Left = 576
    Top = 168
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
    object fdqryPESQUISA_PEDIDO_COMPRA_ITEMPRD_COD_BARRAS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo Barras'
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryPESQUISA_PEDIDO_COMPRA_ITEMPDCI_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o do Item'
      DisplayWidth = 77
      FieldName = 'PDCI_DESCRICAO'
      Origin = 'PDCI_DESCRICAO'
      Size = 100
    end
    object fdqryPESQUISA_PEDIDO_COMPRA_ITEMPDCI_UNIDADE: TStringField
      DisplayLabel = 'UN'
      DisplayWidth = 5
      FieldName = 'PDCI_UNIDADE'
      Origin = 'PDCI_UNIDADE'
      Size = 3
    end
    object fdqryPESQUISA_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO: TFMTBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      DisplayWidth = 12
      FieldName = 'PDCI_VALOR_UNITARIO'
      Origin = 'PDCI_VALOR_UNITARIO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 10
    end
    object fdqryPESQUISA_PEDIDO_COMPRA_ITEMPRD_QTDE_ARMOL: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Emb. Armol'
      DisplayWidth = 12
      FieldName = 'PRD_QTDE_ARMOL'
      Origin = 'PRD_QTDE_ARMOL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_PEDIDO_COMPRA_ITEMPRD_CAIXA_MASTER: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Caixa Master'
      DisplayWidth = 12
      FieldName = 'PRD_CAIXA_MASTER'
      Origin = 'PRD_CAIXA_MASTER'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_PEDIDO_COMPRA_ITEMPDCI_PRODUTO: TIntegerField
      FieldName = 'PDCI_PRODUTO'
      Origin = 'PDCI_PRODUTO'
      Required = True
      Visible = False
    end
  end
  object fdqryPESQUISA_GRADE_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecepcaoPedidoCompra
    SQL.Strings = (
      'select '
      '    tb_pedido_compra_item.pdci_grade,'
      '    tb_grade.gra_descricao,'
      '    tb_pedido_compra_item.pdci_referencia,'
      '    tb_pedido_compra_item.pdci_sequencia,'
      '    tb_pedido_compra_item.pdci_empresa'
      'from tb_pedido_compra_item'
      
        '   left outer join tb_produto on (tb_pedido_compra_item.pdci_emp' +
        'resa = tb_produto.prd_empresa) and (tb_pedido_compra_item.pdci_p' +
        'roduto = tb_produto.prd_id)'
      
        '   left outer join tb_grade on (tb_pedido_compra_item.pdci_empre' +
        'sa = tb_grade.gra_empresa) and (tb_pedido_compra_item.pdci_grade' +
        ' = tb_grade.gra_id)'
      'where '
      '   ('
      '      (tb_pedido_compra_item.pdci_empresa = :pdci_empresa)'
      '   and '
      
        '      (tb_pedido_compra_item.pdci_pedido_compra = :pdci_pedido_c' +
        'ompra)'
      '   and '
      '      (tb_pedido_compra_item.pdci_produto = :pdci_produto)'
      '   )'
      'order by tb_pedido_compra_item.pdci_descricao'
      '')
    Left = 576
    Top = 264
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
        Name = 'PDCI_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPESQUISA_GRADE_ITEMPDCI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq. Item'
      FieldName = 'PDCI_SEQUENCIA'
      Origin = 'PDCI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_GRADE_ITEMPDCI_GRADE: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PDCI_GRADE'
      Origin = 'PDCI_GRADE'
    end
    object fdqryPESQUISA_GRADE_ITEMGRA_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Grade'
      FieldName = 'GRA_DESCRICAO'
      Origin = 'GRA_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryPESQUISA_GRADE_ITEMPDCI_REFERENCIA: TStringField
      DisplayLabel = 'Refer'#234'ncia'
      FieldName = 'PDCI_REFERENCIA'
      Origin = 'PDCI_REFERENCIA'
    end
    object fdqryPESQUISA_GRADE_ITEMPDCI_EMPRESA: TIntegerField
      FieldName = 'PDCI_EMPRESA'
      Origin = 'PDCI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
  end
  object dsPESQUISA_GRADE_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_GRADE_ITEM
    Left = 576
    Top = 312
  end
end
