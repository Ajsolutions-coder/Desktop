object DMCupomExpresso: TDMCupomExpresso
  Height = 674
  Width = 1333
  object fdmtbLISTA_CUPOM_EXPRESSO: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 120
    Top = 112
    object fdqryLISTA_CUPOM_EXPRESSOCE_SEQUENCIAL: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'CE_SEQUENCIAL'
    end
    object fdqryLISTA_CUPOM_EXPRESSOCE_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldKind = fkInternalCalc
      FieldName = 'CE_PRODUTO'
      Origin = 'CE_PRODUTO'
    end
    object fdqryLISTA_CUPOM_EXPRESSOCE_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Produto'
      FieldKind = fkInternalCalc
      FieldName = 'CE_DESCRICAO'
      Origin = 'CE_DESCRICAO'
      ProviderFlags = []
      Size = 100
    end
    object fdqryLISTA_CUPOM_EXPRESSOCE_UNIDADE: TStringField
      DisplayLabel = 'UN'
      DisplayWidth = 4
      FieldKind = fkInternalCalc
      FieldName = 'CE_UNIDADE'
      Origin = 'CE_UNIDADE'
      Size = 4
    end
    object fdqryLISTA_CUPOM_EXPRESSOCE_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldKind = fkInternalCalc
      FieldName = 'CE_QUANTIDADE'
      Origin = 'CE_QUANTIDADE'
      DisplayFormat = ',0.000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_CUPOM_EXPRESSOCE_VALOR_UNITARIO: TCurrencyField
      DisplayLabel = 'Valor Un'
      FieldKind = fkInternalCalc
      FieldName = 'CE_VALOR_UNITARIO'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
    end
    object fdqryLISTA_CUPOM_EXPRESSOCE_VALOR_TOTAL: TCurrencyField
      DisplayLabel = 'Valor Total'
      FieldKind = fkInternalCalc
      FieldName = 'CE_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryLISTA_CUPOM_EXPRESSOCE_ORIGEM: TStringField
      FieldKind = fkInternalCalc
      FieldName = 'CE_ORIGEM'
    end
    object fdqryLISTA_CUPOM_EXPRESSOCE_PRECO_PRODUTO: TCurrencyField
      DisplayLabel = 'Pre'#231'o Venda'
      FieldKind = fkInternalCalc
      FieldName = 'CE_PRECO_PRODUTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
  end
  object dsLISTA_CUPOM_EXPRESSO: TDataSource
    DataSet = fdmtbLISTA_CUPOM_EXPRESSO
    Left = 120
    Top = 184
  end
  object dsLISTA_FORMA_PGTO: TDataSource
    DataSet = fdqryLISTA_FORMA_PGTO
    Left = 328
    Top = 184
  end
  object fdqryLISTA_FORMA_PGTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida
    SQL.Strings = (
      'select '
      '    tb_forma_pagto.fpg_empresa,'
      '    tb_forma_pagto.fpg_id,'
      '    tb_forma_pagto.fpg_descricao,'
      '    tb_forma_pagto.fpg_descricao_resumida,'
      '    tb_forma_pagto.fpg_nr_parcelas,'
      '    case tb_forma_pagto.fpg_entrada when '#39'S'#39' then '#39'SIM'#39
      '                                    when '#39'N'#39' then '#39'N'#195'O'#39
      '                                    end as fpg_entrada,'
      '    tb_forma_pagto.fpg_status,'
      '    tb_forma_pagto.fpg_aplicar_despesa,'
      '    tb_forma_pagto.fpg_valor_despesa,'
      '    tb_forma_pagto.fpg_valor_pedido_despesa,'
      
        '    coalesce(tb_forma_pagto.fpg_especie_moeda, '#39'IN'#39') as fpg_espe' +
        'cie_moeda,'
      '    tb_forma_pagto.fpg_nota_fiscal,'
      '    tb_forma_pagto.fpg_forma_pagto_nfe,'
      '    tb_forma_pagto.fpg_plano_contas,'
      '    tb_forma_pagto.fpg_emitir_finalizar,'
      '    tb_forma_pagto.fpg_imagem,'
      
        '    coalesce(tb_forma_pagto.fpg_permitir_troco, '#39'N'#39') as fpg_perm' +
        'itir_troco'
      'from tb_forma_pagto'
      'where '
      '   ('
      '      (tb_forma_pagto.fpg_empresa = :fpg_empresa)'
      '     and'
      '      (tb_forma_pagto.fpg_status = '#39'A'#39')'
      '     and'
      
        '      (coalesce(tb_forma_pagto.fpg_usar_cupom_expresso, '#39'N'#39') = '#39 +
        'S'#39')'
      '   )'
      'order by tb_forma_pagto.fpg_ordem, tb_forma_pagto.fpg_descricao')
    Left = 328
    Top = 112
    ParamData = <
      item
        Name = 'FPG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_FORMA_PGTOFPG_EMPRESA: TIntegerField
      FieldName = 'FPG_EMPRESA'
      Origin = 'FPG_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
    object fdqryLISTA_FORMA_PGTOFPG_ID: TIntegerField
      FieldName = 'FPG_ID'
      Origin = 'FPG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
    object fdqryLISTA_FORMA_PGTOFPG_DESCRICAO: TStringField
      FieldName = 'FPG_DESCRICAO'
      Origin = 'FPG_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_FORMA_PGTOFPG_NR_PARCELAS: TIntegerField
      FieldName = 'FPG_NR_PARCELAS'
      Origin = 'FPG_NR_PARCELAS'
      Visible = False
    end
    object fdqryLISTA_FORMA_PGTOFPG_ENTRADA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_ENTRADA'
      Origin = 'FPG_ENTRADA'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      FixedChar = True
      Size = 3
    end
    object fdqryLISTA_FORMA_PGTOFPG_STATUS: TStringField
      FieldName = 'FPG_STATUS'
      Origin = 'FPG_STATUS'
      Visible = False
      Size = 1
    end
    object fdqryLISTA_FORMA_PGTOFPG_APLICAR_DESPESA: TStringField
      FieldName = 'FPG_APLICAR_DESPESA'
      Origin = 'FPG_APLICAR_DESPESA'
      Visible = False
      Size = 1
    end
    object fdqryLISTA_FORMA_PGTOFPG_VALOR_DESPESA: TBCDField
      FieldName = 'FPG_VALOR_DESPESA'
      Origin = 'FPG_VALOR_DESPESA'
      Visible = False
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FORMA_PGTOFPG_VALOR_PEDIDO_DESPESA: TBCDField
      FieldName = 'FPG_VALOR_PEDIDO_DESPESA'
      Origin = 'FPG_VALOR_PEDIDO_DESPESA'
      Visible = False
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FORMA_PGTOFPG_DESCRICAO_RESUMIDA: TStringField
      FieldName = 'FPG_DESCRICAO_RESUMIDA'
      Origin = 'FPG_DESCRICAO_RESUMIDA'
      Size = 100
    end
    object fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA: TStringField
      FieldName = 'FPG_ESPECIE_MOEDA'
      Origin = 'FPG_ESPECIE_MOEDA'
      Size = 2
    end
    object fdqryLISTA_FORMA_PGTOFPG_NOTA_FISCAL: TStringField
      FieldName = 'FPG_NOTA_FISCAL'
      Origin = 'FPG_NOTA_FISCAL'
      Size = 1
    end
    object fdqryLISTA_FORMA_PGTOFPG_FORMA_PAGTO_NFE: TStringField
      FieldName = 'FPG_FORMA_PAGTO_NFE'
      Origin = 'FPG_FORMA_PAGTO_NFE'
      Size = 2
    end
    object fdqryLISTA_FORMA_PGTOFPG_PLANO_CONTAS: TIntegerField
      FieldName = 'FPG_PLANO_CONTAS'
      Origin = 'FPG_PLANO_CONTAS'
    end
    object fdqryLISTA_FORMA_PGTOFPG_EMITIR_FINALIZAR: TStringField
      FieldName = 'FPG_EMITIR_FINALIZAR'
      Origin = 'FPG_EMITIR_FINALIZAR'
      Size = 1
    end
    object fdqryLISTA_FORMA_PGTOFPG_PERMITIR_TROCO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_PERMITIR_TROCO'
      Origin = 'FPG_PERMITIR_TROCO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_FORMA_PGTOFPG_IMAGEM: TBlobField
      FieldName = 'FPG_IMAGEM'
      Origin = 'FPG_IMAGEM'
    end
  end
  object fdqryORCAMENTO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida
    SQL.Strings = (
      'select'
      '    tb_orcamento_item.orci_sequencial,'
      '    tb_orcamento_item.orci_produto,'
      '    tb_orcamento_item.orci_unidade,'
      '    tb_orcamento_item.orci_quantidade,'
      '    tb_orcamento_item.orci_valor_unitario,'
      '    tb_orcamento_item.orci_valor_total,'
      '    tb_produto.prd_descricao,'
      
        '    (select coalesce (produto_estoque, 0) from sp_produto_estoqu' +
        'e_nf (tb_orcamento_item.orci_empresa, tb_orcamento_item.orci_pro' +
        'duto, current_date)) as estoque_nf'
      'from tb_orcamento_item'
      
        '   left outer join tb_produto on (tb_orcamento_item.orci_empresa' +
        ' = tb_produto.prd_empresa) and (tb_orcamento_item.orci_produto =' +
        ' tb_produto.prd_id)'
      
        '   left outer join tb_prod_grupo on (tb_produto.prd_empresa = tb' +
        '_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_gr' +
        'upo.pgru_id)'
      'where '
      '   (tb_orcamento_item.orci_empresa = :empresa)'
      '   and (tb_orcamento_item.orci_orcamento = :id_venda)'
      '   and ((select coalesce (produto_estoque, 0)'
      
        '         from sp_produto_estoque_nf (tb_orcamento_item.orci_empr' +
        'esa, tb_orcamento_item.orci_produto, current_date)) > 0'
      '       )'
      'order by tb_orcamento_item.orci_sequencial desc')
    Left = 572
    Top = 113
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
      end
      item
        Name = 'ID_VENDA'
        DataType = ftLargeint
        ParamType = ptInput
      end>
    object fdqryORCAMENTO_ITEMORCI_SEQUENCIAL: TIntegerField
      FieldName = 'ORCI_SEQUENCIAL'
      Origin = 'ORCI_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryORCAMENTO_ITEMORCI_PRODUTO: TIntegerField
      FieldName = 'ORCI_PRODUTO'
      Origin = 'ORCI_PRODUTO'
    end
    object fdqryORCAMENTO_ITEMORCI_UNIDADE: TStringField
      FieldName = 'ORCI_UNIDADE'
      Origin = 'ORCI_UNIDADE'
      Size = 4
    end
    object fdqryORCAMENTO_ITEMORCI_QUANTIDADE: TFMTBCDField
      FieldName = 'ORCI_QUANTIDADE'
      Origin = 'ORCI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryORCAMENTO_ITEMORCI_VALOR_UNITARIO: TBCDField
      FieldName = 'ORCI_VALOR_UNITARIO'
      Origin = 'ORCI_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryORCAMENTO_ITEMORCI_VALOR_TOTAL: TBCDField
      FieldName = 'ORCI_VALOR_TOTAL'
      Origin = 'ORCI_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryORCAMENTO_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 120
    end
    object fdqryORCAMENTO_ITEMESTOQUE_NF: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'ESTOQUE_NF'
      Origin = 'ESTOQUE_NF'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
  end
end
