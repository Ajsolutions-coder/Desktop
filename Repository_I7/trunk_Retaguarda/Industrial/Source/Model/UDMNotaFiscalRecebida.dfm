object DMNotaFiscalRecebida: TDMNotaFiscalRecebida
  OldCreateOrder = False
  Height = 620
  Width = 1079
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
      '    tb_nota_fiscal.nf_valor_fcp_icms,'
      '    tb_nota_fiscal.nf_valor_fcp_st,'
      '    tb_nota_fiscal.nf_valor_fcp_st_ret,'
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
      '    tb_natureza_operacao.nop_cfop'
      'from tb_nota_fiscal'
      
        '   left outer join tb_cliente on (tb_nota_fiscal.nf_cliente = tb' +
        '_cliente.cli_id)'
      
        '   left outer join tb_fornecedor on (tb_nota_fiscal.nf_fornecedo' +
        'r = tb_fornecedor.for_id)'
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_na' +
        'tureza_operacao = tb_natureza_operacao.nop_id)'
      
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
      '      (tb_nota_fiscal.nf_dt_emissao = :nf_dt_emissao)'
      '   )'
      'order by tb_nota_fiscal.nf_id desc')
    Left = 87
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
    object fdqryLISTA_NOTA_FISCALNF_VALOR_FCP_ICMS: TBCDField
      DisplayLabel = 'FCP ICMS Valor'
      FieldName = 'NF_VALOR_FCP_ICMS'
      Origin = 'NF_VALOR_FCP_ICMS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_FCP_ST: TBCDField
      DisplayLabel = 'FCP ST Valor'
      FieldName = 'NF_VALOR_FCP_ST'
      Origin = 'NF_VALOR_FCP_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_FCP_ST_RET: TBCDField
      DisplayLabel = 'FCP ST RET Valor'
      FieldName = 'NF_VALOR_FCP_ST_RET'
      Origin = 'NF_VALOR_FCP_ST_RET'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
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
      'select '
      '    tb_nota_fiscal.nf_empresa,'
      '    tb_nota_fiscal.nf_id,'
      '    tb_nota_fiscal.nf_entrada_saida,'
      '    tb_nota_fiscal.nf_emitir_receber,'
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
      '    tb_nota_fiscal.nf_valor_fcp_icms,'
      '    tb_nota_fiscal.nf_valor_fcp_st,'
      '    tb_nota_fiscal.nf_valor_fcp_st_ret,'
      '    tb_nota_fiscal.nf_valor_bc_icms_frete,'
      '    tb_nota_fiscal.nf_aliq_icms_frete,'
      '    tb_nota_fiscal.nf_valor_icms_frete,'
      '    tb_nota_fiscal.nf_valor_frete_externo,'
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
      '    tb_nota_fiscal.nf_valor_conferencia,'
      '    tb_nota_fiscal.nf_usuario,'
      '    tb_nota_fiscal.nf_status,'
      '    tb_nota_fiscal.nf_valor_receber_avista,'
      '    tb_nota_fiscal.nf_valor_receber_aprazo,'
      '    tb_nota_fiscal.nf_valor_recebido_dinheiro,'
      '    tb_nota_fiscal.nf_valor_recebido_cartao,'
      '    tb_nota_fiscal.nf_valor_recebido_cheque,'
      '    tb_nota_fiscal.nf_valor_total_recebido,'
      '    tb_nota_fiscal.nf_total_custo,'
      '    tb_nota_fiscal.nf_custo_adicional,'
      '    tb_nota_fiscal.nf_conta_debito,'
      '    tb_nota_fiscal.nf_conta_credito,'
      '    tb_nota_fiscal.nf_gerar_mov_plano,'
      '    tb_nota_fiscal.nf_remetente,'
      '    tb_nota_fiscal.nf_destinatario,'
      '    tb_nota_fiscal.nf_recebedor,'
      '    tb_nota_fiscal.nf_expedidor,'
      '    tb_nota_fiscal.nf_recepcao_compra'
      'from tb_nota_fiscal'
      'where '
      '   ('
      '      (tb_nota_fiscal.nf_empresa = :nf_empresa)'
      '   and '
      '      (tb_nota_fiscal.nf_id = :nf_id)'
      '   )')
    Left = 255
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
    object fdqryTB_NOTA_FISCALFC_VALOR_FCP_ST: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_FCP_ST'
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_FCP_ST_RET: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_FCP_ST_RET'
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_FCP_ICMS: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_FCP_ICMS'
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
    object fdqryTB_NOTA_FISCALNF_EMITIR_RECEBER: TStringField
      DisplayLabel = 'Emitir / Receber'
      FieldName = 'NF_EMITIR_RECEBER'
      Origin = 'NF_EMITIR_RECEBER'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALFC_TOTAL_PLANO_CONTAS: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_PLANO_CONTAS'
    end
    object fdqryTB_NOTA_FISCALNF_GERAR_MOV_PLANO: TStringField
      DisplayLabel = 'Gerar Mov. Plano Contas'
      FieldName = 'NF_GERAR_MOV_PLANO'
      Origin = 'NF_GERAR_MOV_PLANO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_CONFERENCIA: TBCDField
      DisplayLabel = 'Valor Confer'#234'ncia'
      FieldName = 'NF_VALOR_CONFERENCIA'
      Origin = 'NF_VALOR_CONFERENCIA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_FRETE_EXTERNO: TBCDField
      DisplayLabel = 'Valor Frete Externo'
      FieldName = 'NF_VALOR_FRETE_EXTERNO'
      Origin = 'NF_VALOR_FRETE_EXTERNO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_REMETENTE: TIntegerField
      DisplayLabel = 'Remetente'
      FieldName = 'NF_REMETENTE'
      Origin = 'NF_REMETENTE'
    end
    object fdqryTB_NOTA_FISCALNF_DESTINATARIO: TIntegerField
      FieldName = 'NF_DESTINATARIO'
      Origin = 'NF_DESTINATARIO'
    end
    object fdqryTB_NOTA_FISCALNF_RECEBEDOR: TIntegerField
      FieldName = 'NF_RECEBEDOR'
      Origin = 'NF_RECEBEDOR'
    end
    object fdqryTB_NOTA_FISCALNF_EXPEDIDOR: TIntegerField
      FieldName = 'NF_EXPEDIDOR'
      Origin = 'NF_EXPEDIDOR'
    end
    object fdqryTB_NOTA_FISCALNF_RECEPCAO_COMPRA: TIntegerField
      FieldName = 'NF_RECEPCAO_COMPRA'
      Origin = 'NF_RECEPCAO_COMPRA'
    end
  end
  object dsLISTA_NOTA_FISCAL: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_NOTA_FISCAL
    Left = 88
    Top = 168
  end
  object dsTB_NOTA_FISCAL: TDataSource
    DataSet = fdqryTB_NOTA_FISCAL
    Left = 256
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
      '    tb_nota_fiscal_item.nfi_codigo,'
      '    tb_nota_fiscal_item.nfi_descricao,'
      '    tb_nota_fiscal_item.nfi_grade,'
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
      '    tb_nota_fiscal_item.nfi_ipi_aliq,'
      '    tb_nota_fiscal_item.nfi_tipo_produto,'
      '    tb_nota_fiscal_item.nfi_pis_cst,'
      '    tb_nota_fiscal_item.nfi_pis_bc,'
      '    tb_nota_fiscal_item.nfi_pis_aliq,'
      '    tb_nota_fiscal_item.nfi_pis_valor,'
      '    tb_nota_fiscal_item.nfi_confins_cst,'
      '    tb_nota_fiscal_item.nfi_confins_bc,'
      '    tb_nota_fiscal_item.nfi_confins_aliq,'
      '    tb_nota_fiscal_item.nfi_confins_valor,'
      '    tb_nota_fiscal_item.nfi_calcula_imposto,'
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
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_preco_custo,'
      '    tb_produto.prd_lucro,'
      '    tb_produto.prd_preco_venda,'
      '    tb_produto.prd_cod_barras,'
      '    tb_nota_fiscal_item_veic.nfiv_chassi,'
      '    tb_nota_fiscal_item_veic.nfiv_numero_motor'
      'from tb_nota_fiscal_item'
      
        '   left outer join tb_produto on (tb_nota_fiscal_item.nfi_empres' +
        'a = tb_produto.prd_empresa) and (tb_nota_fiscal_item.nfi_produto' +
        ' = tb_produto.prd_id)'
      
        '   left outer join tb_nota_fiscal_item_veic on (tb_nota_fiscal_i' +
        'tem.nfi_empresa = tb_nota_fiscal_item_veic.nfiv_empresa) and (tb' +
        '_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal_item_veic.nfi' +
        'v_nota_fiscal) and (tb_nota_fiscal_item.nfi_sequencia = tb_nota_' +
        'fiscal_item_veic.nfiv_sequencia)'
      'where '
      '   ('
      '      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)'
      '   and '
      '      (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal)'
      '   )'
      'order by tb_nota_fiscal_item.nfi_sequencia')
    Left = 88
    Top = 240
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
      FieldName = 'NFI_DESCRICAO'
      Origin = 'NFI_DESCRICAO'
      Size = 100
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
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO: TFMTBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'NFI_VALOR_UNITARIO'
      Origin = 'NFI_VALOR_UNITARIO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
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
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CODIGO: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'NFI_CODIGO'
      Origin = 'NFI_CODIGO'
      Size = 60
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_GRADE: TIntegerField
      DisplayLabel = 'Grade'
      FieldName = 'NFI_GRADE'
      Origin = 'NFI_GRADE'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CALCULA_IMPOSTO: TStringField
      DisplayLabel = 'Calcula Impostos'
      FieldName = 'NFI_CALCULA_IMPOSTO'
      Origin = 'NFI_CALCULA_IMPOSTO'
      Size = 1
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
      Size = 2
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
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PIS_CST: TStringField
      DisplayLabel = 'PIS CST'
      FieldName = 'NFI_PIS_CST'
      Origin = 'NFI_PIS_CST'
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PIS_BC: TBCDField
      DisplayLabel = 'PIS BC'
      FieldName = 'NFI_PIS_BC'
      Origin = 'NFI_PIS_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PIS_ALIQ: TBCDField
      DisplayLabel = 'PIS Aliq.'
      FieldName = 'NFI_PIS_ALIQ'
      Origin = 'NFI_PIS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PIS_VALOR: TBCDField
      DisplayLabel = 'PIS Valor'
      FieldName = 'NFI_PIS_VALOR'
      Origin = 'NFI_PIS_VALOR'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CONFINS_CST: TStringField
      DisplayLabel = 'COFINS CST'
      FieldName = 'NFI_CONFINS_CST'
      Origin = 'NFI_CONFINS_CST'
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CONFINS_BC: TBCDField
      DisplayLabel = 'COFINS BC'
      FieldName = 'NFI_CONFINS_BC'
      Origin = 'NFI_CONFINS_BC'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CONFINS_ALIQ: TBCDField
      DisplayLabel = 'COFINS Aliq.'
      FieldName = 'NFI_CONFINS_ALIQ'
      Origin = 'NFI_CONFINS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CONFINS_VALOR: TBCDField
      DisplayLabel = 'COFINS Valor'
      FieldName = 'NFI_CONFINS_VALOR'
      Origin = 'NFI_CONFINS_VALOR'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 2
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
  end
  object dsLISTA_NOTA_FISCAL_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_NOTA_FISCAL_ITEM
    Left = 88
    Top = 287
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
    Left = 424
    Top = 115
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
    Left = 424
    Top = 171
  end
  object fdqryTB_NOTA_FISCAL_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalRecebida
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_item.nfi_empresa,'
      '    tb_nota_fiscal_item.nfi_nota_fiscal,'
      '    tb_nota_fiscal_item.nfi_sequencia,'
      '    tb_nota_fiscal_item.nfi_codigo,'
      '    tb_nota_fiscal_item.nfi_produto,'
      '    tb_nota_fiscal_item.nfi_descricao,'
      '    tb_nota_fiscal_item.nfi_utilizar_grade,'
      '    tb_nota_fiscal_item.nfi_grade,'
      '    tb_nota_fiscal_item.nfi_quantidade,'
      '    tb_nota_fiscal_item.nfi_qtde_estoque,'
      '    tb_nota_fiscal_item.nfi_fator_conversao,'
      '    tb_nota_fiscal_item.nfi_qtde_conversao,'
      '    tb_nota_fiscal_item.nfi_unidade,'
      '    tb_nota_fiscal_item.nfi_cfop,'
      '    tb_nota_fiscal_item.nfi_cest,'
      '    tb_nota_fiscal_item.nfi_ncm,'
      '    tb_nota_fiscal_item.nfi_valor_unitario,'
      '    tb_nota_fiscal_item.nfi_valor_sub_total,'
      '    tb_nota_fiscal_item.nfi_valor_desconto,'
      '    tb_nota_fiscal_item.nfi_valor_despesas,'
      '    tb_nota_fiscal_item.nfi_valor_seguro,'
      '    tb_nota_fiscal_item.nfi_valor_frete,'
      '    tb_nota_fiscal_item.nfi_valor_total,'
      '    tb_nota_fiscal_item.nfi_icms_origem,'
      '    tb_nota_fiscal_item.nfi_icms_csosn,'
      '    tb_nota_fiscal_item.nfi_icms_cst,'
      '    tb_nota_fiscal_item.nfi_icms_bc,'
      '    tb_nota_fiscal_item.nfi_icms_red_bc,'
      '    tb_nota_fiscal_item.nfi_icms_valor,'
      '    tb_nota_fiscal_item.nfi_icms_aliq,'
      '    tb_nota_fiscal_item.nfi_icms_cred_aliq,'
      '    tb_nota_fiscal_item.nfi_icms_cred_valor,'
      '    tb_nota_fiscal_item.nfi_icms_st_bc,'
      '    tb_nota_fiscal_item.nfi_icms_st_red_bc,'
      '    tb_nota_fiscal_item.nfi_icms_st_valor,'
      '    tb_nota_fiscal_item.nfi_icms_st_aliq,'
      '    tb_nota_fiscal_item.nfi_icms_mva,'
      '    tb_nota_fiscal_item.nfi_icms_bc_uf_dest,'
      '    tb_nota_fiscal_item.nfi_icms_aliq_inter, '
      '    tb_nota_fiscal_item.nfi_icms_aliq_uf_dest,'
      '    tb_nota_fiscal_item.nfi_icms_partilha,'
      '    tb_nota_fiscal_item.nfi_icms_valor_difal,'
      '    tb_nota_fiscal_item.nfi_icms_valor_uf_dest,'
      '    tb_nota_fiscal_item.nfi_icms_valor_uf_origem,'
      '    tb_nota_fiscal_item.nfi_fcp_aliq,'
      '    tb_nota_fiscal_item.nfi_fcp_valor,'
      '    tb_nota_fiscal_item.nfi_ipi_bc,'
      '    tb_nota_fiscal_item.nfi_ipi_cst,'
      '    tb_nota_fiscal_item.nfi_ipi_valor,'
      '    tb_nota_fiscal_item.nfi_ipi_aliq,'
      '    tb_nota_fiscal_item.nfi_ipi_enq,'
      '    tb_nota_fiscal_item.nfi_valor_impostos,'
      '    tb_nota_fiscal_item.nfi_tipo_produto,'
      '    tb_nota_fiscal_item.nfi_pis_cst,'
      '    tb_nota_fiscal_item.nfi_pis_bc,'
      '    tb_nota_fiscal_item.nfi_pis_aliq,'
      '    tb_nota_fiscal_item.nfi_pis_valor,'
      '    tb_nota_fiscal_item.nfi_pis_nat_rec,'
      '    tb_nota_fiscal_item.nfi_confins_cst,'
      '    tb_nota_fiscal_item.nfi_confins_bc,'
      '    tb_nota_fiscal_item.nfi_confins_aliq,'
      '    tb_nota_fiscal_item.nfi_confins_valor,'
      '    tb_nota_fiscal_item.nfi_confins_nat_rec,'
      '    tb_nota_fiscal_item.nfi_calcula_imposto,'
      '    tb_nota_fiscal_item.nfi_peso_liquido,'
      '    tb_nota_fiscal_item.nfi_peso_bruto,'
      '    tb_nota_fiscal_item.nfi_metragem_cubica,'
      '    tb_nota_fiscal_item.nfi_bc_ii,'
      '    tb_nota_fiscal_item.nfi_valor_ii,'
      '    tb_nota_fiscal_item.nfi_valor_iof,'
      '    tb_nota_fiscal_item.nfi_aliq_ii,'
      '    tb_nota_fiscal_item.nfi_desp_aduaneiras,'
      '    tb_nota_fiscal_item.nfi_codigo_fci,'
      '    tb_nota_fiscal_item.nfi_conteudo_importacao,'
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
      '    tb_nota_fiscal_item.nfi_icms_st_valor_ret '
      'from tb_nota_fiscal_item'
      'where '
      '   ('
      '      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)'
      '   and '
      '      (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal)'
      '   and '
      '      (tb_nota_fiscal_item.nfi_sequencia = :nfi_sequencia)'
      '   )')
    Left = 256
    Top = 240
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
      FieldName = 'NFI_DESCRICAO'
      Origin = 'NFI_DESCRICAO'
      Size = 100
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'NFI_QUANTIDADE'
      Origin = 'NFI_QUANTIDADE'
      DisplayFormat = ',0.0000##'
      EditFormat = ',0.0000##'
      Precision = 18
      Size = 6
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO: TFMTBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'NFI_VALOR_UNITARIO'
      Origin = 'NFI_VALOR_UNITARIO'
      DisplayFormat = ',0.0000####'
      EditFormat = ',0.0000####'
      Precision = 18
      Size = 6
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'NFI_VALOR_DESCONTO'
      Origin = 'NFI_VALOR_DESCONTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      currency = True
      Precision = 18
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS: TBCDField
      DisplayLabel = 'Outras Despesas'
      FieldName = 'NFI_VALOR_DESPESAS'
      Origin = 'NFI_VALOR_DESPESAS'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      currency = True
      Precision = 18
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
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'NFI_VALOR_TOTAL'
      Origin = 'NFI_VALOR_TOTAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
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
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total Item'
      FieldName = 'NFI_VALOR_SUB_TOTAL'
      Origin = 'NFI_VALOR_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_IMPOSTOS: TBCDField
      DisplayLabel = 'Total de Imposto'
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
      DisplayLabel = 'Base de C'#225'lculo ICMS'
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
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ: TBCDField
      DisplayLabel = 'Al'#237'quota ICMS'
      FieldName = 'NFI_ICMS_ALIQ'
      Origin = 'NFI_ICMS_ALIQ'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CRED_ALIQ: TBCDField
      DisplayLabel = 'Al'#237'quota Cr'#233'dito ICMS'
      FieldName = 'NFI_ICMS_CRED_ALIQ'
      Origin = 'NFI_ICMS_CRED_ALIQ'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CRED_VALOR: TBCDField
      DisplayLabel = 'Valor Cr'#233'dito ICMS'
      FieldName = 'NFI_ICMS_CRED_VALOR'
      Origin = 'NFI_ICMS_CRED_VALOR'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC: TBCDField
      DisplayLabel = 'Base de C'#225'lculo ICMS ST'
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
      DisplayLabel = 'Base C'#225'lculo PIS'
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
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_MVA: TBCDField
      DisplayLabel = 'MVA'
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
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_RED_BC: TBCDField
      DisplayLabel = 'Red. BC'
      FieldName = 'NFI_ICMS_RED_BC'
      Origin = 'NFI_ICMS_RED_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_RED_BC: TBCDField
      DisplayLabel = 'Red. BC ST'
      FieldName = 'NFI_ICMS_ST_RED_BC'
      Origin = 'NFI_ICMS_ST_RED_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_PESO_LIQUIDO: TBCDField
      DisplayLabel = 'Peso L'#237'quido'
      FieldName = 'NFI_PESO_LIQUIDO'
      Origin = 'NFI_PESO_LIQUIDO'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
      Size = 3
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'NFI_PESO_BRUTO'
      Origin = 'NFI_PESO_BRUTO'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
      Size = 3
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_METRAGEM_CUBICA: TBCDField
      DisplayLabel = 'Metragem C'#250'bica'
      FieldName = 'NFI_METRAGEM_CUBICA'
      Origin = 'NFI_METRAGEM_CUBICA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_CEST: TStringField
      DisplayLabel = 'CEST'
      FieldName = 'NFI_CEST'
      Origin = 'NFI_CEST'
      Size = 7
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_UF_DEST: TBCDField
      DisplayLabel = 'Aliq. ICMS UF Dest'
      FieldName = 'NFI_ICMS_ALIQ_UF_DEST'
      Origin = 'NFI_ICMS_ALIQ_UF_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_PARTILHA: TBCDField
      DisplayLabel = 'Part. ICMS Dest. (%)'
      FieldName = 'NFI_ICMS_PARTILHA'
      Origin = 'NFI_ICMS_PARTILHA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_DIFAL: TBCDField
      DisplayLabel = 'Valor Difal'
      FieldName = 'NFI_ICMS_VALOR_DIFAL'
      Origin = 'NFI_ICMS_VALOR_DIFAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_DEST: TBCDField
      DisplayLabel = 'Valor ICMS UF Dest.'
      FieldName = 'NFI_ICMS_VALOR_UF_DEST'
      Origin = 'NFI_ICMS_VALOR_UF_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_ORIGEM: TBCDField
      DisplayLabel = 'Valor ICMS UF Origem'
      FieldName = 'NFI_ICMS_VALOR_UF_ORIGEM'
      Origin = 'NFI_ICMS_VALOR_UF_ORIGEM'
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
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC_UF_DEST: TBCDField
      DisplayLabel = 'BC ICMS UF Dest.'
      FieldName = 'NFI_ICMS_BC_UF_DEST'
      Origin = 'NFI_ICMS_BC_UF_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_INTER: TBCDField
      DisplayLabel = 'Aliq. ICMS Inter'
      FieldName = 'NFI_ICMS_ALIQ_INTER'
      Origin = 'NFI_ICMS_ALIQ_INTER'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_NAT_REC: TStringField
      FieldName = 'NFI_PIS_NAT_REC'
      Origin = 'NFI_PIS_NAT_REC'
      Size = 3
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_NAT_REC: TStringField
      FieldName = 'NFI_CONFINS_NAT_REC'
      Origin = 'NFI_CONFINS_NAT_REC'
      Size = 3
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_BC_II: TBCDField
      DisplayLabel = 'Base C'#225'lculo II'
      FieldName = 'NFI_BC_II'
      Origin = 'NFI_BC_II'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_II: TBCDField
      DisplayLabel = 'Valor II'
      FieldName = 'NFI_VALOR_II'
      Origin = 'NFI_VALOR_II'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_IOF: TBCDField
      DisplayLabel = 'Valor IOF'
      FieldName = 'NFI_VALOR_IOF'
      Origin = 'NFI_VALOR_IOF'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ALIQ_II: TBCDField
      DisplayLabel = 'Al'#237'quota II'
      FieldName = 'NFI_ALIQ_II'
      Origin = 'NFI_ALIQ_II'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_DESP_ADUANEIRAS: TBCDField
      DisplayLabel = 'Despesas Aduaneiras'
      FieldName = 'NFI_DESP_ADUANEIRAS'
      Origin = 'NFI_DESP_ADUANEIRAS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_BC: TBCDField
      DisplayLabel = 'Base C'#225'lc. IPI'
      FieldName = 'NFI_IPI_BC'
      Origin = 'NFI_IPI_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_CODIGO_FCI: TStringField
      DisplayLabel = 'C'#243'digo FCI'
      FieldName = 'NFI_CODIGO_FCI'
      Origin = 'NFI_CODIGO_FCI'
      Size = 50
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_CONTEUDO_IMPORTACAO: TBCDField
      DisplayLabel = 'CI (%)'
      FieldName = 'NFI_CONTEUDO_IMPORTACAO'
      Origin = 'NFI_CONTEUDO_IMPORTACAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_ENQ: TStringField
      DisplayLabel = 'Enq. IPI'
      FieldName = 'NFI_IPI_ENQ'
      Origin = 'NFI_IPI_ENQ'
      Size = 3
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_CODIGO: TStringField
      FieldName = 'NFI_CODIGO'
      Origin = 'NFI_CODIGO'
      Size = 60
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_GRADE: TIntegerField
      FieldName = 'NFI_GRADE'
      Origin = 'NFI_GRADE'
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
    object fdqryTB_NOTA_FISCAL_ITEMNFI_UTILIZAR_GRADE: TStringField
      DisplayLabel = 'Utilizar Grade'
      FieldName = 'NFI_UTILIZAR_GRADE'
      Origin = 'NFI_UTILIZAR_GRADE'
      Size = 1
    end
  end
  object dsTB_NOTA_FISCAL_ITEM: TDataSource
    DataSet = fdqryTB_NOTA_FISCAL_ITEM
    Left = 256
    Top = 296
  end
  object dsTB_NOTA_FISCAL_NFE: TDataSource
    DataSet = fdqryTB_NOTA_FISCAL_NFE
    Left = 440
    Top = 304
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
    Left = 440
    Top = 248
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
    Top = 384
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
  end
  object fdmtbXML_DESTINATARIO: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    Left = 208
    Top = 384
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
    Top = 448
  end
  object dsXML_DESTINATARIO: TDataSource
    DataSet = fdmtbXML_DESTINATARIO
    Left = 208
    Top = 448
  end
  object ACBrNFeNota: TACBrNFe
    Configuracoes.Geral.SSLLib = libCustom
    Configuracoes.Geral.SSLCryptLib = cryNone
    Configuracoes.Geral.SSLHttpLib = httpWinINet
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
    Left = 200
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
    Left = 336
    Top = 384
    object fdmtbXML_ITENSITEM_SEQ: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'ITEM_SEQ'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object fdmtbXML_ITENSITEM_COD_PROD: TStringField
      DisplayLabel = 'C'#243'd. Produto XML'
      FieldName = 'ITEM_COD_PROD'
    end
    object fdmtbXML_ITENSITEM_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o XML'
      FieldName = 'ITEM_DESCRICAO'
      Size = 80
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
    object fdmtbXML_ITENSITEM_VALOR_UNITARIO: TCurrencyField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'ITEM_VALOR_UNITARIO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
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
    object fdmtbXML_ITENSITEM_FCP_ST_RET_VALOR: TCurrencyField
      FieldName = 'ITEM_FCP_ST_RET_VALOR'
    end
    object fdmtbXML_ITENSITEM_FCP_ST_RET_ALIQ: TCurrencyField
      FieldName = 'ITEM_FCP_ST_RET_ALIQ'
    end
    object fdmtbXML_ITENSITEM_FCP_ST_RET_BC: TCurrencyField
      FieldName = 'ITEM_FCP_ST_RET_BC'
    end
    object fdmtbXML_ITENSITEM_VEIC_CILINDRADA: TStringField
      DisplayLabel = 'Cilindrada'
      FieldName = 'ITEM_VEIC_CILINDRADA'
      Size = 4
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
      FieldName = 'ITEM_ICMS_ORIGEM'
      Size = 1
    end
    object fdmtbXML_ITENSITEM_ICMS_CSOSN: TStringField
      FieldName = 'ITEM_ICMS_CSOSN'
      Size = 3
    end
    object fdmtbXML_ITENSITEM_ICMS_CST: TStringField
      FieldName = 'ITEM_ICMS_CST'
      Size = 3
    end
    object fdmtbXML_ITENSITEM_ICMS_BC: TCurrencyField
      FieldName = 'ITEM_ICMS_BC'
    end
    object fdqryXML_ITENSITEM_ICMS_RED_BC: TCurrencyField
      FieldName = 'ITEM_ICMS_RED_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbXML_ITENSITEM_ICMS_VALOR: TCurrencyField
      FieldName = 'ITEM_ICMS_VALOR'
    end
    object fdmtbXML_ITENSITEM_ICMS_ALIQ: TCurrencyField
      FieldName = 'ITEM_ICMS_ALIQ'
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
    object fdmtbXML_ITENSITEM_FCP_ICMS_ALIQ: TCurrencyField
      FieldName = 'ITEM_FCP_ICMS_ALIQ'
    end
    object fdmtbXML_ITENSITEM_FCP_ICMS_VALOR: TCurrencyField
      FieldName = 'ITEM_FCP_ICMS_VALOR'
    end
    object fdmtbXML_ITENSITEM_FCP_ICMS_BC: TCurrencyField
      FieldName = 'ITEM_FCP_ICMS_BC'
    end
    object fdmtbXML_ITENSITEM_FCP_ST_ALIQ: TCurrencyField
      FieldName = 'ITEM_FCP_ST_ALIQ'
    end
    object fdmtbXML_ITENSITEM_FCP_ST_VALOR: TCurrencyField
      FieldName = 'ITEM_FCP_ST_VALOR'
    end
    object fdmtbXML_ITENSITEM_FCP_ST_BC: TCurrencyField
      FieldName = 'ITEM_FCP_ST_BC'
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
  end
  object dsXML_ITENS: TDataSource
    DataSet = fdmtbXML_ITENS
    Left = 336
    Top = 448
  end
  object fdmtbXML_CABECALHO: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    Left = 464
    Top = 384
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
  end
  object dsXML_CABECALHO: TDataSource
    DataSet = fdmtbXML_CABECALHO
    Left = 464
    Top = 448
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
      '    tb_pagamento.pag_id_origem'
      'from tb_pagamento'
      ' '
      'where '
      '   ('
      '      (tb_pagamento.pag_empresa = :pag_empresa)'
      '   and '
      '      (tb_pagamento.pag_origem = '#39'NF.REC'#39')'
      '   and '
      '      (tb_pagamento.pag_id_origem = :nota_fiscal)'
      '   )'
      'order by tb_pagamento.pag_id')
    Left = 592
    Top = 115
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
  end
  object dsLISTA_PAGAMENTO: TDataSource
    DataSet = fdqryLISTA_PAGAMENTO
    Left = 592
    Top = 176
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
    Left = 592
    Top = 384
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
    Left = 592
    Top = 448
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
      '    tb_produto_custo.prdc_custo_prateleira,'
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
    Left = 600
    Top = 248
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
    object fdqryLISTA_PRODUTO_CUSTOPRDC_CUSTO_PRATELEIRA: TBCDField
      DisplayLabel = 'Custo Prateleira'
      FieldName = 'PRDC_CUSTO_PRATELEIRA'
      Origin = 'PRDC_CUSTO_PRATELEIRA'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
  end
  object dsLISTA_PRODUTO_CUSTO: TDataSource
    DataSet = fdqryLISTA_PRODUTO_CUSTO
    Left = 600
    Top = 304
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
      '    tb_produto_custo.prdc_custo_prateleira,'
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
    Left = 760
    Top = 248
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
    object fdqryTB_PRODUTO_CUSTOPRDC_CUSTO_PRATELEIRA: TBCDField
      DisplayLabel = 'Custo Prateleira'
      FieldName = 'PRDC_CUSTO_PRATELEIRA'
      Origin = 'PRDC_CUSTO_PRATELEIRA'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
  end
  object dsTB_PRODUTO_CUSTO: TDataSource
    DataSet = fdqryTB_PRODUTO_CUSTO
    Left = 760
    Top = 312
  end
  object fdmtbLISTAR_XMLS: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    Left = 752
    Top = 384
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
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'XML_DT_EMISSAO'
    end
  end
  object dsLISTAR_XMLS: TDataSource
    AutoEdit = False
    DataSet = fdmtbLISTAR_XMLS
    Left = 752
    Top = 448
  end
  object fdqryTB_NOTA_FISCAL_CONFIG: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalRecebida
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_config.nfc_empresa,'
      '    tb_nota_fiscal_config.nfc_obrigar_custos,'
      '    tb_nota_fiscal_config.nfc_conversao_unidade'
      'from tb_nota_fiscal_config'
      'where (tb_nota_fiscal_config.nfc_empresa = :nfc_empresa)')
    Left = 752
    Top = 116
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
  end
  object dsTB_NOTA_FISCAL_CONFIG: TDataSource
    DataSet = fdqryTB_NOTA_FISCAL_CONFIG
    Left = 752
    Top = 176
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
      
        '   left outer join tb_cliente on (tb_conhecimento_transp.cte_tom' +
        'ardor = tb_cliente.cli_id)'
      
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
    Left = 941
    Top = 120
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
    Left = 942
    Top = 176
  end
  object fdmtbNF_CAMPOS_PADRAO: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 944
    Top = 240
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
    Left = 944
    Top = 304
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
    Left = 280
    Top = 40
  end
  object fdqryLISTA_MOVIMENTO_CONTA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalRecebida
    SQL.Strings = (
      'select '
      '    tb_movimento_conta.mov_empresa,'
      '    tb_movimento_conta.mov_id,'
      '    tb_movimento_conta.mov_conta_debito,'
      '    tb_movimento_conta.mov_conta_credito,'
      '    tb_movimento_conta.mov_dt_emissao,'
      '    tb_movimento_conta.mov_valor,'
      '    tb_movimento_conta.mov_compensado,'
      '    tb_movimento_conta.mov_dt_compensado,'
      '    tb_movimento_conta.mov_dt_agendado,'
      '    tb_movimento_conta.mov_usuario,'
      '    tb_movimento_conta.mov_dt_lancamento,'
      '    tb_movimento_conta.mov_historico,'
      '    tb_movimento_conta.mov_observacao,'
      '    tb_movimento_conta.mov_status,'
      '    tb_movimento_conta.mov_origem,'
      '    tb_movimento_conta.mov_id_origem,'
      '    tb_usuario.usu_nome,'
      '    tb_plano_conta_debito.plc_codigo as plc_codigo_db,'
      '    tb_plano_conta_debito.plc_descricao as plc_descricao_db,'
      '    tb_plano_conta_credito.plc_codigo as plc_codigo_cr,'
      '    tb_plano_conta_credito.plc_descricao as plc_descricao_cr'
      'from tb_movimento_conta'
      
        '   left outer join tb_usuario on (tb_movimento_conta.mov_usuario' +
        ' = tb_usuario.usu_id)'
      
        '   left outer join tb_plano_conta tb_plano_conta_debito on (tb_m' +
        'ovimento_conta.mov_conta_debito = tb_plano_conta_debito.plc_id)'
      
        '   left outer join tb_plano_conta tb_plano_conta_credito on (tb_' +
        'movimento_conta.mov_conta_credito = tb_plano_conta_credito.plc_i' +
        'd)'
      'where'
      '   ('
      '     (tb_movimento_conta.mov_empresa = :mov_empresa)'
      '    and'
      '     (tb_movimento_conta.mov_origem = :mov_origem)'
      '    and'
      '     (tb_movimento_conta.mov_id_origem = :mov_id_origem)'
      '   '
      '   )'
      '   order by tb_movimento_conta.mov_id desc'
      '')
    Left = 944
    Top = 374
    ParamData = <
      item
        Name = 'MOV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MOV_ORIGEM'
        DataType = ftString
        ParamType = ptInput
        Size = 30
      end
      item
        Name = 'MOV_ID_ORIGEM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_MOVIMENTO_CONTAMOV_EMPRESA: TIntegerField
      FieldName = 'MOV_EMPRESA'
      Origin = 'MOV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'MOV_ID'
      Origin = 'MOV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_DT_EMISSAO: TDateField
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'MOV_DT_EMISSAO'
      Origin = 'MOV_DT_EMISSAO'
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'MOV_VALOR'
      Origin = 'MOV_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_COMPENSADO: TStringField
      DisplayLabel = 'Compensado'
      FieldName = 'MOV_COMPENSADO'
      Origin = 'MOV_COMPENSADO'
      Size = 1
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_DT_COMPENSADO: TDateField
      DisplayLabel = 'Dt. Compensa'#231#227'o'
      FieldName = 'MOV_DT_COMPENSADO'
      Origin = 'MOV_DT_COMPENSADO'
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_DT_AGENDADO: TDateField
      DisplayLabel = 'Dt. Agendamento'
      FieldName = 'MOV_DT_AGENDADO'
      Origin = 'MOV_DT_AGENDADO'
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'MOV_USUARIO'
      Origin = 'MOV_USUARIO'
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data hora lan'#231'amento'
      FieldName = 'MOV_DT_LANCAMENTO'
      Origin = 'MOV_DT_LANCAMENTO'
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_HISTORICO: TStringField
      DisplayLabel = 'Hist'#243'rico'
      FieldName = 'MOV_HISTORICO'
      Origin = 'MOV_HISTORICO'
      Size = 100
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_OBSERVACAO: TBlobField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'MOV_OBSERVACAO'
      Origin = 'MOV_OBSERVACAO'
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'MOV_STATUS'
      Origin = 'MOV_STATUS'
      Size = 1
    end
    object fdqryLISTA_MOVIMENTO_CONTAUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'MOV_ORIGEM'
      Origin = 'MOV_ORIGEM'
      Size = 30
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_ID_ORIGEM: TIntegerField
      DisplayLabel = 'C'#243'd. Origem'
      FieldName = 'MOV_ID_ORIGEM'
      Origin = 'MOV_ID_ORIGEM'
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_CONTA_DEBITO: TIntegerField
      DisplayLabel = 'Conta D'#233'bito'
      FieldName = 'MOV_CONTA_DEBITO'
      Origin = 'MOV_CONTA_DEBITO'
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_CONTA_CREDITO: TIntegerField
      DisplayLabel = 'Conta Cr'#233'dito'
      FieldName = 'MOV_CONTA_CREDITO'
      Origin = 'MOV_CONTA_CREDITO'
    end
    object fdqryLISTA_MOVIMENTO_CONTAPLC_CODIGO_DB: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'd. Conta D'#233'bito'
      FieldName = 'PLC_CODIGO_DB'
      Origin = 'PLC_CODIGO'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryLISTA_MOVIMENTO_CONTAPLC_DESCRICAO_DB: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Conta D'#233'bito'
      FieldName = 'PLC_DESCRICAO_DB'
      Origin = 'PLC_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_MOVIMENTO_CONTAPLC_CODIGO_CR: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'd. Conta Cr'#233'dito'
      FieldName = 'PLC_CODIGO_CR'
      Origin = 'PLC_CODIGO'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryLISTA_MOVIMENTO_CONTAPLC_DESCRICAO_CR: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Conta Cr'#233'dito'
      FieldName = 'PLC_DESCRICAO_CR'
      Origin = 'PLC_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dsLISTA_MOVIMENTO_CONTA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_MOVIMENTO_CONTA
    Left = 944
    Top = 419
  end
  object fdmtbCTE_REMETENTE: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    Left = 80
    Top = 512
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
    Top = 560
  end
  object fdmtbCTE_EXPEDIDOR: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    Left = 216
    Top = 512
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
    Left = 216
    Top = 560
  end
  object fdmtbCTE_RECEBEDOR: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    Left = 352
    Top = 512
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
    Left = 352
    Top = 560
  end
  object fdmtbCTE_DESTINATARIO: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    Left = 496
    Top = 512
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
    Left = 496
    Top = 561
  end
  object dsLISTA_RECEPCAO_COMPRA_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_RECEPCAO_COMPRA_ITEM
    Left = 672
    Top = 560
  end
  object fdqryLISTA_RECEPCAO_COMPRA_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalRecebida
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
      '    tb_pedido_compra_item.pdci_quantidade,'
      '    tb_pedido_compra_item.pdci_valor_unitario,'
      '    tb_pedido_compra_item.pdci_qtde_recebida'
      'from tb_recepcao_compra_item'
      
        '   left outer join tb_pedido_compra_item on (tb_recepcao_compra_' +
        'item.rcoi_empresa = tb_pedido_compra_item.pdci_empresa) and (tb_' +
        'recepcao_compra_item.rcoi_pedido_compra = tb_pedido_compra_item.' +
        'pdci_pedido_compra) and (tb_recepcao_compra_item.rcoi_seq_pedido' +
        ' = tb_pedido_compra_item.pdci_sequencia)'
      'where '
      '   ('
      '      (tb_recepcao_compra_item.rcoi_empresa = :rcoi_empresa)'
      '   and '
      
        '      (tb_recepcao_compra_item.rcoi_recepcao_compra = :rcoi_rece' +
        'pcao_compra)'
      '   )'
      'order by tb_recepcao_compra_item.rcoi_sequencia')
    Left = 672
    Top = 512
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
      DisplayLabel = 'Recep'#231#227'o '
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
  end
  object fdqryIMP_ETQ_MAT_PRIMA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalRecebida
    UpdateOptions.AssignedValues = [uvAutoCommitUpdates]
    SQL.Strings = (
      'select '
      '    tb_recepcao_compra_item.rcoi_empresa,'
      '    tb_recepcao_compra_item.rcoi_recepcao_compra,'
      '    tb_recepcao_compra_item.rcoi_sequencia,'
      '    tb_recepcao_compra_item.rcoi_produto,'
      '    tb_recepcao_compra_item.rcoi_descricao,'
      '    tb_recepcao_compra_item.rcoi_quantidade,'
      '    tb_recepcao_compra_item.rcoi_lote,'
      '    tb_recepcao_compra_item.rcoi_selecionado,'
      '    tb_recepcao_compra_item.rcoi_impressao,'
      '    tb_produto.prd_fator_volume,'
      '    tb_produto.prd_volume,'
      '    tb_recepcao_compra.rcom_nota_fiscal,'
      '    tb_recepcao_compra.rcom_fornecedor'
      'from tb_recepcao_compra_item'
      
        '   left outer join tb_recepcao_compra on (tb_recepcao_compra_ite' +
        'm.rcoi_empresa = tb_recepcao_compra.rcom_empresa) and (tb_recepc' +
        'ao_compra_item.rcoi_recepcao_compra = tb_recepcao_compra.rcom_id' +
        ')'
      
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
    Left = 904
    Top = 496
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
    object fdqryIMP_ETQ_MAT_PRIMARCOI_EMPRESA: TIntegerField
      FieldName = 'RCOI_EMPRESA'
      Origin = 'RCOI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_ETQ_MAT_PRIMARCOI_RECEPCAO_COMPRA: TIntegerField
      FieldName = 'RCOI_RECEPCAO_COMPRA'
      Origin = 'RCOI_RECEPCAO_COMPRA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_ETQ_MAT_PRIMARCOI_SEQUENCIA: TIntegerField
      FieldName = 'RCOI_SEQUENCIA'
      Origin = 'RCOI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_ETQ_MAT_PRIMARCOI_PRODUTO: TIntegerField
      FieldName = 'RCOI_PRODUTO'
      Origin = 'RCOI_PRODUTO'
    end
    object fdqryIMP_ETQ_MAT_PRIMARCOI_DESCRICAO: TStringField
      FieldName = 'RCOI_DESCRICAO'
      Origin = 'RCOI_DESCRICAO'
      Size = 100
    end
    object fdqryIMP_ETQ_MAT_PRIMARCOI_QUANTIDADE: TFMTBCDField
      FieldName = 'RCOI_QUANTIDADE'
      Origin = 'RCOI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryIMP_ETQ_MAT_PRIMARCOI_LOTE: TStringField
      FieldName = 'RCOI_LOTE'
      Origin = 'RCOI_LOTE'
    end
    object fdqryIMP_ETQ_MAT_PRIMARCOI_SELECIONADO: TStringField
      FieldName = 'RCOI_SELECIONADO'
      Origin = 'RCOI_SELECIONADO'
      Size = 1
    end
    object fdqryIMP_ETQ_MAT_PRIMARCOI_IMPRESSAO: TStringField
      FieldName = 'RCOI_IMPRESSAO'
      Origin = 'RCOI_IMPRESSAO'
      Size = 1
    end
    object fdqryIMP_ETQ_MAT_PRIMAPRD_FATOR_VOLUME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_FATOR_VOLUME'
      Origin = 'PRD_FATOR_VOLUME'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryIMP_ETQ_MAT_PRIMAPRD_VOLUME: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_VOLUME'
      Origin = 'PRD_VOLUME'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryIMP_ETQ_MAT_PRIMARCOM_NOTA_FISCAL: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'RCOM_NOTA_FISCAL'
      Origin = 'RCOM_NOTA_FISCAL'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryIMP_ETQ_MAT_PRIMARCOM_FORNECEDOR: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'RCOM_FORNECEDOR'
      Origin = 'RCOM_FORNECEDOR'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object dsImP_ETQ_MAT_PRIMA: TDataSource
    DataSet = fdqryIMP_ETQ_MAT_PRIMA
    Left = 904
    Top = 560
  end
  object ACBrETQ: TACBrETQ
    Unidade = etqMilimetros
    Porta = 'LPT1'
    Ativo = False
    Device.SendBytesCount = 300
    Device.SendBytesInterval = 300
    Device.HandShake = hsRTS_CTS
    Device.HardFlow = True
    Left = 360
    Top = 42
  end
end
