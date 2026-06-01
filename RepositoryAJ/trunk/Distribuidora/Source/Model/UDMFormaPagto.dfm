object DMFormaPagto: TDMFormaPagto
  Height = 434
  Width = 814
  object fdtrnsFormaPagto: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 96
    Top = 32
  end
  object fdqryLISTA_FORMA_PAGTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFormaPagto
    SQL.Strings = (
      'select '
      '    tb_forma_pagto.fpg_empresa,'
      '    tb_forma_pagto.fpg_id,'
      '    tb_forma_pagto.fpg_nota_fiscal,'
      '    tb_forma_pagto.fpg_descricao,'
      '    tb_forma_pagto.fpg_descricao_resumida,'
      '    tb_forma_pagto.fpg_nr_parcelas,'
      '    tb_forma_pagto.fpg_entrada,'
      '    tb_forma_pagto.fpg_status,'
      '    tb_forma_pagto.fpg_exportar,'
      '    tb_forma_pagto.fpg_valor_minimo,'
      '    tb_forma_pagto.fpg_forma_pagto_nfe,'
      '    tb_forma_pagto.fpg_permitir_troco,'
      '    tb_forma_pagto.fpg_ordem,'
      '    tb_forma_pagto.fpg_usar_nfe,'
      '    tb_forma_pagto.fpg_usar_nfce,'
      '    tb_forma_pagto.fpg_usar_auto,'
      '    tb_forma_pagto.fpg_usar_cupom_expresso'
      'from tb_forma_pagto'
      'where '
      '   ('
      '      (tb_forma_pagto.fpg_empresa = :fpg_empresa)'
      '   )'
      'order by tb_forma_pagto.fpg_id desc')
    Left = 104
    Top = 104
    ParamData = <
      item
        Name = 'FPG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_FORMA_PAGTOFPG_EMPRESA: TIntegerField
      FieldName = 'FPG_EMPRESA'
      Origin = 'FPG_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FORMA_PAGTOFPG_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'FPG_STATUS'
      Origin = 'FPG_STATUS'
      Size = 1
    end
    object fdqryLISTA_FORMA_PAGTOFPG_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'FPG_ID'
      Origin = 'FPG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FORMA_PAGTOFPG_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'FPG_DESCRICAO'
      Origin = 'FPG_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_FORMA_PAGTOFPG_DESCRICAO_RESUMIDA: TStringField
      DisplayLabel = 'Descri'#231#227'o Res.'
      FieldName = 'FPG_DESCRICAO_RESUMIDA'
      Origin = 'FPG_DESCRICAO_RESUMIDA'
      Size = 100
    end
    object fdqryLISTA_FORMA_PAGTOFPG_ORDEM: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'Ordem'
      FieldName = 'FPG_ORDEM'
      Origin = 'FPG_ORDEM'
    end
    object fdqryLISTA_FORMA_PAGTOFPG_NR_PARCELAS: TIntegerField
      DisplayLabel = 'N'#250'mero Parcelas'
      FieldName = 'FPG_NR_PARCELAS'
      Origin = 'FPG_NR_PARCELAS'
    end
    object fdqryLISTA_FORMA_PAGTOFPG_ENTRADA: TStringField
      DisplayLabel = 'Entrada'
      FieldName = 'FPG_ENTRADA'
      Origin = 'FPG_ENTRADA'
      Size = 1
    end
    object fdqryLISTA_FORMA_PAGTOFPG_EXPORTAR: TStringField
      DisplayLabel = 'Exportar'
      FieldName = 'FPG_EXPORTAR'
      Origin = 'FPG_EXPORTAR'
      Size = 1
    end
    object fdqryLISTA_FORMA_PAGTOFPG_VALOR_MINIMO: TBCDField
      DisplayLabel = 'Valor M'#237'nimo'
      FieldName = 'FPG_VALOR_MINIMO'
      Origin = 'FPG_VALOR_MINIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FORMA_PAGTOFPG_FORMA_PAGTO_NFE: TStringField
      DisplayLabel = 'Forma Pagto NF-e 4.0'
      FieldName = 'FPG_FORMA_PAGTO_NFE'
      Origin = 'FPG_FORMA_PAGTO_NFE'
      Size = 2
    end
    object fdqryLISTA_FORMA_PAGTOFPG_NOTA_FISCAL: TStringField
      DisplayLabel = 'Forma Pagto NF-e'
      FieldName = 'FPG_NOTA_FISCAL'
      Origin = 'FPG_NOTA_FISCAL'
      Size = 1
    end
    object fdqryLISTA_FORMA_PAGTOFPG_PERMITIR_TROCO: TStringField
      DisplayLabel = 'Troco?'
      FieldName = 'FPG_PERMITIR_TROCO'
      Origin = 'FPG_PERMITIR_TROCO'
      Size = 1
    end
    object fdqryLISTA_FORMA_PAGTOFPG_USAR_NFCE: TStringField
      DisplayLabel = 'NFC-e'
      FieldName = 'FPG_USAR_NFCE'
      Origin = 'FPG_USAR_NFCE'
      Size = 1
    end
    object fdqryLISTA_FORMA_PAGTOFPG_USAR_NFE: TStringField
      FieldName = 'FPG_USAR_NFE'
      Origin = 'FPG_USAR_NFE'
      Size = 1
    end
    object fdqryLISTA_FORMA_PAGTOFPG_USAR_AUTO: TStringField
      FieldName = 'FPG_USAR_AUTO'
      Origin = 'FPG_USAR_AUTO'
      Size = 1
    end
    object fdqryLISTA_FORMA_PAGTOFPG_USAR_CUPOM_EXPRESSO: TStringField
      FieldName = 'FPG_USAR_CUPOM_EXPRESSO'
      Origin = 'FPG_USAR_CUPOM_EXPRESSO'
      Size = 1
    end
  end
  object fdqryTB_FORMA_PAGTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFormaPagto
    SQL.Strings = (
      'select *'
      'from tb_forma_pagto'
      'where '
      '   ('
      '      (tb_forma_pagto.fpg_empresa = :fpg_empresa)'
      '   and '
      '      (tb_forma_pagto.fpg_id = :fpg_id)'
      '   )')
    Left = 320
    Top = 104
    ParamData = <
      item
        Name = 'FPG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FPG_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_FORMA_PAGTOFPG_EMPRESA: TIntegerField
      FieldName = 'FPG_EMPRESA'
      Origin = 'FPG_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_FORMA_PAGTOFPG_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'FPG_ID'
      Origin = 'FPG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_FORMA_PAGTOFPG_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'FPG_DESCRICAO'
      Origin = 'FPG_DESCRICAO'
      Size = 100
    end
    object fdqryTB_FORMA_PAGTOFPG_DESCRICAO_RESUMIDA: TStringField
      DisplayLabel = 'Descri'#231#227'o Resumida'
      FieldName = 'FPG_DESCRICAO_RESUMIDA'
      Origin = 'FPG_DESCRICAO_RESUMIDA'
      Size = 100
    end
    object fdqryTB_FORMA_PAGTOFPG_ACRES_DESC: TStringField
      DisplayLabel = 'Acresc / Desc'
      FieldName = 'FPG_ACRES_DESC'
      Origin = 'FPG_ACRES_DESC'
      Size = 1
    end
    object fdqryTB_FORMA_PAGTOFPG_VALOR_ACRES_DESC: TBCDField
      DisplayLabel = 'Valor Acresc / Desc'
      FieldName = 'FPG_VALOR_ACRES_DESC'
      Origin = 'FPG_VALOR_ACRES_DESC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_FORMA_PAGTOFPG_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'FPG_STATUS'
      Origin = 'FPG_STATUS'
      Size = 1
    end
    object fdqryTB_FORMA_PAGTOFPG_ENTRADA: TStringField
      DisplayLabel = 'Entrada'
      FieldName = 'FPG_ENTRADA'
      Origin = 'FPG_ENTRADA'
      Size = 1
    end
    object fdqryTB_FORMA_PAGTOFPG_NR_PARCELAS: TIntegerField
      DisplayLabel = 'Qtde Parcelas'
      FieldName = 'FPG_NR_PARCELAS'
      Origin = 'FPG_NR_PARCELAS'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_FORMA_PAGTOFPG_ESPECIE_MOEDA: TStringField
      DisplayLabel = 'Esp'#233'cie Moeda'
      FieldName = 'FPG_ESPECIE_MOEDA'
      Origin = 'FPG_ESPECIE_MOEDA'
      Size = 2
    end
    object fdqryTB_FORMA_PAGTOFPG_TAXA_CARTAO: TBCDField
      DisplayLabel = 'Tx. Cart'#227'o (%)'
      FieldName = 'FPG_TAXA_CARTAO'
      Origin = 'FPG_TAXA_CARTAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_FORMA_PAGTOFPG_APLICAR_ACRES_DESC: TStringField
      DisplayLabel = 'Aplicar Acres / Desc'
      FieldName = 'FPG_APLICAR_ACRES_DESC'
      Origin = 'FPG_APLICAR_ACRES_DESC'
      Size = 1
    end
    object fdqryTB_FORMA_PAGTOFPG_AJUSTAR: TStringField
      DisplayLabel = 'Ajustar Venda'
      FieldName = 'FPG_AJUSTAR'
      Origin = 'FPG_AJUSTAR'
      Size = 1
    end
    object fdqryTB_FORMA_PAGTOFPG_EXPORTAR: TStringField
      DisplayLabel = 'Exportar'
      FieldName = 'FPG_EXPORTAR'
      Origin = 'FPG_EXPORTAR'
      Size = 1
    end
    object fdqryTB_FORMA_PAGTOFPG_VALOR_MINIMO: TBCDField
      DisplayLabel = 'Valor M'#237'nimo'
      FieldName = 'FPG_VALOR_MINIMO'
      Origin = 'FPG_VALOR_MINIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_FORMA_PAGTOFPG_NOTA_FISCAL: TStringField
      DisplayLabel = 'Forma Pagto NF-e'
      FieldName = 'FPG_NOTA_FISCAL'
      Origin = 'FPG_NOTA_FISCAL'
      Size = 1
    end
    object fdqryTB_FORMA_PAGTOFPG_AJUSTE: TBCDField
      DisplayLabel = 'Ajuste'
      FieldName = 'FPG_AJUSTE'
      Origin = 'FPG_AJUSTE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_FORMA_PAGTOFPG_APLICAR_DESPESA: TStringField
      DisplayLabel = 'Aplicar Despesa'
      FieldName = 'FPG_APLICAR_DESPESA'
      Origin = 'FPG_APLICAR_DESPESA'
      Size = 1
    end
    object fdqryTB_FORMA_PAGTOFPG_VALOR_DESPESA: TBCDField
      DisplayLabel = 'Valor Despesa'
      FieldName = 'FPG_VALOR_DESPESA'
      Origin = 'FPG_VALOR_DESPESA'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_FORMA_PAGTOFPG_VALOR_PEDIDO_DESPESA: TBCDField
      DisplayLabel = 'Valor Pedido Despesa'
      FieldName = 'FPG_VALOR_PEDIDO_DESPESA'
      Origin = 'FPG_VALOR_PEDIDO_DESPESA'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_FORMA_PAGTOFPG_FORMA_PAGTO_NFE: TStringField
      DisplayLabel = 'Forma Pagto NF-e 4.0'
      FieldName = 'FPG_FORMA_PAGTO_NFE'
      Origin = 'FPG_FORMA_PAGTO_NFE'
      Size = 2
    end
    object fdqryTB_FORMA_PAGTOFPG_USAR_NFCE: TStringField
      FieldName = 'FPG_USAR_NFCE'
      Origin = 'FPG_USAR_NFCE'
      Size = 1
    end
    object fdqryTB_FORMA_PAGTOFPG_PERMITIR_TROCO: TStringField
      FieldName = 'FPG_PERMITIR_TROCO'
      Origin = 'FPG_PERMITIR_TROCO'
      Size = 1
    end
    object fdqryTB_FORMA_PAGTOFPG_ORDEM: TIntegerField
      FieldName = 'FPG_ORDEM'
      Origin = 'FPG_ORDEM'
    end
    object fdqryTB_FORMA_PAGTOFPG_IMPRIME_NO_PEDIDO: TStringField
      FieldName = 'FPG_IMPRIME_NO_PEDIDO'
      Origin = 'FPG_IMPRIME_NO_PEDIDO'
      Size = 1
    end
    object fdqryTB_FORMA_PAGTOFPG_PLANO_CONTAS: TIntegerField
      FieldName = 'FPG_PLANO_CONTAS'
      Origin = 'FPG_PLANO_CONTAS'
    end
    object t: TStringField
      FieldName = 'FPG_EMITIR_FINALIZAR'
      Origin = 'FPG_EMITIR_FINALIZAR'
      Size = 1
    end
    object fdqryTB_FORMA_PAGTOFPG_BANCO: TStringField
      FieldName = 'FPG_BANCO'
      Origin = 'FPG_BANCO'
      Size = 10
    end
    object fdqryTB_FORMA_PAGTOFPG_BANCO_AGENCIA: TStringField
      FieldName = 'FPG_BANCO_AGENCIA'
      Origin = 'FPG_BANCO_AGENCIA'
      Size = 15
    end
    object fdqryTB_FORMA_PAGTOFPG_NUMERO_CONTA: TStringField
      FieldName = 'FPG_NUMERO_CONTA'
      Origin = 'FPG_NUMERO_CONTA'
      Size = 15
    end
    object fdqryTB_FORMA_PAGTOFPG_USAR_NFE: TStringField
      FieldName = 'FPG_USAR_NFE'
      Origin = 'FPG_USAR_NFE'
      Size = 1
    end
    object fdqryTB_FORMA_PAGTOFPG_USAR_AUTO: TStringField
      FieldName = 'FPG_USAR_AUTO'
      Origin = 'FPG_USAR_AUTO'
      Size = 1
    end
    object fdqryTB_FORMA_PAGTOFPG_USAR_IMPORTADOS: TStringField
      FieldName = 'FPG_USAR_IMPORTADOS'
      Origin = 'FPG_USAR_IMPORTADOS'
      Size = 1
    end
    object fdqryTB_FORMA_PAGTOFPG_FOTO: TStringField
      FieldName = 'FPG_FOTO'
      Origin = 'FPG_FOTO'
      Size = 255
    end
    object fdqryTB_FORMA_PAGTOFPG_IMAGEM: TBlobField
      FieldName = 'FPG_IMAGEM'
      Origin = 'FPG_IMAGEM'
    end
    object fdqryTB_FORMA_PAGTOFPG_USAR_CUPOM_EXPRESSO: TStringField
      FieldName = 'FPG_USAR_CUPOM_EXPRESSO'
      Origin = 'FPG_USAR_CUPOM_EXPRESSO'
      Size = 1
    end
  end
  object fdqryLISTA_FORMA_PAGTO_PARCELAS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFormaPagto
    SQL.Strings = (
      'select '
      '    tb_forma_pagto_parcelas.fpgp_empresa,'
      '    tb_forma_pagto_parcelas.fpgp_forma_pagto,'
      '    tb_forma_pagto_parcelas.fpgp_sequencia,'
      '    tb_forma_pagto_parcelas.fpgp_prazo_dias,'
      '    tb_forma_pagto_parcelas.fpgp_especie_moeda'
      'from tb_forma_pagto_parcelas'
      'where '
      '   ('
      '      (tb_forma_pagto_parcelas.fpgp_empresa = :fpgp_empresa)'
      '   and '
      
        '      (tb_forma_pagto_parcelas.fpgp_forma_pagto = :fpgp_forma_pa' +
        'gto)'
      '   )'
      'order by tb_forma_pagto_parcelas.fpgp_sequencia')
    Left = 96
    Top = 256
    ParamData = <
      item
        Name = 'FPGP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FPGP_FORMA_PAGTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_FORMA_PAGTO_PARCELASFPGP_EMPRESA: TIntegerField
      FieldName = 'FPGP_EMPRESA'
      Origin = 'FPGP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FORMA_PAGTO_PARCELASFPGP_FORMA_PAGTO: TIntegerField
      FieldName = 'FPGP_FORMA_PAGTO'
      Origin = 'FPGP_FORMA_PAGTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FORMA_PAGTO_PARCELASFPGP_SEQUENCIA: TIntegerField
      DisplayLabel = 'Parcela'
      FieldName = 'FPGP_SEQUENCIA'
      Origin = 'FPGP_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FORMA_PAGTO_PARCELASFPGP_PRAZO_DIAS: TIntegerField
      DisplayLabel = 'Prazo Dias'
      FieldName = 'FPGP_PRAZO_DIAS'
      Origin = 'FPGP_PRAZO_DIAS'
    end
    object fdqryLISTA_FORMA_PAGTO_PARCELASFPGP_ESPECIE_MOEDA: TStringField
      DisplayLabel = 'Esp'#233'cie Moeda'
      FieldName = 'FPGP_ESPECIE_MOEDA'
      Origin = 'FPGP_ESPECIE_MOEDA'
      Size = 2
    end
  end
  object dsLISTA_FORMA_PAGTO: TDataSource
    DataSet = fdqryLISTA_FORMA_PAGTO
    Left = 104
    Top = 168
  end
  object dsTB_FORMA_PAGTO: TDataSource
    DataSet = fdqryTB_FORMA_PAGTO
    Left = 320
    Top = 168
  end
  object dsLISTA_FORMA_PAGTO_PARCELAS: TDataSource
    DataSet = fdqryLISTA_FORMA_PAGTO_PARCELAS
    Left = 96
    Top = 312
  end
  object fdqryPESQUISA_FORMA_PAGTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFormaPagto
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
      '    tb_forma_pagto.fpg_forma_pagto_nfe,'
      '    tb_forma_pagto.fpg_plano_contas'
      'from tb_forma_pagto'
      'where '
      '   ('
      '      (tb_forma_pagto.fpg_empresa = :fpg_empresa)'
      '     and'
      '      (tb_forma_pagto.fpg_status = '#39'A'#39')'
      '   )'
      'order by tb_forma_pagto.fpg_descricao ')
    Left = 312
    Top = 256
    ParamData = <
      item
        Name = 'FPG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_FORMA_PAGTOFPG_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      DisplayWidth = 8
      FieldName = 'FPG_ID'
      Origin = 'FPG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_FORMA_PAGTOFPG_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      DisplayWidth = 30
      FieldName = 'FPG_DESCRICAO'
      Origin = 'FPG_DESCRICAO'
      Size = 100
    end
    object fdqryPESQUISA_FORMA_PAGTOFPG_DESCRICAO_RESUMIDA: TStringField
      DisplayLabel = 'Descri'#231#227'o Res.'
      DisplayWidth = 35
      FieldName = 'FPG_DESCRICAO_RESUMIDA'
      Origin = 'FPG_DESCRICAO_RESUMIDA'
      Size = 100
    end
    object fdqryPESQUISA_FORMA_PAGTOFPG_NR_PARCELAS: TIntegerField
      DisplayLabel = 'Nr. Parcelas'
      DisplayWidth = 10
      FieldName = 'FPG_NR_PARCELAS'
      Origin = 'FPG_NR_PARCELAS'
    end
    object fdqryPESQUISA_FORMA_PAGTOFPG_ENTRADA: TStringField
      DisplayLabel = 'Entrada'
      DisplayWidth = 8
      FieldName = 'FPG_ENTRADA'
      Origin = 'FPG_ENTRADA'
      Size = 7
    end
    object fdqryPESQUISA_FORMA_PAGTOFPG_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'FPG_STATUS'
      Origin = 'FPG_STATUS'
      Size = 1
    end
    object fdqryPESQUISA_FORMA_PAGTOFPG_APLICAR_DESPESA: TStringField
      DisplayLabel = 'Aplicar Despesa'
      FieldName = 'FPG_APLICAR_DESPESA'
      Origin = 'FPG_APLICAR_DESPESA'
      Size = 1
    end
    object fdqryPESQUISA_FORMA_PAGTOFPG_VALOR_DESPESA: TBCDField
      DisplayLabel = 'Valor Despesa'
      FieldName = 'FPG_VALOR_DESPESA'
      Origin = 'FPG_VALOR_DESPESA'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_FORMA_PAGTOFPG_VALOR_PEDIDO_DESPESA: TBCDField
      DisplayLabel = 'Valor Pedido Despesa'
      FieldName = 'FPG_VALOR_PEDIDO_DESPESA'
      Origin = 'FPG_VALOR_PEDIDO_DESPESA'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_FORMA_PAGTOFPG_FORMA_PAGTO_NFE: TStringField
      FieldName = 'FPG_FORMA_PAGTO_NFE'
      Origin = 'FPG_FORMA_PAGTO_NFE'
      Size = 2
    end
    object fdqryPESQUISA_FORMA_PAGTOFPG_PLANO_CONTAS: TIntegerField
      FieldName = 'FPG_PLANO_CONTAS'
      Origin = 'FPG_PLANO_CONTAS'
      Visible = False
    end
  end
  object dsPESQUISA_FORMA_PAGTO: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_FORMA_PAGTO
    Left = 312
    Top = 320
  end
end
