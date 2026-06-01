object DMPedidoCompraNovo: TDMPedidoCompraNovo
  Height = 640
  Width = 1302
  object fdtrnsPedidoCompra: TFDTransaction
    Options.Isolation = xiReadCommitted
    Connection = DMBase.fdconBase
    Left = 96
    Top = 32
  end
  object fdqryLISTA_PEDIDO_COMPRA: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoCompra
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_natureza_operacao.nop_descricao,'
      '    tb_pessoa.pes_rsocial_nome,'
      '    tb_pessoa.pes_email,'
      '    tb_pessoa.pes_bairro,'
      '    tb_cidade.cid_nome,'
      '    tb_estado.est_sigla,'
      '    tb_pedido_compra.*,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_situacao.sit_descricao,'
      '    tb_situacao.sit_cor'
      'from tb_pedido_compra'
      
        '   left outer join tb_natureza_operacao on (tb_pedido_compra.pdc' +
        '_empresa = tb_natureza_operacao.nop_empresa) and (tb_pedido_comp' +
        'ra.pdc_natureza_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_pessoa on (tb_pedido_compra.pdc_fornecedor' +
        ' = tb_pessoa.pes_id)'
      
        '   left outer join tb_cidade on tb_cidade.cid_id = tb_pessoa.pes' +
        '_cidade'
      
        '   left outer join tb_estado on tb_estado.est_id = tb_cidade.cid' +
        '_estado'
      
        '   left outer join tb_nota_fiscal on (tb_pedido_compra.pdc_empre' +
        'sa = tb_nota_fiscal.nf_empresa and  tb_pedido_compra.pdc_nota_fi' +
        'scal = tb_nota_fiscal.nf_id)'
      
        '   left outer join tb_situacao on (tb_pedido_compra.pdc_situacao' +
        ' = tb_situacao.sit_id)'
      'where '
      '   ('
      '      (tb_pedido_compra.pdc_empresa = :pdc_empresa)'
      '   and '
      '      (tb_pedido_compra.pdc_status = '#39'A'#39')'
      '   )'
      'order by tb_pedido_compra.pdc_id desc')
    Left = 96
    Top = 112
    ParamData = <
      item
        Name = 'PDC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_PEDIDO_COMPRAPDC_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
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
    object fdqryLISTA_PEDIDO_COMPRAPDC_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'PDC_USUARIO'
      Origin = 'PDC_USUARIO'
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
    object fdqryLISTA_PEDIDO_COMPRANOP_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Natureza Opera'#231#227'o'
      FieldName = 'NOP_DESCRICAO'
      Origin = 'NOP_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_PEDIDO_COMPRAPES_RSOCIAL_NOME: TStringField
      DisplayLabel = 'Nome Fornecedor'
      FieldName = 'PES_RSOCIAL_NOME'
      Origin = 'PES_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_NATUREZA_OPERACAO: TIntegerField
      DisplayLabel = 'Nat. Opera'#231#227'o'
      FieldName = 'PDC_NATUREZA_OPERACAO'
      Origin = 'PDC_NATUREZA_OPERACAO'
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_VALOR_PEDIDO: TBCDField
      DisplayLabel = 'Valor Pedido'
      FieldName = 'PDC_VALOR_PEDIDO'
      Origin = 'PDC_VALOR_PEDIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_ENVIADO_EMAIL: TStringField
      DisplayLabel = 'Enviado Email'
      FieldName = 'PDC_ENVIADO_EMAIL'
      Origin = 'PDC_ENVIADO_EMAIL'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_TIPO_FRETE: TStringField
      DisplayLabel = 'Tipo Frete'
      FieldName = 'PDC_TIPO_FRETE'
      Origin = 'PDC_TIPO_FRETE'
      Size = 3
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_RESPONSAVEL_PEDIDO: TStringField
      DisplayLabel = 'Respons'#225'vel'
      FieldName = 'PDC_RESPONSAVEL_PEDIDO'
      Origin = 'PDC_RESPONSAVEL_PEDIDO'
      Size = 50
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'PDC_OBSERVACAO'
      Origin = 'PDC_OBSERVACAO'
      Size = 2000
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_DT_ENTREGA: TDateField
      DisplayLabel = 'Dt. Entrega'
      FieldName = 'PDC_DT_ENTREGA'
      Origin = 'PDC_DT_ENTREGA'
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_PEDIDO_FORN: TStringField
      DisplayLabel = 'Pedido Fornecedor'
      FieldName = 'PDC_PEDIDO_FORN'
      Origin = 'PDC_PEDIDO_FORN'
    end
    object fdqryLISTA_PEDIDO_COMPRANF_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero NF'
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
      DisplayFormat = ',0'
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'PDC_PESO_BRUTO'
      Origin = 'PDC_PESO_BRUTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_PESO_LIQUIDO: TBCDField
      DisplayLabel = 'Peso L'#237'quido'
      FieldName = 'PDC_PESO_LIQUIDO'
      Origin = 'PDC_PESO_LIQUIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_METRAGEM_CUBICA: TBCDField
      DisplayLabel = 'Mt. C'#250'bica'
      FieldName = 'PDC_METRAGEM_CUBICA'
      Origin = 'PDC_METRAGEM_CUBICA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_VOLUME: TIntegerField
      DisplayLabel = 'Volumes'
      FieldName = 'PDC_VOLUME'
      Origin = 'PDC_VOLUME'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_VALOR_RECEBIDO: TBCDField
      DisplayLabel = 'Valor Recebido'
      FieldName = 'PDC_VALOR_RECEBIDO'
      Origin = 'PDC_VALOR_RECEBIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_LOTE_PRODUCAO: TIntegerField
      DisplayLabel = 'Lote Produ'#231#227'o'
      FieldName = 'PDC_LOTE_PRODUCAO'
      Origin = 'PDC_LOTE_PRODUCAO'
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_DESMEMBRAR: TStringField
      DisplayLabel = 'Desmembr'#225'vel'
      FieldName = 'PDC_DESMEMBRAR'
      Origin = 'PDC_DESMEMBRAR'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_COTACAO: TIntegerField
      DisplayLabel = 'Cota'#231#227'o'
      FieldName = 'PDC_COTACAO'
      Origin = 'PDC_COTACAO'
    end
    object fdqryLISTA_PEDIDO_COMPRAPES_EMAIL: TStringField
      DisplayLabel = 'Email'
      FieldName = 'PES_EMAIL'
      Origin = 'PES_EMAIL'
      Size = 50
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_NOTA_FISCAL: TIntegerField
      DisplayLabel = 'id Nota Fiscal'
      FieldName = 'PDC_NOTA_FISCAL'
      Origin = 'PDC_NOTA_FISCAL'
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_GERA_FINANCEIRO: TStringField
      DisplayLabel = 'Gera Financeiro'
      FieldName = 'PDC_GERA_FINANCEIRO'
      Origin = 'PDC_GERA_FINANCEIRO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_CUSTO_ADICIONAL: TBCDField
      DisplayLabel = 'Custo Adicional'
      FieldName = 'PDC_CUSTO_ADICIONAL'
      Origin = 'PDC_CUSTO_ADICIONAL'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_CUSTO_TOTAL: TBCDField
      DisplayLabel = 'Custo Total'
      FieldName = 'PDC_CUSTO_TOTAL'
      Origin = 'PDC_CUSTO_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_CONTA_DEBITO: TIntegerField
      DisplayLabel = 'Conta D'#233'bito'
      FieldName = 'PDC_CONTA_DEBITO'
      Origin = 'PDC_CONTA_DEBITO'
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_CONTA_CREDITO: TIntegerField
      DisplayLabel = 'Conta Cr'#233'dito'
      FieldName = 'PDC_CONTA_CREDITO'
      Origin = 'PDC_CONTA_CREDITO'
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_CARGA: TIntegerField
      DisplayLabel = 'Carga'
      FieldName = 'PDC_CARGA'
      Origin = 'PDC_CARGA'
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_CARGA_ORDEM: TIntegerField
      DisplayLabel = 'Carga Ordem'
      FieldName = 'PDC_CARGA_ORDEM'
      Origin = 'PDC_CARGA_ORDEM'
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_SELECIONADO: TStringField
      DisplayLabel = 'Selecionado'
      FieldName = 'PDC_SELECIONADO'
      Origin = 'PDC_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_ATUALIZAR_CUSTO: TStringField
      DisplayLabel = 'Atualizar Custo'
      FieldName = 'PDC_ATUALIZAR_CUSTO'
      Origin = 'PDC_ATUALIZAR_CUSTO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_TIPO_PRECO: TStringField
      DisplayLabel = 'Tipo Pre'#231'o'
      FieldName = 'PDC_TIPO_PRECO'
      Origin = 'PDC_TIPO_PRECO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_CAMINHO_JSON: TStringField
      DisplayLabel = 'Caminho JSON'
      FieldName = 'PDC_CAMINHO_JSON'
      Origin = 'PDC_CAMINHO_JSON'
      Size = 255
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_LOCAL_ESTOQUE: TIntegerField
      DisplayLabel = 'Local Estoque'
      FieldName = 'PDC_LOCAL_ESTOQUE'
      Origin = 'PDC_LOCAL_ESTOQUE'
    end
    object fdqryLISTA_PEDIDO_COMPRAPES_BAIRRO: TStringField
      FieldName = 'PES_BAIRRO'
      Origin = 'PES_BAIRRO'
      Size = 50
    end
    object fdqryLISTA_PEDIDO_COMPRACID_NOME: TStringField
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      Size = 80
    end
    object fdqryLISTA_PEDIDO_COMPRAEST_SIGLA: TStringField
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      Size = 2
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_MOVIMENTA_ESTOQUE: TStringField
      FieldName = 'PDC_MOVIMENTA_ESTOQUE'
      Origin = 'PDC_MOVIMENTA_ESTOQUE'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'PDC_ORIGEM'
      Origin = 'PDC_ORIGEM'
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_VENDEDOR: TIntegerField
      DisplayLabel = 'Vendedor'
      FieldName = 'PDC_VENDEDOR'
      Origin = 'PDC_VENDEDOR'
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_ID_ORIGEM: TIntegerField
      DisplayLabel = 'C'#243'digo origem'
      FieldName = 'PDC_ID_ORIGEM'
      Origin = 'PDC_ID_ORIGEM'
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_SITUACAO: TIntegerField
      DisplayLabel = 'Situa'#231#227'o'
      FieldName = 'PDC_SITUACAO'
      Origin = 'PDC_SITUACAO'
    end
    object fdqryLISTA_PEDIDO_COMPRASIT_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Situa'#231#227'o'
      FieldName = 'SIT_DESCRICAO'
      Origin = 'SIT_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_PEDIDO_COMPRASIT_COR: TStringField
      DisplayLabel = 'Cor Situa'#231#227'o'
      FieldName = 'SIT_COR'
      Origin = 'SIT_COR'
    end
  end
  object fdqryLISTA_PEDIDO_COMPRA_ITEM: TFDQuery
    OnCalcFields = fdqryLISTA_PEDIDO_COMPRA_ITEMCalcFields
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoCompra
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_pedido_compra_item.pdci_empresa,'
      '    tb_pedido_compra_item.pdci_pedido_compra,'
      '    tb_pedido_compra_item.pdci_sequencia,'
      '    tb_pedido_compra_item.pdci_produto,'
      '    tb_pedido_compra_item.pdci_descricao,'
      '    tb_pedido_compra_item.pdci_quantidade,'
      '    tb_pedido_compra_item.pdci_valor_unitario,'
      '    tb_pedido_compra_item.pdci_valor_pedido,'
      
        '    coalesce(tb_pedido_compra_item.pdci_qtde_recebida, 0) as pdc' +
        'i_qtde_recebida,'
      '    tb_pedido_compra_item.pdci_valor_un_recebido,'
      '    tb_pedido_compra_item.pdci_valor_recebido,'
      '    tb_pedido_compra_item.pdci_unidade,    '
      '    tb_pedido_compra_item.pdci_status,'
      '    tb_pedido_compra_item.pdci_referencia,'
      '    tb_pedido_compra_item.pdci_qtde_estoque,'
      '    tb_pedido_compra_item.pdci_tipo_produto,'
      '    tb_pedido_compra_item.pdci_caixa_master,'
      '    tb_pedido_compra_item.pdci_valor_ipi,'
      '    tb_pedido_compra_item.pdci_valor_st,'
      '    tb_pedido_compra_item.pdci_fator_conversao,'
      '    tb_pedido_compra_item.pdci_qtde_conversao,    '
      '    tb_pedido_compra_item.pdci_fator_volume,'
      '    tb_pedido_compra_item.pdci_volume,'
      '    tb_pedido_compra_item.pdci_volume_item,'
      '    tb_pedido_compra_item.pdci_peso_bruto,'
      '   tb_pedido_compra_item.pdci_desconto,'
      
        '    (tb_pedido_compra_item.pdci_peso_bruto * tb_pedido_compra_it' +
        'em.pdci_quantidade) as peso_bruto,'
      '    tb_pedido_compra_item.pdci_peso_liquido,'
      
        '    (tb_pedido_compra_item.pdci_peso_liquido * tb_pedido_compra_' +
        'item.pdci_quantidade) as peso_liquido,'
      '    tb_pedido_compra_item.pdci_metragem,'
      
        '    (tb_pedido_compra_item.pdci_metragem * tb_pedido_compra_item' +
        '.pdci_quantidade) as metragem_cubica,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_usar_ligacao,'
      '    tb_produto.prd_codigo,'
      '    tb_produto.prd_referencia,'
      '    tb_produto.prd_moeda, '
      '    tb_produto.prd_tipo_produto,'
      '    tb_produto.prd_preco_custo,'
      '    tb_produto.prd_lucro,'
      '    tb_prod_marca.pmar_descricao,'
      '    tb_produto.prd_estoque_minimo,'
      '    tb_produto.prd_preco_venda,'
      
        '    (select coalesce (estoque_reservado, 0) from sp_produto_esto' +
        'que_reservado(tb_pedido_compra_item.pdci_empresa, tb_pedido_comp' +
        'ra_item.pdci_produto, current_date, 0)) as estoque_reservado, '
      '    (select coalesce(sum(tb_produto_estoque.prde_estoque), 0)'
      '        from tb_produto_estoque'
      '        where'
      
        '        tb_produto_estoque.prde_empresa = tb_pedido_compra_item.' +
        'pdci_empresa'
      '        and'
      
        '        tb_produto_estoque.prde_produto = tb_pedido_compra_item.' +
        'pdci_produto ) as estoque_produto,'
      '    tb_pedido_compra_item.pdci_variacao,'
      '    prv.prv_descricao'
      'from tb_pedido_compra_item'
      
        '   left outer join tb_produto on (tb_pedido_compra_item.pdci_pro' +
        'duto = tb_produto.prd_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_marca = tb_p' +
        'rod_marca.pmar_id)'
      
        '   left outer join tb_produto_variacao prv on  (tb_pedido_compra' +
        '_item.pdci_variacao = prv.prv_id)'
      'where '
      '   ('
      '      (tb_pedido_compra_item.pdci_empresa = :pdci_empresa)'
      '   and '
      
        '      (tb_pedido_compra_item.pdci_pedido_compra = :pdci_pedido_c' +
        'ompra)'
      '   )'
      'order by tb_pedido_compra_item.pdci_sequencia ')
    Left = 96
    Top = 224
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
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_UNIDADE: TStringField
      DisplayLabel = 'UN'
      DisplayWidth = 6
      FieldName = 'PDCI_UNIDADE'
      Origin = 'PDCI_UNIDADE'
      Size = 6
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
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_TIPO_PRODUTO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo Produto'
      FieldName = 'PRD_TIPO_PRODUTO'
      Origin = 'PRD_TIPO_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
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
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_REFERENCIA: TStringField
      DisplayLabel = 'Refer'#234'ncia'
      FieldName = 'PDCI_REFERENCIA'
      Origin = 'PDCI_REFERENCIA'
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_ST: TBCDField
      DisplayLabel = 'Valor ST'
      FieldName = 'PDCI_VALOR_ST'
      Origin = 'PDCI_VALOR_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_FATOR_CONVERSAO: TStringField
      DisplayLabel = 'Fator Convers'#227'o'
      FieldName = 'PDCI_FATOR_CONVERSAO'
      Origin = 'PDCI_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_CONVERSAO: TBCDField
      DisplayLabel = 'Qtde Convers'#227'o'
      FieldName = 'PDCI_QTDE_CONVERSAO'
      Origin = 'PDCI_QTDE_CONVERSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_CODIGO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PRD_CODIGO'
      Origin = 'PRD_CODIGO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_FATOR_VOLUME: TStringField
      DisplayLabel = 'Fator Volume'
      FieldName = 'PDCI_FATOR_VOLUME'
      Origin = 'PDCI_FATOR_VOLUME'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VOLUME: TIntegerField
      DisplayLabel = 'Volume Un'
      FieldName = 'PDCI_VOLUME'
      Origin = 'PDCI_VOLUME'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VOLUME_ITEM: TIntegerField
      DisplayLabel = 'Volumes Item'
      FieldName = 'PDCI_VOLUME_ITEM'
      Origin = 'PDCI_VOLUME_ITEM'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto Un'
      FieldName = 'PDCI_PESO_BRUTO'
      Origin = 'PDCI_PESO_BRUTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_PESO_LIQUIDO: TBCDField
      DisplayLabel = 'Peso L'#237'quido Un'
      FieldName = 'PDCI_PESO_LIQUIDO'
      Origin = 'PDCI_PESO_LIQUIDO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_METRAGEM: TBCDField
      DisplayLabel = 'Mt. C'#250'bica Un'
      FieldName = 'PDCI_METRAGEM'
      Origin = 'PDCI_METRAGEM'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_PEDIDO: TBCDField
      DisplayLabel = 'Valor Pedido'
      FieldName = 'PDCI_VALOR_PEDIDO'
      Origin = 'PDCI_VALOR_PEDIDO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_CAIXA_MASTER: TBCDField
      DisplayLabel = 'Caixa Master'
      FieldName = 'PDCI_CAIXA_MASTER'
      Origin = 'PDCI_CAIXA_MASTER'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_RECEBIDO: TBCDField
      DisplayLabel = 'Valor Recebido'
      FieldName = 'PDCI_VALOR_RECEBIDO'
      Origin = 'PDCI_VALOR_RECEBIDO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_UN_RECEBIDO: TFMTBCDField
      DisplayLabel = 'Valor Unit. Rec'
      FieldName = 'PDCI_VALOR_UN_RECEBIDO'
      Origin = 'PDCI_VALOR_UN_RECEBIDO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 10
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
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPESO_BRUTO: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Peso Bruto'
      FieldName = 'PESO_BRUTO'
      Origin = 'PESO_BRUTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 10
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPESO_LIQUIDO: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Peso L'#237'quido'
      FieldName = 'PESO_LIQUIDO'
      Origin = 'PESO_LIQUIDO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 10
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMMETRAGEM_CUBICA: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Mt. C'#250'bica'
      FieldName = 'METRAGEM_CUBICA'
      Origin = 'METRAGEM_CUBICA'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 10
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_PRECO_CUSTO: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Custo atual'
      FieldName = 'PRD_PRECO_CUSTO'
      Origin = 'PRD_PRECO_CUSTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_PRECO_VENDA: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Pre'#231'o Venda'
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_MOEDA: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Moeda'
      FieldName = 'PRD_MOEDA'
      Origin = 'PRD_MOEDA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_REFERENCIA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Refer'#234'ncia'
      FieldName = 'PRD_REFERENCIA'
      Origin = 'PRD_REFERENCIA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_USAR_LIGACAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_USAR_LIGACAO'
      Origin = 'PRD_USAR_LIGACAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_DESCONTO: TBCDField
      DisplayLabel = 'R$ Desconto'
      FieldName = 'PDCI_DESCONTO'
      Origin = 'PDCI_DESCONTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMESTOQUE_PRODUTO: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Estoque'
      FieldName = 'ESTOQUE_PRODUTO'
      Origin = 'ESTOQUE_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VARIACAO: TIntegerField
      DisplayLabel = 'Varia'#231#227'o'
      FieldName = 'PDCI_VARIACAO'
      Origin = 'PDCI_VARIACAO'
    end
    object fdqryLISTA_PEDIDO_COMPRA_ITEMPRV_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Varia'#231#227'o'
      FieldName = 'PRV_DESCRICAO'
      Origin = 'PRV_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object fdqryTB_PEDIDO_COMPRA: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoCompra
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select *'
      'from tb_pedido_compra'
      'where '
      '   ('
      '      (tb_pedido_compra.pdc_empresa = :pdc_empresa)'
      '   and '
      '      (tb_pedido_compra.pdc_id = :pdc_id)'
      '   )')
    Left = 288
    Top = 48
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
      Tag = 1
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
    object fdqryTB_PEDIDO_COMPRAFC_VOLUME: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VOLUME'
      DisplayFormat = ',0.00'
    end
    object fdqryTB_PEDIDO_COMPRAFC_PESO_BRUTO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_PESO_BRUTO'
      DisplayFormat = ',0.00'
    end
    object fdqryTB_PEDIDO_COMPRAFC_PESO_LIQUIDO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_PESO_LIQUIDO'
      DisplayFormat = ',0.00'
    end
    object fdqryTB_PEDIDO_COMPRAFC_METRAGEM_CUBICA: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_METRAGEM_CUBICA'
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
    object fdqryTB_PEDIDO_COMPRAPDC_NATUREZA_OPERACAO: TIntegerField
      DisplayLabel = 'Natureza Opera'#231#227'o'
      FieldName = 'PDC_NATUREZA_OPERACAO'
      Origin = 'PDC_NATUREZA_OPERACAO'
    end
    object fdqryTB_PEDIDO_COMPRAPDC_VALOR_PEDIDO: TBCDField
      DisplayLabel = 'Valor Pedido'
      FieldName = 'PDC_VALOR_PEDIDO'
      Origin = 'PDC_VALOR_PEDIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_COMPRAPDC_TIPO_FRETE: TStringField
      DisplayLabel = 'Tipo Frete'
      FieldName = 'PDC_TIPO_FRETE'
      Origin = 'PDC_TIPO_FRETE'
      Size = 3
    end
    object fdqryTB_PEDIDO_COMPRAPDC_RESPONSAVEL_PEDIDO: TStringField
      FieldName = 'PDC_RESPONSAVEL_PEDIDO'
      Origin = 'PDC_RESPONSAVEL_PEDIDO'
      Size = 50
    end
    object fdqryTB_PEDIDO_COMPRAPDC_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'PDC_OBSERVACAO'
      Origin = 'PDC_OBSERVACAO'
      Size = 2000
    end
    object fdqryTB_PEDIDO_COMPRAPDC_DT_ENTREGA: TDateField
      DisplayLabel = 'Data '
      FieldName = 'PDC_DT_ENTREGA'
      Origin = 'PDC_DT_ENTREGA'
    end
    object fdqryTB_PEDIDO_COMPRAPDC_NUMERO_NOTA: TIntegerField
      DisplayLabel = 'C'#243'digo Nota fiscal'
      FieldName = 'PDC_NUMERO_NOTA'
      Origin = 'PDC_NUMERO_NOTA'
    end
    object fdqryTB_PEDIDO_COMPRAPDC_GERA_FINANCEIRO: TStringField
      DisplayLabel = 'Gera Financeiro'
      FieldName = 'PDC_GERA_FINANCEIRO'
      Origin = 'PDC_GERA_FINANCEIRO'
      Size = 1
    end
    object fdqryTB_PEDIDO_COMPRAFC_TOTAL_RECEBIDO: TCurrencyField
      DisplayLabel = 'Valor Recebido'
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_RECEBIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_PEDIDO_COMPRAPDC_VALOR_RECEBIDO: TBCDField
      DisplayLabel = 'Valor Recebido'
      FieldName = 'PDC_VALOR_RECEBIDO'
      Origin = 'PDC_VALOR_RECEBIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_COMPRAPDC_CUSTO_ADICIONAL: TBCDField
      DisplayLabel = 'Custo Adicional'
      FieldName = 'PDC_CUSTO_ADICIONAL'
      Origin = 'PDC_CUSTO_ADICIONAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_COMPRAPDC_NOTA_FISCAL: TIntegerField
      FieldName = 'PDC_NOTA_FISCAL'
      Origin = 'PDC_NOTA_FISCAL'
    end
    object fdqryTB_PEDIDO_COMPRAPDC_CUSTO_TOTAL: TBCDField
      DisplayLabel = 'Custo Total'
      FieldName = 'PDC_CUSTO_TOTAL'
      Origin = 'PDC_CUSTO_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_COMPRAFC_TOTAL_FINANCEIRO: TCurrencyField
      DisplayLabel = 'Total Financeiro'
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_FINANCEIRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_PEDIDO_COMPRAPDC_CONTA_DEBITO: TIntegerField
      DisplayLabel = 'Conta D'#233'bito'
      FieldName = 'PDC_CONTA_DEBITO'
      Origin = 'PDC_CONTA_DEBITO'
    end
    object fdqryTB_PEDIDO_COMPRAPDC_CONTA_CREDITO: TIntegerField
      DisplayLabel = 'Conta Cr'#233'dito'
      FieldName = 'PDC_CONTA_CREDITO'
      Origin = 'PDC_CONTA_CREDITO'
    end
    object fdqryTB_PEDIDO_COMPRAPDC_CARGA: TIntegerField
      DisplayLabel = 'Carga'
      FieldName = 'PDC_CARGA'
      Origin = 'PDC_CARGA'
    end
    object fdqryTB_PEDIDO_COMPRAPDC_CARGA_ORDEM: TIntegerField
      DisplayLabel = 'Ordem Carga'
      FieldName = 'PDC_CARGA_ORDEM'
      Origin = 'PDC_CARGA_ORDEM'
    end
    object fdqryTB_PEDIDO_COMPRAPDC_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'PDC_PESO_BRUTO'
      Origin = 'PDC_PESO_BRUTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_COMPRAPDC_PESO_LIQUIDO: TBCDField
      DisplayLabel = 'Peso L'#237'quido'
      FieldName = 'PDC_PESO_LIQUIDO'
      Origin = 'PDC_PESO_LIQUIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_COMPRAPDC_METRAGEM_CUBICA: TBCDField
      DisplayLabel = 'Mt. C'#250'bica'
      FieldName = 'PDC_METRAGEM_CUBICA'
      Origin = 'PDC_METRAGEM_CUBICA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_COMPRAPDC_VOLUME: TIntegerField
      DisplayLabel = 'Volumes'
      FieldName = 'PDC_VOLUME'
      Origin = 'PDC_VOLUME'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_PEDIDO_COMPRAPDC_ATUALIZAR_CUSTO: TStringField
      DisplayLabel = 'Atualizar Custo'
      FieldName = 'PDC_ATUALIZAR_CUSTO'
      Origin = 'PDC_ATUALIZAR_CUSTO'
      Size = 1
    end
    object fdqryTB_PEDIDO_COMPRAPDC_TIPO_PRECO: TStringField
      DisplayLabel = 'Tipo Pre'#231'o'
      FieldName = 'PDC_TIPO_PRECO'
      Origin = 'PDC_TIPO_PRECO'
      Size = 1
    end
    object fdqryTB_PEDIDO_COMPRAPDC_SELECIONADO: TStringField
      FieldName = 'PDC_SELECIONADO'
      Origin = 'PDC_SELECIONADO'
      Size = 1
    end
    object fdqryTB_PEDIDO_COMPRAPDC_LOTE_PRODUCAO: TIntegerField
      DisplayLabel = 'Lote Produ'#231#227'o'
      FieldName = 'PDC_LOTE_PRODUCAO'
      Origin = 'PDC_LOTE_PRODUCAO'
    end
    object fdqryTB_PEDIDO_COMPRAPDC_DESMEMBRAR: TStringField
      DisplayLabel = 'Desmembr'#225'vel'
      FieldName = 'PDC_DESMEMBRAR'
      Origin = 'PDC_DESMEMBRAR'
      Size = 1
    end
    object fdqryTB_PEDIDO_COMPRAPDC_CAMINHO_JSON: TStringField
      DisplayLabel = 'Caminho JSON'
      FieldName = 'PDC_CAMINHO_JSON'
      Origin = 'PDC_CAMINHO_JSON'
      Size = 255
    end
    object fdqryTB_PEDIDO_COMPRAPDC_LOCAL_ESTOQUE: TIntegerField
      DisplayLabel = 'Local Estoque'
      FieldName = 'PDC_LOCAL_ESTOQUE'
      Origin = 'PDC_LOCAL_ESTOQUE'
    end
    object fdqryTB_PEDIDO_COMPRAPDC_COTACAO: TIntegerField
      DisplayLabel = 'Cota'#231#227'o'
      FieldName = 'PDC_COTACAO'
      Origin = 'PDC_COTACAO'
    end
    object fdqryTB_PEDIDO_COMPRAPDC_MOVIMENTA_ESTOQUE: TStringField
      FieldName = 'PDC_MOVIMENTA_ESTOQUE'
      Origin = 'PDC_MOVIMENTA_ESTOQUE'
      Size = 1
    end
    object fdqryTB_PEDIDO_COMPRAPDC_ORIGEM: TStringField
      FieldName = 'PDC_ORIGEM'
      Origin = 'PDC_ORIGEM'
    end
    object fdqryTB_PEDIDO_COMPRAPDC_VENDEDOR: TIntegerField
      FieldName = 'PDC_VENDEDOR'
      Origin = 'PDC_VENDEDOR'
    end
    object fdqryTB_PEDIDO_COMPRAPDC_ID_ORIGEM: TIntegerField
      FieldName = 'PDC_ID_ORIGEM'
      Origin = 'PDC_ID_ORIGEM'
    end
    object fdqryTB_PEDIDO_COMPRAPDC_SITUACAO: TIntegerField
      FieldName = 'PDC_SITUACAO'
      Origin = 'PDC_SITUACAO'
    end
  end
  object fdqryTB_PEDIDO_COMPRA_ITEM: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoCompra
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_pedido_compra_item.* '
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
    Top = 192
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
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_UNIDADE: TStringField
      DisplayLabel = 'Unidade'
      DisplayWidth = 6
      FieldName = 'PDCI_UNIDADE'
      Origin = 'PDCI_UNIDADE'
      Size = 6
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
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_PEDIDO: TBCDField
      DisplayLabel = 'Valor Pedido'
      FieldName = 'PDCI_VALOR_PEDIDO'
      Origin = 'PDCI_VALOR_PEDIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_ST: TBCDField
      DisplayLabel = 'Valor St'
      FieldName = 'PDCI_VALOR_ST'
      Origin = 'PDCI_VALOR_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'PDCI_OBSERVACAO'
      Origin = 'PDCI_OBSERVACAO'
      Size = 2000
    end
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_RECEBIDO: TBCDField
      DisplayLabel = 'Valor Recebido'
      FieldName = 'PDCI_VALOR_RECEBIDO'
      Origin = 'PDCI_VALOR_RECEBIDO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_UN_RECEBIDO: TFMTBCDField
      DisplayLabel = 'Valor Un. Rec'
      FieldName = 'PDCI_VALOR_UN_RECEBIDO'
      Origin = 'PDCI_VALOR_UN_RECEBIDO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 10
    end
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_FATOR_VOLUME: TStringField
      DisplayLabel = 'Fator Volume'
      FieldName = 'PDCI_FATOR_VOLUME'
      Origin = 'PDCI_FATOR_VOLUME'
      Size = 1
    end
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VOLUME: TIntegerField
      DisplayLabel = 'Volume Un'
      FieldName = 'PDCI_VOLUME'
      Origin = 'PDCI_VOLUME'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VOLUME_ITEM: TIntegerField
      DisplayLabel = 'Volumes Item'
      FieldName = 'PDCI_VOLUME_ITEM'
      Origin = 'PDCI_VOLUME_ITEM'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto Un'
      FieldName = 'PDCI_PESO_BRUTO'
      Origin = 'PDCI_PESO_BRUTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_PESO_LIQUIDO: TBCDField
      DisplayLabel = 'Peso L'#237'quido Un'
      FieldName = 'PDCI_PESO_LIQUIDO'
      Origin = 'PDCI_PESO_LIQUIDO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_METRAGEM: TBCDField
      DisplayLabel = 'Mt. C'#250'bica Un'
      FieldName = 'PDCI_METRAGEM'
      Origin = 'PDCI_METRAGEM'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_ULTIMO_CUSTO: TBCDField
      DisplayLabel = 'Ultimo Custo'
      FieldName = 'PDCI_ULTIMO_CUSTO'
      Origin = 'PDCI_ULTIMO_CUSTO'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_CUSTO_ATUAL: TBCDField
      DisplayLabel = 'Custo Atual'
      FieldName = 'PDCI_CUSTO_ATUAL'
      Origin = 'PDCI_CUSTO_ATUAL'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_ESTOQUE: TFMTBCDField
      DisplayLabel = 'Estoque'
      FieldName = 'PDCI_ESTOQUE'
      Origin = 'PDCI_ESTOQUE'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_MINIMO: TFMTBCDField
      DisplayLabel = 'M'#237'nimo'
      FieldName = 'PDCI_MINIMO'
      Origin = 'PDCI_MINIMO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'PDCI_DESCONTO'
      Origin = 'PDCI_DESCONTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VARIACAO: TIntegerField
      FieldName = 'PDCI_VARIACAO'
      Origin = 'PDCI_VARIACAO'
    end
  end
  object dsLISTA_PEDIDO_COMPRA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PEDIDO_COMPRA
    Left = 96
    Top = 160
  end
  object dsTB_PEDIDO_COMPRA: TDataSource
    DataSet = fdqryTB_PEDIDO_COMPRA
    Left = 288
    Top = 104
  end
  object dsLISTA_PEDIDO_COMPRA_ITEM: TDataSource
    DataSet = fdqryLISTA_PEDIDO_COMPRA_ITEM
    Left = 96
    Top = 272
  end
  object dsTB_PEDIDO_COMPRA_ITEM: TDataSource
    DataSet = fdqryTB_PEDIDO_COMPRA_ITEM
    Left = 288
    Top = 240
  end
  object frxrprtPedidoCompra: TfrxReport
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43165.012036851800000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      ''
      'procedure CabecalhoOnAfterCalcHeight(Sender: TfrxComponent);'
      'begin'
      
        '  if <PEDIDO_COMPRA."PDC_OBSERVACAO"> = '#39#39' then                 ' +
        '       '
      '    ReportObservacao.Visible := False'
      '  else'
      
        '    ReportObservacao.Visible := True;                           ' +
        '                          '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 664
    Top = 144
    Datasets = <
      item
        DataSet = frxdbdtstIMP_PEDIDO_COMPRA
        DataSetName = 'PEDIDO_COMPRA'
      end
      item
        DataSet = frxdbdtstIMP_PEDIDO_COMPRA_ITEM
        DataSetName = 'PEDIDO_COMPRA_ITEM'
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
    object ImpressaoPedidoUnibelle: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      DataSet = frxdbdtstIMP_PEDIDO_COMPRA
      DataSetName = 'PEDIDO_COMPRA'
      Frame.Typ = []
      MirrorMode = []
      object Cabecalho: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 117.780192040000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        OnAfterCalcHeight = 'CabecalhoOnAfterCalcHeight'
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = -0.220470000000000000
          Top = 24.291951800000000000
          Width = 755.906000000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          Fill.BackColor = clWindow
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = -1.118120000000000000
          Top = 102.662081800000000000
          Width = 755.906000000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = cl3DLight
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Top = 26.000000000000000000
          Width = 83.149608740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'PEDIDO:')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 41.292826190000000000
          Width = 83.149608740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'FORNECEDOR:')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Top = 56.149969050000000000
          Width = 83.149608740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'ENDERECO:')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Top = 71.245207140000000000
          Width = 83.149608740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'CIDADE:')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Top = 86.197588100000000000
          Width = 83.149608740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'CNPJ/CPF:')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 102.662081800000000000
          Width = 83.149660000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'CODIGO')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 86.047619050000000000
          Top = 102.662081800000000000
          Width = 294.143476190000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'DESCRI'#199#195'O DO PRODUTO')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 614.370078740000000000
          Top = 102.662081800000000000
          Width = 30.236240000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'UN')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 647.448818900000000000
          Top = 102.662081800000000000
          Width = 105.826840000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'QUANTIDADE')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 83.095238100000000000
          Top = 26.102350000000000000
          Width = 98.267728740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[PEDIDO_COMPRA."PDC_ID"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 82.857142860000000000
          Top = 41.054730950000000000
          Width = 455.800505410000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[PEDIDO_COMPRA."PDC_FORNECEDOR"] - [PEDIDO_COMPRA."PES_RSOCIAL_N' +
              'OME"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 82.857142860000000000
          Top = 56.149969050000000000
          Width = 455.800505410000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[PEDIDO_COMPRA."PES_ENDERECO"], [PEDIDO_COMPRA."PES_NUMERO"]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 82.857142860000000000
          Top = 71.245207140000000000
          Width = 455.800505410000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[PEDIDO_COMPRA."CID_NOME"] - [PEDIDO_COMPRA."EST_SIGLA"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 82.857142860000000000
          Top = 86.197588100000000000
          Width = 214.608173980000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[PEDIDO_COMPRA."PES_CNPJ_CPF"]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 534.523809520000000000
          Top = 41.054730950000000000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'TELEFONE:')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 534.571428570000000000
          Top = 56.149969050000000000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'BAIRRO:')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 534.523809520000000000
          Top = 71.245207140000000000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'CEP:')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 534.571428570000000000
          Top = 86.197588100000000000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'I.E./C.I.:')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 603.047619050000000000
          Top = 41.054730950000000000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[PEDIDO_COMPRA."PES_TELEFONE"]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 603.047619050000000000
          Top = 56.149969050000000000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[PEDIDO_COMPRA."PES_BAIRRO"]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 603.047619050000000000
          Top = 71.245207140000000000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[PEDIDO_COMPRA."PES_CEP"]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 603.047619050000000000
          Top = 86.197588100000000000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[PEDIDO_COMPRA."PES_IE_RG"]')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          AllowVectorExport = True
          Left = 534.523809520000000000
          Top = 26.102350000000000000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'USUARIO:')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          AllowVectorExport = True
          Left = 603.047619050000000000
          Top = 26.102350000000000000
          Width = 151.181200000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[PEDIDO_COMPRA."USU_NOME"]')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          AllowVectorExport = True
          Left = 229.960730000000000000
          Top = 26.118120000000000000
          Width = 90.708668740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'PEDIDO FORN:')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          AllowVectorExport = True
          Left = 324.410328100000000000
          Top = 26.220470000000000000
          Width = 105.826788740000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[PEDIDO_COMPRA."PDC_PEDIDO_FORN"]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = -1.220470000000000000
          Top = 0.220470000000000000
          Width = 755.905511810000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 4.779530000000000000
          Width = 177.637910000000000000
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
        object Memo12: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 638.740570000000000000
          Top = 4.779530000000000000
          Width = 117.165430000000000000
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
      object Itens: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 16.118110240000000000
        Top = 196.535560000000000000
        Width = 755.906000000000000000
        DataSet = frxdbdtstIMP_PEDIDO_COMPRA_ITEM
        DataSetName = 'PEDIDO_COMPRA_ITEM'
        Filter = 
          '<PEDIDO_COMPRA."PDC_ID"> = <PEDIDO_COMPRA_ITEM."PDCI_PEDIDO_COMP' +
          'RA">'
        PrintIfDetailEmpty = True
        RowCount = 0
        object Memo48: TfrxMemoView
          AllowVectorExport = True
          Width = 83.149660000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[PEDIDO_COMPRA_ITEM."PRD_CODIGO"]')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          AllowVectorExport = True
          Left = 86.047619050000000000
          Width = 525.354425910000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[PEDIDO_COMPRA_ITEM."PDCI_DESCRICAO"]')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          AllowVectorExport = True
          Left = 614.370078740000000000
          Width = 30.236240000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[PEDIDO_COMPRA_ITEM."PDCI_UNIDADE"]')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          AllowVectorExport = True
          Left = 647.448818900000000000
          Width = 105.826840000000000000
          Height = 15.118110240000000000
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
            '[PEDIDO_COMPRA_ITEM."PDCI_QUANTIDADE"]')
          ParentFont = False
        end
      end
      object Totais: TfrxFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.185219520000000000
        Top = 234.330860000000000000
        Width = 755.906000000000000000
        object Memo67: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.185219520000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          HAlign = haRight
          ParentFont = False
        end
        object Memo68: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Left = 355.747337730000000000
          Top = 1.000000000000000000
          Width = 92.598461810000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'PESO BRUTO:')
          ParentFont = False
        end
        object Memo69: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Left = 448.345799540000000000
          Top = 1.000000000000000000
          Width = 98.267780000000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[PEDIDO_COMPRA."PDC_PESO_BRUTO"]')
          ParentFont = False
        end
        object Memo70: TfrxMemoView
          AllowVectorExport = True
          Left = 15.829313330000000000
          Top = 1.000000000000000000
          Width = 68.031515590000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'METRAGEM:')
          ParentFont = False
        end
        object Memo71: TfrxMemoView
          AllowVectorExport = True
          Left = 87.400741900000000000
          Top = 1.000000000000000000
          Width = 98.267780000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[PEDIDO_COMPRA."PDC_METRAGEM_CUBICA"]')
          ParentFont = False
        end
        object Memo72: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Left = 185.668521900000000000
          Top = 1.000000000000000000
          Width = 71.811035830000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'VOLUME:')
          ParentFont = False
        end
        object Memo73: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Left = 257.479557730000000000
          Top = 1.000000000000000000
          Width = 98.267780000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[PEDIDO_COMPRA."PDC_VOLUME"]')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Left = 546.613579540000000000
          Top = 1.000000000000000000
          Width = 92.598461810000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'PESO L'#205'QUIDO:')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Left = 639.212041350000000000
          Top = 1.000000000000000000
          Width = 98.267780000000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[PEDIDO_COMPRA."PDC_PESO_LIQUIDO"]')
          ParentFont = False
        end
      end
      object ReportObservacao: TfrxReportSummary
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 156.104986870000000000
        Top = 313.700990000000000000
        Width = 755.906000000000000000
        Stretched = True
        object Memo66: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 18.897650000000000000
          Width = 755.906000000000000000
          Height = 137.207336870000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          Memo.UTF8W = (
            '[PEDIDO_COMPRA."PDC_OBSERVACAO"]')
          ParentFont = False
          WordBreak = True
        end
        object Memo88: TfrxMemoView
          AllowVectorExport = True
          Top = 1.889763780000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'OBSERVA'#199#195'O:')
          ParentFont = False
        end
      end
    end
  end
  object fdqryIMP_PEDIDO_COMPRA_ITEM: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoCompra
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_produto.prd_empresa,'
      '    tb_produto.prd_id,'
      '    tb_produto.prd_codigo,'
      
        '    coalesce ((select first 1 tb_prod_codigo_barras.prdc_cod_bar' +
        'ras from tb_prod_codigo_barras   '
      
        '        where (tb_prod_codigo_barras.prdc_empresa = :pdci_empres' +
        'a)'
      
        '           and (tb_prod_codigo_barras.prdc_produto = tb_produto.' +
        'prd_id)'
      
        '           and (tb_prod_codigo_barras.prdc_principal =  '#39'S'#39')), t' +
        'b_produto.prd_id) as prd_barras_id,'
      '    tb_pedido_compra_item.pdci_descricao,'
      '    tb_pedido_compra_item.pdci_pedido_compra,'
      '    tb_pedido_compra_item.pdci_sequencia,'
      '    tb_prod_marca.pmar_descricao,'
      '    tb_pedido_compra_item.pdci_unidade,'
      '    tb_produto.prd_estoque_minimo,'
      '    tb_pedido_compra_item.pdci_quantidade,'
      '    tb_pedido_compra_item.pdci_valor_unitario,'
      '    tb_pedido_compra_item.pdci_referencia,'
      '    tb_pedido_compra.pdc_carga,'
      '    tb_pedido_compra.pdc_id'
      'from tb_pedido_compra_item'
      
        '   left outer join tb_produto on (tb_pedido_compra_item.pdci_emp' +
        'resa = tb_produto.prd_empresa) and (tb_pedido_compra_item.pdci_p' +
        'roduto = tb_produto.prd_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_empresa = tb' +
        '_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_ma' +
        'rca.pmar_id)'
      
        '   left outer join tb_pedido_compra on (tb_pedido_compra_item.pd' +
        'ci_empresa = tb_pedido_compra.pdc_empresa) and (tb_pedido_compra' +
        '_item.pdci_pedido_compra = tb_pedido_compra.pdc_id)'
      'where '
      '   ('
      '      (tb_pedido_compra_item.pdci_empresa = :pdci_empresa)'
      '   and '
      
        '      (tb_pedido_compra_item.pdci_pedido_compra = :pdci_pedido_c' +
        'ompra)'
      '   )'
      'order by tb_pedido_compra_item.pdci_descricao')
    Left = 848
    Top = 376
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
    object fdqryIMP_PEDIDO_COMPRA_ITEMPRD_EMPRESA: TIntegerField
      FieldName = 'PRD_EMPRESA'
      Origin = 'PRD_EMPRESA'
    end
    object fdqryIMP_PEDIDO_COMPRA_ITEMPRD_ID: TIntegerField
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
    end
    object fdqryIMP_PEDIDO_COMPRA_ITEMPRD_BARRAS_ID: TStringField
      FieldName = 'PRD_BARRAS_ID'
      Origin = 'PRD_BARRAS_ID'
    end
    object fdqryIMP_PEDIDO_COMPRA_ITEMPDCI_DESCRICAO: TStringField
      FieldName = 'PDCI_DESCRICAO'
      Origin = 'PDCI_DESCRICAO'
      Size = 100
    end
    object fdqryIMP_PEDIDO_COMPRA_ITEMPMAR_DESCRICAO: TStringField
      FieldName = 'PMAR_DESCRICAO'
      Origin = 'PMAR_DESCRICAO'
      Size = 100
    end
    object fdqryIMP_PEDIDO_COMPRA_ITEMPDCI_UNIDADE: TStringField
      DisplayWidth = 6
      FieldName = 'PDCI_UNIDADE'
      Origin = 'PDCI_UNIDADE'
      Size = 6
    end
    object fdqryIMP_PEDIDO_COMPRA_ITEMPRD_ESTOQUE_MINIMO: TIntegerField
      FieldName = 'PRD_ESTOQUE_MINIMO'
      Origin = 'PRD_ESTOQUE_MINIMO'
    end
    object fdqryIMP_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE: TFMTBCDField
      FieldName = 'PDCI_QUANTIDADE'
      Origin = 'PDCI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryIMP_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO: TFMTBCDField
      FieldName = 'PDCI_VALOR_UNITARIO'
      Origin = 'PDCI_VALOR_UNITARIO'
      Precision = 18
      Size = 10
    end
    object fdqryIMP_PEDIDO_COMPRA_ITEMPDCI_REFERENCIA: TStringField
      FieldName = 'PDCI_REFERENCIA'
      Origin = 'PDCI_REFERENCIA'
    end
    object fdqryIMP_PEDIDO_COMPRA_ITEMPRD_CODIGO: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PRD_CODIGO'
      Origin = 'PRD_CODIGO'
    end
    object fdqryIMP_PEDIDO_COMPRA_ITEMPDCI_PEDIDO_COMPRA: TIntegerField
      FieldName = 'PDCI_PEDIDO_COMPRA'
      Origin = 'PDCI_PEDIDO_COMPRA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_PEDIDO_COMPRA_ITEMPDCI_SEQUENCIA: TIntegerField
      FieldName = 'PDCI_SEQUENCIA'
      Origin = 'PDCI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_PEDIDO_COMPRA_ITEMPDC_CARGA: TIntegerField
      FieldName = 'PDC_CARGA'
      Origin = 'PDC_CARGA'
    end
    object fdqryIMP_PEDIDO_COMPRA_ITEMPDC_ID: TIntegerField
      FieldName = 'PDC_ID'
      Origin = 'PDC_ID'
    end
  end
  object frxdbdtstIMP_PEDIDO_COMPRA_ITEM: TfrxDBDataset
    UserName = 'PEDIDO_COMPRA_ITEM'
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
      'PRD_CODIGO=PRD_CODIGO'
      'PDCI_PEDIDO_COMPRA=PDCI_PEDIDO_COMPRA'
      'PDCI_SEQUENCIA=PDCI_SEQUENCIA')
    DataSet = fdqryIMP_PEDIDO_COMPRA_ITEM
    BCDToCurrency = False
    DataSetOptions = []
    Left = 848
    Top = 424
  end
  object fdqryTB_PEDIDO_COMPRA_CONF: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoCompra
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_pedido_compra_config.*'
      'from tb_pedido_compra_config'
      'where '
      '   ('
      '      (tb_pedido_compra_config.pdcc_empresa = :pdcc_empresa)'
      '   )')
    Left = 496
    Top = 200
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
    object fdqryTB_PEDIDO_COMPRA_CONFPDCC_CAMINHO_PEDIDO_ENVIADO: TStringField
      DisplayLabel = 'Caminho Pedido Enviado'
      FieldName = 'PDCC_CAMINHO_PEDIDO_ENVIADO'
      Origin = 'PDCC_CAMINHO_PEDIDO_ENVIADO'
      Size = 100
    end
    object fdqryTB_PEDIDO_COMPRA_CONFPDCC_ARQUIVO_IMP_COMPRA: TStringField
      DisplayLabel = 'Impress'#227'o'
      FieldName = 'PDCC_ARQUIVO_IMP_COMPRA'
      Origin = 'PDCC_ARQUIVO_IMP_COMPRA'
    end
    object fdqryTB_PEDIDO_COMPRA_CONFPDCC_INCLUIR_RECEBIDO: TStringField
      DisplayLabel = 'Preencher data de recebimento ao incluir'
      FieldName = 'PDCC_INCLUIR_RECEBIDO'
      Origin = 'PDCC_INCLUIR_RECEBIDO'
      Size = 1
    end
    object fdqryTB_PEDIDO_COMPRA_CONFPDCC_OBRIGAR_NOTA_ENTRADA: TStringField
      FieldName = 'PDCC_OBRIGAR_NOTA_ENTRADA'
      Origin = 'PDCC_OBRIGAR_NOTA_ENTRADA'
      Size = 1
    end
    object fdqryTB_PEDIDO_COMPRA_CONFPDCC_SITUACAO_INCLUIR: TIntegerField
      FieldName = 'PDCC_SITUACAO_INCLUIR'
      Origin = 'PDCC_SITUACAO_INCLUIR'
    end
    object fdqryTB_PEDIDO_COMPRA_CONFPDCC_SITUACAO_CANCELAR: TIntegerField
      FieldName = 'PDCC_SITUACAO_CANCELAR'
      Origin = 'PDCC_SITUACAO_CANCELAR'
    end
    object fdqryTB_PEDIDO_COMPRA_CONFPDCC_SITUACAO_ENVIAR: TIntegerField
      FieldName = 'PDCC_SITUACAO_ENVIAR'
      Origin = 'PDCC_SITUACAO_ENVIAR'
    end
    object fdqryTB_PEDIDO_COMPRA_CONFPDCC_SITUACAO_REC_PARCIAL: TIntegerField
      FieldName = 'PDCC_SITUACAO_REC_PARCIAL'
      Origin = 'PDCC_SITUACAO_REC_PARCIAL'
    end
    object fdqryTB_PEDIDO_COMPRA_CONFPDCC_SITUACAO_REC_TOTAL: TIntegerField
      FieldName = 'PDCC_SITUACAO_REC_TOTAL'
      Origin = 'PDCC_SITUACAO_REC_TOTAL'
    end
  end
  object dsPEDIDO_COMPRA_CONF: TDataSource
    DataSet = fdqryTB_PEDIDO_COMPRA_CONF
    Left = 496
    Top = 248
  end
  object fdqryPESQUISA_PEDIDO_COMPRA1: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_natureza_operacao.nop_descricao,'
      '    tb_pedido_compra.pdc_id,'
      '    case when tb_pedido_compra.pdc_status = '#39'A'#39' then '#39'ABERTO'#39
      '         when tb_pedido_compra.pdc_status = '#39'R'#39' then '#39'RECEBIDO'#39
      '         when tb_pedido_compra.pdc_status = '#39'E'#39' then '#39'ENVIADO'#39
      '         when tb_pedido_compra.pdc_status = '#39'L'#39' then '#39'COLETADO'#39
      '         when tb_pedido_compra.pdc_status = '#39'T'#39' then '#39'COTACAO'#39
      '    end as pdc_status,'
      '    tb_pedido_compra.pdc_dt_emissao,'
      '    tb_pedido_compra.pdc_dt_lancamento,'
      '    tb_pedido_compra.pdc_fornecedor,'
      '    tb_pessoa.pes_rsocial_nome,'
      '    tb_pedido_compra.pdc_valor_pedido,'
      '    tb_pedido_compra.pdc_usuario'
      'from tb_pedido_compra'
      
        '   left outer join tb_natureza_operacao on (tb_pedido_compra.pdc' +
        '_empresa = tb_natureza_operacao.nop_empresa) and (tb_pedido_comp' +
        'ra.pdc_natureza_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_pessoa on (tb_pedido_compra.pdc_fornecedor' +
        ' = tb_pessoa.pes_id)'
      'where '
      '   ('
      '      (tb_pedido_compra.pdc_empresa = :pdc_empresa)'
      '    and'
      '      (tb_pedido_compra.pdc_status <> '#39'C'#39')'
      '    and'
      
        '      (((coalesce(:pdc_id, 0) > 0) and (tb_pedido_compra.pdc_id ' +
        '= :pdc_id))'
      '    or'
      
        '      ((coalesce(:pdc_id, 0) = 0) and (coalesce(tb_pedido_compra' +
        '.pdc_id, 0) >= 0)))'
      '   )'
      'order by tb_pedido_compra.pdc_dt_lancamento desc')
    Left = 480
    Top = 64
    ParamData = <
      item
        Name = 'PDC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PDC_ID'
        ParamType = ptInput
      end>
    object fdqryPESQUISA_PEDIDO_COMPRA1PDC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PDC_ID'
      Origin = 'PDC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_PEDIDO_COMPRA1PDC_STATUS: TStringField
      DisplayLabel = 'Status'
      DisplayWidth = 11
      FieldName = 'PDC_STATUS'
      Origin = 'PDC_STATUS'
      FixedChar = True
      Size = 8
    end
    object fdqryPESQUISA_PEDIDO_COMPRA1PDC_DT_EMISSAO: TDateField
      DisplayLabel = 'Data Emiss'#227'o'
      DisplayWidth = 12
      FieldName = 'PDC_DT_EMISSAO'
      Origin = 'PDC_DT_EMISSAO'
    end
    object fdqryPESQUISA_PEDIDO_COMPRA1PDC_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'PDC_DT_LANCAMENTO'
      Origin = 'PDC_DT_LANCAMENTO'
      Visible = False
    end
    object fdqryPESQUISA_PEDIDO_COMPRA1PDC_FORNECEDOR: TIntegerField
      DisplayLabel = 'Fornecedor'
      FieldName = 'PDC_FORNECEDOR'
      Origin = 'PDC_FORNECEDOR'
    end
    object fdqryPESQUISA_PEDIDO_COMPRA1PES_RSOCIAL_NOME: TStringField
      DisplayLabel = 'Raz'#227'o Social'
      DisplayWidth = 95
      FieldName = 'PES_RSOCIAL_NOME'
      Origin = 'PES_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryPESQUISA_PEDIDO_COMPRA1PDC_VALOR_PEDIDO: TBCDField
      DisplayLabel = 'Valor Pedido'
      FieldName = 'PDC_VALOR_PEDIDO'
      Origin = 'PDC_VALOR_PEDIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsPESQUISA_PEDIDO_COMPRA1: TDataSource
    DataSet = fdqryPESQUISA_PEDIDO_COMPRA1
    Left = 488
    Top = 120
  end
  object frxPDFExport: TfrxPDFExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    EmbedFontsIfProtected = False
    InteractiveFormsFontSubset = 'A-Z,a-z,0-9,#43-#47 '
    OpenAfterExport = False
    PrintOptimized = False
    Outline = False
    Background = False
    HTMLTags = True
    Quality = 95
    Transparency = False
    Author = 'FastReport'
    Subject = 'FastReport PDF export'
    Creator = 'FastReport'
    ProtectionFlags = [ePrint, eModify, eCopy, eAnnot]
    HideToolbar = False
    HideMenubar = False
    HideWindowUI = False
    FitWindow = False
    CenterWindow = False
    PrintScaling = False
    PdfA = False
    PDFStandard = psNone
    PDFVersion = pv17
    Left = 656
    Top = 80
  end
  object fdqryREL_ITENS_COMPRADOS: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoCompra
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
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
    Top = 64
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
    DataSetOptions = []
    Left = 848
    Top = 128
  end
  object frxRelItensComprados: TfrxReport
    Version = '2023.1'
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
    Top = 184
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
    object RelPedidosVenda: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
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
        Top = 393.071120000000000000
        Width = 1046.929810000000000000
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 1.000000000000000000
          Width = 638.740570000000000000
          Height = 15.118110236220500000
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
          Left = 971.339210000000000000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 15.118110236220500000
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
        Width = 1046.929810000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstREL_ITENS_COMPRADOS
        DataSetName = 'frxDBDataset1'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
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
          AllowVectorExport = True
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
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDataset1."PRD_DESCRICAO"]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDOPEV_SUB_TOTAL: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDataset1."QTDE_PEDIDA"]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDOPEV_VALOR_TOTAL: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDataset1."ESTOQUE_PRODUTO"]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDOPEV_ID: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 2.000000000000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDataset1."PDCI_PRODUTO"]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDOFPG_DESCRICAO: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDataset1."PDCI_UNIDADE"]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDOPEV_VALOR_DESCONTO: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDataset1."QTDE_RECEBIDA"]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDOPEV_VALOR_ACRESCIMO: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDataset1."QTDE_ESTOQUE"]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDataset1."VALOR_TOTAL"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDataset1."PRD_UN_VENDA"]')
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
        Height = 102.047310000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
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
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 687.874460000000000000
          Top = 35.015745590000000000
          Width = 359.055350000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vEndEmpresa1]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 687.874460000000000000
          Top = 64.251966060000000000
          Width = 359.055350000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vEndEmpresa2]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 3.779530000000001000
          Width = 374.173470000000000000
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
          Left = 1.559060000000000000
          Top = 36.015770000000010000
          Width = 684.094930000000000000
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
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 687.874691890000000000
          Top = 7.779530000000001000
          Width = 359.055118110000000000
          Height = 18.897637800000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[vNomeEmpresa]')
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 85.606370000000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Produto')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 85.464750000000000000
          Top = 85.606370000000000000
          Width = 337.511811020000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Descri'#231#227'o Produto')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 590.984540000000000000
          Top = 85.606370000000000000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Qtde Recebida')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 425.748348820000000000
          Top = 85.606370000000000000
          Width = 68.031491180000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'UN Compra')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 686.197280000000000000
          Top = 85.606370000000000000
          Width = 90.708671180000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Mov. Estoque')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 877.173780000000000000
          Top = 85.606370000000000000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Estoque Atual')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 497.645950000000000000
          Top = 85.606370000000000000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Qtde Pedida')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 781.465060000000000000
          Top = 85.606370000000000000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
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
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 972.339210000000000000
          Top = 85.606370000000000000
          Width = 71.811021180000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'UN Estoque')
          ParentFont = False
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
        Width = 1046.929810000000000000
        Condition = 'frxDBDataset1."COD_QUEBRA"'
        object Memo31: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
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
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 3.000000000000000000
          Width = 900.817319720000000000
          Height = 15.118107800000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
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
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897637800000000000
        Top = 268.346630000000000000
        Width = 1046.929810000000000000
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 497.645950000000000000
          Top = 1.889763780000010000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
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
            '[SUM(<frxDBDataset1."QTDE_PEDIDA">,MasterData1)]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 877.173780000000000000
          Top = 1.889763780000000000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."ESTOQUE_PRODUTO">,MasterData1)]')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 359.409710000000000000
          Top = 1.889763780000010000
          Width = 75.590600000000000000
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
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 590.984540000000000000
          Top = 1.889763780000010000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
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
            '[SUM(<frxDBDataset1."QTDE_RECEBIDA">,MasterData1)]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 686.197280000000000000
          Top = 1.889763780000000000
          Width = 90.708671180000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."QTDE_ESTOQUE">,MasterData1)]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 77.716450000000000000
          Top = 1.889763780000010000
          Width = 75.590551180000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[COUNT(MasterData1)]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Top = 1.889763780000010000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Listado: ')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 781.465060000000000000
          Top = 1.889763780000010000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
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
            '[SUM(<frxDBDataset1."VALOR_TOTAL">,MasterData1)]')
          ParentFont = False
        end
      end
      object Footer1: TfrxFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 309.921460000000000000
        Width = 1046.929810000000000000
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 497.645950000000000000
          Top = 2.779530000000022000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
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
            '[SUM(<frxDBDataset1."QTDE_PEDIDA">,MasterData1)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 291.157700000000000000
          Top = 2.779530000000022000
          Width = 143.622140000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Totais Geral:  ')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 590.984540000000000000
          Top = 2.779530000000022000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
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
            '[SUM(<frxDBDataset1."QTDE_RECEBIDA">,MasterData1)]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 686.197280000000000000
          Top = 2.779530000000000000
          Width = 90.708671180000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."QTDE_ESTOQUE">,MasterData1)]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 77.495980000000000000
          Top = 2.779529999999966000
          Width = 75.590551180000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[COUNT(MasterData1)]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = -0.220470000000000000
          Top = 2.779529999999966000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Listado: ')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Left = 781.465060000000000000
          Top = 2.779530000000000000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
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
            '[SUM(<frxDBDataset1."VALOR_TOTAL">,MasterData1)]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 877.173780000000000000
          Top = 2.779530000000000000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."ESTOQUE_PRODUTO">,MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
  object fdqryLISTA_PAGAMENTO_NF: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoCompra
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_pagamento.pag_id,'
      '    tb_pagamento.pag_empresa,'
      '    tb_pagamento.pag_status,'
      '    tb_pagamento.pag_dt_emissao,'
      '    tb_pagamento.pag_dt_vencimento,'
      '    tb_especie_moeda.esp_descricao,'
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
      
        '   left outer join tb_especie_moeda on (tb_pagamento.pag_especie' +
        '_moeda = tb_especie_moeda.esp_id)'
      'where '
      '   ('
      '      (tb_pagamento.pag_empresa = :pag_empresa)'
      '   and '
      '      (tb_pagamento.pag_origem = :origem)'
      '   and '
      '      (tb_pagamento.pag_id_origem = :id_origem)'
      '   )'
      'order by tb_pagamento.pag_id')
    Left = 136
    Top = 355
    ParamData = <
      item
        Name = 'PAG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORIGEM'
        DataType = ftString
        ParamType = ptInput
        Size = 30
      end
      item
        Name = 'ID_ORIGEM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PAGAMENTO_NFPAG_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PAG_ID'
      Origin = 'PAG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PAGAMENTO_NFPAG_EMPRESA: TIntegerField
      FieldName = 'PAG_EMPRESA'
      Origin = 'PAG_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PAGAMENTO_NFPAG_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PAG_STATUS'
      Origin = 'PAG_STATUS'
      Size = 2
    end
    object fdqryLISTA_PAGAMENTO_NFPAG_DT_EMISSAO: TDateField
      DisplayLabel = 'Emiss'#227'o'
      FieldName = 'PAG_DT_EMISSAO'
      Origin = 'PAG_DT_EMISSAO'
    end
    object fdqryLISTA_PAGAMENTO_NFPAG_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Vencimento'
      FieldName = 'PAG_DT_VENCIMENTO'
      Origin = 'PAG_DT_VENCIMENTO'
    end
    object fdqryLISTA_PAGAMENTO_NFPAG_DOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'PAG_DOCUMENTO'
      Origin = 'PAG_DOCUMENTO'
    end
    object fdqryLISTA_PAGAMENTO_NFPARCELA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Parcela'
      FieldName = 'PARCELA'
      Origin = 'PARCELA'
      ProviderFlags = []
      ReadOnly = True
      Size = 23
    end
    object fdqryLISTA_PAGAMENTO_NFVALOR_DOCUMENTO: TBCDField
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
    object fdqryLISTA_PAGAMENTO_NFVALOR_ABERTO: TBCDField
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
    object fdqryLISTA_PAGAMENTO_NFPAG_VALOR: TBCDField
      DisplayLabel = 'Valor Pag.'
      FieldName = 'PAG_VALOR'
      Origin = 'PAG_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PAGAMENTO_NFPAG_ORIGEM: TStringField
      FieldName = 'PAG_ORIGEM'
      Origin = 'PAG_ORIGEM'
      Required = True
      Size = 30
    end
    object fdqryLISTA_PAGAMENTO_NFPAG_ID_ORIGEM: TIntegerField
      FieldName = 'PAG_ID_ORIGEM'
      Origin = 'PAG_ID_ORIGEM'
    end
    object fdqryLISTA_PAGAMENTO_NFESP_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo Documento'
      FieldName = 'ESP_DESCRICAO'
      Origin = 'ESP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
  end
  object dsLISTA_PAGAMENTO_NF: TDataSource
    DataSet = fdqryLISTA_PAGAMENTO_NF
    Left = 136
    Top = 416
  end
  object fdqryLISTA_PRODUTO_CUSTO: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoCompra
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_produto_custo.*,'
      '    tb_produto.prd_codigo,'
      
        '    tb_produto.prd_descricao || '#39' '#39' || coalesce(tb_produto_varia' +
        'cao.prv_descricao, '#39#39') as prd_descricao,'
      '    tb_produto.prd_usar_ligacao,'
      '    tb_produto.prd_preco_venda,'
      '    tb_produto.prd_preco_custo,'
      '    tb_produto.prd_lucro,'
      '    tb_produto.prd_status,'
      '    tb_produto.prd_un_venda,'
      '    tb_produto.prd_subgrupo,'
      '    tb_moeda.md_descricao,'
      '    tb_pedido_compra_item.pdci_qtde_recebida,'
      '    tb_pedido_compra_item.pdci_qtde_estoque,'
      '    tb_pedido_compra_item.pdci_valor_recebido,'
      '    tb_produto_variacao.prv_descricao'
      'from tb_produto_custo'
      
        '   left outer join tb_moeda on (tb_produto_custo.prdc_moeda = tb' +
        '_moeda.md_id)'
      
        '   left outer join tb_produto on (tb_produto_custo.prdc_produto ' +
        '= tb_produto.prd_id)'
      
        '   left outer join tb_produto_variacao on (tb_produto_variacao.p' +
        'rv_id = tb_produto_custo.prdc_variacao)'
      
        '   left join tb_pedido_compra_item on (tb_produto_custo.prdc_emp' +
        'resa = tb_pedido_compra_item.pdci_empresa) and (tb_produto_custo' +
        '.prdc_origem_id = tb_pedido_compra_item.pdci_pedido_compra)'
      
        '                                and (tb_produto_custo.prdc_orige' +
        'm = '#39'COMPRA'#39') and (tb_produto_custo.prdc_origem_item = tb_pedido' +
        '_compra_item.pdci_sequencia)'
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
    Top = 336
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
    object fdqryLISTA_PRODUTO_CUSTOPRDC_LUCRO: TBCDField
      DisplayLabel = 'Lucro Atual (%)'
      FieldName = 'PRDC_LUCRO'
      Origin = 'PRDC_LUCRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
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
    object fdqryLISTA_PRODUTO_CUSTOPRDC_LUCRO_NOVO: TBCDField
      DisplayLabel = 'Lucro Novo (%)'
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
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO: TFMTBCDField
      DisplayLabel = 'Custo Ant.'
      FieldName = 'PRDC_PRECO_CUSTO'
      Origin = 'PRDC_PRECO_CUSTO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA: TFMTBCDField
      DisplayLabel = 'Venda Ant.'
      FieldName = 'PRDC_PRECO_VENDA'
      Origin = 'PRDC_PRECO_VENDA'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_CUSTO_ADICIONAL: TFMTBCDField
      DisplayLabel = 'Custo Adicional'
      FieldName = 'PRDC_CUSTO_ADICIONAL'
      Origin = 'PRDC_CUSTO_ADICIONAL'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_NOVO: TFMTBCDField
      DisplayLabel = 'Venda Novo'
      FieldName = 'PRDC_PRECO_VENDA_NOVO'
      Origin = 'PRDC_PRECO_VENDA_NOVO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_NOVO: TFMTBCDField
      DisplayLabel = 'Custo Novo'
      FieldName = 'PRDC_PRECO_CUSTO_NOVO'
      Origin = 'PRDC_PRECO_CUSTO_NOVO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_SUG: TFMTBCDField
      DisplayLabel = 'Venda Sugerido'
      FieldName = 'PRDC_PRECO_VENDA_SUG'
      Origin = 'PRDC_PRECO_VENDA_SUG'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_LIQ: TFMTBCDField
      DisplayLabel = 'Pre'#231'o Compra'
      FieldName = 'PRDC_PRECO_CUSTO_LIQ'
      Origin = 'PRDC_PRECO_CUSTO_LIQ'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_COMPRA: TFMTBCDField
      DisplayLabel = 'Custo Compra'
      FieldName = 'PRDC_PRECO_CUSTO_COMPRA'
      Origin = 'PRDC_PRECO_CUSTO_COMPRA'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRD_CODIGO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PRD_CODIGO'
      Origin = 'PRD_CODIGO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_CUSTO_UN: TFMTBCDField
      DisplayLabel = 'Pre'#231'o Custo UN'
      FieldName = 'PRDC_CUSTO_UN'
      Origin = 'PRDC_CUSTO_UN'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_UN_COMPRA: TStringField
      DisplayLabel = 'Unid.'
      FieldName = 'PRDC_UN_COMPRA'
      Origin = 'PRDC_UN_COMPRA'
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_VALOR_ST: TBCDField
      DisplayLabel = 'Valor ST'
      FieldName = 'PRDC_VALOR_ST'
      Origin = 'PRDC_VALOR_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_BC_ST: TBCDField
      DisplayLabel = 'Base ST'
      FieldName = 'PRDC_BC_ST'
      Origin = 'PRDC_BC_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_BC_FCP_ST: TBCDField
      DisplayLabel = 'Base FCP ST'
      FieldName = 'PRDC_BC_FCP_ST'
      Origin = 'PRDC_BC_FCP_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_VALOR_FCP_ST: TBCDField
      DisplayLabel = 'Valor FCP ST'
      FieldName = 'PRDC_VALOR_FCP_ST'
      Origin = 'PRDC_VALOR_FCP_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_BASE_CUSTO: TStringField
      DisplayLabel = 'Base Custo'
      FieldName = 'PRDC_BASE_CUSTO'
      Origin = 'PRDC_BASE_CUSTO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_DESC_CUSTO: TStringField
      DisplayLabel = 'Tipo Desconto Custo'
      FieldName = 'PRDC_TIPO_DESC_CUSTO'
      Origin = 'PRDC_TIPO_DESC_CUSTO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_DESCONTO_CUSTO: TFMTBCDField
      DisplayLabel = 'DescontoCusto'
      FieldName = 'PRDC_DESCONTO_CUSTO'
      Origin = 'PRDC_DESCONTO_CUSTO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_DESP_CUSTO: TStringField
      DisplayLabel = 'Tipo Despesas Custo'
      FieldName = 'PRDC_TIPO_DESP_CUSTO'
      Origin = 'PRDC_TIPO_DESP_CUSTO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_DESPESAS_CUSTO: TFMTBCDField
      DisplayLabel = 'Despesas Custo'
      FieldName = 'PRDC_DESPESAS_CUSTO'
      Origin = 'PRDC_DESPESAS_CUSTO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_ST_CUSTO: TStringField
      DisplayLabel = 'Tipo St Custo'
      FieldName = 'PRDC_TIPO_ST_CUSTO'
      Origin = 'PRDC_TIPO_ST_CUSTO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_ICMS_ST_CUSTO: TFMTBCDField
      DisplayLabel = 'ICMS ST Custo'
      FieldName = 'PRDC_ICMS_ST_CUSTO'
      Origin = 'PRDC_ICMS_ST_CUSTO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_IPI_CUSTO: TStringField
      DisplayLabel = 'Tipo IPI'
      FieldName = 'PRDC_TIPO_IPI_CUSTO'
      Origin = 'PRDC_TIPO_IPI_CUSTO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_IPI_CUSTO: TFMTBCDField
      DisplayLabel = 'IPI Custo'
      FieldName = 'PRDC_IPI_CUSTO'
      Origin = 'PRDC_IPI_CUSTO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_FCP_CUSTO: TStringField
      DisplayLabel = 'Tipo FCP Custo'
      FieldName = 'PRDC_TIPO_FCP_CUSTO'
      Origin = 'PRDC_TIPO_FCP_CUSTO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_FCP_ST_CUSTO: TFMTBCDField
      DisplayLabel = 'FCP ST Custo'
      FieldName = 'PRDC_FCP_ST_CUSTO'
      Origin = 'PRDC_FCP_ST_CUSTO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_BASE_PRECO: TStringField
      DisplayLabel = 'Base Pre'#231'o'
      FieldName = 'PRDC_BASE_PRECO'
      Origin = 'PRDC_BASE_PRECO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_DESCONTO_PRECO: TFMTBCDField
      DisplayLabel = 'Desconto Pre'#231'o'
      FieldName = 'PRDC_DESCONTO_PRECO'
      Origin = 'PRDC_DESCONTO_PRECO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_IMPOSTOS_PRECO: TFMTBCDField
      DisplayLabel = 'Impostos Pre'#231'o'
      FieldName = 'PRDC_IMPOSTOS_PRECO'
      Origin = 'PRDC_IMPOSTOS_PRECO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_DESPESAS_PRECO: TFMTBCDField
      DisplayLabel = 'Despesas Pre'#231'o'
      FieldName = 'PRDC_DESPESAS_PRECO'
      Origin = 'PRDC_DESPESAS_PRECO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_COMISSAO_VENDA: TFMTBCDField
      DisplayLabel = 'Comiss'#227'o Venda'
      FieldName = 'PRDC_COMISSAO_VENDA'
      Origin = 'PRDC_COMISSAO_VENDA'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_LUCRO_DESEJADO: TFMTBCDField
      DisplayLabel = 'Lucro desejado'
      FieldName = 'PRDC_LUCRO_DESEJADO'
      Origin = 'PRDC_LUCRO_DESEJADO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_CALCULO: TStringField
      DisplayLabel = 'Tipo C'#225'lculo'
      FieldName = 'PRDC_TIPO_CALCULO'
      Origin = 'PRDC_TIPO_CALCULO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_IMPOSTO_CUSTO: TStringField
      DisplayLabel = 'Tipo Imposto Custo'
      FieldName = 'PRDC_TIPO_IMPOSTO_CUSTO'
      Origin = 'PRDC_TIPO_IMPOSTO_CUSTO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_IMPOSTO_CUSTO: TFMTBCDField
      DisplayLabel = 'Imosto Custo'
      FieldName = 'PRDC_IMPOSTO_CUSTO'
      Origin = 'PRDC_IMPOSTO_CUSTO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_ICMS_VENDA: TFMTBCDField
      DisplayLabel = 'Icms Venda'
      FieldName = 'PRDC_ICMS_VENDA'
      Origin = 'PRDC_ICMS_VENDA'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_CASAS_DECIMAIS: TIntegerField
      DisplayLabel = 'Casas Decimais'
      FieldName = 'PRDC_CASAS_DECIMAIS'
      Origin = 'PRDC_CASAS_DECIMAIS'
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_BASE_CUSTO_VALOR: TFMTBCDField
      DisplayLabel = 'Base Custo Valor'
      FieldName = 'PRDC_BASE_CUSTO_VALOR'
      Origin = 'PRDC_BASE_CUSTO_VALOR'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRD_PRECO_VENDA: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Venda Atual'
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRD_USAR_LIGACAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_USAR_LIGACAO'
      Origin = 'PRD_USAR_LIGACAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_MOEDA: TIntegerField
      FieldName = 'PRDC_MOEDA'
      Origin = 'PRDC_MOEDA'
    end
    object fdqryLISTA_PRODUTO_CUSTOMD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'MD_DESCRICAO'
      Origin = 'MD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryLISTA_PRODUTO_CUSTOPDCI_QTDE_RECEBIDA: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Qtde Recebida'
      FieldName = 'PDCI_QTDE_RECEBIDA'
      Origin = 'PDCI_QTDE_RECEBIDA'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPDCI_VALOR_RECEBIDO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PDCI_VALOR_RECEBIDO'
      Origin = 'PDCI_VALOR_RECEBIDO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_CUSTOPRD_UN_VENDA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      ProviderFlags = []
      ReadOnly = True
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPDCI_QTDE_ESTOQUE: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PDCI_QTDE_ESTOQUE'
      Origin = 'PDCI_QTDE_ESTOQUE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRD_PRECO_CUSTO: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Pre'#231'o Custo Produto'
      FieldName = 'PRD_PRECO_CUSTO'
      Origin = 'PRD_PRECO_CUSTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRD_LUCRO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Markup Produto'
      FieldName = 'PRD_LUCRO'
      Origin = 'PRD_LUCRO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_CUSTOPRD_SUBGRUPO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'SubGrupo'
      FieldName = 'PRD_SUBGRUPO'
      Origin = 'PRD_SUBGRUPO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_VARIACAO: TIntegerField
      DisplayLabel = 'Varia'#231#227'o'
      FieldName = 'PRDC_VARIACAO'
      Origin = 'PRDC_VARIACAO'
    end
    object fdqryLISTA_PRODUTO_CUSTOPRV_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o da Varia'#231#227'o'
      FieldName = 'PRV_DESCRICAO'
      Origin = 'PRV_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_DESC_CUSTO_VALOR: TFMTBCDField
      FieldName = 'PRDC_DESC_CUSTO_VALOR'
      Origin = 'PRDC_DESC_CUSTO_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_DESP_CUSTO_VALOR: TFMTBCDField
      FieldName = 'PRDC_DESP_CUSTO_VALOR'
      Origin = 'PRDC_DESP_CUSTO_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_ICMS_ST_CUSTO_VALOR: TFMTBCDField
      FieldName = 'PRDC_ICMS_ST_CUSTO_VALOR'
      Origin = 'PRDC_ICMS_ST_CUSTO_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_IPI_CUSTO_VALOR: TFMTBCDField
      FieldName = 'PRDC_IPI_CUSTO_VALOR'
      Origin = 'PRDC_IPI_CUSTO_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_FCP_ST_CUSTO_VALOR: TFMTBCDField
      FieldName = 'PRDC_FCP_ST_CUSTO_VALOR'
      Origin = 'PRDC_FCP_ST_CUSTO_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_DESC_PRECO_VALOR: TFMTBCDField
      FieldName = 'PRDC_DESC_PRECO_VALOR'
      Origin = 'PRDC_DESC_PRECO_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_IMPOSTO_PRECO_VALOR: TFMTBCDField
      FieldName = 'PRDC_IMPOSTO_PRECO_VALOR'
      Origin = 'PRDC_IMPOSTO_PRECO_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_DESP_PRECO_VALOR: TFMTBCDField
      FieldName = 'PRDC_DESP_PRECO_VALOR'
      Origin = 'PRDC_DESP_PRECO_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_COMISSAO_VENDA_VALOR: TFMTBCDField
      FieldName = 'PRDC_COMISSAO_VENDA_VALOR'
      Origin = 'PRDC_COMISSAO_VENDA_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_LUCRO_VALOR: TFMTBCDField
      FieldName = 'PRDC_LUCRO_VALOR'
      Origin = 'PRDC_LUCRO_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_IMPOSTO_CUSTO_VALOR: TFMTBCDField
      FieldName = 'PRDC_IMPOSTO_CUSTO_VALOR'
      Origin = 'PRDC_IMPOSTO_CUSTO_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_ICMS_VENDA_VALOR: TFMTBCDField
      FieldName = 'PRDC_ICMS_VENDA_VALOR'
      Origin = 'PRDC_ICMS_VENDA_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_ICMS_COMPRA: TFMTBCDField
      FieldName = 'PRDC_ICMS_COMPRA'
      Origin = 'PRDC_ICMS_COMPRA'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_ICMS_COMPRA_VALOR: TFMTBCDField
      FieldName = 'PRDC_ICMS_COMPRA_VALOR'
      Origin = 'PRDC_ICMS_COMPRA_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PIS_COMPRA: TFMTBCDField
      FieldName = 'PRDC_PIS_COMPRA'
      Origin = 'PRDC_PIS_COMPRA'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PIS_COMPRA_VALOR: TFMTBCDField
      FieldName = 'PRDC_PIS_COMPRA_VALOR'
      Origin = 'PRDC_PIS_COMPRA_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PIS_VENDA: TFMTBCDField
      FieldName = 'PRDC_PIS_VENDA'
      Origin = 'PRDC_PIS_VENDA'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PIS_VENDA_VALOR: TFMTBCDField
      FieldName = 'PRDC_PIS_VENDA_VALOR'
      Origin = 'PRDC_PIS_VENDA_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_COFINS_COMPRA: TFMTBCDField
      FieldName = 'PRDC_COFINS_COMPRA'
      Origin = 'PRDC_COFINS_COMPRA'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_COFINS_COMPRA_VALOR: TFMTBCDField
      FieldName = 'PRDC_COFINS_COMPRA_VALOR'
      Origin = 'PRDC_COFINS_COMPRA_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_COFINS_VENDA: TFMTBCDField
      FieldName = 'PRDC_COFINS_VENDA'
      Origin = 'PRDC_COFINS_VENDA'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_COFINS_VENDA_VALOR: TFMTBCDField
      FieldName = 'PRDC_COFINS_VENDA_VALOR'
      Origin = 'PRDC_COFINS_VENDA_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_ICMS_COMPRA: TStringField
      FieldName = 'PRDC_TIPO_ICMS_COMPRA'
      Origin = 'PRDC_TIPO_ICMS_COMPRA'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_PIS_COMPRA: TStringField
      FieldName = 'PRDC_TIPO_PIS_COMPRA'
      Origin = 'PRDC_TIPO_PIS_COMPRA'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_COFINS_COMPRA: TStringField
      FieldName = 'PRDC_TIPO_COFINS_COMPRA'
      Origin = 'PRDC_TIPO_COFINS_COMPRA'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_COMPRA: TFMTBCDField
      FieldName = 'PRDC_PRECO_COMPRA'
      Origin = 'PRDC_PRECO_COMPRA'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_CUSTO_CONTABIL: TFMTBCDField
      FieldName = 'PRDC_CUSTO_CONTABIL'
      Origin = 'PRDC_CUSTO_CONTABIL'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_CUSTO_AQUISICAO: TFMTBCDField
      FieldName = 'PRDC_CUSTO_AQUISICAO'
      Origin = 'PRDC_CUSTO_AQUISICAO'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TOTAL_IMPOSTOS: TFMTBCDField
      FieldName = 'PRDC_TOTAL_IMPOSTOS'
      Origin = 'PRDC_TOTAL_IMPOSTOS'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_BASE_PRECO_VALOR: TFMTBCDField
      FieldName = 'PRDC_BASE_PRECO_VALOR'
      Origin = 'PRDC_BASE_PRECO_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_UF_COMPRA: TStringField
      FieldName = 'PRDC_UF_COMPRA'
      Origin = 'PRDC_UF_COMPRA'
      Size = 2
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_ESTADO_COMPRA: TIntegerField
      FieldName = 'PRDC_ESTADO_COMPRA'
      Origin = 'PRDC_ESTADO_COMPRA'
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_ICMS_ALIQ_ENT: TBCDField
      FieldName = 'PRDC_ICMS_ALIQ_ENT'
      Origin = 'PRDC_ICMS_ALIQ_ENT'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PIS_ALIQ_ENT: TBCDField
      FieldName = 'PRDC_PIS_ALIQ_ENT'
      Origin = 'PRDC_PIS_ALIQ_ENT'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_COFINS_ALIQ_ENT: TBCDField
      FieldName = 'PRDC_COFINS_ALIQ_ENT'
      Origin = 'PRDC_COFINS_ALIQ_ENT'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_ICMS_VENDA: TStringField
      FieldName = 'PRDC_TIPO_ICMS_VENDA'
      Origin = 'PRDC_TIPO_ICMS_VENDA'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_PIS_VENDA: TStringField
      FieldName = 'PRDC_TIPO_PIS_VENDA'
      Origin = 'PRDC_TIPO_PIS_VENDA'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_COFINS_VENDA: TStringField
      FieldName = 'PRDC_TIPO_COFINS_VENDA'
      Origin = 'PRDC_TIPO_COFINS_VENDA'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_IMPOSTOS_PRECO: TStringField
      FieldName = 'PRDC_TIPO_IMPOSTOS_PRECO'
      Origin = 'PRDC_TIPO_IMPOSTOS_PRECO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_DESPESAS_PRECO: TStringField
      FieldName = 'PRDC_TIPO_DESPESAS_PRECO'
      Origin = 'PRDC_TIPO_DESPESAS_PRECO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_COMISSAO_VENDA: TStringField
      FieldName = 'PRDC_TIPO_COMISSAO_VENDA'
      Origin = 'PRDC_TIPO_COMISSAO_VENDA'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_LUCRO_DESEJADO: TStringField
      FieldName = 'PRDC_TIPO_LUCRO_DESEJADO'
      Origin = 'PRDC_TIPO_LUCRO_DESEJADO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_DESCRICAO_CUSTO_1: TStringField
      FieldName = 'PRDC_DESCRICAO_CUSTO_1'
      Origin = 'PRDC_DESCRICAO_CUSTO_1'
      Size = 50
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_CUSTO_1: TStringField
      FieldName = 'PRDC_TIPO_CUSTO_1'
      Origin = 'PRDC_TIPO_CUSTO_1'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_VALOR_CUSTO_1: TFMTBCDField
      FieldName = 'PRDC_VALOR_CUSTO_1'
      Origin = 'PRDC_VALOR_CUSTO_1'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TOTAL_CUSTO_1: TFMTBCDField
      FieldName = 'PRDC_TOTAL_CUSTO_1'
      Origin = 'PRDC_TOTAL_CUSTO_1'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_DESCRICAO_CUSTO_2: TStringField
      FieldName = 'PRDC_DESCRICAO_CUSTO_2'
      Origin = 'PRDC_DESCRICAO_CUSTO_2'
      Size = 50
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_CUSTO_2: TStringField
      FieldName = 'PRDC_TIPO_CUSTO_2'
      Origin = 'PRDC_TIPO_CUSTO_2'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_VALOR_CUSTO_2: TFMTBCDField
      FieldName = 'PRDC_VALOR_CUSTO_2'
      Origin = 'PRDC_VALOR_CUSTO_2'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TOTAL_CUSTO_2: TFMTBCDField
      FieldName = 'PRDC_TOTAL_CUSTO_2'
      Origin = 'PRDC_TOTAL_CUSTO_2'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_DESCRICAO_CUSTO_3: TStringField
      FieldName = 'PRDC_DESCRICAO_CUSTO_3'
      Origin = 'PRDC_DESCRICAO_CUSTO_3'
      Size = 50
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_CUSTO_3: TStringField
      FieldName = 'PRDC_TIPO_CUSTO_3'
      Origin = 'PRDC_TIPO_CUSTO_3'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_VALOR_CUSTO_3: TFMTBCDField
      FieldName = 'PRDC_VALOR_CUSTO_3'
      Origin = 'PRDC_VALOR_CUSTO_3'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TOTAL_CUSTO_3: TFMTBCDField
      FieldName = 'PRDC_TOTAL_CUSTO_3'
      Origin = 'PRDC_TOTAL_CUSTO_3'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_DESCRICAO_VENDA_1: TStringField
      FieldName = 'PRDC_DESCRICAO_VENDA_1'
      Origin = 'PRDC_DESCRICAO_VENDA_1'
      Size = 50
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_VENDA_1: TStringField
      FieldName = 'PRDC_TIPO_VENDA_1'
      Origin = 'PRDC_TIPO_VENDA_1'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_VALOR_VENDA_1: TFMTBCDField
      FieldName = 'PRDC_VALOR_VENDA_1'
      Origin = 'PRDC_VALOR_VENDA_1'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TOTAL_VENDA_1: TFMTBCDField
      FieldName = 'PRDC_TOTAL_VENDA_1'
      Origin = 'PRDC_TOTAL_VENDA_1'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_DESCRICAO_VENDA_2: TStringField
      FieldName = 'PRDC_DESCRICAO_VENDA_2'
      Origin = 'PRDC_DESCRICAO_VENDA_2'
      Size = 50
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_VENDA_2: TStringField
      FieldName = 'PRDC_TIPO_VENDA_2'
      Origin = 'PRDC_TIPO_VENDA_2'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_VALOR_VENDA_2: TFMTBCDField
      FieldName = 'PRDC_VALOR_VENDA_2'
      Origin = 'PRDC_VALOR_VENDA_2'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TOTAL_VENDA_2: TFMTBCDField
      FieldName = 'PRDC_TOTAL_VENDA_2'
      Origin = 'PRDC_TOTAL_VENDA_2'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_DESCRICAO_VENDA_3: TStringField
      FieldName = 'PRDC_DESCRICAO_VENDA_3'
      Origin = 'PRDC_DESCRICAO_VENDA_3'
      Size = 50
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_VENDA_3: TStringField
      FieldName = 'PRDC_TIPO_VENDA_3'
      Origin = 'PRDC_TIPO_VENDA_3'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_VALOR_VENDA_3: TFMTBCDField
      FieldName = 'PRDC_VALOR_VENDA_3'
      Origin = 'PRDC_VALOR_VENDA_3'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TOTAL_VENDA_3: TFMTBCDField
      FieldName = 'PRDC_TOTAL_VENDA_3'
      Origin = 'PRDC_TOTAL_VENDA_3'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_FORMULA_CUSTO_1: TIntegerField
      FieldName = 'PRDC_FORMULA_CUSTO_1'
      Origin = 'PRDC_FORMULA_CUSTO_1'
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_FORMULA_CUSTO_2: TIntegerField
      FieldName = 'PRDC_FORMULA_CUSTO_2'
      Origin = 'PRDC_FORMULA_CUSTO_2'
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_FORMULA_CUSTO_3: TIntegerField
      FieldName = 'PRDC_FORMULA_CUSTO_3'
      Origin = 'PRDC_FORMULA_CUSTO_3'
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_FORMULA_VENDA_1: TIntegerField
      FieldName = 'PRDC_FORMULA_VENDA_1'
      Origin = 'PRDC_FORMULA_VENDA_1'
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_FORMULA_VENDA_2: TIntegerField
      FieldName = 'PRDC_FORMULA_VENDA_2'
      Origin = 'PRDC_FORMULA_VENDA_2'
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_FORMULA_VENDA_3: TIntegerField
      FieldName = 'PRDC_FORMULA_VENDA_3'
      Origin = 'PRDC_FORMULA_VENDA_3'
    end
  end
  object dsLISTA_PRODUTO_CUSTO: TDataSource
    DataSet = fdqryLISTA_PRODUTO_CUSTO
    Left = 504
    Top = 392
  end
  object fdqryLISTA_PAGAMENTO: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoCompra
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_pagamento.pag_id,'
      '    tb_pagamento.pag_empresa,'
      '    tb_pagamento.pag_status,'
      '    tb_pagamento.pag_dt_emissao,'
      '    tb_pagamento.pag_dt_vencimento,'
      '    tb_especie_moeda.esp_descricao,'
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
      
        '   left outer join tb_especie_moeda on (tb_pagamento.pag_especie' +
        '_moeda = tb_especie_moeda.esp_id)'
      'where '
      '   ('
      '      (tb_pagamento.pag_empresa = :pag_empresa)'
      '   and '
      '      (tb_pagamento.pag_origem = :origem)'
      '   and '
      '      (tb_pagamento.pag_id_origem = :id_origem)'
      '   )'
      'order by tb_pagamento.pag_id')
    Left = 296
    Top = 355
    ParamData = <
      item
        Name = 'PAG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORIGEM'
        DataType = ftString
        ParamType = ptInput
        Size = 30
      end
      item
        Name = 'ID_ORIGEM'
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
    object fdqryLISTA_PAGAMENTOESP_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo Documento'
      FieldName = 'ESP_DESCRICAO'
      Origin = 'ESP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
  end
  object dsLISTA_PAGAMENTO: TDataSource
    DataSet = fdqryLISTA_PAGAMENTO
    Left = 296
    Top = 416
  end
  object fdqryIMP_PEDIDO_COMPRA: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoCompra
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_natureza_operacao.nop_descricao,'
      '    tb_pessoa.pes_rsocial_nome,'
      '    tb_pedido_compra.pdc_volume,'
      '    tb_pedido_compra.pdc_id,'
      '    tb_pedido_compra.pdc_peso_bruto,'
      '    tb_pedido_compra.pdc_peso_liquido,'
      '    tb_pedido_compra.pdc_metragem_cubica,'
      '    tb_pedido_compra.pdc_carga_ordem,'
      '    tb_pedido_compra.pdc_status,'
      '    tb_pedido_compra.pdc_natureza_operacao,'
      '    tb_pedido_compra.pdc_dt_emissao,'
      '    tb_pedido_compra.pdc_dt_lancamento,'
      '    tb_pedido_compra.pdc_fornecedor,'
      '    tb_pedido_compra.pdc_usuario,'
      '    tb_pedido_compra.pdc_valor_pedido,'
      '    tb_pedido_compra.pdc_valor_recebido,'
      '    tb_pedido_compra.pdc_dt_envio,'
      '    tb_pedido_compra.pdc_dt_recebimento,'
      '    tb_pedido_compra.pdc_enviado_email,'
      '    tb_pedido_compra.pdc_tipo_frete,'
      '    tb_pedido_compra.pdc_responsavel_pedido,'
      '    tb_pedido_compra.pdc_observacao,'
      '    tb_pedido_compra.pdc_dt_entrega,'
      '    tb_pedido_compra.pdc_valor_desconto,'
      '    tb_pedido_compra.pdc_valor_frete,'
      '    tb_pedido_compra.pdc_valor_despesas,'
      '    tb_pedido_compra.pdc_valor_ipi,'
      '    tb_pedido_compra.pdc_numero_nota,'
      '    tb_pedido_compra.pdc_pedido_forn,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_pessoa.pes_endereco,'
      '    tb_pessoa.pes_complemento,'
      '    tb_pessoa.pes_numero,'
      '    tb_pessoa.pes_bairro,'
      '    tb_pessoa.pes_cep,'
      '    tb_pessoa.pes_telefone,'
      '    tb_pessoa.pes_contato,'
      '    tb_pessoa.pes_cnpj_cpf,'
      '    tb_pessoa.pes_ie_rg,'
      '    tb_usuario.usu_nome,'
      '    tb_cidade.cid_nome,'
      '    tb_estado.est_sigla'
      'from tb_pedido_compra'
      
        '   left outer join tb_natureza_operacao on (tb_pedido_compra.pdc' +
        '_empresa = tb_natureza_operacao.nop_empresa) and (tb_pedido_comp' +
        'ra.pdc_natureza_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_pessoa on (tb_pedido_compra.pdc_fornecedor' +
        ' = tb_pessoa.pes_id)'
      
        '   left outer join tb_cidade on (tb_pessoa.pes_cidade = tb_cidad' +
        'e.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_nota_fiscal on (tb_pedido_compra.pdc_numer' +
        'o_nota = tb_nota_fiscal.nf_id)'
      
        '   left outer join tb_usuario on (tb_pedido_compra.pdc_usuario =' +
        ' tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_pedido_compra.pdc_empresa = :pdc_empresa)'
      '   and '
      '      (tb_pedido_compra.pdc_id = :pdc_id)'
      '   )')
    Left = 849
    Top = 248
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
    object fdqryIMP_PEDIDO_COMPRAPDC_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'PDC_DT_EMISSAO'
      Origin = 'PDC_DT_EMISSAO'
    end
    object fdqryIMP_PEDIDO_COMPRAPDC_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e Hora lan'#231'amento'
      FieldName = 'PDC_DT_LANCAMENTO'
      Origin = 'PDC_DT_LANCAMENTO'
    end
    object fdqryIMP_PEDIDO_COMPRAPDC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PDC_STATUS'
      Origin = 'PDC_STATUS'
      Size = 1
    end
    object fdqryIMP_PEDIDO_COMPRAPDC_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'PDC_USUARIO'
      Origin = 'PDC_USUARIO'
    end
    object fdqryIMP_PEDIDO_COMPRAPDC_DT_ENVIO: TDateField
      DisplayLabel = 'Dt. Envio'
      FieldName = 'PDC_DT_ENVIO'
      Origin = 'PDC_DT_ENVIO'
    end
    object fdqryIMP_PEDIDO_COMPRAPDC_DT_RECEBIMENTO: TDateField
      DisplayLabel = 'Dt. Recebimento'
      FieldName = 'PDC_DT_RECEBIMENTO'
      Origin = 'PDC_DT_RECEBIMENTO'
    end
    object fdqryIMP_PEDIDO_COMPRAPDC_FORNECEDOR: TIntegerField
      DisplayLabel = 'Fornecedor'
      FieldName = 'PDC_FORNECEDOR'
      Origin = 'PDC_FORNECEDOR'
    end
    object fdqryIMP_PEDIDO_COMPRAPDC_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'PDC_VALOR_DESCONTO'
      Origin = 'PDC_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_PEDIDO_COMPRAPDC_VALOR_FRETE: TBCDField
      DisplayLabel = 'Valor Frete'
      FieldName = 'PDC_VALOR_FRETE'
      Origin = 'PDC_VALOR_FRETE'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_PEDIDO_COMPRAPDC_VALOR_DESPESAS: TBCDField
      DisplayLabel = 'Valor Despesas'
      FieldName = 'PDC_VALOR_DESPESAS'
      Origin = 'PDC_VALOR_DESPESAS'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_PEDIDO_COMPRAPDC_VALOR_IPI: TBCDField
      DisplayLabel = 'Valor IPI'
      FieldName = 'PDC_VALOR_IPI'
      Origin = 'PDC_VALOR_IPI'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_PEDIDO_COMPRAPDC_NUMERO_NOTA: TIntegerField
      DisplayLabel = 'N'#250'mero NF'
      DisplayWidth = 12
      FieldName = 'PDC_NUMERO_NOTA'
      Origin = 'PDC_NUMERO_NOTA'
      DisplayFormat = ',0'
    end
    object fdqryIMP_PEDIDO_COMPRANOP_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Natureza Opera'#231#227'o'
      FieldName = 'NOP_DESCRICAO'
      Origin = 'NOP_DESCRICAO'
      Size = 100
    end
    object fdqryIMP_PEDIDO_COMPRAPES_RSOCIAL_NOME: TStringField
      DisplayLabel = 'Nome Fornecedor'
      FieldName = 'PES_RSOCIAL_NOME'
      Origin = 'PES_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryIMP_PEDIDO_COMPRAPDC_NATUREZA_OPERACAO: TIntegerField
      DisplayLabel = 'Nat. Opera'#231#227'o'
      FieldName = 'PDC_NATUREZA_OPERACAO'
      Origin = 'PDC_NATUREZA_OPERACAO'
    end
    object fdqryIMP_PEDIDO_COMPRAPDC_VALOR_PEDIDO: TBCDField
      DisplayLabel = 'Valor Pedido'
      FieldName = 'PDC_VALOR_PEDIDO'
      Origin = 'PDC_VALOR_PEDIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_PEDIDO_COMPRAPDC_ENVIADO_EMAIL: TStringField
      DisplayLabel = 'Enviado Email'
      FieldName = 'PDC_ENVIADO_EMAIL'
      Origin = 'PDC_ENVIADO_EMAIL'
      Size = 1
    end
    object fdqryIMP_PEDIDO_COMPRAPDC_TIPO_FRETE: TStringField
      DisplayLabel = 'Tipo Frete'
      FieldName = 'PDC_TIPO_FRETE'
      Origin = 'PDC_TIPO_FRETE'
      Size = 3
    end
    object fdqryIMP_PEDIDO_COMPRAPDC_RESPONSAVEL_PEDIDO: TStringField
      DisplayLabel = 'Respons'#225'vel'
      FieldName = 'PDC_RESPONSAVEL_PEDIDO'
      Origin = 'PDC_RESPONSAVEL_PEDIDO'
      Size = 50
    end
    object fdqryIMP_PEDIDO_COMPRAPDC_OBSERVACAO: TStringField
      FieldName = 'PDC_OBSERVACAO'
      Origin = 'PDC_OBSERVACAO'
      Size = 2000
    end
    object fdqryIMP_PEDIDO_COMPRAPDC_DT_ENTREGA: TDateField
      DisplayLabel = 'Dt. Entrega'
      FieldName = 'PDC_DT_ENTREGA'
      Origin = 'PDC_DT_ENTREGA'
    end
    object fdqryIMP_PEDIDO_COMPRAPDC_PEDIDO_FORN: TStringField
      DisplayLabel = 'Pedido Fornecedor'
      FieldName = 'PDC_PEDIDO_FORN'
      Origin = 'PDC_PEDIDO_FORN'
    end
    object fdqryIMP_PEDIDO_COMPRANF_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero NF'
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
      DisplayFormat = ',0'
    end
    object fdqryIMP_PEDIDO_COMPRAPDC_VALOR_RECEBIDO: TBCDField
      DisplayLabel = 'Valor Recebido'
      FieldName = 'PDC_VALOR_RECEBIDO'
      Origin = 'PDC_VALOR_RECEBIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_PEDIDO_COMPRAPDC_CARGA_ORDEM: TIntegerField
      DisplayLabel = 'Ordem'
      DisplayWidth = 10
      FieldName = 'PDC_CARGA_ORDEM'
      Origin = 'PDC_CARGA_ORDEM'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryIMP_PEDIDO_COMPRAPDC_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'PDC_PESO_BRUTO'
      Origin = 'PDC_PESO_BRUTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_PEDIDO_COMPRAPDC_PESO_LIQUIDO: TBCDField
      DisplayLabel = 'Peso L'#237'quido'
      FieldName = 'PDC_PESO_LIQUIDO'
      Origin = 'PDC_PESO_LIQUIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_PEDIDO_COMPRAPDC_METRAGEM_CUBICA: TBCDField
      DisplayLabel = 'Metragem C'#250'bica'
      FieldName = 'PDC_METRAGEM_CUBICA'
      Origin = 'PDC_METRAGEM_CUBICA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_PEDIDO_COMPRAPDC_VOLUME: TIntegerField
      DisplayLabel = 'Volume'
      FieldName = 'PDC_VOLUME'
      Origin = 'PDC_VOLUME'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryIMP_PEDIDO_COMPRAPES_ENDERECO: TStringField
      DisplayLabel = 'Endere'#231'o'
      FieldName = 'PES_ENDERECO'
      Origin = 'PES_ENDERECO'
      Size = 100
    end
    object fdqryIMP_PEDIDO_COMPRAPES_COMPLEMENTO: TStringField
      DisplayLabel = 'Complemento'
      FieldName = 'PES_COMPLEMENTO'
      Origin = 'PES_COMPLEMENTO'
    end
    object fdqryIMP_PEDIDO_COMPRAPES_NUMERO: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'PES_NUMERO'
      Origin = 'PES_NUMERO'
      Size = 10
    end
    object fdqryIMP_PEDIDO_COMPRAPES_BAIRRO: TStringField
      DisplayLabel = 'Bairro'
      FieldName = 'PES_BAIRRO'
      Origin = 'PES_BAIRRO'
      Size = 50
    end
    object fdqryIMP_PEDIDO_COMPRAPES_CEP: TStringField
      DisplayLabel = 'CEP'
      FieldName = 'PES_CEP'
      Origin = 'PES_CEP'
      Size = 10
    end
    object fdqryIMP_PEDIDO_COMPRAPES_TELEFONE: TStringField
      DisplayLabel = 'Telefone'
      FieldName = 'PES_TELEFONE'
      Origin = 'PES_TELEFONE'
    end
    object fdqryIMP_PEDIDO_COMPRAPES_CONTATO: TStringField
      DisplayLabel = 'Contato'
      FieldName = 'PES_CONTATO'
      Origin = 'PES_CONTATO'
      Size = 50
    end
    object fdqryIMP_PEDIDO_COMPRACID_NOME: TStringField
      DisplayLabel = 'Cidade'
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      Size = 80
    end
    object fdqryIMP_PEDIDO_COMPRAEST_SIGLA: TStringField
      DisplayLabel = 'UF'
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      Size = 2
    end
    object fdqryIMP_PEDIDO_COMPRAPES_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ / CPF'
      FieldName = 'PES_CNPJ_CPF'
      Origin = 'PES_CNPJ_CPF'
      Size = 14
    end
    object fdqryIMP_PEDIDO_COMPRAPES_IE_RG: TStringField
      DisplayLabel = 'IE / RG'
      FieldName = 'PES_IE_RG'
      Origin = 'PES_IE_RG'
      Size = 18
    end
    object fdqryIMP_PEDIDO_COMPRAUSU_NOME: TStringField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      Size = 80
    end
    object fdqryIMP_PEDIDO_COMPRAPDC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PDC_ID'
      Origin = 'PDC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
  end
  object frxdbdtstIMP_PEDIDO_COMPRA: TfrxDBDataset
    UserName = 'PEDIDO_COMPRA'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PDC_DT_EMISSAO=PDC_DT_EMISSAO'
      'PDC_DT_LANCAMENTO=PDC_DT_LANCAMENTO'
      'PDC_STATUS=PDC_STATUS'
      'PDC_USUARIO=PDC_USUARIO'
      'PDC_DT_ENVIO=PDC_DT_ENVIO'
      'PDC_DT_RECEBIMENTO=PDC_DT_RECEBIMENTO'
      'PDC_FORNECEDOR=PDC_FORNECEDOR'
      'PDC_VALOR_DESCONTO=PDC_VALOR_DESCONTO'
      'PDC_VALOR_FRETE=PDC_VALOR_FRETE'
      'PDC_VALOR_DESPESAS=PDC_VALOR_DESPESAS'
      'PDC_VALOR_IPI=PDC_VALOR_IPI'
      'PDC_NUMERO_NOTA=PDC_NUMERO_NOTA'
      'NOP_DESCRICAO=NOP_DESCRICAO'
      'PES_RSOCIAL_NOME=PES_RSOCIAL_NOME'
      'PDC_NATUREZA_OPERACAO=PDC_NATUREZA_OPERACAO'
      'PDC_VALOR_PEDIDO=PDC_VALOR_PEDIDO'
      'PDC_ENVIADO_EMAIL=PDC_ENVIADO_EMAIL'
      'PDC_TIPO_FRETE=PDC_TIPO_FRETE'
      'PDC_RESPONSAVEL_PEDIDO=PDC_RESPONSAVEL_PEDIDO'
      'PDC_OBSERVACAO=PDC_OBSERVACAO'
      'PDC_DT_ENTREGA=PDC_DT_ENTREGA'
      'PDC_PEDIDO_FORN=PDC_PEDIDO_FORN'
      'NF_NUMERO=NF_NUMERO'
      'PDC_VALOR_RECEBIDO=PDC_VALOR_RECEBIDO'
      'PDC_CARGA_ORDEM=PDC_CARGA_ORDEM'
      'PDC_PESO_BRUTO=PDC_PESO_BRUTO'
      'PDC_PESO_LIQUIDO=PDC_PESO_LIQUIDO'
      'PDC_METRAGEM_CUBICA=PDC_METRAGEM_CUBICA'
      'PDC_VOLUME=PDC_VOLUME'
      'PES_ENDERECO=PES_ENDERECO'
      'PES_COMPLEMENTO=PES_COMPLEMENTO'
      'PES_NUMERO=PES_NUMERO'
      'PES_BAIRRO=PES_BAIRRO'
      'PES_CEP=PES_CEP'
      'PES_TELEFONE=PES_TELEFONE'
      'PES_CONTATO=PES_CONTATO'
      'CID_NOME=CID_NOME'
      'EST_SIGLA=EST_SIGLA'
      'PES_CNPJ_CPF=PES_CNPJ_CPF'
      'PES_IE_RG=PES_IE_RG'
      'USU_NOME=USU_NOME'
      'PDC_ID=PDC_ID')
    DataSet = fdqryIMP_PEDIDO_COMPRA
    BCDToCurrency = False
    DataSetOptions = []
    Left = 848
    Top = 304
  end
  object fdqryLISTA_PRODUTOS: TFDQuery
    OnCalcFields = fdqryLISTA_PRODUTOSCalcFields
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoCompra
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select     '
      '    tb_pedido_compra_item.pdci_produto,'
      
        '    sum(tb_pedido_compra_item.pdci_qtde_recebida) as pdci_quanti' +
        'dade,'
      
        '    sum(tb_pedido_compra_item.pdci_qtde_estoque) as pdci_qtde_es' +
        'toque,'
      '    tb_pedido_compra_item.pdci_fator_conversao,'
      '    tb_pedido_compra_item.pdci_qtde_conversao,'
      '    tb_pedido_compra_item.pdci_unidade,'
      '    tb_produto.prd_codigo,'
      '    tb_produto.prd_descricao,'
      
        '    coalesce(tb_produto.prd_gerar_lote_automatico, '#39'N'#39') as prd_g' +
        'erar_lote_automatico,'
      '    tb_produto.prd_validar_qtde_lote,'
      '    (select'
      
        '        coalesce(sum(coalesce(tb_lote_prod_mov.lmov_quantidade, ' +
        '0)), 0) as Qtde_lote'
      '    from tb_lote_prod_mov'
      
        '       left outer join tb_lote_produto on (tb_lote_prod_mov.lmov' +
        '_lote = tb_lote_produto.lot_id)'
      '    where'
      '          (tb_lote_prod_mov.lmov_empresa = :pdci_empresa)'
      '          and'
      '          (tb_lote_prod_mov.lmov_origem = '#39'COMPRA'#39')'
      '          and'
      
        '          (tb_lote_prod_mov.lmov_id_origem = :pdci_pedido_compra' +
        ')'
      '          and'
      
        '          (tb_lote_produto.lot_produto = tb_pedido_compra_item.p' +
        'dci_produto)'
      '     ) as Qtde_lote     '
      'from tb_pedido_compra_item'
      
        '   left outer join tb_produto on (tb_pedido_compra_item.pdci_pro' +
        'duto = tb_produto.prd_id)'
      
        '   left outer join tb_produto_conf on (tb_pedido_compra_item.pdc' +
        'i_empresa = tb_produto_conf.pc_empresa)'
      'where '
      '   ('
      '      (tb_pedido_compra_item.pdci_empresa = :pdci_empresa)'
      '   and '
      
        '      (tb_pedido_compra_item.pdci_pedido_compra = :pdci_pedido_c' +
        'ompra)'
      '   and '
      '      (tb_produto.prd_controla_lote in ('#39'A'#39', '#39'E'#39'))'
      '   )'
      'group by '
      '    tb_pedido_compra_item.pdci_produto,'
      '    tb_pedido_compra_item.pdci_fator_conversao,'
      '    tb_pedido_compra_item.pdci_qtde_conversao,'
      '    tb_pedido_compra_item.pdci_unidade,'
      '    tb_produto.prd_codigo,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_validar_qtde_lote,'
      '    coalesce(tb_produto.prd_gerar_lote_automatico, '#39'N'#39')'
      'order by tb_produto.prd_descricao')
    Left = 664
    Top = 213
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
    object fdqryLISTA_PRODUTOSPRD_CODIGO: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PRD_CODIGO'
      Origin = 'PRD_CODIGO'
    end
    object fdqryLISTA_PRODUTOSPRD_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_PRODUTOSQTDE_LOTE: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Qtde Lote Lan'#231'ado'
      FieldName = 'QTDE_LOTE'
      Origin = 'QTDE_LOTE'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTOSFC_QTDE_FALTANTE: TCurrencyField
      DisplayLabel = 'Faltante'
      FieldKind = fkInternalCalc
      FieldName = 'FC_QTDE_FALTANTE'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
    end
    object fdqryLISTA_PRODUTOSPRD_VALIDAR_QTDE_LOTE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_VALIDAR_QTDE_LOTE'
      Origin = 'PRD_VALIDAR_QTDE_LOTE'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_PRODUTOSPDCI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'PDCI_PRODUTO'
      Origin = 'PDCI_PRODUTO'
      Required = True
    end
    object fdqryLISTA_PRODUTOSPDCI_QUANTIDADE: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Quantidade'
      FieldName = 'PDCI_QUANTIDADE'
      Origin = 'PDCI_QUANTIDADE'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTOSPDCI_QTDE_ESTOQUE: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Qtde Estoque'
      FieldName = 'PDCI_QTDE_ESTOQUE'
      Origin = 'PDCI_QTDE_ESTOQUE'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTOSPDCI_FATOR_CONVERSAO: TStringField
      DisplayLabel = 'Fator Convers'#227'o'
      FieldName = 'PDCI_FATOR_CONVERSAO'
      Origin = 'PDCI_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryLISTA_PRODUTOSPDCI_QTDE_CONVERSAO: TBCDField
      DisplayLabel = 'Qtde Convers'#227'o'
      FieldName = 'PDCI_QTDE_CONVERSAO'
      Origin = 'PDCI_QTDE_CONVERSAO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
    end
    object fdqryLISTA_PRODUTOSPDCI_UNIDADE: TStringField
      DisplayLabel = 'Unid.'
      FieldName = 'PDCI_UNIDADE'
      Origin = 'PDCI_UNIDADE'
      Size = 6
    end
    object fdqryLISTA_PRODUTOSPRD_GERAR_LOTE_AUTOMATICO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_GERAR_LOTE_AUTOMATICO'
      Origin = 'PRD_GERAR_LOTE_AUTOMATICO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
  end
  object dsLISTA_PRODUTOS: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PRODUTOS
    Left = 664
    Top = 261
  end
  object fdqryLISTA_LOTES: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoCompra
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_lote_prod_mov.*,'
      '    tb_lote_produto.*,'
      '    fornecedor.pes_rsocial_nome as for_nome,'
      '    tb_pessoa.pes_rsocial_nome'
      'from tb_lote_prod_mov'
      
        '   left outer join tb_lote_produto on (tb_lote_prod_mov.lmov_lot' +
        'e = tb_lote_produto.lot_id)'
      
        '   left outer join tb_pessoa fornecedor on (tb_lote_produto.lot_' +
        'fornecedor = fornecedor.pes_id)'
      
        '   left outer join tb_pessoa on (tb_lote_prod_mov.lmov_pessoa = ' +
        'tb_pessoa.pes_id)'
      'where '
      '   ('
      '      (tb_lote_prod_mov.lmov_empresa = :lmov_empresa)'
      '      and'
      '      (tb_lote_prod_mov.lmov_origem = '#39'COMPRA'#39')'
      '      and'
      '      (tb_lote_prod_mov.lmov_id_origem = :lmov_id_origem)'
      '      and'
      '      (tb_lote_produto.lot_produto = :lot_produto)'
      '   )'
      
        'order by tb_lote_prod_mov.lmov_dt_movimento desc, tb_lote_prod_m' +
        'ov.lmov_sequencia desc')
    Left = 664
    Top = 333
    ParamData = <
      item
        Name = 'LMOV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'LMOV_ID_ORIGEM'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'LOT_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_LOTESLMOV_LOTE: TIntegerField
      DisplayLabel = 'Lote'
      FieldName = 'LMOV_LOTE'
      Origin = 'LMOV_LOTE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_LOTESLMOV_SEQUENCIA: TIntegerField
      DisplayLabel = 'Sequencia'
      FieldName = 'LMOV_SEQUENCIA'
      Origin = 'LMOV_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_LOTESLMOV_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'LMOV_EMPRESA'
      Origin = 'LMOV_EMPRESA'
    end
    object fdqryLISTA_LOTESLMOV_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'LMOV_TIPO'
      Origin = 'LMOV_TIPO'
      Size = 3
    end
    object fdqryLISTA_LOTESLMOV_DT_MOVIMENTO: TDateField
      DisplayLabel = 'Dt. Movimento'
      FieldName = 'LMOV_DT_MOVIMENTO'
      Origin = 'LMOV_DT_MOVIMENTO'
    end
    object fdqryLISTA_LOTESLMOV_UN: TStringField
      DisplayLabel = 'Unid.'
      FieldName = 'LMOV_UN'
      Origin = 'LMOV_UN'
      Size = 6
    end
    object fdqryLISTA_LOTESLMOV_FATOR_CONVERSAO: TStringField
      DisplayLabel = 'Fator Convers'#227'o'
      FieldName = 'LMOV_FATOR_CONVERSAO'
      Origin = 'LMOV_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryLISTA_LOTESLMOV_QTDE_CONVERSAO: TBCDField
      DisplayLabel = 'Qtde Convers'#227'o'
      FieldName = 'LMOV_QTDE_CONVERSAO'
      Origin = 'LMOV_QTDE_CONVERSAO'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_LOTESLMOV_QTDE_ESTOQUE: TFMTBCDField
      DisplayLabel = 'Qtde Estoque'
      FieldName = 'LMOV_QTDE_ESTOQUE'
      Origin = 'LMOV_QTDE_ESTOQUE'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_LOTESLMOV_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'LMOV_QUANTIDADE'
      Origin = 'LMOV_QUANTIDADE'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_LOTESLMOV_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'LMOV_ORIGEM'
      Origin = 'LMOV_ORIGEM'
      Size = 10
    end
    object fdqryLISTA_LOTESLMOV_ID_ORIGEM: TIntegerField
      DisplayLabel = 'Id. Origem'
      FieldName = 'LMOV_ID_ORIGEM'
      Origin = 'LMOV_ID_ORIGEM'
    end
    object fdqryLISTA_LOTESLMOV_ORIGEM_ITEM: TIntegerField
      DisplayLabel = 'Origem Item'
      FieldName = 'LMOV_ORIGEM_ITEM'
      Origin = 'LMOV_ORIGEM_ITEM'
    end
    object fdqryLISTA_LOTESLMOV_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'LMOV_USUARIO'
      Origin = 'LMOV_USUARIO'
    end
    object fdqryLISTA_LOTESLMOV_HISTORICO: TStringField
      DisplayLabel = 'Hist'#243'rico'
      FieldName = 'LMOV_HISTORICO'
      Origin = 'LMOV_HISTORICO'
      Size = 100
    end
    object fdqryLISTA_LOTESLMOV_PESSOA: TIntegerField
      DisplayLabel = 'Pessoa'
      FieldName = 'LMOV_PESSOA'
      Origin = 'LMOV_PESSOA'
    end
    object fdqryLISTA_LOTESLOT_ID: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'ID. Lote'
      FieldName = 'LOT_ID'
      Origin = 'LOT_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_LOTESLOT_EMPRESA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'LOT_EMPRESA'
      Origin = 'LOT_EMPRESA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_LOTESLOT_PRODUTO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'ID. Produto'
      FieldName = 'LOT_PRODUTO'
      Origin = 'LOT_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_LOTESLOT_FORNECEDOR: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Fornecedor'
      FieldName = 'LOT_FORNECEDOR'
      Origin = 'LOT_FORNECEDOR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_LOTESLOT_ORIGEM: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Origem'
      FieldName = 'LOT_ORIGEM'
      Origin = 'LOT_ORIGEM'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_LOTESLOT_ID_ORIGEM: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Id. Origem'
      FieldName = 'LOT_ID_ORIGEM'
      Origin = 'LOT_ID_ORIGEM'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_LOTESLOT_USUARIO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'LOT_USUARIO'
      Origin = 'LOT_USUARIO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_LOTESLOT_DT_LANCAMENTO: TSQLTimeStampField
      AutoGenerateValue = arDefault
      FieldName = 'LOT_DT_LANCAMENTO'
      Origin = 'LOT_DT_LANCAMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_LOTESLOT_STATUS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status '
      FieldName = 'LOT_STATUS'
      Origin = 'LOT_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_LOTESLOT_QTDE_ESTOQUE: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Estoque'
      FieldName = 'LOT_QTDE_ESTOQUE'
      Origin = 'LOT_QTDE_ESTOQUE'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_LOTESLOT_LOTE: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Lote'
      FieldName = 'LOT_LOTE'
      Origin = 'LOT_LOTE'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_LOTESLOT_VALIDADE: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Validade'
      FieldName = 'LOT_VALIDADE'
      Origin = 'LOT_VALIDADE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_LOTESFOR_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Fornecedor'
      FieldName = 'FOR_NOME'
      Origin = 'PES_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_LOTESPES_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome Pessoa'
      FieldName = 'PES_RSOCIAL_NOME'
      Origin = 'PES_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_LOTESLMOV_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data hora lan'#231'amento'
      FieldName = 'LMOV_DT_LANCAMENTO'
      Origin = 'LMOV_DT_LANCAMENTO'
    end
    object fdqryLISTA_LOTESLOT_QUARENTENA_ATE: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Quarentena At'#233
      FieldName = 'LOT_QUARENTENA_ATE'
      Origin = 'LOT_QUARENTENA_ATE'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object dsLISTA_LOTES: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_LOTES
    Left = 664
    Top = 397
  end
  object fdbtchmvJSON: TFDBatchMove
    Reader = FDBatchMoveDataSetReader1
    Writer = FDBatchMoveJSONWriter1
    Mappings = <>
    LogFileName = 'Data.log'
    Left = 344
    Top = 520
  end
  object FDBatchMoveJSONWriter1: TFDBatchMoveJSONWriter
    DataDef.Fields = <>
    DataDef.Formatting = Indented
    Left = 472
    Top = 528
  end
  object FDBatchMoveDataSetReader1: TFDBatchMoveDataSetReader
    DataSet = fdqryJSON
    Left = 184
    Top = 520
  end
  object fdqryJSON: TFDQuery
    OnCalcFields = fdqryLISTA_PEDIDO_COMPRA_ITEMCalcFields
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoCompra
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_pedido_compra_item.pdci_empresa,'
      '    tb_pedido_compra_item.pdci_pedido_compra,'
      '    tb_pedido_compra_item.pdci_sequencia,'
      '    tb_pedido_compra_item.pdci_produto,'
      '    tb_pedido_compra_item.pdci_descricao,'
      '    tb_pedido_compra_item.pdci_quantidade,'
      '    tb_pedido_compra_item.pdci_valor_unitario,'
      '    tb_pedido_compra_item.pdci_valor_pedido,'
      '    tb_pedido_compra_item.pdci_unidade,    '
      '    tb_pedido_compra_item.pdci_referencia,'
      '    tb_produto.prd_codigo,'
      
        '    (select first 1 tb_prod_codigo_barras.prdc_cod_barras from t' +
        'b_prod_codigo_barras   '
      
        '        where  (tb_prod_codigo_barras.prdc_produto = tb_produto.' +
        'prd_id)'
      '           and (tb_prod_codigo_barras.prdc_principal =  '#39'S'#39')'
      '     ) as prd_cod_barras,'
      '    tb_empresa.emp_razao_social as pes_rsocial_nome,'
      '    tb_empresa.emp_cnpj as pes_cnpj_cpf'
      'from tb_pedido_compra_item'
      
        '   left outer join tb_empresa on (tb_pedido_compra_item.pdci_emp' +
        'resa = tb_empresa.emp_id)'
      
        '   left outer join tb_produto on (tb_pedido_compra_item.pdci_pro' +
        'duto = tb_produto.prd_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_marca = tb_p' +
        'rod_marca.pmar_id)'
      
        '   left outer join tb_pedido_compra on (tb_pedido_compra_item.pd' +
        'ci_empresa = tb_pedido_compra.pdc_empresa) and (tb_pedido_compra' +
        '_item.pdci_pedido_compra = tb_pedido_compra.pdc_id)    '
      
        '   left outer join tb_pessoa on (tb_pedido_compra.pdc_fornecedor' +
        ' = tb_pessoa.pes_id)'
      'where '
      '   ('
      '      (tb_pedido_compra_item.pdci_empresa = :pdci_empresa)'
      '   and '
      
        '      (tb_pedido_compra_item.pdci_pedido_compra = :pdci_pedido_c' +
        'ompra)'
      '   )'
      'order by tb_pedido_compra_item.pdci_sequencia ')
    Left = 56
    Top = 520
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
    object fdqryJSONPDCI_EMPRESA: TIntegerField
      FieldName = 'PDCI_EMPRESA'
      Origin = 'PDCI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryJSONPDCI_PEDIDO_COMPRA: TIntegerField
      FieldName = 'PDCI_PEDIDO_COMPRA'
      Origin = 'PDCI_PEDIDO_COMPRA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryJSONPDCI_SEQUENCIA: TIntegerField
      FieldName = 'PDCI_SEQUENCIA'
      Origin = 'PDCI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryJSONPDCI_PRODUTO: TIntegerField
      FieldName = 'PDCI_PRODUTO'
      Origin = 'PDCI_PRODUTO'
      Required = True
    end
    object fdqryJSONPDCI_DESCRICAO: TStringField
      FieldName = 'PDCI_DESCRICAO'
      Origin = 'PDCI_DESCRICAO'
      Size = 100
    end
    object fdqryJSONPDCI_QUANTIDADE: TFMTBCDField
      FieldName = 'PDCI_QUANTIDADE'
      Origin = 'PDCI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryJSONPDCI_VALOR_UNITARIO: TFMTBCDField
      FieldName = 'PDCI_VALOR_UNITARIO'
      Origin = 'PDCI_VALOR_UNITARIO'
      Precision = 18
      Size = 10
    end
    object fdqryJSONPDCI_VALOR_PEDIDO: TBCDField
      FieldName = 'PDCI_VALOR_PEDIDO'
      Origin = 'PDCI_VALOR_PEDIDO'
      Precision = 18
    end
    object fdqryJSONPDCI_UNIDADE: TStringField
      FieldName = 'PDCI_UNIDADE'
      Origin = 'PDCI_UNIDADE'
      Size = 6
    end
    object fdqryJSONPDCI_REFERENCIA: TStringField
      FieldName = 'PDCI_REFERENCIA'
      Origin = 'PDCI_REFERENCIA'
    end
    object fdqryJSONPRD_CODIGO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_CODIGO'
      Origin = 'PRD_CODIGO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryJSONPRD_COD_BARRAS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRDC_COD_BARRAS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryJSONPES_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PES_RSOCIAL_NOME'
      Origin = 'PES_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryJSONPES_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PES_CNPJ_CPF'
      Origin = 'PES_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
  end
  object fdqryPESQUISA_PEDIDO_COMPRA_SEM_NOTA: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_pedido_compra.pdc_empresa,'
      '    tb_pedido_compra.pdc_id,'
      '    tb_pedido_compra.pdc_dt_emissao,'
      '    tb_pedido_compra.pdc_dt_lancamento,'
      '    tb_pedido_compra.pdc_status,'
      '    tb_pedido_compra.pdc_fornecedor,'
      '    tb_pessoa.pes_rsocial_nome, tb_pessoa.pes_fantasia_apelido,'
      '    tb_pedido_compra.pdc_natureza_operacao,'
      '    tb_pedido_compra.pdc_usuario,'
      '    tb_pedido_compra.pdc_valor_pedido,'
      '    tb_pedido_compra.pdc_dt_envio,'
      '    tb_pedido_compra.pdc_dt_recebimento,'
      '    tb_pedido_compra.pdc_enviado_email'
      'from tb_pedido_compra'
      
        'left join tb_nota_fiscal on tb_nota_fiscal.nf_empresa = tb_pedid' +
        'o_Compra.pdc_empresa and tb_nota_fiscal.nf_pedido_compra = tb_pe' +
        'dido_compra.pdc_id'
      
        'inner join tb_pessoa on tb_pessoa.pes_id = tb_pedido_compra.pdc_' +
        'fornecedor'
      'where '
      '   ('
      '      (tb_pedido_compra.pdc_empresa = :pdc_empresa)'
      '   and '
      '      (tb_nota_fiscal.nf_pedido_compra is null)'
      '   )')
    Left = 848
    Top = 488
    ParamData = <
      item
        Name = 'PDC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_PEDIDO_COMPRA_SEM_NOTAPDC_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'PDC_EMPRESA'
      Origin = 'PDC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_PEDIDO_COMPRA_SEM_NOTAPDC_ID: TIntegerField
      DisplayLabel = 'Pedido Compra'
      FieldName = 'PDC_ID'
      Origin = 'PDC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_PEDIDO_COMPRA_SEM_NOTAPDC_DT_EMISSAO: TDateField
      DisplayLabel = 'Emiss'#227'o'
      FieldName = 'PDC_DT_EMISSAO'
      Origin = 'PDC_DT_EMISSAO'
    end
    object fdqryPESQUISA_PEDIDO_COMPRA_SEM_NOTAPDC_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Lan'#231'amento'
      FieldName = 'PDC_DT_LANCAMENTO'
      Origin = 'PDC_DT_LANCAMENTO'
    end
    object fdqryPESQUISA_PEDIDO_COMPRA_SEM_NOTAPDC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PDC_STATUS'
      Origin = 'PDC_STATUS'
      Size = 1
    end
    object fdqryPESQUISA_PEDIDO_COMPRA_SEM_NOTAPDC_FORNECEDOR: TIntegerField
      DisplayLabel = 'Fornecedor'
      FieldName = 'PDC_FORNECEDOR'
      Origin = 'PDC_FORNECEDOR'
    end
    object fdqryPESQUISA_PEDIDO_COMPRA_SEM_NOTAPES_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Fornecedor'
      FieldName = 'PES_RSOCIAL_NOME'
      Origin = 'PES_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryPESQUISA_PEDIDO_COMPRA_SEM_NOTAPES_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Fantasia Fornecedor'
      FieldName = 'PES_FANTASIA_APELIDO'
      Origin = 'PES_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryPESQUISA_PEDIDO_COMPRA_SEM_NOTAPDC_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'PDC_USUARIO'
      Origin = 'PDC_USUARIO'
    end
    object fdqryPESQUISA_PEDIDO_COMPRA_SEM_NOTAPDC_VALOR_PEDIDO: TBCDField
      DisplayLabel = 'Valor Pedido'
      FieldName = 'PDC_VALOR_PEDIDO'
      Origin = 'PDC_VALOR_PEDIDO'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_PEDIDO_COMPRA_SEM_NOTAPDC_DT_ENVIO: TDateField
      DisplayLabel = 'Data Envio email'
      FieldName = 'PDC_DT_ENVIO'
      Origin = 'PDC_DT_ENVIO'
    end
    object fdqryPESQUISA_PEDIDO_COMPRA_SEM_NOTAPDC_DT_RECEBIMENTO: TDateField
      DisplayLabel = 'Data Recebimento'
      FieldName = 'PDC_DT_RECEBIMENTO'
      Origin = 'PDC_DT_RECEBIMENTO'
    end
    object fdqryPESQUISA_PEDIDO_COMPRA_SEM_NOTAPDC_ENVIADO_EMAIL: TStringField
      DisplayLabel = 'Email Enviado'
      FieldName = 'PDC_ENVIADO_EMAIL'
      Origin = 'PDC_ENVIADO_EMAIL'
      Size = 1
    end
    object fdqryPESQUISA_PEDIDO_COMPRA_SEM_NOTAPDC_NATUREZA_OPERACAO: TIntegerField
      DisplayLabel = 'Natureza Opera'#231#227'o'
      FieldName = 'PDC_NATUREZA_OPERACAO'
      Origin = 'PDC_NATUREZA_OPERACAO'
    end
  end
  object fdqryTB_PED_COMPRA_TRANSF: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoCompra
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select *'
      'from tb_pedido_compra'
      'where '
      '   ('
      '      (tb_pedido_compra.pdc_empresa = :pdc_empresa)'
      '   and '
      '      (tb_pedido_compra.pdc_id = :pdc_id)'
      '   )')
    Left = 1064
    Top = 72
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
    object fdqryTB_PED_COMPRA_TRANSFPDC_EMPRESA: TIntegerField
      FieldName = 'PDC_EMPRESA'
      Origin = 'PDC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_ID: TIntegerField
      FieldName = 'PDC_ID'
      Origin = 'PDC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_STATUS: TStringField
      FieldName = 'PDC_STATUS'
      Origin = 'PDC_STATUS'
      Size = 1
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_NATUREZA_OPERACAO: TIntegerField
      FieldName = 'PDC_NATUREZA_OPERACAO'
      Origin = 'PDC_NATUREZA_OPERACAO'
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_DT_EMISSAO: TDateField
      FieldName = 'PDC_DT_EMISSAO'
      Origin = 'PDC_DT_EMISSAO'
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'PDC_DT_LANCAMENTO'
      Origin = 'PDC_DT_LANCAMENTO'
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_FORNECEDOR: TIntegerField
      FieldName = 'PDC_FORNECEDOR'
      Origin = 'PDC_FORNECEDOR'
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_USUARIO: TIntegerField
      FieldName = 'PDC_USUARIO'
      Origin = 'PDC_USUARIO'
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_VALOR_PEDIDO: TBCDField
      FieldName = 'PDC_VALOR_PEDIDO'
      Origin = 'PDC_VALOR_PEDIDO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_VALOR_RECEBIDO: TBCDField
      FieldName = 'PDC_VALOR_RECEBIDO'
      Origin = 'PDC_VALOR_RECEBIDO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_DT_ENVIO: TDateField
      FieldName = 'PDC_DT_ENVIO'
      Origin = 'PDC_DT_ENVIO'
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_DT_RECEBIMENTO: TDateField
      FieldName = 'PDC_DT_RECEBIMENTO'
      Origin = 'PDC_DT_RECEBIMENTO'
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_ENVIADO_EMAIL: TStringField
      FieldName = 'PDC_ENVIADO_EMAIL'
      Origin = 'PDC_ENVIADO_EMAIL'
      Size = 1
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_TIPO_FRETE: TStringField
      FieldName = 'PDC_TIPO_FRETE'
      Origin = 'PDC_TIPO_FRETE'
      Size = 3
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_RESPONSAVEL_PEDIDO: TStringField
      FieldName = 'PDC_RESPONSAVEL_PEDIDO'
      Origin = 'PDC_RESPONSAVEL_PEDIDO'
      Size = 50
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_OBSERVACAO: TStringField
      FieldName = 'PDC_OBSERVACAO'
      Origin = 'PDC_OBSERVACAO'
      Size = 2000
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_DT_ENTREGA: TDateField
      FieldName = 'PDC_DT_ENTREGA'
      Origin = 'PDC_DT_ENTREGA'
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_VALOR_DESCONTO: TBCDField
      FieldName = 'PDC_VALOR_DESCONTO'
      Origin = 'PDC_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_VALOR_FRETE: TBCDField
      FieldName = 'PDC_VALOR_FRETE'
      Origin = 'PDC_VALOR_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_VALOR_DESPESAS: TBCDField
      FieldName = 'PDC_VALOR_DESPESAS'
      Origin = 'PDC_VALOR_DESPESAS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_VALOR_IPI: TBCDField
      FieldName = 'PDC_VALOR_IPI'
      Origin = 'PDC_VALOR_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_NOTA_FISCAL: TIntegerField
      FieldName = 'PDC_NOTA_FISCAL'
      Origin = 'PDC_NOTA_FISCAL'
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_NUMERO_NOTA: TIntegerField
      FieldName = 'PDC_NUMERO_NOTA'
      Origin = 'PDC_NUMERO_NOTA'
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_PEDIDO_FORN: TStringField
      FieldName = 'PDC_PEDIDO_FORN'
      Origin = 'PDC_PEDIDO_FORN'
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_GERA_FINANCEIRO: TStringField
      FieldName = 'PDC_GERA_FINANCEIRO'
      Origin = 'PDC_GERA_FINANCEIRO'
      Size = 1
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_CUSTO_ADICIONAL: TBCDField
      FieldName = 'PDC_CUSTO_ADICIONAL'
      Origin = 'PDC_CUSTO_ADICIONAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_CUSTO_TOTAL: TBCDField
      FieldName = 'PDC_CUSTO_TOTAL'
      Origin = 'PDC_CUSTO_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_CONTA_DEBITO: TIntegerField
      FieldName = 'PDC_CONTA_DEBITO'
      Origin = 'PDC_CONTA_DEBITO'
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_CONTA_CREDITO: TIntegerField
      FieldName = 'PDC_CONTA_CREDITO'
      Origin = 'PDC_CONTA_CREDITO'
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_CARGA: TIntegerField
      FieldName = 'PDC_CARGA'
      Origin = 'PDC_CARGA'
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_CARGA_ORDEM: TIntegerField
      FieldName = 'PDC_CARGA_ORDEM'
      Origin = 'PDC_CARGA_ORDEM'
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_SELECIONADO: TStringField
      FieldName = 'PDC_SELECIONADO'
      Origin = 'PDC_SELECIONADO'
      Size = 1
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_PESO_BRUTO: TBCDField
      FieldName = 'PDC_PESO_BRUTO'
      Origin = 'PDC_PESO_BRUTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_PESO_LIQUIDO: TBCDField
      FieldName = 'PDC_PESO_LIQUIDO'
      Origin = 'PDC_PESO_LIQUIDO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_METRAGEM_CUBICA: TBCDField
      FieldName = 'PDC_METRAGEM_CUBICA'
      Origin = 'PDC_METRAGEM_CUBICA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_VOLUME: TIntegerField
      FieldName = 'PDC_VOLUME'
      Origin = 'PDC_VOLUME'
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_ATUALIZAR_CUSTO: TStringField
      FieldName = 'PDC_ATUALIZAR_CUSTO'
      Origin = 'PDC_ATUALIZAR_CUSTO'
      Size = 1
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_TIPO_PRECO: TStringField
      FieldName = 'PDC_TIPO_PRECO'
      Origin = 'PDC_TIPO_PRECO'
      Size = 1
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_LOTE_PRODUCAO: TIntegerField
      FieldName = 'PDC_LOTE_PRODUCAO'
      Origin = 'PDC_LOTE_PRODUCAO'
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_DESMEMBRAR: TStringField
      FieldName = 'PDC_DESMEMBRAR'
      Origin = 'PDC_DESMEMBRAR'
      Size = 1
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_CAMINHO_JSON: TStringField
      FieldName = 'PDC_CAMINHO_JSON'
      Origin = 'PDC_CAMINHO_JSON'
      Size = 255
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_LOCAL_ESTOQUE: TIntegerField
      FieldName = 'PDC_LOCAL_ESTOQUE'
      Origin = 'PDC_LOCAL_ESTOQUE'
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_COTACAO: TIntegerField
      FieldName = 'PDC_COTACAO'
      Origin = 'PDC_COTACAO'
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_MOVIMENTA_ESTOQUE: TStringField
      FieldName = 'PDC_MOVIMENTA_ESTOQUE'
      Origin = 'PDC_MOVIMENTA_ESTOQUE'
      Size = 1
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_ORIGEM: TStringField
      FieldName = 'PDC_ORIGEM'
      Origin = 'PDC_ORIGEM'
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_VENDEDOR: TIntegerField
      FieldName = 'PDC_VENDEDOR'
      Origin = 'PDC_VENDEDOR'
    end
    object fdqryTB_PED_COMPRA_TRANSFPDC_ID_ORIGEM: TIntegerField
      FieldName = 'PDC_ID_ORIGEM'
      Origin = 'PDC_ID_ORIGEM'
    end
  end
  object fdqryTB_PED_COMPRA_ITEM_TRANSF: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoCompra
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_pedido_compra_item.* '
      'from tb_pedido_compra_item'
      'where '
      '   ('
      '      (tb_pedido_compra_item.pdci_empresa = :pdci_empresa)'
      '   and '
      
        '      (tb_pedido_compra_item.pdci_pedido_compra = :pdci_pedido_c' +
        'ompra)'
      '   )')
    Left = 1064
    Top = 128
    ParamData = <
      item
        Name = 'PDCI_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
      end
      item
        Name = 'PDCI_PEDIDO_COMPRA'
        DataType = ftLargeint
        ParamType = ptInput
      end>
    object fdqryTB_PED_COMPRA_ITEM_TRANSFPDCI_EMPRESA: TIntegerField
      FieldName = 'PDCI_EMPRESA'
      Origin = 'PDCI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PED_COMPRA_ITEM_TRANSFPDCI_PEDIDO_COMPRA: TIntegerField
      FieldName = 'PDCI_PEDIDO_COMPRA'
      Origin = 'PDCI_PEDIDO_COMPRA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PED_COMPRA_ITEM_TRANSFPDCI_SEQUENCIA: TIntegerField
      FieldName = 'PDCI_SEQUENCIA'
      Origin = 'PDCI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PED_COMPRA_ITEM_TRANSFPDCI_PRODUTO: TIntegerField
      FieldName = 'PDCI_PRODUTO'
      Origin = 'PDCI_PRODUTO'
      Required = True
    end
    object fdqryTB_PED_COMPRA_ITEM_TRANSFPDCI_DESCRICAO: TStringField
      FieldName = 'PDCI_DESCRICAO'
      Origin = 'PDCI_DESCRICAO'
      Size = 100
    end
    object fdqryTB_PED_COMPRA_ITEM_TRANSFPDCI_QUANTIDADE: TFMTBCDField
      FieldName = 'PDCI_QUANTIDADE'
      Origin = 'PDCI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PED_COMPRA_ITEM_TRANSFPDCI_VALOR_UNITARIO: TFMTBCDField
      FieldName = 'PDCI_VALOR_UNITARIO'
      Origin = 'PDCI_VALOR_UNITARIO'
      Precision = 18
      Size = 10
    end
    object fdqryTB_PED_COMPRA_ITEM_TRANSFPDCI_VALOR_PEDIDO: TBCDField
      FieldName = 'PDCI_VALOR_PEDIDO'
      Origin = 'PDCI_VALOR_PEDIDO'
      Precision = 18
    end
    object fdqryTB_PED_COMPRA_ITEM_TRANSFPDCI_UNIDADE: TStringField
      FieldName = 'PDCI_UNIDADE'
      Origin = 'PDCI_UNIDADE'
      Size = 6
    end
    object fdqryTB_PED_COMPRA_ITEM_TRANSFPDCI_VALOR_UN_RECEBIDO: TFMTBCDField
      FieldName = 'PDCI_VALOR_UN_RECEBIDO'
      Origin = 'PDCI_VALOR_UN_RECEBIDO'
      Precision = 18
      Size = 10
    end
    object fdqryTB_PED_COMPRA_ITEM_TRANSFPDCI_VALOR_RECEBIDO: TBCDField
      FieldName = 'PDCI_VALOR_RECEBIDO'
      Origin = 'PDCI_VALOR_RECEBIDO'
      Precision = 18
    end
    object fdqryTB_PED_COMPRA_ITEM_TRANSFPDCI_QTDE_RECEBIDA: TFMTBCDField
      FieldName = 'PDCI_QTDE_RECEBIDA'
      Origin = 'PDCI_QTDE_RECEBIDA'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PED_COMPRA_ITEM_TRANSFPDCI_STATUS: TStringField
      FieldName = 'PDCI_STATUS'
      Origin = 'PDCI_STATUS'
      Size = 1
    end
    object fdqryTB_PED_COMPRA_ITEM_TRANSFPDCI_REFERENCIA: TStringField
      FieldName = 'PDCI_REFERENCIA'
      Origin = 'PDCI_REFERENCIA'
    end
    object fdqryTB_PED_COMPRA_ITEM_TRANSFPDCI_QTDE_ESTOQUE: TFMTBCDField
      FieldName = 'PDCI_QTDE_ESTOQUE'
      Origin = 'PDCI_QTDE_ESTOQUE'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PED_COMPRA_ITEM_TRANSFPDCI_TIPO_PRODUTO: TStringField
      FieldName = 'PDCI_TIPO_PRODUTO'
      Origin = 'PDCI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryTB_PED_COMPRA_ITEM_TRANSFPDCI_CAIXA_MASTER: TBCDField
      FieldName = 'PDCI_CAIXA_MASTER'
      Origin = 'PDCI_CAIXA_MASTER'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PED_COMPRA_ITEM_TRANSFPDCI_VALOR_IPI: TBCDField
      FieldName = 'PDCI_VALOR_IPI'
      Origin = 'PDCI_VALOR_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PED_COMPRA_ITEM_TRANSFPDCI_VALOR_ST: TBCDField
      FieldName = 'PDCI_VALOR_ST'
      Origin = 'PDCI_VALOR_ST'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PED_COMPRA_ITEM_TRANSFPDCI_FATOR_CONVERSAO: TStringField
      FieldName = 'PDCI_FATOR_CONVERSAO'
      Origin = 'PDCI_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryTB_PED_COMPRA_ITEM_TRANSFPDCI_QTDE_CONVERSAO: TBCDField
      FieldName = 'PDCI_QTDE_CONVERSAO'
      Origin = 'PDCI_QTDE_CONVERSAO'
      Precision = 18
    end
    object fdqryTB_PED_COMPRA_ITEM_TRANSFPDCI_OBSERVACAO: TStringField
      FieldName = 'PDCI_OBSERVACAO'
      Origin = 'PDCI_OBSERVACAO'
      Size = 2000
    end
    object fdqryTB_PED_COMPRA_ITEM_TRANSFPDCI_VOLUME: TIntegerField
      FieldName = 'PDCI_VOLUME'
      Origin = 'PDCI_VOLUME'
    end
    object fdqryTB_PED_COMPRA_ITEM_TRANSFPDCI_FATOR_VOLUME: TStringField
      FieldName = 'PDCI_FATOR_VOLUME'
      Origin = 'PDCI_FATOR_VOLUME'
      Size = 1
    end
    object fdqryTB_PED_COMPRA_ITEM_TRANSFPDCI_VOLUME_ITEM: TIntegerField
      FieldName = 'PDCI_VOLUME_ITEM'
      Origin = 'PDCI_VOLUME_ITEM'
    end
    object fdqryTB_PED_COMPRA_ITEM_TRANSFPDCI_PESO_LIQUIDO: TBCDField
      FieldName = 'PDCI_PESO_LIQUIDO'
      Origin = 'PDCI_PESO_LIQUIDO'
      Precision = 18
    end
    object fdqryTB_PED_COMPRA_ITEM_TRANSFPDCI_PESO_BRUTO: TBCDField
      FieldName = 'PDCI_PESO_BRUTO'
      Origin = 'PDCI_PESO_BRUTO'
      Precision = 18
    end
    object fdqryTB_PED_COMPRA_ITEM_TRANSFPDCI_METRAGEM: TBCDField
      FieldName = 'PDCI_METRAGEM'
      Origin = 'PDCI_METRAGEM'
      Precision = 18
    end
    object fdqryTB_PED_COMPRA_ITEM_TRANSFPDCI_ULTIMO_CUSTO: TBCDField
      FieldName = 'PDCI_ULTIMO_CUSTO'
      Origin = 'PDCI_ULTIMO_CUSTO'
      Precision = 18
    end
    object fdqryTB_PED_COMPRA_ITEM_TRANSFPDCI_CUSTO_ATUAL: TBCDField
      FieldName = 'PDCI_CUSTO_ATUAL'
      Origin = 'PDCI_CUSTO_ATUAL'
      Precision = 18
    end
    object fdqryTB_PED_COMPRA_ITEM_TRANSFPDCI_ESTOQUE: TFMTBCDField
      FieldName = 'PDCI_ESTOQUE'
      Origin = 'PDCI_ESTOQUE'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PED_COMPRA_ITEM_TRANSFPDCI_MINIMO: TFMTBCDField
      FieldName = 'PDCI_MINIMO'
      Origin = 'PDCI_MINIMO'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PED_COMPRA_ITEM_TRANSFPDCI_DESCONTO: TBCDField
      FieldName = 'PDCI_DESCONTO'
      Origin = 'PDCI_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PED_COMPRA_ITEM_TRANSFPDCI_VARIACAO: TIntegerField
      FieldName = 'PDCI_VARIACAO'
      Origin = 'PDCI_VARIACAO'
    end
  end
  object fdqryPESQUISA_PEDIDO_COMPRA: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoCompra
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_natureza_operacao.nop_descricao,'
      '    tb_pessoa.pes_rsocial_nome,'
      '    tb_pessoa.pes_email,'
      '    tb_pessoa.pes_bairro,'
      '    tb_cidade.cid_nome,'
      '    tb_estado.est_sigla,'
      '    tb_pedido_compra.*,'
      '    tb_nota_fiscal.nf_numero'
      'from tb_pedido_compra'
      
        '   left outer join tb_natureza_operacao on (tb_pedido_compra.pdc' +
        '_empresa = tb_natureza_operacao.nop_empresa) and (tb_pedido_comp' +
        'ra.pdc_natureza_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_pessoa on (tb_pedido_compra.pdc_fornecedor' +
        ' = tb_pessoa.pes_id)'
      
        '   left outer join tb_cidade on tb_cidade.cid_id = tb_pessoa.pes' +
        '_cidade'
      
        '   left outer join tb_estado on tb_estado.est_id = tb_cidade.cid' +
        '_estado'
      
        '   left outer join tb_nota_fiscal on (tb_pedido_compra.pdc_empre' +
        'sa = tb_nota_fiscal.nf_empresa and  tb_pedido_compra.pdc_nota_fi' +
        'scal = tb_nota_fiscal.nf_id)'
      'where '
      '   ('
      '      (tb_pedido_compra.pdc_empresa = :pdc_empresa)'
      '   and '
      '      (tb_pedido_compra.pdc_status = '#39'A'#39')'
      '   )'
      'order by tb_pedido_compra.pdc_id desc')
    Left = 1064
    Top = 200
    ParamData = <
      item
        Name = 'PDC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'PDC_EMPRESA'
      Origin = 'PDC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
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
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e Hora lan'#231'amento'
      FieldName = 'PDC_DT_LANCAMENTO'
      Origin = 'PDC_DT_LANCAMENTO'
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PDC_STATUS'
      Origin = 'PDC_STATUS'
      Size = 1
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'PDC_USUARIO'
      Origin = 'PDC_USUARIO'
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
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_FORNECEDOR: TIntegerField
      DisplayLabel = 'Fornecedor'
      FieldName = 'PDC_FORNECEDOR'
      Origin = 'PDC_FORNECEDOR'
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
    object fdqryPESQUISA_PEDIDO_COMPRANOP_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Natureza Opera'#231#227'o'
      FieldName = 'NOP_DESCRICAO'
      Origin = 'NOP_DESCRICAO'
      Size = 100
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPES_RSOCIAL_NOME: TStringField
      DisplayLabel = 'Nome Fornecedor'
      FieldName = 'PES_RSOCIAL_NOME'
      Origin = 'PES_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_NATUREZA_OPERACAO: TIntegerField
      DisplayLabel = 'Nat. Opera'#231#227'o'
      FieldName = 'PDC_NATUREZA_OPERACAO'
      Origin = 'PDC_NATUREZA_OPERACAO'
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_VALOR_PEDIDO: TBCDField
      DisplayLabel = 'Valor Pedido'
      FieldName = 'PDC_VALOR_PEDIDO'
      Origin = 'PDC_VALOR_PEDIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_ENVIADO_EMAIL: TStringField
      DisplayLabel = 'Enviado Email'
      FieldName = 'PDC_ENVIADO_EMAIL'
      Origin = 'PDC_ENVIADO_EMAIL'
      Size = 1
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_TIPO_FRETE: TStringField
      DisplayLabel = 'Tipo Frete'
      FieldName = 'PDC_TIPO_FRETE'
      Origin = 'PDC_TIPO_FRETE'
      Size = 3
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_RESPONSAVEL_PEDIDO: TStringField
      DisplayLabel = 'Respons'#225'vel'
      FieldName = 'PDC_RESPONSAVEL_PEDIDO'
      Origin = 'PDC_RESPONSAVEL_PEDIDO'
      Size = 50
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'PDC_OBSERVACAO'
      Origin = 'PDC_OBSERVACAO'
      Size = 2000
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_DT_ENTREGA: TDateField
      DisplayLabel = 'Dt. Entrega'
      FieldName = 'PDC_DT_ENTREGA'
      Origin = 'PDC_DT_ENTREGA'
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_PEDIDO_FORN: TStringField
      DisplayLabel = 'Pedido Fornecedor'
      FieldName = 'PDC_PEDIDO_FORN'
      Origin = 'PDC_PEDIDO_FORN'
    end
    object fdqryPESQUISA_PEDIDO_COMPRANF_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero NF'
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
      DisplayFormat = ',0'
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'PDC_PESO_BRUTO'
      Origin = 'PDC_PESO_BRUTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_PESO_LIQUIDO: TBCDField
      DisplayLabel = 'Peso L'#237'quido'
      FieldName = 'PDC_PESO_LIQUIDO'
      Origin = 'PDC_PESO_LIQUIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_METRAGEM_CUBICA: TBCDField
      DisplayLabel = 'Mt. C'#250'bica'
      FieldName = 'PDC_METRAGEM_CUBICA'
      Origin = 'PDC_METRAGEM_CUBICA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_VOLUME: TIntegerField
      DisplayLabel = 'Volumes'
      FieldName = 'PDC_VOLUME'
      Origin = 'PDC_VOLUME'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_VALOR_RECEBIDO: TBCDField
      DisplayLabel = 'Valor Recebido'
      FieldName = 'PDC_VALOR_RECEBIDO'
      Origin = 'PDC_VALOR_RECEBIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_LOTE_PRODUCAO: TIntegerField
      DisplayLabel = 'Lote Produ'#231#227'o'
      FieldName = 'PDC_LOTE_PRODUCAO'
      Origin = 'PDC_LOTE_PRODUCAO'
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_DESMEMBRAR: TStringField
      DisplayLabel = 'Desmembr'#225'vel'
      FieldName = 'PDC_DESMEMBRAR'
      Origin = 'PDC_DESMEMBRAR'
      Size = 1
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_COTACAO: TIntegerField
      DisplayLabel = 'Cota'#231#227'o'
      FieldName = 'PDC_COTACAO'
      Origin = 'PDC_COTACAO'
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPES_EMAIL: TStringField
      DisplayLabel = 'Email'
      FieldName = 'PES_EMAIL'
      Origin = 'PES_EMAIL'
      Size = 50
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_NOTA_FISCAL: TIntegerField
      DisplayLabel = 'id Nota Fiscal'
      FieldName = 'PDC_NOTA_FISCAL'
      Origin = 'PDC_NOTA_FISCAL'
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_GERA_FINANCEIRO: TStringField
      DisplayLabel = 'Gera Financeiro'
      FieldName = 'PDC_GERA_FINANCEIRO'
      Origin = 'PDC_GERA_FINANCEIRO'
      Size = 1
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_CUSTO_ADICIONAL: TBCDField
      DisplayLabel = 'Custo Adicional'
      FieldName = 'PDC_CUSTO_ADICIONAL'
      Origin = 'PDC_CUSTO_ADICIONAL'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_CUSTO_TOTAL: TBCDField
      DisplayLabel = 'Custo Total'
      FieldName = 'PDC_CUSTO_TOTAL'
      Origin = 'PDC_CUSTO_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_CONTA_DEBITO: TIntegerField
      DisplayLabel = 'Conta D'#233'bito'
      FieldName = 'PDC_CONTA_DEBITO'
      Origin = 'PDC_CONTA_DEBITO'
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_CONTA_CREDITO: TIntegerField
      DisplayLabel = 'Conta Cr'#233'dito'
      FieldName = 'PDC_CONTA_CREDITO'
      Origin = 'PDC_CONTA_CREDITO'
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_CARGA: TIntegerField
      DisplayLabel = 'Carga'
      FieldName = 'PDC_CARGA'
      Origin = 'PDC_CARGA'
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_CARGA_ORDEM: TIntegerField
      DisplayLabel = 'Carga Ordem'
      FieldName = 'PDC_CARGA_ORDEM'
      Origin = 'PDC_CARGA_ORDEM'
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_SELECIONADO: TStringField
      DisplayLabel = 'Selecionado'
      FieldName = 'PDC_SELECIONADO'
      Origin = 'PDC_SELECIONADO'
      Size = 1
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_ATUALIZAR_CUSTO: TStringField
      DisplayLabel = 'Atualizar Custo'
      FieldName = 'PDC_ATUALIZAR_CUSTO'
      Origin = 'PDC_ATUALIZAR_CUSTO'
      Size = 1
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_TIPO_PRECO: TStringField
      DisplayLabel = 'Tipo Pre'#231'o'
      FieldName = 'PDC_TIPO_PRECO'
      Origin = 'PDC_TIPO_PRECO'
      Size = 1
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_CAMINHO_JSON: TStringField
      DisplayLabel = 'Caminho JSON'
      FieldName = 'PDC_CAMINHO_JSON'
      Origin = 'PDC_CAMINHO_JSON'
      Size = 255
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_LOCAL_ESTOQUE: TIntegerField
      DisplayLabel = 'Local Estoque'
      FieldName = 'PDC_LOCAL_ESTOQUE'
      Origin = 'PDC_LOCAL_ESTOQUE'
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPES_BAIRRO: TStringField
      DisplayLabel = 'Bairro'
      FieldName = 'PES_BAIRRO'
      Origin = 'PES_BAIRRO'
      Size = 50
    end
    object fdqryPESQUISA_PEDIDO_COMPRACID_NOME: TStringField
      DisplayLabel = 'Nome Cidade'
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      Size = 80
    end
    object fdqryPESQUISA_PEDIDO_COMPRAEST_SIGLA: TStringField
      DisplayLabel = 'Sigla'
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      Size = 2
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_MOVIMENTA_ESTOQUE: TStringField
      DisplayLabel = 'Movimenta Estoque'
      FieldName = 'PDC_MOVIMENTA_ESTOQUE'
      Origin = 'PDC_MOVIMENTA_ESTOQUE'
      Size = 1
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'PDC_ORIGEM'
      Origin = 'PDC_ORIGEM'
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_VENDEDOR: TIntegerField
      DisplayLabel = 'Vendedor'
      FieldName = 'PDC_VENDEDOR'
      Origin = 'PDC_VENDEDOR'
    end
    object fdqryPESQUISA_PEDIDO_COMPRAPDC_ID_ORIGEM: TIntegerField
      DisplayLabel = 'C'#243'digo origem'
      FieldName = 'PDC_ID_ORIGEM'
      Origin = 'PDC_ID_ORIGEM'
    end
  end
  object dsPESQUISA_PEDIDO_COMPRA: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_PEDIDO_COMPRA
    Left = 1064
    Top = 256
  end
  object fdqryLISTA_PED_COMPRA_SIT: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoCompra
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_pedido_compra_sit.*,'
      '    tb_situacao.sit_descricao,'
      '    tb_situacao.sit_cor,'
      '    tb_pessoa.pes_rsocial_nome,'
      '    tb_usuario.usu_nome'
      'from tb_pedido_compra_sit'
      
        '   left outer join tb_situacao on (tb_pedido_compra_sit.pdcs_sit' +
        'uacao = tb_situacao.sit_id)'
      
        '   left outer join tb_pessoa on (tb_pedido_compra_sit.pdcs_colab' +
        'orador = tb_pessoa.pes_id)'
      
        '   left outer join tb_usuario on (tb_pedido_compra_sit.pdcs_usua' +
        'rio = tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_pedido_compra_sit.pdcs_empresa = :pdcs_empresa)'
      '   and '
      
        '      (tb_pedido_compra_sit.pdcs_pedido_compra = :pdcs_pedido_co' +
        'mpra)'
      '   )'
      
        'order by tb_pedido_compra_sit.pdcs_data desc, tb_pedido_compra_s' +
        'it.pdcs_hora desc'
      '')
    Left = 1071
    Top = 320
    ParamData = <
      item
        Name = 'PDCS_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
      end
      item
        Name = 'PDCS_PEDIDO_COMPRA'
        DataType = ftLargeint
        ParamType = ptInput
      end>
    object fdqryLISTA_PED_COMPRA_SITPDCS_PEDIDO_COMPRA: TIntegerField
      DisplayLabel = 'Pedido de Compra'
      FieldName = 'PDCS_PEDIDO_COMPRA'
      Origin = 'PDCS_PEDIDO_COMPRA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PED_COMPRA_SITPDCS_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'PDCS_SEQUENCIA'
      Origin = 'PDCS_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PED_COMPRA_SITPDCS_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'PDCS_USUARIO'
      Origin = 'PDCS_USUARIO'
    end
    object fdqryLISTA_PED_COMPRA_SITPDCS_SITUACAO: TIntegerField
      DisplayLabel = 'Situa'#231#227'o'
      FieldName = 'PDCS_SITUACAO'
      Origin = 'PDCS_SITUACAO'
    end
    object fdqryLISTA_PED_COMPRA_SITPDCS_COLABORADOR: TIntegerField
      DisplayLabel = 'Colaborador'
      FieldName = 'PDCS_COLABORADOR'
      Origin = 'PDCS_COLABORADOR'
    end
    object fdqryLISTA_PED_COMPRA_SITPDCS_DATA: TDateField
      DisplayLabel = 'Data'
      FieldName = 'PDCS_DATA'
      Origin = 'PDCS_DATA'
    end
    object fdqryLISTA_PED_COMPRA_SITPDCS_HORA: TTimeField
      DisplayLabel = 'Hora'
      FieldName = 'PDCS_HORA'
      Origin = 'PDCS_HORA'
    end
    object fdqryLISTA_PED_COMPRA_SITPDCS_OBSERVACAO: TBlobField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'PDCS_OBSERVACAO'
      Origin = 'PDCS_OBSERVACAO'
    end
    object fdqryLISTA_PED_COMPRA_SITSIT_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Situa'#231#227'o'
      FieldName = 'SIT_DESCRICAO'
      Origin = 'SIT_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PED_COMPRA_SITSIT_COR: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cor Situa'#231#227'o'
      FieldName = 'SIT_COR'
      Origin = 'SIT_COR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PED_COMPRA_SITPES_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Colaborador'
      FieldName = 'PES_RSOCIAL_NOME'
      Origin = 'PES_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PED_COMPRA_SITUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dsLISTA_PED_COMPRA_SIT: TDataSource
    DataSet = fdqryLISTA_PED_COMPRA_SIT
    Left = 1071
    Top = 375
  end
  object fdqryTB_PED_COMPRA_SIT: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoCompra
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_pedido_compra_sit.*'
      'from tb_pedido_compra_sit'
      'where '
      '   ('
      '      (tb_pedido_compra_sit.pdcs_empresa = :pdcs_empresa)'
      '   and '
      
        '      (tb_pedido_compra_sit.pdcs_pedido_compra = :pdcs_pedido_co' +
        'mpra)'
      '   and '
      '      (tb_pedido_compra_sit.pdcs_sequencia = :pdcs_sequencia)'
      '   )')
    Left = 1071
    Top = 440
    ParamData = <
      item
        Name = 'PDCS_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
      end
      item
        Name = 'PDCS_PEDIDO_COMPRA'
        DataType = ftLargeint
        ParamType = ptInput
      end
      item
        Name = 'PDCS_SEQUENCIA'
        DataType = ftLargeint
        ParamType = ptInput
      end>
    object fdqryTB_PED_COMPRA_SITPDCS_EMPRESA: TIntegerField
      FieldName = 'PDCS_EMPRESA'
      Origin = 'PDCS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PED_COMPRA_SITPDCS_PEDIDO_COMPRA: TIntegerField
      FieldName = 'PDCS_PEDIDO_COMPRA'
      Origin = 'PDCS_PEDIDO_COMPRA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PED_COMPRA_SITPDCS_SEQUENCIA: TIntegerField
      FieldName = 'PDCS_SEQUENCIA'
      Origin = 'PDCS_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PED_COMPRA_SITPDCS_USUARIO: TIntegerField
      FieldName = 'PDCS_USUARIO'
      Origin = 'PDCS_USUARIO'
    end
    object fdqryTB_PED_COMPRA_SITPDCS_SITUACAO: TIntegerField
      FieldName = 'PDCS_SITUACAO'
      Origin = 'PDCS_SITUACAO'
    end
    object fdqryTB_PED_COMPRA_SITPDCS_COLABORADOR: TIntegerField
      FieldName = 'PDCS_COLABORADOR'
      Origin = 'PDCS_COLABORADOR'
    end
    object fdqryTB_PED_COMPRA_SITPDCS_DATA: TDateField
      FieldName = 'PDCS_DATA'
      Origin = 'PDCS_DATA'
    end
    object fdqryTB_PED_COMPRA_SITPDCS_HORA: TTimeField
      FieldName = 'PDCS_HORA'
      Origin = 'PDCS_HORA'
    end
    object fdqryTB_PED_COMPRA_SITPDCS_OBSERVACAO: TBlobField
      FieldName = 'PDCS_OBSERVACAO'
      Origin = 'PDCS_OBSERVACAO'
    end
  end
  object dsTB_PED_COMPRA_SIT: TDataSource
    DataSet = fdqryTB_PED_COMPRA_SIT
    Left = 1071
    Top = 495
  end
end
