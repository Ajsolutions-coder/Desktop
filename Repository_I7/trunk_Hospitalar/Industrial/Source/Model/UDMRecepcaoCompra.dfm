object DMRecepcaoCompra: TDMRecepcaoCompra
  OldCreateOrder = False
  Height = 564
  Width = 1171
  object fdtrnsRecepcaoCompra: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 24
  end
  object fdqryTB_RECEPCAO_COMPRA: TFDQuery
    OnCalcFields = fdqryTB_RECEPCAO_COMPRACalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecepcaoCompra
    SQL.Strings = (
      'select *'
      'from tb_recepcao_compra'
      'where '
      '   ('
      '      (tb_recepcao_compra.rcom_empresa = :rcom_empresa)'
      '   and '
      '      (tb_recepcao_compra.rcom_id = :rcom_id)'
      '   )')
    Left = 321
    Top = 105
    ParamData = <
      item
        Name = 'RCOM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'RCOM_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_RECEPCAO_COMPRARCOM_EMPRESA: TIntegerField
      FieldName = 'RCOM_EMPRESA'
      Origin = 'RCOM_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_RECEPCAO_COMPRARCOM_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'RCOM_ID'
      Origin = 'RCOM_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_RECEPCAO_COMPRARCOM_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'RCOM_DT_EMISSAO'
      Origin = 'RCOM_DT_EMISSAO'
    end
    object fdqryTB_RECEPCAO_COMPRARCOM_FORNECEDOR: TIntegerField
      DisplayLabel = 'Fornecedor'
      FieldName = 'RCOM_FORNECEDOR'
      Origin = 'RCOM_FORNECEDOR'
    end
    object fdqryTB_RECEPCAO_COMPRARCOM_PEDIDO_COMPRA: TIntegerField
      DisplayLabel = 'Pedido Compra'
      FieldName = 'RCOM_PEDIDO_COMPRA'
      Origin = 'RCOM_PEDIDO_COMPRA'
    end
    object fdqryTB_RECEPCAO_COMPRARCOM_NOTA_FISCAL: TIntegerField
      DisplayLabel = 'Nota Fiscal'
      FieldName = 'RCOM_NOTA_FISCAL'
      Origin = 'RCOM_NOTA_FISCAL'
    end
    object fdqryTB_RECEPCAO_COMPRARCOM_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora Lan'#231'amento'
      FieldName = 'RCOM_DT_LANCAMENTO'
      Origin = 'RCOM_DT_LANCAMENTO'
    end
    object fdqryTB_RECEPCAO_COMPRARCOM_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'RCOM_USUARIO'
      Origin = 'RCOM_USUARIO'
    end
    object fdqryTB_RECEPCAO_COMPRARCOM_DT_RECEBIMENTO: TDateField
      DisplayLabel = 'Dt. Recebimento'
      FieldName = 'RCOM_DT_RECEBIMENTO'
      Origin = 'RCOM_DT_RECEBIMENTO'
    end
    object fdqryTB_RECEPCAO_COMPRARCOM_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'RCOM_STATUS'
      Origin = 'RCOM_STATUS'
      Size = 1
    end
    object fdqryTB_RECEPCAO_COMPRARCOM_VALOR: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'RCOM_VALOR'
      Origin = 'RCOM_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEPCAO_COMPRARCOM_VALOR_IPI: TBCDField
      FieldName = 'RCOM_VALOR_IPI'
      Origin = 'RCOM_VALOR_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEPCAO_COMPRARCOM_VALOR_ST: TBCDField
      FieldName = 'RCOM_VALOR_ST'
      Origin = 'RCOM_VALOR_ST'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEPCAO_COMPRARCOM_SUB_TOTAL: TBCDField
      FieldName = 'RCOM_SUB_TOTAL'
      Origin = 'RCOM_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEPCAO_COMPRAFC_VALOR_IPI: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_IPI'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_RECEPCAO_COMPRAFC_VALOR_ST: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_RECEPCAO_COMPRAFC_VALOR_TOTAL: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_RECEPCAO_COMPRAFC_TOTAL_PAGAR: TCurrencyField
      DisplayLabel = 'Total '#224' Pagar'
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_PAGAR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_RECEPCAO_COMPRAFC_TOTAL_FINANCEIRO: TCurrencyField
      DisplayLabel = 'Total Financeiro'
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_FINANCEIRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_RECEPCAO_COMPRAFC_SUB_TOTAL: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_RECEPCAO_COMPRAFC_CUSTO_ADICIONAL: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_CUSTO_ADICIONAL'
    end
    object fdqryTB_RECEPCAO_COMPRARCOM_CUSTO_ADICIONAL: TBCDField
      DisplayLabel = 'Valor Custo Adicional'
      FieldName = 'RCOM_CUSTO_ADICIONAL'
      Origin = 'RCOM_CUSTO_ADICIONAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEPCAO_COMPRARCOM_TOTAL_CUSTO: TBCDField
      DisplayLabel = 'Total Custo'
      FieldName = 'RCOM_TOTAL_CUSTO'
      Origin = 'RCOM_TOTAL_CUSTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEPCAO_COMPRARCOM_TOTAL_CUSTO_RECEBIDO: TBCDField
      DisplayLabel = 'Total Custo Recebido'
      FieldName = 'RCOM_TOTAL_CUSTO_RECEBIDO'
      Origin = 'RCOM_TOTAL_CUSTO_RECEBIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEPCAO_COMPRAFC_TOTAL_CUSTO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_CUSTO'
    end
    object fdqryTB_RECEPCAO_COMPRAFC_TOTAL_CUSTO_RECEBIDO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_CUSTO_RECEBIDO'
    end
  end
  object fdqryTB_RECEPCAO_COMPRA_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecepcaoCompra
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
    Left = 320
    Top = 224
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
    object fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_EMPRESA: TIntegerField
      FieldName = 'RCOI_EMPRESA'
      Origin = 'RCOI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_RECEPCAO_COMPRA: TIntegerField
      DisplayLabel = 'Recep'#231#227'o Compra'
      FieldName = 'RCOI_RECEPCAO_COMPRA'
      Origin = 'RCOI_RECEPCAO_COMPRA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Sequ'#234'ncia'
      FieldName = 'RCOI_SEQUENCIA'
      Origin = 'RCOI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'RCOI_PRODUTO'
      Origin = 'RCOI_PRODUTO'
    end
    object fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'RCOI_DESCRICAO'
      Origin = 'RCOI_DESCRICAO'
      Size = 100
    end
    object fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'RCOI_QUANTIDADE'
      Origin = 'RCOI_QUANTIDADE'
      DisplayFormat = ',0.0000##'
      EditFormat = ',0.0000##'
      Precision = 18
      Size = 6
    end
    object fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_VALOR_UNITARIO: TFMTBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'RCOI_VALOR_UNITARIO'
      Origin = 'RCOI_VALOR_UNITARIO'
      DisplayFormat = ',0.0000######'
      EditFormat = ',0.0000######'
      Precision = 18
      Size = 10
    end
    object fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'RCOI_VALOR_TOTAL'
      Origin = 'RCOI_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_PEDIDO_COMPRA: TIntegerField
      DisplayLabel = 'Pedido Compra'
      FieldName = 'RCOI_PEDIDO_COMPRA'
      Origin = 'RCOI_PEDIDO_COMPRA'
    end
    object fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_SEQ_PEDIDO: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'RCOI_SEQ_PEDIDO'
      Origin = 'RCOI_SEQ_PEDIDO'
    end
    object fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'RCOI_TIPO_PRODUTO'
      Origin = 'RCOI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_CAIXA_MASTER: TBCDField
      DisplayLabel = 'Caixa Master'
      FieldName = 'RCOI_CAIXA_MASTER'
      Origin = 'RCOI_CAIXA_MASTER'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_FATOR_CONVERSAO: TStringField
      DisplayLabel = 'Fator Convers'#227'o'
      FieldName = 'RCOI_FATOR_CONVERSAO'
      Origin = 'RCOI_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_QTDE_CONVERSAO: TFMTBCDField
      DisplayLabel = 'Qtde Convers'#227'o'
      FieldName = 'RCOI_QTDE_CONVERSAO'
      Origin = 'RCOI_QTDE_CONVERSAO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 6
    end
    object fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_UNIDADE: TStringField
      DisplayLabel = 'UN'
      FieldName = 'RCOI_UNIDADE'
      Origin = 'RCOI_UNIDADE'
      Size = 3
    end
    object fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_QTDE_ESTOQUE: TFMTBCDField
      DisplayLabel = 'Qtde Estoque'
      FieldName = 'RCOI_QTDE_ESTOQUE'
      Origin = 'RCOI_QTDE_ESTOQUE'
      DisplayFormat = ',0.0000##'
      EditFormat = ',0.0000##'
      Precision = 18
      Size = 6
    end
    object fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_VALOR_IPI: TBCDField
      DisplayLabel = 'Valor IPI'
      FieldName = 'RCOI_VALOR_IPI'
      Origin = 'RCOI_VALOR_IPI'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_VALOR_ST: TBCDField
      DisplayLabel = 'Valor ST'
      FieldName = 'RCOI_VALOR_ST'
      Origin = 'RCOI_VALOR_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'RCOI_SUB_TOTAL'
      Origin = 'RCOI_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_FINALIZA_RECEB_PARCIAL: TStringField
      FieldName = 'RCOI_FINALIZA_RECEB_PARCIAL'
      Origin = 'RCOI_FINALIZA_RECEB_PARCIAL'
      Size = 1
    end
    object fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_OBS_RECEB_PARCIAL: TStringField
      FieldName = 'RCOI_OBS_RECEB_PARCIAL'
      Origin = 'RCOI_OBS_RECEB_PARCIAL'
      Size = 100
    end
    object fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_LOTE: TStringField
      FieldName = 'RCOI_LOTE'
      Origin = 'RCOI_LOTE'
    end
    object fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_SELECIONADO: TStringField
      FieldName = 'RCOI_SELECIONADO'
      Origin = 'RCOI_SELECIONADO'
      Size = 1
    end
  end
  object dsLISTA_RECEPCAO_COMPRA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_RECEPCAO_COMPRA
    Left = 96
    Top = 152
  end
  object dsTB_RECEPCAO_COMPRA: TDataSource
    DataSet = fdqryTB_RECEPCAO_COMPRA
    Left = 320
    Top = 152
  end
  object dsLISTA_RECEPCAO_COMPRA_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_RECEPCAO_COMPRA_ITEM
    Left = 96
    Top = 272
  end
  object dsTB_RECEPCAO_COMPRA_ITEM: TDataSource
    DataSet = fdqryTB_RECEPCAO_COMPRA_ITEM
    Left = 320
    Top = 272
  end
  object fdqryLISTA_RECEPCAO_COMPRA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecepcaoCompra
    SQL.Strings = (
      'select '
      '    tb_recepcao_compra.rcom_empresa,'
      '    tb_recepcao_compra.rcom_id,'
      '    tb_recepcao_compra.rcom_dt_emissao,'
      '    tb_recepcao_compra.rcom_status,'
      '    tb_recepcao_compra.rcom_fornecedor,'
      '    tb_recepcao_compra.rcom_pedido_compra,'
      '    tb_recepcao_compra.rcom_nota_fiscal,'
      '    tb_recepcao_compra.rcom_dt_lancamento,'
      '    tb_recepcao_compra.rcom_usuario,'
      '    tb_recepcao_compra.rcom_dt_recebimento,'
      '    tb_recepcao_compra.rcom_valor,   '
      '    tb_fornecedor.for_rsocial_nome'
      'from tb_recepcao_compra'
      
        '   left outer join tb_fornecedor on (tb_recepcao_compra.rcom_for' +
        'necedor = tb_fornecedor.for_id)'
      'where '
      '   ('
      '      (tb_recepcao_compra.rcom_empresa = :rcom_empresa)'
      '    and'
      '      (tb_recepcao_compra.rcom_dt_emissao = :rcom_dt_emissao)'
      '   )'
      'order by tb_recepcao_compra.rcom_id desc')
    Left = 96
    Top = 106
    ParamData = <
      item
        Name = 'RCOM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'RCOM_DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_RECEPCAO_COMPRARCOM_EMPRESA: TIntegerField
      FieldName = 'RCOM_EMPRESA'
      Origin = 'RCOM_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_RECEPCAO_COMPRARCOM_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'RCOM_ID'
      Origin = 'RCOM_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_RECEPCAO_COMPRARCOM_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'RCOM_DT_EMISSAO'
      Origin = 'RCOM_DT_EMISSAO'
    end
    object fdqryLISTA_RECEPCAO_COMPRARCOM_FORNECEDOR: TIntegerField
      DisplayLabel = 'Fornecedor'
      FieldName = 'RCOM_FORNECEDOR'
      Origin = 'RCOM_FORNECEDOR'
    end
    object fdqryLISTA_RECEPCAO_COMPRARCOM_PEDIDO_COMPRA: TIntegerField
      DisplayLabel = 'Pedido Compra'
      FieldName = 'RCOM_PEDIDO_COMPRA'
      Origin = 'RCOM_PEDIDO_COMPRA'
    end
    object fdqryLISTA_RECEPCAO_COMPRARCOM_NOTA_FISCAL: TIntegerField
      DisplayLabel = 'Nota Fiscal'
      FieldName = 'RCOM_NOTA_FISCAL'
      Origin = 'RCOM_NOTA_FISCAL'
    end
    object fdqryLISTA_RECEPCAO_COMPRARCOM_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora Lan'#231'amento'
      FieldName = 'RCOM_DT_LANCAMENTO'
      Origin = 'RCOM_DT_LANCAMENTO'
    end
    object fdqryLISTA_RECEPCAO_COMPRARCOM_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'RCOM_USUARIO'
      Origin = 'RCOM_USUARIO'
    end
    object fdqryLISTA_RECEPCAO_COMPRARCOM_DT_RECEBIMENTO: TDateField
      DisplayLabel = 'Dt. Recebimento'
      FieldName = 'RCOM_DT_RECEBIMENTO'
      Origin = 'RCOM_DT_RECEBIMENTO'
    end
    object fdqryLISTA_RECEPCAO_COMPRAFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_RECEPCAO_COMPRARCOM_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'RCOM_STATUS'
      Origin = 'RCOM_STATUS'
      Size = 1
    end
    object fdqryLISTA_RECEPCAO_COMPRARCOM_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'RCOM_VALOR'
      Origin = 'RCOM_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object fdqryLISTA_RECEPCAO_COMPRA_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecepcaoCompra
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
      '    tb_pedido_compra_item.pdci_qtde_recebida,'
      '    tb_pedido_compra.pdc_dt_emissao,'
      
        '    coalesce(tb_pedido_compra.pdc_pedido_forn, 0) as pdc_pedido_' +
        'forn '
      'from tb_recepcao_compra_item'
      
        '   left outer join tb_pedido_compra_item on (tb_recepcao_compra_' +
        'item.rcoi_empresa = tb_pedido_compra_item.pdci_empresa) and (tb_' +
        'recepcao_compra_item.rcoi_pedido_compra = tb_pedido_compra_item.' +
        'pdci_pedido_compra) and (tb_recepcao_compra_item.rcoi_seq_pedido' +
        ' = tb_pedido_compra_item.pdci_sequencia)'
      
        '   left outer join tb_pedido_compra on (tb_pedido_compra_item.pd' +
        'ci_empresa = tb_pedido_compra.pdc_empresa) and (tb_pedido_compra' +
        '_item.pdci_pedido_compra = tb_pedido_compra.pdc_id)'
      
        '   left outer join tb_produto on (tb_recepcao_compra_item.rcoi_e' +
        'mpresa = tb_produto.prd_empresa) and (tb_recepcao_compra_item.rc' +
        'oi_produto = tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_recepcao_compra_item.rcoi_empresa = :rcoi_empresa)'
      '   and '
      
        '      (tb_recepcao_compra_item.rcoi_recepcao_compra = :rcoi_rece' +
        'pcao_compra)'
      '   )'
      'order by tb_recepcao_compra_item.rcoi_sequencia')
    Left = 96
    Top = 224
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
    object fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_SEQ_PEDIDO: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'RCOI_SEQ_PEDIDO'
      Origin = 'RCOI_SEQ_PEDIDO'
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
    object fdqryLISTA_RECEPCAO_COMPRA_ITEMPDCI_QUANTIDADE: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Qtde Pedida'
      FieldName = 'PDCI_QUANTIDADE'
      Origin = 'PDCI_QUANTIDADE'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.0000######'
      EditFormat = ',0.0000######'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_RECEPCAO_COMPRA_ITEMPDCI_VALOR_UNITARIO: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Unit'#225'rio Pedido'
      FieldName = 'PDCI_VALOR_UNITARIO'
      Origin = 'PDCI_VALOR_UNITARIO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.0000######'
      EditFormat = ',0.0000######'
      Precision = 18
      Size = 10
    end
    object fdqryLISTA_RECEPCAO_COMPRA_ITEMPDCI_QTDE_RECEBIDA: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Qtde Recebida'
      FieldName = 'PDCI_QTDE_RECEBIDA'
      Origin = 'PDCI_QTDE_RECEBIDA'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.0000##'
      EditFormat = ',0.0000##'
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
    object fdqryLISTA_RECEPCAO_COMPRA_ITEMPRD_LUCRO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Lucro %'
      FieldName = 'PRD_LUCRO'
      Origin = 'PRD_LUCRO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEPCAO_COMPRA_ITEMPRD_PRECO_VENDA: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Pre'#231'o Venda'
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_FINALIZA_RECEB_PARCIAL: TStringField
      FieldName = 'RCOI_FINALIZA_RECEB_PARCIAL'
      Origin = 'RCOI_FINALIZA_RECEB_PARCIAL'
      Size = 1
    end
    object fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_OBS_RECEB_PARCIAL: TStringField
      FieldName = 'RCOI_OBS_RECEB_PARCIAL'
      Origin = 'RCOI_OBS_RECEB_PARCIAL'
      Size = 100
    end
    object fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_QTDE_ESTOQUE: TFMTBCDField
      DisplayLabel = 'Qtde Estoque'
      FieldName = 'RCOI_QTDE_ESTOQUE'
      Origin = 'RCOI_QTDE_ESTOQUE'
      DisplayFormat = ',0.0000##'
      EditFormat = ',0.0000##'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_LOTE: TStringField
      FieldName = 'RCOI_LOTE'
      Origin = 'RCOI_LOTE'
    end
    object fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_SELECIONADO: TStringField
      FieldName = 'RCOI_SELECIONADO'
      Origin = 'RCOI_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_RECEPCAO_COMPRA_ITEMPDC_DT_EMISSAO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'PDC_DT_EMISSAO'
      Origin = 'PDC_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RECEPCAO_COMPRA_ITEMPDC_PEDIDO_FORN: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PDC_PEDIDO_FORN'
      Origin = 'PDC_PEDIDO_FORN'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object fdqryLISTA_PAGAMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecepcaoCompra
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
      '      (tb_pagamento.pag_origem = '#39'REC.COMPRA'#39')'
      '   and '
      '      (tb_pagamento.pag_id_origem = :pag_id_origem)'
      '   )'
      'order by tb_pagamento.pag_id')
    Left = 503
    Top = 105
    ParamData = <
      item
        Name = 'PAG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PAG_ID_ORIGEM'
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
    Left = 503
    Top = 152
  end
  object fdqryLISTA_PRODUTO_CUSTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecepcaoCompra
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
    Left = 504
    Top = 224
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
    Left = 504
    Top = 272
  end
  object fdqryTB_PRODUTO_CUSTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecepcaoCompra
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
    Left = 696
    Top = 224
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
    Left = 696
    Top = 272
  end
  object fdqryIMPORTAR_PEDIDO_COMPRA_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecepcaoCompra
    SQL.Strings = (
      'select '
      '    tb_pedido_compra_item.*,'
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
      '    tb_produto.prd_cod_filial'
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
      '   and'
      
        '      (tb_pedido_compra_item.pdci_qtde_recebida < tb_pedido_comp' +
        'ra_item.pdci_quantidade)'
      '   )'
      'order by tb_pedido_compra_item.pdci_sequencia ')
    Left = 168
    Top = 368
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
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_EMPRESA: TIntegerField
      FieldName = 'PDCI_EMPRESA'
      Origin = 'PDCI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_PEDIDO_COMPRA: TIntegerField
      FieldName = 'PDCI_PEDIDO_COMPRA'
      Origin = 'PDCI_PEDIDO_COMPRA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'PDCI_SEQUENCIA'
      Origin = 'PDCI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_PRODUTO: TIntegerField
      DisplayLabel = 'C'#243'digo Prod.'
      FieldName = 'PDCI_PRODUTO'
      Origin = 'PDCI_PRODUTO'
      Required = True
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPRD_COD_ATACADO: TStringField
      Alignment = taRightJustify
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo Matriz'
      FieldName = 'PRD_COD_ATACADO'
      Origin = 'PRD_COD_ATACADO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPRD_COD_FILIAL: TStringField
      Alignment = taRightJustify
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo Filial'
      FieldName = 'PRD_COD_FILIAL'
      Origin = 'PRD_COD_FILIAL'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o do Item'
      FieldName = 'PDCI_DESCRICAO'
      Origin = 'PDCI_DESCRICAO'
      Size = 100
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'PDCI_QUANTIDADE'
      Origin = 'PDCI_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 6
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO: TFMTBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'PDCI_VALOR_UNITARIO'
      Origin = 'PDCI_VALOR_UNITARIO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 10
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNIT_RECEBIDO: TBCDField
      DisplayLabel = 'Valor Unit. Recebido'
      FieldName = 'PDCI_VALOR_UNIT_RECEBIDO'
      Origin = 'PDCI_VALOR_UNIT_RECEBIDO'
      DisplayFormat = ',0.0000'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'PDCI_VALOR_TOTAL'
      Origin = 'PDCI_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_VALOR_TOTAL_RECEBIDO: TBCDField
      DisplayLabel = 'Valor Total Recebido'
      FieldName = 'PDCI_VALOR_TOTAL_RECEBIDO'
      Origin = 'PDCI_VALOR_TOTAL_RECEBIDO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_UNIDADE: TStringField
      DisplayLabel = 'UN'
      FieldName = 'PDCI_UNIDADE'
      Origin = 'PDCI_UNIDADE'
      Size = 3
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPMAR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Marca'
      FieldName = 'PMAR_DESCRICAO'
      Origin = 'PMAR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPRD_ESTOQUE_MINIMO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'M'#237'nimo'
      FieldName = 'PRD_ESTOQUE_MINIMO'
      Origin = 'PRD_ESTOQUE_MINIMO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPRD_QTDE_ARMOL: TBCDField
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
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPRD_PRECO_VENDA: TBCDField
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
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_REFERENCIA: TStringField
      DisplayLabel = 'Refer'#234'ncia'
      FieldName = 'PDCI_REFERENCIA'
      Origin = 'PDCI_REFERENCIA'
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPRD_TIPO_PRODUTO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo Produto'
      FieldName = 'PRD_TIPO_PRODUTO'
      Origin = 'PRD_TIPO_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMGRA_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Grade'
      FieldName = 'GRA_DESCRICAO'
      Origin = 'GRA_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_GRADE: TIntegerField
      DisplayLabel = 'Grade'
      FieldName = 'PDCI_GRADE'
      Origin = 'PDCI_GRADE'
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'PDCI_TIPO_PRODUTO'
      Origin = 'PDCI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE: TFMTBCDField
      DisplayLabel = 'Qtde Estoque'
      FieldName = 'PDCI_QTDE_ESTOQUE'
      Origin = 'PDCI_QTDE_ESTOQUE'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
      Size = 6
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_CAIXA_MASTER: TBCDField
      DisplayLabel = 'Caixa Master'
      FieldName = 'PDCI_CAIXA_MASTER'
      Origin = 'PDCI_CAIXA_MASTER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PDCI_STATUS'
      Origin = 'PDCI_STATUS'
      Size = 1
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA: TFMTBCDField
      DisplayLabel = 'Qtde Recebida'
      FieldName = 'PDCI_QTDE_RECEBIDA'
      Origin = 'PDCI_QTDE_RECEBIDA'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 6
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_VALOR_IPI: TBCDField
      DisplayLabel = 'Valor IPI'
      FieldName = 'PDCI_VALOR_IPI'
      Origin = 'PDCI_VALOR_IPI'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPRD_CAIXA_MASTER: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Caixa Master'
      FieldName = 'PRD_CAIXA_MASTER'
      Origin = 'PRD_CAIXA_MASTER'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPRD_LUCRO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_LUCRO'
      Origin = 'PRD_LUCRO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_CATALOGO: TIntegerField
      FieldName = 'PDCI_CATALOGO'
      Origin = 'PDCI_CATALOGO'
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_FATOR_CONVERSAO: TStringField
      FieldName = 'PDCI_FATOR_CONVERSAO'
      Origin = 'PDCI_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_QTDE_CONVERSAO: TBCDField
      FieldName = 'PDCI_QTDE_CONVERSAO'
      Origin = 'PDCI_QTDE_CONVERSAO'
      Precision = 18
    end
  end
  object fdqryPESQUISA_PEDIDO_COMPRA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecepcaoCompra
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
      '    tb_pedido_compra.pdc_numero_nota,'
      '    tb_pedido_compra.pdc_custo_adicional,'
      '    tb_pedido_compra.pdc_total_custo,'
      '    tb_pedido_compra.pdc_total_custo_recebido'
      'from tb_pedido_compra'
      
        '   left outer join tb_fornecedor on (tb_pedido_compra.pdc_fornec' +
        'edor = tb_fornecedor.for_id)   '
      'where '
      '   ('
      '      (tb_pedido_compra.pdc_empresa = :pdc_empresa)'
      '   and '
      '      (tb_pedido_compra.pdc_status in ('#39'A'#39', '#39'P'#39', '#39'E'#39'))'
      '   )'
      'order by tb_pedido_compra.pdc_id')
    Left = 384
    Top = 368
    ParamData = <
      item
        Name = 'PDC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PDC_ID'
      Origin = 'PDC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'PDC_DT_EMISSAO'
      Origin = 'PDC_DT_EMISSAO'
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_FORNECEDOR: TIntegerField
      DisplayLabel = 'Fornecedor'
      FieldName = 'PDC_FORNECEDOR'
      Origin = 'PDC_FORNECEDOR'
    end
    object fdqryPESQUISA_PEDIDO_COMPRAFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome  do Fornecedor'
      DisplayWidth = 60
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'PDC_VALOR_TOTAL'
      Origin = 'PDC_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_DT_ENVIO: TDateField
      DisplayLabel = 'Dt. Envio'
      FieldName = 'PDC_DT_ENVIO'
      Origin = 'PDC_DT_ENVIO'
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_DT_RECEBIMENTO: TDateField
      DisplayLabel = 'Dt. Recebimento'
      FieldName = 'PDC_DT_RECEBIMENTO'
      Origin = 'PDC_DT_RECEBIMENTO'
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'PDC_VALOR_DESCONTO'
      Origin = 'PDC_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_VALOR_FRETE: TBCDField
      DisplayLabel = 'Valor Frete'
      FieldName = 'PDC_VALOR_FRETE'
      Origin = 'PDC_VALOR_FRETE'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_VALOR_DESPESAS: TBCDField
      DisplayLabel = 'Valor Despesas'
      FieldName = 'PDC_VALOR_DESPESAS'
      Origin = 'PDC_VALOR_DESPESAS'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_VALOR_IPI: TBCDField
      DisplayLabel = 'Valor IPI'
      FieldName = 'PDC_VALOR_IPI'
      Origin = 'PDC_VALOR_IPI'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_NUMERO_NOTA: TIntegerField
      DisplayLabel = 'N'#250'mero NF'
      DisplayWidth = 12
      FieldName = 'PDC_NUMERO_NOTA'
      Origin = 'PDC_NUMERO_NOTA'
      DisplayFormat = ',0'
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_CUSTO_ADICIONAL: TBCDField
      FieldName = 'PDC_CUSTO_ADICIONAL'
      Origin = 'PDC_CUSTO_ADICIONAL'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_TOTAL_CUSTO: TBCDField
      FieldName = 'PDC_TOTAL_CUSTO'
      Origin = 'PDC_TOTAL_CUSTO'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_TOTAL_CUSTO_RECEBIDO: TBCDField
      DisplayLabel = 'Total Custo Recebido'
      FieldName = 'PDC_TOTAL_CUSTO_RECEBIDO'
      Origin = 'PDC_TOTAL_CUSTO_RECEBIDO'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_DESTINO: TStringField
      DisplayLabel = 'Destino'
      FieldName = 'PDC_DESTINO'
      Origin = 'PDC_DESTINO'
      Size = 3
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'PDC_USUARIO'
      Origin = 'PDC_USUARIO'
    end
  end
end
