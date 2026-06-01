object DMNotaFiscalEmitida: TDMNotaFiscalEmitida
  Height = 670
  Width = 1432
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
      '    tb_nota_fiscal.nf_pre_venda,'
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
      '    tb_nota_fiscal.nf_aliq_cred_icms,'
      '    tb_nota_fiscal.nf_valor_cred_icms,'
      '    tb_nota_fiscal_nfe.nfe_chave_acesso,'
      '    tb_nota_fiscal_nfe.nfe_cod_retorno,'
      '    tb_nota_fiscal_nfe.nfe_caminho_pdf,'
      '    tb_nota_fiscal_nfe.nfe_caminho_xml,'
      '    tb_nota_fiscal_nfe.nfe_xml,'
      '    tb_nota_fiscal_nfe.nfe_msg_retorno,'
      
        '    coalesce(tb_cliente.cli_id, tb_fornecedor.for_id) as nf_cod_' +
        'dest,'
      
        '    case when coalesce(tb_nota_fiscal.nf_cliente_avulso, '#39'N'#39') <>' +
        ' '#39'S'#39' then coalesce('#39'CLI: '#39'||tb_cliente.cli_rsocial_nome, '#39'FOR: '#39 +
        '||tb_fornecedor.for_rsocial_nome)'
      
        '                                                                ' +
        '     else '#39'CLI: '#39' || tb_nota_fiscal.nf_avulso_razao'
      '    end as nf_destinatario,'
      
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
      '    tb_nota_fiscal.nf_carga,'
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
        '= tb_nota_fiscal_nfe.nfe_notafiscal)   '
      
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
      '   )'
      'order by tb_nota_fiscal.nf_id desc')
    Left = 95
    Top = 70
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
    object fdqryLISTA_NOTA_FISCALNF_CARGA: TIntegerField
      DisplayLabel = 'Carga'
      FieldName = 'NF_CARGA'
      Origin = 'NF_CARGA'
    end
    object fdqryLISTA_NOTA_FISCALNFE_XML: TBlobField
      AutoGenerateValue = arDefault
      DisplayLabel = 'XML'
      FieldName = 'NFE_XML'
      Origin = 'NFE_XML'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCALNF_ALIQ_CRED_ICMS: TBCDField
      DisplayLabel = 'Aliq. Cr'#233'd. ICMS'
      FieldName = 'NF_ALIQ_CRED_ICMS'
      Origin = 'NF_ALIQ_CRED_ICMS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_CRED_ICMS: TBCDField
      DisplayLabel = 'Valor Cr'#233'd. ICMS'
      FieldName = 'NF_VALOR_CRED_ICMS'
      Origin = 'NF_VALOR_CRED_ICMS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNFE_COD_RETORNO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFE_COD_RETORNO'
      Origin = 'NFE_COD_RETORNO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCALNF_PRE_VENDA: TIntegerField
      DisplayLabel = 'Pr'#233'-Venda'
      FieldName = 'NF_PRE_VENDA'
      Origin = 'NF_PRE_VENDA'
    end
    object fdqryLISTA_NOTA_FISCALNFE_MSG_RETORNO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Retorno'
      FieldName = 'NFE_MSG_RETORNO'
      Origin = 'NFE_MSG_RETORNO'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryLISTA_NOTA_FISCALNFE_CHAVE_ACESSO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFE_CHAVE_ACESSO'
      Origin = 'NFE_CHAVE_ACESSO'
      ProviderFlags = []
      ReadOnly = True
      Size = 44
    end
  end
  object fdqryLISTA_NOTA_FISCAL_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalEmitida
    SQL.Strings = (
      'select'
      '    tb_nota_fiscal_item.nfi_descricao as prd_descricao,     '
      '    tb_nota_fiscal_item.*,'
      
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
      '    end as CST_CSOSN,'
      '    tb_ncm.ncm_status,'
      '    tb_pedido_venda.pev_cod_ped_cliente,'
      '    tb_produto.prd_codigo_anp,'
      '    tb_produto.prd_percentual_glp,'
      '    tb_produto.prd_percentual_gas_nacional,'
      '    tb_produto.prd_percentual_gas_importado,'
      '    tb_produto.prd_preco_kg_icms,'
      '    tb_produto.prd_kg_unid_glp,'
      '    tb_produto.prd_desc_prod_anp,'
      '    tb_prod_grupo.pgru_descricao,'
      '    tb_prod_marca.pmar_descricao,'
      '    tb_produto.prd_id,                                 '
      '    tb_produto.prd_un_venda,                           '
      '    tb_produto.prd_preco_venda,'
      '    tb_nota_fiscal.nf_pedido_venda'
      'from tb_nota_fiscal_item'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_em' +
        'presa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_' +
        'nota_fiscal = tb_nota_fiscal.nf_id)'
      
        '   left outer join tb_pedido_venda on (tb_nota_fiscal.nf_empresa' +
        ' = tb_pedido_venda.pev_empresa) and (tb_nota_fiscal.nf_pedido_ve' +
        'nda = tb_pedido_venda.pev_id)'
      
        '   left outer join tb_produto on (tb_nota_fiscal_item.nfi_empres' +
        'a = tb_produto.prd_empresa) and (tb_nota_fiscal_item.nfi_produto' +
        ' = tb_produto.prd_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_empresa = tb' +
        '_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_ma' +
        'rca.pmar_id)'
      
        '   left outer join tb_prod_grupo on (tb_produto.prd_empresa = tb' +
        '_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_gr' +
        'upo.pgru_id)'
      
        '   left outer join tb_ncm on (tb_nota_fiscal_item.nfi_ncm = tb_n' +
        'cm.ncm_codigo)'
      'where '
      '   ('
      '      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)'
      '   and '
      '      (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal)'
      '   )'
      '  order by tb_nota_fiscal_item.nfi_sequencia')
    Left = 95
    Top = 167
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
      DisplayFormat = ',0.0000####'
      EditFormat = ',0.0000####'
      Precision = 18
      Size = 6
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
      DisplayLabel = 'Valor Seguro'
      FieldName = 'NFI_VALOR_SEGURO'
      Origin = 'NFI_VALOR_SEGURO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_FRETE: TBCDField
      DisplayLabel = 'Valor Frete'
      FieldName = 'NFI_VALOR_FRETE'
      Origin = 'NFI_VALOR_FRETE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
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
      DisplayLabel = 'Cr'#233'd. ICMS'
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
      DisplayLabel = 'PIS (%)'
      FieldName = 'NFI_PIS_ALIQ'
      Origin = 'NFI_PIS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PIS_VALOR: TBCDField
      DisplayLabel = 'Valor PIS'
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
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CONFINS_ALIQ: TBCDField
      DisplayLabel = 'COFINS (%)'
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
      DisplayLabel = 'Qtde Mov. Estoque'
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
      DisplayLabel = 'Qtde Conv.'
      FieldName = 'NFI_QTDE_CONVERSAO'
      Origin = 'NFI_QTDE_CONVERSAO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_MVA: TBCDField
      DisplayLabel = 'MVA(%)'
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
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_BC_II: TBCDField
      DisplayLabel = 'BC II'
      FieldName = 'NFI_BC_II'
      Origin = 'NFI_BC_II'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_II: TBCDField
      DisplayLabel = 'Valor II'
      FieldName = 'NFI_VALOR_II'
      Origin = 'NFI_VALOR_II'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_IOF: TBCDField
      DisplayLabel = 'Valor IOF'
      FieldName = 'NFI_VALOR_IOF'
      Origin = 'NFI_VALOR_IOF'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ALIQ_II: TBCDField
      DisplayLabel = 'Aliq. II'
      FieldName = 'NFI_ALIQ_II'
      Origin = 'NFI_ALIQ_II'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_DESP_ADUANEIRAS: TBCDField
      DisplayLabel = 'Desp. Aduaneiras'
      FieldName = 'NFI_DESP_ADUANEIRAS'
      Origin = 'NFI_DESP_ADUANEIRAS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_BC: TBCDField
      DisplayLabel = 'IPI BC'
      FieldName = 'NFI_IPI_BC'
      Origin = 'NFI_IPI_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CODIGO_FCI: TStringField
      DisplayLabel = 'C'#243'digo FCI'
      FieldName = 'NFI_CODIGO_FCI'
      Origin = 'NFI_CODIGO_FCI'
      Size = 50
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
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_MOT_DESON: TIntegerField
      DisplayLabel = 'Motivo Desonera'#231#227'o'
      FieldName = 'NFI_MOT_DESON'
      Origin = 'NFI_MOT_DESON'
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
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_DIF_ALIQ: TBCDField
      DisplayLabel = 'Diferimento(%)'
      FieldName = 'NFI_ICMS_DIF_ALIQ'
      Origin = 'NFI_ICMS_DIF_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_OP: TBCDField
      DisplayLabel = 'Valor Icms Opera'#231#227'o'
      FieldName = 'NFI_ICMS_VALOR_OP'
      Origin = 'NFI_ICMS_VALOR_OP'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_DIF_VALOR: TBCDField
      DisplayLabel = 'Valor Icms Diferido'
      FieldName = 'NFI_ICMS_DIF_VALOR'
      Origin = 'NFI_ICMS_DIF_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CONTEUDO_IMPORTACAO: TBCDField
      DisplayLabel = 'CI (%)'
      FieldName = 'NFI_CONTEUDO_IMPORTACAO'
      Origin = 'NFI_CONTEUDO_IMPORTACAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'NFI_STATUS'
      Origin = 'NFI_STATUS'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PRODUTO_DIGITADO: TStringField
      DisplayLabel = 'C'#243'd. Digitado'
      FieldName = 'NFI_PRODUTO_DIGITADO'
      Origin = 'NFI_PRODUTO_DIGITADO'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNCM_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NCM_STATUS'
      Origin = 'NCM_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO_RATEADO: TBCDField
      FieldName = 'NFI_VALOR_DESCONTO_RATEADO'
      Origin = 'NFI_VALOR_DESCONTO_RATEADO'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS_RATEADO: TBCDField
      FieldName = 'NFI_VALOR_DESPESAS_RATEADO'
      Origin = 'NFI_VALOR_DESPESAS_RATEADO'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CUSTO: TBCDField
      FieldName = 'NFI_CUSTO'
      Origin = 'NFI_CUSTO'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMPEV_COD_PED_CLIENTE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_COD_PED_CLIENTE'
      Origin = 'PEV_COD_PED_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMPRD_CODIGO_ANP: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_CODIGO_ANP'
      Origin = 'PRD_CODIGO_ANP'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMPRD_PERCENTUAL_GLP: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PERCENTUAL_GLP'
      Origin = 'PRD_PERCENTUAL_GLP'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMPRD_PERCENTUAL_GAS_NACIONAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PERCENTUAL_GAS_NACIONAL'
      Origin = 'PRD_PERCENTUAL_GAS_NACIONAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMPRD_PERCENTUAL_GAS_IMPORTADO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PERCENTUAL_GAS_IMPORTADO'
      Origin = 'PRD_PERCENTUAL_GAS_IMPORTADO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMPRD_PRECO_KG_ICMS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PRECO_KG_ICMS'
      Origin = 'PRD_PRECO_KG_ICMS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMPRD_KG_UNID_GLP: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_KG_UNID_GLP'
      Origin = 'PRD_KG_UNID_GLP'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMPRD_DESC_PROD_ANP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESC_PROD_ANP'
      Origin = 'PRD_DESC_PROD_ANP'
      ProviderFlags = []
      ReadOnly = True
      Size = 255
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PEDIDO: TStringField
      FieldName = 'NFI_PEDIDO'
      Origin = 'NFI_PEDIDO'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PEDIDO_ITEM: TIntegerField
      FieldName = 'NFI_PEDIDO_ITEM'
      Origin = 'NFI_PEDIDO_ITEM'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_BC_IRRF: TBCDField
      DisplayLabel = 'Base IRRF'
      FieldName = 'NFI_VALOR_BC_IRRF'
      Origin = 'NFI_VALOR_BC_IRRF'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_IRRF: TBCDField
      DisplayLabel = 'Vlr IRRF'
      FieldName = 'NFI_VALOR_IRRF'
      Origin = 'NFI_VALOR_IRRF'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ALIQ_IRRF: TBCDField
      FieldName = 'NFI_ALIQ_IRRF'
      Origin = 'NFI_ALIQ_IRRF'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_DEV_PERC: TBCDField
      FieldName = 'NFI_DEV_PERC'
      Origin = 'NFI_DEV_PERC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_DEV_VALOR_IPI: TBCDField
      FieldName = 'NFI_DEV_VALOR_IPI'
      Origin = 'NFI_DEV_VALOR_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMPGRU_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Grupo'
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMPMAR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Marca'
      FieldName = 'PMAR_DESCRICAO'
      Origin = 'PMAR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_MOD_BC: TIntegerField
      FieldName = 'NFI_ICMS_ST_MOD_BC'
      Origin = 'NFI_ICMS_ST_MOD_BC'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMPRD_PRECO_VENDA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMPRD_UN_VENDA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      ProviderFlags = []
      ReadOnly = True
      Size = 4
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_QTDE_GONDOLA: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'NFI_QTDE_GONDOLA'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMPRD_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNF_PEDIDO_VENDA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_PEDIDO_VENDA'
      Origin = 'NF_PEDIDO_VENDA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CALCULA_IMPOSTO: TStringField
      FieldName = 'NFI_CALCULA_IMPOSTO'
      Origin = 'NFI_CALCULA_IMPOSTO'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CONFINS_NAT_REC: TStringField
      FieldName = 'NFI_CONFINS_NAT_REC'
      Origin = 'NFI_CONFINS_NAT_REC'
      Size = 3
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PIS_NAT_REC: TStringField
      FieldName = 'NFI_PIS_NAT_REC'
      Origin = 'NFI_PIS_NAT_REC'
      Size = 3
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_SELECIONADO: TStringField
      FieldName = 'NFI_SELECIONADO'
      Origin = 'NFI_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_DEV_TOTAL: TBCDField
      FieldName = 'NFI_DEV_TOTAL'
      Origin = 'NFI_DEV_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_INF_ADICIONAIS: TStringField
      FieldName = 'NFI_INF_ADICIONAIS'
      Origin = 'NFI_INF_ADICIONAIS'
      Size = 500
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_MEDICAMENTO: TStringField
      FieldName = 'NFI_MEDICAMENTO'
      Origin = 'NFI_MEDICAMENTO'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PRECO_MAX_CONSUMIDOR: TBCDField
      FieldName = 'NFI_PRECO_MAX_CONSUMIDOR'
      Origin = 'NFI_PRECO_MAX_CONSUMIDOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CODIGO_ANVISA: TStringField
      FieldName = 'NFI_CODIGO_ANVISA'
      Origin = 'NFI_CODIGO_ANVISA'
      Size = 15
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_NUMERO_LOTE: TStringField
      FieldName = 'NFI_NUMERO_LOTE'
      Origin = 'NFI_NUMERO_LOTE'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_DT_FABRICACAO: TDateField
      FieldName = 'NFI_DT_FABRICACAO'
      Origin = 'NFI_DT_FABRICACAO'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_DT_VALIDADE: TDateField
      FieldName = 'NFI_DT_VALIDADE'
      Origin = 'NFI_DT_VALIDADE'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_COD_AGREGACAO: TIntegerField
      FieldName = 'NFI_COD_AGREGACAO'
      Origin = 'NFI_COD_AGREGACAO'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_QUANTIDADE_LOTE: TBCDField
      FieldName = 'NFI_QUANTIDADE_LOTE'
      Origin = 'NFI_QUANTIDADE_LOTE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_FRETE_RAT: TBCDField
      FieldName = 'NFI_VALOR_FRETE_RAT'
      Origin = 'NFI_VALOR_FRETE_RAT'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC_FIXO: TBCDField
      FieldName = 'NFI_ICMS_ST_BC_FIXO'
      Origin = 'NFI_ICMS_ST_BC_FIXO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_RET: TStringField
      FieldName = 'NFI_RET'
      Origin = 'NFI_RET'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_QTDE_TRIB: TFMTBCDField
      FieldName = 'NFI_QTDE_TRIB'
      Origin = 'NFI_QTDE_TRIB'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_QTDE_TRIB_UN: TFMTBCDField
      FieldName = 'NFI_QTDE_TRIB_UN'
      Origin = 'NFI_QTDE_TRIB_UN'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_UNIT_TRIB: TFMTBCDField
      FieldName = 'NFI_VALOR_UNIT_TRIB'
      Origin = 'NFI_VALOR_UNIT_TRIB'
      Precision = 18
      Size = 10
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_UNIDADE_TRIB: TStringField
      FieldName = 'NFI_UNIDADE_TRIB'
      Origin = 'NFI_UNIDADE_TRIB'
      Size = 6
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
    Left = 258
    Top = 167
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
      DisplayFormat = ',0.0000##'
      EditFormat = ',0.0000##'
      Precision = 18
      Size = 6
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO: TFMTBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'NFI_VALOR_UNITARIO'
      Origin = 'NFI_VALOR_UNITARIO'
      DisplayFormat = ',0.0000######'
      EditFormat = ',0.0000######'
      Precision = 18
      Size = 10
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
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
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
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_DIF_ALIQ: TBCDField
      DisplayLabel = 'Diferimento(%)'
      FieldName = 'NFI_ICMS_DIF_ALIQ'
      Origin = 'NFI_ICMS_DIF_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_OP: TBCDField
      DisplayLabel = 'Valor Icms Opera'#231#227'o'
      FieldName = 'NFI_ICMS_VALOR_OP'
      Origin = 'NFI_ICMS_VALOR_OP'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_DIF_VALOR: TBCDField
      DisplayLabel = 'Valor Icms Diferido'
      FieldName = 'NFI_ICMS_DIF_VALOR'
      Origin = 'NFI_ICMS_DIF_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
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
    object fdqryTB_NOTA_FISCAL_ITEMNFI_CONTEUDO_IMPORTACAO: TBCDField
      DisplayLabel = 'CI (%)'
      FieldName = 'NFI_CONTEUDO_IMPORTACAO'
      Origin = 'NFI_CONTEUDO_IMPORTACAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_SELECIONADO: TStringField
      FieldName = 'NFI_SELECIONADO'
      Origin = 'NFI_SELECIONADO'
      Size = 1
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
      DisplayLabel = 'Valor ICMS Desonerado'
      FieldName = 'NFI_ICMS_DESON_VALOR'
      Origin = 'NFI_ICMS_DESON_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_COD_BENEF: TStringField
      DisplayLabel = 'C'#243'digo Beneficio Fiscal'
      FieldName = 'NFI_COD_BENEF'
      Origin = 'NFI_COD_BENEF'
      Size = 10
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_MOT_DESON: TIntegerField
      DisplayLabel = 'Motivo Desonera'#231#227'o'
      FieldName = 'NFI_MOT_DESON'
      Origin = 'NFI_MOT_DESON'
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
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_FRETE_RAT: TBCDField
      FieldName = 'NFI_VALOR_FRETE_RAT'
      Origin = 'NFI_VALOR_FRETE_RAT'
      Precision = 18
      Size = 2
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
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_BC_IRRF: TBCDField
      FieldName = 'NFI_VALOR_BC_IRRF'
      Origin = 'NFI_VALOR_BC_IRRF'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ALIQ_IRRF: TBCDField
      FieldName = 'NFI_ALIQ_IRRF'
      Origin = 'NFI_ALIQ_IRRF'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_IRRF: TBCDField
      FieldName = 'NFI_VALOR_IRRF'
      Origin = 'NFI_VALOR_IRRF'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_MOD_BC: TIntegerField
      FieldName = 'NFI_ICMS_ST_MOD_BC'
      Origin = 'NFI_ICMS_ST_MOD_BC'
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC_FIXO: TBCDField
      FieldName = 'NFI_ICMS_ST_BC_FIXO'
      Origin = 'NFI_ICMS_ST_BC_FIXO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_RET: TStringField
      FieldName = 'NFI_RET'
      Origin = 'NFI_RET'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_TRIB: TFMTBCDField
      FieldName = 'NFI_QTDE_TRIB'
      Origin = 'NFI_QTDE_TRIB'
      Precision = 18
      Size = 6
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_TRIB_UN: TFMTBCDField
      FieldName = 'NFI_QTDE_TRIB_UN'
      Origin = 'NFI_QTDE_TRIB_UN'
      Precision = 18
      Size = 6
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNIT_TRIB: TFMTBCDField
      FieldName = 'NFI_VALOR_UNIT_TRIB'
      Origin = 'NFI_VALOR_UNIT_TRIB'
      Precision = 18
      Size = 10
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_UNIDADE_TRIB: TStringField
      FieldName = 'NFI_UNIDADE_TRIB'
      Origin = 'NFI_UNIDADE_TRIB'
      Size = 6
    end
  end
  object dsLISTA_NOTA_FISCAL: TDataSource
    DataSet = fdqryLISTA_NOTA_FISCAL
    Left = 95
    Top = 118
  end
  object dsTB_NOTA_FISCAL: TDataSource
    DataSet = fdqryTB_NOTA_FISCAL
    Left = 258
    Top = 118
  end
  object dsLISTA_NOTA_FISCAL_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_NOTA_FISCAL_ITEM
    Left = 95
    Top = 215
  end
  object dsTB_NOTA_FISCAL_ITEM: TDataSource
    DataSet = fdqryTB_NOTA_FISCAL_ITEM
    Left = 258
    Top = 215
  end
  object dsTB_NOTA_FISCAL_NFE: TDataSource
    DataSet = fdqryTB_NOTA_FISCAL_NFE
    Left = 432
    Top = 118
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
    Top = 70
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
    object fdqryTB_NOTA_FISCAL_NFENFE_XML_CCE: TBlobField
      DisplayLabel = 'Xml CCe'
      FieldName = 'NFE_XML_CCE'
      Origin = 'NFE_XML_CCE'
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_CNF: TIntegerField
      DisplayLabel = 'cNF'
      FieldName = 'NFE_CNF'
      Origin = 'NFE_CNF'
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_LOG: TBlobField
      FieldName = 'NFE_LOG'
      Origin = 'NFE_LOG'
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
    Top = 70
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
      '    tb_recebimento.rec_dt_emissao,'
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
      '      ('
      '          (tb_recebimento.rec_nota_fiscal = :rec_nota_fiscal)'
      '        or'
      '          ('
      '            (tb_recebimento.rec_nota_fiscal is null)'
      '          and'
      '            (tb_recebimento.rec_origem = :origem)'
      '          and'
      '            (tb_recebimento.rec_id_origem = :id_origem)'
      '          and'
      '            (tb_recebimento.rec_status <> '#39'CN'#39')'
      '           )'
      '       )'
      '   and '
      '      (tb_recebimento.rec_sistema = '#39'S'#39')'
      '   )'
      'order by tb_recebimento.rec_id')
    Left = 776
    Top = 70
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REC_NOTA_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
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
      Alignment = taCenter
      DisplayLabel = 'Status'
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO: TDateField
      Alignment = taCenter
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
      DisplayLabel = 'Forma Pagto NF-e 4.0'
      FieldName = 'FPG_FORMA_PAGTO_NFE'
      Origin = 'FPG_FORMA_PAGTO_NFE'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_DT_EMISSAO: TDateField
      Alignment = taCenter
      DisplayLabel = 'Emiss'#227'o'
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
    end
  end
  object dsLISTA_CHEQUE_RECEBIDO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CHEQUE_RECEBIDO
    Left = 600
    Top = 118
  end
  object dsLISTA_RECEBIMENTO: TDataSource
    DataSet = fdqryLISTA_RECEBIMENTO
    Left = 776
    Top = 118
  end
  object fdqryLISTA_NOTA_FISCAL_NFE_INUT: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalEmitida
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_nfe_inut.nfein_empresa,'
      
        '    coalesce(tb_nota_fiscal_nfe_inut.nfein_status, '#39'T'#39') as nfein' +
        '_status,'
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
    Top = 167
    ParamData = <
      item
        Name = 'NFEIN_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFEIN_MODELO'
        DataType = ftString
        ParamType = ptInput
        Size = 2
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
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_STATUS: TStringField
      Alignment = taCenter
      DisplayLabel = 'Status'
      FieldName = 'NFEIN_STATUS'
      Origin = 'NFEIN_STATUS'
      Size = 1
    end
  end
  object dsLISTA_NOTA_FISCAL_NFE_INUT: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_NOTA_FISCAL_NFE_INUT
    Left = 432
    Top = 215
  end
  object fdqryRel_Nota_Fiscal: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalEmitida
    SQL.Strings = (
      'select '
      '    case tb_nota_fiscal.nf_status when '#39'D'#39' then '#39'DIGITADA'#39
      '                                  when '#39'G'#39' then '#39'GERADA'#39
      '                                  when '#39'A'#39' then '#39'ASSINADA'#39
      '                                  when '#39'V'#39' then '#39'VALIDADA'#39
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
      '    tb_nota_fiscal.nf_finalidade,'
      
        '    case when tb_nota_fiscal.nf_cliente > 0 then est_cli.est_sig' +
        'la'
      
        '         when tb_nota_fiscal.nf_fornecedor > 0 then est_for.est_' +
        'sigla'
      '    end as nf_uf,'
      
        '    coalesce('#39#39'||tb_nota_fiscal.nf_cliente||'#39' - '#39'||tb_cliente.cl' +
        'i_rsocial_nome, '#39#39'||tb_nota_fiscal.nf_fornecedor||'#39' - '#39'||tb_forn' +
        'ecedor.for_rsocial_nome) as nf_destinatario,'
      
        '    sum(coalesce(tb_nota_fiscal_item.nfi_valor_sub_total,0)) as ' +
        'nf_valor_produtos,'
      
        '    sum(coalesce(tb_nota_fiscal_item.nfi_valor_desconto, 0)  + c' +
        'oalesce(tb_nota_fiscal_item.nfi_valor_desconto_rateado, 0)) as n' +
        'f_valor_desconto,'
      
        '    sum(coalesce(tb_nota_fiscal_item.nfi_valor_despesas, 0)) as ' +
        'nf_valor_despesas,'
      
        '    sum(coalesce(tb_nota_fiscal_item.nfi_valor_total ,0)) as nf_' +
        'valor_total,'
      
        '    sum(coalesce(tb_nota_fiscal_item.nfi_icms_bc ,0)) as nf_valo' +
        'r_bc_icms,'
      
        '    sum(coalesce(tb_nota_fiscal_item.nfi_icms_valor ,0)) as nf_v' +
        'alor_icms,'
      
        '    sum(coalesce(tb_nota_fiscal_item.nfi_icms_st_bc ,0)) as nf_v' +
        'alor_bc_st,'
      
        '    sum(coalesce(tb_nota_fiscal_item.nfi_icms_st_valor ,0)) as n' +
        'f_valor_st,'
      
        '    sum(coalesce(tb_nota_fiscal_item.nfi_ipi_valor ,0)) as nf_va' +
        'lor_ipi,'
      
        '    sum(coalesce(tb_nota_fiscal_item.nfi_valor_frete ,0)) as nfi' +
        '_valor_frete'
      'from tb_nota_fiscal_item'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal.nf_empresa ' +
        '= tb_nota_fiscal_item.nfi_empresa) and (tb_nota_fiscal.nf_id = t' +
        'b_nota_fiscal_item.nfi_nota_fiscal)'
      
        '   left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb' +
        '_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_client' +
        'e.cli_id)'
      
        '   left outer join tb_fornecedor on (tb_nota_fiscal.nf_empresa =' +
        ' tb_fornecedor.for_empresa) and (tb_nota_fiscal.nf_fornecedor = ' +
        'tb_fornecedor.for_id)   '
      
        '   /*left outer join tb_natureza_operacao on (tb_nota_fiscal_ite' +
        'm.nfi_empresa = tb_natureza_operacao.nop_empresa) and (tb_nota_f' +
        'iscal_item.nfi_cfop = tb_natureza_operacao.nop_cfop)*/'
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_em' +
        'presa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf' +
        '_natureza_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_cidade cid_cli on (tb_cliente.cli_cidade =' +
        ' cid_cli.cid_id)'
      
        '   left outer join tb_estado est_cli on (cid_cli.cid_estado = es' +
        't_cli.est_id)'
      
        '   left outer join tb_cidade cid_for on (tb_fornecedor.for_cidad' +
        'e = cid_for.cid_id)'
      
        '   left outer join tb_estado est_for on (cid_for.cid_estado = es' +
        't_for.est_id)'
      ''
      'where '
      '   ('
      '      (tb_nota_fiscal_item.nfi_empresa = :nf_empresa)      '
      '   )'
      ''
      ' group by 1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17'
      
        ' order by nf_tipo_nota, tb_nota_fiscal.nf_dt_lancamento, tb_nota' +
        '_fiscal.nf_data_saida')
    Left = 960
    Top = 70
    ParamData = <
      item
        Name = 'NF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryRel_Nota_FiscalNF_DESCRICAO_STATUS: TStringField
      FieldName = 'NF_DESCRICAO_STATUS'
      Origin = 'NF_DESCRICAO_STATUS'
      FixedChar = True
      Size = 15
    end
    object fdqryRel_Nota_FiscalNF_TIPO_NOTA: TStringField
      FieldName = 'NF_TIPO_NOTA'
      Origin = 'NF_TIPO_NOTA'
      FixedChar = True
      Size = 8
    end
    object fdqryRel_Nota_FiscalNF_ID: TIntegerField
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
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
      FieldName = 'NOP_DESTINATARIO_REMETENTE'
      Origin = 'NOP_DESTINATARIO_REMETENTE'
      Size = 1
    end
    object fdqryRel_Nota_FiscalNOP_EMITIR_RECEBER: TStringField
      FieldName = 'NOP_EMITIR_RECEBER'
      Origin = 'NOP_EMITIR_RECEBER'
      Size = 1
    end
    object fdqryRel_Nota_FiscalNOP_DESCRICAO_NF: TStringField
      FieldName = 'NOP_DESCRICAO_NF'
      Origin = 'NOP_DESCRICAO_NF'
      Size = 100
    end
    object fdqryRel_Nota_FiscalNF_CLIENTE: TIntegerField
      FieldName = 'NF_CLIENTE'
      Origin = 'NF_CLIENTE'
    end
    object fdqryRel_Nota_FiscalCLI_RSOCIAL_NOME: TStringField
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryRel_Nota_FiscalNF_FORNECEDOR: TIntegerField
      FieldName = 'NF_FORNECEDOR'
      Origin = 'NF_FORNECEDOR'
    end
    object fdqryRel_Nota_FiscalFOR_RSOCIAL_NOME: TStringField
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryRel_Nota_FiscalNF_FINALIDADE: TIntegerField
      FieldName = 'NF_FINALIDADE'
      Origin = 'NF_FINALIDADE'
    end
    object fdqryRel_Nota_FiscalNF_DESTINATARIO: TStringField
      FieldName = 'NF_DESTINATARIO'
      Origin = 'NF_DESTINATARIO'
      Size = 114
    end
    object fdqryRel_Nota_FiscalNF_VALOR_PRODUTOS: TBCDField
      FieldName = 'NF_VALOR_PRODUTOS'
      Origin = 'NF_VALOR_PRODUTOS'
      Precision = 18
    end
    object fdqryRel_Nota_FiscalNF_VALOR_DESCONTO: TBCDField
      FieldName = 'NF_VALOR_DESCONTO'
      Origin = 'NF_VALOR_DESCONTO'
      Precision = 18
    end
    object fdqryRel_Nota_FiscalNF_VALOR_DESPESAS: TBCDField
      FieldName = 'NF_VALOR_DESPESAS'
      Origin = 'NF_VALOR_DESPESAS'
      Precision = 18
    end
    object fdqryRel_Nota_FiscalNF_VALOR_TOTAL: TBCDField
      FieldName = 'NF_VALOR_TOTAL'
      Origin = 'NF_VALOR_TOTAL'
      Precision = 18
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
    object fdqryRel_Nota_FiscalNF_UF: TStringField
      FieldName = 'NF_UF'
      Origin = 'NF_UF'
      Size = 2
    end
    object fdqryRel_Nota_FiscalNFI_VALOR_FRETE: TBCDField
      FieldName = 'NFI_VALOR_FRETE'
      Origin = 'NFI_VALOR_FRETE'
      Precision = 18
      Size = 2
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
      '                                  when '#39'V'#39' then '#39'VALIDADA'#39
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
      '    tb_nota_fiscal_item.nfi_quantidade,'
      '    tb_nota_fiscal_item.nfi_ipi_bc,'
      '    tb_nota_fiscal_item.nfi_ipi_valor,'
      '    tb_prod_marca.pmar_descricao'
      'from tb_nota_fiscal_item'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal.nf_empresa ' +
        '= tb_nota_fiscal_item.nfi_empresa) and (tb_nota_fiscal.nf_id = t' +
        'b_nota_fiscal_item.nfi_nota_fiscal)'
      
        '   left outer join tb_produto on (tb_nota_fiscal_item.nfi_empres' +
        'a = tb_produto.prd_empresa) and (tb_nota_fiscal_item.nfi_produto' +
        ' = tb_produto.prd_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_empresa = tb' +
        '_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_ma' +
        'rca.pmar_id)'
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_em' +
        'presa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf' +
        '_natureza_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb' +
        '_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_client' +
        'e.cli_id)'
      
        '   left outer join tb_fornecedor on (tb_nota_fiscal.nf_empresa =' +
        ' tb_fornecedor.for_empresa) and (tb_nota_fiscal.nf_fornecedor = ' +
        'tb_fornecedor.for_id)where'
      'where'
      '   ('
      '      (tb_nota_fiscal.nf_empresa = :nf_empresa)'
      '   )'
      
        'order by tb_nota_fiscal.nf_entrada_saida, tb_nota_fiscal.nf_dt_l' +
        'ancamento, tb_nota_fiscal.nf_data_saida, tb_nota_fiscal.nf_numer' +
        'o, tb_nota_fiscal_item.nfi_sequencia'
      '')
    Left = 960
    Top = 215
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
    object fdqryRel_Nota_Fiscal_ItemNFI_IPI_BC: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_IPI_BC'
      Origin = 'NFI_IPI_BC'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRel_Nota_Fiscal_ItemNFI_IPI_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_IPI_VALOR'
      Origin = 'NFI_IPI_VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRel_Nota_Fiscal_ItemPMAR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PMAR_DESCRICAO'
      Origin = 'PMAR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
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
    Top = 262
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
      FieldName = 'NFI_UNIDADE'
      Origin = 'NFI_UNIDADE'
      Size = 3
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
    Top = 215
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
      '    tb_nota_fiscal.nf_status,'
      '    tb_nota_fiscal.nf_data_saida,'
      '    tb_nota_fiscal.nf_dt_emissao,'
      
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
    Top = 167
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
    object fdqryPESQUISA_NOTA_FISCALNF_DT_EMISSAO: TDateField
      Alignment = taCenter
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
      Visible = False
    end
    object fdqryPESQUISA_NOTA_FISCALNF_DATA_SAIDA: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Sa'#237'da'
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
    end
    object fdqryPESQUISA_NOTA_FISCALNF_MODELO: TStringField
      DisplayLabel = 'Modelo'
      DisplayWidth = 8
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      Size = 2
    end
    object fdqryPESQUISA_NOTA_FISCALNF_SERIE: TIntegerField
      DisplayLabel = 'S'#233'rie'
      DisplayWidth = 6
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
    end
    object fdqryPESQUISA_NOTA_FISCALNF_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      DisplayWidth = 13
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
      DisplayWidth = 50
      FieldName = 'NF_DESTINATARIO'
      Origin = 'NF_DESTINATARIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 105
    end
    object fdqryPESQUISA_NOTA_FISCALNOP_EMITIR_RECEBER: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Emitida/Recebida'
      DisplayWidth = 14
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
    object fdqryPESQUISA_NOTA_FISCALNF_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'NF_STATUS'
      Origin = 'NF_STATUS'
      Visible = False
      Size = 1
    end
  end
  object frxrprtREL_NOTA_FISCAL: TfrxReport
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 45534.560632199070000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      
        '//Declara'#231#227'o das vari'#225'veis, tem que ser assim, bem no come'#231'o do ' +
        'script  '
      'var '
      '  dAuxTotalVenda    : Double;'
      '  dAuxTotalBase     : Double;'
      '  dAuxTotalICMS     : Double;    '
      '  dAuxTotalST       : Double;'
      '  dAuxTotalIPI      : Double;'
      ''
      '  dAuxGeralVenda    : Double;'
      '  dAuxGeralBase     : Double;'
      '  dAuxGeralICMS     : Double;    '
      '  dAuxGeralST       : Double;'
      '  dAuxGeralIPI      : Double;'
      '  dAuxTotImposto    : Double;      '
      ''
      
        '  pTipoNota: string;                                            ' +
        '         '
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
        'CAL."NF_VALOR_IPI">;'
      ''
      
        '    dAuxGeralVenda := dAuxGeralVenda + <frxDBDatasetREL_NOTA_FIS' +
        'CAL."NF_VALOR_TOTAL">;'
      
        '    dAuxGeralBase  := dAuxGeralBase  + <frxDBDatasetREL_NOTA_FIS' +
        'CAL."NF_VALOR_BC_ICMS">;'
      
        '    dAuxGeralICMS  := dAuxGeralICMS  + <frxDBDatasetREL_NOTA_FIS' +
        'CAL."NF_VALOR_ICMS">;'
      
        '    dAuxGeralST    := dAuxGeralST    + <frxDBDatasetREL_NOTA_FIS' +
        'CAL."NF_VALOR_ST">;'
      
        '    dAuxGeralIPI   := dAuxGeralIPI   + <frxDBDatasetREL_NOTA_FIS' +
        'CAL."NF_VALOR_IPI">;'
      ''
      
        '    if ((<frxDBDatasetREL_NOTA_FISCAL."NF_TIPO_NOTA"> = '#39'Sa'#237'das'#39 +
        ') and'
      
        '       (<frxDBDatasetREL_NOTA_FISCAL."NF_FINALIDADE"> = 1))     ' +
        '                             '
      '    then'
      
        '      dAuxTotImposto := dAuxTotImposto + <frxDBDatasetREL_NOTA_F' +
        'ISCAL."NF_VALOR_TOTAL">;             '
      ''
      
        '    mmValorTotal.Text := FormatFloat('#39'###,##0.00'#39',dAuxTotalVenda' +
        '); '
      
        '    mmTotalBase.Text  := FormatFloat('#39'###,##0.00'#39',dAuxTotalBase)' +
        ';  '
      
        '    mmTotalICMS.Text  := FormatFloat('#39'###,##0.00'#39',dAuxTotalICMS)' +
        ';  '
      
        '    mmTotalST.Text    := FormatFloat('#39'###,##0.00'#39',dAuxTotalST); ' +
        ' '
      
        '    mmTotalIPI.Text   := FormatFloat('#39'###,##0.00'#39',dAuxTotalIPI);' +
        '  // atribui valor ao memo, aqui no sum'#225'rio      '
      
        '                                                                ' +
        '            '
      
        '    mmGeralValor.Text      := FormatFloat('#39'###,##0.00'#39',dAuxGeral' +
        'Venda); '
      
        '    mmGeralBaseICMS.Text   := FormatFloat('#39'###,##0.00'#39',dAuxGeral' +
        'Base);  '
      
        '    mmGeralValorICMS.Text  := FormatFloat('#39'###,##0.00'#39',dAuxGeral' +
        'ICMS);  '
      
        '    mmGeralValorST.Text    := FormatFloat('#39'###,##0.00'#39',dAuxGeral' +
        'ST);  '
      
        '    mmGeralValorIPI.Text   := FormatFloat('#39'###,##0.00'#39',dAuxGeral' +
        'IPI);'
      ''
      
        '    if (<vImposto> > 0) then                                    ' +
        '                                                                ' +
        '                                '
      
        '      mmImposto.Text := '#39'IMPOSTO APROXIMADO: R$'#39' + FormatFloat('#39 +
        '###,##0.00'#39',(dAuxTotImposto * <vImposto>) / 100);        '
      '      '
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
      
        '    mmEmissao.Text := <frxDBDatasetREL_NOTA_FISCAL."NF_DATA_SAID' +
        'A">; //<frxDBDatasetREL_NOTA_FISCAL."NF_DT_LANCAMENTO">;        ' +
        '  '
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
      
        '  if (<frxDBDatasetREL_NOTA_FISCAL."NF_TIPO_NOTA"> <> pTipoNota)' +
        ' then'
      '  begin              '
      '    dAuxTotalVenda := 0;'
      '    dAuxTotalBase  := 0;'
      '    dAuxTotalICMS  := 0;    '
      '    dAuxTotalST    := 0;'
      '    dAuxTotalIPI   := 0;'
      
        '    pTipoNota := <frxDBDatasetREL_NOTA_FISCAL."NF_TIPO_NOTA">;  ' +
        '   '
      '  end;                  '
      'end;'
      ''
      'procedure PageFooter1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  mmGeralValor.Text      := FormatFloat('#39'###,##0.00'#39',dAuxGeralVe' +
        'nda); '
      
        '  mmGeralBaseICMS.Text   := FormatFloat('#39'###,##0.00'#39',dAuxGeralBa' +
        'se);  '
      
        '  mmGeralValorICMS.Text  := FormatFloat('#39'###,##0.00'#39',dAuxGeralIC' +
        'MS);  '
      
        '  mmGeralValorST.Text    := FormatFloat('#39'###,##0.00'#39',dAuxGeralST' +
        ');  '
      
        '  mmGeralValorIPI.Text   := FormatFloat('#39'###,##0.00'#39',dAuxGeralIP' +
        'I);  // atribui valor ao memo, aqui no sum'#225'rio'
      'end;'
      '       '
      'procedure PageHeader1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '//  if (<vTipoNota> <> '#39'N'#39') then                                ' +
        '           '
      
        '//    RelNotaFiscalEmitidaSinteticoComTotalizadores.Visible := F' +
        'alse'
      '//  else'
      
        '//    RelNotaFiscalEmitidaSinteticoComTotalizadores.Visible := T' +
        'rue;                         '
      'end;'
      ''
      'procedure GroupFooter1OnAfterPrint(Sender: TfrxComponent);'
      'begin'
      
        '{  if (<frxDBDatasetREL_NOTA_FISCAL."NF_TIPO_NOTA"> = pTipoNota)' +
        ' then'
      '  begin              '
      '    dAuxTotalVenda := 0;'
      '    dAuxTotalBase  := 0;'
      '    dAuxTotalICMS  := 0;    '
      '    dAuxTotalST    := 0;'
      '    dAuxTotalIPI   := 0;'
      
        '    pTipoNota := <frxDBDatasetREL_NOTA_FISCAL."NF_TIPO_NOTA">;  ' +
        '   '
      '  end;}                    '
      'end;'
      ''
      'begin            '
      
        '  // inicializar a vari'#225'vel, tem que ser dentro deste begin/end ' +
        'que aparece por default no script'
      '  dAuxTotalVenda := 0;'
      '  dAuxTotalBase  := 0;'
      '  dAuxTotalICMS  := 0;    '
      '  dAuxTotalST    := 0;'
      '  dAuxTotalIPI   := 0;'
      ''
      '  dAuxGeralVenda := 0;  '
      '  dAuxGeralBase  := 0;  '
      '  dAuxGeralICMS  := 0;      '
      '  dAuxGeralST    := 0;  '
      '  dAuxGeralIPI   := 0;'
      '  dAuxTotImposto := 0;                    '
      ''
      '  pTipoNota := '#39#39';                      '
      'end.')
    Left = 960
    Top = 167
    Datasets = <
      item
        DataSet = frxdbREL_NF_RESUMO_CFOP
        DataSetName = 'frxDBDatasetREL_NF_RESUMO_CFOP'
      end
      item
        DataSet = frxdbREL_NF_RESUMO_PGTO
        DataSetName = 'frxDBDatasetREL_NF_RESUMO_PGTO'
      end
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
      end
      item
        Name = 'vGBaseIcms'
        Value = Null
      end
      item
        Name = 'vGVlrIcms'
        Value = Null
      end
      item
        Name = 'vGVlrST'
        Value = Null
      end
      item
        Name = 'vGVlrIPI'
        Value = Null
      end
      item
        Name = 'vGTotNF'
        Value = Null
      end
      item
        Name = 'vTipoNota'
        Value = Null
      end
      item
        Name = 'vImposto'
        Value = ''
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
    object RelNotaFiscalEmitidaSintetico: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      OnBeforePrint = 'Page1OnBeforePrint'
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 351.496290000000000000
        Visible = False
        Width = 1084.725110000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 645.000000000000000000
          Top = 2.503710000000012000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Total:')
          ParentFont = False
        end
        object mmGeralValor: TfrxMemoView
          AllowVectorExport = True
          Left = 1009.134558820000000000
          Top = 2.503710000000012000
          Width = 71.811021180000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          ParentFont = False
        end
        object mmGeralBaseICMS: TfrxMemoView
          AllowVectorExport = True
          Left = 740.803030000000000000
          Top = 2.503710000000000000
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
          Frame.Typ = []
          HAlign = haRight
          ParentFont = False
        end
        object mmGeralValorICMS: TfrxMemoView
          AllowVectorExport = True
          Left = 808.393630000000000000
          Top = 2.503710000000012000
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
          Frame.Typ = []
          HAlign = haRight
          ParentFont = False
        end
        object mmGeralValorST: TfrxMemoView
          AllowVectorExport = True
          Left = 875.763760000000000000
          Top = 2.503710000000012000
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
          Frame.Typ = []
          HAlign = haRight
          ParentFont = False
        end
        object mmGeralValorIPI: TfrxMemoView
          AllowVectorExport = True
          Left = 943.118120000000000000
          Top = 2.503710000000012000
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
          Frame.Typ = []
          HAlign = haRight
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
        Height = 20.220489530000000000
        Top = 396.850650000000000000
        Width = 1084.725110000000000000
        OnBeforePrint = 'PageFooter1OnBeforePrint'
        object Memo4: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 1.102379290000000000
          Width = 1009.134510000000000000
          Height = 19.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 1009.134510000000000000
          Top = 1.102379290000000000
          Width = 75.590600000000000000
          Height = 19.118110240000000000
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
          VAlign = vaCenter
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
        Top = 230.551330000000000000
        Width = 1084.725110000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstREL_NOTA_FISCAL
        DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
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
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL."NF_DT_EMISSAO"]')
          ParentFont = False
        end
        object mmNumero: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL."NF_NUMERO"]')
          ParentFont = False
        end
        object mmDestinatario: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL."NF_DESTINATARIO"]')
          ParentFont = False
        end
        object mmValor: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL."NF_VALOR_TOTAL"]')
          ParentFont = False
        end
        object mmStatus: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL."NF_DESCRICAO_STATUS"]')
          ParentFont = False
        end
        object mmNatureza: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL."NOP_DESCRICAO_NF"]')
          ParentFont = False
        end
        object mmData: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haCenter
          ParentFont = False
        end
        object mmBaseIcms: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL."NF_VALOR_BC_ICMS"]')
          ParentFont = False
        end
        object mmVlrIcms: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL."NF_VALOR_ICMS"]')
          ParentFont = False
        end
        object mmVlrSt: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL."NF_VALOR_ST"]')
          ParentFont = False
        end
        object mmVlrIpi: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL."NF_VALOR_IPI"]')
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
        Height = 75.590551180000000000
        Top = 18.897650000000000000
        Width = 1084.725110000000000000
        OnBeforePrint = 'PageHeader1OnBeforePrint'
        object Memo3: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1084.725110000000000000
          Height = 75.590551180000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 723.653533540000000000
          Top = 33.015745590000000000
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
          Left = 723.653533540000000000
          Top = 55.251966060000000000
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
          Width = 680.315400000000000000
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
          Width = 680.315400000000000000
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
          Top = 59.031540000000010000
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
          Top = 59.031583940000000000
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
          Top = 59.031583940000000000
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
          Left = 723.653977800000000000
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
          Top = 59.031540000000010000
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
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 52.913420000000000000
        Top = 154.960730000000000000
        Width = 1084.725110000000000000
        OnBeforePrint = 'GroupHeader1OnBeforePrint'
        Condition = 'frxDBDatasetREL_NOTA_FISCAL."NF_TIPO_NOTA"'
        ReprintOnNewPage = True
        object frxDBDatasetREL_NOTA_FISCALNF_TIPO_NOTA: TfrxMemoView
          AllowVectorExport = True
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
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Emiss'#227'o')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'N'#186' NF-e')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 207.669450000000000000
          Top = 36.795300000000000000
          Width = 286.488188980000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Destinat'#225'rio / Remetente')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor NF-e')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          Memo.UTF8W = (
            'Status NF-e')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          Memo.UTF8W = (
            'Natureza de Opera'#231#227'o')
          ParentFont = False
        end
        object mmTitulo: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Entrada')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Base ICMS')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr ICMS')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr ST')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr IPI')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 272.126160000000000000
        Width = 1084.725110000000000000
        OnAfterPrint = 'GroupFooter1OnAfterPrint'
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 644.984850000000000000
          Top = 1.779530000000022000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Total:')
          ParentFont = False
        end
        object mmQtdeReg: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 1.779530000000022000
          Width = 136.063080000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Total Reg.: [<Line>]')
          ParentFont = False
        end
        object mmValorTotal: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haRight
          ParentFont = False
        end
        object mmTotalBase: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haRight
          ParentFont = False
        end
        object mmTotalICMS: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haRight
          ParentFont = False
        end
        object mmTotalST: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haRight
          ParentFont = False
        end
        object mmTotalIPI: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haRight
          ParentFont = False
        end
        object mmImposto: TfrxMemoView
          AllowVectorExport = True
          Left = 147.401670000000000000
          Top = 1.779530000000022000
          Width = 298.582870000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          ParentFont = False
        end
      end
    end
    object RelNotaFiscalEmitidaSinteticoComTotalizadores: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object PageHeader2: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 75.590551180000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo25: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 718.110700000000000000
          Height = 75.590551180000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 3.779530000000000000
          Width = 298.582870000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Resumo Totalizadores NFC-e')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 59.031540000000000000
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
        object Memo31: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 391.055337800000000000
          Top = 4.000000000000000000
          Width = 325.039348110000000000
          Height = 68.031527800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 194.315090000000000000
          Top = 59.031540000000000000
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
      object MasterData2: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 226.771800000000000000
        Width = 718.110700000000000000
        DataSet = frxdbREL_NF_RESUMO_CFOP
        DataSetName = 'frxDBDatasetREL_NF_RESUMO_CFOP'
        RowCount = 0
        object Memo49: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 718.110700000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 67.779530000000000000
          Top = 3.779529999999990000
          Width = 64.251966060000000000
          Height = 15.118110240000000000
          DataField = 'CST_CSOSN'
          DataSet = frxdbREL_NF_RESUMO_CFOP
          DataSetName = 'frxDBDatasetREL_NF_RESUMO_CFOP'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_NF_RESUMO_CFOP."CST_CSOSN"]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 197.944960000000000000
          Top = 3.779529999999990000
          Width = 105.826796060000000000
          Height = 15.118110240000000000
          DataField = 'NFI_VALOR_TOTAL'
          DataSet = frxdbREL_NF_RESUMO_CFOP
          DataSetName = 'frxDBDatasetREL_NF_RESUMO_CFOP'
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
            '[frxDBDatasetREL_NF_RESUMO_CFOP."NFI_VALOR_TOTAL"]')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          AllowVectorExport = True
          Left = 0.779530000000000000
          Top = 3.779529999999990000
          Width = 64.251966060000000000
          Height = 15.118110240000000000
          DataField = 'NFI_CFOP'
          DataSet = frxdbREL_NF_RESUMO_CFOP
          DataSetName = 'frxDBDatasetREL_NF_RESUMO_CFOP'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_NF_RESUMO_CFOP."NFI_CFOP"]')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          AllowVectorExport = True
          Left = 133.779530000000000000
          Top = 3.779529999999990000
          Width = 64.251966060000000000
          Height = 15.118110240000000000
          DataField = 'NFI_ICMS_ALIQ'
          DataSet = frxdbREL_NF_RESUMO_CFOP
          DataSetName = 'frxDBDatasetREL_NF_RESUMO_CFOP'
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
            '[frxDBDatasetREL_NF_RESUMO_CFOP."NFI_ICMS_ALIQ"]')
          ParentFont = False
        end
        object Memo55: TfrxMemoView
          AllowVectorExport = True
          Left = 306.921460000000000000
          Top = 3.779529999999990000
          Width = 105.826796060000000000
          Height = 15.118110240000000000
          DataField = 'NFI_ICMS_VALOR'
          DataSet = frxdbREL_NF_RESUMO_CFOP
          DataSetName = 'frxDBDatasetREL_NF_RESUMO_CFOP'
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
            '[frxDBDatasetREL_NF_RESUMO_CFOP."NFI_ICMS_VALOR"]')
          ParentFont = False
        end
      end
      object MasterData3: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677165350000000000
        Top = 389.291590000000000000
        Width = 718.110700000000000000
        DataSet = frxdbREL_NF_RESUMO_PGTO
        DataSetName = 'frxDBDatasetREL_NF_RESUMO_PGTO'
        RowCount = 0
        object Memo39: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 718.110700000000000000
          Height = 22.677165350000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Top = 3.779530000000020000
          Width = 147.401626060000000000
          Height = 15.118110240000000000
          DataField = 'PDESCRICAO_PGTO'
          DataSet = frxdbREL_NF_RESUMO_PGTO
          DataSetName = 'frxDBDatasetREL_NF_RESUMO_PGTO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_NF_RESUMO_PGTO."PDESCRICAO_PGTO"]')
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          AllowVectorExport = True
          Left = 148.811070000000000000
          Top = 3.779530000000020000
          Width = 151.181156060000000000
          Height = 15.118110240000000000
          DataField = 'NFCE_VALOR_RECEBIDO'
          DataSet = frxdbREL_NF_RESUMO_PGTO
          DataSetName = 'frxDBDatasetREL_NF_RESUMO_PGTO'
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
            '[frxDBDatasetREL_NF_RESUMO_PGTO."NFCE_VALOR_RECEBIDO"]')
          ParentFont = False
        end
      end
      object GroupHeader2: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 47.244094490000000000
        Top = 154.960730000000000000
        Width = 718.110700000000000000
        Condition = '1'
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 133.779530000000000000
          Top = 28.779530000000000000
          Width = 64.251966060000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Al'#237'quota')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 197.944960000000000000
          Top = 28.779530000000000000
          Width = 105.826796060000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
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
        object Memo46: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Top = 0.779529999999994000
          Width = 718.110700000000000000
          Height = 26.456700240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Fill.BackColor = 15461355
          HAlign = haCenter
          Memo.UTF8W = (
            'Resumo CFOP')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo51: TfrxMemoView
          AllowVectorExport = True
          Left = 0.779530000000000000
          Top = 28.779530000000000000
          Width = 64.251966060000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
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
        object Memo52: TfrxMemoView
          AllowVectorExport = True
          Left = 67.779530000000000000
          Top = 28.779530000000000000
          Width = 64.251966060000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Cst/Csosn')
          ParentFont = False
        end
        object Memo54: TfrxMemoView
          AllowVectorExport = True
          Left = 306.921460000000000000
          Top = 28.779530000000000000
          Width = 105.826796060000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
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
      end
      object GroupHeader3: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 47.244094490000000000
        Top = 317.480520000000000000
        Width = 718.110700000000000000
        Condition = '2'
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 28.724409450000000000
          Width = 147.401626060000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Forma de Pgto')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 152.590600000000000000
          Top = 28.724409450000000000
          Width = 151.181156060000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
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
        object Memo47: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Top = 0.755905509999991000
          Width = 718.110700000000000000
          Height = 26.456700240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Fill.BackColor = 15461355
          HAlign = haCenter
          Memo.UTF8W = (
            'Resumo Forma de Pagamento')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupFooter2: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 272.126160000000000000
        Width = 718.110700000000000000
        object Memo44: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 718.110700000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haRight
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 197.944960000000000000
          Top = 3.779530000000020000
          Width = 105.826796060000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_NF_RESUMO_CFOP
          DataSetName = 'frxDBDatasetREL_NF_RESUMO_CFOP'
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
            
              '[SUM(<frxDBDatasetREL_NF_RESUMO_CFOP."NFI_VALOR_TOTAL">,MasterDa' +
              'ta2)]')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Left = 50.779530000000000000
          Top = 3.779530000000020000
          Width = 147.401626060000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total:')
          ParentFont = False
        end
        object Memo56: TfrxMemoView
          AllowVectorExport = True
          Left = 306.921460000000000000
          Top = 3.779530000000020000
          Width = 105.826796060000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_NF_RESUMO_CFOP
          DataSetName = 'frxDBDatasetREL_NF_RESUMO_CFOP'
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
            
              '[SUM(<frxDBDatasetREL_NF_RESUMO_CFOP."NFI_ICMS_VALOR">,MasterDat' +
              'a2)]')
          ParentFont = False
        end
      end
      object GroupFooter3: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 434.645950000000000000
        Width = 718.110700000000000000
        object Memo45: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 718.110700000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haRight
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          AllowVectorExport = True
          Left = 149.590600000000000000
          Top = 3.779530000000020000
          Width = 151.181156060000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_NF_RESUMO_CFOP
          DataSetName = 'frxDBDatasetREL_NF_RESUMO_CFOP'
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
            
              '[SUM(<frxDBDatasetREL_NF_RESUMO_PGTO."NFCE_VALOR_RECEBIDO">,Mast' +
              'erData3)]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          AllowVectorExport = True
          Left = 0.779530000000000000
          Top = 3.779530000000020000
          Width = 147.401626060000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total:')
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
      'NF_FINALIDADE=NF_FINALIDADE'
      'NF_DESTINATARIO=NF_DESTINATARIO'
      'NF_VALOR_PRODUTOS=NF_VALOR_PRODUTOS'
      'NF_VALOR_DESCONTO=NF_VALOR_DESCONTO'
      'NF_VALOR_DESPESAS=NF_VALOR_DESPESAS'
      'NF_VALOR_TOTAL=NF_VALOR_TOTAL'
      'NF_VALOR_BC_ICMS=NF_VALOR_BC_ICMS'
      'NF_VALOR_ICMS=NF_VALOR_ICMS'
      'NF_VALOR_BC_ST=NF_VALOR_BC_ST'
      'NF_VALOR_ST=NF_VALOR_ST'
      'NF_VALOR_IPI=NF_VALOR_IPI'
      'NF_UF=NF_UF'
      'NFI_VALOR_FRETE=NFI_VALOR_FRETE')
    DataSet = fdqryRel_Nota_Fiscal
    BCDToCurrency = False
    DataSetOptions = []
    Left = 960
    Top = 118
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
      'NFI_QUANTIDADE=NFI_QUANTIDADE'
      'NFI_IPI_BC=NFI_IPI_BC'
      'NFI_IPI_VALOR=NFI_IPI_VALOR'
      'PMAR_DESCRICAO=PMAR_DESCRICAO')
    DataSet = fdqryRel_Nota_Fiscal_Item
    BCDToCurrency = False
    DataSetOptions = []
    Left = 960
    Top = 262
  end
  object frxrprtREL_NOTA_FISCAL_ITEM: TfrxReport
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 45538.418542997700000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'var '
      '  dAuxGeralVenda    : Double;'
      '  dAuxGeralBase     : Double;'
      '  dAuxGeralICMS     : Double;    '
      '  dAuxGeralST       : Double;'
      '  dAuxGeralIPI      : Double;'
      '    '
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;'
      ''
      '  // teste pra ver se '#233' item da mesma venda'
      
        '  //if <frxDBDatasetREL_NOTA_FISCAL_ITEM."NF_DESCRICAO_STATUS"> ' +
        '<> '#39'CANCELADA'#39' then'
      '  //begin              '
      
        '  //  dAuxGeralVenda := dAuxGeralVenda + <frxDBDatasetREL_NOTA_F' +
        'ISCAL_ITEM."NFI_VALOR_TOTAL">;'
      
        '    //dAuxGeralBase  := dAuxGeralBase  + <frxDBDatasetREL_NOTA_F' +
        'ISCAL."NF_VALOR_BC_ICMS">;'
      
        '    //dAuxGeralICMS  := dAuxGeralICMS  + <frxDBDatasetREL_NOTA_F' +
        'ISCAL."NF_VALOR_ICMS">;'
      
        '    //dAuxGeralST    := dAuxGeralST    + <frxDBDatasetREL_NOTA_F' +
        'ISCAL."NF_VALOR_ST">;'
      
        '    //dAuxGeralIPI   := dAuxGeralIPI   + <frxDBDatasetREL_NOTA_F' +
        'ISCAL."NF_VALOR_IPI">;        '
      '  //end            '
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
      ''
      'procedure GroupFooter1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if (<vMostraSoma> <> '#39'S'#39') then'
      '  begin'
      '    mmQtde.Visible := false;'
      '    mmQtdeTotal.Visible := false;        '
      '  end            '
      'end;'
      '         '
      'begin'
      
        '  // inicializar a vari'#225'vel, tem que ser dentro deste begin/end ' +
        'que aparece por default no script'
      '  dAuxGeralVenda := 0;  '
      '  dAuxGeralBase  := 0;  '
      '  dAuxGeralICMS  := 0;      '
      '  dAuxGeralST    := 0;  '
      '  dAuxGeralIPI   := 0;        '
      'end.')
    Left = 960
    Top = 309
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
      end
      item
        Name = 'vMostraSoma'
        Value = ''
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
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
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
    object RelNotaEmitidaAnalitica: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      Frame.Typ = [ftBottom]
      MirrorMode = []
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 52.913420000000000000
        Top = 166.299320000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBDatasetREL_NOTA_FISCAL_ITEM."NF_TIPO_NOTA"'
        object Memo29: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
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
          AllowVectorExport = True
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
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Emiss'#227'o')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'N'#186' NF-e')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          Memo.UTF8W = (
            'Destinat'#225'rio / Remetente')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          Memo.UTF8W = (
            'Status NF-e')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          Memo.UTF8W = (
            'Natureza de Opera'#231#227'o')
          ParentFont = False
        end
        object mmTitulo: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Entrada')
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
        Top = 306.141930000000000000
        Width = 1046.929810000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstREL_NOTA_FISCAL_ITEM
        DataSetName = 'frxDBDatasetREL_NOTA_FISCAL_ITEM'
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
          Frame.Typ = []
          ParentFont = False
        end
        object mmSequencia: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL_ITEM."NFI_SEQUENCIA"]')
          ParentFont = False
        end
        object mmProduto: TfrxMemoView
          AllowVectorExport = True
          Left = 45.149660000000000000
          Top = 1.779530000000022000
          Width = 591.496062992126000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL_ITEM
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetREL_NOTA_FISCAL_ITEM."NFI_PRODUTO">] - [<frxDBData' +
              'setREL_NOTA_FISCAL_ITEM."NFI_DESCRICAO">]')
          ParentFont = False
        end
        object mmCfop: TfrxMemoView
          AllowVectorExport = True
          Left = 688.779869290000000000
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
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL_ITEM."NFI_CFOP"]')
          ParentFont = False
        end
        object mmQuantidade: TfrxMemoView
          AllowVectorExport = True
          Left = 737.795653940000000000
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
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL_ITEM."NFI_QUANTIDADE"]')
          ParentFont = False
        end
        object mmCst: TfrxMemoView
          AllowVectorExport = True
          Left = 639.779869290000000000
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
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL_ITEM."CST_CSOSN"]')
          ParentFont = False
        end
        object mmUnitario: TfrxMemoView
          AllowVectorExport = True
          Left = 809.079203940000000000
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
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL_ITEM."NFI_VALOR_UNITARIO"]')
          ParentFont = False
        end
        object mmValor: TfrxMemoView
          AllowVectorExport = True
          Left = 880.780203700000000000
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
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL_ITEM."NFI_VALOR_TOTAL"]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 965.559680000000000000
          Top = 1.779530000000022000
          Width = 79.370076300000000000
          Height = 15.118110240000000000
          DataField = 'NFI_IPI_VALOR'
          DataSet = frxdbdtstREL_NOTA_FISCAL_ITEM
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL_ITEM'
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
            '[frxDBDatasetREL_NOTA_FISCAL_ITEM."NFI_IPI_VALOR"]')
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
        Height = 22.677180000000000000
        Top = 468.661720000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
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
          AllowVectorExport = True
          Top = 1.000000000000000000
          Height = 22.677180000000000000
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
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 85.795260940000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo30: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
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
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 3.779530000000001000
          Width = 680.315400000000000000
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
          Top = 38.015770000000010000
          Width = 680.315400000000000000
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
          Left = 686.653977800000000000
          Top = 3.779530000000001000
          Width = 359.055118110000000000
          Height = 52.913407800000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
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
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897637800000000000
        Top = 389.291590000000000000
        Width = 1046.929810000000000000
        OnBeforePrint = 'GroupFooter1OnBeforePrint'
        object Memo28: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 812.622450000000000000
          Top = 1.779530000000022000
          Width = 68.031540000000010000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Total:')
          ParentFont = False
        end
        object mmQtdeReg: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 1.779530000000022000
          Width = 136.063080000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Total Reg.: [COUNT(MasterData1)]')
          ParentFont = False
        end
        object mmValorTotal: TfrxMemoView
          AllowVectorExport = True
          Left = 880.780203700000000000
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
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetREL_NOTA_FISCAL_ITEM."NFI_VALOR_TOTAL">,Master' +
              'Data1)]')
          ParentFont = False
        end
        object mmQtdeTotal: TfrxMemoView
          AllowVectorExport = True
          Left = 724.677543700000000000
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
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetREL_NOTA_FISCAL_ITEM."NFI_QUANTIDADE">,MasterD' +
              'ata1)]')
          ParentFont = False
        end
        object mmQtde: TfrxMemoView
          AllowVectorExport = True
          Left = 629.756340000000000000
          Top = 1.779530000000022000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Qtde Total:')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 965.559680000000000000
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
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetREL_NOTA_FISCAL_ITEM."NFI_IPI_VALOR">,MasterDa' +
              'ta1)]')
          ParentFont = False
        end
      end
      object GroupHeader2: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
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
          AllowVectorExport = True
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
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL_ITEM."NF_DT_EMISSAO"]')
          ParentFont = False
        end
        object mmNumero: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL_ITEM."NF_NUMERO"]')
          ParentFont = False
        end
        object mmDestinatario: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL_ITEM."NF_DESTINATARIO"]')
          ParentFont = False
        end
        object mmStatus: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL_ITEM."NF_DESCRICAO_STATUS"]')
          ParentFont = False
        end
        object mmNatureza: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL_ITEM."NOP_DESCRICAO_NF"]')
          ParentFont = False
        end
        object mmData: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haCenter
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 13.000000000000000000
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
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Seq.')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 45.149660000000000000
          Top = 25.700787400000000000
          Width = 591.496062992126000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL_ITEM
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL_ITEM'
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
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 688.779869290000000000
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
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'CFOP')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 737.795653940000000000
          Top = 25.700787400000000000
          Width = 68.031540000000010000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL_ITEM
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Quantidade')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 639.779869290000000000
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
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'CST')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 809.079203940000000000
          Top = 25.700787400000000000
          Width = 68.031540000000010000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL_ITEM
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Unit'#225'rio')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 880.780203700000000000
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
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Total')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 965.559680000000000000
          Top = 25.700787400000000000
          Width = 79.370076300000010000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL_ITEM
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL_ITEM'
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
      end
      object GroupFooter2: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897637795275590000
        Top = 347.716760000000000000
        Width = 1046.929810000000000000
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 812.622450000000000000
          Top = 2.000000000000000000
          Width = 68.031540000000010000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Total:')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 1.779530000000000000
          Top = 2.000000000000000000
          Width = 136.063080000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Total Reg.: [COUNT(MasterData1)]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 880.780203700000000000
          Top = 2.000000000000000000
          Width = 83.149606300000000000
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
            
              '[SUM(<frxDBDatasetREL_NOTA_FISCAL_ITEM."NFI_VALOR_TOTAL">,Master' +
              'Data1)]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 965.559680000000000000
          Top = 2.000000000000000000
          Width = 79.370076300000000000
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
            
              '[SUM(<frxDBDatasetREL_NOTA_FISCAL_ITEM."NFI_IPI_VALOR">,MasterDa' +
              'ta1)]')
          ParentFont = False
        end
      end
    end
  end
  object fdqryTB_NOTA_FISCAL: TFDQuery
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
    Left = 258
    Top = 70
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
    object fdqryTB_NOTA_FISCALNF_MARCA: TStringField
      DisplayLabel = 'Marca'
      FieldName = 'NF_MARCA'
      Origin = 'NF_MARCA'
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
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_FRETE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_SEGURO: TCurrencyField
      DisplayLabel = 'Valor Seguro'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_SEGURO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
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
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_NOTA'
      DisplayFormat = ',0.00'
      currency = True
    end
    object fdqryTB_NOTA_FISCALFC_TOTAL_ACREC: TFloatField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_ACREC'
      DisplayFormat = ',0.00'
      currency = True
    end
    object fdqryTB_NOTA_FISCALFC_TOTAL_DESC: TFloatField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_DESC'
      DisplayFormat = ',0.00'
      currency = True
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_IPI: TFloatField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_IPI'
      DisplayFormat = ',0.00'
      currency = True
    end
    object fdqryTB_NOTA_FISCALFC_TOTAL_PRODUTOS: TFloatField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_PRODUTOS'
      DisplayFormat = ',0.00'
      currency = True
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_ST: TFloatField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_ST'
      DisplayFormat = ',0.00'
      currency = True
    end
    object fdqryTB_NOTA_FISCALFC_BC_ST: TFloatField
      FieldKind = fkInternalCalc
      FieldName = 'FC_BC_ST'
      DisplayFormat = ',0.00'
      currency = True
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_ICMS: TFloatField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_ICMS'
      DisplayFormat = ',0.00'
      currency = True
    end
    object fdqryTB_NOTA_FISCALFC_BC_ICMS: TFloatField
      FieldKind = fkInternalCalc
      FieldName = 'FC_BC_ICMS'
      DisplayFormat = ',0.00'
      currency = True
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_RECEBER_APRAZO: TFloatField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_RECEBER_APRAZO'
      DisplayFormat = ',0.00'
      currency = True
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_TOTAL_RECEBIDO: TFloatField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_TOTAL_RECEBIDO'
      DisplayFormat = ',0.00'
      currency = True
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_RECEBIDO_CHEQUE: TFloatField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_RECEBIDO_CHEQUE'
      DisplayFormat = ',0.00'
      currency = True
    end
    object fdqryTB_NOTA_FISCALNF_UF_PLACA: TStringField
      DisplayLabel = 'UF Placa'
      FieldName = 'NF_UF_PLACA'
      Origin = 'NF_UF_PLACA'
      Size = 2
    end
    object fdqryTB_NOTA_FISCALFC_TOTAL_RECEBER: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_RECEBER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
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
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_FINANCEIRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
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
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_PIS'
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_COFINS: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_COFINS'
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
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_DESPESAS'
      DisplayFormat = ',0.00'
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
    object fdqryTB_NOTA_FISCALNF_IMPORTACAO: TStringField
      DisplayLabel = 'NFe de Importa'#231#227'o'
      FieldName = 'NF_IMPORTACAO'
      Origin = 'NF_IMPORTACAO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_FCP_ST: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_FCP_ST'
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_FCP_ST_RET: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_FCP_ST_RET'
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_II: TBCDField
      DisplayLabel = 'Valor II'
      FieldName = 'NF_VALOR_II'
      Origin = 'NF_VALOR_II'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_BC_II: TBCDField
      DisplayLabel = 'Valor BC II'
      FieldName = 'NF_VALOR_BC_II'
      Origin = 'NF_VALOR_BC_II'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_II: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_II'
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_BC_II: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_BC_II'
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_BC_IPI: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_BC_IPI'
    end
    object fdqryTB_NOTA_FISCALNF_CARGA_ORDEM: TIntegerField
      DisplayLabel = 'Ordem Carga'
      FieldName = 'NF_CARGA_ORDEM'
      Origin = 'NF_CARGA_ORDEM'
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
    object fdqryTB_NOTA_FISCALNF_REDESPACHO: TIntegerField
      DisplayLabel = 'Redespacho'
      FieldName = 'NF_REDESPACHO'
      Origin = 'NF_REDESPACHO'
    end
    object fdqryTB_NOTA_FISCALNF_TIPO_FRETE_RED: TIntegerField
      DisplayLabel = 'Tipo Frete Red'
      FieldName = 'NF_TIPO_FRETE_RED'
      Origin = 'NF_TIPO_FRETE_RED'
    end
    object fdqryTB_NOTA_FISCALNF_GRUPO_REPASSE_ICMS: TStringField
      DisplayLabel = 'Grupo Repasse ICMS'
      FieldName = 'NF_GRUPO_REPASSE_ICMS'
      Origin = 'NF_GRUPO_REPASSE_ICMS'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_ICMS_DESON: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_ICMS_DESON'
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_ICMS_DESON: TBCDField
      DisplayLabel = 'Valor ICMS Desonerado'
      DisplayWidth = 19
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
    object fdqryTB_NOTA_FISCALNF_VALOR_IPI_DEVOLV: TBCDField
      FieldName = 'NF_VALOR_IPI_DEVOLV'
      Origin = 'NF_VALOR_IPI_DEVOLV'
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
    object fdqryTB_NOTA_FISCALFC_TOTAL_PAGO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_PAGO'
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_FALTA: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_FALTA'
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_TROCO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_TROCO'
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
    object fdqryTB_NOTA_FISCALFC_VALOR_DESC_RAT: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_DESC_RAT'
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_ACRES_RAT: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_ACRES_RAT'
    end
    object fdqryTB_NOTA_FISCALFC_NR_ITENS: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'FC_NR_ITENS'
    end
    object fdqryTB_NOTA_FISCALFC_TOTAL_DESCONTO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_DESCONTO'
    end
    object fdqryTB_NOTA_FISCALFC_TOTAL_ACRESC: TCurrencyField
      Alignment = taLeftJustify
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_ACRESC'
    end
    object fdqryTB_NOTA_FISCALNF_TABELA_PRECO: TIntegerField
      FieldName = 'NF_TABELA_PRECO'
      Origin = 'NF_TABELA_PRECO'
    end
    object fdqryTB_NOTA_FISCALFC_VOLUMES: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VOLUMES'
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
      Alignment = taCenter
      FieldName = 'NF_XPED'
      Origin = 'NF_XPED'
      Size = 30
    end
    object fdqryTB_NOTA_FISCALNF_INTERMEDIADOR: TIntegerField
      FieldName = 'NF_INTERMEDIADOR'
      Origin = 'NF_INTERMEDIADOR'
    end
    object fdqryTB_NOTA_FISCALNF_LOCAL_EMBARQUE: TIntegerField
      FieldName = 'NF_LOCAL_EMBARQUE'
      Origin = 'NF_LOCAL_EMBARQUE'
    end
    object fdqryTB_NOTA_FISCALNF_PERC_IPI_DEVOLVIDO: TCurrencyField
      FieldName = 'NF_PERC_IPI_DEVOLVIDO'
      Origin = 'NF_PERC_IPI_DEVOLVIDO'
    end
    object fdmTB_NOTA_FISCALFC_VLR_IPI_DEVOLV: TFloatField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VLR_IPI_DEVOLV'
    end
    object fdqryTB_NOTA_FISCALNF_GERADO: TStringField
      FieldName = 'NF_GERADO'
      Origin = 'NF_GERADO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_BC_IRRF: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_BC_IRRF'
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_IRRF: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_IRRF'
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_BC_IRRF: TBCDField
      FieldName = 'NF_VALOR_BC_IRRF'
      Origin = 'NF_VALOR_BC_IRRF'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_IRRF: TBCDField
      FieldName = 'NF_VALOR_IRRF'
      Origin = 'NF_VALOR_IRRF'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALFC_VALOR_IPI_DEVOLV: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_IPI_DEVOLV'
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
    object fdqryTB_NOTA_FISCALNF_SUBSTITUIDA: TStringField
      FieldName = 'NF_SUBSTITUIDA'
      Origin = 'NF_SUBSTITUIDA'
      Size = 1
    end
  end
  object ACBrNFeNota: TACBrNFe
    MAIL = ACBrMail
    OnGerarLog = ACBrNFeNotaGerarLog
    Configuracoes.Geral.SSLLib = libCustom
    Configuracoes.Geral.SSLCryptLib = cryWinCrypt
    Configuracoes.Geral.SSLHttpLib = httpWinHttp
    Configuracoes.Geral.SSLXmlSignLib = xsNone
    Configuracoes.Geral.FormatoAlerta = 'TAG:%TAGNIVEL% ID:%ID%/%TAG%(%DESCRICAO%) - %MSG%.'
    Configuracoes.Geral.ValidarDigest = False
    Configuracoes.Geral.AtualizarXMLCancelado = True
    Configuracoes.Geral.ForcarGerarTagRejeicao938 = fgtSempre
    Configuracoes.Arquivos.SepararPorModelo = True
    Configuracoes.Arquivos.OrdenacaoPath = <>
    Configuracoes.WebServices.UF = 'MG'
    Configuracoes.WebServices.AguardarConsultaRet = 0
    Configuracoes.WebServices.AjustaAguardaConsultaRet = True
    Configuracoes.WebServices.Salvar = True
    Configuracoes.WebServices.QuebradeLinha = '|'
    Configuracoes.RespTec.IdCSRT = 0
    Left = 258
    Top = 456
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
    Left = 258
    Top = 504
  end
  object fdmtbMSG_FISCAIS: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    Left = 600
    Top = 215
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
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#195#163'o'
    PrintOptions.PrintOnSheet = 256
    ReportOptions.CreateDate = 40401.475989294000000000
    ReportOptions.LastChange = 44039.558280613400000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'procedure ReportTitle1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  ReportTitle1.Visible := <Parametros."LogoCarregado"> <> '#39#39';'
      '  ImgLogo.Visible := <Parametros."LogoCarregado"> <> '#39#39';'
      
        '  if (<Identificacao."TpAmb"> ='#39'2'#39') then                        ' +
        '   '
      
        '    MensagemFiscal.Visible := <Identificacao."MensagemFiscal"> <' +
        '> '#39#193#129'REA DE MENSAGEM FISCAL'#39';'
      
        '  MemDescricaoProd.WordWrap := <Parametros."ImprimeEm1Linha"> = ' +
        #39'N'#39';'
      'end;'
      ''
      'procedure ValorTributosOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  ValorTributos.Visible := <CalculoImposto."VTotTrib"> > 0;'
      'end;'
      ''
      'procedure IdentificacaoOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  IdentificacaoQrCodeLateral.Visible := <Parametros."QrCodeLater' +
        'al"> = '#39'S'#39';'
      
        '  IdentificacaoQrCodeNormal.Visible  := <Parametros."QrCodeLater' +
        'al"> = '#39'N'#39';'
      ''
      '  QrCode.Visible := IdentificacaoQrCodeNormal.Visible;'
      ''
      
        '  memDadosAutorizacao1.Visible := not(<Parametros."nProt"> = '#39#39')' +
        ';'
      
        '  memDadosAutorizacao2.Visible := not(<Parametros."nProt"> = '#39#39')' +
        ';'
      'end;'
      ''
      'procedure DadosProdutosOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  DadosDesconto.Visible  := (<Parametros."ImprimeDescAcrescItem"' +
        '> > 0) and (<DadosProdutos."vDesc"> > 0);'
      
        '  DadosAcrescimo.Visible := (<Parametros."ImprimeDescAcrescItem"' +
        '> > 0) and (<DadosProdutos."vOutro"> > 0);'
      'end;'
      ''
      'begin'
      ''
      'end.')
    OnReportPrint = 'frxReportOnReportPrint'
    Left = 600
    Top = 167
    Datasets = <
      item
        DataSetName = 'Identificacao'
      end
      item
        DataSetName = 'Emitente'
      end
      item
        DataSetName = 'Destinatario'
      end
      item
        DataSetName = 'DadosProdutos'
      end
      item
        DataSetName = 'Parametros'
      end
      item
        DataSetName = 'Duplicatas'
      end
      item
        DataSetName = 'CalculoImposto'
      end
      item
        DataSetName = 'Transportador'
      end
      item
        DataSetName = 'Veiculo'
      end
      item
        DataSetName = 'Volumes'
      end
      item
        DataSetName = 'Eventos'
      end
      item
        DataSetName = 'ISSQN'
      end
      item
        DataSetName = 'Fatura'
      end
      item
        DataSetName = 'LocalRetirada'
      end
      item
        DataSetName = 'LocalEntrega'
      end
      item
        DataSetName = 'InformacoesAdicionais'
      end
      item
        DataSetName = 'Pagamento'
      end
      item
        DataSetName = 'Inutilizacao'
      end>
    Variables = <
      item
        Name = ' User'
        Value = Null
      end
      item
        Name = 'LinhasImpressas'
        Value = Null
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 72.000000000000000000
      PaperHeight = 3276.000000000000000000
      PaperSize = 256
      TopMargin = 0.500000000000000000
      Frame.Typ = []
      EndlessHeight = True
      LargeDesignHeight = True
      MirrorMode = []
      PrintIfEmpty = False
      OnBeforePrint = 'Page1OnBeforePrint'
      object ValorTributos: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 17.007874020000000000
        Top = 1028.032160000000000000
        Width = 272.126160000000000000
        OnBeforePrint = 'ValorTributosOnBeforePrint'
        RowCount = 1
        Stretched = True
        object Memo17: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Top = 1.889763780000067000
          Width = 272.126160000000000000
          Height = 13.228346460000000000
          StretchMode = smActualHeight
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            
              'Tributos Incidentes (Lei Federal 12.741/2012): R$ [CalculoImpost' +
              'o."vTotTrib" #n%2,2f] [CalculoImposto."VTribFonte"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
      end
      object MensagemFiscal: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 16.897632910000000000
        Top = 238.110390000000000000
        Visible = False
        Width = 272.126160000000000000
        RowCount = 1
        Stretched = True
        object Memo6: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Width = 272.126160000000000000
          Height = 15.118120000000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Fill.BackColor = clSilver
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."MensagemFiscal"]')
          ParentFont = False
          WordBreak = True
          VAlign = vaCenter
        end
      end
      object QRCode: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 120.944881890000000000
        Top = 733.228820000000000000
        Width = 272.126160000000000000
        RowCount = 1
        object ImgQrCode1: TfrxPictureView
          Align = baWidth
          AllowVectorExport = True
          Top = 1.889763779999953000
          Width = 272.126160000000000000
          Height = 117.165322600000000000
          Center = True
          Frame.Color = clFuchsia
          Frame.Typ = []
          HightQuality = False
          Transparent = False
          TransparentColor = clWhite
        end
      end
      object DadosProdutos: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.834648110000000000
        Top = 328.819110000000000000
        Width = 272.126160000000000000
        OnBeforePrint = 'DadosProdutosOnBeforePrint'
        DataSetName = 'DadosProdutos'
        RowCount = 0
        Stretched = True
        object MemDescricaoProd: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          ShiftMode = smDontShift
          Width = 272.126160000000000000
          Height = 11.338582680000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[DadosProdutos."CProd"] [DadosProdutos."DescricaoProduto"]')
          ParentFont = False
        end
        object memqCom: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Top = 11.496065429999990000
          Width = 79.370093390000000000
          Height = 11.338582680000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[DadosProdutos."QCom"] [DadosProdutos."UCom"]')
          ParentFont = False
          WordWrap = False
        end
        object memvUnCom: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Left = 79.370093390000000000
          Top = 11.496065429999990000
          Width = 94.488188980000000000
          Height = 11.338582680000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[DadosProdutos."VUnCom"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo140: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Left = 173.858282370000000000
          Top = 11.496065429999990000
          Width = 98.267877630000040000
          Height = 11.338582680000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[DadosProdutos."VProd"]')
          ParentFont = False
          WordWrap = False
        end
      end
      object DadosProdutosHeader: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 27.590560940000000000
        Top = 279.685220000000000000
        Width = 272.126160000000000000
        Condition = 'DadosProdutos."ChaveNFe"'
        object Memo116: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 272.126160000000000000
          Height = 27.590560940000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'C'#211'DIGO')
          ParentFont = False
          WordWrap = False
        end
        object Memo121: TfrxMemoView
          AllowVectorExport = True
          Left = 56.692913390000000000
          Top = 14.472448269999970000
          Width = 22.677165350000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'UN')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo123: TfrxMemoView
          AllowVectorExport = True
          Left = 79.370078740000000000
          Top = 14.472448269999970000
          Width = 94.488188980000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'VL.UNIT')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo117: TfrxMemoView
          AllowVectorExport = True
          Left = 68.472440940000000000
          Top = 1.354328269999996000
          Width = 204.094659060000000000
          Height = 13.228346460000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'DESCRI'#199#195'O')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo122: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Top = 14.472448269999970000
          Width = 56.692913390000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          GapY = 2.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            'QTD')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo125: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Left = 173.858267720000000000
          Top = 14.472448269999970000
          Width = 98.267892280000040000
          Height = 11.338572910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          GapY = 2.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            'VL.TOTAL')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object DadosPagamentoHeader: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 74.834645669291300000
        Top = 472.441250000000000000
        Width = 272.126160000000000000
        Condition = 'DadosProdutos."ChaveNFe"'
        ReprintOnNewPage = True
        object memTitDadosPagamento: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Top = 0.559059999999988100
          Width = 128.504020000000000000
          Height = 46.488210940000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 3.000000000000000000
          Memo.UTF8W = (
            'Qtde. Total de Itens'
            'Valor Total R$'
            'Descontos R$'
            'Acr'#233'scimos R$')
          ParentFont = False
          WordWrap = False
        end
        object memDadosPagamento: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 128.504020000000000000
          Top = 0.559059999999988100
          Width = 143.622140000000000000
          Height = 46.488210940000000000
          DataSetName = 'Parametros'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 3.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[Parametros."QtdeItens"]'
            '[<CalculoImposto."VProd"> + <ISSQN."vServ"> #n%2,2f]'
            
              '[<CalculoImposto."VDesc"> + <CalculoImposto."vICMSDeson"> #n%2,2' +
              'f]'
            
              '[<CalculoImposto."VOutro"> + <CalculoImposto."VFrete"> + <Calcul' +
              'oImposto."VSeg"> #n%2,2f]')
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
        object Memo7: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Top = 47.133890000000010000
          Width = 128.504020000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'Valor a Pagar R$')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Top = 62.252009999999990000
          Width = 128.504020000000000000
          Height = 11.338590000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'FORMA DE PAGAMENTO ')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 128.504020000000000000
          Top = 47.133890000000010000
          Width = 143.622140000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[<CalculoImposto."ValorApagar"> #n%2,2f]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 128.504020000000000000
          Top = 62.362244999999970000
          Width = 143.622140000000000000
          Height = 11.338590000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            'VALOR PAGO R$')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object DadosPagamento: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 14.740159920000000000
        Top = 570.709030000000000000
        Width = 272.126160000000000000
        OnBeforePrint = 'DadosPagamentoOnBeforePrint'
        DataSetName = 'Pagamento'
        RowCount = 0
        Stretched = True
        object Memo19: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Top = 0.110233780000044100
          Width = 128.504020000000000000
          Height = 12.472440940000000000
          DataSetName = 'Pagamento'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2m'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 3.000000000000000000
          Memo.UTF8W = (
            '[Pagamento."tPag"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 128.504020000000000000
          Top = 0.110233780000044100
          Width = 143.622140000000000000
          Height = 12.472440940000000000
          DataSetName = 'Pagamento'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 3.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[Pagamento."vPag"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 71.811070000000000000
        Top = 18.897650000000000000
        Width = 272.126160000000000000
        OnBeforePrint = 'ReportTitle1OnBeforePrint'
        PrintChildIfInvisible = True
        Stretched = True
      end
      object Observacoes: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 15.118120000000000000
        Top = 1069.606990000000000000
        Width = 272.126160000000000000
        Filter = '<InformacoesAdicionais."OBS"> <> '#39#39
        RowCount = 1
        Stretched = True
        object Memo21: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Width = 272.126160000000000000
          Height = 15.118120000000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[InformacoesAdicionais."OBS"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 64.708720000000000000
        Top = 113.385900000000000000
        Width = 272.126160000000000000
        Stretched = True
        object Memo9: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Top = 52.488250000000010000
          Width = 272.126160000000000000
          Height = 11.338590000000000000
          StretchMode = smActualHeight
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'Documento Auxiliar da Nota Fiscal de Consumidor Eletr'#244'nica')
          ParentFont = False
          WordBreak = True
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Left = 57.692950000000000000
          Width = 214.433210000000000000
          Height = 51.023631810000000000
          StretchMode = smActualHeight
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          LineSpacing = 4.000000000000000000
          Memo.UTF8W = (
            'CNPJ: [Emitente."CNPJ"] '
            '[Emitente."XNome"]'
            '[Emitente."XLgr"], [Emitente."nro"] - [Emitente."xBairro"]'
            
              '[Emitente."XMun"], [Emitente."UF"] [IIF(<Emitente."Fone"><>'#39#39','#39'F' +
              'one: '#39'+<Emitente."Fone">,'#39#39')]')
          ParentFont = False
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
            end>
        end
        object ImgLogo: TfrxPictureView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 1.440939999999998000
          Width = 56.692950000000000000
          Height = 49.133890000000000000
          Center = True
          DataField = 'LogoCarregado'
          DataSetName = 'Parametros'
          Frame.Typ = []
          HightQuality = False
          Transparent = False
          TransparentColor = clWhite
        end
      end
      object IdentificacaoQrCodeNormal: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 102.047224570000000000
        Top = 608.504330000000000000
        Width = 272.126160000000000000
        OnBeforePrint = 'IdentificacaoOnBeforePrint'
        RowCount = 1
        Stretched = True
        object Memo46: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Top = 0.110189839999975500
          Width = 272.126160000000000000
          Height = 15.118110240000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          GapX = 5.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'Consulte pela chave de acesso em')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo1: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Top = 15.881880000000020000
          Width = 272.126160000000000000
          Height = 11.338590000000000000
          StretchMode = smActualHeight
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."URL"]')
          ParentFont = False
          WordBreak = True
          VAlign = vaBottom
        end
        object Memo4: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Top = 53.590599999999990000
          Width = 272.126160000000000000
          Height = 22.677180000000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            
              'NFC-e n'#186' [Identificacao."NNF"] S'#233'rie [Identificacao."Serie" #n#0' +
              '00] [Identificacao."DEmi"]'
            '[Parametros."DescricaoViaEstabelec"]'
            '[InformacoesAdicionais."MensagemSEFAZ"]')
          ParentFont = False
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
        object Memo23: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Top = 28.133872910000040000
          Width = 272.126160000000000000
          Height = 11.338590000000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."Chave"]')
          ParentFont = False
          WordBreak = True
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Top = 40.913419999999970000
          Width = 272.126160000000000000
          Height = 9.448779840000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          GapX = 5.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Destinatario."Consumidor"]')
          ParentFont = False
          WordBreak = True
          VAlign = vaCenter
        end
        object memDadosAutorizacao1: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Top = 78.385814569999970000
          Width = 272.126160000000000000
          Height = 22.677180000000000000
          OnBeforePrint = 'memDadosAutorizacaoOnBeforePrint'
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'Protocolo de autoriza'#231#227'o: [Parametros."nProt"]'
            'Data de autoriza'#231#227'o: [Parametros."dhRecbto"] ')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
      end
      object IdentificacaoQrCodeLateral: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 129.259842519685000000
        Top = 876.850960000000000000
        Visible = False
        Width = 272.126160000000000000
        OnBeforePrint = 'IdentificacaoOnBeforePrint'
        RowCount = 1
        Stretched = True
        object Memo24: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Top = 0.110189839999975500
          Width = 272.126160000000000000
          Height = 11.338580240000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          GapX = 5.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'Consulte pela chave de acesso em')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo25: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Top = 11.881880000000020000
          Width = 272.126160000000000000
          Height = 7.559050240000000000
          StretchMode = smActualHeight
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."URL"]')
          ParentFont = False
          WordBreak = True
          VAlign = vaCenter
        end
        object Memo26: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Left = 109.606370000000000000
          Top = 52.692949999999990000
          Width = 162.519790000000000000
          Height = 56.692950000000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'NFC-e n'#186' [Identificacao."NNF"]'
            'S'#233'rie [Identificacao."Serie" #n#000]'
            '[Identificacao."DEmi"]'
            '[Parametros."DescricaoViaEstabelec"]'
            '[InformacoesAdicionais."MensagemSEFAZ"]')
          ParentFont = False
          WordBreak = True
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
        object Memo27: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Top = 22.354342910000010000
          Width = 272.126160000000000000
          Height = 7.559050240000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."Chave"]')
          ParentFont = False
          WordBreak = True
          VAlign = vaCenter
        end
        object Memo28: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Left = 109.606370000000000000
          Top = 31.795300000000000000
          Width = 162.519790000000000000
          Height = 20.787369840000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          GapX = 5.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Destinatario."Consumidor"]')
          ParentFont = False
          WordBreak = True
          VAlign = vaCenter
        end
        object memDadosAutorizacao2: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Left = 109.606370000000000000
          Top = 111.503934570000000000
          Width = 162.519790000000000000
          Height = 15.118120000000000000
          OnBeforePrint = 'memDadosAutorizacaoOnBeforePrint'
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'Prot. autoriza'#231#227'o:  [Parametros."nProt"]'
            'Data autoriza'#231#227'o: [Parametros."dhRecbto"] ')
          ParentFont = False
          WordBreak = True
          WordWrap = False
          Formats = <
            item
            end
            item
            end>
        end
        object ImgQrCode2: TfrxPictureView
          AllowVectorExport = True
          Top = 31.692949999999990000
          Width = 109.606370000000000000
          Height = 95.622047240000000000
          Center = True
          Frame.Color = clFuchsia
          Frame.Typ = []
          HightQuality = False
          Transparent = False
          TransparentColor = clWhite
        end
      end
      object DadosDesconto: TfrxDetailData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 26.456710000000000000
        Top = 374.173470000000000000
        Width = 272.126160000000000000
        RowCount = 1
        object Memo29: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          ShiftMode = smDontShift
          Left = 170.078962280000000000
          Width = 102.047197720000000000
          Height = 11.338582680000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '- [DadosProdutos."vDesc"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo30: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          ShiftMode = smDontShift
          Width = 170.078962280000000000
          Height = 11.338582680000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            'Desconto')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          ShiftMode = smDontShift
          Left = 170.078962280000000000
          Top = 11.338582677165390000
          Width = 102.047197720000000000
          Height = 11.338582680000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[<DadosProdutos."Valorliquido">]')
          ParentFont = False
          WordWrap = False
        end
        object Memo15: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          ShiftMode = smDontShift
          Top = 11.338582680000000000
          Width = 170.078962280000000000
          Height = 11.338582680000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            'Valor l'#237'quido')
          ParentFont = False
          WordWrap = False
        end
      end
      object DadosAcrescimo: TfrxDetailData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 26.456710000000000000
        Top = 423.307360000000000000
        Width = 272.126160000000000000
        RowCount = 1
        object Memo31: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Left = 170.078962280000000000
          Width = 102.047197720000000000
          Height = 11.338582680000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '+ [DadosProdutos."VOutro"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 71.811070000000000000
          Width = 98.267892280000000000
          Height = 11.338582680000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            'Acr'#233'scimo')
          ParentFont = False
          WordWrap = False
        end
        object Memo16: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Left = 170.078962280000000000
          Top = 11.338590000000010000
          Width = 102.047197720000000000
          Height = 11.338582680000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[<DadosProdutos."ValorAcrescimos">]')
          ParentFont = False
          WordWrap = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 71.811070000000000000
          Top = 11.338590000000010000
          Width = 98.267892280000000000
          Height = 11.338582680000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            'Valor l'#237'quido')
          ParentFont = False
          WordWrap = False
        end
      end
      object Rodape: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 17.007883780000000000
        Top = 1107.402290000000000000
        Width = 272.126160000000000000
        PrintIfDetailEmpty = True
        RowCount = 1
        Stretched = True
        object Memo3: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Top = 1.889763780000067000
          Width = 272.126160000000000000
          Height = 11.338590000000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Parametros."Sistema"] [Parametros."Site"]')
          ParentFont = False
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
      '    tb_nota_fiscal_cupom.nfc_modelo,'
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
    Top = 262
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
    object fdqryLISTA_CUPONSNFC_MODELO: TStringField
      FieldName = 'NFC_MODELO'
      Origin = 'NFC_MODELO'
      Size = 10
    end
  end
  object dsLISTA_CUPONS: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CUPONS
    Left = 95
    Top = 309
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
    Left = 95
    Top = 354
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
      FieldName = 'CFII_UNIDADE'
      Origin = 'CFII_UNIDADE'
      Size = 3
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
    Left = 95
    Top = 403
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
    Top = 262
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
    Top = 309
  end
  object fdqryTB_NOTA_FISCAL_ITEM_DI: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalEmitida
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_item_di.nfdi_empresa,'
      '    tb_nota_fiscal_item_di.nfdi_nota_fiscal,'
      '    tb_nota_fiscal_item_di.nfdi_item,'
      '    tb_nota_fiscal_item_di.nfdi_numero,'
      '    tb_nota_fiscal_item_di.nfdi_dt_di,'
      '    tb_nota_fiscal_item_di.nfdi_local_desemb,'
      '    tb_nota_fiscal_item_di.nfdi_uf_desemb,'
      '    tb_nota_fiscal_item_di.nfdi_dt_desemb,'
      '    tb_nota_fiscal_item_di.nfdi_via_transp,'
      '    tb_nota_fiscal_item_di.nfdi_valor_afrmm,'
      '    tb_nota_fiscal_item_di.nfdi_intermedio,'
      '    tb_nota_fiscal_item_di.nfdi_cnpj_adq,'
      '    tb_nota_fiscal_item_di.nfdi_uf_adq,'
      '    tb_nota_fiscal_item_di.nfdi_exportador,'
      '    tb_nota_fiscal_item_di.nfdi_adicao,'
      '    tb_nota_fiscal_item_di.nfdi_cod_fabricante,'
      '    tb_nota_fiscal_item_di.nfdi_valor_desc,'
      '    tb_nota_fiscal_item_di.nfdi_drawback'
      'from tb_nota_fiscal_item_di'
      'where '
      '   ('
      '      (tb_nota_fiscal_item_di.nfdi_empresa = :nfdi_empresa)'
      '   and '
      
        '      (tb_nota_fiscal_item_di.nfdi_nota_fiscal = :nfdi_nota_fisc' +
        'al)'
      '   and '
      '      (tb_nota_fiscal_item_di.nfdi_item = :nfdi_item)'
      '   )')
    Left = 600
    Top = 262
    ParamData = <
      item
        Name = 'NFDI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'NFDI_NOTA_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
        Value = 10
      end
      item
        Name = 'NFDI_ITEM'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
    object fdqryTB_NOTA_FISCAL_ITEM_DINFDI_EMPRESA: TIntegerField
      FieldName = 'NFDI_EMPRESA'
      Origin = 'NFDI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_FISCAL_ITEM_DINFDI_NOTA_FISCAL: TIntegerField
      DisplayLabel = 'Nota Fiscal'
      FieldName = 'NFDI_NOTA_FISCAL'
      Origin = 'NFDI_NOTA_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_FISCAL_ITEM_DINFDI_ITEM: TIntegerField
      DisplayLabel = 'Item'
      FieldName = 'NFDI_ITEM'
      Origin = 'NFDI_ITEM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_FISCAL_ITEM_DINFDI_NUMERO: TStringField
      DisplayLabel = 'N'#250'meroDI'
      FieldName = 'NFDI_NUMERO'
      Origin = 'NFDI_NUMERO'
      Size = 10
    end
    object fdqryTB_NOTA_FISCAL_ITEM_DINFDI_DT_DI: TDateField
      DisplayLabel = 'Data DI'
      FieldName = 'NFDI_DT_DI'
      Origin = 'NFDI_DT_DI'
    end
    object fdqryTB_NOTA_FISCAL_ITEM_DINFDI_LOCAL_DESEMB: TStringField
      DisplayLabel = 'Local Desembarque'
      FieldName = 'NFDI_LOCAL_DESEMB'
      Origin = 'NFDI_LOCAL_DESEMB'
      Size = 60
    end
    object fdqryTB_NOTA_FISCAL_ITEM_DINFDI_DT_DESEMB: TDateField
      DisplayLabel = 'Data Desembarque'
      FieldName = 'NFDI_DT_DESEMB'
      Origin = 'NFDI_DT_DESEMB'
    end
    object fdqryTB_NOTA_FISCAL_ITEM_DINFDI_VIA_TRANSP: TIntegerField
      DisplayLabel = 'Via de Transporte'
      FieldName = 'NFDI_VIA_TRANSP'
      Origin = 'NFDI_VIA_TRANSP'
    end
    object fdqryTB_NOTA_FISCAL_ITEM_DINFDI_VALOR_AFRMM: TBCDField
      DisplayLabel = 'Valor AFRMM'
      FieldName = 'NFDI_VALOR_AFRMM'
      Origin = 'NFDI_VALOR_AFRMM'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEM_DINFDI_INTERMEDIO: TIntegerField
      DisplayLabel = 'Interm'#233'dio'
      FieldName = 'NFDI_INTERMEDIO'
      Origin = 'NFDI_INTERMEDIO'
    end
    object fdqryTB_NOTA_FISCAL_ITEM_DINFDI_CNPJ_ADQ: TStringField
      DisplayLabel = 'CNPJ Adquirente'
      FieldName = 'NFDI_CNPJ_ADQ'
      Origin = 'NFDI_CNPJ_ADQ'
      Size = 14
    end
    object fdqryTB_NOTA_FISCAL_ITEM_DINFDI_UF_ADQ: TStringField
      DisplayLabel = 'UF Adquirente'
      FieldName = 'NFDI_UF_ADQ'
      Origin = 'NFDI_UF_ADQ'
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEM_DINFDI_EXPORTADOR: TStringField
      DisplayLabel = 'C'#243'digo Exportador'
      FieldName = 'NFDI_EXPORTADOR'
      Origin = 'NFDI_EXPORTADOR'
      Size = 60
    end
    object fdqryTB_NOTA_FISCAL_ITEM_DINFDI_ADICAO: TIntegerField
      DisplayLabel = 'Adi'#231#227'o'
      FieldName = 'NFDI_ADICAO'
      Origin = 'NFDI_ADICAO'
    end
    object fdqryTB_NOTA_FISCAL_ITEM_DINFDI_COD_FABRICANTE: TStringField
      DisplayLabel = 'C'#243'digo Fabricante'
      FieldName = 'NFDI_COD_FABRICANTE'
      Origin = 'NFDI_COD_FABRICANTE'
      Size = 60
    end
    object fdqryTB_NOTA_FISCAL_ITEM_DINFDI_VALOR_DESC: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'NFDI_VALOR_DESC'
      Origin = 'NFDI_VALOR_DESC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEM_DINFDI_DRAWBACK: TStringField
      DisplayLabel = 'Drawback'
      FieldName = 'NFDI_DRAWBACK'
      Origin = 'NFDI_DRAWBACK'
      Size = 11
    end
    object fdqryTB_NOTA_FISCAL_ITEM_DINFDI_UF_DESEMB: TStringField
      DisplayLabel = 'UF Desembarque'
      FieldName = 'NFDI_UF_DESEMB'
      Origin = 'NFDI_UF_DESEMB'
      Size = 2
    end
  end
  object dsTB_NOTA_FISCAL_ITEM_DI: TDataSource
    DataSet = fdqryTB_NOTA_FISCAL_ITEM_DI
    Left = 600
    Top = 309
  end
  object dsLISTA_NFCE_PGTO: TDataSource
    Left = 600
    Top = 403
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
    object fdqry1: TIntegerField
      FieldName = 'NFE_EMPRESA'
      Origin = 'NFE_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqry2: TIntegerField
      FieldName = 'NFE_NOTAFISCAL'
      Origin = 'NFE_NOTAFISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqry3: TStringField
      FieldName = 'NFE_STATUS'
      Origin = 'NFE_STATUS'
      Size = 1
    end
    object fdqry4: TStringField
      DisplayWidth = 44
      FieldName = 'NFE_CHAVE_ACESSO'
      Origin = 'NFE_CHAVE_ACESSO'
      EditMask = '#### #### #### #### #### #### #### #### #### #### ####;0'
      Size = 44
    end
    object fdqry5: TStringField
      FieldName = 'NFE_PROTOCOLO_AUT'
      Origin = 'NFE_PROTOCOLO_AUT'
      Size = 50
    end
    object fdqry6: TStringField
      FieldName = 'NFE_RECIBO'
      Origin = 'NFE_RECIBO'
      Size = 50
    end
    object fdqry7: TIntegerField
      FieldName = 'NFE_COD_RETORNO'
      Origin = 'NFE_COD_RETORNO'
    end
    object fdqry8: TStringField
      FieldName = 'NFE_MSG_RETORNO'
      Origin = 'NFE_MSG_RETORNO'
      Size = 200
    end
    object fdqry9: TStringField
      FieldName = 'NFE_CAMINHO_PDF'
      Origin = 'NFE_CAMINHO_PDF'
      Size = 200
    end
    object fdqry10: TStringField
      FieldName = 'NFE_CAMINHO_XML'
      Origin = 'NFE_CAMINHO_XML'
      Size = 200
    end
    object fdqry11: TStringField
      FieldName = 'NFE_CAMINHO_XML_AUT'
      Origin = 'NFE_CAMINHO_XML_AUT'
      Size = 200
    end
    object fdqry12: TStringField
      FieldName = 'NFE_CAMINHO_XML_CANC'
      Origin = 'NFE_CAMINHO_XML_CANC'
      Size = 200
    end
    object fdqry13: TSQLTimeStampField
      FieldName = 'NFE_DATA_HORA_CANC'
      Origin = 'NFE_DATA_HORA_CANC'
    end
    object fdqry14: TStringField
      FieldName = 'NFE_MOTIVO_CANCELAMENTO'
      Origin = 'NFE_MOTIVO_CANCELAMENTO'
      Size = 200
    end
    object fdqry15: TIntegerField
      FieldName = 'NFE_USUARIO'
      Origin = 'NFE_USUARIO'
    end
    object fdqry16: TStringField
      FieldName = 'NFE_PROTOCOLO_CANC'
      Origin = 'NFE_PROTOCOLO_CANC'
      Size = 50
    end
    object fdqry17: TIntegerField
      FieldName = 'NFE_USUARIO_CANCEL'
      Origin = 'NFE_USUARIO_CANCEL'
    end
    object fdqry18: TIntegerField
      FieldName = 'NFE_AMBIENTE'
      Origin = 'NFE_AMBIENTE'
    end
    object fdqry19: TIntegerField
      FieldName = 'NFE_FORMA_EMISSAO'
      Origin = 'NFE_FORMA_EMISSAO'
    end
    object fdqry20: TStringField
      FieldName = 'NFE_CAMINHO_XML_CCE'
      Origin = 'NFE_CAMINHO_XML_CCE'
      Size = 200
    end
    object fdqry21: TSQLTimeStampField
      FieldName = 'NFE_DATA_HORA_CCE'
      Origin = 'NFE_DATA_HORA_CCE'
    end
    object fdqry22: TStringField
      FieldName = 'NFE_PROTOCOLO_CCE'
      Origin = 'NFE_PROTOCOLO_CCE'
      Size = 50
    end
    object fdqry23: TIntegerField
      FieldName = 'NFE_SEQUENCIA_CCE'
      Origin = 'NFE_SEQUENCIA_CCE'
    end
    object fdqry24: TSQLTimeStampField
      FieldName = 'NFE_DATA_HORA_TRANS'
      Origin = 'NFE_DATA_HORA_TRANS'
    end
    object fdqry25: TBlobField
      DisplayLabel = 'XML'
      FieldName = 'NFE_XML'
      Origin = 'NFE_XML'
    end
    object fdqry26: TBlobField
      DisplayLabel = 'XML Cancelamento'
      FieldName = 'NFE_XML_CANC'
      Origin = 'NFE_XML_CANC'
    end
    object fdqry27: TBlobField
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
  object fdqryLISTA_NFCe: TFDQuery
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
      '    tb_nota_fiscal_cupom.nfc_modelo,'
      '    tb_nota_fiscal_cupom.nfc_num_nfce,'
      '    tb_nota_fiscal_cupom.nfc_id_nfce,'
      '    tb_nota_fiscal.nf_serie,'
      '    tb_nota_fiscal.nf_cliente,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_nota_fiscal.nf_id,'
      '    tb_nota_fiscal.nf_valor_total,'
      '    tb_nota_fiscal_nfe.nfe_chave_acesso'
      'from tb_nota_fiscal_cupom'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal_cupom.nfc_e' +
        'mpresa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_cupom.nf' +
        'c_id_nfce = tb_nota_fiscal.nf_id)'
      
        '   left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal_nfe.nfe' +
        '_empresa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_nfe.nf' +
        'e_notafiscal = tb_nota_fiscal.nf_id)'
      
        '   left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb' +
        '_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_client' +
        'e.cli_id)'
      'where '
      '   ('
      '      (tb_nota_fiscal_cupom.nfc_empresa = :nfc_empresa)'
      '   and '
      '      (tb_nota_fiscal_cupom.nfc_nota_fiscal = :nfc_nota_fiscal)'
      '   and'
      '      (tb_nota_fiscal.nf_status <> '#39'C'#39')'
      '   )'
      'order by tb_nota_fiscal_cupom.nfc_id desc, tb_nota_fiscal.nf_id')
    Left = 258
    Top = 262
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
    object fdqryLISTA_NFCeNFC_EMPRESA: TIntegerField
      FieldName = 'NFC_EMPRESA'
      Origin = 'NFC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NFCeNFC_ID: TIntegerField
      FieldName = 'NFC_ID'
      Origin = 'NFC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NFCeNFC_NOTA_FISCAL: TIntegerField
      FieldName = 'NFC_NOTA_FISCAL'
      Origin = 'NFC_NOTA_FISCAL'
      Required = True
    end
    object fdqryLISTA_NFCeNFC_ECF: TIntegerField
      Alignment = taCenter
      FieldName = 'NFC_ECF'
      Origin = 'NFC_ECF'
      Required = True
    end
    object fdqryLISTA_NFCeNFC_DT_VENDA: TDateField
      FieldName = 'NFC_DT_VENDA'
      Origin = 'NFC_DT_VENDA'
      Required = True
    end
    object fdqryLISTA_NFCeNFC_COO: TStringField
      FieldName = 'NFC_COO'
      Origin = 'NFC_COO'
      Size = 6
    end
    object fdqryLISTA_NFCeNFC_MODELO: TStringField
      Alignment = taCenter
      FieldName = 'NFC_MODELO'
      Origin = 'NFC_MODELO'
      Size = 10
    end
    object fdqryLISTA_NFCeNF_SERIE: TIntegerField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NFCeNF_CLIENTE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_CLIENTE'
      Origin = 'NF_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NFCeCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_NFCeNF_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NFCeNF_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NF_VALOR_TOTAL'
      Origin = 'NF_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCeNFC_NUM_NFCE: TIntegerField
      FieldName = 'NFC_NUM_NFCE'
      Origin = 'NFC_NUM_NFCE'
    end
    object fdqryLISTA_NFCeNFC_ID_NFCE: TIntegerField
      FieldName = 'NFC_ID_NFCE'
      Origin = 'NFC_ID_NFCE'
    end
    object fdqryLISTA_NFCeNFE_CHAVE_ACESSO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFE_CHAVE_ACESSO'
      Origin = 'NFE_CHAVE_ACESSO'
      ProviderFlags = []
      ReadOnly = True
      Size = 44
    end
  end
  object dsLISTA_NFCe: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_NFCe
    Left = 258
    Top = 309
  end
  object fdqryLISTA_NFCe_ITENS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalEmitida
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_cupom.nfc_nota_fiscal,'
      '    tb_nota_fiscal.nf_id,'
      '    tb_nota_fiscal_item.nfi_sequencia,'
      '    tb_nota_fiscal_item.nfi_produto,'
      '    tb_nota_fiscal_item.nfi_produto_digitado,'
      '    tb_produto.prd_descricao,'
      '    tb_nota_fiscal_item.nfi_unidade,'
      '    tb_nota_fiscal_item.nfi_quantidade,'
      '    tb_nota_fiscal_item.nfi_valor_unitario,'
      '    tb_nota_fiscal_item.nfi_valor_total'
      'from tb_nota_fiscal_cupom'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal_cupom.nfc_e' +
        'mpresa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_cupom.nf' +
        'c_id_nfce = tb_nota_fiscal.nf_id)'
      
        '   left outer join tb_nota_fiscal_item on (tb_nota_fiscal.nf_emp' +
        'resa = tb_nota_fiscal_item.nfi_empresa) and (tb_nota_fiscal.nf_i' +
        'd = tb_nota_fiscal_item.nfi_nota_fiscal)'
      
        '   left outer join tb_produto on (tb_nota_fiscal_item.nfi_empres' +
        'a = tb_produto.prd_empresa) and (tb_nota_fiscal_item.nfi_produto' +
        ' = tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_nota_fiscal_cupom.nfc_empresa = :nfc_empresa)'
      '   and '
      '      (tb_nota_fiscal_cupom.nfc_nota_fiscal = :nfc_nota_fiscal)'
      '   )'
      
        'order by tb_nota_fiscal_cupom.nfc_id desc, tb_nota_fiscal.nf_id,' +
        ' tb_nota_fiscal_item.nfi_sequencia')
    Left = 258
    Top = 354
    ParamData = <
      item
        Name = 'NFC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'NFC_NOTA_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_NFCe_ITENSNFC_NOTA_FISCAL: TIntegerField
      FieldName = 'NFC_NOTA_FISCAL'
      Origin = 'NFC_NOTA_FISCAL'
      Required = True
    end
    object fdqryLISTA_NFCe_ITENSNF_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NFCe_ITENSNFI_SEQUENCIA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_SEQUENCIA'
      Origin = 'NFI_SEQUENCIA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NFCe_ITENSNFI_PRODUTO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_PRODUTO'
      Origin = 'NFI_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NFCe_ITENSNFI_PRODUTO_DIGITADO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_PRODUTO_DIGITADO'
      Origin = 'NFI_PRODUTO_DIGITADO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NFCe_ITENSPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 120
    end
    object fdqryLISTA_NFCe_ITENSNFI_UNIDADE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_UNIDADE'
      Origin = 'NFI_UNIDADE'
      ProviderFlags = []
      ReadOnly = True
      Size = 4
    end
    object fdqryLISTA_NFCe_ITENSNFI_QUANTIDADE: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_QUANTIDADE'
      Origin = 'NFI_QUANTIDADE'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_NFCe_ITENSNFI_VALOR_UNITARIO: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_VALOR_UNITARIO'
      Origin = 'NFI_VALOR_UNITARIO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 10
    end
    object fdqryLISTA_NFCe_ITENSNFI_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      DisplayWidth = 19
      FieldName = 'NFI_VALOR_TOTAL'
      Origin = 'NFI_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
  end
  object dsLISTA_NFCe_ITENS: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_NFCe_ITENS
    Left = 258
    Top = 403
  end
  object fdqryREL_NF_INUTILIZADA: TFDQuery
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
      '    tb_nota_fiscal_nfe_inut.nfein_usuario'
      'from tb_nota_fiscal_nfe_inut'
      'where'
      '   ('
      '      (tb_nota_fiscal_nfe_inut.nfein_empresa = :nfein_empresa)'
      '   and'
      
        '      (tb_nota_fiscal_nfe_inut.nfein_dt_inutilizacao between :da' +
        'tainicial and :datafinal)'
      '   )'
      'order by tb_nota_fiscal_nfe_inut.nfein_dt_inutilizacao'
      ''
      '')
    Left = 960
    Top = 354
    ParamData = <
      item
        Name = 'NFEIN_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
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
    object fdqryREL_NF_INUTILIZADANFEIN_EMPRESA: TIntegerField
      FieldName = 'NFEIN_EMPRESA'
      Origin = 'NFEIN_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_NF_INUTILIZADANFEIN_MODELO: TStringField
      FieldName = 'NFEIN_MODELO'
      Origin = 'NFEIN_MODELO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 2
    end
    object fdqryREL_NF_INUTILIZADANFEIN_SERIE: TIntegerField
      FieldName = 'NFEIN_SERIE'
      Origin = 'NFEIN_SERIE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_NF_INUTILIZADANFEIN_NR_INICIAL: TIntegerField
      FieldName = 'NFEIN_NR_INICIAL'
      Origin = 'NFEIN_NR_INICIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_NF_INUTILIZADANFEIN_NR_FINAL: TIntegerField
      FieldName = 'NFEIN_NR_FINAL'
      Origin = 'NFEIN_NR_FINAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_NF_INUTILIZADANFEIN_DT_INUTILIZACAO: TDateField
      FieldName = 'NFEIN_DT_INUTILIZACAO'
      Origin = 'NFEIN_DT_INUTILIZACAO'
    end
    object fdqryREL_NF_INUTILIZADANFEIN_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'NFEIN_DT_LANCAMENTO'
      Origin = 'NFEIN_DT_LANCAMENTO'
    end
    object fdqryREL_NF_INUTILIZADANFEIN_JUSTIFICATIVA: TStringField
      FieldName = 'NFEIN_JUSTIFICATIVA'
      Origin = 'NFEIN_JUSTIFICATIVA'
      Size = 100
    end
    object fdqryREL_NF_INUTILIZADANFEIN_USUARIO: TIntegerField
      FieldName = 'NFEIN_USUARIO'
      Origin = 'NFEIN_USUARIO'
    end
  end
  object frxdbREL_NF_INUTILIZADA: TfrxDBDataset
    UserName = 'frxDBDatasetREL_NF_INUTILIZADA'
    CloseDataSource = False
    FieldAliases.Strings = (
      'NFEIN_EMPRESA=NFEIN_EMPRESA'
      'NFEIN_MODELO=NFEIN_MODELO'
      'NFEIN_SERIE=NFEIN_SERIE'
      'NFEIN_NR_INICIAL=NFEIN_NR_INICIAL'
      'NFEIN_NR_FINAL=NFEIN_NR_FINAL'
      'NFEIN_DT_INUTILIZACAO=NFEIN_DT_INUTILIZACAO'
      'NFEIN_DT_LANCAMENTO=NFEIN_DT_LANCAMENTO'
      'NFEIN_JUSTIFICATIVA=NFEIN_JUSTIFICATIVA'
      'NFEIN_USUARIO=NFEIN_USUARIO')
    DataSet = fdqryREL_NF_INUTILIZADA
    BCDToCurrency = False
    DataSetOptions = []
    Left = 960
    Top = 403
  end
  object frxREL_NF_INUTILIZADA: TfrxReport
    Version = '2023.1'
    ParentReport = 'Repositorio\Minas Rio\Source\View\Rel\RelatorioPadraoRetrato.fr3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42016.732355763900000000
    ReportOptions.LastChange = 43966.397515532400000000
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
    Left = 960
    Top = 452
    Datasets = <
      item
        DataSet = frxdbREL_NF_INUTILIZADA
        DataSetName = 'frxDBDatasetREL_NF_INUTILIZADA'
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
    object RelNotasInutilizadas: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      TitleBeforeHeader = False
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 112.385841420000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo2: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 112.385841420000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 212.071120000000000000
          Top = 89.708661420000000000
          Width = 453.543600000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Nome Fantasia / Apelido')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 4.456710000000000000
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
        object vDescFiltro: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 38.692950000000000000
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
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 68.708720000000000000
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
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 155.740260000000000000
          Top = 68.708763940000000000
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
        object Date: TfrxMemoView
          AllowVectorExport = True
          Left = 68.811070000000000000
          Top = 68.708763940000000000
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
        object Time: TfrxMemoView
          AllowVectorExport = True
          Left = 198.094620000000000000
          Top = 68.708720000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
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
        object vNomeEmpresa: TfrxMemoView
          AllowVectorExport = True
          Left = 397.291590000000000000
          Top = 8.795300000000000000
          Width = 359.055350000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Top = 84.661417322834600000
          Width = 755.906000000000000000
          Height = 2.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 1.708720000000000000
          Top = 89.708661420000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Nr Inicial')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 63.960730000000000000
          Top = 89.708661420000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Nr Final')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 125.653680000000000000
          Top = 89.708661420000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt Inutilizado')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897637800000000000
        Top = 298.582870000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbREL_NF_INUTILIZADA
        DataSetName = 'frxDBDatasetREL_NF_INUTILIZADA'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object frxDBClienteCLI_FANTASIA_APELIDO: TfrxMemoView
          AllowVectorExport = True
          Left = 1.708720000000000000
          Top = 2.559060000000000000
          Width = 60.472480000000000000
          Height = 13.228346460000000000
          DataField = 'NFEIN_NR_INICIAL'
          DataSet = frxdbREL_NF_INUTILIZADA
          DataSetName = 'frxDBDatasetREL_NF_INUTILIZADA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_NF_INUTILIZADA."NFEIN_NR_INICIAL"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBClienteCLI_LIMITE_CREDITO: TfrxMemoView
          AllowVectorExport = True
          Left = 63.960730000000000000
          Top = 2.559060000000000000
          Width = 60.472480000000000000
          Height = 13.228346460000000000
          DataField = 'NFEIN_NR_FINAL'
          DataSet = frxdbREL_NF_INUTILIZADA
          DataSetName = 'frxDBDatasetREL_NF_INUTILIZADA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_NF_INUTILIZADA."NFEIN_NR_FINAL"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 125.653680000000000000
          Top = 2.559060000000000000
          Width = 75.590600000000000000
          Height = 13.228346460000000000
          DataField = 'NFEIN_DT_INUTILIZACAO'
          DataSet = frxdbREL_NF_INUTILIZADA
          DataSetName = 'frxDBDatasetREL_NF_INUTILIZADA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_NF_INUTILIZADA."NFEIN_DT_INUTILIZACAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 212.071120000000000000
          Top = 2.559060000000000000
          Width = 453.543600000000000000
          Height = 13.228346460000000000
          DataField = 'NFEIN_JUSTIFICATIVA'
          DataSet = frxdbREL_NF_INUTILIZADA
          DataSetName = 'frxDBDatasetREL_NF_INUTILIZADA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_NF_INUTILIZADA."NFEIN_JUSTIFICATIVA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 26.456692910000000000
        Top = 468.661720000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 1.779530000000000000
          Top = 2.000000000000000000
          Width = 154.960730000000000000
          Height = 22.677180000000000000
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
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 680.315400000000000000
          Top = 2.000000000000000000
          Width = 75.590600000000000000
          Height = 22.677180000000000000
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
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 30.614173228346500000
        Top = 192.756030000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetREL_NF_INUTILIZADA."NFEIN_MODELO"'
        ReprintOnNewPage = True
        object Memo1: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Top = 0.377952755905512000
          Width = 755.906000000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Fill.BackColor = clMoneyGreen
          HAlign = haCenter
          Memo.UTF8W = (
            'Modelo: [frxDBDatasetREL_NF_INUTILIZADA."NFEIN_MODELO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object GroupHeader2: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 30.236220472440900000
        Top = 245.669450000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetREL_NF_INUTILIZADA."NFEIN_SERIE"'
        ReprintOnNewPage = True
        object Memo11: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = clInfoBk
          HAlign = haCenter
          Memo.UTF8W = (
            'S'#233'rie: [frxDBDatasetREL_NF_INUTILIZADA."NFEIN_SERIE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 385.512060000000000000
        Width = 755.906000000000000000
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 1.779527560000000000
          Top = 1.000000000000000000
          Width = 170.078850000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Total Geral: [COUNT(MasterData1)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object GroupFooter2: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 340.157700000000000000
        Width = 755.906000000000000000
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 1.779527560000000000
          Top = 1.000000000000000000
          Width = 170.078850000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Total Reg.: [COUNT(MasterData1)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
    end
  end
  object ECFBuscaPeso: TACBrBAL
    Modelo = balToledo
    Porta = 'COM4'
    Left = 776
    Top = 309
  end
  object fdqryLISTA_XML_CONTADOR: TFDQuery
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
      '    tb_nota_fiscal.nf_pre_venda,'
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
      '    tb_nota_fiscal.nf_aliq_cred_icms,'
      '    tb_nota_fiscal.nf_valor_cred_icms,'
      '    tb_nota_fiscal_nfe.nfe_cod_retorno,'
      '    tb_nota_fiscal_nfe.nfe_caminho_pdf,'
      '    tb_nota_fiscal_nfe.nfe_caminho_xml,'
      '    tb_nota_fiscal_nfe.nfe_xml,'
      '    tb_nota_fiscal_nfe.nfe_chave_acesso,'
      
        '    coalesce(tb_cliente.cli_id, tb_fornecedor.for_id) as nf_cod_' +
        'dest,'
      
        '    case when coalesce(tb_nota_fiscal.nf_cliente_avulso, '#39'N'#39') <>' +
        ' '#39'S'#39' then coalesce('#39'CLI: '#39'||tb_cliente.cli_rsocial_nome, '#39'FOR: '#39 +
        '||tb_fornecedor.for_rsocial_nome)'
      
        '                                                                ' +
        '     else '#39'CLI: '#39' || tb_nota_fiscal.nf_avulso_razao'
      '    end as nf_destinatario,'
      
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
      '    tb_nota_fiscal.nf_carga,'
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
        '= tb_nota_fiscal_nfe.nfe_notafiscal)   '
      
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
      '   and'
      '      (tb_nota_fiscal.nf_modelo = :nf_modelo)'
      '   and'
      '      (tb_nota_fiscal.nf_data_saida between :data1 and :data2)'
      '   and'
      
        '      ((tb_nota_fiscal.nf_status = '#39'T'#39') or (tb_nota_fiscal.nf_st' +
        'atus = '#39'E'#39'))'
      '   )'
      'order by tb_nota_fiscal.nf_serie desc')
    Left = 600
    Top = 452
    ParamData = <
      item
        Name = 'NF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NF_MODELO'
        DataType = ftString
        ParamType = ptInput
        Size = 2
      end
      item
        Name = 'DATA1'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA2'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_XML_CONTADORNF_SELECIONADO: TStringField
      FieldName = 'NF_SELECIONADO'
      Origin = 'NF_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_XML_CONTADORNF_EMPRESA: TIntegerField
      FieldName = 'NF_EMPRESA'
      Origin = 'NF_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_XML_CONTADORNF_ID: TIntegerField
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_XML_CONTADORNF_FINALIDADE: TIntegerField
      FieldName = 'NF_FINALIDADE'
      Origin = 'NF_FINALIDADE'
    end
    object fdqryLISTA_XML_CONTADORNF_ENTRADA_SAIDA: TStringField
      FieldName = 'NF_ENTRADA_SAIDA'
      Origin = 'NF_ENTRADA_SAIDA'
      Size = 1
    end
    object fdqryLISTA_XML_CONTADORNF_MODELO: TStringField
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      Size = 2
    end
    object fdqryLISTA_XML_CONTADORNF_SERIE: TIntegerField
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
    end
    object fdqryLISTA_XML_CONTADORNF_SUBSERIE: TStringField
      FieldName = 'NF_SUBSERIE'
      Origin = 'NF_SUBSERIE'
      Size = 2
    end
    object fdqryLISTA_XML_CONTADORNF_NUMERO: TIntegerField
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
    end
    object fdqryLISTA_XML_CONTADORNF_DT_EMISSAO: TDateField
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
    end
    object fdqryLISTA_XML_CONTADORNF_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'NF_DT_LANCAMENTO'
      Origin = 'NF_DT_LANCAMENTO'
    end
    object fdqryLISTA_XML_CONTADORNF_NATUREZA_OPERACAO: TIntegerField
      FieldName = 'NF_NATUREZA_OPERACAO'
      Origin = 'NF_NATUREZA_OPERACAO'
    end
    object fdqryLISTA_XML_CONTADORNF_PEDIDO_VENDA: TIntegerField
      FieldName = 'NF_PEDIDO_VENDA'
      Origin = 'NF_PEDIDO_VENDA'
    end
    object fdqryLISTA_XML_CONTADORNF_PRE_VENDA: TIntegerField
      FieldName = 'NF_PRE_VENDA'
      Origin = 'NF_PRE_VENDA'
    end
    object fdqryLISTA_XML_CONTADORNF_DATA_SAIDA: TDateField
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
    end
    object fdqryLISTA_XML_CONTADORNF_HORA_SAIDA: TTimeField
      FieldName = 'NF_HORA_SAIDA'
      Origin = 'NF_HORA_SAIDA'
    end
    object fdqryLISTA_XML_CONTADORNF_CLIENTE: TIntegerField
      FieldName = 'NF_CLIENTE'
      Origin = 'NF_CLIENTE'
    end
    object fdqryLISTA_XML_CONTADORNF_FORNECEDOR: TIntegerField
      FieldName = 'NF_FORNECEDOR'
      Origin = 'NF_FORNECEDOR'
    end
    object fdqryLISTA_XML_CONTADORNF_VOLUME: TIntegerField
      FieldName = 'NF_VOLUME'
      Origin = 'NF_VOLUME'
    end
    object fdqryLISTA_XML_CONTADORNF_ESPECIE: TStringField
      FieldName = 'NF_ESPECIE'
      Origin = 'NF_ESPECIE'
      Size = 60
    end
    object fdqryLISTA_XML_CONTADORNF_MARCA: TStringField
      FieldName = 'NF_MARCA'
      Origin = 'NF_MARCA'
      Size = 60
    end
    object fdqryLISTA_XML_CONTADORNF_NUMERACAO: TStringField
      FieldName = 'NF_NUMERACAO'
      Origin = 'NF_NUMERACAO'
      Size = 60
    end
    object fdqryLISTA_XML_CONTADORNF_PESO_LIQUIDO: TBCDField
      FieldName = 'NF_PESO_LIQUIDO'
      Origin = 'NF_PESO_LIQUIDO'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_XML_CONTADORNF_PESO_BRUTO: TBCDField
      FieldName = 'NF_PESO_BRUTO'
      Origin = 'NF_PESO_BRUTO'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_XML_CONTADORNF_TRANSPORTADOR: TIntegerField
      FieldName = 'NF_TRANSPORTADOR'
      Origin = 'NF_TRANSPORTADOR'
    end
    object fdqryLISTA_XML_CONTADORNF_PLACA: TStringField
      FieldName = 'NF_PLACA'
      Origin = 'NF_PLACA'
      Size = 8
    end
    object fdqryLISTA_XML_CONTADORNF_TIPO_FRETE: TIntegerField
      FieldName = 'NF_TIPO_FRETE'
      Origin = 'NF_TIPO_FRETE'
    end
    object fdqryLISTA_XML_CONTADORNF_FORMA_PAGTO: TIntegerField
      FieldName = 'NF_FORMA_PAGTO'
      Origin = 'NF_FORMA_PAGTO'
    end
    object fdqryLISTA_XML_CONTADORNF_DADOS_ADICIONAIS: TBlobField
      FieldName = 'NF_DADOS_ADICIONAIS'
      Origin = 'NF_DADOS_ADICIONAIS'
    end
    object fdqryLISTA_XML_CONTADORNF_VALOR_BC_ICMS_FRETE: TBCDField
      FieldName = 'NF_VALOR_BC_ICMS_FRETE'
      Origin = 'NF_VALOR_BC_ICMS_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_XML_CONTADORNF_VALOR_ICMS_FRETE: TBCDField
      FieldName = 'NF_VALOR_ICMS_FRETE'
      Origin = 'NF_VALOR_ICMS_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_XML_CONTADORNF_VALOR_PRODUTOS: TBCDField
      FieldName = 'NF_VALOR_PRODUTOS'
      Origin = 'NF_VALOR_PRODUTOS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_XML_CONTADORNF_VALOR_BC_ICMS: TBCDField
      FieldName = 'NF_VALOR_BC_ICMS'
      Origin = 'NF_VALOR_BC_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_XML_CONTADORNF_VALOR_ICMS: TBCDField
      FieldName = 'NF_VALOR_ICMS'
      Origin = 'NF_VALOR_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_XML_CONTADORNF_VALOR_BC_ST: TBCDField
      FieldName = 'NF_VALOR_BC_ST'
      Origin = 'NF_VALOR_BC_ST'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_XML_CONTADORNF_VALOR_ST: TBCDField
      FieldName = 'NF_VALOR_ST'
      Origin = 'NF_VALOR_ST'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_XML_CONTADORNF_VALOR_BC_IPI: TBCDField
      FieldName = 'NF_VALOR_BC_IPI'
      Origin = 'NF_VALOR_BC_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_XML_CONTADORNF_VALOR_IPI: TBCDField
      FieldName = 'NF_VALOR_IPI'
      Origin = 'NF_VALOR_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_XML_CONTADORNF_VALOR_DESPESAS: TBCDField
      FieldName = 'NF_VALOR_DESPESAS'
      Origin = 'NF_VALOR_DESPESAS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_XML_CONTADORNF_VALOR_DESCONTO: TBCDField
      FieldName = 'NF_VALOR_DESCONTO'
      Origin = 'NF_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_XML_CONTADORNF_VALOR_FRETE: TBCDField
      FieldName = 'NF_VALOR_FRETE'
      Origin = 'NF_VALOR_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_XML_CONTADORNF_VALOR_SEGURO: TBCDField
      FieldName = 'NF_VALOR_SEGURO'
      Origin = 'NF_VALOR_SEGURO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_XML_CONTADORNF_VALOR_TOTAL: TBCDField
      FieldName = 'NF_VALOR_TOTAL'
      Origin = 'NF_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_XML_CONTADORNF_ALIQ_CRED_ICMS: TBCDField
      FieldName = 'NF_ALIQ_CRED_ICMS'
      Origin = 'NF_ALIQ_CRED_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_XML_CONTADORNF_VALOR_CRED_ICMS: TBCDField
      FieldName = 'NF_VALOR_CRED_ICMS'
      Origin = 'NF_VALOR_CRED_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_XML_CONTADORNFE_COD_RETORNO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFE_COD_RETORNO'
      Origin = 'NFE_COD_RETORNO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_XML_CONTADORNFE_CAMINHO_PDF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFE_CAMINHO_PDF'
      Origin = 'NFE_CAMINHO_PDF'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryLISTA_XML_CONTADORNFE_CAMINHO_XML: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFE_CAMINHO_XML'
      Origin = 'NFE_CAMINHO_XML'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryLISTA_XML_CONTADORNFE_XML: TBlobField
      AutoGenerateValue = arDefault
      FieldName = 'NFE_XML'
      Origin = 'NFE_XML'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_XML_CONTADORNF_COD_DEST: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_COD_DEST'
      Origin = 'NF_COD_DEST'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_XML_CONTADORNF_DESTINATARIO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_DESTINATARIO'
      Origin = 'NF_DESTINATARIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 105
    end
    object fdqryLISTA_XML_CONTADORNF_UF_ESTADO_DESTINATARIO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_UF_ESTADO_DESTINATARIO'
      Origin = 'NF_UF_ESTADO_DESTINATARIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_XML_CONTADORFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_XML_CONTADORCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_XML_CONTADORNF_EMAIL_DEST: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_EMAIL_DEST'
      Origin = 'NF_EMAIL_DEST'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_XML_CONTADORNF_STATUS: TStringField
      FieldName = 'NF_STATUS'
      Origin = 'NF_STATUS'
      Size = 1
    end
    object fdqryLISTA_XML_CONTADORNOP_DESCRICAO_NF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOP_DESCRICAO_NF'
      Origin = 'NOP_DESCRICAO_NF'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_XML_CONTADORNOP_CFOP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOP_CFOP'
      Origin = 'NOP_CFOP'
      ProviderFlags = []
      ReadOnly = True
      Size = 4
    end
    object fdqryLISTA_XML_CONTADORNF_CARGA: TIntegerField
      FieldName = 'NF_CARGA'
      Origin = 'NF_CARGA'
    end
    object fdqryLISTA_XML_CONTADORNOP_GERA_FINANCEIRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOP_GERA_FINANCEIRO'
      Origin = 'NOP_GERA_FINANCEIRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_XML_CONTADORNFE_CHAVE_ACESSO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFE_CHAVE_ACESSO'
      Origin = 'NFE_CHAVE_ACESSO'
      ProviderFlags = []
      ReadOnly = True
      Size = 44
    end
    object fdqryLISTA_XML_CONTADORNF_XML_VALIDADO: TStringField
      Alignment = taCenter
      FieldKind = fkInternalCalc
      FieldName = 'NF_XML_VALIDADO'
      Size = 1
    end
  end
  object dsLISTA_XMLCONTADOR: TDataSource
    DataSet = fdqryLISTA_XML_CONTADOR
    Left = 600
    Top = 497
  end
  object fdqryREL_NF_RESUMO_CFOP: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalEmitida
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_item.nfi_cfop,'
      '    tb_nota_fiscal_item.nfi_icms_aliq,'
      
        '    COALESCE(tb_nota_fiscal_item.nfi_icms_csosn, tb_nota_fiscal_' +
        'item.nfi_icms_origem || tb_nota_fiscal_item.nfi_icms_cst) AS cst' +
        '_csosn,'
      
        '    SUM(COALESCE(tb_nota_fiscal_item.nfi_icms_valor, 0)) AS nfi_' +
        'icms_valor,'
      
        '    SUM(COALESCE(tb_nota_fiscal_item.nfi_valor_total, 0)) AS nfi' +
        '_valor_total'
      'from tb_nota_fiscal_item'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal.nf_empresa ' +
        '= tb_nota_fiscal_item.nfi_empresa) and (tb_nota_fiscal.nf_id = t' +
        'b_nota_fiscal_item.nfi_nota_fiscal)'
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_em' +
        'presa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf' +
        '_natureza_operacao = tb_natureza_operacao.nop_id)'
      'where'
      ''
      '   ('
      '      (tb_nota_fiscal_item.nfi_empresa = :nf_empresa)'
      '    and'
      '      (tb_nota_fiscal.nf_dt_emissao between :data1 and  :data2)'
      '    and'
      '      (tb_nota_fiscal.nf_modelo = '#39'65'#39')'
      '    and'
      '      (tb_nota_fiscal_item.nfi_valor_total > 0)'
      '   )'
      
        'group by tb_nota_fiscal_item.nfi_cfop, tb_nota_fiscal_item.nfi_i' +
        'cms_aliq, cst_csosn')
    Left = 776
    Top = 354
    ParamData = <
      item
        Name = 'NF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATA1'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA2'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryREL_NF_RESUMO_CFOPNFI_CFOP: TStringField
      FieldName = 'NFI_CFOP'
      Origin = 'NFI_CFOP'
      Size = 4
    end
    object fdqryREL_NF_RESUMO_CFOPNFI_ICMS_ALIQ: TBCDField
      FieldName = 'NFI_ICMS_ALIQ'
      Origin = 'NFI_ICMS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryREL_NF_RESUMO_CFOPCST_CSOSN: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CST_CSOSN'
      Origin = 'CST_CSOSN'
      ProviderFlags = []
      ReadOnly = True
      Size = 4
    end
    object fdqryREL_NF_RESUMO_CFOPNFI_ICMS_VALOR: TBCDField
      FieldName = 'NFI_ICMS_VALOR'
      Origin = 'NFI_ICMS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryREL_NF_RESUMO_CFOPNFI_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_VALOR_TOTAL'
      Origin = 'NFI_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
  end
  object fdqryREL_NF_RESUMO_PGTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalEmitida
    SQL.Strings = (
      'select'
      '  pdescricao_pgto,'
      '  sum(coalesce(pvalor_recebido, 0)) as nfce_valor_recebido'
      'from sp_rel_nf_resumo_pgto(:pempresa,'
      '                           :pentradasaida,'
      '                           :pnumeronf,'
      '                           :pnatop,'
      '                           :pdestrem,'
      '                           :pcliente,'
      '                           :pfornecedor,'
      '                           :pproduto,'
      '                           :pgrupo,'
      '                           :pnumeroserie,'
      '                           :pemissaoinicial,'
      '                           :pemissaofinal)'
      'group by pdescricao_pgto')
    Left = 776
    Top = 452
    ParamData = <
      item
        Name = 'PEMPRESA'
        DataType = ftString
        ParamType = ptInput
        Size = 10
        Value = Null
      end
      item
        Name = 'PENTRADASAIDA'
        DataType = ftString
        ParamType = ptInput
        Size = 10
      end
      item
        Name = 'PNUMERONF'
        DataType = ftString
        ParamType = ptInput
        Size = 10
      end
      item
        Name = 'PNATOP'
        DataType = ftString
        ParamType = ptInput
        Size = 10
      end
      item
        Name = 'PDESTREM'
        DataType = ftString
        ParamType = ptInput
        Size = 10
      end
      item
        Name = 'PCLIENTE'
        DataType = ftString
        ParamType = ptInput
        Size = 10
      end
      item
        Name = 'PFORNECEDOR'
        DataType = ftString
        ParamType = ptInput
        Size = 10
      end
      item
        Name = 'PPRODUTO'
        DataType = ftString
        ParamType = ptInput
        Size = 10
      end
      item
        Name = 'PGRUPO'
        DataType = ftString
        ParamType = ptInput
        Size = 10
      end
      item
        Name = 'PNUMEROSERIE'
        DataType = ftString
        ParamType = ptInput
        Size = 10
      end
      item
        Name = 'PEMISSAOINICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'PEMISSAOFINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryREL_NF_RESUMO_PGTOPDESCRICAO_PGTO: TStringField
      FieldName = 'PDESCRICAO_PGTO'
      Origin = 'PDESCRICAO_PGTO'
      Size = 50
    end
    object fdqryREL_NF_RESUMO_PGTONFCE_VALOR_RECEBIDO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFCE_VALOR_RECEBIDO'
      Origin = 'NFCE_VALOR_RECEBIDO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object frxdbREL_NF_RESUMO_CFOP: TfrxDBDataset
    UserName = 'frxDBDatasetREL_NF_RESUMO_CFOP'
    CloseDataSource = False
    FieldAliases.Strings = (
      'NFI_CFOP=NFI_CFOP'
      'NFI_ICMS_ALIQ=NFI_ICMS_ALIQ'
      'CST_CSOSN=CST_CSOSN'
      'NFI_ICMS_VALOR=NFI_ICMS_VALOR'
      'NFI_VALOR_TOTAL=NFI_VALOR_TOTAL')
    DataSet = fdqryREL_NF_RESUMO_CFOP
    BCDToCurrency = False
    DataSetOptions = []
    Left = 776
    Top = 403
  end
  object frxdbREL_NF_RESUMO_PGTO: TfrxDBDataset
    UserName = 'frxDBDatasetREL_NF_RESUMO_PGTO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PDESCRICAO_PGTO=PDESCRICAO_PGTO'
      'NFCE_VALOR_RECEBIDO=NFCE_VALOR_RECEBIDO')
    DataSet = fdqryREL_NF_RESUMO_PGTO
    BCDToCurrency = False
    DataSetOptions = []
    Left = 776
    Top = 497
  end
  object fdqryLISTA_NFCE_PGTO: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select'
      '    tb_orcamento_parcela.orcp_especie_moeda,'
      '    tb_orcamento_parcela.orcp_forma_pagto_nfe,'
      '    tb_orcamento_parcela.orcp_valor,'
      '    tb_orcamento.orc_valor_troco'
      'from tb_nota_fiscal'
      
        '   left outer join tb_orcamento on (tb_nota_fiscal.nf_empresa = ' +
        'tb_orcamento.orc_empresa) and (tb_nota_fiscal.nf_id = tb_orcamen' +
        'to.orc_nota_fiscal)'
      
        '   left outer join tb_orcamento_parcela on (tb_orcamento.orc_emp' +
        'resa = tb_orcamento_parcela.orcp_empresa) and (tb_orcamento.orc_' +
        'id = tb_orcamento_parcela.orcp_orcamento)'
      'where'
      '   ('
      '      (tb_nota_fiscal.nf_empresa = :pev_empresa)'
      '   and '
      '      (tb_nota_fiscal.nf_id = :pev_nota_fiscal)'
      '   and'
      '      (tb_nota_fiscal.nf_modelo = '#39'65'#39')'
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
  object fdqryPESQUISA_NFCE_ITEM: TFDQuery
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
      '    tb_nota_fiscal_item.nfi_status,'
      '    tb_nota_fiscal_item.nfi_produto_digitado,'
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
      '    tb_nota_fiscal_item.nfi_ipi_bc,'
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
      '    tb_nota_fiscal_item.nfi_bc_ii,'
      '    tb_nota_fiscal_item.nfi_valor_ii,'
      '    tb_nota_fiscal_item.nfi_valor_iof,'
      '    tb_nota_fiscal_item.nfi_aliq_ii,'
      '    tb_nota_fiscal_item.nfi_desp_aduaneiras,'
      '    tb_nota_fiscal_item.nfi_codigo_fci,'
      '    tb_nota_fiscal_item.nfi_conteudo_importacao,'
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
      '    tb_nota_fiscal_item.nfi_icms_valor_op,'
      '    tb_nota_fiscal_item.nfi_icms_dif_aliq,'
      '    tb_nota_fiscal_item.nfi_icms_dif_valor,'
      '    tb_nota_fiscal_item.nfi_mot_deson,'
      '    tb_nota_fiscal_item.nfi_cod_benef,'
      '    tb_nota_fiscal_item.nfi_valor_desconto_rateado,'
      '    tb_nota_fiscal_item.nfi_valor_despesas_rateado,'
      '    tb_produto.prd_descricao    '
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
    Left = 439
    Top = 452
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
    object fdqryPESQUISA_NFCE_ITEMNFI_EMPRESA: TIntegerField
      FieldName = 'NFI_EMPRESA'
      Origin = 'NFI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_NOTA_FISCAL: TIntegerField
      FieldName = 'NFI_NOTA_FISCAL'
      Origin = 'NFI_NOTA_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'NFI_SEQUENCIA'
      Origin = 'NFI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_PRODUTO: TIntegerField
      DisplayLabel = 'C'#243'd. Produto'
      FieldName = 'NFI_PRODUTO'
      Origin = 'NFI_PRODUTO'
      Required = True
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Item'
      DisplayWidth = 120
      FieldName = 'NFI_DESCRICAO'
      Origin = 'NFI_DESCRICAO'
      Size = 120
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'NFI_QUANTIDADE'
      Origin = 'NFI_QUANTIDADE'
      DisplayFormat = ',0.0000####'
      EditFormat = ',0.0000####'
      Precision = 18
      Size = 6
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_VALOR_UNITARIO: TFMTBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'NFI_VALOR_UNITARIO'
      Origin = 'NFI_VALOR_UNITARIO'
      DisplayFormat = ',0.0000######'
      EditFormat = ',0.0000######'
      Precision = 18
      Size = 10
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_FCP_BC: TBCDField
      DisplayLabel = 'BC FCP'
      FieldName = 'NFI_FCP_BC'
      Origin = 'NFI_FCP_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_PERC_ST: TBCDField
      FieldName = 'NFI_PERC_ST'
      Origin = 'NFI_PERC_ST'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_FCP_ST_RET_VALOR: TBCDField
      DisplayLabel = 'FCP ST RET Valor'
      FieldName = 'NFI_FCP_ST_RET_VALOR'
      Origin = 'NFI_FCP_ST_RET_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_FCP_ST_RET_ALIQ: TBCDField
      DisplayLabel = 'FCP ST RET Aliq.'
      FieldName = 'NFI_FCP_ST_RET_ALIQ'
      Origin = 'NFI_FCP_ST_RET_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_FCP_ST_RET_BC: TBCDField
      DisplayLabel = 'FCP ST RET BC'
      FieldName = 'NFI_FCP_ST_RET_BC'
      Origin = 'NFI_FCP_ST_RET_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_FCP_ST_VALOR: TBCDField
      DisplayLabel = 'FCP ST Valor'
      FieldName = 'NFI_FCP_ST_VALOR'
      Origin = 'NFI_FCP_ST_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_FCP_ST_ALIQ: TBCDField
      DisplayLabel = 'FCP ST Aliq.'
      FieldName = 'NFI_FCP_ST_ALIQ'
      Origin = 'NFI_FCP_ST_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_FCP_ST_BC: TBCDField
      DisplayLabel = 'FCP ST BC'
      FieldName = 'NFI_FCP_ST_BC'
      Origin = 'NFI_FCP_ST_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_FCP_ICMS_VALOR: TBCDField
      DisplayLabel = 'FCP ICMS Valor'
      FieldName = 'NFI_FCP_ICMS_VALOR'
      Origin = 'NFI_FCP_ICMS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_FCP_ICMS_ALIQ: TBCDField
      DisplayLabel = 'FCP ICMS Aliq.'
      FieldName = 'NFI_FCP_ICMS_ALIQ'
      Origin = 'NFI_FCP_ICMS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_FCP_ICMS_BC: TBCDField
      DisplayLabel = 'FCP ICMS BC'
      FieldName = 'NFI_FCP_ICMS_BC'
      Origin = 'NFI_FCP_ICMS_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      DisplayWidth = 19
      FieldName = 'NFI_VALOR_DESCONTO'
      Origin = 'NFI_VALOR_DESCONTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_VALOR_DESPESAS: TBCDField
      DisplayLabel = 'Outras Desp.'
      FieldName = 'NFI_VALOR_DESPESAS'
      Origin = 'NFI_VALOR_DESPESAS'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_VALOR_SEGURO: TBCDField
      DisplayLabel = 'Valor Seguro'
      FieldName = 'NFI_VALOR_SEGURO'
      Origin = 'NFI_VALOR_SEGURO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_VALOR_FRETE: TBCDField
      DisplayLabel = 'Valor Frete'
      FieldName = 'NFI_VALOR_FRETE'
      Origin = 'NFI_VALOR_FRETE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'NFI_VALOR_TOTAL'
      Origin = 'NFI_VALOR_TOTAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_CFOP: TStringField
      DisplayLabel = 'CFOP'
      FieldName = 'NFI_CFOP'
      Origin = 'NFI_CFOP'
      Size = 4
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_NCM: TStringField
      DisplayLabel = 'NCM'
      FieldName = 'NFI_NCM'
      Origin = 'NFI_NCM'
      Size = 8
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_UNIDADE: TStringField
      DisplayLabel = 'UN'
      FieldName = 'NFI_UNIDADE'
      Origin = 'NFI_UNIDADE'
      Size = 3
    end
    object fdqryPESQUISA_NFCE_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Produto'
      DisplayWidth = 40
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_VALOR_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'NFI_VALOR_SUB_TOTAL'
      Origin = 'NFI_VALOR_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'NFI_TIPO_PRODUTO'
      Origin = 'NFI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_ICMS_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'NFI_ICMS_ORIGEM'
      Origin = 'NFI_ICMS_ORIGEM'
      Size = 1
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_ICMS_CSOSN: TStringField
      DisplayLabel = 'CSOSN'
      FieldName = 'NFI_ICMS_CSOSN'
      Origin = 'NFI_ICMS_CSOSN'
      Size = 4
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_ICMS_CST: TStringField
      DisplayLabel = 'CST'
      FieldName = 'NFI_ICMS_CST'
      Origin = 'NFI_ICMS_CST'
      Size = 3
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_ICMS_BC: TBCDField
      DisplayLabel = 'BC ICMS'
      FieldName = 'NFI_ICMS_BC'
      Origin = 'NFI_ICMS_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_ICMS_VALOR: TBCDField
      DisplayLabel = 'Valor ICMS'
      FieldName = 'NFI_ICMS_VALOR'
      Origin = 'NFI_ICMS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_ICMS_ALIQ: TBCDField
      DisplayLabel = 'Aliq.ICMS'
      FieldName = 'NFI_ICMS_ALIQ'
      Origin = 'NFI_ICMS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_ICMS_CRED_ALIQ: TBCDField
      DisplayLabel = 'Aliq. Cr'#233'dito ICMS'
      FieldName = 'NFI_ICMS_CRED_ALIQ'
      Origin = 'NFI_ICMS_CRED_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_ICMS_CRED_VALOR: TBCDField
      DisplayLabel = 'Cr'#233'd. ICMS'
      FieldName = 'NFI_ICMS_CRED_VALOR'
      Origin = 'NFI_ICMS_CRED_VALOR'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_IPI_VALOR: TBCDField
      DisplayLabel = 'Valor IPI'
      FieldName = 'NFI_IPI_VALOR'
      Origin = 'NFI_IPI_VALOR'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_IPI_ALIQ: TBCDField
      DisplayLabel = 'Aliq. IPI'
      FieldName = 'NFI_IPI_ALIQ'
      Origin = 'NFI_IPI_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_ICMS_ST_BC: TBCDField
      DisplayLabel = 'BC ICMS ST'
      FieldName = 'NFI_ICMS_ST_BC'
      Origin = 'NFI_ICMS_ST_BC'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_ICMS_ST_VALOR: TBCDField
      DisplayLabel = 'Valor ICMS ST'
      FieldName = 'NFI_ICMS_ST_VALOR'
      Origin = 'NFI_ICMS_ST_VALOR'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_ICMS_ST_ALIQ: TBCDField
      DisplayLabel = 'Aliq. ICMS'
      FieldName = 'NFI_ICMS_ST_ALIQ'
      Origin = 'NFI_ICMS_ST_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_VALOR_IMPOSTOS: TBCDField
      DisplayLabel = 'Valor Impostos'
      FieldName = 'NFI_VALOR_IMPOSTOS'
      Origin = 'NFI_VALOR_IMPOSTOS'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_IPI_CST: TStringField
      DisplayLabel = 'IPI CST'
      FieldName = 'NFI_IPI_CST'
      Origin = 'NFI_IPI_CST'
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_PIS_CST: TStringField
      DisplayLabel = 'PIS CST'
      FieldName = 'NFI_PIS_CST'
      Origin = 'NFI_PIS_CST'
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_PIS_BC: TBCDField
      DisplayLabel = 'PIS BC'
      FieldName = 'NFI_PIS_BC'
      Origin = 'NFI_PIS_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_PIS_ALIQ: TBCDField
      DisplayLabel = 'PIS (%)'
      FieldName = 'NFI_PIS_ALIQ'
      Origin = 'NFI_PIS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_PIS_VALOR: TBCDField
      DisplayLabel = 'Valor PIS'
      FieldName = 'NFI_PIS_VALOR'
      Origin = 'NFI_PIS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_CONFINS_CST: TStringField
      DisplayLabel = 'COFINS CST'
      FieldName = 'NFI_CONFINS_CST'
      Origin = 'NFI_CONFINS_CST'
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_CONFINS_BC: TBCDField
      DisplayLabel = 'COFINS BC'
      FieldName = 'NFI_CONFINS_BC'
      Origin = 'NFI_CONFINS_BC'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_CONFINS_ALIQ: TBCDField
      DisplayLabel = 'COFINS (%)'
      FieldName = 'NFI_CONFINS_ALIQ'
      Origin = 'NFI_CONFINS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_CONFINS_VALOR: TBCDField
      DisplayLabel = 'Valor COFINS'
      FieldName = 'NFI_CONFINS_VALOR'
      Origin = 'NFI_CONFINS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_QTDE_ESTOQUE: TFMTBCDField
      DisplayLabel = 'Qtde Mov. Estoque'
      FieldName = 'NFI_QTDE_ESTOQUE'
      Origin = 'NFI_QTDE_ESTOQUE'
      DisplayFormat = ',0.000000'
      EditFormat = ',0.000000'
      Precision = 18
      Size = 6
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_FATOR_CONVERSAO: TStringField
      DisplayLabel = 'Fator Convers'#227'o'
      FieldName = 'NFI_FATOR_CONVERSAO'
      Origin = 'NFI_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_QTDE_CONVERSAO: TBCDField
      DisplayLabel = 'Qtde Conv.'
      FieldName = 'NFI_QTDE_CONVERSAO'
      Origin = 'NFI_QTDE_CONVERSAO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_ICMS_MVA: TBCDField
      DisplayLabel = 'MVA(%)'
      FieldName = 'NFI_ICMS_MVA'
      Origin = 'NFI_ICMS_MVA'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_ICMS_RED_BC: TBCDField
      DisplayLabel = 'Red. BC'
      FieldName = 'NFI_ICMS_RED_BC'
      Origin = 'NFI_ICMS_RED_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_ICMS_ST_RED_BC: TBCDField
      DisplayLabel = 'Red. BC ST'
      FieldName = 'NFI_ICMS_ST_RED_BC'
      Origin = 'NFI_ICMS_ST_RED_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_PESO_LIQUIDO: TBCDField
      DisplayLabel = 'Peso L'#237'quido'
      FieldName = 'NFI_PESO_LIQUIDO'
      Origin = 'NFI_PESO_LIQUIDO'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
      Size = 3
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_ICMS_DESON_VALOR: TBCDField
      FieldName = 'NFI_ICMS_DESON_VALOR'
      Origin = 'NFI_ICMS_DESON_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_COD_BENEF: TStringField
      FieldName = 'NFI_COD_BENEF'
      Origin = 'NFI_COD_BENEF'
      Size = 10
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'NFI_PESO_BRUTO'
      Origin = 'NFI_PESO_BRUTO'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
      Size = 3
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_METRAGEM_CUBICA: TBCDField
      DisplayLabel = 'Metragem C'#250'bica'
      FieldName = 'NFI_METRAGEM_CUBICA'
      Origin = 'NFI_METRAGEM_CUBICA'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_CEST: TStringField
      DisplayLabel = 'CEST'
      FieldName = 'NFI_CEST'
      Origin = 'NFI_CEST'
      Size = 7
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_ICMS_ALIQ_UF_DEST: TBCDField
      DisplayLabel = 'Aliq. ICMS UF Dest'
      FieldName = 'NFI_ICMS_ALIQ_UF_DEST'
      Origin = 'NFI_ICMS_ALIQ_UF_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_ICMS_PARTILHA: TBCDField
      DisplayLabel = 'Part. ICMS Dest'
      FieldName = 'NFI_ICMS_PARTILHA'
      Origin = 'NFI_ICMS_PARTILHA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_ICMS_VALOR_DIFAL: TBCDField
      DisplayLabel = 'Valor Difal'
      FieldName = 'NFI_ICMS_VALOR_DIFAL'
      Origin = 'NFI_ICMS_VALOR_DIFAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_ICMS_VALOR_UF_DEST: TBCDField
      DisplayLabel = 'Valor ICMS UF Dest.'
      FieldName = 'NFI_ICMS_VALOR_UF_DEST'
      Origin = 'NFI_ICMS_VALOR_UF_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_ICMS_VALOR_UF_ORIGEM: TBCDField
      DisplayLabel = 'Valor ICMS UF Origem'
      FieldName = 'NFI_ICMS_VALOR_UF_ORIGEM'
      Origin = 'NFI_ICMS_VALOR_UF_ORIGEM'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_FCP_ALIQ: TBCDField
      DisplayLabel = 'Al'#237'quota FCP'
      FieldName = 'NFI_FCP_ALIQ'
      Origin = 'NFI_FCP_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_FCP_VALOR: TBCDField
      DisplayLabel = 'Valor FCP'
      FieldName = 'NFI_FCP_VALOR'
      Origin = 'NFI_FCP_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_ICMS_BC_UF_DEST: TBCDField
      DisplayLabel = 'BC ICMS UF Dest'
      FieldName = 'NFI_ICMS_BC_UF_DEST'
      Origin = 'NFI_ICMS_BC_UF_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_ICMS_ALIQ_INTER: TBCDField
      DisplayLabel = 'Aliq. ICMS Inter.'
      FieldName = 'NFI_ICMS_ALIQ_INTER'
      Origin = 'NFI_ICMS_ALIQ_INTER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_BC_II: TBCDField
      DisplayLabel = 'BC II'
      FieldName = 'NFI_BC_II'
      Origin = 'NFI_BC_II'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_VALOR_II: TBCDField
      DisplayLabel = 'Valor II'
      FieldName = 'NFI_VALOR_II'
      Origin = 'NFI_VALOR_II'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_VALOR_IOF: TBCDField
      DisplayLabel = 'Valor IOF'
      FieldName = 'NFI_VALOR_IOF'
      Origin = 'NFI_VALOR_IOF'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_ALIQ_II: TBCDField
      DisplayLabel = 'Aliq. II'
      FieldName = 'NFI_ALIQ_II'
      Origin = 'NFI_ALIQ_II'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_DESP_ADUANEIRAS: TBCDField
      DisplayLabel = 'Desp. Aduaneiras'
      FieldName = 'NFI_DESP_ADUANEIRAS'
      Origin = 'NFI_DESP_ADUANEIRAS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_IPI_BC: TBCDField
      DisplayLabel = 'IPI BC'
      FieldName = 'NFI_IPI_BC'
      Origin = 'NFI_IPI_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_CODIGO_FCI: TStringField
      DisplayLabel = 'C'#243'digo FCI'
      FieldName = 'NFI_CODIGO_FCI'
      Origin = 'NFI_CODIGO_FCI'
      Size = 50
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_ICMS_SUBSTITUO: TBCDField
      DisplayLabel = 'Valor ICMS Substituto'
      FieldName = 'NFI_ICMS_SUBSTITUO'
      Origin = 'NFI_ICMS_SUBSTITUO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_ICMS_ST_BC_RET: TBCDField
      DisplayLabel = 'BC ST Retido'
      FieldName = 'NFI_ICMS_ST_BC_RET'
      Origin = 'NFI_ICMS_ST_BC_RET'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_MOT_DESON: TIntegerField
      DisplayLabel = 'Motivo Desonera'#231#227'o'
      FieldName = 'NFI_MOT_DESON'
      Origin = 'NFI_MOT_DESON'
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_ICMS_ST_VALOR_RET: TBCDField
      DisplayLabel = 'Valor ST Retido'
      FieldName = 'NFI_ICMS_ST_VALOR_RET'
      Origin = 'NFI_ICMS_ST_VALOR_RET'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_ICMS_DIF_ALIQ: TBCDField
      DisplayLabel = 'Diferimento(%)'
      FieldName = 'NFI_ICMS_DIF_ALIQ'
      Origin = 'NFI_ICMS_DIF_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_ICMS_VALOR_OP: TBCDField
      DisplayLabel = 'Valor Icms Opera'#231#227'o'
      FieldName = 'NFI_ICMS_VALOR_OP'
      Origin = 'NFI_ICMS_VALOR_OP'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_ICMS_DIF_VALOR: TBCDField
      DisplayLabel = 'Valor Icms Diferido'
      FieldName = 'NFI_ICMS_DIF_VALOR'
      Origin = 'NFI_ICMS_DIF_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_CONTEUDO_IMPORTACAO: TBCDField
      DisplayLabel = 'CI (%)'
      FieldName = 'NFI_CONTEUDO_IMPORTACAO'
      Origin = 'NFI_CONTEUDO_IMPORTACAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'NFI_STATUS'
      Origin = 'NFI_STATUS'
      Size = 1
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_PRODUTO_DIGITADO: TStringField
      DisplayLabel = 'C'#243'd. Digitado'
      FieldName = 'NFI_PRODUTO_DIGITADO'
      Origin = 'NFI_PRODUTO_DIGITADO'
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_VALOR_DESCONTO_RATEADO: TBCDField
      FieldName = 'NFI_VALOR_DESCONTO_RATEADO'
      Origin = 'NFI_VALOR_DESCONTO_RATEADO'
      Precision = 18
    end
    object fdqryPESQUISA_NFCE_ITEMNFI_VALOR_DESPESAS_RATEADO: TBCDField
      FieldName = 'NFI_VALOR_DESPESAS_RATEADO'
      Origin = 'NFI_VALOR_DESPESAS_RATEADO'
      Precision = 18
    end
  end
  object dsPESQUISA_NFCE_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_NFCE_ITEM
    Left = 439
    Top = 499
  end
  object ACBrNFeDANFCEFR: TACBrNFeDANFCEFR
    Sistema = 'Projeto ACBr - www.projetoacbr.com.br'
    MargemInferior = 0.800000000000000000
    MargemSuperior = 0.800000000000000000
    MargemEsquerda = 0.600000000000000000
    MargemDireita = 0.510000000000000000
    ExpandeLogoMarcaConfig.Altura = 0
    ExpandeLogoMarcaConfig.Esquerda = 0
    ExpandeLogoMarcaConfig.Topo = 0
    ExpandeLogoMarcaConfig.Largura = 0
    ExpandeLogoMarcaConfig.Dimensionar = False
    ExpandeLogoMarcaConfig.Esticar = True
    CasasDecimais.Formato = tdetInteger
    CasasDecimais.qCom = 2
    CasasDecimais.vUnCom = 2
    CasasDecimais.MaskqCom = ',0.00'
    CasasDecimais.MaskvUnCom = ',0.00'
    CasasDecimais.Aliquota = 2
    CasasDecimais.MaskAliquota = ',0.00'
    TipoDANFE = tiNFCe
    QuebraLinhaEmDetalhamentos = False
    ImprimeCodigoEan = True
    ImprimeInfContr = False
    ImprimeQRCodeLateral = True
    ImprimeEmUmaLinha = True
    FormularioContinuo = True
    BorderIcon = [biSystemMenu, biMinimize, biMaximize]
    ThreadSafe = False
    Left = 96
    Top = 504
  end
  object ACBrNFeDANFEFast: TACBrNFeDANFEFR
    PathPDF = 'C:\Program Files (x86)\Embarcadero\RAD Studio\12.0\bin\'
    Sistema = 'Projeto ACBr - www.projetoacbr.com.br'
    MargemInferior = 0.800000000000000000
    MargemSuperior = 0.800000000000000000
    MargemEsquerda = 0.600000000000000000
    MargemDireita = 0.510000000000000000
    ExpandeLogoMarcaConfig.Altura = 0
    ExpandeLogoMarcaConfig.Esquerda = 0
    ExpandeLogoMarcaConfig.Topo = 0
    ExpandeLogoMarcaConfig.Largura = 0
    ExpandeLogoMarcaConfig.Dimensionar = False
    ExpandeLogoMarcaConfig.Esticar = True
    CasasDecimais.Formato = tdetInteger
    CasasDecimais.qCom = 4
    CasasDecimais.vUnCom = 4
    CasasDecimais.MaskqCom = ',0.0000'
    CasasDecimais.MaskvUnCom = ',0.0000'
    CasasDecimais.Aliquota = 2
    CasasDecimais.MaskAliquota = ',0.00'
    ACBrNFe = ACBrNFeXml
    ExibeTotalTributosItem = True
    ExpandirDadosAdicionaisAuto = True
    ExibeCampoDePagamento = eipQuadro
    FormularioContinuo = True
    EspessuraBorda = 1
    BorderIcon = [biSystemMenu, biMinimize, biMaximize]
    ThreadSafe = False
    Left = 96
    Top = 456
  end
  object frxReport2: TfrxReport
    Tag = 1
    Version = '2023.1'
    DotMatrixReport = False
    EngineOptions.DoublePass = True
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 40401.475989294000000000
    ReportOptions.LastChange = 44568.591636956020000000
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
      '        MemEmitente.Font.Color := clWhite;'
      '        MemDadosEmitente.Visible := False;'
      '        imgLogo.Top := 5;'
      
        '        imgLogo.Height := memDadosEmitente.Height + (memDadosEmi' +
        'tente.Top - imgLogo.Top);'
      
        '        imgLogo.Width := memDadosEmitente.Width + (memDadosEmite' +
        'nte.Left - imgLogo.Left);'
      '      end;'
      '    end'
      '    else'
      '    begin'
      '      MemDadosEmitente.Left := MemEmitente.Left;'
      '      MemDadosEmitente.Width := MemEmitente.Width;'
      '      imgLogo.Visible := False;'
      '    end;'
      ''
      
        '    BarCodeContigencia.Visible := Trim(VarToStr(<Parametros."Con' +
        'tingencia_ID">)) <> '#39#39';'
      '  end;'
      'end;'
      ''
      ''
      'procedure ImpostoOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '{  if Engine.FinalPass then'
      '  begin'
      
        '    if (StrToFloat(VarToStr(<CalculoImposto."VTotTrib">)) = 0) t' +
        'hen'
      '    begin'
      '     QuadroVTOTTRIB.Visible:=False;'
      '     memVTOTTRIB.Visible:=False;'
      ''
      '     QuadroVST.Left := QuadroVST.Left+QuadroVTOTTRIB.Width;'
      '     memVST.Left := QuadroVST.Left;'
      ''
      '     QuadroVBCST.Left := QuadroVBCST.Left+QuadroVTOTTRIB.Width;'
      '     memVBCST.Left := QuadroVBCST.Left;'
      ''
      
        '     QuadroVBC.Width := QuadroVBC.Width+(QuadroVTOTTRIB.Width/2)' +
        ';'
      '     memVBC.Width := QuadroVBC.Width;'
      '     QuadroVICMS.Left := QuadroVBC.Width;'
      ''
      '     memVICMS.Left := QuadroVICMS.Left;'
      
        '     QuadroVICMS.Width := QuadroVICMS.Width+(QuadroVTOTTRIB.Widt' +
        'h/2);'
      '     memVICMS.Width := QuadroVICMS.Width;'
      '   end;    '
      '  end; }        '
      'end;'
      ''
      ''
      'procedure FaturaOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  Fatura.Visible     := ( VarToStr(<Fatura."iForma">) <> '#39'2'#39');'
      
        '  MemoFatura.Visible := ( Trim( VarToStr(<Fatura."nfat">)) <> '#39#39 +
        ');'
      'end;'
      ''
      'procedure Page1OnBeforePrint(Sender: TfrxComponent);'
      'var'
      '  wTamRodapeMinimo : Double;'
      'begin'
      '  InicializaPosicaoCanhoto();'
      ''
      '  MarcaDagua.Height := 1122.52;'
      '  if ( DadosAdicionais.Visible ) then'
      '    wTamRodapeMinimo := DadosAdicionais.Height;'
      ''
      '  if   ('
      '                ( Trim(VarToStr(<ISSQN."vBC">)) = '#39#39' ) or'
      '                ( Trim(VarToStr(<ISSQN."vBC">)) ='#39'0'#39') and'
      '                ( Trim(VarToStr(<ISSQN."vISS">)) = '#39#39' ) or'
      '                ( Trim(VarToStr(<ISSQN."vISS">)) ='#39'0'#39') and'
      '                ( Trim(VarToStr(<ISSQN."vServ">)) = '#39#39' ) or'
      '                ( Trim(VarToStr(<ISSQN."vServ">)) ='#39'0'#39')'
      '       )  then'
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
      '  if CanhotoRodapeBarra.Visible then'
      
        '    wTamRodapeMinimo := wTamRodapeMinimo + CanhotoRodapeBarra.He' +
        'ight;'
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
      
        '  // Se h?ontinua? dos dados adicionais e j?erminou de imprimir ' +
        'os produtos'
      
        '  // Verifica se a continua? dos dados adicionais cabe na mesma ' +
        'p?na'
      '  if (<PAGE> > 1) then'
      '  begin'
      
        '    if ( ContDadosAdicionais.Visible ) and ( DadosProdutos.DataS' +
        'et.Eof ) then'
      '    begin'
      
        '      if ( Engine.FreeSpace >= ( n + memContInfAdicionais.CalcHe' +
        'ight ) ) then'
      '        n := n + memContInfAdicionais.CalcHeight;'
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
      '    if CanhotoRodapeBarra.Visible then'
      '    begin'
      '      Engine.ShowBand(CanhotoRodapeBarra);'
      
        '      wTamRodapeMinimo := wTamRodapeMinimo - CanhotoRodapeBarra.' +
        'Height;'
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
      '    Engine.ShowBand( DadosProdutosFooter )'
      
        '  else if (StrToInt(VarToStr(<Parametros."LinhasPorPagina">)) > ' +
        '0) then'
      '  begin'
      
        '    if (StrToInt(get('#39'LinhasImpressas'#39')) = StrToInt(VarToStr(<Pa' +
        'rametros."LinhasPorPagina">))) then'
      '      Engine.ShowBand(DadosProdutosFooter);'
      '  end;'
      'end;'
      ''
      'procedure DadosAdicionaisOnAfterPrint(Sender: TfrxComponent);'
      'begin'
      
        '  ContDadosAdicionais.Visible := ( Trim(memContInfAdicionais.Lin' +
        'es.Text) <> '#39#39' );'
      'end;'
      ''
      'procedure InicializaPosicaoCanhoto();'
      'begin'
      
        '  if Trim(VarToStr( <Parametros."poscanhotolayout"> )) = '#39'0'#39' the' +
        'n'
      '  begin'
      '    if Trim(VarToStr( <Parametros."poscanhoto"> )) = '#39'2'#39' then'
      '       CanhotoCabecalho.Visible := true'
      '    else'
      
        '       CanhotoCabecalho.Visible := <Parametros."poscanhoto"> = '#39 +
        '0'#39';'
      ''
      '    CanhotoCabecalho.Child       := CanhotoCabecalhoPadrao;'
      '    CanhtoCabecalhoBarra.visible := false;'
      
        '    CanhotoRodape.Visible        := <Parametros."poscanhoto"> = ' +
        #39'1'#39';'
      '    CanhotoRodapeBarra.Visible   := false;'
      '  end'
      '  else'
      '  begin'
      '    if Trim(VarToStr( <Parametros."poscanhoto"> )) = '#39'2'#39' then'
      '       CanhotoCabecalho.Visible := true'
      '    else'
      
        '       CanhotoCabecalho.Visible := <Parametros."poscanhoto"> = '#39 +
        '0'#39';'
      ''
      '    CanhotoCabecalho.Child         := CanhtoCabecalhoBarra;'
      '    CanhotoCabecalhoPadrao.visible := false;'
      '    CanhotoRodape.Visible          := false;'
      
        '    CanhotoRodapeBarra.Visible     := <Parametros."poscanhoto"> ' +
        '= '#39'1'#39';'
      '  end;'
      'end;'
      ''
      'begin'
      ''
      ''
      'end.')
    OnReportPrint = 'frxReportOnReportPrint'
    Left = 440
    Top = 24
    Datasets = <
      item
        DataSetName = 'Identificacao'
      end
      item
        DataSetName = 'Emitente'
      end
      item
        DataSetName = 'Destinatario'
      end
      item
        DataSetName = 'DadosProdutos'
      end
      item
        DataSetName = 'Parametros'
      end
      item
        DataSetName = 'Duplicatas'
      end
      item
        DataSetName = 'CalculoImposto'
      end
      item
        DataSetName = 'Transportador'
      end
      item
        DataSetName = 'Veiculo'
      end
      item
        DataSetName = 'Volumes'
      end
      item
        DataSetName = 'Eventos'
      end
      item
        DataSetName = 'ISSQN'
      end
      item
        DataSetName = 'Fatura'
      end
      item
        DataSetName = 'LocalRetirada'
      end
      item
        DataSetName = 'LocalEntrega'
      end
      item
        DataSetName = 'InformacoesAdicionais'
      end
      item
        DataSetName = 'Pagamento'
      end
      item
        DataSetName = 'Inutilizacao'
      end>
    Variables = <
      item
        Name = ' User'
        Value = Null
      end
      item
        Name = 'LinhasImpressas'
        Value = Null
      end
      item
        Name = 'NumeroPagina'
        Value = Null
      end
      item
        Name = 'TamRodapeMinimo'
        Value = Null
      end
      item
        Name = 'TamObsPrevisto'
        Value = Null
      end
      item
        Name = 'TamObsNormal'
        Value = Null
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 6.000000000000000000
      RightMargin = 7.000000000000000000
      TopMargin = 7.000000000000000000
      BottomMargin = 7.000000000000000000
      BackPictureVisible = False
      Frame.Typ = []
      LargeDesignHeight = True
      MirrorMode = []
      OnBeforePrint = 'Page1OnBeforePrint'
      object DadosProdutos: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 11.338582680000000000
        Top = 1557.166360000000000000
        Width = 744.567410000000000000
        OnAfterCalcHeight = 'DadosProdutosOnAfterCalcHeight'
        OnAfterPrint = 'DadosProdutosOnAfterPrint'
        OnBeforePrint = 'DadosProdutosOnBeforePrint'
        DataSetName = 'DadosProdutos'
        RowCount = 0
        Stretched = True
        object Memo131: TfrxMemoView
          AllowVectorExport = True
          Width = 60.472480000000000000
          Height = 11.338582680000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[DadosProdutos."CProd"]')
          ParentFont = False
        end
        object Memo132: TfrxMemoView
          AllowVectorExport = True
          Left = 60.472480000000000000
          Width = 222.992089370000000000
          Height = 11.338582680000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haBlock
          Memo.UTF8W = (
            '[DadosProdutos."DescricaoProduto"]')
          ParentFont = False
        end
        object Memo133: TfrxMemoView
          AllowVectorExport = True
          Left = 283.464537640000000000
          Width = 37.795300000000000000
          Height = 11.338582680000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[DadosProdutos."NCM"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo134: TfrxMemoView
          AllowVectorExport = True
          Left = 321.259813230000000000
          Width = 26.456695350000000000
          Height = 11.338582680000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[DadosProdutos."ORIGEM"][DadosProdutos."CST"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo135: TfrxMemoView
          AllowVectorExport = True
          Left = 347.716506140000000000
          Width = 24.566929130000000000
          Height = 11.338582680000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[DadosProdutos."CFOP"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo136: TfrxMemoView
          AllowVectorExport = True
          Left = 372.283493860000000000
          Width = 22.677180000000000000
          Height = 11.338582680000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[DadosProdutos."Unidade"]')
          ParentFont = False
        end
        object memqCom: TfrxMemoView
          AllowVectorExport = True
          Left = 394.960659210000000000
          Width = 43.464574250000000000
          Height = 11.338582680000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[DadosProdutos."Quantidade"]')
          ParentFont = False
        end
        object memvUnCom: TfrxMemoView
          AllowVectorExport = True
          Left = 438.425480000000000000
          Width = 45.354360000000000000
          Height = 11.338582680000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[DadosProdutos."ValorUnitario"]')
          ParentFont = False
        end
        object Memo139: TfrxMemoView
          AllowVectorExport = True
          Left = 483.779840000000000000
          Width = 45.354360000000000000
          Height = 11.338582680000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[DadosProdutos."vDesc"]')
          ParentFont = False
        end
        object Memo140: TfrxMemoView
          AllowVectorExport = True
          Left = 529.134200000000000000
          Width = 45.354360000000000000
          Height = 11.338582680000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[DadosProdutos."VProd"]')
          ParentFont = False
        end
        object Memo141: TfrxMemoView
          AllowVectorExport = True
          Left = 574.488560000000000000
          Width = 45.354360000000000000
          Height = 11.338582680000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[DadosProdutos."VBC"]')
          ParentFont = False
        end
        object Memo142: TfrxMemoView
          AllowVectorExport = True
          Left = 619.842920000000000000
          Width = 41.574803150000000000
          Height = 11.338582680000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[DadosProdutos."VICMS"]')
          ParentFont = False
        end
        object Memo143: TfrxMemoView
          AllowVectorExport = True
          Left = 661.417322830000000000
          Width = 41.574830000000000000
          Height = 11.338582680000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[DadosProdutos."VIPI"]')
          ParentFont = False
        end
        object Memo144: TfrxMemoView
          AllowVectorExport = True
          Left = 702.992125980000000000
          Width = 20.787401574803100000
          Height = 11.338582680000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[DadosProdutos."PICMS"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo145: TfrxMemoView
          AllowVectorExport = True
          Left = 723.779527559055000000
          Width = 20.787401574803100000
          Height = 11.338582680000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[DadosProdutos."PIPI"]')
          ParentFont = False
          WordWrap = False
        end
      end
      object CanhotoCabecalho: TfrxReportTitle
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 3.779527559055120000
        Top = 18.897650000000000000
        Width = 744.567410000000000000
        Child = frxReport2.CanhotoCabecalhoPadrao
        KeepChild = True
      end
      object Emitente: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 173.858362910000000000
        Top = 268.346630000000000000
        Width = 744.567410000000000000
        OnBeforePrint = 'EmitenteOnBeforePrint'
        object BarCodeContigencia: TfrxBarCodeView
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Left = 469.764070000000000000
          Top = 84.370130000000000000
          Width = 233.000000000000000000
          Height = 34.015745590000000000
          BarType = bcCode128C
          DataField = 'Contingencia_ID'
          DataSetName = 'Parametros'
          Frame.Typ = []
          Rotation = 0
          ShowText = False
          TestLine = False
          Text = '123456789012345678901234567890123456'
          WideBarRatio = 2.000000000000000000
          Zoom = 1.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          ColorBar = clBlack
        end
        object memConsultaAutenticidade: TfrxMemoView
          AllowVectorExport = True
          Left = 423.307360000000000000
          Top = 79.370130000000000000
          Width = 321.260050000000000000
          Height = 41.574805590000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Parametros."ConsultaAutenticidade"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 423.307360000000000000
          Width = 321.259842520000000000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          ParentFont = False
        end
        object BarCodeChave: TfrxBarCodeView
          AllowVectorExport = True
          Left = 445.677177560000000000
          Top = 5.559060000000000000
          Width = 277.000000000000000000
          Height = 37.795275590000000000
          BarType = bcCode128C
          DataField = 'Id'
          DataSetName = 'Identificacao'
          Frame.Typ = []
          Rotation = 0
          ShowText = False
          TestLine = False
          Text = '12345678901234567890123456789012345678901234'
          WideBarRatio = 2.000000000000000000
          Zoom = 1.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          ColorBar = clBlack
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 423.307360000000000000
          Top = 49.133890000000000000
          Width = 321.260050000000000000
          Height = 30.236240000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'CHAVE DE ACESSO')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 423.307360000000000000
          Top = 56.692913390000000000
          Width = 321.260050000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."Chave"]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 309.921460000000000000
          Width = 113.385826770000000000
          Height = 120.944960000000000000
          Font.Charset = ANSI_CHARSET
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
        object memEmitente: TfrxMemoView
          AllowVectorExport = True
          Width = 309.921460000000000000
          Height = 120.944960000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 1.000000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Emitente."XNome"]')
          ParentFont = False
        end
        object memDadosEmitente: TfrxMemoView
          AllowVectorExport = True
          Left = 100.826840000000000000
          Top = 37.795275590000000000
          Width = 207.874020630000000000
          Height = 81.259842520000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 1.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Emitente."DADOS_ENDERECO"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 313.157700000000000000
          Top = 16.897650000000000000
          Width = 105.826840000000000000
          Height = 22.677180000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'Documento Auxiliar da '
            'Nota Fiscal Eletr'#244'nica')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 316.716760000000000000
          Top = 70.811070000000000000
          Width = 98.267780000000000000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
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
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 313.716760000000000000
          Top = 45.354360000000000000
          Width = 75.590600000000000000
          Height = 22.677180000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '0 - ENTRADA'
            '1 - SA'#205'DA')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 389.748300000000000000
          Top = 45.354330710000000000
          Width = 22.677165350000000000
          Height = 22.677165350000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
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
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Top = 120.944960000000000000
          Width = 423.307360000000000000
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
            'NATUREZA DA OPERA'#199#195'O')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Top = 129.259842520000000000
          Width = 423.307360000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Identificacao."NatOp"]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 423.307360000000000000
          Top = 120.944960000000000000
          Width = 321.260050000000000000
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
            '[Parametros."Contingencia_Descricao"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 423.307360000000000000
          Top = 129.259842520000000000
          Width = 321.260050000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Parametros."Contingencia_Valor"]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Top = 147.401670000000000000
          Width = 253.228510000000000000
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
            'INSCRI'#199#195'O ESTADUAL')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Top = 156.850410790000000000
          Width = 253.228510000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Emitente."IE"]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 253.228510000000000000
          Top = 147.401670000000000000
          Width = 253.228510000000000000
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
            'INSCRI'#199#195'O ESTADUAL DO SUBSTITUTO TRIBUT'#193'RIO')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 253.228510000000000000
          Top = 156.850410790000000000
          Width = 253.228510000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Emitente."IEST"]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 506.457020000000000000
          Top = 147.401670000000000000
          Width = 238.110390000000000000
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
            'CNPJ / CPF')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 506.457020000000000000
          Top = 156.850410790000000000
          Width = 238.110390000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Emitente."CNPJ"]')
          ParentFont = False
          VAlign = vaBottom
        end
        object imgLogo: TfrxPictureView
          AllowVectorExport = True
          Left = 1.889763780000000000
          Top = 37.795275590000000000
          Width = 98.267711650000000000
          Height = 81.259842520000000000
          Center = True
          DataField = 'LogoCarregado'
          DataSetName = 'Parametros'
          Frame.Typ = []
          HightQuality = True
          Transparent = False
          TransparentColor = clWhite
        end
      end
      object Rodape: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 17.897518190000000000
        Top = 2229.922700000000000000
        Width = 744.567410000000000000
        object memDataHora: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Width = 461.102660000000000000
          Height = 13.228346460000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            
              'DATA E HORA DA IMPRESS'#195'O: [Date #ddd/mm/yyyy] [Time #dhh:mm:ss] ' +
              '[Parametros."Usuario"]')
          ParentFont = False
        end
        object memSistema: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 453.543600000000000000
          Width = 291.023810000000000000
          Height = 13.228346460000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[Parametros."Sistema"]')
          ParentFont = False
        end
      end
      object Destinatario: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 96.267762910000000000
        Top = 502.677490000000000000
        Width = 744.567410000000000000
        DataSetName = 'Identificacao'
        RowCount = 1
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Top = 16.897650000000000000
          Width = 468.661720000000000000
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
            'NOME / RAZ'#195'O SOCIAL')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Top = 26.346390790000000000
          Width = 464.882190000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Destinatario."XNome"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 631.181510000000000000
          Top = 16.897650000000000000
          Width = 113.385900000000000000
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
            'DATA DA EMISS'#195'O')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 631.181510000000000000
          Top = 26.346390790000000000
          Width = 113.385900000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."DEmi"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 631.181510000000000000
          Top = 43.354360000000000000
          Width = 113.385900000000000000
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
            'DATA DA SA'#205'DA')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 631.181510000000000000
          Top = 52.803100790000000000
          Width = 113.385900000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."DSaiEnt"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 631.181510000000000000
          Top = 69.811070000000000000
          Width = 113.385900000000000000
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
            'HORA DA SA'#205'DA')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 631.181510000000000000
          Top = 79.259810790000000000
          Width = 113.385900000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."HoraSaida"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 468.661720000000000000
          Top = 16.897650000000000000
          Width = 162.519790000000000000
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
            'CNPJ / CPF')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 468.661720000000000000
          Top = 26.346390790000000000
          Width = 162.519790000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Destinatario."CNPJCPF"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 555.590910000000000000
          Top = 43.354360000000000000
          Width = 75.590600000000000000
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
            'CEP')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 555.590910000000000000
          Top = 52.803100790000000000
          Width = 75.590600000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Destinatario."CEP"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Left = 385.512060000000000000
          Top = 43.354360000000000000
          Width = 170.078850000000000000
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
            'BAIRRO / DISTRITO')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          AllowVectorExport = True
          Left = 385.512060000000000000
          Top = 52.803100790000000000
          Width = 170.078850000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Destinatario."XBairro"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo43: TfrxMemoView
          AllowVectorExport = True
          Top = 43.354360000000000000
          Width = 385.512060000000000000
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
            'ENDERE'#199'O')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          AllowVectorExport = True
          Top = 52.803100790000000000
          Width = 381.732530000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            
              '[Destinatario."XLgr"], [Destinatario."Nro"]  [Destinatario."XCpl' +
              '"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo45: TfrxMemoView
          AllowVectorExport = True
          Top = 69.811070000000000000
          Width = 355.275820000000000000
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
            'MUNIC'#205'PIO')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          AllowVectorExport = True
          Top = 79.259810790000000000
          Width = 351.496290000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Destinatario."XMun"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo47: TfrxMemoView
          AllowVectorExport = True
          Left = 355.275820000000000000
          Top = 69.811070000000000000
          Width = 30.236240000000000000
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
            'UF')
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          AllowVectorExport = True
          Left = 355.275820000000000000
          Top = 79.259810790000000000
          Width = 30.236240000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Destinatario."UF"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo49: TfrxMemoView
          AllowVectorExport = True
          Left = 385.512060000000000000
          Top = 69.811070000000000000
          Width = 113.385900000000000000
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
            'TELEFONE / FAX')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          AllowVectorExport = True
          Left = 385.512060000000000000
          Top = 79.259810790000000000
          Width = 113.385900000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Destinatario."Fone"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo51: TfrxMemoView
          AllowVectorExport = True
          Left = 498.897960000000000000
          Top = 69.811070000000000000
          Width = 132.283550000000000000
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
            'INSCRI'#199#195'O ESTADUAL')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          AllowVectorExport = True
          Left = 498.897960000000000000
          Top = 79.259810790000000000
          Width = 132.283550000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Destinatario."IE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo53: TfrxMemoView
          AllowVectorExport = True
          Top = 3.779530000000000000
          Width = 430.866420000000000000
          Height = 13.228344020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'DESTINAT'#193'RIO / REMETENTE')
          ParentFont = False
          VAlign = vaBottom
        end
      end
      object Fatura: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 37.795278040000000000
        Top = 861.732840000000000000
        Width = 744.567410000000000000
        OnBeforePrint = 'FaturaOnBeforePrint'
        DataSetName = 'Fatura'
        RowCount = 0
        object Memo190: TfrxMemoView
          AllowVectorExport = True
          Top = 3.779527560000000000
          Width = 430.866420000000000000
          Height = 13.228344020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'FATURA')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo7: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Top = 17.007874020000000000
          Width = 744.566929130000000000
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
        object MemoFatura: TfrxMemoView
          AllowVectorExport = True
          Left = 128.503937007874000000
          Top = 17.007874020000000000
          Width = 616.062901810000000000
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
      object DadosProdutosHeader: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 41.196850390000000000
        Top = 1492.914350000000000000
        Width = 744.567410000000000000
        OnBeforePrint = 'DadosProdutosHeaderOnBeforePrint'
        Condition = 'DadosProdutos."ChaveNFe"'
        ReprintOnNewPage = True
        ResetPageNumbers = True
        StartNewPage = True
        object Memo115: TfrxMemoView
          AllowVectorExport = True
          Top = 3.779530000000020000
          Width = 430.866420000000000000
          Height = 13.228344020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'DADOS DOS PRODUTOS / SERVI'#199'OS')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo116: TfrxMemoView
          AllowVectorExport = True
          Top = 18.338592440000000000
          Width = 60.472480000000000000
          Height = 22.677162910000000000
          Font.Charset = ANSI_CHARSET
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
        object Memo117: TfrxMemoView
          AllowVectorExport = True
          Left = 60.472480000000000000
          Top = 18.338592440000000000
          Width = 222.992089370000000000
          Height = 22.677162910000000000
          Font.Charset = ANSI_CHARSET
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
        object Memo118: TfrxMemoView
          AllowVectorExport = True
          Left = 283.464537640000000000
          Top = 18.338592440000000000
          Width = 37.795300000000000000
          Height = 22.677162910000000000
          Font.Charset = ANSI_CHARSET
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
        object Memo119: TfrxMemoView
          AllowVectorExport = True
          Left = 321.259813230000000000
          Top = 18.338592440000000000
          Width = 26.456695350000000000
          Height = 22.677162910000000000
          Font.Charset = ANSI_CHARSET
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
        object Memo120: TfrxMemoView
          AllowVectorExport = True
          Left = 347.716506140000000000
          Top = 18.338592440000000000
          Width = 24.566929130000000000
          Height = 22.677167800000000000
          Font.Charset = ANSI_CHARSET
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
        object Memo121: TfrxMemoView
          AllowVectorExport = True
          Left = 372.283493860000000000
          Top = 18.338592440000000000
          Width = 22.677180000000000000
          Height = 22.677162910000000000
          Font.Charset = ANSI_CHARSET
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
        object Memo122: TfrxMemoView
          AllowVectorExport = True
          Left = 394.960659210000000000
          Top = 18.338592440000000000
          Width = 43.464574250000000000
          Height = 22.677162910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'QTDE.')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo123: TfrxMemoView
          AllowVectorExport = True
          Left = 438.425480000000000000
          Top = 18.338592440000000000
          Width = 45.354360000000000000
          Height = 22.677162910000000000
          Font.Charset = ANSI_CHARSET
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
        object Memo124: TfrxMemoView
          AllowVectorExport = True
          Left = 483.779840000000000000
          Top = 18.338592440000000000
          Width = 45.354360000000000000
          Height = 22.677162910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Parametros."Desconto"]'
            'DESCONTO')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo125: TfrxMemoView
          AllowVectorExport = True
          Left = 529.134200000000000000
          Top = 18.338592440000000000
          Width = 45.354360000000000000
          Height = 22.677162910000000000
          Font.Charset = ANSI_CHARSET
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
            '[Parametros."TotalLiquido"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo126: TfrxMemoView
          AllowVectorExport = True
          Left = 574.488560000000000000
          Top = 18.338592440000000000
          Width = 45.354360000000000000
          Height = 22.677162910000000000
          Font.Charset = ANSI_CHARSET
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
        object Memo127: TfrxMemoView
          AllowVectorExport = True
          Left = 619.842920000000000000
          Top = 18.338592440000000000
          Width = 41.574803150000000000
          Height = 22.677162910000000000
          Font.Charset = ANSI_CHARSET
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
        object Memo128: TfrxMemoView
          AllowVectorExport = True
          Left = 661.417322834646000000
          Top = 18.338592440000000000
          Width = 41.574803150000000000
          Height = 22.677162910000000000
          Font.Charset = ANSI_CHARSET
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
        object Memo129: TfrxMemoView
          AllowVectorExport = True
          Left = 702.992125980000000000
          Top = 29.677182440000000000
          Width = 20.787401574803100000
          Height = 11.338572910000000000
          Font.Charset = ANSI_CHARSET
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
        object Memo130: TfrxMemoView
          AllowVectorExport = True
          Left = 723.779527559055000000
          Top = 29.677182440000000000
          Width = 20.787401574803100000
          Height = 11.338572910000000000
          Font.Charset = ANSI_CHARSET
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
        object Memo189: TfrxMemoView
          AllowVectorExport = True
          Left = 702.992123540000000000
          Top = 18.338592440000000000
          Width = 41.574830000000000000
          Height = 11.338572910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            'AL'#205'Q. %')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object Imposto: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 70.031525350000000000
        Top = 1114.961350000000000000
        Width = 744.567410000000000000
        OnBeforePrint = 'ImpostoOnBeforePrint'
        DataSetName = 'CalculoImposto'
        RowCount = 1
        object Memo58: TfrxMemoView
          AllowVectorExport = True
          Top = 3.779530000000020000
          Width = 430.866420000000000000
          Height = 13.228344020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'C'#193'LCULO DO IMPOSTO')
          ParentFont = False
          VAlign = vaBottom
        end
        object QuadroVBC: TfrxMemoView
          AllowVectorExport = True
          Top = 17.118122440000000000
          Width = 114.897637800000000000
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
            'BASE DE C'#193'LCULO DO ICMS')
          ParentFont = False
        end
        object memVBC: TfrxMemoView
          AllowVectorExport = True
          Top = 26.566863230000000000
          Width = 114.897637800000000000
          Height = 17.007874020000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VBC"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object QuadroVICMS: TfrxMemoView
          AllowVectorExport = True
          Left = 114.897637800000000000
          Top = 17.118122440000000000
          Width = 99.779527559055100000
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
            'VALOR DO ICMS')
          ParentFont = False
        end
        object memVICMS: TfrxMemoView
          AllowVectorExport = True
          Left = 114.897637800000000000
          Top = 26.566863230000000000
          Width = 95.999987800000000000
          Height = 17.007874020000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VICMS"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object QuadroVBCST: TfrxMemoView
          AllowVectorExport = True
          Left = 214.795275590000000000
          Top = 17.118122440000000000
          Width = 99.779592000000000000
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
            'BASE DE C'#193'LCULO DO ICMS SUBST.')
          ParentFont = False
        end
        object memVBCST: TfrxMemoView
          AllowVectorExport = True
          Left = 214.795275590000000000
          Top = 26.566863230000000000
          Width = 98.267780000000000000
          Height = 17.007874020000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VBCST"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object QuadrovST: TfrxMemoView
          AllowVectorExport = True
          Left = 315.299212600000000000
          Top = 17.118122440000000000
          Width = 99.779527560000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'VALOR DO ICMS SUBST.')
          ParentFont = False
        end
        object memVST: TfrxMemoView
          AllowVectorExport = True
          Left = 315.575016000000000000
          Top = 26.566863230000000000
          Width = 96.000062000000000000
          Height = 17.007874020000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VST"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo67: TfrxMemoView
          AllowVectorExport = True
          Left = 614.165740000000000000
          Top = 17.118122440000000000
          Width = 130.015757800000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'VALOR TOTAL DOS PRODUTOS')
          ParentFont = False
        end
        object Memo68: TfrxMemoView
          AllowVectorExport = True
          Left = 617.165740000000000000
          Top = 25.566863230000000000
          Width = 124.724490000000000000
          Height = 17.007874020000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VProd"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo69: TfrxMemoView
          AllowVectorExport = True
          Left = 414.685029610000000000
          Top = 43.574832440000000000
          Width = 99.779527560000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'VALOR DO IPI')
          ParentFont = False
        end
        object Memo70: TfrxMemoView
          AllowVectorExport = True
          Left = 418.173470000000000000
          Top = 53.023573230000000000
          Width = 92.598425200000000000
          Height = 17.007874020000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VIPI"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo71: TfrxMemoView
          AllowVectorExport = True
          Left = 315.299212600000000000
          Top = 43.574832440000000000
          Width = 99.779527560000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'OUTRAS DESPESAS ACESS'#211'RIAS')
          ParentFont = False
        end
        object Memo72: TfrxMemoView
          AllowVectorExport = True
          Left = 315.575016000000000000
          Top = 53.023573230000000000
          Width = 96.000062000000000000
          Height = 17.007874020000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VOutro"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo73: TfrxMemoView
          AllowVectorExport = True
          Left = 214.795424000000000000
          Top = 43.574832440000000000
          Width = 99.779592000000000000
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
            'DESCONTO')
          ParentFont = False
        end
        object Memo74: TfrxMemoView
          AllowVectorExport = True
          Left = 214.795275590000000000
          Top = 53.023573230000000000
          Width = 98.267780000000000000
          Height = 17.007874020000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VDesc"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo75: TfrxMemoView
          AllowVectorExport = True
          Left = 114.897712000000000000
          Top = 43.574832440000000000
          Width = 99.779527559055100000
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
            'VALOR DO SEGURO')
          ParentFont = False
        end
        object Memo76: TfrxMemoView
          AllowVectorExport = True
          Left = 114.897712000000000000
          Top = 53.023573230000000000
          Width = 96.000062000000000000
          Height = 17.007874020000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VSeg"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo77: TfrxMemoView
          AllowVectorExport = True
          Top = 43.574832440000000000
          Width = 114.897712000000000000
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
            'VALOR DO FRETE')
          ParentFont = False
        end
        object Memo78: TfrxMemoView
          AllowVectorExport = True
          Top = 53.023573230000000000
          Width = 114.897712000000000000
          Height = 17.007874020000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VFrete"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo79: TfrxMemoView
          AllowVectorExport = True
          Left = 614.165740000000000000
          Top = 43.574832440000000000
          Width = 130.015757800000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'VALOR TOTAL DA NOTA')
          ParentFont = False
        end
        object Memo80: TfrxMemoView
          AllowVectorExport = True
          Left = 617.165740000000000000
          Top = 52.023573230000000000
          Width = 124.724490000000000000
          Height = 17.007874020000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VNF"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object QuadroVTOTTRIB: TfrxMemoView
          AllowVectorExport = True
          Left = 414.685029610000000000
          Top = 17.118122440000000000
          Width = 99.779527560000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'V.APROX. TRIBUTOS [CalculoImposto."VTribFonte"]')
          ParentFont = False
        end
        object memVTOTTRIB: TfrxMemoView
          AllowVectorExport = True
          Left = 418.173470000000000000
          Top = 26.645669290000000000
          Width = 92.598425200000000000
          Height = 17.007874020000000000
          DataField = 'VTotTrib'
          DataSetName = 'CalculoImposto'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VTotTrib"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 514.016080000000000000
          Top = 17.118122440000000000
          Width = 99.779527560000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'Valor PIS')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 518.795610000000000000
          Top = 26.645669290000000000
          Width = 92.598425200000000000
          Height = 17.007874020000000000
          DataField = 'VPIS'
          DataSetName = 'CalculoImposto'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VPIS"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 513.795610000000000000
          Top = 43.574832440000000000
          Width = 99.779527560000000000
          Height = 26.456692910000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'Valor COFINS')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 518.575140000000000000
          Top = 52.322849290000000000
          Width = 92.598425200000000000
          Height = 17.007874020000000000
          DataField = 'VCOFINS'
          DataSetName = 'CalculoImposto'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[CalculoImposto."VCOFINS"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
      end
      object TransportadorVolumes: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 69.921335510000000000
        Top = 1209.449600000000000000
        Width = 744.567410000000000000
        DataSetName = 'Transportador'
        RowCount = 1
        object Memo82: TfrxMemoView
          AllowVectorExport = True
          Top = 3.779530000000000000
          Width = 430.866420000000000000
          Height = 13.228344020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'TRANSPORTADOR / VOLUMES TRANSPORTADOS')
          ParentFont = False
        end
        object Memo83: TfrxMemoView
          AllowVectorExport = True
          Left = 636.094512600000000000
          Top = 17.007932600000000000
          Width = 108.472433620000000000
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
            'CNPJ / CPF')
          ParentFont = False
        end
        object Memo84: TfrxMemoView
          AllowVectorExport = True
          Left = 636.094512600000000000
          Top = 26.456673390000000000
          Width = 108.472433620000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Transportador."CNPJCPF"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo85: TfrxMemoView
          AllowVectorExport = True
          Left = 608.504330000000000000
          Top = 17.007932600000000000
          Width = 27.590548740000000000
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
            'UF')
          ParentFont = False
        end
        object Memo86: TfrxMemoView
          AllowVectorExport = True
          Left = 608.504330000000000000
          Top = 26.456673390000000000
          Width = 27.590548740000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Veiculo."UF"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo87: TfrxMemoView
          AllowVectorExport = True
          Left = 529.133858270000000000
          Top = 17.007932600000000000
          Width = 79.370078740157500000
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
            'PLACA DO VE'#205'CULO')
          ParentFont = False
        end
        object Memo88: TfrxMemoView
          AllowVectorExport = True
          Left = 529.133858270000000000
          Top = 26.456673390000000000
          Width = 79.370078740157500000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Veiculo."PLACA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo89: TfrxMemoView
          AllowVectorExport = True
          Left = 449.763779530000000000
          Top = 17.007932600000000000
          Width = 79.370130000000000000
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
            'C'#211'DIGO ANTT')
          ParentFont = False
        end
        object Memo90: TfrxMemoView
          AllowVectorExport = True
          Left = 449.763779530000000000
          Top = 26.456673390000000000
          Width = 75.590600000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Veiculo."RNTC"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo91: TfrxMemoView
          AllowVectorExport = True
          Left = 347.716535433071000000
          Top = 17.007932600000000000
          Width = 102.047244094488000000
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
            'FRETE POR CONTA')
          ParentFont = False
        end
        object Memo92: TfrxMemoView
          AllowVectorExport = True
          Left = 347.716535433071000000
          Top = 26.456673390000000000
          Width = 102.047244094488000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Transportador."ModFrete"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo93: TfrxMemoView
          AllowVectorExport = True
          Top = 17.007932600000000000
          Width = 347.716535433071000000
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
            'NOME / RAZ'#195'O SOCIAL')
          ParentFont = False
        end
        object Memo94: TfrxMemoView
          AllowVectorExport = True
          Top = 26.456673390000000000
          Width = 347.716535433071000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Transportador."XNome"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo95: TfrxMemoView
          AllowVectorExport = True
          Left = 608.504330000000000000
          Top = 43.464642600000000000
          Width = 27.590548740000000000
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
            'UF')
          ParentFont = False
        end
        object Memo96: TfrxMemoView
          AllowVectorExport = True
          Left = 608.504330000000000000
          Top = 52.913383390000000000
          Width = 27.590548740000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            '[Transportador."UF"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo97: TfrxMemoView
          AllowVectorExport = True
          Left = 636.094512600000000000
          Top = 43.464642600000000000
          Width = 108.472433620000000000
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
            'INSCRI'#199#195'O ESTADUAL')
          ParentFont = False
        end
        object Memo98: TfrxMemoView
          AllowVectorExport = True
          Left = 636.094512600000000000
          Top = 52.913383390000000000
          Width = 108.472433620000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Transportador."IE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo99: TfrxMemoView
          AllowVectorExport = True
          Left = 355.275590551181000000
          Top = 43.464642600000000000
          Width = 253.228346456693000000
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
            'MUNIC'#205'PIO')
          ParentFont = False
        end
        object Memo100: TfrxMemoView
          AllowVectorExport = True
          Left = 355.275590551181000000
          Top = 52.913383390000000000
          Width = 253.228346456693000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Transportador."XMun"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo101: TfrxMemoView
          AllowVectorExport = True
          Top = 43.464642600000000000
          Width = 355.275590550000000000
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
            'ENDERE'#199'O')
          ParentFont = False
        end
        object Memo102: TfrxMemoView
          AllowVectorExport = True
          Top = 52.913383390000000000
          Width = 355.275590550000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Transportador."XEnder"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
      end
      object MarcaDagua: TfrxOverlay
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 117.170000000000000000
        Top = 1353.071740000000000000
        Width = 744.567410000000000000
        object memWatermark: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 744.567410000000000000
          Height = 117.170000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 14211288
          Font.Height = -67
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Parametros."Mensagem0"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object ChildCorpo: TfrxChild
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 3.779527560000000000
        Top = 1613.859310000000000000
        Width = 744.567410000000000000
        ToNRows = 0
        ToNRowsMode = rmCount
        object Memo161: TfrxMemoView
          AllowVectorExport = True
          Width = 60.472480000000000000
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
        object Memo162: TfrxMemoView
          AllowVectorExport = True
          Left = 60.472480000000000000
          Width = 222.992270000000000000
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
        object Memo163: TfrxMemoView
          AllowVectorExport = True
          Left = 283.464750000000000000
          Width = 37.795300000000000000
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
        object Memo164: TfrxMemoView
          AllowVectorExport = True
          Left = 321.260050000000000000
          Width = 26.456695350000000000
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
        object Memo165: TfrxMemoView
          AllowVectorExport = True
          Left = 347.716564720000000000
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
        object Memo166: TfrxMemoView
          AllowVectorExport = True
          Left = 372.283493860000000000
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
        object Memo167: TfrxMemoView
          AllowVectorExport = True
          Left = 394.960659210000000000
          Width = 43.464574250000000000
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
        object Memo168: TfrxMemoView
          AllowVectorExport = True
          Left = 438.425480000000000000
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
        object Memo169: TfrxMemoView
          AllowVectorExport = True
          Left = 483.779840000000000000
          Width = 45.354360000000000000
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
        object Memo170: TfrxMemoView
          AllowVectorExport = True
          Left = 529.134200000000000000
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
        object Memo171: TfrxMemoView
          AllowVectorExport = True
          Left = 574.488560000000000000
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
        object Memo172: TfrxMemoView
          AllowVectorExport = True
          Left = 619.842920000000000000
          Width = 41.574803149606300000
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
        object Memo173: TfrxMemoView
          AllowVectorExport = True
          Left = 661.417322834646000000
          Width = 41.574803150000000000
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
        object Memo174: TfrxMemoView
          AllowVectorExport = True
          Left = 702.992125980000000000
          Width = 20.787401574803100000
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
        object Memo175: TfrxMemoView
          AllowVectorExport = True
          Left = 723.779527559055000000
          Width = 20.787401574803100000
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
      object DadosProdutosFooter: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Top = 1591.182130000000000000
        Width = 744.567410000000000000
        OnBeforePrint = 'DadosProdutosFooterOnBeforePrint'
      end
      object ChildCorpoBottom: TfrxChild
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 3.779530000000000000
        Top = 1640.316020000000000000
        Width = 744.567410000000000000
        ToNRows = 0
        ToNRowsMode = rmCount
        object Memo103: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 744.567410000000000000
          Height = 3.779530000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
      end
      object CanhotoRodape: TfrxChild
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 79.031515590000000000
        Top = 1908.662650000000000000
        Visible = False
        Width = 744.567410000000000000
        ToNRows = 0
        ToNRowsMode = rmCount
        object Memo59: TfrxMemoView
          AllowVectorExport = True
          Top = 11.000000000000000000
          Width = 642.520100000000000000
          Height = 37.795275590000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            
              'Recebemos de [Emitente."XNome"] os produtos e/ou servi'#231'os consta' +
              'ntes da Nota Fiscal Eletr'#244'nica indicada ao lado. '
            '[Parametros."ResumoCanhoto"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo60: TfrxMemoView
          AllowVectorExport = True
          Left = 143.622140000000000000
          Top = 48.795275590000000000
          Width = 498.897960000000000000
          Height = 30.236240000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'IDENTIFICA'#199#195'O E ASSINATURA DO RECEBEDOR')
          ParentFont = False
        end
        object Memo61: TfrxMemoView
          AllowVectorExport = True
          Top = 48.795275590000100000
          Width = 143.622140000000000000
          Height = 30.236240000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'DATA DO RECEBIMENTO')
          ParentFont = False
        end
        object Memo62: TfrxMemoView
          AllowVectorExport = True
          Left = 642.520100000000000000
          Top = 11.000000000000000000
          Width = 102.047212360000000000
          Height = 68.031496060000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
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
          VAlign = vaCenter
        end
        object Line3: TfrxLineView
          Align = baWidth
          AllowVectorExport = True
          Top = 4.929190000000000000
          Width = 744.567410000000000000
          Color = clBlack
          Frame.Style = fsDot
          Frame.Typ = [ftTop]
          Frame.Width = 0.500000000000000000
        end
      end
      object ISSQN: TfrxChild
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 43.354342910000000000
        Top = 1666.772730000000000000
        Width = 744.567410000000000000
        ToNRows = 0
        ToNRowsMode = rmCount
        object Memo147: TfrxMemoView
          AllowVectorExport = True
          Width = 430.866420000000000000
          Height = 13.228344020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'C'#193'LCULO DO ISSQN')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo148: TfrxMemoView
          AllowVectorExport = True
          Top = 16.897650000000100000
          Width = 217.322859060000000000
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
            'INSCRI'#199#195'O MUNICIPAL')
          ParentFont = False
        end
        object Memo149: TfrxMemoView
          AllowVectorExport = True
          Top = 26.346390790000000000
          Width = 217.322859060000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Emitente."IM"]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo150: TfrxMemoView
          AllowVectorExport = True
          Left = 217.322859060000000000
          Top = 16.897650000000100000
          Width = 179.527559060000000000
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
            'VALOR TOTAL DOS SERVI'#199'OS')
          ParentFont = False
        end
        object Memo151: TfrxMemoView
          AllowVectorExport = True
          Left = 217.322859060000000000
          Top = 26.346390790000000000
          Width = 179.527559060000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[ISSQN."VServ"]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo152: TfrxMemoView
          AllowVectorExport = True
          Left = 396.850418110000000000
          Top = 16.897650000000100000
          Width = 179.527559060000000000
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
            'BASE DE C'#193'LCULO DO ISSQN')
          ParentFont = False
        end
        object Memo153: TfrxMemoView
          AllowVectorExport = True
          Left = 396.850418110000000000
          Top = 26.346390790000000000
          Width = 179.527559060000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[ISSQN."VBC"]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo154: TfrxMemoView
          AllowVectorExport = True
          Left = 576.377977170000000000
          Top = 16.897650000000100000
          Width = 168.188969060000000000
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
            'VALOR TOTAL DO ISSQN')
          ParentFont = False
        end
        object Memo155: TfrxMemoView
          AllowVectorExport = True
          Left = 576.377977170000000000
          Top = 26.346390790000000000
          Width = 164.409439060000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[ISSQN."VISS"]')
          ParentFont = False
          VAlign = vaBottom
        end
      end
      object DadosAdicionais: TfrxChild
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 150.850415670000000000
        Top = 1734.804270000000000000
        Width = 744.567410000000000000
        OnAfterPrint = 'DadosAdicionaisOnAfterPrint'
        AllowSplit = True
        ToNRows = 0
        ToNRowsMode = rmCount
        object Memo66: TfrxMemoView
          AllowVectorExport = True
          Left = 487.559055120000000000
          Top = 18.566946220000000000
          Width = 257.007852050000000000
          Height = 124.724409450000000000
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
            'RESERVADO AO FISCO')
          ParentFont = False
        end
        object Memo137: TfrxMemoView
          AllowVectorExport = True
          Top = 18.566946220000000000
          Width = 487.559055120000000000
          Height = 124.724402130000000000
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
            'INFORMA'#199#213'ES COMPLEMENTARES')
          ParentFont = False
        end
        object memObs: TfrxMemoView
          AllowVectorExport = True
          Top = 25.771629130000000000
          Width = 485.669288900000000000
          Height = 117.165354330000000000
          FlowTo = frxReport2.memContInfAdicionais
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            '[Trim(<InformacoesAdicionais."OBS">)]')
          ParentFont = False
          WordBreak = True
        end
        object Memo146: TfrxMemoView
          AllowVectorExport = True
          Top = 3.779530000000020000
          Width = 430.866420000000000000
          Height = 13.228344020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'DADOS ADICIONAIS')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo180: TfrxMemoView
          AllowVectorExport = True
          Left = 487.559370000000000000
          Top = 25.700787400000000000
          Width = 255.118110240000000000
          Height = 117.165354330000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            '[Trim(<InformacoesAdicionais."MensagemSEFAZ">)]')
          ParentFont = False
          WordBreak = True
        end
      end
      object Duplicatas: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 37.795300000000000000
        Top = 963.780150000000000000
        Width = 744.567410000000000000
        Columns = 5
        ColumnWidth = 148.913385826772000000
        DataSetName = 'Duplicatas'
        RowCount = 0
        object Shape1: TfrxShapeView
          Align = baClient
          AllowVectorExport = True
          Width = 744.567410000000000000
          Height = 37.795300000000000000
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
        end
        object Memo63: TfrxMemoView
          AllowVectorExport = True
          Width = 148.913385830000000000
          Height = 37.795275590000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 3.000000000000000000
          Memo.UTF8W = (
            'N'#250'mero'
            'Vencimento'
            'Valor')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo138: TfrxMemoView
          AllowVectorExport = True
          Left = 56.692950000000000000
          Width = 3.779530000000000000
          Height = 37.795275590000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          LineSpacing = 3.000000000000000000
          Memo.UTF8W = (
            ':'
            ':'
            ':')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo64: TfrxMemoView
          AllowVectorExport = True
          Left = 60.472480000000000000
          Width = 86.929190000000000000
          Height = 12.472440940000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 3.000000000000000000
          Memo.UTF8W = (
            '[Duplicatas."NDup"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo65: TfrxMemoView
          AllowVectorExport = True
          Left = 60.472480000000000000
          Top = 12.472440940000000000
          Width = 86.929190000000000000
          Height = 12.472440940000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 3.000000000000000000
          Memo.UTF8W = (
            '[Duplicatas."DVenc"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo156: TfrxMemoView
          AllowVectorExport = True
          Left = 60.472480000000000000
          Top = 24.944881890000000000
          Width = 86.929190000000000000
          Height = 12.472440940000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 3.000000000000000000
          Memo.UTF8W = (
            '[Duplicatas."VDup"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object DuplicatasHeader: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 17.007874020000000000
        Top = 922.205320000000000000
        Width = 744.567410000000000000
        Condition = 'Duplicatas."ChaveNFe"'
        ReprintOnNewPage = True
        object Memo205: TfrxMemoView
          AllowVectorExport = True
          Top = 3.779530000000020000
          Width = 430.866420000000000000
          Height = 13.228344020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'PARCELAS')
          ParentFont = False
          VAlign = vaBottom
        end
      end
      object Volumes: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 26.456692910000000000
        Top = 1303.937850000000000000
        Width = 744.567410000000000000
        DataSetName = 'Volumes'
        RowCount = 0
        object Memo182: TfrxMemoView
          AllowVectorExport = True
          Top = 7.559023389999990000
          Width = 59.212636670000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          HAlign = haRight
          HideZeros = True
          Memo.UTF8W = (
            '[Volumes."QVol"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo184: TfrxMemoView
          AllowVectorExport = True
          Left = 59.212636670000000000
          Top = 7.559023389999990000
          Width = 153.700886670000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Volumes."Esp"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo187: TfrxMemoView
          AllowVectorExport = True
          Left = 212.913523330000000000
          Top = 7.559023389999990000
          Width = 142.362296670000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Volumes."Marca"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo157: TfrxMemoView
          AllowVectorExport = True
          Left = 355.275820000000000000
          Top = 7.559023389999990000
          Width = 161.259946670000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          Memo.UTF8W = (
            '[Volumes."NVol"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Memo194: TfrxMemoView
          AllowVectorExport = True
          Left = 516.535766670000000000
          Top = 7.559023389999990000
          Width = 119.685116670000000000
          Height = 17.007874020000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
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
        object Memo158: TfrxMemoView
          AllowVectorExport = True
          Left = 636.220883330000000000
          Top = 7.559023389999990000
          Width = 108.346526670000000000
          Height = 17.007874020000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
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
        object Memo159: TfrxMemoView
          AllowVectorExport = True
          Top = 0.110282600000005000
          Width = 59.212636670000000000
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
        object Memo160: TfrxMemoView
          AllowVectorExport = True
          Left = 59.212636670000000000
          Top = 0.110282600000005000
          Width = 153.700886670000000000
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
        object Memo176: TfrxMemoView
          AllowVectorExport = True
          Left = 212.913523330000000000
          Top = 0.110282600000005000
          Width = 142.362296670000000000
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
        object Memo177: TfrxMemoView
          AllowVectorExport = True
          Left = 355.275820000000000000
          Top = 0.110282600000005000
          Width = 161.259946670000000000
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
        object Memo178: TfrxMemoView
          AllowVectorExport = True
          Left = 516.535766670000000000
          Top = 0.110282600000005000
          Width = 119.685116670000000000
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
        object Memo179: TfrxMemoView
          AllowVectorExport = True
          Left = 636.094488190000000000
          Top = 0.110282600000005000
          Width = 108.472433620000000000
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
      end
      object ContDadosAdicionais: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 30.207317350000000000
        Top = 2139.213980000000000000
        Visible = False
        Width = 744.567410000000000000
        RowCount = 1
        Stretched = True
        object memoContDadosAdicionais: TfrxMemoView
          AllowVectorExport = True
          Width = 744.567410000000000000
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
        object memContInfAdicionais: TfrxMemoView
          AllowVectorExport = True
          Width = 744.567410000000000000
          Height = 30.207317350000000000
          StretchMode = smMaxHeight
          ExpressionDelimiters = '[%,%]'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 3.000000000000000000
          GapY = 10.000000000000000000
          ParentFont = False
        end
      end
      object LocalRetirada: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 96.377952760000000000
        Top = 623.622450000000000000
        Width = 744.567410000000000000
        DataSetName = 'LocalRetirada'
        RowCount = 0
        object quadroRetiradaNomeRazao: TfrxMemoView
          AllowVectorExport = True
          Top = 16.251968500000000000
          Width = 468.661720000000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'NOME / RAZ'#195'O SOCIAL')
          ParentFont = False
        end
        object quadroRetiradaDocumento: TfrxMemoView
          AllowVectorExport = True
          Left = 549.921259842520000000
          Top = 16.251968500000000000
          Width = 98.267780000000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'CNPJ / CPF')
          ParentFont = False
        end
        object nemLocalRetirada: TfrxMemoView
          AllowVectorExport = True
          Top = 3.779530000000000000
          Width = 430.866420000000000000
          Height = 13.228344020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'INFORMA'#199#213'ES DO LOCAL DE RETIRADA')
          ParentFont = False
          VAlign = vaBottom
        end
        object quadroRetiradaMemo01: TfrxMemoView
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Top = 17.007874020000000000
          Width = 548.031496060000000000
          Height = 26.456692913385800000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            '[LocalRetirada."XNome"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object quadroRetiradainscricao: TfrxMemoView
          AllowVectorExport = True
          Left = 663.307086614173100000
          Top = 16.251968500000000000
          Width = 98.267780000000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'INSCRI'#199#195'O ESTADUAL')
          ParentFont = False
        end
        object quadroRetiradaMemo02: TfrxMemoView
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Left = 548.031496060000000000
          Top = 17.007874020000000000
          Width = 113.385826770000000000
          Height = 26.456692913385800000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            '[LocalRetirada."CNPJ"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object quadroRetiradaMemo03: TfrxMemoView
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Left = 661.417322830000000000
          Top = 17.007874020000000000
          Width = 83.149606300000000000
          Height = 26.456692913385800000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            '[LocalRetirada."IE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object quadroRetiradaMemo04: TfrxMemoView
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Top = 43.464566929133900000
          Width = 453.543307086614000000
          Height = 26.456692913385800000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            
              '[LocalRetirada."XLgr"] [LocalRetirada."Nro"] [LocalRetirada."XCp' +
              'l"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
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
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Top = 69.921259842519710000
          Width = 744.566929130000000000
          Height = 26.456692913385800000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            '[LocalRetirada."XMun"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object quadroRetiradaEndereco: TfrxMemoView
          AllowVectorExport = True
          Top = 42.708661420000000000
          Width = 377.952755910000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'ENDERE'#199'O')
          ParentFont = False
        end
        object quadroRetiradaMunicipio: TfrxMemoView
          AllowVectorExport = True
          Top = 69.165354330708700000
          Width = 543.496062990000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'MUNIC'#205'PIO')
          ParentFont = False
        end
        object quadroRetiradaBairro: TfrxMemoView
          AllowVectorExport = True
          Left = 455.433070866142000000
          Top = 42.708661417322800000
          Width = 294.803340000000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'BAIRRO / DISTRITO')
          ParentFont = False
        end
        object quadroRetiradaCep: TfrxMemoView
          AllowVectorExport = True
          Left = 663.307086614173100000
          Top = 42.708661417322800000
          Width = 79.370027480000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'CEP')
          ParentFont = False
        end
        object quadroRetiradaMemo05: TfrxMemoView
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Left = 453.543307090000000000
          Top = 43.464566929133900000
          Width = 200.314980160000000000
          Height = 26.456692913385800000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            '[LocalRetirada."XBairro"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
          Formats = <
            item
            end
            item
            end
            item
            end>
        end
        object quadroRetiradaMemo09: TfrxMemoView
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Left = 661.417322834646000000
          Top = 69.921259842519710000
          Width = 83.149606299212600000
          Height = 26.456692913385800000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            '[LocalRetirada."Fone"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object quadroRetiradaMemo08: TfrxMemoView
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Left = 631.181102360000000000
          Top = 69.921259842519710000
          Width = 24.566929133858300000
          Height = 26.456692913385800000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            '[LocalRetirada."UF"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object quadroRetiradaUf: TfrxMemoView
          AllowVectorExport = True
          Left = 633.070866140000000000
          Top = 69.165354330000000000
          Width = 22.677165350000000000
          Height = 24.188976380000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'UF')
          ParentFont = False
        end
        object quadroRetiradaMemo06: TfrxMemoView
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Left = 661.417322834646000000
          Top = 43.464566929133900000
          Width = 83.149606300000000000
          Height = 26.456692913385800000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            '[LocalRetirada."CEP"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
          Formats = <
            item
            end
            item
            end
            item
            end>
        end
        object quadroRetiradaTelefone: TfrxMemoView
          AllowVectorExport = True
          Left = 663.307086610000000000
          Top = 69.165354330000000000
          Width = 79.370027480000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'TELEFONE / FAX')
          ParentFont = False
        end
      end
      object LocalEntrega: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 94.488188970000000000
        Top = 744.567410000000000000
        Width = 744.567410000000000000
        DataSetName = 'LocalEntrega'
        RowCount = 0
        object quadroEntregaMemo06: TfrxMemoView
          AllowVectorExport = True
          Left = 661.417322830000000000
          Top = 43.464566930000000000
          Width = 83.149606300000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            '[LocalEntrega."CEP"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object MenlocalDeEnrega: TfrxMemoView
          AllowVectorExport = True
          Top = 3.779530000000000000
          Width = 430.866420000000000000
          Height = 13.228344020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'INFORMA'#199#213'ES DO LOCAL DE ENTREGA')
          ParentFont = False
          VAlign = vaBottom
        end
        object quadroEntregaNomeRazao: TfrxMemoView
          AllowVectorExport = True
          Top = 16.251968500000000000
          Width = 468.661720000000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'NOME / RAZ'#195'O SOCIAL')
          ParentFont = False
        end
        object quadroEntregaMemo01: TfrxMemoView
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Top = 17.007874020000000000
          Width = 548.031496060000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            '[LocalEntrega."XNome"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object quadroEntregaMemo02: TfrxMemoView
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Left = 548.031496062992000000
          Top = 17.007874020000000000
          Width = 113.385826771654000000
          Height = 26.456692913385800000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            '[LocalEntrega."CNPJ"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object quadroEntregaDocumento: TfrxMemoView
          AllowVectorExport = True
          Left = 549.921259842520000000
          Top = 16.251968500000000000
          Width = 94.488188976378000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'CNPJ / CPF')
          ParentFont = False
        end
        object quadroEntregaMemo09: TfrxMemoView
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Left = 661.417322834646000000
          Top = 69.921259842519710000
          Width = 83.149606299212600000
          Height = 24.566929130000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            '[LocalEntrega."Fone"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object quadroEntregaMemo05: TfrxMemoView
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Left = 453.543307090000000000
          Top = 43.464566930000000000
          Width = 207.874040160000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            '[LocalEntrega."XBairro"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object quadroEntregaUf: TfrxMemoView
          AllowVectorExport = True
          Left = 633.070866141732000000
          Top = 69.165354330708700000
          Width = 22.677165354330700000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'UF')
          ParentFont = False
        end
        object quadroEntregaTelefone: TfrxMemoView
          AllowVectorExport = True
          Left = 663.307086610000000000
          Top = 69.165354330708700000
          Width = 75.590551180000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'TELEFONE / FAX')
          ParentFont = False
        end
        object quadroEntregaInscricao: TfrxMemoView
          AllowVectorExport = True
          Left = 663.307086614173100000
          Top = 16.251968500000000000
          Width = 98.267780000000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'INSCRI'#199#195'O ESTADUAL')
          ParentFont = False
        end
        object quadroEntregaEndereco: TfrxMemoView
          AllowVectorExport = True
          Top = 42.708661417322800000
          Width = 468.661720000000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'ENDERE'#199'O')
          ParentFont = False
        end
        object quadroEntregaBairro: TfrxMemoView
          AllowVectorExport = True
          Left = 455.433070870000000000
          Top = 42.708661420000000000
          Width = 188.976377950000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'BAIRRO / DISTRITO')
          ParentFont = False
        end
        object quadroEntregaCep: TfrxMemoView
          AllowVectorExport = True
          Left = 663.307086610000000000
          Top = 42.708661420000000000
          Width = 75.590551180000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'CEP')
          ParentFont = False
        end
        object quadroEntregaMunicipio: TfrxMemoView
          AllowVectorExport = True
          Top = 69.165354330708700000
          Width = 468.661720000000000000
          Height = 24.566929130000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'MUNIC'#205'PIO')
          ParentFont = False
        end
        object quadroEntregaMemo03: TfrxMemoView
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Left = 661.417322834646000000
          Top = 17.007874020000000000
          Width = 83.149606300000000000
          Height = 26.456692913385800000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            '[LocalEntrega."IE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object quadroEntregaMemo04: TfrxMemoView
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Top = 43.464566930000000000
          Width = 453.543307090000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            '[LocalEntrega."XLgr"] [LocalEntrega."Nro"] [LocalEntrega."XCpl"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
          Formats = <
            item
            end
            item
            end
            item
            end>
        end
        object quadroEntregaMemo07: TfrxMemoView
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Top = 69.921259840000000000
          Width = 631.181029130000000000
          Height = 24.566929130000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            '[LocalEntrega."XMun"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object quadroEntregaMemo08: TfrxMemoView
          AllowVectorExport = True
          ShiftMode = smWhenOverlapped
          Left = 631.181102360000000000
          Top = 69.921259840000000000
          Width = 28.346459130000000000
          Height = 24.566929130000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 5.000000000000000000
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            '[LocalEntrega."UF"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
      end
      object CanhtoCabecalhoBarra: TfrxChild
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 98.267716540000000000
        Top = 147.401670000000000000
        Width = 744.567410000000000000
        ToNRows = 0
        ToNRowsMode = rmCount
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 147.401670000000000000
          Top = 37.795275590000000000
          Width = 307.937230000000000000
          Height = 49.133890000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'IDENTIFICA'#199#195'O E ASSINATURA DO RECEBEDOR')
          ParentFont = False
        end
        object Memo54: TfrxMemoView
          AllowVectorExport = True
          Left = 453.543307090000000000
          Width = 291.023810000000000000
          Height = 37.795256060000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            
              'NF-e N'#186' [Identificacao."NNF"]  S'#233'rie [Identificacao."Serie" #n#0' +
              '00]')
          ParentFont = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo57: TfrxMemoView
          AllowVectorExport = True
          Top = 37.795275590000000000
          Width = 145.511811020000000000
          Height = 49.133890000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'DATA DO RECEBIMENTO')
          ParentFont = False
        end
        object Line5: TfrxLineView
          AllowVectorExport = True
          Left = 3.779527560000000000
          Top = 92.708720000000000000
          Width = 744.567410000000000000
          Color = clBlack
          Frame.Style = fsDot
          Frame.Typ = [ftTop]
          Frame.Width = 0.500000000000000000
        end
        object Memo104: TfrxMemoView
          AllowVectorExport = True
          Left = 453.543307090000000000
          Top = 37.795275590000000000
          Width = 291.023622050000000000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          ParentFont = False
        end
        object BarCode1: TfrxBarCodeView
          AllowVectorExport = True
          Left = 459.212598430000000000
          Top = 43.574830000000000000
          Width = 277.000000000000000000
          Height = 37.795275590000000000
          BarType = bcCode128C
          DataField = 'Id'
          DataSetName = 'Identificacao'
          Frame.Typ = []
          Rotation = 0
          ShowText = False
          TestLine = False
          Text = '12345678901234567890123456789012345678901234'
          WideBarRatio = 2.000000000000000000
          Zoom = 1.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          ColorBar = clBlack
        end
        object Memo105: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Width = 453.543307090000000000
          Height = 37.795275590000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            
              'Recebemos de [Emitente."XNome"] os produtos e/ou servi'#231'os consta' +
              'ntes da Nota '
            'Fiscal Eletr'#244'nica indicada ao lado. '
            '[Parametros."ResumoCanhoto"]')
          ParentFont = False
          WordWrap = False
          Formats = <
            item
            end
            item
            end>
        end
      end
      object CanhotoCabecalhoPadrao: TfrxChild
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 79.370078740000000000
        Top = 45.354360000000000000
        Width = 744.567410000000000000
        Child = frxReport2.CanhtoCabecalhoBarra
        ToNRows = 0
        ToNRowsMode = rmCount
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Width = 641.299630000000000000
          Height = 37.795275590000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            
              'Recebemos de [Emitente."XNome"] os produtos e/ou servi'#231'os consta' +
              'ntes da Nota Fiscal Eletr'#244'nica indicada ao lado. '
            '[Parametros."ResumoCanhoto"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 145.511811020000000000
          Top = 37.795275590000000000
          Width = 495.118110240000000000
          Height = 30.236240000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'IDENTIFICA'#199#195'O E ASSINATURA DO RECEBEDOR')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Top = 37.795275590000000000
          Width = 145.511811020000000000
          Height = 30.236240000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'DATA DO RECEBIMENTO')
          ParentFont = False
        end
        object Line1: TfrxLineView
          Align = baWidth
          AllowVectorExport = True
          Top = 73.811070000000000000
          Width = 744.567410000000000000
          Color = clBlack
          Frame.Style = fsDot
          Frame.Typ = [ftTop]
          Frame.Width = 0.500000000000000000
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 640.629921260000000000
          Width = 102.047212360000000000
          Height = 68.031496060000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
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
          VAlign = vaCenter
        end
      end
      object CanhotoRodapeBarra: TfrxChild
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 105.826771650000000000
        Top = 2010.709960000000000000
        Visible = False
        Width = 744.567410000000000000
        ToNRows = 0
        ToNRowsMode = rmCount
        object Line4: TfrxLineView
          Align = baWidth
          AllowVectorExport = True
          Top = 4.929190000000060000
          Width = 744.567410000000000000
          Color = clBlack
          Frame.Style = fsDot
          Frame.Typ = [ftTop]
          Frame.Width = 0.500000000000000000
        end
        object Memo55: TfrxMemoView
          AllowVectorExport = True
          Top = 13.629870000000000000
          Width = 453.543600000000000000
          Height = 37.795275590000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            
              'Recebemos de [Emitente."XNome"] os produtos e/ou servi'#231'os consta' +
              'ntes da Nota '
            'Fiscal Eletr'#244'nica indicada ao lado. '
            '[Parametros."ResumoCanhoto"]')
          ParentFont = False
          WordWrap = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo56: TfrxMemoView
          AllowVectorExport = True
          Left = 143.622047244094000000
          Top = 51.425145590000000000
          Width = 309.921460000000000000
          Height = 49.133890000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'IDENTIFICA'#199#195'O E ASSINATURA DO RECEBEDOR')
          ParentFont = False
        end
        object Memo81: TfrxMemoView
          AllowVectorExport = True
          Top = 51.425145590000000000
          Width = 143.622140000000000000
          Height = 49.133890000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          Memo.UTF8W = (
            'DATA DO RECEBIMENTO')
          ParentFont = False
        end
        object Memo106: TfrxMemoView
          AllowVectorExport = True
          Left = 453.543307086614000000
          Top = 13.968460000000000000
          Width = 291.023810000000000000
          Height = 37.795256060000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8W = (
            
              'NF-e N'#186' [Identificacao."NNF"]  S'#233'rie [Identificacao."Serie" #n#0' +
              '00]')
          ParentFont = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo107: TfrxMemoView
          AllowVectorExport = True
          Left = 453.543307086614000000
          Top = 51.322820000000000000
          Width = 291.023602520000000000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapY = 2.000000000000000000
          ParentFont = False
        end
        object BarCode2: TfrxBarCodeView
          AllowVectorExport = True
          Left = 461.102362204724000000
          Top = 55.543290000000000000
          Width = 277.000000000000000000
          Height = 37.795275590000000000
          BarType = bcCode128C
          DataField = 'Id'
          DataSetName = 'Identificacao'
          Frame.Typ = []
          Rotation = 0
          ShowText = False
          TestLine = False
          Text = '12345678901234567890123456789012345678901234'
          WideBarRatio = 2.000000000000000000
          Zoom = 1.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          ColorBar = clBlack
        end
      end
      object Pagamentos: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 26.456692910000000000
        Top = 1065.827460000000000000
        Width = 744.567410000000000000
        Columns = 5
        ColumnWidth = 148.913385826772000000
        DataSetName = 'Pagamento'
        RowCount = 0
        object Shape2: TfrxShapeView
          Align = baClient
          AllowVectorExport = True
          Width = 744.567410000000000000
          Height = 26.456692910000000000
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
        end
        object Memo181: TfrxMemoView
          AllowVectorExport = True
          Width = 148.913385830000000000
          Height = 26.456685590000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          GapX = 3.000000000000000000
          Memo.UTF8W = (
            'Descri'#231#227'o'
            'Valor')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo183: TfrxMemoView
          AllowVectorExport = True
          Left = 49.133890000000000000
          Width = 3.779530000000000000
          Height = 26.456692910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          LineSpacing = 3.000000000000000000
          Memo.UTF8W = (
            ':'
            ':')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo185: TfrxMemoView
          AllowVectorExport = True
          Left = 52.913420000000000000
          Width = 94.488250000000000000
          Height = 12.472440940000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 3.000000000000000000
          Memo.UTF8W = (
            '[Pagamento."tPag"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo188: TfrxMemoView
          AllowVectorExport = True
          Left = 52.913420000000000000
          Top = 13.606291890000000000
          Width = 94.488250000000000000
          Height = 12.472440940000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          GapX = 3.000000000000000000
          Memo.UTF8W = (
            '[Pagamento."vPag"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object PagamentosHeader: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 17.007874020000000000
        Top = 1024.252630000000000000
        Width = 744.567410000000000000
        Condition = 'Length(<Pagamento."tPag">) > 0'
        ReprintOnNewPage = True
        object Memo191: TfrxMemoView
          AllowVectorExport = True
          Top = 3.779530000000020000
          Width = 430.866420000000000000
          Height = 13.228344020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'PAGAMENTOS')
          ParentFont = False
          VAlign = vaBottom
        end
      end
    end
  end
  object fdqryLISTA_INTERMEDIADOR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalEmitida
    SQL.Strings = (
      'select '
      '    tb_Intermediador.int_status,'
      '    tb_Intermediador.int_id,'
      '    tb_Intermediador.int_cnpj_cpf,'
      '    tb_Intermediador.int_razao_social'
      'from tb_Intermediador'
      'order by tb_Intermediador.int_razao_social')
    Left = 961
    Top = 504
    object fdqryLISTA_INTERMEDIADORINT_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'INT_ID'
      Origin = 'INT_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_INTERMEDIADORINT_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ'
      FieldName = 'INT_CNPJ_CPF'
      Origin = 'INT_CNPJ_CPF'
      Size = 14
    end
    object fdqryLISTA_INTERMEDIADORINT_RAZAO_SOCIAL: TStringField
      DisplayLabel = 'Raz'#227'o Social'
      DisplayWidth = 150
      FieldName = 'INT_RAZAO_SOCIAL'
      Origin = 'INT_RAZAO_SOCIAL'
      Size = 255
    end
  end
  object dsLISTA_INTERMEDIADOR: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_INTERMEDIADOR
    Left = 961
    Top = 554
  end
  object fdqryLISTA_LOCAL_EMBARQUE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalEmitida
    SQL.Strings = (
      'select '
      '    tb_local_embarque.lem_id,'
      '    tb_local_embarque.lem_estado,'
      '    tb_local_embarque.lem_localembarque'
      'from tb_local_embarque'
      'order by tb_local_embarque.lem_localembarque')
    Left = 777
    Top = 552
    object fdqryLISTA_LOCAL_EMBARQUELEM_ID: TIntegerField
      FieldName = 'LEM_ID'
      Origin = 'LEM_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_LOCAL_EMBARQUELEM_ESTADO: TStringField
      FieldName = 'LEM_ESTADO'
      Origin = 'LEM_ESTADO'
      Size = 2
    end
    object fdqryLISTA_LOCAL_EMBARQUELEM_LOCALEMBARQUE: TStringField
      FieldName = 'LEM_LOCALEMBARQUE'
      Origin = 'LEM_LOCALEMBARQUE'
      Size = 100
    end
  end
  object dsLISTA_LOCAL_EMBARQUE: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_LOCAL_EMBARQUE
    Left = 777
    Top = 600
  end
  object fdqryLISTA_NOTA_FISCAL_REF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalEmitida
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_referenciada.nfr_nota_fiscal,'
      '    tb_nota_fiscal.nf_modelo,'
      '    tb_nota_fiscal.nf_serie,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_fornecedor.for_cnpj_cpf,'
      '    tb_nota_fiscal_referenciada.nfr_chave_acesso'
      'from tb_nota_fiscal_referenciada'
      
        '   left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal_referen' +
        'ciada.nfr_empresa = tb_nota_fiscal_nfe.nfe_empresa) and'
      
        '                                         (tb_nota_fiscal_referen' +
        'ciada.nfr_chave_acesso = tb_nota_fiscal_nfe.nfe_chave_acesso)'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal_nfe.nfe_emp' +
        'resa = tb_nota_fiscal.nf_empresa) and'
      
        '                                     (tb_nota_fiscal_nfe.nfe_not' +
        'afiscal = tb_nota_fiscal.nf_id)'
      
        '   left outer join tb_fornecedor on (tb_nota_fiscal.nf_empresa =' +
        ' tb_fornecedor.for_empresa) and'
      
        '                                    (tb_nota_fiscal.nf_fornecedo' +
        'r = tb_fornecedor.for_id)'
      ''
      'where'
      '    (tb_nota_fiscal_referenciada.nfr_empresa = :nfr_empresa)'
      '  and'
      
        '    (tb_nota_fiscal_referenciada.nfr_nota_fiscal = :nfr_nota_fis' +
        'cal)')
    Left = 96
    Top = 552
    ParamData = <
      item
        Name = 'NFR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'NFR_NOTA_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_NOTA_FISCAL_REFNF_MODELO: TStringField
      DisplayLabel = 'Modelo'
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_REFNF_SERIE: TIntegerField
      DisplayLabel = 'S'#233'rie'
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
    end
    object fdqryLISTA_NOTA_FISCAL_REFNF_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
    end
    object fdqryLISTA_NOTA_FISCAL_REFFOR_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ'
      FieldName = 'FOR_CNPJ_CPF'
      Origin = 'FOR_CNPJ_CPF'
      Size = 14
    end
    object fdqryLISTA_NOTA_FISCAL_REFNFR_CHAVE_ACESSO: TStringField
      DisplayLabel = 'Chave de Acesso'
      FieldName = 'NFR_CHAVE_ACESSO'
      Origin = 'NFR_CHAVE_ACESSO'
      Required = True
      Size = 44
    end
    object fdqryLISTA_NOTA_FISCAL_REFNFR_NOTA_FISCAL: TIntegerField
      FieldName = 'NFR_NOTA_FISCAL'
      Origin = 'NFR_NOTA_FISCAL'
      Required = True
    end
  end
  object dsLISTA_NOTA_FISCAL_REF: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_NOTA_FISCAL_REF
    Left = 258
    Top = 552
  end
  object fdqryRelPowerBi: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalEmitida
    SQL.Strings = (
      
        '  select                                                        ' +
        '                                 '
      
        '      tb_nota_fiscal.nf_id,                                     ' +
        '                                 '
      
        '      tb_nota_fiscal.nf_dt_emissao,                             ' +
        '                                 '
      
        '      tb_nota_fiscal.nf_numero,                                 ' +
        '                                 '
      
        '      tb_nota_fiscal.nf_cliente,                                ' +
        '                                 '
      
        '      tb_cliente.cli_rsocial_nome,                              ' +
        '                                 '
      
        '      tb_cliente.cli_fantasia_apelido,                          ' +
        '                                 '
      
        '      tb_cliente.cli_cnpj_cpf,                                  ' +
        '                                 '
      
        '      tb_cliente.cli_endereco,                                  ' +
        '                                 '
      
        '      tb_cliente.cli_numero,                                    ' +
        '                                 '
      
        '      tb_cidade.cid_nome,                                       ' +
        '                                 '
      
        '      tb_cliente.cli_telefone,                                  ' +
        '                                 '
      
        '      tb_cliente.cli_cep,                                       ' +
        '                                 '
      
        '      tb_estado.est_sigla,                                      ' +
        '                                 '
      
        '      tb_nota_fiscal_item.nfi_produto,                          ' +
        '                                 '
      
        '      tb_nota_fiscal_item.nfi_descricao,                        ' +
        '                                 '
      
        '      (select first 1 tb_prod_codigo_barras.prdc_cod_barras from' +
        ' tb_prod_codigo_barras           '
      '       where (tb_prod_codigo_barras.prdc_empresa = 6 ) '
      
        '         and (tb_prod_codigo_barras.prdc_produto = tb_nota_fisca' +
        'l_item.nfi_produto)              '
      
        '         and (tb_prod_codigo_barras.prdc_principal =  '#39'S'#39')      ' +
        '                               '
      
        '      ) as prd_cod_barras,                                      ' +
        '                                 '
      
        '      tb_prod_grupo.pgru_descricao,                             ' +
        '                                 '
      
        '      tb_prod_marca.pmar_descricao,                             ' +
        '                                 '
      
        '      tb_vendedor.vdr_fantasia_apelido,                         ' +
        '                                 '
      '      tb_cliente_grupo.clig_descricao,'
      
        '      avg(tb_nota_fiscal_item.nfi_valor_unitario) as nfi_valor_u' +
        'nitario,                         '
      
        '      sum(tb_nota_fiscal_item.nfi_valor_total) as nfi_valor_tota' +
        'l,                               '
      
        '      sum(tb_nota_fiscal_item.nfi_quantidade) as nfi_quantidade ' +
        '                                 '
      
        '  from tb_nota_fiscal_item                                      ' +
        '                                 '
      
        '     left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_' +
        'empresa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nf' +
        'i_nota_fiscal = tb_nota_fiscal.nf_id)'
      
        '     left outer join tb_vendedor on (tb_nota_fiscal.nf_empresa =' +
        ' tb_vendedor.vdr_empresa) and (tb_nota_fiscal.nf_vendedor = tb_v' +
        'endedor.vdr_id)'
      
        '     left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_' +
        'empresa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.' +
        'nf_natureza_operacao = tb_natureza_operacao.nop_id) '
      
        '     left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = ' +
        'tb_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_clie' +
        'nte.cli_id)                           '
      
        '     left outer join tb_cliente_grupo on (tb_cliente.cli_empresa' +
        ' = tb_cliente_grupo.clig_empresa) and (tb_cliente.cli_grupo = tb' +
        '_cliente_grupo.clig_id)'
      
        '     left outer join tb_produto on (tb_nota_fiscal_item.nfi_empr' +
        'esa = tb_produto.prd_empresa ) and (tb_nota_fiscal_item.nfi_prod' +
        'uto = tb_produto.prd_id)              '
      
        '     left outer join tb_prod_grupo on (tb_produto.prd_empresa = ' +
        'tb_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_' +
        'grupo.pgru_id)                        '
      
        '     left outer join tb_prod_marca on (tb_produto.prd_empresa = ' +
        'tb_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_' +
        'marca.pmar_id)                        '
      
        '     left outer join tb_cidade on (tb_cidade.cid_id = tb_cliente' +
        '.cli_cidade)                                                    ' +
        '                                      '
      
        '     left outer join tb_estado on (tb_cidade.cid_estado = tb_est' +
        'ado.est_id)                                                     ' +
        '                                                                ' +
        '                                                                ' +
        '    '
      ' where '
      '     (tb_nota_fiscal_item.nfi_empresa = :nf_empresa)'
      
        'group by 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, ' +
        '17, 18, 19 , 20'
      ' order by tb_nota_fiscal_item.nfi_produto    ')
    Left = 435
    Top = 552
    ParamData = <
      item
        Name = 'NF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryRelPowerBiNF_ID: TIntegerField
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
    end
    object fdqryRelPowerBiNF_DT_EMISSAO: TDateField
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
    end
    object fdqryRelPowerBiNF_NUMERO: TIntegerField
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
    end
    object fdqryRelPowerBiNF_CLIENTE: TIntegerField
      FieldName = 'NF_CLIENTE'
      Origin = 'NF_CLIENTE'
    end
    object fdqryRelPowerBiCLI_RSOCIAL_NOME: TStringField
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryRelPowerBiCLI_FANTASIA_APELIDO: TStringField
      FieldName = 'CLI_FANTASIA_APELIDO'
      Origin = 'CLI_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryRelPowerBiCLI_CNPJ_CPF: TStringField
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      Size = 14
    end
    object fdqryRelPowerBiCLI_ENDERECO: TStringField
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      Size = 100
    end
    object fdqryRelPowerBiCLI_NUMERO: TStringField
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      Size = 10
    end
    object fdqryRelPowerBiCID_NOME: TStringField
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      Size = 80
    end
    object fdqryRelPowerBiCLI_TELEFONE: TStringField
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
    end
    object fdqryRelPowerBiCLI_CEP: TStringField
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      Size = 10
    end
    object fdqryRelPowerBiEST_SIGLA: TStringField
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      Size = 2
    end
    object fdqryRelPowerBiNFI_PRODUTO: TIntegerField
      FieldName = 'NFI_PRODUTO'
      Origin = 'NFI_PRODUTO'
      Required = True
    end
    object fdqryRelPowerBiNFI_DESCRICAO: TStringField
      FieldName = 'NFI_DESCRICAO'
      Origin = 'NFI_DESCRICAO'
      Size = 120
    end
    object fdqryRelPowerBiPRD_COD_BARRAS: TStringField
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
    end
    object fdqryRelPowerBiPGRU_DESCRICAO: TStringField
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      Size = 100
    end
    object fdqryRelPowerBiPMAR_DESCRICAO: TStringField
      FieldName = 'PMAR_DESCRICAO'
      Origin = 'PMAR_DESCRICAO'
      Size = 100
    end
    object fdqryRelPowerBiVDR_FANTASIA_APELIDO: TStringField
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryRelPowerBiNFI_VALOR_UNITARIO: TFMTBCDField
      FieldName = 'NFI_VALOR_UNITARIO'
      Origin = 'NFI_VALOR_UNITARIO'
      Precision = 18
      Size = 10
    end
    object fdqryRelPowerBiNFI_VALOR_TOTAL: TBCDField
      FieldName = 'NFI_VALOR_TOTAL'
      Origin = 'NFI_VALOR_TOTAL'
      Precision = 18
    end
    object fdqryRelPowerBiNFI_QUANTIDADE: TFMTBCDField
      FieldName = 'NFI_QUANTIDADE'
      Origin = 'NFI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryRelPowerBiCLIG_DESCRICAO: TStringField
      FieldName = 'CLIG_DESCRICAO'
      Origin = 'CLIG_DESCRICAO'
      Size = 100
    end
  end
  object fdqryRel_NF_Frete: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalEmitida
    SQL.Strings = (
      
        ' select                                                         ' +
        '                                           '
      
        '     (select count(*)                                           ' +
        '                                           '
      
        '      from tb_nota_fiscal tb_ref                                ' +
        '                                           '
      
        '      where                                                     ' +
        '                                           '
      
        '          (tb_ref.nf_empresa = tb_nota_fiscal.nf_empresa)       ' +
        '                                           '
      
        '        and                                                     ' +
        '                                           '
      
        '          (tb_ref.nf_nfe_referenciada = tb_nota_fiscal.nf_nfe_re' +
        'ferenciada)                                '
      
        '        and                                                     ' +
        '                                           '
      
        '          (tb_ref.nf_modelo = '#39'57'#39')                             ' +
        '                                         '
      
        '        and                                                     ' +
        '                                           '
      
        '          (tb_ref.nf_data_saida between '#39'01/27/2025'#39' and '#39'01/27/' +
        '2025'#39')'
      
        '     ) as qtde_ref,                                             ' +
        '                                           '
      
        '     substring(tb_nota_fiscal.nf_nfe_referenciada from 26 for 9)' +
        ' as num_ref,                               '
      
        '     tb_ref.nf_valor_total as nf_ref_valor_total,               ' +
        '                                           '
      '     tb_ref.nf_valor_frete as nf_ref_valor_frete,'
      
        '     tb_nota_fiscal.nf_id,                                      ' +
        '                                           '
      
        '     tb_cliente.cli_rsocial_nome,                               ' +
        '                                           '
      
        '     coalesce(tb_transportador.transp_rsocial_nome, '#39'NAO INFORMA' +
        'DO'#39') as transp_rsocial_nome,             '
      
        '     tb_nota_fiscal.nf_entrada_saida,                           ' +
        '                                           '
      
        '     tb_nota_fiscal.nf_modelo,                                  ' +
        '                                           '
      
        '     tb_nota_fiscal.nf_serie,                                   ' +
        '                                           '
      
        '     tb_nota_fiscal.nf_subserie,                                ' +
        '                                           '
      
        '     tb_nota_fiscal.nf_numero,                                  ' +
        '                                           '
      
        '     tb_nota_fiscal.nf_dt_emissao,                              ' +
        '                                           '
      
        '     tb_nota_fiscal.nf_dt_lancamento,                           ' +
        '                                           '
      
        '     tb_nota_fiscal.nf_natureza_operacao,                       ' +
        '                                           '
      
        '     tb_nota_fiscal.nf_pedido_venda,                            ' +
        '                                           '
      
        '     tb_nota_fiscal.nf_pedido_compra,                           ' +
        '                                           '
      
        '     tb_nota_fiscal.nf_data_saida,                              ' +
        '                                           '
      
        '     tb_nota_fiscal.nf_hora_saida,                              ' +
        '                                           '
      
        '     tb_nota_fiscal.nf_cliente,                                 ' +
        '                                           '
      
        '     tb_nota_fiscal.nf_fornecedor,                              ' +
        '                                           '
      
        '     tb_nota_fiscal.nf_transportador,                           ' +
        '                                           '
      '     tb_nota_fiscal.nf_tipo_frete,'
      
        '     tb_nota_fiscal.nf_forma_pagto,                             ' +
        '                                           '
      
        '     tb_nota_fiscal.nf_valor_total,                             ' +
        '                                           '
      
        '     tb_nota_fiscal_nfe.nfe_caminho_pdf,                        ' +
        '                                           '
      
        '     tb_nota_fiscal.nf_status,                                  ' +
        '                                           '
      
        '     tb_natureza_operacao.nop_descricao_nf,                     ' +
        '                                           '
      
        '     tb_natureza_operacao.nop_cfop,                             ' +
        '                                           '
      
        '     case when tb_nota_fiscal.nf_finalidade = 1 then '#39'NORMAL'#39'   ' +
        '                                         '
      
        '          when tb_nota_fiscal.nf_finalidade = 4 then '#39'DEVOLUCAO'#39 +
        '                                         '
      
        '                                                else '#39'NORMAL'#39'   ' +
        '                                         '
      
        '     end as nf_finalidade,                                      ' +
        '                                           '
      
        '     est_cli.est_sigla                                          ' +
        '                                           '
      
        ' from tb_nota_fiscal                                            ' +
        '                                           '
      
        '    right outer join tb_nota_fiscal_nfe on (tb_nota_fiscal_nfe.n' +
        'fe_empresa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_nfe.' +
        'nfe_chave_acesso = tb_nota_fiscal.nf_nfe_referenciada) '
      
        '    right outer join tb_nota_fiscal tb_ref on (tb_nota_fiscal_nf' +
        'e.nfe_empresa = tb_ref.nf_empresa) and (tb_nota_fiscal_nfe.nfe_n' +
        'otafiscal = tb_ref.nf_id)                              '
      
        '    left outer join tb_cliente on (tb_ref.nf_empresa = tb_client' +
        'e.cli_empresa) and (tb_ref.nf_cliente = tb_cliente.cli_id)      ' +
        '                                                       '
      
        '    left outer join tb_transportador on (tb_ref.nf_empresa = tb_' +
        'transportador.transp_empresa) and (tb_ref.nf_transportador = tb_' +
        'transportador.transp_id)                               '
      
        '    left outer join tb_natureza_operacao on (tb_ref.nf_empresa =' +
        ' tb_natureza_operacao.nop_empresa) and (tb_ref.nf_natureza_opera' +
        'cao = tb_natureza_operacao.nop_id)                     '
      
        '    left outer join tb_cidade cid_cli on (tb_cliente.cli_cidade ' +
        '= cid_cli.cid_id)                                               ' +
        '                                                       '
      
        '    left outer join tb_estado est_cli on (cid_cli.cid_estado = e' +
        'st_cli.est_id)                                                  ' +
        '                                                       '
      ' where (tb_nota_fiscal.nf_empresa = 1 )'
      
        '        and (tb_nota_fiscal.nf_modelo = '#39'57'#39')                   ' +
        '               '
      
        '  order by est_cli.est_sigla, coalesce(tb_transportador.transp_r' +
        'social_nome, '#39'NAO INFORMADO'#39'),   '
      
        '           substring(tb_nota_fiscal.nf_nfe_referenciada from 26 ' +
        'for 9)          ')
    Left = 1131
    Top = 70
    object fdqryRel_NF_FreteQTDE_REF: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'QTDE_REF'
      Origin = 'QTDE_REF'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRel_NF_FreteNUM_REF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NUM_REF'
      Origin = 'NUM_REF'
      ProviderFlags = []
      ReadOnly = True
      Size = 44
    end
    object fdqryRel_NF_FreteNF_ID: TIntegerField
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object fdqryRel_NF_FreteCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRel_NF_FreteTRANSP_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_RSOCIAL_NOME'
      Origin = 'TRANSP_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 150
    end
    object fdqryRel_NF_FreteNF_ENTRADA_SAIDA: TStringField
      FieldName = 'NF_ENTRADA_SAIDA'
      Origin = 'NF_ENTRADA_SAIDA'
      Size = 1
    end
    object fdqryRel_NF_FreteNF_MODELO: TStringField
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      Size = 2
    end
    object fdqryRel_NF_FreteNF_SERIE: TIntegerField
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
    end
    object fdqryRel_NF_FreteNF_SUBSERIE: TStringField
      FieldName = 'NF_SUBSERIE'
      Origin = 'NF_SUBSERIE'
      Size = 2
    end
    object fdqryRel_NF_FreteNF_NUMERO: TIntegerField
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
    end
    object fdqryRel_NF_FreteNF_DT_EMISSAO: TDateField
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
    end
    object fdqryRel_NF_FreteNF_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'NF_DT_LANCAMENTO'
      Origin = 'NF_DT_LANCAMENTO'
    end
    object fdqryRel_NF_FreteNF_NATUREZA_OPERACAO: TIntegerField
      FieldName = 'NF_NATUREZA_OPERACAO'
      Origin = 'NF_NATUREZA_OPERACAO'
    end
    object fdqryRel_NF_FreteNF_PEDIDO_VENDA: TIntegerField
      FieldName = 'NF_PEDIDO_VENDA'
      Origin = 'NF_PEDIDO_VENDA'
    end
    object fdqryRel_NF_FreteNF_PEDIDO_COMPRA: TIntegerField
      FieldName = 'NF_PEDIDO_COMPRA'
      Origin = 'NF_PEDIDO_COMPRA'
    end
    object fdqryRel_NF_FreteNF_DATA_SAIDA: TDateField
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
    end
    object fdqryRel_NF_FreteNF_HORA_SAIDA: TTimeField
      FieldName = 'NF_HORA_SAIDA'
      Origin = 'NF_HORA_SAIDA'
    end
    object fdqryRel_NF_FreteNF_CLIENTE: TIntegerField
      FieldName = 'NF_CLIENTE'
      Origin = 'NF_CLIENTE'
    end
    object fdqryRel_NF_FreteNF_FORNECEDOR: TIntegerField
      FieldName = 'NF_FORNECEDOR'
      Origin = 'NF_FORNECEDOR'
    end
    object fdqryRel_NF_FreteNF_TRANSPORTADOR: TIntegerField
      FieldName = 'NF_TRANSPORTADOR'
      Origin = 'NF_TRANSPORTADOR'
    end
    object fdqryRel_NF_FreteNF_TIPO_FRETE: TIntegerField
      FieldName = 'NF_TIPO_FRETE'
      Origin = 'NF_TIPO_FRETE'
    end
    object fdqryRel_NF_FreteNF_FORMA_PAGTO: TIntegerField
      FieldName = 'NF_FORMA_PAGTO'
      Origin = 'NF_FORMA_PAGTO'
    end
    object fdqryRel_NF_FreteNF_VALOR_TOTAL: TBCDField
      FieldName = 'NF_VALOR_TOTAL'
      Origin = 'NF_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryRel_NF_FreteNFE_CAMINHO_PDF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFE_CAMINHO_PDF'
      Origin = 'NFE_CAMINHO_PDF'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryRel_NF_FreteNF_STATUS: TStringField
      FieldName = 'NF_STATUS'
      Origin = 'NF_STATUS'
      Size = 1
    end
    object fdqryRel_NF_FreteNF_FINALIDADE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_FINALIDADE'
      Origin = 'NF_FINALIDADE'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 9
    end
    object fdqryRel_NF_FreteNOP_DESCRICAO_NF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOP_DESCRICAO_NF'
      Origin = 'NOP_DESCRICAO_NF'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRel_NF_FreteNOP_CFOP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOP_CFOP'
      Origin = 'NOP_CFOP'
      ProviderFlags = []
      ReadOnly = True
      Size = 4
    end
    object fdqryRel_NF_FreteNF_REF_VALOR_TOTAL: TBCDField
      FieldName = 'NF_REF_VALOR_TOTAL'
      Origin = 'NF_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryRel_NF_FreteEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryRel_NF_FreteNF_REF_VALOR_FRETE: TBCDField
      FieldName = 'NF_REF_VALOR_FRETE'
      Origin = 'NF_VALOR_FRETE'
      Precision = 18
      Size = 2
    end
  end
  object frxdbREL_NF_FRETE: TfrxDBDataset
    UserName = 'frxDBDatasetREL_NF_FRETE'
    CloseDataSource = False
    FieldAliases.Strings = (
      'QTDE_REF=QTDE_REF'
      'NUM_REF=NUM_REF'
      'NF_ID=NF_ID'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'TRANSP_RSOCIAL_NOME=TRANSP_RSOCIAL_NOME'
      'NF_ENTRADA_SAIDA=NF_ENTRADA_SAIDA'
      'NF_MODELO=NF_MODELO'
      'NF_SERIE=NF_SERIE'
      'NF_SUBSERIE=NF_SUBSERIE'
      'NF_NUMERO=NF_NUMERO'
      'NF_DT_EMISSAO=NF_DT_EMISSAO'
      'NF_DT_LANCAMENTO=NF_DT_LANCAMENTO'
      'NF_NATUREZA_OPERACAO=NF_NATUREZA_OPERACAO'
      'NF_PEDIDO_VENDA=NF_PEDIDO_VENDA'
      'NF_PEDIDO_COMPRA=NF_PEDIDO_COMPRA'
      'NF_DATA_SAIDA=NF_DATA_SAIDA'
      'NF_HORA_SAIDA=NF_HORA_SAIDA'
      'NF_CLIENTE=NF_CLIENTE'
      'NF_FORNECEDOR=NF_FORNECEDOR'
      'NF_TRANSPORTADOR=NF_TRANSPORTADOR'
      'NF_TIPO_FRETE=NF_TIPO_FRETE'
      'NF_FORMA_PAGTO=NF_FORMA_PAGTO'
      'NF_VALOR_TOTAL=NF_VALOR_TOTAL'
      'NFE_CAMINHO_PDF=NFE_CAMINHO_PDF'
      'NF_STATUS=NF_STATUS'
      'NF_FINALIDADE=NF_FINALIDADE'
      'NOP_DESCRICAO_NF=NOP_DESCRICAO_NF'
      'NOP_CFOP=NOP_CFOP'
      'NF_REF_VALOR_TOTAL=NF_REF_VALOR_TOTAL'
      'EST_SIGLA=EST_SIGLA'
      'NF_REF_VALOR_FRETE=NF_REF_VALOR_FRETE')
    DataSet = fdqryRel_NF_Frete
    BCDToCurrency = False
    DataSetOptions = []
    Left = 1131
    Top = 118
  end
  object frxrREL_NF_FRETE: TfrxReport
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 45685.671390266200000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      
        '        procedure MasterData1OnBeforePrint(Sender: TfrxComponent' +
        ');'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '    mmoLinha.Color := $00EBEBEB'
      '  else'
      '    mmoLinha.Color := clWhite;'
      ''
      'end;'
      ''
      'procedure mmEmissaoOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if <frxDBDatasetREL_NF_FRETE."QTDE_REF"> = 2 then'
      '  begin'
      '    mmEmissao.Font.Color     := clRed;  '
      '    mmNumero.Font.Color     := clRed;  '
      '    mmDestinatario.Font.Color     := clRed;  '
      '    mmValor.Font.Color     := clRed;          '
      '    mmNatureza.Font.Color     := clRed;'
      '    mmCTe.Font.Color     := clRed;'
      '    mmVlrRef.Font.Color     := clRed;          '
      '  end'
      '  else'
      '  begin'
      '    mmEmissao.Font.Color     := clBlack;  '
      '    mmNumero.Font.Color     := clBlack;  '
      '    mmDestinatario.Font.Color     := clBlack;  '
      '    mmValor.Font.Color     := clBlack;          '
      '    mmNatureza.Font.Color     := clBlack;'
      '    mmCTe.Font.Color     := clBlack;'
      '    mmVlrRef.Font.Color     := clBlack;        '
      '  end          '
      'end;'
      ''
      ''
      'begin            '
      ''
      'end.')
    Left = 1131
    Top = 167
    Datasets = <
      item
        DataSet = frxdbREL_NF_FRETE
        DataSetName = 'frxDBDatasetREL_NF_FRETE'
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
    object RelatorioNotasFrete: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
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
        Height = 21.543309530000000000
        Top = 449.764070000000000000
        Width = 1084.725110000000000000
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 2.000000000000000000
          Width = 994.016390000000000000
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
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 1009.134510000000000000
          Top = 2.000000000000000000
          Width = 75.590600000000000000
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
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 287.244280000000000000
        Width = 1084.725110000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbREL_NF_FRETE
        DataSetName = 'frxDBDatasetREL_NF_FRETE'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1084.725110000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmEmissao: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Width = 68.031496060000000000
          Height = 18.897650000000000000
          OnBeforePrint = 'mmEmissaoOnBeforePrint'
          DataField = 'NF_DT_EMISSAO'
          DataSet = frxdbREL_NF_FRETE
          DataSetName = 'frxDBDatasetREL_NF_FRETE'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_NF_FRETE."NF_DT_EMISSAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmNumero: TfrxMemoView
          AllowVectorExport = True
          Left = 71.299320000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataField = 'NUM_REF'
          DataSet = frxdbREL_NF_FRETE
          DataSetName = 'frxDBDatasetREL_NF_FRETE'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_NF_FRETE."NUM_REF"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmDestinatario: TfrxMemoView
          AllowVectorExport = True
          Left = 472.669450000000000000
          Width = 315.590499920000000000
          Height = 18.897650000000000000
          DataField = 'CLI_RSOCIAL_NOME'
          DataSet = frxdbREL_NF_FRETE
          DataSetName = 'frxDBDatasetREL_NF_FRETE'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_NF_FRETE."CLI_RSOCIAL_NOME"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmValor: TfrxMemoView
          AllowVectorExport = True
          Left = 394.669450000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataField = 'NF_VALOR_TOTAL'
          DataSet = frxdbREL_NF_FRETE
          DataSetName = 'frxDBDatasetREL_NF_FRETE'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_NF_FRETE."NF_VALOR_TOTAL"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmNatureza: TfrxMemoView
          AllowVectorExport = True
          Left = 790.189550000000000000
          Width = 294.047341730000000000
          Height = 18.897650000000000000
          DataField = 'NOP_DESCRICAO_NF'
          DataSet = frxdbREL_NF_FRETE
          DataSetName = 'frxDBDatasetREL_NF_FRETE'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_NF_FRETE."NOP_DESCRICAO_NF"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmCTe: TfrxMemoView
          AllowVectorExport = True
          Left = 315.960730000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataField = 'NF_NUMERO'
          DataSet = frxdbREL_NF_FRETE
          DataSetName = 'frxDBDatasetREL_NF_FRETE'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_NF_FRETE."NF_NUMERO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmVlrRef: TfrxMemoView
          AllowVectorExport = True
          Left = 150.181200000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          DataField = 'NF_REF_VALOR_TOTAL'
          DataSet = frxdbREL_NF_FRETE
          DataSetName = 'frxDBDatasetREL_NF_FRETE'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_NF_FRETE."NF_REF_VALOR_TOTAL"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 236.362400000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataField = 'NF_REF_VALOR_FRETE'
          DataSet = frxdbREL_NF_FRETE
          DataSetName = 'frxDBDatasetREL_NF_FRETE'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_NF_FRETE."NF_REF_VALOR_FRETE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 75.590551181102400000
        Top = 18.897650000000000000
        Width = 1084.725110000000000000
        object Memo3: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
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
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 3.779530000000000000
          Width = 680.315400000000000000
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
          Top = 36.015770000000000000
          Width = 680.315400000000000000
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
          Top = 59.031540000000000000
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
          Top = 59.031583940000000000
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
          Top = 59.031583940000000000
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
          Left = 723.653977800000000000
          Top = 7.779530000000000000
          Width = 359.055118110000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 194.315090000000000000
          Top = 59.031540000000000000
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
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 52.913420000000000000
        Top = 211.653680000000000000
        Width = 1084.725110000000000000
        OnBeforePrint = 'GroupHeader1OnBeforePrint'
        Condition = '<frxDBDatasetREL_NF_FRETE."TRANSP_RSOCIAL_NOME">'
        object Memo2: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Emiss'#227'o')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 71.299320000000000000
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
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Referenciada')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 472.669450000000000000
          Top = 36.795300000000000000
          Width = 315.590499920000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Destinat'#225'rio / Remetente')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 394.669450000000000000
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
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr NF-e')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 790.189550000000000000
          Top = 36.795300000000000000
          Width = 294.047341730000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Natureza de Opera'#231#227'o')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 315.960730000000000000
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
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'N'#186' CT-e')
          ParentFont = False
        end
        object frxDBDatasetREL_NOTA_FISCALNF_TIPO_NOTA: TfrxMemoView
          AllowVectorExport = True
          Top = 0.133858270000000000
          Width = 1084.725110000000000000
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
            '[frxDBDatasetREL_NF_FRETE."TRANSP_RSOCIAL_NOME"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 150.181200000000000000
          Top = 36.795300000000000000
          Width = 83.149660000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr NF-e Ref')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 236.362400000000000000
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
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Frete Ref')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 370.393940000000000000
        Width = 1084.725110000000000000
        OnBeforePrint = 'GroupFooter1OnBeforePrint'
        object mmQtdeReg: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 1.779530000000020000
          Width = 136.063080000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Total Reg.: [<Line>]')
          ParentFont = False
        end
      end
      object GroupHeader2: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 34.015748030000000000
        Top = 154.960730000000000000
        Width = 1084.725110000000000000
        Condition = 'frxDBDatasetREL_NF_FRETE."EST_SIGLA"'
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Width = 1084.725110000000000000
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
            'Estado: [frxDBDatasetREL_NF_FRETE."EST_SIGLA"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupFooter2: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 328.819110000000000000
        Width = 1084.725110000000000000
        OnBeforePrint = 'GroupFooter1OnBeforePrint'
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 1.779530000000020000
          Width = 136.063080000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Total Reg.: [<Line>]')
          ParentFont = False
        end
      end
    end
  end
  object ACBrNFeXml: TACBrNFe
    MAIL = ACBrMail
    Configuracoes.Geral.SSLLib = libCustom
    Configuracoes.Geral.SSLCryptLib = cryWinCrypt
    Configuracoes.Geral.SSLHttpLib = httpWinHttp
    Configuracoes.Geral.SSLXmlSignLib = xsNone
    Configuracoes.Geral.FormatoAlerta = 'TAG:%TAGNIVEL% ID:%ID%/%TAG%(%DESCRICAO%) - %MSG%.'
    Configuracoes.Geral.ValidarDigest = False
    Configuracoes.Geral.AtualizarXMLCancelado = True
    Configuracoes.Geral.ForcarGerarTagRejeicao938 = fgtSempre
    Configuracoes.Arquivos.SepararPorModelo = True
    Configuracoes.Arquivos.OrdenacaoPath = <>
    Configuracoes.WebServices.UF = 'MG'
    Configuracoes.WebServices.AguardarConsultaRet = 0
    Configuracoes.WebServices.AjustaAguardaConsultaRet = True
    Configuracoes.WebServices.Salvar = True
    Configuracoes.WebServices.QuebradeLinha = '|'
    Configuracoes.RespTec.IdCSRT = 0
    DANFE = ACBrNFeDANFEFast
    Left = 1131
    Top = 215
  end
  object frxrprtREL_NF_VENDIDOS: TfrxReport
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 45755.550937962980000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'var '
      '  dAuxGeralVenda    : Double;'
      '  dAuxGeralBase     : Double;'
      '  dAuxGeralICMS     : Double;    '
      '  dAuxGeralST       : Double;'
      '  dAuxGeralIPI      : Double;'
      
        '  vQtdeFooter       : integer;                                  ' +
        '                                                                ' +
        ' '
      '    '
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
      'end;'
      ''
      'procedure mmDataOnBeforePrint(Sender: TfrxComponent);'
      
        'begin                                                           ' +
        '     '
      'end;'
      '  '
      'procedure mmEmissaoOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      'end;'
      ''
      'procedure mmSequenciaOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      'end;'
      ''
      'procedure GroupFooter2OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if (<vNCM> = '#39'N'#39') then'
      '  begin              '
      '    vQtdeFooter := vQtdeFooter + 1;'
      ''
      '    if Frac(vQtdeFooter / 2) = 0.5 then'
      '      mmLinha2.Color := $00EBEBEB'
      '    else'
      '      mmLinha2.Color := clWhite;  '
      '  end;              '
      'end; '
      '            '
      'procedure PageHeader1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  mmQtdeReg.Visible := not (<vNCM> = '#39'N'#39');'
      '  mmSequencia.Visible := not (<vNCM> = '#39'N'#39');  '
      '  mmProduto.Visible := not (<vNCM> = '#39'N'#39');  '
      '  mmQuantidade.Visible := not (<vNCM> = '#39'N'#39');  '
      '  mmValor.Visible := not (<vNCM> = '#39'N'#39');        '
      '  mmQuebraFooter.Visible := (<vNCM> = '#39'N'#39');'
      '  mmQtde.Visible := not (<vNCM> = '#39'N'#39');        '
      ''
      '  if (<vNCM> = '#39'N'#39') then'
      '  begin'
      '    MasterDataItens.Height := 0;'
      '    GroupAgrupado.Height := 0;'
      
        '    mmQuebraFooter.Font.Style := mmQuebraFooter.Font.Style and n' +
        'ot 1;'
      '    mmQtdeTotal.Font.Style := mmQtdeTotal.Font.Style and not 1;'
      
        '    mmValorTotal.Font.Style := mmValorTotal.Font.Style and not 1' +
        ';'
      '  end;              '
      'end;'
      ''
      'begin            '
      
        '  // inicializar a vari'#225'vel, tem que ser dentro deste begin/end ' +
        'que aparece por default no script'
      '  dAuxGeralVenda := 0;  '
      '  dAuxGeralBase  := 0;  '
      '  dAuxGeralICMS  := 0;      '
      '  dAuxGeralST    := 0;  '
      '  dAuxGeralIPI   := 0;'
      '  vQtdeFooter    := 0;                          '
      'end.')
    Left = 1131
    Top = 354
    Datasets = <
      item
        DataSet = frxdbdtstREL_NF_VENDIDOS
        DataSetName = 'frxDBDatasetREL_NF_VENDIDOS'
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
      end
      item
        Name = 'vMostraSoma'
        Value = Null
      end
      item
        Name = 'vNCM'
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
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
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
    object RelNotaEmitidaItens: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = [ftBottom]
      MirrorMode = []
      object MasterDataItens: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 287.244280000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstREL_NF_VENDIDOS
        DataSetName = 'frxDBDatasetREL_NF_VENDIDOS'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          VAlign = vaCenter
        end
        object mmSequencia: TfrxMemoView
          AllowVectorExport = True
          Top = 0.779530000000000000
          Width = 79.370086060000000000
          Height = 15.118110240000000000
          OnBeforePrint = 'mmSequenciaOnBeforePrint'
          DataField = 'NFI_PRODUTO'
          DataSet = frxdbdtstREL_NF_VENDIDOS
          DataSetName = 'frxDBDatasetREL_NF_VENDIDOS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_NF_VENDIDOS."NFI_PRODUTO"]')
          ParentFont = False
        end
        object mmProduto: TfrxMemoView
          AllowVectorExport = True
          Left = 82.149660000000000000
          Top = 0.779530000000000000
          Width = 451.653452990000000000
          Height = 15.118110240000000000
          DataField = 'NFI_DESCRICAO'
          DataSet = frxdbdtstREL_NF_VENDIDOS
          DataSetName = 'frxDBDatasetREL_NF_VENDIDOS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_NF_VENDIDOS."NFI_DESCRICAO"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object mmQuantidade: TfrxMemoView
          AllowVectorExport = True
          Left = 538.338943940000000000
          Top = 0.779530000000000000
          Width = 86.929146060000000000
          Height = 15.118110240000000000
          DataField = 'NFI_QUANTIDADE'
          DataSet = frxdbdtstREL_NF_VENDIDOS
          DataSetName = 'frxDBDatasetREL_NF_VENDIDOS'
          DisplayFormat.FormatStr = '%2.4n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_NF_VENDIDOS."NFI_QUANTIDADE"]')
          ParentFont = False
        end
        object mmValor: TfrxMemoView
          AllowVectorExport = True
          Left = 628.780203700000000000
          Top = 0.779530000000023000
          Width = 124.724436300000000000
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
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_NF_VENDIDOS."NFI_VALOR_TOTAL"]')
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
        Height = 22.677180000000000000
        Top = 502.677490000000000000
        Width = 755.906000000000000000
        object Memo1: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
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
          AllowVectorExport = True
          Top = 1.000000000000000000
          Height = 22.677180000000000000
          AutoWidth = True
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 680.315400000000000000
          Top = 1.000000000000000000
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
        Height = 85.795260940000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'PageHeader1OnBeforePrint'
        object Memo30: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 85.795260940000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 3.779530000000000000
          Width = 566.929500000000000000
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
          Width = 566.929500000000000000
          Height = 26.456710000000000000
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
          Left = 570.653977800000000000
          Top = 3.779530000000000000
          Width = 181.417208110000000000
          Height = 60.472467800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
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
      object GroupFooterMarca: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.031540000000000000
        Top = 328.819110000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'GroupFooter2OnBeforePrint'
        object mmLinha2: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.031540000000000000
          Frame.Typ = []
        end
        object mmTitulo: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object mmQuebraFooter: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Memo.UTF8W = (
            '[frxDBDatasetREL_NF_VENDIDOS."AGRUPAR"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmQtdeReg: TfrxMemoView
          AllowVectorExport = True
          Left = 5.338590000000000000
          Top = 2.149660000000000000
          Width = 207.874150000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Total Reg.: [COUNT(MasterDataItens)]')
          ParentFont = False
        end
        object mmValorTotal: TfrxMemoView
          AllowVectorExport = True
          Left = 628.780203700000000000
          Top = 2.149660000000000000
          Width = 124.724436300000000000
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
            
              '[SUM(<frxDBDatasetREL_NF_VENDIDOS."NFI_VALOR_TOTAL">,MasterDataI' +
              'tens)]')
          ParentFont = False
        end
        object mmQtdeTotal: TfrxMemoView
          AllowVectorExport = True
          Left = 538.338943940000000000
          Top = 2.149660000000000000
          Width = 86.929146060000000000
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
            
              '[SUM(<frxDBDatasetREL_NF_VENDIDOS."NFI_QUANTIDADE">,MasterDataIt' +
              'ens)]')
          ParentFont = False
        end
        object mmQtde: TfrxMemoView
          AllowVectorExport = True
          Left = 439.314862990000000000
          Top = 2.149660000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total:')
          ParentFont = False
        end
      end
      object GroupModelo: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 56.692950000000000000
        Top = 166.299320000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetREL_NF_VENDIDOS."NF_MODELO"'
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 34.015770000000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -24
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = 16515039
          HAlign = haCenter
          Memo.UTF8W = (
            'MODELO: [frxDBDatasetREL_NF_VENDIDOS."NF_MODELO"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Top = 37.795300000000000000
          Width = 79.370086060000000000
          Height = 15.118110240000000000
          OnBeforePrint = 'mmSequenciaOnBeforePrint'
          DataSet = frxdbdtstREL_NOTA_FISCAL_ITEM
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 82.149660000000000000
          Top = 37.795300000000000000
          Width = 451.653452990000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL_ITEM
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Descri'#231#227'o Produto')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 538.338943940000000000
          Top = 37.795300000000000000
          Width = 86.929146060000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL_ITEM
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL_ITEM'
          DisplayFormat.FormatStr = '%2.4n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Quantidade')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 628.780203700000000000
          Top = 37.795300000000000000
          Width = 124.724436300000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL_ITEM
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL_ITEM'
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
      object GroupFooterModelo: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.031540000000000000
        Top = 374.173470000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'GroupFooter2OnBeforePrint'
        object Memo9: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 5.338590000000000000
          Top = 2.149659999999980000
          Width = 207.874150000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Total Reg.: [COUNT(MasterDataItens)]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 628.780203700000000000
          Top = 2.149659999999980000
          Width = 124.724436300000000000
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
            
              '[SUM(<frxDBDatasetREL_NF_VENDIDOS."NFI_VALOR_TOTAL">,MasterDataI' +
              'tens)]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 538.338943940000000000
          Top = 2.149659999999980000
          Width = 86.929146060000000000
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
            
              '[SUM(<frxDBDatasetREL_NF_VENDIDOS."NFI_QUANTIDADE">,MasterDataIt' +
              'ens)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 439.314862990000000000
          Top = 2.149659999999980000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total:')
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
        Top = 457.323130000000000000
        Width = 755.906000000000000000
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 5.338590000000000000
          Top = 0.370130000000017000
          Width = 207.874150000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Total Reg.: [COUNT(MasterDataItens)]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 628.780203700000000000
          Top = 0.370130000000017000
          Width = 124.724436300000000000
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
            
              '[SUM(<frxDBDatasetREL_NF_VENDIDOS."NFI_VALOR_TOTAL">,MasterDataI' +
              'tens)]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 538.338943940000000000
          Top = 0.370130000000017000
          Width = 86.929146060000000000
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
            
              '[SUM(<frxDBDatasetREL_NF_VENDIDOS."NFI_QUANTIDADE">,MasterDataIt' +
              'ens)]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 439.314862990000000000
          Top = 0.370130000000017000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total:')
          ParentFont = False
        end
      end
      object GroupAgrupado: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Height = 19.275575910000000000
        ParentFont = False
        Top = 245.669450000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetREL_NF_VENDIDOS."AGRUPAR"'
        object Memo20: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 19.275575910000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = 15138790
          Memo.UTF8W = (
            '[frxDBDatasetREL_NF_VENDIDOS."AGRUPAR"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
  object fdqryRel_NF_Vendidos: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalEmitida
    SQL.Strings = (
      'select '
      
        '    case :pTipo When '#39'G'#39' Then '#39'GRUPO: '#39' || coalesce(tb_prod_grup' +
        'o.pgru_descricao, '#39'SEM GRUPO'#39')'
      
        '                when '#39'M'#39' Then '#39'MARCA: '#39' || coalesce(tb_prod_marc' +
        'a.pmar_descricao, '#39'SEM MARCA'#39')'
      
        '                when '#39'N'#39' Then '#39'NCM: '#39' || coalesce(tb_produto.prd' +
        '_ncm, '#39'SEM NCM'#39')'
      
        '                when '#39'C'#39' Then '#39'NCM: '#39' || coalesce(tb_produto.prd' +
        '_ncm, '#39'SEM NCM'#39')'
      '    end as agrupar,'
      '    tb_nota_fiscal.nf_modelo,'
      '    tb_nota_fiscal_item.nfi_produto,'
      '    tb_nota_fiscal_item.nfi_descricao,'
      '    sum(tb_nota_fiscal_item.nfi_valor_total) as nfi_valor_total,'
      '    sum(tb_nota_fiscal_item.nfi_quantidade) as nfi_quantidade'
      'from tb_nota_fiscal_item'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal.nf_empresa ' +
        '= tb_nota_fiscal_item.nfi_empresa) and (tb_nota_fiscal.nf_id = t' +
        'b_nota_fiscal_item.nfi_nota_fiscal)'
      
        '   left outer join tb_produto on (tb_nota_fiscal_item.nfi_empres' +
        'a = tb_produto.prd_empresa) and (tb_nota_fiscal_item.nfi_produto' +
        ' = tb_produto.prd_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_empresa = tb' +
        '_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_ma' +
        'rca.pmar_id)'
      
        '   left outer join tb_prod_grupo on (tb_produto.prd_empresa = tb' +
        '_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_gr' +
        'upo.pgru_id)'
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_em' +
        'presa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf' +
        '_natureza_operacao = tb_natureza_operacao.nop_id)'
      ' '
      ' where (tb_nota_fiscal_item.nfi_empresa = 1 )'
      
        ' group by agrupar,                                              ' +
        '                '
      
        '          tb_nota_fiscal.nf_modelo,                             ' +
        '                '
      
        '          tb_nota_fiscal_item.nfi_produto,                      ' +
        '                '
      
        '          tb_nota_fiscal_item.nfi_descricao                     ' +
        '                '
      
        ' order by agrupar, tb_nota_fiscal_item.nfi_descricao, tb_nota_fi' +
        'scal.nf_modelo  ')
    Left = 1131
    Top = 262
    ParamData = <
      item
        Name = 'PTIPO'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 1
      end>
    object fdqryRel_NF_VendidosAGRUPAR: TStringField
      FieldName = 'AGRUPAR'
      Origin = 'AGRUPAR'
      Size = 107
    end
    object fdqryRel_NF_VendidosNF_MODELO: TStringField
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      Size = 2
    end
    object fdqryRel_NF_VendidosNFI_PRODUTO: TIntegerField
      FieldName = 'NFI_PRODUTO'
      Origin = 'NFI_PRODUTO'
      Required = True
    end
    object fdqryRel_NF_VendidosNFI_DESCRICAO: TStringField
      FieldName = 'NFI_DESCRICAO'
      Origin = 'NFI_DESCRICAO'
      Size = 120
    end
    object fdqryRel_NF_VendidosNFI_VALOR_TOTAL: TBCDField
      FieldName = 'NFI_VALOR_TOTAL'
      Origin = 'NFI_VALOR_TOTAL'
      Precision = 18
    end
    object fmtbcdfldRel_NF_VendidosNFI_QUANTIDADE: TFMTBCDField
      FieldName = 'NFI_QUANTIDADE'
      Origin = 'NFI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
  end
  object frxdbdtstREL_NF_VENDIDOS: TfrxDBDataset
    UserName = 'frxDBDatasetREL_NF_VENDIDOS'
    CloseDataSource = False
    FieldAliases.Strings = (
      'AGRUPAR=AGRUPAR'
      'NF_MODELO=NF_MODELO'
      'NFI_PRODUTO=NFI_PRODUTO'
      'NFI_DESCRICAO=NFI_DESCRICAO'
      'NFI_VALOR_TOTAL=NFI_VALOR_TOTAL'
      'NFI_QUANTIDADE=NFI_QUANTIDADE')
    DataSet = fdqryRel_NF_Vendidos
    BCDToCurrency = False
    DataSetOptions = []
    Left = 1131
    Top = 309
  end
  object frxREL_NOTA_FISCAL2: TfrxReport
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 45583.422867708300000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      
        '//Declara'#231#227'o das vari'#225'veis, tem que ser assim, bem no come'#231'o do ' +
        'script  '
      'var '
      '  dAuxTotalVenda    : Double;'
      '  dAuxTotalBase     : Double;'
      '  dAuxTotalICMS     : Double;    '
      '  dAuxTotalST       : Double;'
      '  dAuxTotalIPI      : Double;'
      '  dAuxTotalProd     : Double;'
      '  dAuxTotalFrete    : Double;'
      '  dAuxTotalDesc     : Double;'
      ''
      '  dGrpTotalVenda    : Double;'
      '  dGrpTotalProd     : Double;'
      '  dGrpTotalFrete    : Double;'
      '  dGrpTotalDesc     : Double;      '
      ''
      '  dAuxGeralVenda    : Double;'
      '  dAuxGeralBase     : Double;'
      '  dAuxGeralICMS     : Double;    '
      '  dAuxGeralST       : Double;'
      '  dAuxGeralIPI      : Double;'
      '  dAuxTotImposto    : Double;'
      '    '
      '  dAuxGeralProd     : Double;'
      '  dAuxGeralFrete    : Double;'
      '  dAuxGeralDesc     : Double;      '
      ''
      '  pTipoNota: string;'
      '  pEstado: string;      '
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
        'CAL."NF_VALOR_IPI">;'
      ''
      
        '    dAuxTotalProd  := dAuxTotalProd   + <frxDBDatasetREL_NOTA_FI' +
        'SCAL."NF_VALOR_PRODUTOS">;'
      
        '    dAuxTotalFrete := dAuxTotalFrete  + <frxDBDatasetREL_NOTA_FI' +
        'SCAL."NFI_VALOR_FRETE">;'
      
        '    dAuxTotalDesc  := dAuxTotalDesc  + <frxDBDatasetREL_NOTA_FIS' +
        'CAL."NF_VALOR_DESCONTO">;'
      ''
      
        '    dGrpTotalVenda := dGrpTotalVenda + <frxDBDatasetREL_NOTA_FIS' +
        'CAL."NF_VALOR_TOTAL">;                    '
      
        '    dGrpTotalProd  := dGrpTotalProd   + <frxDBDatasetREL_NOTA_FI' +
        'SCAL."NF_VALOR_PRODUTOS">;'
      
        '    dGrpTotalFrete := dGrpTotalFrete  + <frxDBDatasetREL_NOTA_FI' +
        'SCAL."NFI_VALOR_FRETE">;'
      
        '    dGrpTotalDesc  := dGrpTotalDesc  + <frxDBDatasetREL_NOTA_FIS' +
        'CAL."NF_VALOR_DESCONTO">;        '
      ''
      
        '    dAuxGeralVenda := dAuxGeralVenda + <frxDBDatasetREL_NOTA_FIS' +
        'CAL."NF_VALOR_TOTAL">;'
      
        '    dAuxGeralProd   := dAuxGeralProd   + <frxDBDatasetREL_NOTA_F' +
        'ISCAL."NF_VALOR_PRODUTOS">;'
      
        '    dAuxGeralFrete   := dAuxGeralFrete + <frxDBDatasetREL_NOTA_F' +
        'ISCAL."NFI_VALOR_FRETE">;'
      
        '    dAuxGeralDesc   := dAuxGeralDesc + <frxDBDatasetREL_NOTA_FIS' +
        'CAL."NF_VALOR_DESCONTO">;        '
      ''
      
        '    if ((<frxDBDatasetREL_NOTA_FISCAL."NF_TIPO_NOTA"> = '#39'Sa'#237'das'#39 +
        ') and'
      
        '       (<frxDBDatasetREL_NOTA_FISCAL."NF_FINALIDADE"> = 1))     ' +
        '                             '
      '    then                '
      
        '    dAuxTotImposto := dAuxTotImposto + <frxDBDatasetREL_NOTA_FIS' +
        'CAL."NF_VALOR_TOTAL">;             '
      ''
      
        '    mmValorTotal.Text := FormatFloat('#39'###,##0.00'#39',dAuxTotalVenda' +
        '); '
      
        '    mmTotalProd.Text  := FormatFloat('#39'###,##0.00'#39',dAuxTotalProd)' +
        ';'
      
        '    mmTotalFrete.Text  := FormatFloat('#39'###,##0.00'#39',dAuxTotalFret' +
        'e);        '
      
        '    mmTotalDesc.Text  := FormatFloat('#39'###,##0.00'#39',dAuxTotalDesc)' +
        ';  '
      '                                                               '
      
        '    mmGeralValor.Text      := FormatFloat('#39'###,##0.00'#39',dAuxGeral' +
        'Venda);'
      
        '    mmGeralProd.Text      := FormatFloat('#39'###,##0.00'#39',dAuxGeralP' +
        'rod);'
      
        '    mmGeralFrete.Text      := FormatFloat('#39'###,##0.00'#39',dAuxGeral' +
        'Frete);'
      
        '    mmGeralDesc.Text      := FormatFloat('#39'###,##0.00'#39',dAuxGeralD' +
        'esc);        '
      ''
      
        '    if (<vImposto> > 0) then                                    ' +
        '                                                                ' +
        '                                '
      
        '      mmImposto.Text := '#39'IMPOSTO APROXIMADO: R$'#39' + FormatFloat('#39 +
        '###,##0.00'#39',(dAuxTotImposto * <vImposto>) / 100);        '
      '      '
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
      
        '    mmEmissao.Text := <frxDBDatasetREL_NOTA_FISCAL."NF_DATA_SAID' +
        'A">; //<frxDBDatasetREL_NOTA_FISCAL."NF_DT_LANCAMENTO">;        ' +
        '  '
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
      '    mmUF.Font.Color           := clRed;'
      '    mmTotProduto.Font.Color   := clRed;'
      '    mmTotFrete.Font.Color     := clRed;'
      '    mmTotDesc.Font.Color      := clRed;        '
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
      '    mmUF.Font.Color           := clBlack;'
      '    mmTotProduto.Font.Color   := clBlack;'
      '    mmTotFrete.Font.Color     := clBlack;'
      '    mmTotDesc.Font.Color      := clBlack;        '
      '    mmNatureza.Font.Color     := clBlack;        '
      '  end          '
      'end;'
      ''
      'procedure GroupFooter1OnBeforePrint(Sender: TfrxComponent);'
      'begin    '
      '  mmValorTotal.Text := FormatFloat('#39'###,##0.00'#39',dAuxTotalVenda);'
      '  mmTotalProd.Text := FormatFloat('#39'###,##0.00'#39',dAuxTotalProd);'
      '  mmTotalFrete.Text := FormatFloat('#39'###,##0.00'#39',dAuxTotalFrete);'
      
        '  mmTotalDesc.Text := FormatFloat('#39'###,##0.00'#39',dAuxTotalDesc);  ' +
        '    '
      'end;'
      ''
      'procedure GroupHeader1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  if (<frxDBDatasetREL_NOTA_FISCAL."NF_TIPO_NOTA"> <> pTipoNota)' +
        ' then'
      '  begin              '
      '    dAuxTotalVenda := 0;'
      '    dAuxTotalBase  := 0;'
      '    dAuxTotalICMS  := 0;    '
      '    dAuxTotalST    := 0;'
      '    dAuxTotalIPI   := 0;'
      '    dAuxTotalProd  := 0;'
      '    dAuxTotalFrete := 0;'
      '    dAuxTotalDesc  := 0;        '
      
        '    pTipoNota := <frxDBDatasetREL_NOTA_FISCAL."NF_TIPO_NOTA">;  ' +
        '   '
      '  end;                  '
      'end;'
      ''
      'procedure PageFooter1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  mmGeralValor.Text      := FormatFloat('#39'###,##0.00'#39',dAuxGeralVe' +
        'nda);'
      
        '  mmGeralProd.Text      := FormatFloat('#39'###,##0.00'#39',dAuxGeralPro' +
        'd);'
      
        '  mmGeralFrete.Text      := FormatFloat('#39'###,##0.00'#39',dAuxGeralFr' +
        'ete);'
      
        '  mmGeralDesc.Text      := FormatFloat('#39'###,##0.00'#39',dAuxGeralDes' +
        'c);      '
      'end;'
      '       '
      'procedure GroupFooter4OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  mmEstadoNF.Text := FormatFloat('#39'###,##0.00'#39',dGrpTotalVenda);'
      '  mmEstadoProd.Text := FormatFloat('#39'###,##0.00'#39',dGrpTotalProd);'
      
        '  mmEstadoFrete.Text := FormatFloat('#39'###,##0.00'#39',dGrpTotalFrete)' +
        ';'
      
        '  mmEstadoDesc.Text := FormatFloat('#39'###,##0.00'#39',dGrpTotalDesc); ' +
        '     '
      'end;'
      ''
      'procedure GroupHeader4OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if (<frxDBDatasetREL_NOTA_FISCAL."NF_UF"> <> pEstado) then'
      '  begin              '
      '    dGrpTotalVenda := 0;'
      '    dGrpTotalProd  := 0;'
      '    dGrpTotalFrete := 0;'
      '    dGrpTotalDesc  := 0;'
      '    pEstado := <frxDBDatasetREL_NOTA_FISCAL."NF_UF">;     '
      '  end;                  '
      'end;'
      ''
      'begin    '
      
        '  // inicializar a vari'#225'vel, tem que ser dentro deste begin/end ' +
        'que aparece por default no script'
      '  dAuxTotalVenda := 0;'
      '  dAuxTotalBase  := 0;'
      '  dAuxTotalICMS  := 0;    '
      '  dAuxTotalST    := 0;'
      '  dAuxTotalIPI   := 0;'
      '  dAuxTotalProd  := 0;'
      '  dAuxTotalFrete := 0;'
      '  dAuxTotalDesc  := 0;      '
      ''
      '  dAuxGeralVenda := 0;  '
      '  dAuxGeralBase  := 0;  '
      '  dAuxGeralICMS  := 0;      '
      '  dAuxGeralST    := 0;  '
      '  dAuxGeralIPI   := 0;'
      '  dAuxGeralProd  := 0;'
      '  dAuxGeralFrete := 0;      '
      '  dAuxTotImposto := 0;'
      '  dAuxGeralDesc  := 0;'
      ''
      '  dGrpTotalVenda := 0;'
      '  dGrpTotalProd  := 0;'
      '  dGrpTotalFrete := 0;'
      '  dGrpTotalDesc  := 0;'
      '    '
      '  pTipoNota := '#39#39';'
      '  pEstado := '#39#39';      '
      'end.')
    Left = 1128
    Top = 403
    Datasets = <
      item
        DataSet = frxdbREL_NF_RESUMO_CFOP
        DataSetName = 'frxDBDatasetREL_NF_RESUMO_CFOP'
      end
      item
        DataSet = frxdbREL_NF_RESUMO_PGTO
        DataSetName = 'frxDBDatasetREL_NF_RESUMO_PGTO'
      end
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
      end
      item
        Name = 'vGBaseIcms'
        Value = Null
      end
      item
        Name = 'vGVlrIcms'
        Value = Null
      end
      item
        Name = 'vGVlrST'
        Value = Null
      end
      item
        Name = 'vGVlrIPI'
        Value = Null
      end
      item
        Name = 'vGTotNF'
        Value = Null
      end
      item
        Name = 'vTipoNota'
        Value = Null
      end
      item
        Name = 'vImposto'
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
    object RelNotaFiscalEmitidaSintetico2: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      OnBeforePrint = 'Page1OnBeforePrint'
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 453.543600000000000000
        Visible = False
        Width = 1084.725110000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 691.984850000000000000
          Top = 3.503710000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Total:')
          ParentFont = False
        end
        object mmGeralValor: TfrxMemoView
          AllowVectorExport = True
          Left = 1009.134510000000000000
          Top = 3.503710000000000000
          Width = 75.590551180000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          ParentFont = False
        end
        object mmGeralProd: TfrxMemoView
          AllowVectorExport = True
          Left = 787.685530000000000000
          Top = 3.503710000000000000
          Width = 71.811028500000000000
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
          Frame.Typ = []
          HAlign = haRight
          ParentFont = False
        end
        object mmGeralFrete: TfrxMemoView
          AllowVectorExport = True
          Left = 861.276130000000000000
          Top = 3.503710000000000000
          Width = 71.811028500000000000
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
          Frame.Typ = []
          HAlign = haRight
          ParentFont = False
        end
        object mmGeralDesc: TfrxMemoView
          AllowVectorExport = True
          Left = 935.323440000000000000
          Top = 3.503710000000000000
          Width = 71.811028500000000000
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
          Frame.Typ = []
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
        Height = 20.220489530000000000
        Top = 498.897960000000000000
        Width = 1084.725110000000000000
        OnBeforePrint = 'PageFooter1OnBeforePrint'
        object Memo4: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 1.102379290000000000
          Width = 1009.134510000000000000
          Height = 19.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 1009.134510000000000000
          Top = 1.102379290000000000
          Width = 75.590600000000000000
          Height = 19.118110240000000000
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
          VAlign = vaCenter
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
        Top = 291.023810000000000000
        Width = 1084.725110000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstREL_NOTA_FISCAL
        DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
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
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL."NF_DT_EMISSAO"]')
          ParentFont = False
        end
        object mmNumero: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL."NF_NUMERO"]')
          ParentFont = False
        end
        object mmDestinatario: TfrxMemoView
          AllowVectorExport = True
          Left = 207.669450000000000000
          Top = 2.000000000000000000
          Width = 301.606308980000000000
          Height = 15.118110240000000000
          DataField = 'NF_DESTINATARIO'
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL."NF_DESTINATARIO"]')
          ParentFont = False
        end
        object mmValor: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL."NF_VALOR_TOTAL"]')
          ParentFont = False
        end
        object mmStatus: TfrxMemoView
          AllowVectorExport = True
          Left = 544.685530000000000000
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
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL."NF_DESCRICAO_STATUS"]')
          ParentFont = False
        end
        object mmNatureza: TfrxMemoView
          AllowVectorExport = True
          Left = 645.189550000000000000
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
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL."NOP_DESCRICAO_NF"]')
          ParentFont = False
        end
        object mmData: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haCenter
          ParentFont = False
        end
        object mmTotProduto: TfrxMemoView
          AllowVectorExport = True
          Left = 786.685530000000000000
          Top = 2.000000000000000000
          Width = 71.811028500000000000
          Height = 15.118110240000000000
          DataField = 'NF_VALOR_PRODUTOS'
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL."NF_VALOR_PRODUTOS"]')
          ParentFont = False
        end
        object mmTotFrete: TfrxMemoView
          AllowVectorExport = True
          Left = 861.276130000000000000
          Top = 2.000000000000000000
          Width = 71.811028500000000000
          Height = 15.118110240000000000
          DataField = 'NFI_VALOR_FRETE'
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL."NFI_VALOR_FRETE"]')
          ParentFont = False
        end
        object mmUF: TfrxMemoView
          AllowVectorExport = True
          Left = 510.795610000000000000
          Top = 2.000000000000000000
          Width = 30.236240000000000000
          Height = 15.118110240000000000
          DataField = 'NF_UF'
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL."NF_UF"]')
          ParentFont = False
        end
        object mmTotDesc: TfrxMemoView
          AllowVectorExport = True
          Left = 935.323440000000000000
          Top = 2.000000000000000000
          Width = 71.811028500000000000
          Height = 15.118110240000000000
          DataField = 'NF_VALOR_DESCONTO'
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_NOTA_FISCAL."NF_VALOR_DESCONTO"]')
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
        Height = 75.590551180000000000
        Top = 18.897650000000000000
        Width = 1084.725110000000000000
        OnBeforePrint = 'PageHeader1OnBeforePrint'
        object Memo3: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1084.725110000000000000
          Height = 75.590551180000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 723.653533540000000000
          Top = 33.015745590000000000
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
          Left = 723.653533540000000000
          Top = 55.251966060000000000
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
          Top = 3.779530000000000000
          Width = 680.315400000000000000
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
          Top = 36.015770000000000000
          Width = 680.315400000000000000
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
          Top = 59.031540000000000000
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
          Top = 59.031583940000000000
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
          Top = 59.031583940000000000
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
          Left = 723.653977800000000000
          Top = 7.779530000000000000
          Width = 359.055118110000000000
          Height = 18.897637800000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[vNomeEmpresa]')
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 194.315090000000000000
          Top = 59.031540000000000000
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
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 52.913420000000000000
        Top = 154.960730000000000000
        Width = 1084.725110000000000000
        OnBeforePrint = 'GroupHeader1OnBeforePrint'
        Condition = 'frxDBDatasetREL_NOTA_FISCAL."NF_TIPO_NOTA"'
        ReprintOnNewPage = True
        object frxDBDatasetREL_NOTA_FISCALNF_TIPO_NOTA: TfrxMemoView
          AllowVectorExport = True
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
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Emiss'#227'o')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'N'#186' NF-e')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 207.669450000000000000
          Top = 36.795300000000000000
          Width = 301.606308980000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Destinat'#225'rio / Remetente')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 1009.134510000000000000
          Top = 36.795300000000000000
          Width = 71.811028500000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor NF-e')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 544.685530000000000000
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
          Frame.Typ = []
          Memo.UTF8W = (
            'Status NF-e')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 645.189550000000000000
          Top = 36.795300000000000000
          Width = 142.866141730000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Natureza de Opera'#231#227'o')
          ParentFont = False
        end
        object mmTitulo: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Entrada')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 787.685530000000000000
          Top = 36.795300000000000000
          Width = 71.811028500000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Tot. Produto')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 861.276130000000000000
          Top = 36.795300000000000000
          Width = 71.811028500000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Frete')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 510.795610000000000000
          Top = 36.795300000000000000
          Width = 30.236240000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'UF')
          ParentFont = False
        end
        object Memo59: TfrxMemoView
          AllowVectorExport = True
          Left = 935.323440000000000000
          Top = 36.795300000000000000
          Width = 71.811028500000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Desconto')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 374.173470000000000000
        Width = 1084.725110000000000000
        OnAfterPrint = 'GroupFooter1OnAfterPrint'
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 691.984850000000000000
          Top = 1.779530000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Total:')
          ParentFont = False
        end
        object mmQtdeReg: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 1.779530000000000000
          Width = 136.063080000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Total Reg.: [<Line>]')
          ParentFont = False
        end
        object mmValorTotal: TfrxMemoView
          AllowVectorExport = True
          Left = 1009.134510000000000000
          Top = 1.779530000000000000
          Width = 75.590551180000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          ParentFont = False
        end
        object mmTotalProd: TfrxMemoView
          AllowVectorExport = True
          Left = 787.685530000000000000
          Top = 1.779530000000000000
          Width = 71.811028500000000000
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
          Frame.Typ = []
          HAlign = haRight
          ParentFont = False
        end
        object mmTotalFrete: TfrxMemoView
          AllowVectorExport = True
          Left = 861.276130000000000000
          Top = 1.779530000000000000
          Width = 71.811028500000000000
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
          Frame.Typ = []
          HAlign = haRight
          ParentFont = False
        end
        object mmImposto: TfrxMemoView
          AllowVectorExport = True
          Left = 147.401670000000000000
          Top = 1.779530000000020000
          Width = 298.582870000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          ParentFont = False
        end
        object mmTotalDesc: TfrxMemoView
          AllowVectorExport = True
          Left = 935.323440000000000000
          Top = 1.779530000000000000
          Width = 71.811028500000000000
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
          Frame.Typ = []
          ParentFont = False
        end
      end
      object GroupHeader4: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 37.795265830000000000
        Top = 230.551330000000000000
        Width = 1084.725110000000000000
        OnBeforePrint = 'GroupHeader4OnBeforePrint'
        Condition = 'frxDBDatasetREL_NOTA_FISCAL."NF_UF"'
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Width = 1084.725110000000000000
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
            'Estado: [frxDBDatasetREL_NOTA_FISCAL."NF_UF"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupFooter4: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 332.598640000000000000
        Width = 1084.725110000000000000
        OnBeforePrint = 'GroupFooter4OnBeforePrint'
        object Memo57: TfrxMemoView
          AllowVectorExport = True
          Left = 691.984850000000000000
          Top = 1.779530000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Estado:')
          ParentFont = False
        end
        object Memo58: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 1.779530000000000000
          Width = 136.063080000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Total Reg.: [<Line>]')
          ParentFont = False
        end
        object mmEstadoNF: TfrxMemoView
          AllowVectorExport = True
          Left = 1009.134510000000000000
          Top = 1.779530000000000000
          Width = 75.590551180000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          ParentFont = False
        end
        object mmEstadoProd: TfrxMemoView
          AllowVectorExport = True
          Left = 787.685530000000000000
          Top = 1.779530000000000000
          Width = 71.811028500000000000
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
          Frame.Typ = []
          HAlign = haRight
          ParentFont = False
        end
        object mmEstadoFrete: TfrxMemoView
          AllowVectorExport = True
          Left = 861.276130000000000000
          Top = 1.779530000000000000
          Width = 71.811028500000000000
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
          Frame.Typ = []
          HAlign = haRight
          ParentFont = False
        end
        object Memo62: TfrxMemoView
          AllowVectorExport = True
          Left = 147.401670000000000000
          Top = 1.779530000000020000
          Width = 298.582870000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          ParentFont = False
        end
        object mmEstadoDesc: TfrxMemoView
          AllowVectorExport = True
          Left = 935.323440000000000000
          Top = 1.779530000000000000
          Width = 71.811028500000000000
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
          Frame.Typ = []
          HAlign = haRight
          ParentFont = False
        end
      end
    end
    object RelNotaFiscalEmitidaSinteticoComTotalizadores: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object PageHeader2: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 75.590551180000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo25: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 718.110700000000000000
          Height = 75.590551180000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 3.779530000000000000
          Width = 298.582870000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Resumo Totalizadores NFC-e')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 59.031540000000000000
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
        object Memo31: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 391.055337800000000000
          Top = 4.000000000000000000
          Width = 325.039348110000000000
          Height = 68.031527800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 194.315090000000000000
          Top = 59.031540000000000000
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
      object MasterData2: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 226.771800000000000000
        Width = 718.110700000000000000
        DataSet = frxdbREL_NF_RESUMO_CFOP
        DataSetName = 'frxDBDatasetREL_NF_RESUMO_CFOP'
        RowCount = 0
        object Memo49: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 718.110700000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 67.779530000000000000
          Top = 3.779529999999990000
          Width = 64.251966060000000000
          Height = 15.118110240000000000
          DataField = 'CST_CSOSN'
          DataSet = frxdbREL_NF_RESUMO_CFOP
          DataSetName = 'frxDBDatasetREL_NF_RESUMO_CFOP'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_NF_RESUMO_CFOP."CST_CSOSN"]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 197.944960000000000000
          Top = 3.779529999999990000
          Width = 105.826796060000000000
          Height = 15.118110240000000000
          DataField = 'NFI_VALOR_TOTAL'
          DataSet = frxdbREL_NF_RESUMO_CFOP
          DataSetName = 'frxDBDatasetREL_NF_RESUMO_CFOP'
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
            '[frxDBDatasetREL_NF_RESUMO_CFOP."NFI_VALOR_TOTAL"]')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          AllowVectorExport = True
          Left = 0.779530000000000000
          Top = 3.779529999999990000
          Width = 64.251966060000000000
          Height = 15.118110240000000000
          DataField = 'NFI_CFOP'
          DataSet = frxdbREL_NF_RESUMO_CFOP
          DataSetName = 'frxDBDatasetREL_NF_RESUMO_CFOP'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_NF_RESUMO_CFOP."NFI_CFOP"]')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          AllowVectorExport = True
          Left = 133.779530000000000000
          Top = 3.779529999999990000
          Width = 64.251966060000000000
          Height = 15.118110240000000000
          DataField = 'NFI_ICMS_ALIQ'
          DataSet = frxdbREL_NF_RESUMO_CFOP
          DataSetName = 'frxDBDatasetREL_NF_RESUMO_CFOP'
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
            '[frxDBDatasetREL_NF_RESUMO_CFOP."NFI_ICMS_ALIQ"]')
          ParentFont = False
        end
        object Memo55: TfrxMemoView
          AllowVectorExport = True
          Left = 306.921460000000000000
          Top = 3.779529999999990000
          Width = 105.826796060000000000
          Height = 15.118110240000000000
          DataField = 'NFI_ICMS_VALOR'
          DataSet = frxdbREL_NF_RESUMO_CFOP
          DataSetName = 'frxDBDatasetREL_NF_RESUMO_CFOP'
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
            '[frxDBDatasetREL_NF_RESUMO_CFOP."NFI_ICMS_VALOR"]')
          ParentFont = False
        end
      end
      object MasterData3: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677165350000000000
        Top = 389.291590000000000000
        Width = 718.110700000000000000
        DataSet = frxdbREL_NF_RESUMO_PGTO
        DataSetName = 'frxDBDatasetREL_NF_RESUMO_PGTO'
        RowCount = 0
        object Memo39: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 718.110700000000000000
          Height = 22.677165350000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Top = 3.779530000000020000
          Width = 147.401626060000000000
          Height = 15.118110240000000000
          DataField = 'PDESCRICAO_PGTO'
          DataSet = frxdbREL_NF_RESUMO_PGTO
          DataSetName = 'frxDBDatasetREL_NF_RESUMO_PGTO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_NF_RESUMO_PGTO."PDESCRICAO_PGTO"]')
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          AllowVectorExport = True
          Left = 148.811070000000000000
          Top = 3.779530000000020000
          Width = 151.181156060000000000
          Height = 15.118110240000000000
          DataField = 'NFCE_VALOR_RECEBIDO'
          DataSet = frxdbREL_NF_RESUMO_PGTO
          DataSetName = 'frxDBDatasetREL_NF_RESUMO_PGTO'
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
            '[frxDBDatasetREL_NF_RESUMO_PGTO."NFCE_VALOR_RECEBIDO"]')
          ParentFont = False
        end
      end
      object GroupHeader2: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 47.244094490000000000
        Top = 154.960730000000000000
        Width = 718.110700000000000000
        Condition = '1'
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 133.779530000000000000
          Top = 28.779530000000000000
          Width = 64.251966060000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Al'#237'quota')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 197.944960000000000000
          Top = 28.779530000000000000
          Width = 105.826796060000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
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
        object Memo46: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Top = 0.779529999999994000
          Width = 718.110700000000000000
          Height = 26.456700240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Fill.BackColor = 15461355
          HAlign = haCenter
          Memo.UTF8W = (
            'Resumo CFOP')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo51: TfrxMemoView
          AllowVectorExport = True
          Left = 0.779530000000000000
          Top = 28.779530000000000000
          Width = 64.251966060000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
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
        object Memo52: TfrxMemoView
          AllowVectorExport = True
          Left = 67.779530000000000000
          Top = 28.779530000000000000
          Width = 64.251966060000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Cst/Csosn')
          ParentFont = False
        end
        object Memo54: TfrxMemoView
          AllowVectorExport = True
          Left = 306.921460000000000000
          Top = 28.779530000000000000
          Width = 105.826796060000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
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
      end
      object GroupHeader3: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 47.244094490000000000
        Top = 317.480520000000000000
        Width = 718.110700000000000000
        Condition = '2'
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 28.724409450000000000
          Width = 147.401626060000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Forma de Pgto')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 152.590600000000000000
          Top = 28.724409450000000000
          Width = 151.181156060000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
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
        object Memo47: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Top = 0.755905509999991000
          Width = 718.110700000000000000
          Height = 26.456700240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Fill.BackColor = 15461355
          HAlign = haCenter
          Memo.UTF8W = (
            'Resumo Forma de Pagamento')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupFooter2: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 272.126160000000000000
        Width = 718.110700000000000000
        object Memo44: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 718.110700000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haRight
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 197.944960000000000000
          Top = 3.779530000000020000
          Width = 105.826796060000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_NF_RESUMO_CFOP
          DataSetName = 'frxDBDatasetREL_NF_RESUMO_CFOP'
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
            
              '[SUM(<frxDBDatasetREL_NF_RESUMO_CFOP."NFI_VALOR_TOTAL">,MasterDa' +
              'ta2)]')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Left = 50.779530000000000000
          Top = 3.779530000000020000
          Width = 147.401626060000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total:')
          ParentFont = False
        end
        object Memo56: TfrxMemoView
          AllowVectorExport = True
          Left = 306.921460000000000000
          Top = 3.779530000000020000
          Width = 105.826796060000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_NF_RESUMO_CFOP
          DataSetName = 'frxDBDatasetREL_NF_RESUMO_CFOP'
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
            
              '[SUM(<frxDBDatasetREL_NF_RESUMO_CFOP."NFI_ICMS_VALOR">,MasterDat' +
              'a2)]')
          ParentFont = False
        end
      end
      object GroupFooter3: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 434.645950000000000000
        Width = 718.110700000000000000
        object Memo45: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 718.110700000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haRight
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          AllowVectorExport = True
          Left = 149.590600000000000000
          Top = 3.779530000000020000
          Width = 151.181156060000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_NF_RESUMO_CFOP
          DataSetName = 'frxDBDatasetREL_NF_RESUMO_CFOP'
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
            
              '[SUM(<frxDBDatasetREL_NF_RESUMO_PGTO."NFCE_VALOR_RECEBIDO">,Mast' +
              'erData3)]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          AllowVectorExport = True
          Left = 0.779530000000000000
          Top = 3.779530000000020000
          Width = 147.401626060000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_NOTA_FISCAL
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total:')
          ParentFont = False
        end
      end
    end
  end
  object dsLISTA_NF_IMPORTAR: TDataSource
    DataSet = fdqryLISTA_NF_IMPORTAR
    Left = 1128
    Top = 504
  end
  object fdqryLISTA_NF_IMPORTAR: TFDQuery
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
      '    tb_nota_fiscal.nf_pre_venda,'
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
      '    tb_nota_fiscal.nf_aliq_cred_icms,'
      '    tb_nota_fiscal.nf_valor_cred_icms,'
      '    tb_nota_fiscal_nfe.nfe_chave_acesso,'
      '    tb_nota_fiscal_nfe.nfe_cod_retorno,'
      '    tb_nota_fiscal_nfe.nfe_caminho_pdf,'
      '    tb_nota_fiscal_nfe.nfe_caminho_xml,'
      '    tb_nota_fiscal_nfe.nfe_xml,'
      '    tb_nota_fiscal_nfe.nfe_msg_retorno,'
      
        '    coalesce(tb_cliente.cli_id, tb_fornecedor.for_id) as nf_cod_' +
        'dest,'
      
        '    case when coalesce(tb_nota_fiscal.nf_cliente_avulso, '#39'N'#39') <>' +
        ' '#39'S'#39' then coalesce('#39'CLI: '#39'||tb_cliente.cli_rsocial_nome, '#39'FOR: '#39 +
        '||tb_fornecedor.for_rsocial_nome)'
      
        '                                                                ' +
        '     else '#39'CLI: '#39' || tb_nota_fiscal.nf_avulso_razao'
      '    end as nf_destinatario,'
      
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
      '    tb_nota_fiscal.nf_carga,'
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
        '= tb_nota_fiscal_nfe.nfe_notafiscal)   '
      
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
      '   )'
      'order by tb_nota_fiscal.nf_id desc')
    Left = 1128
    Top = 452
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
    object fdqryLISTA_NF_IMPORTARNF_EMPRESA: TIntegerField
      FieldName = 'NF_EMPRESA'
      Origin = 'NF_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NF_IMPORTARNF_ID: TIntegerField
      DisplayLabel = 'C'#243'digo '
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NF_IMPORTARNF_ENTRADA_SAIDA: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'NF_ENTRADA_SAIDA'
      Origin = 'NF_ENTRADA_SAIDA'
      Size = 1
    end
    object fdqryLISTA_NF_IMPORTARNF_MODELO: TStringField
      DisplayLabel = 'Modelo'
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      Size = 2
    end
    object fdqryLISTA_NF_IMPORTARNF_SUBSERIE: TStringField
      DisplayLabel = 'Sub S'#233'rie'
      FieldName = 'NF_SUBSERIE'
      Origin = 'NF_SUBSERIE'
      Size = 2
    end
    object fdqryLISTA_NF_IMPORTARNF_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
    end
    object fdqryLISTA_NF_IMPORTARNF_DT_EMISSAO: TDateField
      DisplayLabel = 'Emiss'#227'o'
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
    end
    object fdqryLISTA_NF_IMPORTARNF_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'NF_DT_LANCAMENTO'
      Origin = 'NF_DT_LANCAMENTO'
    end
    object fdqryLISTA_NF_IMPORTARNF_NATUREZA_OPERACAO: TIntegerField
      DisplayLabel = 'C'#243'd.Nat.Op'
      FieldName = 'NF_NATUREZA_OPERACAO'
      Origin = 'NF_NATUREZA_OPERACAO'
    end
    object fdqryLISTA_NF_IMPORTARNOP_DESCRICAO_NF: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Natureza Opera'#231#227'o'
      FieldName = 'NOP_DESCRICAO_NF'
      Origin = 'NOP_DESCRICAO_NF'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_NF_IMPORTARNOP_CFOP: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'CFOP'
      FieldName = 'NOP_CFOP'
      Origin = 'NOP_CFOP'
      ProviderFlags = []
      ReadOnly = True
      Size = 4
    end
    object fdqryLISTA_NF_IMPORTARNF_PEDIDO_VENDA: TIntegerField
      DisplayLabel = 'Pedido Venda'
      FieldName = 'NF_PEDIDO_VENDA'
      Origin = 'NF_PEDIDO_VENDA'
    end
    object fdqryLISTA_NF_IMPORTARNF_DATA_SAIDA: TDateField
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
    end
    object fdqryLISTA_NF_IMPORTARNF_HORA_SAIDA: TTimeField
      FieldName = 'NF_HORA_SAIDA'
      Origin = 'NF_HORA_SAIDA'
    end
    object fdqryLISTA_NF_IMPORTARNF_CLIENTE: TIntegerField
      FieldName = 'NF_CLIENTE'
      Origin = 'NF_CLIENTE'
    end
    object fdqryLISTA_NF_IMPORTARNF_FORNECEDOR: TIntegerField
      FieldName = 'NF_FORNECEDOR'
      Origin = 'NF_FORNECEDOR'
    end
    object fdqryLISTA_NF_IMPORTARNF_VOLUME: TIntegerField
      FieldName = 'NF_VOLUME'
      Origin = 'NF_VOLUME'
    end
    object fdqryLISTA_NF_IMPORTARNF_ESPECIE: TStringField
      FieldName = 'NF_ESPECIE'
      Origin = 'NF_ESPECIE'
      Size = 60
    end
    object fdqryLISTA_NF_IMPORTARNF_MARCA: TStringField
      FieldName = 'NF_MARCA'
      Origin = 'NF_MARCA'
      Size = 60
    end
    object fdqryLISTA_NF_IMPORTARNF_NUMERACAO: TStringField
      FieldName = 'NF_NUMERACAO'
      Origin = 'NF_NUMERACAO'
      Size = 60
    end
    object fdqryLISTA_NF_IMPORTARNF_PESO_LIQUIDO: TBCDField
      FieldName = 'NF_PESO_LIQUIDO'
      Origin = 'NF_PESO_LIQUIDO'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_NF_IMPORTARNF_PESO_BRUTO: TBCDField
      FieldName = 'NF_PESO_BRUTO'
      Origin = 'NF_PESO_BRUTO'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_NF_IMPORTARNF_TRANSPORTADOR: TIntegerField
      FieldName = 'NF_TRANSPORTADOR'
      Origin = 'NF_TRANSPORTADOR'
    end
    object fdqryLISTA_NF_IMPORTARNF_PLACA: TStringField
      FieldName = 'NF_PLACA'
      Origin = 'NF_PLACA'
      Size = 8
    end
    object fdqryLISTA_NF_IMPORTARNF_TIPO_FRETE: TIntegerField
      FieldName = 'NF_TIPO_FRETE'
      Origin = 'NF_TIPO_FRETE'
    end
    object fdqryLISTA_NF_IMPORTARNF_FORMA_PAGTO: TIntegerField
      FieldName = 'NF_FORMA_PAGTO'
      Origin = 'NF_FORMA_PAGTO'
    end
    object fdqryLISTA_NF_IMPORTARNF_DADOS_ADICIONAIS: TBlobField
      FieldName = 'NF_DADOS_ADICIONAIS'
      Origin = 'NF_DADOS_ADICIONAIS'
    end
    object fdqryLISTA_NF_IMPORTARNF_VALOR_BC_ICMS_FRETE: TBCDField
      FieldName = 'NF_VALOR_BC_ICMS_FRETE'
      Origin = 'NF_VALOR_BC_ICMS_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_IMPORTARNF_VALOR_ICMS_FRETE: TBCDField
      FieldName = 'NF_VALOR_ICMS_FRETE'
      Origin = 'NF_VALOR_ICMS_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_IMPORTARNF_VALOR_PRODUTOS: TBCDField
      DisplayLabel = 'Valor Mercadorias'
      FieldName = 'NF_VALOR_PRODUTOS'
      Origin = 'NF_VALOR_PRODUTOS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_IMPORTARNF_VALOR_BC_ICMS: TBCDField
      FieldName = 'NF_VALOR_BC_ICMS'
      Origin = 'NF_VALOR_BC_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_IMPORTARNF_VALOR_ICMS: TBCDField
      FieldName = 'NF_VALOR_ICMS'
      Origin = 'NF_VALOR_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_IMPORTARNF_VALOR_BC_ST: TBCDField
      FieldName = 'NF_VALOR_BC_ST'
      Origin = 'NF_VALOR_BC_ST'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_IMPORTARNF_VALOR_ST: TBCDField
      FieldName = 'NF_VALOR_ST'
      Origin = 'NF_VALOR_ST'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_IMPORTARNF_VALOR_BC_IPI: TBCDField
      FieldName = 'NF_VALOR_BC_IPI'
      Origin = 'NF_VALOR_BC_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_IMPORTARNF_VALOR_IPI: TBCDField
      FieldName = 'NF_VALOR_IPI'
      Origin = 'NF_VALOR_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_IMPORTARNF_VALOR_DESPESAS: TBCDField
      FieldName = 'NF_VALOR_DESPESAS'
      Origin = 'NF_VALOR_DESPESAS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_IMPORTARNF_VALOR_DESCONTO: TBCDField
      FieldName = 'NF_VALOR_DESCONTO'
      Origin = 'NF_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_IMPORTARNF_VALOR_FRETE: TBCDField
      FieldName = 'NF_VALOR_FRETE'
      Origin = 'NF_VALOR_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_IMPORTARNF_VALOR_SEGURO: TBCDField
      FieldName = 'NF_VALOR_SEGURO'
      Origin = 'NF_VALOR_SEGURO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_IMPORTARNF_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'NF_VALOR_TOTAL'
      Origin = 'NF_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_IMPORTARNF_DESTINATARIO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Destinat'#225'rio'
      FieldName = 'NF_DESTINATARIO'
      Origin = 'NF_DESTINATARIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_NF_IMPORTARNF_COD_DEST: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'd. Destinat'#225'rio'
      FieldName = 'NF_COD_DEST'
      Origin = 'NF_COD_DEST'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NF_IMPORTARFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_NF_IMPORTARCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_NF_IMPORTARNF_UF_ESTADO_DESTINATARIO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'UF'
      FieldName = 'NF_UF_ESTADO_DESTINATARIO'
      Origin = 'NF_UF_ESTADO_DESTINATARIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_NF_IMPORTARNF_SERIE: TIntegerField
      DisplayLabel = 'S'#233'rie'
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
    end
    object fdqryLISTA_NF_IMPORTARNF_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'NF_STATUS'
      Origin = 'NF_STATUS'
      Size = 1
    end
    object fdqryLISTA_NF_IMPORTARNFE_CAMINHO_PDF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFE_CAMINHO_PDF'
      Origin = 'NFE_CAMINHO_PDF'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryLISTA_NF_IMPORTARNFE_CAMINHO_XML: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Caminho XML'
      FieldName = 'NFE_CAMINHO_XML'
      Origin = 'NFE_CAMINHO_XML'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryLISTA_NF_IMPORTARNF_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'NF_SELECIONADO'
      Origin = 'NF_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_NF_IMPORTARNF_EMAIL_DEST: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'e-Mail Destinat'#225'rio'
      FieldName = 'NF_EMAIL_DEST'
      Origin = 'NF_EMAIL_DEST'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_NF_IMPORTARNOP_GERA_FINANCEIRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOP_GERA_FINANCEIRO'
      Origin = 'NOP_GERA_FINANCEIRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_NF_IMPORTARNF_FINALIDADE: TIntegerField
      FieldName = 'NF_FINALIDADE'
      Origin = 'NF_FINALIDADE'
    end
    object fdqryLISTA_NF_IMPORTARNF_CARGA: TIntegerField
      DisplayLabel = 'Carga'
      FieldName = 'NF_CARGA'
      Origin = 'NF_CARGA'
    end
    object fdqryLISTA_NF_IMPORTARNFE_XML: TBlobField
      AutoGenerateValue = arDefault
      DisplayLabel = 'XML'
      FieldName = 'NFE_XML'
      Origin = 'NFE_XML'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NF_IMPORTARNF_ALIQ_CRED_ICMS: TBCDField
      DisplayLabel = 'Aliq. Cr'#233'd. ICMS'
      FieldName = 'NF_ALIQ_CRED_ICMS'
      Origin = 'NF_ALIQ_CRED_ICMS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_IMPORTARNF_VALOR_CRED_ICMS: TBCDField
      DisplayLabel = 'Valor Cr'#233'd. ICMS'
      FieldName = 'NF_VALOR_CRED_ICMS'
      Origin = 'NF_VALOR_CRED_ICMS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_IMPORTARNFE_COD_RETORNO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFE_COD_RETORNO'
      Origin = 'NFE_COD_RETORNO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NF_IMPORTARNF_PRE_VENDA: TIntegerField
      DisplayLabel = 'Pr'#233'-Venda'
      FieldName = 'NF_PRE_VENDA'
      Origin = 'NF_PRE_VENDA'
    end
    object fdqryLISTA_NF_IMPORTARNFE_MSG_RETORNO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Retorno'
      FieldName = 'NFE_MSG_RETORNO'
      Origin = 'NFE_MSG_RETORNO'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryLISTA_NF_IMPORTARNFE_CHAVE_ACESSO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFE_CHAVE_ACESSO'
      Origin = 'NFE_CHAVE_ACESSO'
      ProviderFlags = []
      ReadOnly = True
      Size = 44
    end
  end
  object fdqryTB_NOTA_FISCAL_CONFIG: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalEmitida
    SQL.Strings = (
      'select *'
      'from tb_nota_fiscal_config'
      'where (tb_nota_fiscal_config.nfc_empresa = :nfc_empresa)')
    Left = 1128
    Top = 568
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
  object fdqryLISTA_NOTA_FISCAL_PENDENTE: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalEmitida
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_pessoa.pes_rsocial_nome,'
      '    tb_natureza_operacao.nop_descricao_nf,'
      '    tb_natureza_operacao.nop_descricao,'
      '    tb_nota_fiscal.nf_dest_uf,'
      '    tb_nota_fiscal.nf_dest_cidade_nome,'
      '    tb_nota_fiscal.nf_empresa,'
      '    tb_nota_fiscal.nf_id,'
      '    tb_nota_fiscal.nf_emitir_receber,'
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
      '    tb_nota_fiscal.nf_pessoa,'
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
      '    tb_nota_fiscal.nf_valor_despesas,'
      '    tb_nota_fiscal.nf_valor_desconto,'
      '    tb_nota_fiscal.nf_valor_frete,'
      '    tb_nota_fiscal.nf_valor_seguro,'
      '    tb_nota_fiscal.nf_valor_ipi_dev,'
      '    tb_nota_fiscal.nf_valor_fcp,'
      '    tb_nota_fiscal.nf_valor_fcp_st,'
      '    tb_nota_fiscal.nf_valor_fcp_st_ret,'
      '    tb_nota_fiscal.nf_valor_fcp_uf_dest,'
      '    tb_nota_fiscal.nf_valor_total,'
      '    tb_nota_fiscal.nf_usuario,'
      '    tb_nota_fiscal.nf_status,'
      '    tb_nota_fiscal.nf_valor_receber_avista,'
      '    tb_nota_fiscal.nf_valor_receber_aprazo,'
      '    tb_nota_fiscal.nf_valor_recebido_cheque,'
      '    tb_nota_fiscal.nf_valor_total_recebido,'
      '    tb_nota_fiscal.nf_valor_total_receber,'
      '    tb_nota_fiscal.nf_valor_pis,'
      '    tb_nota_fiscal.nf_valor_cofins,'
      '    tb_nota_fiscal.nf_finalidade,'
      '    tb_nota_fiscal.nf_nfe_referenciada,'
      '    tb_nota_fiscal.nf_nota_fiscal_importada,'
      '    tb_nota_fiscal.nf_custo_adicional,'
      '    tb_nota_fiscal.nf_total_custo,'
      '    tb_nota_fiscal.nf_carga,'
      '    tb_nota_fiscal.nf_selecionado,'
      '    tb_nota_fiscal.nf_dados_fiscais,'
      '    tb_nota_fiscal.nf_pedido_compra,'
      '    tb_nota_fiscal.nf_valor_icms_uf_origem,'
      '    tb_nota_fiscal.nf_valor_icms_uf_dest,'
      '    tb_nota_fiscal.nf_conta_debito,'
      '    tb_nota_fiscal.nf_conta_credito,'
      '    tb_nota_fiscal.nf_veiculo,'
      '    tb_nota_fiscal.nf_email_enviado,'
      '    tb_nota_fiscal.nf_email_dest,'
      '    tb_nota_fiscal.nf_valor_trib_municipais,'
      '    tb_nota_fiscal.nf_valor_trib_estaduais,'
      '    tb_nota_fiscal.nf_valor_trib_federais,'
      '    tb_nota_fiscal.nf_valor_total_trib,'
      '    tb_nota_fiscal.nf_substituida,'
      '    tb_nota_fiscal.nf_substituta,'
      '    tb_nota_fiscal_nfe.nfe_chave_acesso,'
      '    tb_nota_fiscal_nfe.nfe_protocolo_aut,'
      '    tb_nota_fiscal_nfe.nfe_recibo,'
      '    tb_nota_fiscal_nfe.nfe_cod_retorno,'
      '    tb_nota_fiscal_nfe.nfe_msg_retorno,'
      '    tb_nota_fiscal_nfe.nfe_ambiente,'
      '    tb_nota_fiscal_nfe.nfe_forma_emissao,'
      '    tb_nota_fiscal_nfe.nfe_xml'
      'from tb_nota_fiscal'
      
        '   left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empr' +
        'esa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id ' +
        '= tb_nota_fiscal_nfe.nfe_notafiscal)'
      
        '   left outer join tb_pessoa on (tb_nota_fiscal.nf_pessoa = tb_p' +
        'essoa.pes_id)'
      
        '   left outer join tb_cidade on (tb_pessoa.pes_cidade = tb_cidad' +
        'e.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_na' +
        'tureza_operacao = tb_natureza_operacao.nop_id)'
      'where '
      '   ('
      '      (tb_nota_fiscal.nf_empresa = :nf_empresa)'
      '   and'
      '      (tb_nota_fiscal.nf_emitir_receber = '#39'E'#39')'
      '   and '
      
        '      ((tb_nota_fiscal.nf_status in ('#39'A'#39', '#39'S'#39', '#39'E'#39')) or ((tb_not' +
        'a_fiscal.nf_status = '#39'T'#39') and (tb_nota_fiscal.nf_substituida = '#39 +
        'S'#39')))'
      '   )'
      'order by tb_nota_fiscal.nf_id desc')
    Left = 1295
    Top = 72
    ParamData = <
      item
        Name = 'NF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_EMPRESA: TIntegerField
      Tag = 1
      FieldName = 'NF_EMPRESA'
      Origin = 'NF_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_ID: TIntegerField
      Tag = 1
      DisplayLabel = 'C'#243'digo '
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_ENTRADA_SAIDA: TStringField
      Alignment = taCenter
      DisplayLabel = 'Tipo'
      FieldName = 'NF_ENTRADA_SAIDA'
      Origin = 'NF_ENTRADA_SAIDA'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_MODELO: TStringField
      Tag = 1
      DisplayLabel = 'Modelo'
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_SERIE: TIntegerField
      Tag = 1
      DisplayLabel = 'S'#233'rie'
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_SUBSERIE: TStringField
      Tag = 1
      DisplayLabel = 'Sub S'#233'rie'
      FieldName = 'NF_SUBSERIE'
      Origin = 'NF_SUBSERIE'
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_DT_EMISSAO: TDateField
      Tag = 1
      DisplayLabel = 'Emiss'#227'o'
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_DT_LANCAMENTO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'NF_DT_LANCAMENTO'
      Origin = 'NF_DT_LANCAMENTO'
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_NATUREZA_OPERACAO: TIntegerField
      Tag = 1
      DisplayLabel = 'C'#243'd.Nat.Op'
      FieldName = 'NF_NATUREZA_OPERACAO'
      Origin = 'NF_NATUREZA_OPERACAO'
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENOP_DESCRICAO_NF: TStringField
      Tag = 1
      AutoGenerateValue = arDefault
      DisplayLabel = 'Natureza Opera'#231#227'o'
      FieldName = 'NOP_DESCRICAO_NF'
      Origin = 'NOP_DESCRICAO_NF'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_PEDIDO_VENDA: TIntegerField
      DisplayLabel = 'Pedido Venda'
      FieldName = 'NF_PEDIDO_VENDA'
      Origin = 'NF_PEDIDO_VENDA'
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_DATA_SAIDA: TDateField
      Tag = 1
      DisplayLabel = 'Data Saida'
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_HORA_SAIDA: TTimeField
      Tag = 1
      DisplayLabel = 'Hora Sa'#237'da'
      FieldName = 'NF_HORA_SAIDA'
      Origin = 'NF_HORA_SAIDA'
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_VOLUME: TIntegerField
      Tag = 1
      DisplayLabel = 'Volume'
      FieldName = 'NF_VOLUME'
      Origin = 'NF_VOLUME'
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_ESPECIE: TStringField
      Tag = 1
      DisplayLabel = 'Esp'#233'cie'
      FieldName = 'NF_ESPECIE'
      Origin = 'NF_ESPECIE'
      Size = 60
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_MARCA: TStringField
      Tag = 1
      DisplayLabel = 'Marca'
      FieldName = 'NF_MARCA'
      Origin = 'NF_MARCA'
      Size = 60
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_NUMERACAO: TStringField
      Tag = 1
      DisplayLabel = 'Numera'#231#227'o'
      FieldName = 'NF_NUMERACAO'
      Origin = 'NF_NUMERACAO'
      Size = 60
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_PESO_LIQUIDO: TBCDField
      Tag = 1
      DisplayLabel = 'Peso L'#237'quido'
      FieldName = 'NF_PESO_LIQUIDO'
      Origin = 'NF_PESO_LIQUIDO'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_PESO_BRUTO: TBCDField
      Tag = 1
      DisplayLabel = 'Peso Bruto'
      FieldName = 'NF_PESO_BRUTO'
      Origin = 'NF_PESO_BRUTO'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_TRANSPORTADOR: TIntegerField
      Tag = 1
      DisplayLabel = 'Transportador'
      FieldName = 'NF_TRANSPORTADOR'
      Origin = 'NF_TRANSPORTADOR'
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_PLACA: TStringField
      DisplayLabel = 'Placa'
      FieldName = 'NF_PLACA'
      Origin = 'NF_PLACA'
      Size = 8
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_TIPO_FRETE: TIntegerField
      Tag = 1
      DisplayLabel = 'Tipo Frete'
      FieldName = 'NF_TIPO_FRETE'
      Origin = 'NF_TIPO_FRETE'
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_VALOR_TRIB_MUNICIPAIS: TBCDField
      Tag = 1
      DisplayLabel = 'Valor Trib. Municipais'
      FieldName = 'NF_VALOR_TRIB_MUNICIPAIS'
      Origin = 'NF_VALOR_TRIB_MUNICIPAIS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_VALOR_TRIB_ESTADUAIS: TBCDField
      Tag = 1
      DisplayLabel = 'Valor Trb. Estaduais'
      FieldName = 'NF_VALOR_TRIB_ESTADUAIS'
      Origin = 'NF_VALOR_TRIB_ESTADUAIS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_VALOR_TRIB_FEDERAIS: TBCDField
      Tag = 1
      DisplayLabel = 'Valor Trib. Federais'
      FieldName = 'NF_VALOR_TRIB_FEDERAIS'
      Origin = 'NF_VALOR_TRIB_FEDERAIS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_VALOR_TOTAL_TRIB: TBCDField
      Tag = 1
      DisplayLabel = 'Valor Total Trib.'
      FieldName = 'NF_VALOR_TOTAL_TRIB'
      Origin = 'NF_VALOR_TOTAL_TRIB'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_FORMA_PAGTO: TIntegerField
      Tag = 1
      DisplayLabel = 'Forma Pagto'
      FieldName = 'NF_FORMA_PAGTO'
      Origin = 'NF_FORMA_PAGTO'
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_DADOS_ADICIONAIS: TBlobField
      DisplayLabel = 'Dados Adicionais'
      FieldName = 'NF_DADOS_ADICIONAIS'
      Origin = 'NF_DADOS_ADICIONAIS'
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_VALOR_BC_ICMS_FRETE: TBCDField
      Tag = 1
      DisplayLabel = 'BC ICMS Frete'
      FieldName = 'NF_VALOR_BC_ICMS_FRETE'
      Origin = 'NF_VALOR_BC_ICMS_FRETE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_VALOR_ICMS_FRETE: TBCDField
      Tag = 1
      DisplayLabel = 'Valor ICMS Frete'
      FieldName = 'NF_VALOR_ICMS_FRETE'
      Origin = 'NF_VALOR_ICMS_FRETE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_VALOR_PRODUTOS: TBCDField
      Tag = 1
      DisplayLabel = 'Valor Mercadorias'
      FieldName = 'NF_VALOR_PRODUTOS'
      Origin = 'NF_VALOR_PRODUTOS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_VALOR_BC_ICMS: TBCDField
      Tag = 1
      DisplayLabel = 'BC ICMS'
      FieldName = 'NF_VALOR_BC_ICMS'
      Origin = 'NF_VALOR_BC_ICMS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_VALOR_ICMS: TBCDField
      Tag = 1
      DisplayLabel = 'Valor ICMS'
      FieldName = 'NF_VALOR_ICMS'
      Origin = 'NF_VALOR_ICMS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_SUBSTITUIDA: TStringField
      Tag = 1
      DisplayLabel = 'Substituida'
      FieldName = 'NF_SUBSTITUIDA'
      Origin = 'NF_SUBSTITUIDA'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_SUBSTITUTA: TIntegerField
      DisplayLabel = 'Substituta'
      FieldName = 'NF_SUBSTITUTA'
      Origin = 'NF_SUBSTITUTA'
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_VALOR_BC_ST: TBCDField
      Tag = 1
      DisplayLabel = 'BC ST'
      FieldName = 'NF_VALOR_BC_ST'
      Origin = 'NF_VALOR_BC_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_VALOR_ST: TBCDField
      Tag = 1
      DisplayLabel = 'Valor ST'
      FieldName = 'NF_VALOR_ST'
      Origin = 'NF_VALOR_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_VALOR_BC_IPI: TBCDField
      Tag = 1
      DisplayLabel = 'BC IPI'
      FieldName = 'NF_VALOR_BC_IPI'
      Origin = 'NF_VALOR_BC_IPI'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_VALOR_IPI: TBCDField
      Tag = 1
      DisplayLabel = 'Valor IPI'
      FieldName = 'NF_VALOR_IPI'
      Origin = 'NF_VALOR_IPI'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_VALOR_DESPESAS: TBCDField
      Tag = 1
      DisplayLabel = 'Outras Despesas'
      FieldName = 'NF_VALOR_DESPESAS'
      Origin = 'NF_VALOR_DESPESAS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_VALOR_DESCONTO: TBCDField
      Tag = 1
      DisplayLabel = 'Valor Desconto'
      FieldName = 'NF_VALOR_DESCONTO'
      Origin = 'NF_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_VALOR_FRETE: TBCDField
      Tag = 1
      DisplayLabel = 'Valor Frete'
      FieldName = 'NF_VALOR_FRETE'
      Origin = 'NF_VALOR_FRETE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_VALOR_SEGURO: TBCDField
      Tag = 1
      DisplayLabel = 'Valor Seguro'
      FieldName = 'NF_VALOR_SEGURO'
      Origin = 'NF_VALOR_SEGURO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00,'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'NF_VALOR_TOTAL'
      Origin = 'NF_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_STATUS: TStringField
      Tag = 1
      DisplayLabel = 'Status'
      FieldName = 'NF_STATUS'
      Origin = 'NF_STATUS'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_SELECIONADO: TStringField
      Tag = 1
      DisplayLabel = 'Sel.'
      FieldName = 'NF_SELECIONADO'
      Origin = 'NF_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_FINALIDADE: TIntegerField
      Tag = 1
      DisplayLabel = 'Finalidade'
      FieldName = 'NF_FINALIDADE'
      Origin = 'NF_FINALIDADE'
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTEPES_RSOCIAL_NOME: TStringField
      DisplayLabel = 'Raz'#227'o Social / Nome Destinat'#225'rio / Remetente'
      FieldName = 'PES_RSOCIAL_NOME'
      Origin = 'PES_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENOP_DESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o Natureza Opera'#231#227'o'
      FieldName = 'NOP_DESCRICAO'
      Origin = 'NOP_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENFE_CHAVE_ACESSO: TStringField
      DisplayLabel = 'Chave Acesso'
      FieldName = 'NFE_CHAVE_ACESSO'
      Origin = 'NFE_CHAVE_ACESSO'
      Size = 44
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_EMITIR_RECEBER: TStringField
      Tag = 1
      DisplayLabel = 'Emitir / Receber'
      FieldName = 'NF_EMITIR_RECEBER'
      Origin = 'NF_EMITIR_RECEBER'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_PESSOA: TIntegerField
      Tag = 1
      DisplayLabel = 'Dest / Rem'
      FieldName = 'NF_PESSOA'
      Origin = 'NF_PESSOA'
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_UF_PLACA: TStringField
      Tag = 1
      DisplayLabel = 'UF Placa'
      FieldName = 'NF_UF_PLACA'
      Origin = 'NF_UF_PLACA'
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_ALIQ_ICMS_FRETE: TBCDField
      Tag = 1
      DisplayLabel = 'ICMS Frete (%)'
      FieldName = 'NF_ALIQ_ICMS_FRETE'
      Origin = 'NF_ALIQ_ICMS_FRETE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_USUARIO: TIntegerField
      Tag = 1
      FieldName = 'NF_USUARIO'
      Origin = 'NF_USUARIO'
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_VALOR_RECEBER_AVISTA: TBCDField
      Tag = 1
      DisplayLabel = 'Receber '#224' Vista'
      FieldName = 'NF_VALOR_RECEBER_AVISTA'
      Origin = 'NF_VALOR_RECEBER_AVISTA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_VALOR_RECEBER_APRAZO: TBCDField
      Tag = 1
      DisplayLabel = 'Receber '#224' Prazo'
      FieldName = 'NF_VALOR_RECEBER_APRAZO'
      Origin = 'NF_VALOR_RECEBER_APRAZO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_VALOR_RECEBIDO_CHEQUE: TBCDField
      Tag = 1
      DisplayLabel = 'Recebido Cheque'
      FieldName = 'NF_VALOR_RECEBIDO_CHEQUE'
      Origin = 'NF_VALOR_RECEBIDO_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_VALOR_TOTAL_RECEBIDO: TBCDField
      Tag = 1
      DisplayLabel = 'Total Recebido'
      FieldName = 'NF_VALOR_TOTAL_RECEBIDO'
      Origin = 'NF_VALOR_TOTAL_RECEBIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_VALOR_TOTAL_RECEBER: TBCDField
      Tag = 1
      DisplayLabel = 'Total '#224' Receber'
      FieldName = 'NF_VALOR_TOTAL_RECEBER'
      Origin = 'NF_VALOR_TOTAL_RECEBER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_VALOR_PIS: TBCDField
      Tag = 1
      DisplayLabel = 'Valor Pis'
      FieldName = 'NF_VALOR_PIS'
      Origin = 'NF_VALOR_PIS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_VALOR_COFINS: TBCDField
      Tag = 1
      DisplayLabel = 'Valor COFINS'
      FieldName = 'NF_VALOR_COFINS'
      Origin = 'NF_VALOR_COFINS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_VALOR_IPI_DEV: TBCDField
      Tag = 1
      DisplayLabel = 'Valor IPI Devolvido'
      FieldName = 'NF_VALOR_IPI_DEV'
      Origin = 'NF_VALOR_IPI_DEV'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_VALOR_FCP_ST: TBCDField
      Tag = 1
      DisplayLabel = 'Valor FCP ST'
      FieldName = 'NF_VALOR_FCP_ST'
      Origin = 'NF_VALOR_FCP_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_VALOR_FCP_UF_DEST: TBCDField
      Tag = 1
      DisplayLabel = 'Valor FCP UF Destino'
      FieldName = 'NF_VALOR_FCP_UF_DEST'
      Origin = 'NF_VALOR_FCP_UF_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_VALOR_FCP_ST_RET: TBCDField
      Tag = 1
      DisplayLabel = 'Valor FCP ST Retido'
      FieldName = 'NF_VALOR_FCP_ST_RET'
      Origin = 'NF_VALOR_FCP_ST_RET'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_NFE_REFERENCIADA: TStringField
      FieldName = 'NF_NFE_REFERENCIADA'
      Origin = 'NF_NFE_REFERENCIADA'
      Size = 44
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_NOTA_FISCAL_IMPORTADA: TIntegerField
      Tag = 1
      FieldName = 'NF_NOTA_FISCAL_IMPORTADA'
      Origin = 'NF_NOTA_FISCAL_IMPORTADA'
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_CUSTO_ADICIONAL: TBCDField
      Tag = 1
      DisplayLabel = 'Custo Adicional'
      FieldName = 'NF_CUSTO_ADICIONAL'
      Origin = 'NF_CUSTO_ADICIONAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_TOTAL_CUSTO: TBCDField
      Tag = 1
      FieldName = 'NF_TOTAL_CUSTO'
      Origin = 'NF_TOTAL_CUSTO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_CARGA: TIntegerField
      DisplayLabel = 'Carga'
      FieldName = 'NF_CARGA'
      Origin = 'NF_CARGA'
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_DADOS_FISCAIS: TBlobField
      FieldName = 'NF_DADOS_FISCAIS'
      Origin = 'NF_DADOS_FISCAIS'
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_PEDIDO_COMPRA: TIntegerField
      Tag = 1
      FieldName = 'NF_PEDIDO_COMPRA'
      Origin = 'NF_PEDIDO_COMPRA'
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_VALOR_FCP: TBCDField
      Tag = 1
      DisplayLabel = 'Valor FCP'
      FieldName = 'NF_VALOR_FCP'
      Origin = 'NF_VALOR_FCP'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_VALOR_ICMS_UF_ORIGEM: TBCDField
      Tag = 1
      DisplayLabel = 'Valor ICMS UF Origem'
      FieldName = 'NF_VALOR_ICMS_UF_ORIGEM'
      Origin = 'NF_VALOR_ICMS_UF_ORIGEM'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_VALOR_ICMS_UF_DEST: TBCDField
      Tag = 1
      DisplayLabel = 'Valor ICMS UF Dest.'
      FieldName = 'NF_VALOR_ICMS_UF_DEST'
      Origin = 'NF_VALOR_ICMS_UF_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_CONTA_DEBITO: TIntegerField
      Tag = 1
      DisplayLabel = 'Conta D'#233'bito'
      FieldName = 'NF_CONTA_DEBITO'
      Origin = 'NF_CONTA_DEBITO'
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_CONTA_CREDITO: TIntegerField
      Tag = 1
      DisplayLabel = 'Conta Cr'#233'dito'
      FieldName = 'NF_CONTA_CREDITO'
      Origin = 'NF_CONTA_CREDITO'
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_VEICULO: TIntegerField
      Tag = 1
      DisplayLabel = 'Ve'#237'culo'
      FieldName = 'NF_VEICULO'
      Origin = 'NF_VEICULO'
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_EMAIL_ENVIADO: TStringField
      Tag = 1
      DisplayLabel = 'Email Enviado'
      FieldName = 'NF_EMAIL_ENVIADO'
      Origin = 'NF_EMAIL_ENVIADO'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_EMAIL_DEST: TStringField
      DisplayLabel = 'Email Destinat'#225'rio'
      FieldName = 'NF_EMAIL_DEST'
      Origin = 'NF_EMAIL_DEST'
      Size = 100
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_DEST_UF: TStringField
      Tag = 1
      DisplayLabel = 'UF'
      FieldName = 'NF_DEST_UF'
      Origin = 'NF_DEST_UF'
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENF_DEST_CIDADE_NOME: TStringField
      Tag = 1
      DisplayLabel = 'Cidade'
      FieldName = 'NF_DEST_CIDADE_NOME'
      Origin = 'NF_DEST_CIDADE_NOME'
      Size = 80
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENFE_PROTOCOLO_AUT: TStringField
      Tag = 1
      DisplayLabel = 'Protocolo Autoriza'#231#227'o'
      FieldName = 'NFE_PROTOCOLO_AUT'
      Origin = 'NFE_PROTOCOLO_AUT'
      Size = 50
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENFE_RECIBO: TStringField
      Tag = 1
      DisplayLabel = 'Recibo'
      FieldName = 'NFE_RECIBO'
      Origin = 'NFE_RECIBO'
      Size = 50
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENFE_COD_RETORNO: TIntegerField
      Tag = 1
      DisplayLabel = 'Retorno'
      FieldName = 'NFE_COD_RETORNO'
      Origin = 'NFE_COD_RETORNO'
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENFE_MSG_RETORNO: TStringField
      Tag = 1
      DisplayLabel = 'Mensagem Retorno'
      FieldName = 'NFE_MSG_RETORNO'
      Origin = 'NFE_MSG_RETORNO'
      Size = 200
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENFE_AMBIENTE: TIntegerField
      Tag = 1
      DisplayLabel = 'Ambiente'
      FieldName = 'NFE_AMBIENTE'
      Origin = 'NFE_AMBIENTE'
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENFE_FORMA_EMISSAO: TIntegerField
      Tag = 1
      Alignment = taCenter
      DisplayLabel = 'Forma de Emiss'#227'o'
      FieldName = 'NFE_FORMA_EMISSAO'
      Origin = 'NFE_FORMA_EMISSAO'
    end
    object fdqryLISTA_NOTA_FISCAL_PENDENTENFE_XML: TBlobField
      Tag = 1
      DisplayLabel = 'XML'
      FieldName = 'NFE_XML'
      Origin = 'NFE_XML'
    end
  end
  object dsLISTA_NOTA_FISCAL_PENDENTE: TDataSource
    DataSet = fdqryLISTA_NOTA_FISCAL_PENDENTE
    Left = 1296
    Top = 119
  end
end
