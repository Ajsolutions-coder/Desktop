object DMEtiquetasRecepcaoCompraItens: TDMEtiquetasRecepcaoCompraItens
  OldCreateOrder = False
  Height = 283
  Width = 596
  object fdtrnsETIQUETASRECEPCAOCOMPRAITENS: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 176
    Top = 40
  end
  object fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsETIQUETASRECEPCAOCOMPRAITENS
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
      '    tb_recepcao_compra_item.rcoi_lote,'
      '    tb_recepcao_compra_item.rcoi_pedido_compra,'
      '    tb_recepcao_compra_item.rcoi_seq_pedido,'
      '    tb_recepcao_compra_item.rcoi_unidade,'
      '    tb_recepcao_compra_item.rcoi_tipo_produto,'
      '    tb_recepcao_compra_item.rcoi_caixa_master,'
      '    tb_recepcao_compra_item.rcoi_fator_conversao,'
      '    tb_recepcao_compra_item.rcoi_qtde_conversao,'
      '    tb_recepcao_compra_item.rcoi_qtde_estoque,'
      '    tb_recepcao_compra_item.rcoi_finaliza_receb_parcial,'
      '    tb_recepcao_compra_item.rcoi_obs_receb_parcial,'
      '    tb_recepcao_compra_item.rcoi_selecionado,'
      '    tb_produto.prd_lucro,'
      '    tb_produto.prd_preco_venda,'
      '    tb_pedido_compra_item.pdci_quantidade,'
      '    tb_pedido_compra_item.pdci_valor_unitario,'
      '    tb_pedido_compra_item.pdci_qtde_recebida'
      ''
      'from tb_recepcao_compra_item'
      
        '   left outer join tb_pedido_compra_item on (tb_recepcao_compra_' +
        'item.rcoi_empresa = tb_pedido_compra_item.pdci_empresa) and (tb_' +
        'recepcao_compra_item.rcoi_pedido_compra = tb_pedido_compra_item.' +
        'pdci_pedido_compra) and (tb_recepcao_compra_item.rcoi_seq_pedido' +
        ' = tb_pedido_compra_item.pdci_sequencia)'
      
        '   left outer join tb_produto on (tb_recepcao_compra_item.rcoi_e' +
        'mpresa = tb_produto.prd_empresa) and (tb_recepcao_compra_item.rc' +
        'oi_produto = tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_recepcao_compra_item.rcoi_empresa = :rcoi_empresa)'
      'and '
      
        '      (tb_recepcao_compra_item.rcoi_recepcao_compra = :rcoi_rece' +
        'pcao_compra)   '
      '   )'
      'order by tb_recepcao_compra_item.rcoi_sequencia')
    Left = 184
    Top = 136
    ParamData = <
      item
        Name = 'RCOI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'RCOI_RECEPCAO_COMPRA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENSRCOI_EMPRESA: TIntegerField
      FieldName = 'RCOI_EMPRESA'
      Origin = 'RCOI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENSRCOI_RECEPCAO_COMPRA: TIntegerField
      FieldName = 'RCOI_RECEPCAO_COMPRA'
      Origin = 'RCOI_RECEPCAO_COMPRA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENSRCOI_SEQUENCIA: TIntegerField
      FieldName = 'RCOI_SEQUENCIA'
      Origin = 'RCOI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENSRCOI_PRODUTO: TIntegerField
      FieldName = 'RCOI_PRODUTO'
      Origin = 'RCOI_PRODUTO'
    end
    object fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENSRCOI_DESCRICAO: TStringField
      FieldName = 'RCOI_DESCRICAO'
      Origin = 'RCOI_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENSRCOI_QUANTIDADE: TFMTBCDField
      FieldName = 'RCOI_QUANTIDADE'
      Origin = 'RCOI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENSRCOI_VALOR_UNITARIO: TFMTBCDField
      FieldName = 'RCOI_VALOR_UNITARIO'
      Origin = 'RCOI_VALOR_UNITARIO'
      Precision = 18
      Size = 10
    end
    object fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENSRCOI_VALOR_TOTAL: TBCDField
      FieldName = 'RCOI_VALOR_TOTAL'
      Origin = 'RCOI_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENSRCOI_SUB_TOTAL: TBCDField
      FieldName = 'RCOI_SUB_TOTAL'
      Origin = 'RCOI_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENSRCOI_VALOR_IPI: TBCDField
      FieldName = 'RCOI_VALOR_IPI'
      Origin = 'RCOI_VALOR_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENSRCOI_VALOR_ST: TBCDField
      FieldName = 'RCOI_VALOR_ST'
      Origin = 'RCOI_VALOR_ST'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENSRCOI_LOTE: TStringField
      FieldName = 'RCOI_LOTE'
      Origin = 'RCOI_LOTE'
    end
    object fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENSRCOI_PEDIDO_COMPRA: TIntegerField
      FieldName = 'RCOI_PEDIDO_COMPRA'
      Origin = 'RCOI_PEDIDO_COMPRA'
    end
    object fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENSRCOI_SEQ_PEDIDO: TIntegerField
      FieldName = 'RCOI_SEQ_PEDIDO'
      Origin = 'RCOI_SEQ_PEDIDO'
    end
    object fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENSRCOI_UNIDADE: TStringField
      FieldName = 'RCOI_UNIDADE'
      Origin = 'RCOI_UNIDADE'
      Size = 3
    end
    object fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENSRCOI_TIPO_PRODUTO: TStringField
      FieldName = 'RCOI_TIPO_PRODUTO'
      Origin = 'RCOI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENSRCOI_CAIXA_MASTER: TBCDField
      FieldName = 'RCOI_CAIXA_MASTER'
      Origin = 'RCOI_CAIXA_MASTER'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENSRCOI_FATOR_CONVERSAO: TStringField
      FieldName = 'RCOI_FATOR_CONVERSAO'
      Origin = 'RCOI_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENSRCOI_QTDE_CONVERSAO: TFMTBCDField
      FieldName = 'RCOI_QTDE_CONVERSAO'
      Origin = 'RCOI_QTDE_CONVERSAO'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENSRCOI_QTDE_ESTOQUE: TFMTBCDField
      FieldName = 'RCOI_QTDE_ESTOQUE'
      Origin = 'RCOI_QTDE_ESTOQUE'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENSRCOI_FINALIZA_RECEB_PARCIAL: TStringField
      FieldName = 'RCOI_FINALIZA_RECEB_PARCIAL'
      Origin = 'RCOI_FINALIZA_RECEB_PARCIAL'
      Size = 1
    end
    object fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENSRCOI_OBS_RECEB_PARCIAL: TStringField
      FieldName = 'RCOI_OBS_RECEB_PARCIAL'
      Origin = 'RCOI_OBS_RECEB_PARCIAL'
      Size = 100
    end
    object fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENSRCOI_SELECIONADO: TStringField
      FieldName = 'RCOI_SELECIONADO'
      Origin = 'RCOI_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENSPRD_LUCRO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_LUCRO'
      Origin = 'PRD_LUCRO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENSPRD_PRECO_VENDA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENSPDCI_QUANTIDADE: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PDCI_QUANTIDADE'
      Origin = 'PDCI_QUANTIDADE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENSPDCI_VALOR_UNITARIO: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PDCI_VALOR_UNITARIO'
      Origin = 'PDCI_VALOR_UNITARIO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 10
    end
    object fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENSPDCI_QTDE_RECEBIDA: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PDCI_QTDE_RECEBIDA'
      Origin = 'PDCI_QTDE_RECEBIDA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 6
    end
  end
  object fdqryTB_RECEPCAO_COMPRA_ITENS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsETIQUETASRECEPCAOCOMPRAITENS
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
      '    tb_recepcao_compra_item.rcoi_qtde_estoque,'
      '    tb_recepcao_compra_item.rcoi_Lote,'
      '    tb_recepcao_compra_item.rcoi_selecionado,'
      '    tb_recepcao_compra_item.rcoi_finaliza_receb_parcial,'
      '    tb_recepcao_compra_item.rcoi_obs_receb_parcial'
      ''
      'from tb_recepcao_compra_item'
      'where '
      '   ('
      '      (tb_recepcao_compra_item.rcoi_empresa = :rcoi_empresa)'
      '   and '
      
        '      (tb_recepcao_compra_item.rcoi_recepcao_compra = :rcoi_rece' +
        'pcao_compra)'
      '   and'
      '      (tb_recepcao_compra_item.rcoi_sequencia = :rcoi_sequencia)'
      '   )'
      ' ')
    Left = 448
    Top = 136
    ParamData = <
      item
        Name = 'RCOI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'RCOI_RECEPCAO_COMPRA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'RCOI_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_RECEPCAO_COMPRA_ITENSRCOI_EMPRESA: TIntegerField
      FieldName = 'RCOI_EMPRESA'
      Origin = 'RCOI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_RECEPCAO_COMPRA_ITENSRCOI_RECEPCAO_COMPRA: TIntegerField
      FieldName = 'RCOI_RECEPCAO_COMPRA'
      Origin = 'RCOI_RECEPCAO_COMPRA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_RECEPCAO_COMPRA_ITENSRCOI_SEQUENCIA: TIntegerField
      FieldName = 'RCOI_SEQUENCIA'
      Origin = 'RCOI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_RECEPCAO_COMPRA_ITENSRCOI_PRODUTO: TIntegerField
      FieldName = 'RCOI_PRODUTO'
      Origin = 'RCOI_PRODUTO'
    end
    object fdqryTB_RECEPCAO_COMPRA_ITENSRCOI_DESCRICAO: TStringField
      FieldName = 'RCOI_DESCRICAO'
      Origin = 'RCOI_DESCRICAO'
      Size = 100
    end
    object fdqryTB_RECEPCAO_COMPRA_ITENSRCOI_QUANTIDADE: TFMTBCDField
      FieldName = 'RCOI_QUANTIDADE'
      Origin = 'RCOI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryTB_RECEPCAO_COMPRA_ITENSRCOI_VALOR_UNITARIO: TFMTBCDField
      FieldName = 'RCOI_VALOR_UNITARIO'
      Origin = 'RCOI_VALOR_UNITARIO'
      Precision = 18
      Size = 10
    end
    object fdqryTB_RECEPCAO_COMPRA_ITENSRCOI_VALOR_TOTAL: TBCDField
      FieldName = 'RCOI_VALOR_TOTAL'
      Origin = 'RCOI_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEPCAO_COMPRA_ITENSRCOI_SUB_TOTAL: TBCDField
      FieldName = 'RCOI_SUB_TOTAL'
      Origin = 'RCOI_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEPCAO_COMPRA_ITENSRCOI_VALOR_IPI: TBCDField
      FieldName = 'RCOI_VALOR_IPI'
      Origin = 'RCOI_VALOR_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEPCAO_COMPRA_ITENSRCOI_VALOR_ST: TBCDField
      FieldName = 'RCOI_VALOR_ST'
      Origin = 'RCOI_VALOR_ST'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEPCAO_COMPRA_ITENSRCOI_PEDIDO_COMPRA: TIntegerField
      FieldName = 'RCOI_PEDIDO_COMPRA'
      Origin = 'RCOI_PEDIDO_COMPRA'
    end
    object fdqryTB_RECEPCAO_COMPRA_ITENSRCOI_SEQ_PEDIDO: TIntegerField
      FieldName = 'RCOI_SEQ_PEDIDO'
      Origin = 'RCOI_SEQ_PEDIDO'
    end
    object fdqryTB_RECEPCAO_COMPRA_ITENSRCOI_UNIDADE: TStringField
      FieldName = 'RCOI_UNIDADE'
      Origin = 'RCOI_UNIDADE'
      Size = 3
    end
    object fdqryTB_RECEPCAO_COMPRA_ITENSRCOI_TIPO_PRODUTO: TStringField
      FieldName = 'RCOI_TIPO_PRODUTO'
      Origin = 'RCOI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryTB_RECEPCAO_COMPRA_ITENSRCOI_CAIXA_MASTER: TBCDField
      FieldName = 'RCOI_CAIXA_MASTER'
      Origin = 'RCOI_CAIXA_MASTER'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEPCAO_COMPRA_ITENSRCOI_FATOR_CONVERSAO: TStringField
      FieldName = 'RCOI_FATOR_CONVERSAO'
      Origin = 'RCOI_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryTB_RECEPCAO_COMPRA_ITENSRCOI_QTDE_CONVERSAO: TFMTBCDField
      FieldName = 'RCOI_QTDE_CONVERSAO'
      Origin = 'RCOI_QTDE_CONVERSAO'
      Precision = 18
      Size = 6
    end
    object fdqryTB_RECEPCAO_COMPRA_ITENSRCOI_QTDE_ESTOQUE: TFMTBCDField
      FieldName = 'RCOI_QTDE_ESTOQUE'
      Origin = 'RCOI_QTDE_ESTOQUE'
      Precision = 18
      Size = 6
    end
    object fdqryTB_RECEPCAO_COMPRA_ITENSRCOI_LOTE: TStringField
      FieldName = 'RCOI_LOTE'
      Origin = 'RCOI_LOTE'
    end
    object fdqryTB_RECEPCAO_COMPRA_ITENSRCOI_SELECIONADO: TStringField
      FieldName = 'RCOI_SELECIONADO'
      Origin = 'RCOI_SELECIONADO'
      Size = 1
    end
    object fdqryTB_RECEPCAO_COMPRA_ITENSRCOI_FINALIZA_RECEB_PARCIAL: TStringField
      FieldName = 'RCOI_FINALIZA_RECEB_PARCIAL'
      Origin = 'RCOI_FINALIZA_RECEB_PARCIAL'
      Size = 1
    end
    object fdqryTB_RECEPCAO_COMPRA_ITENSRCOI_OBS_RECEB_PARCIAL: TStringField
      FieldName = 'RCOI_OBS_RECEB_PARCIAL'
      Origin = 'RCOI_OBS_RECEB_PARCIAL'
      Size = 100
    end
  end
  object dsLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENS: TDataSource
    DataSet = fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENS
    Left = 184
    Top = 200
  end
  object dsTB_RECEPCAO_COMPRA_ITENS: TDataSource
    DataSet = fdqryTB_RECEPCAO_COMPRA_ITENS
    Left = 448
    Top = 199
  end
  object ACBrETQ: TACBrETQ
    Unidade = etqMilimetros
    Porta = 'LPT1'
    Ativo = False
    Device.HandShake = hsRTS_CTS
    Device.HardFlow = True
    Left = 392
    Top = 42
  end
end
