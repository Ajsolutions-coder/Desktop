object DMCliente: TDMCliente
  Height = 606
  Width = 1150
  object fdtrnsCliente: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 56
    Top = 27
  end
  object fdqryLISTA_CLIENTE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCliente
    SQL.Strings = (
      'select distinct'
      '    tb_cliente.cli_empresa,'
      '    tb_cliente.cli_id,'
      '    tb_cliente.cli_regiao,'
      '    tb_cliente.cli_tipo_pessoa,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_fantasia_apelido,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cliente.cli_ie_rg,'
      '    tb_cliente.cli_endereco,'
      '    tb_cliente.cli_endereco_entrega,'
      '    tb_cliente.cli_endereco_cobranca,'
      '    tb_cliente.cli_complemento,'
      '    tb_cliente.cli_numero,'
      '    tb_cliente.cli_bairro,'
      '    tb_cliente.cli_cidade,'
      '    tb_cliente.cli_cep,'
      '    tb_estado.est_sigla,'
      '    tb_cidade.cid_nome,'
      '    tb_cliente.cli_telefone,'
      '    tb_cliente.cli_fax,'
      '    tb_cliente.cli_celular,'
      '    tb_cliente.cli_email,'
      '    tb_cliente.cli_contato,'
      '    tb_cliente.cli_observacao,'
      '    tb_cliente.cli_dt_cadastro,'
      '    tb_cliente.cli_dt_nascimento,'
      '    tb_cliente.cli_comprador_autorizado_1,'
      '    tb_cliente.cli_comprador_autorizado_2,'
      '    tb_cliente.cli_tel_comp_autorizado_1,'
      '    tb_cliente.cli_tel_comp_autorizado_2,'
      '    tb_cliente.cli_limite_credito,'
      '    tb_cliente.cli_nacionalidade,'
      '    tb_cliente.cli_estado_civil,'
      '    tb_cliente.cli_profissao,'
      '    tb_cliente.cli_status,'
      '    tb_cliente.cli_vendedor,'
      '    tb_cliente.cli_dt_inicio,'
      
        '    coalesce(tb_vendedor.vdr_fantasia_apelido, tb_vendedor.vdr_f' +
        'antasia_apelido) as vdr_fantasia_apelido,'
      
        '    coalesce(tb_supervisor.vdr_fantasia_apelido, tb_supervisor.v' +
        'dr_fantasia_apelido) as vdr_fantasia_apelido_supervisor,'
      '    tb_regiao.reg_descricao,'
      '    tb_cliente_grupo.clig_descricao,'
      '    tb_cliente.cli_grupo,'
      '    tb_cliente.cli_supervisor'
      'from tb_cliente'
      
        '   left outer join tb_vendedor on (tb_cliente.cli_vendedor = tb_' +
        'vendedor.vdr_id)'
      
        '   left outer join tb_vendedor tb_supervisor on (tb_cliente.cli_' +
        'supervisor = tb_supervisor.vdr_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regi' +
        'ao.reg_id)'
      
        '   left outer join tb_cliente_grupo on (tb_cliente.cli_grupo = t' +
        'b_cliente_grupo.clig_id)'
      ''
      'order by tb_cliente.cli_rsocial_nome')
    Left = 211
    Top = 27
    object fdqryLISTA_CLIENTECLI_EMPRESA: TIntegerField
      FieldName = 'CLI_EMPRESA'
      Origin = 'CLI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CLIENTECLI_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CLI_ID'
      Origin = 'CLI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CLIENTECLI_TIPO_PESSOA: TStringField
      DisplayLabel = 'Tipo Pessoa'
      FieldName = 'CLI_TIPO_PESSOA'
      Origin = 'CLI_TIPO_PESSOA'
      Size = 1
    end
    object fdqryLISTA_CLIENTECLI_RSOCIAL_NOME: TStringField
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryLISTA_CLIENTECLI_FANTASIA_APELIDO: TStringField
      DisplayLabel = 'Nome Fantasia / Apelido'
      FieldName = 'CLI_FANTASIA_APELIDO'
      Origin = 'CLI_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryLISTA_CLIENTECLI_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ / CPF'
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      Size = 14
    end
    object fdqryLISTA_CLIENTECLI_IE_RG: TStringField
      DisplayLabel = 'IE / RG'
      FieldName = 'CLI_IE_RG'
      Origin = 'CLI_IE_RG'
      Size = 18
    end
    object fdqryLISTA_CLIENTECLI_ENDERECO: TStringField
      DisplayLabel = 'Endere'#231'o'
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      Size = 100
    end
    object fdqryLISTA_CLIENTECLI_COMPLEMENTO: TStringField
      DisplayLabel = 'Complemento'
      FieldName = 'CLI_COMPLEMENTO'
      Origin = 'CLI_COMPLEMENTO'
    end
    object fdqryLISTA_CLIENTECLI_NUMERO: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      Size = 10
    end
    object fdqryLISTA_CLIENTECLI_BAIRRO: TStringField
      DisplayLabel = 'Bairro'
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      Size = 50
    end
    object fdqryLISTA_CLIENTECLI_CIDADE: TIntegerField
      FieldName = 'CLI_CIDADE'
      Origin = 'CLI_CIDADE'
    end
    object fdqryLISTA_CLIENTECLI_CEP: TStringField
      DisplayLabel = 'Cep'
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      Size = 10
    end
    object fdqryLISTA_CLIENTECLI_TELEFONE: TStringField
      DisplayLabel = 'Telefone'
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
    end
    object fdqryLISTA_CLIENTECLI_FAX: TStringField
      DisplayLabel = 'Fax'
      FieldName = 'CLI_FAX'
      Origin = 'CLI_FAX'
    end
    object fdqryLISTA_CLIENTECLI_CELULAR: TStringField
      DisplayLabel = 'Celular'
      FieldName = 'CLI_CELULAR'
      Origin = 'CLI_CELULAR'
    end
    object fdqryLISTA_CLIENTECLI_EMAIL: TStringField
      DisplayLabel = 'E-MAIL'
      FieldName = 'CLI_EMAIL'
      Origin = 'CLI_EMAIL'
      Size = 50
    end
    object fdqryLISTA_CLIENTECLI_CONTATO: TStringField
      DisplayLabel = 'Contato'
      FieldName = 'CLI_CONTATO'
      Origin = 'CLI_CONTATO'
      Size = 50
    end
    object fdqryLISTA_CLIENTECLI_DT_CADASTRO: TDateField
      DisplayLabel = 'Dt. Cadastro'
      FieldName = 'CLI_DT_CADASTRO'
      Origin = 'CLI_DT_CADASTRO'
    end
    object fdqryLISTA_CLIENTECLI_DT_NASCIMENTO: TDateField
      DisplayLabel = 'Dt. Nasc/Institui'#231#227'o'
      FieldName = 'CLI_DT_NASCIMENTO'
      Origin = 'CLI_DT_NASCIMENTO'
    end
    object fdqryLISTA_CLIENTECLI_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CLI_STATUS'
      Origin = 'CLI_STATUS'
      Size = 1
    end
    object fdqryLISTA_CLIENTECLI_LIMITE_CREDITO: TBCDField
      DisplayLabel = 'Limite de Cr'#233'dito'
      FieldName = 'CLI_LIMITE_CREDITO'
      Origin = 'CLI_LIMITE_CREDITO'
      Required = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CLIENTECLI_NACIONALIDADE: TStringField
      FieldName = 'CLI_NACIONALIDADE'
      Origin = 'CLI_NACIONALIDADE'
      Size = 50
    end
    object fdqryLISTA_CLIENTECLI_ESTADO_CIVIL: TStringField
      FieldName = 'CLI_ESTADO_CIVIL'
      Origin = 'CLI_ESTADO_CIVIL'
      Size = 50
    end
    object fdqryLISTA_CLIENTECLI_PROFISSAO: TStringField
      FieldName = 'CLI_PROFISSAO'
      Origin = 'CLI_PROFISSAO'
      Size = 80
    end
    object fdqryLISTA_CLIENTECLI_COMPRADOR_AUTORIZADO_1: TStringField
      FieldName = 'CLI_COMPRADOR_AUTORIZADO_1'
      Origin = 'CLI_COMPRADOR_AUTORIZADO_1'
      Size = 200
    end
    object fdqryLISTA_CLIENTECLI_COMPRADOR_AUTORIZADO_2: TStringField
      FieldName = 'CLI_COMPRADOR_AUTORIZADO_2'
      Origin = 'CLI_COMPRADOR_AUTORIZADO_2'
      Size = 200
    end
    object fdqryLISTA_CLIENTECLI_TEL_COMP_AUTORIZADO_1: TStringField
      FieldName = 'CLI_TEL_COMP_AUTORIZADO_1'
      Origin = 'CLI_TEL_COMP_AUTORIZADO_1'
      Size = 12
    end
    object fdqryLISTA_CLIENTECLI_TEL_COMP_AUTORIZADO_2: TStringField
      FieldName = 'CLI_TEL_COMP_AUTORIZADO_2'
      Origin = 'CLI_TEL_COMP_AUTORIZADO_2'
      Size = 12
    end
    object fdqryLISTA_CLIENTECLI_VENDEDOR: TIntegerField
      DisplayLabel = 'C'#243'd. Vendedor'
      FieldName = 'CLI_VENDEDOR'
      Origin = 'CLI_VENDEDOR'
    end
    object fdqryLISTA_CLIENTEVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Vendedor'
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_CLIENTEEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'UF'
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_CLIENTECID_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cidade'
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_CLIENTECLI_REGIAO: TIntegerField
      DisplayLabel = 'Regi'#227'o'
      FieldName = 'CLI_REGIAO'
      Origin = 'CLI_REGIAO'
    end
    object fdqryLISTA_CLIENTECLI_OBSERVACAO: TStringField
      FieldName = 'CLI_OBSERVACAO'
      Origin = 'CLI_OBSERVACAO'
      Size = 2000
    end
    object fdqryLISTA_CLIENTEREG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Regi'#227'o'
      FieldName = 'REG_DESCRICAO'
      Origin = 'REG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_CLIENTECLI_DT_INICIO: TDateField
      DisplayLabel = 'Dt. Inicio Ativ.'
      FieldName = 'CLI_DT_INICIO'
      Origin = 'CLI_DT_INICIO'
    end
    object fdqryLISTA_CLIENTECLIG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Grupo'
      FieldName = 'CLIG_DESCRICAO'
      Origin = 'CLIG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_CLIENTECLI_GRUPO: TIntegerField
      DisplayLabel = 'Grupo'
      FieldName = 'CLI_GRUPO'
      Origin = 'CLI_GRUPO'
    end
    object fdqryLISTA_CLIENTECLI_ENDERECO_ENTREGA: TIntegerField
      DisplayLabel = 'End. Entrega'
      FieldName = 'CLI_ENDERECO_ENTREGA'
      Origin = 'CLI_ENDERECO_ENTREGA'
    end
    object fdqryLISTA_CLIENTECLI_ENDERECO_COBRANCA: TIntegerField
      DisplayLabel = 'End. Cobran'#231'a'
      FieldName = 'CLI_ENDERECO_COBRANCA'
      Origin = 'CLI_ENDERECO_COBRANCA'
    end
    object fdqryLISTA_CLIENTECLI_SUPERVISOR: TIntegerField
      FieldName = 'CLI_SUPERVISOR'
      Origin = 'CLI_SUPERVISOR'
    end
    object fdqryLISTA_CLIENTEVDR_FANTASIA_APELIDO_SUPERVISOR: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_FANTASIA_APELIDO_SUPERVISOR'
      Origin = 'VDR_FANTASIA_APELIDO_SUPERVISOR'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsLISTA_CLIENTE: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CLIENTE
    Left = 211
    Top = 80
  end
  object dsTB_CLIENTE: TDataSource
    DataSet = fdqryTB_CLIENTE
    Left = 208
    Top = 479
  end
  object fdqryPESQUISA_CLIENTE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCliente
    SQL.Strings = (
      'select '
      '    tb_cliente.cli_id,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_fantasia_apelido,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cliente.cli_ie_rg,'
      '    tb_cidade.cid_nome    '
      'from tb_cliente'
      
        '  left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cidad' +
        'e.cid_id)'
      'where '
      '   ('
      '      (tb_cliente.cli_status = '#39'A'#39' )'
      '      '
      '   )'
      'order by tb_cliente.cli_rsocial_nome')
    Left = 371
    Top = 27
    object fdqryPESQUISA_CLIENTECLI_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CLI_ID'
      Origin = 'CLI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_CLIENTECLI_RSOCIAL_NOME: TStringField
      DisplayLabel = 'Raz'#227'o Social / Nome'
      DisplayWidth = 40
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryPESQUISA_CLIENTECLI_FANTASIA_APELIDO: TStringField
      DisplayLabel = 'Nome Fantasia / Apelido'
      DisplayWidth = 40
      FieldName = 'CLI_FANTASIA_APELIDO'
      Origin = 'CLI_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryPESQUISA_CLIENTECID_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cidade'
      DisplayWidth = 25
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryPESQUISA_CLIENTECLI_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ / CPF'
      DisplayWidth = 20
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      Size = 14
    end
    object fdqryPESQUISA_CLIENTECLI_IE_RG: TStringField
      DisplayLabel = 'Insc. Est. / RG'
      DisplayWidth = 15
      FieldName = 'CLI_IE_RG'
      Origin = 'CLI_IE_RG'
      Size = 18
    end
  end
  object dsPESQUISA_CLIENTE: TDataSource
    DataSet = fdqryPESQUISA_CLIENTE
    Left = 371
    Top = 80
  end
  object fdqryTB_CLIENTE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCliente
    SQL.Strings = (
      'select '
      '    tb_cliente.cli_empresa,'
      '    tb_cliente.cli_id,'
      '    tb_cliente.cli_preco_venda_custo,'
      '    tb_cliente.cli_tipo_pessoa,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_fantasia_apelido,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cliente.cli_ie_rg,'
      '    tb_cliente.cli_endereco,'
      '    tb_cliente.cli_endereco_entrega,'
      '    tb_cliente.cli_endereco_cobranca,'
      '    tb_cliente.cli_complemento,'
      '    tb_cliente.cli_numero,'
      '    tb_cliente.cli_bairro,'
      '    tb_cliente.cli_cidade,'
      '    tb_cliente.cli_cep,'
      '    tb_cliente.cli_telefone,'
      '    tb_cliente.cli_fax,'
      '    tb_cliente.cli_celular,'
      '    tb_cliente.cli_bloqueado,'
      '    tb_cliente.cli_email,'
      '    tb_cliente.cli_email_cotacao,'
      '    tb_cliente.cli_contato,'
      '    tb_cliente.cli_observacao,'
      '    tb_cliente.cli_obs_nota,'
      '    tb_cliente.cli_mensagem_alerta,'
      '    tb_cliente.cli_dt_cadastro,'
      '    tb_cliente.cli_dt_nascimento,'
      '    tb_cliente.cli_nacionalidade,'
      '    tb_cliente.cli_estado_civil,'
      '    tb_cliente.cli_profissao,'
      '    tb_cliente.cli_limite_credito,'
      '    tb_cliente.cli_comprador_autorizado_1,'
      '    tb_cliente.cli_comprador_autorizado_2,'
      '    tb_cliente.cli_tel_comp_autorizado_1,'
      '    tb_cliente.cli_tel_comp_autorizado_2,'
      '    tb_cliente.cli_especial,'
      '    tb_cliente.cli_esp_percentual_desconto,'
      '    tb_cliente.cli_forma_pgto,'
      '    tb_cliente.cli_forma_pagto_tablet,'
      '    tb_cliente.cli_alterar_forma_pagto,'
      '    tb_cliente.cli_ajustar,'
      '    tb_cliente.cli_ajuste,'
      '    tb_cliente.cli_regime,'
      '    tb_cliente.cli_permite_desconto,'
      '    tb_cliente.cli_tabela_preco,'
      
        '    (select coalesce(valor_disponivel, 0) from sp_limite_disponi' +
        'vel(tb_cliente.cli_id, current_date))as limite_disponivel,'
      
        '    (coalesce(tb_cliente.cli_limite_credito, 0)) - (select coale' +
        'sce(valor_disponivel, 0) from sp_limite_disponivel(tb_cliente.cl' +
        'i_id, current_date))as limite_utilizado,'
      '    tb_cliente.cli_status,'
      '    tb_cliente.cli_editado,'
      '    tb_cliente.cli_vendedor,'
      '    tb_cliente.cli_grupo,'
      '    tb_cliente.cli_nr_parcelas,'
      '    tb_cliente.cli_intervalo,'
      '    tb_cliente.cli_regiao,'
      '    tb_cliente.cli_gerar_boletos,'
      '    tb_cliente.cli_vcto_boleto,'
      '    tb_cliente.cli_porcentagem_mensalidade,'
      '    tb_cliente.cli_valor_mensalidade,'
      '    tb_cliente.cli_dt_inicio,'
      '    tb_cliente.cli_comissao_preposto,'
      '    tb_cliente.cli_plano_contas,'
      '    tb_cliente.cli_tributa_icms,'
      '    tb_cliente.cli_tributa_ipi,'
      '    tb_cliente.cli_transportador,'
      '    tb_cliente.cli_redespacho,'
      '    tb_cliente.cli_tipo_frete,'
      '    tb_cliente.cli_tipo_frete_red,'
      '    tb_cliente.cli_fornecedor,'
      '    tb_cliente.cli_dias_descarga,'
      '    tb_cliente.cli_supervisor'
      'from tb_cliente'
      'where '
      '   ('
      '      (tb_cliente.cli_id = :cli_id)'
      '   )')
    Left = 208
    Top = 431
    ParamData = <
      item
        Name = 'CLI_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_CLIENTECLI_EMPRESA: TIntegerField
      FieldName = 'CLI_EMPRESA'
      Origin = 'CLI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
    object fdqryTB_CLIENTECLI_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CLI_ID'
      Origin = 'CLI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CLIENTECLI_TIPO_PESSOA: TStringField
      DisplayLabel = 'Tipo Pessoa'
      FieldName = 'CLI_TIPO_PESSOA'
      Origin = 'CLI_TIPO_PESSOA'
      Size = 1
    end
    object fdqryTB_CLIENTECLI_RSOCIAL_NOME: TStringField
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryTB_CLIENTECLI_FANTASIA_APELIDO: TStringField
      DisplayLabel = 'Nome Fantasia / Apelido'
      FieldName = 'CLI_FANTASIA_APELIDO'
      Origin = 'CLI_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryTB_CLIENTECLI_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ / CPF'
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      Size = 14
    end
    object fdqryTB_CLIENTECLI_IE_RG: TStringField
      DisplayLabel = 'IE / RG'
      FieldName = 'CLI_IE_RG'
      Origin = 'CLI_IE_RG'
      Size = 18
    end
    object fdqryTB_CLIENTECLI_ENDERECO: TStringField
      DisplayLabel = 'Endere'#231'o'
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      Size = 100
    end
    object fdqryTB_CLIENTECLI_COMPLEMENTO: TStringField
      DisplayLabel = 'Complemento'
      FieldName = 'CLI_COMPLEMENTO'
      Origin = 'CLI_COMPLEMENTO'
    end
    object fdqryTB_CLIENTECLI_NUMERO: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      Size = 10
    end
    object fdqryTB_CLIENTECLI_BAIRRO: TStringField
      DisplayLabel = 'Bairro'
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      Size = 50
    end
    object fdqryTB_CLIENTECLI_CIDADE: TIntegerField
      DisplayLabel = 'Cidade'
      FieldName = 'CLI_CIDADE'
      Origin = 'CLI_CIDADE'
    end
    object fdqryTB_CLIENTECLI_CEP: TStringField
      DisplayLabel = 'Cep'
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      Size = 10
    end
    object fdqryTB_CLIENTECLI_TELEFONE: TStringField
      DisplayLabel = 'Telefone'
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
    end
    object fdqryTB_CLIENTECLI_FAX: TStringField
      DisplayLabel = 'Fax'
      FieldName = 'CLI_FAX'
      Origin = 'CLI_FAX'
    end
    object fdqryTB_CLIENTECLI_CELULAR: TStringField
      DisplayLabel = 'Celular'
      FieldName = 'CLI_CELULAR'
      Origin = 'CLI_CELULAR'
    end
    object fdqryTB_CLIENTECLI_EMAIL: TStringField
      DisplayLabel = 'E-mail'
      FieldName = 'CLI_EMAIL'
      Origin = 'CLI_EMAIL'
      Size = 50
    end
    object fdqryTB_CLIENTECLI_CONTATO: TStringField
      DisplayLabel = 'Contato'
      FieldName = 'CLI_CONTATO'
      Origin = 'CLI_CONTATO'
      Size = 50
    end
    object fdqryTB_CLIENTECLI_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'CLI_OBSERVACAO'
      Origin = 'CLI_OBSERVACAO'
      Size = 2000
    end
    object fdqryTB_CLIENTECLI_DT_CADASTRO: TDateField
      DisplayLabel = 'Data Cadastro'
      FieldName = 'CLI_DT_CADASTRO'
      Origin = 'CLI_DT_CADASTRO'
    end
    object fdqryTB_CLIENTECLI_DT_NASCIMENTO: TDateField
      DisplayLabel = 'Data Nasc. / Institui'#231#227'o'
      FieldName = 'CLI_DT_NASCIMENTO'
      Origin = 'CLI_DT_NASCIMENTO'
    end
    object fdqryTB_CLIENTECLI_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CLI_STATUS'
      Origin = 'CLI_STATUS'
      Size = 1
    end
    object fdqryTB_CLIENTECLI_LIMITE_CREDITO: TBCDField
      DisplayLabel = 'Limite Cr'#233'dito'
      FieldName = 'CLI_LIMITE_CREDITO'
      Origin = 'CLI_LIMITE_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CLIENTECLI_NACIONALIDADE: TStringField
      DisplayLabel = 'Nacionalidade'
      FieldName = 'CLI_NACIONALIDADE'
      Origin = 'CLI_NACIONALIDADE'
      Size = 50
    end
    object fdqryTB_CLIENTECLI_ESTADO_CIVIL: TStringField
      DisplayLabel = 'Estado Civil'
      FieldName = 'CLI_ESTADO_CIVIL'
      Origin = 'CLI_ESTADO_CIVIL'
      Size = 50
    end
    object fdqryTB_CLIENTECLI_PROFISSAO: TStringField
      DisplayLabel = 'Profiss'#227'o'
      FieldName = 'CLI_PROFISSAO'
      Origin = 'CLI_PROFISSAO'
      Size = 80
    end
    object fdqryTB_CLIENTECLI_EDITADO: TStringField
      DisplayLabel = 'Editado'
      FieldName = 'CLI_EDITADO'
      Origin = 'CLI_EDITADO'
      Visible = False
      Size = 1
    end
    object fdqryTB_CLIENTECLI_COMPRADOR_AUTORIZADO_1: TStringField
      FieldName = 'CLI_COMPRADOR_AUTORIZADO_1'
      Origin = 'CLI_COMPRADOR_AUTORIZADO_1'
      Size = 200
    end
    object fdqryTB_CLIENTECLI_COMPRADOR_AUTORIZADO_2: TStringField
      FieldName = 'CLI_COMPRADOR_AUTORIZADO_2'
      Origin = 'CLI_COMPRADOR_AUTORIZADO_2'
      Size = 200
    end
    object fdqryTB_CLIENTECLI_TEL_COMP_AUTORIZADO_1: TStringField
      FieldName = 'CLI_TEL_COMP_AUTORIZADO_1'
      Origin = 'CLI_TEL_COMP_AUTORIZADO_1'
      Size = 12
    end
    object fdqryTB_CLIENTECLI_TEL_COMP_AUTORIZADO_2: TStringField
      FieldName = 'CLI_TEL_COMP_AUTORIZADO_2'
      Origin = 'CLI_TEL_COMP_AUTORIZADO_2'
      Size = 12
    end
    object fdqryTB_CLIENTELIMITE_DISPONIVEL: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Limite Dispon'#237'vel'
      FieldName = 'LIMITE_DISPONIVEL'
      Origin = 'LIMITE_DISPONIVEL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CLIENTELIMITE_UTILIZADO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Limite Utilizado'
      FieldName = 'LIMITE_UTILIZADO'
      Origin = 'LIMITE_UTILIZADO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CLIENTECLI_ESPECIAL: TStringField
      DisplayLabel = 'Cliente Especial'
      FieldName = 'CLI_ESPECIAL'
      Origin = 'CLI_ESPECIAL'
      Size = 1
    end
    object fdqryTB_CLIENTECLI_ESP_PERCENTUAL_DESCONTO: TBCDField
      DisplayLabel = 'Percentual de Desconto'
      FieldName = 'CLI_ESP_PERCENTUAL_DESCONTO'
      Origin = 'CLI_ESP_PERCENTUAL_DESCONTO'
      DisplayFormat = '0,00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CLIENTECLI_FORMA_PGTO: TIntegerField
      DisplayLabel = 'Forma de Pagamento'
      FieldName = 'CLI_FORMA_PGTO'
      Origin = 'CLI_FORMA_PGTO'
    end
    object fdqryTB_CLIENTECLI_AJUSTE: TBCDField
      FieldName = 'CLI_AJUSTE'
      Origin = 'CLI_AJUSTE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CLIENTECLI_VENDEDOR: TIntegerField
      DisplayLabel = 'C'#243'd. Vendedor'
      FieldName = 'CLI_VENDEDOR'
      Origin = 'CLI_VENDEDOR'
    end
    object fdqryTB_CLIENTECLI_BLOQUEADO: TStringField
      DisplayLabel = 'Bloqueado'
      FieldName = 'CLI_BLOQUEADO'
      Origin = 'CLI_BLOQUEADO'
      Size = 1
    end
    object fdqryTB_CLIENTECLI_AJUSTAR: TStringField
      DisplayLabel = 'Ajustar'
      FieldName = 'CLI_AJUSTAR'
      Origin = 'CLI_AJUSTAR'
      Size = 1
    end
    object fdqryTB_CLIENTECLI_REGIME: TStringField
      DisplayLabel = 'Regime Tribut'#225'rio'
      FieldName = 'CLI_REGIME'
      Origin = 'CLI_REGIME'
      Size = 1
    end
    object fdqryTB_CLIENTECLI_FORMA_PAGTO_TABLET: TIntegerField
      DisplayLabel = 'Forma Pagto Tablet'
      FieldName = 'CLI_FORMA_PAGTO_TABLET'
      Origin = 'CLI_FORMA_PAGTO_TABLET'
    end
    object fdqryTB_CLIENTECLI_ALTERAR_FORMA_PAGTO: TStringField
      DisplayLabel = 'Alterar Forma Pagto'
      FieldName = 'CLI_ALTERAR_FORMA_PAGTO'
      Origin = 'CLI_ALTERAR_FORMA_PAGTO'
      Size = 1
    end
    object fdqryTB_CLIENTECLI_TABELA_PRECO: TIntegerField
      FieldName = 'CLI_TABELA_PRECO'
      Origin = 'CLI_TABELA_PRECO'
    end
    object fdqryTB_CLIENTECLI_GRUPO: TIntegerField
      FieldName = 'CLI_GRUPO'
      Origin = 'CLI_GRUPO'
    end
    object fdqryTB_CLIENTECLI_NR_PARCELAS: TIntegerField
      DisplayLabel = 'Parcelas'
      FieldName = 'CLI_NR_PARCELAS'
      Origin = 'CLI_NR_PARCELAS'
    end
    object fdqryTB_CLIENTECLI_INTERVALO: TIntegerField
      DisplayLabel = 'Intervalo dias'
      FieldName = 'CLI_INTERVALO'
      Origin = 'CLI_INTERVALO'
    end
    object fdqryTB_CLIENTECLI_REGIAO: TIntegerField
      DisplayLabel = 'Regi'#227'o'
      FieldName = 'CLI_REGIAO'
      Origin = 'CLI_REGIAO'
    end
    object fdqryTB_CLIENTECLI_GERAR_BOLETOS: TStringField
      FieldName = 'CLI_GERAR_BOLETOS'
      Origin = 'CLI_GERAR_BOLETOS'
      Size = 1
    end
    object fdqryTB_CLIENTECLI_VCTO_BOLETO: TIntegerField
      FieldName = 'CLI_VCTO_BOLETO'
      Origin = 'CLI_VCTO_BOLETO'
    end
    object fdqryTB_CLIENTECLI_PORCENTAGEM_MENSALIDADE: TBCDField
      FieldName = 'CLI_PORCENTAGEM_MENSALIDADE'
      Origin = 'CLI_PORCENTAGEM_MENSALIDADE'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CLIENTECLI_VALOR_MENSALIDADE: TBCDField
      FieldName = 'CLI_VALOR_MENSALIDADE'
      Origin = 'CLI_VALOR_MENSALIDADE'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CLIENTECLI_DT_INICIO: TDateField
      FieldName = 'CLI_DT_INICIO'
      Origin = 'CLI_DT_INICIO'
    end
    object fdqryTB_CLIENTECLI_PERMITE_DESCONTO: TStringField
      DisplayLabel = 'Permite Desconto'
      FieldName = 'CLI_PERMITE_DESCONTO'
      Origin = 'CLI_PERMITE_DESCONTO'
      Size = 1
    end
    object fdqryTB_CLIENTECLI_COMISSAO_PREPOSTO: TBCDField
      DisplayLabel = 'Comiss'#227'o Preposto'
      FieldName = 'CLI_COMISSAO_PREPOSTO'
      Origin = 'CLI_COMISSAO_PREPOSTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CLIENTECLI_PLANO_CONTAS: TIntegerField
      DisplayLabel = 'Plano de Contas'
      FieldName = 'CLI_PLANO_CONTAS'
      Origin = 'CLI_PLANO_CONTAS'
    end
    object fdqryTB_CLIENTECLI_PRECO_VENDA_CUSTO: TStringField
      DisplayLabel = 'Utilizar Pre'#231'o'
      FieldName = 'CLI_PRECO_VENDA_CUSTO'
      Origin = 'CLI_PRECO_VENDA_CUSTO'
      Size = 1
    end
    object fdqryTB_CLIENTECLI_MENSAGEM_ALERTA: TStringField
      DisplayLabel = 'Mensagem Alerta'
      FieldName = 'CLI_MENSAGEM_ALERTA'
      Origin = 'CLI_MENSAGEM_ALERTA'
      Size = 2000
    end
    object fdqryTB_CLIENTECLI_TRIBUTA_ICMS: TStringField
      DisplayLabel = 'Tributa ICMS'
      FieldName = 'CLI_TRIBUTA_ICMS'
      Origin = 'CLI_TRIBUTA_ICMS'
      Size = 1
    end
    object fdqryTB_CLIENTECLI_TRIBUTA_IPI: TStringField
      DisplayLabel = 'Tributa IPI'
      FieldName = 'CLI_TRIBUTA_IPI'
      Origin = 'CLI_TRIBUTA_IPI'
      Size = 1
    end
    object fdqryTB_CLIENTECLI_TRANSPORTADOR: TIntegerField
      DisplayLabel = 'Transportador'
      FieldName = 'CLI_TRANSPORTADOR'
      Origin = 'CLI_TRANSPORTADOR'
    end
    object fdqryTB_CLIENTECLI_OBS_NOTA: TStringField
      DisplayLabel = 'Observa'#231#227'o Nota Fiscal'
      FieldName = 'CLI_OBS_NOTA'
      Origin = 'CLI_OBS_NOTA'
      Size = 2000
    end
    object fdqryTB_CLIENTECLI_REDESPACHO: TIntegerField
      DisplayLabel = 'Redespacho'
      FieldName = 'CLI_REDESPACHO'
      Origin = 'CLI_REDESPACHO'
    end
    object fdqryTB_CLIENTECLI_TIPO_FRETE_RED: TIntegerField
      DisplayLabel = 'Tipo Frete Redespacho'
      FieldName = 'CLI_TIPO_FRETE_RED'
      Origin = 'CLI_TIPO_FRETE_RED'
    end
    object fdqryTB_CLIENTECLI_ENDERECO_ENTREGA: TIntegerField
      DisplayLabel = 'End. Entrega'
      FieldName = 'CLI_ENDERECO_ENTREGA'
      Origin = 'CLI_ENDERECO_ENTREGA'
    end
    object fdqryTB_CLIENTECLI_ENDERECO_COBRANCA: TIntegerField
      DisplayLabel = 'End. Cobran'#231'a'
      FieldName = 'CLI_ENDERECO_COBRANCA'
      Origin = 'CLI_ENDERECO_COBRANCA'
    end
    object fdqryTB_CLIENTECLI_FORNECEDOR: TStringField
      DisplayLabel = 'Fornecedor'
      FieldName = 'CLI_FORNECEDOR'
      Origin = 'CLI_FORNECEDOR'
      Size = 1
    end
    object fdqryTB_CLIENTECLI_DIAS_DESCARGA: TIntegerField
      FieldName = 'CLI_DIAS_DESCARGA'
      Origin = 'CLI_DIAS_DESCARGA'
    end
    object fdqryTB_CLIENTECLI_SUPERVISOR: TIntegerField
      FieldName = 'CLI_SUPERVISOR'
      Origin = 'CLI_SUPERVISOR'
    end
    object fdqryTB_CLIENTECLI_TIPO_FRETE: TIntegerField
      DisplayLabel = 'Tipo Frete'
      FieldName = 'CLI_TIPO_FRETE'
      Origin = 'CLI_TIPO_FRETE'
    end
    object fdqryTB_CLIENTECLI_EMAIL_COTACAO: TStringField
      FieldName = 'CLI_EMAIL_COTACAO'
      Origin = 'CLI_EMAIL_COTACAO'
      Size = 50
    end
  end
  object fdqryLISTA_REC_ABERTO: TFDQuery
    OnCalcFields = fdqryLISTA_REC_ABERTOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCliente
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_empresa,'
      '    tb_recebimento.rec_tipo,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_dt_emissao,'
      '    tb_recebimento.rec_dt_vencimento,'
      '    tb_recebimento.rec_documento,'
      '    tb_recebimento.rec_valor,'
      '    tb_recebimento.rec_cobrar_juros,'
      
        '    (current_date - tb_recebimento.rec_dt_vencimento) as dias_at' +
        'raso,'
      
        '    ( coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_recebi' +
        'mento.rec_valor_desc_cartao, 0) - coalesce(tb_recebimento.rec_va' +
        'lor_desconto, 0) + coalesce(tb_recebimento.rec_valor_acrescimo, ' +
        '0) + coalesce(tb_recebimento.rec_valor_juros, 0) ) as VALOR_DOCU' +
        'MENTO,'
      
        '    (select coalesce(valor_aberto, 0) from sp_recebimento_aberto' +
        '(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date' +
        ')) as VALOR_ABERTO,'
      
        '    ((select coalesce(valor_juros, 0) from sp_rec_juros_aberto(t' +
        'b_recebimento.rec_empresa, tb_recebimento.rec_id, current_date))' +
        ') as VALOR_JUROS   '
      'from tb_recebimento'
      '   where'
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      
        '      ((tb_recebimento.rec_status = '#39'AB'#39') or (tb_recebimento.rec' +
        '_status = '#39'PB'#39') or (tb_recebimento.rec_status = '#39'PC'#39') or (tb_rec' +
        'ebimento.rec_status = '#39'BL'#39'))'
      '   and '
      '      (tb_recebimento.rec_cliente = :rec_cliente)'
      '   )'
      'order by tb_recebimento.rec_id desc')
    Left = 56
    Top = 132
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REC_CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_REC_ABERTOREC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_REC_ABERTOREC_EMPRESA: TIntegerField
      FieldName = 'REC_EMPRESA'
      Origin = 'REC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_REC_ABERTOREC_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'REC_TIPO'
      Origin = 'REC_TIPO'
      Size = 2
    end
    object fdqryLISTA_REC_ABERTOREC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      Size = 2
    end
    object fdqryLISTA_REC_ABERTOREC_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
    end
    object fdqryLISTA_REC_ABERTOREC_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Dt. Vencto'
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object fdqryLISTA_REC_ABERTOREC_DOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqryLISTA_REC_ABERTOVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Total'
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_ABERTOVALOR_ABERTO: TBCDField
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
    object fdqryLISTA_REC_ABERTOVALOR_JUROS: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Juros Aberto'
      FieldName = 'VALOR_JUROS'
      Origin = 'VALOR_JUROS'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_ABERTOREC_COBRAR_JUROS: TStringField
      DisplayLabel = 'C. Juros'
      FieldName = 'REC_COBRAR_JUROS'
      Origin = 'REC_COBRAR_JUROS'
      Size = 1
    end
    object fdqryLISTA_REC_ABERTODIAS_ATRASO: TIntegerField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Atraso'
      FieldName = 'DIAS_ATRASO'
      Origin = 'DIAS_ATRASO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_REC_ABERTOFC_VALOR_DOCUMENTO: TCurrencyField
      DisplayLabel = 'Valor Total'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_DOCUMENTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryLISTA_REC_ABERTOFC_VALOR_ABERTO: TCurrencyField
      DisplayLabel = 'Valor Aberto'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_ABERTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryLISTA_REC_ABERTOREC_VALOR: TBCDField
      DisplayLabel = 'Valor Doc.'
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_REC_ABERTO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_REC_ABERTO
    Left = 56
    Top = 181
  end
  object fdqryLISTA_REC_BAIXADO: TFDQuery
    OnCalcFields = fdqryLISTA_REC_BAIXADOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCliente
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_empresa,'
      '    tb_recebimento.rec_tipo,'
      '    tb_recebimento.rec_aberto,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_dt_emissao,'
      '    tb_recebimento.rec_dt_vencimento,'
      '    tb_recebimento.rec_documento,'
      '    tb_recebimento.rec_valor,'
      '    tb_recebimento.rec_valor_juros,'
      '    tb_recebimento.rec_cobrar_juros,'
      '    tb_recebimento.rec_dias_atraso,'
      
        '    ( coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_recebi' +
        'mento.rec_valor_desc_cartao, 0) - coalesce(tb_recebimento.rec_va' +
        'lor_desconto, 0) + coalesce(tb_recebimento.rec_valor_acrescimo, ' +
        '0) + coalesce(tb_recebimento.rec_valor_juros, 0) ) as VALOR_DOCU' +
        'MENTO,'
      
        '     ( coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_receb' +
        'imento.rec_valor_desc_cartao, 0) - coalesce(tb_recebimento.rec_v' +
        'alor_desconto, 0) + coalesce(tb_recebimento.rec_valor_acrescimo,' +
        ' 0) + coalesce(tb_recebimento.rec_valor_juros, 0) ) -'
      
        '    (select coalesce(valor_aberto, 0) from sp_rec_aberto(tb_rece' +
        'bimento.rec_empresa, tb_recebimento.rec_id, current_date)) as VA' +
        'LOR_PAGO,'
      
        '    ((select coalesce(valor_juros, 0) from sp_rec_juros_aberto(t' +
        'b_recebimento.rec_empresa, tb_recebimento.rec_id, current_date))' +
        ') as VALOR_JUROS,'
      '    (select first 1 tb_recebimento_item.rit_dt_acao'
      '    from tb_recebimento_item'
      '    where '
      
        '          (tb_recebimento_item.rit_empresa = tb_recebimento.rec_' +
        'empresa)'
      '       and '
      
        '          (tb_recebimento_item.rit_recebimento = tb_recebimento.' +
        'rec_id)'
      '       and'
      '          (tb_recebimento_item.rit_acao = '#39'RC'#39')'
      
        '     order by tb_recebimento_item.rit_sequencial desc) as Data_U' +
        'lt_Rec   '
      'from tb_recebimento'
      '   where'
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      
        '      ((tb_recebimento.rec_status = '#39'BX'#39') or (tb_recebimento.rec' +
        '_status = '#39'PB'#39'))'
      '   and '
      '      (tb_recebimento.rec_cliente = :rec_cliente)'
      '   )'
      'order by tb_recebimento.rec_id desc')
    Left = 211
    Top = 132
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REC_CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_REC_BAIXADOREC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_REC_BAIXADOREC_EMPRESA: TIntegerField
      FieldName = 'REC_EMPRESA'
      Origin = 'REC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_REC_BAIXADOREC_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'REC_TIPO'
      Origin = 'REC_TIPO'
      Size = 2
    end
    object fdqryLISTA_REC_BAIXADOREC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      Size = 2
    end
    object fdqryLISTA_REC_BAIXADOREC_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
    end
    object fdqryLISTA_REC_BAIXADOREC_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Dt. Vencto'
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object fdqryLISTA_REC_BAIXADOREC_DOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqryLISTA_REC_BAIXADOVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Total'
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_BAIXADOVALOR_PAGO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Recebido'
      FieldName = 'VALOR_PAGO'
      Origin = 'VALOR_PAGO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_BAIXADOVALOR_JUROS: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Juros Aberto'
      FieldName = 'VALOR_JUROS'
      Origin = 'VALOR_JUROS'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_BAIXADOREC_VALOR_JUROS: TBCDField
      DisplayLabel = 'Valor Juros'
      FieldName = 'REC_VALOR_JUROS'
      Origin = 'REC_VALOR_JUROS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_BAIXADOFC_VALOR_PAGO: TCurrencyField
      DisplayLabel = 'Valor Pago'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_PAGO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryLISTA_REC_BAIXADOFC_VALOR_TOTAL: TCurrencyField
      DisplayLabel = 'Valor Total'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryLISTA_REC_BAIXADOREC_DIAS_ATRASO: TIntegerField
      DisplayLabel = 'Atraso'
      FieldName = 'REC_DIAS_ATRASO'
      Origin = 'REC_DIAS_ATRASO'
    end
    object fdqryLISTA_REC_BAIXADODATA_ULT_REC: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dt. Pag'
      FieldName = 'DATA_ULT_REC'
      Origin = 'DATA_ULT_REC'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_REC_BAIXADOREC_COBRAR_JUROS: TStringField
      DisplayLabel = 'C. Juros'
      FieldName = 'REC_COBRAR_JUROS'
      Origin = 'REC_COBRAR_JUROS'
      Size = 1
    end
    object fdqryLISTA_REC_BAIXADOFC_DIAS_ATRASO: TIntegerField
      DisplayLabel = 'Atraso'
      FieldKind = fkInternalCalc
      FieldName = 'FC_DIAS_ATRASO'
    end
    object fdqryLISTA_REC_BAIXADOREC_ABERTO: TStringField
      DisplayLabel = 'Aberto'
      FieldName = 'REC_ABERTO'
      Origin = 'REC_ABERTO'
      Size = 1
    end
    object fdqryLISTA_REC_BAIXADOREC_VALOR: TBCDField
      DisplayLabel = 'Valor Doc.'
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_REC_BAIXADO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_REC_BAIXADO
    Left = 211
    Top = 181
  end
  object fdqryLISTA_CHEQUE_ABERTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCliente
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
      
        '    (current_date - tb_cheque_recebido.chr_dt_vencimento) as dia' +
        's_atraso,'
      '    tb_cheque_recebido.chr_vencimento_original    '
      'from tb_cheque_recebido'
      'where '
      '   ('
      '      (tb_cheque_recebido.chr_empresa = :chr_empresa)'
      '    and'
      '      (tb_cheque_recebido.chr_status = '#39'AB'#39')'
      '    and'
      '      (tb_cheque_recebido.chr_cliente = :chr_cliente)'
      '   )'
      'order by tb_cheque_recebido.chr_id desc')
    Left = 211
    Top = 233
    ParamData = <
      item
        Name = 'CHR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CHR_CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CHEQUE_ABERTOCHR_EMPRESA: TIntegerField
      FieldName = 'CHR_EMPRESA'
      Origin = 'CHR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CHEQUE_ABERTOCHR_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CHR_ID'
      Origin = 'CHR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CHEQUE_ABERTOCHR_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CHR_STATUS'
      Origin = 'CHR_STATUS'
      Size = 2
    end
    object fdqryLISTA_CHEQUE_ABERTOCHR_SITUACAO: TStringField
      DisplayLabel = 'Situa'#231#227'o'
      FieldName = 'CHR_SITUACAO'
      Origin = 'CHR_SITUACAO'
      Size = 2
    end
    object fdqryLISTA_CHEQUE_ABERTOCHR_NUMERO_CHEQUE: TStringField
      DisplayLabel = 'N'#250'mero Cheque'
      FieldName = 'CHR_NUMERO_CHEQUE'
      Origin = 'CHR_NUMERO_CHEQUE'
      Size = 15
    end
    object fdqryLISTA_CHEQUE_ABERTOCHR_NUMERO_AGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'CHR_NUMERO_AGENCIA'
      Origin = 'CHR_NUMERO_AGENCIA'
      Size = 10
    end
    object fdqryLISTA_CHEQUE_ABERTOCHR_NUMERO_CONTA: TStringField
      DisplayLabel = 'N'#250'mero Conta'
      FieldName = 'CHR_NUMERO_CONTA'
      Origin = 'CHR_NUMERO_CONTA'
      Size = 14
    end
    object fdqryLISTA_CHEQUE_ABERTOCHR_VALOR_CHEQUE: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'CHR_VALOR_CHEQUE'
      Origin = 'CHR_VALOR_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CHEQUE_ABERTOCHR_DT_EMISSAO: TDateField
      DisplayLabel = 'Emiss'#227'o'
      FieldName = 'CHR_DT_EMISSAO'
      Origin = 'CHR_DT_EMISSAO'
    end
    object fdqryLISTA_CHEQUE_ABERTOCHR_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Vencimento'
      FieldName = 'CHR_DT_VENCIMENTO'
      Origin = 'CHR_DT_VENCIMENTO'
    end
    object fdqryLISTA_CHEQUE_ABERTOCHR_VENCIMENTO_ORIGINAL: TDateField
      DisplayLabel = 'Venc.Original'
      FieldName = 'CHR_VENCIMENTO_ORIGINAL'
      Origin = 'CHR_VENCIMENTO_ORIGINAL'
    end
    object fdqryLISTA_CHEQUE_ABERTOCHR_BANCO: TStringField
      FieldName = 'CHR_BANCO'
      Origin = 'CHR_BANCO'
      Size = 10
    end
    object fdqryLISTA_CHEQUE_ABERTODIAS_ATRASO: TIntegerField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Atraso'
      FieldName = 'DIAS_ATRASO'
      Origin = 'DIAS_ATRASO'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object dsLISTA_CHEQUE_ABERTO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CHEQUE_ABERTO
    Left = 211
    Top = 283
  end
  object fdqryLISTA_CHEQUE_BAIXADO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCliente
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
      '    ((select first 1'
      '       tb_cheque_recebido_item.chri_dt_acao'
      '     from tb_cheque_recebido_item'
      '     where '
      '      (tb_cheque_recebido_item.chri_empresa = :chr_empresa)'
      '     and '
      
        '      (tb_cheque_recebido_item.chri_cheque_recebido = tb_cheque_' +
        'recebido.chr_id)'
      
        '     order by tb_cheque_recebido_item.chri_dt_acao desc, tb_cheq' +
        'ue_recebido_item.chri_sequencial desc) - tb_cheque_recebido.chr_' +
        'dt_vencimento) as dias_atraso '
      'from tb_cheque_recebido'
      'where '
      '   ('
      '      (tb_cheque_recebido.chr_empresa = :chr_empresa)'
      '    and'
      '      (tb_cheque_recebido.chr_status = '#39'BX'#39')'
      '    and'
      '      (tb_cheque_recebido.chr_cliente = :chr_cliente)'
      '   )'
      'order by tb_cheque_recebido.chr_id desc')
    Left = 371
    Top = 233
    ParamData = <
      item
        Name = 'CHR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CHR_CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CHEQUE_BAIXADOCHR_EMPRESA: TIntegerField
      FieldName = 'CHR_EMPRESA'
      Origin = 'CHR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CHEQUE_BAIXADOCHR_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CHR_ID'
      Origin = 'CHR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CHEQUE_BAIXADOCHR_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CHR_STATUS'
      Origin = 'CHR_STATUS'
      Size = 2
    end
    object fdqryLISTA_CHEQUE_BAIXADOCHR_SITUACAO: TStringField
      DisplayLabel = 'Situa'#231#227'o'
      FieldName = 'CHR_SITUACAO'
      Origin = 'CHR_SITUACAO'
      Size = 2
    end
    object fdqryLISTA_CHEQUE_BAIXADOCHR_NUMERO_CHEQUE: TStringField
      DisplayLabel = 'N'#250'mero Cheque'
      FieldName = 'CHR_NUMERO_CHEQUE'
      Origin = 'CHR_NUMERO_CHEQUE'
      Size = 15
    end
    object fdqryLISTA_CHEQUE_BAIXADOCHR_BANCO: TStringField
      FieldName = 'CHR_BANCO'
      Origin = 'CHR_BANCO'
      Size = 10
    end
    object fdqryLISTA_CHEQUE_BAIXADOCHR_NUMERO_AGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'CHR_NUMERO_AGENCIA'
      Origin = 'CHR_NUMERO_AGENCIA'
      Size = 10
    end
    object fdqryLISTA_CHEQUE_BAIXADOCHR_NUMERO_CONTA: TStringField
      DisplayLabel = 'N'#250'mero Conta'
      FieldName = 'CHR_NUMERO_CONTA'
      Origin = 'CHR_NUMERO_CONTA'
      Size = 14
    end
    object fdqryLISTA_CHEQUE_BAIXADOCHR_VALOR_CHEQUE: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'CHR_VALOR_CHEQUE'
      Origin = 'CHR_VALOR_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CHEQUE_BAIXADOCHR_DT_EMISSAO: TDateField
      DisplayLabel = 'Emiss'#227'o'
      FieldName = 'CHR_DT_EMISSAO'
      Origin = 'CHR_DT_EMISSAO'
    end
    object fdqryLISTA_CHEQUE_BAIXADOCHR_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Vencimento'
      FieldName = 'CHR_DT_VENCIMENTO'
      Origin = 'CHR_DT_VENCIMENTO'
    end
    object fdqryLISTA_CHEQUE_BAIXADOCHR_VENCIMENTO_ORIGINAL: TDateField
      DisplayLabel = 'Venc.Original'
      FieldName = 'CHR_VENCIMENTO_ORIGINAL'
      Origin = 'CHR_VENCIMENTO_ORIGINAL'
    end
    object fdqryLISTA_CHEQUE_BAIXADODIAS_ATRASO: TIntegerField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Atraso'
      FieldName = 'DIAS_ATRASO'
      Origin = 'DIAS_ATRASO'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object dsLISTA_CHEQUE_BAIXADO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CHEQUE_BAIXADO
    Left = 371
    Top = 283
  end
  object fdqryLISTA_CONTATO: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_contato.con_empresa,'
      '    tb_contato.con_id,'
      '    tb_contato.con_nome,'
      '    tb_contato.con_apelido,'
      '    tb_contato.con_cpf,'
      '    tb_contato.con_rg,'
      '    tb_contato.con_endereco,'
      '    tb_contato.con_complemento,'
      '    tb_contato.con_numero,'
      '    tb_contato.con_bairro,'
      '    tb_contato.con_cidade,'
      '    tb_contato.con_cep,'
      '    tb_contato.con_telefone,'
      '    tb_contato.con_celular,'
      '    tb_contato.con_email,'
      '    tb_contato.con_observacao,'
      '    tb_contato.con_dt_cadastro,'
      '    tb_contato.con_dt_nascimento,'
      '    tb_contato.con_status,'
      '    tb_contato.con_cargo,'
      '    tb_contato.con_cliente,'
      '    tb_contato.con_fornecedor'
      'from tb_contato'
      'where '
      '   ('
      '      (tb_contato.con_cliente = :con_cliente)'
      '       '
      '   )'
      'order by tb_contato.con_id desc')
    Left = 371
    Top = 132
    ParamData = <
      item
        Name = 'CON_CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_CONTATOCON_EMPRESA: TIntegerField
      FieldName = 'CON_EMPRESA'
      Origin = 'CON_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONTATOCON_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CON_STATUS'
      Origin = 'CON_STATUS'
      Size = 1
    end
    object fdqryLISTA_CONTATOCON_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CON_ID'
      Origin = 'CON_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONTATOCON_NOME: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'CON_NOME'
      Origin = 'CON_NOME'
      Size = 100
    end
    object fdqryLISTA_CONTATOCON_APELIDO: TStringField
      DisplayLabel = 'Apelido'
      FieldName = 'CON_APELIDO'
      Origin = 'CON_APELIDO'
      Size = 100
    end
    object fdqryLISTA_CONTATOCON_CPF: TStringField
      DisplayLabel = 'CPF'
      FieldName = 'CON_CPF'
      Origin = 'CON_CPF'
      Size = 11
    end
    object fdqryLISTA_CONTATOCON_RG: TStringField
      DisplayLabel = 'RG'
      FieldName = 'CON_RG'
      Origin = 'CON_RG'
      Size = 18
    end
    object fdqryLISTA_CONTATOCON_ENDERECO: TStringField
      FieldName = 'CON_ENDERECO'
      Origin = 'CON_ENDERECO'
      Size = 100
    end
    object fdqryLISTA_CONTATOCON_COMPLEMENTO: TStringField
      FieldName = 'CON_COMPLEMENTO'
      Origin = 'CON_COMPLEMENTO'
    end
    object fdqryLISTA_CONTATOCON_NUMERO: TStringField
      FieldName = 'CON_NUMERO'
      Origin = 'CON_NUMERO'
      Size = 10
    end
    object fdqryLISTA_CONTATOCON_BAIRRO: TStringField
      FieldName = 'CON_BAIRRO'
      Origin = 'CON_BAIRRO'
      Size = 50
    end
    object fdqryLISTA_CONTATOCON_CIDADE: TIntegerField
      FieldName = 'CON_CIDADE'
      Origin = 'CON_CIDADE'
    end
    object fdqryLISTA_CONTATOCON_CEP: TStringField
      FieldName = 'CON_CEP'
      Origin = 'CON_CEP'
      Size = 10
    end
    object fdqryLISTA_CONTATOCON_TELEFONE: TStringField
      FieldName = 'CON_TELEFONE'
      Origin = 'CON_TELEFONE'
    end
    object fdqryLISTA_CONTATOCON_CELULAR: TStringField
      FieldName = 'CON_CELULAR'
      Origin = 'CON_CELULAR'
    end
    object fdqryLISTA_CONTATOCON_EMAIL: TStringField
      FieldName = 'CON_EMAIL'
      Origin = 'CON_EMAIL'
      Size = 50
    end
    object fdqryLISTA_CONTATOCON_OBSERVACAO: TBlobField
      FieldName = 'CON_OBSERVACAO'
      Origin = 'CON_OBSERVACAO'
    end
    object fdqryLISTA_CONTATOCON_DT_CADASTRO: TDateField
      FieldName = 'CON_DT_CADASTRO'
      Origin = 'CON_DT_CADASTRO'
    end
    object fdqryLISTA_CONTATOCON_DT_NASCIMENTO: TDateField
      FieldName = 'CON_DT_NASCIMENTO'
      Origin = 'CON_DT_NASCIMENTO'
    end
    object fdqryLISTA_CONTATOCON_CARGO: TStringField
      DisplayLabel = 'Cargo'
      FieldName = 'CON_CARGO'
      Origin = 'CON_CARGO'
      Size = 50
    end
    object fdqryLISTA_CONTATOCON_CLIENTE: TIntegerField
      FieldName = 'CON_CLIENTE'
      Origin = 'CON_CLIENTE'
    end
    object fdqryLISTA_CONTATOCON_FORNECEDOR: TIntegerField
      FieldName = 'CON_FORNECEDOR'
      Origin = 'CON_FORNECEDOR'
    end
  end
  object dsLISTA_CONTATO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CONTATO
    Left = 371
    Top = 181
  end
  object fdqryRel_Cliente: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCliente
    SQL.Strings = (
      'select '
      '   tb_cliente.cli_id,'
      '   trim(tb_cliente.cli_rsocial_nome) as cli_rsocial_nome,'
      '   tb_cliente.cli_fantasia_apelido,'
      '   tb_cliente.cli_limite_credito,'
      '   case tb_cliente.cli_especial when '#39'S'#39' then '#39'SIM'#39
      '                                else '#39'NAO'#39
      '   end as cli_especial,'
      '   tb_cliente.cli_esp_percentual_desconto,'
      '   case tb_cliente.cli_status when '#39'A'#39' then '#39'ATIVO'#39
      '                              when '#39'I'#39' then '#39'INATIVO'#39
      '   end as cli_status,'
      '   tb_vendedor.vdr_fantasia_apelido,'
      '   tb_cliente.cli_endereco,'
      '   tb_cliente.cli_numero, '
      '   tb_cliente.cli_bairro,'
      '   tb_cidade.cid_nome,'
      '   tb_estado.est_sigla,'
      
        '   (coalesce(tb_cliente.cli_limite_credito, 0)) - (select coales' +
        'ce(valor_disponivel, 0) from sp_limite_disponivel(tb_cliente.cli' +
        '_empresa, tb_cliente.cli_id, current_date))as limite_utilizado,'
      '   (select first 1'
      '       tb_pedido_venda.pev_dt_emissao'
      '       from tb_pedido_venda'
      
        '       left outer join tb_natureza_operacao on (tb_pedido_venda.' +
        'pev_empresa = tb_natureza_operacao.nop_empresa) and (tb_pedido_v' +
        'enda.pev_natureza_operacao = tb_natureza_operacao.nop_id) '
      '       where (tb_pedido_venda.pev_empresa = :cli_empresa)'
      '       and  (tb_pedido_venda.pev_cliente = tb_cliente.cli_id)'
      '       and  (tb_pedido_venda.pev_status <> '#39'C'#39')'
      '       and  (tb_natureza_operacao.nop_gera_financeiro = '#39'S'#39')'
      
        '       order by tb_pedido_venda.pev_dt_emissao desc) as cli_data' +
        '_ultima_compra,'
      '   (select first 1'
      
        '       datediff(day, tb_pedido_venda.pev_dt_emissao, current_dat' +
        'e)'
      '       from tb_pedido_venda'
      
        '       left outer join tb_natureza_operacao on (tb_pedido_venda.' +
        'pev_empresa = tb_natureza_operacao.nop_empresa) and (tb_pedido_v' +
        'enda.pev_natureza_operacao = tb_natureza_operacao.nop_id) '
      '       where (tb_pedido_venda.pev_empresa = :cli_empresa)'
      '       and  (tb_pedido_venda.pev_cliente = tb_cliente.cli_id)'
      '       and  (tb_pedido_venda.pev_status <> '#39'C'#39')'
      '       and  (tb_natureza_operacao.nop_gera_financeiro = '#39'S'#39')'
      
        '       order by tb_pedido_venda.pev_dt_emissao desc) as cli_temp' +
        'o,'
      '   (select first 1'
      '       tb_pedido_venda.pev_id'
      '       from tb_pedido_venda'
      
        '       left outer join tb_natureza_operacao on (tb_pedido_venda.' +
        'pev_empresa = tb_natureza_operacao.nop_empresa) and (tb_pedido_v' +
        'enda.pev_natureza_operacao = tb_natureza_operacao.nop_id) '
      '       where (tb_pedido_venda.pev_empresa = :cli_empresa)'
      '       and  (tb_pedido_venda.pev_cliente = tb_cliente.cli_id)'
      '       and  (tb_pedido_venda.pev_status <> '#39'C'#39')'
      '       and  (tb_natureza_operacao.nop_gera_financeiro = '#39'S'#39')'
      
        '       order by tb_pedido_venda.pev_dt_emissao desc, tb_pedido_v' +
        'enda.pev_id desc) as cli_id_ultima_compra,'
      '   (select first 1'
      '       tb_pedido_venda.pev_valor_total'
      '       from tb_pedido_venda'
      
        '       left outer join tb_natureza_operacao on (tb_pedido_venda.' +
        'pev_empresa = tb_natureza_operacao.nop_empresa) and (tb_pedido_v' +
        'enda.pev_natureza_operacao = tb_natureza_operacao.nop_id) '
      '       where (tb_pedido_venda.pev_empresa = :cli_empresa)'
      '       and  (tb_pedido_venda.pev_cliente = tb_cliente.cli_id)'
      '       and  (tb_pedido_venda.pev_status <> '#39'C'#39')'
      '       and  (tb_natureza_operacao.nop_gera_financeiro = '#39'S'#39')'
      
        '       order by tb_pedido_venda.pev_dt_emissao desc, tb_pedido_v' +
        'enda.pev_id desc) as cli_valor_ultima_compra'
      'from tb_cliente'
      
        '   left outer join tb_vendedor on (tb_cliente.cli_vendedor = tb_' +
        'vendedor.vdr_id) and (tb_cliente.cli_empresa = tb_vendedor.vdr_e' +
        'mpresa)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      'where '
      '   ('
      '      (tb_cliente.cli_empresa = :cli_empresa)'
      '   )'
      '   order by trim(tb_cliente.cli_rsocial_nome)')
    Left = 533
    Top = 132
    ParamData = <
      item
        Name = 'CLI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryRel_ClienteCLI_ID: TIntegerField
      FieldName = 'CLI_ID'
      Origin = 'CLI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRel_ClienteCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRel_ClienteCLI_FANTASIA_APELIDO: TStringField
      FieldName = 'CLI_FANTASIA_APELIDO'
      Origin = 'CLI_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryRel_ClienteCLI_LIMITE_CREDITO: TBCDField
      FieldName = 'CLI_LIMITE_CREDITO'
      Origin = 'CLI_LIMITE_CREDITO'
      Precision = 18
      Size = 2
    end
    object fdqryRel_ClienteCLI_ESPECIAL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ESPECIAL'
      Origin = 'CLI_ESPECIAL'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 3
    end
    object fdqryRel_ClienteCLI_ESP_PERCENTUAL_DESCONTO: TBCDField
      FieldName = 'CLI_ESP_PERCENTUAL_DESCONTO'
      Origin = 'CLI_ESP_PERCENTUAL_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryRel_ClienteCLI_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_STATUS'
      Origin = 'CLI_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 7
    end
    object fdqryRel_ClienteVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRel_ClienteCID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryRel_ClienteEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryRel_ClienteLIMITE_UTILIZADO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'LIMITE_UTILIZADO'
      Origin = 'LIMITE_UTILIZADO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRel_ClienteCLI_DATA_ULTIMA_COMPRA: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_DATA_ULTIMA_COMPRA'
      Origin = 'CLI_DATA_ULTIMA_COMPRA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRel_ClienteCLI_TEMPO: TLargeintField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TEMPO'
      Origin = 'CLI_TEMPO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRel_ClienteCLI_ID_ULTIMA_COMPRA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ID_ULTIMA_COMPRA'
      Origin = 'CLI_ID_ULTIMA_COMPRA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRel_ClienteCLI_VALOR_ULTIMA_COMPRA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_VALOR_ULTIMA_COMPRA'
      Origin = 'CLI_VALOR_ULTIMA_COMPRA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRel_ClienteCLI_ENDERECO: TStringField
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      Size = 100
    end
    object fdqryRel_ClienteCLI_NUMERO: TStringField
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      Size = 10
    end
    object fdqryRel_ClienteCLI_BAIRRO: TStringField
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      Size = 50
    end
  end
  object frxdbdtstCliente: TfrxDBDataset
    UserName = 'frxDBCliente'
    CloseDataSource = False
    FieldAliases.Strings = (
      'CLI_ID=CLI_ID'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'CLI_FANTASIA_APELIDO=CLI_FANTASIA_APELIDO'
      'CLI_LIMITE_CREDITO=CLI_LIMITE_CREDITO'
      'CLI_ESPECIAL=CLI_ESPECIAL'
      'CLI_ESP_PERCENTUAL_DESCONTO=CLI_ESP_PERCENTUAL_DESCONTO'
      'CLI_STATUS=CLI_STATUS'
      'VDR_FANTASIA_APELIDO=VDR_FANTASIA_APELIDO'
      'CID_NOME=CID_NOME'
      'EST_SIGLA=EST_SIGLA'
      'LIMITE_UTILIZADO=LIMITE_UTILIZADO'
      'CLI_DATA_ULTIMA_COMPRA=CLI_DATA_ULTIMA_COMPRA'
      'CLI_TEMPO=CLI_TEMPO'
      'CLI_ID_ULTIMA_COMPRA=CLI_ID_ULTIMA_COMPRA'
      'CLI_VALOR_ULTIMA_COMPRA=CLI_VALOR_ULTIMA_COMPRA'
      'CLI_ENDERECO=CLI_ENDERECO'
      'CLI_NUMERO=CLI_NUMERO'
      'CLI_BAIRRO=CLI_BAIRRO')
    DataSet = fdqryRel_Cliente
    BCDToCurrency = False
    DataSetOptions = []
    Left = 533
    Top = 181
  end
  object frxrprtCliente: TfrxReport
    Version = '2022.1.3'
    ParentReport = 'Repositorio\Minas Rio\Source\View\Rel\RelatorioPadraoRetrato.fr3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42016.732355763900000000
    ReportOptions.LastChange = 42566.667425671300000000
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
      
        'procedure frxDBClienteCLI_IDOnBeforePrint(Sender: TfrxComponent)' +
        ';'
      'begin'
      ''
      '  mmCodigo.Font.Color := clBlack;'
      '  mmNome.Font.Color := clBlack;'
      '  mmCidade.Font.Color := clBlack;'
      '  mmEstado.Font.Color := clBlack;'
      '  mmLimiteCredito.Font.Color := clBlack;'
      '  mmLimiteUtilizado.Font.Color := clBlack;'
      '  mmVendedor.Font.Color := clBlack;'
      
        '  mmTempo.Font.Color := clBlack;                                ' +
        '                                                        '
      '  mmUltimaCompra.Font.Color := clBlack;'
      '  mmUltimoPedido.Font.Color := clBlack;'
      '  mmUltimoValor.Font.Color := clBlack;'
      '  mmEndereco.Font.Color := clBlack;      '
      ''
      
        '  if ((Date - <frxDBCliente."CLI_DATA_ULTIMA_COMPRA">) >= 30)  t' +
        'hen'
      '  begin'
      '    mmCodigo.Font.Color := clRed;'
      '    mmNome.Font.Color := clRed;'
      '    mmCidade.Font.Color := clRed;'
      '    mmEstado.Font.Color := clRed;'
      '    mmLimiteCredito.Font.Color := clRed;'
      '    mmLimiteUtilizado.Font.Color := clRed;'
      '    mmVendedor.Font.Color := clRed;'
      '    mmTempo.Font.Color := clRed;          '
      '    mmUltimaCompra.Font.Color := clRed;'
      '    mmUltimoPedido.Font.Color := clRed;'
      '    mmUltimoValor.Font.Color := clRed;'
      '    mmEndereco.Font.Color := clRed;        '
      '  end'
      'end;'
      ''
      'procedure PageHeader1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '    if <vImpEndereco> = '#39'N'#39' then'
      '    begin'
      '      mmEndereco.Visible := False;'
      '      MasterData1.Height := 18;'
      '    end              '
      'end;'
      '                            '
      'begin'
      ''
      'end.')
    Left = 533
    Top = 233
    Datasets = <
      item
        DataSet = frxdbdtstCliente
        DataSetName = 'frxDBCliente'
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
        Name = 'vTempoCompra'
        Value = Null
      end
      item
        Name = 'vImpEndereco'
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
    object RelClienteTempoSemComprar: TfrxReportPage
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
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 104.314960630000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        OnBeforePrint = 'PageHeader1OnBeforePrint'
        object Memo2: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 104.314960630000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 1.779530000000000000
          Top = 88.440944880000000000
          Width = 49.133850940000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 52.811070000000000000
          Top = 88.440944880000000000
          Width = 345.448828660000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Raz'#227'o Social / Nome')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 569.417750000000000000
          Top = 88.440944880000000000
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Limite Cr'#233'dito')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 684.850193540000000000
          Top = 35.692925590000000000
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
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 684.850193540000000000
          Top = 64.929146060000000000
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
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 4.456710000000001000
          Width = 672.756340000000000000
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
          Top = 38.692950000000010000
          Width = 672.756340000000000000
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
          Top = 67.708720000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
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
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 155.740260000000000000
          Top = 67.708763940000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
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
        end
        object Date: TfrxMemoView
          AllowVectorExport = True
          Left = 68.811070000000000000
          Top = 67.708763940000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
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
        end
        object Time: TfrxMemoView
          AllowVectorExport = True
          Left = 198.094620000000000000
          Top = 67.708720000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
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
        end
        object vNomeEmpresa: TfrxMemoView
          AllowVectorExport = True
          Left = 685.291590000000000000
          Top = 8.795300000000001000
          Width = 359.055350000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[vNomeEmpresa]')
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Top = 84.661417320000000000
          Width = 1046.929810000000000000
          Height = 2.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 707.291900000000000000
          Top = 87.929190000000000000
          Width = 98.267780000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Vendedor')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 268.346630000000000000
          Top = 67.031540000000010000
          Width = 94.488250000000000000
          Height = 18.897640240000000000
          Frame.Typ = []
          Memo.UTF8W = (
            'P'#225'g.: [<Page>]')
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 636.213050000000000000
          Top = 88.440944880000000000
          Width = 68.031498500000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Limite Utilizado')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 399.630180000000000000
          Top = 88.440944880000000000
          Width = 137.952746140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Cidade')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 540.386210000000000000
          Top = 88.440944880000000000
          Width = 26.456710000000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'UF')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 850.346940000000000000
          Top = 87.929190000000000000
          Width = 71.811023620000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #218'ltima Compra')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 923.598950000000000000
          Top = 87.929190000000000000
          Width = 52.913388270000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            #218'lt. Pedido')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 978.850960000000000000
          Top = 87.929190000000000000
          Width = 64.251968500000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Pedido')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 807.819420000000000000
          Top = 87.929190000000000000
          Width = 39.685039370000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Tempo')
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
        Height = 34.015757800000000000
        Top = 185.196970000000000000
        Width = 1046.929810000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstCliente
        DataSetName = 'frxDBCliente'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 34.015757800000000000
          DataSet = frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object mmCodigo: TfrxMemoView
          AllowVectorExport = True
          Left = 1.779530000000000000
          Top = 2.559059999999988000
          Width = 49.133890000000000000
          Height = 15.118110240000000000
          OnBeforePrint = 'frxDBClienteCLI_IDOnBeforePrint'
          DataField = 'CLI_ID'
          DataSet = frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBCliente."CLI_ID"]')
          ParentFont = False
        end
        object mmNome: TfrxMemoView
          AllowVectorExport = True
          Left = 52.811070000000000000
          Top = 2.559059999999988000
          Width = 345.448828660000000000
          Height = 15.118110240000000000
          DataField = 'CLI_RSOCIAL_NOME'
          DataSet = frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBCliente."CLI_RSOCIAL_NOME"]')
          ParentFont = False
        end
        object mmLimiteCredito: TfrxMemoView
          AllowVectorExport = True
          Left = 569.417806140000000000
          Top = 2.559059999999988000
          Width = 64.251953860000000000
          Height = 15.118110240000000000
          DataField = 'CLI_LIMITE_CREDITO'
          DataSet = frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBCliente."CLI_LIMITE_CREDITO"]')
          ParentFont = False
        end
        object mmVendedor: TfrxMemoView
          AllowVectorExport = True
          Left = 707.291900000000000000
          Top = 2.559059999999988000
          Width = 98.267665280000000000
          Height = 15.118110240000000000
          DataField = 'VDR_FANTASIA_APELIDO'
          DataSet = frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBCliente."VDR_FANTASIA_APELIDO"]')
          ParentFont = False
        end
        object mmCidade: TfrxMemoView
          AllowVectorExport = True
          Left = 399.630180000000000000
          Top = 2.559059999999988000
          Width = 137.952746140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[<frxDBCliente."CID_NOME">]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object mmLimiteUtilizado: TfrxMemoView
          AllowVectorExport = True
          Left = 636.213052440000000000
          Top = 2.559059999999988000
          Width = 68.031496060000000000
          Height = 15.118110240000000000
          DataField = 'LIMITE_UTILIZADO'
          DataSet = frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBCliente."LIMITE_UTILIZADO"]')
          ParentFont = False
        end
        object mmEstado: TfrxMemoView
          AllowVectorExport = True
          Left = 540.386210000000000000
          Top = 2.559059999999988000
          Width = 26.456710000000000000
          Height = 15.118110240000000000
          DataField = 'EST_SIGLA'
          DataSet = frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBCliente."EST_SIGLA"]')
          ParentFont = False
        end
        object mmUltimaCompra: TfrxMemoView
          AllowVectorExport = True
          Left = 850.346940000000000000
          Top = 2.559059999999988000
          Width = 71.811070000000000000
          Height = 15.118110240000000000
          DataField = 'CLI_DATA_ULTIMA_COMPRA'
          DataSet = frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBCliente."CLI_DATA_ULTIMA_COMPRA"]')
          ParentFont = False
        end
        object mmUltimoPedido: TfrxMemoView
          AllowVectorExport = True
          Left = 923.598918270000000000
          Top = 2.559059999999988000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          DataField = 'CLI_ID_ULTIMA_COMPRA'
          DataSet = frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBCliente."CLI_ID_ULTIMA_COMPRA"]')
          ParentFont = False
        end
        object mmUltimoValor: TfrxMemoView
          AllowVectorExport = True
          Left = 977.850960000000000000
          Top = 2.559059999999988000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          DataField = 'CLI_VALOR_ULTIMA_COMPRA'
          DataSet = frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBCliente."CLI_VALOR_ULTIMA_COMPRA"]')
          ParentFont = False
        end
        object mmTempo: TfrxMemoView
          AllowVectorExport = True
          Left = 807.819420000000000000
          Top = 2.559059999999988000
          Width = 39.685039370000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBCliente."CLI_TEMPO"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object mmEndereco: TfrxMemoView
          AllowVectorExport = True
          Left = 52.811070000000000000
          Top = 17.517315709999990000
          Width = 986.318959140000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBCliente."CLI_ENDERECO">], [<frxDBCliente."CLI_NUMERO">] /' +
              '/ [<frxDBCliente."CLI_BAIRRO">] ')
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
            end>
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897632910000000000
        Top = 279.685220000000000000
        Width = 1046.929810000000000000
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 971.339210000000100000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
        object COUNT: TfrxMemoView
          AllowVectorExport = True
          Left = 63.559060000000000000
          Top = 1.354328269999996000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[COUNT(MasterData1,2)]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 1.779530000000000000
          Top = 1.133858270000019000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Total Reg.:')
          ParentFont = False
        end
      end
    end
  end
  object fdqry1: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCliente
    SQL.Strings = (
      'select '
      '    tb_cliente.cli_id,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_endereco,'
      '   tb_cliente.cli_numero,'
      
        '    TRIM(substring(RIGHT(tb_cliente.cli_endereco,6) from positio' +
        'n('#39' '#39',RIGHT(tb_cliente.cli_endereco,6)) + 1 for char_length(RIGH' +
        'T(tb_cliente.cli_endereco,6)) ))'
      ''
      'from tb_cliente')
    Left = 533
    Top = 80
    object fdqry1CLI_ID: TIntegerField
      FieldName = 'CLI_ID'
      Origin = 'CLI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqry1CLI_RSOCIAL_NOME: TStringField
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
    object fdqry1CLI_ENDERECO: TStringField
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      Size = 100
    end
    object fdqry1TRIM: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TRIM'
      Origin = '"TRIM"'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqry1CLI_NUMERO: TStringField
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      Size = 10
    end
  end
  object fdqryEXPORTAR_CLIENTE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCliente
    SQL.Strings = (
      'select '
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
      '    tb_cliente.cli_bloqueado,'
      '    tb_cliente.cli_email,'
      '    tb_cliente.cli_contato,'
      '    tb_cliente.cli_observacao,'
      '    tb_cliente.cli_dt_cadastro,'
      '    tb_cliente.cli_dt_nascimento,'
      '    tb_cliente.cli_nacionalidade,'
      '    tb_cliente.cli_estado_civil,'
      '    tb_cliente.cli_profissao,'
      '    tb_cliente.cli_limite_credito,'
      '    tb_cliente.cli_comprador_autorizado_1,'
      '    tb_cliente.cli_comprador_autorizado_2,'
      '    tb_cliente.cli_tel_comp_autorizado_1,'
      '    tb_cliente.cli_tel_comp_autorizado_2,'
      '    tb_cliente.cli_especial,'
      '    tb_cliente.cli_esp_percentual_desconto,'
      '    tb_cliente.cli_alterar_forma_pagto,'
      '    tb_cliente.cli_ajustar,'
      '    tb_cliente.cli_ajuste,'
      '    tb_cliente.cli_regime,'
      '    tb_cliente.cli_status,'
      '    tb_cliente.cli_editado,'
      '    tb_cliente.cli_vendedor'
      'from tb_cliente'
      'where '
      '   ('
      '      (tb_cliente.cli_empresa = :cli_empresa)'
      '   and '
      '      (tb_cliente.cli_id = :cli_id)'
      '   )')
    Left = 533
    Top = 283
    ParamData = <
      item
        Name = 'CLI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CLI_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryEXPORTAR_CLIENTECLI_EMPRESA: TIntegerField
      FieldName = 'CLI_EMPRESA'
      Origin = 'CLI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryEXPORTAR_CLIENTECLI_ID: TIntegerField
      FieldName = 'CLI_ID'
      Origin = 'CLI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryEXPORTAR_CLIENTECLI_TIPO_PESSOA: TStringField
      FieldName = 'CLI_TIPO_PESSOA'
      Origin = 'CLI_TIPO_PESSOA'
      Size = 1
    end
    object fdqryEXPORTAR_CLIENTECLI_RSOCIAL_NOME: TStringField
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryEXPORTAR_CLIENTECLI_FANTASIA_APELIDO: TStringField
      FieldName = 'CLI_FANTASIA_APELIDO'
      Origin = 'CLI_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryEXPORTAR_CLIENTECLI_CNPJ_CPF: TStringField
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      Size = 14
    end
    object fdqryEXPORTAR_CLIENTECLI_IE_RG: TStringField
      FieldName = 'CLI_IE_RG'
      Origin = 'CLI_IE_RG'
      Size = 18
    end
    object fdqryEXPORTAR_CLIENTECLI_ENDERECO: TStringField
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      Size = 100
    end
    object fdqryEXPORTAR_CLIENTECLI_COMPLEMENTO: TStringField
      FieldName = 'CLI_COMPLEMENTO'
      Origin = 'CLI_COMPLEMENTO'
    end
    object fdqryEXPORTAR_CLIENTECLI_NUMERO: TStringField
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      Size = 10
    end
    object fdqryEXPORTAR_CLIENTECLI_BAIRRO: TStringField
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      Size = 50
    end
    object fdqryEXPORTAR_CLIENTECLI_CIDADE: TIntegerField
      FieldName = 'CLI_CIDADE'
      Origin = 'CLI_CIDADE'
    end
    object fdqryEXPORTAR_CLIENTECLI_CEP: TStringField
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      Size = 10
    end
    object fdqryEXPORTAR_CLIENTECLI_TELEFONE: TStringField
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
    end
    object fdqryEXPORTAR_CLIENTECLI_FAX: TStringField
      FieldName = 'CLI_FAX'
      Origin = 'CLI_FAX'
    end
    object fdqryEXPORTAR_CLIENTECLI_CELULAR: TStringField
      FieldName = 'CLI_CELULAR'
      Origin = 'CLI_CELULAR'
    end
    object fdqryEXPORTAR_CLIENTECLI_BLOQUEADO: TStringField
      FieldName = 'CLI_BLOQUEADO'
      Origin = 'CLI_BLOQUEADO'
      Size = 1
    end
    object fdqryEXPORTAR_CLIENTECLI_EMAIL: TStringField
      FieldName = 'CLI_EMAIL'
      Origin = 'CLI_EMAIL'
      Size = 50
    end
    object fdqryEXPORTAR_CLIENTECLI_CONTATO: TStringField
      FieldName = 'CLI_CONTATO'
      Origin = 'CLI_CONTATO'
      Size = 50
    end
    object fdqryEXPORTAR_CLIENTECLI_OBSERVACAO: TStringField
      FieldName = 'CLI_OBSERVACAO'
      Origin = 'CLI_OBSERVACAO'
      Size = 2000
    end
    object fdqryEXPORTAR_CLIENTECLI_DT_CADASTRO: TDateField
      FieldName = 'CLI_DT_CADASTRO'
      Origin = 'CLI_DT_CADASTRO'
    end
    object fdqryEXPORTAR_CLIENTECLI_DT_NASCIMENTO: TDateField
      FieldName = 'CLI_DT_NASCIMENTO'
      Origin = 'CLI_DT_NASCIMENTO'
    end
    object fdqryEXPORTAR_CLIENTECLI_NACIONALIDADE: TStringField
      FieldName = 'CLI_NACIONALIDADE'
      Origin = 'CLI_NACIONALIDADE'
      Size = 50
    end
    object fdqryEXPORTAR_CLIENTECLI_ESTADO_CIVIL: TStringField
      FieldName = 'CLI_ESTADO_CIVIL'
      Origin = 'CLI_ESTADO_CIVIL'
      Size = 50
    end
    object fdqryEXPORTAR_CLIENTECLI_PROFISSAO: TStringField
      FieldName = 'CLI_PROFISSAO'
      Origin = 'CLI_PROFISSAO'
      Size = 80
    end
    object fdqryEXPORTAR_CLIENTECLI_LIMITE_CREDITO: TBCDField
      FieldName = 'CLI_LIMITE_CREDITO'
      Origin = 'CLI_LIMITE_CREDITO'
      Precision = 18
      Size = 2
    end
    object fdqryEXPORTAR_CLIENTECLI_COMPRADOR_AUTORIZADO_1: TStringField
      FieldName = 'CLI_COMPRADOR_AUTORIZADO_1'
      Origin = 'CLI_COMPRADOR_AUTORIZADO_1'
      Size = 200
    end
    object fdqryEXPORTAR_CLIENTECLI_COMPRADOR_AUTORIZADO_2: TStringField
      FieldName = 'CLI_COMPRADOR_AUTORIZADO_2'
      Origin = 'CLI_COMPRADOR_AUTORIZADO_2'
      Size = 200
    end
    object fdqryEXPORTAR_CLIENTECLI_TEL_COMP_AUTORIZADO_1: TStringField
      FieldName = 'CLI_TEL_COMP_AUTORIZADO_1'
      Origin = 'CLI_TEL_COMP_AUTORIZADO_1'
      Size = 12
    end
    object fdqryEXPORTAR_CLIENTECLI_TEL_COMP_AUTORIZADO_2: TStringField
      FieldName = 'CLI_TEL_COMP_AUTORIZADO_2'
      Origin = 'CLI_TEL_COMP_AUTORIZADO_2'
      Size = 12
    end
    object fdqryEXPORTAR_CLIENTECLI_ESPECIAL: TStringField
      FieldName = 'CLI_ESPECIAL'
      Origin = 'CLI_ESPECIAL'
      Size = 1
    end
    object fdqryEXPORTAR_CLIENTECLI_ESP_PERCENTUAL_DESCONTO: TBCDField
      FieldName = 'CLI_ESP_PERCENTUAL_DESCONTO'
      Origin = 'CLI_ESP_PERCENTUAL_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryEXPORTAR_CLIENTECLI_AJUSTAR: TStringField
      FieldName = 'CLI_AJUSTAR'
      Origin = 'CLI_AJUSTAR'
      Size = 1
    end
    object fdqryEXPORTAR_CLIENTECLI_AJUSTE: TBCDField
      FieldName = 'CLI_AJUSTE'
      Origin = 'CLI_AJUSTE'
      Precision = 18
      Size = 2
    end
    object fdqryEXPORTAR_CLIENTECLI_REGIME: TStringField
      FieldName = 'CLI_REGIME'
      Origin = 'CLI_REGIME'
      Size = 1
    end
    object fdqryEXPORTAR_CLIENTECLI_STATUS: TStringField
      FieldName = 'CLI_STATUS'
      Origin = 'CLI_STATUS'
      Size = 1
    end
    object fdqryEXPORTAR_CLIENTECLI_EDITADO: TStringField
      FieldName = 'CLI_EDITADO'
      Origin = 'CLI_EDITADO'
      Size = 1
    end
    object fdqryEXPORTAR_CLIENTECLI_VENDEDOR: TIntegerField
      FieldName = 'CLI_VENDEDOR'
      Origin = 'CLI_VENDEDOR'
    end
    object fdqryEXPORTAR_CLIENTECLI_ALTERAR_FORMA_PAGTO: TStringField
      FieldName = 'CLI_ALTERAR_FORMA_PAGTO'
      Origin = 'CLI_ALTERAR_FORMA_PAGTO'
      Size = 1
    end
  end
  object fdqryRel_Cliente_Endereco: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCliente
    SQL.Strings = (
      'select '
      '    tb_cidade.cid_nome,'
      '    tb_cliente.cli_dt_cadastro,'
      '    tb_cliente.cli_id,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_fantasia_apelido,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cliente.cli_ie_rg,'
      '    tb_cliente.cli_endereco,'
      '    tb_cliente.cli_numero,'
      '    tb_cliente.cli_bairro,'
      '    tb_cliente.cli_cep,'
      '    tb_cliente.cli_telefone,'
      '    tb_cliente.cli_celular,'
      '    tb_cliente.cli_email,'
      '    tb_cliente.cli_contato,'
      '    tb_cliente.cli_observacao,'
      '    tb_cliente.cli_limite_credito,'
      '    tb_estado.est_sigla,'
      '    tb_vendedor.vdr_fantasia_apelido'
      'from tb_cliente'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_vendedor on (tb_cliente.cli_empresa = tb_v' +
        'endedor.vdr_empresa) and (tb_cliente.cli_vendedor = tb_vendedor.' +
        'vdr_id)'
      ''
      'order by tb_cliente.cli_id desc')
    Left = 533
    Top = 27
    object fdqryRel_Cliente_EnderecoCID_NOME: TStringField
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      Size = 80
    end
    object fdqryRel_Cliente_EnderecoCLI_ID: TIntegerField
      FieldName = 'CLI_ID'
      Origin = 'CLI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRel_Cliente_EnderecoCLI_RSOCIAL_NOME: TStringField
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryRel_Cliente_EnderecoCLI_FANTASIA_APELIDO: TStringField
      FieldName = 'CLI_FANTASIA_APELIDO'
      Origin = 'CLI_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryRel_Cliente_EnderecoCLI_CNPJ_CPF: TStringField
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      Size = 14
    end
    object fdqryRel_Cliente_EnderecoCLI_IE_RG: TStringField
      FieldName = 'CLI_IE_RG'
      Origin = 'CLI_IE_RG'
      Size = 18
    end
    object fdqryRel_Cliente_EnderecoCLI_ENDERECO: TStringField
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      Size = 100
    end
    object fdqryRel_Cliente_EnderecoCLI_NUMERO: TStringField
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      Size = 10
    end
    object fdqryRel_Cliente_EnderecoCLI_BAIRRO: TStringField
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      Size = 50
    end
    object fdqryRel_Cliente_EnderecoCLI_CEP: TStringField
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      Size = 10
    end
    object fdqryRel_Cliente_EnderecoCLI_TELEFONE: TStringField
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
    end
    object fdqryRel_Cliente_EnderecoCLI_CELULAR: TStringField
      FieldName = 'CLI_CELULAR'
      Origin = 'CLI_CELULAR'
    end
    object fdqryRel_Cliente_EnderecoCLI_EMAIL: TStringField
      FieldName = 'CLI_EMAIL'
      Origin = 'CLI_EMAIL'
      Size = 50
    end
    object fdqryRel_Cliente_EnderecoCLI_CONTATO: TStringField
      FieldName = 'CLI_CONTATO'
      Origin = 'CLI_CONTATO'
      Size = 50
    end
    object fdqryRel_Cliente_EnderecoCLI_OBSERVACAO: TStringField
      FieldName = 'CLI_OBSERVACAO'
      Origin = 'CLI_OBSERVACAO'
      Size = 2000
    end
    object fdqryRel_Cliente_EnderecoCLI_LIMITE_CREDITO: TBCDField
      FieldName = 'CLI_LIMITE_CREDITO'
      Origin = 'CLI_LIMITE_CREDITO'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Cliente_EnderecoEST_SIGLA: TStringField
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      Size = 2
    end
    object fdqryRel_Cliente_EnderecoVDR_FANTASIA_APELIDO: TStringField
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryRel_Cliente_EnderecoCLI_DT_CADASTRO: TDateField
      DisplayLabel = 'Dt. Cadastro'
      FieldName = 'CLI_DT_CADASTRO'
      Origin = 'CLI_DT_CADASTRO'
    end
  end
  object fdqryLISTA_REC_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCliente
    SQL.Strings = (
      'select '
      '    tb_recebimento_item.rit_empresa,'
      '    tb_recebimento_item.rit_recebimento,'
      '    tb_recebimento_item.rit_sequencial,'
      '    tb_recebimento_item.rit_acao,'
      '    tb_recebimento_item.rit_dt_acao,'
      '    tb_recebimento_item.rit_valor,'
      '    tb_recebimento_item.rit_historico,'
      '    tb_recebimento_item.rit_dt_lancamento,'
      '    tb_recebimento_item.rit_origem_movimento,'
      '    tb_recebimento_item.rit_origem_numero,'
      '    tb_recebimento_item.rit_usuario,'
      '    tb_recebimento_item.rit_especie_moeda,'
      '    tb_usuario.usu_id,'
      '    tb_usuario.usu_nome'
      'from tb_recebimento_item'
      
        '   left outer join tb_usuario on (tb_recebimento_item.rit_usuari' +
        'o = tb_usuario.usu_id)'
      
        '   left outer join tb_recebimento on (tb_recebimento_item.rit_re' +
        'cebimento = tb_recebimento.rec_id) and (tb_recebimento_item.rit_' +
        'empresa = tb_recebimento.rec_empresa)'
      'where'
      '   ('
      '      (tb_recebimento_item.rit_empresa = :rec_empresa)'
      '   and '
      
        '      ((tb_recebimento.rec_status = '#39'BX'#39') or (tb_recebimento.rec' +
        '_status = '#39'PB'#39'))'
      '   and '
      '      (tb_recebimento.rec_cliente = :rec_cliente)'
      '   )'
      
        'order by tb_recebimento.rec_id desc, tb_recebimento_item.rit_seq' +
        'uencial')
    Left = 56
    Top = 233
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REC_CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_REC_ITEMRIT_EMPRESA: TIntegerField
      FieldName = 'RIT_EMPRESA'
      Origin = 'RIT_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_REC_ITEMRIT_RECEBIMENTO: TIntegerField
      FieldName = 'RIT_RECEBIMENTO'
      Origin = 'RIT_RECEBIMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_REC_ITEMRIT_SEQUENCIAL: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'RIT_SEQUENCIAL'
      Origin = 'RIT_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_REC_ITEMRIT_ACAO: TStringField
      Alignment = taCenter
      DisplayLabel = 'A'#231#227'o'
      DisplayWidth = 10
      FieldName = 'RIT_ACAO'
      Origin = 'RIT_ACAO'
      Size = 2
    end
    object fdqryLISTA_REC_ITEMRIT_DT_ACAO: TDateField
      DisplayLabel = 'Data A'#231#227'o'
      DisplayWidth = 20
      FieldName = 'RIT_DT_ACAO'
      Origin = 'RIT_DT_ACAO'
    end
    object fdqryLISTA_REC_ITEMRIT_VALOR: TBCDField
      DisplayLabel = 'Valor'
      DisplayWidth = 20
      FieldName = 'RIT_VALOR'
      Origin = 'RIT_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_ITEMRIT_HISTORICO: TStringField
      DisplayLabel = 'Hist'#243'rico'
      FieldName = 'RIT_HISTORICO'
      Origin = 'RIT_HISTORICO'
      Size = 80
    end
    object fdqryLISTA_REC_ITEMRIT_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data Hora Lan'#231'amento'
      FieldName = 'RIT_DT_LANCAMENTO'
      Origin = 'RIT_DT_LANCAMENTO'
    end
    object fdqryLISTA_REC_ITEMRIT_ORIGEM_MOVIMENTO: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'RIT_ORIGEM_MOVIMENTO'
      Origin = 'RIT_ORIGEM_MOVIMENTO'
      Required = True
    end
    object fdqryLISTA_REC_ITEMRIT_ORIGEM_NUMERO: TIntegerField
      DisplayLabel = 'C'#243'd. Origem'
      DisplayWidth = 15
      FieldName = 'RIT_ORIGEM_NUMERO'
      Origin = 'RIT_ORIGEM_NUMERO'
      Required = True
    end
    object fdqryLISTA_REC_ITEMRIT_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      DisplayWidth = 15
      FieldName = 'RIT_USUARIO'
      Origin = 'RIT_USUARIO'
    end
    object fdqryLISTA_REC_ITEMUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_REC_ITEMUSU_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'USU_ID'
      Origin = 'USU_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_REC_ITEMRIT_ESPECIE_MOEDA: TStringField
      Alignment = taCenter
      DisplayLabel = 'Esp'#233'cie Moeda'
      DisplayWidth = 50
      FieldName = 'RIT_ESPECIE_MOEDA'
      Origin = 'RIT_ESPECIE_MOEDA'
      Size = 2
    end
  end
  object dsLISTA_REC_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_REC_ITEM
    Left = 56
    Top = 283
  end
  object fdqryImprimeItensComprasECF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCliente
    SQL.Strings = (
      'select '
      '    tb_cupom_fiscal.cfi_dt_emissao,'
      '    tb_cupom_fiscal_item.cfii_produto,'
      '    sum( tb_cupom_fiscal_item.cfii_quantidade ) as QUANTIDADE,'
      '    tb_cupom_fiscal_item.cfii_valor_unitario,'
      '    sum( tb_cupom_fiscal_item.cfii_valor_total ) as VALOR_TOTAL,'
      '    tb_produto.prd_descricao'
      'from tb_cupom_fiscal_item'
      
        '   left outer join tb_produto on (tb_cupom_fiscal_item.cfii_empr' +
        'esa = tb_produto.prd_empresa) and (tb_cupom_fiscal_item.cfii_pro' +
        'duto = tb_produto.prd_id)'
      
        '   left outer join tb_cupom_fiscal on (tb_cupom_fiscal_item.cfii' +
        '_empresa = tb_cupom_fiscal.cfi_empresa) and (tb_cupom_fiscal_ite' +
        'm.cfii_cupom_fiscal = tb_cupom_fiscal.cfi_id)'
      'where '
      '   ('
      
        '      (tb_cupom_fiscal.cfi_dt_emissao between :data_inicial and ' +
        ':data_final)'
      '   and '
      '      (tb_cupom_fiscal.cfi_situacao = '#39'F'#39')'
      '   and '
      '      (tb_cupom_fiscal.cfi_cliente = :cfi_cliente)'
      '   )'
      
        'group by tb_cupom_fiscal.cfi_dt_emissao, tb_cupom_fiscal_item.cf' +
        'ii_produto, tb_produto.prd_descricao, tb_cupom_fiscal_item.cfii_' +
        'valor_unitario'
      'order by tb_cupom_fiscal.cfi_dt_emissao')
    Left = 696
    Top = 132
    ParamData = <
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'CFI_CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryImprimeItensComprasECFCFII_PRODUTO: TIntegerField
      FieldName = 'CFII_PRODUTO'
      Origin = 'CFII_PRODUTO'
    end
    object fdqryImprimeItensComprasECFQUANTIDADE: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'QUANTIDADE'
      Origin = 'QUANTIDADE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 6
    end
    object fdqryImprimeItensComprasECFCFII_VALOR_UNITARIO: TBCDField
      FieldName = 'CFII_VALOR_UNITARIO'
      Origin = 'CFII_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryImprimeItensComprasECFVALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_TOTAL'
      Origin = 'VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprimeItensComprasECFPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryImprimeItensComprasECFCFI_DT_EMISSAO: TDateField
      FieldName = 'CFI_DT_EMISSAO'
      Origin = 'CFI_DT_EMISSAO'
    end
  end
  object fdqryImprimeItensComprasORC: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCliente
    SQL.Strings = (
      'select '
      '    tb_orcamento.orc_dt_emissao,'
      '    tb_orcamento_item.orci_produto,'
      '    sum( tb_orcamento_item.orci_quantidade ) as QUANTIDADE,'
      '    tb_orcamento_item.orci_valor_unitario,'
      '    sum( tb_orcamento_item.orci_valor_total ) as VALOR_TOTAL,'
      '    tb_produto.prd_descricao'
      'from tb_orcamento_item'
      
        '   left outer join tb_produto on (tb_orcamento_item.orci_empresa' +
        ' = tb_produto.prd_empresa) and (tb_orcamento_item.orci_produto =' +
        ' tb_produto.prd_id)'
      
        '   left outer join tb_orcamento on (tb_orcamento_item.orci_empre' +
        'sa = tb_orcamento.orc_empresa) and (tb_orcamento_item.orci_orcam' +
        'ento = tb_orcamento.orc_id)'
      'where '
      '   ('
      
        '      (tb_orcamento.orc_dt_emissao between :data_inicial and :da' +
        'ta_final)'
      '   and'
      '      (tb_orcamento.orc_status = '#39'F'#39')'
      '   and '
      '      (tb_orcamento.orc_cliente = :orc_cliente)'
      '   )'
      
        'group by tb_orcamento.orc_dt_emissao, tb_orcamento_item.orci_pro' +
        'duto, tb_produto.prd_descricao, tb_orcamento_item.orci_valor_uni' +
        'tario'
      'order by tb_orcamento.orc_dt_emissao')
    Left = 696
    Top = 181
    ParamData = <
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'ORC_CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryImprimeItensComprasORCORCI_PRODUTO: TIntegerField
      FieldName = 'ORCI_PRODUTO'
      Origin = 'ORCI_PRODUTO'
    end
    object fdqryImprimeItensComprasORCQUANTIDADE: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'QUANTIDADE'
      Origin = 'QUANTIDADE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 6
    end
    object fdqryImprimeItensComprasORCORCI_VALOR_UNITARIO: TBCDField
      FieldName = 'ORCI_VALOR_UNITARIO'
      Origin = 'ORCI_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryImprimeItensComprasORCVALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_TOTAL'
      Origin = 'VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprimeItensComprasORCPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryImprimeItensComprasORCORC_DT_EMISSAO: TDateField
      FieldName = 'ORC_DT_EMISSAO'
      Origin = 'ORC_DT_EMISSAO'
    end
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
    Left = 56
    Top = 80
  end
  object fdqryPRODUTOS_VENDIDOS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCliente
    SQL.Strings = (
      'select'
      '       sp_relatorio_produtos_vendidos.empresa as pevi_empresa,'
      '       sp_relatorio_produtos_vendidos.produto as pevi_produto,'
      
        '       sp_relatorio_produtos_vendidos.produto_descricao as prd_d' +
        'escricao,'
      
        '       sum(sp_relatorio_produtos_vendidos.custo_total) as pevi_c' +
        'usto_total,'
      
        '       sum(sp_relatorio_produtos_vendidos.quantidade) as pevi_qu' +
        'antidade,'
      
        '       sum(sp_relatorio_produtos_vendidos.venda_total) as pevi_v' +
        'alor_total,'
      '       sum(sp_relatorio_produtos_vendidos.margem) as pevi_margem'
      
        'from sp_relatorio_produtos_vendidos(:tipo, :ordem, :empresa, :gr' +
        'upo, :marca, :produto, :cliente, :vendedor, :cidade, :natop, :da' +
        'ta_inicial, :data_final)'
      'group by pevi_empresa, pevi_produto, prd_descricao'
      'order by pevi_valor_total desc')
    Left = 696
    Top = 27
    ParamData = <
      item
        Name = 'TIPO'
        DataType = ftString
        ParamType = ptInput
        Size = 10
        Value = Null
      end
      item
        Name = 'ORDEM'
        DataType = ftString
        ParamType = ptInput
        Size = 10
      end
      item
        Name = 'EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'GRUPO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'MARCA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VENDEDOR'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CIDADE'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'NATOP'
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
    object fdqryPRODUTOS_VENDIDOSPEVI_EMPRESA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_EMPRESA'
      Origin = 'PEVI_EMPRESA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryPRODUTOS_VENDIDOSPEVI_PRODUTO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Produto'
      FieldName = 'PEVI_PRODUTO'
      Origin = 'PEVI_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryPRODUTOS_VENDIDOSPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryPRODUTOS_VENDIDOSPEVI_CUSTO_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Custo Total'
      FieldName = 'PEVI_CUSTO_TOTAL'
      Origin = 'PEVI_CUSTO_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPRODUTOS_VENDIDOSPEVI_QUANTIDADE: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Quantidade'
      FieldName = 'PEVI_QUANTIDADE'
      Origin = 'PEVI_QUANTIDADE'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryPRODUTOS_VENDIDOSPEVI_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Total'
      FieldName = 'PEVI_VALOR_TOTAL'
      Origin = 'PEVI_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPRODUTOS_VENDIDOSPEVI_MARGEM: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Margem (%)'
      FieldName = 'PEVI_MARGEM'
      Origin = 'PEVI_MARGEM'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsPRODUTOS_VENDIDOS: TDataSource
    AutoEdit = False
    DataSet = fdqryPRODUTOS_VENDIDOS
    Left = 696
    Top = 80
  end
  object fdqryLISTA_PRECO_LICITACAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCliente
    SQL.Strings = (
      'select '
      '    tb_prod_preco_licitacao.prpl_empresa,'
      '    tb_prod_preco_licitacao.prpl_id,'
      '    tb_prod_preco_licitacao.prpl_produto,'
      '    tb_prod_preco_licitacao.prpl_cliente,'
      '    tb_prod_preco_licitacao.prpl_preco_venda,'
      '    tb_prod_preco_licitacao.prpl_data_inicio,'
      '    tb_prod_preco_licitacao.prpl_data_termino,'
      '    tb_produto.prd_descricao,'
      '    tb_prod_preco_licitacao.prpl_tipo_servico,'
      '    tb_tipo_servico.tps_descricao'
      'from tb_prod_preco_licitacao'
      
        '   left outer join tb_tipo_servico on (tb_prod_preco_licitacao.p' +
        'rpl_empresa = tb_tipo_servico.tps_empresa) and (tb_prod_preco_li' +
        'citacao.prpl_tipo_servico = tb_tipo_servico.tps_id)'
      
        '   left outer join tb_produto on (tb_prod_preco_licitacao.prpl_e' +
        'mpresa = tb_produto.prd_empresa) and (tb_prod_preco_licitacao.pr' +
        'pl_produto = tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_prod_preco_licitacao.prpl_empresa = :prpl_empresa)'
      '   and '
      '      (tb_prod_preco_licitacao.prpl_cliente = :prpl_cliente)'
      '   )'
      'order by tb_prod_preco_licitacao.prpl_id')
    Left = 56
    Top = 333
    ParamData = <
      item
        Name = 'PRPL_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRPL_CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PRECO_LICITACAOPRPL_EMPRESA: TIntegerField
      FieldName = 'PRPL_EMPRESA'
      Origin = 'PRPL_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRECO_LICITACAOPRPL_ID: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'PRPL_ID'
      Origin = 'PRPL_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRECO_LICITACAOPRPL_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'PRPL_PRODUTO'
      Origin = 'PRPL_PRODUTO'
      Required = True
    end
    object fdqryLISTA_PRECO_LICITACAOPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o do Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PRECO_LICITACAOPRPL_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'PRPL_CLIENTE'
      Origin = 'PRPL_CLIENTE'
      Required = True
    end
    object fdqryLISTA_PRECO_LICITACAOPRPL_PRECO_VENDA: TBCDField
      DisplayLabel = 'Pre'#231'o'
      FieldName = 'PRPL_PRECO_VENDA'
      Origin = 'PRPL_PRECO_VENDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRECO_LICITACAOPRPL_DATA_INICIO: TDateField
      DisplayLabel = 'Dt.In'#237'cio'
      FieldName = 'PRPL_DATA_INICIO'
      Origin = 'PRPL_DATA_INICIO'
    end
    object fdqryLISTA_PRECO_LICITACAOPRPL_DATA_TERMINO: TDateField
      DisplayLabel = 'Dt.T'#233'rmino'
      FieldName = 'PRPL_DATA_TERMINO'
      Origin = 'PRPL_DATA_TERMINO'
    end
    object fdqryLISTA_PRECO_LICITACAOPRPL_TIPO_SERVICO: TIntegerField
      DisplayLabel = 'Tipo Servi'#231'o'
      FieldName = 'PRPL_TIPO_SERVICO'
      Origin = 'PRPL_TIPO_SERVICO'
    end
    object fdqryLISTA_PRECO_LICITACAOTPS_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Tipo Servi'#231'o'
      FieldName = 'TPS_DESCRICAO'
      Origin = 'TPS_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object fdqryTB_PRECO_LICITACAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCliente
    SQL.Strings = (
      'select '
      '    tb_prod_preco_licitacao.prpl_empresa,'
      '    tb_prod_preco_licitacao.prpl_id,'
      '    tb_prod_preco_licitacao.prpl_produto,'
      '    tb_prod_preco_licitacao.prpl_tipo_servico,'
      '    tb_prod_preco_licitacao.prpl_cliente,'
      '    tb_prod_preco_licitacao.prpl_preco_venda,'
      '    tb_prod_preco_licitacao.prpl_data_inicio,'
      '    tb_prod_preco_licitacao.prpl_data_termino,'
      '    tb_produto.prd_descricao'
      'from tb_prod_preco_licitacao'
      
        '   left outer join tb_produto on (tb_prod_preco_licitacao.prpl_e' +
        'mpresa = tb_produto.prd_empresa) and (tb_prod_preco_licitacao.pr' +
        'pl_produto = tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_prod_preco_licitacao.prpl_empresa = :prpl_empresa)'
      '   and '
      '      (tb_prod_preco_licitacao.prpl_id = :prpl_id)'
      '   and '
      '      (tb_prod_preco_licitacao.prpl_cliente = :prpl_cliente)'
      '   )'
      'order by tb_prod_preco_licitacao.prpl_id')
    Left = 211
    Top = 333
    ParamData = <
      item
        Name = 'PRPL_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRPL_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PRPL_CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_PRECO_LICITACAOPRPL_EMPRESA: TIntegerField
      FieldName = 'PRPL_EMPRESA'
      Origin = 'PRPL_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRECO_LICITACAOPRPL_ID: TIntegerField
      FieldName = 'PRPL_ID'
      Origin = 'PRPL_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRECO_LICITACAOPRPL_PRODUTO: TIntegerField
      FieldName = 'PRPL_PRODUTO'
      Origin = 'PRPL_PRODUTO'
      Required = True
    end
    object fdqryTB_PRECO_LICITACAOPRPL_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'PRPL_CLIENTE'
      Origin = 'PRPL_CLIENTE'
      Required = True
    end
    object fdqryTB_PRECO_LICITACAOPRPL_PRECO_VENDA: TBCDField
      DisplayLabel = 'Pre'#231'o '
      FieldName = 'PRPL_PRECO_VENDA'
      Origin = 'PRPL_PRECO_VENDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRECO_LICITACAOPRPL_DATA_INICIO: TDateField
      DisplayLabel = 'Dt.In'#237'cio'
      FieldName = 'PRPL_DATA_INICIO'
      Origin = 'PRPL_DATA_INICIO'
    end
    object fdqryTB_PRECO_LICITACAOPRPL_DATA_TERMINO: TDateField
      DisplayLabel = 'Dt.T'#233'rmino'
      FieldName = 'PRPL_DATA_TERMINO'
      Origin = 'PRPL_DATA_TERMINO'
    end
    object fdqryTB_PRECO_LICITACAOPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o do Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryTB_PRECO_LICITACAOPRPL_TIPO_SERVICO: TIntegerField
      DisplayLabel = 'Tipo Servi'#231'o'
      FieldName = 'PRPL_TIPO_SERVICO'
      Origin = 'PRPL_TIPO_SERVICO'
    end
  end
  object dsLISTA_PROD_LICITACAO: TDataSource
    DataSet = fdqryLISTA_PRECO_LICITACAO
    Left = 56
    Top = 383
  end
  object dsTB_PRECO_LICITACAO: TDataSource
    DataSet = fdqryTB_PRECO_LICITACAO
    Left = 211
    Top = 383
  end
  object fdqryLISTA_CLIENTE_ALTERAR: TFDQuery
    FilterOptions = [foCaseInsensitive]
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCliente
    FetchOptions.AssignedValues = [evMode]
    SQL.Strings = (
      'select '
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
      '    tb_cidade.cid_nome,'
      '    tb_cliente.cli_cep,'
      '    tb_estado.est_sigla,'
      '    tb_cliente.cli_limite_credito,'
      '    tb_cliente.cli_status,'
      '    tb_cliente.cli_selecionado,'
      '    tb_cliente.cli_vendedor,'
      
        '    coalesce(tb_vendedor.vdr_fantasia_apelido, tb_vendedor.vdr_f' +
        'antasia_apelido) as vdr_fantasia_apelido,'
      '    tb_cliente.cli_regiao,'
      '    tb_regiao.reg_descricao,'
      '    tb_cliente.cli_grupo,'
      '    tb_cliente_grupo.clig_descricao    '
      'from tb_cliente'
      
        '   left outer join tb_vendedor on (tb_cliente.cli_vendedor = tb_' +
        'vendedor.vdr_id)'
      
        '   left outer join tb_cliente_grupo on (tb_cliente.cli_grupo = t' +
        'b_cliente_grupo.clig_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regi' +
        'ao.reg_id)'
      'order by tb_cliente.cli_rsocial_nome')
    Left = 533
    Top = 333
    object fdqryLISTA_CLIENTE_ALTERARCLI_EMPRESA: TIntegerField
      FieldName = 'CLI_EMPRESA'
      Origin = 'CLI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CLIENTE_ALTERARCLI_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CLI_ID'
      Origin = 'CLI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CLIENTE_ALTERARCLI_TIPO_PESSOA: TStringField
      DisplayLabel = 'Tipo Pessoa'
      FieldName = 'CLI_TIPO_PESSOA'
      Origin = 'CLI_TIPO_PESSOA'
      Size = 1
    end
    object fdqryLISTA_CLIENTE_ALTERARCLI_RSOCIAL_NOME: TStringField
      DisplayLabel = 'Raz'#227'o Social'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryLISTA_CLIENTE_ALTERARCLI_FANTASIA_APELIDO: TStringField
      DisplayLabel = 'Nome Fantasia'
      FieldName = 'CLI_FANTASIA_APELIDO'
      Origin = 'CLI_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryLISTA_CLIENTE_ALTERARCLI_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ/CPF'
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      Size = 14
    end
    object fdqryLISTA_CLIENTE_ALTERARCLI_IE_RG: TStringField
      DisplayLabel = 'IE/RG'
      FieldName = 'CLI_IE_RG'
      Origin = 'CLI_IE_RG'
      Size = 18
    end
    object fdqryLISTA_CLIENTE_ALTERARCLI_ENDERECO: TStringField
      DisplayLabel = 'Endere'#231'o'
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      Size = 100
    end
    object fdqryLISTA_CLIENTE_ALTERARCLI_COMPLEMENTO: TStringField
      DisplayLabel = 'Complemento'
      FieldName = 'CLI_COMPLEMENTO'
      Origin = 'CLI_COMPLEMENTO'
    end
    object fdqryLISTA_CLIENTE_ALTERARCLI_NUMERO: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      Size = 10
    end
    object fdqryLISTA_CLIENTE_ALTERARCLI_BAIRRO: TStringField
      DisplayLabel = 'Bairro'
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      Size = 50
    end
    object fdqryLISTA_CLIENTE_ALTERARCID_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cidade'
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_CLIENTE_ALTERARCLI_CEP: TStringField
      DisplayLabel = 'CEP'
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      Size = 10
    end
    object fdqryLISTA_CLIENTE_ALTERAREST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'UF'
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_CLIENTE_ALTERARCLI_LIMITE_CREDITO: TBCDField
      DisplayLabel = 'Limite Cr'#233'dito'
      FieldName = 'CLI_LIMITE_CREDITO'
      Origin = 'CLI_LIMITE_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CLIENTE_ALTERARCLI_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CLI_STATUS'
      Origin = 'CLI_STATUS'
      Size = 1
    end
    object fdqryLISTA_CLIENTE_ALTERARCLI_VENDEDOR: TIntegerField
      DisplayLabel = 'C'#243'd. Vend.'
      FieldName = 'CLI_VENDEDOR'
      Origin = 'CLI_VENDEDOR'
    end
    object fdqryLISTA_CLIENTE_ALTERARVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Vendedor'
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_CLIENTE_ALTERARCLI_REGIAO: TIntegerField
      DisplayLabel = 'C'#243'd. Regi'#227'o'
      FieldName = 'CLI_REGIAO'
      Origin = 'CLI_REGIAO'
    end
    object fdqryLISTA_CLIENTE_ALTERARREG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Regi'#227'o'
      FieldName = 'REG_DESCRICAO'
      Origin = 'REG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_CLIENTE_ALTERARCLI_GRUPO: TIntegerField
      DisplayLabel = 'C'#243'd. Grupo'
      FieldName = 'CLI_GRUPO'
      Origin = 'CLI_GRUPO'
    end
    object fdqryLISTA_CLIENTE_ALTERARCLIG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Decri'#231#227'o Grupo'
      FieldName = 'CLIG_DESCRICAO'
      Origin = 'CLIG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_CLIENTE_ALTERARCLI_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'CLI_SELECIONADO'
      Origin = 'CLI_SELECIONADO'
      Size = 1
    end
  end
  object dsLISTA_CLIENTE_ALTERAR: TDataSource
    DataSet = fdqryLISTA_CLIENTE_ALTERAR
    Left = 533
    Top = 383
  end
  object fdmtbCLIENTE_ALTERAR: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 533
    Top = 431
    object fdmtbCLIENTE_ALTERARCLI_STATUS: TStringField
      FieldName = 'CLI_STATUS'
      Size = 1
    end
    object fdmtbCLIENTE_ALTERARCLI_CIDADE: TIntegerField
      FieldName = 'CLI_CIDADE'
    end
    object fdmtbCLIENTE_ALTERARCLI_REGIAO: TIntegerField
      FieldName = 'CLI_REGIAO'
    end
    object fdmtbCLIENTE_ALTERARCLI_GRUPO: TIntegerField
      FieldName = 'CLI_GRUPO'
    end
    object fdmtbCLIENTE_ALTERARCLI_TABELA_PRECO: TIntegerField
      FieldName = 'CLI_TABELA_PRECO'
    end
    object fdmtbCLIENTE_ALTERARCLI_VENDEDOR: TIntegerField
      FieldName = 'CLI_VENDEDOR'
    end
    object fdmtbCLIENTE_ALTERARCLI_PERMITE_DESCONTO: TStringField
      FieldName = 'CLI_PERMITE_DESCONTO'
      Size = 1
    end
    object fdmtbCLIENTE_ALTERARCLI_FORMA_PGTO: TIntegerField
      FieldName = 'CLI_FORMA_PGTO'
    end
    object fdmtbCLIENTE_ALTERARCLI_FORMA_PAGTO_TABLET: TIntegerField
      FieldName = 'CLI_FORMA_PAGTO_TABLET'
    end
    object fdmtbCLIENTE_ALTERARCLI_ALTERAR_FORMA_PAGTO: TStringField
      FieldName = 'CLI_ALTERAR_FORMA_PAGTO'
      Size = 1
    end
    object fdmtbCLIENTE_ALTERARCLI_REGIME: TStringField
      FieldName = 'CLI_REGIME'
      Size = 1
    end
    object fdmtbCLIENTE_ALTERARCLI_AJUSTAR: TStringField
      FieldName = 'CLI_AJUSTAR'
      Size = 1
    end
    object fdmtbCLIENTE_ALTERARCLI_AJUSTE: TCurrencyField
      FieldName = 'CLI_AJUSTE'
    end
    object fdmtbCLIENTE_ALTERARCLI_ESPECIAL: TStringField
      FieldName = 'CLI_ESPECIAL'
      Size = 1
    end
    object fdmtbCLIENTE_ALTERARCLI_ESP_PERCENTUAL_DESCONTO: TStringField
      FieldName = 'CLI_ESP_PERCENTUAL_DESCONTO'
      Size = 1
    end
    object fdmtbCLIENTE_ALTERARCLI_BLOQUEADO: TStringField
      FieldName = 'CLI_BLOQUEADO'
      Size = 1
    end
    object fdmtbCLIENTE_ALTERARCLI_NR_PARCELAS: TIntegerField
      FieldName = 'CLI_NR_PARCELAS'
    end
    object fdmtbCLIENTE_ALTERARCLI_INTERVALO: TIntegerField
      FieldName = 'CLI_INTERVALO'
    end
    object fdmtbCLIENTE_ALTERARCLI_LIMITE_CREDITO: TCurrencyField
      FieldName = 'CLI_LIMITE_CREDITO'
    end
  end
  object dsCLIENTE_ALTERAR: TDataSource
    DataSet = fdmtbCLIENTE_ALTERAR
    Left = 533
    Top = 479
  end
  object frxItensComprados: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintMode = pmSplit
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42425.726429004600000000
    ReportOptions.LastChange = 42559.737225798610000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      ''
      'begin'
      ''
      'end.')
    Left = 878
    Top = 233
    Datasets = <
      item
        DataSet = frxdbdtstDADOS_CLIENTE
        DataSetName = 'frxDBDados_Cliente_Itens'
      end
      item
        DataSet = frxdbdtstREL_ITENS_COMPRADOS
        DataSetName = 'frxDBItensComprados'
      end>
    Variables = <
      item
        Name = ' Variaveis Externas'
        Value = Null
      end
      item
        Name = 'vEmpresa'
        Value = Null
      end
      item
        Name = 'vMostraRestante'
        Value = Null
      end
      item
        Name = 'vValorRestante'
        Value = Null
      end
      item
        Name = 'vMostraVendedor'
        Value = Null
      end
      item
        Name = 'vDadosEmpresa'
        Value = Null
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object ImpressaoTicketItensComprados: TfrxReportPage
      PaperWidth = 77.000000000000000000
      PaperHeight = 305.000000000000000000
      PaperSize = 184
      LeftMargin = 1.000000000000000000
      RightMargin = 2.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      EndlessHeight = True
      MirrorMode = []
      PrintIfEmpty = False
      ResetPageNumbers = True
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 73.700784960000000000
        Top = 18.897650000000000000
        Width = 279.685220000000000000
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Width = 270.236220470000000000
          Height = 26.456710000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmDadosEmpresa: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 27.292826190000000000
          Width = 270.236220470000000000
          Height = 45.354360000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vDadosEmpresa]')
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
        Height = 39.685029610000000000
        Top = 117.165430000000000000
        Width = 279.685220000000000000
        object Memo6: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 279.685220000000000000
          Height = 39.685029610000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Top = 17.691712860000010000
          Width = 279.685039370000000000
          Height = 3.779530000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 22.889763780000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'EMISS'#195'O: [Date] [Time]')
          ParentFont = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 1.889763779999996000
          Width = 270.236220470000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'LISTAGEM DE ITENS COMPRADOS')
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
        Height = 19.653543310000000000
        Top = 415.748300000000000000
        Width = 279.685220000000000000
        object Memo23: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 279.685220000000000000
          Height = 19.653543310000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 168.041868820000000000
          Top = 2.161002629999985000
          Width = 100.157477870000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBItensComprados."PCC_VLR_ITEM">,Itens)]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 2.161002629999985000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haBlock
          Memo.UTF8W = (
            'VALOR TOTAL:')
          ParentFont = False
        end
      end
      object ColumnHeader1: TfrxColumnHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 63.496062990000000000
        Top = 181.417440000000000000
        Width = 279.685220000000000000
        object frxDBDtsCupomCLI_RSOCIAL_NOME: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 0.619665709999992400
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              'CLIENTE: [frxDBDados_Cliente_Itens."CLI_ID"] - [frxDBDados_Clien' +
              'te_Itens."CLI_RSOCIAL_NOME"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 15.823666229999990000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDados_Cliente_Itens."CLI_ENDERECO">], [<frxDBDados_Client' +
              'e_Itens."CLI_NUMERO">]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 30.613139920000010000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDados_Cliente_Itens."CLI_BAIRRO">] - [<frxDBDados_Cliente' +
              '_Itens."CID_NOME">]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 45.455245179999990000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDados_Cliente_Itens."EST_SIGLA"] - [frxDBDados_Cliente_Ite' +
              'ns."CLI_CEP"] - TEL: [frxDBDados_Cliente_Itens."CLI_TELEFONE"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end
            item
            end>
        end
      end
      object Header1: TfrxHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 34.015748030000000000
        Top = 306.141930000000000000
        Width = 279.685220000000000000
        object Memo24: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 279.685220000000000000
          Height = 34.015748030000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 16.737541580000030000
          Width = 72.092911050000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'C'#211'DIGO')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 72.921259840000000000
          Top = 2.000699469999972000
          Width = 195.401574800000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'DESCRI'#199#195'O DO PRODUTO')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 72.921259840000000000
          Top = 16.737541580000030000
          Width = 54.803159370000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'QTDE')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 129.526315790000000000
          Top = 16.737541580000030000
          Width = 66.897635350000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'UNIT.(R$)')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 196.388276690000000000
          Top = 16.737541580000030000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'VL. ITEM(R$)')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 2.000699469999972000
          Width = 72.092911050000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'DT EMISS'#195'O')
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
        Height = 30.236220470000000000
        Top = 362.834880000000000000
        Width = 279.685220000000000000
        DataSet = frxdbdtstREL_ITENS_COMPRADOS
        DataSetName = 'frxDBItensComprados'
        RowCount = 0
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 14.670848949999990000
          Width = 72.092911050000000000
          Height = 13.606299210000000000
          DataField = 'PCC_PRODUTO'
          DataSet = frxdbdtstREL_ITENS_COMPRADOS
          DataSetName = 'frxDBItensComprados'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBItensComprados."PCC_PRODUTO"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 72.921259840000000000
          Top = 0.934006839999995000
          Width = 195.401574800000000000
          Height = 13.606299210000000000
          DataField = 'PCC_DESCRICAO'
          DataSet = frxdbdtstREL_ITENS_COMPRADOS
          DataSetName = 'frxDBItensComprados'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBItensComprados."PCC_DESCRICAO"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 72.921259840000000000
          Top = 14.670848949999990000
          Width = 54.803159370000000000
          Height = 13.606299210000000000
          DataField = 'PCC_QUANTIDADE'
          DataSet = frxdbdtstREL_ITENS_COMPRADOS
          DataSetName = 'frxDBItensComprados'
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBItensComprados."PCC_QUANTIDADE"]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 129.526315790000000000
          Top = 14.670848949999990000
          Width = 63.118105350000000000
          Height = 13.606299210000000000
          DataSet = frxdbdtstREL_ITENS_COMPRADOS
          DataSetName = 'frxDBItensComprados'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[<frxDBItensComprados."PCC_VLR_ITEM">/<frxDBItensComprados."PCC_' +
              'QUANTIDADE">]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 196.388276690000000000
          Top = 14.670848949999990000
          Width = 71.811070000000000000
          Height = 13.606299210000000000
          DataField = 'PCC_VLR_ITEM'
          DataSet = frxdbdtstREL_ITENS_COMPRADOS
          DataSetName = 'frxDBItensComprados'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBItensComprados."PCC_VLR_ITEM"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 0.934006839999995000
          Width = 72.092911050000000000
          Height = 13.606299210000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBItensComprados."PCC_DT_EMISSAO"]')
          ParentFont = False
        end
      end
    end
  end
  object frxdbdtstREL_ITENS_COMPRADOS: TfrxDBDataset
    UserName = 'frxDBItensComprados'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PCC_DT_EMISSAO=PCC_DT_EMISSAO'
      'PCC_PRODUTO=PCC_PRODUTO'
      'PCC_DESCRICAO=PCC_DESCRICAO'
      'PCC_QUANTIDADE=PCC_QUANTIDADE'
      'PCC_VLR_UNITARIO=PCC_VLR_UNITARIO'
      'PCC_VLR_ITEM=PCC_VLR_ITEM')
    DataSet = fdqryREL_ITENS_COMPRADOS
    BCDToCurrency = False
    DataSetOptions = []
    Left = 878
    Top = 181
  end
  object fdqryREL_ITENS_COMPRADOS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCliente
    SQL.Strings = (
      'select'
      '  pcc_dt_emissao,'
      '  pcc_produto,'
      '  pcc_descricao,'
      '  sum(coalesce(pcc_quantidade, 0)) as pcc_quantidade,'
      '  sum(coalesce(pcc_vlr_unitario, 0)) as pcc_vlr_unitario,'
      '  sum(coalesce(pcc_vlr_item, 0)) as pcc_vlr_item'
      
        'from sp_produto_comprado_cliente(:pEmpresa, :pDatainicial, :pDat' +
        'afinal, :pCodigo, '#39'0'#39', :pFiltrarCF, :pFiltrarOR, :pFiltrarPV)'
      'group by pcc_dt_emissao,'
      '         pcc_produto,'
      '         pcc_descricao')
    Left = 878
    Top = 80
    ParamData = <
      item
        Name = 'PEMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PDATAINICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'PDATAFINAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'PCODIGO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PFILTRARCF'
        DataType = ftString
        ParamType = ptInput
        Size = 1
      end
      item
        Name = 'PFILTRAROR'
        DataType = ftString
        ParamType = ptInput
        Size = 1
      end
      item
        Name = 'PFILTRARPV'
        DataType = ftString
        ParamType = ptInput
        Size = 1
      end>
    object fdqryREL_ITENS_COMPRADOSPCC_DT_EMISSAO: TDateField
      FieldName = 'PCC_DT_EMISSAO'
      Origin = 'PCC_DT_EMISSAO'
    end
    object fdqryREL_ITENS_COMPRADOSPCC_PRODUTO: TIntegerField
      FieldName = 'PCC_PRODUTO'
      Origin = 'PCC_PRODUTO'
    end
    object fdqryREL_ITENS_COMPRADOSPCC_DESCRICAO: TStringField
      FieldName = 'PCC_DESCRICAO'
      Origin = 'PCC_DESCRICAO'
      Size = 100
    end
    object fdqryREL_ITENS_COMPRADOSPCC_QUANTIDADE: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PCC_QUANTIDADE'
      Origin = 'PCC_QUANTIDADE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 6
    end
    object fdqryREL_ITENS_COMPRADOSPCC_VLR_UNITARIO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PCC_VLR_UNITARIO'
      Origin = 'PCC_VLR_UNITARIO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryREL_ITENS_COMPRADOSPCC_VLR_ITEM: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PCC_VLR_ITEM'
      Origin = 'PCC_VLR_ITEM'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryDADOS_CLIENTE_ITENS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCliente
    SQL.Strings = (
      'select '
      '    tb_cliente.cli_id,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cliente.cli_ie_rg,'
      '    tb_cliente.cli_endereco,'
      '    tb_cliente.cli_complemento,'
      '    tb_cliente.cli_numero,'
      '    tb_cliente.cli_bairro,'
      '    tb_cliente.cli_cidade,'
      '    tb_cliente.cli_cep,'
      '    tb_cliente.cli_telefone,'
      '    tb_estado.est_sigla,'
      '    tb_cidade.cid_nome'
      'from tb_cliente'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      'where '
      '   ('
      '      (tb_cliente.cli_empresa = :cli_empresa)'
      '   and '
      '      (tb_cliente.cli_id = :cli_id)'
      '   )')
    Left = 878
    Top = 27
    ParamData = <
      item
        Name = 'CLI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CLI_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryDADOS_CLIENTE_ITENSCLI_RSOCIAL_NOME: TStringField
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryDADOS_CLIENTE_ITENSCLI_CNPJ_CPF: TStringField
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      Size = 14
    end
    object fdqryDADOS_CLIENTE_ITENSCLI_IE_RG: TStringField
      FieldName = 'CLI_IE_RG'
      Origin = 'CLI_IE_RG'
      Size = 18
    end
    object fdqryDADOS_CLIENTE_ITENSCLI_ENDERECO: TStringField
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      Size = 100
    end
    object fdqryDADOS_CLIENTE_ITENSCLI_COMPLEMENTO: TStringField
      FieldName = 'CLI_COMPLEMENTO'
      Origin = 'CLI_COMPLEMENTO'
    end
    object fdqryDADOS_CLIENTE_ITENSCLI_NUMERO: TStringField
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      Size = 10
    end
    object fdqryDADOS_CLIENTE_ITENSCLI_BAIRRO: TStringField
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      Size = 50
    end
    object fdqryDADOS_CLIENTE_ITENSCLI_CIDADE: TIntegerField
      FieldName = 'CLI_CIDADE'
      Origin = 'CLI_CIDADE'
    end
    object fdqryDADOS_CLIENTE_ITENSCLI_CEP: TStringField
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      Size = 10
    end
    object fdqryDADOS_CLIENTE_ITENSCLI_TELEFONE: TStringField
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
    end
    object fdqryDADOS_CLIENTE_ITENSEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryDADOS_CLIENTE_ITENSCID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryDADOS_CLIENTE_ITENSCLI_ID: TIntegerField
      FieldName = 'CLI_ID'
      Origin = 'CLI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
  end
  object frxdbdtstDADOS_CLIENTE: TfrxDBDataset
    UserName = 'frxDBDados_Cliente_Itens'
    CloseDataSource = False
    FieldAliases.Strings = (
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'CLI_CNPJ_CPF=CLI_CNPJ_CPF'
      'CLI_IE_RG=CLI_IE_RG'
      'CLI_ENDERECO=CLI_ENDERECO'
      'CLI_COMPLEMENTO=CLI_COMPLEMENTO'
      'CLI_NUMERO=CLI_NUMERO'
      'CLI_BAIRRO=CLI_BAIRRO'
      'CLI_CIDADE=CLI_CIDADE'
      'CLI_CEP=CLI_CEP'
      'CLI_TELEFONE=CLI_TELEFONE'
      'EST_SIGLA=EST_SIGLA'
      'CID_NOME=CID_NOME'
      'CLI_ID=CLI_ID')
    DataSet = fdqryDADOS_CLIENTE_ITENS
    BCDToCurrency = False
    DataSetOptions = []
    Left = 878
    Top = 132
  end
  object fdqryCLIENTE_CONFIG: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCliente
    SQL.Strings = (
      'select '
      '    tb_cliente_config.clic_empresa,'
      '    tb_cliente_config.clic_tipo_impressao,'
      '    tb_cliente_config.clic_arquivo_impressao,'
      '    tb_cliente_config.clic_mostrar_preview,'
      '    tb_cliente_config.clic_mostrar_imp,'
      '    tb_cliente_config.clic_imp_cupom,'
      '    tb_cliente_config.clic_imp_orcamento,'
      '    tb_cliente_config.clic_imp_pedido_venda'
      'from tb_cliente_config'
      'where '
      '   ('
      '      (tb_cliente_config.clic_empresa = :clic_empresa)'
      '   )')
    Left = 696
    Top = 233
    ParamData = <
      item
        Name = 'CLIC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryCLIENTE_CONFIGCLIC_EMPRESA: TIntegerField
      FieldName = 'CLIC_EMPRESA'
      Origin = 'CLIC_EMPRESA'
    end
    object fdqryCLIENTE_CONFIGCLIC_TIPO_IMPRESSAO: TStringField
      FieldName = 'CLIC_TIPO_IMPRESSAO'
      Origin = 'CLIC_TIPO_IMPRESSAO'
      Size = 1
    end
    object fdqryCLIENTE_CONFIGCLIC_ARQUIVO_IMPRESSAO: TStringField
      FieldName = 'CLIC_ARQUIVO_IMPRESSAO'
      Origin = 'CLIC_ARQUIVO_IMPRESSAO'
      Size = 255
    end
    object fdqryCLIENTE_CONFIGCLIC_MOSTRAR_PREVIEW: TStringField
      FieldName = 'CLIC_MOSTRAR_PREVIEW'
      Origin = 'CLIC_MOSTRAR_PREVIEW'
      Size = 1
    end
    object fdqryCLIENTE_CONFIGCLIC_MOSTRAR_IMP: TStringField
      FieldName = 'CLIC_MOSTRAR_IMP'
      Origin = 'CLIC_MOSTRAR_IMP'
      Size = 1
    end
    object fdqryCLIENTE_CONFIGCLIC_IMP_CUPOM: TStringField
      FieldName = 'CLIC_IMP_CUPOM'
      Origin = 'CLIC_IMP_CUPOM'
      Size = 1
    end
    object fdqryCLIENTE_CONFIGCLIC_IMP_ORCAMENTO: TStringField
      FieldName = 'CLIC_IMP_ORCAMENTO'
      Origin = 'CLIC_IMP_ORCAMENTO'
      Size = 1
    end
    object fdqryCLIENTE_CONFIGCLIC_IMP_PEDIDO_VENDA: TStringField
      FieldName = 'CLIC_IMP_PEDIDO_VENDA'
      Origin = 'CLIC_IMP_PEDIDO_VENDA'
      Size = 1
    end
  end
  object dsCLIENTE_CONFIG: TDataSource
    AutoEdit = False
    DataSet = fdqryCLIENTE_CONFIG
    Left = 696
    Top = 283
  end
  object fdqryREL_POSITIVACAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCliente
    SQL.Strings = (
      'select'
      '    tb_cliente.cli_id,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_vendedor,'
      '    (select first 1'
      '         tb_pedido_venda.pev_dt_faturamento'
      '     from tb_pedido_venda'
      '     where'
      '        ('
      '           (tb_pedido_venda.pev_empresa = :cli_empresa)'
      '          and'
      '           (tb_pedido_venda.pev_status = '#39'F'#39')'
      '          and'
      '           (tb_pedido_venda.pev_cliente = tb_cliente.cli_id)'
      '          and'
      
        '           (tb_pedido_venda.pev_dt_faturamento between :DataInic' +
        'ial and :DataFinal)'
      '          and'
      '           (tb_pedido_venda.pev_id in(select '
      
        '                                            tb_pedido_venda_item' +
        '.pevi_pedido_venda'
      
        '                                        from tb_pedido_venda_ite' +
        'm'
      
        '                                           inner join tb_produto' +
        ' on (tb_pedido_venda_item.pevi_empresa = tb_produto.prd_empresa)' +
        ' and (tb_pedido_venda_item.pevi_produto = tb_produto.prd_id)'
      '                                        where '
      
        '                                              (tb_pedido_venda_i' +
        'tem.pevi_empresa = :empresa)'
      '                                           and '
      
        '                                              (tb_pedido_venda_i' +
        'tem.pevi_pedido_venda = tb_pedido_venda.pev_id)'
      '                                           and '
      
        '                                              (tb_produto.prd_gr' +
        'upo = :grupo)'
      '                                           and '
      
        '                                              (tb_produto.prd_ma' +
        'rca = :marca)'
      '                                       )'
      '           )'
      '        )'
      '        order by tb_pedido_venda.pev_dt_faturamento desc'
      '    ) as pev_ultimo_faturamento,'
      '    (select first 1'
      
        '         (coalesce(tb_pedido_venda.pev_valor_total,0) - coalesce' +
        '(tb_pedido_venda.pev_desp_acessoria,0))'
      '     from tb_pedido_venda'
      '     where'
      '        ('
      '           (tb_pedido_venda.pev_empresa = :cli_empresa)'
      '         and'
      '           (tb_pedido_venda.pev_status = '#39'F'#39')'
      '         and'
      '           (tb_pedido_venda.pev_cliente = tb_cliente.cli_id)'
      '         and'
      
        '           (tb_pedido_venda.pev_dt_faturamento between :DataInic' +
        'ial and :DataFinal)'
      '          and'
      '           (tb_pedido_venda.pev_id in(select '
      
        '                                            tb_pedido_venda_item' +
        '.pevi_pedido_venda'
      
        '                                        from tb_pedido_venda_ite' +
        'm'
      
        '                                           inner join tb_produto' +
        ' on (tb_pedido_venda_item.pevi_empresa = tb_produto.prd_empresa)' +
        ' and (tb_pedido_venda_item.pevi_produto = tb_produto.prd_id)'
      '                                        where '
      
        '                                              (tb_pedido_venda_i' +
        'tem.pevi_empresa = :empresa)'
      '                                           and '
      
        '                                              (tb_pedido_venda_i' +
        'tem.pevi_pedido_venda = tb_pedido_venda.pev_id)'
      '                                           and '
      
        '                                              (tb_produto.prd_gr' +
        'upo = :grupo)'
      '                                           and '
      
        '                                              (tb_produto.prd_ma' +
        'rca = :marca)'
      '                                       )'
      '           )'
      '        )'
      '        order by tb_pedido_venda.pev_dt_faturamento desc'
      '    ) as pev_total_ultimo_faturamento,'
      '    (select first 1'
      '         (current_date - tb_pedido_venda.pev_dt_faturamento)'
      '     from tb_pedido_venda'
      '     where'
      '        ('
      '           (tb_pedido_venda.pev_empresa = :cli_empresa)'
      '         and'
      '           (tb_pedido_venda.pev_cliente = tb_cliente.cli_id)'
      '         and'
      
        '           (tb_pedido_venda.pev_dt_faturamento between :DataInic' +
        'ial and :DataFinal)'
      '         and'
      '           (tb_pedido_venda.pev_id in(select '
      
        '                                            tb_pedido_venda_item' +
        '.pevi_pedido_venda'
      
        '                                        from tb_pedido_venda_ite' +
        'm'
      
        '                                           inner join tb_produto' +
        ' on (tb_pedido_venda_item.pevi_empresa = tb_produto.prd_empresa)' +
        ' and (tb_pedido_venda_item.pevi_produto = tb_produto.prd_id)'
      '                                        where '
      
        '                                              (tb_pedido_venda_i' +
        'tem.pevi_empresa = :empresa)'
      '                                           and '
      
        '                                              (tb_pedido_venda_i' +
        'tem.pevi_pedido_venda = tb_pedido_venda.pev_id)'
      '                                           and '
      
        '                                              (tb_produto.prd_gr' +
        'upo = :grupo)'
      '                                           and '
      
        '                                              (tb_produto.prd_ma' +
        'rca = :marca)'
      '                                       )'
      '           )'
      '        )'
      '        order by tb_pedido_venda.pev_dt_faturamento desc'
      '    ) as pev_tempo,'
      '    (select'
      
        '         round(sum(coalesce(tb_pedido_venda_item.pevi_valor_tota' +
        'l,0)), 2)'
      '     from tb_pedido_venda_item'
      
        '   inner join tb_produto on (tb_pedido_venda_item.pevi_empresa =' +
        ' tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_produto ' +
        '= tb_produto.prd_id)'
      
        '   inner join tb_pedido_venda on (tb_pedido_venda_item.pevi_empr' +
        'esa = tb_pedido_venda.pev_empresa) and (tb_pedido_venda_item.pev' +
        'i_pedido_venda = tb_pedido_venda.pev_id)'
      '   where'
      '      ('
      '          (tb_pedido_venda_item.pevi_empresa = :empresa)'
      '       and'
      '           (tb_pedido_venda.pev_cliente = tb_cliente.cli_id)'
      '         and'
      
        '           (tb_pedido_venda.pev_dt_faturamento between :DataInic' +
        'ial and :DataFinal)'
      '       and '
      '          (tb_produto.prd_grupo = :grupo)'
      '       and '
      '          (tb_produto.prd_marca = :marca)'
      '       )'
      '    ) as pev_total_faturamento,'
      '    (select'
      '            coalesce(count(ClientesAtivos.cli_id), 0)'
      '        from tb_cliente as ClientesAtivos'
      '        where '
      '           ('
      '              (ClientesAtivos.cli_empresa = :cli_empresa)'
      '           and'
      '              (ClientesAtivos.cli_status = '#39'A'#39')'
      '           and '
      '              ('
      
        '                 ((:pQuebra = '#39'C'#39') and (ClientesAtivos.cli_cidad' +
        'e = tb_cliente.cli_cidade))'
      '              or '
      
        '                 ((:pQuebra = '#39'V'#39') and (ClientesAtivos.cli_vende' +
        'dor = tb_cliente.cli_vendedor))'
      '              or '
      
        '                 ((:pQuebra = '#39'R'#39') and (ClientesAtivos.cli_regia' +
        'o = tb_cliente.cli_regiao))'
      '              )'
      '           )'
      '     ) as Clientes_Ativos,'
      '    (case :pQuebra when '#39'C'#39' then '#39'Cidade'#39
      '                   when '#39'R'#39' then '#39'Regi'#227'o'#39
      '                   when '#39'V'#39' then '#39'Vendedor'#39
      '    end) as pev_quebra,'
      
        '    (case :pQuebra when '#39'C'#39' then coalesce(tb_cidade.cid_nome, '#39'N' +
        'AO INFORMADA'#39')'
      
        '                   when '#39'R'#39' then coalesce(tb_regiao.reg_descrica' +
        'o, '#39'NAO INFORMADA'#39')'
      
        '                   when '#39'V'#39' then coalesce(tb_vendedor.vdr_fantas' +
        'ia_apelido, '#39'NAO INFORMADO'#39')'
      '    end) as desc_quebra,'
      '    (case :pQuebra when '#39'C'#39' then coalesce(tb_cidade.cid_id, 0)'
      '                   when '#39'R'#39' then coalesce(tb_regiao.reg_id, 0)'
      '                   when '#39'V'#39' then coalesce(tb_vendedor.vdr_id, 0)'
      '    end) as cod_quebra'
      'from tb_cliente'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regi' +
        'ao.reg_id)'
      
        '   left outer join tb_vendedor on (tb_cliente.cli_empresa = tb_v' +
        'endedor.vdr_empresa) and (tb_cliente.cli_vendedor = tb_vendedor.' +
        'vdr_id)'
      'where '
      '   ('
      '      (tb_cliente.cli_empresa = :cli_empresa)'
      '    and'
      '      (select first 1'
      '           coalesce(tb_pedido_venda.pev_valor_total, 0)'
      '       from tb_pedido_venda'
      '       where'
      '          ('
      '             (tb_pedido_venda.pev_empresa = :cli_empresa)'
      '           and'
      '           (tb_pedido_venda.pev_status = '#39'F'#39')'
      '           and'
      '             (tb_pedido_venda.pev_cliente = tb_cliente.cli_id)'
      '           and'
      
        '             (tb_pedido_venda.pev_dt_faturamento between :DataIn' +
        'icial and :DataFinal)'
      '           and'
      '             (tb_pedido_venda.pev_id in(select'
      
        '                                            tb_pedido_venda_item' +
        '.pevi_pedido_venda'
      
        '                                        from tb_pedido_venda_ite' +
        'm'
      
        '                                           inner join tb_produto' +
        ' on (tb_pedido_venda_item.pevi_empresa = tb_produto.prd_empresa)' +
        ' and (tb_pedido_venda_item.pevi_produto = tb_produto.prd_id)'
      '                                        where '
      
        '                                              (tb_pedido_venda_i' +
        'tem.pevi_empresa = :empresa)'
      '                                           and '
      
        '                                              (tb_pedido_venda_i' +
        'tem.pevi_pedido_venda = tb_pedido_venda.pev_id)'
      '                                           and '
      
        '                                              (tb_produto.prd_gr' +
        'upo = :grupo)'
      '                                           and '
      
        '                                              (tb_produto.prd_ma' +
        'rca = :marca)'
      '                                       )'
      '             )'
      '          )'
      '          order by tb_pedido_venda.pev_dt_faturamento desc'
      '      ) > 0'
      '   )'
      'order by desc_quebra')
    Left = 878
    Top = 283
    ParamData = <
      item
        Name = 'CLI_EMPRESA'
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
        Name = 'EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'GRUPO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'MARCA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PQUEBRA'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 1
      end>
    object fdqryREL_POSITIVACAOCLI_ID: TIntegerField
      FieldName = 'CLI_ID'
      Origin = 'CLI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_POSITIVACAOCLI_RSOCIAL_NOME: TStringField
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryREL_POSITIVACAOCLI_VENDEDOR: TIntegerField
      FieldName = 'CLI_VENDEDOR'
      Origin = 'CLI_VENDEDOR'
    end
    object fdqryREL_POSITIVACAOPEV_ULTIMO_FATURAMENTO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_ULTIMO_FATURAMENTO'
      Origin = 'PEV_ULTIMO_FATURAMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_POSITIVACAOPEV_TOTAL_ULTIMO_FATURAMENTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_TOTAL_ULTIMO_FATURAMENTO'
      Origin = 'PEV_TOTAL_ULTIMO_FATURAMENTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_POSITIVACAOPEV_TEMPO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_TEMPO'
      Origin = 'PEV_TEMPO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_POSITIVACAOPEV_TOTAL_FATURAMENTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_TOTAL_FATURAMENTO'
      Origin = 'PEV_TOTAL_FATURAMENTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryREL_POSITIVACAOPEV_QUEBRA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_QUEBRA'
      Origin = 'PEV_QUEBRA'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_POSITIVACAOCLIENTES_ATIVOS: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLIENTES_ATIVOS'
      Origin = 'CLIENTES_ATIVOS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_POSITIVACAODESC_QUEBRA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DESC_QUEBRA'
      Origin = 'DESC_QUEBRA'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_POSITIVACAOCOD_QUEBRA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'COD_QUEBRA'
      Origin = 'COD_QUEBRA'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object fdqryREL_POSITIVACAO_SINTETICO: TFDQuery
    OnCalcFields = fdqryREL_POSITIVACAO_SINTETICOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCliente
    SQL.Strings = (
      'select '
      
        '    (case :pQuebra when '#39'C'#39' then coalesce(tb_cliente.cli_cidade,' +
        ' 0)'
      
        '                   when '#39'R'#39' then coalesce(tb_cliente.cli_regiao,' +
        ' 0)'
      
        '                   when '#39'V'#39' then coalesce(tb_pedido_venda.pev_ve' +
        'ndedor, 0)'
      '    end) as cod_quebra,'
      
        '    (case :pQuebra when '#39'C'#39' then coalesce(tb_cidade.cid_nome, '#39'N' +
        'AO INFORMADA'#39')'
      
        '                   when '#39'R'#39' then coalesce(tb_regiao.reg_descrica' +
        'o, '#39'NAO INFORMADA'#39')'
      
        '                   when '#39'V'#39' then coalesce(tb_vendedor.vdr_fantas' +
        'ia_apelido, '#39'NAO INFORMADO'#39')'
      '    end) as desc_quebra,'
      '    (case :pQuebra when '#39'C'#39' then '#39'Cidade'#39
      '                   when '#39'R'#39' then '#39'Regi'#227'o'#39
      '                   when '#39'V'#39' then '#39'Vendedor'#39
      '    end) as pev_quebra,'
      
        '    count (distinct tb_pedido_venda.pev_cliente) as clientes_ate' +
        'ndidos,'
      
        '    round(sum(coalesce(tb_pedido_venda_item.pevi_valor_total, 0)' +
        '), 2) as valor_total'
      'from tb_pedido_venda_item'
      
        '   inner join tb_pedido_venda on (tb_pedido_venda_item.pevi_empr' +
        'esa = tb_pedido_venda.pev_empresa) and (tb_pedido_venda_item.pev' +
        'i_pedido_venda = tb_pedido_venda.pev_id)'
      
        '   inner join tb_cliente on (tb_pedido_venda.pev_empresa = tb_cl' +
        'iente.cli_empresa) and (tb_pedido_venda.pev_cliente = tb_cliente' +
        '.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regi' +
        'ao.reg_id)'
      
        '   left outer join tb_vendedor on (tb_pedido_venda.pev_empresa =' +
        ' tb_vendedor.vdr_empresa) and (tb_pedido_venda.pev_vendedor = tb' +
        '_vendedor.vdr_id)'
      
        '   inner join tb_produto on (tb_pedido_venda_item.pevi_empresa =' +
        ' tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_produto ' +
        '= tb_produto.prd_id)'
      'where'
      '   (tb_pedido_venda.pev_empresa = :empresa)'
      ' and'
      '   (tb_pedido_venda.pev_status = '#39'F'#39')'
      ' and'
      
        '   (tb_pedido_venda.pev_dt_faturamento between :dt_inicial and :' +
        'dt_final)'
      'group by cod_quebra, desc_quebra, pev_quebra'
      'order by desc_quebra')
    Left = 878
    Top = 333
    ParamData = <
      item
        Name = 'PQUEBRA'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 1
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
    object fdqryREL_POSITIVACAO_SINTETICOCOD_QUEBRA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'COD_QUEBRA'
      Origin = 'COD_QUEBRA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_POSITIVACAO_SINTETICODESC_QUEBRA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DESC_QUEBRA'
      Origin = 'DESC_QUEBRA'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_POSITIVACAO_SINTETICOPEV_QUEBRA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_QUEBRA'
      Origin = 'PEV_QUEBRA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 8
    end
    object fdqryREL_POSITIVACAO_SINTETICOCLIENTES_ATENDIDOS: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLIENTES_ATENDIDOS'
      Origin = 'CLIENTES_ATENDIDOS'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryREL_POSITIVACAO_SINTETICOVALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_TOTAL'
      Origin = 'VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryREL_POSITIVACAO_SINTETICOFC_CLIETES_ATIVOS: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'FC_CLIETES_ATIVOS'
    end
    object fdqryREL_POSITIVACAO_SINTETICOFC_PORC_ATENDIMENTO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_PORC_ATENDIMENTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
  end
  object frxdbdtstREL_POSITIVACAO_SINTETICO: TfrxDBDataset
    UserName = 'frxDBPOSITIVACAO_SINTETICO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'COD_QUEBRA=COD_QUEBRA'
      'DESC_QUEBRA=DESC_QUEBRA'
      'PEV_QUEBRA=PEV_QUEBRA'
      'CLIENTES_ATENDIDOS=CLIENTES_ATENDIDOS'
      'VALOR_TOTAL=VALOR_TOTAL'
      'FC_CLIETES_ATIVOS=FC_CLIETES_ATIVOS'
      'FC_PORC_ATENDIMENTO=FC_PORC_ATENDIMENTO')
    DataSet = fdqryREL_POSITIVACAO_SINTETICO
    BCDToCurrency = False
    DataSetOptions = []
    Left = 878
    Top = 431
  end
  object frxdbdtstREL_POSITIVACAO: TfrxDBDataset
    UserName = 'frxDBPOSITIVACAO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'CLI_ID=CLI_ID'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'CLI_VENDEDOR=CLI_VENDEDOR'
      'PEV_ULTIMO_FATURAMENTO=PEV_ULTIMO_FATURAMENTO'
      'PEV_TOTAL_ULTIMO_FATURAMENTO=PEV_TOTAL_ULTIMO_FATURAMENTO'
      'PEV_TEMPO=PEV_TEMPO'
      'PEV_TOTAL_FATURAMENTO=PEV_TOTAL_FATURAMENTO'
      'PEV_QUEBRA=PEV_QUEBRA'
      'CLIENTES_ATIVOS=CLIENTES_ATIVOS'
      'DESC_QUEBRA=DESC_QUEBRA'
      'COD_QUEBRA=COD_QUEBRA')
    DataSet = fdqryREL_POSITIVACAO
    BCDToCurrency = False
    DataSetOptions = []
    Left = 878
    Top = 383
  end
  object frxREL_POSITIVACAO: TfrxReport
    Version = '2022.1.3'
    ParentReport = 'Repositorio\Minas Rio\Source\View\Rel\RelatorioPadraoRetrato.fr3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42016.732355763900000000
    ReportOptions.LastChange = 42615.566680057870000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'var'
      '  x: integer;'
      
        '  vPorcentagem: Currency;                                       ' +
        '      '
      ''
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;  '
      'end;'
      ''
      'procedure GroupFooter1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  x := x + <frxDBPOSITIVACAO_SINTETICO."FC_CLIETES_ATIVOS">;'
      'end;'
      ''
      
        'procedure Footer1OnBeforePrint(Sender: TfrxComponent);          ' +
        '  '
      'begin                                             '
      '                                               '
      'end;'
      ''
      
        'procedure RelClientePositivacaoOnBeforePrint(Sender: TfrxCompone' +
        'nt);'
      'begin'
      '                                       '
      'end;'
      ''
      'procedure PageHeader1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '                      '
      'end;'
      '  '
      ''
      'procedure GroupHeader1OnBeforePrint(Sender: TfrxComponent);'
      'begin                           '
      '  MasterData1.Visible := True;                                 '
      'end;'
      ''
      'procedure PageFooter1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '     '
      'end;'
      ''
      'procedure MasterData1OnAfterPrint(Sender: TfrxComponent);'
      'begin'
      '  if <vMostrarClientes> = '#39'N'#39' then'
      '    MasterData1.Visible := False;          '
      'end;'
      ''
      'procedure Memo14OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  Memo14.Text := <frxDBPOSITIVACAO_SINTETICO."PEV_QUEBRA">;     ' +
        '                                       '
      'end;'
      ''
      'begin'
      '  x :=0;'
      '  vPorcentagem :=0;                                       '
      ''
      'end.')
    Left = 878
    Top = 531
    Datasets = <
      item
        DataSet = frxdbdtstREL_POSITIVACAO_SINTETICO
        DataSetName = 'frxDBPOSITIVACAO_SINTETICO'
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
        Name = 'vSituacao'
        Value = Null
      end
      item
        Name = 'vDescPeriodo'
        Value = Null
      end
      item
        Name = 'vMostrarClientes'
        Value = Null
      end
      item
        Name = ' Variav'#233'is Internas'
        Value = Null
      end
      item
        Name = 'vAtendimento'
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
    object RelClientePositivacao: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      OnBeforePrint = 'PageHeader1OnBeforePrint'
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897637800000000000
        Top = 192.756030000000000000
        Width = 755.906000000000000000
        OnAfterPrint = 'MasterData1OnAfterPrint'
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstREL_POSITIVACAO_SINTETICO
        DataSetName = 'frxDBPOSITIVACAO_SINTETICO'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          LineSpacing = 3.000000000000000000
          ParentFont = False
        end
        object frxDBClienteCLI_ID: TfrxMemoView
          AllowVectorExport = True
          Left = 2.731910950000000000
          Top = 1.889763780000010000
          Width = 49.133850940000000000
          Height = 15.118110240000000000
          DataField = 'COD_QUEBRA'
          DataSet = frxdbdtstREL_POSITIVACAO_SINTETICO
          DataSetName = 'frxDBPOSITIVACAO_SINTETICO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBPOSITIVACAO_SINTETICO."COD_QUEBRA"]')
          ParentFont = False
        end
        object frxDBClienteCLI_RSOCIAL_NOME: TfrxMemoView
          AllowVectorExport = True
          Left = 54.385454260000000000
          Top = 1.889763780000010000
          Width = 434.473408100000000000
          Height = 15.118110240000000000
          DataField = 'DESC_QUEBRA'
          DataSet = frxdbdtstREL_POSITIVACAO_SINTETICO
          DataSetName = 'frxDBPOSITIVACAO_SINTETICO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBPOSITIVACAO_SINTETICO."DESC_QUEBRA"]')
          ParentFont = False
        end
        object frxDBClienteCLI_FANTASIA_APELIDO: TfrxMemoView
          AllowVectorExport = True
          Left = 567.017625240000000000
          Top = 1.889763780000010000
          Width = 63.914657140000000000
          Height = 15.118110240000000000
          DataField = 'CLIENTES_ATENDIDOS'
          DataSet = frxdbdtstREL_POSITIVACAO_SINTETICO
          DataSetName = 'frxDBPOSITIVACAO_SINTETICO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBPOSITIVACAO_SINTETICO."CLIENTES_ATENDIDOS"]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 675.370130950000000000
          Top = 1.889763780000010000
          Width = 79.032777140000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_POSITIVACAO_SINTETICO
          DataSetName = 'frxDBPOSITIVACAO_SINTETICO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBPOSITIVACAO_SINTETICO."VALOR_TOTAL"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 493.803030950000000000
          Top = 1.889763780000010000
          Width = 71.473717140000000000
          Height = 15.118110240000000000
          DataField = 'FC_CLIETES_ATIVOS'
          DataSet = frxdbdtstREL_POSITIVACAO_SINTETICO
          DataSetName = 'frxDBPOSITIVACAO_SINTETICO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBPOSITIVACAO_SINTETICO."FC_CLIETES_ATIVOS"]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 634.401980000000000000
          Top = 1.779529999999994000
          Width = 37.457947140000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_POSITIVACAO_SINTETICO
          DataSetName = 'frxDBPOSITIVACAO_SINTETICO'
          DisplayFormat.FormatStr = '%2.2F'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBPOSITIVACAO_SINTETICO."FC_PORC_ATENDIMENTO"]')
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
        Height = 18.897632910000000000
        Top = 317.480520000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'PageFooter1OnBeforePrint'
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 1.889763780000010000
          Width = 419.527830000000000000
          Height = 15.118120000000000000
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
          Left = 680.315400000000000000
          Top = 1.889763780000010000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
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
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 114.897654880000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'PageHeader1OnBeforePrint'
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Width = 374.173470000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Listagem Positiva'#231#227'o de Clientes')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 30.236240000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescPeriodo]')
          ParentFont = False
          WordWrap = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 73.252010000000000000
          Width = 147.401670000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: [Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 155.740260000000000000
          Top = 73.252053940000000000
          Width = 124.724490000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: [Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 391.850650000000000000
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
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 51.133889999999990000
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
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 1.779530000000000000
          Top = 94.488188976378000000
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 2.731910950000000000
          Top = 95.874145120000000000
          Width = 49.133850940000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 54.385454260000000000
          Top = 95.874145120000000000
          Width = 434.473408100000000000
          Height = 15.118110240000000000
          OnBeforePrint = 'Memo14OnBeforePrint'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Cidade')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 493.803030950000000000
          Top = 95.874145120000000000
          Width = 71.473717140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Clientes Ativos')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 675.370130950000000000
          Top = 95.874145120000000000
          Width = 79.032777139999990000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Faturado')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 567.017625240000000000
          Top = 95.874145120000000000
          Width = 63.914657140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Atendidos')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 634.401980000000000000
          Top = 95.874145120000000000
          Width = 37.457947140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '(%)')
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
        Top = 234.330860000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'Footer1OnBeforePrint'
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 77.842610000000000000
          Top = 2.000000000000000000
          Width = 90.371367140000000000
          Height = 15.118110240000000000
          OnBeforePrint = 'Memo17OnBeforePrint'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Clientes Ativos:')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 249.819110000000000000
          Top = 2.000000000000000000
          Width = 275.568337140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            
              'Clientes Atendidos: [SUM(<frxDBPOSITIVACAO_SINTETICO."CLIENTES_A' +
              'TENDIDOS">,MasterData1)] ([SUM(<frxDBPOSITIVACAO_SINTETICO."CLIE' +
              'NTES_ATENDIDOS">,MasterData1) * 100 / SUM(<frxDBPOSITIVACAO_SINT' +
              'ETICO."FC_CLIETES_ATIVOS">,MasterData1)]%) ')
          ParentFont = False
          Formats = <
            item
            end
            item
              FormatStr = '%2.2f'
              Kind = fkNumeric
            end>
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 2.000000000000000000
          Width = 71.473717140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 530.047620000000000000
          Top = 2.000000000000000000
          Width = 109.269017140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Faturado:')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 644.858690000000000000
          Top = 2.000000000000000000
          Width = 109.269017140000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBPOSITIVACAO_SINTETICO."VALOR_TOTAL">,MasterData1)]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 172.858380000000000000
          Top = 2.000000000000000000
          Width = 63.914657140000000000
          Height = 15.118110240000000000
          OnBeforePrint = 'Memo17OnBeforePrint'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[SUM(<frxDBPOSITIVACAO_SINTETICO."FC_CLIETES_ATIVOS">,MasterData' +
              '1)]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 1.889778425196852000
          Width = 755.906000000000000000
          Height = 20.787401574803150000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
      end
    end
  end
  object frxrprtREL_POSITIVACAO_ANALITICO: TfrxReport
    Version = '2022.1.3'
    ParentReport = 'Repositorio\Minas Rio\Source\View\Rel\RelatorioPadraoRetrato.fr3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42016.732355763900000000
    ReportOptions.LastChange = 42615.584697268520000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'var'
      '  x: integer;'
      
        '  vPorcentagem: Currency;                                       ' +
        '      '
      ''
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;  '
      'end;'
      ''
      'procedure GroupFooter1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  x := x + <frxDBPOSITIVACAO."CLIENTES_ATIVOS">;'
      'end;'
      ''
      
        'procedure Footer1OnBeforePrint(Sender: TfrxComponent);          ' +
        '  '
      'begin'
      '  Memo17.Text := '#39'Clientes Ativos:    '#39' +  IntToStr(x);'
      '  vPorcentagem := COUNT(MasterData1) * 100 / x;   '
      'end;'
      ''
      
        'procedure RelClientePositivacaoOnBeforePrint(Sender: TfrxCompone' +
        'nt);'
      'begin'
      '                                       '
      'end;'
      ''
      'procedure PageHeader1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '               '
      'end;'
      ''
      
        'procedure RelClientePositivacaoOnAfterPrint(Sender: TfrxComponen' +
        't);'
      'begin'
      '                             '
      'end;'
      ''
      'procedure GroupHeader1OnBeforePrint(Sender: TfrxComponent);'
      
        'begin                                                           ' +
        '   '
      'end;'
      ''
      'procedure PageFooter1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '     '
      'end;'
      ''
      'procedure MasterData1OnAfterPrint(Sender: TfrxComponent);'
      'begin                                      '
      'end;'
      ''
      'begin'
      '  x :=0;'
      '  vPorcentagem :=0;                                       '
      ''
      'end.')
    Left = 878
    Top = 479
    Datasets = <
      item
        DataSet = frxdbdtstREL_POSITIVACAO
        DataSetName = 'frxDBPOSITIVACAO'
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
        Name = 'vSituacao'
        Value = Null
      end
      item
        Name = 'vDescPeriodo'
        Value = Null
      end
      item
        Name = 'vMostrarClientes'
        Value = Null
      end
      item
        Name = ' Variav'#233'is Internas'
        Value = Null
      end
      item
        Name = 'vQtdeClientesAtivo'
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
    object RelClientePositivacao: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      OnAfterPrint = 'RelClientePositivacaoOnAfterPrint'
      OnBeforePrint = 'RelClientePositivacaoOnBeforePrint'
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897637800000000000
        Top = 238.110390000000000000
        Width = 755.906000000000000000
        OnAfterPrint = 'MasterData1OnAfterPrint'
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstREL_POSITIVACAO
        DataSetName = 'frxDBPOSITIVACAO'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          ParentFont = False
        end
        object frxDBClienteCLI_ID: TfrxMemoView
          AllowVectorExport = True
          Left = 0.952380950000000000
          Top = 2.779530000000000000
          Width = 49.133850940000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBPOSITIVACAO."CLI_ID"]')
          ParentFont = False
        end
        object frxDBClienteCLI_RSOCIAL_NOME: TfrxMemoView
          AllowVectorExport = True
          Left = 52.605924260000000000
          Top = 2.779530000000000000
          Width = 419.355288100000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBPOSITIVACAO."CLI_RSOCIAL_NOME"]')
          ParentFont = False
        end
        object frxDBClienteCLI_FANTASIA_APELIDO: TfrxMemoView
          AllowVectorExport = True
          Left = 475.023500950000000000
          Top = 2.779530000000000000
          Width = 63.914657140000000000
          Height = 15.118110240000000000
          DataField = 'PEV_ULTIMO_FATURAMENTO'
          DataSet = frxdbdtstREL_POSITIVACAO
          DataSetName = 'frxDBPOSITIVACAO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBPOSITIVACAO."PEV_ULTIMO_FATURAMENTO"]')
          ParentFont = False
        end
        object frxDBClienteCLI_LIMITE_CREDITO: TfrxMemoView
          AllowVectorExport = True
          Left = 673.094930000000000000
          Top = 2.779530000000000000
          Width = 82.812307140000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_POSITIVACAO
          DataSetName = 'frxDBPOSITIVACAO'
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBPOSITIVACAO."PEV_TOTAL_FATURAMENTO"]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 541.238095240000000000
          Top = 2.779530000000000000
          Width = 82.812307140000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_POSITIVACAO
          DataSetName = 'frxDBPOSITIVACAO'
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBPOSITIVACAO."PEV_TOTAL_ULTIMO_FATURAMENTO"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 626.142857140000000000
          Top = 2.779530000000000000
          Width = 45.017007140000000000
          Height = 15.118110240000000000
          DataField = 'PEV_TEMPO'
          DataSet = frxdbdtstREL_POSITIVACAO
          DataSetName = 'frxDBPOSITIVACAO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBPOSITIVACAO."PEV_TEMPO"]')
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
        Height = 18.897632910000000000
        Top = 408.189240000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'PageFooter1OnBeforePrint'
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 1.889763780000010000
          Width = 419.527830000000000000
          Height = 15.118120000000000000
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
          Left = 680.315400000000000000
          Top = 1.889763780000010000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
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
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 192.756030000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'GroupHeader1OnBeforePrint'
        Condition = 'frxDBPOSITIVACAO."COD_QUEBRA"'
        object frxDBPOSITIVACAOPEV_QUEBRA: TfrxMemoView
          AllowVectorExport = True
          Left = 6.666666670000000000
          Top = 1.319727620000000000
          Width = 589.606680000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_POSITIVACAO
          DataSetName = 'frxDBPOSITIVACAO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBPOSITIVACAO."PEV_QUEBRA"]: [frxDBPOSITIVACAO."COD_QUEBRA"]' +
              ' - [frxDBPOSITIVACAO."DESC_QUEBRA"]')
          ParentFont = False
          Formats = <
            item
            end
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
        Height = 22.677180000000000000
        Top = 279.685220000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'GroupFooter1OnBeforePrint'
        object Memo2: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 251.598640000000000000
          Top = 2.000000000000000000
          Width = 275.568337140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            
              'Clientes [vSituacao]:     [COUNT(MasterData1)]    ([<COUNT(Maste' +
              'rData1)> * 100 / <frxDBPOSITIVACAO."CLIENTES_ATIVOS">]%)')
          ParentFont = False
          Formats = <
            item
            end
            item
            end
            item
              FormatStr = '%2.2f'
              Kind = fkNumeric
            end>
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 531.827150000000000000
          Top = 2.000000000000000000
          Width = 109.269017140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total [frxDBPOSITIVACAO."PEV_QUEBRA"] :')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 650.417750000000000000
          Top = 2.000000000000000000
          Width = 105.489487140000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            ' [SUM(<frxDBPOSITIVACAO."PEV_TOTAL_FATURAMENTO">,MasterData1)]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 77.779530000000000000
          Top = 2.779529999999966000
          Width = 162.182437140000000000
          Height = 15.118110240000000000
          OnBeforePrint = 'Memo3OnBeforePrint'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Clientes Ativos:     [frxDBPOSITIVACAO."CLIENTES_ATIVOS"]')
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
        Top = 325.039580000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'Footer1OnBeforePrint'
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 79.622140000000000000
          Top = 2.000000000000000000
          Width = 162.182437140000000000
          Height = 15.118110240000000000
          OnBeforePrint = 'Memo17OnBeforePrint'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Clientes Ativos:')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 251.598640000000000000
          Top = 2.000000000000000000
          Width = 275.568337140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Clientes [vSituacao]:     [COUNT(MasterData1)] ([vPorcentagem]%)')
          ParentFont = False
          Formats = <
            item
            end
            item
            end
            item
              FormatStr = '%2.2f'
              Kind = fkNumeric
            end>
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 5.559060000000000000
          Top = 2.000000000000000000
          Width = 71.473717140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 531.827150000000000000
          Top = 2.000000000000000000
          Width = 109.269017140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Faturado:')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 646.638220000000000000
          Top = 2.000000000000000000
          Width = 109.269017140000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            ' [SUM(<frxDBPOSITIVACAO."PEV_TOTAL_FATURAMENTO">,MasterData1)]')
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
        Height = 113.385826771653500000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'PageHeader1OnBeforePrint'
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Width = 374.173470000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Listagem Positiva'#231#227'o de Clientes')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 30.236240000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescPeriodo]')
          ParentFont = False
          WordWrap = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 73.252010000000000000
          Width = 147.401670000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: [Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 155.740260000000000000
          Top = 73.252053940000000000
          Width = 124.724490000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: [Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 1.779530000000000000
          Top = 91.543294880000000000
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 2.731910950000000000
          Top = 93.252010000000000000
          Width = 49.133850940000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 54.385454260000000000
          Top = 93.118149290000000000
          Width = 419.355288100000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Raz'#227'o Social')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 476.803030950000000000
          Top = 93.252010000000000000
          Width = 63.914657140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #218'ltimo Fatur.')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 675.370130950000000000
          Top = 93.252010000000000000
          Width = 82.812307140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Faturado')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 543.017625240000000000
          Top = 93.397031430000000000
          Width = 82.812307140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total '#218'lt. Faturam.')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 627.922387140000000000
          Top = 93.397031430000000000
          Width = 45.017007140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'N'#186' Dias')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 391.850650000000000000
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
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 51.133889999999990000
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
      end
    end
  end
  object fdqryLISTA_CLIENTE_PARCELAS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCliente
    SQL.Strings = (
      'select '
      '    tb_cliente_parcelas.clip_cliente,'
      '    tb_cliente_parcelas.clip_sequencia,'
      '    tb_cliente_parcelas.clip_dias,'
      '    tb_cliente_parcelas.clip_especie_moeda'
      'from tb_cliente_parcelas'
      'where '
      '   ('
      '      (tb_cliente_parcelas.clip_cliente = :clip_cliente)'
      '   )'
      'order by tb_cliente_parcelas.clip_sequencia')
    Left = 371
    Top = 333
    ParamData = <
      item
        Name = 'CLIP_CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_CLIENTE_PARCELASCLIP_CLIENTE: TIntegerField
      FieldName = 'CLIP_CLIENTE'
      Origin = 'CLIP_CLIENTE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CLIENTE_PARCELASCLIP_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'CLIP_SEQUENCIA'
      Origin = 'CLIP_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CLIENTE_PARCELASCLIP_DIAS: TIntegerField
      DisplayLabel = 'Dias'
      FieldName = 'CLIP_DIAS'
      Origin = 'CLIP_DIAS'
    end
    object fdqryLISTA_CLIENTE_PARCELASCLIP_ESPECIE_MOEDA: TStringField
      DisplayLabel = 'Esp'#233'cie Moeda'
      FieldName = 'CLIP_ESPECIE_MOEDA'
      Origin = 'CLIP_ESPECIE_MOEDA'
      Size = 2
    end
  end
  object dsLISTA_CLIENTE_PARCELAS: TDataSource
    DataSet = fdqryLISTA_CLIENTE_PARCELAS
    Left = 371
    Top = 383
  end
  object fdqryTB_CLIENTE_END_ENT: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCliente
    SQL.Strings = (
      'select '
      '    tb_cliente_end_ent.endt_cliente,'
      '    tb_cliente_end_ent.endt_cnpj,'
      '    tb_cliente_end_ent.endt_endereco,'
      '    tb_cliente_end_ent.endt_numero,'
      '    tb_cliente_end_ent.endt_complemento,'
      '    tb_cliente_end_ent.endt_bairro,'
      '    tb_cliente_end_ent.endt_cidade,'
      '    tb_cliente_end_ent.endt_cep'
      'from tb_cliente_end_ent'
      'where '
      '   ('
      '      (tb_cliente_end_ent.endt_cliente = :endt_cliente)'
      '   )')
    Left = 56
    Top = 431
    ParamData = <
      item
        Name = 'ENDT_CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_CLIENTE_END_ENTENDT_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'ENDT_CLIENTE'
      Origin = 'ENDT_CLIENTE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CLIENTE_END_ENTENDT_CNPJ: TStringField
      DisplayLabel = 'CNPJ'
      FieldName = 'ENDT_CNPJ'
      Origin = 'ENDT_CNPJ'
      Size = 14
    end
    object fdqryTB_CLIENTE_END_ENTENDT_ENDERECO: TStringField
      DisplayLabel = 'Endere'#231'o'
      FieldName = 'ENDT_ENDERECO'
      Origin = 'ENDT_ENDERECO'
      Size = 100
    end
    object fdqryTB_CLIENTE_END_ENTENDT_NUMERO: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'ENDT_NUMERO'
      Origin = 'ENDT_NUMERO'
      Size = 10
    end
    object fdqryTB_CLIENTE_END_ENTENDT_COMPLEMENTO: TStringField
      DisplayLabel = 'Complemento'
      FieldName = 'ENDT_COMPLEMENTO'
      Origin = 'ENDT_COMPLEMENTO'
    end
    object fdqryTB_CLIENTE_END_ENTENDT_BAIRRO: TStringField
      DisplayLabel = 'Bairro'
      FieldName = 'ENDT_BAIRRO'
      Origin = 'ENDT_BAIRRO'
      Size = 50
    end
    object fdqryTB_CLIENTE_END_ENTENDT_CIDADE: TIntegerField
      DisplayLabel = 'Cidade'
      FieldName = 'ENDT_CIDADE'
      Origin = 'ENDT_CIDADE'
    end
    object fdqryTB_CLIENTE_END_ENTENDT_CEP: TStringField
      DisplayLabel = 'CEP'
      FieldName = 'ENDT_CEP'
      Origin = 'ENDT_CEP'
      Size = 10
    end
  end
  object dsTB_CLIENTE_END_ENT: TDataSource
    DataSet = fdqryTB_CLIENTE_END_ENT
    Left = 56
    Top = 479
  end
  object fdqryREL_CLIENTE_PRODUTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCliente
    SQL.Strings = (
      'select '
      '  tb_pedido_venda_item.pevi_produto,'
      '  tb_produto.prd_descricao,'
      '  tb_pedido_venda.pev_cliente,'
      '  tb_cliente.cli_rsocial_nome,'
      '  tb_cliente.cli_telefone,'
      
        '  sum(coalesce(tb_pedido_venda_item.pevi_quantidade, 0)) as pevi' +
        '_quantidade'
      'from tb_pedido_venda_item'
      
        '   left outer join tb_pedido_venda on (tb_pedido_venda_item.pevi' +
        '_empresa = tb_pedido_venda.pev_empresa) and (tb_pedido_venda_ite' +
        'm.pevi_pedido_venda = tb_pedido_venda.pev_id)'
      
        '   left outer join tb_cliente on (tb_pedido_venda.pev_cliente = ' +
        'tb_cliente.cli_id)'
      
        '   left outer join tb_produto on (tb_pedido_venda_item.pevi_empr' +
        'esa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_pro' +
        'duto = tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)'
      '    and'
      
        '      (tb_pedido_venda.pev_dt_emissao between :datainicial and :' +
        'datafinal)'
      '   )'
      ''
      'group by tb_pedido_venda_item.pevi_produto,'
      '         tb_produto.prd_descricao,'
      '         tb_pedido_venda.pev_cliente,'
      '         tb_cliente.cli_rsocial_nome,'
      '         tb_cliente.cli_telefone'
      ''
      'order by tb_produto.prd_descricao,'
      '         tb_cliente.cli_rsocial_nome')
    Left = 1038
    Top = 27
    ParamData = <
      item
        Name = 'PEVI_EMPRESA'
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
    object fdqryREL_CLIENTE_PRODUTOPEVI_PRODUTO: TIntegerField
      FieldName = 'PEVI_PRODUTO'
      Origin = 'PEVI_PRODUTO'
    end
    object fdqryREL_CLIENTE_PRODUTOPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_CLIENTE_PRODUTOPEV_CLIENTE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_CLIENTE'
      Origin = 'PEV_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_CLIENTE_PRODUTOCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_CLIENTE_PRODUTOCLI_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_CLIENTE_PRODUTOPEVI_QUANTIDADE: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_QUANTIDADE'
      Origin = 'PEVI_QUANTIDADE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 6
    end
  end
  object frxdbREL_CLIENTE_PRODUTO: TfrxDBDataset
    UserName = 'frxDBREL_CLIENTE_PRODUTO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PEVI_PRODUTO=PEVI_PRODUTO'
      'PRD_DESCRICAO=PRD_DESCRICAO'
      'PEV_CLIENTE=PEV_CLIENTE'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'CLI_TELEFONE=CLI_TELEFONE'
      'PEVI_QUANTIDADE=PEVI_QUANTIDADE')
    DataSet = fdqryREL_CLIENTE_PRODUTO
    BCDToCurrency = False
    DataSetOptions = []
    Left = 1038
    Top = 80
  end
  object frxREL_CLIENTE_PRODUTO: TfrxReport
    Version = '2022.1.3'
    ParentReport = 'Repositorio\Minas Rio\Source\View\Rel\RelatorioPadraoRetrato.fr3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42016.732355763900000000
    ReportOptions.LastChange = 43165.361556932870000000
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
    Left = 1038
    Top = 132
    Datasets = <
      item
        DataSet = frxdbREL_CLIENTE_PRODUTO
        DataSetName = 'frxDBREL_CLIENTE_PRODUTO'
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
    object RelClientePorProduto: TfrxReportPage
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
        Height = 85.929131420000050000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo1: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 0.779527560000000000
          Top = 63.251951420000050000
          Width = 509.031500940000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          Memo.UTF8W = (
            'C'#243'digo/Raz'#227'o Social')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 510.071120000000000000
          Top = 63.251951420000050000
          Width = 132.283550000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          Memo.UTF8W = (
            'Telefone')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 642.079160000000000000
          Top = 63.251951420000050000
          Width = 114.267780000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          HAlign = haRight
          Memo.UTF8W = (
            'Quantidade')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Top = 3.456710000000001000
          Width = 374.173470000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Listagem de Clientes por Produto')
          ParentFont = False
          VAlign = vaCenter
        end
        object vDescFiltro: TfrxMemoView
          AllowVectorExport = True
          Top = 39.559060000000000000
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
        object vNomeEmpresa: TfrxMemoView
          AllowVectorExport = True
          Left = 397.291590000000000000
          Top = 4.456710000000001000
          Width = 359.055350000000000000
          Height = 54.000000000000000000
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
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897637800000000000
        Top = 219.212740000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbREL_CLIENTE_PRODUTO
        DataSetName = 'frxDBREL_CLIENTE_PRODUTO'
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
          Frame.Typ = []
          ParentFont = False
        end
        object frxDBClienteCLI_RSOCIAL_NOME: TfrxMemoView
          AllowVectorExport = True
          Top = 2.559059999999988000
          Width = 479.031500940000000000
          Height = 13.228346460000000000
          DataSet = frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBREL_CLIENTE_PRODUTO."PEV_CLIENTE"] - [frxDBREL_CLIENTE_PRO' +
              'DUTO."CLI_RSOCIAL_NOME"]')
          ParentFont = False
        end
        object frxDBClienteCLI_FANTASIA_APELIDO: TfrxMemoView
          AllowVectorExport = True
          Left = 510.071120000000000000
          Top = 2.559059999999988000
          Width = 132.283550000000000000
          Height = 13.228346460000000000
          DataField = 'CLI_TELEFONE'
          DataSet = frxdbREL_CLIENTE_PRODUTO
          DataSetName = 'frxDBREL_CLIENTE_PRODUTO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBREL_CLIENTE_PRODUTO."CLI_TELEFONE"]')
          ParentFont = False
        end
        object frxDBClienteCLI_LIMITE_CREDITO: TfrxMemoView
          AllowVectorExport = True
          Left = 641.638219999999900000
          Top = 2.559059999999988000
          Width = 114.267780000000000000
          Height = 13.228346460000000000
          DataField = 'PEVI_QUANTIDADE'
          DataSet = frxdbREL_CLIENTE_PRODUTO
          DataSetName = 'frxDBREL_CLIENTE_PRODUTO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_CLIENTE_PRODUTO."PEVI_QUANTIDADE"]')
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
        Height = 26.456692910000000000
        Top = 389.291590000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 26.456692910000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 680.315400000000000000
          Top = 3.779521455000008000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 28.677180000000000000
        Top = 166.299320000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBREL_CLIENTE_PRODUTO."PEVI_PRODUTO"'
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Top = 2.000000000000000000
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Memo.UTF8W = (
            
              'Produto: [frxDBREL_CLIENTE_PRODUTO."PEVI_PRODUTO"] - [frxDBREL_C' +
              'LIENTE_PRODUTO."PRD_DESCRICAO"]')
          ParentFont = False
          VAlign = vaCenter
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
        Top = 343.937230000000000000
        Width = 755.906000000000000000
        object Memo6: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          HAlign = haRight
          Memo.UTF8W = (
            
              'Total Geral ===> [SUM(<frxDBREL_CLIENTE_PRODUTO."PEVI_QUANTIDADE' +
              '">,MasterData1)]')
          ParentFont = False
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
        Height = 22.677165354330710000
        Top = 260.787570000000000000
        Width = 755.906000000000000000
        object Memo2: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677165354330710000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          HAlign = haRight
          Memo.UTF8W = (
            
              'Total do Produto ===> [SUM(<frxDBREL_CLIENTE_PRODUTO."PEVI_QUANT' +
              'IDADE">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
  object fdqryTB_CLIENTE_LIMITE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCliente
    SQL.Strings = (
      'select '
      '    tb_cliente_limite.clil_cliente,'
      '    tb_cliente_limite.clil_empresa,'
      '    tb_cliente_limite.clil_limite_credito,'
      
        '    (select coalesce(valor_disponivel, 0) from sp_limite_disponi' +
        'vel_emp(tb_cliente_limite.clil_empresa, tb_cliente_limite.clil_c' +
        'liente, current_date))as limite_disponivel,'
      
        '    (coalesce(tb_cliente_limite.clil_limite_credito, 0)) - (sele' +
        'ct coalesce(valor_disponivel, 0) from sp_limite_disponivel_emp(t' +
        'b_cliente_limite.clil_empresa, tb_cliente_limite.clil_cliente, c' +
        'urrent_date))as limite_utilizado'
      'from tb_cliente_limite'
      'where '
      '   ('
      '      (tb_cliente_limite.clil_cliente = :clil_cliente)'
      '     and'
      '      (tb_cliente_limite.clil_empresa = :clil_empresa)'
      '   )')
    Left = 695
    Top = 335
    ParamData = <
      item
        Name = 'CLIL_CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CLIL_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_CLIENTE_LIMITECLIL_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'CLIL_EMPRESA'
      Origin = 'CLIL_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object fdqryTB_CLIENTE_LIMITECLIL_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'CLIL_CLIENTE'
      Origin = 'CLIL_CLIENTE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CLIENTE_LIMITECLIL_LIMITE_CREDITO: TBCDField
      DisplayLabel = 'Limite Cr'#233'dito'
      FieldName = 'CLIL_LIMITE_CREDITO'
      Origin = 'CLIL_LIMITE_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CLIENTE_LIMITELIMITE_DISPONIVEL: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Limite Dispon'#237'vel'
      FieldName = 'LIMITE_DISPONIVEL'
      Origin = 'LIMITE_DISPONIVEL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CLIENTE_LIMITELIMITE_UTILIZADO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Limite utilizado'
      FieldName = 'LIMITE_UTILIZADO'
      Origin = 'LIMITE_UTILIZADO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsTB_CLIENTE_LIMITE: TDataSource
    AutoEdit = False
    DataSet = fdqryTB_CLIENTE_LIMITE
    Left = 698
    Top = 382
  end
  object fdqryLISTA_CLIENTE_LIMITE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCliente
    SQL.Strings = (
      'select '
      '    tb_cliente_limite.clil_cliente,'
      '    tb_cliente_limite.clil_empresa,'
      '    tb_cliente_limite.clil_limite_credito,'
      '    tb_empresa.emp_fantasia,'
      
        '    (select coalesce(valor_disponivel, 0) from sp_limite_disponi' +
        'vel_emp(tb_cliente_limite.clil_empresa, tb_cliente_limite.clil_c' +
        'liente, current_date))as limite_disponivel,'
      
        '    (coalesce(tb_cliente_limite.clil_limite_credito, 0)) - (sele' +
        'ct coalesce(valor_disponivel, 0) from sp_limite_disponivel_emp(t' +
        'b_cliente_limite.clil_empresa, tb_cliente_limite.clil_cliente, c' +
        'urrent_date))as limite_utilizado'
      'from tb_cliente_limite'
      
        '   left outer join tb_empresa on (tb_cliente_limite.clil_empresa' +
        ' = tb_empresa.emp_id)'
      'where '
      '   ('
      '      (tb_cliente_limite.clil_cliente = :clil_cliente)'
      '   )')
    Left = 688
    Top = 431
    ParamData = <
      item
        Name = 'CLIL_CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_CLIENTE_LIMITECLIL_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'CLIL_CLIENTE'
      Origin = 'CLIL_CLIENTE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CLIENTE_LIMITECLIL_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'CLIL_EMPRESA'
      Origin = 'CLIL_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CLIENTE_LIMITECLIL_LIMITE_CREDITO: TBCDField
      DisplayLabel = 'Limite Cr'#233'dito'
      FieldName = 'CLIL_LIMITE_CREDITO'
      Origin = 'CLIL_LIMITE_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CLIENTE_LIMITELIMITE_DISPONIVEL: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Limite Dispon'#237'vel'
      FieldName = 'LIMITE_DISPONIVEL'
      Origin = 'LIMITE_DISPONIVEL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CLIENTE_LIMITELIMITE_UTILIZADO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Limite Utilizado'
      FieldName = 'LIMITE_UTILIZADO'
      Origin = 'LIMITE_UTILIZADO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CLIENTE_LIMITEEMP_FANTASIA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Fantasia Empresa'
      FieldName = 'EMP_FANTASIA'
      Origin = 'EMP_FANTASIA'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dsLISTA_CLIENTE_LIMITE: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CLIENTE_LIMITE
    Left = 692
    Top = 478
  end
  object frxEtq_Cliente_MalaDireta: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42970.689604062500000000
    ReportOptions.LastChange = 43872.666870891190000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 1042
    Top = 198
    Datasets = <
      item
      end>
    Variables = <
      item
        Name = ' New Category1'
        Value = Null
      end
      item
        Name = 'vNomeEmpresa'
        Value = ''
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelEtiquetaPedidoVendaZebra100x40: TfrxReportPage
      PaperWidth = 100.000000000000000000
      PaperHeight = 40.000000000000000000
      PaperSize = 256
      LeftMargin = 2.000000000000000000
      RightMargin = 2.000000000000000000
      TopMargin = 2.000000000000000000
      BottomMargin = 5.000000000000000000
      Columns = 1
      ColumnWidth = 96.000000000000000000
      ColumnPositions.Strings = (
        '0')
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 120.944877010000000000
        Top = 18.897650000000000000
        Width = 362.834880000000000000
        Columns = 1
        ColumnWidth = 377.952755905512000000
        RowCount = 0
        object frxDBDatasetEtiquetaCol01_Linha01: TfrxMemoView
          AllowVectorExport = True
          Left = 4.000000000000000000
          Top = 24.000000000000000000
          Width = 347.716760000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."Col01_Linha01"]')
          ParentFont = False
        end
        object frxDBDatasetEtiquetaCol01_Linha02: TfrxMemoView
          AllowVectorExport = True
          Left = 4.000000000000000000
          Top = 49.000000000000000000
          Width = 347.716760000000000000
          Height = 18.897650000000000000
          DataField = 'Col01_Linha02'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."Col01_Linha02"]')
          ParentFont = False
        end
        object frxDBDatasetEtiquetaCol01_Linha03: TfrxMemoView
          AllowVectorExport = True
          Left = 4.000000000000000000
          Top = 74.000000000000000000
          Width = 347.716760000000000000
          Height = 18.897650000000000000
          DataField = 'Col01_Linha03'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."Col01_Linha03"]')
          ParentFont = False
        end
        object frxDBDatasetEtiquetaCol01_Linha04: TfrxMemoView
          AllowVectorExport = True
          Left = 4.000000000000000000
          Top = 99.000000000000000000
          Width = 347.716760000000000000
          Height = 18.897650000000000000
          DataField = 'Col01_Linha04'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."Col01_Linha04"]')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 4.000000000000000000
          Top = 0.102350000000000000
          Width = 347.716760000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
        end
      end
    end
  end
end
