object DMNotaFiscalEmitida: TDMNotaFiscalEmitida
  OldCreateOrder = False
  Height = 606
  Width = 1087
  object fdqryLISTA_NOTA_FISCAL: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalEmitida
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal.nf_selecionado, '
      '    tb_nota_fiscal.nf_empresa,'
      '    tb_nota_fiscal.nf_id,'
      '    tb_nota_fiscal.nf_finalidade,'
      '    tb_nota_fiscal.nf_entrada_saida,'
      '    tb_nota_fiscal.nf_modelo,'
      '    tb_nota_fiscal.nf_serie,'
      '    tb_nota_fiscal.nf_subserie,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_nota_fiscal.nf_dt_emissao,'
      '    tb_nota_fiscal.nf_dt_lancamento,'
      '    tb_nota_fiscal.nf_natureza_operacao,'
      '    tb_nota_fiscal.nf_pedido_venda,'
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
      '    tb_nota_fiscal_nfe.nfe_caminho_xml,'
      
        '    coalesce(tb_cliente.cli_id, tb_fornecedor.for_id) as nf_cod_' +
        'dest,'
      
        '    coalesce('#39'CLI: '#39'||tb_cliente.cli_rsocial_nome, '#39'FOR: '#39'||tb_f' +
        'ornecedor.for_rsocial_nome) as nf_destinatario,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_estado_cli.est_sigla'
      
        '                                                         when '#39'F' +
        #39' then tb_estado_for.est_sigla'
      
        '                                                         end as ' +
        'nf_uf_estado_destinatario,'
      '    tb_fornecedor.for_rsocial_nome,'
      '    tb_cliente.cli_rsocial_nome,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_cliente.cli_email'
      
        '                                                         when '#39'F' +
        #39' then tb_fornecedor.for_email'
      
        '                                                         end as ' +
        'nf_email_dest,'
      '    tb_nota_fiscal.nf_status,'
      '    tb_natureza_operacao.nop_descricao_nf,'
      '    tb_natureza_operacao.nop_cfop,'
      '    tb_natureza_operacao.nop_gera_financeiro'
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
      
        '   left outer join tb_cidade tb_cidade_for on (tb_cliente.cli_ci' +
        'dade = tb_cidade_for.cid_id)'
      
        '   left outer join tb_estado tb_estado_for on (tb_cidade_for.cid' +
        '_estado = tb_estado_for.est_id)'
      
        '   left outer join tb_cidade tb_cidade_cli on (tb_cliente.cli_ci' +
        'dade = tb_cidade_cli.cid_id)'
      
        '   left outer join tb_estado tb_estado_cli on (tb_cidade_cli.cid' +
        '_estado = tb_estado_cli.est_id)'
      'where '
      '   ('
      '      (tb_nota_fiscal.nf_empresa = :nf_empresa)'
      '   '
      '   and'
      '      ('
      '        (tb_natureza_operacao.nop_emitir_receber <> '#39'R'#39')'
      '        or'
      '        (tb_natureza_operacao.nop_emitir_receber is null)'
      '      )'
      '   and '
      '      (tb_nota_fiscal.nf_dt_emissao = :nf_dt_emissao)'
      '   and'
      '      (tb_nota_fiscal.nf_modelo <> '#39'65'#39')'
      '   )'
      'order by tb_nota_fiscal.nf_id desc')
    Left = 95
    Top = 71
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
    end
    object fdqryLISTA_NOTA_FISCALNF_DT_EMISSAO: TDateField
      DisplayLabel = 'Emiss'#227'o'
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
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
    end
    object fdqryLISTA_NOTA_FISCALNF_HORA_SAIDA: TTimeField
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
      FieldName = 'NF_VALOR_BC_ICMS_FRETE'
      Origin = 'NF_VALOR_BC_ICMS_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_ICMS_FRETE: TBCDField
      FieldName = 'NF_VALOR_ICMS_FRETE'
      Origin = 'NF_VALOR_ICMS_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_PRODUTOS: TBCDField
      DisplayLabel = 'Valor Mercadorias'
      FieldName = 'NF_VALOR_PRODUTOS'
      Origin = 'NF_VALOR_PRODUTOS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_BC_ICMS: TBCDField
      FieldName = 'NF_VALOR_BC_ICMS'
      Origin = 'NF_VALOR_BC_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_ICMS: TBCDField
      FieldName = 'NF_VALOR_ICMS'
      Origin = 'NF_VALOR_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_BC_ST: TBCDField
      FieldName = 'NF_VALOR_BC_ST'
      Origin = 'NF_VALOR_BC_ST'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_ST: TBCDField
      FieldName = 'NF_VALOR_ST'
      Origin = 'NF_VALOR_ST'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_BC_IPI: TBCDField
      FieldName = 'NF_VALOR_BC_IPI'
      Origin = 'NF_VALOR_BC_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_IPI: TBCDField
      FieldName = 'NF_VALOR_IPI'
      Origin = 'NF_VALOR_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_DESPESAS: TBCDField
      FieldName = 'NF_VALOR_DESPESAS'
      Origin = 'NF_VALOR_DESPESAS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_DESCONTO: TBCDField
      FieldName = 'NF_VALOR_DESCONTO'
      Origin = 'NF_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_FRETE: TBCDField
      FieldName = 'NF_VALOR_FRETE'
      Origin = 'NF_VALOR_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_SEGURO: TBCDField
      FieldName = 'NF_VALOR_SEGURO'
      Origin = 'NF_VALOR_SEGURO'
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
    object fdqryLISTA_NOTA_FISCALNF_COD_DEST: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'd. Destinat'#225'rio'
      FieldName = 'NF_COD_DEST'
      Origin = 'NF_COD_DEST'
      ProviderFlags = []
      ReadOnly = True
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
    object fdqryLISTA_NOTA_FISCALNF_UF_ESTADO_DESTINATARIO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'UF'
      FieldName = 'NF_UF_ESTADO_DESTINATARIO'
      Origin = 'NF_UF_ESTADO_DESTINATARIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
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
      FieldName = 'NFE_CAMINHO_PDF'
      Origin = 'NFE_CAMINHO_PDF'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryLISTA_NOTA_FISCALNFE_CAMINHO_XML: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Caminho XML'
      FieldName = 'NFE_CAMINHO_XML'
      Origin = 'NFE_CAMINHO_XML'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryLISTA_NOTA_FISCALNF_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'NF_SELECIONADO'
      Origin = 'NF_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCALNF_EMAIL_DEST: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'e-Mail Destinat'#225'rio'
      FieldName = 'NF_EMAIL_DEST'
      Origin = 'NF_EMAIL_DEST'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_NOTA_FISCALNOP_GERA_FINANCEIRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOP_GERA_FINANCEIRO'
      Origin = 'NOP_GERA_FINANCEIRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCALNF_FINALIDADE: TIntegerField
      FieldName = 'NF_FINALIDADE'
      Origin = 'NF_FINALIDADE'
    end
  end
  object fdqryLISTA_NOTA_FISCAL_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalEmitida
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
      '    tb_nota_fiscal_item.nfi_icms_aliq_uf_dest,'
      '    tb_nota_fiscal_item.nfi_icms_partilha,'
      '    tb_nota_fiscal_item.nfi_icms_valor_difal,'
      '    tb_nota_fiscal_item.nfi_icms_valor_uf_dest,'
      '    tb_nota_fiscal_item.nfi_icms_valor_uf_origem,'
      '    tb_nota_fiscal_item.nfi_icms_bc_uf_dest,'
      '    tb_nota_fiscal_item.nfi_icms_aliq_inter, '
      '    tb_nota_fiscal_item.nfi_fcp_aliq,'
      '    tb_nota_fiscal_item.nfi_fcp_valor, '
      '    tb_nota_fiscal_item.nfi_ipi_cst,'
      '    tb_nota_fiscal_item.nfi_ipi_valor,'
      '    tb_nota_fiscal_item.nfi_ipi_aliq,'
      '    tb_nota_fiscal_item.nfi_valor_impostos,'
      '    tb_nota_fiscal_item.nfi_tipo_produto,'
      '    tb_nota_fiscal_item.nfi_pis_cst,'
      '    tb_nota_fiscal_item.nfi_pis_bc,'
      '    tb_nota_fiscal_item.nfi_pis_aliq,'
      '    tb_nota_fiscal_item.nfi_pis_valor,'
      '    tb_nota_fiscal_item.nfi_confins_cst,'
      '    tb_nota_fiscal_item.nfi_confins_bc,'
      '    tb_nota_fiscal_item.nfi_confins_aliq,'
      '    tb_nota_fiscal_item.nfi_confins_valor,'
      '    tb_nota_fiscal_item.nfi_peso_liquido,'
      '    tb_nota_fiscal_item.nfi_peso_bruto,'
      '    tb_nota_fiscal_item.nfi_metragem_cubica,'
      '    tb_nota_fiscal_item.nfi_pedido,'
      '    tb_nota_fiscal_item.nfi_pedido_item,'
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
      '    tb_nota_fiscal_item.nfi_icms_deson_valor,'
      '    tb_nota_fiscal_item.nfi_mot_deson,'
      '    tb_nota_fiscal_item.nfi_cod_benef,'
      '    tb_produto.prd_descricao,    '
      
        '    (select first 1 tb_prod_codigo_barras.prdc_cod_barras from t' +
        'b_prod_codigo_barras   '
      
        '        where (tb_prod_codigo_barras.prdc_empresa = :nfi_empresa' +
        ')'
      
        '           and (tb_prod_codigo_barras.prdc_produto = tb_nota_fis' +
        'cal_item.nfi_produto)'
      '           and (tb_prod_codigo_barras.prdc_principal =  '#39'S'#39')'
      '     ) as prd_cod_barras,'
      
        '    case when (not tb_nota_fiscal_item.nfi_icms_csosn is null) t' +
        'hen tb_nota_fiscal_item.nfi_icms_origem ||tb_nota_fiscal_item.nf' +
        'i_icms_csosn'
      
        '         when (not tb_nota_fiscal_item.nfi_icms_cst is null) the' +
        'n tb_nota_fiscal_item.nfi_icms_origem ||tb_nota_fiscal_item.nfi_' +
        'icms_cst'
      '         end as CST_CSOSN,'
      '    tb_nota_fiscal_item.nfi_dev_total,'
      '    tb_nota_fiscal_item.nfi_dev_perc,'
      '    tb_nota_fiscal_item.nfi_dev_valor_ipi,'
      '    tb_nota_fiscal_item.nfi_inf_adicionais     '
      'from tb_nota_fiscal_item'
      
        '   left outer join tb_produto on (tb_nota_fiscal_item.nfi_empres' +
        'a = tb_produto.prd_empresa) and (tb_nota_fiscal_item.nfi_produto' +
        ' = tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)'
      '   and '
      '      (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal)'
      '   )'
      '  order by tb_nota_fiscal_item.nfi_sequencia')
    Left = 95
    Top = 162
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
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO: TFMTBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'NFI_VALOR_UNITARIO'
      Origin = 'NFI_VALOR_UNITARIO'
      DisplayFormat = ',0.00000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      DisplayWidth = 19
      FieldName = 'NFI_VALOR_DESCONTO'
      Origin = 'NFI_VALOR_DESCONTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS: TBCDField
      DisplayLabel = 'Outras Desp.'
      FieldName = 'NFI_VALOR_DESPESAS'
      Origin = 'NFI_VALOR_DESPESAS'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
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
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'NFI_VALOR_TOTAL'
      Origin = 'NFI_VALOR_TOTAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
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
      DisplayWidth = 4
      FieldName = 'NFI_UNIDADE'
      Origin = 'NFI_UNIDADE'
      Size = 4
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
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'NFI_TIPO_PRODUTO'
      Origin = 'NFI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'NFI_ICMS_ORIGEM'
      Origin = 'NFI_ICMS_ORIGEM'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN: TStringField
      DisplayLabel = 'CSOSN'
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
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR: TBCDField
      DisplayLabel = 'Valor ICMS'
      FieldName = 'NFI_ICMS_VALOR'
      Origin = 'NFI_ICMS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ: TBCDField
      DisplayLabel = 'Aliq.ICMS'
      FieldName = 'NFI_ICMS_ALIQ'
      Origin = 'NFI_ICMS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CRED_ALIQ: TBCDField
      DisplayLabel = 'Aliq. Cr'#233'dito ICMS'
      FieldName = 'NFI_ICMS_CRED_ALIQ'
      Origin = 'NFI_ICMS_CRED_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CRED_VALOR: TBCDField
      DisplayLabel = 'Valor Cr'#233'dito ICMS '
      FieldName = 'NFI_ICMS_CRED_VALOR'
      Origin = 'NFI_ICMS_CRED_VALOR'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_VALOR: TBCDField
      DisplayLabel = 'Valor IPI'
      FieldName = 'NFI_IPI_VALOR'
      Origin = 'NFI_IPI_VALOR'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_ALIQ: TBCDField
      DisplayLabel = 'Aliq. IPI'
      FieldName = 'NFI_IPI_ALIQ'
      Origin = 'NFI_IPI_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC: TBCDField
      DisplayLabel = 'BC ICMS ST'
      FieldName = 'NFI_ICMS_ST_BC'
      Origin = 'NFI_ICMS_ST_BC'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR: TBCDField
      DisplayLabel = 'Valor ICMS ST'
      FieldName = 'NFI_ICMS_ST_VALOR'
      Origin = 'NFI_ICMS_ST_VALOR'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_ALIQ: TBCDField
      DisplayLabel = 'Aliq. ICMS'
      FieldName = 'NFI_ICMS_ST_ALIQ'
      Origin = 'NFI_ICMS_ST_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_IMPOSTOS: TBCDField
      DisplayLabel = 'Valor Impostos'
      FieldName = 'NFI_VALOR_IMPOSTOS'
      Origin = 'NFI_VALOR_IMPOSTOS'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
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
      DisplayLabel = 'ST (%)'
      FieldName = 'NFI_PERC_ST'
      Origin = 'NFI_PERC_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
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
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_DEV_TOTAL: TBCDField
      DisplayLabel = 'Total Produto Devolvido'
      FieldName = 'NFI_DEV_TOTAL'
      Origin = 'NFI_DEV_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_DEV_PERC: TBCDField
      DisplayLabel = 'Percentual Devolvido'
      FieldName = 'NFI_DEV_PERC'
      Origin = 'NFI_DEV_PERC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_DEV_VALOR_IPI: TBCDField
      DisplayLabel = 'Valor IPI Devolv.'
      FieldName = 'NFI_DEV_VALOR_IPI'
      Origin = 'NFI_DEV_VALOR_IPI'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_INF_ADICIONAIS: TStringField
      DisplayLabel = 'Informa'#231#245'es Adicionais Item'
      FieldName = 'NFI_INF_ADICIONAIS'
      Origin = 'NFI_INF_ADICIONAIS'
      Size = 500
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
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_CST: TStringField
      DisplayLabel = 'IPI CST'
      FieldName = 'NFI_IPI_CST'
      Origin = 'NFI_IPI_CST'
      Size = 2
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
      DisplayLabel = 'Aliq. PIS '
      FieldName = 'NFI_PIS_ALIQ'
      Origin = 'NFI_PIS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PIS_VALOR: TBCDField
      DisplayLabel = 'Valor PIS '
      FieldName = 'NFI_PIS_VALOR'
      Origin = 'NFI_PIS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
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
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CONFINS_ALIQ: TBCDField
      DisplayLabel = 'Aliq. COFINS '
      FieldName = 'NFI_CONFINS_ALIQ'
      Origin = 'NFI_CONFINS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CONFINS_VALOR: TBCDField
      DisplayLabel = 'Valor COFINS'
      FieldName = 'NFI_CONFINS_VALOR'
      Origin = 'NFI_CONFINS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMCST_CSOSN: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'CST/CSOSN'
      FieldName = 'CST_CSOSN'
      Origin = 'CST_CSOSN'
      ProviderFlags = []
      ReadOnly = True
      Size = 5
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE: TFMTBCDField
      DisplayLabel = 'Qtde Estoque'
      FieldName = 'NFI_QTDE_ESTOQUE'
      Origin = 'NFI_QTDE_ESTOQUE'
      DisplayFormat = ',0.000000'
      EditFormat = ',0.000000'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FATOR_CONVERSAO: TStringField
      DisplayLabel = 'Fator Convers'#227'o'
      FieldName = 'NFI_FATOR_CONVERSAO'
      Origin = 'NFI_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_QTDE_CONVERSAO: TBCDField
      DisplayLabel = 'Qtde Convers'#227'o'
      FieldName = 'NFI_QTDE_CONVERSAO'
      Origin = 'NFI_QTDE_CONVERSAO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_MVA: TBCDField
      DisplayLabel = 'MVA'
      FieldName = 'NFI_ICMS_MVA'
      Origin = 'NFI_ICMS_MVA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_RED_BC: TBCDField
      DisplayLabel = 'Red. BC'
      FieldName = 'NFI_ICMS_RED_BC'
      Origin = 'NFI_ICMS_RED_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_RED_BC: TBCDField
      DisplayLabel = 'Red. BC ST'
      FieldName = 'NFI_ICMS_ST_RED_BC'
      Origin = 'NFI_ICMS_ST_RED_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PESO_LIQUIDO: TBCDField
      DisplayLabel = 'Peso L'#237'quido'
      FieldName = 'NFI_PESO_LIQUIDO'
      Origin = 'NFI_PESO_LIQUIDO'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'NFI_PESO_BRUTO'
      Origin = 'NFI_PESO_BRUTO'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_METRAGEM_CUBICA: TBCDField
      DisplayLabel = 'Metragem C'#250'bica'
      FieldName = 'NFI_METRAGEM_CUBICA'
      Origin = 'NFI_METRAGEM_CUBICA'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CEST: TStringField
      DisplayLabel = 'CEST'
      FieldName = 'NFI_CEST'
      Origin = 'NFI_CEST'
      Size = 7
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_UF_DEST: TBCDField
      DisplayLabel = 'Aliq. ICMS UF Dest'
      FieldName = 'NFI_ICMS_ALIQ_UF_DEST'
      Origin = 'NFI_ICMS_ALIQ_UF_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_PARTILHA: TBCDField
      DisplayLabel = 'Part. ICMS Dest'
      FieldName = 'NFI_ICMS_PARTILHA'
      Origin = 'NFI_ICMS_PARTILHA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_DIFAL: TBCDField
      DisplayLabel = 'Valor Difal'
      FieldName = 'NFI_ICMS_VALOR_DIFAL'
      Origin = 'NFI_ICMS_VALOR_DIFAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_DESON_VALOR: TBCDField
      FieldName = 'NFI_ICMS_DESON_VALOR'
      Origin = 'NFI_ICMS_DESON_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_COD_BENEF: TStringField
      FieldName = 'NFI_COD_BENEF'
      Origin = 'NFI_COD_BENEF'
      Size = 10
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_MOT_DESON: TIntegerField
      DisplayLabel = 'Motivo Desonera'#231#227'o'
      FieldName = 'NFI_MOT_DESON'
      Origin = 'NFI_MOT_DESON'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_DEST: TBCDField
      DisplayLabel = 'Valor ICMS UF Dest.'
      FieldName = 'NFI_ICMS_VALOR_UF_DEST'
      Origin = 'NFI_ICMS_VALOR_UF_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_ORIGEM: TBCDField
      DisplayLabel = 'Valor ICMS UF Origem'
      FieldName = 'NFI_ICMS_VALOR_UF_ORIGEM'
      Origin = 'NFI_ICMS_VALOR_UF_ORIGEM'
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
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_BC_UF_DEST: TBCDField
      DisplayLabel = 'BC ICMS UF Dest'
      FieldName = 'NFI_ICMS_BC_UF_DEST'
      Origin = 'NFI_ICMS_BC_UF_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_INTER: TBCDField
      DisplayLabel = 'Aliq. ICMS Inter.'
      FieldName = 'NFI_ICMS_ALIQ_INTER'
      Origin = 'NFI_ICMS_ALIQ_INTER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PEDIDO_ITEM: TIntegerField
      DisplayLabel = 'Pedido Item'
      FieldName = 'NFI_PEDIDO_ITEM'
      Origin = 'NFI_PEDIDO_ITEM'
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
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PEDIDO: TStringField
      DisplayLabel = 'Pedido'
      FieldName = 'NFI_PEDIDO'
      Origin = 'NFI_PEDIDO'
    end
  end
  object fdqryTB_NOTA_FISCAL_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalEmitida
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_item.*'
      'from tb_nota_fiscal_item'
      'where '
      '   ('
      '      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)'
      '   and '
      '      (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal)'
      '   and '
      '      (tb_nota_fiscal_item.nfi_sequencia = :nfi_sequencia)'
      '   )')
    Left = 260
    Top = 162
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
      DisplayWidth = 120
      FieldName = 'NFI_DESCRICAO'
      Origin = 'NFI_DESCRICAO'
      Size = 120
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'NFI_QUANTIDADE'
      Origin = 'NFI_QUANTIDADE'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
      Size = 6
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO: TFMTBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'NFI_VALOR_UNITARIO'
      Origin = 'NFI_VALOR_UNITARIO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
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
      DisplayWidth = 4
      FieldName = 'NFI_UNIDADE'
      Origin = 'NFI_UNIDADE'
      Size = 4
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
    object fdqryTB_NOTA_FISCAL_ITEMNFI_PEDIDO_ITEM: TIntegerField
      FieldName = 'NFI_PEDIDO_ITEM'
      Origin = 'NFI_PEDIDO_ITEM'
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_PEDIDO: TStringField
      FieldName = 'NFI_PEDIDO'
      Origin = 'NFI_PEDIDO'
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_DEV_TOTAL: TBCDField
      DisplayLabel = 'Total Produto Devolvido'
      FieldName = 'NFI_DEV_TOTAL'
      Origin = 'NFI_DEV_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_DEV_PERC: TBCDField
      DisplayLabel = 'Percentual Devolvido'
      FieldName = 'NFI_DEV_PERC'
      Origin = 'NFI_DEV_PERC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_DEV_VALOR_IPI: TBCDField
      DisplayLabel = 'Valor IPI Devolv.'
      FieldName = 'NFI_DEV_VALOR_IPI'
      Origin = 'NFI_DEV_VALOR_IPI'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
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
      DisplayLabel = 'Motivo Desonera'#231#227'o'
      FieldName = 'NFI_MOT_DESON'
      Origin = 'NFI_MOT_DESON'
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_INF_ADICIONAIS: TStringField
      DisplayLabel = 'Informa'#231#245'es Adicionais Item'
      FieldName = 'NFI_INF_ADICIONAIS'
      Origin = 'NFI_INF_ADICIONAIS'
      Size = 500
    end
  end
  object dsLISTA_NOTA_FISCAL: TDataSource
    DataSet = fdqryLISTA_NOTA_FISCAL
    Left = 95
    Top = 112
  end
  object dsTB_NOTA_FISCAL: TDataSource
    DataSet = fdqryTB_NOTA_FISCAL
    Left = 260
    Top = 120
  end
  object dsLISTA_NOTA_FISCAL_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_NOTA_FISCAL_ITEM
    Left = 95
    Top = 209
  end
  object dsTB_NOTA_FISCAL_ITEM: TDataSource
    DataSet = fdqryTB_NOTA_FISCAL_ITEM
    Left = 260
    Top = 209
  end
  object dsTB_NOTA_FISCAL_NFE: TDataSource
    DataSet = fdqryTB_NOTA_FISCAL_NFE
    Left = 432
    Top = 112
  end
  object fdqryTB_NOTA_FISCAL_NFE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalEmitida
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_nfe.*'
      'from tb_nota_fiscal_nfe'
      'where '
      '   ('
      '      (tb_nota_fiscal_nfe.nfe_empresa = :nfe_empresa)'
      '   and '
      '      (tb_nota_fiscal_nfe.nfe_notafiscal = :nfe_nota_fiscal)'
      '   )')
    Left = 432
    Top = 71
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
    object fdqryTB_NOTA_FISCAL_NFENFE_XML_CANC: TBlobField
      DisplayLabel = 'XML Cancelamento'
      FieldName = 'NFE_XML_CANC'
      Origin = 'NFE_XML_CANC'
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_CNF: TIntegerField
      DisplayLabel = 'cNF'
      FieldName = 'NFE_CNF'
      Origin = 'NFE_CNF'
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_XML_CCE: TBlobField
      DisplayLabel = 'XML CCe'
      FieldName = 'NFE_XML_CCE'
      Origin = 'NFE_XML_CCE'
    end
  end
  object fdqryLISTA_CHEQUE_RECEBIDO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalEmitida
    SQL.Strings = (
      'select '
      '    tb_cheque_recebido.chr_empresa,'
      '    tb_cheque_recebido.chr_id,'
      '    tb_cheque_recebido.chr_status,'
      '    tb_cheque_recebido.chr_situacao,'
      '    tb_cheque_recebido.chr_numero_cheque,'
      '    tb_cheque_recebido.chr_banco,'
      '    tb_cheque_recebido.chr_numero_agencia,'
      '    tb_cheque_recebido.chr_numero_conta,'
      '    tb_cheque_recebido.chr_valor_cheque,'
      '    tb_cheque_recebido.chr_dt_emissao,'
      '    tb_cheque_recebido.chr_dt_vencimento,'
      '    tb_cheque_recebido.chr_vencimento_original,'
      '    tb_cheque_recebido.chr_tipo_cheque,'
      '    tb_cheque_emitente.emt_rsocial_nome'
      'from tb_cheque_recebido'
      
        '   left outer join tb_cheque_emitente on (tb_cheque_recebido.chr' +
        '_banco = tb_cheque_emitente.emt_banco_codigo) and (tb_cheque_rec' +
        'ebido.chr_numero_agencia = tb_cheque_emitente.emt_agencia) and (' +
        'tb_cheque_recebido.chr_numero_conta = tb_cheque_emitente.emt_con' +
        'ta)'
      'where '
      '   ('
      '      (tb_cheque_recebido.chr_empresa = :chr_empresa)'
      '   and '
      '      (tb_cheque_recebido.chr_origem = '#39'NF.EMIT'#39')'
      '   and '
      '      (tb_cheque_recebido.chr_id_origem = :nota_fiscal)'
      '   )'
      'order by tb_cheque_recebido.chr_id')
    Left = 600
    Top = 71
    ParamData = <
      item
        Name = 'CHR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NOTA_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_EMPRESA: TIntegerField
      FieldName = 'CHR_EMPRESA'
      Origin = 'CHR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_ID: TIntegerField
      FieldName = 'CHR_ID'
      Origin = 'CHR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CHR_STATUS'
      Origin = 'CHR_STATUS'
      Size = 2
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_SITUACAO: TStringField
      DisplayLabel = 'Situa'#231#227'o'
      FieldName = 'CHR_SITUACAO'
      Origin = 'CHR_SITUACAO'
      Size = 2
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_CHEQUE: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'CHR_NUMERO_CHEQUE'
      Origin = 'CHR_NUMERO_CHEQUE'
      Size = 15
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_BANCO: TStringField
      DisplayLabel = 'Banco'
      FieldName = 'CHR_BANCO'
      Origin = 'CHR_BANCO'
      Size = 10
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_AGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'CHR_NUMERO_AGENCIA'
      Origin = 'CHR_NUMERO_AGENCIA'
      Size = 10
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_CONTA: TStringField
      DisplayLabel = 'Conta'
      FieldName = 'CHR_NUMERO_CONTA'
      Origin = 'CHR_NUMERO_CONTA'
      Size = 14
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_VALOR_CHEQUE: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'CHR_VALOR_CHEQUE'
      Origin = 'CHR_VALOR_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_DT_EMISSAO: TDateField
      DisplayLabel = 'Emiss'#227'o'
      FieldName = 'CHR_DT_EMISSAO'
      Origin = 'CHR_DT_EMISSAO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Vencimento'
      FieldName = 'CHR_DT_VENCIMENTO'
      Origin = 'CHR_DT_VENCIMENTO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_VENCIMENTO_ORIGINAL: TDateField
      FieldName = 'CHR_VENCIMENTO_ORIGINAL'
      Origin = 'CHR_VENCIMENTO_ORIGINAL'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_TIPO_CHEQUE: TStringField
      FieldName = 'CHR_TIPO_CHEQUE'
      Origin = 'CHR_TIPO_CHEQUE'
      Size = 1
    end
    object fdqryLISTA_CHEQUE_RECEBIDOEMT_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMT_RSOCIAL_NOME'
      Origin = 'EMT_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object fdqryLISTA_RECEBIMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalEmitida
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_empresa,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_dt_vencimento,   '
      '    tb_recebimento.rec_documento,'
      
        '    ( coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_recebi' +
        'mento.rec_valor_desc_cartao, 0)- coalesce(tb_recebimento.rec_val' +
        'or_desconto, 0) + coalesce(tb_recebimento.rec_valor_acrescimo, 0' +
        ') ) as VALOR_DOCUMENTO,'
      
        '    (select coalesce(valor_aberto, 0) from sp_recebimento_aberto' +
        '(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date' +
        ')) as VALOR_ABERTO,'
      '    tb_recebimento.rec_valor,    '
      '    tb_recebimento.rec_valor_desc_cartao, '
      '    tb_recebimento.rec_origem,'
      '    tb_recebimento.rec_id_origem,'
      '    tb_forma_pagto.fpg_forma_pagto_nfe'
      'from tb_recebimento'
      
        '  left outer join tb_forma_pagto on (tb_recebimento.rec_empresa ' +
        '= tb_forma_pagto.fpg_empresa) and (tb_recebimento.rec_forma_pagt' +
        'o = tb_forma_pagto.fpg_id)'
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_origem = :origem)'
      '   and '
      '      (tb_recebimento.rec_sistema = '#39'S'#39')'
      '   and '
      '      (tb_recebimento.rec_id_origem = :id_origem)'
      '   and '
      '      (tb_recebimento.rec_status <> '#39'CN'#39')'
      '   )'
      'order by tb_recebimento.rec_id')
    Left = 776
    Top = 71
    ParamData = <
      item
        Name = 'REC_EMPRESA'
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
    object fdqryLISTA_RECEBIMENTOREC_ID: TIntegerField
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_RECEBIMENTOREC_EMPRESA: TIntegerField
      FieldName = 'REC_EMPRESA'
      Origin = 'REC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_RECEBIMENTOREC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Vencimento'
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object fdqryLISTA_RECEBIMENTOREC_DOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqryLISTA_RECEBIMENTOVALOR_DOCUMENTO: TBCDField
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
    object fdqryLISTA_RECEBIMENTOVALOR_ABERTO: TBCDField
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
    object fdqryLISTA_RECEBIMENTOREC_VALOR: TBCDField
      DisplayLabel = 'Valor Rec.'
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_ORIGEM: TStringField
      FieldName = 'REC_ORIGEM'
      Origin = 'REC_ORIGEM'
      Required = True
      Size = 30
    end
    object fdqryLISTA_RECEBIMENTOREC_ID_ORIGEM: TIntegerField
      FieldName = 'REC_ID_ORIGEM'
      Origin = 'REC_ID_ORIGEM'
    end
    object fdqryLISTA_RECEBIMENTOREC_VALOR_DESC_CARTAO: TBCDField
      DisplayLabel = 'Valor Desc. Cart'#227'o'
      FieldName = 'REC_VALOR_DESC_CARTAO'
      Origin = 'REC_VALOR_DESC_CARTAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOFPG_FORMA_PAGTO_NFE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_FORMA_PAGTO_NFE'
      Origin = 'FPG_FORMA_PAGTO_NFE'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
  end
  object dsLISTA_CHEQUE_RECEBIDO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CHEQUE_RECEBIDO
    Left = 600
    Top = 112
  end
  object dsLISTA_RECEBIMENTO: TDataSource
    DataSet = fdqryLISTA_RECEBIMENTO
    Left = 776
    Top = 112
  end
  object fdqryTB_NOTA_FISCAL_ITEM_VEIC: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalEmitida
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
    Left = 600
    Top = 257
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
    Left = 600
    Top = 306
  end
  object fdqryPESQUISA_CHASSI: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalEmitida
    SQL.Strings = (
      'select '
      '    tb_produto_veic_chassi.pvch_chassi'
      'from tb_produto_veic_chassi'
      'where '
      '   ('
      '      (tb_produto_veic_chassi.pvch_empresa = :pvch_empresa)'
      '   and '
      '      (tb_produto_veic_chassi.pvch_produto = :pvch_produto)'
      '   and '
      '      (tb_produto_veic_chassi.pvch_prod_cor = :pvch_prod_cor)'
      '   and'
      '      (tb_produto_veic_chassi.pvch_status = '#39'D'#39')'
      '   and'
      '      not exists'
      '      ( select '#39#39
      '        from tb_nota_fiscal_item_veic'
      '         where'
      
        '           (tb_nota_fiscal_item_veic.nfiv_empresa = :pvch_empres' +
        'a)'
      '         and'
      
        '           (tb_nota_fiscal_item_veic.nfiv_nota_fiscal = :nfiv_no' +
        'ta_fiscal)'
      '         and'
      
        '            (tb_nota_fiscal_item_veic.nfiv_chassi = tb_produto_v' +
        'eic_chassi.pvch_chassi)'
      ''
      '      )'
      '   )'
      'order by tb_produto_veic_chassi.pvch_chassi')
    Left = 968
    Top = 354
    ParamData = <
      item
        Name = 'PVCH_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PVCH_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PVCH_PROD_COR'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'NFIV_NOTA_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPESQUISA_CHASSIPVCH_CHASSI: TStringField
      DisplayLabel = 'Chassi'
      FieldName = 'PVCH_CHASSI'
      Origin = 'PVCH_CHASSI'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 17
    end
  end
  object dsPESQUISA_CHASSI: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_CHASSI
    Left = 968
    Top = 403
  end
  object fdqryPESQUISA_COR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalEmitida
    SQL.Strings = (
      'select '
      '    tb_prod_cor.pcor_empresa,'
      '    tb_prod_cor.pcor_id,'
      '    tb_prod_cor.pcor_descricao,'
      '    tb_prod_cor.pcor_status'
      'from tb_prod_cor'
      '   where'
      '      (tb_prod_cor.pcor_empresa = :pcor_empresa)'
      '   and '
      '     (tb_prod_cor.pcor_status = :pcor_status)  '
      '   and'
      
        '      (tb_prod_cor.pcor_id in ( select tb_produto_cores.prdc_pro' +
        'd_cor  from tb_produto_cores'
      '                                where'
      
        '                                  (tb_produto_cores.prdc_empresa' +
        ' = tb_prod_cor.pcor_empresa)'
      '                                and'
      
        '                                  (tb_produto_cores.prdc_produto' +
        ' = :prdc_produto)'
      '                              )'
      '      )'
      '   order by tb_prod_cor.pcor_id')
    Left = 776
    Top = 306
    ParamData = <
      item
        Name = 'PCOR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PCOR_STATUS'
        DataType = ftString
        ParamType = ptInput
        Size = 1
      end
      item
        Name = 'PRDC_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPESQUISA_CORPCOR_ID: TIntegerField
      FieldName = 'PCOR_ID'
      Origin = 'PCOR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_CORPCOR_DESCRICAO: TStringField
      FieldName = 'PCOR_DESCRICAO'
      Origin = 'PCOR_DESCRICAO'
      Size = 30
    end
    object fdqryPESQUISA_CORPCOR_STATUS: TStringField
      FieldName = 'PCOR_STATUS'
      Origin = 'PCOR_STATUS'
      Size = 1
    end
    object fdqryPESQUISA_CORPCOR_EMPRESA: TIntegerField
      FieldName = 'PCOR_EMPRESA'
      Origin = 'PCOR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
  end
  object dsPESQUISA_COR: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_COR
    Left = 776
    Top = 354
  end
  object fdqryLISTA_NOTA_FISCAL_NFE_INUT: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalEmitida
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_nfe_inut.nfein_empresa,'
      '    tb_nota_fiscal_nfe_inut.nfein_modelo,'
      '    tb_nota_fiscal_nfe_inut.nfein_serie,'
      '    tb_nota_fiscal_nfe_inut.nfein_nr_inicial,'
      '    tb_nota_fiscal_nfe_inut.nfein_nr_final,'
      '    tb_nota_fiscal_nfe_inut.nfein_dt_inutilizacao,'
      '    tb_nota_fiscal_nfe_inut.nfein_dt_lancamento,'
      '    tb_nota_fiscal_nfe_inut.nfein_justificativa,'
      '    tb_nota_fiscal_nfe_inut.nfein_ano,'
      '    tb_nota_fiscal_nfe_inut.nfein_usuario,'
      '    tb_usuario.usu_nome'
      'from tb_nota_fiscal_nfe_inut'
      
        '   left outer join tb_usuario on (tb_nota_fiscal_nfe_inut.nfein_' +
        'usuario = tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_nota_fiscal_nfe_inut.nfein_empresa = :nfein_empresa)'
      '    and'
      '      (tb_nota_fiscal_nfe_inut.nfein_modelo = :nfein_modelo)'
      '   )'
      'order by tb_nota_fiscal_nfe_inut.nfein_dt_lancamento desc')
    Left = 432
    Top = 162
    ParamData = <
      item
        Name = 'NFEIN_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFEIN_MODELO'
        ParamType = ptInput
      end>
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_EMPRESA: TIntegerField
      FieldName = 'NFEIN_EMPRESA'
      Origin = 'NFEIN_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_MODELO: TStringField
      DisplayLabel = 'Modelo'
      FieldName = 'NFEIN_MODELO'
      Origin = 'NFEIN_MODELO'
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_SERIE: TIntegerField
      DisplayLabel = 'S'#233'rie'
      FieldName = 'NFEIN_SERIE'
      Origin = 'NFEIN_SERIE'
    end
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_NR_INICIAL: TIntegerField
      DisplayLabel = 'Inicial'
      FieldName = 'NFEIN_NR_INICIAL'
      Origin = 'NFEIN_NR_INICIAL'
    end
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_NR_FINAL: TIntegerField
      DisplayLabel = 'Final'
      FieldName = 'NFEIN_NR_FINAL'
      Origin = 'NFEIN_NR_FINAL'
    end
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_ANO: TIntegerField
      DisplayLabel = 'Ano'
      FieldName = 'NFEIN_ANO'
      Origin = 'NFEIN_ANO'
    end
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_DT_INUTILIZACAO: TDateField
      DisplayLabel = 'Data Inutiliza'#231#227'o'
      FieldName = 'NFEIN_DT_INUTILIZACAO'
      Origin = 'NFEIN_DT_INUTILIZACAO'
    end
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e Hora Inutiliza'#231#227'o'
      FieldName = 'NFEIN_DT_LANCAMENTO'
      Origin = 'NFEIN_DT_LANCAMENTO'
    end
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_JUSTIFICATIVA: TStringField
      DisplayLabel = 'Justificativa'
      FieldName = 'NFEIN_JUSTIFICATIVA'
      Origin = 'NFEIN_JUSTIFICATIVA'
      Size = 100
    end
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'NFEIN_USUARIO'
      Origin = 'NFEIN_USUARIO'
    end
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dsLISTA_NOTA_FISCAL_NFE_INUT: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_NOTA_FISCAL_NFE_INUT
    Left = 432
    Top = 209
  end
  object Print: TRDprint
    ImpressoraPersonalizada.NomeImpressora = 'Modelo Personalizado - (Epson)'
    ImpressoraPersonalizada.AvancaOitavos = '27 48'
    ImpressoraPersonalizada.AvancaSextos = '27 50'
    ImpressoraPersonalizada.SaltoPagina = '12'
    ImpressoraPersonalizada.TamanhoPagina = '27 67 66'
    ImpressoraPersonalizada.Negrito = '27 69'
    ImpressoraPersonalizada.Italico = '27 52'
    ImpressoraPersonalizada.Sublinhado = '27 45 49'
    ImpressoraPersonalizada.Expandido = '27 14'
    ImpressoraPersonalizada.Normal10 = '18 27 80'
    ImpressoraPersonalizada.Comprimir12 = '18 27 77'
    ImpressoraPersonalizada.Comprimir17 = '27 80 27 15'
    ImpressoraPersonalizada.Comprimir20 = '27 77 27 15'
    ImpressoraPersonalizada.Reset = '27 80 18 20 27 53 27 70 27 45 48'
    ImpressoraPersonalizada.Inicializar = '27 64'
    OpcoesPreview.PaginaZebrada = False
    OpcoesPreview.Remalina = False
    OpcoesPreview.CaptionPreview = 'Rdprint Preview'
    OpcoesPreview.PreviewZoom = 100
    OpcoesPreview.CorPapelPreview = clWhite
    OpcoesPreview.CorLetraPreview = clBlack
    OpcoesPreview.Preview = False
    OpcoesPreview.BotaoSetup = Ativo
    OpcoesPreview.BotaoImprimir = Ativo
    OpcoesPreview.BotaoGravar = Ativo
    OpcoesPreview.BotaoLer = Ativo
    OpcoesPreview.BotaoProcurar = Ativo
    OpcoesPreview.BotaoPDF = Ativo
    OpcoesPreview.BotaoEMAIL = Ativo
    Margens.Left = 10
    Margens.Right = 10
    Margens.Top = 10
    Margens.Bottom = 10
    Autor = Deltress
    RegistroUsuario.NomeRegistro = 'PARMASOFT LTDA'
    RegistroUsuario.SerieProduto = 'SITE-0216/02017'
    RegistroUsuario.AutorizacaoKey = '5HU0-11WS-U4HH-XZSX-FGI3'
    About = 'RDprint 6.0 - Registrado'
    Acentuacao = Transliterate
    CaptionSetup = 'Rdprint Setup'
    TitulodoRelatorio = 'Gerado por RDprint'
    UsaGerenciadorImpr = True
    CorForm = clBtnFace
    CorFonte = clBlack
    Impressora = Epson
    Mapeamento.Strings = (
      '//--- Grafico Compativel com Windows/USB ---//'
      '//'
      'GRAFICO=GRAFICO'
      'HP=GRAFICO'
      'DESKJET=GRAFICO'
      'LASERJET=GRAFICO'
      'INKJET=GRAFICO'
      'STYLUS=GRAFICO'
      'EPL=GRAFICO'
      'USB=GRAFICO'
      '//'
      '//--- Linha Epson Matricial 9 e 24 agulhas ---//'
      '//'
      'EPSON=EPSON'
      'GENERIC=EPSON'
      'TEXT=EPSON'
      'LX-300=EPSON'
      'LX-810=EPSON'
      'FX-2170=EPSON'
      'FX-1170=EPSON'
      'LQ-1170=EPSON'
      'LQ-2170=EPSON'
      'OKIDATA=EPSON'
      '//'
      '//--- Rima e Emilia ---//'
      '//'
      'RIMA=RIMA'
      'EMILIA=RIMA'
      '//'
      '//--- Linha HP/Xerox padr'#227'o PCL ---//'
      '//'
      'PCL=HP'
      '//'
      '//--- Impressoras 40 Colunas ---//'
      '//'
      'DARUMA=BOBINA'
      'SIGTRON=BOBINA'
      'SWEDA=BOBINA'
      'BEMATECH=BOBINA')
    MostrarProgresso = True
    TamanhoQteLinhas = 66
    TamanhoQteColunas = 80
    TamanhoQteLPP = Seis
    NumerodeCopias = 1
    FonteTamanhoPadrao = S10cpp
    FonteEstiloPadrao = []
    Orientacao = poPortrait
    FonteGrafica = sCourierNew
    ReduzParaCaber = True
    Left = 776
    Top = 24
  end
  object Print_A4: TRDprint
    ImpressoraPersonalizada.NomeImpressora = 'Modelo Personalizado - (Epson)'
    ImpressoraPersonalizada.AvancaOitavos = '27 48'
    ImpressoraPersonalizada.AvancaSextos = '27 50'
    ImpressoraPersonalizada.SaltoPagina = '12'
    ImpressoraPersonalizada.TamanhoPagina = '27 67 66'
    ImpressoraPersonalizada.Negrito = '27 69'
    ImpressoraPersonalizada.Italico = '27 52'
    ImpressoraPersonalizada.Sublinhado = '27 45 49'
    ImpressoraPersonalizada.Expandido = '27 14'
    ImpressoraPersonalizada.Normal10 = '18 27 80'
    ImpressoraPersonalizada.Comprimir12 = '18 27 77'
    ImpressoraPersonalizada.Comprimir17 = '27 80 27 15'
    ImpressoraPersonalizada.Comprimir20 = '27 77 27 15'
    ImpressoraPersonalizada.Reset = '27 80 18 20 27 53 27 70 27 45 48'
    ImpressoraPersonalizada.Inicializar = '27 64'
    OpcoesPreview.PaginaZebrada = True
    OpcoesPreview.Remalina = False
    OpcoesPreview.CaptionPreview = 'Rdprint Preview'
    OpcoesPreview.PreviewZoom = -1
    OpcoesPreview.CorPapelPreview = clWhite
    OpcoesPreview.CorLetraPreview = clBlack
    OpcoesPreview.Preview = True
    OpcoesPreview.BotaoSetup = Ativo
    OpcoesPreview.BotaoImprimir = Ativo
    OpcoesPreview.BotaoGravar = Ativo
    OpcoesPreview.BotaoLer = Ativo
    OpcoesPreview.BotaoProcurar = Ativo
    OpcoesPreview.BotaoPDF = Ativo
    OpcoesPreview.BotaoEMAIL = Ativo
    Margens.Left = 10
    Margens.Right = 10
    Margens.Top = 10
    Margens.Bottom = 10
    Autor = Deltress
    RegistroUsuario.NomeRegistro = 'PARMASOFT LTDA'
    RegistroUsuario.SerieProduto = 'SITE-0216/02017'
    RegistroUsuario.AutorizacaoKey = '5HU0-11WS-U4HH-XZSX-FGI3'
    About = 'RDprint 6.0 - Registrado'
    Acentuacao = Transliterate
    CaptionSetup = 'Impress'#227'o de Venda'
    TitulodoRelatorio = 'Impress'#227'o de Venda'
    UsaGerenciadorImpr = True
    CorForm = clBtnFace
    CorFonte = clBlack
    Impressora = Epson
    Mapeamento.Strings = (
      '//--- Grafico Compativel com Windows/USB ---//'
      '//'
      'GRAFICO=GRAFICO'
      'HP=GRAFICO'
      'DESKJET=GRAFICO'
      'LASERJET=GRAFICO'
      'INKJET=GRAFICO'
      'STYLUS=GRAFICO'
      'EPL=GRAFICO'
      'USB=GRAFICO'
      '//'
      '//--- Linha Epson Matricial 9 e 24 agulhas ---//'
      '//'
      'EPSON=EPSON'
      'GENERIC=EPSON'
      'TEXT=EPSON'
      'LX-300=EPSON'
      'LX-810=EPSON'
      'FX-2170=EPSON'
      'FX-1170=EPSON'
      'LQ-1170=EPSON'
      'LQ-2170=EPSON'
      'OKIDATA=EPSON'
      '//'
      '//--- Rima e Emilia ---//'
      '//'
      'RIMA=RIMA'
      'EMILIA=RIMA'
      '//'
      '//--- Linha HP/Xerox padr'#227'o PCL ---//'
      '//'
      'PCL=HP'
      '//'
      '//--- Impressoras 40 Colunas ---//'
      '//'
      'DARUMA=BOBINA'
      'SIGTRON=BOBINA'
      'SWEDA=BOBINA'
      'BEMATECH=BOBINA')
    MostrarProgresso = True
    TamanhoQteLinhas = 65
    TamanhoQteColunas = 96
    TamanhoQteLPP = Seis
    NumerodeCopias = 1
    FonteTamanhoPadrao = S12cpp
    FonteEstiloPadrao = []
    Orientacao = poPortrait
    FonteGrafica = sCourierNew
    ReduzParaCaber = True
    Left = 600
    Top = 24
  end
  object fdqryRel_Nota_Fiscal: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalEmitida
    SQL.Strings = (
      'select '
      '    case tb_nota_fiscal.nf_status when '#39'D'#39' then '#39'DIGITADA'#39
      '                                  when '#39'G'#39' then '#39'GERADA'#39
      '                                  when '#39'A'#39' then '#39'ASSINADA'#39
      '                                  when '#39'T'#39' then '#39'TRANSMITIDA'#39
      '                                  when '#39'E'#39' then '#39'ENV. POR EMAIL'#39
      '                                  when '#39'C'#39' then '#39'CANCELADA'#39
      '                                  when '#39'P'#39' then '#39'PEND. RETORNO'#39
      
        '                                  when '#39'S'#39' then '#39'ENV. PARA SEFAZ' +
        #39
      ''
      '    end as nf_descricao_status,'
      
        '    case tb_nota_fiscal.nf_entrada_saida when '#39'E'#39' then '#39'Entradas' +
        #39
      '                                         when '#39'S'#39' then '#39'Sa'#237'das'#39
      '    end as nf_tipo_nota,'
      '    tb_nota_fiscal.nf_id,'
      '    tb_nota_fiscal.nf_dt_emissao,'
      '    tb_nota_fiscal.nf_dt_lancamento,'
      '    tb_nota_fiscal.nf_data_saida,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_natureza_operacao.nop_destinatario_remetente,'
      '    tb_natureza_operacao.nop_emitir_receber,'
      '    tb_natureza_operacao.nop_descricao_nf,'
      '    tb_nota_fiscal.nf_cliente,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_nota_fiscal.nf_fornecedor,'
      '    tb_fornecedor.for_rsocial_nome,'
      '    tb_nota_fiscal.nf_valor_produtos,'
      '    tb_nota_fiscal.nf_valor_desconto,'
      '    tb_nota_fiscal.nf_valor_despesas,'
      '    tb_nota_fiscal.nf_valor_total,'
      '    tb_nota_fiscal.nf_valor_bc_icms,'
      '    tb_nota_fiscal.nf_valor_icms,'
      '    tb_nota_fiscal.nf_valor_bc_st,'
      '    tb_nota_fiscal.nf_valor_st,'
      '    tb_nota_fiscal.nf_valor_ipi,'
      
        '    coalesce('#39#39'||tb_nota_fiscal.nf_cliente||'#39' - '#39'||tb_cliente.cl' +
        'i_rsocial_nome, '#39#39'||tb_nota_fiscal.nf_fornecedor||'#39' - '#39'||tb_forn' +
        'ecedor.for_rsocial_nome) as nf_destinatario'
      'from tb_nota_fiscal'
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_em' +
        'presa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf' +
        '_natureza_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb' +
        '_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_client' +
        'e.cli_id)'
      
        '   left outer join tb_fornecedor on (tb_nota_fiscal.nf_empresa =' +
        ' tb_fornecedor.for_empresa) and (tb_nota_fiscal.nf_fornecedor = ' +
        'tb_fornecedor.for_id)'
      'where '
      '   ('
      '      (tb_nota_fiscal.nf_empresa = :nf_empresa)      '
      '   )'
      
        'order by tb_nota_fiscal.nf_entrada_saida desc, tb_nota_fiscal.nf' +
        '_id')
    Left = 968
    Top = 71
    ParamData = <
      item
        Name = 'NF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryRel_Nota_FiscalNF_DESCRICAO_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_DESCRICAO_STATUS'
      Origin = 'NF_DESCRICAO_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 15
    end
    object fdqryRel_Nota_FiscalNF_TIPO_NOTA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_TIPO_NOTA'
      Origin = 'NF_TIPO_NOTA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 8
    end
    object fdqryRel_Nota_FiscalNF_ID: TIntegerField
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRel_Nota_FiscalNF_DT_EMISSAO: TDateField
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
    end
    object fdqryRel_Nota_FiscalNF_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'NF_DT_LANCAMENTO'
      Origin = 'NF_DT_LANCAMENTO'
    end
    object fdqryRel_Nota_FiscalNF_DATA_SAIDA: TDateField
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
    end
    object fdqryRel_Nota_FiscalNF_NUMERO: TIntegerField
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
    end
    object fdqryRel_Nota_FiscalNOP_DESTINATARIO_REMETENTE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOP_DESTINATARIO_REMETENTE'
      Origin = 'NOP_DESTINATARIO_REMETENTE'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryRel_Nota_FiscalNOP_EMITIR_RECEBER: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOP_EMITIR_RECEBER'
      Origin = 'NOP_EMITIR_RECEBER'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryRel_Nota_FiscalNOP_DESCRICAO_NF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOP_DESCRICAO_NF'
      Origin = 'NOP_DESCRICAO_NF'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRel_Nota_FiscalNF_CLIENTE: TIntegerField
      FieldName = 'NF_CLIENTE'
      Origin = 'NF_CLIENTE'
    end
    object fdqryRel_Nota_FiscalCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRel_Nota_FiscalNF_FORNECEDOR: TIntegerField
      FieldName = 'NF_FORNECEDOR'
      Origin = 'NF_FORNECEDOR'
    end
    object fdqryRel_Nota_FiscalFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRel_Nota_FiscalNF_VALOR_PRODUTOS: TBCDField
      FieldName = 'NF_VALOR_PRODUTOS'
      Origin = 'NF_VALOR_PRODUTOS'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Nota_FiscalNF_VALOR_DESCONTO: TBCDField
      FieldName = 'NF_VALOR_DESCONTO'
      Origin = 'NF_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Nota_FiscalNF_VALOR_DESPESAS: TBCDField
      FieldName = 'NF_VALOR_DESPESAS'
      Origin = 'NF_VALOR_DESPESAS'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Nota_FiscalNF_VALOR_TOTAL: TBCDField
      FieldName = 'NF_VALOR_TOTAL'
      Origin = 'NF_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Nota_FiscalNF_VALOR_BC_ICMS: TBCDField
      FieldName = 'NF_VALOR_BC_ICMS'
      Origin = 'NF_VALOR_BC_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Nota_FiscalNF_VALOR_ICMS: TBCDField
      FieldName = 'NF_VALOR_ICMS'
      Origin = 'NF_VALOR_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Nota_FiscalNF_VALOR_BC_ST: TBCDField
      FieldName = 'NF_VALOR_BC_ST'
      Origin = 'NF_VALOR_BC_ST'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Nota_FiscalNF_VALOR_ST: TBCDField
      FieldName = 'NF_VALOR_ST'
      Origin = 'NF_VALOR_ST'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Nota_FiscalNF_VALOR_IPI: TBCDField
      FieldName = 'NF_VALOR_IPI'
      Origin = 'NF_VALOR_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Nota_FiscalNF_DESTINATARIO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_DESTINATARIO'
      Origin = 'NF_DESTINATARIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 114
    end
  end
  object fdqryRel_Nota_Fiscal_Item: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalEmitida
    SQL.Strings = (
      'select '
      '    case tb_nota_fiscal.nf_status when '#39'D'#39' then '#39'DIGITADA'#39
      '                                  when '#39'G'#39' then '#39'GERADA'#39
      '                                  when '#39'A'#39' then '#39'ASSINADA'#39
      '                                  when '#39'T'#39' then '#39'TRANSMITIDA'#39
      '                                  when '#39'E'#39' then '#39'ENV. POR EMAIL'#39
      '                                  when '#39'C'#39' then '#39'CANCELADA'#39
      '                                  when '#39'P'#39' then '#39'PEND. RETORNO'#39
      
        '                                  when '#39'S'#39' then '#39'ENV. PARA SEFAZ' +
        #39
      ''
      '    end as nf_descricao_status,'
      
        '    case tb_nota_fiscal.nf_entrada_saida when '#39'E'#39' then '#39'Entradas' +
        #39
      '                                         when '#39'S'#39' then '#39'Saidas'#39
      '    end as nf_tipo_nota,'
      '    tb_nota_fiscal.nf_id,'
      '    tb_nota_fiscal.nf_dt_emissao,'
      '    tb_nota_fiscal.nf_dt_lancamento,'
      '    tb_nota_fiscal.nf_data_saida,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_natureza_operacao.nop_destinatario_remetente,'
      '    tb_natureza_operacao.nop_emitir_receber,'
      '    tb_natureza_operacao.nop_descricao_nf,'
      '    tb_nota_fiscal.nf_cliente,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_nota_fiscal.nf_fornecedor,'
      '    tb_fornecedor.for_rsocial_nome,'
      '    tb_nota_fiscal.nf_valor_produtos,'
      '    tb_nota_fiscal.nf_valor_desconto,'
      '    tb_nota_fiscal.nf_valor_despesas,'
      '    tb_nota_fiscal.nf_valor_total,'
      
        '    coalesce('#39#39'||tb_nota_fiscal.nf_cliente||'#39' - '#39'||tb_cliente.cl' +
        'i_rsocial_nome, '#39#39'||tb_nota_fiscal.nf_fornecedor||'#39' - '#39'||tb_forn' +
        'ecedor.for_rsocial_nome) as nf_destinatario,'
      '    tb_nota_fiscal_item.nfi_sequencia,'
      '    tb_nota_fiscal_item.nfi_produto,'
      '    tb_nota_fiscal_item.nfi_descricao,'
      '    tb_nota_fiscal_item.nfi_cfop,'
      
        '    coalesce(tb_nota_fiscal_item.nfi_icms_csosn, tb_nota_fiscal_' +
        'item.nfi_icms_origem || tb_nota_fiscal_item.nfi_icms_cst) as cst' +
        '_csosn,'
      '    tb_nota_fiscal_item.nfi_valor_unitario,'
      '    tb_nota_fiscal_item.nfi_valor_total,'
      '    tb_nota_fiscal_item.nfi_quantidade'
      'from tb_nota_fiscal'
      
        '   left outer join tb_nota_fiscal_item on (tb_nota_fiscal.nf_emp' +
        'resa = tb_nota_fiscal_item.nfi_empresa) and (tb_nota_fiscal.nf_i' +
        'd = tb_nota_fiscal_item.nfi_nota_fiscal)'
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_em' +
        'presa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf' +
        '_natureza_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb' +
        '_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_client' +
        'e.cli_id)'
      
        '   left outer join tb_fornecedor on (tb_nota_fiscal.nf_empresa =' +
        ' tb_fornecedor.for_empresa) and (tb_nota_fiscal.nf_fornecedor = ' +
        'tb_fornecedor.for_id)'
      'where'
      '   ('
      '      (tb_nota_fiscal.nf_empresa = :nf_empresa)'
      '   )'
      
        'order by tb_nota_fiscal.nf_entrada_saida, tb_nota_fiscal.nf_dt_l' +
        'ancamento, tb_nota_fiscal.nf_data_saida, tb_nota_fiscal.nf_numer' +
        'o, tb_nota_fiscal_item.nfi_sequencia'
      '')
    Left = 968
    Top = 209
    ParamData = <
      item
        Name = 'NF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object strngfldRel_Nota_Fiscal_ItemNF_DESCRICAO_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_DESCRICAO_STATUS'
      Origin = 'NF_DESCRICAO_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 15
    end
    object strngfldRel_Nota_Fiscal_ItemNF_TIPO_NOTA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_TIPO_NOTA'
      Origin = 'NF_TIPO_NOTA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 8
    end
    object fdqryRel_Nota_Fiscal_ItemNF_ID: TIntegerField
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object dtfldRel_Nota_Fiscal_ItemNF_DT_EMISSAO: TDateField
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
    end
    object sqltmstmpfldRel_Nota_Fiscal_ItemNF_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'NF_DT_LANCAMENTO'
      Origin = 'NF_DT_LANCAMENTO'
    end
    object dtfldRel_Nota_Fiscal_ItemNF_DATA_SAIDA: TDateField
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
    end
    object fdqryRel_Nota_Fiscal_ItemNF_NUMERO: TIntegerField
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
    end
    object strngfldRel_Nota_Fiscal_ItemNOP_DESTINATARIO_REMETENTE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOP_DESTINATARIO_REMETENTE'
      Origin = 'NOP_DESTINATARIO_REMETENTE'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object strngfldRel_Nota_Fiscal_ItemNOP_EMITIR_RECEBER: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOP_EMITIR_RECEBER'
      Origin = 'NOP_EMITIR_RECEBER'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object strngfldRel_Nota_Fiscal_ItemNOP_DESCRICAO_NF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOP_DESCRICAO_NF'
      Origin = 'NOP_DESCRICAO_NF'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRel_Nota_Fiscal_ItemNF_CLIENTE: TIntegerField
      FieldName = 'NF_CLIENTE'
      Origin = 'NF_CLIENTE'
    end
    object strngfldRel_Nota_Fiscal_ItemCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRel_Nota_Fiscal_ItemNF_FORNECEDOR: TIntegerField
      FieldName = 'NF_FORNECEDOR'
      Origin = 'NF_FORNECEDOR'
    end
    object strngfldRel_Nota_Fiscal_ItemFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object bcdfldRel_Nota_Fiscal_ItemNF_VALOR_PRODUTOS: TBCDField
      FieldName = 'NF_VALOR_PRODUTOS'
      Origin = 'NF_VALOR_PRODUTOS'
      Precision = 18
      Size = 2
    end
    object bcdfldRel_Nota_Fiscal_ItemNF_VALOR_DESCONTO: TBCDField
      FieldName = 'NF_VALOR_DESCONTO'
      Origin = 'NF_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object bcdfldRel_Nota_Fiscal_ItemNF_VALOR_DESPESAS: TBCDField
      FieldName = 'NF_VALOR_DESPESAS'
      Origin = 'NF_VALOR_DESPESAS'
      Precision = 18
      Size = 2
    end
    object bcdfldRel_Nota_Fiscal_ItemNF_VALOR_TOTAL: TBCDField
      FieldName = 'NF_VALOR_TOTAL'
      Origin = 'NF_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object strngfldRel_Nota_Fiscal_ItemNF_DESTINATARIO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_DESTINATARIO'
      Origin = 'NF_DESTINATARIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 114
    end
    object fdqryRel_Nota_Fiscal_ItemNFI_SEQUENCIA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_SEQUENCIA'
      Origin = 'NFI_SEQUENCIA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRel_Nota_Fiscal_ItemNFI_PRODUTO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_PRODUTO'
      Origin = 'NFI_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object strngfldRel_Nota_Fiscal_ItemNFI_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayWidth = 120
      FieldName = 'NFI_DESCRICAO'
      Origin = 'NFI_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 120
    end
    object strngfldRel_Nota_Fiscal_ItemNFI_CFOP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_CFOP'
      Origin = 'NFI_CFOP'
      ProviderFlags = []
      ReadOnly = True
      Size = 4
    end
    object strngfldRel_Nota_Fiscal_ItemCST_CSOSN: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CST_CSOSN'
      Origin = 'CST_CSOSN'
      ProviderFlags = []
      ReadOnly = True
      Size = 4
    end
    object fmtbcdfldRel_Nota_Fiscal_ItemNFI_VALOR_UNITARIO: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_VALOR_UNITARIO'
      Origin = 'NFI_VALOR_UNITARIO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 10
    end
    object bcdfldRel_Nota_Fiscal_ItemNFI_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_VALOR_TOTAL'
      Origin = 'NFI_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fmtbcdfldRel_Nota_Fiscal_ItemNFI_QUANTIDADE: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_QUANTIDADE'
      Origin = 'NFI_QUANTIDADE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 6
    end
  end
  object fdqryIMPORTAR_NF_ITENS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalEmitida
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
      '    tb_nota_fiscal_item.nfi_unidade,'
      '    tb_nota_fiscal_item.nfi_cfop,'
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
      '    tb_nota_fiscal_item.nfi_valor_impostos,'
      '    tb_nota_fiscal_item.nfi_tipo_produto,'
      '    tb_nota_fiscal_item.nfi_pis_cst,'
      '    tb_nota_fiscal_item.nfi_pis_bc,'
      '    tb_nota_fiscal_item.nfi_pis_aliq,'
      '    tb_nota_fiscal_item.nfi_pis_valor,'
      '    tb_nota_fiscal_item.nfi_confins_cst,'
      '    tb_nota_fiscal_item.nfi_confins_bc,'
      '    tb_nota_fiscal_item.nfi_confins_aliq,'
      '    tb_nota_fiscal_item.nfi_confins_valor,'
      '    tb_produto.prd_descricao,    '
      '    tb_produto.prd_cod_barras,'
      
        '    case when (not tb_nota_fiscal_item.nfi_icms_csosn is null) t' +
        'hen tb_nota_fiscal_item.nfi_icms_origem ||tb_nota_fiscal_item.nf' +
        'i_icms_csosn'
      
        '         when (not tb_nota_fiscal_item.nfi_icms_cst is null) the' +
        'n tb_nota_fiscal_item.nfi_icms_origem ||tb_nota_fiscal_item.nfi_' +
        'icms_cst'
      '         end as CST_CSOSN       '
      '    '
      'from tb_nota_fiscal_item'
      
        '   left outer join tb_produto on (tb_nota_fiscal_item.nfi_empres' +
        'a = tb_produto.prd_empresa) and (tb_nota_fiscal_item.nfi_produto' +
        ' = tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)'
      '   and '
      '      (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal)'
      '   )'
      '  order by tb_nota_fiscal_item.nfi_sequencia')
    Left = 776
    Top = 257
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
    object fdqryIMPORTAR_NF_ITENSNFI_EMPRESA: TIntegerField
      FieldName = 'NFI_EMPRESA'
      Origin = 'NFI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPORTAR_NF_ITENSNFI_NOTA_FISCAL: TIntegerField
      FieldName = 'NFI_NOTA_FISCAL'
      Origin = 'NFI_NOTA_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPORTAR_NF_ITENSNFI_SEQUENCIA: TIntegerField
      FieldName = 'NFI_SEQUENCIA'
      Origin = 'NFI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPORTAR_NF_ITENSNFI_PRODUTO: TIntegerField
      FieldName = 'NFI_PRODUTO'
      Origin = 'NFI_PRODUTO'
      Required = True
    end
    object fdqryIMPORTAR_NF_ITENSNFI_DESCRICAO: TStringField
      DisplayWidth = 120
      FieldName = 'NFI_DESCRICAO'
      Origin = 'NFI_DESCRICAO'
      Size = 120
    end
    object fdqryIMPORTAR_NF_ITENSNFI_QUANTIDADE: TFMTBCDField
      FieldName = 'NFI_QUANTIDADE'
      Origin = 'NFI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryIMPORTAR_NF_ITENSNFI_QTDE_ESTOQUE: TFMTBCDField
      FieldName = 'NFI_QTDE_ESTOQUE'
      Origin = 'NFI_QTDE_ESTOQUE'
      Precision = 18
      Size = 6
    end
    object fdqryIMPORTAR_NF_ITENSNFI_FATOR_CONVERSAO: TStringField
      FieldName = 'NFI_FATOR_CONVERSAO'
      Origin = 'NFI_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryIMPORTAR_NF_ITENSNFI_QTDE_CONVERSAO: TBCDField
      FieldName = 'NFI_QTDE_CONVERSAO'
      Origin = 'NFI_QTDE_CONVERSAO'
      Precision = 18
    end
    object fdqryIMPORTAR_NF_ITENSNFI_UNIDADE: TStringField
      DisplayWidth = 4
      FieldName = 'NFI_UNIDADE'
      Origin = 'NFI_UNIDADE'
      Size = 4
    end
    object fdqryIMPORTAR_NF_ITENSNFI_CFOP: TStringField
      FieldName = 'NFI_CFOP'
      Origin = 'NFI_CFOP'
      Size = 4
    end
    object fdqryIMPORTAR_NF_ITENSNFI_NCM: TStringField
      FieldName = 'NFI_NCM'
      Origin = 'NFI_NCM'
      Size = 8
    end
    object fdqryIMPORTAR_NF_ITENSNFI_VALOR_UNITARIO: TFMTBCDField
      FieldName = 'NFI_VALOR_UNITARIO'
      Origin = 'NFI_VALOR_UNITARIO'
      Precision = 18
      Size = 10
    end
    object fdqryIMPORTAR_NF_ITENSNFI_VALOR_SUB_TOTAL: TBCDField
      FieldName = 'NFI_VALOR_SUB_TOTAL'
      Origin = 'NFI_VALOR_SUB_TOTAL'
      Precision = 18
    end
    object fdqryIMPORTAR_NF_ITENSNFI_VALOR_DESCONTO: TBCDField
      FieldName = 'NFI_VALOR_DESCONTO'
      Origin = 'NFI_VALOR_DESCONTO'
      Precision = 18
    end
    object fdqryIMPORTAR_NF_ITENSNFI_VALOR_DESPESAS: TBCDField
      FieldName = 'NFI_VALOR_DESPESAS'
      Origin = 'NFI_VALOR_DESPESAS'
      Precision = 18
    end
    object fdqryIMPORTAR_NF_ITENSNFI_VALOR_SEGURO: TBCDField
      FieldName = 'NFI_VALOR_SEGURO'
      Origin = 'NFI_VALOR_SEGURO'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NF_ITENSNFI_VALOR_FRETE: TBCDField
      FieldName = 'NFI_VALOR_FRETE'
      Origin = 'NFI_VALOR_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NF_ITENSNFI_VALOR_TOTAL: TBCDField
      FieldName = 'NFI_VALOR_TOTAL'
      Origin = 'NFI_VALOR_TOTAL'
      Precision = 18
    end
    object fdqryIMPORTAR_NF_ITENSNFI_ICMS_ORIGEM: TStringField
      FieldName = 'NFI_ICMS_ORIGEM'
      Origin = 'NFI_ICMS_ORIGEM'
      Size = 1
    end
    object fdqryIMPORTAR_NF_ITENSNFI_ICMS_CSOSN: TStringField
      FieldName = 'NFI_ICMS_CSOSN'
      Origin = 'NFI_ICMS_CSOSN'
      Size = 4
    end
    object fdqryIMPORTAR_NF_ITENSNFI_ICMS_CST: TStringField
      FieldName = 'NFI_ICMS_CST'
      Origin = 'NFI_ICMS_CST'
      Size = 3
    end
    object fdqryIMPORTAR_NF_ITENSNFI_ICMS_BC: TBCDField
      FieldName = 'NFI_ICMS_BC'
      Origin = 'NFI_ICMS_BC'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NF_ITENSNFI_ICMS_VALOR: TBCDField
      FieldName = 'NFI_ICMS_VALOR'
      Origin = 'NFI_ICMS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NF_ITENSNFI_ICMS_ALIQ: TBCDField
      FieldName = 'NFI_ICMS_ALIQ'
      Origin = 'NFI_ICMS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NF_ITENSNFI_ICMS_CRED_ALIQ: TBCDField
      FieldName = 'NFI_ICMS_CRED_ALIQ'
      Origin = 'NFI_ICMS_CRED_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NF_ITENSNFI_ICMS_CRED_VALOR: TBCDField
      FieldName = 'NFI_ICMS_CRED_VALOR'
      Origin = 'NFI_ICMS_CRED_VALOR'
      Precision = 18
    end
    object fdqryIMPORTAR_NF_ITENSNFI_ICMS_ST_BC: TBCDField
      FieldName = 'NFI_ICMS_ST_BC'
      Origin = 'NFI_ICMS_ST_BC'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NF_ITENSNFI_ICMS_ST_VALOR: TBCDField
      FieldName = 'NFI_ICMS_ST_VALOR'
      Origin = 'NFI_ICMS_ST_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NF_ITENSNFI_ICMS_ST_ALIQ: TBCDField
      FieldName = 'NFI_ICMS_ST_ALIQ'
      Origin = 'NFI_ICMS_ST_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NF_ITENSNFI_IPI_CST: TStringField
      FieldName = 'NFI_IPI_CST'
      Origin = 'NFI_IPI_CST'
      Size = 2
    end
    object fdqryIMPORTAR_NF_ITENSNFI_IPI_VALOR: TBCDField
      FieldName = 'NFI_IPI_VALOR'
      Origin = 'NFI_IPI_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NF_ITENSNFI_IPI_ALIQ: TBCDField
      FieldName = 'NFI_IPI_ALIQ'
      Origin = 'NFI_IPI_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NF_ITENSNFI_VALOR_IMPOSTOS: TBCDField
      FieldName = 'NFI_VALOR_IMPOSTOS'
      Origin = 'NFI_VALOR_IMPOSTOS'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NF_ITENSNFI_TIPO_PRODUTO: TStringField
      FieldName = 'NFI_TIPO_PRODUTO'
      Origin = 'NFI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryIMPORTAR_NF_ITENSNFI_PIS_CST: TStringField
      FieldName = 'NFI_PIS_CST'
      Origin = 'NFI_PIS_CST'
      Size = 2
    end
    object fdqryIMPORTAR_NF_ITENSNFI_PIS_BC: TBCDField
      FieldName = 'NFI_PIS_BC'
      Origin = 'NFI_PIS_BC'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NF_ITENSNFI_PIS_ALIQ: TBCDField
      FieldName = 'NFI_PIS_ALIQ'
      Origin = 'NFI_PIS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NF_ITENSNFI_PIS_VALOR: TBCDField
      FieldName = 'NFI_PIS_VALOR'
      Origin = 'NFI_PIS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NF_ITENSNFI_CONFINS_CST: TStringField
      FieldName = 'NFI_CONFINS_CST'
      Origin = 'NFI_CONFINS_CST'
      Size = 2
    end
    object fdqryIMPORTAR_NF_ITENSNFI_CONFINS_BC: TBCDField
      FieldName = 'NFI_CONFINS_BC'
      Origin = 'NFI_CONFINS_BC'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NF_ITENSNFI_CONFINS_ALIQ: TBCDField
      FieldName = 'NFI_CONFINS_ALIQ'
      Origin = 'NFI_CONFINS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NF_ITENSNFI_CONFINS_VALOR: TBCDField
      FieldName = 'NFI_CONFINS_VALOR'
      Origin = 'NFI_CONFINS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NF_ITENSPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPORTAR_NF_ITENSPRD_COD_BARRAS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryIMPORTAR_NF_ITENSCST_CSOSN: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CST_CSOSN'
      Origin = 'CST_CSOSN'
      ProviderFlags = []
      ReadOnly = True
      Size = 5
    end
  end
  object fdqryIMPORTAR_NF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalEmitida
    ResourceOptions.AssignedValues = [rvDirectExecute]
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal.nf_empresa,'
      '    tb_nota_fiscal.nf_id,'
      '    tb_nota_fiscal.nf_entrada_saida,'
      '    tb_nota_fiscal.nf_modelo,'
      '    tb_nota_fiscal.nf_serie,'
      '    tb_nota_fiscal.nf_subserie,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_nota_fiscal.nf_finalidade,'
      '    tb_nota_fiscal.nf_nfe_referenciada,'
      '    tb_nota_fiscal.nf_dt_emissao,'
      '    tb_nota_fiscal.nf_dt_lancamento,'
      '    tb_nota_fiscal.nf_natureza_operacao,'
      '    tb_nota_fiscal.nf_pedido_venda,'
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
      '    tb_nota_fiscal.nf_uf_placa,'
      '    tb_nota_fiscal.nf_tipo_frete,'
      '    tb_nota_fiscal.nf_forma_pagto,'
      '    tb_nota_fiscal.nf_dados_adicionais,'
      '    tb_nota_fiscal.nf_valor_bc_icms_frete,'
      '    tb_nota_fiscal.nf_aliq_icms_frete,'
      '    tb_nota_fiscal.nf_valor_icms_frete,'
      '    tb_nota_fiscal.nf_valor_produtos,'
      '    tb_nota_fiscal.nf_valor_bc_icms,'
      '    tb_nota_fiscal.nf_valor_icms,'
      '    tb_nota_fiscal.nf_valor_bc_st,'
      '    tb_nota_fiscal.nf_valor_st,'
      '    tb_nota_fiscal.nf_valor_bc_ipi,'
      '    tb_nota_fiscal.nf_valor_ipi,'
      '    tb_nota_fiscal.nf_valor_pis,'
      '    tb_nota_fiscal.nf_valor_cofins,'
      '    tb_nota_fiscal.nf_valor_despesas,'
      '    tb_nota_fiscal.nf_valor_desconto,'
      '    tb_nota_fiscal.nf_valor_frete,'
      '    tb_nota_fiscal.nf_valor_seguro,'
      '    tb_nota_fiscal.nf_valor_total,'
      '    tb_nota_fiscal.nf_usuario,'
      '    tb_nota_fiscal.nf_status,'
      '    tb_nota_fiscal.nf_valor_receber_avista,'
      '    tb_nota_fiscal.nf_valor_receber_aprazo,'
      '    tb_nota_fiscal.nf_valor_recebido_dinheiro,'
      '    tb_nota_fiscal.nf_valor_recebido_cartao,'
      '    tb_nota_fiscal.nf_valor_recebido_cheque,'
      '    tb_nota_fiscal.nf_valor_total_receber,'
      '    tb_nota_fiscal.nf_valor_total_recebido'
      'from tb_nota_fiscal'
      'where '
      '   ('
      '      (tb_nota_fiscal.nf_empresa = :nf_empresa)'
      '   and '
      '      (tb_nota_fiscal.nf_id = :nf_id)'
      '   )')
    Left = 776
    Top = 209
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
    object fdqryIMPORTAR_NFNF_EMPRESA: TIntegerField
      FieldName = 'NF_EMPRESA'
      Origin = 'NF_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPORTAR_NFNF_ID: TIntegerField
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPORTAR_NFNF_ENTRADA_SAIDA: TStringField
      FieldName = 'NF_ENTRADA_SAIDA'
      Origin = 'NF_ENTRADA_SAIDA'
      Size = 1
    end
    object fdqryIMPORTAR_NFNF_MODELO: TStringField
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      Size = 2
    end
    object fdqryIMPORTAR_NFNF_SERIE: TIntegerField
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
    end
    object fdqryIMPORTAR_NFNF_SUBSERIE: TStringField
      FieldName = 'NF_SUBSERIE'
      Origin = 'NF_SUBSERIE'
      Size = 2
    end
    object fdqryIMPORTAR_NFNF_NUMERO: TIntegerField
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
    end
    object fdqryIMPORTAR_NFNF_FINALIDADE: TIntegerField
      FieldName = 'NF_FINALIDADE'
      Origin = 'NF_FINALIDADE'
    end
    object fdqryIMPORTAR_NFNF_NFE_REFERENCIADA: TStringField
      FieldName = 'NF_NFE_REFERENCIADA'
      Origin = 'NF_NFE_REFERENCIADA'
      Size = 44
    end
    object fdqryIMPORTAR_NFNF_DT_EMISSAO: TDateField
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
    end
    object fdqryIMPORTAR_NFNF_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'NF_DT_LANCAMENTO'
      Origin = 'NF_DT_LANCAMENTO'
    end
    object fdqryIMPORTAR_NFNF_NATUREZA_OPERACAO: TIntegerField
      FieldName = 'NF_NATUREZA_OPERACAO'
      Origin = 'NF_NATUREZA_OPERACAO'
    end
    object fdqryIMPORTAR_NFNF_PEDIDO_VENDA: TIntegerField
      FieldName = 'NF_PEDIDO_VENDA'
      Origin = 'NF_PEDIDO_VENDA'
    end
    object fdqryIMPORTAR_NFNF_DATA_SAIDA: TDateField
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
    end
    object fdqryIMPORTAR_NFNF_HORA_SAIDA: TTimeField
      FieldName = 'NF_HORA_SAIDA'
      Origin = 'NF_HORA_SAIDA'
    end
    object fdqryIMPORTAR_NFNF_CLIENTE: TIntegerField
      FieldName = 'NF_CLIENTE'
      Origin = 'NF_CLIENTE'
    end
    object fdqryIMPORTAR_NFNF_FORNECEDOR: TIntegerField
      FieldName = 'NF_FORNECEDOR'
      Origin = 'NF_FORNECEDOR'
    end
    object fdqryIMPORTAR_NFNF_VOLUME: TIntegerField
      FieldName = 'NF_VOLUME'
      Origin = 'NF_VOLUME'
    end
    object fdqryIMPORTAR_NFNF_ESPECIE: TStringField
      FieldName = 'NF_ESPECIE'
      Origin = 'NF_ESPECIE'
      Size = 60
    end
    object fdqryIMPORTAR_NFNF_MARCA: TStringField
      FieldName = 'NF_MARCA'
      Origin = 'NF_MARCA'
      Size = 60
    end
    object fdqryIMPORTAR_NFNF_NUMERACAO: TStringField
      FieldName = 'NF_NUMERACAO'
      Origin = 'NF_NUMERACAO'
      Size = 60
    end
    object fdqryIMPORTAR_NFNF_PESO_LIQUIDO: TBCDField
      FieldName = 'NF_PESO_LIQUIDO'
      Origin = 'NF_PESO_LIQUIDO'
      Precision = 18
      Size = 3
    end
    object fdqryIMPORTAR_NFNF_PESO_BRUTO: TBCDField
      FieldName = 'NF_PESO_BRUTO'
      Origin = 'NF_PESO_BRUTO'
      Precision = 18
      Size = 3
    end
    object fdqryIMPORTAR_NFNF_TRANSPORTADOR: TIntegerField
      FieldName = 'NF_TRANSPORTADOR'
      Origin = 'NF_TRANSPORTADOR'
    end
    object fdqryIMPORTAR_NFNF_PLACA: TStringField
      FieldName = 'NF_PLACA'
      Origin = 'NF_PLACA'
      Size = 8
    end
    object fdqryIMPORTAR_NFNF_UF_PLACA: TStringField
      FieldName = 'NF_UF_PLACA'
      Origin = 'NF_UF_PLACA'
      Size = 2
    end
    object fdqryIMPORTAR_NFNF_TIPO_FRETE: TIntegerField
      FieldName = 'NF_TIPO_FRETE'
      Origin = 'NF_TIPO_FRETE'
    end
    object fdqryIMPORTAR_NFNF_FORMA_PAGTO: TIntegerField
      FieldName = 'NF_FORMA_PAGTO'
      Origin = 'NF_FORMA_PAGTO'
    end
    object fdqryIMPORTAR_NFNF_DADOS_ADICIONAIS: TBlobField
      FieldName = 'NF_DADOS_ADICIONAIS'
      Origin = 'NF_DADOS_ADICIONAIS'
    end
    object fdqryIMPORTAR_NFNF_VALOR_BC_ICMS_FRETE: TBCDField
      FieldName = 'NF_VALOR_BC_ICMS_FRETE'
      Origin = 'NF_VALOR_BC_ICMS_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NFNF_ALIQ_ICMS_FRETE: TBCDField
      FieldName = 'NF_ALIQ_ICMS_FRETE'
      Origin = 'NF_ALIQ_ICMS_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NFNF_VALOR_ICMS_FRETE: TBCDField
      FieldName = 'NF_VALOR_ICMS_FRETE'
      Origin = 'NF_VALOR_ICMS_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NFNF_VALOR_PRODUTOS: TBCDField
      FieldName = 'NF_VALOR_PRODUTOS'
      Origin = 'NF_VALOR_PRODUTOS'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NFNF_VALOR_BC_ICMS: TBCDField
      FieldName = 'NF_VALOR_BC_ICMS'
      Origin = 'NF_VALOR_BC_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NFNF_VALOR_ICMS: TBCDField
      FieldName = 'NF_VALOR_ICMS'
      Origin = 'NF_VALOR_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NFNF_VALOR_BC_ST: TBCDField
      FieldName = 'NF_VALOR_BC_ST'
      Origin = 'NF_VALOR_BC_ST'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NFNF_VALOR_ST: TBCDField
      FieldName = 'NF_VALOR_ST'
      Origin = 'NF_VALOR_ST'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NFNF_VALOR_BC_IPI: TBCDField
      FieldName = 'NF_VALOR_BC_IPI'
      Origin = 'NF_VALOR_BC_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NFNF_VALOR_IPI: TBCDField
      FieldName = 'NF_VALOR_IPI'
      Origin = 'NF_VALOR_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NFNF_VALOR_PIS: TBCDField
      FieldName = 'NF_VALOR_PIS'
      Origin = 'NF_VALOR_PIS'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NFNF_VALOR_COFINS: TBCDField
      FieldName = 'NF_VALOR_COFINS'
      Origin = 'NF_VALOR_COFINS'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NFNF_VALOR_DESPESAS: TBCDField
      FieldName = 'NF_VALOR_DESPESAS'
      Origin = 'NF_VALOR_DESPESAS'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NFNF_VALOR_DESCONTO: TBCDField
      FieldName = 'NF_VALOR_DESCONTO'
      Origin = 'NF_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NFNF_VALOR_FRETE: TBCDField
      FieldName = 'NF_VALOR_FRETE'
      Origin = 'NF_VALOR_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NFNF_VALOR_SEGURO: TBCDField
      FieldName = 'NF_VALOR_SEGURO'
      Origin = 'NF_VALOR_SEGURO'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NFNF_VALOR_TOTAL: TBCDField
      FieldName = 'NF_VALOR_TOTAL'
      Origin = 'NF_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NFNF_USUARIO: TIntegerField
      FieldName = 'NF_USUARIO'
      Origin = 'NF_USUARIO'
    end
    object fdqryIMPORTAR_NFNF_STATUS: TStringField
      FieldName = 'NF_STATUS'
      Origin = 'NF_STATUS'
      Size = 1
    end
    object fdqryIMPORTAR_NFNF_VALOR_RECEBER_AVISTA: TBCDField
      FieldName = 'NF_VALOR_RECEBER_AVISTA'
      Origin = 'NF_VALOR_RECEBER_AVISTA'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NFNF_VALOR_RECEBER_APRAZO: TBCDField
      FieldName = 'NF_VALOR_RECEBER_APRAZO'
      Origin = 'NF_VALOR_RECEBER_APRAZO'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NFNF_VALOR_RECEBIDO_DINHEIRO: TBCDField
      FieldName = 'NF_VALOR_RECEBIDO_DINHEIRO'
      Origin = 'NF_VALOR_RECEBIDO_DINHEIRO'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NFNF_VALOR_RECEBIDO_CARTAO: TBCDField
      FieldName = 'NF_VALOR_RECEBIDO_CARTAO'
      Origin = 'NF_VALOR_RECEBIDO_CARTAO'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NFNF_VALOR_RECEBIDO_CHEQUE: TBCDField
      FieldName = 'NF_VALOR_RECEBIDO_CHEQUE'
      Origin = 'NF_VALOR_RECEBIDO_CHEQUE'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NFNF_VALOR_TOTAL_RECEBER: TBCDField
      FieldName = 'NF_VALOR_TOTAL_RECEBER'
      Origin = 'NF_VALOR_TOTAL_RECEBER'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_NFNF_VALOR_TOTAL_RECEBIDO: TBCDField
      FieldName = 'NF_VALOR_TOTAL_RECEBIDO'
      Origin = 'NF_VALOR_TOTAL_RECEBIDO'
      Precision = 18
      Size = 2
    end
  end
  object fdqryPESQUISA_NOTA_FISCAL: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalEmitida
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal.nf_id,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_nota_fiscal.nf_modelo,'
      '    tb_nota_fiscal.nf_serie,'
      
        '    case tb_natureza_operacao.nop_emitir_receber when '#39'E'#39' then '#39 +
        'EMITIDA'#39
      
        '                                                 when '#39'R'#39' then '#39 +
        'RECEBIDA'#39
      
        '                                                 end nop_emitir_' +
        'receber,'
      
        '    coalesce('#39'CLI: '#39'||tb_cliente.cli_rsocial_nome, '#39'FOR: '#39'||tb_f' +
        'ornecedor.for_rsocial_nome) as nf_destinatario,'
      '    tb_nota_fiscal.nf_valor_total,'
      '    tb_nota_fiscal_nfe.nfe_chave_acesso'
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
      '      (tb_nota_fiscal.nf_empresa = :nf_empresa)'
      '   )'
      'order by tb_nota_fiscal.nf_id desc')
    Left = 776
    Top = 162
    ParamData = <
      item
        Name = 'NF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_NOTA_FISCALNF_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_NOTA_FISCALNF_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero'
      DisplayWidth = 15
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
    end
    object fdqryPESQUISA_NOTA_FISCALNF_MODELO: TStringField
      DisplayLabel = 'Modelo'
      DisplayWidth = 10
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      Size = 2
    end
    object fdqryPESQUISA_NOTA_FISCALNF_SERIE: TIntegerField
      DisplayLabel = 'S'#233'rie'
      DisplayWidth = 10
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
    end
    object fdqryPESQUISA_NOTA_FISCALNF_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'NF_VALOR_TOTAL'
      Origin = 'NF_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NOTA_FISCALNF_DESTINATARIO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Destinat'#225'rio / Remetente'
      DisplayWidth = 80
      FieldName = 'NF_DESTINATARIO'
      Origin = 'NF_DESTINATARIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 105
    end
    object fdqryPESQUISA_NOTA_FISCALNOP_EMITIR_RECEBER: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Emitida/Recebida'
      DisplayWidth = 20
      FieldName = 'NOP_EMITIR_RECEBER'
      Origin = 'NOP_EMITIR_RECEBER'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 8
    end
    object fdqryPESQUISA_NOTA_FISCALNFE_CHAVE_ACESSO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Chave de Acesso'
      DisplayWidth = 50
      FieldName = 'NFE_CHAVE_ACESSO'
      Origin = 'NFE_CHAVE_ACESSO'
      ProviderFlags = []
      ReadOnly = True
      EditMask = '#### #### #### #### #### #### #### #### #### #### ####;0'
      Size = 44
    end
  end
  object frxrprtREL_NOTA_FISCAL: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 42467.563357442100000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      
        '//Declara'#231#227'o das vari'#225'veis, tem que ser assim, bem no come'#231'o do ' +
        'script  '
      'var '
      '  dAuxTotalVenda    : Double;'
      '  dAuxTotalBase     : Double;'
      '  dAuxTotalICMS     : Double;    '
      '  dAuxTotalST       : Double;'
      '  dAuxTotalIPI      : Double;      '
      '        '
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '    mmoLinha.Color := $00EBEBEB'
      '  else'
      '    mmoLinha.Color := clWhite;'
      ''
      '  // teste pra ver se '#233' item da mesma venda'
      
        '  if <frxDBDatasetREL_NOTA_FISCAL."NF_DESCRICAO_STATUS"> <> '#39'CAN' +
        'CELADA'#39' then'
      '  begin              '
      
        '    dAuxTotalVenda := dAuxTotalVenda + <frxDBDatasetREL_NOTA_FIS' +
        'CAL."NF_VALOR_TOTAL">;'
      
        '    dAuxTotalBase  := dAuxTotalBase  + <frxDBDatasetREL_NOTA_FIS' +
        'CAL."NF_VALOR_BC_ICMS">;'
      
        '    dAuxTotalICMS  := dAuxTotalICMS  + <frxDBDatasetREL_NOTA_FIS' +
        'CAL."NF_VALOR_ICMS">;'
      
        '    dAuxTotalST    := dAuxTotalST    + <frxDBDatasetREL_NOTA_FIS' +
        'CAL."NF_VALOR_ST">;'
      
        '    dAuxTotalIPI   := dAuxTotalIPI   + <frxDBDatasetREL_NOTA_FIS' +
        'CAL."NF_VALOR_IPI">;        '
      '  end            '
      'end;'
      ''
      'procedure mmTituloOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  if <frxDBDatasetREL_NOTA_FISCAL."NF_TIPO_NOTA"> = '#39'Entradas'#39' t' +
        'hen'
      '    mmTitulo.Text := '#39'Dt. Entrada'#39
      '  else'
      '    mmTitulo.Text := '#39'Dt. Sa'#237'da'#39';'
      'end;'
      ''
      'procedure mmDataOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  if <frxDBDatasetREL_NOTA_FISCAL."NF_TIPO_NOTA"> = '#39'Entradas'#39' t' +
        'hen'
      '  begin              '
      
        '    mmData.Text := <frxDBDatasetREL_NOTA_FISCAL."NF_DT_EMISSAO">' +
        ';  '
      
        '    mmEmissao.Text := <frxDBDatasetREL_NOTA_FISCAL."NF_DT_LANCAM' +
        'ENTO">;          '
      '  end            '
      '  else'
      '  begin              '
      
        '    mmData.Text := <frxDBDatasetREL_NOTA_FISCAL."NF_DATA_SAIDA">' +
        ';'
      
        '    mmEmissao.Text := <frxDBDatasetREL_NOTA_FISCAL."NF_DT_EMISSA' +
        'O">;        '
      '  end            '
      'end;'
      '  '
      'procedure mmEmissaoOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  if <frxDBDatasetREL_NOTA_FISCAL."NF_DESCRICAO_STATUS"> = '#39'CANC' +
        'ELADA'#39' then'
      '  begin'
      '    mmEmissao.Font.Color      := clRed;'
      '    mmData.Font.Color         := clRed;'
      '    mmNumero.Font.Color       := clRed;'
      '    mmDestinatario.Font.Color := clRed;'
      '    mmValor.Font.Color        := clRed;'
      '    mmStatus.Font.Color       := clRed;'
      '    mmBaseIcms.Font.Color     := clRed;'
      '    mmVlrIcms.Font.Color      := clRed;'
      '    mmVlrSt.Font.Color        := clRed;'
      '    mmVlrIpi.Font.Color       := clRed;        '
      '    mmNatureza.Font.Color     := clRed;        '
      '  end'
      '  else'
      '  begin'
      '    mmEmissao.Font.Color      := clBlack;'
      '    mmData.Font.Color         := clBlack;'
      '    mmNumero.Font.Color       := clBlack;'
      '    mmDestinatario.Font.Color := clBlack;'
      '    mmValor.Font.Color        := clBlack;'
      '    mmStatus.Font.Color       := clBlack;'
      '    mmBaseIcms.Font.Color     := clBlack;'
      '    mmVlrIcms.Font.Color      := clBlack;'
      '    mmVlrSt.Font.Color        := clBlack;'
      '    mmVlrIpi.Font.Color       := clBlack;        '
      '    mmNatureza.Font.Color     := clBlack;        '
      '  end          '
      'end;'
      ''
      'procedure GroupFooter1OnBeforePrint(Sender: TfrxComponent);'
      'begin    '
      
        '  mmValorTotal.Text := FormatFloat('#39'###,##0.00'#39',dAuxTotalVenda);' +
        ' '
      
        '  mmTotalBase.Text  := FormatFloat('#39'###,##0.00'#39',dAuxTotalBase); ' +
        ' '
      
        '  mmTotalICMS.Text  := FormatFloat('#39'###,##0.00'#39',dAuxTotalICMS); ' +
        ' '
      '  mmTotalST.Text    := FormatFloat('#39'###,##0.00'#39',dAuxTotalST);  '
      
        '  mmTotalIPI.Text   := FormatFloat('#39'###,##0.00'#39',dAuxTotalIPI);  ' +
        '// atribui valor ao memo, aqui no sum'#225'rio      '
      'end;'
      ''
      'procedure GroupHeader1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  dAuxTotalVenda := 0;'
      '  dAuxTotalBase  := 0;'
      '  dAuxTotalICMS  := 0;    '
      '  dAuxTotalST    := 0;'
      '  dAuxTotalIPI   := 0;      '
      'end;'
      ''
      'begin            '
      
        '  // inicializar a vari'#225'vel, tem que ser dentro deste begin/end ' +
        'que aparece por default no script'
      '  dAuxTotalVenda := 0;'
      '  dAuxTotalBase  := 0;'
      '  dAuxTotalICMS  := 0;    '
      '  dAuxTotalST    := 0;'
      '  dAuxTotalIPI   := 0;      '
      'end.')
    Left = 968
    Top = 162
    Datasets = <
      item
        DataSet = frxdbdtstREL_NOTA_FISCAL
        DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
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
        Name = 'vQualData'
        Value = Null
      end
      item
        Name = 'vQualTitulo'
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
    object Page1: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 17.763779527559100000
        Top = 351.496290000000000000
        Width = 1084.725110000000000000
        object Memo4: TfrxMemoView
          Top = 1.000000000000000000
          Width = 994.016390000000000000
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
          Left = 1009.134510000000000000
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
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 230.551330000000000000
        Width = 1084.725110000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstREL_NOTA_FISCAL
        DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 1084.725110000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object mmEmissao: TfrxMemoView
          Left = 1.559060000000000000
          Top = 2.000000000000000000
          Width = 68.031496060000000000
          Height = 15.118110240000000000
          OnBeforePrint = 'mmEmissaoOnBeforePrint'
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL."NF_DT_EMISSAO"]')
          ParentFont = False
        end
        object mmNumero: TfrxMemoView
          Left = 144.299320000000000000
          Top = 2.000000000000000000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          DataField = 'NF_NUMERO'
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL."NF_NUMERO"]')
          ParentFont = False
        end
        object mmDestinatario: TfrxMemoView
          Left = 207.669450000000000000
          Top = 2.000000000000000000
          Width = 286.488188980000000000
          Height = 15.118110240000000000
          DataField = 'NF_DESTINATARIO'
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL."NF_DESTINATARIO"]')
          ParentFont = False
        end
        object mmValor: TfrxMemoView
          Left = 1009.134510000000000000
          Top = 2.000000000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DataField = 'NF_VALOR_TOTAL'
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL."NF_VALOR_TOTAL"]')
          ParentFont = False
        end
        object mmStatus: TfrxMemoView
          Left = 495.685530000000000000
          Top = 2.000000000000000000
          Width = 98.267780000000000000
          Height = 15.118110240000000000
          DataField = 'NF_DESCRICAO_STATUS'
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL."NF_DESCRICAO_STATUS"]')
          ParentFont = False
        end
        object mmNatureza: TfrxMemoView
          Left = 596.189550000000000000
          Top = 2.000000000000000000
          Width = 142.866141730000000000
          Height = 15.118110240000000000
          DataField = 'NOP_DESCRICAO_NF'
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL."NOP_DESCRICAO_NF"]')
          ParentFont = False
        end
        object mmData: TfrxMemoView
          Left = 72.811070000000000000
          Top = 2.000000000000000000
          Width = 68.031496060000000000
          Height = 15.118110240000000000
          OnBeforePrint = 'mmDataOnBeforePrint'
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haCenter
          ParentFont = False
        end
        object mmBaseIcms: TfrxMemoView
          Left = 740.685530000000000000
          Top = 2.000000000000000000
          Width = 64.251968500000000000
          Height = 15.118110240000000000
          DataField = 'NF_VALOR_BC_ICMS'
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL."NF_VALOR_BC_ICMS"]')
          ParentFont = False
        end
        object mmVlrIcms: TfrxMemoView
          Left = 808.276130000000000000
          Top = 2.000000000000000000
          Width = 64.251968500000000000
          Height = 15.118110240000000000
          DataField = 'NF_VALOR_ICMS'
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL."NF_VALOR_ICMS"]')
          ParentFont = False
        end
        object mmVlrSt: TfrxMemoView
          Left = 875.646260000000000000
          Top = 2.000000000000000000
          Width = 64.251968500000000000
          Height = 15.118110240000000000
          DataField = 'NF_VALOR_ST'
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL."NF_VALOR_ST"]')
          ParentFont = False
        end
        object mmVlrIpi: TfrxMemoView
          Left = 943.000620000000000000
          Top = 2.000000000000000000
          Width = 64.251968500000000000
          Height = 15.118110240000000000
          DataField = 'NF_VALOR_IPI'
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL."NF_VALOR_IPI"]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 75.590551181102400000
        Top = 18.897650000000000000
        Width = 1084.725110000000000000
        object Memo3: TfrxMemoView
          Align = baClient
          Width = 1084.725110000000000000
          Height = 75.590551181102400000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 723.653533540000000000
          Top = 33.015745590000000000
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
          Left = 723.653533540000000000
          Top = 55.251966060000000000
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
          Width = 680.315400000000000000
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
          Width = 680.315400000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          Left = 1.559060000000000000
          Top = 59.031540000000010000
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
          Top = 59.031583940000000000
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
          Top = 59.031583940000000000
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
          Left = 723.653977800000000000
          Top = 7.779530000000001000
          Width = 359.055118110000000000
          Height = 18.897637800000000000
          Memo.UTF8W = (
            '[vNomeEmpresa]')
        end
        object Memo17: TfrxMemoView
          Left = 194.315090000000000000
          Top = 59.031540000000010000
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
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Height = 52.913420000000000000
        Top = 154.960730000000000000
        Width = 1084.725110000000000000
        OnBeforePrint = 'GroupHeader1OnBeforePrint'
        Condition = 'frxDBDatasetREL_NOTA_FISCAL."NF_TIPO_NOTA"'
        object frxDBDatasetREL_NOTA_FISCALNF_TIPO_NOTA: TfrxMemoView
          Width = 1084.725110000000000000
          Height = 34.015770000000000000
          DataField = 'NF_TIPO_NOTA'
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL."NF_TIPO_NOTA"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          Left = 1.559060000000000000
          Top = 36.795300000000000000
          Width = 68.031496060000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Emiss'#227'o')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 144.299320000000000000
          Top = 36.795300000000000000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'N'#186' NF-e')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 207.669450000000000000
          Top = 36.795300000000000000
          Width = 286.488188976378000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Destinat'#225'rio / Remetente')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 1009.134510000000000000
          Top = 36.795300000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Valor NF-e')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 495.685530000000000000
          Top = 36.795300000000000000
          Width = 98.267780000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Status NF-e')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 596.189550000000000000
          Top = 36.795300000000000000
          Width = 142.866141732283000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Natureza de Opera'#231#227'o')
          ParentFont = False
        end
        object mmTitulo: TfrxMemoView
          Left = 72.811070000000000000
          Top = 36.795300000000000000
          Width = 68.031496060000000000
          Height = 15.118110240000000000
          OnBeforePrint = 'mmTituloOnBeforePrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Entrada')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 740.685530000000000000
          Top = 36.795300000000000000
          Width = 64.251968500000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Base ICMS')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 808.276130000000000000
          Top = 36.795300000000000000
          Width = 64.251968500000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr ICMS')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 875.646260000000000000
          Top = 36.795300000000000000
          Width = 64.251968500000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr ST')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 943.000620000000000000
          Top = 36.795300000000000000
          Width = 64.251968500000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr IPI')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 272.126160000000000000
        Width = 1084.725110000000000000
        OnBeforePrint = 'GroupFooter1OnBeforePrint'
        object Memo6: TfrxMemoView
          Left = 644.984850000000000000
          Top = 1.779530000000022000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Total:')
          ParentFont = False
        end
        object mmQtdeReg: TfrxMemoView
          Left = 1.559060000000000000
          Top = 1.779530000000022000
          Width = 136.063080000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Total Reg.: [<Line>]')
          ParentFont = False
        end
        object mmValorTotal: TfrxMemoView
          Left = 1009.134558820000000000
          Top = 1.779530000000022000
          Width = 75.590551180000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          HAlign = haRight
          ParentFont = False
        end
        object mmTotalBase: TfrxMemoView
          Left = 740.787880000000000000
          Top = 1.779530000000022000
          Width = 64.251968500000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          HAlign = haRight
          ParentFont = False
        end
        object mmTotalICMS: TfrxMemoView
          Left = 808.378480000000000000
          Top = 1.779530000000022000
          Width = 64.251968500000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          HAlign = haRight
          ParentFont = False
        end
        object mmTotalST: TfrxMemoView
          Left = 875.748610000000000000
          Top = 1.779530000000022000
          Width = 64.251968500000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          HAlign = haRight
          ParentFont = False
        end
        object mmTotalIPI: TfrxMemoView
          Left = 943.102970000000000000
          Top = 1.779530000000022000
          Width = 64.251968500000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          HAlign = haRight
          ParentFont = False
        end
      end
    end
  end
  object frxdbdtstREL_NOTA_FISCAL: TfrxDBDataset
    UserName = 'frxDBDatasetREL_NOTA_FISCAL'
    CloseDataSource = False
    FieldAliases.Strings = (
      'NF_DESCRICAO_STATUS=NF_DESCRICAO_STATUS'
      'NF_TIPO_NOTA=NF_TIPO_NOTA'
      'NF_ID=NF_ID'
      'NF_DT_EMISSAO=NF_DT_EMISSAO'
      'NF_DT_LANCAMENTO=NF_DT_LANCAMENTO'
      'NF_DATA_SAIDA=NF_DATA_SAIDA'
      'NF_NUMERO=NF_NUMERO'
      'NOP_DESTINATARIO_REMETENTE=NOP_DESTINATARIO_REMETENTE'
      'NOP_EMITIR_RECEBER=NOP_EMITIR_RECEBER'
      'NOP_DESCRICAO_NF=NOP_DESCRICAO_NF'
      'NF_CLIENTE=NF_CLIENTE'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'NF_FORNECEDOR=NF_FORNECEDOR'
      'FOR_RSOCIAL_NOME=FOR_RSOCIAL_NOME'
      'NF_VALOR_PRODUTOS=NF_VALOR_PRODUTOS'
      'NF_VALOR_DESCONTO=NF_VALOR_DESCONTO'
      'NF_VALOR_DESPESAS=NF_VALOR_DESPESAS'
      'NF_VALOR_TOTAL=NF_VALOR_TOTAL'
      'NF_VALOR_BC_ICMS=NF_VALOR_BC_ICMS'
      'NF_VALOR_ICMS=NF_VALOR_ICMS'
      'NF_VALOR_BC_ST=NF_VALOR_BC_ST'
      'NF_VALOR_ST=NF_VALOR_ST'
      'NF_VALOR_IPI=NF_VALOR_IPI'
      'NF_DESTINATARIO=NF_DESTINATARIO')
    DataSet = fdqryRel_Nota_Fiscal
    BCDToCurrency = False
    Left = 968
    Top = 112
  end
  object frxdbdtstREL_NOTA_FISCAL_ITEM: TfrxDBDataset
    UserName = 'frxDBDatasetREL_NOTA_FISCAL_ITEM'
    CloseDataSource = False
    FieldAliases.Strings = (
      'NF_DESCRICAO_STATUS=NF_DESCRICAO_STATUS'
      'NF_TIPO_NOTA=NF_TIPO_NOTA'
      'NF_ID=NF_ID'
      'NF_DT_EMISSAO=NF_DT_EMISSAO'
      'NF_DT_LANCAMENTO=NF_DT_LANCAMENTO'
      'NF_DATA_SAIDA=NF_DATA_SAIDA'
      'NF_NUMERO=NF_NUMERO'
      'NOP_DESTINATARIO_REMETENTE=NOP_DESTINATARIO_REMETENTE'
      'NOP_EMITIR_RECEBER=NOP_EMITIR_RECEBER'
      'NOP_DESCRICAO_NF=NOP_DESCRICAO_NF'
      'NF_CLIENTE=NF_CLIENTE'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'NF_FORNECEDOR=NF_FORNECEDOR'
      'FOR_RSOCIAL_NOME=FOR_RSOCIAL_NOME'
      'NF_VALOR_PRODUTOS=NF_VALOR_PRODUTOS'
      'NF_VALOR_DESCONTO=NF_VALOR_DESCONTO'
      'NF_VALOR_DESPESAS=NF_VALOR_DESPESAS'
      'NF_VALOR_TOTAL=NF_VALOR_TOTAL'
      'NF_DESTINATARIO=NF_DESTINATARIO'
      'NFI_SEQUENCIA=NFI_SEQUENCIA'
      'NFI_PRODUTO=NFI_PRODUTO'
      'NFI_DESCRICAO=NFI_DESCRICAO'
      'NFI_CFOP=NFI_CFOP'
      'CST_CSOSN=CST_CSOSN'
      'NFI_VALOR_UNITARIO=NFI_VALOR_UNITARIO'
      'NFI_VALOR_TOTAL=NFI_VALOR_TOTAL'
      'NFI_QUANTIDADE=NFI_QUANTIDADE')
    DataSet = fdqryRel_Nota_Fiscal_Item
    BCDToCurrency = False
    Left = 968
    Top = 257
  end
  object frxrprtREL_NOTA_FISCAL_ITEM: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 42467.564543032400000000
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
      'procedure mmTituloOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  if <frxDBDatasetREL_NOTA_FISCAL_ITEM."NF_TIPO_NOTA"> = '#39'Entrad' +
        'as'#39' then'
      '    mmTitulo.Text := '#39'Dt. Entrada'#39
      '  else'
      '    mmTitulo.Text := '#39'Dt. Sa'#237'da'#39';'
      'end;'
      ''
      'procedure mmDataOnBeforePrint(Sender: TfrxComponent);'
      
        'begin                                                           ' +
        '     '
      
        '  if <frxDBDatasetREL_NOTA_FISCAL_ITEM."NF_TIPO_NOTA"> = '#39'Entrad' +
        'as'#39' then'
      '  begin              '
      
        '    mmData.Text := <frxDBDatasetREL_NOTA_FISCAL_ITEM."NF_DT_EMIS' +
        'SAO">;    '
      
        '    mmEmissao.Text := <frxDBDatasetREL_NOTA_FISCAL_ITEM."NF_DT_L' +
        'ANCAMENTO">;          '
      '  end            '
      '  else'
      '  begin              '
      
        '    mmData.Text := <frxDBDatasetREL_NOTA_FISCAL_ITEM."NF_DATA_SA' +
        'IDA">;'
      
        '    mmEmissao.Text := <frxDBDatasetREL_NOTA_FISCAL_ITEM."NF_DT_E' +
        'MISSAO">;        '
      '  end            '
      'end;'
      '  '
      'procedure mmEmissaoOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  if <frxDBDatasetREL_NOTA_FISCAL_ITEM."NF_DESCRICAO_STATUS"> = ' +
        #39'CANCELADA'#39' then'
      '  begin'
      '    mmEmissao.Font.Color := clRed;'
      '    mmData.Font.Color := clRed;'
      '    mmNumero.Font.Color := clRed;'
      '    mmDestinatario.Font.Color := clRed;'
      '    mmStatus.Font.Color := clRed;'
      '    mmNatureza.Font.Color := clRed;        '
      '  end'
      '  else'
      '  begin'
      '    mmEmissao.Font.Color := clBlack;'
      '    mmData.Font.Color := clBlack;'
      '    mmNumero.Font.Color := clBlack;'
      '    mmDestinatario.Font.Color := clBlack;'
      '    mmStatus.Font.Color := clBlack;'
      '    mmNatureza.Font.Color := clBlack;        '
      '  end          '
      'end;'
      ''
      'procedure mmSequenciaOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  if <frxDBDatasetREL_NOTA_FISCAL_ITEM."NF_DESCRICAO_STATUS"> = ' +
        #39'CANCELADA'#39' then'
      '  begin'
      '    mmSequencia.Font.Color := clRed;'
      '    mmProduto.Font.Color := clRed;'
      '    mmCst.Font.Color := clRed;'
      '    mmCfop.Font.Color := clRed;'
      '    mmQuantidade.Font.Color := clRed;'
      '    mmUnitario.Font.Color := clRed;'
      
        '    mmValor.font.Color := clRed;                                ' +
        '                                                    '
      '  end'
      '  else'
      '  begin'
      '    mmSequencia.Font.Color := clBlack;'
      '    mmProduto.Font.Color := clBlack;'
      '    mmCst.Font.Color := clBlack;'
      '    mmCfop.Font.Color := clBlack;'
      '    mmQuantidade.Font.Color := clBlack;'
      '    mmUnitario.Font.Color := clBlack;'
      
        '    mmValor.font.Color := clBlack;                              ' +
        '                                                      '
      '  end          '
      'end;'
      '     '
      'begin'
      ''
      'end.')
    Left = 968
    Top = 306
    Datasets = <
      item
        DataSet = frxdbdtstREL_NOTA_FISCAL_ITEM
        DataSetName = 'frxDBDatasetREL_NOTA_FISCAL_ITEM'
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
        Name = 'vQualData'
        Value = Null
      end
      item
        Name = 'vQualTitulo'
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
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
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
    object Page1: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      Frame.Typ = [ftBottom]
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Height = 52.913420000000000000
        Top = 166.299320000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBDatasetREL_NOTA_FISCAL_ITEM."NF_TIPO_NOTA"'
        object Memo29: TfrxMemoView
          Align = baClient
          Width = 1046.929810000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object frxDBDatasetREL_NOTA_FISCALNF_TIPO_NOTA: TfrxMemoView
          Width = 1046.929810000000000000
          Height = 34.015770000000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL_ITEM."NF_TIPO_NOTA"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          Left = 1.559060000000000000
          Top = 36.795300000000000000
          Width = 79.370086060000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Emiss'#227'o')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 168.299320000000000000
          Top = 36.795300000000000000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'N'#186' NF-e')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 232.669450000000000000
          Top = 36.795300000000000000
          Width = 370.393940000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Destinat'#225'rio / Remetente')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 637.685530000000000000
          Top = 36.795300000000000000
          Width = 136.063080000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Status NF-e')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 778.189550000000000000
          Top = 36.795300000000000000
          Width = 264.567100000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Natureza de Opera'#231#227'o')
          ParentFont = False
        end
        object mmTitulo: TfrxMemoView
          Left = 84.811070000000000000
          Top = 36.795300000000000000
          Width = 79.370086060000000000
          Height = 15.118110240000000000
          OnBeforePrint = 'mmTituloOnBeforePrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Entrada')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 306.141930000000000000
        Width = 1046.929810000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstREL_NOTA_FISCAL_ITEM
        DataSetName = 'frxDBDatasetREL_NOTA_FISCAL_ITEM'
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
          ParentFont = False
        end
        object mmSequencia: TfrxMemoView
          Top = 1.779530000000022000
          Width = 41.574803150000000000
          Height = 15.118110240000000000
          OnBeforePrint = 'mmSequenciaOnBeforePrint'
          DataField = 'NFI_SEQUENCIA'
          DataSet = frxdbdtstREL_NOTA_FISCAL_ITEM
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL_ITEM."NFI_SEQUENCIA"]')
          ParentFont = False
        end
        object mmProduto: TfrxMemoView
          Left = 45.149660000000000000
          Top = 1.779530000000022000
          Width = 672.755905510000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL_ITEM
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetREL_NOTA_FISCAL_ITEM."NFI_PRODUTO">] - [<frxDBData' +
              'setREL_NOTA_FISCAL_ITEM."NFI_DESCRICAO">]')
          ParentFont = False
        end
        object mmCfop: TfrxMemoView
          Left = 771.779869290000000000
          Top = 1.779530000000022000
          Width = 45.354330710000000000
          Height = 15.118110240000000000
          DataField = 'NFI_CFOP'
          DataSet = frxdbdtstREL_NOTA_FISCAL_ITEM
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL_ITEM."NFI_CFOP"]')
          ParentFont = False
        end
        object mmQuantidade: TfrxMemoView
          Left = 820.795653940000000000
          Top = 1.779530000000022000
          Width = 68.031496060000000000
          Height = 15.118110240000000000
          DataField = 'NFI_QUANTIDADE'
          DataSet = frxdbdtstREL_NOTA_FISCAL_ITEM
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL_ITEM'
          DisplayFormat.FormatStr = '%2.4n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL_ITEM."NFI_QUANTIDADE"]')
          ParentFont = False
        end
        object mmCst: TfrxMemoView
          Left = 722.779869290000000000
          Top = 1.779530000000022000
          Width = 45.354330710000000000
          Height = 15.118110240000000000
          DataField = 'CST_CSOSN'
          DataSet = frxdbdtstREL_NOTA_FISCAL_ITEM
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL_ITEM."CST_CSOSN"]')
          ParentFont = False
        end
        object mmUnitario: TfrxMemoView
          Left = 892.079203940000000000
          Top = 1.779530000000022000
          Width = 68.031496060000000000
          Height = 15.118110240000000000
          DataField = 'NFI_VALOR_UNITARIO'
          DataSet = frxdbdtstREL_NOTA_FISCAL_ITEM
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL_ITEM'
          DisplayFormat.FormatStr = '%2.4n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL_ITEM."NFI_VALOR_UNITARIO"]')
          ParentFont = False
        end
        object mmValor: TfrxMemoView
          Left = 963.079213700000000000
          Top = 1.779530000000022000
          Width = 83.149606300000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL_ITEM
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL_ITEM'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL_ITEM."NFI_VALOR_TOTAL"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 430.866420000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Align = baClient
          Width = 1046.929810000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Top = 1.000000000000000000
          Height = 22.677180000000000000
          AutoWidth = True
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baRight
          Left = 971.339210000000100000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 85.795260940000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo30: TfrxMemoView
          Align = baClient
          Width = 1046.929810000000000000
          Height = 85.795260940000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 686.653533540000000000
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
          Left = 686.653533540000000000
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
          Width = 680.315400000000000000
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
          Top = 38.015770000000010000
          Width = 680.315400000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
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
          Left = 686.653977800000000000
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
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 347.716760000000000000
        Width = 1046.929810000000000000
        object Memo28: TfrxMemoView
          Align = baClient
          Width = 1046.929810000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 865.016390000000000000
          Top = 1.779530000000022000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Total:')
          ParentFont = False
        end
        object mmQtdeReg: TfrxMemoView
          Left = 1.559060000000000000
          Top = 1.779530000000022000
          Width = 136.063080000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Total Reg.: [<Line>]')
          ParentFont = False
        end
        object mmValorTotal: TfrxMemoView
          Left = 963.079213700000000000
          Top = 1.779530000000022000
          Width = 83.149606300000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL_ITEM."NF_VALOR_TOTAL"]')
          ParentFont = False
        end
      end
      object GroupHeader2: TfrxGroupHeader
        FillType = ftBrush
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Height = 41.952755910000000000
        ParentFont = False
        Top = 241.889920000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBDatasetREL_NOTA_FISCAL_ITEM."NF_NUMERO"'
        object Memo9: TfrxMemoView
          Align = baClient
          Width = 1046.929810000000000000
          Height = 41.952755910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 15461355
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object mmEmissao: TfrxMemoView
          Left = 1.559060000000000000
          Top = 3.779529999999994000
          Width = 79.370086060000000000
          Height = 15.118110240000000000
          OnBeforePrint = 'mmEmissaoOnBeforePrint'
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL_ITEM."NF_DT_EMISSAO"]')
          ParentFont = False
        end
        object mmNumero: TfrxMemoView
          Left = 168.299320000000000000
          Top = 3.779529999999994000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL_ITEM."NF_NUMERO"]')
          ParentFont = False
        end
        object mmDestinatario: TfrxMemoView
          Left = 232.669450000000000000
          Top = 3.779529999999994000
          Width = 400.630180000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL_ITEM."NF_DESTINATARIO"]')
          ParentFont = False
        end
        object mmStatus: TfrxMemoView
          Left = 637.685530000000000000
          Top = 3.779529999999994000
          Width = 136.063080000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL_ITEM."NF_DESCRICAO_STATUS"]')
          ParentFont = False
        end
        object mmNatureza: TfrxMemoView
          Left = 778.189550000000000000
          Top = 3.779529999999994000
          Width = 264.567100000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL_ITEM."NOP_DESCRICAO_NF"]')
          ParentFont = False
        end
        object mmData: TfrxMemoView
          Left = 84.811070000000000000
          Top = 3.779529999999994000
          Width = 79.370086060000000000
          Height = 15.118110240000000000
          OnBeforePrint = 'mmDataOnBeforePrint'
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Top = 22.677179999999990000
          Width = 1046.929810000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Top = 25.700787400000000000
          Width = 41.574830000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL_ITEM
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Seq.')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 45.149660000000000000
          Top = 25.700787400000000000
          Width = 672.756340000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL_ITEM
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Descri'#231#227'o do Produto')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 771.779869290000000000
          Top = 25.700787400000000000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL_ITEM
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'CFOP')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 820.795653940000000000
          Top = 25.700787400000000000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL_ITEM
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Quantidade')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 722.779869290000000000
          Top = 25.700787400000000000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL_ITEM
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'CST')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 892.079203940000000000
          Top = 25.700787400000000000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL_ITEM
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Unit'#225'rio')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 963.780203700000000000
          Top = 25.700787400000000000
          Width = 83.149606300000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL_ITEM
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Total')
          ParentFont = False
        end
      end
    end
  end
  object ACBrNFeDANFEFast: TACBrNFeDANFEFR
    MostraSetup = True
    PathPDF = 'C:\Program Files (x86)\Embarcadero\RAD Studio\12.0\bin\'
    Sistema = 'Desenvolvido por Parmasoft LTDA (32)3532-7797'
    MargemInferior = 0.800000000000000000
    MargemSuperior = 0.800000000000000000
    MargemEsquerda = 0.600000000000000000
    MargemDireita = 0.510000000000000000
    ExpandeLogoMarca = True
    CasasDecimais.Formato = tdetInteger
    CasasDecimais.qCom = 2
    CasasDecimais.vUnCom = 2
    CasasDecimais.MaskqCom = ',0.00'
    CasasDecimais.MaskvUnCom = ',0.00'
    ACBrNFe = ACBrNFeNota
    FormularioContinuo = True
    ExpandirDadosAdicionaisAuto = True
    EspessuraBorda = 1
    BorderIcon = [biSystemMenu, biMinimize, biMaximize]
    Left = 432
    Top = 24
  end
  object fdqryTB_NOTA_FISCAL: TFDQuery
    OnCalcFields = fdqryTB_NOTA_FISCALCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalEmitida
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal.*'
      'from tb_nota_fiscal'
      'where '
      '   ('
      '      (tb_nota_fiscal.nf_empresa = :nf_empresa)'
      '   and '
      '      (tb_nota_fiscal.nf_id = :nf_id)'
      '   )')
    Left = 260
    Top = 71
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
    object fdqryTB_NOTA_FISCALNF_DATA_SAIDA: TDateField
      DisplayLabel = 'Data Sa'#237'da'
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
    end
    object fdqryTB_NOTA_FISCALNF_HORA_SAIDA: TTimeField
      DisplayLabel = 'Hora S'#225'ida'
      FieldName = 'NF_HORA_SAIDA'
      Origin = 'NF_HORA_SAIDA'
    end
    object fdqryTB_NOTA_FISCALNF_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'NF_CLIENTE'
      Origin = 'NF_CLIENTE'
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
    object fdqryTB_NOTA_FISCALNF_MARCA: TStringField
      DisplayLabel = 'Marca'
      FieldName = 'NF_MARCA'
      Origin = 'NF_MARCA'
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
    object fdqryTB_NOTA_FISCALNF_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'NF_PESO_BRUTO'
      Origin = 'NF_PESO_BRUTO'
      Precision = 18
      Size = 3
    end
    object fdqryTB_NOTA_FISCALNF_TRANSPORTADOR: TIntegerField
      DisplayLabel = 'Transportador'
      FieldName = 'NF_TRANSPORTADOR'
      Origin = 'NF_TRANSPORTADOR'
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
      DisplayLabel = 'Forma Pagto'
      FieldName = 'NF_FORMA_PAGTO'
      Origin = 'NF_FORMA_PAGTO'
    end
    object fdqryTB_NOTA_FISCALNF_DADOS_ADICIONAIS: TBlobField
      DisplayLabel = 'Dados Adicionais'
      FieldName = 'NF_DADOS_ADICIONAIS'
      Origin = 'NF_DADOS_ADICIONAIS'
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
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_ICMS_FRETE: TBCDField
      DisplayLabel = 'Valor ICMS Frete'
      FieldName = 'NF_VALOR_ICMS_FRETE'
      Origin = 'NF_VALOR_ICMS_FRETE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_PRODUTOS: TBCDField
      DisplayLabel = 'Valor Produtos'
      FieldName = 'NF_VALOR_PRODUTOS'
      Origin = 'NF_VALOR_PRODUTOS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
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
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_ICMS: TBCDField
      DisplayLabel = 'Valor ICMS'
      FieldName = 'NF_VALOR_ICMS'
      Origin = 'NF_VALOR_ICMS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_BC_ST: TBCDField
      DisplayLabel = 'BC ICMS ST'
      FieldName = 'NF_VALOR_BC_ST'
      Origin = 'NF_VALOR_BC_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_ST: TBCDField
      DisplayLabel = 'Valor ICMS ST'
      FieldName = 'NF_VALOR_ST'
      Origin = 'NF_VALOR_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_BC_IPI: TBCDField
      DisplayLabel = 'BC IPI'
      FieldName = 'NF_VALOR_BC_IPI'
      Origin = 'NF_VALOR_BC_IPI'
      Visible = False
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_IPI: TBCDField
      DisplayLabel = 'Valor IPI'
      FieldName = 'NF_VALOR_IPI'
      Origin = 'NF_VALOR_IPI'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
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
    object fdqryTB_NOTA_FISCALNF_VALOR_DESPESAS: TBCDField
      DisplayLabel = 'Outras Despesas'
      FieldName = 'NF_VALOR_DESPESAS'
      Origin = 'NF_VALOR_DESPESAS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'NF_VALOR_DESCONTO'
      Origin = 'NF_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_FRETE: TBCDField
      DisplayLabel = 'Valor Frete'
      FieldName = 'NF_VALOR_FRETE'
      Origin = 'NF_VALOR_FRETE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_SEGURO: TBCDField
      DisplayLabel = 'Valor Seguro'
      FieldName = 'NF_VALOR_SEGURO'
      Origin = 'NF_VALOR_SEGURO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Total Nota Fiscal'
      FieldName = 'NF_VALOR_TOTAL'
      Origin = 'NF_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_ALIQ_ICMS_FRETE: TBCDField
      DisplayLabel = 'Al'#237'quota ICMS'
      FieldName = 'NF_ALIQ_ICMS_FRETE'
      Origin = 'NF_ALIQ_ICMS_FRETE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_RECEBER_AVISTA: TBCDField
      DisplayLabel = 'Valor Receber '#224' Vista'
      FieldName = 'NF_VALOR_RECEBER_AVISTA'
      Origin = 'NF_VALOR_RECEBER_AVISTA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_RECEBER_APRAZO: TBCDField
      DisplayLabel = 'Valor Receber '#224' Prazo'
      FieldName = 'NF_VALOR_RECEBER_APRAZO'
      Origin = 'NF_VALOR_RECEBER_APRAZO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_DINHEIRO: TBCDField
      DisplayLabel = 'Valor Recebido em Dinheiro'
      FieldName = 'NF_VALOR_RECEBIDO_DINHEIRO'
      Origin = 'NF_VALOR_RECEBIDO_DINHEIRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_CARTAO: TBCDField
      DisplayLabel = 'Valor Recebido em Cart'#227'o'
      FieldName = 'NF_VALOR_RECEBIDO_CARTAO'
      Origin = 'NF_VALOR_RECEBIDO_CARTAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_FORNECEDOR: TIntegerField
      DisplayLabel = 'Fornecedor'
      FieldName = 'NF_FORNECEDOR'
      Origin = 'NF_FORNECEDOR'
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_CHEQUE: TBCDField
      DisplayLabel = 'Valor Recebido em Cheque'
      FieldName = 'NF_VALOR_RECEBIDO_CHEQUE'
      Origin = 'NF_VALOR_RECEBIDO_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_TOTAL_RECEBIDO: TBCDField
      DisplayLabel = 'Valor Total Recebido'
      FieldName = 'NF_VALOR_TOTAL_RECEBIDO'
      Origin = 'NF_VALOR_TOTAL_RECEBIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALFC_TOTAL_NOTA: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_NOTA'
      DisplayFormat = ',0.00'
      currency = True
      Calculated = True
    end
    object fdqryTB_NOTA_FISCALFC_TOTAL_ACREC: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_ACREC'
      DisplayFormat = ',0.00'
      currency = True
      Calculated = True
    end
    object fdqryTB_NOTA_FISCALFC_TOTAL_DESC: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_DESC'
      DisplayFormat = ',0.00'
      currency = True
      Calculated = True
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_IPI: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_IPI'
      DisplayFormat = ',0.00'
      currency = True
      Calculated = True
    end
    object fdqryTB_NOTA_FISCALFC_TOTAL_PRODUTOS: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_PRODUTOS'
      DisplayFormat = ',0.00'
      currency = True
      Calculated = True
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_ST: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_ST'
      DisplayFormat = ',0.00'
      currency = True
      Calculated = True
    end
    object fdqryTB_NOTA_FISCALFC_BC_ST: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_BC_ST'
      DisplayFormat = ',0.00'
      currency = True
      Calculated = True
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_ICMS: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_ICMS'
      DisplayFormat = ',0.00'
      currency = True
      Calculated = True
    end
    object fdqryTB_NOTA_FISCALFC_BC_ICMS: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_BC_ICMS'
      DisplayFormat = ',0.00'
      currency = True
      Calculated = True
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_RECEBER_APRAZO: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_RECEBER_APRAZO'
      DisplayFormat = ',0.00'
      currency = True
      Calculated = True
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_TOTAL_RECEBIDO: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_TOTAL_RECEBIDO'
      DisplayFormat = ',0.00'
      currency = True
      Calculated = True
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_RECEBIDO_CHEQUE: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_RECEBIDO_CHEQUE'
      DisplayFormat = ',0.00'
      currency = True
      Calculated = True
    end
    object fdqryTB_NOTA_FISCALNF_UF_PLACA: TStringField
      DisplayLabel = 'UF Placa'
      FieldName = 'NF_UF_PLACA'
      Origin = 'NF_UF_PLACA'
      Size = 2
    end
    object fdqryTB_NOTA_FISCALFC_TOTAL_RECEBER: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_RECEBER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_TOTAL_RECEBER: TBCDField
      DisplayLabel = 'Valor Tota '#224' Receber'
      FieldName = 'NF_VALOR_TOTAL_RECEBER'
      Origin = 'NF_VALOR_TOTAL_RECEBER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALFC_TOTAL_FINANCEIRO: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_FINANCEIRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_PIS: TBCDField
      DisplayLabel = 'Valor PIS'
      FieldName = 'NF_VALOR_PIS'
      Origin = 'NF_VALOR_PIS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_COFINS: TBCDField
      DisplayLabel = 'Valor COFINS'
      FieldName = 'NF_VALOR_COFINS'
      Origin = 'NF_VALOR_COFINS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_PIS: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_PIS'
      Calculated = True
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_COFINS: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_COFINS'
      Calculated = True
    end
    object fdqryTB_NOTA_FISCALNF_FINALIDADE: TIntegerField
      FieldName = 'NF_FINALIDADE'
      Origin = 'NF_FINALIDADE'
    end
    object fdqryTB_NOTA_FISCALNF_NFE_REFERENCIADA: TStringField
      DisplayLabel = 'Chave de Acesso NFe Referenciada'
      FieldName = 'NF_NFE_REFERENCIADA'
      Origin = 'NF_NFE_REFERENCIADA'
      EditMask = '#### #### #### #### #### #### #### #### #### #### ####;0'
      Size = 44
    end
    object fdqryTB_NOTA_FISCALNF_NOTA_FISCAL_IMPORTADA: TIntegerField
      DisplayLabel = 'C'#243'digo Nota Fiscal Importada'
      FieldName = 'NF_NOTA_FISCAL_IMPORTADA'
      Origin = 'NF_NOTA_FISCAL_IMPORTADA'
    end
    object fdqryTB_NOTA_FISCALNF_CARGA: TIntegerField
      DisplayLabel = 'Carga'
      FieldName = 'NF_CARGA'
      Origin = 'NF_CARGA'
    end
    object fdqryTB_NOTA_FISCALNF_DADOS_FISCAIS: TBlobField
      DisplayLabel = 'Dados Fiscais'
      FieldName = 'NF_DADOS_FISCAIS'
      Origin = 'NF_DADOS_FISCAIS'
    end
    object fdqryTB_NOTA_FISCALFC_PESO_BRUTO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_PESO_BRUTO'
    end
    object fdqryTB_NOTA_FISCALFC_PESO_LIQUIDO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_PESO_LIQUIDO'
    end
    object fdqryTB_NOTA_FISCALFC_METRAGEM_CUBICA: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_METRAGEM_CUBICA'
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_FCP: TBCDField
      DisplayLabel = 'Valor FCP'
      FieldName = 'NF_VALOR_FCP'
      Origin = 'NF_VALOR_FCP'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_ICMS_UF_ORIGEM: TBCDField
      DisplayLabel = 'Valor ICMS UF Origem'
      FieldName = 'NF_VALOR_ICMS_UF_ORIGEM'
      Origin = 'NF_VALOR_ICMS_UF_ORIGEM'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_ICMS_UF_DEST: TBCDField
      DisplayLabel = 'Valor ICMS UF Dest.'
      FieldName = 'NF_VALOR_ICMS_UF_DEST'
      Origin = 'NF_VALOR_ICMS_UF_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_FCP: TCurrencyField
      DisplayLabel = 'Valor FCP'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_FCP'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_CRED_ICMS: TBCDField
      DisplayLabel = 'Valor Cr'#233'd. ICMS'
      FieldName = 'NF_VALOR_CRED_ICMS'
      Origin = 'NF_VALOR_CRED_ICMS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_ALIQ_CRED_ICMS: TBCDField
      DisplayLabel = 'Aliq. Cr'#233'd. ICMS'
      FieldName = 'NF_ALIQ_CRED_ICMS'
      Origin = 'NF_ALIQ_CRED_ICMS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_CRED_ICMS: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_CRED_ICMS'
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_ICMS_UF_ORIGEM: TCurrencyField
      DisplayLabel = 'Valor ICMS UF Origem'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_ICMS_UF_ORIGEM'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_ICMS_UF_DEST: TCurrencyField
      DisplayLabel = 'Valor ICMS UF Dest'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_ICMS_UF_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_NOTA_FISCALFC_TOTAL_DESPESAS: TCurrencyField
      DisplayLabel = 'Total de Despesas'
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_DESPESAS'
      DisplayFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_NOTA_FISCALNF_RNTRC: TStringField
      DisplayLabel = 'RNTRC'
      FieldName = 'NF_RNTRC'
      Origin = 'NF_RNTRC'
    end
    object fdqryTB_NOTA_FISCALNF_ALTERAR_DADOS_VOLUME: TStringField
      DisplayLabel = 'Alterar Dados Volume'
      FieldName = 'NF_ALTERAR_DADOS_VOLUME'
      Origin = 'NF_ALTERAR_DADOS_VOLUME'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_IPI_DEV: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_IPI_DEV'
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_IPI_DEVOLV: TBCDField
      DisplayLabel = 'Valor Ipi Devolvido'
      FieldName = 'NF_VALOR_IPI_DEVOLV'
      Origin = 'NF_VALOR_IPI_DEVOLV'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_ICMS_DESON: TBCDField
      DisplayLabel = 'Valor ICMS Desonerado'
      FieldName = 'NF_VALOR_ICMS_DESON'
      Origin = 'NF_VALOR_ICMS_DESON'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_CUSTO_ADICIONAL: TBCDField
      FieldName = 'NF_CUSTO_ADICIONAL'
      Origin = 'NF_CUSTO_ADICIONAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_TOTAL_CUSTO: TBCDField
      FieldName = 'NF_TOTAL_CUSTO'
      Origin = 'NF_TOTAL_CUSTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_SELECIONADO: TStringField
      FieldName = 'NF_SELECIONADO'
      Origin = 'NF_SELECIONADO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_PEDIDO_COMPRA: TIntegerField
      FieldName = 'NF_PEDIDO_COMPRA'
      Origin = 'NF_PEDIDO_COMPRA'
    end
    object fdqryTB_NOTA_FISCALNF_CONTA_DEBITO: TIntegerField
      FieldName = 'NF_CONTA_DEBITO'
      Origin = 'NF_CONTA_DEBITO'
    end
    object fdqryTB_NOTA_FISCALNF_CONTA_CREDITO: TIntegerField
      FieldName = 'NF_CONTA_CREDITO'
      Origin = 'NF_CONTA_CREDITO'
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
    object fdqryTB_NOTA_FISCALNF_REDESPACHO: TIntegerField
      FieldName = 'NF_REDESPACHO'
      Origin = 'NF_REDESPACHO'
    end
    object fdqryTB_NOTA_FISCALNF_TIPO_FRETE_RED: TIntegerField
      FieldName = 'NF_TIPO_FRETE_RED'
      Origin = 'NF_TIPO_FRETE_RED'
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_ICMS_DESON: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_ICMS_DESON'
    end
    object fdqryTB_NOTA_FISCALNF_GRUPO_REPASSE_ICMS: TStringField
      FieldName = 'NF_GRUPO_REPASSE_ICMS'
      Origin = 'NF_GRUPO_REPASSE_ICMS'
      Size = 1
    end
  end
  object ACBrNFeNota: TACBrNFe
    MAIL = ACBrMail
    Configuracoes.Geral.SSLLib = libCustom
    Configuracoes.Geral.SSLCryptLib = cryWinCrypt
    Configuracoes.Geral.SSLHttpLib = httpWinHttp
    Configuracoes.Geral.SSLXmlSignLib = xsMsXml
    Configuracoes.Geral.FormatoAlerta = 'TAG:%TAGNIVEL% ID:%ID%/%TAG%(%DESCRICAO%) - %MSG%.'
    Configuracoes.Geral.VersaoDF = ve200
    Configuracoes.Geral.AtualizarXMLCancelado = True
    Configuracoes.Geral.VersaoQRCode = veqr000
    Configuracoes.Geral.CamposFatObrigatorios = False
    Configuracoes.Arquivos.OrdenacaoPath = <>
    Configuracoes.WebServices.UF = 'MG'
    Configuracoes.WebServices.AguardarConsultaRet = 0
    Configuracoes.WebServices.AjustaAguardaConsultaRet = True
    Configuracoes.WebServices.Salvar = True
    Configuracoes.WebServices.QuebradeLinha = '|'
    Configuracoes.WebServices.SSLType = LT_TLSv1_2
    Configuracoes.RespTec.IdCSRT = 0
    DANFE = ACBrNFeDANFEFast
    Left = 260
    Top = 24
  end
  object fdtrnsNotaFiscalEmitida: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 95
    Top = 24
  end
  object ACBrMail: TACBrMail
    Host = '127.0.0.1'
    Port = '25'
    SetSSL = False
    SetTLS = False
    Attempts = 3
    DefaultCharset = UTF_8
    IDECharset = CP1252
    Left = 968
    Top = 24
  end
  object fdmtbMSG_FISCAIS: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    Left = 600
    Top = 209
    object fdmtbMSG_FISCAISMSG_ID: TIntegerField
      FieldName = 'MSG_ID'
    end
    object fdmtbMSG_FISCAISMSG_MENSAGEM: TStringField
      DisplayWidth = 2000
      FieldName = 'MSG_MENSAGEM'
      Size = 2000
    end
  end
  object frxReport1: TfrxReport
    Tag = 1
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 40401.475989294000000000
    ReportOptions.LastChange = 43563.447309432900000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      
        'procedure DadosProdutosHeaderOnBeforePrint(Sender: TfrxComponent' +
        ');'
      'begin'
      '  if Engine.FinalPass then'
      '    set('#39'LinhasImpressas'#39',0);'
      'end;'
      ''
      'procedure EmitenteOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Engine.FinalPass then'
      '  begin'
      '    if Trim(VarToStr(<Parametros."Imagem">)) <> '#39#39' then'
      '    begin'
      '      if Trim(VarToStr(<Parametros."LogoExpandido">)) = '#39'1'#39' then'
      '      begin'
      '        MemEmitenteXNome.Font.Color := clWhite;'
      '        MemEmitenteDados.Visible := False;'
      '        imgLogo.Top := 5;'
      
        '        imgLogo.Height := MemEmitenteDados.Height + (MemEmitente' +
        'Dados.Top - imgLogo.Top);'
      
        '        imgLogo.Width := MemEmitenteDados.Width + (MemEmitenteDa' +
        'dos.Left - imgLogo.Left);'
      '      end;'
      '    end'
      '    else'
      '    begin'
      '      MemEmitenteDados.Left := MemEmitenteXNome.Left;'
      '      MemEmitenteDados.Width := MemEmitenteXNome.Width;'
      '      imgLogo.Visible := False;'
      '    end;'
      ''
      
        '    BarCodeEmitenteContigencia_Id.Visible := Trim(VarToStr(<Para' +
        'metros."Contingencia_ID">)) <> '#39#39';'
      '    if BarCodeEmitenteContigencia_Id.Visible then'
      '      memEmitenteURLConsulta.Memo.Clear;'
      '  end;'
      'end;'
      ''
      ''
      'procedure ImpostoOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Engine.FinalPass then'
      '  begin'
      
        '    if (StrToFloat(VarToStr(<CalculoImposto."VTotTrib">)) = 0) t' +
        'hen'
      '    begin'
      
        '      // Campo com informa'#231#227'o do Valor Total de Impostos n'#227'o exi' +
        'stente no Modelo'
      
        '      // C'#243'digo mantido para refer'#234'ncia na implementa'#231#227'o do camp' +
        'o'
      '      QuadroImpostosVTOTTRIB.Visible:=False;'
      '      memImpostosVTOTTRIB.Visible:=False;'
      ''
      
        '      QuadroImpostosVBC.Width := QuadroImpostosVBC.Width+(Quadro' +
        'ImpostosVTOTTRIB.Width/4);'
      '      memImpostosVBC.Width := QuadroImpostosVBC.Width;'
      ''
      
        '      QuadroImpostosVICMS.Left := QuadroImpostosVBC.Left+QuadroI' +
        'mpostosVBC.Width;'
      '      memImpostosVICMS.Left := QuadroImpostosVICMS.Left;'
      
        '      QuadroImpostosVICMS.Width := QuadroImpostosVICMS.Width+(Qu' +
        'adroImpostosVTOTTRIB.Width/4);'
      '      memImpostosVICMS.Width := QuadroImpostosVICMS.Width;'
      ''
      
        '      QuadroImpostosVST.Left := QuadroImpostosVICMS.Left+QuadroI' +
        'mpostosVICMS.Width;'
      '      memImpostosVST.Left := QuadroImpostosVST.Left;'
      
        '      QuadroImpostosVST.Width := QuadroImpostosVST.Width+(Quadro' +
        'ImpostosVTOTTRIB.Width/4);'
      '      memImpostosVST.Width := QuadroImpostosVST.Width;'
      ''
      
        '      QuadroImpostosVBCST.Left := QuadroImpostosVST.Left+QuadroI' +
        'mpostosVST.Width;'
      '      memImpostosVBCST.Left := QuadroImpostosVBCST.Left;'
      
        '      QuadroImpostosVBCST.Width := QuadroImpostosVBCST.Width+(Qu' +
        'adroImpostosVTOTTRIB.Width/4);'
      '      memImpostosVBCST.Width := QuadroImpostosVBCST.Width;'
      '   end;'
      '  end;'
      'end;'
      ''
      ''
      'procedure FaturaOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  // N'#227'o Utilizado pela Totall'
      '  //Fatura.Visible := ( VarToStr(<Fatura."iForma">) <> '#39'2'#39');'
      
        '  //MemFaturaDetalhe.Visible := ( Trim( VarToStr(<Fatura."nfat">' +
        ')) <> '#39#39');'
      'end;'
      ''
      'procedure InicializaPosicaoCanhoto();'
      'begin'
      '  CanhotoCabecalho.Visible  := <Parametros."poscanhoto"> = '#39'0'#39';'
      '  CanhotoRodape.Visible     := <Parametros."poscanhoto"> = '#39'1'#39';'
      ''
      '  if (<PAGE> < 1) and (<Parametros."poscanhoto"> = '#39'2'#39') then'
      '  begin'
      
        '    // Canhoto esquerda n'#227'o agrupa os componentes a banda assim ' +
        'temos que desabilitar cada componente'
      '    QuadroCanhotoEsquerdaNFe.Top                 := 0.00;'
      '    QuadroCanhotoEsquerdaNFe.Left                := 0.00;'
      '    QuadroCanhotoEsquerdaNFe.Visible             := True;'
      
        '    memCanhotoEsquerdaTexto.Top                  := QuadroCanhot' +
        'oEsquerdaNFe.Height;'
      '    memCanhotoEsquerdaTexto.Left                 := 0.00;'
      '    memCanhotoEsquerdaTexto.Visible              := True;'
      
        '    QuadroCanhotoEsquerdaAssinatura.Top          := QuadroCanhot' +
        'oEsquerdaNFe.Height;'
      
        '    QuadroCanhotoEsquerdaAssinatura.Left         := memCanhotoEs' +
        'querdaTexto.Width;'
      '    QuadroCanhotoEsquerdaAssinatura.Visible      := True;'
      
        '    QuadroCanhotoEsquerdaDataRecebimento.Top     := QuadroCanhot' +
        'oEsquerdaAssinatura.Top + QuadroCanhotoEsquerdaAssinatura.Height' +
        ';'
      
        '    QuadroCanhotoEsquerdaDataRecebimento.Left    := QuadroCanhot' +
        'oEsquerdaAssinatura.Left;'
      '    QuadroCanhotoEsquerdaDataRecebimento.Visible := True;'
      '    memCanhotoEsquerdaLinha.Top                  := 0.00;'
      
        '    memCanhotoEsquerdaLinha.Left                 := QuadroCanhot' +
        'oEsquerdaDataRecebimento.Left + QuadroCanhotoEsquerdaDataRecebim' +
        'ento.Width;'
      '    memCanhotoEsquerdaLinha.Visible              := True;'
      ''
      '    // Dados Duplicata'
      '    DadosDuplicatas.Columns := 5;'
      '    DadosDuplicatas.ColumnGap := 5;'
      ''
      
        '    // Alinha componentes para impress'#227'o com canhoto a "Esquerda' +
        '"'
      
        '    ComponentInitPositionLeft(memCanhotoEsquerdaLinha.Left + mem' +
        'CanhotoEsquerdaLinha.Width + 5.00);'
      '  end'
      '  else'
      '  begin'
      '    QuadroCanhotoEsquerdaNFe.Visible             := False;'
      '    memCanhotoEsquerdaTexto.Visible              := False;'
      '    QuadroCanhotoEsquerdaAssinatura.Visible      := False;'
      '    QuadroCanhotoEsquerdaDataRecebimento.Visible := False;'
      '    memCanhotoEsquerdaLinha.Visible              := False;'
      ''
      '    // Dados Duplicata'
      '    DadosDuplicatas.Columns := 6;'
      '    DadosDuplicatas.ColumnGap := 0;'
      ''
      
        '    // Alinha componentes para impress'#227'o com canhoto no "Cabe'#231'al' +
        'ho" ou "Rodap'#233'"'
      '    ComponentInitPositionLeft(0.00);'
      '  end;'
      'end;'
      ''
      'procedure Page1OnBeforePrint(Sender: TfrxComponent);'
      'var'
      '  wTamRodapeMinimo : Double;'
      'begin'
      '  InicializaPosicaoCanhoto();'
      ''
      '  MarcaDagua.Height := 1122.52;'
      ''
      '  if ( DadosAdicionais.Visible ) then'
      '    wTamRodapeMinimo := DadosAdicionais.Height;'
      ''
      '  if   ( ( Trim(VarToStr(<ISSQN."vBC">)) = '#39#39' ) or'
      '         ( Trim(VarToStr(<ISSQN."vBC">)) ='#39'0'#39') and'
      '         ( Trim(VarToStr(<ISSQN."vISS">)) = '#39#39' ) or'
      '         ( Trim(VarToStr(<ISSQN."vISS">)) ='#39'0'#39') and'
      '         ( Trim(VarToStr(<ISSQN."vServ">)) = '#39#39' ) or'
      '         ( Trim(VarToStr(<ISSQN."vServ">)) ='#39'0'#39')  )  then'
      '  begin'
      '    ISSQN.visible := False;'
      '  end'
      '  else'
      '  begin'
      '    ISSQN.visible := True;'
      '    wTamRodapeMinimo := wTamRodapeMinimo + ISSQN.Height;'
      '  end;'
      ''
      '  if CanhotoRodape.Visible then'
      '    wTamRodapeMinimo := wTamRodapeMinimo + CanhotoRodape.Height;'
      ''
      '  set('#39'TamRodapeMinimo'#39', wTamRodapeMinimo );'
      'end;'
      ''
      
        'procedure DadosProdutosFooterOnBeforePrint(Sender: TfrxComponent' +
        ');'
      'var'
      '  wTamRodapeMinimo, n, nBands, nInfAdicionais : double;'
      'begin'
      '  wTamRodapeMinimo := get('#39'TamRodapeMinimo'#39');'
      
        '  nBands := ChildCorpoBottom.Height + DadosProdutosFooter.Height' +
        ';'
      '  n := wTamRodapeMinimo + nBands;'
      ''
      
        '  // Se h'#225' continua'#231#227'o dos dados adicionais e j'#225' terminou de imp' +
        'rimir os produtos'
      
        '  // Verifica se a continua'#231#227'o dos dados adicionais cabe na mesm' +
        'a p'#225'gina'
      '  if (<PAGE> > 1) then'
      '  begin'
      
        '    if ( ContDadosAdicionais.Visible ) and ( DadosProdutos.DataS' +
        'et.Eof ) then'
      '    begin'
      
        '      if ( Engine.FreeSpace >= ( n + memContDadosAdicionais.Calc' +
        'Height ) ) then'
      '        n := n + memContDadosAdicionais.CalcHeight;'
      '    end;'
      '  end;'
      ''
      '  while ((Engine.FreeSpace - ChildCorpo.Height ) >= n ) do'
      '    Engine.ShowBand(ChildCorpo);'
      ''
      '  Engine.ShowBand(ChildCorpoBottom);'
      ''
      '  if (<PAGE> = 1) then'
      '  begin'
      '    if ISSQN.visible then'
      '    begin'
      '      Engine.ShowBand(ISSQN);'
      '      wTamRodapeMinimo := wTamRodapeMinimo - ISSQN.Height;'
      '    end;'
      ''
      '    if DadosAdicionais.Visible then'
      '    begin'
      '      Engine.ShowBand(DadosAdicionais);'
      
        '      wTamRodapeMinimo := wTamRodapeMinimo - DadosAdicionais.Hei' +
        'ght;'
      '    end;'
      ''
      '    if CanhotoRodape.Visible then'
      '    begin'
      '      Engine.ShowBand(CanhotoRodape);'
      
        '      wTamRodapeMinimo := wTamRodapeMinimo - CanhotoRodape.Heigh' +
        't;'
      '    end;'
      '  end;'
      '  set('#39'TamRodapeMinimo'#39', wTamRodapeMinimo);'
      'end;'
      ''
      ''
      'procedure DadosProdutosOnAfterPrint(Sender: TfrxComponent);'
      'begin'
      '  if Engine.FinalPass then'
      '    set('#39'LinhasImpressas'#39',StrToInt(get('#39'LinhasImpressas'#39'))+1);'
      'end;'
      ''
      ''
      'procedure DadosProdutosOnAfterCalcHeight(Sender: TfrxComponent);'
      'var'
      '  wTamRodapeMinimo : Double;'
      'begin'
      
        '  wTamRodapeMinimo := get('#39'TamRodapeMinimo'#39') + DadosProdutos.Hei' +
        'ght + ChildCorpoBottom.Height;'
      ''
      '  if ( Engine.FreeSpace < wTamRodapeMinimo ) then'
      '  begin'
      '    Engine.ShowBand( DadosProdutosFooter );'
      '  end'
      
        '  else if (StrToInt(VarToStr(<Parametros."LinhasPorPagina">)) > ' +
        '0) then'
      '  begin'
      
        '    if (StrToInt(get('#39'LinhasImpressas'#39')) = StrToInt(VarToStr(<Pa' +
        'rametros."LinhasPorPagina">))) then'
      '    begin'
      '      Engine.ShowBand(DadosProdutosFooter);'
      '    end;'
      '  end;'
      'end;'
      ''
      'procedure DadosAdicionaisOnAfterPrint(Sender: TfrxComponent);'
      'begin'
      
        '  ContDadosAdicionais.Visible := ( Trim(memContDadosAdicionais.L' +
        'ines.Text) <> '#39#39' );'
      'end;'
      ''
      'procedure ComponentInitPositionLeft(pInitPositonLeft: Double);'
      'begin'
      '  //Dados Cabe'#231'alho/Emitente'
      '  QuadroDadosEmitente.Left := pInitPositonLeft;'
      '  imgLogo.Left := QuadroDadosEmitente.Left + 3.00;'
      
        '  memEmitenteXNome.Left := QuadroDadosEmitente.Left + imgLogo.Wi' +
        'dth + 3.40;'
      '  memEmitenteDados.Left := memEmitenteXNome.Left;'
      '  // Mantem o Tamanho'
      
        '  QuadroEmitenteDanfe.Left := QuadroDadosEmitente.Left + QuadroD' +
        'adosEmitente.Width;'
      '  memEmitenteDanfeDescricao.Left := QuadroEmitenteDanfe.Left;'
      '  memEmitenteIdentificacao.Left := QuadroEmitenteDanfe.Left;'
      '  memEmitenteTipos.Left := QuadroEmitenteDanfe.Left + 2.20;'
      
        '  memEmitenteTipo.Left := memEmitenteTipos.Left + memEmitenteTip' +
        'os.Width + 10.50;'
      '  // Ajusta o Tamanho'
      
        '  memEmitenteURLConsulta.Left := QuadroEmitenteDanfe.Left + Quad' +
        'roEmitenteDanfe.Width;'
      
        '  memEmitenteURLConsulta.Width := QuadroEmitenteBarCode.Left - m' +
        'emEmitenteURLConsulta.Left;'
      
        '  BarCodeEmitenteContigencia_Id.Left := memEmitenteURLConsulta.L' +
        'eft + ((QuadroEmitenteBarCode.Left - (memEmitenteURLConsulta.Lef' +
        't + BarCodeEmitenteContigencia_Id.Width )) / 2);'
      
        '  memEmitenteContingenciaDescricao.Left := memEmitenteURLConsult' +
        'a.Left;'
      
        '  memEmitenteContingenciaDescricao.Width := memEmitenteURLConsul' +
        'ta.Width;'
      
        '  memEmitenteContingenciaValor.Left := memEmitenteContingenciaDe' +
        'scricao.Left;'
      
        '  memEmitenteContingenciaValor.Width := memEmitenteContingenciaD' +
        'escricao.Width;'
      '  QuadroEmitenteCNPJ.Left := memEmitenteURLConsulta.Left;'
      '  QuadroEmitenteCNPJ.Width :=memEmitenteURLConsulta.Width;'
      '  memEmitenteCNPJ.Left := QuadroEmitenteCNPJ.Left;'
      '  memEmitenteCNPJ.Width := QuadroEmitenteCNPJ.Width;'
      '  QuadroEmitenteNatureza.Left := QuadroDadosEmitente.Left;'
      
        '  QuadroEmitenteNatureza.Width := QuadroEmitenteIE.Left - Quadro' +
        'EmitenteNatureza.Left;'
      '  memEmitenteNatureza.Left := QuadroEmitenteNatureza.Left;'
      '  memEmitenteNatureza.Width := QuadroEmitenteNatureza.Width;'
      ''
      '  // Dados Destinat'#225'rio'
      '  memDestinatarioDesc.Left := pInitPositonLeft;'
      '  QuadroDestinatarioXNome.Left := pInitPositonLeft;'
      
        '  QuadroDestinatarioXNome.Width := QuadroDestinatarioCNPJCPF.Lef' +
        't - QuadroDestinatarioXNome.Left;'
      '  memDestinatarioXNome.Left := QuadroDestinatarioXNome.Left;'
      '  memDestinatarioXNome.Width := QuadroDestinatarioXNome.Width;'
      '  QuadroDestinatarioEndereco.Left := pInitPositonLeft;'
      
        '  QuadroDestinatarioEndereco.Width := (QuadroDestinatarioXBairro' +
        '.Left + pInitPositonLeft) - QuadroDestinatarioEndereco.Left;'
      
        '  memDestinatarioEndereco.Left := QuadroDestinatarioEndereco.Lef' +
        't;'
      
        '  memDestinatarioEndereco.Width := QuadroDestinatarioEndereco.Wi' +
        'dth;'
      
        '  QuadroDestinatarioXBairro.Left := QuadroDestinatarioEndereco.L' +
        'eft + QuadroDestinatarioEndereco.Width;'
      '  memDestinatarioXBairro.Left := QuadroDestinatarioXBairro.Left;'
      
        '  QuadroDestinatarioXMun.Left := QuadroDestinatarioXBairro.Left ' +
        '+ QuadroDestinatarioXBairro.Width;'
      
        '  QuadroDestinatarioXMun.Width := QuadroDestinatarioDSaiEnt.Left' +
        ' - QuadroDestinatarioXMun.Left;'
      '  memDestinatarioXMun.Left := QuadroDestinatarioXMun.Left;'
      '  memDestinatarioXMun.Width := QuadroDestinatarioXMun.Width;'
      ''
      '  // Local de Retirada'
      '  nemLocalRetirada.Left        := pInitPositonLeft;'
      '  quadroRetiradaMemo01.Left    := pInitPositonLeft;'
      '  quadroRetiradaNomeRazao.Left := pInitPositonLeft;'
      '  quadroRetiradaMemo04.Left    := pInitPositonLeft;'
      '  quadroRetiradaEndereco.Left  := pInitPositonLeft;'
      '  quadroRetiradaMemo07.Left    := pInitPositonLeft;'
      '  quadroRetiradaMunicipio.Left := pInitPositonLeft;'
      ''
      '  // Local de Entrega'
      '  MenlocalDeEnrega.Left        := pInitPositonLeft;'
      '  quadroEntregaMemo01.Left     := pInitPositonLeft;'
      '  quadroEntregaNomeRazao.Left  := pInitPositonLeft;'
      '  quadroEntregaMemo04.Left     := pInitPositonLeft;'
      '  quadroEntregaEndereco.Left   := pInitPositonLeft;'
      '  quadroEntregaMemo07.Left     := pInitPositonLeft;'
      '  quadroEntregaMunicipio.Left  := pInitPositonLeft;'
      ''
      '  // Dados Fatura'
      '  memFaturaDesc.Left := pInitPositonLeft;'
      '  memFaturaPagamento.Left := pInitPositonLeft;'
      
        '  memFaturaPagamento.Width := (Fatura.Width - memFaturaPagamento' +
        '.Left);'
      '  memFaturaDetalhe.Left := memFaturaPagamento.Left + 150.00;'
      
        '  memFaturaDetalhe.Width := (Fatura.Width - memFaturaDetalhe.Lef' +
        't);'
      ''
      '  // Dados Duplicata'
      '  memDuplicatasDesc.Left := pInitPositonLeft;'
      '  subDuplicatas.Left := pInitPositonLeft;'
      ''
      '  // Dados Impostos'
      '  memImpostosDesc.Left := pInitPositonLeft;'
      '  QuadroImpostosVBC.Left := pInitPositonLeft;'
      
        '  QuadroImpostosVBC.Width := ((QuadroImpostosVProd.Left - Quadro' +
        'ImpostosVBC.Left) / 5);'
      '  memImpostosVBC.Left := QuadroImpostosVBC.Left;'
      '  memImpostosVBC.Width := QuadroImpostosVBC.Width;'
      
        '  QuadroImpostosVICMS.Left := QuadroImpostosVBC.Left + QuadroImp' +
        'ostosVBC.Width;'
      '  QuadroImpostosVICMS.Width := QuadroImpostosVBC.Width;'
      '  memImpostosVICMS.Left := QuadroImpostosVICMS.Left;'
      '  memImpostosVICMS.Width := QuadroImpostosVICMS.Width;'
      
        '  QuadroImpostosVBCST.Left := QuadroImpostosVICMS.Left + QuadroI' +
        'mpostosVICMS.Width;'
      '  QuadroImpostosVBCST.Width := QuadroImpostosVBC.Width;'
      '  memImpostosVBCST.Left := QuadroImpostosVBCST.Left;'
      '  memImpostosVBCST.Width := QuadroImpostosVBCST.Width;'
      
        '  QuadroImpostosVST.Left := QuadroImpostosVBCST.Left + QuadroImp' +
        'ostosVBCST.Width;'
      '  QuadroImpostosVST.Width := QuadroImpostosVBC.Width;'
      '  memImpostosVST.Left := QuadroImpostosVST.Left;'
      '  memImpostosVST.Width := QuadroImpostosVST.Width;'
      
        '  QuadroImpostosVTOTTRIB.Left := QuadroImpostosVST.Left + Quadro' +
        'ImpostosVST.Width;'
      '  QuadroImpostosVTOTTRIB.Width := QuadroImpostosVBC.Width;'
      '  memImpostosVTOTTRIB.Left := QuadroImpostosVTOTTRIB.Left;'
      '  memImpostosVTOTTRIB.Width := QuadroImpostosVTOTTRIB.Width;'
      '  // Segunda Linha'
      '  QuadroImpostosVFrete.Left := pInitPositonLeft;'
      
        '  QuadroImpostosVFrete.Width := ((memImpostosVNF.Left - QuadroIm' +
        'postosVFrete.Left) / 5);'
      '  memImpostosVFrete.Left := QuadroImpostosVFrete.Left;'
      '  memImpostosVFrete.Width := QuadroImpostosVFrete.Width;'
      
        '  QuadroImpostosVSeg.Left := QuadroImpostosVFrete.Left + QuadroI' +
        'mpostosVFrete.Width;'
      '  QuadroImpostosVSeg.Width := QuadroImpostosVBC.Width;'
      '  memImpostosVSeg.Left := QuadroImpostosVSeg.Left;'
      '  memImpostosVSeg.Width := QuadroImpostosVSeg.Width;'
      
        '  QuadroImpostosVDesc.Left := QuadroImpostosVSeg.Left + QuadroIm' +
        'postosVSeg.Width;'
      '  QuadroImpostosVDesc.Width := QuadroImpostosVBC.Width;'
      '  memImpostosVDesc.Left := QuadroImpostosVDesc.Left;'
      '  memImpostosVDesc.Width := QuadroImpostosVDesc.Width;'
      
        '  QuadroImpostosVOutro.Left := QuadroImpostosVDesc.Left + Quadro' +
        'ImpostosVDesc.Width;'
      '  QuadroImpostosVOutro.Width := QuadroImpostosVBC.Width;'
      '  memImpostosVOutro.Left := QuadroImpostosVOutro.Left;'
      '  memImpostosVOutro.Width := QuadroImpostosVOutro.Width;'
      
        '  QuadroImpostosVIPI.Left := QuadroImpostosVOutro.Left + QuadroI' +
        'mpostosVOutro.Width;'
      '  QuadroImpostosVIPI.Width := QuadroImpostosVBC.Width;'
      '  memImpostosVIPI.Left := QuadroImpostosVIPI.Left;'
      '  memImpostosVIPI.Width := QuadroImpostosVIPI.Width;'
      ''
      '  // Transporte'
      '  memTransportadorDesc.Left := pInitPositonLeft;'
      '  QuadroTransportadorXNome.Left := pInitPositonLeft;'
      
        '  QuadroTransportadorXNome.Width := QuadroTransportadorModFrete.' +
        'Left - QuadroTransportadorXNome.Left;'
      '  memTransportadorXNome.Left := QuadroTransportadorXNome.Left;'
      '  memTransportadorXNome.Width := QuadroTransportadorXNome.Width;'
      '  QuadroTransportadorXEnder.Left := pInitPositonLeft;'
      
        '  QuadroTransportadorXEnder.Width := QuadroTransportadorXMun.Lef' +
        't - QuadroTransportadorXEnder.Left;'
      '  memTransportadorXEnder.Left := QuadroTransportadorXEnder.Left;'
      
        '  memTransportadorXEnder.Width := QuadroTransportadorXEnder.Widt' +
        'h;'
      ''
      '  // Volumes'
      '  QuadroVolumeQVol.Left := pInitPositonLeft;'
      '  memVolumeQVol.Left := QuadroVolumeQVol.Left;'
      '  memVolumeQVol.Width := QuadroVolumeQVol.Width;'
      
        '  QuadroVolumeEsp.Left := QuadroVolumeQVol.Left + QuadroVolumeQV' +
        'ol.Width;'
      
        '  QuadroVolumeEsp.Width := ((Volumes.Width - memVolumeQVol.Left ' +
        '- QuadroVolumeQVol.Width) / 5);'
      '  memVolumeEsp.Left := QuadroVolumeEsp.Left;'
      '  memVolumeEsp.Width := QuadroVolumeEsp.Width;'
      
        '  QuadroVolumeMarca.Left := QuadroVolumeEsp.Left + QuadroVolumeE' +
        'sp.Width;'
      '  QuadroVolumeMarca.Width := QuadroVolumeEsp.Width;'
      '  memVolumeMarca.Left := QuadroVolumeMarca.Left;'
      '  memVolumeMarca.Width := QuadroVolumeMarca.Width;'
      
        '  QuadroVolumeNVol.Left := QuadroVolumeMarca.Left + QuadroVolume' +
        'Marca.Width;'
      '  QuadroVolumeNVol.Width := QuadroVolumeEsp.Width;'
      '  memVolumeNVol.Left := QuadroVolumeNVol.Left;'
      '  memVolumeNVol.Width := QuadroVolumeNVol.Width;'
      
        '  QuadroVolumePesoB.Left := QuadroVolumeNVol.Left + QuadroVolume' +
        'NVol.Width;'
      '  QuadroVolumePesoB.Width := QuadroVolumeEsp.Width;'
      '  memVolumePesoB.Left := QuadroVolumePesoB.Left;'
      '  memVolumePesoB.Width := QuadroVolumePesoB.Width;'
      
        '  QuadroVolumePesoL.Left := QuadroVolumePesoB.Left + QuadroVolum' +
        'ePesoB.Width;'
      '  QuadroVolumePesoL.Width := QuadroVolumeEsp.Width;'
      '  memVolumePesoL.Left := QuadroVolumePesoL.Left;'
      '  memVolumePesoL.Width := QuadroVolumePesoL.Width;'
      ''
      '  // Dados Produto'
      '  // Cabe'#231'alho'
      '  memProdutosDesc.Left := pInitPositonLeft;'
      '  QuadroProdutoCProd.Left := pInitPositonLeft;'
      
        '  QuadroProdutoXProdinfAdProd.Left := QuadroProdutoCProd.Left + ' +
        'QuadroProdutoCProd.Width;'
      
        '  QuadroProdutoXProdinfAdProd.Width := QuadroProdutoNCM.Left - Q' +
        'uadroProdutoXProdinfAdProd.Left;'
      '  // Detalhes'
      '  memProdutoCProd.Left := QuadroProdutoCProd.Left;'
      '  memProdutoCProd.Width := QuadroProdutoCProd.Width;'
      
        '  memProdutoXProdinfAdProd.Left := QuadroProdutoXProdinfAdProd.L' +
        'eft;'
      
        '  memProdutoXProdinfAdProd.Width := QuadroProdutoXProdinfAdProd.' +
        'Width;'
      
        '  // Corpo (Monta as Barras para conclus'#227'o do painel de produtos' +
        ')'
      '  memCorpoCProd.Left := QuadroProdutoCProd.Left;'
      '  memCorpoCProd.Width := QuadroProdutoCProd.Width;'
      
        '  memCorpoXProdinfAdProd.Left := QuadroProdutoXProdinfAdProd.Lef' +
        't;'
      
        '  memCorpoXProdinfAdProd.Width := QuadroProdutoXProdinfAdProd.Wi' +
        'dth;'
      '  // CorpoBottom (Finaliza o Painel de produtos)'
      '  linCorpoBottom.Left := QuadroProdutoCProd.Left;'
      
        '  linCorpoBottom.Width := QuadroProdutoCProd.Width + QuadroProdu' +
        'toXProdinfAdProd.Width + QuadroProdutoNCM.Width  + QuadroProduto' +
        'OrigemCST.Width +'
      
        '                          QuadroProdutoCFOP.Width + QuadroProdut' +
        'oUnidade.Width + QuadroProdutoQuantidade.Width + QuadroProdutoVa' +
        'lorUnitario.Width +'
      
        '                          QuadroProdutovDesc.Width + QuadroProdu' +
        'toVProd.Width + QuadroProdutoVBC.Width + QuadroProdutoVBCST.Widt' +
        'h +'
      
        '                          QuadroProdutoVICMS.Width + QuadroProdu' +
        'toVICMSST.Width + QuadroProdutoVIPI.Width + QuadroProdutoPercent' +
        'ual.Width;'
      ''
      '  // Dados ISSQN'
      '  memISSQNDesc.Left := pInitPositonLeft;'
      '  QuadroISSQNIM.Left := pInitPositonLeft;'
      '  memISSQNIM.Left := QuadroISSQNIM.Left;'
      '  memISSQNIM.Width := QuadroISSQNIM.Width;'
      
        '  QuadroISSQNVServ.Left := QuadroISSQNIM.Left + QuadroISSQNIM.Wi' +
        'dth;'
      
        '  QuadroISSQNVServ.Width := ((ISSQN.Width - memISSQNIM.Left - Qu' +
        'adroISSQNIM.Width) / 3);'
      '  memISSQNVServ.Left := QuadroISSQNVServ.Left;'
      '  memISSQNVServ.Width := QuadroISSQNVServ.Width;'
      
        '  QuadroISSQNVBC.Left := QuadroISSQNVServ.Left + QuadroISSQNVSer' +
        'v.Width;'
      '  QuadroISSQNVBC.Width := QuadroISSQNVServ.Width;'
      '  memISSQNVBC.Left := QuadroISSQNVBC.Left;'
      '  memISSQNVBC.Width := QuadroISSQNVBC.Width;'
      
        '  QuadroISSQNVISS.Left := QuadroISSQNVBC.Left + QuadroISSQNVBC.W' +
        'idth;'
      '  QuadroISSQNVISS.Width := QuadroISSQNVServ.Width;'
      '  memISSQNVISS.Left := QuadroISSQNVISS.Left;'
      '  memISSQNVISS.Width := QuadroISSQNVISS.Width;'
      ''
      '  // Dados Adicionais'
      '  memDadosAdicionaisDesc.Left := pInitPositonLeft;'
      
        '  QuadroDadosAdicionaisInformacoesComplementares.Left := pInitPo' +
        'sitonLeft;'
      
        '  QuadroDadosAdicionaisInformacoesComplementares.Width := Quadro' +
        'DadosAdicionaisReservadoAoFiscal.Left - QuadroDadosAdicionaisInf' +
        'ormacoesComplementares.Left;'
      
        '  memDadosAdicionaisObs.Left := QuadroDadosAdicionaisInformacoes' +
        'Complementares.Left;'
      
        '  memDadosAdicionaisObs.Width := QuadroDadosAdicionaisInformacoe' +
        'sComplementares.Width;'
      ''
      '  // Continua'#231#227'o Dados Adicionais'
      '  QuadroContDadosAdicionais.Left := pInitPositonLeft;'
      
        '  QuadroContDadosAdicionais.Width := (ContDadosAdicionais.Width ' +
        '- pInitPositonLeft);'
      '  memContDadosAdicionais.Left := QuadroContDadosAdicionais.Left;'
      
        '  memContDadosAdicionais.Width := QuadroContDadosAdicionais.Widt' +
        'h;'
      ''
      '  // Rodap'#233' da P'#225'gina'
      '  memRodapePaginaDataHoraImpressao.Left := pInitPositonLeft'
      'end;'
      ''
      'procedure RodapePaginaOnAfterPrint(Sender: TfrxComponent);'
      'begin'
      '  ComponentInitPositionLeft(0.00);'
      'end;'
      ''
      'procedure DadosProdutosOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  // Detalhes'
      '  memProdutoCProd.Left := QuadroProdutoCProd.Left;'
      '  memProdutoCProd.Width := QuadroProdutoCProd.Width;'
      
        '  memProdutoXProdinfAdProd.Left := QuadroProdutoXProdinfAdProd.L' +
        'eft;'
      
        '  memProdutoXProdinfAdProd.Width := QuadroProdutoXProdinfAdProd.' +
        'Width;'
      'end;'
      ''
      ''
      'procedure DuplicatasHeaderOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  DuplicatasHeader.Visible := (<Page> = 1) and (DadosDuplicatas.' +
        'DataSet.RecordCount > 0);'
      'end;'
      ''
      'begin'
      ''
      ''
      'end.')
    OnReportPrint = 'frxReportOnReportPrint'
    Left = 600
    Top = 162
    Datasets = <
      item
        DataSetName = 'CalculoImposto'
      end
      item
        DataSetName = 'DadosProdutos'
      end
      item
        DataSetName = 'Destinatario'
      end
      item
        DataSetName = 'Duplicatas'
      end
      item
        DataSetName = 'Emitente'
      end
      item
        DataSetName = 'Fatura'
      end
      item
        DataSetName = 'Identificacao'
      end
      item
        DataSetName = 'InformacoesAdicionais'
      end
      item
        DataSetName = 'ISSQN'
      end
      item
        DataSetName = 'LocalEntrega'
      end
      item
        DataSetName = 'LocalRetirada'
      end
      item
        DataSetName = 'Parametros'
      end
      item
        DataSetName = 'Transportador'
      end
      item
        DataSetName = 'Veiculo'
      end
      item
        DataSetName = 'Volumes'
      end>
    Variables = <>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object PagePrincipal: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 7.000000000000000000
      BottomMargin = 7.000000000000000000
      BackPictureVisible = False
      LargeDesignHeight = True
      OnBeforePrint = 'Page1OnBeforePrint'
      object DadosProdutos: TfrxMasterData
        FillType = ftBrush
        Height = 12.472440940000000000
        Top = 1217.008660000000000000
        Width = 1084.725110000000000000
        OnAfterCalcHeight = 'DadosProdutosOnAfterCalcHeight'
        OnAfterPrint = 'DadosProdutosOnAfterPrint'
        OnBeforePrint = 'DadosProdutosOnBeforePrint'
        DataSetName = 'DadosProdutos'
        RowCount = 0
        Stretched = True
        object memProdutoCProd: TfrxMemoView
          Width = 83.149660000000000000
          Height = 12.472440940000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[DadosProdutos."CProd"]')
          ParentFont = False
        end
        object memProdutoXProdinfAdProd: TfrxMemoView
          Left = 83.149660000000000000
          Width = 377.952819370000000000
          Height = 12.472440940000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          HAlign = haBlock
          Memo.UTF8W = (
            '[DadosProdutos."DescricaoProduto"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object memProdutoNCM: TfrxMemoView
          Left = 461.102362200000000000
          Width = 41.574803150000000000
          Height = 12.472440940000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[DadosProdutos."NCM"]')
          ParentFont = False
          WordWrap = False
        end
        object memProdutoOrigemCST: TfrxMemoView
          Left = 502.677165350000000000
          Width = 22.677165350000000000
          Height = 12.472440940000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[DadosProdutos."ORIGEM"][DadosProdutos."CST"]')
          ParentFont = False
          WordWrap = False
        end
        object memProdutoCFOP: TfrxMemoView
          Left = 525.354330710000000000
          Width = 24.566929130000000000
          Height = 12.472440940000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[DadosProdutos."CFOP"]')
          ParentFont = False
          WordWrap = False
        end
        object memProdutoUnidade: TfrxMemoView
          Left = 549.921259840000000000
          Width = 22.677180000000000000
          Height = 12.472440940000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[DadosProdutos."Unidade"]')
          ParentFont = False
        end
        object memProdutoQuantidade: TfrxMemoView
          Left = 572.598425200000000000
          Width = 51.023634250000000000
          Height = 12.472440940000000000
          StretchMode = smMaxHeight
          DisplayFormat.FormatStr = ',0.00##'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[DadosProdutos."Quantidade"]')
          ParentFont = False
        end
        object memProdutoValorUnitario: TfrxMemoView
          Left = 623.622047240000000000
          Width = 68.031496060000000000
          Height = 12.472440940000000000
          StretchMode = smMaxHeight
          DisplayFormat.FormatStr = ',0.00########'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[DadosProdutos."ValorUnitario"]')
          ParentFont = False
        end
        object memProdutovDesc: TfrxMemoView
          Left = 691.653990000000000000
          Width = 45.354330710000000000
          Height = 12.472440940000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[DadosProdutos."vDesc"]')
          ParentFont = False
          WordWrap = False
        end
        object memProdutoVProd: TfrxMemoView
          Left = 737.008350000000000000
          Width = 52.913420000000000000
          Height = 12.472440940000000000
          StretchMode = smMaxHeight
          DisplayFormat.FormatStr = ',0.00##'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[DadosProdutos."VProd"]')
          ParentFont = False
          WordWrap = False
        end
        object memProdutoVBC: TfrxMemoView
          Left = 789.921770000000000000
          Width = 49.133890000000000000
          Height = 12.472440940000000000
          StretchMode = smMaxHeight
          DisplayFormat.FormatStr = ',0.00##'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[DadosProdutos."VBC"]')
          ParentFont = False
          WordWrap = False
        end
        object memProdutoVICMS: TfrxMemoView
          Left = 888.189550000000000000
          Width = 49.133890000000000000
          Height = 12.472440940000000000
          StretchMode = smMaxHeight
          DisplayFormat.FormatStr = ',0.00##'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[DadosProdutos."VICMS"]')
          ParentFont = False
          WordWrap = False
        end
        object memProdutoVIPI: TfrxMemoView
          Left = 986.457330000000000000
          Width = 45.354360000000000000
          Height = 12.472440940000000000
          StretchMode = smMaxHeight
          DisplayFormat.FormatStr = ',0.00##'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[DadosProdutos."VIPI"]')
          ParentFont = False
          WordWrap = False
        end
        object memProdutoPICMS: TfrxMemoView
          Left = 1031.811690000000000000
          Width = 26.456710000000000000
          Height = 12.472440940000000000
          StretchMode = smMaxHeight
          DisplayFormat.FormatStr = ',0.00##'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[DadosProdutos."PICMS"]')
          ParentFont = False
          WordWrap = False
        end
        object memProdutoPIPI: TfrxMemoView
          Left = 1058.268400000000000000
          Width = 26.456710000000000000
          Height = 12.472440940000000000
          StretchMode = smMaxHeight
          DisplayFormat.FormatStr = ',0.00##'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[DadosProdutos."PIPI"]')
          ParentFont = False
          WordWrap = False
        end
        object memProdutoVBCST: TfrxMemoView
          Left = 839.055660000000000000
          Width = 49.133890000000000000
          Height = 12.472440940000000000
          StretchMode = smMaxHeight
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[DadosProdutos."VBCST"]')
          ParentFont = False
          WordWrap = False
        end
        object memProdutoVICMSST: TfrxMemoView
          Left = 937.323440000000000000
          Width = 49.133890000000000000
          Height = 12.472440940000000000
          StretchMode = smMaxHeight
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[DadosProdutos."VICMSST"]')
          ParentFont = False
          WordWrap = False
        end
      end
      object CanhotoCabecalho: TfrxReportTitle
        FillType = ftBrush
        Height = 58.692950000000000000
        Top = 18.897650000000000000
        Width = 1084.725110000000000000
        object MemCanhotoCabecalhoTexto: TfrxMemoView
          Width = 971.339210000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haBlock
          Memo.UTF8W = (
            
              'Recebemos de [Emitente."XNome"] os produtos e/ou servi'#231'os consta' +
              'ntes da Nota Fiscal Eletr'#244'nica indicada ao lado. '
            '[Parametros."ResumoCanhoto"]')
          ParentFont = False
          WordWrap = False
        end
        object MemCanhotoCabecalhoAssinatura: TfrxMemoView
          Left = 143.622140000000000000
          Top = 22.677180000000000000
          Width = 827.717070000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'IDENTIFICA'#199#195'O E ASSINATURA DO RECEBEDOR')
          ParentFont = False
        end
        object MemCanhotoCabecalhoDataRecebimento: TfrxMemoView
          Top = 22.677180000000000000
          Width = 143.622140000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'DATA DO RECEBIMENTO')
          ParentFont = False
        end
        object LinCanhotoCabecalho: TfrxLineView
          Align = baWidth
          Top = 54.913420000000000000
          Width = 1084.725110000000000000
          Color = clBlack
          Frame.Style = fsDot
          Frame.Typ = [ftTop]
          Frame.Width = 0.500000000000000000
        end
        object MemCanhotoCabecalhoNFe: TfrxMemoView
          Left = 971.339210000000000000
          Width = 113.385802360000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'NF-e'
            'N'#186' [Identificacao."NNF"]'
            'S'#233'rie [Identificacao."Serie" #n#000]')
          ParentFont = False
        end
      end
      object Emitente: TfrxPageHeader
        FillType = ftBrush
        Height = 147.401652910000000000
        Top = 102.047310000000000000
        Width = 1084.725110000000000000
        OnBeforePrint = 'EmitenteOnBeforePrint'
        object BarCodeEmitenteContigencia_Id: TfrxBarCodeView
          Left = 495.118110236220000000
          Top = 7.559055118110237000
          Width = 233.000000000000000000
          Height = 45.354330710000000000
          BarType = bcCode128C
          DataField = 'Contingencia_ID'
          DataSetName = 'Parametros'
          Rotation = 0
          ShowText = False
          Text = '123456789012345678901234567890123456'
          WideBarRatio = 2.000000000000000000
          Zoom = 1.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
        end
        object BarCodeEmitenteChave: TfrxBarCodeView
          Left = 793.701300000000000000
          Top = 15.118110239999990000
          Width = 277.000000000000000000
          Height = 45.354330710000000000
          BarType = bcCode128C
          DataField = 'Id'
          DataSetName = 'Identificacao'
          Rotation = 0
          ShowText = False
          Text = '12345678901234567890123456789012345678901234'
          WideBarRatio = 2.000000000000000000
          Zoom = 1.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
        end
        object QuadroEmitenteBarCode: TfrxMemoView
          Left = 774.803650000000000000
          Width = 309.921460000000000000
          Height = 75.590600000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          ParentFont = False
        end
        object QuadroDadosEmitente: TfrxShapeView
          Width = 351.496290000000000000
          Height = 120.944960000000000000
        end
        object QuadroEmitenteChaveAcesso: TfrxMemoView
          Left = 774.803650000000000000
          Top = 75.590600000000010000
          Width = 309.921460000000000000
          Height = 45.354360000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'CHAVE DE ACESSO')
          ParentFont = False
        end
        object memEmitenteURLConsulta: TfrxMemoView
          Left = 445.984540000000000000
          Width = 328.819110000000000000
          Height = 60.472480000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'Consulta de autenticidade no portal da NF-e'
            'www.nfe.fazenda.gov.br/portal ou no site da SEFAZ Autenticadora')
          ParentFont = False
          VAlign = vaCenter
        end
        object memEmitenteChaveAcesso: TfrxMemoView
          Left = 774.803650000000000000
          Top = 85.929189999999990000
          Width = 309.921460000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."Chave"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object QuadroEmitenteDanfe: TfrxMemoView
          Left = 351.496290000000000000
          Width = 94.488164570000000000
          Height = 120.944960000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'DANFE')
          ParentFont = False
        end
        object memEmitenteXNome: TfrxMemoView
          Left = 128.504020000000000000
          Top = 5.669291338582682000
          Width = 219.212598425197000000
          Height = 47.244094488189000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Emitente."XNome"]')
          ParentFont = False
        end
        object memEmitenteDados: TfrxMemoView
          Left = 128.504020000000000000
          Top = 57.448818897637790000
          Width = 219.212740000000000000
          Height = 60.472440944881890000
          OnBeforePrint = 'Memo11OnBeforePrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          LineSpacing = 4.000000000000000000
          Memo.UTF8W = (
            '[Emitente."DADOS_ENDERECO"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object memEmitenteDanfeDescricao: TfrxMemoView
          Left = 351.496290000000000000
          Top = 20.897650000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'Documento Auxiliar da '
            'Nota Fiscal Eletr'#244'nica')
          ParentFont = False
        end
        object memEmitenteIdentificacao: TfrxMemoView
          Left = 353.496290000000000000
          Top = 70.811069999999990000
          Width = 94.488250000000000000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'N'#186' [Identificacao."NNF"]'
            'S'#233'rie [Identificacao."Serie" #n#000]'
            'Folha [Page]/[TotalPages]')
          ParentFont = False
          WordWrap = False
          Formats = <
            item
            end
            item
            end
            item
            end
            item
            end>
        end
        object memEmitenteTipos: TfrxMemoView
          Left = 353.834880000000000000
          Top = 41.354360000000000000
          Width = 60.472480000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '0 - ENTRADA'
            '1 - SA'#205'DA')
          ParentFont = False
          VAlign = vaCenter
        end
        object memEmitenteTipo: TfrxMemoView
          Left = 418.748300000000000000
          Top = 46.354360000000000000
          Width = 18.897650000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."TpNF"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object QuadroEmitenteNatureza: TfrxMemoView
          Top = 120.944960000000000000
          Width = 578.268090000000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'NATUREZA DA OPERA'#199#195'O')
          ParentFont = False
        end
        object memEmitenteNatureza: TfrxMemoView
          Top = 130.393700790000000000
          Width = 574.488560000000000000
          Height = 13.228344020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Identificacao."NatOp"]')
          ParentFont = False
        end
        object memEmitenteContingenciaDescricao: TfrxMemoView
          Left = 445.984540000000000000
          Top = 60.472480000000000000
          Width = 328.819110000000000000
          Height = 34.015752910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            '[Parametros."Contingencia_Descricao"]')
          ParentFont = False
        end
        object memEmitenteContingenciaValor: TfrxMemoView
          Left = 445.984540000000000000
          Top = 68.921220789999990000
          Width = 328.819110000000000000
          Height = 24.566934020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Parametros."Contingencia_Valor"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object QuadroEmitenteIE: TfrxMemoView
          Left = 578.268090000000000000
          Top = 120.944960000000000000
          Width = 253.228510000000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'INSCRI'#199#195'O ESTADUAL')
          ParentFont = False
        end
        object memEmitenteIE: TfrxMemoView
          Left = 578.268090000000000000
          Top = 130.393700790000000000
          Width = 253.228510000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Emitente."IE"]')
          ParentFont = False
        end
        object QuadroEmienteIEST: TfrxMemoView
          Left = 831.496600000000000000
          Top = 120.944960000000000000
          Width = 253.228510000000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'INSCRI'#199#195'O ESTADUAL DO SUBSTITUTO TRIBUT'#193'RIO')
          ParentFont = False
        end
        object memEmitenteIEST: TfrxMemoView
          Left = 831.496600000000000000
          Top = 130.393700790000000000
          Width = 253.228510000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Emitente."IEST"]')
          ParentFont = False
        end
        object QuadroEmitenteCNPJ: TfrxMemoView
          Left = 445.984540000000000000
          Top = 94.488250000000010000
          Width = 328.819110000000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'CNPJ / CPF')
          ParentFont = False
        end
        object memEmitenteCNPJ: TfrxMemoView
          Left = 445.984540000000000000
          Top = 103.936990790000000000
          Width = 328.819110000000000000
          Height = 13.228344020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Emitente."CNPJ"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object imgLogo: TfrxPictureView
          Top = 7.559035589999994000
          Width = 124.724490000000000000
          Height = 111.496082520000000000
          Center = True
          DataField = 'LogoCarregado'
          DataSetName = 'Parametros'
          HightQuality = True
          Transparent = False
          TransparentColor = clWhite
        end
      end
      object RodapePagina: TfrxPageFooter
        FillType = ftBrush
        Height = 13.228346460000000000
        Top = 1727.245210000000000000
        Width = 1084.725110000000000000
        OnAfterPrint = 'RodapePaginaOnAfterPrint'
        object memRodapePaginaDataHoraImpressao: TfrxMemoView
          Width = 393.071120000000000000
          Height = 9.448816460000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            
              'DATA E HORA DA IMPRESS'#195'O: [Date #ddd/mm/yyyy] [Time #dhh:mm:ss] ' +
              '[Parametros."Usuario"]')
          ParentFont = False
        end
        object memRodapePaginaSistema: TfrxMemoView
          Left = 729.449290000000000000
          Width = 355.275820000000000000
          Height = 13.228346460000000000
          AllowHTMLTags = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[Parametros."Sistema"]')
          ParentFont = False
        end
      end
      object ChildCorpo: TfrxChild
        FillType = ftBrush
        Height = 3.779527560000000000
        Top = 1273.701610000000000000
        Width = 1084.725110000000000000
        object memCorpoCProd: TfrxMemoView
          Width = 83.149660000000000000
          Height = 3.779527560000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          ParentFont = False
        end
        object memCorpoXProdinfAdProd: TfrxMemoView
          Left = 83.149660000000000000
          Width = 377.953000000000000000
          Height = 3.779527560000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          ParentFont = False
        end
        object memCorpoNCM: TfrxMemoView
          Left = 461.102660000000000000
          Width = 41.574803150000000000
          Height = 3.779527560000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          ParentFont = False
        end
        object memCorpoOrigemCST: TfrxMemoView
          Left = 502.677165350000000000
          Width = 22.677165350000000000
          Height = 3.779527560000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          ParentFont = False
        end
        object memCorpoCFOP: TfrxMemoView
          Left = 525.354330710000000000
          Width = 24.566929130000000000
          Height = 3.779527560000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          ParentFont = False
        end
        object memCorpoUnidade: TfrxMemoView
          Left = 549.921259840000000000
          Width = 22.677180000000000000
          Height = 3.779527560000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          HideZeros = True
          ParentFont = False
        end
        object memCorpoQuantidade: TfrxMemoView
          Left = 572.598425200000000000
          Width = 51.023634250000000000
          Height = 3.779527560000000000
          StretchMode = smActualHeight
          DisplayFormat.FormatStr = ',0.00##'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haRight
          HideZeros = True
          ParentFont = False
        end
        object memCorpoValorUnitario: TfrxMemoView
          Left = 623.622047244094000000
          Width = 68.031496062992100000
          Height = 3.779527560000000000
          StretchMode = smActualHeight
          DisplayFormat.FormatStr = ',0.00##'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haRight
          HideZeros = True
          ParentFont = False
        end
        object memCorpovDesc: TfrxMemoView
          Left = 691.653543307087000000
          Width = 45.354330710000000000
          Height = 3.779527560000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          HideZeros = True
          ParentFont = False
        end
        object memCorpoVProd: TfrxMemoView
          Left = 737.008350000000000000
          Width = 52.913420000000000000
          Height = 3.779527560000000000
          StretchMode = smActualHeight
          DisplayFormat.FormatStr = ',0.00##'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haRight
          HideZeros = True
          ParentFont = False
        end
        object memCorpoVBC: TfrxMemoView
          Left = 789.921770000000000000
          Width = 49.133890000000000000
          Height = 3.779527560000000000
          StretchMode = smActualHeight
          DisplayFormat.FormatStr = ',0.00##'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haRight
          HideZeros = True
          ParentFont = False
        end
        object memCorpoVBCST: TfrxMemoView
          Left = 839.055660000000000000
          Width = 49.133890000000000000
          Height = 3.779527560000000000
          StretchMode = smActualHeight
          DisplayFormat.FormatStr = ',0.00##'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haRight
          HideZeros = True
          ParentFont = False
        end
        object memCorpoVIPI: TfrxMemoView
          Left = 986.457330000000000000
          Width = 45.354360000000000000
          Height = 3.779527560000000000
          StretchMode = smActualHeight
          DisplayFormat.FormatStr = ',0.00##'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haRight
          HideZeros = True
          ParentFont = False
        end
        object memCorpoPICMS: TfrxMemoView
          Left = 1031.811690000000000000
          Width = 26.456710000000000000
          Height = 3.779527560000000000
          StretchMode = smActualHeight
          DisplayFormat.FormatStr = ',0.00##'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haRight
          HideZeros = True
          ParentFont = False
        end
        object memCorpoPIPI: TfrxMemoView
          Left = 1058.268400000000000000
          Width = 26.456710000000000000
          Height = 3.779527560000000000
          StretchMode = smActualHeight
          DisplayFormat.FormatStr = ',0.00##'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haRight
          HideZeros = True
          ParentFont = False
        end
        object memCorpoVICMS: TfrxMemoView
          Left = 888.189550000000000000
          Width = 49.133890000000000000
          Height = 3.779527560000000000
          StretchMode = smActualHeight
          DisplayFormat.FormatStr = ',0.00##'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haRight
          HideZeros = True
          ParentFont = False
        end
        object memCorpoVICMSST: TfrxMemoView
          Left = 937.323440000000000000
          Width = 49.133890000000000000
          Height = 3.779527560000000000
          StretchMode = smActualHeight
          DisplayFormat.FormatStr = ',0.00##'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haRight
          HideZeros = True
          ParentFont = False
        end
      end
      object Destinatario: TfrxMasterData
        FillType = ftBrush
        Height = 69.811052910000000000
        Top = 309.921460000000000000
        Width = 1084.725110000000000000
        DataSetName = 'Identificacao'
        RowCount = 0
        object QuadroDestinatarioXNome: TfrxMemoView
          Top = 16.897650000000000000
          Width = 461.102660000000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'NOME / RAZ'#195'O SOCIAL')
          ParentFont = False
        end
        object memDestinatarioXNome: TfrxMemoView
          Top = 26.346390789999990000
          Width = 461.102660000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Destinatario."XNome"]')
          ParentFont = False
          WordWrap = False
        end
        object QuadroDestinatarioDEmi: TfrxMemoView
          Left = 960.000620000000000000
          Top = 16.897650000000000000
          Width = 124.724490000000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'DATA DA EMISS'#195'O')
          ParentFont = False
        end
        object memDestinatarioDEmi: TfrxMemoView
          Left = 960.000620000000000000
          Top = 26.346390789999990000
          Width = 124.724490000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."DEmi"]')
          ParentFont = False
          WordWrap = False
        end
        object QuadroDestinatarioDSaiEnt: TfrxMemoView
          Left = 891.969080000000000000
          Top = 43.354359999999990000
          Width = 124.724490000000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'DATA DA SA'#205'DA')
          ParentFont = False
        end
        object memDestinatarioDSaiEnt: TfrxMemoView
          Left = 891.969080000000000000
          Top = 52.803100789999970000
          Width = 124.724490000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."DSaiEnt"]')
          ParentFont = False
          WordWrap = False
        end
        object QuadroDestinatarioHoraSaida: TfrxMemoView
          Left = 1016.693570000000000000
          Top = 43.354359999999990000
          Width = 68.031540000000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'HORA DA SA'#205'DA')
          ParentFont = False
        end
        object memDestinatarioHoraSaida: TfrxMemoView
          Left = 1016.693570000000000000
          Top = 52.803100789999970000
          Width = 68.031540000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."HoraSaida"]')
          ParentFont = False
          WordWrap = False
        end
        object QuadroDestinatarioCNPJCPF: TfrxMemoView
          Left = 461.102660000000000000
          Top = 16.897650000000000000
          Width = 143.622140000000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'CNPJ / CPF')
          ParentFont = False
        end
        object memDestinatarioCNPJCPF: TfrxMemoView
          Left = 461.102660000000000000
          Top = 26.346390789999990000
          Width = 143.622140000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Destinatario."CNPJCPF"]')
          ParentFont = False
          WordWrap = False
        end
        object QuadroDestinatarioCEP: TfrxMemoView
          Left = 846.614720000000000000
          Top = 16.897650000000000000
          Width = 83.149660000000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'CEP')
          ParentFont = False
        end
        object memDestinatarioCEP: TfrxMemoView
          Left = 846.614720000000000000
          Top = 26.346390789999990000
          Width = 83.149660000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Destinatario."CEP"]')
          ParentFont = False
          WordWrap = False
        end
        object QuadroDestinatarioXBairro: TfrxMemoView
          Left = 377.953000000000000000
          Top = 43.354359999999990000
          Width = 158.740260000000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'BAIRRO / DISTRITO')
          ParentFont = False
        end
        object memDestinatarioXBairro: TfrxMemoView
          Left = 377.953000000000000000
          Top = 52.803100789999970000
          Width = 158.740260000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Destinatario."XBairro"]')
          ParentFont = False
          WordWrap = False
        end
        object QuadroDestinatarioEndereco: TfrxMemoView
          Top = 43.354359999999990000
          Width = 377.953000000000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'ENDERE'#199'O')
          ParentFont = False
        end
        object memDestinatarioEndereco: TfrxMemoView
          Top = 52.803100789999970000
          Width = 377.953000000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            
              '[Destinatario."XLgr"], [Destinatario."Nro"]  [Destinatario."XCpl' +
              '"]')
          ParentFont = False
          WordWrap = False
        end
        object QuadroDestinatarioXMun: TfrxMemoView
          Left = 536.693260000000000000
          Top = 43.354359999999990000
          Width = 355.275820000000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'MUNIC'#205'PIO')
          ParentFont = False
        end
        object memDestinatarioXMun: TfrxMemoView
          Left = 536.693260000000000000
          Top = 52.803100789999970000
          Width = 355.275820000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Destinatario."XMun"]')
          ParentFont = False
          WordWrap = False
        end
        object QuadroDestinatarioUF: TfrxMemoView
          Left = 929.764380000000000000
          Top = 16.897650000000000000
          Width = 30.236240000000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'UF')
          ParentFont = False
        end
        object memDestinatarioUF: TfrxMemoView
          Left = 929.764380000000000000
          Top = 26.346390789999990000
          Width = 30.236240000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Destinatario."UF"]')
          ParentFont = False
          WordWrap = False
        end
        object QuadroDestinatarioFone: TfrxMemoView
          Left = 737.008350000000000000
          Top = 16.897650000000000000
          Width = 109.606370000000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'TELEFONE / FAX')
          ParentFont = False
        end
        object memDestinatarioFone: TfrxMemoView
          Left = 737.008350000000000000
          Top = 26.346390789999990000
          Width = 109.606370000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Destinatario."Fone"]')
          ParentFont = False
          WordWrap = False
        end
        object QuadroDestinatarioIE: TfrxMemoView
          Left = 604.724800000000000000
          Top = 16.897650000000000000
          Width = 132.283550000000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'INSCRI'#199#195'O ESTADUAL')
          ParentFont = False
        end
        object memDestinatarioIE: TfrxMemoView
          Left = 604.724800000000000000
          Top = 26.346390789999990000
          Width = 132.283550000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Destinatario."IE"]')
          ParentFont = False
          WordWrap = False
        end
        object memDestinatarioDesc: TfrxMemoView
          Top = 3.779530000000022000
          Width = 430.866420000000000000
          Height = 13.228344020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'DESTINAT'#193'RIO / REMETENTE')
          ParentFont = False
        end
      end
      object ChildCorpoBottom: TfrxChild
        FillType = ftBrush
        Top = 1300.158320000000000000
        Width = 1084.725110000000000000
        object linCorpoBottom: TfrxLineView
          Width = 1084.725110000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
          Frame.Width = 0.500000000000000000
        end
      end
      object DadosAdicionais: TfrxChild
        FillType = ftBrush
        Height = 143.801007330000000000
        Top = 1390.867040000000000000
        Width = 1084.725110000000000000
        OnAfterPrint = 'DadosAdicionaisOnAfterPrint'
        object QuadroDadosAdicionaisReservadoAoFiscal: TfrxMemoView
          Left = 757.314015410000000000
          Top = 13.849305519999920000
          Width = 327.660635530000000000
          Height = 129.747546050000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'RESERVADO AO FISCO')
          ParentFont = False
        end
        object QuadroDadosAdicionaisInformacoesComplementares: TfrxMemoView
          Left = 1.264745460000000000
          Top = 13.849305519999920000
          Width = 755.905709530000000000
          Height = 129.749974360000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'INFORMA'#199#213'ES COMPLEMENTARES')
          ParentFont = False
        end
        object memDadosAdicionaisDesc: TfrxMemoView
          Left = 1.628485410000000000
          Top = 0.345085129999915800
          Width = 430.866420000000000000
          Height = 13.228344020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'DADOS ADICIONAIS')
          ParentFont = False
        end
        object memDadosAdicionaisObs: TfrxMemoView
          Left = 1.779530000000000000
          Top = 24.456709999999930000
          Width = 750.236388900000000000
          Height = 117.165354330000000000
          FlowTo = frxReport1.memContDadosAdicionais
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            '[Trim(<InformacoesAdicionais."OBS">)]')
          ParentFont = False
          WordBreak = True
        end
      end
      object CanhotoRodape: TfrxChild
        FillType = ftBrush
        Height = 57.913420000000000000
        Top = 1557.166360000000000000
        Width = 1084.725110000000000000
        Stretched = True
        object MemCanhotoRodapeTexto: TfrxMemoView
          Top = 5.000000000000000000
          Width = 971.339210000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haBlock
          Memo.UTF8W = (
            
              'Recebemos de [Emitente."XNome"] os produtos e/ou servi'#231'os consta' +
              'ntes da Nota Fiscal Eletr'#244'nica indicada ao lado. '
            '[Parametros."ResumoCanhoto"]')
          ParentFont = False
          WordWrap = False
        end
        object MemCanhotoRodapeAssinatura: TfrxMemoView
          Left = 143.622140000000000000
          Top = 27.677179999999910000
          Width = 827.717070000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'IDENTIFICA'#199#195'O E ASSINATURA DO RECEBEDOR')
          ParentFont = False
        end
        object MemCanhotoRodapeDataRecebimento: TfrxMemoView
          Top = 27.677179999999910000
          Width = 143.622140000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'DATA DO RECEBIMENTO')
          ParentFont = False
        end
        object LinCanhotoRodape: TfrxLineView
          Align = baWidth
          Top = 1.913420000000087000
          Width = 1084.725110000000000000
          Color = clBlack
          Frame.Style = fsDot
          Frame.Typ = [ftTop]
          Frame.Width = 0.500000000000000000
        end
        object MemCanhotoRodapeNFe: TfrxMemoView
          Left = 971.339210000000000000
          Top = 5.000000000000000000
          Width = 113.385802360000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'NF-e'
            'N'#186' [Identificacao."NNF"]'
            'S'#233'rie [Identificacao."Serie" #n#000]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
      end
      object Fatura: TfrxMasterData
        FillType = ftBrush
        Height = 43.464566930000000000
        Top = 646.299630000000000000
        Visible = False
        Width = 1084.725110000000000000
        OnBeforePrint = 'FaturaOnBeforePrint'
        DataSetName = 'Fatura'
        RowCount = 0
        object memFaturaPagamento: TfrxMemoView
          Top = 17.007874020000030000
          Width = 1084.724629130000000000
          Height = 20.787404020000000000
          OnBeforePrint = 'Memo191OnBeforePrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 3.000000000000000000
          Memo.UTF8W = (
            '[Fatura."Pagamento"]  ')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end
            item
            end
            item
            end
            item
            end>
        end
        object memFaturaDesc: TfrxMemoView
          Top = 3.779527560000020000
          Width = 430.866420000000000000
          Height = 13.228344020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'FATURA')
          ParentFont = False
          VAlign = vaBottom
        end
        object memFaturaDetalhe: TfrxMemoView
          Left = 128.504508190000000000
          Top = 17.007874020000030000
          Width = 956.220601810000000000
          Height = 20.787404020000000000
          OnBeforePrint = 'Memo191OnBeforePrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 3.000000000000000000
          Memo.UTF8W = (
            
              '  N'#250'mero:   [Fatura."nFat"]     -   Valor Original: R$ [Fatura."' +
              'vOrig" #n%2,2n]    -   Valor Desconto:  R$ [Fatura."vDesc" #n%2,' +
              '2n]    -   ValorL'#237'quido: R$ [Fatura."vLiq" #n%2,2n]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end
            item
            end
            item
            end>
        end
      end
      object DuplicatasHeader: TfrxGroupHeader
        FillType = ftBrush
        Height = 39.685054020000000000
        Top = 714.331170000000000000
        Width = 1084.725110000000000000
        OnBeforePrint = 'DuplicatasHeaderOnBeforePrint'
        Condition = 'Duplicatas."ChaveNFe"'
        ReprintOnNewPage = True
        object memDuplicatasDesc: TfrxMemoView
          Top = 3.779530000000022000
          Width = 430.866420000000000000
          Height = 13.228344020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'DUPLICATAS')
          ParentFont = False
          VAlign = vaBottom
        end
        object subDuplicatas: TfrxSubreport
          Top = 18.677180000000020000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Page = frxReport1.PageDuplicatas
        end
      end
      object DadosProdutosHeader: TfrxGroupHeader
        FillType = ftBrush
        Height = 41.196850390000000000
        Top = 1152.756650000000000000
        Width = 1084.725110000000000000
        OnBeforePrint = 'DadosProdutosHeaderOnBeforePrint'
        Condition = 'DadosProdutos."ChaveNFe"'
        ReprintOnNewPage = True
        object memProdutosDesc: TfrxMemoView
          Left = -0.220470000000000000
          Top = 4.779530000000022000
          Width = 430.866420000000000000
          Height = 13.228344020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'DADOS DOS PRODUTOS / SERVI'#199'OS')
          ParentFont = False
        end
        object QuadroProdutoCProd: TfrxMemoView
          Left = -0.220470000000000000
          Top = 17.897650000000110000
          Width = 83.149660000000000000
          Height = 22.677162910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'C'#211'DIGO'
            'PRODUTO')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object QuadroProdutoXProdinfAdProd: TfrxMemoView
          Left = 82.929190000000000000
          Top = 17.897650000000110000
          Width = 377.952819370000000000
          Height = 22.677162910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'DESCRI'#199#195'O DO PRODUTO / SERVI'#199'O')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object QuadroProdutoNCM: TfrxMemoView
          Left = 461.102362200000000000
          Top = 17.897650000000110000
          Width = 41.574803150000000000
          Height = 22.677162910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'NCM/SH')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object QuadroProdutoOrigemCST: TfrxMemoView
          Left = 502.677165350000000000
          Top = 17.897650000000110000
          Width = 22.677165350000000000
          Height = 22.677162910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Emitente."DESCR_CST"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object QuadroProdutoCFOP: TfrxMemoView
          Left = 525.354330710000000000
          Top = 17.897650000000110000
          Width = 24.566929130000000000
          Height = 22.677167800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'CFOP')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object QuadroProdutoUnidade: TfrxMemoView
          Left = 549.921259840000000000
          Top = 17.897650000000110000
          Width = 22.677180000000000000
          Height = 22.677162910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'UNID.')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object QuadroProdutoQuantidade: TfrxMemoView
          Left = 572.598425200000000000
          Top = 17.897650000000110000
          Width = 51.023634250000000000
          Height = 22.677162910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'QUANTIDADE')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object QuadroProdutoValorUnitario: TfrxMemoView
          Left = 623.622047240000000000
          Top = 17.897650000000110000
          Width = 68.031496060000000000
          Height = 22.677162910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'VALOR'
            'UNIT'#193'RIO')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object QuadroProdutovDesc: TfrxMemoView
          Left = 691.653543310000000000
          Top = 17.897650000000110000
          Width = 45.354330710000000000
          Height = 22.677162910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'VALOR'
            'DESCONTO')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object QuadroProdutoVProd: TfrxMemoView
          Left = 737.007874020000000000
          Top = 17.897650000000110000
          Width = 52.913420000000000000
          Height = 22.677162910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'VALOR'
            'TOTAL')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object QuadroProdutoVBC: TfrxMemoView
          Left = 789.921259840000000000
          Top = 17.897650000000110000
          Width = 49.133890000000000000
          Height = 22.677162910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'BASE DE '
            'C'#193'LC. ICMS')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object QuadroProdutoVICMS: TfrxMemoView
          Left = 888.188976380000000000
          Top = 17.897650000000110000
          Width = 49.133890000000000000
          Height = 22.677162910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'VALOR'
            'ICMS')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object QuadroProdutoVIPI: TfrxMemoView
          Left = 986.456692910000000000
          Top = 17.897650000000110000
          Width = 45.354360000000000000
          Height = 22.677162910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'VALOR'
            'IPI')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object QuadroProdutoPICMS: TfrxMemoView
          Left = 1031.811023620000000000
          Top = 29.236239999999960000
          Width = 26.456710000000000000
          Height = 11.338572910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'ICMS')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object QuadroProdutoPIPI: TfrxMemoView
          Left = 1058.267716540000000000
          Top = 29.236239999999960000
          Width = 26.456710000000000000
          Height = 11.338572910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'IPI')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object QuadroProdutoPercentual: TfrxMemoView
          Left = 1031.811023620000000000
          Top = 17.897650000000110000
          Width = 52.913420000000000000
          Height = 11.338572910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'AL'#205'QUOTA %')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object QuadroProdutoVBCST: TfrxMemoView
          Left = 839.055118110000000000
          Top = 17.897650000000110000
          Width = 49.133890000000000000
          Height = 22.677162910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'BASE DE '
            'C'#193'LC. ICMS ST')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object QuadroProdutoVICMSST: TfrxMemoView
          Left = 937.322834650000000000
          Top = 17.897650000000110000
          Width = 49.133890000000000000
          Height = 22.677162910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'VALOR'
            'ICMS ST')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object DadosProdutosFooter: TfrxGroupFooter
        FillType = ftBrush
        Top = 1251.024430000000000000
        Width = 1084.725110000000000000
        OnBeforePrint = 'DadosProdutosFooterOnBeforePrint'
      end
      object MarcaDagua: TfrxOverlay
        FillType = ftBrush
        Height = 117.165354330000000000
        Top = 1012.914040000000000000
        Width = 1084.725110000000000000
        object memWatermark: TfrxMemoView
          Align = baClient
          Width = 1084.725110000000000000
          Height = 117.165354330000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 14211288
          Font.Height = -67
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            '[Parametros."Mensagem0"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object TransportadorVolumes: TfrxMasterData
        FillType = ftBrush
        Height = 68.031496060000000000
        Top = 873.071430000000000000
        Width = 1084.725110000000000000
        DataSetName = 'Transportador'
        RowCount = 1
        object memTransportadorDesc: TfrxMemoView
          Top = 1.000000000000000000
          Width = 430.866420000000000000
          Height = 13.228344020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'TRANSPORTADOR / VOLUMES TRANSPORTADOS')
          ParentFont = False
        end
        object QuadroTransportadorCNPJCPF: TfrxMemoView
          Left = 838.944881890000000000
          Top = 15.228400159999980000
          Width = 124.724409450000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'CNPJ / CPF')
          ParentFont = False
        end
        object memTransportadorCNPJCPF: TfrxMemoView
          Left = 842.055118110000000000
          Top = 22.677165350000000000
          Width = 116.031493620000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Transportador."CNPJCPF"]')
          ParentFont = False
          WordWrap = False
        end
        object QuadroVeiculoUF: TfrxMemoView
          Left = 1053.047930000000000000
          Top = 41.685110160000020000
          Width = 31.370078740000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'UF')
          ParentFont = False
        end
        object memVeiculoUF: TfrxMemoView
          Left = 1053.354330710000000000
          Top = 49.133858267716510000
          Width = 27.590548740000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Veiculo."UF"]')
          ParentFont = False
          WordWrap = False
        end
        object QuadroVeiculoPlaca: TfrxMemoView
          Left = 985.016390000000000000
          Top = 41.685110160000020000
          Width = 68.031540000000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'PLACA DO VE'#205'CULO')
          ParentFont = False
        end
        object memVeiculoPlaca: TfrxMemoView
          Left = 985.322834650000000000
          Top = 49.133858267716510000
          Width = 68.031540000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Veiculo."PLACA"]')
          ParentFont = False
          WordWrap = False
        end
        object QuadroVeiculoRNTC: TfrxMemoView
          Left = 902.732578820000000000
          Top = 41.685110160000020000
          Width = 82.393700790000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'C'#211'DIGO ANTT')
          ParentFont = False
        end
        object memVeiculoRNTC: TfrxMemoView
          Left = 902.866730000000000000
          Top = 49.133858267716510000
          Width = 83.149660000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Veiculo."RNTC"]')
          ParentFont = False
          WordWrap = False
        end
        object QuadroTransportadorModFrete: TfrxMemoView
          Left = 687.874015750000000000
          Top = 15.228400159999980000
          Width = 151.181200000000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'FRETE POR CONTA')
          ParentFont = False
        end
        object memTransportadorModFrete: TfrxMemoView
          Left = 687.874015750000000000
          Top = 22.677165354330670000
          Width = 147.401670000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Transportador."ModFrete"]')
          ParentFont = False
          WordWrap = False
        end
        object QuadroTransportadorXNome: TfrxMemoView
          Top = 15.228400159999980000
          Width = 687.874460000000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'NOME / RAZ'#195'O SOCIAL')
          ParentFont = False
        end
        object memTransportadorXNome: TfrxMemoView
          Top = 22.677165354330670000
          Width = 684.094930000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Transportador."XNome"]')
          ParentFont = False
          WordWrap = False
        end
        object QuadroTransportadorUF: TfrxMemoView
          Left = 875.071430000000000000
          Top = 41.464640160000040000
          Width = 27.590548740000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'UF')
          ParentFont = False
        end
        object memTransportadorUF: TfrxMemoView
          Left = 875.338582680000000000
          Top = 49.133858270000020000
          Width = 23.811018740000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Transportador."UF"]')
          ParentFont = False
          WordWrap = False
        end
        object QuadroTransportadorIE: TfrxMemoView
          Left = 963.779527560000000000
          Top = 15.228400159999980000
          Width = 120.944881890000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'INSCRI'#199#195'O ESTADUAL')
          ParentFont = False
        end
        object memTransportadorIE: TfrxMemoView
          Left = 963.779527560000000000
          Top = 22.677165350000000000
          Width = 116.031493620000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Transportador."IE"]')
          ParentFont = False
          WordWrap = False
        end
        object QuadroTransportadorXMun: TfrxMemoView
          Left = 648.299630000000000000
          Top = 41.464640160000040000
          Width = 226.771800000000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'MUNIC'#205'PIO')
          ParentFont = False
        end
        object memTransportadorXMun: TfrxMemoView
          Left = 648.188976380000000000
          Top = 49.133858270000020000
          Width = 222.992270000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Transportador."XMun"]')
          ParentFont = False
          WordWrap = False
        end
        object QuadroTransportadorXEnder: TfrxMemoView
          Top = 41.685110160000020000
          Width = 648.188976380000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'ENDERE'#199'O')
          ParentFont = False
        end
        object memTransportadorXEnder: TfrxMemoView
          Top = 49.133858270000020000
          Width = 646.299630000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Transportador."XEnder"]')
          ParentFont = False
          WordWrap = False
        end
      end
      object Imposto: TfrxMasterData
        FillType = ftBrush
        Height = 70.031525350000000000
        Top = 778.583180000000000000
        Width = 1084.725110000000000000
        OnBeforePrint = 'ImpostoOnBeforePrint'
        DataSetName = 'CalculoImposto'
        RowCount = 1
        object memImpostosDesc: TfrxMemoView
          Top = 1.000000000000000000
          Width = 430.866420000000000000
          Height = 13.228344020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'C'#193'LCULO DO IMPOSTO')
          ParentFont = False
        end
        object QuadroImpostosVBC: TfrxMemoView
          Top = 13.338589999999950000
          Width = 188.976377950000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'BASE DE C'#193'LCULO DO ICMS')
          ParentFont = False
        end
        object memImpostosVBC: TfrxMemoView
          Top = 22.787330790000050000
          Width = 188.976377950000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VBC"]')
          ParentFont = False
          WordWrap = False
        end
        object QuadroImpostosVICMS: TfrxMemoView
          Left = 188.976377950000000000
          Top = 13.118119999999980000
          Width = 188.976377950000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'VALOR DO ICMS')
          ParentFont = False
        end
        object memImpostosVICMS: TfrxMemoView
          Left = 188.976377950000000000
          Top = 22.787330790000050000
          Width = 188.976377950000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VICMS"]')
          ParentFont = False
          WordWrap = False
        end
        object QuadroImpostosVBCST: TfrxMemoView
          Left = 377.952755910000000000
          Top = 13.228346460000010000
          Width = 188.976377950000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'BASE DE C'#193'LCULO DO ICMS SUBST.')
          ParentFont = False
        end
        object memImpostosVBCST: TfrxMemoView
          Left = 377.952755910000000000
          Top = 22.787330790000050000
          Width = 188.976377950000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VBCST"]')
          ParentFont = False
          WordWrap = False
        end
        object QuadroImpostosVST: TfrxMemoView
          Left = 566.929133860000000000
          Top = 13.118119999999980000
          Width = 151.181102360000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'VALOR DO ICMS SUBSTITUI'#199#195'O')
          ParentFont = False
        end
        object memImpostosVST: TfrxMemoView
          Left = 566.929133860000000000
          Top = 22.566860789999960000
          Width = 151.181102360000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VST"]')
          ParentFont = False
          WordWrap = False
        end
        object QuadroImpostosVProd: TfrxMemoView
          Left = 869.291338580000000000
          Top = 13.338589999999950000
          Width = 215.433070870000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'VALOR TOTAL DOS PRODUTOS')
          ParentFont = False
        end
        object memImpostosVProd: TfrxMemoView
          Left = 869.291338580000000000
          Top = 22.677165350000000000
          Width = 215.433070870000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VProd"]')
          ParentFont = False
          WordWrap = False
        end
        object QuadroImpostosVIPI: TfrxMemoView
          Left = 718.110236220000000000
          Top = 39.685039370000030000
          Width = 151.181102360000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'VALOR DO IPI')
          ParentFont = False
        end
        object memImpostosVIPI: TfrxMemoView
          Left = 718.110236220000000000
          Top = 47.244094489999960000
          Width = 151.181102360000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VIPI"]')
          ParentFont = False
          WordWrap = False
        end
        object QuadroImpostosVOutro: TfrxMemoView
          Left = 566.929133860000000000
          Top = 39.685039370000030000
          Width = 151.181102360000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'OUTRAS DESPESAS ACESS'#211'RIAS')
          ParentFont = False
        end
        object memImpostosVOutro: TfrxMemoView
          Left = 566.929133860000000000
          Top = 47.244094489999960000
          Width = 151.181102360000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VOutro"]')
          ParentFont = False
          WordWrap = False
        end
        object QuadroImpostosVDesc: TfrxMemoView
          Left = 377.952755910000000000
          Top = 39.685039370000030000
          Width = 188.976377950000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'DESCONTO')
          ParentFont = False
        end
        object memImpostosVDesc: TfrxMemoView
          Left = 377.952755910000000000
          Top = 47.244094489999960000
          Width = 188.976377950000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VDesc"]')
          ParentFont = False
          WordWrap = False
        end
        object QuadroImpostosVSeg: TfrxMemoView
          Left = 188.976377950000000000
          Top = 39.685039370000030000
          Width = 188.976377950000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'VALOR DO SEGURO')
          ParentFont = False
        end
        object memImpostosVSeg: TfrxMemoView
          Left = 188.976377950000000000
          Top = 47.244094489999960000
          Width = 188.976377950000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VSeg"]')
          ParentFont = False
          WordWrap = False
        end
        object QuadroImpostosVFrete: TfrxMemoView
          Top = 39.685039370000030000
          Width = 188.976377950000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'VALOR DO FRETE')
          ParentFont = False
        end
        object memImpostosVFrete: TfrxMemoView
          Top = 47.244094489999960000
          Width = 188.976377950000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VFrete"]')
          ParentFont = False
          WordWrap = False
        end
        object QuadroImpostosVNF: TfrxMemoView
          Left = 869.291338580000000000
          Top = 39.685039370000030000
          Width = 215.433070870000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Fill.BackColor = 15724527
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'VALOR TOTAL DA NOTA')
          ParentFont = False
        end
        object memImpostosVNF: TfrxMemoView
          Left = 869.291338580000000000
          Top = 47.244094489999960000
          Width = 215.433070870000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VNF"]')
          ParentFont = False
          WordWrap = False
        end
        object QuadroImpostosVTOTTRIB: TfrxMemoView
          Left = 718.110236220000000000
          Top = 13.338589999999950000
          Width = 151.181102360000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'V.APROX. TRIBUTOS [CalculoImposto."VTribFonte"]')
          ParentFont = False
        end
        object memImpostosVTOTTRIB: TfrxMemoView
          Left = 718.110236220000000000
          Top = 22.677165350000000000
          Width = 151.181102360000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VTOTTRIB"]')
          ParentFont = False
          WordWrap = False
        end
      end
      object ISSQN: TfrxChild
        FillType = ftBrush
        Height = 43.354342910000000000
        Top = 1322.835500000000000000
        Width = 1084.725110000000000000
        object memISSQNDesc: TfrxMemoView
          Width = 430.866420000000000000
          Height = 13.228344020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'C'#193'LCULO DO ISSQN')
          ParentFont = False
          VAlign = vaBottom
        end
        object QuadroISSQNIM: TfrxMemoView
          Top = 16.574830000000020000
          Width = 296.692989060000000000
          Height = 23.811021910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'INSCRI'#199#195'O MUNICIPAL')
          ParentFont = False
        end
        object memISSQNIM: TfrxMemoView
          Top = 26.023570789999890000
          Width = 296.692913385827000000
          Height = 13.984251970000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Emitente."IM"]')
          ParentFont = False
        end
        object QuadroISSQNVServ: TfrxMemoView
          Left = 296.692913390000000000
          Top = 16.574830000000020000
          Width = 262.677219060000000000
          Height = 23.811021910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'VALOR TOTAL DOS SERVI'#199'OS')
          ParentFont = False
        end
        object memISSQNVServ: TfrxMemoView
          Left = 296.692913390000000000
          Top = 26.023570789999890000
          Width = 262.677219060000000000
          Height = 13.984251970000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[ISSQN."VServ"]')
          ParentFont = False
        end
        object QuadroISSQNVBC: TfrxMemoView
          Left = 559.370078740000000000
          Top = 16.574830000000020000
          Width = 258.897689060000000000
          Height = 23.811021910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'BASE DE C'#193'LCULO DO ISSQN')
          ParentFont = False
        end
        object memISSQNVBC: TfrxMemoView
          Left = 559.370078740000000000
          Top = 26.023570789999890000
          Width = 258.897689060000000000
          Height = 13.984251970000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[ISSQN."VBC"]')
          ParentFont = False
        end
        object QuadroISSQNVISS: TfrxMemoView
          Left = 818.267716540000000000
          Top = 16.574830000000020000
          Width = 266.456749060000000000
          Height = 23.811021910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -5
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'VALOR TOTAL DO ISSQN')
          ParentFont = False
        end
        object memISSQNVISS: TfrxMemoView
          Left = 818.267716540000000000
          Top = 26.023570789999890000
          Width = 266.456692913386000000
          Height = 13.984251970000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[ISSQN."VISS"]')
          ParentFont = False
        end
      end
      object ContDadosAdicionais: TfrxMasterData
        FillType = ftBrush
        Height = 30.207317350000000000
        Top = 1636.536490000000000000
        Visible = False
        Width = 1084.725110000000000000
        RowCount = 1
        Stretched = True
        object QuadroContDadosAdicionais: TfrxMemoView
          Width = 1084.725110000000000000
          Height = 30.207317350000000000
          StretchMode = smMaxHeight
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'CONTINUACAO DAS INFORMA'#199#213'ES COMPLEMENTARES')
          ParentFont = False
        end
        object memContDadosAdicionais: TfrxMemoView
          Width = 1084.725110000000000000
          Height = 30.207317350000000000
          StretchMode = smMaxHeight
          ExpressionDelimiters = '[%,%]'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 3.000000000000000000
          GapY = 10.000000000000000000
          ParentFont = False
        end
      end
      object Volumes: TfrxMasterData
        FillType = ftBrush
        Height = 26.456692910000000000
        Top = 963.780150000000000000
        Width = 1084.725110000000000000
        DataSetName = 'Volumes'
        RowCount = 0
        object QuadroVolumeQVol: TfrxMemoView
          Top = 0.110282600000005000
          Width = 102.047244090000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HideZeros = True
          Memo.UTF8W = (
            'QUANTIDADE')
          ParentFont = False
        end
        object QuadroVolumePesoL: TfrxMemoView
          Left = 895.882058190000000000
          Top = 0.110282600000005000
          Width = 188.976385280000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'PESO L'#205'QUIDO')
          ParentFont = False
        end
        object memVolumeQVol: TfrxMemoView
          Left = 1.133858270000000000
          Top = 7.559023389999994000
          Width = 98.267716540000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          HideZeros = True
          Memo.UTF8W = (
            '[Volumes."QVol"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
          Formats = <
            item
            end
            item
            end>
        end
        object memVolumePesoL: TfrxMemoView
          Left = 896.881889760000000000
          Top = 7.559023389999994000
          Width = 185.196857720000000000
          Height = 17.007874020000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          HideZeros = True
          Memo.UTF8W = (
            '[Volumes."PesoL"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object QuadroVolumeEsp: TfrxMemoView
          Left = 102.047244090000000000
          Top = 0.110282600000005000
          Width = 207.874035280000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'ESP'#201'CIE')
          ParentFont = False
        end
        object QuadroVolumeMarca: TfrxMemoView
          Left = 310.094723330000000000
          Top = 0.110282600000005000
          Width = 207.874035280000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'MARCA')
          ParentFont = False
        end
        object QuadroVolumeNVol: TfrxMemoView
          Left = 517.795275590000000000
          Width = 188.976385280000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'NUMERA'#199#195'O')
          ParentFont = False
        end
        object QuadroVolumePesoB: TfrxMemoView
          Left = 706.669760000000000000
          Width = 188.976385280000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'PESO BRUTO')
          ParentFont = False
        end
        object memVolumePesoB: TfrxMemoView
          Left = 707.905511810000000000
          Top = 7.559023389999994000
          Width = 185.196857720000000000
          Height = 17.007874020000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          HideZeros = True
          Memo.UTF8W = (
            '[Volumes."PesoB"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object memVolumeNVol: TfrxMemoView
          Left = 518.795275590000000000
          Top = 7.559023389999994000
          Width = 185.196857720000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Volumes."NVol"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object memVolumeMarca: TfrxMemoView
          Left = 311.094723330000000000
          Top = 7.559023389999994000
          Width = 204.094507720000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Volumes."Marca"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object memVolumeEsp: TfrxMemoView
          Left = 103.181102360000000000
          Top = 7.559023389999994000
          Width = 204.094507720000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Volumes."Esp"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
      end
      object QuadroCanhotoEsquerdaDataRecebimento: TfrxMemoView
        Left = 30.015755350000000000
        Top = 2322.583738980000000000
        Width = 30.236220470000000000
        Height = 166.299227240000000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -5
        Font.Name = 'Times New Roman'
        Font.Style = []
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        Frame.Width = 0.500000000000000000
        GapY = 2.000000000000000000
        Memo.UTF8W = (
          'DATA DO RECEBIMENTO')
        ParentFont = False
        Rotation = 90
      end
      object LocalEntrega: TfrxMasterData
        FillType = ftBrush
        Height = 98.267716540000000000
        Top = 525.354670000000100000
        Width = 1084.725110000000000000
        DataSetName = 'LocalEntrega'
        RowCount = 0
        object quadroEntregaMemo06: TfrxMemoView
          Left = 982.677165350000000000
          Top = 43.464566929133870000
          Width = 102.047244090000000000
          Height = 26.456692913385800000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[LocalEntrega."CEP"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object MenlocalDeEnrega: TfrxMemoView
          Top = 3.779530000000022000
          Width = 430.866420000000000000
          Height = 13.228344020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'INFORMA'#199#213'ES DO LOCAL DE ENTREGA')
          ParentFont = False
          VAlign = vaBottom
        end
        object quadroEntregaNomeRazao: TfrxMemoView
          Left = 3.779527560000000000
          Top = 16.251968499999970000
          Width = 468.661720000000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'NOME / RAZ'#195'O SOCIAL')
          ParentFont = False
        end
        object quadroEntregaMemo01: TfrxMemoView
          ShiftMode = smWhenOverlapped
          Top = 17.007874020000030000
          Width = 831.495899450000000000
          Height = 26.456692913385800000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[LocalEntrega."CNPJ"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object quadroEntregaMemo02: TfrxMemoView
          ShiftMode = smWhenOverlapped
          Left = 831.496062990000000000
          Top = 17.007874020000030000
          Width = 151.181134090000000000
          Height = 26.456692913385800000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[LocalEntrega."CNPJ"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object quadroEntregaDocumento: TfrxMemoView
          Left = 833.385826770000000000
          Top = 16.251968499999970000
          Width = 98.267780000000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'CNPJ / CPF')
          ParentFont = False
        end
        object quadroEntregaMemo09: TfrxMemoView
          ShiftMode = smWhenOverlapped
          Left = 982.677165350000000000
          Top = 69.921259842519710000
          Width = 102.047244090000000000
          Height = 26.456692913385800000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[LocalEntrega."Fone"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object quadroEntregaMemo05: TfrxMemoView
          ShiftMode = smWhenOverlapped
          Left = 646.299212600000000000
          Top = 43.464566930000040000
          Width = 328.819000160000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[LocalEntrega."XBairro"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object quadroEntregaUf: TfrxMemoView
          Left = 942.992125984252000000
          Top = 69.165354330708740000
          Width = 30.236240000000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'UF')
          ParentFont = False
        end
        object quadroEntregaTelefone: TfrxMemoView
          Left = 984.566929130000000000
          Top = 69.165354330000010000
          Width = 79.370027480000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'TELEFONE / FAX')
          ParentFont = False
        end
        object quadroEntregaInscricao: TfrxMemoView
          Left = 982.677800000000000000
          Top = 16.251968499999970000
          Width = 98.267780000000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'INSCRI'#199#195'O ESTADUAL')
          ParentFont = False
        end
        object quadroEntregaEndereco: TfrxMemoView
          Left = 3.779527560000000000
          Top = 42.708661417322790000
          Width = 468.661720000000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'ENDERE'#199'O')
          ParentFont = False
        end
        object quadroEntregaBairro: TfrxMemoView
          Left = 648.188973940000000000
          Top = 42.708661420000000000
          Width = 241.889920000000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'BAIRRO / DISTRITO')
          ParentFont = False
        end
        object quadroEntregaCep: TfrxMemoView
          Left = 984.566929130000000000
          Top = 42.708661417322790000
          Width = 79.370027480000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'CEP')
          ParentFont = False
        end
        object quadroEntregaMunicipio: TfrxMemoView
          Left = 3.779527560000000000
          Top = 69.165354330708740000
          Width = 468.661720000000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'MUNIC'#205'PIO')
          ParentFont = False
        end
        object quadroEntregaMemo03: TfrxMemoView
          ShiftMode = smWhenOverlapped
          Left = 982.677165350000000000
          Top = 17.007874020000030000
          Width = 102.047244090000000000
          Height = 26.456692913385800000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[LocalEntrega."IE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object quadroEntregaMemo04: TfrxMemoView
          ShiftMode = smWhenOverlapped
          Top = 43.464566930000040000
          Width = 646.298929450000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[LocalEntrega."XLgr"] [LocalEntrega."Nro"] [LocalEntrega."XCpl"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end
            item
            end>
        end
        object quadroEntregaMemo07: TfrxMemoView
          ShiftMode = smWhenOverlapped
          Top = 69.921259839999950000
          Width = 941.102359760000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[LocalEntrega."XMun"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object quadroEntregaMemo08: TfrxMemoView
          ShiftMode = smWhenOverlapped
          Left = 941.102970000000000000
          Top = 69.921259842519710000
          Width = 40.818897640000000000
          Height = 26.456692913385800000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[LocalEntrega."UF"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object LocalRetirada: TfrxMasterData
        FillType = ftBrush
        Height = 98.267716540000000000
        Top = 404.409710000000000000
        Width = 1084.725110000000000000
        DataSetName = 'LocalRetirada'
        RowCount = 0
        object quadroRetiradaNomeRazao: TfrxMemoView
          Left = 3.779530000000000000
          Top = 16.251968499999970000
          Width = 468.661720000000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'NOME / RAZ'#195'O SOCIAL')
          ParentFont = False
        end
        object quadroRetiradaDocumento: TfrxMemoView
          Left = 833.385826770000000000
          Top = 16.251968499999970000
          Width = 98.267780000000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'CNPJ / CPF')
          ParentFont = False
        end
        object nemLocalRetirada: TfrxMemoView
          Top = 3.779530000000022000
          Width = 430.866420000000000000
          Height = 13.228344020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'INFORMA'#199#213'ES DO LOCAL DE RETIRADA')
          ParentFont = False
          VAlign = vaBottom
        end
        object quadroRetiradaMemo01: TfrxMemoView
          ShiftMode = smWhenOverlapped
          Top = 17.007874019999970000
          Width = 831.495899450000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[LocalRetirada."XNome"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object quadroRetiradainscricao: TfrxMemoView
          Left = 984.566929130000000000
          Top = 16.251968499999970000
          Width = 98.267780000000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'INSCRI'#199#195'O ESTADUAL')
          ParentFont = False
        end
        object quadroRetiradaMemo02: TfrxMemoView
          ShiftMode = smWhenOverlapped
          Left = 831.496062990000000000
          Top = 17.007874015747970000
          Width = 151.181134090000000000
          Height = 26.456692913385800000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[LocalRetirada."CNPJ"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object quadroRetiradaMemo03: TfrxMemoView
          ShiftMode = smWhenOverlapped
          Left = 982.677165350000000000
          Top = 17.007874019999970000
          Width = 102.047244090000000000
          Height = 26.456692913385800000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[LocalRetirada."IE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object quadroRetiradaMemo04: TfrxMemoView
          ShiftMode = smWhenOverlapped
          Top = 43.464566929999990000
          Width = 650.078740160000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            
              '[LocalRetirada."XLgr"] [LocalRetirada."Nro"] [LocalRetirada."XCp' +
              'l"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end
            item
            end
            item
            end
            item
            end
            item
            end
            item
            end
            item
            end
            item
            end>
        end
        object quadroRetiradaMemo07: TfrxMemoView
          ShiftMode = smWhenOverlapped
          Top = 69.921259842519710000
          Width = 941.102359760000000000
          Height = 26.456692913385800000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[LocalRetirada."XMun"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object quadroRetiradaEndereco: TfrxMemoView
          Left = 3.779527560000000000
          Top = 42.708661420000000000
          Width = 468.661720000000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'ENDERE'#199'O')
          ParentFont = False
        end
        object quadroRetiradaMunicipio: TfrxMemoView
          Left = 3.779527560000000000
          Top = 69.165354330000010000
          Width = 468.661720000000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'MUNIC'#205'PIO')
          ParentFont = False
        end
        object quadroRetiradaBairro: TfrxMemoView
          Left = 650.078740160000000000
          Top = 42.708661417322790000
          Width = 294.803340000000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'BAIRRO / DISTRITO')
          ParentFont = False
        end
        object quadroRetiradaCep: TfrxMemoView
          Left = 984.566929130000000000
          Top = 42.708661417322790000
          Width = 79.370027480000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'CEP')
          ParentFont = False
        end
        object quadroRetiradaMemo05: TfrxMemoView
          ShiftMode = smWhenOverlapped
          Left = 650.078740160000000000
          Top = 43.464566929999990000
          Width = 332.598530160000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[LocalRetirada."XBairro"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end
            item
            end>
        end
        object quadroRetiradaMemo09: TfrxMemoView
          ShiftMode = smWhenOverlapped
          Left = 982.677165350000000000
          Top = 69.921259842519710000
          Width = 102.047244090000000000
          Height = 26.456692913385800000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[LocalRetirada."Fone"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object quadroRetiradaMemo08: TfrxMemoView
          ShiftMode = smWhenOverlapped
          Left = 941.102362200000000000
          Top = 69.921259842519710000
          Width = 40.818897640000000000
          Height = 26.456692913385800000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[LocalRetirada."UF"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object quadroRetiradaUf: TfrxMemoView
          Left = 942.992125980000000000
          Top = 69.165354330708680000
          Width = 30.236240000000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'UF')
          ParentFont = False
        end
        object quadroRetiradaMemo06: TfrxMemoView
          ShiftMode = smWhenOverlapped
          Left = 982.677165350000000000
          Top = 43.464566929999990000
          Width = 102.047244090000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[LocalRetirada."CEP"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end
            item
            end>
        end
        object quadroRetiradaTelefone: TfrxMemoView
          Left = 980.787399130000000000
          Top = 69.165354330000010000
          Width = 79.370027480000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'TELEFONE / FAX')
          ParentFont = False
        end
      end
      object memCanhotoEsquerdaTexto: TfrxMemoView
        Left = 7.559060000000000000
        Top = 1861.481376770000000000
        Width = 22.677165350000000000
        Height = 627.401352680000000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -8
        Font.Name = 'Times New Roman'
        Font.Style = []
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        Frame.Width = 0.500000000000000000
        GapY = 2.000000000000000000
        HAlign = haBlock
        Memo.UTF8W = (
          
            'Recebemos de [Emitente."XNome"] os produtos e/ou servi'#231'os consta' +
            'ntes da Nota Fiscal Eletr'#244'nica indicada ao lado. '
          '[Parametros."ResumoCanhoto"]')
        ParentFont = False
        Rotation = 90
        WordWrap = False
      end
      object QuadroCanhotoEsquerdaAssinatura: TfrxMemoView
        Left = 30.236225350000000000
        Top = 1861.481450000000000000
        Width = 30.236220470000000000
        Height = 461.102125430000000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -5
        Font.Name = 'Times New Roman'
        Font.Style = []
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        Frame.Width = 0.500000000000000000
        GapY = 2.000000000000000000
        Memo.UTF8W = (
          'IDENTIFICA'#199#195'O E ASSINATURA DO RECEBEDOR')
        ParentFont = False
        Rotation = 90
      end
      object QuadroCanhotoEsquerdaNFe: TfrxMemoView
        Left = 7.559060000000000000
        Top = 1747.890850000000000000
        Width = 52.913385830000000000
        Height = 113.385826770000000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'Times New Roman'
        Font.Style = [fsBold]
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        Frame.Width = 0.500000000000000000
        GapY = 2.000000000000000000
        HAlign = haCenter
        Memo.UTF8W = (
          'NF-e'
          'N'#186' [Identificacao."NNF"]'
          'S'#233'rie [Identificacao."Serie" #n#000]')
        ParentFont = False
        Rotation = 90
      end
      object memCanhotoEsquerdaLinha: TfrxMemoView
        Left = 60.472440940000000000
        Top = 1747.213670000000000000
        Width = 11.338590000000000000
        Height = 740.787880000000000000
        Memo.UTF8W = (
          
            '----------------------------------------------------------------' +
            '----------------------------------------------------------------' +
            '-------------------------------------')
        Rotation = 90
      end
    end
    object PageDuplicatas: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 7.000000000000000000
      RightMargin = 7.000000000000000000
      TopMargin = 7.000000000000000000
      BottomMargin = 7.000000000000000000
      object DadosDuplicatas: TfrxMasterData
        FillType = ftBrush
        Height = 30.992138190000000000
        Top = 18.897650000000000000
        Width = 1069.606990000000000000
        Columns = 6
        ColumnWidth = 181.417322834646000000
        DataSetName = 'Duplicatas'
        RowCount = 0
        Stretched = True
        object memDuplicatasNumero: TfrxMemoView
          Align = baLeft
          Top = 13.228346460000000000
          Width = 68.031509730000000000
          Height = 12.094488190000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.100000000000000000
          GapX = 3.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[Duplicatas."NDup"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object memDuplicatasVencimento: TfrxMemoView
          Align = baLeft
          Left = 68.031509730000000000
          Top = 13.228346460000000000
          Width = 51.092023580000000000
          Height = 12.094488190000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.100000000000000000
          GapX = 3.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[Duplicatas."DVenc"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object memDuplicatasValor: TfrxMemoView
          Align = baLeft
          Left = 119.123533310000000000
          Top = 13.228346460000000000
          Width = 61.984257830000000000
          Height = 12.094488190000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.100000000000000000
          GapX = 3.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[Duplicatas."VDup" #n%2,2n]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object QuadroDuplicatasNumero: TfrxMemoView
          Align = baLeft
          Width = 68.031509730000000000
          Height = 12.130142160000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.100000000000000000
          GapX = 3.000000000000000000
          Memo.UTF8W = (
            'N'#250'mero')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object QuadroDuplicatasVencimento: TfrxMemoView
          Align = baLeft
          Left = 68.031509730000000000
          Width = 51.026627550000000000
          Height = 12.130142160000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          Frame.Width = 0.100000000000000000
          GapX = 3.000000000000000000
          Memo.UTF8W = (
            'Vencimento')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object QuadroDuplicatasValor: TfrxMemoView
          Align = baLeft
          Left = 119.058137280000000000
          Width = 61.984251970000000000
          Height = 12.130142160000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          Frame.Width = 0.100000000000000000
          GapX = 3.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            'Valor')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
    end
  end
  object fdqryLISTA_CUPONS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalEmitida
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_cupom.nfc_empresa,'
      '    tb_nota_fiscal_cupom.nfc_id, '
      '    tb_nota_fiscal_cupom.nfc_nota_fiscal,'
      '    tb_nota_fiscal_cupom.nfc_ecf,'
      '    tb_nota_fiscal_cupom.nfc_dt_venda,'
      '    tb_nota_fiscal_cupom.nfc_coo,'
      '    tb_ecf.ecf_numero_serie,   '
      '    tb_ecf.ecf_numero_cx,   '
      '    tb_ecf.ecf_descricao,'
      '    tb_cupom_fiscal.cfi_cliente,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cupom_fiscal.cfi_id,'
      '    tb_cupom_fiscal.cfi_valor_total'
      'from tb_nota_fiscal_cupom'
      
        '   left outer join tb_ecf on (tb_nota_fiscal_cupom.nfc_empresa =' +
        ' tb_ecf.ecf_empresa) and (tb_nota_fiscal_cupom.nfc_ecf = tb_ecf.' +
        'ecf_id)'
      
        '   left outer join tb_cupom_fiscal on (tb_nota_fiscal_cupom.nfc_' +
        'empresa = tb_cupom_fiscal.cfi_empresa) and (tb_nota_fiscal_cupom' +
        '.nfc_ecf = tb_cupom_fiscal.cfi_ecf) and (tb_nota_fiscal_cupom.nf' +
        'c_dt_venda = tb_cupom_fiscal.cfi_dt_emissao) and (tb_nota_fiscal' +
        '_cupom.nfc_coo = tb_cupom_fiscal.cfi_coo)'
      
        '   left outer join tb_cliente on (tb_cupom_fiscal.cfi_empresa = ' +
        'tb_cliente.cli_empresa) and (tb_cupom_fiscal.cfi_cliente = tb_cl' +
        'iente.cli_id)'
      'where '
      '   ('
      '      (tb_nota_fiscal_cupom.nfc_empresa = :nfc_empresa)'
      '   and '
      '      (tb_nota_fiscal_cupom.nfc_nota_fiscal = :nfc_nota_fiscal)'
      '   and'
      '      (tb_cupom_fiscal.cfi_situacao <> '#39'C'#39')'
      '   )'
      
        'order by tb_nota_fiscal_cupom.nfc_id desc, tb_cupom_fiscal.cfi_i' +
        'd')
    Left = 95
    Top = 257
    ParamData = <
      item
        Name = 'NFC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFC_NOTA_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CUPONSNFC_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'NFC_EMPRESA'
      Origin = 'NFC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CUPONSNFC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'NFC_ID'
      Origin = 'NFC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CUPONSNFC_NOTA_FISCAL: TIntegerField
      DisplayLabel = 'N'#186' Nota Fiscal'
      FieldName = 'NFC_NOTA_FISCAL'
      Origin = 'NFC_NOTA_FISCAL'
      Required = True
    end
    object fdqryLISTA_CUPONSNFC_ECF: TIntegerField
      DisplayLabel = 'N'#186' ECF'
      FieldName = 'NFC_ECF'
      Origin = 'NFC_ECF'
      Required = True
    end
    object fdqryLISTA_CUPONSNFC_DT_VENDA: TDateField
      Alignment = taCenter
      DisplayLabel = 'Data Venda'
      FieldName = 'NFC_DT_VENDA'
      Origin = 'NFC_DT_VENDA'
      Required = True
    end
    object fdqryLISTA_CUPONSNFC_COO: TStringField
      Alignment = taCenter
      DisplayLabel = 'N'#186' COO'
      FieldName = 'NFC_COO'
      Origin = 'NFC_COO'
      Size = 6
    end
    object fdqryLISTA_CUPONSECF_NUMERO_SERIE: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'N'#250'mero de S'#233'rie'
      FieldName = 'ECF_NUMERO_SERIE'
      Origin = 'ECF_NUMERO_SERIE'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryLISTA_CUPONSECF_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o ECF'
      FieldName = 'ECF_DESCRICAO'
      Origin = 'ECF_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_CUPONSCFI_CLIENTE: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'd. Cliente'
      FieldName = 'CFI_CLIENTE'
      Origin = 'CFI_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_CUPONSCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_CUPONSCFI_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Cupom'
      FieldName = 'CFI_VALOR_TOTAL'
      Origin = 'CFI_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CUPONSCFI_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CFI_ID'
      Origin = 'CFI_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_CUPONSECF_NUMERO_CX: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'N'#250'mero ECF'
      FieldName = 'ECF_NUMERO_CX'
      Origin = 'ECF_NUMERO_CX'
      ProviderFlags = []
      ReadOnly = True
      Size = 3
    end
  end
  object dsLISTA_CUPONS: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CUPONS
    Left = 95
    Top = 306
  end
  object fdqryLISTA_CUPONS_ITENS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalEmitida
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_cupom.nfc_nota_fiscal,'
      '    tb_cupom_fiscal.cfi_id,'
      '    tb_cupom_fiscal_item.cfii_sequencial,'
      '    tb_cupom_fiscal_item.cfii_produto,'
      '    tb_cupom_fiscal_item.cfii_produto_digitado,'
      '    tb_produto.prd_descricao,'
      '    tb_cupom_fiscal_item.cfii_unidade,'
      '    tb_cupom_fiscal_item.cfii_quantidade,'
      '    tb_cupom_fiscal_item.cfii_valor_unitario,'
      
        '    (coalesce((tb_cupom_fiscal_item.cfii_sub_total - tb_cupom_fi' +
        'scal_item.cfii_valor_total), 0) + coalesce(tb_cupom_fiscal_item.' +
        'cfii_desconto_rateado, 0)) as cfii_valor_desconto,'
      
        '    (coalesce(tb_cupom_fiscal_item.cfii_valor_acrescimo, 0) + co' +
        'alesce(tb_cupom_fiscal_item.cfii_acrescimo_rateado, 0)) as cfii_' +
        'valor_acrescimo,'
      '    tb_cupom_fiscal_item.cfii_valor_total,'
      '    tb_cupom_fiscal_item.cfii_tributacao'
      'from tb_nota_fiscal_cupom'
      
        '   left outer join tb_cupom_fiscal on (tb_nota_fiscal_cupom.nfc_' +
        'empresa = tb_cupom_fiscal.cfi_empresa) and (tb_nota_fiscal_cupom' +
        '.nfc_ecf = tb_cupom_fiscal.cfi_ecf) and (tb_nota_fiscal_cupom.nf' +
        'c_dt_venda = tb_cupom_fiscal.cfi_dt_emissao) and (tb_nota_fiscal' +
        '_cupom.nfc_coo = tb_cupom_fiscal.cfi_coo)'
      
        '   left outer join tb_cupom_fiscal_item on (tb_cupom_fiscal.cfi_' +
        'empresa = tb_cupom_fiscal_item.cfii_empresa) and (tb_cupom_fisca' +
        'l.cfi_id = tb_cupom_fiscal_item.cfii_cupom_fiscal)'
      
        '   left outer join tb_produto on (tb_cupom_fiscal_item.cfii_empr' +
        'esa = tb_produto.prd_empresa) and (tb_cupom_fiscal_item.cfii_pro' +
        'duto = tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_nota_fiscal_cupom.nfc_empresa = :nfc_empresa)'
      '   and '
      '      (tb_nota_fiscal_cupom.nfc_nota_fiscal = :nfc_nota_fiscal)'
      '   and'
      '      (tb_cupom_fiscal.cfi_situacao <> '#39'C'#39')'
      '   and'
      '      (tb_cupom_fiscal_item.cfii_situacao <> '#39'C'#39')'
      '   )'
      
        'order by tb_nota_fiscal_cupom.nfc_id desc, tb_cupom_fiscal.cfi_i' +
        'd, tb_cupom_fiscal_item.cfii_sequencial')
    Left = 260
    Top = 257
    ParamData = <
      item
        Name = 'NFC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFC_NOTA_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CUPONS_ITENSCFII_SEQUENCIAL: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'CFII_SEQUENCIAL'
      Origin = 'CFII_SEQUENCIAL'
    end
    object fdqryLISTA_CUPONS_ITENSCFII_PRODUTO_DIGITADO: TStringField
      Alignment = taRightJustify
      DisplayLabel = 'Produto'
      FieldName = 'CFII_PRODUTO_DIGITADO'
      Origin = 'CFII_PRODUTO_DIGITADO'
    end
    object fdqryLISTA_CUPONS_ITENSPRD_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o do Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_CUPONS_ITENSCFII_UNIDADE: TStringField
      Alignment = taCenter
      DisplayLabel = 'Unid.'
      DisplayWidth = 4
      FieldName = 'CFII_UNIDADE'
      Origin = 'CFII_UNIDADE'
      Size = 4
    end
    object fdqryLISTA_CUPONS_ITENSCFII_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'CFII_QUANTIDADE'
      Origin = 'CFII_QUANTIDADE'
      DisplayFormat = ',0.0000'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_CUPONS_ITENSCFII_VALOR_UNITARIO: TBCDField
      DisplayLabel = 'Unit'#225'rio'
      FieldName = 'CFII_VALOR_UNITARIO'
      Origin = 'CFII_VALOR_UNITARIO'
      DisplayFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_CUPONS_ITENSCFII_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'CFII_VALOR_DESCONTO'
      Origin = 'CFII_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CUPONS_ITENSCFII_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Acr'#233'sicmo'
      FieldName = 'CFII_VALOR_ACRESCIMO'
      Origin = 'CFII_VALOR_ACRESCIMO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CUPONS_ITENSCFII_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Cupom'
      FieldName = 'CFII_VALOR_TOTAL'
      Origin = 'CFII_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CUPONS_ITENSCFII_TRIBUTACAO: TStringField
      Alignment = taCenter
      DisplayLabel = 'Al'#237'q.'
      FieldName = 'CFII_TRIBUTACAO'
      Origin = 'CFII_TRIBUTACAO'
      Size = 5
    end
    object fdqryLISTA_CUPONS_ITENSNFC_NOTA_FISCAL: TIntegerField
      FieldName = 'NFC_NOTA_FISCAL'
      Origin = 'NFC_NOTA_FISCAL'
      Required = True
    end
    object fdqryLISTA_CUPONS_ITENSCFI_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CFI_ID'
      Origin = 'CFI_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_CUPONS_ITENSCFII_PRODUTO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CFII_PRODUTO'
      Origin = 'CFII_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object dsLISTA_CUPONS_ITENS: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CUPONS_ITENS
    Left = 260
    Top = 306
  end
  object fdqryPESQUISAR_CUPOM_FISCAL: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_cupom_fiscal.cfi_coo,'
      '    tb_cupom_fiscal.cfi_ecf,'
      '    tb_cupom_fiscal.cfi_dt_emissao,'
      '    tb_cupom_fiscal.cfi_valor_total,'
      '    tb_cupom_fiscal.cfi_situacao,'
      '    tb_cupom_fiscal.cfi_selecionado,'
      '    tb_cupom_fiscal.cfi_cliente,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_ecf.ecf_numero_serie,'
      '    tb_ecf.ecf_descricao'
      'from tb_cupom_fiscal'
      
        '   left outer join tb_cliente on (tb_cupom_fiscal.cfi_empresa = ' +
        'tb_cliente.cli_empresa) and (tb_cupom_fiscal.cfi_cliente = tb_cl' +
        'iente.cli_id)'
      
        '   left outer join tb_ecf on (tb_cupom_fiscal.cfi_empresa = tb_e' +
        'cf.ecf_empresa) and (tb_cupom_fiscal.cfi_ecf = tb_ecf.ecf_id)'
      'where '
      '   ('
      '      (tb_cupom_fiscal.cfi_empresa = :cfi_empresa)'
      '   )')
    Left = 432
    Top = 257
    ParamData = <
      item
        Name = 'CFI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISAR_CUPOM_FISCALCFI_COO: TStringField
      DisplayLabel = 'N'#186' COO'
      FieldName = 'CFI_COO'
      Origin = 'CFI_COO'
      Size = 6
    end
    object fdqryPESQUISAR_CUPOM_FISCALCFI_ECF: TIntegerField
      DisplayLabel = 'C'#243'd. ECF'
      FieldName = 'CFI_ECF'
      Origin = 'CFI_ECF'
    end
    object fdqryPESQUISAR_CUPOM_FISCALCFI_DT_EMISSAO: TDateField
      DisplayLabel = 'Data Venda'
      FieldName = 'CFI_DT_EMISSAO'
      Origin = 'CFI_DT_EMISSAO'
    end
    object fdqryPESQUISAR_CUPOM_FISCALCFI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Cupom'
      FieldName = 'CFI_VALOR_TOTAL'
      Origin = 'CFI_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISAR_CUPOM_FISCALCFI_CLIENTE: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CFI_CLIENTE'
      Origin = 'CFI_CLIENTE'
    end
    object fdqryPESQUISAR_CUPOM_FISCALCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryPESQUISAR_CUPOM_FISCALCFI_SITUACAO: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CFI_SITUACAO'
      Origin = 'CFI_SITUACAO'
      Size = 1
    end
    object fdqryPESQUISAR_CUPOM_FISCALCFI_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'CFI_SELECIONADO'
      Origin = 'CFI_SELECIONADO'
      Size = 1
    end
    object fdqryPESQUISAR_CUPOM_FISCALECF_NUMERO_SERIE: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'N'#250'mero de S'#233'rie'
      FieldName = 'ECF_NUMERO_SERIE'
      Origin = 'ECF_NUMERO_SERIE'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryPESQUISAR_CUPOM_FISCALECF_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'ECF_DESCRICAO'
      Origin = 'ECF_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
  end
  object dsPESQUISAR_CUPOM_FISCAL: TDataSource
    DataSet = fdqryPESQUISAR_CUPOM_FISCAL
    Left = 432
    Top = 306
  end
  object fdqryTB_NOTA_FISCAL_VENDA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalEmitida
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
      '    tb_nota_fiscal_nfe.nfe_sequencia_cce,'
      '    tb_nota_fiscal_nfe.nfe_xml,'
      '    tb_nota_fiscal_nfe.nfe_xml_canc,'
      '    tb_nota_fiscal_nfe.nfe_xml_cce'
      'from tb_nota_fiscal_nfe'
      'where '
      '   ('
      '      (tb_nota_fiscal_nfe.nfe_empresa = :nfe_empresa)'
      '   and '
      '      (tb_nota_fiscal_nfe.nfe_notafiscal = :nfe_nota_fiscal)'
      '   )')
    Left = 432
    Top = 354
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
    object IntegerField1: TIntegerField
      FieldName = 'NFE_EMPRESA'
      Origin = 'NFE_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object IntegerField2: TIntegerField
      FieldName = 'NFE_NOTAFISCAL'
      Origin = 'NFE_NOTAFISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object StringField1: TStringField
      FieldName = 'NFE_STATUS'
      Origin = 'NFE_STATUS'
      Size = 1
    end
    object StringField2: TStringField
      DisplayWidth = 44
      FieldName = 'NFE_CHAVE_ACESSO'
      Origin = 'NFE_CHAVE_ACESSO'
      EditMask = '#### #### #### #### #### #### #### #### #### #### ####;0'
      Size = 44
    end
    object StringField3: TStringField
      FieldName = 'NFE_PROTOCOLO_AUT'
      Origin = 'NFE_PROTOCOLO_AUT'
      Size = 50
    end
    object StringField4: TStringField
      FieldName = 'NFE_RECIBO'
      Origin = 'NFE_RECIBO'
      Size = 50
    end
    object IntegerField3: TIntegerField
      FieldName = 'NFE_COD_RETORNO'
      Origin = 'NFE_COD_RETORNO'
    end
    object StringField5: TStringField
      FieldName = 'NFE_MSG_RETORNO'
      Origin = 'NFE_MSG_RETORNO'
      Size = 200
    end
    object StringField6: TStringField
      FieldName = 'NFE_CAMINHO_PDF'
      Origin = 'NFE_CAMINHO_PDF'
      Size = 200
    end
    object StringField7: TStringField
      FieldName = 'NFE_CAMINHO_XML'
      Origin = 'NFE_CAMINHO_XML'
      Size = 200
    end
    object StringField8: TStringField
      FieldName = 'NFE_CAMINHO_XML_AUT'
      Origin = 'NFE_CAMINHO_XML_AUT'
      Size = 200
    end
    object StringField9: TStringField
      FieldName = 'NFE_CAMINHO_XML_CANC'
      Origin = 'NFE_CAMINHO_XML_CANC'
      Size = 200
    end
    object SQLTimeStampField1: TSQLTimeStampField
      FieldName = 'NFE_DATA_HORA_CANC'
      Origin = 'NFE_DATA_HORA_CANC'
    end
    object StringField10: TStringField
      FieldName = 'NFE_MOTIVO_CANCELAMENTO'
      Origin = 'NFE_MOTIVO_CANCELAMENTO'
      Size = 200
    end
    object IntegerField4: TIntegerField
      FieldName = 'NFE_USUARIO'
      Origin = 'NFE_USUARIO'
    end
    object StringField11: TStringField
      FieldName = 'NFE_PROTOCOLO_CANC'
      Origin = 'NFE_PROTOCOLO_CANC'
      Size = 50
    end
    object IntegerField5: TIntegerField
      FieldName = 'NFE_USUARIO_CANCEL'
      Origin = 'NFE_USUARIO_CANCEL'
    end
    object IntegerField6: TIntegerField
      FieldName = 'NFE_AMBIENTE'
      Origin = 'NFE_AMBIENTE'
    end
    object IntegerField7: TIntegerField
      FieldName = 'NFE_FORMA_EMISSAO'
      Origin = 'NFE_FORMA_EMISSAO'
    end
    object StringField12: TStringField
      FieldName = 'NFE_CAMINHO_XML_CCE'
      Origin = 'NFE_CAMINHO_XML_CCE'
      Size = 200
    end
    object SQLTimeStampField2: TSQLTimeStampField
      FieldName = 'NFE_DATA_HORA_CCE'
      Origin = 'NFE_DATA_HORA_CCE'
    end
    object StringField13: TStringField
      FieldName = 'NFE_PROTOCOLO_CCE'
      Origin = 'NFE_PROTOCOLO_CCE'
      Size = 50
    end
    object IntegerField8: TIntegerField
      FieldName = 'NFE_SEQUENCIA_CCE'
      Origin = 'NFE_SEQUENCIA_CCE'
    end
    object SQLTimeStampField3: TSQLTimeStampField
      FieldName = 'NFE_DATA_HORA_TRANS'
      Origin = 'NFE_DATA_HORA_TRANS'
    end
    object BlobField1: TBlobField
      DisplayLabel = 'XML'
      FieldName = 'NFE_XML'
      Origin = 'NFE_XML'
    end
    object BlobField2: TBlobField
      DisplayLabel = 'XML Cancelamento'
      FieldName = 'NFE_XML_CANC'
      Origin = 'NFE_XML_CANC'
    end
    object BlobField3: TBlobField
      DisplayLabel = 'XML CCe'
      FieldName = 'NFE_XML_CCE'
      Origin = 'NFE_XML_CCE'
    end
  end
  object dsTB_NOTA_FISCAL_VENDA: TDataSource
    DataSet = fdqryTB_NOTA_FISCAL_VENDA
    Left = 432
    Top = 403
  end
  object fdqryLISTA_NFCE_PGTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalEmitida
    SQL.Strings = (
      'select'
      '    tb_orcamento_parcela.orcp_valor,'
      '    tb_orcamento_parcela.orcp_especie_moeda,'
      '    tb_orcamento_parcela.orcp_forma_pagto_nfe,'
      '    tb_orcamento.orc_valor_troco'
      'from tb_pedido_venda'
      
        '   left outer join tb_orcamento on (tb_pedido_venda.pev_empresa ' +
        '= tb_orcamento.orc_empresa) and (tb_pedido_venda.pev_id_origem =' +
        ' tb_orcamento.orc_id)'
      
        '   left outer join tb_orcamento_parcela on (tb_orcamento.orc_emp' +
        'resa = tb_orcamento_parcela.orcp_empresa) and (tb_orcamento.orc_' +
        'id = tb_orcamento_parcela.orcp_orcamento)'
      'where'
      '   ('
      '      (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '   and '
      '      (tb_pedido_venda.pev_nota_fiscal = :pev_nota_fiscal)'
      '   and'
      '      (tb_pedido_venda.pev_origem = '#39'NFCE'#39')'
      ''
      '   )')
    Left = 600
    Top = 354
    ParamData = <
      item
        Name = 'PEV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PEV_NOTA_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_NFCE_PGTOORCP_VALOR: TBCDField
      FieldName = 'ORCP_VALOR'
      Origin = 'ORCP_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_PGTOORCP_ESPECIE_MOEDA: TStringField
      FieldName = 'ORCP_ESPECIE_MOEDA'
      Origin = 'ORCP_ESPECIE_MOEDA'
      FixedChar = True
      Size = 2
    end
    object fdqryLISTA_NFCE_PGTOORC_VALOR_TROCO: TBCDField
      FieldName = 'ORC_VALOR_TROCO'
      Origin = 'ORC_VALOR_TROCO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCE_PGTOORCP_FORMA_PAGTO_NFE: TStringField
      FieldName = 'ORCP_FORMA_PAGTO_NFE'
      Origin = 'ORCP_FORMA_PAGTO_NFE'
      Size = 2
    end
  end
  object dsLISTA_NFCE_PGTO: TDataSource
    DataSet = fdqryLISTA_NFCE_PGTO
    Left = 600
    Top = 403
  end
  object fdqryLISTA_DADOS_CONSUMIDOR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalEmitida
    SQL.Strings = (
      'select distinct'
      
        '    case tb_orcamento.orc_cliente_avulso when '#39'S'#39' then tb_orcame' +
        'nto.orc_cliente_nome'
      
        '                                                  else tb_client' +
        'e.cli_rsocial_nome'
      '    end as cli_rsocial_nome,'
      ''
      
        '    case tb_orcamento.orc_cliente_avulso when '#39'S'#39' then tb_orcame' +
        'nto.orc_cliente_cnpj_cpf'
      
        '                                                  else tb_client' +
        'e.cli_cnpj_cpf'
      '    end as cli_cnpj_cpf,'
      ''
      
        '    case tb_orcamento.orc_cliente_avulso when '#39'S'#39' then tb_orcame' +
        'nto.orc_cliente_ie_ci'
      
        '                                                  else tb_client' +
        'e.cli_ie_rg'
      '    end as cli_ie_rg,'
      ''
      
        '    case tb_orcamento.orc_cliente_avulso when '#39'S'#39' then tb_orcame' +
        'nto.orc_cliente_endereco'
      
        '                                                  else tb_client' +
        'e.cli_endereco'
      '    end as cli_endereco,'
      ''
      
        '    case tb_orcamento.orc_cliente_avulso when '#39'S'#39' then tb_orcame' +
        'nto.orc_cliente_numero'
      
        '                                                  else tb_client' +
        'e.cli_numero'
      '    end as cli_numero,'
      ''
      
        '    case tb_orcamento.orc_cliente_avulso when '#39'S'#39' then tb_orcame' +
        'nto.orc_cliente_bairro'
      
        '                                                  else tb_client' +
        'e.cli_bairro'
      '    end as cli_bairro,'
      ''
      '    case tb_orcamento.orc_cliente_avulso when '#39'S'#39' then '#39#39
      
        '                                                  else tb_client' +
        'e.cli_complemento'
      '    end as cli_complemento,'
      ''
      
        '    case tb_orcamento.orc_cliente_avulso when '#39'S'#39' then tb_cid_av' +
        'ulso.cid_codigo_municipio'
      
        '                                                  else tb_cidade' +
        '.cid_codigo_municipio'
      '    end as cid_codigo_municipio,'
      ''
      
        '    case tb_orcamento.orc_cliente_avulso when '#39'S'#39' then tb_cid_av' +
        'ulso.cid_nome'
      
        '                                                  else tb_cidade' +
        '.cid_nome'
      '    end as cid_nome,'
      ''
      
        '    case tb_orcamento.orc_cliente_avulso when '#39'S'#39' then tb_est_av' +
        'ulso.est_sigla'
      
        '                                                  else tb_estado' +
        '.est_sigla'
      '    end as est_sigla,'
      ''
      
        '    case tb_orcamento.orc_cliente_avulso when '#39'S'#39' then tb_orcame' +
        'nto.orc_cliente_cep'
      
        '                                                  else tb_client' +
        'e.cli_cep'
      '    end as cli_cep,'
      ''
      
        '    case tb_orcamento.orc_cliente_avulso when '#39'S'#39' then tb_orcame' +
        'nto.orc_cliente_tel'
      
        '                                                  else tb_client' +
        'e.cli_telefone'
      '    end as cli_telefone'
      'from tb_nota_fiscal'
      
        '   left outer join tb_pedido_venda on (tb_pedido_venda.pev_empre' +
        'sa = tb_nota_fiscal.nf_empresa) and (tb_pedido_venda.pev_nota_fi' +
        'scal = tb_nota_fiscal.nf_id) and (tb_pedido_venda.pev_origem = '#39 +
        'NFCE'#39')'
      
        '   left outer join tb_orcamento on (tb_pedido_venda.pev_empresa ' +
        '= tb_orcamento.orc_empresa) and (tb_pedido_venda.pev_id_origem =' +
        ' tb_orcamento.orc_id)'
      
        '   left outer join tb_cliente on (tb_orcamento.orc_empresa = tb_' +
        'cliente.cli_empresa) and (tb_orcamento.orc_cliente = tb_cliente.' +
        'cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_cidade tb_cid_avulso on (tb_orcamento.orc_' +
        'cliente_cod_cidade = tb_cid_avulso.cid_id)'
      
        '   left outer join tb_estado tb_est_avulso on (tb_cid_avulso.cid' +
        '_estado = tb_est_avulso.est_id)'
      'where'
      '   ('
      '      (tb_nota_fiscal.nf_empresa = :orc_empresa)'
      '   and'
      '      (tb_nota_fiscal.nf_id = :orc_nota)'
      '   and'
      '      (tb_nota_fiscal.nf_serie = :orc_serie)'
      '   and'
      '      (tb_nota_fiscal.nf_modelo = '#39'65'#39')'
      ''
      '   )')
    Left = 260
    Top = 354
    ParamData = <
      item
        Name = 'ORC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORC_NOTA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'ORC_SERIE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_DADOS_CONSUMIDORCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_DADOS_CONSUMIDORCLI_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_DADOS_CONSUMIDORCLI_IE_RG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_IE_RG'
      Origin = 'CLI_IE_RG'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_DADOS_CONSUMIDORCLI_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_DADOS_CONSUMIDORCLI_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_DADOS_CONSUMIDORCLI_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_DADOS_CONSUMIDORCLI_COMPLEMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_COMPLEMENTO'
      Origin = 'CLI_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_DADOS_CONSUMIDORCID_CODIGO_MUNICIPIO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_CODIGO_MUNICIPIO'
      Origin = 'CID_CODIGO_MUNICIPIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_DADOS_CONSUMIDORCID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_DADOS_CONSUMIDOREST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_DADOS_CONSUMIDORCLI_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_DADOS_CONSUMIDORCLI_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object dsLISTA_DADOS_CONSUMIDOR: TDataSource
    DataSet = fdqryLISTA_DADOS_CONSUMIDOR
    Left = 260
    Top = 403
  end
end
