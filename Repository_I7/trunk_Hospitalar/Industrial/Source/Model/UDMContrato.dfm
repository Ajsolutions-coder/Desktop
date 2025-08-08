object DMContrato: TDMContrato
  OldCreateOrder = False
  Height = 324
  Width = 357
  object qryNOTA_FISCAL: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal.nf_empresa,'
      '    tb_nota_fiscal.nf_id,'
      '    tb_nota_fiscal.nf_entrada_saida,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_nota_fiscal.nf_dt_emissao,'
      '    tb_nota_fiscal.nf_data_saida,'
      '    tb_nota_fiscal.nf_cliente,'
      '    tb_nota_fiscal.nf_forma_pagto,'
      '    tb_nota_fiscal.nf_status,'
      '    tb_nota_fiscal.nf_valor_total_recebido,'
      '    tb_nota_fiscal.nf_valor_recebido_cheque,'
      '    tb_nota_fiscal.nf_valor_receber_aprazo,'
      '    tb_nota_fiscal.nf_valor_recebido_dinheiro,'
      '    tb_nota_fiscal.nf_valor_total,'
      '    tb_cliente.cli_empresa,'
      '    tb_cliente.cli_id,'
      '    tb_cliente.cli_tipo_pessoa,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_fantasia_apelido,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cliente.cli_ie_rg,'
      '    tb_cliente.cli_endereco,'
      '    tb_cliente.cli_complemento,'
      '    tb_cliente.cli_numero,'
      '    tb_cliente.cli_bairro,'
      '    tb_cliente.cli_cidade,'
      '    tb_cliente.cli_cep,'
      '    tb_cliente.cli_telefone,'
      '    tb_cliente.cli_fax,'
      '    tb_cliente.cli_celular,'
      '    tb_cliente.cli_email,'
      '    tb_cliente.cli_contato,'
      '    tb_cliente.cli_dt_cadastro,'
      '    tb_cliente.cli_dt_nascimento,'
      '    tb_cliente.cli_status,'
      '    tb_cliente.cli_nacionalidade,'
      '    tb_cliente.cli_estado_civil,'
      '    tb_cliente.cli_profissao,'
      '    tb_cidade.cid_nome,'
      '    tb_cidade.cid_cep,'
      '    tb_cidade.cid_estado,'
      '    tb_estado.est_nome,'
      '    tb_estado.est_sigla,'
      '    tb_cidade.cid_id,'
      '    tb_estado.est_id,'
      '    tb_forma_pagto.fpg_descricao,'
      '    tb_forma_pagto.fpg_nr_parcelas'
      'from tb_nota_fiscal'
      
        '   left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb' +
        '_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_client' +
        'e.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_forma_pagto on (tb_nota_fiscal.nf_empresa ' +
        '= tb_forma_pagto.fpg_empresa) and (tb_nota_fiscal.nf_forma_pagto' +
        ' = tb_forma_pagto.fpg_id)'
      'where '
      '   ('
      '      (tb_nota_fiscal.nf_empresa = :nf_empresa)'
      '   and '
      '      (tb_nota_fiscal.nf_id = :nf_id)'
      '   )')
    Left = 96
    Top = 32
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
    object qryNOTA_FISCALNF_VALOR_TOTAL_RECEBIDO: TBCDField
      FieldName = 'NF_VALOR_TOTAL_RECEBIDO'
      Origin = 'NF_VALOR_TOTAL_RECEBIDO'
      Precision = 18
      Size = 2
    end
    object qryNOTA_FISCALNF_EMPRESA: TIntegerField
      FieldName = 'NF_EMPRESA'
      Origin = 'NF_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qryNOTA_FISCALNF_ID: TIntegerField
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qryNOTA_FISCALNF_ENTRADA_SAIDA: TStringField
      FieldName = 'NF_ENTRADA_SAIDA'
      Origin = 'NF_ENTRADA_SAIDA'
      Size = 1
    end
    object qryNOTA_FISCALNF_NUMERO: TIntegerField
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
    end
    object qryNOTA_FISCALNF_DT_EMISSAO: TDateField
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
    end
    object qryNOTA_FISCALNF_DATA_SAIDA: TDateField
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
    end
    object qryNOTA_FISCALNF_CLIENTE: TIntegerField
      FieldName = 'NF_CLIENTE'
      Origin = 'NF_CLIENTE'
    end
    object qryNOTA_FISCALNF_FORMA_PAGTO: TIntegerField
      FieldName = 'NF_FORMA_PAGTO'
      Origin = 'NF_FORMA_PAGTO'
    end
    object qryNOTA_FISCALNF_STATUS: TStringField
      FieldName = 'NF_STATUS'
      Origin = 'NF_STATUS'
      Size = 1
    end
    object qryNOTA_FISCALNF_VALOR_RECEBIDO_CHEQUE: TBCDField
      FieldName = 'NF_VALOR_RECEBIDO_CHEQUE'
      Origin = 'NF_VALOR_RECEBIDO_CHEQUE'
      Precision = 18
      Size = 2
    end
    object qryNOTA_FISCALNF_VALOR_RECEBER_APRAZO: TBCDField
      FieldName = 'NF_VALOR_RECEBER_APRAZO'
      Origin = 'NF_VALOR_RECEBER_APRAZO'
      Precision = 18
      Size = 2
    end
    object qryNOTA_FISCALNF_VALOR_RECEBIDO_DINHEIRO: TBCDField
      FieldName = 'NF_VALOR_RECEBIDO_DINHEIRO'
      Origin = 'NF_VALOR_RECEBIDO_DINHEIRO'
      Precision = 18
      Size = 2
    end
    object qryNOTA_FISCALNF_VALOR_TOTAL: TBCDField
      FieldName = 'NF_VALOR_TOTAL'
      Origin = 'NF_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object qryNOTA_FISCALCLI_EMPRESA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_EMPRESA'
      Origin = 'CLI_EMPRESA'
      ProviderFlags = []
      ReadOnly = True
    end
    object qryNOTA_FISCALCLI_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ID'
      Origin = 'CLI_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object qryNOTA_FISCALCLI_TIPO_PESSOA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TIPO_PESSOA'
      Origin = 'CLI_TIPO_PESSOA'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object qryNOTA_FISCALCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object qryNOTA_FISCALCLI_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_FANTASIA_APELIDO'
      Origin = 'CLI_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object qryNOTA_FISCALCLI_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object qryNOTA_FISCALCLI_IE_RG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_IE_RG'
      Origin = 'CLI_IE_RG'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object qryNOTA_FISCALCLI_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object qryNOTA_FISCALCLI_COMPLEMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_COMPLEMENTO'
      Origin = 'CLI_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object qryNOTA_FISCALCLI_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object qryNOTA_FISCALCLI_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object qryNOTA_FISCALCLI_CIDADE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CIDADE'
      Origin = 'CLI_CIDADE'
      ProviderFlags = []
      ReadOnly = True
    end
    object qryNOTA_FISCALCLI_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object qryNOTA_FISCALCLI_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object qryNOTA_FISCALCLI_FAX: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_FAX'
      Origin = 'CLI_FAX'
      ProviderFlags = []
      ReadOnly = True
    end
    object qryNOTA_FISCALCLI_CELULAR: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CELULAR'
      Origin = 'CLI_CELULAR'
      ProviderFlags = []
      ReadOnly = True
    end
    object qryNOTA_FISCALCLI_EMAIL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_EMAIL'
      Origin = 'CLI_EMAIL'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object qryNOTA_FISCALCLI_CONTATO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CONTATO'
      Origin = 'CLI_CONTATO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object qryNOTA_FISCALCLI_DT_CADASTRO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_DT_CADASTRO'
      Origin = 'CLI_DT_CADASTRO'
      ProviderFlags = []
      ReadOnly = True
    end
    object qryNOTA_FISCALCLI_DT_NASCIMENTO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_DT_NASCIMENTO'
      Origin = 'CLI_DT_NASCIMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object qryNOTA_FISCALCLI_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_STATUS'
      Origin = 'CLI_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object qryNOTA_FISCALCID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object qryNOTA_FISCALCID_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_CEP'
      Origin = 'CID_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object qryNOTA_FISCALCID_ESTADO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CID_ESTADO'
      Origin = 'CID_ESTADO'
      ProviderFlags = []
      ReadOnly = True
    end
    object qryNOTA_FISCALEST_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_NOME'
      Origin = 'EST_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object qryNOTA_FISCALEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object qryNOTA_FISCALCID_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CID_ID'
      Origin = 'CID_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object qryNOTA_FISCALEST_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'EST_ID'
      Origin = 'EST_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object qryNOTA_FISCALFPG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_DESCRICAO'
      Origin = 'FPG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object qryNOTA_FISCALFPG_NR_PARCELAS: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_NR_PARCELAS'
      Origin = 'FPG_NR_PARCELAS'
      ProviderFlags = []
      ReadOnly = True
    end
    object qryNOTA_FISCALCLI_NACIONALIDADE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_NACIONALIDADE'
      Origin = 'CLI_NACIONALIDADE'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object qryNOTA_FISCALCLI_ESTADO_CIVIL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ESTADO_CIVIL'
      Origin = 'CLI_ESTADO_CIVIL'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object qryNOTA_FISCALCLI_PROFISSAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_PROFISSAO'
      Origin = 'CLI_PROFISSAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object qryCHEQUE: TFDQuery
    Connection = DMBase.fdconBase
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
    Left = 96
    Top = 168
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
    object qryCHEQUECHR_EMPRESA: TIntegerField
      FieldName = 'CHR_EMPRESA'
      Origin = 'CHR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qryCHEQUECHR_ID: TIntegerField
      FieldName = 'CHR_ID'
      Origin = 'CHR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qryCHEQUECHR_STATUS: TStringField
      FieldName = 'CHR_STATUS'
      Origin = 'CHR_STATUS'
      Size = 2
    end
    object qryCHEQUECHR_SITUACAO: TStringField
      FieldName = 'CHR_SITUACAO'
      Origin = 'CHR_SITUACAO'
      Size = 2
    end
    object qryCHEQUECHR_NUMERO_CHEQUE: TStringField
      FieldName = 'CHR_NUMERO_CHEQUE'
      Origin = 'CHR_NUMERO_CHEQUE'
      Size = 15
    end
    object qryCHEQUECHR_BANCO: TStringField
      FieldName = 'CHR_BANCO'
      Origin = 'CHR_BANCO'
      Size = 10
    end
    object qryCHEQUECHR_NUMERO_AGENCIA: TStringField
      FieldName = 'CHR_NUMERO_AGENCIA'
      Origin = 'CHR_NUMERO_AGENCIA'
      Size = 10
    end
    object qryCHEQUECHR_NUMERO_CONTA: TStringField
      FieldName = 'CHR_NUMERO_CONTA'
      Origin = 'CHR_NUMERO_CONTA'
      Size = 14
    end
    object qryCHEQUECHR_VALOR_CHEQUE: TBCDField
      FieldName = 'CHR_VALOR_CHEQUE'
      Origin = 'CHR_VALOR_CHEQUE'
      Precision = 18
      Size = 2
    end
    object qryCHEQUECHR_DT_EMISSAO: TDateField
      FieldName = 'CHR_DT_EMISSAO'
      Origin = 'CHR_DT_EMISSAO'
    end
    object qryCHEQUECHR_DT_VENCIMENTO: TDateField
      FieldName = 'CHR_DT_VENCIMENTO'
      Origin = 'CHR_DT_VENCIMENTO'
    end
    object qryCHEQUECHR_VENCIMENTO_ORIGINAL: TDateField
      FieldName = 'CHR_VENCIMENTO_ORIGINAL'
      Origin = 'CHR_VENCIMENTO_ORIGINAL'
    end
    object qryCHEQUECHR_TIPO_CHEQUE: TStringField
      FieldName = 'CHR_TIPO_CHEQUE'
      Origin = 'CHR_TIPO_CHEQUE'
      Size = 1
    end
    object qryCHEQUEEMT_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMT_RSOCIAL_NOME'
      Origin = 'EMT_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object qryITEM_NF: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_item.nfi_empresa,'
      '    tb_nota_fiscal_item.nfi_nota_fiscal,'
      '    tb_nota_fiscal_item.nfi_sequencia,'
      '    tb_nota_fiscal_item.nfi_produto,'
      '    tb_nota_fiscal_item.nfi_descricao,'
      '    tb_nota_fiscal_item.nfi_quantidade,'
      '    tb_nota_fiscal_item.nfi_valor_unitario,'
      '    tb_nota_fiscal_item.nfi_valor_sub_total,'
      '    tb_nota_fiscal_item.nfi_valor_total,'
      '    tb_nota_fiscal_item_veic.nfiv_empresa,'
      '    tb_nota_fiscal_item_veic.nfiv_nota_fiscal,'
      '    tb_nota_fiscal_item_veic.nfiv_sequencia,'
      '    tb_nota_fiscal_item_veic.nfiv_chassi,'
      '    tb_nota_fiscal_item_veic.nfiv_cor_descricao,'
      '    tb_nota_fiscal_item_veic.nfiv_potencia,'
      '    tb_nota_fiscal_item_veic.nfiv_cilindradas,'
      '    tb_nota_fiscal_item_veic.nfiv_tipo_combustivel,'
      '    tb_nota_fiscal_item_veic.nfiv_numero_motor,'
      '    tb_nota_fiscal_item_veic.nfiv_ano_modelo,'
      '    tb_nota_fiscal_item_veic.nfiv_ano_fabricacao,'
      '    tb_produto.prd_empresa,'
      '    tb_produto.prd_id,'
      '    tb_produto.prd_descricao'
      'from tb_nota_fiscal_item'
      
        '   left outer join tb_nota_fiscal_item_veic on (tb_nota_fiscal_i' +
        'tem.nfi_empresa = tb_nota_fiscal_item_veic.nfiv_empresa) and (tb' +
        '_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal_item_veic.nfi' +
        'v_nota_fiscal) and (tb_nota_fiscal_item.nfi_sequencia = tb_nota_' +
        'fiscal_item_veic.nfiv_sequencia)'
      
        '   left outer join tb_produto on (tb_nota_fiscal_item.nfi_empres' +
        'a = tb_produto.prd_empresa) and (tb_nota_fiscal_item.nfi_produto' +
        ' = tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)'
      '   and '
      '      (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal)'
      '   )')
    Left = 232
    Top = 32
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
    object qryITEM_NFNFI_EMPRESA: TIntegerField
      FieldName = 'NFI_EMPRESA'
      Origin = 'NFI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qryITEM_NFNFI_NOTA_FISCAL: TIntegerField
      FieldName = 'NFI_NOTA_FISCAL'
      Origin = 'NFI_NOTA_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qryITEM_NFNFI_SEQUENCIA: TIntegerField
      FieldName = 'NFI_SEQUENCIA'
      Origin = 'NFI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qryITEM_NFNFI_PRODUTO: TIntegerField
      FieldName = 'NFI_PRODUTO'
      Origin = 'NFI_PRODUTO'
      Required = True
    end
    object qryITEM_NFNFI_DESCRICAO: TStringField
      FieldName = 'NFI_DESCRICAO'
      Origin = 'NFI_DESCRICAO'
      Size = 100
    end
    object qryITEM_NFNFI_QUANTIDADE: TFMTBCDField
      FieldName = 'NFI_QUANTIDADE'
      Origin = 'NFI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object qryITEM_NFNFI_VALOR_UNITARIO: TFMTBCDField
      FieldName = 'NFI_VALOR_UNITARIO'
      Origin = 'NFI_VALOR_UNITARIO'
      Precision = 18
      Size = 10
    end
    object qryITEM_NFNFI_VALOR_SUB_TOTAL: TBCDField
      FieldName = 'NFI_VALOR_SUB_TOTAL'
      Origin = 'NFI_VALOR_SUB_TOTAL'
      Precision = 18
    end
    object qryITEM_NFNFI_VALOR_TOTAL: TBCDField
      FieldName = 'NFI_VALOR_TOTAL'
      Origin = 'NFI_VALOR_TOTAL'
      Precision = 18
    end
    object qryITEM_NFNFIV_EMPRESA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_EMPRESA'
      Origin = 'NFIV_EMPRESA'
      ProviderFlags = []
      ReadOnly = True
    end
    object qryITEM_NFNFIV_NOTA_FISCAL: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_NOTA_FISCAL'
      Origin = 'NFIV_NOTA_FISCAL'
      ProviderFlags = []
      ReadOnly = True
    end
    object qryITEM_NFNFIV_SEQUENCIA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_SEQUENCIA'
      Origin = 'NFIV_SEQUENCIA'
      ProviderFlags = []
      ReadOnly = True
    end
    object qryITEM_NFNFIV_CHASSI: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_CHASSI'
      Origin = 'NFIV_CHASSI'
      ProviderFlags = []
      ReadOnly = True
      Size = 17
    end
    object qryITEM_NFNFIV_COR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_COR_DESCRICAO'
      Origin = 'NFIV_COR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 40
    end
    object qryITEM_NFNFIV_POTENCIA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_POTENCIA'
      Origin = 'NFIV_POTENCIA'
      ProviderFlags = []
      ReadOnly = True
      Size = 4
    end
    object qryITEM_NFNFIV_CILINDRADAS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_CILINDRADAS'
      Origin = 'NFIV_CILINDRADAS'
      ProviderFlags = []
      ReadOnly = True
      Size = 4
    end
    object qryITEM_NFNFIV_TIPO_COMBUSTIVEL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_TIPO_COMBUSTIVEL'
      Origin = 'NFIV_TIPO_COMBUSTIVEL'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object qryITEM_NFNFIV_NUMERO_MOTOR: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_NUMERO_MOTOR'
      Origin = 'NFIV_NUMERO_MOTOR'
      ProviderFlags = []
      ReadOnly = True
      Size = 21
    end
    object qryITEM_NFNFIV_ANO_MODELO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_ANO_MODELO'
      Origin = 'NFIV_ANO_MODELO'
      ProviderFlags = []
      ReadOnly = True
    end
    object qryITEM_NFNFIV_ANO_FABRICACAO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFIV_ANO_FABRICACAO'
      Origin = 'NFIV_ANO_FABRICACAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object qryITEM_NFPRD_EMPRESA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_EMPRESA'
      Origin = 'PRD_EMPRESA'
      ProviderFlags = []
      ReadOnly = True
    end
    object qryITEM_NFPRD_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object qryITEM_NFPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dtsNOTA_FISCAL: TDataSource
    DataSet = qryNOTA_FISCAL
    Left = 96
    Top = 104
  end
  object dtsITEM_NF: TDataSource
    DataSet = qryITEM_NF
    Left = 232
    Top = 104
  end
  object dtsCHEQUE: TDataSource
    DataSet = qryCHEQUE
    Left = 96
    Top = 240
  end
  object qryRECEBIMENTO: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_empresa,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_dt_vencimento,   '
      '    tb_recebimento.rec_documento,'
      '    tb_recebimento.rec_aberto, '
      
        '    ( coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_recebi' +
        'mento.rec_valor_desconto, 0) + coalesce(tb_recebimento.rec_valor' +
        '_acrescimo, 0) ) as VALOR_DOCUMENTO,'
      
        '    (select coalesce(valor_aberto, 0) from sp_recebimento_aberto' +
        '(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date' +
        ')) as VALOR_ABERTO,'
      '    tb_recebimento.rec_valor,    '
      '    tb_recebimento.rec_origem,'
      '    tb_recebimento.rec_id_origem'
      'from tb_recebimento'
      ' '
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_origem = '#39'NF.EMIT'#39')'
      '   and '
      '      (tb_recebimento.rec_id_origem = :nota_fiscal)'
      '   )'
      'order by tb_recebimento.rec_id')
    Left = 232
    Top = 174
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NOTA_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object qryRECEBIMENTOREC_ID: TIntegerField
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qryRECEBIMENTOREC_EMPRESA: TIntegerField
      FieldName = 'REC_EMPRESA'
      Origin = 'REC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qryRECEBIMENTOREC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      Size = 2
    end
    object qryRECEBIMENTOREC_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Vencimento'
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object qryRECEBIMENTOREC_DOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object qryRECEBIMENTOVALOR_DOCUMENTO: TBCDField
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
    object qryRECEBIMENTOVALOR_ABERTO: TBCDField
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
    object qryRECEBIMENTOREC_VALOR: TBCDField
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object qryRECEBIMENTOREC_ORIGEM: TStringField
      FieldName = 'REC_ORIGEM'
      Origin = 'REC_ORIGEM'
      Required = True
      Size = 30
    end
    object qryRECEBIMENTOREC_ID_ORIGEM: TIntegerField
      FieldName = 'REC_ID_ORIGEM'
      Origin = 'REC_ID_ORIGEM'
    end
    object qryRECEBIMENTOREC_ABERTO: TStringField
      FieldName = 'REC_ABERTO'
      Origin = 'REC_ABERTO'
      Size = 1
    end
  end
  object dtsRECEBIMENTO: TDataSource
    DataSet = qryRECEBIMENTO
    Left = 232
    Top = 246
  end
end
