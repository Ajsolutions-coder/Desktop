object DMNotaFiscalRecebida: TDMNotaFiscalRecebida
  Height = 586
  Width = 1230
  object fdtrnsNotaFiscalRecebida: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 40
  end
  object fdqryLISTA_NOTA_FISCAL: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalRecebida
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal.nf_empresa,'
      '    tb_nota_fiscal.nf_id,'
      '    tb_nota_fiscal.nf_entrada_saida,'
      '    tb_nota_fiscal.nf_modelo,'
      '    tb_nota_fiscal.nf_serie,'
      '    tb_nota_fiscal.nf_subserie,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_nota_fiscal.nf_dt_emissao,'
      '    tb_nota_fiscal.nf_dt_lancamento,'
      '    tb_nota_fiscal.nf_natureza_operacao,'
      '    tb_nota_fiscal.nf_pedido_venda,'
      '    tb_nota_fiscal.nf_pedido_compra,'
      '    tb_nota_fiscal.nf_data_saida,'
      '    tb_nota_fiscal.nf_hora_saida,'
      '    tb_nota_fiscal.nf_cliente,'
      '    tb_nota_fiscal.nf_fornecedor,'
      '    tb_nota_fiscal.nf_volume,'
      '    tb_nota_fiscal.nf_especie,'
      '    tb_nota_fiscal.nf_marca,'
      '    tb_nota_fiscal.nf_numeracao,'
      '    tb_nota_fiscal.nf_peso_liquido,'
      '    tb_nota_fiscal.nf_peso_bruto,'
      '    tb_nota_fiscal.nf_transportador,'
      '    tb_nota_fiscal.nf_placa,'
      '    tb_nota_fiscal.nf_tipo_frete,'
      '    tb_nota_fiscal.nf_forma_pagto,'
      '    tb_nota_fiscal.nf_dados_adicionais,'
      '    tb_nota_fiscal.nf_valor_bc_icms_frete,'
      '    tb_nota_fiscal.nf_valor_icms_frete,'
      '    tb_nota_fiscal.nf_valor_produtos,'
      '    tb_nota_fiscal.nf_valor_bc_icms,'
      '    tb_nota_fiscal.nf_valor_icms,'
      '    tb_nota_fiscal.nf_valor_bc_st,'
      '    tb_nota_fiscal.nf_valor_st,'
      '    tb_nota_fiscal.nf_valor_bc_ipi,'
      '    tb_nota_fiscal.nf_valor_ipi,'
      '    tb_nota_fiscal.nf_valor_despesas,'
      '    tb_nota_fiscal.nf_valor_desconto,'
      '    tb_nota_fiscal.nf_valor_frete,'
      '    tb_nota_fiscal.nf_valor_seguro,'
      '    tb_nota_fiscal.nf_valor_total,'
      '    tb_nota_fiscal_nfe.nfe_caminho_pdf,'
      
        '    coalesce('#39'CLI: '#39'||tb_cliente.cli_rsocial_nome, '#39'FOR: '#39'||tb_f' +
        'ornecedor.for_rsocial_nome) as nf_destinatario,'
      '    tb_fornecedor.for_rsocial_nome,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_nota_fiscal.nf_status,'
      '    tb_natureza_operacao.nop_descricao_nf,'
      '    tb_natureza_operacao.nop_cfop,'
      '    case when tb_nota_fiscal.nf_finalidade = 1 then '#39'NORMAL'#39
      '         when tb_nota_fiscal.nf_finalidade = 4 then '#39'DEVOLUCAO'#39
      '                                               else '#39'NORMAL'#39
      '    end as nf_finalidade'
      'from tb_nota_fiscal'
      
        '   left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb' +
        '_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_client' +
        'e.cli_id)'
      
        '   left outer join tb_fornecedor on (tb_nota_fiscal.nf_empresa =' +
        ' tb_fornecedor.for_empresa) and (tb_nota_fiscal.nf_fornecedor = ' +
        'tb_fornecedor.for_id)'
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_em' +
        'presa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf' +
        '_natureza_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empr' +
        'esa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id ' +
        '= tb_nota_fiscal_nfe.nfe_notafiscal)'
      ''
      'where '
      '   ('
      '      (tb_nota_fiscal.nf_empresa = :nf_empresa)   '
      '   and'
      '      (tb_natureza_operacao.nop_emitir_receber = '#39'R'#39')'
      '   and '
      
        '      (cast(tb_nota_fiscal.nf_dt_lancamento as date) = :nf_dt_em' +
        'issao)'
      '   )'
      'order by tb_nota_fiscal.nf_id desc')
    Left = 80
    Top = 112
    ParamData = <
      item
        Name = 'NF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NF_DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_NOTA_FISCALNF_EMPRESA: TIntegerField
      FieldName = 'NF_EMPRESA'
      Origin = 'NF_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_FISCALNF_ID: TIntegerField
      DisplayLabel = 'C'#243'digo '
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_FISCALNF_ENTRADA_SAIDA: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'NF_ENTRADA_SAIDA'
      Origin = 'NF_ENTRADA_SAIDA'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCALNF_MODELO: TStringField
      DisplayLabel = 'Modelo'
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_SUBSERIE: TStringField
      DisplayLabel = 'Sub S'#233'rie'
      FieldName = 'NF_SUBSERIE'
      Origin = 'NF_SUBSERIE'
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_NOTA_FISCALNF_DT_EMISSAO: TDateField
      DisplayLabel = 'Entrada'
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
    end
    object fdqryLISTA_NOTA_FISCALNF_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'NF_DT_LANCAMENTO'
      Origin = 'NF_DT_LANCAMENTO'
    end
    object fdqryLISTA_NOTA_FISCALNF_NATUREZA_OPERACAO: TIntegerField
      DisplayLabel = 'C'#243'd.Nat.Op'
      FieldName = 'NF_NATUREZA_OPERACAO'
      Origin = 'NF_NATUREZA_OPERACAO'
    end
    object fdqryLISTA_NOTA_FISCALNOP_DESCRICAO_NF: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Natureza Opera'#231#227'o'
      FieldName = 'NOP_DESCRICAO_NF'
      Origin = 'NOP_DESCRICAO_NF'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_NOTA_FISCALNOP_CFOP: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'CFOP'
      FieldName = 'NOP_CFOP'
      Origin = 'NOP_CFOP'
      ProviderFlags = []
      ReadOnly = True
      Size = 4
    end
    object fdqryLISTA_NOTA_FISCALNF_PEDIDO_VENDA: TIntegerField
      DisplayLabel = 'Pedido Venda'
      FieldName = 'NF_PEDIDO_VENDA'
      Origin = 'NF_PEDIDO_VENDA'
    end
    object fdqryLISTA_NOTA_FISCALNF_DATA_SAIDA: TDateField
      DisplayLabel = 'Data Sa'#237'da'
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
    end
    object fdqryLISTA_NOTA_FISCALNF_HORA_SAIDA: TTimeField
      DisplayLabel = 'Hora Sa'#237'da'
      FieldName = 'NF_HORA_SAIDA'
      Origin = 'NF_HORA_SAIDA'
    end
    object fdqryLISTA_NOTA_FISCALNF_CLIENTE: TIntegerField
      FieldName = 'NF_CLIENTE'
      Origin = 'NF_CLIENTE'
    end
    object fdqryLISTA_NOTA_FISCALNF_FORNECEDOR: TIntegerField
      FieldName = 'NF_FORNECEDOR'
      Origin = 'NF_FORNECEDOR'
    end
    object fdqryLISTA_NOTA_FISCALNF_VOLUME: TIntegerField
      FieldName = 'NF_VOLUME'
      Origin = 'NF_VOLUME'
    end
    object fdqryLISTA_NOTA_FISCALNF_ESPECIE: TStringField
      FieldName = 'NF_ESPECIE'
      Origin = 'NF_ESPECIE'
      Size = 60
    end
    object fdqryLISTA_NOTA_FISCALNF_MARCA: TStringField
      FieldName = 'NF_MARCA'
      Origin = 'NF_MARCA'
      Size = 60
    end
    object fdqryLISTA_NOTA_FISCALNF_NUMERACAO: TStringField
      FieldName = 'NF_NUMERACAO'
      Origin = 'NF_NUMERACAO'
      Size = 60
    end
    object fdqryLISTA_NOTA_FISCALNF_PESO_LIQUIDO: TBCDField
      FieldName = 'NF_PESO_LIQUIDO'
      Origin = 'NF_PESO_LIQUIDO'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_NOTA_FISCALNF_PESO_BRUTO: TBCDField
      FieldName = 'NF_PESO_BRUTO'
      Origin = 'NF_PESO_BRUTO'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_NOTA_FISCALNF_TRANSPORTADOR: TIntegerField
      FieldName = 'NF_TRANSPORTADOR'
      Origin = 'NF_TRANSPORTADOR'
    end
    object fdqryLISTA_NOTA_FISCALNF_PLACA: TStringField
      FieldName = 'NF_PLACA'
      Origin = 'NF_PLACA'
      Size = 8
    end
    object fdqryLISTA_NOTA_FISCALNF_TIPO_FRETE: TIntegerField
      FieldName = 'NF_TIPO_FRETE'
      Origin = 'NF_TIPO_FRETE'
    end
    object fdqryLISTA_NOTA_FISCALNF_FORMA_PAGTO: TIntegerField
      FieldName = 'NF_FORMA_PAGTO'
      Origin = 'NF_FORMA_PAGTO'
    end
    object fdqryLISTA_NOTA_FISCALNF_DADOS_ADICIONAIS: TBlobField
      FieldName = 'NF_DADOS_ADICIONAIS'
      Origin = 'NF_DADOS_ADICIONAIS'
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_BC_ICMS_FRETE: TBCDField
      DisplayLabel = 'Valor BC ICMS Frete'
      FieldName = 'NF_VALOR_BC_ICMS_FRETE'
      Origin = 'NF_VALOR_BC_ICMS_FRETE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_ICMS_FRETE: TBCDField
      DisplayLabel = 'Valor ICMS Frete'
      FieldName = 'NF_VALOR_ICMS_FRETE'
      Origin = 'NF_VALOR_ICMS_FRETE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_PRODUTOS: TBCDField
      DisplayLabel = 'Valor Produtos'
      FieldName = 'NF_VALOR_PRODUTOS'
      Origin = 'NF_VALOR_PRODUTOS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_BC_ICMS: TBCDField
      DisplayLabel = 'Valor BC ICMS'
      FieldName = 'NF_VALOR_BC_ICMS'
      Origin = 'NF_VALOR_BC_ICMS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_ICMS: TBCDField
      DisplayLabel = 'Valor ICMS'
      FieldName = 'NF_VALOR_ICMS'
      Origin = 'NF_VALOR_ICMS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_BC_ST: TBCDField
      DisplayLabel = 'Valor BC ST'
      FieldName = 'NF_VALOR_BC_ST'
      Origin = 'NF_VALOR_BC_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_ST: TBCDField
      DisplayLabel = 'Valor ST'
      FieldName = 'NF_VALOR_ST'
      Origin = 'NF_VALOR_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_BC_IPI: TBCDField
      DisplayLabel = 'Valor BC IPI'
      FieldName = 'NF_VALOR_BC_IPI'
      Origin = 'NF_VALOR_BC_IPI'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_IPI: TBCDField
      DisplayLabel = 'Valor IPI'
      FieldName = 'NF_VALOR_IPI'
      Origin = 'NF_VALOR_IPI'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_DESPESAS: TBCDField
      DisplayLabel = 'Valor Despesas'
      FieldName = 'NF_VALOR_DESPESAS'
      Origin = 'NF_VALOR_DESPESAS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'NF_VALOR_DESCONTO'
      Origin = 'NF_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_FRETE: TBCDField
      DisplayLabel = 'Valor Frete'
      FieldName = 'NF_VALOR_FRETE'
      Origin = 'NF_VALOR_FRETE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_SEGURO: TBCDField
      DisplayLabel = 'Valor Seguro'
      FieldName = 'NF_VALOR_SEGURO'
      Origin = 'NF_VALOR_SEGURO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'NF_VALOR_TOTAL'
      Origin = 'NF_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_DESTINATARIO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Destinat'#225'rio'
      FieldName = 'NF_DESTINATARIO'
      Origin = 'NF_DESTINATARIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_NOTA_FISCALFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_NOTA_FISCALCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_NOTA_FISCALNF_SERIE: TIntegerField
      DisplayLabel = 'S'#233'rie'
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
      Required = True
    end
    object fdqryLISTA_NOTA_FISCALNF_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'NF_STATUS'
      Origin = 'NF_STATUS'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCALNFE_CAMINHO_PDF: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Caminho PDF'
      FieldName = 'NFE_CAMINHO_PDF'
      Origin = 'NFE_CAMINHO_PDF'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryLISTA_NOTA_FISCALNF_PEDIDO_COMPRA: TIntegerField
      DisplayLabel = 'Pedido Compra'
      FieldName = 'NF_PEDIDO_COMPRA'
      Origin = 'NF_PEDIDO_COMPRA'
    end
    object fdqryLISTA_NOTA_FISCALNF_FINALIDADE: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Finalidade'
      FieldName = 'NF_FINALIDADE'
      Origin = 'NF_FINALIDADE'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 9
    end
  end
  object fdqryTB_NOTA_FISCAL: TFDQuery
    OnCalcFields = fdqryTB_NOTA_FISCALCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalRecebida
    ResourceOptions.AssignedValues = [rvDirectExecute]
    UpdateOptions.AssignedValues = [uvUpdateChngFields, uvLockMode, uvRefreshMode, uvCheckRequired, uvCheckReadOnly]
    UpdateOptions.UpdateChangedFields = False
    UpdateOptions.LockMode = lmOptimistic
    UpdateOptions.RefreshMode = rmManual
    UpdateOptions.CheckRequired = False
    UpdateOptions.CheckReadOnly = False
    SQL.Strings = (
      'select *    '
      'from tb_nota_fiscal'
      'where '
      '   ('
      '      (tb_nota_fiscal.nf_empresa = :nf_empresa)'
      '   and '
      '      (tb_nota_fiscal.nf_id = :nf_id)'
      '   )')
    Left = 240
    Top = 112
    ParamData = <
      item
        Name = 'NF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NF_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_NOTA_FISCALNF_EMPRESA: TIntegerField
      FieldName = 'NF_EMPRESA'
      Origin = 'NF_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_FISCALNF_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA: TStringField
      DisplayLabel = 'Entrada / Sa'#237'da'
      FieldName = 'NF_ENTRADA_SAIDA'
      Origin = 'NF_ENTRADA_SAIDA'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_MODELO: TStringField
      DisplayLabel = 'Modelo'
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_SERIE: TIntegerField
      DisplayLabel = 'S'#233'rie'
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
    end
    object fdqryTB_NOTA_FISCALNF_SUBSERIE: TStringField
      DisplayLabel = 'Sub S'#233'rie'
      FieldName = 'NF_SUBSERIE'
      Origin = 'NF_SUBSERIE'
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_NOTA_FISCALNF_DT_EMISSAO: TDateField
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
    end
    object fdqryTB_NOTA_FISCALNF_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data Lan'#231'amento'
      FieldName = 'NF_DT_LANCAMENTO'
      Origin = 'NF_DT_LANCAMENTO'
    end
    object fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO: TIntegerField
      DisplayLabel = 'Natureza Opera'#231#227'o'
      FieldName = 'NF_NATUREZA_OPERACAO'
      Origin = 'NF_NATUREZA_OPERACAO'
    end
    object fdqryTB_NOTA_FISCALNF_PEDIDO_VENDA: TIntegerField
      DisplayLabel = 'Pedido Venda'
      FieldName = 'NF_PEDIDO_VENDA'
      Origin = 'NF_PEDIDO_VENDA'
    end
    object fdqryTB_NOTA_FISCALNF_MARCA: TStringField
      DisplayLabel = 'Marca'
      FieldName = 'NF_MARCA'
      Origin = 'NF_MARCA'
      Size = 60
    end
    object fdqryTB_NOTA_FISCALNF_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'NF_PESO_BRUTO'
      Origin = 'NF_PESO_BRUTO'
      Precision = 18
      Size = 3
    end
    object fdqryTB_NOTA_FISCALNF_DATA_SAIDA: TDateField
      DisplayLabel = 'Data Sa'#237'da'
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
    end
    object fdqryTB_NOTA_FISCALNF_HORA_SAIDA: TTimeField
      DisplayLabel = 'Hora Sa'#237'da'
      FieldName = 'NF_HORA_SAIDA'
      Origin = 'NF_HORA_SAIDA'
    end
    object fdqryTB_NOTA_FISCALNF_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'NF_CLIENTE'
      Origin = 'NF_CLIENTE'
    end
    object fdqryTB_NOTA_FISCALNF_FORNECEDOR: TIntegerField
      DisplayLabel = 'Fornecedor'
      FieldName = 'NF_FORNECEDOR'
      Origin = 'NF_FORNECEDOR'
    end
    object fdqryTB_NOTA_FISCALNF_VOLUME: TIntegerField
      DisplayLabel = 'Volume'
      FieldName = 'NF_VOLUME'
      Origin = 'NF_VOLUME'
    end
    object fdqryTB_NOTA_FISCALNF_ESPECIE: TStringField
      DisplayLabel = 'Esp'#233'cie'
      FieldName = 'NF_ESPECIE'
      Origin = 'NF_ESPECIE'
      Size = 60
    end
    object fdqryTB_NOTA_FISCALNF_NUMERACAO: TStringField
      DisplayLabel = 'Numera'#231#227'o'
      FieldName = 'NF_NUMERACAO'
      Origin = 'NF_NUMERACAO'
      Size = 60
    end
    object fdqryTB_NOTA_FISCALNF_PESO_LIQUIDO: TBCDField
      DisplayLabel = 'Peso L'#237'quido'
      FieldName = 'NF_PESO_LIQUIDO'
      Origin = 'NF_PESO_LIQUIDO'
      Precision = 18
      Size = 3
    end
    object fdqryTB_NOTA_FISCALNF_PLACA: TStringField
      DisplayLabel = 'Placa'
      FieldName = 'NF_PLACA'
      Origin = 'NF_PLACA'
      Size = 8
    end
    object fdqryTB_NOTA_FISCALNF_TIPO_FRETE: TIntegerField
      DisplayLabel = 'Tipo Frete'
      FieldName = 'NF_TIPO_FRETE'
      Origin = 'NF_TIPO_FRETE'
    end
    object fdqryTB_NOTA_FISCALNF_FORMA_PAGTO: TIntegerField
      DisplayLabel = 'Forma Pagamento'
      FieldName = 'NF_FORMA_PAGTO'
      Origin = 'NF_FORMA_PAGTO'
    end
    object fdqryTB_NOTA_FISCALNF_DADOS_ADICIONAIS: TBlobField
      DisplayLabel = 'Dados Adicionais'
      FieldName = 'NF_DADOS_ADICIONAIS'
      Origin = 'NF_DADOS_ADICIONAIS'
    end
    object fdqryTB_NOTA_FISCALNF_PEDIDO_COMPRA: TIntegerField
      DisplayLabel = 'Pedido Compra'
      FieldName = 'NF_PEDIDO_COMPRA'
      Origin = 'NF_PEDIDO_COMPRA'
    end
    object fdqryTB_NOTA_FISCALNF_TRANSPORTADOR: TIntegerField
      DisplayLabel = 'Transportador'
      FieldName = 'NF_TRANSPORTADOR'
      Origin = 'NF_TRANSPORTADOR'
    end
    object fdqryTB_NOTA_FISCALNF_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'NF_STATUS'
      Origin = 'NF_STATUS'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_FCP_ICMS: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_FCP_ICMS'
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_FCP_ST: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_FCP_ST'
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_FCP_ST_RET: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_FCP_ST_RET'
    end
    object fdqryTB_NOTA_FISCALNF_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'NF_USUARIO'
      Origin = 'NF_USUARIO'
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_BC_ICMS_FRETE: TBCDField
      DisplayLabel = 'BC ICMS Frete'
      FieldName = 'NF_VALOR_BC_ICMS_FRETE'
      Origin = 'NF_VALOR_BC_ICMS_FRETE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 2
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_ICMS_FRETE: TBCDField
      DisplayLabel = 'Valor ICMS Frete'
      FieldName = 'NF_VALOR_ICMS_FRETE'
      Origin = 'NF_VALOR_ICMS_FRETE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 2
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_PRODUTOS: TBCDField
      DisplayLabel = 'Valor Produtos'
      FieldName = 'NF_VALOR_PRODUTOS'
      Origin = 'NF_VALOR_PRODUTOS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 2
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_FCP_ICMS: TBCDField
      DisplayLabel = 'FCP ICMS Valor'
      FieldName = 'NF_VALOR_FCP_ICMS'
      Origin = 'NF_VALOR_FCP_ICMS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_FCP_ST: TBCDField
      DisplayLabel = 'FCP ST Valor'
      FieldName = 'NF_VALOR_FCP_ST'
      Origin = 'NF_VALOR_FCP_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_FCP_ST_RET: TBCDField
      DisplayLabel = 'FCP ST RET Valor'
      FieldName = 'NF_VALOR_FCP_ST_RET'
      Origin = 'NF_VALOR_FCP_ST_RET'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_BC_ICMS: TBCDField
      DisplayLabel = 'BC ICMS'
      FieldName = 'NF_VALOR_BC_ICMS'
      Origin = 'NF_VALOR_BC_ICMS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 2
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_ICMS: TBCDField
      DisplayLabel = 'Valor ICMS'
      FieldName = 'NF_VALOR_ICMS'
      Origin = 'NF_VALOR_ICMS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 2
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_BC_ST: TBCDField
      DisplayLabel = 'BC ICMS ST'
      FieldName = 'NF_VALOR_BC_ST'
      Origin = 'NF_VALOR_BC_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 2
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_ST: TBCDField
      DisplayLabel = 'Valor ICMS ST'
      FieldName = 'NF_VALOR_ST'
      Origin = 'NF_VALOR_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 2
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_BC_IPI: TBCDField
      DisplayLabel = 'BC IPI'
      FieldName = 'NF_VALOR_BC_IPI'
      Origin = 'NF_VALOR_BC_IPI'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 2
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_IPI: TBCDField
      DisplayLabel = 'Valor IPI'
      FieldName = 'NF_VALOR_IPI'
      Origin = 'NF_VALOR_IPI'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 2
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_DESPESAS: TBCDField
      DisplayLabel = 'Valor Outras Despesas'
      FieldName = 'NF_VALOR_DESPESAS'
      Origin = 'NF_VALOR_DESPESAS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 2
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'NF_VALOR_DESCONTO'
      Origin = 'NF_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 2
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_FRETE: TBCDField
      DisplayLabel = 'Valor Frete'
      FieldName = 'NF_VALOR_FRETE'
      Origin = 'NF_VALOR_FRETE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 2
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_SEGURO: TBCDField
      DisplayLabel = 'Valor Seguro'
      FieldName = 'NF_VALOR_SEGURO'
      Origin = 'NF_VALOR_SEGURO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 2
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'NF_VALOR_TOTAL'
      Origin = 'NF_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 2
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_ALIQ_ICMS_FRETE: TBCDField
      DisplayLabel = 'Al'#237'quota ICMS Frete'
      FieldName = 'NF_ALIQ_ICMS_FRETE'
      Origin = 'NF_ALIQ_ICMS_FRETE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 2
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_RECEBER_AVISTA: TBCDField
      DisplayLabel = 'Valor Recebido '#224' Vista'
      FieldName = 'NF_VALOR_RECEBER_AVISTA'
      Origin = 'NF_VALOR_RECEBER_AVISTA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 2
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_RECEBER_APRAZO: TBCDField
      DisplayLabel = 'Valor Recebido '#224' Prazo'
      FieldName = 'NF_VALOR_RECEBER_APRAZO'
      Origin = 'NF_VALOR_RECEBER_APRAZO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 2
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_DINHEIRO: TBCDField
      DisplayLabel = 'Valor Recebido Dinheiro'
      FieldName = 'NF_VALOR_RECEBIDO_DINHEIRO'
      Origin = 'NF_VALOR_RECEBIDO_DINHEIRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 2
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_CARTAO: TBCDField
      DisplayLabel = 'Valor Recebido Cart'#227'o'
      FieldName = 'NF_VALOR_RECEBIDO_CARTAO'
      Origin = 'NF_VALOR_RECEBIDO_CARTAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 2
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_CHEQUE: TBCDField
      DisplayLabel = 'Valor Recebido Cheque'
      FieldName = 'NF_VALOR_RECEBIDO_CHEQUE'
      Origin = 'NF_VALOR_RECEBIDO_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 2
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_TOTAL_RECEBIDO: TBCDField
      DisplayLabel = 'Valor Total Recebido'
      FieldName = 'NF_VALOR_TOTAL_RECEBIDO'
      Origin = 'NF_VALOR_TOTAL_RECEBIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 2
      Size = 2
    end
    object fdqryTB_NOTA_FISCALFC_TOTAL_NOTA: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_NOTA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 2
      Calculated = True
    end
    object fdqryTB_NOTA_FISCALFC_TOTAL_ACREC: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_ACREC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 2
      Calculated = True
    end
    object fdqryTB_NOTA_FISCALFC_TOTAL_DESC: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_DESC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 2
      Calculated = True
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_IPI: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_IPI'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 2
      Calculated = True
    end
    object fdqryTB_NOTA_FISCALFC_TOTAL_PRODUTOS: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_PRODUTOS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 2
      Calculated = True
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_ST: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 2
      Calculated = True
    end
    object fdqryTB_NOTA_FISCALFC_BC_ST: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_BC_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 2
      Calculated = True
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_ICMS: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_ICMS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 2
      Calculated = True
    end
    object fdqryTB_NOTA_FISCALFC_BC_ICMS: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_BC_ICMS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 2
      Calculated = True
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_RECEBER_APRAZO: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_RECEBER_APRAZO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 2
      Calculated = True
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_TOTAL_RECEBIDO: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_TOTAL_RECEBIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 2
      Calculated = True
    end
    object fdqryTB_NOTA_FISCALFC_TOTAL_FINANCEIRO: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_FINANCEIRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 2
      Calculated = True
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_RECEBIDO_CHEQUE: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_RECEBIDO_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 2
      Calculated = True
    end
    object fdqryTB_NOTA_FISCALFC_TOTAL_RECEBER: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_RECEBER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 2
      Calculated = True
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_FRETE: TCurrencyField
      DisplayLabel = 'Valor Frete'
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_FRETE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_SEGURO: TCurrencyField
      DisplayLabel = 'Valor Seguro'
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_SEGURO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_NOTA_FISCALNF_CUSTO_ADICIONAL: TBCDField
      DisplayLabel = 'Custo Adicional'
      FieldName = 'NF_CUSTO_ADICIONAL'
      Origin = 'NF_CUSTO_ADICIONAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALFC_CUSTO_ADICIONAL: TCurrencyField
      DisplayLabel = 'Custo Total'
      FieldKind = fkInternalCalc
      FieldName = 'FC_CUSTO_ADICIONAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_NOTA_FISCALNF_TOTAL_CUSTO: TBCDField
      DisplayLabel = 'Total Custo'
      FieldName = 'NF_TOTAL_CUSTO'
      Origin = 'NF_TOTAL_CUSTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_CONTA_DEBITO: TIntegerField
      DisplayLabel = 'Conta D'#233'bito'
      FieldName = 'NF_CONTA_DEBITO'
      Origin = 'NF_CONTA_DEBITO'
    end
    object fdqryTB_NOTA_FISCALNF_CONTA_CREDITO: TIntegerField
      DisplayLabel = 'Conta Cr'#233'dito'
      FieldName = 'NF_CONTA_CREDITO'
      Origin = 'NF_CONTA_CREDITO'
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_FCP: TBCDField
      FieldName = 'NF_VALOR_FCP'
      Origin = 'NF_VALOR_FCP'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_REMETENTE: TIntegerField
      FieldName = 'NF_REMETENTE'
      Origin = 'NF_REMETENTE'
    end
    object fdqryTB_NOTA_FISCALNF_DESTINATARIO: TIntegerField
      FieldName = 'NF_DESTINATARIO'
      Origin = 'NF_DESTINATARIO'
    end
    object fdqryTB_NOTA_FISCALNF_EXPEDIDOR: TIntegerField
      FieldName = 'NF_EXPEDIDOR'
      Origin = 'NF_EXPEDIDOR'
    end
    object fdqryTB_NOTA_FISCALNF_RECEBEDOR: TIntegerField
      FieldName = 'NF_RECEBEDOR'
      Origin = 'NF_RECEBEDOR'
    end
    object fdqryTB_NOTA_FISCALNF_UF_PLACA: TStringField
      FieldName = 'NF_UF_PLACA'
      Origin = 'NF_UF_PLACA'
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_TOTAL_RECEBER: TBCDField
      FieldName = 'NF_VALOR_TOTAL_RECEBER'
      Origin = 'NF_VALOR_TOTAL_RECEBER'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_PIS: TBCDField
      FieldName = 'NF_VALOR_PIS'
      Origin = 'NF_VALOR_PIS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_COFINS: TBCDField
      FieldName = 'NF_VALOR_COFINS'
      Origin = 'NF_VALOR_COFINS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_FINALIDADE: TIntegerField
      FieldName = 'NF_FINALIDADE'
      Origin = 'NF_FINALIDADE'
    end
    object fdqryTB_NOTA_FISCALNF_NFE_REFERENCIADA: TStringField
      FieldName = 'NF_NFE_REFERENCIADA'
      Origin = 'NF_NFE_REFERENCIADA'
      Size = 44
    end
    object fdqryTB_NOTA_FISCALNF_NOTA_FISCAL_IMPORTADA: TIntegerField
      FieldName = 'NF_NOTA_FISCAL_IMPORTADA'
      Origin = 'NF_NOTA_FISCAL_IMPORTADA'
    end
    object fdqryTB_NOTA_FISCALNF_CARGA: TIntegerField
      FieldName = 'NF_CARGA'
      Origin = 'NF_CARGA'
    end
    object fdqryTB_NOTA_FISCALNF_SELECIONADO: TStringField
      FieldName = 'NF_SELECIONADO'
      Origin = 'NF_SELECIONADO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_DADOS_FISCAIS: TBlobField
      FieldName = 'NF_DADOS_FISCAIS'
      Origin = 'NF_DADOS_FISCAIS'
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_ICMS_UF_ORIGEM: TBCDField
      FieldName = 'NF_VALOR_ICMS_UF_ORIGEM'
      Origin = 'NF_VALOR_ICMS_UF_ORIGEM'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_ICMS_UF_DEST: TBCDField
      FieldName = 'NF_VALOR_ICMS_UF_DEST'
      Origin = 'NF_VALOR_ICMS_UF_DEST'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_RNTRC: TStringField
      FieldName = 'NF_RNTRC'
      Origin = 'NF_RNTRC'
    end
    object fdqryTB_NOTA_FISCALNF_ALTERAR_DADOS_VOLUME: TStringField
      FieldName = 'NF_ALTERAR_DADOS_VOLUME'
      Origin = 'NF_ALTERAR_DADOS_VOLUME'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_BC_II: TBCDField
      FieldName = 'NF_VALOR_BC_II'
      Origin = 'NF_VALOR_BC_II'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_II: TBCDField
      FieldName = 'NF_VALOR_II'
      Origin = 'NF_VALOR_II'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_IMPORTACAO: TStringField
      FieldName = 'NF_IMPORTACAO'
      Origin = 'NF_IMPORTACAO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_CARGA_ORDEM: TIntegerField
      FieldName = 'NF_CARGA_ORDEM'
      Origin = 'NF_CARGA_ORDEM'
    end
    object fdqryTB_NOTA_FISCALNF_ALIQ_CRED_ICMS: TBCDField
      FieldName = 'NF_ALIQ_CRED_ICMS'
      Origin = 'NF_ALIQ_CRED_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_CRED_ICMS: TBCDField
      FieldName = 'NF_VALOR_CRED_ICMS'
      Origin = 'NF_VALOR_CRED_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_REDESPACHO: TIntegerField
      FieldName = 'NF_REDESPACHO'
      Origin = 'NF_REDESPACHO'
    end
    object fdqryTB_NOTA_FISCALNF_TIPO_FRETE_RED: TIntegerField
      FieldName = 'NF_TIPO_FRETE_RED'
      Origin = 'NF_TIPO_FRETE_RED'
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_IPI_DEVOLV: TBCDField
      FieldName = 'NF_VALOR_IPI_DEVOLV'
      Origin = 'NF_VALOR_IPI_DEVOLV'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_PERC_IPI_DEVOLVIDO: TCurrencyField
      FieldName = 'NF_PERC_IPI_DEVOLVIDO'
      Origin = 'NF_PERC_IPI_DEVOLVIDO'
    end
    object fdqryTB_NOTA_FISCALNF_GRUPO_REPASSE_ICMS: TStringField
      FieldName = 'NF_GRUPO_REPASSE_ICMS'
      Origin = 'NF_GRUPO_REPASSE_ICMS'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_ICMS_DESON: TBCDField
      FieldName = 'NF_VALOR_ICMS_DESON'
      Origin = 'NF_VALOR_ICMS_DESON'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_NUMERO_LOTE: TIntegerField
      FieldName = 'NF_NUMERO_LOTE'
      Origin = 'NF_NUMERO_LOTE'
    end
    object fdqryTB_NOTA_FISCALNF_PRE_VENDA: TIntegerField
      FieldName = 'NF_PRE_VENDA'
      Origin = 'NF_PRE_VENDA'
    end
    object fdqryTB_NOTA_FISCALNF_CLIENTE_AVULSO: TStringField
      FieldName = 'NF_CLIENTE_AVULSO'
      Origin = 'NF_CLIENTE_AVULSO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_AVULSO_RAZAO: TStringField
      FieldName = 'NF_AVULSO_RAZAO'
      Origin = 'NF_AVULSO_RAZAO'
      Size = 100
    end
    object fdqryTB_NOTA_FISCALNF_AVULSO_CNPJ_CPF: TStringField
      FieldName = 'NF_AVULSO_CNPJ_CPF'
      Origin = 'NF_AVULSO_CNPJ_CPF'
      Size = 14
    end
    object fdqryTB_NOTA_FISCALNF_AVULSO_IE_CI: TStringField
      FieldName = 'NF_AVULSO_IE_CI'
      Origin = 'NF_AVULSO_IE_CI'
      Size = 18
    end
    object fdqryTB_NOTA_FISCALNF_AVULSO_ENDERECO: TStringField
      FieldName = 'NF_AVULSO_ENDERECO'
      Origin = 'NF_AVULSO_ENDERECO'
      Size = 100
    end
    object fdqryTB_NOTA_FISCALNF_AVULSO_COMPLEMENTO: TStringField
      FieldName = 'NF_AVULSO_COMPLEMENTO'
      Origin = 'NF_AVULSO_COMPLEMENTO'
      Size = 80
    end
    object fdqryTB_NOTA_FISCALNF_AVULSO_NUMERO: TStringField
      FieldName = 'NF_AVULSO_NUMERO'
      Origin = 'NF_AVULSO_NUMERO'
      Size = 10
    end
    object fdqryTB_NOTA_FISCALNF_AVULSO_BAIRRO: TStringField
      FieldName = 'NF_AVULSO_BAIRRO'
      Origin = 'NF_AVULSO_BAIRRO'
      Size = 50
    end
    object fdqryTB_NOTA_FISCALNF_AVULSO_COD_CIDADE: TIntegerField
      FieldName = 'NF_AVULSO_COD_CIDADE'
      Origin = 'NF_AVULSO_COD_CIDADE'
    end
    object fdqryTB_NOTA_FISCALNF_AVULSO_ESTADO: TStringField
      FieldName = 'NF_AVULSO_ESTADO'
      Origin = 'NF_AVULSO_ESTADO'
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_AVULSO_CEP: TStringField
      FieldName = 'NF_AVULSO_CEP'
      Origin = 'NF_AVULSO_CEP'
      Size = 10
    end
    object fdqryTB_NOTA_FISCALNF_AVULSO_TELEFONE: TStringField
      FieldName = 'NF_AVULSO_TELEFONE'
      Origin = 'NF_AVULSO_TELEFONE'
    end
    object fdqryTB_NOTA_FISCALNF_VENDEDOR: TIntegerField
      FieldName = 'NF_VENDEDOR'
      Origin = 'NF_VENDEDOR'
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_TROCO: TBCDField
      FieldName = 'NF_VALOR_TROCO'
      Origin = 'NF_VALOR_TROCO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_ORIGEM: TStringField
      FieldName = 'NF_ORIGEM'
      Origin = 'NF_ORIGEM'
      Size = 10
    end
    object fdqryTB_NOTA_FISCALNF_TABELA_PRECO: TIntegerField
      FieldName = 'NF_TABELA_PRECO'
      Origin = 'NF_TABELA_PRECO'
    end
    object fdqryTB_NOTA_FISCALNF_FECHAMENTO_CAIXA: TIntegerField
      FieldName = 'NF_FECHAMENTO_CAIXA'
      Origin = 'NF_FECHAMENTO_CAIXA'
    end
    object fdqryTB_NOTA_FISCALNF_ECF: TIntegerField
      FieldName = 'NF_ECF'
      Origin = 'NF_ECF'
    end
    object fdqryTB_NOTA_FISCALNF_SUBSTITUICAO: TIntegerField
      FieldName = 'NF_SUBSTITUICAO'
      Origin = 'NF_SUBSTITUICAO'
    end
    object fdqryTB_NOTA_FISCALNF_XPED: TStringField
      FieldName = 'NF_XPED'
      Origin = 'NF_XPED'
      Size = 60
    end
    object fdqryTB_NOTA_FISCALNF_INTERMEDIADOR: TIntegerField
      FieldName = 'NF_INTERMEDIADOR'
      Origin = 'NF_INTERMEDIADOR'
    end
    object fdqryTB_NOTA_FISCALNF_LOCAL_EMBARQUE: TIntegerField
      FieldName = 'NF_LOCAL_EMBARQUE'
      Origin = 'NF_LOCAL_EMBARQUE'
    end
    object fdqryTB_NOTA_FISCALNF_GERADO: TStringField
      FieldName = 'NF_GERADO'
      Origin = 'NF_GERADO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_BC_IRRF: TBCDField
      FieldName = 'NF_VALOR_BC_IRRF'
      Origin = 'NF_VALOR_BC_IRRF'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_IRRF: TBCDField
      FieldName = 'NF_VALOR_IRRF'
      Origin = 'NF_VALOR_IRRF'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_NFCE_NAO_EXPORTAR: TStringField
      FieldName = 'NF_NFCE_NAO_EXPORTAR'
      Origin = 'NF_NFCE_NAO_EXPORTAR'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_DEST_CNPJ_CPF: TStringField
      FieldName = 'NF_DEST_CNPJ_CPF'
      Origin = 'NF_DEST_CNPJ_CPF'
      Size = 14
    end
  end
  object dsLISTA_NOTA_FISCAL: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_NOTA_FISCAL
    Left = 80
    Top = 168
  end
  object dsTB_NOTA_FISCAL: TDataSource
    DataSet = fdqryTB_NOTA_FISCAL
    Left = 240
    Top = 168
  end
  object fdqryLISTA_NOTA_FISCAL_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalRecebida
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_item.nfi_empresa,'
      '    tb_nota_fiscal_item.nfi_nota_fiscal,'
      '    tb_nota_fiscal_item.nfi_sequencia,'
      '    tb_nota_fiscal_item.nfi_produto,'
      '    tb_nota_fiscal_item.nfi_descricao,'
      '    tb_nota_fiscal_item.nfi_quantidade,'
      '    tb_nota_fiscal_item.nfi_qtde_estoque,'
      '    tb_nota_fiscal_item.nfi_fator_conversao,'
      '    tb_nota_fiscal_item.nfi_qtde_conversao,'
      '    tb_nota_fiscal_item.nfi_valor_unitario,'
      '    tb_nota_fiscal_item.nfi_valor_desconto,'
      '    tb_nota_fiscal_item.nfi_valor_despesas,'
      '    tb_nota_fiscal_item.nfi_valor_frete,'
      '    tb_nota_fiscal_item.nfi_valor_seguro,'
      '    tb_nota_fiscal_item.nfi_valor_total,'
      '    tb_nota_fiscal_item.nfi_valor_sub_total,'
      '    tb_nota_fiscal_item.nfi_cfop,'
      '    tb_nota_fiscal_item.nfi_ncm,'
      '    tb_nota_fiscal_item.nfi_cest,'
      '    tb_nota_fiscal_item.nfi_unidade,'
      '    tb_nota_fiscal_item.nfi_icms_origem,'
      '    tb_nota_fiscal_item.nfi_icms_csosn,'
      '    tb_nota_fiscal_item.nfi_icms_cst,'
      '    tb_nota_fiscal_item.nfi_icms_bc,'
      '    tb_nota_fiscal_item.nfi_icms_valor,'
      '    tb_nota_fiscal_item.nfi_icms_aliq,'
      '    tb_nota_fiscal_item.nfi_icms_cred_aliq,'
      '    tb_nota_fiscal_item.nfi_icms_cred_valor,'
      '    tb_nota_fiscal_item.nfi_icms_st_bc,'
      '    tb_nota_fiscal_item.nfi_icms_st_valor,'
      '    tb_nota_fiscal_item.nfi_icms_st_aliq,'
      '    tb_nota_fiscal_item.nfi_ipi_cst,'
      '    tb_nota_fiscal_item.nfi_ipi_valor,'
      '    tb_nota_fiscal_item.nfi_ipi_aliq,    '
      '    tb_nota_fiscal_item.nfi_fcp_aliq,'
      '    tb_nota_fiscal_item.nfi_fcp_valor,'
      '    tb_nota_fiscal_item.nfi_fcp_bc,'
      '    tb_nota_fiscal_item.nfi_perc_st,'
      '    tb_nota_fiscal_item.nfi_fcp_st_ret_valor,'
      '    tb_nota_fiscal_item.nfi_fcp_st_ret_aliq,'
      '    tb_nota_fiscal_item.nfi_fcp_st_ret_bc,'
      '    tb_nota_fiscal_item.nfi_fcp_st_valor,'
      '    tb_nota_fiscal_item.nfi_fcp_st_aliq,'
      '    tb_nota_fiscal_item.nfi_fcp_st_bc,'
      '    tb_nota_fiscal_item.nfi_fcp_icms_valor,'
      '    tb_nota_fiscal_item.nfi_fcp_icms_aliq,'
      '    tb_nota_fiscal_item.nfi_fcp_icms_bc,'
      '    tb_nota_fiscal_item.nfi_icms_substituo,'
      '    tb_nota_fiscal_item.nfi_icms_st_bc_ret,'
      '    tb_nota_fiscal_item.nfi_icms_st_valor_ret,'
      '    tb_nota_fiscal_item.nfi_tipo_produto,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_preco_custo,'
      '    tb_produto.prd_lucro,'
      '    tb_produto.prd_preco_venda,'
      '    tb_produto.prd_ncm,'
      '    tb_produto_tributo.prdt_cest,'
      '    tb_nota_fiscal_item_veic.nfiv_chassi,'
      '    tb_nota_fiscal_item_veic.nfiv_numero_motor,'
      '    tb_ncm.ncm_status,'
      '    tb_ncm.ncm_codigo,'
      
        '    (select first 1 tb_prod_codigo_barras.prdc_cod_barras from t' +
        'b_prod_codigo_barras   '
      
        '        where (tb_prod_codigo_barras.prdc_empresa = :nfi_empresa' +
        ')'
      
        '           and (tb_prod_codigo_barras.prdc_produto = tb_nota_fis' +
        'cal_item.nfi_produto)'
      '           and (tb_prod_codigo_barras.prdc_principal =  '#39'S'#39')'
      '     ) as prd_cod_barras'
      'from tb_nota_fiscal_item'
      
        '   left outer join tb_produto on (tb_nota_fiscal_item.nfi_empres' +
        'a = tb_produto.prd_empresa) and (tb_nota_fiscal_item.nfi_produto' +
        ' = tb_produto.prd_id)'
      
        '   left outer join tb_produto_tributo on (tb_nota_fiscal_item.nf' +
        'i_empresa = tb_produto_tributo.prdt_empresa) and (tb_nota_fiscal' +
        '_item.nfi_produto = tb_produto_tributo.prdt_produto)'
      
        '   left outer join tb_nota_fiscal_item_veic on (tb_nota_fiscal_i' +
        'tem.nfi_empresa = tb_nota_fiscal_item_veic.nfiv_empresa) and (tb' +
        '_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal_item_veic.nfi' +
        'v_nota_fiscal) and (tb_nota_fiscal_item.nfi_sequencia = tb_nota_' +
        'fiscal_item_veic.nfiv_sequencia)'
      
        '   left outer join tb_ncm on (tb_nota_fiscal_item.nfi_ncm = tb_n' +
        'cm.ncm_codigo)'
      'where '
      '   ('
      '      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)'
      '   and '
      '      (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal)'
      '   )'
      'order by tb_nota_fiscal_item.nfi_sequencia')
    Left = 80
    Top = 217
    ParamData = <
      item
        Name = 'NFI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFI_NOTA_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_EMPRESA: TIntegerField
      FieldName = 'NFI_EMPRESA'
      Origin = 'NFI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_NOTA_FISCAL: TIntegerField
      FieldName = 'NFI_NOTA_FISCAL'
      Origin = 'NFI_NOTA_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'NFI_SEQUENCIA'
      Origin = 'NFI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PRODUTO: TIntegerField
      DisplayLabel = 'C'#243'd. Produto'
      FieldName = 'NFI_PRODUTO'
      Origin = 'NFI_PRODUTO'
      Required = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Item'
      DisplayWidth = 120
      FieldName = 'NFI_DESCRICAO'
      Origin = 'NFI_DESCRICAO'
      Size = 120
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'NFI_QUANTIDADE'
      Origin = 'NFI_QUANTIDADE'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      DisplayWidth = 19
      FieldName = 'NFI_VALOR_DESCONTO'
      Origin = 'NFI_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS: TBCDField
      DisplayLabel = 'Outras Desp.'
      FieldName = 'NFI_VALOR_DESPESAS'
      Origin = 'NFI_VALOR_DESPESAS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'NFI_VALOR_TOTAL'
      Origin = 'NFI_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CFOP: TStringField
      DisplayLabel = 'CFOP'
      FieldName = 'NFI_CFOP'
      Origin = 'NFI_CFOP'
      Size = 4
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_NCM: TStringField
      DisplayLabel = 'NCM'
      FieldName = 'NFI_NCM'
      Origin = 'NFI_NCM'
      Size = 8
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_UNIDADE: TStringField
      DisplayLabel = 'UN'
      FieldName = 'NFI_UNIDADE'
      Origin = 'NFI_UNIDADE'
      Size = 3
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Produto'
      DisplayWidth = 40
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMPRD_COD_BARRAS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'd. Barras'
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'NFI_VALOR_SUB_TOTAL'
      Origin = 'NFI_VALOR_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO: TStringField
      FieldName = 'NFI_TIPO_PRODUTO'
      Origin = 'NFI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIV_CHASSI: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'N'#250'mero Chassi'
      FieldName = 'NFIV_CHASSI'
      Origin = 'NFIV_CHASSI'
      ProviderFlags = []
      ReadOnly = True
      Size = 17
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIV_NUMERO_MOTOR: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'N'#250'mero Motor'
      FieldName = 'NFIV_NUMERO_MOTOR'
      Origin = 'NFIV_NUMERO_MOTOR'
      ProviderFlags = []
      ReadOnly = True
      Size = 21
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN: TStringField
      FieldName = 'NFI_ICMS_CSOSN'
      Origin = 'NFI_ICMS_CSOSN'
      Size = 4
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CST: TStringField
      DisplayLabel = 'CST'
      FieldName = 'NFI_ICMS_CST'
      Origin = 'NFI_ICMS_CST'
      Size = 3
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_BC: TBCDField
      DisplayLabel = 'BC ICMS'
      FieldName = 'NFI_ICMS_BC'
      Origin = 'NFI_ICMS_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR: TBCDField
      DisplayLabel = 'Valor ICMS'
      FieldName = 'NFI_ICMS_VALOR'
      Origin = 'NFI_ICMS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ: TBCDField
      DisplayLabel = 'Aliq.ICMS'
      FieldName = 'NFI_ICMS_ALIQ'
      Origin = 'NFI_ICMS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CRED_ALIQ: TBCDField
      FieldName = 'NFI_ICMS_CRED_ALIQ'
      Origin = 'NFI_ICMS_CRED_ALIQ'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CRED_VALOR: TBCDField
      FieldName = 'NFI_ICMS_CRED_VALOR'
      Origin = 'NFI_ICMS_CRED_VALOR'
      currency = True
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC: TBCDField
      DisplayLabel = 'BC ST'
      FieldName = 'NFI_ICMS_ST_BC'
      Origin = 'NFI_ICMS_ST_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR: TBCDField
      DisplayLabel = 'Valor ST'
      FieldName = 'NFI_ICMS_ST_VALOR'
      Origin = 'NFI_ICMS_ST_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_ALIQ: TBCDField
      DisplayLabel = 'Aliq. ST'
      FieldName = 'NFI_ICMS_ST_ALIQ'
      Origin = 'NFI_ICMS_ST_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_CST: TStringField
      FieldName = 'NFI_IPI_CST'
      Origin = 'NFI_IPI_CST'
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_BC: TBCDField
      DisplayLabel = 'BC FCP'
      FieldName = 'NFI_FCP_BC'
      Origin = 'NFI_FCP_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PERC_ST: TBCDField
      FieldName = 'NFI_PERC_ST'
      Origin = 'NFI_PERC_ST'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_VALOR: TBCDField
      DisplayLabel = 'FCP ST RET Valor'
      FieldName = 'NFI_FCP_ST_RET_VALOR'
      Origin = 'NFI_FCP_ST_RET_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_ALIQ: TBCDField
      DisplayLabel = 'FCP ST RET Aliq.'
      FieldName = 'NFI_FCP_ST_RET_ALIQ'
      Origin = 'NFI_FCP_ST_RET_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_BC: TBCDField
      DisplayLabel = 'FCP ST RET BC'
      FieldName = 'NFI_FCP_ST_RET_BC'
      Origin = 'NFI_FCP_ST_RET_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_VALOR: TBCDField
      DisplayLabel = 'FCP ST Valor'
      FieldName = 'NFI_FCP_ST_VALOR'
      Origin = 'NFI_FCP_ST_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_ALIQ: TBCDField
      DisplayLabel = 'FCP ST Aliq.'
      FieldName = 'NFI_FCP_ST_ALIQ'
      Origin = 'NFI_FCP_ST_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_BC: TBCDField
      DisplayLabel = 'FCP ST BC'
      FieldName = 'NFI_FCP_ST_BC'
      Origin = 'NFI_FCP_ST_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ICMS_VALOR: TBCDField
      DisplayLabel = 'FCP ICMS Valor'
      FieldName = 'NFI_FCP_ICMS_VALOR'
      Origin = 'NFI_FCP_ICMS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ICMS_ALIQ: TBCDField
      DisplayLabel = 'FCP ICMS Aliq.'
      FieldName = 'NFI_FCP_ICMS_ALIQ'
      Origin = 'NFI_FCP_ICMS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ICMS_BC: TBCDField
      DisplayLabel = 'FCP ICMS BC'
      FieldName = 'NFI_FCP_ICMS_BC'
      Origin = 'NFI_FCP_ICMS_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ALIQ: TBCDField
      DisplayLabel = 'Al'#237'quota FCP'
      FieldName = 'NFI_FCP_ALIQ'
      Origin = 'NFI_FCP_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_VALOR: TBCDField
      DisplayLabel = 'Valor FCP'
      FieldName = 'NFI_FCP_VALOR'
      Origin = 'NFI_FCP_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_VALOR: TBCDField
      DisplayLabel = 'Valor IPI'
      FieldName = 'NFI_IPI_VALOR'
      Origin = 'NFI_IPI_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_ALIQ: TBCDField
      DisplayLabel = 'Aliq.IPI'
      FieldName = 'NFI_IPI_ALIQ'
      Origin = 'NFI_IPI_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE: TFMTBCDField
      DisplayLabel = 'Qtde Estoque'
      FieldName = 'NFI_QTDE_ESTOQUE'
      Origin = 'NFI_QTDE_ESTOQUE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FATOR_CONVERSAO: TStringField
      FieldName = 'NFI_FATOR_CONVERSAO'
      Origin = 'NFI_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_QTDE_CONVERSAO: TBCDField
      FieldName = 'NFI_QTDE_CONVERSAO'
      Origin = 'NFI_QTDE_CONVERSAO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ORIGEM: TStringField
      FieldName = 'NFI_ICMS_ORIGEM'
      Origin = 'NFI_ICMS_ORIGEM'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_FRETE: TBCDField
      DisplayLabel = 'Frete'
      FieldName = 'NFI_VALOR_FRETE'
      Origin = 'NFI_VALOR_FRETE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_SEGURO: TBCDField
      DisplayLabel = 'Seguro'
      FieldName = 'NFI_VALOR_SEGURO'
      Origin = 'NFI_VALOR_SEGURO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMPRD_PRECO_CUSTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PRECO_CUSTO'
      Origin = 'PRD_PRECO_CUSTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMPRD_LUCRO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_LUCRO'
      Origin = 'PRD_LUCRO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMPRD_PRECO_VENDA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO: TFMTBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'NFI_VALOR_UNITARIO'
      Origin = 'NFI_VALOR_UNITARIO'
      DisplayFormat = ',0.0000######'
      EditFormat = ',0.0000######'
      Precision = 18
      Size = 10
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_SUBSTITUO: TBCDField
      DisplayLabel = 'Valor ICMS Substituto'
      FieldName = 'NFI_ICMS_SUBSTITUO'
      Origin = 'NFI_ICMS_SUBSTITUO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC_RET: TBCDField
      DisplayLabel = 'BC ST Retido'
      FieldName = 'NFI_ICMS_ST_BC_RET'
      Origin = 'NFI_ICMS_ST_BC_RET'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR_RET: TBCDField
      DisplayLabel = 'Valor ST Retido'
      FieldName = 'NFI_ICMS_ST_VALOR_RET'
      Origin = 'NFI_ICMS_ST_VALOR_RET'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNCM_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NCM_STATUS'
      Origin = 'NCM_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNCM_CODIGO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NCM_CODIGO'
      Origin = 'NCM_CODIGO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CEST: TStringField
      DisplayLabel = 'CEST'
      FieldName = 'NFI_CEST'
      Origin = 'NFI_CEST'
      Size = 7
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMPRD_NCM: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_NCM'
      Origin = 'PRD_NCM'
      ProviderFlags = []
      ReadOnly = True
      Size = 8
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMPRDT_CEST: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_CEST'
      Origin = 'PRDT_CEST'
      ProviderFlags = []
      ReadOnly = True
      Size = 7
    end
  end
  object dsLISTA_NOTA_FISCAL_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_NOTA_FISCAL_ITEM
    Left = 80
    Top = 268
  end
  object fdqryTB_NOTA_FISCAL_ITEM_VEIC: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalRecebida
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_item_veic.nfiv_empresa,'
      '    tb_nota_fiscal_item_veic.nfiv_nota_fiscal,'
      '    tb_nota_fiscal_item_veic.nfiv_sequencia,'
      '    tb_nota_fiscal_item_veic.nfiv_tipo_operacao,'
      '    tb_nota_fiscal_item_veic.nfiv_chassi,'
      '    tb_nota_fiscal_item_veic.nfiv_condicao_chassi,'
      '    tb_nota_fiscal_item_veic.nfiv_cor_montadora,'
      '    tb_nota_fiscal_item_veic.nfiv_cor_descricao,'
      '    tb_nota_fiscal_item_veic.nfiv_potencia,'
      '    tb_nota_fiscal_item_veic.nfiv_cilindradas,'
      '    tb_nota_fiscal_item_veic.nfiv_peso_liquido,'
      '    tb_nota_fiscal_item_veic.nfiv_peso_bruto,'
      '    tb_nota_fiscal_item_veic.nfiv_serie,'
      '    tb_nota_fiscal_item_veic.nfiv_tipo_combustivel,'
      '    tb_nota_fiscal_item_veic.nfiv_numero_motor,'
      '    tb_nota_fiscal_item_veic.nfiv_cmt,'
      '    tb_nota_fiscal_item_veic.nfiv_dist_entre_eixos,'
      '    tb_nota_fiscal_item_veic.nfiv_ano_modelo,'
      '    tb_nota_fiscal_item_veic.nfiv_ano_fabricacao,'
      '    tb_nota_fiscal_item_veic.nfiv_tipo_pintura,'
      '    tb_nota_fiscal_item_veic.nfiv_tipo_veiculo,'
      '    tb_nota_fiscal_item_veic.nfiv_especie_veiculo,'
      '    tb_nota_fiscal_item_veic.nfiv_condicao_veiculo,'
      '    tb_nota_fiscal_item_veic.nfiv_marca_modelo,'
      '    tb_nota_fiscal_item_veic.nfiv_cor_denatran,'
      '    tb_nota_fiscal_item_veic.nfiv_lotacao,'
      '    tb_nota_fiscal_item_veic.nfiv_prod_cor,'
      '    tb_nota_fiscal_item_veic.nfiv_restricao'
      'from tb_nota_fiscal_item_veic'
      'where '
      '   ('
      '      (tb_nota_fiscal_item_veic.nfiv_empresa = :nfiv_empresa)'
      '   and '
      
        '      (tb_nota_fiscal_item_veic.nfiv_nota_fiscal = :nfiv_nota_fi' +
        'scal)'
      '   and '
      
        '      (tb_nota_fiscal_item_veic.nfiv_sequencia = :nfiv_sequencia' +
        ')'
      '   )')
    Left = 408
    Top = 112
    ParamData = <
      item
        Name = 'NFIV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFIV_NOTA_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'NFIV_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_EMPRESA: TIntegerField
      FieldName = 'NFIV_EMPRESA'
      Origin = 'NFIV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_NOTA_FISCAL: TIntegerField
      FieldName = 'NFIV_NOTA_FISCAL'
      Origin = 'NFIV_NOTA_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_SEQUENCIA: TIntegerField
      FieldName = 'NFIV_SEQUENCIA'
      Origin = 'NFIV_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_TIPO_OPERACAO: TStringField
      FieldName = 'NFIV_TIPO_OPERACAO'
      Origin = 'NFIV_TIPO_OPERACAO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_CHASSI: TStringField
      FieldName = 'NFIV_CHASSI'
      Origin = 'NFIV_CHASSI'
      Size = 17
    end
    object fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_CONDICAO_CHASSI: TStringField
      FieldName = 'NFIV_CONDICAO_CHASSI'
      Origin = 'NFIV_CONDICAO_CHASSI'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_COR_MONTADORA: TStringField
      FieldName = 'NFIV_COR_MONTADORA'
      Origin = 'NFIV_COR_MONTADORA'
      Size = 4
    end
    object fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_COR_DESCRICAO: TStringField
      FieldName = 'NFIV_COR_DESCRICAO'
      Origin = 'NFIV_COR_DESCRICAO'
      Size = 40
    end
    object fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_PESO_LIQUIDO: TCurrencyField
      FieldName = 'NFIV_PESO_LIQUIDO'
      Origin = 'NFIV_PESO_LIQUIDO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
    end
    object fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_PESO_BRUTO: TCurrencyField
      FieldName = 'NFIV_PESO_BRUTO'
      Origin = 'NFIV_PESO_BRUTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
    end
    object fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_SERIE: TStringField
      FieldName = 'NFIV_SERIE'
      Origin = 'NFIV_SERIE'
      Size = 9
    end
    object fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_TIPO_COMBUSTIVEL: TStringField
      FieldName = 'NFIV_TIPO_COMBUSTIVEL'
      Origin = 'NFIV_TIPO_COMBUSTIVEL'
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_NUMERO_MOTOR: TStringField
      FieldName = 'NFIV_NUMERO_MOTOR'
      Origin = 'NFIV_NUMERO_MOTOR'
      Size = 21
    end
    object fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_CMT: TCurrencyField
      FieldName = 'NFIV_CMT'
      Origin = 'NFIV_CMT'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
    end
    object fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_ANO_MODELO: TIntegerField
      FieldName = 'NFIV_ANO_MODELO'
      Origin = 'NFIV_ANO_MODELO'
    end
    object fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_ANO_FABRICACAO: TIntegerField
      FieldName = 'NFIV_ANO_FABRICACAO'
      Origin = 'NFIV_ANO_FABRICACAO'
    end
    object fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_TIPO_PINTURA: TStringField
      FieldName = 'NFIV_TIPO_PINTURA'
      Origin = 'NFIV_TIPO_PINTURA'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_TIPO_VEICULO: TIntegerField
      FieldName = 'NFIV_TIPO_VEICULO'
      Origin = 'NFIV_TIPO_VEICULO'
    end
    object fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_ESPECIE_VEICULO: TIntegerField
      FieldName = 'NFIV_ESPECIE_VEICULO'
      Origin = 'NFIV_ESPECIE_VEICULO'
    end
    object fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_CONDICAO_VEICULO: TStringField
      FieldName = 'NFIV_CONDICAO_VEICULO'
      Origin = 'NFIV_CONDICAO_VEICULO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_MARCA_MODELO: TStringField
      FieldName = 'NFIV_MARCA_MODELO'
      Origin = 'NFIV_MARCA_MODELO'
      Size = 6
    end
    object fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_COR_DENATRAN: TStringField
      FieldName = 'NFIV_COR_DENATRAN'
      Origin = 'NFIV_COR_DENATRAN'
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_LOTACAO: TIntegerField
      FieldName = 'NFIV_LOTACAO'
      Origin = 'NFIV_LOTACAO'
    end
    object fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_RESTRICAO: TIntegerField
      FieldName = 'NFIV_RESTRICAO'
      Origin = 'NFIV_RESTRICAO'
    end
    object fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_PROD_COR: TIntegerField
      FieldName = 'NFIV_PROD_COR'
      Origin = 'NFIV_PROD_COR'
    end
    object fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_POTENCIA: TStringField
      FieldName = 'NFIV_POTENCIA'
      Origin = 'NFIV_POTENCIA'
      Size = 4
    end
    object fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_CILINDRADAS: TStringField
      FieldName = 'NFIV_CILINDRADAS'
      Origin = 'NFIV_CILINDRADAS'
      Size = 4
    end
    object fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_DIST_ENTRE_EIXOS: TStringField
      FieldName = 'NFIV_DIST_ENTRE_EIXOS'
      Origin = 'NFIV_DIST_ENTRE_EIXOS'
      Size = 4
    end
  end
  object dsTB_NOTA_FISCAL_ITEM_VEIC: TDataSource
    DataSet = fdqryTB_NOTA_FISCAL_ITEM_VEIC
    Left = 408
    Top = 168
  end
  object fdqryTB_NOTA_FISCAL_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalRecebida
    SQL.Strings = (
      'select *'
      'from tb_nota_fiscal_item'
      'where '
      '   ('
      '      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)'
      '   and '
      '      (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal)'
      '   and '
      '      (tb_nota_fiscal_item.nfi_sequencia = :nfi_sequencia)'
      '   )')
    Left = 240
    Top = 217
    ParamData = <
      item
        Name = 'NFI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFI_NOTA_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'NFI_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_NOTA_FISCAL_ITEMNFI_EMPRESA: TIntegerField
      FieldName = 'NFI_EMPRESA'
      Origin = 'NFI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_NOTA_FISCAL: TIntegerField
      DisplayLabel = 'Nota Fiscal'
      FieldName = 'NFI_NOTA_FISCAL'
      Origin = 'NFI_NOTA_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Sequ'#234'ncia'
      FieldName = 'NFI_SEQUENCIA'
      Origin = 'NFI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'NFI_PRODUTO'
      Origin = 'NFI_PRODUTO'
      Required = True
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o do Item'
      DisplayWidth = 120
      FieldName = 'NFI_DESCRICAO'
      Origin = 'NFI_DESCRICAO'
      Size = 120
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS: TBCDField
      DisplayLabel = 'Valor Outras Despesas'
      FieldName = 'NFI_VALOR_DESPESAS'
      Origin = 'NFI_VALOR_DESPESAS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_FRETE: TBCDField
      DisplayLabel = 'Frete'
      FieldName = 'NFI_VALOR_FRETE'
      Origin = 'NFI_VALOR_FRETE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SEGURO: TBCDField
      DisplayLabel = 'Seguro'
      FieldName = 'NFI_VALOR_SEGURO'
      Origin = 'NFI_VALOR_SEGURO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'NFI_VALOR_TOTAL'
      Origin = 'NFI_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP: TStringField
      DisplayLabel = 'CFOP'
      FieldName = 'NFI_CFOP'
      Origin = 'NFI_CFOP'
      Size = 4
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_NCM: TStringField
      DisplayLabel = 'NCM'
      FieldName = 'NFI_NCM'
      Origin = 'NFI_NCM'
      Size = 8
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_UNIDADE: TStringField
      DisplayLabel = 'Unidade'
      FieldName = 'NFI_UNIDADE'
      Origin = 'NFI_UNIDADE'
      Size = 3
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'NFI_QUANTIDADE'
      Origin = 'NFI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL: TBCDField
      DisplayLabel = 'Valor Sub Total'
      FieldName = 'NFI_VALOR_SUB_TOTAL'
      Origin = 'NFI_VALOR_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_IMPOSTOS: TBCDField
      DisplayLabel = 'Valor Impostos'
      FieldName = 'NFI_VALOR_IMPOSTOS'
      Origin = 'NFI_VALOR_IMPOSTOS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'NFI_TIPO_PRODUTO'
      Origin = 'NFI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'NFI_ICMS_ORIGEM'
      Origin = 'NFI_ICMS_ORIGEM'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN: TStringField
      DisplayLabel = 'CSOSN'
      FieldName = 'NFI_ICMS_CSOSN'
      Origin = 'NFI_ICMS_CSOSN'
      Size = 4
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST: TStringField
      DisplayLabel = 'ICMS CST'
      FieldName = 'NFI_ICMS_CST'
      Origin = 'NFI_ICMS_CST'
      Size = 3
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC: TBCDField
      DisplayLabel = 'Base C'#225'lculo ICMS'
      FieldName = 'NFI_ICMS_BC'
      Origin = 'NFI_ICMS_BC'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR: TBCDField
      DisplayLabel = 'Valor ICMS'
      FieldName = 'NFI_ICMS_VALOR'
      Origin = 'NFI_ICMS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ: TBCDField
      DisplayLabel = 'Al'#237'quota ICMS'
      FieldName = 'NFI_ICMS_ALIQ'
      Origin = 'NFI_ICMS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_BC: TBCDField
      DisplayLabel = 'BC FCP'
      FieldName = 'NFI_FCP_BC'
      Origin = 'NFI_FCP_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_PERC_ST: TBCDField
      FieldName = 'NFI_PERC_ST'
      Origin = 'NFI_PERC_ST'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_VALOR: TBCDField
      DisplayLabel = 'FCP ST RET Valor'
      FieldName = 'NFI_FCP_ST_RET_VALOR'
      Origin = 'NFI_FCP_ST_RET_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_ALIQ: TBCDField
      DisplayLabel = 'FCP ST RET Aliq.'
      FieldName = 'NFI_FCP_ST_RET_ALIQ'
      Origin = 'NFI_FCP_ST_RET_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_BC: TBCDField
      DisplayLabel = 'FCP ST RET BC'
      FieldName = 'NFI_FCP_ST_RET_BC'
      Origin = 'NFI_FCP_ST_RET_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_VALOR: TBCDField
      DisplayLabel = 'FCP ST Valor'
      FieldName = 'NFI_FCP_ST_VALOR'
      Origin = 'NFI_FCP_ST_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_ALIQ: TBCDField
      DisplayLabel = 'FCP ST Aliq.'
      FieldName = 'NFI_FCP_ST_ALIQ'
      Origin = 'NFI_FCP_ST_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_BC: TBCDField
      DisplayLabel = 'FCP ST BC'
      FieldName = 'NFI_FCP_ST_BC'
      Origin = 'NFI_FCP_ST_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_VALOR: TBCDField
      DisplayLabel = 'FCP ICMS Valor'
      FieldName = 'NFI_FCP_ICMS_VALOR'
      Origin = 'NFI_FCP_ICMS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_ALIQ: TBCDField
      DisplayLabel = 'FCP ICMS Aliq.'
      FieldName = 'NFI_FCP_ICMS_ALIQ'
      Origin = 'NFI_FCP_ICMS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_BC: TBCDField
      DisplayLabel = 'FCP ICMS BC'
      FieldName = 'NFI_FCP_ICMS_BC'
      Origin = 'NFI_FCP_ICMS_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ALIQ: TBCDField
      DisplayLabel = 'Al'#237'quota FCP'
      FieldName = 'NFI_FCP_ALIQ'
      Origin = 'NFI_FCP_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_VALOR: TBCDField
      DisplayLabel = 'Valor FCP'
      FieldName = 'NFI_FCP_VALOR'
      Origin = 'NFI_FCP_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CRED_ALIQ: TBCDField
      DisplayLabel = 'Al'#237'quota Cr'#233'dito ICMS'
      FieldName = 'NFI_ICMS_CRED_ALIQ'
      Origin = 'NFI_ICMS_CRED_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CRED_VALOR: TBCDField
      DisplayLabel = 'Valor Cr'#233'dito ICMS'
      FieldName = 'NFI_ICMS_CRED_VALOR'
      Origin = 'NFI_ICMS_CRED_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC: TBCDField
      DisplayLabel = 'Base de C'#225'culo ICMS ST'
      FieldName = 'NFI_ICMS_ST_BC'
      Origin = 'NFI_ICMS_ST_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR: TBCDField
      DisplayLabel = 'Valor ICMS ST'
      FieldName = 'NFI_ICMS_ST_VALOR'
      Origin = 'NFI_ICMS_ST_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_ALIQ: TBCDField
      DisplayLabel = 'Al'#237'quota ICMS ST'
      FieldName = 'NFI_ICMS_ST_ALIQ'
      Origin = 'NFI_ICMS_ST_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_CST: TStringField
      DisplayLabel = 'IPI CST'
      FieldName = 'NFI_IPI_CST'
      Origin = 'NFI_IPI_CST'
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_VALOR: TBCDField
      DisplayLabel = 'Valor IPI'
      FieldName = 'NFI_IPI_VALOR'
      Origin = 'NFI_IPI_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_ALIQ: TBCDField
      DisplayLabel = 'Al'#237'quota IPI'
      FieldName = 'NFI_IPI_ALIQ'
      Origin = 'NFI_IPI_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_CST: TStringField
      DisplayLabel = 'PIS CST'
      FieldName = 'NFI_PIS_CST'
      Origin = 'NFI_PIS_CST'
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_BC: TBCDField
      DisplayLabel = 'Base de C'#225'lculo PIS'
      FieldName = 'NFI_PIS_BC'
      Origin = 'NFI_PIS_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_ALIQ: TBCDField
      DisplayLabel = 'Al'#237'quota PIS'
      FieldName = 'NFI_PIS_ALIQ'
      Origin = 'NFI_PIS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_VALOR: TBCDField
      DisplayLabel = 'Valor PIS'
      FieldName = 'NFI_PIS_VALOR'
      Origin = 'NFI_PIS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_CST: TStringField
      DisplayLabel = 'COFINS CST'
      FieldName = 'NFI_CONFINS_CST'
      Origin = 'NFI_CONFINS_CST'
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_BC: TBCDField
      DisplayLabel = 'Base de C'#225'lculo COFINS'
      FieldName = 'NFI_CONFINS_BC'
      Origin = 'NFI_CONFINS_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_ALIQ: TBCDField
      DisplayLabel = 'Al'#237'quota COFINS'
      FieldName = 'NFI_CONFINS_ALIQ'
      Origin = 'NFI_CONFINS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_VALOR: TBCDField
      DisplayLabel = 'Valor COFINS'
      FieldName = 'NFI_CONFINS_VALOR'
      Origin = 'NFI_CONFINS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE: TFMTBCDField
      DisplayLabel = 'Qtde Mov. Estoque'
      DisplayWidth = 19
      FieldName = 'NFI_QTDE_ESTOQUE'
      Origin = 'NFI_QTDE_ESTOQUE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 6
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_FATOR_CONVERSAO: TStringField
      DisplayLabel = 'Fator Convers'#227'o'
      FieldName = 'NFI_FATOR_CONVERSAO'
      Origin = 'NFI_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_CONVERSAO: TBCDField
      DisplayLabel = 'Qtde Convers'#227'o'
      FieldName = 'NFI_QTDE_CONVERSAO'
      Origin = 'NFI_QTDE_CONVERSAO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_RED_BC: TBCDField
      DisplayLabel = 'Redu'#231#227'o Base de C'#225'lculo'
      FieldName = 'NFI_ICMS_RED_BC'
      Origin = 'NFI_ICMS_RED_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO: TBCDField
      FieldName = 'NFI_VALOR_DESCONTO'
      Origin = 'NFI_VALOR_DESCONTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_SUBSTITUO: TBCDField
      DisplayLabel = 'Valor ICMS Substituto'
      FieldName = 'NFI_ICMS_SUBSTITUO'
      Origin = 'NFI_ICMS_SUBSTITUO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC_RET: TBCDField
      DisplayLabel = 'BC ST Retido'
      FieldName = 'NFI_ICMS_ST_BC_RET'
      Origin = 'NFI_ICMS_ST_BC_RET'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR_RET: TBCDField
      DisplayLabel = 'Valor ST Retido'
      FieldName = 'NFI_ICMS_ST_VALOR_RET'
      Origin = 'NFI_ICMS_ST_VALOR_RET'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO: TFMTBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      DisplayWidth = 19
      FieldName = 'NFI_VALOR_UNITARIO'
      Origin = 'NFI_VALOR_UNITARIO'
      DisplayFormat = ',0.0000######'
      EditFormat = ',0.0000######'
      Precision = 16
      Size = 10
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_CEST: TStringField
      FieldName = 'NFI_CEST'
      Origin = 'NFI_CEST'
      Size = 7
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_MVA: TBCDField
      FieldName = 'NFI_ICMS_MVA'
      Origin = 'NFI_ICMS_MVA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_CALCULA_IMPOSTO: TStringField
      FieldName = 'NFI_CALCULA_IMPOSTO'
      Origin = 'NFI_CALCULA_IMPOSTO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_RED_BC: TBCDField
      FieldName = 'NFI_ICMS_ST_RED_BC'
      Origin = 'NFI_ICMS_ST_RED_BC'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_PESO_BRUTO: TBCDField
      FieldName = 'NFI_PESO_BRUTO'
      Origin = 'NFI_PESO_BRUTO'
      Precision = 18
      Size = 3
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_PESO_LIQUIDO: TBCDField
      FieldName = 'NFI_PESO_LIQUIDO'
      Origin = 'NFI_PESO_LIQUIDO'
      Precision = 18
      Size = 3
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_METRAGEM_CUBICA: TBCDField
      FieldName = 'NFI_METRAGEM_CUBICA'
      Origin = 'NFI_METRAGEM_CUBICA'
      Precision = 18
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_UF_DEST: TBCDField
      FieldName = 'NFI_ICMS_ALIQ_UF_DEST'
      Origin = 'NFI_ICMS_ALIQ_UF_DEST'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_PARTILHA: TBCDField
      FieldName = 'NFI_ICMS_PARTILHA'
      Origin = 'NFI_ICMS_PARTILHA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_DIFAL: TBCDField
      FieldName = 'NFI_ICMS_VALOR_DIFAL'
      Origin = 'NFI_ICMS_VALOR_DIFAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_DEST: TBCDField
      FieldName = 'NFI_ICMS_VALOR_UF_DEST'
      Origin = 'NFI_ICMS_VALOR_UF_DEST'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_ORIGEM: TBCDField
      FieldName = 'NFI_ICMS_VALOR_UF_ORIGEM'
      Origin = 'NFI_ICMS_VALOR_UF_ORIGEM'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC_UF_DEST: TBCDField
      FieldName = 'NFI_ICMS_BC_UF_DEST'
      Origin = 'NFI_ICMS_BC_UF_DEST'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_INTER: TBCDField
      FieldName = 'NFI_ICMS_ALIQ_INTER'
      Origin = 'NFI_ICMS_ALIQ_INTER'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_NAT_REC: TStringField
      FieldName = 'NFI_CONFINS_NAT_REC'
      Origin = 'NFI_CONFINS_NAT_REC'
      Size = 3
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_NAT_REC: TStringField
      FieldName = 'NFI_PIS_NAT_REC'
      Origin = 'NFI_PIS_NAT_REC'
      Size = 3
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_BC: TBCDField
      FieldName = 'NFI_IPI_BC'
      Origin = 'NFI_IPI_BC'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_BC_II: TBCDField
      FieldName = 'NFI_BC_II'
      Origin = 'NFI_BC_II'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ALIQ_II: TBCDField
      FieldName = 'NFI_ALIQ_II'
      Origin = 'NFI_ALIQ_II'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_II: TBCDField
      FieldName = 'NFI_VALOR_II'
      Origin = 'NFI_VALOR_II'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_DESP_ADUANEIRAS: TBCDField
      FieldName = 'NFI_DESP_ADUANEIRAS'
      Origin = 'NFI_DESP_ADUANEIRAS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_IOF: TBCDField
      FieldName = 'NFI_VALOR_IOF'
      Origin = 'NFI_VALOR_IOF'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_SELECIONADO: TStringField
      FieldName = 'NFI_SELECIONADO'
      Origin = 'NFI_SELECIONADO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_CODIGO_FCI: TStringField
      FieldName = 'NFI_CODIGO_FCI'
      Origin = 'NFI_CODIGO_FCI'
      Size = 50
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_CONTEUDO_IMPORTACAO: TBCDField
      FieldName = 'NFI_CONTEUDO_IMPORTACAO'
      Origin = 'NFI_CONTEUDO_IMPORTACAO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_PEDIDO: TStringField
      FieldName = 'NFI_PEDIDO'
      Origin = 'NFI_PEDIDO'
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_PEDIDO_ITEM: TIntegerField
      FieldName = 'NFI_PEDIDO_ITEM'
      Origin = 'NFI_PEDIDO_ITEM'
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_DEV_TOTAL: TBCDField
      FieldName = 'NFI_DEV_TOTAL'
      Origin = 'NFI_DEV_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_DEV_PERC: TBCDField
      FieldName = 'NFI_DEV_PERC'
      Origin = 'NFI_DEV_PERC'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_DEV_VALOR_IPI: TBCDField
      FieldName = 'NFI_DEV_VALOR_IPI'
      Origin = 'NFI_DEV_VALOR_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_INF_ADICIONAIS: TStringField
      FieldName = 'NFI_INF_ADICIONAIS'
      Origin = 'NFI_INF_ADICIONAIS'
      Size = 500
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_DESON_VALOR: TBCDField
      FieldName = 'NFI_ICMS_DESON_VALOR'
      Origin = 'NFI_ICMS_DESON_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_COD_BENEF: TStringField
      FieldName = 'NFI_COD_BENEF'
      Origin = 'NFI_COD_BENEF'
      Size = 10
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_MOT_DESON: TIntegerField
      FieldName = 'NFI_MOT_DESON'
      Origin = 'NFI_MOT_DESON'
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_DIF_ALIQ: TBCDField
      FieldName = 'NFI_ICMS_DIF_ALIQ'
      Origin = 'NFI_ICMS_DIF_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_OP: TBCDField
      FieldName = 'NFI_ICMS_VALOR_OP'
      Origin = 'NFI_ICMS_VALOR_OP'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_DIF_VALOR: TBCDField
      FieldName = 'NFI_ICMS_DIF_VALOR'
      Origin = 'NFI_ICMS_DIF_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_STATUS: TStringField
      FieldName = 'NFI_STATUS'
      Origin = 'NFI_STATUS'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO_DIGITADO: TStringField
      FieldName = 'NFI_PRODUTO_DIGITADO'
      Origin = 'NFI_PRODUTO_DIGITADO'
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS_RATEADO: TBCDField
      FieldName = 'NFI_VALOR_DESPESAS_RATEADO'
      Origin = 'NFI_VALOR_DESPESAS_RATEADO'
      Precision = 18
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO_RATEADO: TBCDField
      FieldName = 'NFI_VALOR_DESCONTO_RATEADO'
      Origin = 'NFI_VALOR_DESCONTO_RATEADO'
      Precision = 18
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_CUSTO: TBCDField
      FieldName = 'NFI_CUSTO'
      Origin = 'NFI_CUSTO'
      Precision = 18
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_MEDICAMENTO: TStringField
      FieldName = 'NFI_MEDICAMENTO'
      Origin = 'NFI_MEDICAMENTO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_PRECO_MAX_CONSUMIDOR: TBCDField
      FieldName = 'NFI_PRECO_MAX_CONSUMIDOR'
      Origin = 'NFI_PRECO_MAX_CONSUMIDOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_CODIGO_ANVISA: TStringField
      FieldName = 'NFI_CODIGO_ANVISA'
      Origin = 'NFI_CODIGO_ANVISA'
      Size = 15
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_NUMERO_LOTE: TStringField
      FieldName = 'NFI_NUMERO_LOTE'
      Origin = 'NFI_NUMERO_LOTE'
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_DT_FABRICACAO: TDateField
      FieldName = 'NFI_DT_FABRICACAO'
      Origin = 'NFI_DT_FABRICACAO'
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_DT_VALIDADE: TDateField
      FieldName = 'NFI_DT_VALIDADE'
      Origin = 'NFI_DT_VALIDADE'
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_COD_AGREGACAO: TIntegerField
      FieldName = 'NFI_COD_AGREGACAO'
      Origin = 'NFI_COD_AGREGACAO'
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE_LOTE: TBCDField
      FieldName = 'NFI_QUANTIDADE_LOTE'
      Origin = 'NFI_QUANTIDADE_LOTE'
      Precision = 18
      Size = 2
    end
  end
  object dsTB_NOTA_FISCAL_ITEM: TDataSource
    DataSet = fdqryTB_NOTA_FISCAL_ITEM
    Left = 240
    Top = 268
  end
  object dsTB_NOTA_FISCAL_NFE: TDataSource
    DataSet = fdqryTB_NOTA_FISCAL_NFE
    Left = 408
    Top = 268
  end
  object fdqryTB_NOTA_FISCAL_NFE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalRecebida
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_nfe.nfe_empresa,'
      '    tb_nota_fiscal_nfe.nfe_notafiscal,'
      '    tb_nota_fiscal_nfe.nfe_status,'
      '    tb_nota_fiscal_nfe.nfe_chave_acesso,'
      '    tb_nota_fiscal_nfe.nfe_protocolo_aut,'
      '    tb_nota_fiscal_nfe.nfe_recibo,'
      '    tb_nota_fiscal_nfe.nfe_cod_retorno,'
      '    tb_nota_fiscal_nfe.nfe_msg_retorno,'
      '    tb_nota_fiscal_nfe.nfe_caminho_pdf,'
      '    tb_nota_fiscal_nfe.nfe_caminho_xml,'
      '    tb_nota_fiscal_nfe.nfe_xml,'
      '    tb_nota_fiscal_nfe.nfe_caminho_xml_aut,'
      '    tb_nota_fiscal_nfe.nfe_data_hora_trans,'
      '    tb_nota_fiscal_nfe.nfe_caminho_xml_canc,'
      '    tb_nota_fiscal_nfe.nfe_data_hora_canc,'
      '    tb_nota_fiscal_nfe.nfe_protocolo_canc,'
      '    tb_nota_fiscal_nfe.nfe_motivo_cancelamento,'
      '    tb_nota_fiscal_nfe.nfe_usuario,'
      '    tb_nota_fiscal_nfe.nfe_usuario_cancel,'
      '    tb_nota_fiscal_nfe.nfe_ambiente,'
      '    tb_nota_fiscal_nfe.nfe_forma_emissao,'
      '    tb_nota_fiscal_nfe.nfe_caminho_xml_cce,'
      '    tb_nota_fiscal_nfe.nfe_data_hora_cce,'
      '    tb_nota_fiscal_nfe.nfe_protocolo_cce,'
      '    tb_nota_fiscal_nfe.nfe_sequencia_cce'
      'from tb_nota_fiscal_nfe'
      'where '
      '   ('
      '      (tb_nota_fiscal_nfe.nfe_empresa = :nfe_empresa)'
      '   and '
      '      (tb_nota_fiscal_nfe.nfe_notafiscal = :nfe_nota_fiscal)'
      '   )')
    Left = 408
    Top = 217
    ParamData = <
      item
        Name = 'NFE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFE_NOTA_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_NOTA_FISCAL_NFENFE_EMPRESA: TIntegerField
      FieldName = 'NFE_EMPRESA'
      Origin = 'NFE_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_NOTAFISCAL: TIntegerField
      FieldName = 'NFE_NOTAFISCAL'
      Origin = 'NFE_NOTAFISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_STATUS: TStringField
      FieldName = 'NFE_STATUS'
      Origin = 'NFE_STATUS'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO: TStringField
      DisplayWidth = 44
      FieldName = 'NFE_CHAVE_ACESSO'
      Origin = 'NFE_CHAVE_ACESSO'
      EditMask = '#### #### #### #### #### #### #### #### #### #### ####;0'
      Size = 44
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_PROTOCOLO_AUT: TStringField
      FieldName = 'NFE_PROTOCOLO_AUT'
      Origin = 'NFE_PROTOCOLO_AUT'
      Size = 50
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_RECIBO: TStringField
      FieldName = 'NFE_RECIBO'
      Origin = 'NFE_RECIBO'
      Size = 50
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_COD_RETORNO: TIntegerField
      FieldName = 'NFE_COD_RETORNO'
      Origin = 'NFE_COD_RETORNO'
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_MSG_RETORNO: TStringField
      FieldName = 'NFE_MSG_RETORNO'
      Origin = 'NFE_MSG_RETORNO'
      Size = 200
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_PDF: TStringField
      FieldName = 'NFE_CAMINHO_PDF'
      Origin = 'NFE_CAMINHO_PDF'
      Size = 200
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML: TStringField
      FieldName = 'NFE_CAMINHO_XML'
      Origin = 'NFE_CAMINHO_XML'
      Size = 200
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_AUT: TStringField
      FieldName = 'NFE_CAMINHO_XML_AUT'
      Origin = 'NFE_CAMINHO_XML_AUT'
      Size = 200
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_CANC: TStringField
      FieldName = 'NFE_CAMINHO_XML_CANC'
      Origin = 'NFE_CAMINHO_XML_CANC'
      Size = 200
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_DATA_HORA_CANC: TSQLTimeStampField
      FieldName = 'NFE_DATA_HORA_CANC'
      Origin = 'NFE_DATA_HORA_CANC'
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_MOTIVO_CANCELAMENTO: TStringField
      FieldName = 'NFE_MOTIVO_CANCELAMENTO'
      Origin = 'NFE_MOTIVO_CANCELAMENTO'
      Size = 200
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_USUARIO: TIntegerField
      FieldName = 'NFE_USUARIO'
      Origin = 'NFE_USUARIO'
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_PROTOCOLO_CANC: TStringField
      FieldName = 'NFE_PROTOCOLO_CANC'
      Origin = 'NFE_PROTOCOLO_CANC'
      Size = 50
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_USUARIO_CANCEL: TIntegerField
      FieldName = 'NFE_USUARIO_CANCEL'
      Origin = 'NFE_USUARIO_CANCEL'
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_AMBIENTE: TIntegerField
      FieldName = 'NFE_AMBIENTE'
      Origin = 'NFE_AMBIENTE'
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_FORMA_EMISSAO: TIntegerField
      FieldName = 'NFE_FORMA_EMISSAO'
      Origin = 'NFE_FORMA_EMISSAO'
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_CCE: TStringField
      FieldName = 'NFE_CAMINHO_XML_CCE'
      Origin = 'NFE_CAMINHO_XML_CCE'
      Size = 200
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_DATA_HORA_CCE: TSQLTimeStampField
      FieldName = 'NFE_DATA_HORA_CCE'
      Origin = 'NFE_DATA_HORA_CCE'
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_PROTOCOLO_CCE: TStringField
      FieldName = 'NFE_PROTOCOLO_CCE'
      Origin = 'NFE_PROTOCOLO_CCE'
      Size = 50
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_SEQUENCIA_CCE: TIntegerField
      FieldName = 'NFE_SEQUENCIA_CCE'
      Origin = 'NFE_SEQUENCIA_CCE'
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_DATA_HORA_TRANS: TSQLTimeStampField
      FieldName = 'NFE_DATA_HORA_TRANS'
      Origin = 'NFE_DATA_HORA_TRANS'
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_XML: TBlobField
      DisplayLabel = 'XML'
      FieldName = 'NFE_XML'
      Origin = 'NFE_XML'
    end
  end
  object fdmtbXML_EMITENTE: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    Left = 80
    Top = 322
    object fdmtbXML_EMITENTEEMI_NOME: TStringField
      FieldName = 'EMI_NOME'
      Size = 100
    end
    object fdmtbXML_EMITENTEEMI_CNPJ_CPF: TStringField
      FieldName = 'EMI_CNPJ_CPF'
    end
    object fdmtbXML_EMITENTEEMI_IE: TStringField
      FieldName = 'EMI_IE'
    end
    object fdmtbXML_EMITENTEEMI_ENDERECO: TStringField
      FieldName = 'EMI_ENDERECO'
      Size = 100
    end
    object fdmtbXML_EMITENTEEMI_NUMERO: TStringField
      FieldName = 'EMI_NUMERO'
    end
    object fdmtbXML_EMITENTEEMI_COMPL: TStringField
      FieldName = 'EMI_COMPL'
    end
    object fdmtbXML_EMITENTEEMI_BAIRRO: TStringField
      FieldName = 'EMI_BAIRRO'
      Size = 50
    end
    object fdmtbXML_EMITENTEEMI_CIDADE: TStringField
      FieldName = 'EMI_CIDADE'
      Size = 80
    end
    object fdmtbXML_EMITENTEEMI_COD_MUNICIPIO: TStringField
      FieldName = 'EMI_COD_MUNICIPIO'
      Size = 10
    end
    object fdmtbXML_EMITENTEEMI_UF: TStringField
      FieldName = 'EMI_UF'
    end
    object fdmtbXML_EMITENTEEMI_CEP: TStringField
      FieldName = 'EMI_CEP'
    end
    object fdmtbXML_EMITENTEEMI_TELEFONE: TStringField
      FieldName = 'EMI_TELEFONE'
      EditMask = '!\(99\)0000-0000;1;_'
    end
    object fdmtbXML_EMITENTEEMI_FORNECEDOR: TIntegerField
      FieldName = 'EMI_FORNECEDOR'
    end
    object fdmtbXML_EMITENTEEMI_CLIENTE: TIntegerField
      FieldName = 'EMI_CLIENTE'
    end
    object fdmtbXML_EMITENTEEMI_FANTASIA: TStringField
      FieldKind = fkInternalCalc
      FieldName = 'EMI_FANTASIA'
      Size = 255
    end
  end
  object fdmtbXML_DESTINATARIO: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    Left = 240
    Top = 322
    object fdmtbXML_DESTINATARIODEST_NOME: TStringField
      FieldName = 'DEST_NOME'
      Size = 100
    end
    object fdmtbXML_DESTINATARIODEST_CNPJ_CPF: TStringField
      FieldName = 'DEST_CNPJ_CPF'
    end
    object fdmtbXML_DESTINATARIODEST_IE: TStringField
      FieldName = 'DEST_IE'
    end
    object fdmtbXML_DESTINATARIODEST_ENDERECO: TStringField
      FieldName = 'DEST_ENDERECO'
      Size = 100
    end
    object fdmtbXML_DESTINATARIODEST_NUMERO: TStringField
      FieldName = 'DEST_NUMERO'
    end
    object fdmtbXML_DESTINATARIODEST_COMPL: TStringField
      FieldName = 'DEST_COMPL'
    end
    object fdmtbXML_DESTINATARIODEST_BAIRRO: TStringField
      FieldName = 'DEST_BAIRRO'
    end
    object fdmtbXML_DESTINATARIODEST_CIDADE: TStringField
      FieldName = 'DEST_CIDADE'
      Size = 80
    end
    object fdmtbXML_DESTINATARIODEST_COD_MUNICIPIO: TStringField
      FieldName = 'DEST_COD_MUNICIPIO'
      Size = 10
    end
    object fdmtbXML_DESTINATARIODEST_UF: TStringField
      FieldName = 'DEST_UF'
    end
    object fdmtbXML_DESTINATARIODEST_CEP: TStringField
      FieldName = 'DEST_CEP'
    end
    object fdmtbXML_DESTINATARIODEST_TELEFONE: TStringField
      FieldName = 'DEST_TELEFONE'
      EditMask = '!\(99\)0000-0000;1;_'
    end
  end
  object dsXML_EMITENTE: TDataSource
    DataSet = fdmtbXML_EMITENTE
    Left = 80
    Top = 373
  end
  object dsXML_DESTINATARIO: TDataSource
    DataSet = fdmtbXML_DESTINATARIO
    Left = 240
    Top = 371
  end
  object ACBrNFeNota: TACBrNFe
    Configuracoes.Geral.SSLLib = libCustom
    Configuracoes.Geral.SSLCryptLib = cryWinCrypt
    Configuracoes.Geral.SSLHttpLib = httpWinHttp
    Configuracoes.Geral.SSLXmlSignLib = xsNone
    Configuracoes.Geral.FormatoAlerta = 'TAG:%TAGNIVEL% ID:%ID%/%TAG%(%DESCRICAO%) - %MSG%.'
    Configuracoes.Geral.VersaoDF = ve200
    Configuracoes.Geral.VersaoQRCode = veqr000
    Configuracoes.Arquivos.OrdenacaoPath = <>
    Configuracoes.WebServices.UF = 'MG'
    Configuracoes.WebServices.AguardarConsultaRet = 15000
    Configuracoes.WebServices.AjustaAguardaConsultaRet = True
    Configuracoes.WebServices.QuebradeLinha = '|'
    Configuracoes.RespTec.IdCSRT = 0
    Left = 240
    Top = 40
  end
  object fdmtbXML_ITENS: TFDMemTable
    FieldDefs = <>
    IndexDefs = <
      item
        Name = 'fdmtbXML_ITENSIndex2'
        Fields = 'ITEM_SEQ'
        Options = [ixPrimary]
      end>
    IndexFieldNames = 'ITEM_SEQ'
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    FormatOptions.AssignedValues = [fvSortOptions]
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvUpdateMode, uvCheckRequired]
    UpdateOptions.CheckRequired = False
    StoreDefs = True
    Left = 408
    Top = 317
    object fdmtbXML_ITENSITEM_SEQ: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'ITEM_SEQ'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object fdmtbXML_ITENSITEM_COD_PROD: TStringField
      DisplayLabel = 'C'#243'd. Produto XML'
      DisplayWidth = 100
      FieldName = 'ITEM_COD_PROD'
      Size = 100
    end
    object fdmtbXML_ITENSITEM_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o XML'
      DisplayWidth = 120
      FieldName = 'ITEM_DESCRICAO'
      Size = 120
    end
    object fdmtbXML_ITENSITEM_PROD_ID: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'ITEM_PROD_ID'
    end
    object fdmtbXML_ITENSITEM_COD_BARRAS: TStringField
      FieldName = 'ITEM_COD_BARRAS'
    end
    object fdmtbXML_ITENSITEM_PROD_BARRAS: TStringField
      FieldName = 'ITEM_PROD_BARRAS'
    end
    object fdmtbXML_ITENSITEM_PROD_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Produto'
      FieldName = 'ITEM_PROD_DESCRICAO'
      Size = 100
    end
    object fdmtbXML_ITENSITEM_CFOP: TStringField
      DisplayLabel = 'CFOP'
      FieldName = 'ITEM_CFOP'
      Size = 4
    end
    object fdmtbXML_ITENSITEM_CFOP_NF: TStringField
      DisplayLabel = 'CFOP XML'
      FieldName = 'ITEM_CFOP_NF'
    end
    object fdmtbXML_ITENSITEM_NCM: TStringField
      DisplayLabel = 'NCM'
      FieldName = 'ITEM_NCM'
      Size = 10
    end
    object fdmtbXML_ITENSITEM_UN: TStringField
      DisplayLabel = 'UN'
      FieldName = 'ITEM_UN'
      Size = 10
    end
    object fdmtbXML_ITENSITEM_QTDE: TCurrencyField
      DisplayLabel = 'Quantidade'
      FieldName = 'ITEM_QTDE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      currency = False
    end
    object fdmtbXML_ITENSITEM_VALOR_TOTAL: TCurrencyField
      DisplayLabel = 'Valor Total'
      FieldName = 'ITEM_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = False
    end
    object fdmtbXML_ITENSITEM_VALOR_DESC: TCurrencyField
      DisplayLabel = 'Vlr. Desc'
      FieldName = 'ITEM_VALOR_DESC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = False
    end
    object fdmtbXML_ITENSITEM_VALOR_FRETE: TCurrencyField
      FieldName = 'ITEM_VALOR_FRETE'
    end
    object fdmtbXML_ITENSITEM_VALOR_SEGURO: TCurrencyField
      FieldName = 'ITEM_VALOR_SEGURO'
    end
    object fdmtbXML_ITENSITEM_VALOR_ACRES: TCurrencyField
      DisplayLabel = 'Vlr. Acr'#233'sc.'
      FieldName = 'ITEM_VALOR_ACRES'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbXML_ITENSITEM_TIPO_PRODUTO: TStringField
      FieldName = 'ITEM_TIPO_PRODUTO'
      Size = 1
    end
    object fdmtbXML_ITENSITEM_VEIC_TIPO_OPERACAO: TStringField
      FieldName = 'ITEM_VEIC_TIPO_OPERACAO'
      Size = 1
    end
    object fdmtbXML_ITENSITEM_VEIC_CHASSI: TStringField
      DisplayLabel = 'Chassi'
      FieldName = 'ITEM_VEIC_CHASSI'
      Size = 17
    end
    object fdmtbXML_ITENSITEM_VEIC_COND_CHASSI: TStringField
      FieldName = 'ITEM_VEIC_COND_CHASSI'
      Size = 1
    end
    object fdmtbXML_ITENSITEM_VEIC_COR_MONTADORA: TStringField
      FieldName = 'ITEM_VEIC_COR_MONTADORA'
      Size = 4
    end
    object fdmtbXML_ITENSITEM_VEIC_COR_DESCRICAO: TStringField
      FieldName = 'ITEM_VEIC_COR_DESCRICAO'
      Size = 40
    end
    object fdmtbXML_ITENSITEM_VEIC_POTENCIA: TStringField
      DisplayLabel = 'Pot'#234'ncia'
      FieldName = 'ITEM_VEIC_POTENCIA'
      Size = 4
    end
    object fdmtbXML_ITENSITEM_VEIC_CILINDRADA: TStringField
      DisplayLabel = 'Cilindrada'
      FieldName = 'ITEM_VEIC_CILINDRADA'
      Size = 4
    end
    object fdmtbXML_ITENSITEM_PERC_ST: TCurrencyField
      FieldName = 'ITEM_PERC_ST'
    end
    object fdmtbXML_ITENSITEM_FCP_ST_RET_VALOR: TCurrencyField
      FieldName = 'ITEM_FCP_ST_RET_VALOR'
    end
    object fdmtbXML_ITENSITEM_FCP_ST_RET_ALIQ: TCurrencyField
      FieldName = 'ITEM_FCP_ST_RET_ALIQ'
    end
    object fdmtbXML_ITENSITEM_FCP_ST_RET_BC: TCurrencyField
      FieldName = 'ITEM_FCP_ST_RET_BC'
    end
    object fdmtbXML_ITENSITEM_FCP_ST_VALOR: TCurrencyField
      FieldName = 'ITEM_FCP_ST_VALOR'
    end
    object fdmtbXML_ITENSITEM_FCP_ST_ALIQ: TCurrencyField
      FieldName = 'ITEM_FCP_ST_ALIQ'
    end
    object fdmtbXML_ITENSITEM_FCP_ST_BC: TCurrencyField
      FieldName = 'ITEM_FCP_ST_BC'
    end
    object fdmtbXML_ITENSITEM_FCP_ICMS_VALOR: TCurrencyField
      FieldName = 'ITEM_FCP_ICMS_VALOR'
    end
    object fdmtbXML_ITENSITEM_FCP_ICMS_ALIQ: TCurrencyField
      FieldName = 'ITEM_FCP_ICMS_ALIQ'
    end
    object fdmtbXML_ITENSITEM_FCP_ICMS_BC: TCurrencyField
      FieldName = 'ITEM_FCP_ICMS_BC'
    end
    object fdmtbXML_ITENSITEM_VEIC_PESO_LIQ: TCurrencyField
      DisplayLabel = 'Peso Liq.'
      FieldName = 'ITEM_VEIC_PESO_LIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = False
    end
    object fdmtbXML_ITENSITEM_VEIC_PESO_BRUTO: TCurrencyField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'ITEM_VEIC_PESO_BRUTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = False
    end
    object fdmtbXML_ITENSITEM_VEIC_TIPO_COMB: TStringField
      DisplayLabel = 'Tipo Combust'#237'vel'
      FieldName = 'ITEM_VEIC_TIPO_COMB'
      Size = 2
    end
    object fdmtbXML_ITENSITEM_VEIC_NUMERO_MOTOR: TStringField
      DisplayLabel = 'N'#250'mero Motor'
      FieldName = 'ITEM_VEIC_NUMERO_MOTOR'
      Size = 21
    end
    object fdmtbXML_ITENSITEM_VEIC_CMT: TCurrencyField
      DisplayLabel = 'CMT'
      FieldName = 'ITEM_VEIC_CMT'
      DisplayFormat = ',0'
      EditFormat = ',0'
      currency = False
    end
    object fdmtbXML_ITENSITEM_VEIC_DIST_ENTRE_EIXOS: TStringField
      DisplayLabel = 'Dist. Eixos'
      FieldName = 'ITEM_VEIC_DIST_ENTRE_EIXOS'
      Size = 4
    end
    object fdmtbXML_ITENSITEM_VEIC_ANO_MOD: TIntegerField
      DisplayLabel = 'Ano Mod.'
      FieldName = 'ITEM_VEIC_ANO_MOD'
    end
    object fdmtbXML_ITENSITEM_VEIC_ANO_FAB: TIntegerField
      DisplayLabel = 'Ano Fab.'
      FieldName = 'ITEM_VEIC_ANO_FAB'
    end
    object fdmtbXML_ITENSITEM_VEIC_TIPO_PINTURA: TIntegerField
      FieldName = 'ITEM_VEIC_TIPO_PINTURA'
    end
    object fdmtbXML_ITENSITEM_VEIC_TIPO_VEIC: TIntegerField
      DisplayLabel = 'Tipo Ve'#237'culo'
      FieldName = 'ITEM_VEIC_TIPO_VEIC'
    end
    object fdmtbXML_ITENSITEM_VEIC_ESPECIE: TIntegerField
      DisplayLabel = 'Esp'#233'cie Ve'#237'culo'
      FieldName = 'ITEM_VEIC_ESPECIE'
    end
    object fdmtbXML_ITENSITEM_VEIC_CONDICAO: TStringField
      FieldName = 'ITEM_VEIC_CONDICAO'
      Size = 1
    end
    object fdmtbXML_ITENSITEM_VEIC_MARCA_MODELO: TStringField
      DisplayLabel = 'Marca Modelo'
      FieldName = 'ITEM_VEIC_MARCA_MODELO'
      Size = 6
    end
    object fdmtbXML_ITENSITEM_VEIC_COR_DENATRAN: TStringField
      FieldName = 'ITEM_VEIC_COR_DENATRAN'
      Size = 2
    end
    object fdmtbXML_ITENSITEM_VEIC_LOTACAO: TIntegerField
      DisplayLabel = 'Lota'#231#227'o'
      FieldName = 'ITEM_VEIC_LOTACAO'
    end
    object fdmtbXML_ITENSITEM_VEIC_RESTRICAO: TIntegerField
      FieldName = 'ITEM_VEIC_RESTRICAO'
    end
    object fdmtbXML_ITENSITEM_PROD_COR: TIntegerField
      DisplayLabel = 'Cor Produto'
      FieldName = 'ITEM_PROD_COR'
    end
    object fdmtbXML_ITENSITEM_ICMS_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'ITEM_ICMS_ORIGEM'
      Size = 1
    end
    object fdmtbXML_ITENSITEM_ICMS_CSOSN: TStringField
      DisplayLabel = 'CSOSN'
      FieldName = 'ITEM_ICMS_CSOSN'
      Size = 3
    end
    object fdmtbXML_ITENSITEM_ICMS_CST: TStringField
      DisplayLabel = 'CST'
      FieldName = 'ITEM_ICMS_CST'
      Size = 3
    end
    object fdmtbXML_ITENSITEM_ICMS_BC: TCurrencyField
      DisplayLabel = 'BC. ICMS'
      FieldName = 'ITEM_ICMS_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryXML_ITENSITEM_ICMS_RED_BC: TCurrencyField
      FieldName = 'ITEM_ICMS_RED_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbXML_ITENSITEM_ICMS_VALOR: TCurrencyField
      DisplayLabel = 'Valor ICMS'
      FieldName = 'ITEM_ICMS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbXML_ITENSITEM_ICMS_ALIQ: TCurrencyField
      DisplayLabel = 'Aliq. ICMS'
      FieldName = 'ITEM_ICMS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbXML_ITENSITEM_ICMS_CRED_ALIQ: TCurrencyField
      FieldName = 'ITEM_ICMS_CRED_ALIQ'
    end
    object fdmtbXML_ITENSITEM_ICMS_CRED_VALOR: TCurrencyField
      FieldName = 'ITEM_ICMS_CRED_VALOR'
    end
    object fdmtbXML_ITENSITEM_ICMS_ST_BC: TCurrencyField
      FieldName = 'ITEM_ICMS_ST_BC'
    end
    object fdmtbXML_ITENSITEM_ICMS_ST_VALOR: TCurrencyField
      FieldName = 'ITEM_ICMS_ST_VALOR'
    end
    object fdmtbXML_ITENSITEM_ICMS_ST_ALIQ: TCurrencyField
      FieldName = 'ITEM_ICMS_ST_ALIQ'
    end
    object fdmtbXML_ITENSITEM_IPI_CST: TStringField
      FieldName = 'ITEM_IPI_CST'
      Size = 2
    end
    object fdmtbXML_ITENSITEM_IPI_VALOR: TCurrencyField
      FieldName = 'ITEM_IPI_VALOR'
    end
    object fdmtbXML_ITENSITEM_IPI_ALIQ: TCurrencyField
      FieldName = 'ITEM_IPI_ALIQ'
    end
    object fdmtbXML_ITENSITEM_PIS_CST: TStringField
      FieldName = 'ITEM_PIS_CST'
      Size = 2
    end
    object fdmtbXML_ITENSITEM_PIS_BC: TCurrencyField
      FieldName = 'ITEM_PIS_BC'
    end
    object fdmtbXML_ITENSITEM_PIS_ALIQ: TCurrencyField
      FieldName = 'ITEM_PIS_ALIQ'
    end
    object fdmtbXML_ITENSITEM_PIS_VALOR: TCurrencyField
      FieldName = 'ITEM_PIS_VALOR'
    end
    object fdmtbXML_ITENSITEM_COFINS_CST: TStringField
      FieldName = 'ITEM_COFINS_CST'
      Size = 2
    end
    object fdmtbXML_ITENSITEM_COFINS_BC: TCurrencyField
      FieldName = 'ITEM_COFINS_BC'
    end
    object fdmtbXML_ITENSITEM_COFINS_ALIQ: TCurrencyField
      FieldName = 'ITEM_COFINS_ALIQ'
    end
    object fdmtbXML_ITENSITEM_COFINS_VALOR: TCurrencyField
      FieldName = 'ITEM_COFINS_VALOR'
    end
    object fdmtbXML_ITENSITEM_VEIC_SERIE: TStringField
      DisplayLabel = 'S'#233'rie'
      FieldName = 'ITEM_VEIC_SERIE'
      Size = 9
    end
    object fdmtbXML_ITENSITEM_VALOR_UNITARIO: TFloatField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'ITEM_VALOR_UNITARIO'
      DisplayFormat = ',0.0000######'
      EditFormat = ',0.0000######'
    end
    object fdmtbXML_ITENSITEM_ICMS_SUBSTITUTO: TCurrencyField
      FieldName = 'ITEM_ICMS_SUBSTITUTO'
    end
    object fdmtbXML_ITENSITEM_ICMS_ST_RET_BC: TCurrencyField
      FieldName = 'ITEM_ICMS_ST_RET_BC'
    end
    object fdmtbXML_ITENSITEM_ICMS_ST_RET_VALOR: TCurrencyField
      FieldName = 'ITEM_ICMS_ST_RET_VALOR'
    end
    object fdmtbXML_ITENSITEM_CEST: TStringField
      FieldName = 'ITEM_CEST'
      Size = 10
    end
    object fdmtbXML_ITENSITEM_PINTAR_NCM: TStringField
      FieldName = 'ITEM_PINTAR_NCM'
      Size = 1
    end
    object fdmtbXML_ITENSITEM_PINTAR_CEST: TStringField
      FieldName = 'ITEM_PINTAR_CEST'
      Size = 1
    end
    object fdmtbXML_ITENSITEM_ICMS_MVA: TCurrencyField
      FieldName = 'ITEM_ICMS_MVA'
    end
    object fdmtbXML_ITENSITEM_TRIB_TIPO_PROD: TStringField
      Alignment = taCenter
      FieldName = 'ITEM_TRIB_TIPO_PROD'
      Size = 2
    end
    object fdmtbXML_ITENSITEM_COD_FORN: TStringField
      FieldKind = fkInternalCalc
      FieldName = 'ITEM_COD_FORN'
      Size = 100
    end
  end
  object dsXML_ITENS: TDataSource
    DataSet = fdmtbXML_ITENS
    Left = 408
    Top = 369
  end
  object fdmtbXML_CABECALHO: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    Left = 578
    Top = 317
    object fdmtbXML_CABECALHOXML_MODELO: TStringField
      FieldName = 'XML_MODELO'
      Size = 2
    end
    object fdmtbXML_CABECALHOXML_SERIE: TIntegerField
      FieldName = 'XML_SERIE'
    end
    object fdmtbXML_CABECALHOXML_NUMERO: TIntegerField
      FieldName = 'XML_NUMERO'
    end
    object fdmtbXML_CABECALHOXML_DT_SAIDA: TDateField
      FieldName = 'XML_DT_SAIDA'
    end
    object fdmtbXML_CABECALHOXML_HR_SAIDA: TTimeField
      FieldName = 'XML_HR_SAIDA'
    end
    object fdmtbXML_CABECALHOXML_PESO_LIQ: TCurrencyField
      FieldName = 'XML_PESO_LIQ'
    end
    object fdmtbXML_CABECALHOXML_PESO_BRUTO: TCurrencyField
      FieldName = 'XML_PESO_BRUTO'
    end
    object fdmtbXML_CABECALHOXML_TIPO_FRETE: TIntegerField
      FieldName = 'XML_TIPO_FRETE'
    end
    object fdmtbXML_CABECALHOXML_VALOR_FRETE: TCurrencyField
      FieldName = 'XML_VALOR_FRETE'
    end
    object fdmtbXML_CABECALHOXML_VALOR_SEGURO: TCurrencyField
      FieldName = 'XML_VALOR_SEGURO'
    end
    object fdmtbXML_CABECALHOXML_VALOR_PRODUTOS: TCurrencyField
      FieldName = 'XML_VALOR_PRODUTOS'
    end
    object fdmtbXML_CABECALHOXML_DESCONTO: TCurrencyField
      FieldName = 'XML_DESCONTO'
    end
    object fdmtbXML_CABECALHOXML_OUTRAS_DESPEZAS: TCurrencyField
      FieldName = 'XML_OUTRAS_DESPEZAS'
    end
    object fdmtbXML_CABECALHOXML_VALOR_BC_ICMS: TCurrencyField
      FieldName = 'XML_VALOR_BC_ICMS'
    end
    object fdmtbXML_CABECALHOXML_VALOR_ICMS: TCurrencyField
      FieldName = 'XML_VALOR_ICMS'
    end
    object fdmtbXML_CABECALHOXML_VALOR_IPI: TCurrencyField
      FieldName = 'XML_VALOR_IPI'
    end
    object fdmtbXML_CABECALHOXML_VALOR_TOTAL: TCurrencyField
      FieldName = 'XML_VALOR_TOTAL'
    end
    object fdmtbXML_CABECALHOXML_CHAVE_ACESSO: TStringField
      FieldName = 'XML_CHAVE_ACESSO'
      Size = 44
    end
    object fdmtbXML_CABECALHOXML_CAMINHO_XML: TStringField
      FieldName = 'XML_CAMINHO_XML'
      Size = 200
    end
    object fdmtbXML_CABECALHOXML_VALOR_BC_ICMS_ST: TCurrencyField
      FieldName = 'XML_VALOR_BC_ICMS_ST'
    end
    object fdmtbXML_CABECALHOXML_VALOR_ICMS_ST: TCurrencyField
      FieldName = 'XML_VALOR_ICMS_ST'
    end
    object fdmtbXML_CABECALHOXML_DADOS_ADIC: TBlobField
      FieldName = 'XML_DADOS_ADIC'
      Size = 1000
    end
    object fdmtbXML_CABECALHOXML_NAT_OP: TStringField
      FieldName = 'XML_NAT_OP'
      Size = 50
    end
    object fdmtbXML_CABECALHOXML_XML: TBlobField
      DisplayLabel = 'XML'
      FieldName = 'XML_XML'
      Size = 80
    end
    object fdmtbXML_CABECALHOXML_CHAVE_REF: TStringField
      FieldName = 'XML_CHAVE_REF'
      Size = 44
    end
    object fdmtbXML_CABECALHOXML_INTERMEDIADOR: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'XML_INTERMEDIADOR'
    end
    object fdmtbXML_CABECALHOXML_DT_EMISSAO: TDateField
      FieldKind = fkInternalCalc
      FieldName = 'XML_DT_EMISSAO'
    end
    object fdmtbXML_CABECALHOXML_ICMS_DESON: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'XML_ICMS_DESON'
    end
    object fdmtbXML_CABECALHOXML_VALOR_FCP_ST: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'XML_VALOR_FCP_ST'
    end
  end
  object dsXML_CABECALHO: TDataSource
    DataSet = fdmtbXML_CABECALHO
    Left = 578
    Top = 369
  end
  object fdqryLISTA_PAGAMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalRecebida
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
      '    tb_pagamento.pag_id_origem,'
      '    tb_nota_fiscal.nf_data_saida,'
      
        '    (tb_pagamento.pag_dt_vencimento - tb_nota_fiscal.nf_data_sai' +
        'da) as pag_prazo'
      'from tb_pagamento'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal.nf_empresa ' +
        '= tb_pagamento.pag_empresa) and (tb_nota_fiscal.nf_id = tb_pagam' +
        'ento.pag_id_origem) and (tb_pagamento.pag_origem = '#39'NF.REC'#39')'
      'where '
      '   ('
      '      (tb_pagamento.pag_empresa = :pag_empresa)'
      '   and '
      '      (tb_pagamento.pag_origem = '#39'NF.REC'#39')'
      '   and '
      '      (tb_pagamento.pag_id_origem = :nota_fiscal)'
      '   )'
      'order by tb_pagamento.pag_id')
    Left = 578
    Top = 112
    ParamData = <
      item
        Name = 'PAG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NOTA_FISCAL'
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
    object fdqryLISTA_PAGAMENTOPAG_PRAZO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Prazo'
      FieldName = 'PAG_PRAZO'
      Origin = 'PAG_PRAZO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PAGAMENTONF_DATA_SAIDA: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object dsLISTA_PAGAMENTO: TDataSource
    DataSet = fdqryLISTA_PAGAMENTO
    Left = 578
    Top = 168
  end
  object fdmtbXML_DUPLICATAS: TFDMemTable
    FieldDefs = <>
    IndexDefs = <
      item
        Name = 'fdmtbXML_DUPLICATASIndex1'
      end>
    IndexFieldNames = 'XML_VENCIMENTO'
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    StoreDefs = True
    Left = 736
    Top = 317
    object fdmtbXML_DUPLICATASXML_DUP: TStringField
      DisplayLabel = 'Duplicata'
      FieldName = 'XML_DUP'
    end
    object fdmtbXML_DUPLICATASXML_VENCIMENTO: TDateField
      DisplayLabel = 'Vencimento'
      FieldName = 'XML_VENCIMENTO'
    end
    object fdmtbXML_DUPLICATASXML_VALOR: TCurrencyField
      DisplayLabel = 'Valor'
      FieldName = 'XML_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
  end
  object dsXML_DUPLICATAS: TDataSource
    AutoEdit = False
    DataSet = fdmtbXML_DUPLICATAS
    Left = 736
    Top = 369
  end
  object fdqryLISTA_PRODUTO_CUSTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalRecebida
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
      '    tb_produto.prd_status,'
      '    tb_nota_fiscal_item.nfi_qtde_estoque'
      'from tb_produto_custo'
      
        '   left outer join tb_produto on (tb_produto_custo.prdc_empresa ' +
        '= tb_produto.prd_empresa) and (tb_produto_custo.prdc_produto = t' +
        'b_produto.prd_id)'
      
        '   left outer join tb_nota_fiscal_item on (tb_produto_custo.prdc' +
        '_empresa = tb_nota_fiscal_item.nfi_empresa) and'
      
        '                                          (tb_produto_custo.prdc' +
        '_origem = :prdc_origem) and'
      
        '                                          (tb_produto_custo.prdc' +
        '_origem_id = tb_nota_fiscal_item.nfi_nota_fiscal) and'
      
        '                                          (tb_produto_custo.prdc' +
        '_produto = tb_nota_fiscal_item.nfi_produto)'
      'where '
      '   ('
      '      (tb_produto_custo.prdc_empresa = :prdc_empresa)'
      '   and '
      '      (tb_produto_custo.prdc_origem = :prdc_origem)'
      '   and '
      '      (tb_produto_custo.prdc_origem_id = :prdc_origem_id)'
      '   )'
      ' order by tb_produto_custo.prdc_origem_item')
    Left = 578
    Top = 217
    ParamData = <
      item
        Name = 'PRDC_ORIGEM'
        DataType = ftString
        ParamType = ptInput
        Size = 10
      end
      item
        Name = 'PRDC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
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
      DisplayLabel = 'Pre'#231'o Nota'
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
    object fdqryLISTA_PRODUTO_CUSTONFI_QTDE_ESTOQUE: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_QTDE_ESTOQUE'
      Origin = 'NFI_QTDE_ESTOQUE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 6
    end
  end
  object dsLISTA_PRODUTO_CUSTO: TDataSource
    DataSet = fdqryLISTA_PRODUTO_CUSTO
    Left = 578
    Top = 268
  end
  object fdqryTB_PRODUTO_CUSTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalRecebida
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
    Left = 736
    Top = 217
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
    Left = 736
    Top = 268
  end
  object fdmtbLISTAR_XMLS: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    Left = 917
    Top = 317
    object fdmtbLISTAR_XMLSXML_MODELO: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'Modelo'
      FieldName = 'XML_MODELO'
    end
    object fdmtbLISTAR_XMLSXML_SERIE: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'S'#233'rie'
      FieldName = 'XML_SERIE'
    end
    object fdmtbLISTAR_XMLSXML_VALOR_TOTAL: TCurrencyField
      DisplayLabel = 'Valor Total'
      FieldName = 'XML_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbLISTAR_XMLSXML_CHAVE_ACESSO: TStringField
      DisplayLabel = 'Chave Acesso'
      FieldName = 'XML_CHAVE_ACESSO'
      Size = 44
    end
    object fdmtbLISTAR_XMLSXML_CAMINHO_XML: TStringField
      DisplayLabel = 'Caminho XML'
      FieldName = 'XML_CAMINHO_XML'
      Size = 200
    end
    object fdmtbLISTAR_XMLSXML_DT_SAIDA: TDateField
      Alignment = taCenter
      DisplayLabel = 'Data Sa'#237'da'
      FieldName = 'XML_DT_SAIDA'
    end
    object fdmtbLISTAR_XMLSXML_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'XML_NUMERO'
    end
    object fdmtbLISTAR_XMLSEMI_NOME: TStringField
      DisplayLabel = 'Raz'#227'o Social '
      FieldName = 'EMI_NOME'
      Size = 100
    end
    object fdmtbLISTAR_XMLSEMI_CIDADE: TStringField
      DisplayLabel = 'Cidade'
      FieldName = 'EMI_CIDADE'
      Size = 80
    end
    object fdmtbLISTAR_XMLSEMI_UF: TStringField
      DisplayLabel = 'MG'
      FieldName = 'EMI_UF'
    end
    object fdmtbLISTAR_XMLSEMI_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ'
      FieldName = 'EMI_CNPJ_CPF'
    end
    object fdmtbLISTAR_XMLSXML_DT_EMISSAO: TDateField
      Alignment = taCenter
      FieldName = 'XML_DT_EMISSAO'
    end
  end
  object dsLISTAR_XMLS: TDataSource
    AutoEdit = False
    DataSet = fdmtbLISTAR_XMLS
    Left = 917
    Top = 369
  end
  object fdqryTB_NOTA_FISCAL_CONFIG: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalRecebida
    SQL.Strings = (
      'select *'
      'from tb_nota_fiscal_config'
      'where (tb_nota_fiscal_config.nfc_empresa = :nfc_empresa)')
    Left = 736
    Top = 112
    ParamData = <
      item
        Name = 'NFC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_NOTA_FISCAL_CONFIGNFC_EMPRESA: TIntegerField
      FieldName = 'NFC_EMPRESA'
      Origin = 'NFC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_FISCAL_CONFIGNFC_OBRIGAR_CUSTOS: TStringField
      DisplayLabel = 'Obrigar Custos'
      FieldName = 'NFC_OBRIGAR_CUSTOS'
      Origin = 'NFC_OBRIGAR_CUSTOS'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_CONFIGNFC_CONVERSAO_UNIDADE: TStringField
      FieldName = 'NFC_CONVERSAO_UNIDADE'
      Origin = 'NFC_CONVERSAO_UNIDADE'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_CONFIGNFC_CNPJ_DIFERENTE: TStringField
      FieldName = 'NFC_CNPJ_DIFERENTE'
      Origin = 'NFC_CNPJ_DIFERENTE'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_CONFIGNFC_ALTERAR_LIGACAO: TStringField
      FieldName = 'NFC_ALTERAR_LIGACAO'
      Origin = 'NFC_ALTERAR_LIGACAO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_CONFIGNFC_PRODUTO_COM_IMPOSTO: TStringField
      FieldName = 'NFC_PRODUTO_COM_IMPOSTO'
      Origin = 'NFC_PRODUTO_COM_IMPOSTO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_CONFIGNFC_PRODUTO_JOGAR_REFERENCIA: TStringField
      FieldName = 'NFC_PRODUTO_JOGAR_REFERENCIA'
      Origin = 'NFC_PRODUTO_JOGAR_REFERENCIA'
      Size = 1
    end
  end
  object dsTB_NOTA_FISCAL_CONFIG: TDataSource
    DataSet = fdqryTB_NOTA_FISCAL_CONFIG
    Left = 736
    Top = 168
  end
  object fdqrySEL_CONHECIMENTO_TRANSP: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalRecebida
    SQL.Strings = (
      'select '
      '    tb_conhecimento_transp.cte_empresa,'
      '    tb_conhecimento_transp.cte_id,'
      '    tb_conhecimento_transp.cte_status,'
      '    tb_conhecimento_transp.cte_modelo,'
      '    tb_conhecimento_transp.cte_serie,'
      '    tb_conhecimento_transp.cte_numero,'
      '    tb_conhecimento_transp.cte_natureza_operacao,'
      '    tb_conhecimento_transp.cte_desc_nat_op,'
      '    tb_conhecimento_transp.cte_cfop,'
      '    tb_conhecimento_transp.cte_dt_emissao,'
      '    tb_conhecimento_transp.cte_dt_lancamento,'
      '    tb_conhecimento_transp.cte_tipo,'
      '    tb_conhecimento_transp.cte_modalidade,'
      '    tb_conhecimento_transp.cte_remetente,'
      '    tb_conhecimento_transp.cte_destinatario,'
      '    tb_conhecimento_transp.cte_expedidor,'
      '    tb_conhecimento_transp.cte_recebedor,'
      '    tb_conhecimento_transp.cte_ind_tomador,'
      '    tb_conhecimento_transp.cte_tomardor,'
      '    tb_conhecimento_transp.cte_ind_lotacao,'
      '    tb_conhecimento_transp.cte_tipo_serv,'
      '    tb_conhecimento_transp.cte_cidade_emit,'
      '    tb_conhecimento_transp.cte_cod_mun_emit,'
      '    tb_conhecimento_transp.cte_desc_cidade_emit,'
      '    tb_conhecimento_transp.cte_uf_emit,'
      '    tb_conhecimento_transp.cte_cidade_orig,'
      '    tb_conhecimento_transp.cte_cod_mun_orig,'
      '    tb_conhecimento_transp.cte_desc_cidade_orig,'
      '    tb_conhecimento_transp.cte_uf_orig,'
      '    tb_conhecimento_transp.cte_cidade_dest,'
      '    tb_conhecimento_transp.cte_cod_mun_dest,'
      '    tb_conhecimento_transp.cte_desc_cidade_dest,'
      '    tb_conhecimento_transp.cte_uf_dest,'
      '    tb_conhecimento_transp.cte_retira,'
      '    tb_conhecimento_transp.cte_emitir_receber,'
      '    tb_conhecimento_transp.cte_veiculo,'
      '    tb_conhecimento_transp.cte_rntrc,'
      '    tb_conhecimento_transp.cte_observacao,'
      '    tb_conhecimento_transp.cte_valor_carga,'
      '    tb_conhecimento_transp.cte_valor_total,'
      '    tb_conhecimento_transp.cte_valor_receber,'
      '    tb_conhecimento_transp.cte_icms_cst,'
      '    tb_conhecimento_transp.cte_icms_bc,'
      '    tb_conhecimento_transp.cte_icms_aliq,'
      '    tb_conhecimento_transp.cte_icms_valor,'
      '    tb_conhecimento_transp.cte_icms_red_aliq,'
      '    tb_conhecimento_transp.cte_icms_cred_aliq,'
      '    tb_conhecimento_transp.cte_icms_cred_valor,'
      '    tb_conhecimento_transp.cte_icms_bc_dest,'
      '    tb_conhecimento_transp.cte_icms_aliq_dest,'
      '    tb_conhecimento_transp.cte_icms_aliq_inter,'
      '    tb_conhecimento_transp.cte_icms_partilha,'
      '    tb_conhecimento_transp.cte_icms_valor_dest,'
      '    tb_conhecimento_transp.cte_icms_valor_origem,'
      '    tb_conhecimento_transp.cte_icms_valor_difal,'
      '    tb_conhecimento_transp.cte_fcp_aliq,'
      '    tb_conhecimento_transp.cte_fcp_valor,'
      '    tb_conhecimento_transp.cte_prod_pred,'
      '    tb_conhecimento_transp.cte_out_cat,'
      '    tb_conhecimento_transp_cte.cte_xml,'
      '    tb_conhecimento_transp_cte.cte_chave_acesso,'
      '    tb_conhecimento_transp_cte.cte_cod_retorno,'
      '    tb_conhecimento_transp_cte.cte_msg_retorno,'
      '    tb_conhecimento_transp_cte.cte_forma_emissao,'
      '    tb_conhecimento_transp.cte_selecionado,'
      '    tb_conhecimento_transp.cte_carga,'
      '    tb_conhecimento_transp.cte_carga_ordem,'
      '    tb_cliente.cli_rsocial_nome,'
      '    remetente.ctp_nome as rem_nome,'
      '    destinatario.ctp_nome as dest_nome,'
      '    tb_empresa.emp_cnpj'
      'from tb_conhecimento_transp'
      
        '   left outer join tb_conhecimento_transp_cte on (tb_conheciment' +
        'o_transp.cte_empresa = tb_conhecimento_transp_cte.cte_empresa) a' +
        'nd (tb_conhecimento_transp.cte_id = tb_conhecimento_transp_cte.c' +
        'te_conhec_transp)'
      
        '   left outer join tb_cliente on (tb_conhecimento_transp.cte_emp' +
        'resa = tb_cliente.cli_empresa) and (tb_conhecimento_transp.cte_t' +
        'omardor = tb_cliente.cli_id)'
      
        '   left outer join tb_conhecimento_transp_pessoas remetente on (' +
        'tb_conhecimento_transp.cte_remetente = remetente.ctp_id)'
      
        '   left outer join tb_conhecimento_transp_pessoas destinatario o' +
        'n (tb_conhecimento_transp.cte_destinatario = destinatario.ctp_id' +
        ')'
      
        '   left outer join tb_empresa on (tb_conhecimento_transp.cte_emp' +
        'resa = tb_empresa.emp_id)'
      'where '
      '   ('
      '       (tb_conhecimento_transp.cte_empresa = :cte_empresa)'
      '   and '
      '      (tb_conhecimento_transp.cte_status in ('#39'T'#39', '#39'E'#39'))'
      '   and not exists ('
      '                       select '
      '                        tb_nota_fiscal_nfe.nfe_chave_acesso'
      '                    from tb_nota_fiscal_nfe'
      '                    where '
      '                       ('
      
        '                          (tb_nota_fiscal_nfe.nfe_empresa = :nfe' +
        '_empresa)'
      '                          and'
      
        '                          (tb_nota_fiscal_nfe.nfe_chave_acesso =' +
        ' cte_chave_acesso)'
      '                       )'
      '                   )'
      ''
      '   )'
      'order by tb_conhecimento_transp.cte_id desc')
    Left = 917
    Top = 112
    ParamData = <
      item
        Name = 'CTE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_EMPRESA: TIntegerField
      FieldName = 'CTE_EMPRESA'
      Origin = 'CTE_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CTE_ID'
      Origin = 'CTE_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CTE_STATUS'
      Origin = 'CTE_STATUS'
      Size = 1
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_MODELO: TStringField
      DisplayLabel = 'Modelo'
      FieldName = 'CTE_MODELO'
      Origin = 'CTE_MODELO'
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_SERIE: TIntegerField
      DisplayLabel = 'S'#233'rie'
      FieldName = 'CTE_SERIE'
      Origin = 'CTE_SERIE'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'CTE_NUMERO'
      Origin = 'CTE_NUMERO'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'CTE_DT_EMISSAO'
      Origin = 'CTE_DT_EMISSAO'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Dt. Lan'#231'amento'
      FieldName = 'CTE_DT_LANCAMENTO'
      Origin = 'CTE_DT_LANCAMENTO'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_TIPO: TIntegerField
      DisplayLabel = 'Tipo'
      FieldName = 'CTE_TIPO'
      Origin = 'CTE_TIPO'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_MODALIDADE: TIntegerField
      DisplayLabel = 'Modalidade'
      FieldName = 'CTE_MODALIDADE'
      Origin = 'CTE_MODALIDADE'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_REMETENTE: TIntegerField
      DisplayLabel = 'Remetente'
      FieldName = 'CTE_REMETENTE'
      Origin = 'CTE_REMETENTE'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_DESTINATARIO: TIntegerField
      DisplayLabel = 'Destinat'#225'rio'
      FieldName = 'CTE_DESTINATARIO'
      Origin = 'CTE_DESTINATARIO'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_IND_TOMADOR: TIntegerField
      DisplayLabel = 'Ind. Tomador'
      FieldName = 'CTE_IND_TOMADOR'
      Origin = 'CTE_IND_TOMADOR'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_TOMARDOR: TIntegerField
      DisplayLabel = 'Tomador'
      FieldName = 'CTE_TOMARDOR'
      Origin = 'CTE_TOMARDOR'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_IND_LOTACAO: TIntegerField
      DisplayLabel = 'Ind. Lota'#231#227'o'
      FieldName = 'CTE_IND_LOTACAO'
      Origin = 'CTE_IND_LOTACAO'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_TIPO_SERV: TIntegerField
      DisplayLabel = 'Tipo Servi'#231'o'
      FieldName = 'CTE_TIPO_SERV'
      Origin = 'CTE_TIPO_SERV'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_CIDADE_EMIT: TIntegerField
      DisplayLabel = 'Cidade Emitente'
      FieldName = 'CTE_CIDADE_EMIT'
      Origin = 'CTE_CIDADE_EMIT'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_COD_MUN_EMIT: TStringField
      DisplayLabel = 'C'#243'digo Munic'#237'pio Emitente'
      FieldName = 'CTE_COD_MUN_EMIT'
      Origin = 'CTE_COD_MUN_EMIT'
      Size = 10
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_DESC_CIDADE_EMIT: TStringField
      DisplayLabel = 'Nome Cidade Emitente'
      FieldName = 'CTE_DESC_CIDADE_EMIT'
      Origin = 'CTE_DESC_CIDADE_EMIT'
      Size = 60
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_UF_EMIT: TStringField
      DisplayLabel = 'UF Emitente'
      FieldName = 'CTE_UF_EMIT'
      Origin = 'CTE_UF_EMIT'
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_CIDADE_ORIG: TIntegerField
      DisplayLabel = 'Cidade Inicio '
      FieldName = 'CTE_CIDADE_ORIG'
      Origin = 'CTE_CIDADE_ORIG'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_COD_MUN_ORIG: TStringField
      DisplayLabel = 'C'#243'digo Munic'#237'pio Inicio'
      FieldName = 'CTE_COD_MUN_ORIG'
      Origin = 'CTE_COD_MUN_ORIG'
      Size = 10
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_DESC_CIDADE_ORIG: TStringField
      DisplayLabel = 'Nome Cidade Inicio '
      FieldName = 'CTE_DESC_CIDADE_ORIG'
      Origin = 'CTE_DESC_CIDADE_ORIG'
      Size = 60
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_UF_ORIG: TStringField
      DisplayLabel = 'UF Inicio '
      FieldName = 'CTE_UF_ORIG'
      Origin = 'CTE_UF_ORIG'
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_CIDADE_DEST: TIntegerField
      DisplayLabel = 'Cidade Destino'
      FieldName = 'CTE_CIDADE_DEST'
      Origin = 'CTE_CIDADE_DEST'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_COD_MUN_DEST: TStringField
      DisplayLabel = 'C'#243'digo Munic'#237'pio Destino'
      FieldName = 'CTE_COD_MUN_DEST'
      Origin = 'CTE_COD_MUN_DEST'
      Size = 10
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_DESC_CIDADE_DEST: TStringField
      DisplayLabel = 'Nome Cidade Destino'
      FieldName = 'CTE_DESC_CIDADE_DEST'
      Origin = 'CTE_DESC_CIDADE_DEST'
      Size = 60
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_UF_DEST: TStringField
      DisplayLabel = 'UF Destino'
      FieldName = 'CTE_UF_DEST'
      Origin = 'CTE_UF_DEST'
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_RETIRA: TIntegerField
      DisplayLabel = 'Retira'
      FieldName = 'CTE_RETIRA'
      Origin = 'CTE_RETIRA'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_NATUREZA_OPERACAO: TIntegerField
      DisplayLabel = 'Natureza de Opera'#231#227'o'
      FieldName = 'CTE_NATUREZA_OPERACAO'
      Origin = 'CTE_NATUREZA_OPERACAO'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_CFOP: TStringField
      DisplayLabel = 'CFOP'
      FieldName = 'CTE_CFOP'
      Origin = 'CTE_CFOP'
      Size = 4
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_DESC_NAT_OP: TStringField
      DisplayLabel = 'Descric'#227'o Natureza Opera'#231#227'o'
      FieldName = 'CTE_DESC_NAT_OP'
      Origin = 'CTE_DESC_NAT_OP'
      Size = 100
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_EXPEDIDOR: TIntegerField
      DisplayLabel = 'Expedidor'
      FieldName = 'CTE_EXPEDIDOR'
      Origin = 'CTE_EXPEDIDOR'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_RECEBEDOR: TIntegerField
      DisplayLabel = 'Recebedor'
      FieldName = 'CTE_RECEBEDOR'
      Origin = 'CTE_RECEBEDOR'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_EMITIR_RECEBER: TStringField
      DisplayLabel = 'Emitir / Receber'
      FieldName = 'CTE_EMITIR_RECEBER'
      Origin = 'CTE_EMITIR_RECEBER'
      Size = 1
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_VEICULO: TIntegerField
      DisplayLabel = 'Ve'#237'culo'
      FieldName = 'CTE_VEICULO'
      Origin = 'CTE_VEICULO'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_RNTRC: TStringField
      DisplayLabel = 'RNTRC'
      FieldName = 'CTE_RNTRC'
      Origin = 'CTE_RNTRC'
      Size = 8
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_OBSERVACAO: TBlobField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'CTE_OBSERVACAO'
      Origin = 'CTE_OBSERVACAO'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_VALOR_CARGA: TBCDField
      DisplayLabel = 'Valor Carga'
      FieldName = 'CTE_VALOR_CARGA'
      Origin = 'CTE_VALOR_CARGA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'CTE_VALOR_TOTAL'
      Origin = 'CTE_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_VALOR_RECEBER: TBCDField
      DisplayLabel = 'Valor Receber'
      FieldName = 'CTE_VALOR_RECEBER'
      Origin = 'CTE_VALOR_RECEBER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_ICMS_CST: TStringField
      DisplayLabel = 'ICMS CST'
      FieldName = 'CTE_ICMS_CST'
      Origin = 'CTE_ICMS_CST'
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_ICMS_BC: TBCDField
      DisplayLabel = 'BC ICMS'
      FieldName = 'CTE_ICMS_BC'
      Origin = 'CTE_ICMS_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_ICMS_ALIQ: TBCDField
      DisplayLabel = 'Aliq. ICMS'
      FieldName = 'CTE_ICMS_ALIQ'
      Origin = 'CTE_ICMS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_ICMS_VALOR: TBCDField
      DisplayLabel = 'Valor ICMS'
      FieldName = 'CTE_ICMS_VALOR'
      Origin = 'CTE_ICMS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_ICMS_RED_ALIQ: TBCDField
      DisplayLabel = 'Red. ICMS'
      FieldName = 'CTE_ICMS_RED_ALIQ'
      Origin = 'CTE_ICMS_RED_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_ICMS_CRED_ALIQ: TBCDField
      DisplayLabel = 'Aliq. Cr'#233'd. ICMS'
      FieldName = 'CTE_ICMS_CRED_ALIQ'
      Origin = 'CTE_ICMS_CRED_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_ICMS_CRED_VALOR: TBCDField
      DisplayLabel = 'Valor Cr'#233'd. ICMS'
      FieldName = 'CTE_ICMS_CRED_VALOR'
      Origin = 'CTE_ICMS_CRED_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_ICMS_BC_DEST: TBCDField
      DisplayLabel = 'BC UF Dest.'
      FieldName = 'CTE_ICMS_BC_DEST'
      Origin = 'CTE_ICMS_BC_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_ICMS_ALIQ_DEST: TBCDField
      DisplayLabel = 'Aliq. UF Dest.'
      FieldName = 'CTE_ICMS_ALIQ_DEST'
      Origin = 'CTE_ICMS_ALIQ_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_ICMS_ALIQ_INTER: TBCDField
      DisplayLabel = 'Aliq. InterEstadual'
      FieldName = 'CTE_ICMS_ALIQ_INTER'
      Origin = 'CTE_ICMS_ALIQ_INTER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_ICMS_PARTILHA: TBCDField
      DisplayLabel = 'Part. ICMS'
      FieldName = 'CTE_ICMS_PARTILHA'
      Origin = 'CTE_ICMS_PARTILHA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_ICMS_VALOR_DEST: TBCDField
      DisplayLabel = 'Valor ICMS UF Dest'
      FieldName = 'CTE_ICMS_VALOR_DEST'
      Origin = 'CTE_ICMS_VALOR_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_ICMS_VALOR_ORIGEM: TBCDField
      DisplayLabel = 'Valor ICMS UF Origem'
      FieldName = 'CTE_ICMS_VALOR_ORIGEM'
      Origin = 'CTE_ICMS_VALOR_ORIGEM'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_ICMS_VALOR_DIFAL: TBCDField
      DisplayLabel = 'Valor Difal'
      FieldName = 'CTE_ICMS_VALOR_DIFAL'
      Origin = 'CTE_ICMS_VALOR_DIFAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_FCP_ALIQ: TBCDField
      DisplayLabel = 'Aliq. FCP'
      FieldName = 'CTE_FCP_ALIQ'
      Origin = 'CTE_FCP_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_FCP_VALOR: TBCDField
      DisplayLabel = 'Valor FCP'
      FieldName = 'CTE_FCP_VALOR'
      Origin = 'CTE_FCP_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_PROD_PRED: TStringField
      DisplayLabel = 'Produto Predominante'
      FieldName = 'CTE_PROD_PRED'
      Origin = 'CTE_PROD_PRED'
      Size = 60
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_OUT_CAT: TStringField
      DisplayLabel = 'Outras Caracter'#237'sticas'
      FieldName = 'CTE_OUT_CAT'
      Origin = 'CTE_OUT_CAT'
      Size = 30
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_CHAVE_ACESSO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Chave de Acesso'
      FieldName = 'CTE_CHAVE_ACESSO'
      Origin = 'CTE_CHAVE_ACESSO'
      ProviderFlags = []
      ReadOnly = True
      Size = 44
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_COD_RETORNO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cod. Retorno'
      FieldName = 'CTE_COD_RETORNO'
      Origin = 'CTE_COD_RETORNO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_MSG_RETORNO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Msg. Retorno'
      FieldName = 'CTE_MSG_RETORNO'
      Origin = 'CTE_MSG_RETORNO'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_FORMA_EMISSAO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Forma Emiss'#227'o'
      FieldName = 'CTE_FORMA_EMISSAO'
      Origin = 'CTE_FORMA_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Tomador Servi'#231'o'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySEL_CONHECIMENTO_TRANSPREM_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Remetente'
      FieldName = 'REM_NOME'
      Origin = 'CTP_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 60
    end
    object fdqrySEL_CONHECIMENTO_TRANSPDEST_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Destinat'#225'rio'
      FieldName = 'DEST_NOME'
      Origin = 'CTP_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 60
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'CTE_SELECIONADO'
      Origin = 'CTE_SELECIONADO'
      Size = 1
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_XML: TBlobField
      AutoGenerateValue = arDefault
      DisplayLabel = 'XML'
      FieldName = 'CTE_XML'
      Origin = 'CTE_XML'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_CARGA: TIntegerField
      DisplayLabel = 'Carga'
      FieldName = 'CTE_CARGA'
      Origin = 'CTE_CARGA'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPCTE_CARGA_ORDEM: TIntegerField
      DisplayLabel = 'Ordem Carga'
      FieldName = 'CTE_CARGA_ORDEM'
      Origin = 'CTE_CARGA_ORDEM'
    end
    object fdqrySEL_CONHECIMENTO_TRANSPEMP_CNPJ: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'CNPJ'
      FieldName = 'EMP_CNPJ'
      Origin = 'EMP_CNPJ'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
  end
  object dsSEL_CONHECIMENTO_TRANSPORTE: TDataSource
    DataSet = fdqrySEL_CONHECIMENTO_TRANSP
    Left = 917
    Top = 168
  end
  object fdmtbNF_CAMPOS_PADRAO: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 917
    Top = 217
    object fdmtbNF_CAMPOS_PADRAONF_NAT_OP: TIntegerField
      FieldName = 'NF_NAT_OP'
    end
    object fdmtbNF_CAMPOS_PADRAONF_CFOP: TStringField
      FieldName = 'NF_CFOP'
    end
    object fdmtbNF_CAMPOS_PADRAONF_PRODUTO: TIntegerField
      FieldName = 'NF_PRODUTO'
    end
  end
  object dsNF_CAMPO_PADRAO: TDataSource
    DataSet = fdmtbNF_CAMPOS_PADRAO
    Left = 917
    Top = 268
  end
  object ACBrCTe: TACBrCTe
    Configuracoes.Geral.SSLLib = libCustom
    Configuracoes.Geral.SSLCryptLib = cryNone
    Configuracoes.Geral.SSLHttpLib = httpIndy
    Configuracoes.Geral.SSLXmlSignLib = xsNone
    Configuracoes.Geral.FormatoAlerta = 'TAG:%TAGNIVEL% ID:%ID%/%TAG%(%DESCRICAO%) - %MSG%.'
    Configuracoes.Geral.ValidarDigest = False
    Configuracoes.Arquivos.OrdenacaoPath = <>
    Configuracoes.WebServices.UF = 'SP'
    Configuracoes.WebServices.AguardarConsultaRet = 0
    Configuracoes.WebServices.QuebradeLinha = '|'
    Configuracoes.RespTec.IdCSRT = 0
    Left = 312
    Top = 40
  end
  object fdmtbCTE_REMETENTE: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    Left = 80
    Top = 423
    object fdmtbCTE_REMETENTEREM_NOME: TStringField
      FieldName = 'REM_NOME'
      Size = 100
    end
    object fdmtbCTE_REMETENTEREM_CNPJ_CPF: TStringField
      FieldName = 'REM_CNPJ_CPF'
    end
    object fdmtbCTE_REMETENTEREM_IE: TStringField
      FieldName = 'REM_IE'
    end
    object fdmtbCTE_REMETENTEREM_ENDERECO: TStringField
      FieldName = 'REM_ENDERECO'
      Size = 100
    end
    object fdmtbCTE_REMETENTEREM_NUMERO: TStringField
      FieldName = 'REM_NUMERO'
    end
    object fdmtbCTE_REMETENTEREM_COMPL: TStringField
      FieldName = 'REM_COMPL'
    end
    object fdmtbCTE_REMETENTEREM_BAIRRO: TStringField
      FieldName = 'REM_BAIRRO'
    end
    object fdmtbCTE_REMETENTEREM_CIDADE: TStringField
      FieldName = 'REM_CIDADE'
      Size = 80
    end
    object fdmtbCTE_REMETENTEREM_COD_MUNICIPIO: TStringField
      FieldName = 'REM_COD_MUNICIPIO'
      Size = 10
    end
    object fdmtbCTE_REMETENTEREM_UF: TStringField
      FieldName = 'REM_UF'
    end
    object fdmtbCTE_REMETENTEREM_CEP: TStringField
      FieldName = 'REM_CEP'
    end
    object fdmtbCTE_REMETENTEREM_TELEFONE: TStringField
      FieldName = 'REM_TELEFONE'
      EditMask = '!\(99\)0000-0000;1;_'
    end
  end
  object dsCTE_REMETENTE: TDataSource
    DataSet = fdmtbCTE_REMETENTE
    Left = 80
    Top = 479
  end
  object fdmtbCTE_EXPEDIDOR: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    Left = 240
    Top = 423
    object fdmtbCTE_EXPEDIDOREXP_NOME: TStringField
      FieldName = 'EXP_NOME'
      Size = 100
    end
    object fdmtbCTE_EXPEDIDOREXP_CNPJ_CPF: TStringField
      FieldName = 'EXP_CNPJ_CPF'
    end
    object fdmtbCTE_EXPEDIDOREXP_IE: TStringField
      FieldName = 'EXP_IE'
    end
    object fdmtbCTE_EXPEDIDOREXP_ENDERECO: TStringField
      FieldName = 'EXP_ENDERECO'
      Size = 100
    end
    object fdmtbCTE_EXPEDIDOREXP_NUMERO: TStringField
      FieldName = 'EXP_NUMERO'
    end
    object fdmtbCTE_EXPEDIDOREXP_COMPL: TStringField
      FieldName = 'EXP_COMPL'
    end
    object fdmtbCTE_EXPEDIDOREXP_BAIRRO: TStringField
      FieldName = 'EXP_BAIRRO'
    end
    object fdmtbCTE_EXPEDIDOREXP_CIDADE: TStringField
      FieldName = 'EXP_CIDADE'
      Size = 80
    end
    object fdmtbCTE_EXPEDIDOREXP_COD_MUNICIPIO: TStringField
      FieldName = 'EXP_COD_MUNICIPIO'
      Size = 10
    end
    object fdmtbCTE_EXPEDIDOREXP_UF: TStringField
      FieldName = 'EXP_UF'
    end
    object fdmtbCTE_EXPEDIDOREXP_CEP: TStringField
      FieldName = 'EXP_CEP'
    end
    object fdmtbCTE_EXPEDIDOREXP_TELEFONE: TStringField
      FieldName = 'EXP_TELEFONE'
      EditMask = '!\(99\)0000-0000;1;_'
    end
  end
  object dsCTE_EXPEDIDOR: TDataSource
    DataSet = fdmtbCTE_EXPEDIDOR
    Left = 240
    Top = 479
  end
  object fdmtbCTE_RECEBEDOR: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    Left = 408
    Top = 425
    object fdmtbCTE_RECEBEDORREC_NOME: TStringField
      FieldName = 'REC_NOME'
      Size = 100
    end
    object fdmtbCTE_RECEBEDORREC_CNPJ_CPF: TStringField
      FieldName = 'REC_CNPJ_CPF'
    end
    object fdmtbCTE_RECEBEDORREC_IE: TStringField
      FieldName = 'REC_IE'
    end
    object fdmtbCTE_RECEBEDORREC_ENDERECO: TStringField
      FieldName = 'REC_ENDERECO'
      Size = 100
    end
    object fdmtbCTE_RECEBEDORREC_NUMERO: TStringField
      FieldName = 'REC_NUMERO'
    end
    object fdmtbCTE_RECEBEDORREC_COMPL: TStringField
      FieldName = 'REC_COMPL'
    end
    object fdmtbCTE_RECEBEDORREC_BAIRRO: TStringField
      FieldName = 'REC_BAIRRO'
    end
    object fdmtbCTE_RECEBEDORREC_CIDADE: TStringField
      FieldName = 'REC_CIDADE'
      Size = 80
    end
    object fdmtbCTE_RECEBEDORREC_COD_MUNICIPIO: TStringField
      FieldName = 'REC_COD_MUNICIPIO'
      Size = 10
    end
    object fdmtbCTE_RECEBEDORREC_UF: TStringField
      FieldName = 'REC_UF'
    end
    object fdmtbCTE_RECEBEDORREC_CEP: TStringField
      FieldName = 'REC_CEP'
    end
    object fdmtbCTE_RECEBEDORREC_TELEFONE: TStringField
      FieldName = 'REC_TELEFONE'
      EditMask = '!\(99\)0000-0000;1;_'
    end
  end
  object dsCTE_RECEBEDOR: TDataSource
    DataSet = fdmtbCTE_RECEBEDOR
    Left = 408
    Top = 469
  end
  object fdmtbCTE_DESTINATARIO: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    Left = 578
    Top = 425
    object fdmtbCTE_DESTINATARIODEST_NOME: TStringField
      FieldName = 'DEST_NOME'
      Size = 100
    end
    object fdmtbCTE_DESTINATARIODEST_CNPJ_CPF: TStringField
      FieldName = 'DEST_CNPJ_CPF'
    end
    object fdmtbCTE_DESTINATARIODEST_IE: TStringField
      FieldName = 'DEST_IE'
    end
    object fdmtbCTE_DESTINATARIODEST_ENDERECO: TStringField
      FieldName = 'DEST_ENDERECO'
      Size = 100
    end
    object fdmtbCTE_DESTINATARIODEST_NUMERO: TStringField
      FieldName = 'DEST_NUMERO'
    end
    object fdmtbCTE_DESTINATARIODEST_COMPL: TStringField
      FieldName = 'DEST_COMPL'
    end
    object fdmtbCTE_DESTINATARIODEST_BAIRRO: TStringField
      FieldName = 'DEST_BAIRRO'
    end
    object fdmtbCTE_DESTINATARIODEST_CIDADE: TStringField
      FieldName = 'DEST_CIDADE'
      Size = 80
    end
    object fdmtbCTE_DESTINATARIODEST_COD_MUNICIPIO: TStringField
      FieldName = 'DEST_COD_MUNICIPIO'
      Size = 10
    end
    object fdmtbCTE_DESTINATARIODEST_UF: TStringField
      FieldName = 'DEST_UF'
    end
    object fdmtbCTE_DESTINATARIODEST_CEP: TStringField
      FieldName = 'DEST_CEP'
    end
    object fdmtbCTE_DESTINATARIODEST_TELEFONE: TStringField
      FieldName = 'DEST_TELEFONE'
      EditMask = '!\(99\)0000-0000;1;_'
    end
  end
  object dsCTE_DESTINATARIO: TDataSource
    DataSet = fdmtbCTE_DESTINATARIO
    Left = 578
    Top = 469
  end
  object fdqryLISTA_PRODUTO_COMPOSICAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalRecebida
    SQL.Strings = (
      'select '
      '    tb_produto_composicao.prdc_empresa,'
      '    tb_produto_composicao.prdc_produto,'
      '    tb_produto_composicao.prdc_materia_prima,'
      '    tb_produto_composicao.prdc_quantidade,'
      '    tb_produto_composicao.prdc_dt_inicio,'
      '    tb_produto_composicao.prdc_unidade,'
      '    tb_produto_composicao.prdc_tipo_produto,'
      '    tb_produto_composicao.prdc_porcentagem,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_un_venda,'
      '    tb_produto.prd_preco_venda,'
      '    tb_produto.prd_preco_custo,'
      
        '    (tb_produto_composicao.prdc_quantidade * tb_produto.prd_prec' +
        'o_venda) as valor_total,'
      
        '    (tb_produto_composicao.prdc_quantidade * tb_produto.prd_prec' +
        'o_custo) as valor_total_custo'
      'from tb_produto_composicao'
      
        '   left outer join tb_produto on (tb_produto_composicao.prdc_emp' +
        'resa = tb_produto.prd_empresa) and (tb_produto_composicao.prdc_m' +
        'ateria_prima = tb_produto.prd_id) '
      'where '
      '   ('
      '      (tb_produto_composicao.prdc_empresa = :prdc_empresa)'
      '   and '
      '      (tb_produto_composicao.prdc_produto = :prdc_produto)'
      '   )'
      
        'order by tb_produto_composicao.prdc_dt_inicio, tb_produto.prd_de' +
        'scricao ')
    Left = 742
    Top = 425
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
      end>
    object fdqryLISTA_PRODUTO_COMPOSICAOPRDC_EMPRESA: TIntegerField
      FieldName = 'PRDC_EMPRESA'
      Origin = 'PRDC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRDC_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'PRDC_PRODUTO'
      Origin = 'PRDC_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRDC_MATERIA_PRIMA: TIntegerField
      DisplayLabel = 'Prod. Mat. Priima'
      FieldName = 'PRDC_MATERIA_PRIMA'
      Origin = 'PRDC_MATERIA_PRIMA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRDC_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'PRDC_QUANTIDADE'
      Origin = 'PRDC_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRDC_DT_INICIO: TDateField
      DisplayLabel = 'Inicio Comp.'
      FieldName = 'PRDC_DT_INICIO'
      Origin = 'PRDC_DT_INICIO'
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRDC_UNIDADE: TStringField
      DisplayLabel = 'Unid.'
      FieldName = 'PRDC_UNIDADE'
      Origin = 'PRDC_UNIDADE'
      Size = 4
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRDC_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'PRDC_TIPO_PRODUTO'
      Origin = 'PRDC_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRDC_PORCENTAGEM: TBCDField
      DisplayLabel = 'Representa(%)'
      FieldName = 'PRDC_PORCENTAGEM'
      Origin = 'PRDC_PORCENTAGEM'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Mat'#233'ria Prima'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 120
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRD_UN_VENDA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Un V'
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      ProviderFlags = []
      ReadOnly = True
      Size = 4
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRD_PRECO_VENDA: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Pre'#231'o'
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRD_PRECO_CUSTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Pr. Custo'
      FieldName = 'PRD_PRECO_CUSTO'
      Origin = 'PRD_PRECO_CUSTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOVALOR_TOTAL: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Total'
      FieldName = 'VALOR_TOTAL'
      Origin = 'VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOVALOR_TOTAL_CUSTO: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Total Custo'
      FieldName = 'VALOR_TOTAL_CUSTO'
      Origin = 'VALOR_TOTAL_CUSTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
  end
  object dsLISTA_PRODUTO_COMPOSICAO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PRODUTO_COMPOSICAO
    Left = 742
    Top = 469
  end
  object fdqryREL_CONF_ENT_NFE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalRecebida
    SQL.Strings = (
      'select'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_nota_fiscal.nf_dt_emissao,'
      '    tb_nota_fiscal_item.nfi_qtde_estoque,'
      '    tb_nota_fiscal_item.nfi_quantidade,'
      '    tb_produto.prd_id,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_preco_custo_armol,'
      '    tb_produto.prd_preco_venda,'
      '    tb_produto.prd_lucro,'
      '    tb_produto.prd_preco_custo,'
      '    tb_produto.prd_cod_atacado,'
      '    tb_produto.prd_referencia,'
      '    tb_produto.prd_ncm,'
      '    tb_fornecedor.for_id,'
      '    tb_fornecedor.for_rsocial_nome'
      'from tb_nota_fiscal_item'
      
        '   left outer join tb_produto on (tb_nota_fiscal_item.nfi_empres' +
        'a = tb_produto.prd_empresa) and (tb_nota_fiscal_item.nfi_produto' +
        ' = tb_produto.prd_id)'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_em' +
        'presa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_' +
        'nota_fiscal = tb_nota_fiscal.nf_id)'
      
        '   left outer join tb_fornecedor on (tb_nota_fiscal.nf_empresa =' +
        ' tb_fornecedor.for_empresa) and (tb_nota_fiscal.nf_fornecedor = ' +
        'tb_fornecedor.for_id)'
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_em' +
        'presa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf' +
        '_natureza_operacao = tb_natureza_operacao.nop_id)'
      'where'
      '   ('
      '      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)'
      '   and'
      '      (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_numero)'
      '   and '
      '      (tb_nota_fiscal.nf_entrada_saida = '#39'E'#39')'
      '   and '
      '      (tb_natureza_operacao.nop_emitir_receber = '#39'R'#39')'
      '   )'
      'order by tb_nota_fiscal_item.nfi_sequencia')
    Left = 1102
    Top = 112
    ParamData = <
      item
        Name = 'NFI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFI_NUMERO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryREL_CONF_ENT_NFENF_NUMERO: TIntegerField
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
    end
    object fdqryREL_CONF_ENT_NFENF_DT_EMISSAO: TDateField
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
    end
    object fdqryREL_CONF_ENT_NFENFI_QTDE_ESTOQUE: TFMTBCDField
      FieldName = 'NFI_QTDE_ESTOQUE'
      Origin = 'NFI_QTDE_ESTOQUE'
      Precision = 18
      Size = 6
    end
    object fdqryREL_CONF_ENT_NFEPRD_ID: TIntegerField
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
    end
    object fdqryREL_CONF_ENT_NFEPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryREL_CONF_ENT_NFEPRD_PRECO_CUSTO_ARMOL: TBCDField
      FieldName = 'PRD_PRECO_CUSTO_ARMOL'
      Origin = 'PRD_PRECO_CUSTO_ARMOL'
      Precision = 18
    end
    object fdqryREL_CONF_ENT_NFEPRD_PRECO_VENDA: TBCDField
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      Precision = 18
    end
    object fdqryREL_CONF_ENT_NFEPRD_LUCRO: TBCDField
      FieldName = 'PRD_LUCRO'
      Origin = 'PRD_LUCRO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_CONF_ENT_NFEPRD_PRECO_CUSTO: TBCDField
      FieldName = 'PRD_PRECO_CUSTO'
      Origin = 'PRD_PRECO_CUSTO'
      Precision = 18
    end
    object fdqryREL_CONF_ENT_NFEPRD_COD_ATACADO: TStringField
      FieldName = 'PRD_COD_ATACADO'
      Origin = 'PRD_COD_ATACADO'
    end
    object fdqryREL_CONF_ENT_NFEPRD_REFERENCIA: TStringField
      FieldName = 'PRD_REFERENCIA'
      Origin = 'PRD_REFERENCIA'
    end
    object fdqryREL_CONF_ENT_NFEPRD_NCM: TStringField
      FieldName = 'PRD_NCM'
      Origin = 'PRD_NCM'
      Size = 8
    end
    object fdqryREL_CONF_ENT_NFEFOR_ID: TIntegerField
      FieldName = 'FOR_ID'
      Origin = 'FOR_ID'
    end
    object fdqryREL_CONF_ENT_NFEFOR_RSOCIAL_NOME: TStringField
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      Size = 100
    end
    object fmtbcdfldREL_CONF_ENT_NFENFI_QUANTIDADE: TFMTBCDField
      FieldName = 'NFI_QUANTIDADE'
      Origin = 'NFI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
  end
  object frxdbdtstREL_CONF_ENT_NFE: TfrxDBDataset
    UserName = 'frxDBDatasetREL_CONF_ENT_NFE'
    CloseDataSource = False
    FieldAliases.Strings = (
      'NF_NUMERO=NF_NUMERO'
      'NF_DT_EMISSAO=NF_DT_EMISSAO'
      'NFI_QTDE_ESTOQUE=NFI_QTDE_ESTOQUE'
      'PRD_ID=PRD_ID'
      'PRD_DESCRICAO=PRD_DESCRICAO'
      'PRD_PRECO_CUSTO_ARMOL=PRD_PRECO_CUSTO_ARMOL'
      'PRD_PRECO_VENDA=PRD_PRECO_VENDA'
      'PRD_LUCRO=PRD_LUCRO'
      'PRD_PRECO_CUSTO=PRD_PRECO_CUSTO'
      'PRD_COD_ATACADO=PRD_COD_ATACADO'
      'PRD_REFERENCIA=PRD_REFERENCIA'
      'PRD_NCM=PRD_NCM'
      'FOR_ID=FOR_ID'
      'FOR_RSOCIAL_NOME=FOR_RSOCIAL_NOME'
      'NFI_QUANTIDADE=NFI_QUANTIDADE')
    DataSet = fdqryREL_CONF_ENT_NFE
    BCDToCurrency = False
    DataSetOptions = []
    Left = 1102
    Top = 168
  end
  object frxrprtREL_CONF_ENT_NFE: TfrxReport
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 42507.615586307870000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      
        '//Declara'#231#227'o das vari'#225'veis, tem que ser assim, bem no come'#231'o do ' +
        'script  '
      'var '
      '  dTotalReal, dTotalArmol, dTotalVenda : Double;'
      '  '
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite; '
      'end;'
      ''
      'begin'
      '  '
      'end.')
    Left = 1102
    Top = 217
    Datasets = <
      item
        DataSet = frxdbdtstREL_CONF_ENT_NFE
        DataSetName = 'frxDBDatasetREL_CONF_ENT_NFE'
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
    object RelatorioConfereNFeEntrada: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 7.000000000000000000
      RightMargin = 6.500000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 20.236230239999990000
        Top = 257.008040000000000000
        Width = 1071.496755000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstREL_CONF_ENT_NFE
        DataSetName = 'frxDBDatasetREL_CONF_ENT_NFE'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1071.496755000000000000
          Height = 20.236230239999990000
          DataSet = DMCliente.frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = clBtnFace
          Highlight.Font.Charset = DEFAULT_CHARSET
          Highlight.Font.Color = clRed
          Highlight.Font.Height = -13
          Highlight.Font.Name = 'Arial'
          Highlight.Font.Style = []
          Highlight.Condition = '(<Line> mod 2) = 0'
          Highlight.FillType = ftGradient
          Highlight.Fill.EndColor = clWhite
          Highlight.Fill.GradientStyle = gsHorizontal
          Highlight.Frame.Typ = []
          ParentFont = False
        end
        object frxDBDatasetREL_CONF_ENT_NFEPRD_ID: TfrxMemoView
          AllowVectorExport = True
          Top = 2.779530000000022000
          Width = 75.590546300000000000
          Height = 15.118120000000000000
          DataField = 'PRD_ID'
          DataSet = frxdbdtstREL_CONF_ENT_NFE
          DataSetName = 'frxDBDatasetREL_CONF_ENT_NFE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_CONF_ENT_NFE."PRD_ID"]')
          ParentFont = False
        end
        object frxDBDatasetREL_CONF_ENT_NFEPRD_DESCRICAO: TfrxMemoView
          AllowVectorExport = True
          Left = 156.669450000000000000
          Top = 2.779530000000022000
          Width = 343.937230000000000000
          Height = 15.118120000000000000
          DataField = 'PRD_DESCRICAO'
          DataSet = frxdbdtstREL_CONF_ENT_NFE
          DataSetName = 'frxDBDatasetREL_CONF_ENT_NFE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_CONF_ENT_NFE."PRD_DESCRICAO"]')
          ParentFont = False
        end
        object frxDBDatasetREL_CONF_ENT_NFEPRD_COD_ATACADO: TfrxMemoView
          AllowVectorExport = True
          Left = 79.149660000000000000
          Top = 2.779530000000022000
          Width = 75.590546300000000000
          Height = 15.118120000000000000
          DataField = 'PRD_COD_ATACADO'
          DataSet = frxdbdtstREL_CONF_ENT_NFE
          DataSetName = 'frxDBDatasetREL_CONF_ENT_NFE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_CONF_ENT_NFE."PRD_COD_ATACADO"]')
          ParentFont = False
        end
        object frxDBDatasetREL_CONF_ENT_NFEPRD_PRECO_CUSTO: TfrxMemoView
          AllowVectorExport = True
          Left = 735.520100000000000000
          Top = 2.779530000000022000
          Width = 68.031496059999990000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_CONF_ENT_NFE
          DataSetName = 'frxDBDatasetREL_CONF_ENT_NFE'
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
            '[<frxDBDatasetREL_CONF_ENT_NFE."PRD_PRECO_CUSTO">]')
          ParentFont = False
        end
        object frxDBDatasetREL_CONF_ENT_NFEPRD_PRECO_CUSTO_ARMOL: TfrxMemoView
          AllowVectorExport = True
          Left = 806.449290000000000000
          Top = 2.779530000000022000
          Width = 68.031496059999990000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_CONF_ENT_NFE
          DataSetName = 'frxDBDatasetREL_CONF_ENT_NFE'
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
            '[<frxDBDatasetREL_CONF_ENT_NFE."PRD_PRECO_CUSTO_ARMOL">]')
          ParentFont = False
        end
        object frxDBDatasetREL_CONF_ENT_NFEPRD_PRECO_VENDA: TfrxMemoView
          AllowVectorExport = True
          Left = 875.543910000000000000
          Top = 2.779530000000022000
          Width = 68.031496059999990000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_CONF_ENT_NFE
          DataSetName = 'frxDBDatasetREL_CONF_ENT_NFE'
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
            '[frxDBDatasetREL_CONF_ENT_NFE."PRD_PRECO_VENDA"]')
          ParentFont = False
        end
        object frxDBDatasetREL_CONF_ENT_NFEPRD_REFERENCIA: TfrxMemoView
          AllowVectorExport = True
          Left = 503.134200000000000000
          Top = 2.779530000000022000
          Width = 102.047234330000000000
          Height = 15.118110240000000000
          DataField = 'PRD_REFERENCIA'
          DataSet = frxdbdtstREL_CONF_ENT_NFE
          DataSetName = 'frxDBDatasetREL_CONF_ENT_NFE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_CONF_ENT_NFE."PRD_REFERENCIA"]')
          ParentFont = False
        end
        object frxDBDatasetREL_CONF_ENT_NFEPRD_NCM: TfrxMemoView
          AllowVectorExport = True
          Left = 607.433070870000100000
          Top = 2.779530000000022000
          Width = 71.811070000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_CONF_ENT_NFE
          DataSetName = 'frxDBDatasetREL_CONF_ENT_NFE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_CONF_ENT_NFE."PRD_NCM"]')
          ParentFont = False
        end
        object frxDBDatasetREL_CONF_ENT_NFEPRD_LUCRO: TfrxMemoView
          AllowVectorExport = True
          Left = 681.244590000000000000
          Top = 2.779530000000022000
          Width = 52.913420000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_CONF_ENT_NFE
          DataSetName = 'frxDBDatasetREL_CONF_ENT_NFE'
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
            '[frxDBDatasetREL_CONF_ENT_NFE."PRD_LUCRO"]')
          ParentFont = False
        end
        object frxDBDatasetREL_CONF_ENT_NFENFI_QTDE_ESTOQUE: TfrxMemoView
          AllowVectorExport = True
          Left = 1011.023582990000000000
          Top = 2.779530000000022000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_CONF_ENT_NFE
          DataSetName = 'frxDBDatasetREL_CONF_ENT_NFE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_CONF_ENT_NFE."NFI_QTDE_ESTOQUE"]')
          ParentFont = False
        end
        object frxDBDatasetREL_CONF_ENT_NFENFI_QUANTIDADE: TfrxMemoView
          AllowVectorExport = True
          Left = 946.662030000000000000
          Top = 2.779530000000022000
          Width = 60.472440940000000000
          Height = 15.118110240000000000
          DataField = 'NFI_QUANTIDADE'
          DataSet = frxdbdtstREL_CONF_ENT_NFE
          DataSetName = 'frxDBDatasetREL_CONF_ENT_NFE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_CONF_ENT_NFE."NFI_QUANTIDADE"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 26.456710000000000000
        Top = 381.732530000000000000
        Width = 1071.496755000000000000
        object Memo3: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1071.496755000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 2.000000000000000000
          Width = 294.803340000000000000
          Height = 22.677180000000000000
          AutoWidth = True
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 995.906154999999900000
          Top = 2.000000000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 177.826891260000000000
        Top = 18.897650000000000000
        Width = 1071.496755000000000000
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Top = 161.196970000000000000
          Width = 1071.496808700000000000
          Height = 16.629921260000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Top = 85.826840000000000000
          Width = 1071.496062990000000000
          Height = 71.811070000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 686.629935910000000000
          Top = 35.015745590000000000
          Width = 381.732530000000000000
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
          Left = 686.629935910000000000
          Top = 64.251966060000000000
          Width = 381.732530000000000000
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
          Top = 7.559059999999999000
          Width = 653.858690000000000000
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
          Top = 38.015770000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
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
          Left = 686.630167800000000000
          Top = 7.779530000000001000
          Width = 381.732298110000000000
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
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 90.047310000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'N'#250'mero NF-e:')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 113.063080000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Fornecedor ..:')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 135.078850000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Dt. Entrada ..:')
          ParentFont = False
        end
        object frxDBDatasetREL_CONF_ENT_NFENF_NUMERO: TfrxMemoView
          AllowVectorExport = True
          Left = 98.267780000000000000
          Top = 90.708720000000000000
          Width = 166.299320000000000000
          Height = 18.897650000000000000
          DataField = 'NF_NUMERO'
          DataSet = frxdbdtstREL_CONF_ENT_NFE
          DataSetName = 'frxDBDatasetREL_CONF_ENT_NFE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_CONF_ENT_NFE."NF_NUMERO"]')
          ParentFont = False
        end
        object frxDBDatasetREL_CONF_ENT_NFEFOR_ID: TfrxMemoView
          AllowVectorExport = True
          Left = 98.267780000000000000
          Top = 113.063080000000000000
          Width = 653.858690000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_CONF_ENT_NFE
          DataSetName = 'frxDBDatasetREL_CONF_ENT_NFE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetREL_CONF_ENT_NFE."FOR_ID">] - [<frxDBDatasetREL_CO' +
              'NF_ENT_NFE."FOR_RSOCIAL_NOME">]')
          ParentFont = False
        end
        object frxDBDatasetREL_CONF_ENT_NFENF_DT_EMISSAO: TfrxMemoView
          AllowVectorExport = True
          Left = 98.267780000000000000
          Top = 135.078850000000000000
          Width = 166.299320000000000000
          Height = 18.897650000000000000
          DataField = 'NF_DT_EMISSAO'
          DataSet = frxdbdtstREL_CONF_ENT_NFE
          DataSetName = 'frxDBDatasetREL_CONF_ENT_NFE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_CONF_ENT_NFE."NF_DT_EMISSAO"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Top = 160.629921260000000000
          Width = 75.590546300000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_CONF_ENT_NFE
          DataSetName = 'frxDBDatasetREL_CONF_ENT_NFE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'd. Produto')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 156.669450000000000000
          Top = 160.629921260000000000
          Width = 343.937230000000100000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_CONF_ENT_NFE
          DataSetName = 'frxDBDatasetREL_CONF_ENT_NFE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Descri'#231#227'o do Produto')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 79.149660000000000000
          Top = 160.629921260000000000
          Width = 75.590546300000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_CONF_ENT_NFE
          DataSetName = 'frxDBDatasetREL_CONF_ENT_NFE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'd. Atacado')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 735.520100000000000000
          Top = 160.629921260000000000
          Width = 68.031496059999990000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_CONF_ENT_NFE
          DataSetName = 'frxDBDatasetREL_CONF_ENT_NFE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Custo Real')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 806.449290000000000000
          Top = 160.629921260000000000
          Width = 68.031496059999990000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_CONF_ENT_NFE
          DataSetName = 'frxDBDatasetREL_CONF_ENT_NFE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Custo Armol')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 875.543910000000000000
          Top = 160.629921260000000000
          Width = 68.031496059999990000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_CONF_ENT_NFE
          DataSetName = 'frxDBDatasetREL_CONF_ENT_NFE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Prc. Venda')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 503.134200000000000000
          Top = 160.629921260000000000
          Width = 102.047234330000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_CONF_ENT_NFE
          DataSetName = 'frxDBDatasetREL_CONF_ENT_NFE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Refer'#234'ncia')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 607.433070870000100000
          Top = 160.629921260000000000
          Width = 71.811070000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_CONF_ENT_NFE
          DataSetName = 'frxDBDatasetREL_CONF_ENT_NFE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'NCM SH')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 681.244590000000000000
          Top = 160.629921260000000000
          Width = 52.913420000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_CONF_ENT_NFE
          DataSetName = 'frxDBDatasetREL_CONF_ENT_NFE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Markup')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 1011.023582990000000000
          Top = 160.629921260000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_CONF_ENT_NFE
          DataSetName = 'frxDBDatasetREL_CONF_ENT_NFE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Qtde Mov.')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 946.662030000000000000
          Top = 160.629921260000000000
          Width = 60.472440940000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Qtde NF-e')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 336.378170000000000000
        Width = 1071.496755000000000000
        object mmValorReal: TfrxMemoView
          AllowVectorExport = True
          Left = 735.520100000000000000
          Top = 3.779530000000022000
          Width = 68.031496059999990000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_CONF_ENT_NFE
          DataSetName = 'frxDBDatasetREL_CONF_ENT_NFE'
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
            
              '[SUM(<frxDBDatasetREL_CONF_ENT_NFE."NFI_QTDE_ESTOQUE">*<frxDBDat' +
              'asetREL_CONF_ENT_NFE."PRD_PRECO_CUSTO">,MasterData1)]')
          ParentFont = False
        end
        object mmValorArmol: TfrxMemoView
          AllowVectorExport = True
          Left = 806.449290000000000000
          Top = 3.779530000000022000
          Width = 68.031496059999990000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_CONF_ENT_NFE
          DataSetName = 'frxDBDatasetREL_CONF_ENT_NFE'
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
            
              '[SUM(<frxDBDatasetREL_CONF_ENT_NFE."NFI_QUANTIDADE"> * <frxDBDat' +
              'asetREL_CONF_ENT_NFE."PRD_PRECO_CUSTO_ARMOL">,MasterData1)]')
          ParentFont = False
        end
        object mmValorVenda: TfrxMemoView
          AllowVectorExport = True
          Left = 875.543910000000000000
          Top = 3.779530000000022000
          Width = 68.031496059999990000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_CONF_ENT_NFE
          DataSetName = 'frxDBDatasetREL_CONF_ENT_NFE'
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
            
              '[SUM(<frxDBDatasetREL_CONF_ENT_NFE."NFI_QTDE_ESTOQUE"> * <frxDBD' +
              'atasetREL_CONF_ENT_NFE."PRD_PRECO_VENDA">,MasterData1)]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 639.669760000000000000
          Top = 3.779530000000022000
          Width = 94.488249999999990000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valores Totais:')
          ParentFont = False
        end
      end
    end
  end
  object fdqryTB_PROD_XML_IMP: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalRecebida
    SQL.Strings = (
      'select'
      '    tb_prod_xml_importado.pxi_empresa,'
      '    tb_prod_xml_importado.pxi_emitente,'
      '    tb_prod_xml_importado.pxi_cod_prod_emit,'
      '    tb_prod_xml_importado.pxi_produto'
      'from tb_prod_xml_importado'
      'where'
      '   ('
      '      (tb_prod_xml_importado.pxi_empresa = :pxi_empresa)'
      '   and '
      '      (tb_prod_xml_importado.pxi_emitente = :pxi_emitente)'
      '   and '
      
        '      (tb_prod_xml_importado.pxi_cod_prod_emit = :pxi_cod_prod_e' +
        'mit)'
      '   )'
      '')
    Left = 1102
    Top = 268
    ParamData = <
      item
        Name = 'PXI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PXI_EMITENTE'
        DataType = ftString
        ParamType = ptInput
        Size = 14
      end
      item
        Name = 'PXI_COD_PROD_EMIT'
        DataType = ftString
        ParamType = ptInput
        Size = 20
      end>
    object fdqryTB_PROD_XML_IMPPXI_EMPRESA: TIntegerField
      FieldName = 'PXI_EMPRESA'
      Origin = 'PXI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PROD_XML_IMPPXI_EMITENTE: TStringField
      FieldName = 'PXI_EMITENTE'
      Origin = 'PXI_EMITENTE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 14
    end
    object fdqryTB_PROD_XML_IMPPXI_COD_PROD_EMIT: TStringField
      FieldName = 'PXI_COD_PROD_EMIT'
      Origin = 'PXI_COD_PROD_EMIT'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PROD_XML_IMPPXI_PRODUTO: TIntegerField
      FieldName = 'PXI_PRODUTO'
      Origin = 'PXI_PRODUTO'
    end
  end
  object dsTB_PROD_XML_IMP: TDataSource
    DataSet = fdqryTB_PROD_XML_IMP
    Left = 1102
    Top = 317
  end
  object fdmtbITENS_MANUAL: TFDMemTable
    FieldDefs = <>
    IndexDefs = <
      item
        Name = 'fdmtbXML_ITENSIndex2'
        Fields = 'ITEM_SEQ'
        Options = [ixPrimary]
      end>
    IndexFieldNames = 'ITEM_SEQ'
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    FormatOptions.AssignedValues = [fvSortOptions]
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvUpdateMode, uvCheckRequired]
    UpdateOptions.CheckRequired = False
    StoreDefs = True
    Left = 920
    Top = 421
    object fdqryITENS_MANUALITEM_SEQ: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'ITEM_SEQ'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object fdqryITENS_MANUALITEM_COD_PROD: TStringField
      DisplayLabel = 'C'#243'd. Produto XML'
      DisplayWidth = 50
      FieldName = 'ITEM_COD_PROD'
    end
  end
  object dsITENS_MANUAL: TDataSource
    DataSet = fdmtbITENS_MANUAL
    Left = 920
    Top = 473
  end
end
