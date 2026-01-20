object DMSintegra: TDMSintegra
  Height = 488
  Width = 1127
  object fdtrnsSintegra: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 61
    Top = 32
  end
  object fdqryLISTA_NOTA_FISCAL: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSintegra
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_item.nfi_nota_fiscal,'
      '    tb_nota_fiscal_item.nfi_cfop,'
      
        '    case when (:pTipo = '#39'N'#39') then coalesce(tb_nota_fiscal_item.n' +
        'fi_icms_aliq, 0)'
      '         when (:pTipo = '#39'S'#39') then 0'
      '    end as nfi_icms_aliq,'
      '    tb_nota_fiscal.nf_entrada_saida,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_nota_fiscal.nf_modelo,'
      '    tb_nota_fiscal.nf_serie,'
      '    tb_nota_fiscal.nf_natureza_operacao,'
      '    tb_nota_fiscal.nf_cliente,'
      '    tb_nota_fiscal.nf_dt_emissao,'
      '    tb_nota_fiscal.nf_data_saida,'
      '    tb_nota_fiscal.nf_hora_saida,'
      '    tb_nota_fiscal.nf_fornecedor,'
      '    tb_cliente.cli_tipo_pessoa,'
      '    tb_fornecedor.for_tipo_pessoa,'
      '    tb_fornecedor.for_id,'
      '    tb_cliente.cli_id,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cliente.cli_ie_rg,'
      '    tb_fornecedor.for_cnpj_cpf,'
      '    tb_fornecedor.for_ie_rg,'
      '    tb_fornecedor.for_rsocial_nome,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_natureza_operacao.nop_destinatario_remetente,'
      '    tb_natureza_operacao.nop_emitir_receber,'
      '    tb_estado_cli.est_sigla est_sigla_cli,'
      '    tb_estado_for.est_sigla est_sigla_for,'
      '    tb_nota_fiscal.nf_status,'
      
        '    sum (coalesce(tb_nota_fiscal_item.nfi_valor_total,0)) as Val' +
        'or_total,'
      
        '    sum (coalesce(tb_nota_fiscal_item.nfi_valor_sub_total,0)) as' +
        ' Valor_Sub_total,'
      
        '    sum (coalesce(tb_nota_fiscal_item.nfi_icms_valor,0)+coalesce' +
        '(tb_nota_fiscal_item.nfi_fcp_icms_valor,0)) as Valor_icms,'
      
        '    sum (coalesce(tb_nota_fiscal_item.nfi_icms_bc,0)+coalesce(tb' +
        '_nota_fiscal_item.nfi_fcp_icms_bc,0)) as Valor_bc_icms,'
      
        '    sum (coalesce(tb_nota_fiscal_item.nfi_icms_st_valor,0)+coale' +
        'sce(tb_nota_fiscal_item.nfi_fcp_st_valor,0)) as Valor_ST,'
      
        '    sum (coalesce(tb_nota_fiscal_item.nfi_valor_despesas,0)) as ' +
        'Valor_Despesas,'
      
        '    sum (coalesce(tb_nota_fiscal_item.nfi_valor_desconto,0)) as ' +
        'Valor_Desconto,'
      
        '    sum (coalesce(tb_nota_fiscal_item.nfi_valor_frete,0)) as Val' +
        'or_Frete,'
      
        '    sum (coalesce(tb_nota_fiscal_item.nfi_valor_seguro,0)) as Va' +
        'lor_Seguro,'
      
        '    sum (coalesce(tb_nota_fiscal_item.nfi_ipi_valor,0)) as Valor' +
        '_IPI'
      'from tb_nota_fiscal_item'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_em' +
        'presa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_' +
        'nota_fiscal = tb_nota_fiscal.nf_id)'
      
        '   left outer join tb_fornecedor on (tb_nota_fiscal.nf_empresa =' +
        ' tb_fornecedor.for_empresa) and (tb_nota_fiscal.nf_fornecedor = ' +
        'tb_fornecedor.for_id)   '
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_em' +
        'presa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf' +
        '_natureza_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_cidade tb_cidade_for on (tb_fornecedor.for' +
        '_cidade = tb_cidade_for.cid_id)'
      
        '   left outer join tb_estado tb_estado_for on (tb_cidade_for.cid' +
        '_estado = tb_estado_for.est_id)'
      
        '   left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb' +
        '_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_client' +
        'e.cli_id)'
      
        '   left outer join tb_cidade tb_cidade_cli on (tb_cliente.cli_ci' +
        'dade = tb_cidade_cli.cid_id)'
      
        '   left outer join tb_estado tb_estado_cli on (tb_cidade_cli.cid' +
        '_estado = tb_estado_cli.est_id)   '
      
        '   left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empr' +
        'esa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id ' +
        '= tb_nota_fiscal_nfe.nfe_notafiscal)'
      'where '
      '   ('
      '      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)'
      '   and '
      
        '      (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :d' +
        'ata_final)'
      '   and '
      
        '      ((tb_nota_fiscal.nf_modelo = '#39'55'#39') or (tb_nota_fiscal.nf_m' +
        'odelo = '#39'01'#39') or (tb_nota_fiscal.nf_modelo = '#39'04'#39') or (tb_nota_f' +
        'iscal.nf_modelo = '#39'06'#39') or (tb_nota_fiscal.nf_modelo = '#39'22'#39') or ' +
        '(tb_nota_fiscal.nf_modelo = '#39'29'#39'))'
      '   and '
      '      ('
      '         ('
      '            (tb_natureza_operacao.nop_emitir_receber = '#39'E'#39')'
      '         and '
      '            ('
      '               (tb_nota_fiscal.nf_status = '#39'T'#39')'
      '            or '
      '               (tb_nota_fiscal.nf_status = '#39'E'#39')'
      '            or '
      '               (tb_nota_fiscal.nf_status = '#39'C'#39')'
      '            or'
      '               (tb_nota_fiscal_nfe.nfe_forma_emissao = 9)'
      '            )'
      '         )'
      '      or '
      '         (tb_natureza_operacao.nop_emitir_receber = '#39'R'#39')'
      '      )   '
      '   )'
      '   group by tb_nota_fiscal_item.nfi_nota_fiscal, '
      '    tb_nota_fiscal_item.nfi_cfop, '
      '    nfi_icms_aliq,'
      '    tb_nota_fiscal.nf_entrada_saida,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_nota_fiscal.nf_modelo,'
      '    tb_nota_fiscal.nf_serie,'
      '    tb_nota_fiscal.nf_natureza_operacao,'
      '    tb_nota_fiscal.nf_cliente,'
      '    tb_nota_fiscal.nf_dt_emissao,'
      '    tb_nota_fiscal.nf_data_saida,'
      '    tb_nota_fiscal.nf_hora_saida,'
      '    tb_nota_fiscal.nf_fornecedor,'
      '    tb_cliente.cli_tipo_pessoa,'
      '    tb_fornecedor.for_tipo_pessoa,'
      '    tb_fornecedor.for_id,'
      '    tb_cliente.cli_id,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cliente.cli_ie_rg,'
      '    tb_fornecedor.for_cnpj_cpf,'
      '    tb_fornecedor.for_ie_rg,'
      '    tb_fornecedor.for_rsocial_nome,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_natureza_operacao.nop_destinatario_remetente,'
      '    tb_natureza_operacao.nop_emitir_receber,'
      '    est_sigla_cli,'
      '    est_sigla_for,'
      '    tb_nota_fiscal.nf_status')
    Left = 336
    Top = 32
    ParamData = <
      item
        Name = 'PTIPO'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 1
        Value = Null
      end
      item
        Name = 'NFI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_NOTA_FISCALNFI_NOTA_FISCAL: TIntegerField
      FieldName = 'NFI_NOTA_FISCAL'
      Origin = 'NFI_NOTA_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_FISCALNFI_CFOP: TStringField
      FieldName = 'NFI_CFOP'
      Origin = 'NFI_CFOP'
      Size = 4
    end
    object fdqryLISTA_NOTA_FISCALNF_ENTRADA_SAIDA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_ENTRADA_SAIDA'
      Origin = 'NF_ENTRADA_SAIDA'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCALNF_NUMERO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCALNF_MODELO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_SERIE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCALNF_NATUREZA_OPERACAO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_NATUREZA_OPERACAO'
      Origin = 'NF_NATUREZA_OPERACAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCALNF_CLIENTE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_CLIENTE'
      Origin = 'NF_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCALNF_DT_EMISSAO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCALNF_DATA_SAIDA: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCALNF_HORA_SAIDA: TTimeField
      AutoGenerateValue = arDefault
      FieldName = 'NF_HORA_SAIDA'
      Origin = 'NF_HORA_SAIDA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCALNF_FORNECEDOR: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_FORNECEDOR'
      Origin = 'NF_FORNECEDOR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCALCLI_TIPO_PESSOA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TIPO_PESSOA'
      Origin = 'CLI_TIPO_PESSOA'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCALFOR_TIPO_PESSOA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FOR_TIPO_PESSOA'
      Origin = 'FOR_TIPO_PESSOA'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCALFOR_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'FOR_ID'
      Origin = 'FOR_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCALCLI_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ID'
      Origin = 'CLI_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCALCLI_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryLISTA_NOTA_FISCALCLI_IE_RG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_IE_RG'
      Origin = 'CLI_IE_RG'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryLISTA_NOTA_FISCALFOR_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FOR_CNPJ_CPF'
      Origin = 'FOR_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryLISTA_NOTA_FISCALFOR_IE_RG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FOR_IE_RG'
      Origin = 'FOR_IE_RG'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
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
    object fdqryLISTA_NOTA_FISCALNOP_DESTINATARIO_REMETENTE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOP_DESTINATARIO_REMETENTE'
      Origin = 'NOP_DESTINATARIO_REMETENTE'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCALNOP_EMITIR_RECEBER: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOP_EMITIR_RECEBER'
      Origin = 'NOP_EMITIR_RECEBER'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCALEST_SIGLA_CLI: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA_CLI'
      Origin = 'EST_SIGLA_CLI'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALEST_SIGLA_FOR: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA_FOR'
      Origin = 'EST_SIGLA_FOR'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_STATUS'
      Origin = 'NF_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCALVALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_TOTAL'
      Origin = 'VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCALVALOR_SUB_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_SUB_TOTAL'
      Origin = 'VALOR_SUB_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCALVALOR_ICMS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_ICMS'
      Origin = 'VALOR_ICMS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALVALOR_BC_ICMS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_BC_ICMS'
      Origin = 'VALOR_BC_ICMS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALVALOR_ST: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_ST'
      Origin = 'VALOR_ST'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALVALOR_DESPESAS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_DESPESAS'
      Origin = 'VALOR_DESPESAS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCALVALOR_DESCONTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_DESCONTO'
      Origin = 'VALOR_DESCONTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCALVALOR_FRETE: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_FRETE'
      Origin = 'VALOR_FRETE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALVALOR_SEGURO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_SEGURO'
      Origin = 'VALOR_SEGURO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALVALOR_IPI: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_IPI'
      Origin = 'VALOR_IPI'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNFI_ICMS_ALIQ: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_ICMS_ALIQ'
      Origin = 'NFI_ICMS_ALIQ'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryLISTA_NOTA_FISCAL_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSintegra
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_item.nfi_empresa,'
      '    tb_nota_fiscal_item.nfi_nota_fiscal,'
      '    tb_nota_fiscal_item.nfi_sequencia,'
      '    tb_nota_fiscal_item.nfi_produto,'
      '    tb_nota_fiscal_item.nfi_descricao,'
      '    tb_nota_fiscal_item.nfi_ncm,'
      '    tb_nota_fiscal_item.nfi_cfop,'
      '    tb_nota_fiscal_item.nfi_unidade,'
      '    tb_nota_fiscal_item.nfi_quantidade,'
      '    tb_nota_fiscal_item.nfi_qtde_estoque,'
      '    tb_nota_fiscal_item.nfi_valor_unitario,'
      '    tb_nota_fiscal_item.nfi_valor_desconto,'
      '    tb_nota_fiscal_item.nfi_valor_seguro,'
      '    tb_nota_fiscal_item.nfi_valor_frete,'
      '    tb_nota_fiscal_item.nfi_valor_despesas,'
      '    tb_nota_fiscal_item.nfi_valor_total,'
      '    tb_nota_fiscal_item.nfi_valor_sub_total,'
      '    tb_nota_fiscal_item.nfi_icms_origem,'
      
        '    coalesce(tb_nota_fiscal_item.nfi_icms_csosn, 0) as nfi_icms_' +
        'csosn,'
      '    tb_nota_fiscal_item.nfi_icms_cst,'
      
        '    (coalesce(tb_nota_fiscal_item.nfi_icms_bc, 0) + coalesce(tb_' +
        'nota_fiscal_item.nfi_fcp_icms_bc, 0)) as nfi_icms_bc,'
      
        '    (coalesce(tb_nota_fiscal_item.nfi_icms_valor, 0) + coalesce(' +
        'tb_nota_fiscal_item.nfi_fcp_icms_valor, 0)) as nfi_icms_valor,'
      
        '    case :pTipo when '#39'N'#39' then coalesce(tb_nota_fiscal_item.nfi_i' +
        'cms_aliq, 0)'
      '                when '#39'S'#39' then 0'
      '    end as nfi_icms_aliq,'
      
        '    coalesce(tb_nota_fiscal_item.nfi_icms_cred_aliq, 0) as nfi_i' +
        'cms_cred_aliq,'
      
        '    coalesce(tb_nota_fiscal_item.nfi_icms_cred_valor, 0) as nfi_' +
        'icms_cred_valor,'
      
        '    (coalesce(tb_nota_fiscal_item.nfi_icms_st_bc, 0) + coalesce(' +
        'tb_nota_fiscal_item.nfi_fcp_st_bc, 0)) as nfi_icms_st_bc,'
      
        '    (coalesce(tb_nota_fiscal_item.nfi_icms_st_valor, 0) + coales' +
        'ce(tb_nota_fiscal_item.nfi_fcp_st_valor, 0)) as nfi_icms_st_valo' +
        'r,'
      '    tb_nota_fiscal_item.nfi_icms_st_aliq,'
      '    tb_nota_fiscal_item.nfi_ipi_cst,'
      '    tb_nota_fiscal_item.nfi_ipi_valor,'
      '    tb_nota_fiscal_item.nfi_ipi_aliq,'
      '    tb_nota_fiscal_item.nfi_tipo_produto,'
      '    tb_natureza_operacao.nop_cfop,'
      '    tb_natureza_operacao.nop_emitir_receber,'
      '    tb_natureza_operacao.nop_destinatario_remetente,'
      '    tb_natureza_operacao.nop_id,'
      '    tb_fornecedor.for_id,'
      '    tb_fornecedor.for_cnpj_cpf,'
      '    tb_fornecedor.for_ie_rg,'
      '    tb_cliente.cli_id,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cliente.cli_ie_rg,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_nota_fiscal.nf_modelo,'
      '    tb_nota_fiscal.nf_serie,'
      '    tb_nota_fiscal.nf_entrada_saida,'
      '    tb_nota_fiscal_item_veic.nfiv_tipo_operacao,'
      '    tb_nota_fiscal_item_veic.nfiv_chassi,'
      '    tb_nota_fiscal_item_veic.nfiv_sequencia'
      'from tb_nota_fiscal_item'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_em' +
        'presa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_' +
        'nota_fiscal = tb_nota_fiscal.nf_id)'
      
        '   left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb' +
        '_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_client' +
        'e.cli_id)'
      
        '   left outer join tb_fornecedor on (tb_nota_fiscal.nf_empresa =' +
        ' tb_fornecedor.for_empresa) and (tb_nota_fiscal.nf_fornecedor = ' +
        'tb_fornecedor.for_id)'
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_em' +
        'presa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf' +
        '_natureza_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_nota_fiscal_item_veic on (tb_nota_fiscal_i' +
        'tem.nfi_empresa = tb_nota_fiscal_item_veic.nfiv_empresa) and '
      
        '                                              (tb_nota_fiscal_it' +
        'em.nfi_nota_fiscal = tb_nota_fiscal_item_veic.nfiv_nota_fiscal) ' +
        'and '
      
        '                                              (tb_nota_fiscal_it' +
        'em.nfi_sequencia = tb_nota_fiscal_item_veic.nfiv_sequencia)'
      'where '
      '   ('
      '      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)'
      '   and '
      
        '      (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :d' +
        'ata_final)'
      '   and '
      
        '      ((tb_nota_fiscal.nf_modelo = '#39'55'#39') or (tb_nota_fiscal.nf_m' +
        'odelo = '#39'01'#39') or (tb_nota_fiscal.nf_modelo = '#39'04'#39') or (tb_nota_f' +
        'iscal.nf_modelo = '#39'06'#39') or (tb_nota_fiscal.nf_modelo = '#39'22'#39') or ' +
        '(tb_nota_fiscal.nf_modelo = '#39'29'#39'))'
      '   and'
      '      ( '
      
        '        (tb_natureza_operacao.nop_emitir_receber = '#39'E'#39') and ((tb' +
        '_nota_fiscal.nf_status = '#39'T'#39') or (tb_nota_fiscal.nf_status = '#39'E'#39 +
        ')) '
      '        or'
      '        (tb_natureza_operacao.nop_emitir_receber = '#39'R'#39')'
      '      )'
      '   )'
      
        '   order by tb_nota_fiscal.nf_dt_emissao, tb_nota_fiscal_item.nf' +
        'i_nota_fiscal, tb_nota_fiscal_item.nfi_sequencia')
    Left = 336
    Top = 80
    ParamData = <
      item
        Name = 'PTIPO'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 1
        Value = Null
      end
      item
        Name = 'NFI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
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
      FieldName = 'NFI_SEQUENCIA'
      Origin = 'NFI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PRODUTO: TIntegerField
      FieldName = 'NFI_PRODUTO'
      Origin = 'NFI_PRODUTO'
      Required = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_DESCRICAO: TStringField
      FieldName = 'NFI_DESCRICAO'
      Origin = 'NFI_DESCRICAO'
      Size = 120
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_NCM: TStringField
      FieldName = 'NFI_NCM'
      Origin = 'NFI_NCM'
      Size = 8
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CFOP: TStringField
      FieldName = 'NFI_CFOP'
      Origin = 'NFI_CFOP'
      Size = 4
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_UNIDADE: TStringField
      FieldName = 'NFI_UNIDADE'
      Origin = 'NFI_UNIDADE'
      Size = 4
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_QUANTIDADE: TFMTBCDField
      FieldName = 'NFI_QUANTIDADE'
      Origin = 'NFI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE: TFMTBCDField
      FieldName = 'NFI_QTDE_ESTOQUE'
      Origin = 'NFI_QTDE_ESTOQUE'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO: TFMTBCDField
      FieldName = 'NFI_VALOR_UNITARIO'
      Origin = 'NFI_VALOR_UNITARIO'
      Precision = 18
      Size = 10
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO: TBCDField
      FieldName = 'NFI_VALOR_DESCONTO'
      Origin = 'NFI_VALOR_DESCONTO'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_SEGURO: TBCDField
      FieldName = 'NFI_VALOR_SEGURO'
      Origin = 'NFI_VALOR_SEGURO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_FRETE: TBCDField
      FieldName = 'NFI_VALOR_FRETE'
      Origin = 'NFI_VALOR_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS: TBCDField
      FieldName = 'NFI_VALOR_DESPESAS'
      Origin = 'NFI_VALOR_DESPESAS'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL: TBCDField
      FieldName = 'NFI_VALOR_TOTAL'
      Origin = 'NFI_VALOR_TOTAL'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL: TBCDField
      FieldName = 'NFI_VALOR_SUB_TOTAL'
      Origin = 'NFI_VALOR_SUB_TOTAL'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ORIGEM: TStringField
      FieldName = 'NFI_ICMS_ORIGEM'
      Origin = 'NFI_ICMS_ORIGEM'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_ICMS_CSOSN'
      Origin = 'NFI_ICMS_CSOSN'
      ProviderFlags = []
      ReadOnly = True
      Size = 11
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CST: TStringField
      FieldName = 'NFI_ICMS_CST'
      Origin = 'NFI_ICMS_CST'
      Size = 3
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_BC: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_ICMS_BC'
      Origin = 'NFI_ICMS_BC'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_ICMS_VALOR'
      Origin = 'NFI_ICMS_VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_ICMS_ALIQ'
      Origin = 'NFI_ICMS_ALIQ'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CRED_ALIQ: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_ICMS_CRED_ALIQ'
      Origin = 'NFI_ICMS_CRED_ALIQ'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CRED_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_ICMS_CRED_VALOR'
      Origin = 'NFI_ICMS_CRED_VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_ICMS_ST_BC'
      Origin = 'NFI_ICMS_ST_BC'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_ICMS_ST_VALOR'
      Origin = 'NFI_ICMS_ST_VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_ALIQ: TBCDField
      FieldName = 'NFI_ICMS_ST_ALIQ'
      Origin = 'NFI_ICMS_ST_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_CST: TStringField
      FieldName = 'NFI_IPI_CST'
      Origin = 'NFI_IPI_CST'
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_VALOR: TBCDField
      FieldName = 'NFI_IPI_VALOR'
      Origin = 'NFI_IPI_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_ALIQ: TBCDField
      FieldName = 'NFI_IPI_ALIQ'
      Origin = 'NFI_IPI_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNOP_CFOP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOP_CFOP'
      Origin = 'NOP_CFOP'
      ProviderFlags = []
      ReadOnly = True
      Size = 4
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNOP_EMITIR_RECEBER: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOP_EMITIR_RECEBER'
      Origin = 'NOP_EMITIR_RECEBER'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNOP_DESTINATARIO_REMETENTE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOP_DESTINATARIO_REMETENTE'
      Origin = 'NOP_DESTINATARIO_REMETENTE'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNOP_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NOP_ID'
      Origin = 'NOP_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMFOR_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'FOR_ID'
      Origin = 'FOR_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMFOR_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FOR_CNPJ_CPF'
      Origin = 'FOR_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMFOR_IE_RG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FOR_IE_RG'
      Origin = 'FOR_IE_RG'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMCLI_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ID'
      Origin = 'CLI_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMCLI_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMCLI_IE_RG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_IE_RG'
      Origin = 'CLI_IE_RG'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNF_NUMERO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNF_MODELO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNF_SERIE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNF_ENTRADA_SAIDA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_ENTRADA_SAIDA'
      Origin = 'NF_ENTRADA_SAIDA'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO: TStringField
      FieldName = 'NFI_TIPO_PRODUTO'
      Origin = 'NFI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIV_TIPO_OPERACAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_TIPO_OPERACAO'
      Origin = 'NFIV_TIPO_OPERACAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIV_CHASSI: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_CHASSI'
      Origin = 'NFIV_CHASSI'
      ProviderFlags = []
      ReadOnly = True
      Size = 17
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFIV_SEQUENCIA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_SEQUENCIA'
      Origin = 'NFIV_SEQUENCIA'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object fdqryLISTA_PRODUTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSintegra
    SQL.Strings = (
      'select'
      '    p.prd_empresa,'
      '    p.prd_id,'
      '    p.prd_descricao,'
      '    p.prd_un_venda,'
      '    pcb.prdc_cod_barras,'
      '    n.ncm_codigo'
      'from tb_produto p'
      'left join tb_prod_codigo_barras pcb'
      '       on pcb.prdc_empresa = p.prd_empresa'
      '      and pcb.prdc_produto = p.prd_id'
      'left join tb_produto_tributo pt'
      '       on pt.prdt_empresa = p.prd_empresa'
      '      and pt.prdt_produto = p.prd_id'
      'left join tb_ncm n'
      '       on n.ncm_codigo = p.prd_ncm'
      'where'
      '    p.prd_empresa = :prd_empresa'
      'and'
      '('
      '    /* NF-e / NF */'
      '    exists ('
      '        select 1'
      '        from tb_nota_fiscal_item nfi'
      '        join tb_nota_fiscal nf'
      '             on nf.nf_empresa = nfi.nfi_empresa'
      '            and nf.nf_id = nfi.nfi_nota_fiscal'
      '        left join tb_natureza_operacao nop'
      '             on nop.nop_empresa = nf.nf_empresa'
      '            and nop.nop_id = nf.nf_natureza_operacao'
      '        left join tb_nota_fiscal_nfe nfe'
      '             on nfe.nfe_empresa = nf.nf_empresa'
      '            and nfe.nfe_notafiscal = nf.nf_id'
      '        where'
      '            nfi.nfi_empresa = p.prd_empresa'
      '        and nfi.nfi_produto = p.prd_id'
      '        and nf.nf_dt_emissao between :datainicial and :datafinal'
      '        and nf.nf_status <> '#39'C'#39
      '        and nf.nf_modelo in ('#39'55'#39','#39'01'#39','#39'04'#39','#39'06'#39','#39'22'#39','#39'29'#39','#39'65'#39')'
      '        and ('
      '                (nop.nop_emitir_receber = '#39'E'#39
      '                 and nf.nf_status in ('#39'T'#39','#39'E'#39','#39'C'#39'))'
      '             or (nop.nop_emitir_receber = '#39'R'#39')'
      '             or (nfe.nfe_forma_emissao = 9)'
      '            )'
      '    )'
      ''
      '    /* NFC-e */'
      '    or exists ('
      '        select 1'
      '        from tb_nota_fiscal_consumidor_item nfci'
      '        join tb_nota_fiscal_consumidor nfc'
      '             on nfc.nfc_empresa = nfci.nfci_empresa'
      '            and nfc.nfc_id = nfci.nfci_numero_nota'
      '        where'
      '            nfci.nfci_empresa = p.prd_empresa'
      '        and nfci.nfci_produto = p.prd_id'
      '        and nfc.nfc_dt_venda between :datainicial and :datafinal'
      '    )'
      ')'
      'order by p.prd_id;'
      '')
    Left = 540
    Top = 32
    ParamData = <
      item
        Name = 'PRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATAINICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATAFINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_PRODUTOPRD_EMPRESA: TIntegerField
      FieldName = 'PRD_EMPRESA'
      Origin = 'PRD_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTOPRD_ID: TIntegerField
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTOPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_PRODUTOPRD_UN_VENDA: TStringField
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 3
    end
    object fdqryLISTA_PRODUTOPRDC_COD_BARRAS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDC_COD_BARRAS'
      Origin = 'PRDC_COD_BARRAS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PRODUTONCM_CODIGO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NCM_CODIGO'
      Origin = 'NCM_CODIGO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
  end
  object ACBrSintegra: TACBrSintegra
    VersaoValidador = vv524
    Informa88SME = False
    Informa88SMS = False
    Informa88EAN = True
    Informa88C = False
    InformaSapiMG = False
    Left = 176
    Top = 32
  end
  object fdqryLISTA_NOTA_FISCAL_ITEM_VEIC: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSintegra
    SQL.Strings = (
      'select '
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_fornecedor.for_cnpj_cpf,'
      '    tb_nota_fiscal_item_veic.nfiv_sequencia,'
      '    tb_nota_fiscal.nf_modelo,'
      '    tb_nota_fiscal.nf_serie,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_nota_fiscal_item.nfi_cfop,'
      '    tb_nota_fiscal_item.nfi_icms_cst,'
      '    tb_nota_fiscal_item.nfi_icms_csosn,'
      '    tb_nota_fiscal_item.nfi_icms_origem,'
      '    tb_nota_fiscal_item.nfi_produto,'
      '    tb_nota_fiscal_item_veic.nfiv_tipo_operacao,'
      '    tb_nota_fiscal_item_veic.nfiv_chassi,'
      '    tb_nota_fiscal_item.nfi_ipi_aliq,'
      '    tb_nota_fiscal_item.nfi_tipo_produto,'
      '    tb_natureza_operacao.nop_destinatario_remetente,'
      '    tb_nota_fiscal_item.nfi_nota_fiscal'
      'from tb_nota_fiscal_item'
      
        '   left outer join tb_nota_fiscal_item_veic on (tb_nota_fiscal_i' +
        'tem.nfi_empresa = tb_nota_fiscal_item_veic.nfiv_empresa) and (tb' +
        '_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal_item_veic.nfi' +
        'v_nota_fiscal) and (tb_nota_fiscal_item.nfi_sequencia = tb_nota_' +
        'fiscal_item_veic.nfiv_sequencia)'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_em' +
        'presa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_' +
        'nota_fiscal = tb_nota_fiscal.nf_id)'
      
        '   left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb' +
        '_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_client' +
        'e.cli_id)'
      
        '   left outer join tb_fornecedor on (tb_nota_fiscal.nf_empresa =' +
        ' tb_fornecedor.for_empresa) and (tb_nota_fiscal.nf_fornecedor = ' +
        'tb_fornecedor.for_id)'
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_em' +
        'presa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf' +
        '_natureza_operacao = tb_natureza_operacao.nop_id)'
      'where '
      '   ('
      '      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)'
      '   and '
      '      (tb_nota_fiscal_item.nfi_produto = :nfi_produto)'
      '   and '
      '      (tb_nota_fiscal.nf_id = :nfi_nota)'
      '   and'
      
        '      ((tb_nota_fiscal.nf_modelo = '#39'55'#39') or (tb_nota_fiscal.nf_m' +
        'odelo = '#39'01'#39'))'
      '   and'
      '     ( '
      
        '        (tb_natureza_operacao.nop_emitir_receber = '#39'E'#39') and ((tb' +
        '_nota_fiscal.nf_status = '#39'T'#39') or (tb_nota_fiscal.nf_status = '#39'E'#39 +
        ') or (tb_nota_fiscal.nf_status = '#39'C'#39')) '
      '        or'
      '        (tb_natureza_operacao.nop_emitir_receber = '#39'R'#39')'
      '      )'
      '   )')
    Left = 540
    Top = 80
    ParamData = <
      item
        Name = 'NFI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFI_PRODUTO'
        ParamType = ptInput
      end
      item
        Name = 'NFI_NOTA'
        ParamType = ptInput
      end>
    object fdqryLISTA_NOTA_FISCAL_ITEM_VEICCLI_CNPJ_CPF: TStringField
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      Size = 14
    end
    object fdqryLISTA_NOTA_FISCAL_ITEM_VEICFOR_CNPJ_CPF: TStringField
      FieldName = 'FOR_CNPJ_CPF'
      Origin = 'FOR_CNPJ_CPF'
      Size = 14
    end
    object fdqryLISTA_NOTA_FISCAL_ITEM_VEICNFIV_SEQUENCIA: TIntegerField
      FieldName = 'NFIV_SEQUENCIA'
      Origin = 'NFIV_SEQUENCIA'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEM_VEICNF_MODELO: TStringField
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEM_VEICNF_SERIE: TIntegerField
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEM_VEICNF_NUMERO: TIntegerField
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEM_VEICNFI_CFOP: TStringField
      FieldName = 'NFI_CFOP'
      Origin = 'NFI_CFOP'
      Size = 4
    end
    object fdqryLISTA_NOTA_FISCAL_ITEM_VEICNFI_PRODUTO: TIntegerField
      FieldName = 'NFI_PRODUTO'
      Origin = 'NFI_PRODUTO'
      Required = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEM_VEICNFIV_TIPO_OPERACAO: TStringField
      FieldName = 'NFIV_TIPO_OPERACAO'
      Origin = 'NFIV_TIPO_OPERACAO'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEM_VEICNFIV_CHASSI: TStringField
      FieldName = 'NFIV_CHASSI'
      Origin = 'NFIV_CHASSI'
      Size = 17
    end
    object fdqryLISTA_NOTA_FISCAL_ITEM_VEICNFI_TIPO_PRODUTO: TStringField
      FieldName = 'NFI_TIPO_PRODUTO'
      Origin = 'NFI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEM_VEICNFI_NOTA_FISCAL: TIntegerField
      FieldName = 'NFI_NOTA_FISCAL'
      Origin = 'NFI_NOTA_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEM_VEICNOP_DESTINATARIO_REMETENTE: TStringField
      FieldName = 'NOP_DESTINATARIO_REMETENTE'
      Origin = 'NOP_DESTINATARIO_REMETENTE'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEM_VEICNFI_ICMS_CST: TStringField
      FieldName = 'NFI_ICMS_CST'
      Origin = 'NFI_ICMS_CST'
      Size = 3
    end
    object fdqryLISTA_NOTA_FISCAL_ITEM_VEICNFI_IPI_ALIQ: TBCDField
      FieldName = 'NFI_IPI_ALIQ'
      Origin = 'NFI_IPI_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEM_VEICNFI_ICMS_CSOSN: TStringField
      FieldName = 'NFI_ICMS_CSOSN'
      Origin = 'NFI_ICMS_CSOSN'
      Size = 4
    end
    object fdqryLISTA_NOTA_FISCAL_ITEM_VEICNFI_ICMS_ORIGEM: TStringField
      FieldName = 'NFI_ICMS_ORIGEM'
      Origin = 'NFI_ICMS_ORIGEM'
      Size = 1
    end
  end
  object fdqryLISTA_SINTEGRA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSintegra
    SQL.Strings = (
      'select '
      '    tb_sintegra.sin_empresa,'
      '    tb_sintegra.sin_mes,'
      '    tb_sintegra.sin_ano,'
      '    tb_sintegra.sin_dt_geracao,'
      '    tb_sintegra.sin_dt_lancamento,'
      '    tb_sintegra.sin_dt_inicio,'
      '    tb_sintegra.sin_dt_fim,'
      '    tb_sintegra.sin_caminho_arquivo,'
      '    tb_sintegra.sin_usuario,'
      '    tb_usuario.usu_nome'
      'from tb_sintegra'
      
        '   left outer join tb_usuario on (tb_sintegra.sin_usuario = tb_u' +
        'suario.usu_id)'
      'where '
      '   ('
      '      (tb_sintegra.sin_empresa = :sin_empresa)'
      '   )'
      'order by tb_sintegra.sin_ano desc, tb_sintegra.sin_mes desc')
    Left = 61
    Top = 88
    ParamData = <
      item
        Name = 'SIN_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_SINTEGRASIN_EMPRESA: TIntegerField
      FieldName = 'SIN_EMPRESA'
      Origin = 'SIN_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_SINTEGRASIN_MES: TIntegerField
      DisplayLabel = 'M'#234's'
      FieldName = 'SIN_MES'
      Origin = 'SIN_MES'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_SINTEGRASIN_ANO: TIntegerField
      DisplayLabel = 'Ano'
      FieldName = 'SIN_ANO'
      Origin = 'SIN_ANO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_SINTEGRASIN_DT_GERACAO: TDateField
      DisplayLabel = 'Dt. Gera'#231#227'o'
      FieldName = 'SIN_DT_GERACAO'
      Origin = 'SIN_DT_GERACAO'
    end
    object fdqryLISTA_SINTEGRASIN_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e Hora Lan'#231'amento'
      FieldName = 'SIN_DT_LANCAMENTO'
      Origin = 'SIN_DT_LANCAMENTO'
    end
    object fdqryLISTA_SINTEGRASIN_DT_INICIO: TDateField
      DisplayLabel = 'Dt. Inicio'
      FieldName = 'SIN_DT_INICIO'
      Origin = 'SIN_DT_INICIO'
    end
    object fdqryLISTA_SINTEGRASIN_DT_FIM: TDateField
      DisplayLabel = 'Dt. Final'
      FieldName = 'SIN_DT_FIM'
      Origin = 'SIN_DT_FIM'
    end
    object fdqryLISTA_SINTEGRASIN_CAMINHO_ARQUIVO: TStringField
      DisplayLabel = 'Caminho Arquivo'
      FieldName = 'SIN_CAMINHO_ARQUIVO'
      Origin = 'SIN_CAMINHO_ARQUIVO'
      Size = 200
    end
    object fdqryLISTA_SINTEGRASIN_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'SIN_USUARIO'
      Origin = 'SIN_USUARIO'
    end
    object fdqryLISTA_SINTEGRAUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dsLISTA_SINTEGRA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_SINTEGRA
    Left = 61
    Top = 143
  end
  object fdqryTB_SINTEGRA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSintegra
    SQL.Strings = (
      'select '
      '    tb_sintegra.sin_empresa,'
      '    tb_sintegra.sin_mes,'
      '    tb_sintegra.sin_ano,'
      '    tb_sintegra.sin_dt_geracao,'
      '    tb_sintegra.sin_dt_lancamento,'
      '    tb_sintegra.sin_dt_inicio,'
      '    tb_sintegra.sin_dt_fim,'
      '    tb_sintegra.sin_caminho_arquivo,'
      '    tb_sintegra.sin_cod_inventario,'
      '    tb_sintegra.sin_posicao_custo,'
      '    tb_sintegra.sin_data_inventario,'
      '    tb_sintegra.sin_usuario,'
      '    tb_sintegra.sin_atualizado,'
      '    tb_sintegra.sin_entrada,'
      '    tb_sintegra.sin_saida,'
      '    tb_sintegra.sin_cupons,'
      '    tb_sintegra.sin_valor_outras,'
      '    tb_sintegra.sin_finalidade,'
      '    tb_sintegra.sin_converter_090,'
      '    tb_sintegra.sin_somar_ipi'
      'from tb_sintegra'
      'where '
      '   ('
      '      (tb_sintegra.sin_empresa = :sin_empresa)'
      '   and '
      '      (tb_sintegra.sin_mes = :sin_mes)'
      '   and '
      '      (tb_sintegra.sin_ano = :sin_ano)'
      '   )')
    Left = 176
    Top = 88
    ParamData = <
      item
        Name = 'SIN_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SIN_MES'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'SIN_ANO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_SINTEGRASIN_EMPRESA: TIntegerField
      FieldName = 'SIN_EMPRESA'
      Origin = 'SIN_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_SINTEGRASIN_MES: TIntegerField
      DisplayLabel = 'M'#234's'
      FieldName = 'SIN_MES'
      Origin = 'SIN_MES'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_SINTEGRASIN_ANO: TIntegerField
      DisplayLabel = 'Ano'
      FieldName = 'SIN_ANO'
      Origin = 'SIN_ANO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_SINTEGRASIN_DT_GERACAO: TDateField
      DisplayLabel = 'Data Gera'#231#227'o'
      FieldName = 'SIN_DT_GERACAO'
      Origin = 'SIN_DT_GERACAO'
    end
    object fdqryTB_SINTEGRASIN_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data Lan'#231'amento'
      FieldName = 'SIN_DT_LANCAMENTO'
      Origin = 'SIN_DT_LANCAMENTO'
    end
    object fdqryTB_SINTEGRASIN_DT_INICIO: TDateField
      DisplayLabel = 'Data Inicio'
      FieldName = 'SIN_DT_INICIO'
      Origin = 'SIN_DT_INICIO'
    end
    object fdqryTB_SINTEGRASIN_DT_FIM: TDateField
      DisplayLabel = 'Data Final'
      FieldName = 'SIN_DT_FIM'
      Origin = 'SIN_DT_FIM'
    end
    object fdqryTB_SINTEGRASIN_CAMINHO_ARQUIVO: TStringField
      DisplayLabel = 'Caminho do Arquivo'
      FieldName = 'SIN_CAMINHO_ARQUIVO'
      Origin = 'SIN_CAMINHO_ARQUIVO'
      Size = 200
    end
    object fdqryTB_SINTEGRASIN_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'SIN_USUARIO'
      Origin = 'SIN_USUARIO'
    end
    object fdqryTB_SINTEGRASIN_DATA_INVENTARIO: TDateField
      DisplayLabel = 'Data Invent'#225'rio'
      FieldName = 'SIN_DATA_INVENTARIO'
      Origin = 'SIN_DATA_INVENTARIO'
    end
    object fdqryTB_SINTEGRASIN_ATUALIZADO: TStringField
      FieldName = 'SIN_ATUALIZADO'
      Origin = 'SIN_ATUALIZADO'
      Size = 1
    end
    object fdqryTB_SINTEGRASIN_ENTRADA: TStringField
      FieldName = 'SIN_ENTRADA'
      Origin = 'SIN_ENTRADA'
      Size = 1
    end
    object fdqryTB_SINTEGRASIN_SAIDA: TStringField
      FieldName = 'SIN_SAIDA'
      Origin = 'SIN_SAIDA'
      Size = 1
    end
    object fdqryTB_SINTEGRASIN_CUPONS: TStringField
      FieldName = 'SIN_CUPONS'
      Origin = 'SIN_CUPONS'
      Size = 1
    end
    object fdqryTB_SINTEGRASIN_VALOR_OUTRAS: TStringField
      FieldName = 'SIN_VALOR_OUTRAS'
      Origin = 'SIN_VALOR_OUTRAS'
      Size = 1
    end
    object fdqryTB_SINTEGRASIN_POSICAO_CUSTO: TStringField
      DisplayLabel = 'Posi'#231#227'o Custo'
      FieldName = 'SIN_POSICAO_CUSTO'
      Origin = 'SIN_POSICAO_CUSTO'
      Size = 1
    end
    object fdqryTB_SINTEGRASIN_FINALIDADE: TStringField
      FieldName = 'SIN_FINALIDADE'
      Origin = 'SIN_FINALIDADE'
      Size = 1
    end
    object fdqryTB_SINTEGRASIN_COD_INVENTARIO: TIntegerField
      FieldName = 'SIN_COD_INVENTARIO'
      Origin = 'SIN_COD_INVENTARIO'
    end
    object fdqryTB_SINTEGRASIN_CONVERTER_090: TStringField
      FieldName = 'SIN_CONVERTER_090'
      Origin = 'SIN_CONVERTER_090'
      Size = 1
    end
    object fdqryTB_SINTEGRASIN_SOMAR_IPI: TStringField
      FieldName = 'SIN_SOMAR_IPI'
      Origin = 'SIN_SOMAR_IPI'
      Size = 1
    end
  end
  object dsTB_SINTEGRA: TDataSource
    DataSet = fdqryTB_SINTEGRA
    Left = 176
    Top = 143
  end
  object fdqryLISTA_CONHECIMENTO_TRANSP_REC: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSintegra
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_item.nfi_nota_fiscal,'
      '    tb_nota_fiscal_item.nfi_cfop,'
      '    tb_nota_fiscal_item.nfi_icms_aliq,'
      '    tb_nota_fiscal.nf_entrada_saida,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_nota_fiscal.nf_modelo,'
      '    tb_nota_fiscal.nf_serie,'
      '    tb_nota_fiscal.nf_natureza_operacao,'
      '    tb_nota_fiscal.nf_cliente,'
      '    tb_nota_fiscal.nf_dt_emissao,'
      '    tb_nota_fiscal.nf_data_saida,'
      '    tb_nota_fiscal.nf_hora_saida,'
      '    tb_nota_fiscal.nf_fornecedor,'
      '    tb_nota_fiscal.nf_tipo_frete,'
      '    tb_cliente.cli_tipo_pessoa,'
      '    tb_fornecedor.for_tipo_pessoa,'
      '    tb_fornecedor.for_id,'
      '    tb_cliente.cli_id,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cliente.cli_ie_rg,'
      '    tb_fornecedor.for_cnpj_cpf,'
      '    tb_fornecedor.for_ie_rg,'
      '    tb_fornecedor.for_rsocial_nome,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_natureza_operacao.nop_destinatario_remetente,'
      '    tb_natureza_operacao.nop_emitir_receber,'
      '    tb_estado_cli.est_sigla est_sigla_cli,'
      '    tb_estado_for.est_sigla est_sigla_for,'
      '    tb_nota_fiscal.nf_status,'
      
        '    sum (coalesce(tb_nota_fiscal_item.nfi_valor_total,0)) as Val' +
        'or_total,'
      
        '    sum (coalesce(tb_nota_fiscal_item.nfi_icms_valor,0)) as Valo' +
        'r_icms,'
      
        '    sum (coalesce(tb_nota_fiscal_item.nfi_icms_bc,0)) as Valor_b' +
        'c_icms,'
      
        '    sum (coalesce(tb_nota_fiscal_item.nfi_valor_despesas,0)) as ' +
        'Valor_Outras_Desp'
      'from tb_nota_fiscal_item'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_em' +
        'presa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_' +
        'nota_fiscal = tb_nota_fiscal.nf_id)'
      
        '   left outer join tb_fornecedor on (tb_nota_fiscal.nf_empresa =' +
        ' tb_fornecedor.for_empresa) and (tb_nota_fiscal.nf_fornecedor = ' +
        'tb_fornecedor.for_id)'
      
        '   left outer join tb_cidade tb_cidade_for on (tb_fornecedor.for' +
        '_cidade = tb_cidade_for.cid_id)'
      
        '   left outer join tb_estado tb_estado_for on (tb_cidade_for.cid' +
        '_estado = tb_estado_for.est_id)'
      
        '   left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb' +
        '_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_client' +
        'e.cli_id)'
      
        '   left outer join tb_cidade tb_cidade_cli on (tb_cliente.cli_ci' +
        'dade = tb_cidade_cli.cid_id)'
      
        '   left outer join tb_estado tb_estado_cli on (tb_cidade_cli.cid' +
        '_estado = tb_estado_cli.est_id)   '
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_em' +
        'presa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf' +
        '_natureza_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empr' +
        'esa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id ' +
        '= tb_nota_fiscal_nfe.nfe_notafiscal)'
      'where '
      '   ('
      '      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)'
      '   and '
      
        '      (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :d' +
        'ata_final)'
      '   and '
      '      (tb_nota_fiscal.nf_modelo = '#39'57'#39') '
      '   and '
      '      ('
      '         ('
      '            (tb_natureza_operacao.nop_emitir_receber = '#39'E'#39')'
      '         and '
      '            ('
      '               (tb_nota_fiscal.nf_status = '#39'T'#39')'
      '            or '
      '               (tb_nota_fiscal.nf_status = '#39'E'#39')'
      '            or '
      '               (tb_nota_fiscal.nf_status = '#39'C'#39')'
      '            )'
      '         )'
      '      or '
      '         (tb_natureza_operacao.nop_emitir_receber = '#39'R'#39')'
      '      )'
      '   )'
      
        '   group by tb_nota_fiscal_item.nfi_nota_fiscal, tb_nota_fiscal_' +
        'item.nfi_cfop, tb_nota_fiscal_item.nfi_icms_aliq,'
      '    tb_nota_fiscal.nf_entrada_saida,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_nota_fiscal.nf_modelo,'
      '    tb_nota_fiscal.nf_serie,'
      '    tb_nota_fiscal.nf_natureza_operacao,'
      '    tb_nota_fiscal.nf_cliente,'
      '    tb_nota_fiscal.nf_dt_emissao,'
      '    tb_nota_fiscal.nf_data_saida,'
      '    tb_nota_fiscal.nf_hora_saida,'
      '    tb_nota_fiscal.nf_fornecedor,'
      '    tb_nota_fiscal.nf_tipo_frete,'
      '    tb_cliente.cli_tipo_pessoa,'
      '    tb_fornecedor.for_tipo_pessoa,'
      '    tb_fornecedor.for_id,'
      '    tb_cliente.cli_id,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cliente.cli_ie_rg,'
      '    tb_fornecedor.for_cnpj_cpf,'
      '    tb_fornecedor.for_ie_rg,'
      '    tb_fornecedor.for_rsocial_nome,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_natureza_operacao.nop_destinatario_remetente,'
      '    tb_natureza_operacao.nop_emitir_receber,'
      '    est_sigla_cli,'
      '    est_sigla_for,'
      '    tb_nota_fiscal.nf_status')
    Left = 336
    Top = 135
    ParamData = <
      item
        Name = 'NFI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_CONHECIMENTO_TRANSP_RECNFI_NOTA_FISCAL: TIntegerField
      FieldName = 'NFI_NOTA_FISCAL'
      Origin = 'NFI_NOTA_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_RECNFI_CFOP: TStringField
      FieldName = 'NFI_CFOP'
      Origin = 'NFI_CFOP'
      Size = 4
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_RECNFI_ICMS_ALIQ: TBCDField
      FieldName = 'NFI_ICMS_ALIQ'
      Origin = 'NFI_ICMS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_RECNF_ENTRADA_SAIDA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_ENTRADA_SAIDA'
      Origin = 'NF_ENTRADA_SAIDA'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_RECNF_NUMERO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_RECNF_MODELO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_RECNF_SERIE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_RECNF_NATUREZA_OPERACAO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_NATUREZA_OPERACAO'
      Origin = 'NF_NATUREZA_OPERACAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_RECNF_CLIENTE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_CLIENTE'
      Origin = 'NF_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_RECNF_DT_EMISSAO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_RECNF_DATA_SAIDA: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_RECNF_HORA_SAIDA: TTimeField
      AutoGenerateValue = arDefault
      FieldName = 'NF_HORA_SAIDA'
      Origin = 'NF_HORA_SAIDA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_RECNF_FORNECEDOR: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_FORNECEDOR'
      Origin = 'NF_FORNECEDOR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_RECCLI_TIPO_PESSOA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TIPO_PESSOA'
      Origin = 'CLI_TIPO_PESSOA'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_RECFOR_TIPO_PESSOA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FOR_TIPO_PESSOA'
      Origin = 'FOR_TIPO_PESSOA'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_RECFOR_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'FOR_ID'
      Origin = 'FOR_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_RECCLI_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ID'
      Origin = 'CLI_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_RECCLI_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_RECCLI_IE_RG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_IE_RG'
      Origin = 'CLI_IE_RG'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_RECFOR_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FOR_CNPJ_CPF'
      Origin = 'FOR_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_RECFOR_IE_RG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FOR_IE_RG'
      Origin = 'FOR_IE_RG'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_RECFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_RECCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_RECNOP_DESTINATARIO_REMETENTE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOP_DESTINATARIO_REMETENTE'
      Origin = 'NOP_DESTINATARIO_REMETENTE'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_RECNOP_EMITIR_RECEBER: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOP_EMITIR_RECEBER'
      Origin = 'NOP_EMITIR_RECEBER'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_RECEST_SIGLA_CLI: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA_CLI'
      Origin = 'EST_SIGLA_CLI'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_RECEST_SIGLA_FOR: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA_FOR'
      Origin = 'EST_SIGLA_FOR'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_RECNF_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_STATUS'
      Origin = 'NF_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_RECVALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_TOTAL'
      Origin = 'VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_RECVALOR_ICMS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_ICMS'
      Origin = 'VALOR_ICMS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_RECVALOR_BC_ICMS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_BC_ICMS'
      Origin = 'VALOR_BC_ICMS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_RECVALOR_OUTRAS_DESP: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_OUTRAS_DESP'
      Origin = 'VALOR_OUTRAS_DESP'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_RECNF_TIPO_FRETE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_TIPO_FRETE'
      Origin = 'NF_TIPO_FRETE'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object fdqryLISTA_PRODUTO_ESTOQUE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSintegra
    SQL.Strings = (
      'select '
      '    tb_inventario_item.invi_empresa,'
      '    tb_inventario_item.invi_produto,'
      '    tb_inventario_item.invi_unidade,'
      '    tb_inventario.inv_data,'
      
        '    sum(coalesce(tb_inventario_item.invi_qtde_calculado, 0)) as ' +
        'invi_qtde_calculado,'
      
        '    sum(coalesce(tb_inventario_item.invi_valor_calculado, 0)) as' +
        ' invi_valor_calculado'
      'from tb_inventario_item'
      
        '   left outer join tb_inventario on (tb_inventario_item.invi_emp' +
        'resa = tb_inventario.inv_empresa) and (tb_inventario_item.invi_i' +
        'nventario = tb_inventario.inv_id)'
      'where'
      '   ('
      '      (tb_inventario_item.invi_empresa = :invi_empresa)'
      '   and '
      '      (tb_inventario_item.invi_inventario = :invi_inventario)'
      '   and'
      '      (coalesce(tb_inventario_item.invi_qtde_calculado, 0) > 0)'
      '   )'
      'group by tb_inventario_item.invi_empresa,'
      '         tb_inventario_item.invi_produto,'
      '         tb_inventario_item.invi_unidade,'
      '         tb_inventario.inv_data'
      ''
      'order by tb_inventario_item.invi_produto')
    Left = 540
    Top = 135
    ParamData = <
      item
        Name = 'INVI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'INVI_INVENTARIO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PRODUTO_ESTOQUEINVI_EMPRESA: TIntegerField
      FieldName = 'INVI_EMPRESA'
      Origin = 'INVI_EMPRESA'
    end
    object fdqryLISTA_PRODUTO_ESTOQUEINVI_PRODUTO: TIntegerField
      FieldName = 'INVI_PRODUTO'
      Origin = 'INVI_PRODUTO'
    end
    object fdqryLISTA_PRODUTO_ESTOQUEINVI_UNIDADE: TStringField
      FieldName = 'INVI_UNIDADE'
      Origin = 'INVI_UNIDADE'
      Size = 3
    end
    object fdqryLISTA_PRODUTO_ESTOQUEINVI_QTDE_CALCULADO: TBCDField
      FieldName = 'INVI_QTDE_CALCULADO'
      Origin = 'INVI_QTDE_CALCULADO'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_ESTOQUEINVI_VALOR_CALCULADO: TBCDField
      FieldName = 'INVI_VALOR_CALCULADO'
      Origin = 'INVI_VALOR_CALCULADO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ESTOQUEINV_DATA: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'INV_DATA'
      Origin = 'INV_DATA'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object fdqryREGISTRO_60M: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_ecf_reducao_z.rdz_empresa,'
      '    tb_ecf_reducao_z.rdz_id,'
      '    tb_ecf_reducao_z.rdz_data_movimento,'
      '    tb_ecf.ecf_id,'
      '    tb_ecf.ecf_numero_serie,'
      '    tb_ecf.ecf_numero_cx,'
      '    tb_ecf_reducao_z.rdz_coo_inicial,'
      '    tb_ecf_reducao_z.rdz_coo_final,'
      '    tb_ecf_reducao_z.rdz_crz,'
      '    coalesce(tb_ecf_reducao_z.rdz_cro, 0) as rdz_cro,'
      '    tb_ecf_reducao_z.rdz_venda_bruta,'
      '    tb_ecf_reducao_z.rdz_grande_total'
      'from tb_ecf_reducao_z'
      
        '   left outer join tb_ecf on (tb_ecf_reducao_z.rdz_empresa = tb_' +
        'ecf.ecf_empresa) and (tb_ecf_reducao_z.rdz_ecf = tb_ecf.ecf_id)'
      'where '
      '   ('
      '      (tb_ecf_reducao_z.rdz_empresa = :rdz_empresa)'
      '   and  '
      
        '      (tb_ecf_reducao_z.rdz_data_movimento between :data_inicial' +
        ' and :data_final)'
      '   and'
      '      (tb_ecf_reducao_z.rdz_grande_total > 0)'
      '   and'
      '      (tb_ecf.ecf_marca <> '#39'BETA'#39')'
      '   )'
      'order by tb_ecf_reducao_z.rdz_empresa,         '
      '         tb_ecf_reducao_z.rdz_data_movimento,'
      '         tb_ecf_reducao_z.rdz_id')
    Left = 700
    Top = 32
    ParamData = <
      item
        Name = 'RDZ_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryREGISTRO_60MRDZ_EMPRESA: TIntegerField
      FieldName = 'RDZ_EMPRESA'
      Origin = 'RDZ_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREGISTRO_60MRDZ_ID: TIntegerField
      FieldName = 'RDZ_ID'
      Origin = 'RDZ_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREGISTRO_60MRDZ_DATA_MOVIMENTO: TDateField
      FieldName = 'RDZ_DATA_MOVIMENTO'
      Origin = 'RDZ_DATA_MOVIMENTO'
      Required = True
    end
    object fdqryREGISTRO_60MECF_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'ECF_ID'
      Origin = 'ECF_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREGISTRO_60MECF_NUMERO_SERIE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ECF_NUMERO_SERIE'
      Origin = 'ECF_NUMERO_SERIE'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryREGISTRO_60MECF_NUMERO_CX: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ECF_NUMERO_CX'
      Origin = 'ECF_NUMERO_CX'
      ProviderFlags = []
      ReadOnly = True
      Size = 3
    end
    object fdqryREGISTRO_60MRDZ_COO_INICIAL: TStringField
      FieldName = 'RDZ_COO_INICIAL'
      Origin = 'RDZ_COO_INICIAL'
      Size = 6
    end
    object fdqryREGISTRO_60MRDZ_COO_FINAL: TStringField
      FieldName = 'RDZ_COO_FINAL'
      Origin = 'RDZ_COO_FINAL'
      Size = 6
    end
    object fdqryREGISTRO_60MRDZ_CRZ: TStringField
      FieldName = 'RDZ_CRZ'
      Origin = 'RDZ_CRZ'
      Size = 6
    end
    object fdqryREGISTRO_60MRDZ_VENDA_BRUTA: TBCDField
      FieldName = 'RDZ_VENDA_BRUTA'
      Origin = 'RDZ_VENDA_BRUTA'
      Precision = 18
      Size = 2
    end
    object fdqryREGISTRO_60MRDZ_GRANDE_TOTAL: TBCDField
      FieldName = 'RDZ_GRANDE_TOTAL'
      Origin = 'RDZ_GRANDE_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryREGISTRO_60MRDZ_CRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'RDZ_CRO'
      Origin = 'RDZ_CRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 11
    end
  end
  object fdqryREGISTRO_60A: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_ecf_reducao_z.rdz_id,'
      '    tb_ecf_reducao_z.rdz_data_emissao,'
      '    tb_ecf_reducao_z.rdz_data_movimento,'
      '    tb_ecf.ecf_numero_serie,'
      '    tb_ecf_reducao_z_item.rdzi_aliquota,'
      '    tb_ecf_reducao_z_item.rdzi_total,'
      '    tb_ecf_reducao_z_item.rdzi_tipo,'
      '    tb_ecf_reducao_z_item.rdzi_indice,'
      '    tb_ecf_reducao_z_item.rdzi_descricao'
      'from tb_ecf_reducao_z_item'
      
        '   left outer join tb_ecf_reducao_z on (tb_ecf_reducao_z_item.rd' +
        'zi_empresa = tb_ecf_reducao_z.rdz_empresa) and (tb_ecf_reducao_z' +
        '_item.rdzi_red = tb_ecf_reducao_z.rdz_id)'
      
        '   left outer join tb_ecf on (tb_ecf_reducao_z.rdz_empresa = tb_' +
        'ecf.ecf_empresa) and (tb_ecf_reducao_z.rdz_ecf = tb_ecf.ecf_id)'
      'where '
      '   ('
      '      ('
      '         (tb_ecf_reducao_z_item.rdzi_empresa = :rdz_empresa)'
      '      and '
      '         (tb_ecf_reducao_z.rdz_id = :rdz_id)'
      '      and '
      '         (tb_ecf_reducao_z_item.rdzi_total > 0)'
      '      )'
      ''
      '   and '
      '      ('
      '         (tb_ecf_reducao_z_item.rdzi_tipo = '#39'T'#39')'
      '      or '
      '         (tb_ecf_reducao_z_item.rdzi_tipo = '#39'Substituicao'#39')'
      '      or '
      '         (tb_ecf_reducao_z_item.rdzi_tipo = '#39'Nao Tributado'#39')'
      '      or '
      '         (tb_ecf_reducao_z_item.rdzi_tipo = '#39'Isento'#39')'
      '      )'
      '   and'
      '      (tb_ecf.ecf_marca <> '#39'BETA'#39')'
      '   )')
    Left = 700
    Top = 88
    ParamData = <
      item
        Name = 'RDZ_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'RDZ_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryREGISTRO_60ARDZ_ID: TIntegerField
      FieldName = 'RDZ_ID'
      Origin = 'RDZ_ID'
    end
    object fdqryREGISTRO_60ARDZ_DATA_EMISSAO: TDateField
      FieldName = 'RDZ_DATA_EMISSAO'
      Origin = 'RDZ_DATA_EMISSAO'
    end
    object fdqryREGISTRO_60ARDZ_DATA_MOVIMENTO: TDateField
      FieldName = 'RDZ_DATA_MOVIMENTO'
      Origin = 'RDZ_DATA_MOVIMENTO'
    end
    object fdqryREGISTRO_60AECF_NUMERO_SERIE: TStringField
      FieldName = 'ECF_NUMERO_SERIE'
      Origin = 'ECF_NUMERO_SERIE'
      Size = 30
    end
    object fdqryREGISTRO_60ARDZI_ALIQUOTA: TBCDField
      FieldName = 'RDZI_ALIQUOTA'
      Origin = 'RDZI_ALIQUOTA'
      Precision = 18
      Size = 2
    end
    object fdqryREGISTRO_60ARDZI_TOTAL: TBCDField
      FieldName = 'RDZI_TOTAL'
      Origin = 'RDZI_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryREGISTRO_60ARDZI_TIPO: TStringField
      FieldName = 'RDZI_TIPO'
      Origin = 'RDZI_TIPO'
      Size = 40
    end
    object fdqryREGISTRO_60ARDZI_INDICE: TStringField
      FieldName = 'RDZI_INDICE'
      Origin = 'RDZI_INDICE'
      Size = 40
    end
    object fdqryREGISTRO_60ARDZI_DESCRICAO: TStringField
      FieldName = 'RDZI_DESCRICAO'
      Origin = 'RDZI_DESCRICAO'
      Size = 40
    end
  end
  object fdqryREGISTRO_60D: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select distinct'
      '    tb_ecf.ecf_numero_serie,'
      ''
      '    tb_cupom_fiscal.cfi_dt_emissao,    '
      '    tb_cupom_fiscal_item.cfii_produto,'
      '    tb_cupom_fiscal_item.cfii_aliquota,'
      '    tb_cupom_fiscal_item.cfii_tributacao,'
      
        '    sum (coalesce(tb_cupom_fiscal_item.cfii_valor_total, 0)) as ' +
        'cfi_valor_total,'
      
        '    sum (coalesce(tb_cupom_fiscal_item.cfii_valor_total,0)) as c' +
        'fii_valor_total,'
      
        '    sum (coalesce(tb_cupom_fiscal_item.cfii_sub_total,0)) as cfi' +
        'i_sub_total,'
      
        '    sum(coalesce(tb_cupom_fiscal.cfi_desconto_total, 0)) as cfi_' +
        'desconto_total,'
      
        '    sum (coalesce(tb_cupom_fiscal_item.cfii_valor_desconto,0)) a' +
        's cfii_valor_desconto,'
      
        '    sum (coalesce(tb_cupom_fiscal_item.cfii_desconto_rateado,0))' +
        ' as cfii_desconto_rateado,'
      
        '    sum (coalesce(tb_cupom_fiscal_item.cfii_acrescimo_rateado,0)' +
        ') as cfii_acrescimo_rateado,'
      
        '    sum(coalesce(tb_cupom_fiscal.cfi_acrescimo_total, 0)) as cfi' +
        '_acrescimo_total,'
      
        '    sum (coalesce(tb_cupom_fiscal_item.cfii_quantidade,0)) as cf' +
        'ii_quantidade,'
      
        '    sum (coalesce(tb_cupom_fiscal_item.cfii_valor_unitario,0)) a' +
        's cfii_valor_unitario,'
      
        '    sum (coalesce(tb_cupom_fiscal_item.cfii_imposto_valor,0)) as' +
        ' cfii_imposto_valor,'
      
        '    sum (coalesce(tb_cupom_fiscal_item.cfii_icms_valor,0)) as cf' +
        'ii_icms_valor'
      'from tb_cupom_fiscal_item'
      
        '   left outer join tb_cupom_fiscal on (tb_cupom_fiscal.cfi_empre' +
        'sa = tb_cupom_fiscal_item.cfii_empresa) and (tb_cupom_fiscal.cfi' +
        '_id = tb_cupom_fiscal_item.cfii_cupom_fiscal)'
      
        '   left outer join tb_ecf on (tb_cupom_fiscal.cfi_empresa = tb_e' +
        'cf.ecf_empresa) and (tb_cupom_fiscal.cfi_ecf = tb_ecf.ecf_id)'
      'where '
      '   ('
      '      (tb_cupom_fiscal_item.cfii_empresa = :cfi_empresa)'
      '   and '
      
        '      (tb_cupom_fiscal.cfi_dt_emissao between :data_inicial and ' +
        ':data_final)'
      '   and '
      '      (tb_cupom_fiscal.cfi_situacao <> '#39'C'#39')  '
      '   and'
      '      not(tb_cupom_fiscal_item.cfii_produto is null)'
      '   and '
      '      (tb_cupom_fiscal_item.cfii_situacao <> '#39'C'#39')  '
      '   and'
      '      (tb_ecf.ecf_marca <> '#39'BETA'#39')'
      '   )'
      'group by'
      '    tb_ecf.ecf_numero_serie,'
      '    tb_cupom_fiscal.cfi_dt_emissao,'
      '    tb_cupom_fiscal_item.cfii_produto,'
      '    tb_cupom_fiscal_item.cfii_aliquota,'
      '    tb_cupom_fiscal_item.cfii_tributacao'
      'order by'
      '    tb_cupom_fiscal.cfi_dt_emissao')
    Left = 700
    Top = 143
    ParamData = <
      item
        Name = 'CFI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryREGISTRO_60DECF_NUMERO_SERIE: TStringField
      FieldName = 'ECF_NUMERO_SERIE'
      Origin = 'ECF_NUMERO_SERIE'
      Size = 30
    end
    object fdqryREGISTRO_60DCFI_DT_EMISSAO: TDateField
      FieldName = 'CFI_DT_EMISSAO'
      Origin = 'CFI_DT_EMISSAO'
    end
    object fdqryREGISTRO_60DCFII_PRODUTO: TIntegerField
      FieldName = 'CFII_PRODUTO'
      Origin = 'CFII_PRODUTO'
    end
    object fdqryREGISTRO_60DCFII_ALIQUOTA: TBCDField
      FieldName = 'CFII_ALIQUOTA'
      Origin = 'CFII_ALIQUOTA'
      Precision = 18
      Size = 2
    end
    object fdqryREGISTRO_60DCFII_TRIBUTACAO: TStringField
      FieldName = 'CFII_TRIBUTACAO'
      Origin = 'CFII_TRIBUTACAO'
      Size = 5
    end
    object fdqryREGISTRO_60DCFI_VALOR_TOTAL: TBCDField
      FieldName = 'CFI_VALOR_TOTAL'
      Origin = 'CFI_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryREGISTRO_60DCFI_DESCONTO_TOTAL: TBCDField
      FieldName = 'CFI_DESCONTO_TOTAL'
      Origin = 'CFI_DESCONTO_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryREGISTRO_60DCFI_ACRESCIMO_TOTAL: TBCDField
      FieldName = 'CFI_ACRESCIMO_TOTAL'
      Origin = 'CFI_ACRESCIMO_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryREGISTRO_60DCFII_QUANTIDADE: TFMTBCDField
      FieldName = 'CFII_QUANTIDADE'
      Origin = 'CFII_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryREGISTRO_60DCFII_VALOR_UNITARIO: TBCDField
      FieldName = 'CFII_VALOR_UNITARIO'
      Origin = 'CFII_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryREGISTRO_60DCFII_VALOR_TOTAL: TBCDField
      FieldName = 'CFII_VALOR_TOTAL'
      Origin = 'CFII_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryREGISTRO_60DCFII_IMPOSTO_VALOR: TBCDField
      FieldName = 'CFII_IMPOSTO_VALOR'
      Origin = 'CFII_IMPOSTO_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryREGISTRO_60DCFII_ICMS_VALOR: TBCDField
      FieldName = 'CFII_ICMS_VALOR'
      Origin = 'CFII_ICMS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryREGISTRO_60DCFII_SUB_TOTAL: TBCDField
      FieldName = 'CFII_SUB_TOTAL'
      Origin = 'CFII_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryREGISTRO_60DCFII_VALOR_DESCONTO: TBCDField
      FieldName = 'CFII_VALOR_DESCONTO'
      Origin = 'CFII_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryREGISTRO_60DCFII_DESCONTO_RATEADO: TBCDField
      FieldName = 'CFII_DESCONTO_RATEADO'
      Origin = 'CFII_DESCONTO_RATEADO'
      Precision = 18
      Size = 2
    end
    object fdqryREGISTRO_60DCFII_ACRESCIMO_RATEADO: TBCDField
      FieldName = 'CFII_ACRESCIMO_RATEADO'
      Origin = 'CFII_ACRESCIMO_RATEADO'
      Precision = 18
      Size = 2
    end
  end
  object fdqryREGISTRO_60I: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select distinct'
      '    tb_ecf.ecf_numero_serie,'
      '    tb_cupom_fiscal.cfi_dt_emissao,'
      '    tb_cupom_fiscal.cfi_coo,'
      '    tb_cupom_fiscal_item.cfii_sequencial,'
      '    tb_cupom_fiscal_item.cfii_produto,'
      '    tb_cupom_fiscal_item.cfii_quantidade,'
      '    tb_cupom_fiscal_item.cfii_valor_unitario,'
      '    tb_cupom_fiscal_item.cfii_imposto_valor,'
      '    tb_cupom_fiscal_item.cfii_icms_valor,'
      '    tb_cupom_fiscal_item.cfii_aliquota,'
      '    tb_cupom_fiscal_item.cfii_tributacao,'
      '    tb_cupom_fiscal_item.cfii_valor_total,'
      
        '    coalesce(tb_cupom_fiscal_item.cfii_desconto_rateado, 0) as c' +
        'fii_desconto_rateado,'
      
        '    coalesce(tb_cupom_fiscal_item.cfii_acrescimo_rateado, 0) as ' +
        'cfii_acrescimo_rateado'
      'from tb_cupom_fiscal_item'
      
        '   left outer join tb_cupom_fiscal on (tb_cupom_fiscal.cfi_empre' +
        'sa = tb_cupom_fiscal_item.cfii_empresa) and (tb_cupom_fiscal.cfi' +
        '_id = tb_cupom_fiscal_item.cfii_cupom_fiscal)'
      
        '   left outer join tb_ecf on (tb_cupom_fiscal.cfi_empresa = tb_e' +
        'cf.ecf_empresa) and (tb_cupom_fiscal.cfi_ecf = tb_ecf.ecf_id)'
      'where '
      '   ('
      '      (tb_cupom_fiscal_item.cfii_empresa = :cfi_empresa)'
      '   and '
      
        '      (tb_cupom_fiscal.cfi_dt_emissao between :data_inicial and ' +
        ':data_final)'
      '   and '
      '      (tb_cupom_fiscal.cfi_situacao <> '#39'C'#39')  '
      '   and'
      '      not(tb_cupom_fiscal_item.cfii_produto is null)'
      '   and '
      '      (tb_cupom_fiscal_item.cfii_situacao <> '#39'C'#39')  '
      '   and'
      '      (tb_ecf.ecf_marca <> '#39'BETA'#39')'
      '   )'
      'order by tb_cupom_fiscal.cfi_dt_emissao')
    Left = 700
    Top = 197
    ParamData = <
      item
        Name = 'CFI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryREGISTRO_60IECF_NUMERO_SERIE: TStringField
      FieldName = 'ECF_NUMERO_SERIE'
      Origin = 'ECF_NUMERO_SERIE'
      Size = 30
    end
    object fdqryREGISTRO_60ICFI_DT_EMISSAO: TDateField
      FieldName = 'CFI_DT_EMISSAO'
      Origin = 'CFI_DT_EMISSAO'
    end
    object fdqryREGISTRO_60ICFI_COO: TStringField
      FieldName = 'CFI_COO'
      Origin = 'CFI_COO'
      Size = 6
    end
    object fdqryREGISTRO_60ICFII_SEQUENCIAL: TIntegerField
      FieldName = 'CFII_SEQUENCIAL'
      Origin = 'CFII_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREGISTRO_60ICFII_PRODUTO: TIntegerField
      FieldName = 'CFII_PRODUTO'
      Origin = 'CFII_PRODUTO'
    end
    object fdqryREGISTRO_60ICFII_QUANTIDADE: TFMTBCDField
      FieldName = 'CFII_QUANTIDADE'
      Origin = 'CFII_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryREGISTRO_60ICFII_VALOR_UNITARIO: TBCDField
      FieldName = 'CFII_VALOR_UNITARIO'
      Origin = 'CFII_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryREGISTRO_60ICFII_IMPOSTO_VALOR: TBCDField
      FieldName = 'CFII_IMPOSTO_VALOR'
      Origin = 'CFII_IMPOSTO_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryREGISTRO_60ICFII_ICMS_VALOR: TBCDField
      FieldName = 'CFII_ICMS_VALOR'
      Origin = 'CFII_ICMS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryREGISTRO_60ICFII_ALIQUOTA: TBCDField
      FieldName = 'CFII_ALIQUOTA'
      Origin = 'CFII_ALIQUOTA'
      Precision = 18
      Size = 2
    end
    object fdqryREGISTRO_60ICFII_TRIBUTACAO: TStringField
      FieldName = 'CFII_TRIBUTACAO'
      Origin = 'CFII_TRIBUTACAO'
      Size = 5
    end
    object fdqryREGISTRO_60ICFII_VALOR_TOTAL: TBCDField
      FieldName = 'CFII_VALOR_TOTAL'
      Origin = 'CFII_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryREGISTRO_60ICFII_DESCONTO_RATEADO: TBCDField
      FieldName = 'CFII_DESCONTO_RATEADO'
      Origin = 'CFII_DESCONTO_RATEADO'
      Precision = 18
      Size = 2
    end
    object fdqryREGISTRO_60ICFII_ACRESCIMO_RATEADO: TBCDField
      FieldName = 'CFII_ACRESCIMO_RATEADO'
      Origin = 'CFII_ACRESCIMO_RATEADO'
      Precision = 18
      Size = 2
    end
  end
  object fdqryREGISTRO_88EAN: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select distinct'
      '    tb_produto.prd_empresa,'
      '    tb_produto.prd_id,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_un_venda,'
      '    tb_prod_codigo_barras.prdc_cod_barras'
      'from tb_produto'
      
        '   left outer join tb_prod_codigo_barras on (tb_produto.prd_empr' +
        'esa = tb_prod_codigo_barras.prdc_empresa) and (tb_produto.prd_id' +
        ' = tb_prod_codigo_barras.prdc_produto)'
      'where'
      '    (tb_produto.prd_empresa = :prd_empresa)'
      'and'
      '    not(tb_prod_codigo_barras.prdc_cod_barras is null)'
      'and'
      '    (tb_produto.prd_id in ('
      
        '                            select distinct (tb_nota_fiscal_item' +
        '.nfi_produto)'
      '                            from tb_nota_fiscal_item'
      
        '                            left outer join tb_nota_fiscal on (t' +
        'b_nota_fiscal_item.nfi_empresa = tb_nota_fiscal.nf_empresa) and ' +
        '(tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal.nf_id)'
      
        '                            left outer join tb_natureza_operacao' +
        ' on (tb_nota_fiscal_item.nfi_empresa = tb_natureza_operacao.nop_' +
        'empresa) and (tb_nota_fiscal_item.nfi_cfop = tb_natureza_operaca' +
        'o.nop_cfop)'
      '                            where'
      
        '                              tb_nota_fiscal_item.nfi_empresa = ' +
        'tb_produto.prd_empresa'
      '                            and'
      
        '                              (tb_nota_fiscal.nf_dt_emissao betw' +
        'een :datainicial and :datafinal)'
      '                            and '
      
        '                              ((tb_nota_fiscal.nf_modelo = 55) o' +
        'r (tb_nota_fiscal.nf_modelo = 1))'
      '                            and '
      '                              ( '
      
        '                                 (tb_natureza_operacao.nop_emiti' +
        'r_receber = '#39'E'#39') and ((tb_nota_fiscal.nf_status = '#39'T'#39') or (tb_no' +
        'ta_fiscal.nf_status = '#39'C'#39') or (tb_nota_fiscal.nf_status = '#39'E'#39')) '
      '                               or'
      
        '                                 (tb_natureza_operacao.nop_emiti' +
        'r_receber = '#39'R'#39')'
      '                               )'
      
        '                            order by tb_nota_fiscal.nf_dt_emissa' +
        'o, tb_nota_fiscal_item.nfi_nota_fiscal, tb_nota_fiscal_item.nfi_' +
        'sequencia'
      '                          )'
      ''
      'or'
      '    (tb_produto.prd_id in ('
      
        '                            select distinct (tb_cupom_fiscal_ite' +
        'm.cfii_produto)'
      '                            from tb_cupom_fiscal_item'
      
        '                            left outer join tb_cupom_fiscal on (' +
        'tb_cupom_fiscal_item.cfii_empresa = tb_cupom_fiscal.cfi_empresa)' +
        ' and (tb_cupom_fiscal_item.cfii_cupom_fiscal = tb_cupom_fiscal.c' +
        'fi_id)'
      '                            where'
      
        '                              tb_cupom_fiscal_item.cfii_empresa ' +
        '= tb_produto.prd_empresa'
      '                            and'
      
        '                              (tb_cupom_fiscal.cfi_dt_emissao be' +
        'tween :datainicial and :datafinal)'
      ''
      
        '                            order by tb_cupom_fiscal.cfi_dt_emis' +
        'sao, tb_cupom_fiscal_item.cfii_cupom_fiscal, tb_cupom_fiscal_ite' +
        'm.cfii_sequencial'
      '                          )'
      'or'
      '   tb_produto.prd_id in ('
      '                           select'
      '                             tb_produto.prd_id'
      '                           from tb_produto'
      '                           where'
      
        '                             (tb_produto.prd_empresa = :prd_empr' +
        'esa)'
      '                            and'
      
        '                             ((select coalesce (produto_estoque,' +
        ' 0) from sp_produto_estoque (tb_produto.prd_empresa, tb_produto.' +
        'prd_id, :data_inventario))  > 0)'
      '                           )'
      '               )'
      ''
      '   )'
      'order by tb_produto.prd_id')
    Left = 700
    Top = 253
    ParamData = <
      item
        Name = 'PRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATAINICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATAFINAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA_INVENTARIO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryREGISTRO_88EANPRD_EMPRESA: TIntegerField
      FieldName = 'PRD_EMPRESA'
      Origin = 'PRD_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREGISTRO_88EANPRD_ID: TIntegerField
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREGISTRO_88EANPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryREGISTRO_88EANPRD_UN_VENDA: TStringField
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 3
    end
    object fdqryREGISTRO_88EANPRDC_COD_BARRAS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDC_COD_BARRAS'
      Origin = 'PRDC_COD_BARRAS'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object fdqryREGISTRO_61: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSintegra
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_consumidor.nfc_dt_venda,'
      '    Min(tb_nota_fiscal_consumidor.nfc_numero) as nfc_id_Min,'
      '    Max(tb_nota_fiscal_consumidor.nfc_numero) as nfc_id_Max,'
      
        '    Sum(tb_nota_fiscal_consumidor_item.nfci_valor_total) as nfci' +
        '_valor_total,'
      
        '    Sum(tb_nota_fiscal_consumidor_item.nfci_icms_valor) as nfci_' +
        'icms_valor,'
      
        '    Sum(Case when tb_nota_fiscal_consumidor_item.nfci_tributacao' +
        ' = '#39'F'#39' Then tb_nota_fiscal_consumidor_item.nfci_valor_total'
      
        '                                                                ' +
        '       else 0'
      '    end) AS nfci_valor_outras,'
      
        '    Sum(Case when tb_nota_fiscal_consumidor_item.nfci_tributacao' +
        ' = '#39'I'#39' Then tb_nota_fiscal_consumidor_item.nfci_valor_total'
      
        '                                                                ' +
        '       else 0'
      '    end) AS nfci_valor_isentas,'
      
        '    Sum(Case when tb_nota_fiscal_consumidor_item.nfci_tributacao' +
        ' = '#39'N'#39' Then tb_nota_fiscal_consumidor_item.nfci_valor_total'
      
        '                                                                ' +
        '       else 0'
      '    end) AS nfci_valor_nao_tributadas,'
      
        '    Sum(Case when tb_nota_fiscal_consumidor_item.nfci_aliquota >' +
        ' 0 Then tb_nota_fiscal_consumidor_item.nfci_valor_total'
      
        '                                                                ' +
        '   else 0'
      '    end) AS nfci_valor_tributado'
      'from tb_nota_fiscal_consumidor_item'
      
        '   left outer join tb_nota_fiscal_consumidor on (tb_nota_fiscal_' +
        'consumidor_item.nfci_empresa = tb_nota_fiscal_consumidor.nfc_emp' +
        'resa) and (tb_nota_fiscal_consumidor_item.nfci_numero_nota = tb_' +
        'nota_fiscal_consumidor.nfc_id)'
      
        '   left outer join tb_produto_tributo on (tb_nota_fiscal_consumi' +
        'dor_item.nfci_empresa = tb_produto_tributo.prdt_empresa) and (tb' +
        '_nota_fiscal_consumidor_item.nfci_produto = tb_produto_tributo.p' +
        'rdt_produto)'
      'where '
      '   ('
      '      (tb_nota_fiscal_consumidor.nfc_empresa = :nfc_empresa)'
      '    and'
      '      (tb_nota_fiscal_consumidor.nfc_situacao <> '#39'C'#39')'
      '    and'
      
        '      (tb_nota_fiscal_consumidor.nfc_dt_venda between :data_inic' +
        'ial and :data_final)'
      '    and'
      '      (tb_nota_fiscal_consumidor_item.nfci_situacao <> '#39'C'#39')'
      '   )'
      'Group by tb_nota_fiscal_consumidor.nfc_dt_venda'
      'Order by tb_nota_fiscal_consumidor.nfc_dt_venda')
    Left = 820
    Top = 32
    ParamData = <
      item
        Name = 'NFC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryREGISTRO_61NFC_DT_VENDA: TDateField
      FieldName = 'NFC_DT_VENDA'
      Origin = 'NFC_DT_VENDA'
    end
    object fdqryREGISTRO_61NFC_ID_MIN: TIntegerField
      FieldName = 'NFC_ID_MIN'
      Origin = 'NFC_ID_MIN'
    end
    object fdqryREGISTRO_61NFC_ID_MAX: TIntegerField
      FieldName = 'NFC_ID_MAX'
      Origin = 'NFC_ID_MAX'
    end
    object fdqryREGISTRO_61NFCI_VALOR_TOTAL: TBCDField
      FieldName = 'NFCI_VALOR_TOTAL'
      Origin = 'NFCI_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryREGISTRO_61NFCI_ICMS_VALOR: TBCDField
      FieldName = 'NFCI_ICMS_VALOR'
      Origin = 'NFCI_ICMS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryREGISTRO_61NFCI_VALOR_OUTRAS: TBCDField
      FieldName = 'NFCI_VALOR_OUTRAS'
      Origin = 'NFCI_VALOR_OUTRAS'
      Precision = 18
      Size = 2
    end
    object fdqryREGISTRO_61NFCI_VALOR_ISENTAS: TBCDField
      FieldName = 'NFCI_VALOR_ISENTAS'
      Origin = 'NFCI_VALOR_ISENTAS'
      Precision = 18
      Size = 2
    end
    object fdqryREGISTRO_61NFCI_VALOR_NAO_TRIBUTADAS: TBCDField
      FieldName = 'NFCI_VALOR_NAO_TRIBUTADAS'
      Origin = 'NFCI_VALOR_NAO_TRIBUTADAS'
      Precision = 18
      Size = 2
    end
    object fdqryREGISTRO_61NFCI_VALOR_TRIBUTADO: TBCDField
      FieldName = 'NFCI_VALOR_TRIBUTADO'
      Origin = 'NFCI_VALOR_TRIBUTADO'
      Precision = 18
      Size = 2
    end
  end
  object fdqryREGISTRO_61R: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSintegra
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_consumidor.nfc_dt_venda,'
      '    tb_nota_fiscal_consumidor_item.nfci_produto,'
      '    tb_nota_fiscal_consumidor_item.nfci_aliquota,'
      
        '    Sum(tb_nota_fiscal_consumidor_item.nfci_quantidade) AS nfci_' +
        'quantidade,'
      
        '    Sum(tb_nota_fiscal_consumidor_item.nfci_valor_total) AS nfci' +
        '_valor_tributado'
      'from tb_nota_fiscal_consumidor_item'
      
        '   left outer join tb_nota_fiscal_consumidor on (tb_nota_fiscal_' +
        'consumidor_item.nfci_empresa = tb_nota_fiscal_consumidor.nfc_emp' +
        'resa) and (tb_nota_fiscal_consumidor_item.nfci_numero_nota = tb_' +
        'nota_fiscal_consumidor.nfc_id)'
      
        '   left outer join tb_produto_tributo on (tb_nota_fiscal_consumi' +
        'dor_item.nfci_empresa = tb_produto_tributo.prdt_empresa) and (tb' +
        '_nota_fiscal_consumidor_item.nfci_produto = tb_produto_tributo.p' +
        'rdt_produto)'
      'where '
      '   ('
      '      (tb_nota_fiscal_consumidor.nfc_empresa = :nfc_empresa)'
      '    and'
      '      (tb_nota_fiscal_consumidor.nfc_situacao <> '#39'C'#39')'
      '    and'
      
        '      (tb_nota_fiscal_consumidor.nfc_dt_venda between :data_inic' +
        'ial and :data_final)'
      '    and'
      '      (tb_nota_fiscal_consumidor_item.nfci_situacao <> '#39'C'#39')'
      '    and'
      '      (tb_nota_fiscal_consumidor_item.nfci_aliquota > 0)'
      '   )'
      'Group by  tb_nota_fiscal_consumidor.nfc_dt_venda,'
      '    tb_nota_fiscal_consumidor_item.nfci_produto,'
      '    tb_nota_fiscal_consumidor_item.nfci_aliquota'
      ''
      'Order by tb_nota_fiscal_consumidor.nfc_dt_venda')
    Left = 820
    Top = 88
    ParamData = <
      item
        Name = 'NFC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryREGISTRO_61RNFC_DT_VENDA: TDateField
      FieldName = 'NFC_DT_VENDA'
      Origin = 'NFC_DT_VENDA'
    end
    object fdqryREGISTRO_61RNFCI_PRODUTO: TIntegerField
      FieldName = 'NFCI_PRODUTO'
      Origin = 'NFCI_PRODUTO'
      Required = True
    end
    object fdqryREGISTRO_61RNFCI_ALIQUOTA: TBCDField
      FieldName = 'NFCI_ALIQUOTA'
      Origin = 'NFCI_ALIQUOTA'
      Precision = 18
      Size = 2
    end
    object fdqryREGISTRO_61RNFCI_QUANTIDADE: TBCDField
      FieldName = 'NFCI_QUANTIDADE'
      Origin = 'NFCI_QUANTIDADE'
      Precision = 18
      Size = 3
    end
    object fdqryREGISTRO_61RNFCI_VALOR_TRIBUTADO: TBCDField
      FieldName = 'NFCI_VALOR_TRIBUTADO'
      Origin = 'NFCI_VALOR_TRIBUTADO'
      Precision = 18
      Size = 2
    end
  end
  object fdqryLISTA_TOTAL_CFOP: TFDQuery
    SQL.Strings = (
      'select'
      '    tb_nota_fiscal_item.nfi_cfop,'
      '    Sum(tb_nota_fiscal_item.nfi_valor_total)'
      'from tb_nota_fiscal_item'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_em' +
        'presa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_' +
        'nota_fiscal = tb_nota_fiscal.nf_id)'
      'where '
      '   ('
      '      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)'
      '    and'
      '      (tb_nota_fiscal.nf_entrada_saida = '#39'E'#39')'
      '    and'
      
        '      (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :d' +
        'ata_final)'
      '   )'
      'group by tb_nota_fiscal_item.nfi_cfop'
      '')
    Left = 61
    Top = 197
    ParamData = <
      item
        Name = 'NFI_EMPRESA'
        ParamType = ptInput
      end
      item
        Name = 'DATA_INICIAL'
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
        ParamType = ptInput
      end>
  end
  object fdqryLISTA_SEM_MOVIMENTO_Z: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSintegra
    SQL.Strings = (
      'select'
      '    tb_cupom_fiscal.cfi_ecf,'
      '    tb_cupom_fiscal.cfi_dt_emissao,'
      '    tb_ecf.ecf_descricao,'
      '    tb_ecf.ecf_numero_serie,'
      '    tb_ecf.ecf_numero_cx'
      'from tb_cupom_fiscal'
      
        '   left outer join tb_ecf on (tb_cupom_fiscal.cfi_empresa = tb_e' +
        'cf.ecf_empresa) and (tb_cupom_fiscal.cfi_ecf = tb_ecf.ecf_id)'
      'where '
      '   ('
      '     (tb_cupom_fiscal.cfi_empresa = :cfi_empresa)'
      '   and'
      '     (tb_cupom_fiscal.cfi_situacao <> '#39'C'#39')'
      '   and'
      
        '     (tb_cupom_fiscal.cfi_dt_emissao between :data_inicial and :' +
        'data_final)'
      '   and'
      '     not (tb_cupom_fiscal.cfi_ecf in(Select'
      
        '                                         tb_ecf_reducao_z.rdz_ec' +
        'f'
      '                                     from tb_ecf_reducao_z'
      '                                     where'
      '                                        ('
      
        '                                          (tb_ecf_reducao_z.rdz_' +
        'empresa = tb_cupom_fiscal.cfi_empresa)'
      '                                        and'
      
        '                                          (tb_ecf_reducao_z.rdz_' +
        'ecf = tb_cupom_fiscal.cfi_ecf)'
      '                                        and'
      
        '                                          (tb_ecf_reducao_z.rdz_' +
        'data_movimento = tb_cupom_fiscal.cfi_dt_emissao)'
      '                                        )'
      '                                    )'
      '     )'
      '   )'
      'group by tb_cupom_fiscal.cfi_ecf,'
      '    tb_cupom_fiscal.cfi_dt_emissao,'
      '    tb_ecf.ecf_descricao,'
      '    tb_ecf.ecf_numero_serie,'
      '    tb_ecf.ecf_numero_cx')
    Left = 540
    Top = 183
    ParamData = <
      item
        Name = 'CFI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_SEM_MOVIMENTO_ZCFI_ECF: TIntegerField
      FieldName = 'CFI_ECF'
      Origin = 'CFI_ECF'
    end
    object fdqryLISTA_SEM_MOVIMENTO_ZCFI_DT_EMISSAO: TDateField
      FieldName = 'CFI_DT_EMISSAO'
      Origin = 'CFI_DT_EMISSAO'
    end
    object fdqryLISTA_SEM_MOVIMENTO_ZECF_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ECF_DESCRICAO'
      Origin = 'ECF_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_SEM_MOVIMENTO_ZECF_NUMERO_SERIE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ECF_NUMERO_SERIE'
      Origin = 'ECF_NUMERO_SERIE'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryLISTA_SEM_MOVIMENTO_ZECF_NUMERO_CX: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ECF_NUMERO_CX'
      Origin = 'ECF_NUMERO_CX'
      ProviderFlags = []
      ReadOnly = True
      Size = 3
    end
  end
  object fdqryLISTA_REGISTRO_51: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSintegra
    SQL.Strings = (
      'select'
      '    tb_nota_fiscal_item.nfi_nota_fiscal,'
      '    tb_nota_fiscal_item.nfi_cfop,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then  tb_cliente.cli_cnpj_cpf'
      
        '                                                         when '#39'F' +
        #39' then  tb_fornecedor.for_cnpj_cpf'
      
        '                                                         end as ' +
        'Dest_Cnpj_Cpf,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then  tb_cliente.cli_ie_rg'
      
        '                                                         when '#39'F' +
        #39' then  tb_fornecedor.for_ie_rg'
      
        '                                                         end as ' +
        'Dest_IE_RG,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then  '#39'P'#39
      
        '                                                         when '#39'F' +
        #39' then  '#39'T'#39
      
        '                                                         end as ' +
        'Dest_tipo,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then  tb_estado_cli.est_sigla'
      
        '                                                         when '#39'F' +
        #39' then  tb_estado_for.est_sigla'
      
        '                                                         end as ' +
        'Dest_estado,'
      '    tb_natureza_operacao.nop_emitir_receber,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_nota_fiscal.nf_modelo,'
      '    tb_nota_fiscal.nf_serie,'
      '    tb_nota_fiscal.nf_dt_emissao,'
      '    tb_nota_fiscal.nf_data_saida,'
      
        '    sum (coalesce(tb_nota_fiscal_item.nfi_valor_total,0)) as Val' +
        'or_total,'
      
        '    sum (coalesce(tb_nota_fiscal_item.nfi_ipi_valor,0)) as Valor' +
        '_IPI'
      'from tb_nota_fiscal_item'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_em' +
        'presa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_' +
        'nota_fiscal = tb_nota_fiscal.nf_id)'
      
        '   left outer join tb_fornecedor on (tb_nota_fiscal.nf_empresa =' +
        ' tb_fornecedor.for_empresa) and (tb_nota_fiscal.nf_fornecedor = ' +
        'tb_fornecedor.for_id)'
      
        '   left outer join tb_cidade tb_cidade_for on (tb_fornecedor.for' +
        '_cidade = tb_cidade_for.cid_id)'
      
        '   left outer join tb_estado tb_estado_for on (tb_cidade_for.cid' +
        '_estado = tb_estado_for.est_id)'
      
        '   left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb' +
        '_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_client' +
        'e.cli_id)'
      
        '   left outer join tb_cidade tb_cidade_cli on (tb_cliente.cli_ci' +
        'dade = tb_cidade_cli.cid_id)'
      
        '   left outer join tb_estado tb_estado_cli on (tb_cidade_cli.cid' +
        '_estado = tb_estado_cli.est_id)'
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal_item.' +
        'nfi_empresa = tb_natureza_operacao.nop_empresa) and'
      
        '                                           (tb_nota_fiscal_item.' +
        'nfi_cfop = tb_natureza_operacao.nop_cfop)'
      
        '   left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empr' +
        'esa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id ' +
        '= tb_nota_fiscal_nfe.nfe_notafiscal)'
      'where'
      '   ('
      '      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)'
      '   and '
      '      (tb_nota_fiscal_item.nfi_ipi_valor > 0)'
      '   and'
      
        '      (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :d' +
        'ata_final)'
      '   and'
      '      (tb_natureza_operacao.nop_status <> '#39'I'#39')'
      '   and '
      '      ((tb_nota_fiscal.nf_modelo = '#39'55'#39') or'
      '       (tb_nota_fiscal.nf_modelo = '#39'01'#39') or'
      '       (tb_nota_fiscal.nf_modelo = '#39'06'#39') or'
      '       (tb_nota_fiscal.nf_modelo = '#39'22'#39') or'
      '       (tb_nota_fiscal.nf_modelo = '#39'29'#39'))'
      '   and '
      '      ('
      '         ('
      '            (tb_natureza_operacao.nop_emitir_receber = '#39'E'#39')'
      '         and '
      '            ('
      '               (tb_nota_fiscal.nf_status = '#39'T'#39')'
      '            or '
      '               (tb_nota_fiscal.nf_status = '#39'E'#39')'
      '            )'
      '         )'
      '      or '
      '         (tb_natureza_operacao.nop_emitir_receber = '#39'R'#39')'
      '      )'
      '   )'
      '   group by'
      '    tb_nota_fiscal_item.nfi_nota_fiscal,'
      '    tb_nota_fiscal_item.nfi_cfop,'
      '    Dest_Cnpj_Cpf,'
      '    Dest_IE_RG,'
      '    Dest_tipo,'
      '    Dest_estado,'
      '    tb_natureza_operacao.nop_emitir_receber,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_nota_fiscal.nf_modelo,'
      '    tb_nota_fiscal.nf_serie,'
      '    tb_nota_fiscal.nf_dt_emissao,'
      '    tb_nota_fiscal.nf_data_saida')
    Left = 336
    Top = 281
    ParamData = <
      item
        Name = 'NFI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_REGISTRO_51NFI_NOTA_FISCAL: TIntegerField
      FieldName = 'NFI_NOTA_FISCAL'
      Origin = 'NFI_NOTA_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_REGISTRO_51NFI_CFOP: TStringField
      FieldName = 'NFI_CFOP'
      Origin = 'NFI_CFOP'
      Size = 4
    end
    object fdqryLISTA_REGISTRO_51DEST_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_CNPJ_CPF'
      Origin = 'DEST_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryLISTA_REGISTRO_51DEST_IE_RG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_IE_RG'
      Origin = 'DEST_IE_RG'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryLISTA_REGISTRO_51DEST_TIPO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_TIPO'
      Origin = 'DEST_TIPO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 1
    end
    object fdqryLISTA_REGISTRO_51NF_NUMERO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_REGISTRO_51NF_MODELO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_REGISTRO_51NF_SERIE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_REGISTRO_51NF_DT_EMISSAO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_REGISTRO_51NF_DATA_SAIDA: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_REGISTRO_51VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_TOTAL'
      Origin = 'VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryLISTA_REGISTRO_51VALOR_IPI: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_IPI'
      Origin = 'VALOR_IPI'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGISTRO_51DEST_ESTADO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_ESTADO'
      Origin = 'DEST_ESTADO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_REGISTRO_51NOP_EMITIR_RECEBER: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOP_EMITIR_RECEBER'
      Origin = 'NOP_EMITIR_RECEBER'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
  end
  object fdqryLISTA_REGISTRO_53: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSintegra
    SQL.Strings = (
      'select'
      '    tb_nota_fiscal_item.nfi_nota_fiscal,'
      '    tb_nota_fiscal_item.nfi_cfop,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then  tb_cliente.cli_cnpj_cpf'
      
        '                                                         when '#39'F' +
        #39' then  tb_fornecedor.for_cnpj_cpf'
      
        '                                                         end as ' +
        'Dest_Cnpj_Cpf,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then  tb_cliente.cli_ie_rg'
      
        '                                                         when '#39'F' +
        #39' then  tb_fornecedor.for_ie_rg'
      
        '                                                         end as ' +
        'Dest_IE_RG,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then  '#39'P'#39
      
        '                                                         when '#39'F' +
        #39' then  '#39'T'#39
      
        '                                                         end as ' +
        'Dest_tipo,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then  tb_estado_cli.est_sigla'
      
        '                                                         when '#39'F' +
        #39' then  tb_estado_for.est_sigla'
      
        '                                                         end as ' +
        'Dest_estado,    '
      '    tb_nota_fiscal.nf_numero,'
      '    tb_nota_fiscal.nf_modelo,'
      '    tb_nota_fiscal.nf_serie,'
      '    tb_nota_fiscal.nf_dt_emissao,'
      '    tb_nota_fiscal.nf_data_saida,'
      
        '    sum (coalesce(tb_nota_fiscal_item.nfi_icms_st_bc,0)+coalesce' +
        '(tb_nota_fiscal_item.nfi_fcp_st_bc,0)) as Valor_Base_St,'
      
        '    sum (coalesce(tb_nota_fiscal_item.nfi_icms_st_valor,0)+coale' +
        'sce(tb_nota_fiscal_item.nfi_fcp_st_valor,0)) as Valor_ST'
      'from tb_nota_fiscal_item'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_em' +
        'presa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_' +
        'nota_fiscal = tb_nota_fiscal.nf_id)'
      
        '   left outer join tb_fornecedor on (tb_nota_fiscal.nf_empresa =' +
        ' tb_fornecedor.for_empresa) and (tb_nota_fiscal.nf_fornecedor = ' +
        'tb_fornecedor.for_id)'
      
        '   left outer join tb_cidade tb_cidade_for on (tb_fornecedor.for' +
        '_cidade = tb_cidade_for.cid_id)'
      
        '   left outer join tb_estado tb_estado_for on (tb_cidade_for.cid' +
        '_estado = tb_estado_for.est_id)'
      
        '   left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb' +
        '_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_client' +
        'e.cli_id)'
      
        '   left outer join tb_cidade tb_cidade_cli on (tb_cliente.cli_ci' +
        'dade = tb_cidade_cli.cid_id)'
      
        '   left outer join tb_estado tb_estado_cli on (tb_cidade_cli.cid' +
        '_estado = tb_estado_cli.est_id)'
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal_item.' +
        'nfi_empresa = tb_natureza_operacao.nop_empresa) and (tb_nota_fis' +
        'cal_item.nfi_cfop = tb_natureza_operacao.nop_cfop)'
      
        '   left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empr' +
        'esa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id ' +
        '= tb_nota_fiscal_nfe.nfe_notafiscal)'
      'where'
      '   ('
      '      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)'
      '   and '
      '      (tb_nota_fiscal_item.nfi_icms_st_valor > 0)'
      '   and'
      
        '      (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :d' +
        'ata_final)'
      '   and '
      
        '      ((tb_nota_fiscal.nf_modelo = '#39'55'#39') or (tb_nota_fiscal.nf_m' +
        'odelo = '#39'01'#39') or (tb_nota_fiscal.nf_modelo = '#39'06'#39') or (tb_nota_f' +
        'iscal.nf_modelo = '#39'22'#39') or (tb_nota_fiscal.nf_modelo = '#39'29'#39'))'
      '   and '
      '      ('
      '         ('
      '            (tb_natureza_operacao.nop_emitir_receber = '#39'E'#39')'
      '         and '
      '            ('
      '               (tb_nota_fiscal.nf_status = '#39'T'#39')'
      '            or '
      '               (tb_nota_fiscal.nf_status = '#39'E'#39')'
      '            )'
      '         )'
      '      or '
      '         (tb_natureza_operacao.nop_emitir_receber = '#39'R'#39')'
      '      )'
      '   )'
      '   group by'
      '    tb_nota_fiscal_item.nfi_nota_fiscal,'
      '    tb_nota_fiscal_item.nfi_cfop,'
      '    Dest_Cnpj_Cpf,'
      '    Dest_IE_RG,'
      '    Dest_tipo,'
      '    Dest_estado,    '
      '    tb_nota_fiscal.nf_numero,'
      '    tb_nota_fiscal.nf_modelo,'
      '    tb_nota_fiscal.nf_serie,'
      '    tb_nota_fiscal.nf_dt_emissao,'
      '    tb_nota_fiscal.nf_data_saida')
    Left = 336
    Top = 337
    ParamData = <
      item
        Name = 'NFI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_REGISTRO_53NFI_NOTA_FISCAL: TIntegerField
      FieldName = 'NFI_NOTA_FISCAL'
      Origin = 'NFI_NOTA_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_REGISTRO_53NFI_CFOP: TStringField
      FieldName = 'NFI_CFOP'
      Origin = 'NFI_CFOP'
      Size = 4
    end
    object fdqryLISTA_REGISTRO_53DEST_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_CNPJ_CPF'
      Origin = 'DEST_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryLISTA_REGISTRO_53DEST_IE_RG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_IE_RG'
      Origin = 'DEST_IE_RG'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryLISTA_REGISTRO_53DEST_TIPO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_TIPO'
      Origin = 'DEST_TIPO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 1
    end
    object fdqryLISTA_REGISTRO_53NF_NUMERO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_REGISTRO_53NF_MODELO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_REGISTRO_53NF_SERIE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_REGISTRO_53NF_DT_EMISSAO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_REGISTRO_53NF_DATA_SAIDA: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_REGISTRO_53VALOR_ST: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_ST'
      Origin = 'VALOR_ST'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGISTRO_53DEST_ESTADO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_ESTADO'
      Origin = 'DEST_ESTADO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_REGISTRO_53VALOR_BASE_ST: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_BASE_ST'
      Origin = 'VALOR_BASE_ST'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryREL_SINTEGRA_CFOP: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSintegra
    SQL.Strings = (
      'select'
      '  coalesce(cfop, 0) as nfi_cfop,'
      '  Sum(coalesce(valor_desconto, 0)) as nfi_valor_desconto,'
      '  Sum(coalesce(valor_seguro, 0)) as nfi_valor_seguro,'
      '  Sum(coalesce(valor_frete, 0)) as nfi_valor_frete,'
      '  Sum(coalesce(valor_despesa, 0)) as nfi_valor_despesas,'
      '  Sum(coalesce(valor_icms_st, 0)) as nfi_icms_st_valor,'
      '  Sum(coalesce(valor_ipi, 0)) as nfi_ipi_valor,'
      '  Sum(coalesce(valor_total, 0)) as nfi_valor_total'
      
        'from sp_relatorio_cfop_sintegra(:nfi_empresa, :Data_inicial, :Da' +
        'ta_final, :Tipo_Nf)'
      'Group by cfop')
    Left = 959
    Top = 136
    ParamData = <
      item
        Name = 'NFI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'TIPO_NF'
        DataType = ftString
        ParamType = ptInput
        Size = 1
      end>
    object fdqryREL_SINTEGRA_CFOPNFI_CFOP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_CFOP'
      Origin = 'NFI_CFOP'
      ProviderFlags = []
      ReadOnly = True
      Size = 11
    end
    object fdqryREL_SINTEGRA_CFOPNFI_VALOR_DESCONTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_VALOR_DESCONTO'
      Origin = 'NFI_VALOR_DESCONTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_SINTEGRA_CFOPNFI_VALOR_SEGURO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_VALOR_SEGURO'
      Origin = 'NFI_VALOR_SEGURO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_SINTEGRA_CFOPNFI_VALOR_FRETE: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_VALOR_FRETE'
      Origin = 'NFI_VALOR_FRETE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_SINTEGRA_CFOPNFI_VALOR_DESPESAS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_VALOR_DESPESAS'
      Origin = 'NFI_VALOR_DESPESAS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_SINTEGRA_CFOPNFI_ICMS_ST_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_ICMS_ST_VALOR'
      Origin = 'NFI_ICMS_ST_VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_SINTEGRA_CFOPNFI_IPI_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_IPI_VALOR'
      Origin = 'NFI_IPI_VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_SINTEGRA_CFOPNFI_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_VALOR_TOTAL'
      Origin = 'NFI_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryREL_SINTEGRA_NF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSintegra
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_item.nfi_nota_fiscal,'
      '    tb_nota_fiscal_item.nfi_cfop,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_nota_fiscal.nf_modelo,'
      '    tb_nota_fiscal.nf_serie,    '
      '    tb_nota_fiscal.nf_status,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_nota_fiscal.nf_data_saida'
      
        '                                                         when '#39'F' +
        #39' then tb_nota_fiscal.nf_dt_emissao'
      
        '                                                         end as ' +
        'nf_dt_emissao,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_cliente.cli_rsocial_nome'
      
        '                                                         when '#39'F' +
        #39' then tb_fornecedor.for_rsocial_nome'
      
        '                                                         end as ' +
        'Dest_Nome,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_estado_cli.est_sigla'
      
        '                                                         when '#39'F' +
        #39' then tb_estado_for.est_sigla'
      
        '                                                         end as ' +
        'Dest_Estado,'
      
        '    sum (coalesce(tb_nota_fiscal_item.nfi_valor_total,0)) as Val' +
        'or_total,'
      
        '    sum (coalesce(tb_nota_fiscal_item.nfi_valor_sub_total,0)) as' +
        ' Valor_Sub_total,'
      
        '    sum (coalesce(tb_nota_fiscal_item.nfi_icms_valor,0)) as Valo' +
        'r_icms,'
      
        '    sum (coalesce(tb_nota_fiscal_item.nfi_icms_bc,0)) as Valor_b' +
        'c_icms,'
      
        '    sum (coalesce(tb_nota_fiscal_item.nfi_icms_st_valor,0)) as V' +
        'alor_ST,'
      
        '    sum (coalesce(tb_nota_fiscal_item.nfi_valor_despesas,0)) as ' +
        'Valor_Despesas,'
      
        '    sum (coalesce(tb_nota_fiscal_item.nfi_valor_desconto,0)) as ' +
        'Valor_Desconto,'
      
        '    sum (coalesce(tb_nota_fiscal_item.nfi_valor_frete,0)) as Val' +
        'or_Frete,'
      
        '    sum (coalesce(tb_nota_fiscal_item.nfi_valor_seguro,0)) as Va' +
        'lor_Seguro,'
      
        '    sum (coalesce(tb_nota_fiscal_item.nfi_ipi_valor,0)) as Valor' +
        '_IPI,'
      
        '    cast(nf_dt_emissao || Cast(tb_nota_fiscal.nf_numero as varch' +
        'ar(10)) || tb_nota_fiscal_item.nfi_cfop as varchar(50)) as Agrup' +
        'ar'
      'from tb_nota_fiscal_item'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_em' +
        'presa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_' +
        'nota_fiscal = tb_nota_fiscal.nf_id)'
      
        '   left outer join tb_fornecedor on (tb_nota_fiscal.nf_empresa =' +
        ' tb_fornecedor.for_empresa) and (tb_nota_fiscal.nf_fornecedor = ' +
        'tb_fornecedor.for_id)'
      
        '   left outer join tb_cidade tb_cidade_for on (tb_fornecedor.for' +
        '_cidade = tb_cidade_for.cid_id)'
      
        '   left outer join tb_estado tb_estado_for on (tb_cidade_for.cid' +
        '_estado = tb_estado_for.est_id)'
      
        '   left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb' +
        '_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_client' +
        'e.cli_id)'
      
        '   left outer join tb_cidade tb_cidade_cli on (tb_cliente.cli_ci' +
        'dade = tb_cidade_cli.cid_id)'
      
        '   left outer join tb_estado tb_estado_cli on (tb_cidade_cli.cid' +
        '_estado = tb_estado_cli.est_id)'
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal_item.' +
        'nfi_empresa = tb_natureza_operacao.nop_empresa) and (tb_nota_fis' +
        'cal_item.nfi_cfop = tb_natureza_operacao.nop_cfop)'
      
        '   left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empr' +
        'esa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id ' +
        '= tb_nota_fiscal_nfe.nfe_notafiscal)'
      'where '
      '   ('
      '      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)'
      '   and '
      
        '      (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :d' +
        'ata_final)'
      '   and '
      
        '      ((tb_nota_fiscal.nf_modelo = '#39'55'#39') or (tb_nota_fiscal.nf_m' +
        'odelo = '#39'01'#39') or (tb_nota_fiscal.nf_modelo = '#39'06'#39') or (tb_nota_f' +
        'iscal.nf_modelo = '#39'22'#39') or (tb_nota_fiscal.nf_modelo = '#39'29'#39') or ' +
        '(tb_nota_fiscal.nf_modelo = '#39'65'#39'))'
      '   and '
      '      ('
      '         ('
      '            (tb_natureza_operacao.nop_emitir_receber = '#39'E'#39')'
      '         and '
      '            ('
      '               (tb_nota_fiscal.nf_status = '#39'T'#39')'
      '            or '
      '               (tb_nota_fiscal.nf_status = '#39'E'#39')'
      '            or '
      '               (tb_nota_fiscal.nf_status = '#39'C'#39')'
      '            )'
      '         )'
      '      or '
      '         (tb_natureza_operacao.nop_emitir_receber = '#39'R'#39')'
      '      )'
      '   and'
      '      (tb_natureza_operacao.nop_emitir_receber = :Tipo_NF)'
      '   )'
      '   group by nf_dt_emissao,'
      '            tb_nota_fiscal_item.nfi_nota_fiscal,'
      '            tb_nota_fiscal_item.nfi_cfop,'
      '            tb_nota_fiscal.nf_numero,'
      '            tb_nota_fiscal.nf_modelo,'
      '            tb_nota_fiscal.nf_serie,'
      '            tb_nota_fiscal.nf_status,'
      '            Dest_Nome,'
      '            Dest_Estado,'
      '            Agrupar'
      '  order by tb_nota_fiscal.nf_numero, Agrupar')
    Left = 959
    Top = 32
    ParamData = <
      item
        Name = 'NFI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'TIPO_NF'
        DataType = ftString
        ParamType = ptInput
        Size = 1
      end>
    object fdqryREL_SINTEGRA_NFNFI_NOTA_FISCAL: TIntegerField
      FieldName = 'NFI_NOTA_FISCAL'
      Origin = 'NFI_NOTA_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_SINTEGRA_NFNFI_CFOP: TStringField
      FieldName = 'NFI_CFOP'
      Origin = 'NFI_CFOP'
      Size = 4
    end
    object fdqryREL_SINTEGRA_NFNF_NUMERO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_SINTEGRA_NFNF_MODELO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryREL_SINTEGRA_NFNF_SERIE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_SINTEGRA_NFNF_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_STATUS'
      Origin = 'NF_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryREL_SINTEGRA_NFNF_DT_EMISSAO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_SINTEGRA_NFDEST_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_NOME'
      Origin = 'DEST_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_SINTEGRA_NFDEST_ESTADO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_ESTADO'
      Origin = 'DEST_ESTADO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryREL_SINTEGRA_NFVALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_TOTAL'
      Origin = 'VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryREL_SINTEGRA_NFVALOR_SUB_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_SUB_TOTAL'
      Origin = 'VALOR_SUB_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryREL_SINTEGRA_NFVALOR_ICMS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_ICMS'
      Origin = 'VALOR_ICMS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_SINTEGRA_NFVALOR_BC_ICMS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_BC_ICMS'
      Origin = 'VALOR_BC_ICMS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_SINTEGRA_NFVALOR_ST: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_ST'
      Origin = 'VALOR_ST'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_SINTEGRA_NFVALOR_DESPESAS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_DESPESAS'
      Origin = 'VALOR_DESPESAS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryREL_SINTEGRA_NFVALOR_DESCONTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_DESCONTO'
      Origin = 'VALOR_DESCONTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryREL_SINTEGRA_NFVALOR_FRETE: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_FRETE'
      Origin = 'VALOR_FRETE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_SINTEGRA_NFVALOR_SEGURO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_SEGURO'
      Origin = 'VALOR_SEGURO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_SINTEGRA_NFVALOR_IPI: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_IPI'
      Origin = 'VALOR_IPI'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_SINTEGRA_NFAGRUPAR: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'AGRUPAR'
      Origin = 'AGRUPAR'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
  end
  object frxdbdtstREL_SINTEGRA_NF: TfrxDBDataset
    UserName = 'frxDBDatasetREL_SINTEGRA_NF'
    CloseDataSource = False
    FieldAliases.Strings = (
      'NFI_NOTA_FISCAL=NFI_NOTA_FISCAL'
      'NFI_CFOP=NFI_CFOP'
      'NF_NUMERO=NF_NUMERO'
      'NF_MODELO=NF_MODELO'
      'NF_SERIE=NF_SERIE'
      'NF_STATUS=NF_STATUS'
      'NF_DT_EMISSAO=NF_DT_EMISSAO'
      'DEST_NOME=DEST_NOME'
      'DEST_ESTADO=DEST_ESTADO'
      'VALOR_TOTAL=VALOR_TOTAL'
      'VALOR_SUB_TOTAL=VALOR_SUB_TOTAL'
      'VALOR_ICMS=VALOR_ICMS'
      'VALOR_BC_ICMS=VALOR_BC_ICMS'
      'VALOR_ST=VALOR_ST'
      'VALOR_DESPESAS=VALOR_DESPESAS'
      'VALOR_DESCONTO=VALOR_DESCONTO'
      'VALOR_FRETE=VALOR_FRETE'
      'VALOR_SEGURO=VALOR_SEGURO'
      'VALOR_IPI=VALOR_IPI'
      'AGRUPAR=AGRUPAR')
    DataSet = fdqryREL_SINTEGRA_NF
    BCDToCurrency = False
    DataSetOptions = []
    Left = 959
    Top = 184
  end
  object frxdbdtstREL_SINTEGRA_CFOP: TfrxDBDataset
    UserName = 'frxDBDatasetREL_SINTEGRA_CFOP'
    CloseDataSource = False
    FieldAliases.Strings = (
      'NFI_CFOP=NFI_CFOP'
      'NFI_VALOR_DESCONTO=NFI_VALOR_DESCONTO'
      'NFI_VALOR_SEGURO=NFI_VALOR_SEGURO'
      'NFI_VALOR_FRETE=NFI_VALOR_FRETE'
      'NFI_VALOR_DESPESAS=NFI_VALOR_DESPESAS'
      'NFI_VALOR_TOTAL=NFI_VALOR_TOTAL'
      'NFI_VALOR_SUB_TOTAL=NFI_VALOR_SUB_TOTAL'
      'NFI_ICMS_ST_VALOR=NFI_ICMS_ST_VALOR'
      'NFI_IPI_VALOR=NFI_IPI_VALOR')
    DataSet = fdqryREL_SINTEGRA_CFOP
    BCDToCurrency = False
    DataSetOptions = []
    Left = 959
    Top = 288
  end
  object frxrprtREL_SINTEGRA: TfrxReport
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 44393.682541446800000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'procedure MasterData_NOTASOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '    mmLinhaNOTAS.Color := $00EBEBEB'
      '  else'
      '    mmLinhaNOTAS.Color := clWhite;  '
      'end;'
      ''
      'procedure MasterData_CFOPOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '    mmLinhaCFOP.Color := $00EBEBEB'
      '  else'
      '    mmLinhaCFOP.Color := clWhite;    '
      'end;'
      ''
      
        'procedure MasterData_REDUCAOOnBeforePrint(Sender: TfrxComponent)' +
        ';'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '    mmLinhaREDUCAO.Color := $00EBEBEB'
      '  else'
      '    mmLinhaREDUCAO.Color := clWhite;    '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 959
    Top = 336
    Datasets = <
      item
        DataSet = frxdbdtstREL_SINTEGRA_CFOP
        DataSetName = 'frxDBDatasetREL_SINTEGRA_CFOP'
      end
      item
        DataSet = frxdbdtstREL_SINTEGRA_NF
        DataSetName = 'frxDBDatasetREL_SINTEGRA_NF'
      end
      item
        DataSet = frxdbdtstREL_REDUCAO_Z
        DataSetName = 'frxDBDatasetREL_SINTEGRA_RED_Z'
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
        Name = 'vTemDados'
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
    object RelSintegra: TfrxReportPage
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
      TitleBeforeHeader = False
      OnAfterPrint = 'RelSintegraOnAfterPrint'
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 672.756340000000000000
        Width = 1046.929810000000000000
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 1.000000000000000000
          Width = 619.842920000000000000
          Height = 18.897650000000000000
          AutoWidth = True
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 971.339210000000000000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
        end
      end
      object MasterData_NOTAS: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897637800000000000
        Top = 234.330860000000000000
        Width = 1046.929810000000000000
        OnBeforePrint = 'MasterData_NOTASOnBeforePrint'
        DataSet = frxdbdtstREL_SINTEGRA_NF
        DataSetName = 'frxDBDatasetREL_SINTEGRA_NF'
        PrintIfDetailEmpty = True
        RowCount = 0
        object mmLinhaNOTAS: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object frxDBDatasetREL_SINTEGRA_NFNF_DT_EMISSAO: TfrxMemoView
          AllowVectorExport = True
          Top = 1.511811023622040000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataField = 'NF_DT_EMISSAO'
          DataSet = frxdbdtstREL_SINTEGRA_NF
          DataSetName = 'frxDBDatasetREL_SINTEGRA_NF'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_SINTEGRA_NF."NF_DT_EMISSAO"]')
          ParentFont = False
        end
        object frxDBDatasetREL_SINTEGRA_NFNF_NUMERO: TfrxMemoView
          AllowVectorExport = True
          Left = 81.000000000000000000
          Top = 1.511811023622040000
          Width = 71.811070000000000000
          Height = 15.118110240000000000
          DataField = 'NF_NUMERO'
          DataSet = frxdbdtstREL_SINTEGRA_NF
          DataSetName = 'frxDBDatasetREL_SINTEGRA_NF'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_SINTEGRA_NF."NF_NUMERO"]')
          ParentFont = False
        end
        object frxDBDatasetREL_SINTEGRA_NFNF_MODELO: TfrxMemoView
          AllowVectorExport = True
          Left = 156.000000000000000000
          Top = 1.511811023622040000
          Width = 30.236240000000000000
          Height = 15.118110240000000000
          DataField = 'NF_MODELO'
          DataSet = frxdbdtstREL_SINTEGRA_NF
          DataSetName = 'frxDBDatasetREL_SINTEGRA_NF'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_SINTEGRA_NF."NF_MODELO"]')
          ParentFont = False
        end
        object frxDBDatasetREL_SINTEGRA_NFNF_SERIE: TfrxMemoView
          AllowVectorExport = True
          Left = 189.000000000000000000
          Top = 1.511811023622040000
          Width = 30.236240000000000000
          Height = 15.118110240000000000
          DataField = 'NF_SERIE'
          DataSet = frxdbdtstREL_SINTEGRA_NF
          DataSetName = 'frxDBDatasetREL_SINTEGRA_NF'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_SINTEGRA_NF."NF_SERIE"]')
          ParentFont = False
        end
        object frxDBDatasetREL_SINTEGRA_NFNFI_CFOP: TfrxMemoView
          AllowVectorExport = True
          Left = 625.566532210000000000
          Top = 1.511811020000010000
          Width = 34.015770000000000000
          Height = 15.118110240000000000
          DataField = 'NFI_CFOP'
          DataSet = frxdbdtstREL_SINTEGRA_NF
          DataSetName = 'frxDBDatasetREL_SINTEGRA_NF'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_SINTEGRA_NF."NFI_CFOP"]')
          ParentFont = False
        end
        object frxDBDatasetREL_SINTEGRA_NFDEST_NOME: TfrxMemoView
          AllowVectorExport = True
          Left = 221.000000000000000000
          Top = 1.511811020000010000
          Width = 400.629921260000000000
          Height = 15.118110240000000000
          DataField = 'DEST_NOME'
          DataSet = frxdbdtstREL_SINTEGRA_NF
          DataSetName = 'frxDBDatasetREL_SINTEGRA_NF'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_SINTEGRA_NF."DEST_NOME"]')
          ParentFont = False
        end
        object frxDBDatasetREL_SINTEGRA_CFOPNFI_VALOR_TOTAL1: TfrxMemoView
          AllowVectorExport = True
          Left = 662.000000000000000000
          Top = 1.511811023622040000
          Width = 86.929190000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_SINTEGRA_CFOP
          DataSetName = 'frxDBDatasetREL_SINTEGRA_CFOP'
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
            '[frxDBDatasetREL_SINTEGRA_NF."VALOR_TOTAL"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 751.000000000000000000
          Top = 1.511811023622040000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_SINTEGRA_CFOP
          DataSetName = 'frxDBDatasetREL_SINTEGRA_CFOP'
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
            '[frxDBDatasetREL_SINTEGRA_NF."VALOR_BC_ICMS"]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 826.000000000000000000
          Top = 1.511811023622040000
          Width = 71.811023620000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_SINTEGRA_CFOP
          DataSetName = 'frxDBDatasetREL_SINTEGRA_CFOP'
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
            '[frxDBDatasetREL_SINTEGRA_NF."VALOR_ICMS"]')
          ParentFont = False
        end
        object frxDBDatasetREL_SINTEGRA_NFVALOR_ST: TfrxMemoView
          AllowVectorExport = True
          Left = 901.000000000000000000
          Top = 1.511811023622040000
          Width = 71.811023620000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_SINTEGRA_NF
          DataSetName = 'frxDBDatasetREL_SINTEGRA_NF'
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
            '[frxDBDatasetREL_SINTEGRA_NF."VALOR_ST"]')
          ParentFont = False
        end
        object frxDBDatasetREL_SINTEGRA_NFVALOR_IPI: TfrxMemoView
          AllowVectorExport = True
          Left = 975.000000000000000000
          Top = 1.511811023622040000
          Width = 71.811023620000000000
          Height = 15.118120000000000000
          DataField = 'VALOR_IPI'
          DataSet = frxdbdtstREL_SINTEGRA_NF
          DataSetName = 'frxDBDatasetREL_SINTEGRA_NF'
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
            '[frxDBDatasetREL_SINTEGRA_NF."VALOR_IPI"]')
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
        Height = 85.054465840000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 683.629723540000000000
          Top = 35.015745590000000000
          Width = 362.834880000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vEndEmpresa1]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 683.629723540000000000
          Top = 64.251966060000000000
          Width = 362.834880000000000000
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
          Top = 3.779530000000000000
          Width = 676.173470000000000000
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
          Top = 34.015770000000000000
          Width = 627.338900000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 68.031540000000000000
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
          Left = 683.630167800000000000
          Top = 7.779530000000000000
          Width = 362.834648110000000000
          Height = 18.897637800000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[vNomeEmpresa]')
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 194.315090000000000000
          Top = 68.031540000000000000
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
      end
      object MasterData_CFOP: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 20.787401570000000000
        Top = 544.252320000000000000
        Width = 1046.929810000000000000
        OnBeforePrint = 'MasterData_CFOPOnBeforePrint'
        DataSet = frxdbdtstREL_SINTEGRA_CFOP
        DataSetName = 'frxDBDatasetREL_SINTEGRA_CFOP'
        RowCount = 0
        object mmLinhaCFOP: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          AllowVectorExport = True
          Top = 1.133858267716510000
          Width = 68.031540000000000000
          Height = 18.897640240000000000
          DataField = 'NFI_CFOP'
          DataSet = frxdbdtstREL_SINTEGRA_CFOP
          DataSetName = 'frxDBDatasetREL_SINTEGRA_CFOP'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_SINTEGRA_CFOP."NFI_CFOP"]')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          AllowVectorExport = True
          Left = 71.000000000000000000
          Top = 1.133858270000020000
          Width = 136.063080000000000000
          Height = 18.897640240000000000
          DataField = 'NFI_VALOR_TOTAL'
          DataSet = frxdbdtstREL_SINTEGRA_CFOP
          DataSetName = 'frxDBDatasetREL_SINTEGRA_CFOP'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_SINTEGRA_CFOP."NFI_VALOR_TOTAL"]')
          ParentFont = False
        end
      end
      object Footer_NOTAS: TfrxFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 275.905690000000000000
        Width = 1046.929810000000000000
        object Memo46: TfrxMemoView
          AllowVectorExport = True
          Top = 1.829622379999990000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Qtde Reg.: [COUNT(MasterData_NOTAS)]')
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          AllowVectorExport = True
          Left = 661.000000000000000000
          Top = 1.829622380000000000
          Width = 86.929190000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_SINTEGRA_CFOP
          DataSetName = 'frxDBDatasetREL_SINTEGRA_CFOP'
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
            
              '[SUM(<frxDBDatasetREL_SINTEGRA_NF."VALOR_TOTAL">,MasterData_NOTA' +
              'S)]')
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          AllowVectorExport = True
          Left = 751.000000000000000000
          Top = 1.829622379999990000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_SINTEGRA_CFOP
          DataSetName = 'frxDBDatasetREL_SINTEGRA_CFOP'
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
            
              '[SUM(<frxDBDatasetREL_SINTEGRA_NF."VALOR_BC_ICMS">,MasterData_NO' +
              'TAS)]')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          AllowVectorExport = True
          Left = 826.000000000000000000
          Top = 1.829622379999990000
          Width = 71.811023620000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_SINTEGRA_CFOP
          DataSetName = 'frxDBDatasetREL_SINTEGRA_CFOP'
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
            
              '[SUM(<frxDBDatasetREL_SINTEGRA_NF."VALOR_ICMS">,MasterData_NOTAS' +
              ')]')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          AllowVectorExport = True
          Left = 901.000000000000000000
          Top = 1.829622379999990000
          Width = 71.811023620000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_SINTEGRA_NF
          DataSetName = 'frxDBDatasetREL_SINTEGRA_NF'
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
            '[SUM(<frxDBDatasetREL_SINTEGRA_NF."VALOR_ST">,MasterData_NOTAS)]')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          AllowVectorExport = True
          Left = 975.000000000000000000
          Top = 1.829622379999990000
          Width = 71.811023620000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_SINTEGRA_NF
          DataSetName = 'frxDBDatasetREL_SINTEGRA_NF'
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
            
              '[SUM(<frxDBDatasetREL_SINTEGRA_NF."VALOR_IPI">,MasterData_NOTAS)' +
              ']')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          AllowVectorExport = True
          Left = 565.000000000000000000
          Top = 1.829622379999990000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
        end
      end
      object Header_CFOP: TfrxHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 44.598425200000000000
        Top = 476.220780000000000000
        Width = 1046.929810000000000000
        object Memo3: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 44.598425200000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 29.480314960000000000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_SINTEGRA_CFOP
          DataSetName = 'frxDBDatasetREL_SINTEGRA_CFOP'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'CFOP')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 71.000000000000000000
          Top = 29.480314960000000000
          Width = 136.063080000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_SINTEGRA_CFOP
          DataSetName = 'frxDBDatasetREL_SINTEGRA_CFOP'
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
            'Valor Total')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 2.369510950000010000
          Width = 676.173470000000000000
          Height = 26.456710000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Resumo CFOP')
          ParentFont = False
        end
      end
      object Footer_CFOP: TfrxFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 20.787401570000000000
        Top = 589.606680000000000000
        Width = 1046.929810000000000000
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 71.000000000000000000
          Top = 1.135126190000050000
          Width = 136.063080000000000000
          Height = 18.897640240000000000
          DataSet = frxdbdtstREL_SINTEGRA_CFOP
          DataSetName = 'frxDBDatasetREL_SINTEGRA_CFOP'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetREL_SINTEGRA_CFOP."NFI_VALOR_TOTAL">,MasterDat' +
              'a_CFOP)]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 0.952380950000000000
          Top = 1.135126190000050000
          Width = 68.031540000000000000
          Height = 18.897640240000000000
          DataSet = frxdbdtstREL_SINTEGRA_CFOP
          DataSetName = 'frxDBDatasetREL_SINTEGRA_CFOP'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'TOTAL')
          ParentFont = False
        end
      end
      object Header_NOTAS: TfrxHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 44.598425196850400000
        Top = 166.299320000000000000
        Width = 1046.929810000000000000
        object Memo31: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 44.598425196850400000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 44.598425196850400000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 0.952380950000000000
          Top = 29.480314956850400000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_SINTEGRA_NF
          DataSetName = 'frxDBDatasetREL_SINTEGRA_NF'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Data Emiss'#227'o')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 81.952380950000000000
          Top = 29.480314956850400000
          Width = 71.811070000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_SINTEGRA_NF
          DataSetName = 'frxDBDatasetREL_SINTEGRA_NF'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'N'#250'mero NF')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 156.952380950000000000
          Top = 29.480314956850400000
          Width = 30.236240000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_SINTEGRA_NF
          DataSetName = 'frxDBDatasetREL_SINTEGRA_NF'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Mod.')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 189.952380950000000000
          Top = 29.480314956850400000
          Width = 30.236240000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_SINTEGRA_NF
          DataSetName = 'frxDBDatasetREL_SINTEGRA_NF'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Ser.')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 625.566532210000000000
          Top = 29.480314956850400000
          Width = 34.015770000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_SINTEGRA_NF
          DataSetName = 'frxDBDatasetREL_SINTEGRA_NF'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'CFOP')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 221.952380950000000000
          Top = 29.480314956850400000
          Width = 400.629921260000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_SINTEGRA_NF
          DataSetName = 'frxDBDatasetREL_SINTEGRA_NF'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Raz'#227'o Social')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 662.952380950000000000
          Top = 29.480305196850400000
          Width = 86.929190000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_SINTEGRA_CFOP
          DataSetName = 'frxDBDatasetREL_SINTEGRA_CFOP'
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
            'Valor Total')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 751.952380950000000000
          Top = 29.480305196850400000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_SINTEGRA_CFOP
          DataSetName = 'frxDBDatasetREL_SINTEGRA_CFOP'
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
            'Base ICMS')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 826.952380950000000000
          Top = 29.480305196850400000
          Width = 71.811023620000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_SINTEGRA_CFOP
          DataSetName = 'frxDBDatasetREL_SINTEGRA_CFOP'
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
            'Valor ICMS')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 901.952380950000000000
          Top = 29.480305196850400000
          Width = 71.811023620000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_SINTEGRA_NF
          DataSetName = 'frxDBDatasetREL_SINTEGRA_NF'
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
            'Valor ST')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 975.952380950000000000
          Top = 29.480305196850400000
          Width = 71.811023620000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_SINTEGRA_NF
          DataSetName = 'frxDBDatasetREL_SINTEGRA_NF'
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
            'Valor IPI')
          ParentFont = False
        end
        object Memo58: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Width = 676.173470000000000000
          Height = 26.456710000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Resumo Notas Fiscais')
          ParentFont = False
        end
      end
      object Header_REDUCAO: TfrxHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 44.598425200000000000
        Top = 321.260050000000000000
        Width = 1046.929810000000000000
        object Memo34: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 44.598425200000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Width = 480.000310000000000000
          Height = 29.480305200000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Resumo Cupons')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 81.952380950000000000
          Top = 28.480314960000000000
          Width = 152.418987150000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_SINTEGRA_CFOP
          DataSetName = 'frxDBDatasetREL_SINTEGRA_CFOP'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'N'#250'mero S'#233'rie ECF')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 282.142857130000000000
          Top = 28.480314960000000000
          Width = 43.930119050000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_SINTEGRA_CFOP
          DataSetName = 'frxDBDatasetREL_SINTEGRA_CFOP'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'CFOP')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 0.952380950000000000
          Top = 28.480314960000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Data Emiss'#227'o')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 236.000000000000000000
          Top = 28.480314960000000000
          Width = 43.930119050000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_SINTEGRA_CFOP
          DataSetName = 'frxDBDatasetREL_SINTEGRA_CFOP'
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
            'CRZ')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 327.619047620000000000
          Top = 28.480314960000000000
          Width = 86.929190000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_SINTEGRA_CFOP
          DataSetName = 'frxDBDatasetREL_SINTEGRA_CFOP'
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
            'Valor Total')
          ParentFont = False
        end
      end
      object MasterData_REDUCAO: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897637795275600000
        Top = 389.291590000000000000
        Width = 1046.929810000000000000
        OnBeforePrint = 'MasterData_REDUCAOOnBeforePrint'
        DataSet = frxdbdtstREL_REDUCAO_Z
        DataSetName = 'frxDBDatasetREL_SINTEGRA_RED_Z'
        RowCount = 0
        object mmLinhaReducao: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 18.897637795275600000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Left = 0.952380950000000000
          Top = 2.133858270000020000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataField = 'RDZ_DATA_MOVIMENTO'
          DataSet = frxdbdtstREL_REDUCAO_Z
          DataSetName = 'frxDBDatasetREL_SINTEGRA_RED_Z'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_SINTEGRA_RED_Z."RDZ_DATA_MOVIMENTO"]')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          AllowVectorExport = True
          Left = 81.952380950000000000
          Top = 2.133858270000020000
          Width = 152.418987150000000000
          Height = 15.118110240000000000
          DataField = 'ECF_NUMERO_SERIE'
          DataSet = frxdbdtstREL_REDUCAO_Z
          DataSetName = 'frxDBDatasetREL_SINTEGRA_RED_Z'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_SINTEGRA_RED_Z."ECF_NUMERO_SERIE"]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          AllowVectorExport = True
          Left = 236.000000000000000000
          Top = 2.133858270000020000
          Width = 43.930119050000000000
          Height = 15.118110240000000000
          DataField = 'RDZ_CRZ'
          DataSet = frxdbdtstREL_REDUCAO_Z
          DataSetName = 'frxDBDatasetREL_SINTEGRA_RED_Z'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_SINTEGRA_RED_Z."RDZ_CRZ"]')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          AllowVectorExport = True
          Left = 282.142857130000000000
          Top = 2.133858270000020000
          Width = 43.930119050000000000
          Height = 15.118110240000000000
          DataField = 'RDZI_CFOP'
          DataSet = frxdbdtstREL_REDUCAO_Z
          DataSetName = 'frxDBDatasetREL_SINTEGRA_RED_Z'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_SINTEGRA_RED_Z."RDZI_CFOP"]')
          ParentFont = False
        end
        object Memo54: TfrxMemoView
          AllowVectorExport = True
          Left = 327.619047620000000000
          Top = 2.133858270000020000
          Width = 86.929190000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_REDUCAO_Z
          DataSetName = 'frxDBDatasetREL_SINTEGRA_RED_Z'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_SINTEGRA_RED_Z."RDZI_TOTAL"]')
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
        Top = 430.866420000000000000
        Width = 1046.929810000000000000
        object Memo55: TfrxMemoView
          AllowVectorExport = True
          Top = 1.304575710000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Qtde Reg.: [COUNT(MasterData_REDUCAO)]')
          ParentFont = False
        end
        object Memo56: TfrxMemoView
          AllowVectorExport = True
          Left = 327.619047620000000000
          Top = 1.304575710000000000
          Width = 86.929190000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_SINTEGRA_CFOP
          DataSetName = 'frxDBDatasetREL_SINTEGRA_CFOP'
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
            
              '[SUM(<frxDBDatasetREL_SINTEGRA_RED_Z."RDZI_TOTAL">,MasterData_RE' +
              'DUCAO)]')
          ParentFont = False
        end
        object Memo57: TfrxMemoView
          AllowVectorExport = True
          Left = 231.584726180000000000
          Top = 1.304575710000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
        end
      end
    end
  end
  object fdqryREL_REDUCAO_Z: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSintegra
    SQL.Strings = (
      'select'
      '   tb_ecf.ecf_numero_serie,'
      
        '   case tb_ecf_reducao_z_item.rdzi_tipo when '#39'Substituicao'#39' then' +
        ' '#39'5405'#39
      '                                        else '#39'5102'#39
      '   end as rdzi_cfop,'
      '   tb_ecf_reducao_z.rdz_crz,'
      '   tb_ecf_reducao_z.rdz_data_movimento,'
      
        '   sum(coalesce(tb_ecf_reducao_z_item.rdzi_total, 0)) as rdzi_to' +
        'tal'
      'from tb_ecf_reducao_z_item'
      
        '   left outer join tb_ecf_reducao_z on (tb_ecf_reducao_z_item.rd' +
        'zi_empresa = tb_ecf_reducao_z.rdz_empresa) and (tb_ecf_reducao_z' +
        '_item.rdzi_red = tb_ecf_reducao_z.rdz_id)'
      
        '   left outer join tb_ecf on (tb_ecf_reducao_z.rdz_empresa = tb_' +
        'ecf.ecf_empresa) and (tb_ecf_reducao_z.rdz_ecf = tb_ecf.ecf_id)'
      'where'
      '     ('
      '        (tb_ecf_reducao_z_item.rdzi_empresa = :rdzi_empresa)'
      '     and'
      '        (tb_ecf_reducao_z_item.rdzi_descricao = '#39'ALIQUOTA'#39')'
      '     and'
      '        (tb_ecf_reducao_z_item.rdzi_total > 0)'
      '     and'
      
        '        (tb_ecf_reducao_z.rdz_data_movimento between :data_inici' +
        'al and :data_final)'
      '     )'
      'group by rdzi_cfop,'
      '         tb_ecf_reducao_z.rdz_crz,'
      '         tb_ecf_reducao_z.rdz_data_movimento,'
      '         tb_ecf.ecf_numero_serie'
      ''
      'order by tb_ecf.ecf_numero_serie,'
      '         tb_ecf_reducao_z.rdz_data_movimento,'
      '         tb_ecf_reducao_z.rdz_crz')
    Left = 959
    Top = 88
    ParamData = <
      item
        Name = 'RDZI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryREL_REDUCAO_ZECF_NUMERO_SERIE: TStringField
      FieldName = 'ECF_NUMERO_SERIE'
      Origin = 'ECF_NUMERO_SERIE'
      Size = 30
    end
    object fdqryREL_REDUCAO_ZRDZI_CFOP: TStringField
      FieldName = 'RDZI_CFOP'
      Origin = 'RDZI_CFOP'
      Required = True
      FixedChar = True
      Size = 4
    end
    object fdqryREL_REDUCAO_ZRDZ_CRZ: TStringField
      FieldName = 'RDZ_CRZ'
      Origin = 'RDZ_CRZ'
      Size = 6
    end
    object fdqryREL_REDUCAO_ZRDZ_DATA_MOVIMENTO: TDateField
      FieldName = 'RDZ_DATA_MOVIMENTO'
      Origin = 'RDZ_DATA_MOVIMENTO'
    end
    object fdqryREL_REDUCAO_ZRDZI_TOTAL: TBCDField
      FieldName = 'RDZI_TOTAL'
      Origin = 'RDZI_TOTAL'
      Precision = 18
      Size = 2
    end
  end
  object frxdbdtstREL_REDUCAO_Z: TfrxDBDataset
    UserName = 'frxDBDatasetREL_SINTEGRA_RED_Z'
    CloseDataSource = False
    FieldAliases.Strings = (
      'ECF_NUMERO_SERIE=ECF_NUMERO_SERIE'
      'RDZI_CFOP=RDZI_CFOP'
      'RDZ_CRZ=RDZ_CRZ'
      'RDZ_DATA_MOVIMENTO=RDZ_DATA_MOVIMENTO'
      'RDZI_TOTAL=RDZI_TOTAL')
    DataSet = fdqryREL_REDUCAO_Z
    BCDToCurrency = False
    DataSetOptions = []
    Left = 959
    Top = 240
  end
  object fdqryPESQUISA_INVENTARIO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSintegra
    SQL.Strings = (
      'select '
      '    tb_inventario.inv_id,'
      '    tb_inventario.inv_data,'
      '    tb_inventario.inv_perc_estoque,'
      '    tb_inventario.inv_perc_preco,'
      '    tb_inventario.inv_valor,'
      '    case tb_inventario.inv_gerar_acerto when '#39'S'#39' then '#39'SIM'#39
      '                                        when '#39'N'#39' then '#39'N'#195'O'#39
      '    end as inv_gerar_acerto,'
      '    case tb_inventario.inv_qual_preco when '#39'C'#39' then '#39'CUSTO'#39
      '                                      when '#39'V'#39' then '#39'VENDA'#39
      '                                      when '#39'M'#39' then '#39'M'#201'DIO'#39
      '    end as inv_qual_preco'
      'from tb_inventario'
      'where'
      '    ((tb_inventario.inv_empresa = :inv_empresa)'
      '  and '
      '   (tb_inventario.inv_qual_estoque = '#39'L'#39'))'
      'order by tb_inventario.inv_data desc')
    Left = 705
    Top = 305
    ParamData = <
      item
        Name = 'INV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPESQUISA_INVENTARIOINV_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      DisplayWidth = 8
      FieldName = 'INV_ID'
      Origin = 'INV_ID'
    end
    object fdqryPESQUISA_INVENTARIOINV_DATA: TDateField
      DisplayLabel = 'Dt. Invent'#225'rio'
      DisplayWidth = 13
      FieldName = 'INV_DATA'
      Origin = 'INV_DATA'
    end
    object fdqryPESQUISA_INVENTARIOINV_VALOR: TBCDField
      DisplayLabel = 'Vlr Invent'#225'rio'
      DisplayWidth = 16
      FieldName = 'INV_VALOR'
      Origin = 'INV_VALOR'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_INVENTARIOINV_PERC_ESTOQUE: TBCDField
      Alignment = taCenter
      DisplayLabel = 'Estoque(%)'
      DisplayWidth = 10
      FieldName = 'INV_PERC_ESTOQUE'
      Origin = 'INV_PERC_ESTOQUE'
      DisplayFormat = ',0.00'
      Precision = 18
    end
    object fdqryPESQUISA_INVENTARIOINV_QUAL_PRECO: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Unit'#225'rio'
      DisplayWidth = 10
      FieldName = 'INV_QUAL_PRECO'
      Origin = 'INV_QUAL_PRECO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 5
    end
    object fdqryPESQUISA_INVENTARIOINV_PERC_PRECO: TBCDField
      DisplayLabel = 'Pre'#231'o(%)'
      DisplayWidth = 10
      FieldName = 'INV_PERC_PRECO'
      Origin = 'INV_PERC_PRECO'
      Precision = 18
    end
    object fdqryPESQUISA_INVENTARIOINV_GERAR_ACERTO: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Acerto?'
      DisplayWidth = 10
      FieldName = 'INV_GERAR_ACERTO'
      Origin = 'INV_GERAR_ACERTO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 3
    end
  end
  object dsPESQUISA_INVENTARIO: TDataSource
    DataSet = fdqryPESQUISA_INVENTARIO
    Left = 705
    Top = 353
  end
  object fdqryLISTA_CONHECIMENTO_TRANSP: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSintegra
    SQL.Strings = (
      'select '
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cliente.cli_ie_rg,'
      '    tb_cliente.cli_tipo_pessoa,'
      '    tb_conhecimento_transp.cte_dt_emissao,'
      '    tb_estado.est_sigla,'
      '    tb_conhecimento_transp.cte_modelo,'
      '    tb_conhecimento_transp.cte_serie,'
      '    tb_conhecimento_transp.cte_numero,'
      '    tb_conhecimento_transp.cte_cfop,'
      '    tb_conhecimento_transp.cte_valor_total,'
      '    tb_conhecimento_transp.cte_icms_bc,'
      '    tb_conhecimento_transp.cte_icms_valor,'
      '    tb_conhecimento_transp.cte_status,'
      '    tb_conhecimento_transp.cte_ind_tomador,'
      '    tb_conhecimento_transp.cte_id'
      'from tb_conhecimento_transp'
      
        '   left outer join tb_conhecimento_transp_cte on (tb_conheciment' +
        'o_transp.cte_empresa = tb_conhecimento_transp_cte.cte_empresa) a' +
        'nd '
      
        '                                                 (tb_conheciment' +
        'o_transp.cte_id = tb_conhecimento_transp_cte.cte_conhec_transp)'
      
        '   left outer join tb_cliente on (tb_conhecimento_transp.cte_emp' +
        'resa = tb_cliente.cli_empresa) and '
      
        '                                 (tb_conhecimento_transp.cte_tom' +
        'ardor = tb_cliente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      'where '
      '   ('
      '      (tb_conhecimento_transp.cte_empresa = :cte_empresa)'
      '   and '
      '      (tb_conhecimento_transp.cte_status in ('#39'T'#39', '#39'E'#39'))'
      '   and'
      
        '      (tb_conhecimento_transp.cte_dt_emissao between :data_inici' +
        'al and :data_final)'
      '   )'
      
        'order by tb_conhecimento_transp.cte_dt_emissao, tb_conhecimento_' +
        'transp.cte_id')
    Left = 336
    Top = 184
    ParamData = <
      item
        Name = 'CTE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_CONHECIMENTO_TRANSPCLI_CNPJ_CPF: TStringField
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      Size = 14
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCLI_IE_RG: TStringField
      FieldName = 'CLI_IE_RG'
      Origin = 'CLI_IE_RG'
      Size = 18
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCLI_TIPO_PESSOA: TStringField
      FieldName = 'CLI_TIPO_PESSOA'
      Origin = 'CLI_TIPO_PESSOA'
      Size = 1
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_DT_EMISSAO: TDateField
      FieldName = 'CTE_DT_EMISSAO'
      Origin = 'CTE_DT_EMISSAO'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPEST_SIGLA: TStringField
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_MODELO: TStringField
      FieldName = 'CTE_MODELO'
      Origin = 'CTE_MODELO'
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_SERIE: TIntegerField
      FieldName = 'CTE_SERIE'
      Origin = 'CTE_SERIE'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_NUMERO: TIntegerField
      FieldName = 'CTE_NUMERO'
      Origin = 'CTE_NUMERO'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_CFOP: TStringField
      FieldName = 'CTE_CFOP'
      Origin = 'CTE_CFOP'
      Size = 4
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_VALOR_TOTAL: TBCDField
      FieldName = 'CTE_VALOR_TOTAL'
      Origin = 'CTE_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_ICMS_BC: TBCDField
      FieldName = 'CTE_ICMS_BC'
      Origin = 'CTE_ICMS_BC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_ICMS_VALOR: TBCDField
      FieldName = 'CTE_ICMS_VALOR'
      Origin = 'CTE_ICMS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_STATUS: TStringField
      FieldName = 'CTE_STATUS'
      Origin = 'CTE_STATUS'
      Size = 1
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_IND_TOMADOR: TIntegerField
      FieldName = 'CTE_IND_TOMADOR'
      Origin = 'CTE_IND_TOMADOR'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_ID: TIntegerField
      FieldName = 'CTE_ID'
      Origin = 'CTE_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
  end
  object fdqryLISTA_CONHECIMENTO_TRANSP_DOCS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSintegra
    SQL.Strings = (
      'select '
      '    tb_conhecimento_transp_docs.ctd_empresa,'
      '    tb_conhecimento_transp_docs.ctd_conhec_transp,'
      '    tb_conhecimento_transp_docs.ctd_sequencia,'
      '    tb_conhecimento_transp_docs.ctd_tipo,'
      '    tb_conhecimento_transp_docs.ctd_nota_fiscal,'
      '    tb_conhecimento_transp_docs.ctd_chave_acesso,'
      '    tb_conhecimento_transp_docs.ctd_valor_total,'
      '    tb_conhecimento_transp_docs.ctd_peso,'
      '    tb_conhecimento_transp_docs.ctd_pin,'
      '    tb_conhecimento_transp_docs.ctd_numero,'
      '    tb_conhecimento_transp_docs.ctd_modelo,'
      '    tb_conhecimento_transp_docs.ctd_serie,'
      '    tb_conhecimento_transp_docs.ctd_xml,'
      '    tb_conhecimento_transp_docs.ctd_tpdoc,'
      '    tb_conhecimento_transp_docs.ctd_desc_outros_doc,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cliente.cli_ie_rg,'
      '    tb_estado.est_sigla,'
      '    tb_transp_remetente.ctp_cnpj_cpf as rem_cnpj_cpf,'
      '    tb_transp_remetente.ctp_ie as rem_ie,'
      '    tb_transp_remetente.ctp_uf as rem_uf,'
      '    tb_transp_pessoas_dest.ctp_cnpj_cpf as dest_cnpj_cpf,'
      '    tb_transp_pessoas_dest.ctp_ie as dest_ie,'
      '    tb_transp_pessoas_dest.ctp_uf as dest_uf,'
      '    tb_conhecimento_transp.cte_ind_tomador,'
      '    tb_conhecimento_transp.cte_dt_emissao,'
      '    tb_conhecimento_transp.cte_modelo,'
      '    tb_conhecimento_transp.cte_serie,'
      '    tb_conhecimento_transp.cte_numero '
      'from tb_conhecimento_transp_docs'
      
        '   left outer join tb_conhecimento_transp on (tb_conhecimento_tr' +
        'ansp_docs.ctd_empresa = tb_conhecimento_transp.cte_empresa) and '
      
        '                                             (tb_conhecimento_tr' +
        'ansp_docs.ctd_conhec_transp = tb_conhecimento_transp.cte_id)'
      
        '   left outer join tb_cliente on (tb_conhecimento_transp_docs.ct' +
        'd_empresa = tb_cliente.cli_empresa) and '
      
        '                                 (tb_conhecimento_transp.cte_tom' +
        'ardor = tb_cliente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_conhecimento_transp_pessoas tb_transp_reme' +
        'tente on (tb_conhecimento_transp.cte_remetente = tb_transp_remet' +
        'ente.ctp_id)'
      
        '   left outer join tb_conhecimento_transp_pessoas tb_transp_pess' +
        'oas_dest on (tb_conhecimento_transp.cte_destinatario = tb_transp' +
        '_pessoas_dest.ctp_id)'
      'where '
      '   ('
      '      (tb_conhecimento_transp_docs.ctd_empresa = :ctd_empresa)'
      '   and '
      '      (tb_conhecimento_transp.cte_status in ('#39'T'#39', '#39'E'#39'))'
      '   and '
      
        '      (tb_conhecimento_transp.cte_dt_emissao between :data_inici' +
        'al and :data_final)'
      '   )'
      
        'order by tb_conhecimento_transp.cte_dt_emissao, tb_conhecimento_' +
        'transp.cte_id')
    Left = 336
    Top = 232
    ParamData = <
      item
        Name = 'CTD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_EMPRESA: TIntegerField
      FieldName = 'CTD_EMPRESA'
      Origin = 'CTD_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_CONHEC_TRANSP: TIntegerField
      FieldName = 'CTD_CONHEC_TRANSP'
      Origin = 'CTD_CONHEC_TRANSP'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_SEQUENCIA: TIntegerField
      FieldName = 'CTD_SEQUENCIA'
      Origin = 'CTD_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_TIPO: TStringField
      FieldName = 'CTD_TIPO'
      Origin = 'CTD_TIPO'
      Size = 3
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_NOTA_FISCAL: TIntegerField
      FieldName = 'CTD_NOTA_FISCAL'
      Origin = 'CTD_NOTA_FISCAL'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_CHAVE_ACESSO: TStringField
      FieldName = 'CTD_CHAVE_ACESSO'
      Origin = 'CTD_CHAVE_ACESSO'
      Size = 44
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_VALOR_TOTAL: TBCDField
      FieldName = 'CTD_VALOR_TOTAL'
      Origin = 'CTD_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_PESO: TBCDField
      FieldName = 'CTD_PESO'
      Origin = 'CTD_PESO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_PIN: TStringField
      FieldName = 'CTD_PIN'
      Origin = 'CTD_PIN'
      Size = 10
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_NUMERO: TIntegerField
      FieldName = 'CTD_NUMERO'
      Origin = 'CTD_NUMERO'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_MODELO: TIntegerField
      FieldName = 'CTD_MODELO'
      Origin = 'CTD_MODELO'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_SERIE: TIntegerField
      FieldName = 'CTD_SERIE'
      Origin = 'CTD_SERIE'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_XML: TBlobField
      FieldName = 'CTD_XML'
      Origin = 'CTD_XML'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_TPDOC: TStringField
      FieldName = 'CTD_TPDOC'
      Origin = 'CTD_TPDOC'
      Size = 10
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_DESC_OUTROS_DOC: TStringField
      FieldName = 'CTD_DESC_OUTROS_DOC'
      Origin = 'CTD_DESC_OUTROS_DOC'
      Size = 100
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCLI_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCLI_IE_RG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_IE_RG'
      Origin = 'CLI_IE_RG'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSREM_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REM_CNPJ_CPF'
      Origin = 'CTP_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSREM_IE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REM_IE'
      Origin = 'CTP_IE'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSREM_UF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REM_UF'
      Origin = 'CTP_UF'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSDEST_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_CNPJ_CPF'
      Origin = 'CTP_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSDEST_IE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_IE'
      Origin = 'CTP_IE'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSDEST_UF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_UF'
      Origin = 'CTP_UF'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTE_IND_TOMADOR: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CTE_IND_TOMADOR'
      Origin = 'CTE_IND_TOMADOR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTE_DT_EMISSAO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'CTE_DT_EMISSAO'
      Origin = 'CTE_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTE_MODELO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CTE_MODELO'
      Origin = 'CTE_MODELO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTE_SERIE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CTE_SERIE'
      Origin = 'CTE_SERIE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTE_NUMERO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CTE_NUMERO'
      Origin = 'CTE_NUMERO'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object fdqryREGISTRO_61_NFCE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSintegra
    SQL.Strings = (
      'select '
      '    (tb_nota_fiscal.nf_dt_emissao) as nf_data_saida,'
      '    tb_nota_fiscal.nf_serie,'
      '    Min(tb_nota_fiscal.nf_numero) as nfc_id_Min,'
      '    Max(tb_nota_fiscal.nf_numero) as nfc_id_Max,'
      
        '    Sum(coalesce(tb_nota_fiscal_item.nfi_valor_total, 0)) as nfc' +
        'i_valor_total,'
      
        '    Sum(coalesce(tb_nota_fiscal_item.nfi_icms_valor, 0)) as nfci' +
        '_icms_valor,'
      
        '    Sum(Case when tb_produto_tributo.prdt_tributacao_ecf = '#39'F'#39' T' +
        'hen coalesce(tb_nota_fiscal_item.nfi_valor_total, 0)'
      
        '                                                                ' +
        '    else 0'
      '    end) AS nfci_valor_outras,'
      
        '    Sum(Case when tb_produto_tributo.prdt_tributacao_ecf = '#39'I'#39' T' +
        'hen coalesce(tb_nota_fiscal_item.nfi_valor_total, 0)'
      
        '                                                                ' +
        '    else 0'
      '    end) AS nfci_valor_isentas,'
      
        '    Sum(Case when tb_produto_tributo.prdt_tributacao_ecf = '#39'N'#39' T' +
        'hen coalesce(tb_nota_fiscal_item.nfi_valor_total, 0)'
      
        '                                                                ' +
        '    else 0'
      '    end) AS nfci_valor_nao_tributadas,'
      
        '    Sum(Case when tb_produto_tributo.prdt_tributacao_ecf = '#39'T'#39' T' +
        'hen coalesce(tb_nota_fiscal_item.nfi_valor_total, 0)'
      
        '                                                                ' +
        '    else 0'
      '    end) AS nfci_valor_tributado'
      'from tb_nota_fiscal_item'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_em' +
        'presa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_' +
        'nota_fiscal = tb_nota_fiscal.nf_id)'
      
        '   left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal_nfe.nfe' +
        '_empresa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_nfe.nf' +
        'e_notafiscal = tb_nota_fiscal.nf_id)'
      
        '   left outer join tb_produto_tributo on (tb_nota_fiscal_item.nf' +
        'i_empresa = tb_produto_tributo.prdt_empresa) and (tb_nota_fiscal' +
        '_item.nfi_produto = tb_produto_tributo.prdt_produto)'
      'where '
      '   ('
      '      (tb_nota_fiscal_item.nfi_empresa = :nfc_empresa)'
      '    and'
      
        '      ((tb_nota_fiscal.nf_status <> '#39'C'#39') and ((tb_nota_fiscal.nf' +
        '_status = '#39'T'#39') or (tb_nota_fiscal.nf_status = '#39'E'#39'))'
      '    or'
      
        '      ((tb_nota_fiscal.nf_status <> '#39'C'#39') and (((tb_nota_fiscal.n' +
        'f_status = '#39'T'#39') or (tb_nota_fiscal.nf_status = '#39'E'#39')) and (tb_not' +
        'a_fiscal_nfe.nfe_forma_emissao = '#39'9'#39'))))'
      '    and'
      
        '      (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :d' +
        'ata_final)'
      '    and'
      '      (tb_nota_fiscal.nf_modelo = '#39'65'#39')'
      '   )'
      'Group by tb_nota_fiscal.nf_dt_emissao, tb_nota_fiscal.nf_serie'
      'Order by tb_nota_fiscal.nf_dt_emissao, tb_nota_fiscal.nf_serie')
    Left = 540
    Top = 232
    ParamData = <
      item
        Name = 'NFC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryREGISTRO_61_NFCENF_DATA_SAIDA: TDateField
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
    end
    object fdqryREGISTRO_61_NFCENFC_ID_MIN: TIntegerField
      FieldName = 'NFC_ID_MIN'
      Origin = 'NFC_ID_MIN'
    end
    object fdqryREGISTRO_61_NFCENFC_ID_MAX: TIntegerField
      FieldName = 'NFC_ID_MAX'
      Origin = 'NFC_ID_MAX'
    end
    object fdqryREGISTRO_61_NFCENFCI_VALOR_TOTAL: TBCDField
      FieldName = 'NFCI_VALOR_TOTAL'
      Origin = 'NFCI_VALOR_TOTAL'
      Precision = 18
    end
    object fdqryREGISTRO_61_NFCENFCI_ICMS_VALOR: TBCDField
      FieldName = 'NFCI_ICMS_VALOR'
      Origin = 'NFCI_ICMS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryREGISTRO_61_NFCENFCI_VALOR_OUTRAS: TBCDField
      FieldName = 'NFCI_VALOR_OUTRAS'
      Origin = 'NFCI_VALOR_OUTRAS'
      Precision = 18
    end
    object fdqryREGISTRO_61_NFCENFCI_VALOR_ISENTAS: TBCDField
      FieldName = 'NFCI_VALOR_ISENTAS'
      Origin = 'NFCI_VALOR_ISENTAS'
      Precision = 18
    end
    object fdqryREGISTRO_61_NFCENFCI_VALOR_NAO_TRIBUTADAS: TBCDField
      FieldName = 'NFCI_VALOR_NAO_TRIBUTADAS'
      Origin = 'NFCI_VALOR_NAO_TRIBUTADAS'
      Precision = 18
    end
    object fdqryREGISTRO_61_NFCENFCI_VALOR_TRIBUTADO: TBCDField
      FieldName = 'NFCI_VALOR_TRIBUTADO'
      Origin = 'NFCI_VALOR_TRIBUTADO'
      Precision = 18
    end
    object fdqryREGISTRO_61_NFCENF_SERIE: TIntegerField
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
    end
  end
  object fdqryREGISTRO_61R_NFCE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSintegra
    SQL.Strings = (
      'select '
      '    (tb_nota_fiscal.nf_dt_emissao) as nfc_dt_venda,'
      '    (tb_nota_fiscal.nf_serie) as nfc_serie,'
      '    (tb_nota_fiscal_item.nfi_produto) as nfci_produto,'
      '    (tb_nota_fiscal_item.nfi_icms_aliq) as nfci_aliquota,'
      '    Sum(tb_nota_fiscal_item.nfi_quantidade) AS nfci_quantidade,'
      
        '    Sum(tb_nota_fiscal_item.nfi_valor_total) AS nfci_valor_tribu' +
        'tado'
      'from tb_nota_fiscal_item'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_em' +
        'presa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_' +
        'nota_fiscal = tb_nota_fiscal.nf_id)'
      
        '   left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal_nfe.nfe' +
        '_empresa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_nfe.nf' +
        'e_notafiscal = tb_nota_fiscal.nf_id)'
      'where '
      '   ('
      '      (tb_nota_fiscal_item.nfi_empresa = :nf_empresa)'
      '    and'
      
        '      ((tb_nota_fiscal.nf_status <> '#39'C'#39') and ((tb_nota_fiscal.nf' +
        '_status = '#39'T'#39') or (tb_nota_fiscal.nf_status = '#39'E'#39'))'
      '    or'
      
        '      ((tb_nota_fiscal.nf_status <> '#39'C'#39') and (((tb_nota_fiscal.n' +
        'f_status = '#39'T'#39') or (tb_nota_fiscal.nf_status = '#39'E'#39')) and (tb_not' +
        'a_fiscal_nfe.nfe_forma_emissao = '#39'9'#39'))))'
      '    and'
      
        '      (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :d' +
        'ata_final)'
      '    and'
      '      (tb_nota_fiscal.nf_modelo = '#39'65'#39')'
      '   )'
      'Group by  tb_nota_fiscal.nf_dt_emissao,'
      '    tb_nota_fiscal_item.nfi_produto,'
      '    tb_nota_fiscal_item.nfi_icms_aliq,'
      '    tb_nota_fiscal.nf_serie'
      ''
      'Order by tb_nota_fiscal.nf_dt_emissao, tb_nota_fiscal.nf_serie')
    Left = 540
    Top = 281
    ParamData = <
      item
        Name = 'NF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryREGISTRO_61R_NFCENFC_DT_VENDA: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'NFC_DT_VENDA'
      Origin = 'NFC_DT_VENDA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREGISTRO_61R_NFCENFCI_PRODUTO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFCI_PRODUTO'
      Origin = 'NFCI_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREGISTRO_61R_NFCENFCI_ALIQUOTA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFCI_ALIQUOTA'
      Origin = 'NFCI_ALIQUOTA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREGISTRO_61R_NFCENFCI_QUANTIDADE: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFCI_QUANTIDADE'
      Origin = 'NFCI_QUANTIDADE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 6
    end
    object fdqryREGISTRO_61R_NFCENFCI_VALOR_TRIBUTADO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFCI_VALOR_TRIBUTADO'
      Origin = 'NFCI_VALOR_TRIBUTADO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryREGISTRO_61R_NFCENFC_SERIE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFC_SERIE'
      Origin = 'NFC_SERIE'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object FDQuery1: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSintegra
    SQL.Strings = (
      'select '
      '    tb_inventario_item.invi_empresa,'
      '    tb_inventario_item.invi_produto,'
      '    tb_inventario_item.invi_unidade,'
      '    tb_inventario_item.invi_unitario,'
      '    tb_inventario_item.invi_qtde_calculado,'
      '    tb_inventario_item.invi_valor_calculado,'
      '    tb_inventario.inv_data'
      'from tb_inventario_item'
      
        '   left outer join tb_inventario on (tb_inventario_item.invi_emp' +
        'resa = tb_inventario.inv_empresa) and (tb_inventario_item.invi_i' +
        'nventario = tb_inventario.inv_id)'
      'where'
      '   ('
      '      (tb_inventario_item.invi_empresa = :invi_empresa)'
      '   and '
      '      (tb_inventario_item.invi_inventario = :invi_inventario)'
      '   )'
      'order by tb_inventario_item.invi_produto')
    Left = 524
    Top = 351
    ParamData = <
      item
        Name = 'INVI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'INVI_INVENTARIO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object IntegerField1: TIntegerField
      FieldName = 'INVI_EMPRESA'
      Origin = 'INVI_EMPRESA'
    end
    object IntegerField2: TIntegerField
      FieldName = 'INVI_PRODUTO'
      Origin = 'INVI_PRODUTO'
    end
    object StringField1: TStringField
      FieldName = 'INVI_UNIDADE'
      Origin = 'INVI_UNIDADE'
      Size = 3
    end
    object BCDField1: TBCDField
      FieldName = 'INVI_UNITARIO'
      Origin = 'INVI_UNITARIO'
      Precision = 18
    end
    object BCDField2: TBCDField
      FieldName = 'INVI_QTDE_CALCULADO'
      Origin = 'INVI_QTDE_CALCULADO'
      Precision = 18
    end
    object BCDField3: TBCDField
      FieldName = 'INVI_VALOR_CALCULADO'
      Origin = 'INVI_VALOR_CALCULADO'
      Precision = 18
      Size = 2
    end
    object DateField1: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'INV_DATA'
      Origin = 'INV_DATA'
      ProviderFlags = []
      ReadOnly = True
    end
  end
end
