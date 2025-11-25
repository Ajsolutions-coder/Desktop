object DMCliente: TDMCliente
  OldCreateOrder = False
  Height = 631
  Width = 1270
  object fdtrnsCliente: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 56
    Top = 27
  end
  object fdqryLISTA_CLIENTE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCliente
    SQL.Strings = (
      'select '
      '    tb_cliente.cli_empresa,'
      '    tb_cliente.cli_id,'
      '    tb_cliente.cli_regiao,'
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
      '    tb_cliente.cli_dias_carencia,'
      '    tb_cliente.cli_nr_parcelas,'
      '    tb_cliente.cli_intervalo,'
      
        '    coalesce(tb_vendedor.vdr_fantasia_apelido, tb_vendedor.vdr_f' +
        'antasia_apelido) as vdr_fantasia_apelido,'
      '    tb_regiao.reg_descricao,'
      '    tb_cliente_grupo.clig_descricao,'
      '    tb_cliente.cli_grupo,'
      '    tb_cliente.cli_nome_mae,'
      '    coalesce(tb_cliente.cli_contrato, '#39'N'#39') as cli_contrato,'
      '    tb_cliente.cli_contrato_responsavel,'
      '    tb_cliente.cli_contrato_cpf,'
      '    tb_cliente.cli_contrato_ci,'
      '    tb_cliente.cli_dt_contrato,'
      '    tb_cliente.cli_valor_mensalidade'
      'from tb_cliente'
      
        '   left outer join tb_vendedor on (tb_cliente.cli_empresa = tb_v' +
        'endedor.vdr_empresa) and (tb_cliente.cli_vendedor = tb_vendedor.' +
        'vdr_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regi' +
        'ao.reg_id)'
      
        '   left outer join tb_cliente_grupo on (tb_cliente.cli_empresa =' +
        ' tb_cliente_grupo.clig_empresa) and (tb_cliente.cli_grupo = tb_c' +
        'liente_grupo.clig_id)'
      'where'
      '   ('
      '      (tb_cliente.cli_empresa = :cli_empresa)'
      '   )'
      'order by tb_cliente.cli_rsocial_nome')
    Left = 211
    Top = 27
    ParamData = <
      item
        Name = 'CLI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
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
    object fdqryLISTA_CLIENTECLI_NOME_MAE: TStringField
      DisplayLabel = 'Nome da M'#227'e'
      FieldName = 'CLI_NOME_MAE'
      Origin = 'CLI_NOME_MAE'
      Size = 255
    end
    object fdqryLISTA_CLIENTECLI_DIAS_CARENCIA: TIntegerField
      DisplayLabel = 'Dias Car'#234'ncia'
      FieldName = 'CLI_DIAS_CARENCIA'
      Origin = 'CLI_DIAS_CARENCIA'
    end
    object fdqryLISTA_CLIENTECLI_NR_PARCELAS: TIntegerField
      DisplayLabel = 'Nr Parcelas'
      FieldName = 'CLI_NR_PARCELAS'
      Origin = 'CLI_NR_PARCELAS'
    end
    object fdqryLISTA_CLIENTECLI_INTERVALO: TIntegerField
      DisplayLabel = 'Intervalo'
      FieldName = 'CLI_INTERVALO'
      Origin = 'CLI_INTERVALO'
    end
    object fdqryLISTA_CLIENTECLI_CONTRATO: TStringField
      Alignment = taCenter
      DisplayLabel = 'Contrato'
      FieldName = 'CLI_CONTRATO'
      Origin = 'CLI_CONTRATO'
      Size = 1
    end
    object fdqryLISTA_CLIENTECLI_CONTRATO_RESPONSAVEL: TStringField
      FieldName = 'CLI_CONTRATO_RESPONSAVEL'
      Origin = 'CLI_CONTRATO_RESPONSAVEL'
      Size = 255
    end
    object fdqryLISTA_CLIENTECLI_CONTRATO_CPF: TStringField
      FieldName = 'CLI_CONTRATO_CPF'
      Origin = 'CLI_CONTRATO_CPF'
      Size = 11
    end
    object fdqryLISTA_CLIENTECLI_CONTRATO_CI: TStringField
      FieldName = 'CLI_CONTRATO_CI'
      Origin = 'CLI_CONTRATO_CI'
      Size = 18
    end
    object fdqryLISTA_CLIENTECLI_DT_CONTRATO: TDateField
      FieldName = 'CLI_DT_CONTRATO'
      Origin = 'CLI_DT_CONTRATO'
    end
    object fdqryLISTA_CLIENTECLI_VALOR_MENSALIDADE: TBCDField
      FieldName = 'CLI_VALOR_MENSALIDADE'
      Origin = 'CLI_VALOR_MENSALIDADE'
      Precision = 18
      Size = 2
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
    Left = 320
    Top = 80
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
      '    tb_cliente.cli_tipo_pessoa,'
      '    tb_cidade.cid_nome'
      'from tb_cliente'
      
        '  left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cidad' +
        'e.cid_id)'
      'where '
      '   ('
      '      (tb_cliente.cli_empresa = :cli_empresa)  '
      '   and'
      '      (tb_cliente.cli_status = '#39'A'#39' )'
      '      '
      '   )'
      'order by tb_cliente.cli_rsocial_nome')
    Left = 444
    Top = 27
    ParamData = <
      item
        Name = 'CLI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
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
    object fdqryPESQUISA_CLIENTECLI_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ / CPF'
      DisplayWidth = 15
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
    object fdqryPESQUISA_CLIENTECLI_TIPO_PESSOA: TStringField
      FieldName = 'CLI_TIPO_PESSOA'
      Origin = 'CLI_TIPO_PESSOA'
      Visible = False
      Size = 1
    end
  end
  object dsPESQUISA_CLIENTE: TDataSource
    DataSet = fdqryPESQUISA_CLIENTE
    Left = 444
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
        'vel(tb_cliente.cli_empresa, tb_cliente.cli_id, current_date))as ' +
        'limite_disponivel,'
      
        '    (coalesce(tb_cliente.cli_limite_credito, 0)) - (select coale' +
        'sce(valor_disponivel, 0) from sp_limite_disponivel(tb_cliente.cl' +
        'i_empresa, tb_cliente.cli_id, current_date))as limite_utilizado,'
      '    tb_cliente.cli_status,'
      '    tb_cliente.cli_editado,'
      '    tb_cliente.cli_vendedor,'
      '    tb_cliente.cli_grupo,'
      '    tb_cliente.cli_dias_carencia,'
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
      '    tb_cliente.cli_nome_mae,'
      '    tb_cliente.cli_gerar_13,'
      '    tb_cliente.cli_contrato_responsavel,'
      '    tb_cliente.cli_contrato_cpf,'
      '    tb_cliente.cli_contrato_ci,'
      '    tb_cliente.cli_contrato,'
      '    tb_cliente.cli_dt_contrato,'
      '    tb_cliente.cli_convenio'
      'from tb_cliente'
      'where '
      '   ('
      '      (tb_cliente.cli_empresa = :cli_empresa)'
      '   and '
      '      (tb_cliente.cli_id = :cli_id)'
      '   )')
    Left = 320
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
      DisplayWidth = 80
      FieldName = 'CLI_COMPLEMENTO'
      Origin = 'CLI_COMPLEMENTO'
      Size = 80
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
    object fdqryTB_CLIENTECLI_NOME_MAE: TStringField
      FieldName = 'CLI_NOME_MAE'
      Origin = 'CLI_NOME_MAE'
      Size = 255
    end
    object fdmmtTB_CLIENTECLI_GERAR_13: TStringField
      FieldName = 'CLI_GERAR_13'
      Origin = 'CLI_GERAR_13'
      Size = 1
    end
    object fdqryTB_CLIENTECLI_DIAS_CARENCIA: TIntegerField
      DisplayLabel = 'Dias Car'#234'ncia'
      FieldName = 'CLI_DIAS_CARENCIA'
      Origin = 'CLI_DIAS_CARENCIA'
    end
    object fdqryTB_CLIENTECLI_DT_CONTRATO: TDateField
      FieldName = 'CLI_DT_CONTRATO'
      Origin = 'CLI_DT_CONTRATO'
    end
    object fdqryTB_CLIENTECLI_CONTRATO_RESPONSAVEL: TStringField
      FieldName = 'CLI_CONTRATO_RESPONSAVEL'
      Origin = 'CLI_CONTRATO_RESPONSAVEL'
      Size = 255
    end
    object fdqryTB_CLIENTECLI_CONTRATO_CPF: TStringField
      FieldName = 'CLI_CONTRATO_CPF'
      Origin = 'CLI_CONTRATO_CPF'
      Size = 11
    end
    object fdqryTB_CLIENTECLI_CONTRATO_CI: TStringField
      FieldName = 'CLI_CONTRATO_CI'
      Origin = 'CLI_CONTRATO_CI'
      Size = 18
    end
    object fdqryTB_CLIENTECLI_CONTRATO: TStringField
      FieldName = 'CLI_CONTRATO'
      Origin = 'CLI_CONTRATO'
      Size = 1
    end
    object fdqryTB_CLIENTECLI_CONVENIO: TIntegerField
      FieldName = 'CLI_CONVENIO'
      Origin = 'CLI_CONVENIO'
    end
  end
  object fdqryLISTA_REC_ABERTO: TFDQuery
    OnCalcFields = fdqryLISTA_REC_ABERTOCalcFields
    FilterOptions = [foCaseInsensitive]
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCliente
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_selecionado,'
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_empresa,'
      '    tb_recebimento.rec_tipo,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_dt_emissao,'
      '    tb_recebimento.rec_dt_vencimento,'
      '    tb_recebimento.rec_documento,'
      '    tb_recebimento.rec_valor,'
      '    tb_recebimento.rec_cobrar_juros,   '
      '    tb_recebimento.rec_multa,'
      '    tb_recebimento.rec_valor_multa,'
      '    tb_recebimento.rec_valor_desconto,'
      '    tb_recebimento.rec_valor_acrescimo,'
      '    tb_recebimento.rec_dias_carencia,'
      
        '    cast(tb_recebimento.rec_observacao as varchar(1000)) as rec_' +
        'observacao,'
      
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
        ') as VALOR_JUROS,'
      
        '    (current_date - (select(DATA) from SP_PROXIMO_DIA_UTIL(tb_re' +
        'cebimento.rec_dt_vencimento))) as DIAS_ATRASO,    '
      '    (coalesce(tb_recebimento.rec_valor, 0) '
      '     - coalesce(tb_recebimento.rec_valor_desc_cartao, 0) '
      '     - coalesce(tb_recebimento.rec_valor_desconto, 0) '
      '     + coalesce(tb_recebimento.rec_valor_acrescimo, 0) '
      '     + coalesce(tb_recebimento.rec_valor_juros, 0)'
      
        '     + coalesce(iif(tb_recebimento.rec_cobrar_juros = '#39'S'#39' and cu' +
        'rrent_date > tb_recebimento.rec_dt_vencimento,'
      
        '     tb_recebimento.rec_valor_multa + (select coalesce(valor_jur' +
        'os, 0) from sp_rec_juros_aberto(tb_recebimento.rec_empresa, tb_r' +
        'ecebimento.rec_id, current_date)), 0), 0)) as VALOR_TOTAL,'
      
        '    (select coalesce(valor_juros, 0) from sp_rec_juros_aberto(tb' +
        '_recebimento.rec_empresa, tb_recebimento.rec_id, current_date)) ' +
        'as JUROS_ABERTO'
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
      'order by tb_recebimento.rec_dt_vencimento ')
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
    object fdqryLISTA_REC_ABERTOREC_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'REC_SELECIONADO'
      Origin = 'REC_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_REC_ABERTOVALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_TOTAL'
      Origin = 'VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_ABERTOJUROS_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'JUROS_ABERTO'
      Origin = 'JUROS_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_ABERTOREC_MULTA: TBCDField
      FieldName = 'REC_MULTA'
      Origin = 'REC_MULTA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_ABERTOREC_VALOR_MULTA: TBCDField
      FieldName = 'REC_VALOR_MULTA'
      Origin = 'REC_VALOR_MULTA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_ABERTOREC_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'REC_VALOR_DESCONTO'
      Origin = 'REC_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_ABERTOREC_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Acr'#233'scimo'
      FieldName = 'REC_VALOR_ACRESCIMO'
      Origin = 'REC_VALOR_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_ABERTOREC_OBSERVACAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REC_OBSERVACAO'
      Origin = 'REC_OBSERVACAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1000
    end
    object fdqryLISTA_REC_ABERTOREC_DIAS_CARENCIA: TIntegerField
      DisplayLabel = 'Dias Car'#234'ncia'
      FieldName = 'REC_DIAS_CARENCIA'
      Origin = 'REC_DIAS_CARENCIA'
    end
  end
  object dsLISTA_REC_ABERTO: TDataSource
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
    Left = 444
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
    Left = 444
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
      '      (tb_contato.con_empresa = :con_empresa)'
      'and'
      '      (tb_contato.con_cliente = :con_cliente)'
      '       '
      '   )'
      'order by tb_contato.con_id desc')
    Left = 444
    Top = 132
    ParamData = <
      item
        Name = 'CON_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CON_CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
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
    Left = 444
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
      
        '       (current_date - (select(DATA) from SP_PROXIMO_DIA_UTIL(tb' +
        '_recebimento.rec_dt_vencimento))) '
      '       from tb_recebimento'
      '       where ((tb_recebimento.rec_empresa = :cli_empresa)'
      '       and  (tb_recebimento.rec_cliente = tb_cliente.cli_id)'
      
        '       and  ((tb_recebimento.rec_status = '#39'AB'#39') or (tb_recebimen' +
        'to.rec_status = '#39'PB'#39'))'
      '       and  (tb_recebimento.rec_tipo = '#39'DP'#39'))'
      
        '       order by tb_recebimento.rec_dt_emissao) as rec_dias_atras' +
        'o,'
      '   (select'
      
        '       sum((select coalesce(valor_aberto, 0) from sp_recebimento' +
        '_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, curre' +
        'nt_date)))'
      '       from tb_recebimento'
      '       where ((tb_recebimento.rec_empresa = :cli_empresa)'
      '       and  (tb_recebimento.rec_cliente = tb_cliente.cli_id)'
      
        '       and  ((tb_recebimento.rec_status = '#39'AB'#39') or (tb_recebimen' +
        'to.rec_status = '#39'PB'#39'))'
      '       and  (tb_recebimento.rec_tipo = '#39'DP'#39'))'
      
        '       and  ((current_date - tb_recebimento.rec_dt_vencimento) >' +
        ' 0)) as rec_valor_vencido,'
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
    Left = 602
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
    object fdqryRel_ClienteREC_DIAS_ATRASO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'REC_DIAS_ATRASO'
      Origin = 'REC_DIAS_ATRASO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRel_ClienteREC_VALOR_VENCIDO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'REC_VALOR_VENCIDO'
      Origin = 'REC_VALOR_VENCIDO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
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
      'CLI_BAIRRO=CLI_BAIRRO'
      'REC_DIAS_ATRASO=REC_DIAS_ATRASO'
      'REC_VALOR_VENCIDO=REC_VALOR_VENCIDO')
    DataSet = fdqryRel_Cliente
    BCDToCurrency = False
    Left = 602
    Top = 181
  end
  object frxrprtCliente: TfrxReport
    Version = '5.3.16'
    ParentReport = 'Repositorio\Minas Rio\Source\View\Rel\RelatorioPadraoRetrato.fr3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42016.732355763900000000
    ReportOptions.LastChange = 43853.663033206000000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB  '
      '  else'
      '   mmoLinha.Color := clWhite;'
      '            '
      
        '  if (<frxDBCliente."REC_DIAS_ATRASO"> > 0) then                ' +
        '       '
      '    mmAtrasado.Visible := True'
      '  else'
      '    mmAtrasado.Visible := False;                           '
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
      '    mmEndereco.Font.Color := clRed;'
      '    mmAtrasado.Font.Color := clRed;          '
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
    Left = 602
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
    object RelClienteTempoSemComprar: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      TitleBeforeHeader = False
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 115.653550630000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        OnBeforePrint = 'PageHeader1OnBeforePrint'
        object Memo2: TfrxMemoView
          Align = baClient
          Width = 1046.929810000000000000
          Height = 115.653550630000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          Left = 1.779530000000000000
          Top = 100.440944880000000000
          Width = 49.133850940000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 52.811070000000000000
          Top = 100.440944880000000000
          Width = 257.007874020000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Raz'#227'o Social / Nome')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 481.417750000000000000
          Top = 100.440944880000000000
          Width = 60.472440940000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Cr'#233'dito')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 3.779530000000000000
          Top = 35.133890000000000000
          Width = 245.669450000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            'Cliente com d'#233'bito em atraso')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 3.779530000000000000
          Top = 54.370086060000000000
          Width = 245.669450000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Cliente que n'#227'o compra a mais de 30 dias')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 3.779530000000000000
          Top = 4.456710000000000000
          Width = 672.756340000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object vDescFiltro: TfrxMemoView
          Left = 260.787570000000000000
          Top = 35.133890000000000000
          Width = 415.748300000000000000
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
        object Memo9: TfrxMemoView
          Left = 3.779530000000000000
          Top = 79.708720000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 155.740260000000000000
          Top = 79.708763940000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
        end
        object Date: TfrxMemoView
          Left = 68.811070000000000000
          Top = 79.708763940000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
        end
        object Time: TfrxMemoView
          Left = 198.094620000000000000
          Top = 79.708720000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
        end
        object vNomeEmpresa: TfrxMemoView
          Left = 685.291590000000000000
          Top = 4.456710000000000000
          Width = 359.055350000000000000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Top = 96.661417320000000000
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
          Left = 946.291900000000000000
          Top = 99.929190000000000000
          Width = 98.267780000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Vendedor')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 268.346630000000000000
          Top = 79.031540000000000000
          Width = 94.488250000000000000
          Height = 18.897640240000000000
          Memo.UTF8W = (
            'P'#225'g.: [<Page>]')
        end
        object Memo12: TfrxMemoView
          Left = 544.213050000000000000
          Top = 100.440944880000000000
          Width = 60.472440940000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Utilizado')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 311.630180000000000000
          Top = 100.440944880000000000
          Width = 137.952746140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Cidade')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 452.386210000000000000
          Top = 100.440944880000000000
          Width = 26.456710000000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'UF')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 751.346940000000000000
          Top = 99.929190000000000000
          Width = 71.811023620000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            #218'ltima Compra')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 824.598950000000000000
          Top = 99.929190000000000000
          Width = 52.913388270000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            #218'lt. Pedido')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 879.850960000000000000
          Top = 99.929190000000000000
          Width = 64.251968500000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Pedido')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 708.819420000000000000
          Top = 99.929190000000000000
          Width = 39.685039370000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Tempo')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 667.299630000000000000
          Top = 100.440944880000000000
          Width = 39.685039370000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Dias')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 606.622450000000000000
          Top = 100.440944880000000000
          Width = 60.472440940000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Vencido')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 34.015757800000000000
        Top = 196.535560000000000000
        Width = 1046.929810000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstCliente
        DataSetName = 'frxDBCliente'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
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
          Left = 1.779530000000000000
          Top = 2.559059999999990000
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBCliente."CLI_ID"]')
          ParentFont = False
        end
        object mmNome: TfrxMemoView
          Left = 52.811070000000000000
          Top = 2.559059999999990000
          Width = 257.007874020000000000
          Height = 15.118110240000000000
          DataField = 'CLI_RSOCIAL_NOME'
          DataSet = frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBCliente."CLI_RSOCIAL_NOME"]')
          ParentFont = False
        end
        object mmLimiteCredito: TfrxMemoView
          Left = 481.417750000000000000
          Top = 2.559059999999990000
          Width = 60.472440940000000000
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBCliente."CLI_LIMITE_CREDITO"]')
          ParentFont = False
        end
        object mmVendedor: TfrxMemoView
          Left = 946.291900000000000000
          Top = 2.559059999999990000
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
          Memo.UTF8W = (
            '[frxDBCliente."VDR_FANTASIA_APELIDO"]')
          ParentFont = False
        end
        object mmCidade: TfrxMemoView
          Left = 311.630180000000000000
          Top = 2.559059999999990000
          Width = 137.952746140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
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
          Left = 544.213050000000000000
          Top = 2.559059999999990000
          Width = 60.472440940000000000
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBCliente."LIMITE_UTILIZADO"]')
          ParentFont = False
        end
        object mmEstado: TfrxMemoView
          Left = 452.386210000000000000
          Top = 2.559059999999990000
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
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBCliente."EST_SIGLA"]')
          ParentFont = False
        end
        object mmUltimaCompra: TfrxMemoView
          Left = 751.346940000000000000
          Top = 2.559059999999990000
          Width = 71.811023620000000000
          Height = 15.118110240000000000
          DataField = 'CLI_DATA_ULTIMA_COMPRA'
          DataSet = frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBCliente."CLI_DATA_ULTIMA_COMPRA"]')
          ParentFont = False
        end
        object mmUltimoPedido: TfrxMemoView
          Left = 824.598950000000000000
          Top = 2.559059999999990000
          Width = 52.913388270000000000
          Height = 15.118120000000000000
          DataField = 'CLI_ID_ULTIMA_COMPRA'
          DataSet = frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBCliente."CLI_ID_ULTIMA_COMPRA"]')
          ParentFont = False
        end
        object mmUltimoValor: TfrxMemoView
          Left = 879.850960000000000000
          Top = 2.559059999999990000
          Width = 64.251968500000000000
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBCliente."CLI_VALOR_ULTIMA_COMPRA"]')
          ParentFont = False
        end
        object mmTempo: TfrxMemoView
          Left = 708.819420000000000000
          Top = 2.559059999999990000
          Width = 39.685039370000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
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
          Left = 1.897650000000000000
          Top = 18.076375710000000000
          Width = 986.318959140000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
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
        object mmAtrasado: TfrxMemoView
          Left = 667.299630000000000000
          Top = 2.559059999999990000
          Width = 39.685039370000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haCenter
          Highlight.ApplyFrame = True
          Highlight.Font.Charset = ANSI_CHARSET
          Highlight.Font.Color = clRed
          Highlight.Font.Height = -9
          Highlight.Font.Name = 'Times New Roman'
          Highlight.Font.Style = [fsBold]
          Highlight.Condition = '<frxDBCliente."REC_VALOR_VENCIDO"> > 0'
          Highlight.FillType = ftBrush
          Highlight.Frame.Typ = [ftRight, ftTop]
          Memo.UTF8W = (
            '[frxDBCliente."REC_DIAS_ATRASO"]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 606.622450000000000000
          Top = 2.559059999999990000
          Width = 60.472440940000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Highlight.ApplyFrame = True
          Highlight.Font.Charset = ANSI_CHARSET
          Highlight.Font.Color = clRed
          Highlight.Font.Height = -9
          Highlight.Font.Name = 'Times New Roman'
          Highlight.Font.Style = [fsBold]
          Highlight.Condition = '<frxDBCliente."REC_VALOR_VENCIDO"> > 0'
          Highlight.FillType = ftBrush
          Highlight.Frame.Typ = [ftLeft, ftTop]
          Memo.UTF8W = (
            '[frxDBCliente."REC_VALOR_VENCIDO"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 18.897632910000000000
        Top = 291.023810000000000000
        Width = 1046.929810000000000000
        object Memo5: TfrxMemoView
          Align = baRight
          Left = 971.339210000000000000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
        object COUNT: TfrxMemoView
          Left = 63.559060000000000000
          Top = 1.354328270000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[COUNT(MasterData1,2)]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 1.779530000000000000
          Top = 1.133858270000020000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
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
    Left = 602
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
    Left = 602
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
      'where '
      '   ('
      '      (tb_cliente.cli_empresa = :cli_empresa)'
      '   )'
      'order by tb_cliente.cli_id desc')
    Left = 602
    Top = 28
    ParamData = <
      item
        Name = 'CLI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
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
    Left = 773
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
  object print: TRDprint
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
    Impressora = Grafico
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
    TamanhoQteLinhas = 1
    TamanhoQteColunas = 58
    TamanhoQteLPP = Seis
    NumerodeCopias = 1
    FonteTamanhoPadrao = S20cpp
    FonteEstiloPadrao = []
    Orientacao = poPortrait
    FonteGrafica = sCourierNew
    ReduzParaCaber = True
    Left = 811
    Top = 27
  end
  object printA4: TRDprint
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
    Impressora = Grafico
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
    Left = 773
    Top = 27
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
    Left = 773
    Top = 233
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
    PrintOptimized = False
    Outline = False
    Background = False
    HTMLTags = True
    Quality = 95
    Author = 'FastReport'
    Subject = 'FastReport PDF export'
    ProtectionFlags = [ePrint, eModify, eCopy, eAnnot]
    HideToolbar = False
    HideMenubar = False
    HideWindowUI = False
    FitWindow = False
    CenterWindow = False
    PrintScaling = False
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
    Left = 773
    Top = 80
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
    Left = 773
    Top = 132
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
  object fdqryLISTA_PECA_CLIENTE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCliente
    SQL.Strings = (
      'select '
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_produto.prd_descricao,'
      '    tb_peca_cliente.pca_empresa,'
      '    tb_peca_cliente.pca_id,'
      '    tb_peca_cliente.pca_sequencia,'
      '    tb_peca_cliente.pca_status,'
      '    tb_peca_cliente.pca_produto,'
      '    tb_peca_cliente.pca_cliente,'
      '    tb_peca_cliente.pca_descricao,'
      '    tb_peca_cliente.pca_numero_serie,'
      '    tb_peca_cliente.pca_qte_ocorrencias,'
      '    tb_peca_cliente.pca_numero_max,'
      '    tb_peca_cliente.pca_dt_primeira_oc,'
      '    tb_peca_cliente.pca_dt_ult_oc'
      'from tb_peca_cliente'
      
        '   left outer join tb_produto on (tb_peca_cliente.pca_empresa = ' +
        'tb_produto.prd_empresa) and (tb_peca_cliente.pca_produto = tb_pr' +
        'oduto.prd_id)'
      
        '   left outer join tb_cliente on (tb_peca_cliente.pca_empresa = ' +
        'tb_cliente.cli_empresa) and (tb_peca_cliente.pca_cliente = tb_cl' +
        'iente.cli_id)'
      'where '
      '   ('
      '      (tb_peca_cliente.pca_empresa = :pca_empresa)'
      '    and'
      '      (tb_peca_cliente.pca_cliente = :pca_cliente)'
      '   )'
      'order by tb_peca_cliente.pca_sequencia')
    Left = 444
    Top = 333
    ParamData = <
      item
        Name = 'PCA_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PCA_CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PECA_CLIENTEPCA_EMPRESA: TIntegerField
      FieldName = 'PCA_EMPRESA'
      Origin = 'PCA_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PECA_CLIENTEPCA_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PCA_ID'
      Origin = 'PCA_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PECA_CLIENTEPCA_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'PCA_SEQUENCIA'
      Origin = 'PCA_SEQUENCIA'
    end
    object fdqryLISTA_PECA_CLIENTEPCA_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PCA_STATUS'
      Origin = 'PCA_STATUS'
      Size = 1
    end
    object fdqryLISTA_PECA_CLIENTEPCA_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'PCA_PRODUTO'
      Origin = 'PCA_PRODUTO'
    end
    object fdqryLISTA_PECA_CLIENTEPCA_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'PCA_CLIENTE'
      Origin = 'PCA_CLIENTE'
    end
    object fdqryLISTA_PECA_CLIENTEPCA_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PCA_DESCRICAO'
      Origin = 'PCA_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_PECA_CLIENTEPCA_NUMERO_SERIE: TStringField
      DisplayLabel = 'N'#250'mero S'#233'rie'
      FieldName = 'PCA_NUMERO_SERIE'
      Origin = 'PCA_NUMERO_SERIE'
      Size = 50
    end
    object fdqryLISTA_PECA_CLIENTEPCA_QTE_OCORRENCIAS: TIntegerField
      DisplayLabel = 'Qtde Ocorr'#234'ncias'
      FieldName = 'PCA_QTE_OCORRENCIAS'
      Origin = 'PCA_QTE_OCORRENCIAS'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_PECA_CLIENTEPCA_NUMERO_MAX: TIntegerField
      DisplayLabel = 'M'#225'ximo Ocorr'#234'ncias'
      FieldName = 'PCA_NUMERO_MAX'
      Origin = 'PCA_NUMERO_MAX'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_PECA_CLIENTEPCA_DT_PRIMEIRA_OC: TDateField
      DisplayLabel = 'Primeira Ocorr'#234'ncia'
      FieldName = 'PCA_DT_PRIMEIRA_OC'
      Origin = 'PCA_DT_PRIMEIRA_OC'
    end
    object fdqryLISTA_PECA_CLIENTEPCA_DT_ULT_OC: TDateField
      DisplayLabel = #218'ltima Ocorr'#234'ncia'
      FieldName = 'PCA_DT_ULT_OC'
      Origin = 'PCA_DT_ULT_OC'
    end
    object fdqryLISTA_PECA_CLIENTEPRD_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_PECA_CLIENTECLI_RSOCIAL_NOME: TStringField
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
  end
  object dsLISTA_PECA_CLIENTE: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PECA_CLIENTE
    Left = 444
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
      
        '   left outer join tb_vendedor on (tb_cliente.cli_empresa = tb_v' +
        'endedor.vdr_empresa) and (tb_cliente.cli_vendedor = tb_vendedor.' +
        'vdr_id)'
      
        '   left outer join tb_cliente_grupo on (tb_cliente.cli_empresa =' +
        ' tb_cliente_grupo.clig_empresa) and (tb_cliente.cli_grupo = tb_c' +
        'liente_grupo.clig_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regi' +
        'ao.reg_id)'
      'where '
      '   ('
      '      (tb_cliente.cli_empresa = :cli_empresa)'
      '   )'
      'order by tb_cliente.cli_rsocial_nome')
    Left = 602
    Top = 333
    ParamData = <
      item
        Name = 'CLI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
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
    Left = 602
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
    Left = 602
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
    object fdmtbCLIENTE_ALTERARCLI_DIAS_CARENCIA: TIntegerField
      DisplayLabel = 'Dias Car'#234'ncia'
      FieldName = 'CLI_DIAS_CARENCIA'
      Origin = 'CLI_DIAS_CARENCIA'
    end
    object fdmtbCLIENTE_ALTERARCLI_LIMITE_CREDITO: TCurrencyField
      FieldName = 'CLI_LIMITE_CREDITO'
    end
  end
  object dsCLIENTE_ALTERAR: TDataSource
    DataSet = fdmtbCLIENTE_ALTERAR
    Left = 602
    Top = 479
  end
  object frxItensComprados: TfrxReport
    Version = '5.3.16'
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
    Left = 983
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
      EndlessHeight = True
      PrintIfEmpty = False
      ResetPageNumbers = True
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        Height = 73.700784960000000000
        Top = 18.897650000000000000
        Width = 279.685220000000000000
        object Memo2: TfrxMemoView
          Left = 0.921259840000000000
          Width = 270.236220470000000000
          Height = 26.456710000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            '[vEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmDadosEmpresa: TfrxMemoView
          Left = 0.921259840000000000
          Top = 27.292826190000000000
          Width = 270.236220470000000000
          Height = 45.354360000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vDadosEmpresa]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 39.685029610000000000
        Top = 117.165430000000000000
        Width = 279.685220000000000000
        object Memo6: TfrxMemoView
          Align = baClient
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
          Left = 0.921259840000000000
          Top = 22.889763780000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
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
          Left = 0.921259840000000000
          Top = 1.889763779999996000
          Width = 270.236220470000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'LISTAGEM DE ITENS COMPRADOS')
          ParentFont = False
        end
      end
      object Footer1: TfrxFooter
        FillType = ftBrush
        Height = 19.653543310000000000
        Top = 415.748300000000000000
        Width = 279.685220000000000000
        object Memo23: TfrxMemoView
          Align = baClient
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
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBItensComprados."PCC_VLR_ITEM">,Itens)]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 0.921259840000000000
          Top = 2.161002629999985000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haBlock
          Memo.UTF8W = (
            'VALOR TOTAL:')
          ParentFont = False
        end
      end
      object ColumnHeader1: TfrxColumnHeader
        FillType = ftBrush
        Height = 63.496062990000000000
        Top = 181.417440000000000000
        Width = 279.685220000000000000
        object frxDBDtsCupomCLI_RSOCIAL_NOME: TfrxMemoView
          Left = 0.921259840000000000
          Top = 0.619665709999992400
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = DMOrcamento.frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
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
          Left = 0.921259840000000000
          Top = 15.823666229999990000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = DMOrcamento.frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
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
          Left = 0.921259840000000000
          Top = 30.613139920000010000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = DMOrcamento.frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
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
          Left = 0.921259840000000000
          Top = 45.455245179999990000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = DMOrcamento.frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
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
        Height = 34.015748030000000000
        Top = 306.141930000000000000
        Width = 279.685220000000000000
        object Memo24: TfrxMemoView
          Align = baClient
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
          Left = 0.921259840000000000
          Top = 16.737541580000030000
          Width = 72.092911050000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'C'#211'DIGO')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 72.921259840000000000
          Top = 2.000699469999972000
          Width = 195.401574800000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'DESCRI'#199#195'O DO PRODUTO')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 72.921259840000000000
          Top = 16.737541580000030000
          Width = 54.803159370000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'QTDE')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 129.526315790000000000
          Top = 16.737541580000000000
          Width = 66.897635350000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'UNIT.(R$)')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 196.388276690000000000
          Top = 16.737541580000030000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'VL. ITEM(R$)')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 0.921259840000000000
          Top = 2.000699469999972000
          Width = 72.092911050000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'DT EMISS'#195'O')
          ParentFont = False
        end
      end
      object Itens: TfrxMasterData
        FillType = ftBrush
        Height = 30.236220470000000000
        Top = 362.834880000000000000
        Width = 279.685220000000000000
        DataSet = frxdbdtstREL_ITENS_COMPRADOS
        DataSetName = 'frxDBItensComprados'
        RowCount = 0
        object Memo3: TfrxMemoView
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
          Memo.UTF8W = (
            '[frxDBItensComprados."PCC_PRODUTO"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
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
          Memo.UTF8W = (
            '[frxDBItensComprados."PCC_DESCRICAO"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBItensComprados."PCC_QUANTIDADE"]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 129.526315790000000000
          Top = 14.670848950000000000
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
          HAlign = haRight
          Memo.UTF8W = (
            
              '[<frxDBItensComprados."PCC_VLR_ITEM">/<frxDBItensComprados."PCC_' +
              'QUANTIDADE">]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBItensComprados."PCC_VLR_ITEM"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 0.921259840000000000
          Top = 0.934006839999995000
          Width = 72.092911050000000000
          Height = 13.606299210000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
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
    Left = 983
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
    Left = 983
    Top = 27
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
    Left = 983
    Top = 80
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
    Left = 983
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
    Left = 773
    Top = 283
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
    Left = 773
    Top = 333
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
    Left = 983
    Top = 285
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
    Left = 983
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
    Left = 983
    Top = 436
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
    Left = 983
    Top = 387
  end
  object frxREL_POSITIVACAO: TfrxReport
    Version = '5.3.16'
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
    Left = 983
    Top = 487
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
    object RelClientePositivacao: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      OnBeforePrint = 'PageHeader1OnBeforePrint'
      object MasterData1: TfrxMasterData
        FillType = ftBrush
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
          Width = 755.906000000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haCenter
          LineSpacing = 3.000000000000000000
          ParentFont = False
        end
        object frxDBClienteCLI_ID: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBPOSITIVACAO_SINTETICO."COD_QUEBRA"]')
          ParentFont = False
        end
        object frxDBClienteCLI_RSOCIAL_NOME: TfrxMemoView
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
          Memo.UTF8W = (
            '[frxDBPOSITIVACAO_SINTETICO."DESC_QUEBRA"]')
          ParentFont = False
        end
        object frxDBClienteCLI_FANTASIA_APELIDO: TfrxMemoView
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
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBPOSITIVACAO_SINTETICO."CLIENTES_ATENDIDOS"]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBPOSITIVACAO_SINTETICO."VALOR_TOTAL"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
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
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBPOSITIVACAO_SINTETICO."FC_CLIETES_ATIVOS"]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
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
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBPOSITIVACAO_SINTETICO."FC_PORC_ATENDIMENTO"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 18.897632910000000000
        Top = 317.480520000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'PageFooter1OnBeforePrint'
        object Memo4: TfrxMemoView
          Top = 1.889763780000010000
          Width = 419.527830000000000000
          Height = 15.118120000000000000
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
          Left = 680.315400000000000000
          Top = 1.889763780000010000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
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
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 114.897654880000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'PageHeader1OnBeforePrint'
        object Memo23: TfrxMemoView
          Width = 374.173470000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Listagem Positiva'#231#227'o de Clientes')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 3.779530000000000000
          Top = 30.236240000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vDescPeriodo]')
          ParentFont = False
          WordWrap = False
        end
        object Memo28: TfrxMemoView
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
          Memo.UTF8W = (
            'Emiss'#227'o: [Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo29: TfrxMemoView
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
          Memo.UTF8W = (
            'Hora: [Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo38: TfrxMemoView
          Left = 391.850650000000000000
          Width = 359.055350000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 3.779530000000000000
          Top = 51.133889999999990000
          Width = 374.173470000000000000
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
        object Memo12: TfrxMemoView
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
          Left = 2.731910950000000000
          Top = 95.874145120000000000
          Width = 49.133850940000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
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
          Memo.UTF8W = (
            'Cidade')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 493.803030950000000000
          Top = 95.874145120000000000
          Width = 71.473717140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Clientes Ativos')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 675.370130950000000000
          Top = 95.874145120000000000
          Width = 79.032777139999990000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Faturado')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 567.017625240000000000
          Top = 95.874145120000000000
          Width = 63.914657140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Atendidos')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          Left = 634.401980000000000000
          Top = 95.874145120000000000
          Width = 37.457947140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            '(%)')
          ParentFont = False
        end
      end
      object Footer1: TfrxFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 234.330860000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'Footer1OnBeforePrint'
        object Memo17: TfrxMemoView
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
          Memo.UTF8W = (
            'Clientes Ativos:')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 249.819110000000000000
          Top = 2.000000000000000000
          Width = 275.568337140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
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
          Left = 3.779530000000000000
          Top = 2.000000000000000000
          Width = 71.473717140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 530.047620000000000000
          Top = 2.000000000000000000
          Width = 109.269017140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Faturado:')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBPOSITIVACAO_SINTETICO."VALOR_TOTAL">,MasterData1)]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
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
          Memo.UTF8W = (
            
              '[SUM(<frxDBPOSITIVACAO_SINTETICO."FC_CLIETES_ATIVOS">,MasterData' +
              '1)]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Align = baBottom
          Top = 1.889778425196850000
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
    Version = '5.3.16'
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
    Left = 773
    Top = 383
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
    object RelClientePositivacao: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      OnAfterPrint = 'RelClientePositivacaoOnAfterPrint'
      OnBeforePrint = 'RelClientePositivacaoOnBeforePrint'
      object MasterData1: TfrxMasterData
        FillType = ftBrush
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
          Width = 755.906000000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          ParentFont = False
        end
        object frxDBClienteCLI_ID: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBPOSITIVACAO."CLI_ID"]')
          ParentFont = False
        end
        object frxDBClienteCLI_RSOCIAL_NOME: TfrxMemoView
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
          Memo.UTF8W = (
            '[frxDBPOSITIVACAO."CLI_RSOCIAL_NOME"]')
          ParentFont = False
        end
        object frxDBClienteCLI_FANTASIA_APELIDO: TfrxMemoView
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
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBPOSITIVACAO."PEV_ULTIMO_FATURAMENTO"]')
          ParentFont = False
        end
        object frxDBClienteCLI_LIMITE_CREDITO: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBPOSITIVACAO."PEV_TOTAL_FATURAMENTO"]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBPOSITIVACAO."PEV_TOTAL_ULTIMO_FATURAMENTO"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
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
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBPOSITIVACAO."PEV_TEMPO"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 18.897632910000000000
        Top = 408.189240000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'PageFooter1OnBeforePrint'
        object Memo4: TfrxMemoView
          Top = 1.889763780000010000
          Width = 419.527830000000000000
          Height = 15.118120000000000000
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
          Left = 680.315400000000000000
          Top = 1.889763780000010000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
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
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 192.756030000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'GroupHeader1OnBeforePrint'
        Condition = 'frxDBPOSITIVACAO."COD_QUEBRA"'
        object frxDBPOSITIVACAOPEV_QUEBRA: TfrxMemoView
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
        Height = 22.677180000000000000
        Top = 279.685220000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'GroupFooter1OnBeforePrint'
        object Memo2: TfrxMemoView
          Align = baClient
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
          Left = 251.598640000000000000
          Top = 2.000000000000000000
          Width = 275.568337140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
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
          Left = 531.827150000000000000
          Top = 2.000000000000000000
          Width = 109.269017140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total [frxDBPOSITIVACAO."PEV_QUEBRA"] :')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            ' [SUM(<frxDBPOSITIVACAO."PEV_TOTAL_FATURAMENTO">,MasterData1)]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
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
          Memo.UTF8W = (
            'Clientes Ativos:     [frxDBPOSITIVACAO."CLIENTES_ATIVOS"]')
          ParentFont = False
        end
      end
      object Footer1: TfrxFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 325.039580000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'Footer1OnBeforePrint'
        object Memo17: TfrxMemoView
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
          Memo.UTF8W = (
            'Clientes Ativos:')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 251.598640000000000000
          Top = 2.000000000000000000
          Width = 275.568337140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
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
          Left = 5.559060000000000000
          Top = 2.000000000000000000
          Width = 71.473717140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 531.827150000000000000
          Top = 2.000000000000000000
          Width = 109.269017140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Faturado:')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            ' [SUM(<frxDBPOSITIVACAO."PEV_TOTAL_FATURAMENTO">,MasterData1)]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 113.385826771653500000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'PageHeader1OnBeforePrint'
        object Memo23: TfrxMemoView
          Width = 374.173470000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Listagem Positiva'#231#227'o de Clientes')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 3.779530000000000000
          Top = 30.236240000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vDescPeriodo]')
          ParentFont = False
          WordWrap = False
        end
        object Memo28: TfrxMemoView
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
          Memo.UTF8W = (
            'Emiss'#227'o: [Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo29: TfrxMemoView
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
          Memo.UTF8W = (
            'Hora: [Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo30: TfrxMemoView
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
          Left = 2.731910950000000000
          Top = 93.252010000000000000
          Width = 49.133850940000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 54.385454260000000000
          Top = 93.118149290000000000
          Width = 419.355288100000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Raz'#227'o Social')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 476.803030950000000000
          Top = 93.252010000000000000
          Width = 63.914657140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            #218'ltimo Fatur.')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 675.370130950000000000
          Top = 93.252010000000000000
          Width = 82.812307140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Faturado')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Left = 543.017625240000000000
          Top = 93.397031430000000000
          Width = 82.812307140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total '#218'lt. Faturam.')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          Left = 627.922387140000000000
          Top = 93.397031430000000000
          Width = 45.017007140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'N'#186' Dias')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 391.850650000000000000
          Width = 359.055350000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 3.779530000000000000
          Top = 51.133889999999990000
          Width = 374.173470000000000000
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
      end
    end
  end
  object fdqryTB_BORDERO_REC: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCliente
    SQL.Strings = (
      'select '
      '    tb_bordero_recebimento.bdr_empresa,'
      '    tb_bordero_recebimento.bdr_id,'
      '    tb_bordero_recebimento.bdr_cliente,'
      '    tb_bordero_recebimento.bdr_dt_lancamento,'
      '    tb_bordero_recebimento.bdr_dt_emissao,'
      '    tb_bordero_recebimento.bdr_quantidade_cheque,'
      '    tb_bordero_recebimento.bdr_valor_cheque,'
      '    tb_bordero_recebimento.bdr_quantidade_recebimento,'
      '    tb_bordero_recebimento.bdr_valor_recebimento,'
      '    tb_bordero_recebimento.bdr_quantidade_credito,'
      '    tb_bordero_recebimento.bdr_valor_credito,'
      '    tb_bordero_recebimento.bdr_quantidade_juros,'
      '    tb_bordero_recebimento.bdr_valor_juros,'
      '    tb_bordero_recebimento.bdr_valor_recebido_dinheiro,'
      '    tb_bordero_recebimento.bdr_valor_recebido_cartao,'
      '    tb_bordero_recebimento.bdr_valor_mov_bancaria,'
      '    tb_bordero_recebimento.bdr_valor_recebido_total,'
      '    tb_bordero_recebimento.bdr_valor_total_receber,'
      '    tb_bordero_recebimento.bdr_usuario,'
      '    tb_bordero_recebimento.bdr_gera_credito,'
      '    tb_bordero_recebimento.bdr_status,'
      '    tb_bordero_recebimento.bdr_caixa,'
      '    tb_bordero_recebimento.bdr_conta'
      'from tb_bordero_recebimento'
      'where '
      '   ('
      '      (tb_bordero_recebimento.bdr_empresa = :bdr_empresa)'
      '   and'
      '      (tb_bordero_recebimento.bdr_id = :bdr_id)'
      '   )')
    Left = 56
    Top = 433
    ParamData = <
      item
        Name = 'BDR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BDR_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_BORDERO_RECBDR_EMPRESA: TIntegerField
      FieldName = 'BDR_EMPRESA'
      Origin = 'BDR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BORDERO_RECBDR_ID: TIntegerField
      FieldName = 'BDR_ID'
      Origin = 'BDR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BORDERO_RECBDR_CLIENTE: TIntegerField
      FieldName = 'BDR_CLIENTE'
      Origin = 'BDR_CLIENTE'
    end
    object fdqryTB_BORDERO_RECBDR_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'BDR_DT_LANCAMENTO'
      Origin = 'BDR_DT_LANCAMENTO'
    end
    object fdqryTB_BORDERO_RECBDR_DT_EMISSAO: TDateField
      FieldName = 'BDR_DT_EMISSAO'
      Origin = 'BDR_DT_EMISSAO'
    end
    object fdqryTB_BORDERO_RECBDR_QUANTIDADE_CHEQUE: TIntegerField
      FieldName = 'BDR_QUANTIDADE_CHEQUE'
      Origin = 'BDR_QUANTIDADE_CHEQUE'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_BORDERO_RECBDR_VALOR_CHEQUE: TBCDField
      FieldName = 'BDR_VALOR_CHEQUE'
      Origin = 'BDR_VALOR_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RECBDR_QUANTIDADE_RECEBIMENTO: TIntegerField
      FieldName = 'BDR_QUANTIDADE_RECEBIMENTO'
      Origin = 'BDR_QUANTIDADE_RECEBIMENTO'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_BORDERO_RECBDR_VALOR_RECEBIMENTO: TBCDField
      FieldName = 'BDR_VALOR_RECEBIMENTO'
      Origin = 'BDR_VALOR_RECEBIMENTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RECBDR_QUANTIDADE_CREDITO: TIntegerField
      FieldName = 'BDR_QUANTIDADE_CREDITO'
      Origin = 'BDR_QUANTIDADE_CREDITO'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_BORDERO_RECBDR_VALOR_CREDITO: TBCDField
      FieldName = 'BDR_VALOR_CREDITO'
      Origin = 'BDR_VALOR_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RECBDR_QUANTIDADE_JUROS: TIntegerField
      FieldName = 'BDR_QUANTIDADE_JUROS'
      Origin = 'BDR_QUANTIDADE_JUROS'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_BORDERO_RECBDR_VALOR_JUROS: TBCDField
      FieldName = 'BDR_VALOR_JUROS'
      Origin = 'BDR_VALOR_JUROS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RECBDR_USUARIO: TIntegerField
      FieldName = 'BDR_USUARIO'
      Origin = 'BDR_USUARIO'
    end
    object fdqryTB_BORDERO_RECBDR_STATUS: TStringField
      FieldName = 'BDR_STATUS'
      Origin = 'BDR_STATUS'
      Required = True
      Size = 1
    end
    object fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_CARTAO: TBCDField
      FieldName = 'BDR_VALOR_RECEBIDO_CARTAO'
      Origin = 'BDR_VALOR_RECEBIDO_CARTAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO: TBCDField
      FieldName = 'BDR_VALOR_RECEBIDO_DINHEIRO'
      Origin = 'BDR_VALOR_RECEBIDO_DINHEIRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_TOTAL: TBCDField
      DisplayLabel = 'Total Recebido'
      FieldName = 'BDR_VALOR_RECEBIDO_TOTAL'
      Origin = 'BDR_VALOR_RECEBIDO_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RECBDR_VALOR_TOTAL_RECEBER: TBCDField
      FieldName = 'BDR_VALOR_TOTAL_RECEBER'
      Origin = 'BDR_VALOR_TOTAL_RECEBER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RECFC_QTDE_RECEBIMENTO: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'FC_QTDE_RECEBIMENTO'
      DisplayFormat = ',0'
      EditFormat = ',0'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECFC_VALOR_RECEBIMENTO: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_RECEBIMENTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECFC_QTDE_CREDITO: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'FC_QTDE_CREDITO'
      DisplayFormat = ',0'
      EditFormat = ',0'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECFC_VALOR_CREDITO: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECFC_QTDE_JUROS: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'FC_QTDE_JUROS'
      DisplayFormat = ',0'
      EditFormat = ',0'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECFC_VALOR_JUROS: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_JUROS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECFC_QTDE_CHEQUE: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'FC_QTDE_CHEQUE'
      DisplayFormat = ',0'
      EditFormat = ',0'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECFC_VALOR_CHEQUE: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECFC_TOTAL_RECEBIDO: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_RECEBIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECFC_TOTAL_DIFERENCA: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_DIFERENCA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECFC_TOTAL_RECEBER: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_RECEBER'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECBDR_GERA_CREDITO: TStringField
      DisplayLabel = 'Gera Cr'#233'dito'
      FieldName = 'BDR_GERA_CREDITO'
      Origin = 'BDR_GERA_CREDITO'
      Size = 1
    end
    object fdqryTB_BORDERO_RECBDR_VALOR_MOV_BANCARIA: TBCDField
      FieldName = 'BDR_VALOR_MOV_BANCARIA'
      Origin = 'BDR_VALOR_MOV_BANCARIA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RECFC_VALOR_MOV_BANCARIA: TCurrencyField
      DisplayLabel = 'Mov. Banc'#225'ria'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_MOV_BANCARIA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_BORDERO_RECBDR_CAIXA: TIntegerField
      DisplayLabel = 'Caixa'
      FieldName = 'BDR_CAIXA'
      Origin = 'BDR_CAIXA'
    end
    object fdqryTB_BORDERO_RECBDR_CONTA: TIntegerField
      DisplayLabel = 'Conta'
      FieldName = 'BDR_CONTA'
      Origin = 'BDR_CONTA'
    end
    object fdqryTB_BORDERO_RECFC_VALOR_MULTA_REC: TCurrencyField
      DisplayLabel = 'Multa Recebida'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_MULTA_REC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_BORDERO_RECFC_VALOR_MORA_JUROS: TCurrencyField
      DisplayLabel = 'Mora Juros'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_MORA_JUROS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_BORDERO_RECFC_TOTAL_DESCONTO: TCurrencyField
      DisplayLabel = 'Valor Desconto'
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_BORDERO_RECFC_VALOR_JUROS_REC: TCurrencyField
      DisplayLabel = 'Valor Juros REce'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_JUROS_REC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_BORDERO_RECFC_VALOR_DESCONTO_CONCEDIDO: TCurrencyField
      DisplayLabel = 'Desconto Concedido'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_DESCONTO_CONCEDIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
  end
  object dsTB_BORDERO_REC: TDataSource
    DataSet = fdqryTB_BORDERO_REC
    Left = 56
    Top = 481
  end
  object frxdbdtstIMPRIMIR_RECEBIMENTO: TfrxDBDataset
    UserName = 'frxDBDatasetIMPRIMIR_RECEBIMENTO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'REC_ID=REC_ID'
      'REC_ORIGEM=REC_ORIGEM'
      'REC_ID_ORIGEM=REC_ID_ORIGEM'
      'REC_CLIENTE=REC_CLIENTE'
      'REC_DT_LANCAMENTO=REC_DT_LANCAMENTO'
      'REC_DT_VENCIMENTO=REC_DT_VENCIMENTO'
      'VALOR_ABERTO=VALOR_ABERTO'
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
      'REC_TIPO=REC_TIPO')
    DataSet = fdqryIMPRIMIR_RECEBIMENTO
    BCDToCurrency = False
    Left = 1161
    Top = 80
  end
  object frxIMPRIMIR_RECEBIMENTO: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintMode = pmSplit
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42425.726429004600000000
    ReportOptions.LastChange = 42871.622268807870000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure Footer1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '                               '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 1161
    Top = 132
    Datasets = <
      item
        DataSet = frxdbdtstIMPRIMIR_RECEBIMENTO
        DataSetName = 'frxDBDatasetIMPRIMIR_RECEBIMENTO'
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
    object ImpressaoTicketRecebimentoClientes: TfrxReportPage
      PaperWidth = 77.000000000000000000
      PaperHeight = 10000.000000000000000000
      PaperSize = 256
      LeftMargin = 1.000000000000000000
      RightMargin = 2.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 10.000000000000000000
      EndlessHeight = True
      PrintIfEmpty = False
      ResetPageNumbers = True
      object Header1: TfrxHeader
        FillType = ftBrush
        Height = 18.897637800000000000
        Top = 302.362400000000000000
        Width = 279.685220000000000000
        object Memo24: TfrxMemoView
          Align = baClient
          Width = 279.685220000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 0.921259840000000000
          Top = 2.000699469999972000
          Width = 59.716535433070900000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'N'#186' DCTO')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 206.905511810000000000
          Top = 2.000699469999972000
          Width = 64.251968500000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'VL. DOCTO')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 63.000000000000000000
          Top = 1.637600000000020000
          Width = 69.921259840000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'DT EMISSAO')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 135.000000000000000000
          Top = 1.637600000000020000
          Width = 69.921247640000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'VENCIMENTO')
          ParentFont = False
        end
      end
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        Height = 73.700784960000000000
        Top = 18.897650000000000000
        Width = 279.685220000000000000
        OnBeforePrint = 'ReportTitle1OnBeforePrint'
        object Memo2: TfrxMemoView
          Left = 0.921259840000000000
          Width = 270.236220470000000000
          Height = 26.456710000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            '[vEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmDadosEmpresa: TfrxMemoView
          Left = 0.921259840000000000
          Top = 27.292826190000000000
          Width = 270.236220470000000000
          Height = 45.354360000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vDadosEmpresa]')
          ParentFont = False
        end
      end
      object Recebimentos: TfrxMasterData
        FillType = ftBrush
        Height = 18.897637800000000000
        Top = 343.937230000000000000
        Width = 279.685220000000000000
        DataSet = frxdbdtstIMPRIMIR_RECEBIMENTO
        DataSetName = 'frxDBDatasetIMPRIMIR_RECEBIMENTO'
        RowCount = 0
        object Memo15: TfrxMemoView
          Left = 0.921259840000000000
          Top = 1.889763780000010000
          Width = 59.716535430000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstIMPRIMIR_RECEBIMENTO
          DataSetName = 'frxDBDatasetIMPRIMIR_RECEBIMENTO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_RECEBIMENTO."REC_ID"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 206.905511810000000000
          Top = 1.889763780000010000
          Width = 64.251968500000000000
          Height = 15.118110240000000000
          DataField = 'VALOR_ABERTO'
          DataSet = frxdbdtstIMPRIMIR_RECEBIMENTO
          DataSetName = 'frxDBDatasetIMPRIMIR_RECEBIMENTO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_RECEBIMENTO."VALOR_ABERTO"]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 63.000000000000000000
          Top = 1.889763780000010000
          Width = 69.921247640000000000
          Height = 15.118110240000000000
          DataField = 'REC_DT_LANCAMENTO'
          DataSet = frxdbdtstIMPRIMIR_RECEBIMENTO
          DataSetName = 'frxDBDatasetIMPRIMIR_RECEBIMENTO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_RECEBIMENTO."REC_DT_LANCAMENTO"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 135.000000000000000000
          Top = 1.889763780000010000
          Width = 69.921247640000000000
          Height = 15.118110240000000000
          DataField = 'REC_DT_VENCIMENTO'
          DataSet = frxdbdtstIMPRIMIR_RECEBIMENTO
          DataSetName = 'frxDBDatasetIMPRIMIR_RECEBIMENTO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_RECEBIMENTO."REC_DT_VENCIMENTO"]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 39.307086614173200000
        Top = 117.165430000000000000
        Width = 279.685220000000000000
        object Memo6: TfrxMemoView
          Align = baClient
          Width = 279.685220000000000000
          Height = 39.307086614173200000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo16: TfrxMemoView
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
          Left = 0.921259840000000000
          Top = 22.889763780000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'DATA: [Date]    [Time]')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          Left = 0.921259840000000000
          Top = 1.889763779999996000
          Width = 270.236220470000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'EXTRATO DA CONTA')
          ParentFont = False
        end
      end
      object Footer1: TfrxFooter
        FillType = ftBrush
        Height = 20.787372280000000000
        Top = 385.512060000000000000
        Width = 279.685220000000000000
        OnBeforePrint = 'Footer1OnBeforePrint'
        object Memo23: TfrxMemoView
          Align = baClient
          Width = 279.685220000000000000
          Height = 20.787372280000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 174.779532440000000000
          Top = 2.161002629999985000
          Width = 96.377947870000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetIMPRIMIR_RECEBIMENTO."VALOR_ABERTO">,Recebimen' +
              'tos)]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 0.921259840000000000
          Top = 2.161002629999985000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haBlock
          Memo.UTF8W = (
            'TOTAL DO DEBITO:')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 73.453308570000000000
        Top = 468.661720000000000000
        Width = 279.685220000000000000
        object Memo53: TfrxMemoView
          Left = 0.755905510000000000
          Top = 0.755905509999990900
          Width = 266.456690470000000000
          Height = 68.371334210000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            ''
            'OBRIGADO PELA PREFERENCIA'
            'VOLTE SEMPRE!'
            ''
            '.')
          ParentFont = False
        end
      end
      object ColumnHeader1: TfrxColumnHeader
        FillType = ftBrush
        Height = 63.496062990000000000
        Top = 177.637910000000000000
        Width = 279.685220000000000000
        object frxDBDtsCupomCLI_RSOCIAL_NOME: TfrxMemoView
          Left = 0.921259840000000000
          Top = 0.619665709999992400
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = DMOrcamento.frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            
              'CLIENTE: [frxDBDatasetIMPRIMIR_RECEBIMENTO."REC_CLIENTE"] - [frx' +
              'DBDatasetIMPRIMIR_RECEBIMENTO."CLI_RSOCIAL_NOME"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo8: TfrxMemoView
          Left = 0.921259840000000000
          Top = 15.823666229999990000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = DMOrcamento.frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            
              '[frxDBDatasetIMPRIMIR_RECEBIMENTO."CLI_ENDERECO"], [<frxDBDatase' +
              'tIMPRIMIR_RECEBIMENTO."CLI_NUMERO">]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo10: TfrxMemoView
          Left = 0.921259840000000000
          Top = 30.613139920000010000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = DMOrcamento.frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetIMPRIMIR_RECEBIMENTO."CLI_BAIRRO">] - [<frxDBDatas' +
              'etIMPRIMIR_RECEBIMENTO."CLI_CIDADE">]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo11: TfrxMemoView
          Left = 0.921259840000000000
          Top = 45.455245179999990000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = DMOrcamento.frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            
              '[frxDBDatasetIMPRIMIR_RECEBIMENTO."EST_SIGLA"] - [frxDBDatasetIM' +
              'PRIMIR_RECEBIMENTO."CLI_CEP"] - TEL: [frxDBDatasetIMPRIMIR_RECEB' +
              'IMENTO."CLI_TELEFONE"]')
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
    end
  end
  object fdqryIMPRIMIR_RECEBIMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCliente
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_origem,'
      '    tb_recebimento.rec_tipo,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_id_origem,'
      '    tb_recebimento.rec_cliente,'
      '    tb_recebimento.rec_dt_lancamento,'
      '    tb_recebimento.rec_dt_vencimento,'
      
        '    (select coalesce(valor_aberto, 0) from sp_recebimento_aberto' +
        '(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date' +
        ')) as VALOR_ABERTO,'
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
      'from tb_recebimento'
      
        '   left outer join tb_cliente on (tb_recebimento.rec_empresa = t' +
        'b_cliente.cli_empresa) and (tb_recebimento.rec_cliente = tb_clie' +
        'nte.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_cliente = :rec_cliente)'
      '   and'
      '      (tb_recebimento.rec_selecionado = '#39'S'#39')'
      '   and'
      '      ((tb_recebimento.rec_status = '#39'AB'#39')'
      '   or'
      '      (tb_recebimento.rec_status = '#39'PB'#39'))'
      '   )'
      'order by tb_recebimento.rec_dt_vencimento')
    Left = 1161
    Top = 27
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
    object fdqryIMPRIMIR_RECEBIMENTOREC_ID: TIntegerField
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_RECEBIMENTOREC_ORIGEM: TStringField
      FieldName = 'REC_ORIGEM'
      Origin = 'REC_ORIGEM'
      Required = True
      Size = 30
    end
    object fdqryIMPRIMIR_RECEBIMENTOREC_ID_ORIGEM: TIntegerField
      FieldName = 'REC_ID_ORIGEM'
      Origin = 'REC_ID_ORIGEM'
    end
    object fdqryIMPRIMIR_RECEBIMENTOREC_CLIENTE: TIntegerField
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
    end
    object fdqryIMPRIMIR_RECEBIMENTOREC_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'REC_DT_LANCAMENTO'
      Origin = 'REC_DT_LANCAMENTO'
    end
    object fdqryIMPRIMIR_RECEBIMENTOREC_DT_VENCIMENTO: TDateField
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object fdqryIMPRIMIR_RECEBIMENTOVALOR_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_ABERTO'
      Origin = 'VALOR_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_RECEBIMENTOCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIMIR_RECEBIMENTOCLI_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryIMPRIMIR_RECEBIMENTOCLI_IE_RG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_IE_RG'
      Origin = 'CLI_IE_RG'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryIMPRIMIR_RECEBIMENTOCLI_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIMIR_RECEBIMENTOCLI_COMPLEMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_COMPLEMENTO'
      Origin = 'CLI_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryIMPRIMIR_RECEBIMENTOCLI_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryIMPRIMIR_RECEBIMENTOCLI_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryIMPRIMIR_RECEBIMENTOCLI_CIDADE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CIDADE'
      Origin = 'CLI_CIDADE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryIMPRIMIR_RECEBIMENTOCLI_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryIMPRIMIR_RECEBIMENTOCLI_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryIMPRIMIR_RECEBIMENTOEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryIMPRIMIR_RECEBIMENTOCID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryIMPRIMIR_RECEBIMENTOREC_TIPO: TStringField
      FieldName = 'REC_TIPO'
      Origin = 'REC_TIPO'
      Size = 2
    end
  end
  object fdmmtImprimeItensCompras: TFDMemTable
    Active = True
    FieldDefs = <
      item
        Name = 'ORIGEM'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'ID_ORIGEM'
        DataType = ftInteger
      end
      item
        Name = 'CODIGO'
        DataType = ftInteger
      end
      item
        Name = 'DESCRICAO'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'QUANTIDADE'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'VALOR_UNITARIO'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'VALOR_TOTAL'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'DT_EMISSAO'
        DataType = ftDate
      end>
    IndexDefs = <>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Left = 1161
    Top = 181
    object fdqryImprimeItensComprasORIGEM: TStringField
      FieldName = 'ORIGEM'
    end
    object fdqryImprimeItensComprasID_ORIGEM: TIntegerField
      FieldName = 'ID_ORIGEM'
    end
    object fdqryImprimeItensComprasCODIGO: TIntegerField
      FieldName = 'CODIGO'
    end
    object fdqryImprimeItensComprasDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Size = 50
    end
    object fdqryImprimeItensComprasQUANTIDADE: TCurrencyField
      FieldName = 'QUANTIDADE'
    end
    object fdqryImprimeItensComprasVALOR_UNITARIO: TCurrencyField
      FieldName = 'VALOR_UNITARIO'
    end
    object fdqryImprimeItensComprasVALOR_TOTAL: TCurrencyField
      FieldName = 'VALOR_TOTAL'
    end
    object fdqryImprimeItensComprasDT_EMISSAO: TDateField
      FieldName = 'DT_EMISSAO'
    end
  end
  object frxdbdtstITENS_COMPRADOS: TfrxDBDataset
    UserName = 'frxDBDatasetITENS_COMPRADOS'
    CloseDataSource = False
    FieldAliases.Strings = (
      'ORIGEM=ORIGEM'
      'ID_ORIGEM=ID_ORIGEM'
      'CODIGO=CODIGO'
      'DESCRICAO=DESCRICAO'
      'QUANTIDADE=QUANTIDADE'
      'VALOR_UNITARIO=VALOR_UNITARIO'
      'VALOR_TOTAL=VALOR_TOTAL'
      'DT_EMISSAO=DT_EMISSAO')
    DataSet = fdmmtImprimeItensCompras
    BCDToCurrency = False
    Left = 1161
    Top = 285
  end
  object frxImprimirItensRecibo: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintMode = pmSplit
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42425.726429004600000000
    ReportOptions.LastChange = 42871.622036678250000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'begin'
      ''
      'end.')
    Left = 1161
    Top = 333
    Datasets = <
      item
        DataSet = frxdbdtstDAOS_CLIENTE
        DataSetName = 'frxDBDatasetDADOS_CLIENTE'
      end
      item
        DataSet = frxdbdtstITENS_COMPRADOS
        DataSetName = 'frxDBDatasetITENS_COMPRADOS'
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
    object ImpressaoTicketItensCompradosClientes: TfrxReportPage
      PaperWidth = 77.000000000000000000
      PaperHeight = 10000.000000000000000000
      PaperSize = 256
      LeftMargin = 1.000000000000000000
      RightMargin = 2.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 10.000000000000000000
      EndlessHeight = True
      PrintIfEmpty = False
      ResetPageNumbers = True
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        Height = 73.700784960000000000
        Top = 18.897650000000000000
        Width = 279.685220000000000000
        OnBeforePrint = 'ReportTitle1OnBeforePrint'
        object Memo2: TfrxMemoView
          Left = 0.921259840000000000
          Width = 270.236220470000000000
          Height = 26.456710000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            '[vEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmDadosEmpresa: TfrxMemoView
          Left = 0.921259840000000000
          Top = 27.292826190000000000
          Width = 270.236220470000000000
          Height = 45.354360000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vDadosEmpresa]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 39.685029610000000000
        Top = 117.165430000000000000
        Width = 279.685220000000000000
        object Memo6: TfrxMemoView
          Align = baClient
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
          Left = 0.921259840000000000
          Top = 22.889763780000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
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
          Left = 0.921259840000000000
          Top = 1.889763779999996000
          Width = 270.236220470000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'LISTAGEM DE ITENS COMPRADOS')
          ParentFont = False
        end
      end
      object Footer1: TfrxFooter
        FillType = ftBrush
        Height = 18.897618270000000000
        Top = 419.527830000000000000
        Width = 279.685220000000000000
        object Memo23: TfrxMemoView
          Align = baClient
          Width = 279.685220000000000000
          Height = 18.897618270000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo5: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetITENS_COMPRADOS."VALOR_TOTAL">,ItensOrcamento)' +
              ']')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 0.921259840000000000
          Top = 2.161002629999985000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haBlock
          Memo.UTF8W = (
            'VALOR TOTAL:')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 73.453308570000100000
        Top = 498.897960000000000000
        Width = 279.685220000000000000
        object Memo53: TfrxMemoView
          Left = 0.755905510000000000
          Top = 0.755905509999934100
          Width = 266.456690470000000000
          Height = 68.371334210000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            ''
            'NAO E VALIDO COMO DOCUMENTO FISCAL'
            'OBRIGADO PELA PREFERENCIA'
            'VOLTE SEMPRE!'
            '.')
          ParentFont = False
        end
      end
      object ColumnHeader1: TfrxColumnHeader
        FillType = ftBrush
        Height = 63.496062990000000000
        Top = 181.417440000000000000
        Width = 279.685220000000000000
        object frxDBDtsCupomCLI_RSOCIAL_NOME: TfrxMemoView
          Left = 0.921259840000000000
          Top = 0.619665709999992400
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = DMOrcamento.frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            
              'CLIENTE: [frxDBDatasetDADOS_CLIENTE."CLI_ID"] - [frxDBDatasetDAD' +
              'OS_CLIENTE."CLI_RSOCIAL_NOME"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo8: TfrxMemoView
          Left = 0.921259840000000000
          Top = 15.823666229999990000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = DMOrcamento.frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetDADOS_CLIENTE."CLI_ENDERECO">], [<frxDBDatasetDADO' +
              'S_CLIENTE."CLI_NUMERO">]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo10: TfrxMemoView
          Left = 0.921259840000000000
          Top = 30.613139920000010000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = DMOrcamento.frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetDADOS_CLIENTE."CLI_BAIRRO">] - [<frxDBDatasetDADOS' +
              '_CLIENTE."CID_NOME">]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo11: TfrxMemoView
          Left = 0.921259840000000000
          Top = 45.455245179999990000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = DMOrcamento.frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            
              '[frxDBDatasetDADOS_CLIENTE."EST_SIGLA"] - [frxDBDatasetDADOS_CLI' +
              'ENTE."CLI_CEP"] - TEL: [frxDBDatasetDADOS_CLIENTE."CLI_TELEFONE"' +
              ']')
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
        Height = 35.308758940000000000
        Top = 306.141930000000000000
        Width = 279.685220000000000000
        object Memo24: TfrxMemoView
          Align = baClient
          Width = 279.685220000000000000
          Height = 35.308758940000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 0.921259840000000000
          Top = 17.737541580000030000
          Width = 72.092911050000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'C'#211'DIGO')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 73.921259840000000000
          Top = 2.000699469999972000
          Width = 194.645620470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'DESCRI'#199#195'O DO PRODUTO')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 73.921259840000000000
          Top = 17.737541580000030000
          Width = 54.803159370000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'QTDE')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 129.526315790000000000
          Top = 17.737541580000030000
          Width = 66.897635350000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'UNIT.(R$)')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 196.755810310000000000
          Top = 17.737541580000030000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'VL. ITEM(R$)')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 0.921259840000000000
          Top = 2.000699469999972000
          Width = 72.092911050000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'DT EMISS'#195'O')
          ParentFont = False
        end
      end
      object ItensOrcamento: TfrxMasterData
        FillType = ftBrush
        Height = 32.125984250000000000
        Top = 362.834880000000000000
        Width = 279.685220000000000000
        DataSet = frxdbdtstITENS_COMPRADOS
        DataSetName = 'frxDBDatasetITENS_COMPRADOS'
        RowCount = 0
        object Memo3: TfrxMemoView
          Left = 0.921259840000000000
          Top = 15.670848949999990000
          Width = 72.092911050000000000
          Height = 13.606299210000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetITENS_COMPRADOS."CODIGO"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 73.921259840000000000
          Top = 0.934006839999995000
          Width = 194.645620470000000000
          Height = 13.606299210000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetITENS_COMPRADOS."DESCRICAO"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 73.921259840000000000
          Top = 15.670848949999990000
          Width = 54.803159370000000000
          Height = 13.606299210000000000
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetITENS_COMPRADOS."QUANTIDADE"]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 133.305845790000000000
          Top = 15.670848949999990000
          Width = 63.118105350000000000
          Height = 13.606299210000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetITENS_COMPRADOS."VALOR_UNITARIO"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 196.755810310000000000
          Top = 15.670848949999990000
          Width = 71.811070000000000000
          Height = 13.606299210000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetITENS_COMPRADOS."VALOR_TOTAL"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Top = 0.934006839999995000
          Width = 72.092911050000000000
          Height = 13.606299210000000000
          DataField = 'DT_EMISSAO'
          DataSet = frxdbdtstITENS_COMPRADOS
          DataSetName = 'frxDBDatasetITENS_COMPRADOS'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetITENS_COMPRADOS."DT_EMISSAO"]')
          ParentFont = False
        end
      end
    end
  end
  object frxdbdtstDAOS_CLIENTE: TfrxDBDataset
    UserName = 'frxDBDatasetDADOS_CLIENTE'
    CloseDataSource = False
    FieldAliases.Strings = (
      'CLI_EMPRESA=CLI_EMPRESA'
      'CLI_ID=CLI_ID'
      'CLI_TIPO_PESSOA=CLI_TIPO_PESSOA'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'CLI_FANTASIA_APELIDO=CLI_FANTASIA_APELIDO'
      'CLI_CNPJ_CPF=CLI_CNPJ_CPF'
      'CLI_IE_RG=CLI_IE_RG'
      'CLI_ENDERECO=CLI_ENDERECO'
      'CLI_COMPLEMENTO=CLI_COMPLEMENTO'
      'CLI_NUMERO=CLI_NUMERO'
      'CLI_BAIRRO=CLI_BAIRRO'
      'CLI_CIDADE=CLI_CIDADE'
      'CLI_CEP=CLI_CEP'
      'CLI_TELEFONE=CLI_TELEFONE'
      'CLI_FAX=CLI_FAX'
      'CLI_CELULAR=CLI_CELULAR'
      'CLI_EMAIL=CLI_EMAIL'
      'CLI_CONTATO=CLI_CONTATO'
      'CLI_DT_CADASTRO=CLI_DT_CADASTRO'
      'CLI_DT_NASCIMENTO=CLI_DT_NASCIMENTO'
      'CLI_STATUS=CLI_STATUS'
      'CLI_LIMITE_CREDITO=CLI_LIMITE_CREDITO'
      'CLI_NACIONALIDADE=CLI_NACIONALIDADE'
      'CLI_ESTADO_CIVIL=CLI_ESTADO_CIVIL'
      'CLI_PROFISSAO=CLI_PROFISSAO'
      'CLI_COMPRADOR_AUTORIZADO_1=CLI_COMPRADOR_AUTORIZADO_1'
      'CLI_COMPRADOR_AUTORIZADO_2=CLI_COMPRADOR_AUTORIZADO_2'
      'CLI_TEL_COMP_AUTORIZADO_1=CLI_TEL_COMP_AUTORIZADO_1'
      'CLI_TEL_COMP_AUTORIZADO_2=CLI_TEL_COMP_AUTORIZADO_2'
      'CLI_VENDEDOR=CLI_VENDEDOR'
      'VDR_FANTASIA_APELIDO=VDR_FANTASIA_APELIDO'
      'EST_SIGLA=EST_SIGLA'
      'CID_NOME=CID_NOME'
      'CLI_REGIAO=CLI_REGIAO'
      'CLI_OBSERVACAO=CLI_OBSERVACAO'
      'REG_DESCRICAO=REG_DESCRICAO'
      'CLI_DT_INICIO=CLI_DT_INICIO'
      'CLIG_DESCRICAO=CLIG_DESCRICAO'
      'CLI_GRUPO=CLI_GRUPO')
    DataSet = fdqryLISTA_CLIENTE
    BCDToCurrency = False
    Left = 1161
    Top = 233
  end
  object frxdbdtstREL_OCORRENCIA_PECA: TfrxDBDataset
    UserName = 'frxDBREL_PECAS_CLIENTE'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PCA_EMPRESA=PCA_EMPRESA'
      'PCA_ID=PCA_ID'
      'PCA_SEQUENCIA=PCA_SEQUENCIA'
      'PCA_STATUS=PCA_STATUS'
      'PCA_PRODUTO=PCA_PRODUTO'
      'PCA_CLIENTE=PCA_CLIENTE'
      'PCA_DESCRICAO=PCA_DESCRICAO'
      'PCA_NUMERO_SERIE=PCA_NUMERO_SERIE'
      'PCA_QTE_OCORRENCIAS=PCA_QTE_OCORRENCIAS'
      'PCA_NUMERO_MAX=PCA_NUMERO_MAX'
      'PCA_DT_PRIMEIRA_OC=PCA_DT_PRIMEIRA_OC'
      'PCA_DT_ULT_OC=PCA_DT_ULT_OC'
      'PRD_DESCRICAO=PRD_DESCRICAO'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME')
    DataSet = fdqryLISTA_PECA_CLIENTE
    BCDToCurrency = False
    Left = 444
    Top = 431
  end
  object frxREL_OCORRENCIA_PECA: TfrxReport
    Version = '5.3.16'
    ParentReport = 'Repositorio\Minas Rio\Source\View\Rel\RelatorioPadraoRetrato.fr3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42016.732355763900000000
    ReportOptions.LastChange = 42769.544394050930000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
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
    Left = 444
    Top = 479
    Datasets = <
      item
        DataSet = frxdbdtstREL_OCORRENCIA_PECA
        DataSetName = 'frxDBREL_PECAS_CLIENTE'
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
    object RelOcorrenciaPecas: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      OnBeforePrint = 'PageHeader1OnBeforePrint'
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 18.897637800000000000
        Top = 238.110390000000000000
        Width = 755.906000000000000000
        OnAfterPrint = 'MasterData1OnAfterPrint'
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstREL_OCORRENCIA_PECA
        DataSetName = 'frxDBREL_PECAS_CLIENTE'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haCenter
          LineSpacing = 3.000000000000000000
          ParentFont = False
        end
        object frxDBClienteCLI_ID: TfrxMemoView
          Left = 2.731910950000000000
          Top = 1.889763780000010000
          Width = 49.133850940000000000
          Height = 15.118110240000000000
          DataField = 'PCA_ID'
          DataSet = frxdbdtstREL_OCORRENCIA_PECA
          DataSetName = 'frxDBREL_PECAS_CLIENTE'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_PECAS_CLIENTE."PCA_ID"]')
          ParentFont = False
        end
        object frxDBClienteCLI_RSOCIAL_NOME: TfrxMemoView
          Left = 54.385454260000000000
          Top = 1.889763780000010000
          Width = 456.566929133858300000
          Height = 15.118110240000000000
          DataField = 'PRD_DESCRICAO'
          DataSet = frxdbdtstREL_OCORRENCIA_PECA
          DataSetName = 'frxDBREL_PECAS_CLIENTE'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBREL_PECAS_CLIENTE."PRD_DESCRICAO"]')
          ParentFont = False
        end
        object frxDBClienteCLI_FANTASIA_APELIDO: TfrxMemoView
          Left = 701.017625240000000000
          Top = 1.889763780000010000
          Width = 52.576067140000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_POSITIVACAO_SINTETICO
          DataSetName = 'frxDBPOSITIVACAO_SINTETICO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            
              '[<frxDBREL_PECAS_CLIENTE."PCA_QTE_OCORRENCIAS">] de [frxDBREL_PE' +
              'CAS_CLIENTE."PCA_NUMERO_MAX"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 631.803030950000000000
          Top = 1.889763780000010000
          Width = 67.694187140000010000
          Height = 15.118110240000000000
          DataField = 'PCA_DT_ULT_OC'
          DataSet = frxdbdtstREL_OCORRENCIA_PECA
          DataSetName = 'frxDBREL_PECAS_CLIENTE'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBREL_PECAS_CLIENTE."PCA_DT_ULT_OC"]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 513.000000000000000000
          Top = 1.889763780000010000
          Width = 116.828077140000000000
          Height = 15.118110240000000000
          DataField = 'PCA_NUMERO_SERIE'
          DataSet = frxdbdtstREL_OCORRENCIA_PECA
          DataSetName = 'frxDBREL_PECAS_CLIENTE'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBREL_PECAS_CLIENTE."PCA_NUMERO_SERIE"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 18.897632910000000000
        Top = 400.630180000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          Top = 1.889763780000010000
          Width = 419.527830000000000000
          Height = 15.118120000000000000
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
          Left = 680.315400000000000000
          Top = 1.889763780000010000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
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
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 114.897654880000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo23: TfrxMemoView
          Width = 374.173470000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Listagem Ocorr'#234'ncias de Pe'#231'as')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Top = 30.236240000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vDescPeriodo]')
          ParentFont = False
          WordWrap = False
        end
        object Memo28: TfrxMemoView
          Top = 73.252010000000000000
          Width = 147.401670000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Emiss'#227'o: [Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo29: TfrxMemoView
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
          Memo.UTF8W = (
            'Hora: [Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo38: TfrxMemoView
          Left = 391.850650000000000000
          Width = 359.055350000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Top = 51.133889999999990000
          Width = 374.173470000000000000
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
        object Memo12: TfrxMemoView
          Align = baBottom
          Top = 96.000004880000000000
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
          Align = baBottom
          Left = 2.731910950000000000
          Top = 96.000017080000000000
          Width = 49.133850940000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Align = baBottom
          Left = 54.385454260000000000
          Top = 96.000017080000000000
          Width = 456.566929133858300000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Descri'#231#227'o da Pe'#231'a')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Align = baBottom
          Left = 631.803030950000000000
          Top = 96.000017080000000000
          Width = 67.694187140000010000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            #218'lt. Ocorr'#234'ncia')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Align = baBottom
          Left = 701.017625240000000000
          Top = 96.000017080000000000
          Width = 52.576067140000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Qtde / M'#225'x.')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Align = baBottom
          Left = 513.000000000000000000
          Top = 96.000017080000000000
          Width = 116.828077140000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'N'#186' S'#233'rie')
          ParentFont = False
        end
      end
      object Footer1: TfrxFooter
        FillType = ftBrush
        Height = 18.897637795275600000
        Top = 321.260050000000000000
        Width = 755.906000000000000000
        object Memo20: TfrxMemoView
          Top = 2.000000000000000000
          Width = 121.473717140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Tot. Listado: [COUNT(MasterData1)]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 192.756030000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBREL_PECAS_CLIENTE."PCA_CLIENTE"'
        object Memo1: TfrxMemoView
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Memo.UTF8W = (
            'Raz'#227'o Social: [frxDBREL_PECAS_CLIENTE."CLI_RSOCIAL_NOME"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        Height = 18.897637795275600000
        Top = 279.685220000000000000
        Width = 755.906000000000000000
        object Memo2: TfrxMemoView
          Top = 1.314779999999985000
          Width = 121.473717140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Tot. Listado: [COUNT(MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
  object ACBrPrinter: TACBrPosPrinter
    Modelo = ppEscPosEpson
    ConfigBarras.MostrarCodigo = False
    ConfigBarras.LarguraLinha = 0
    ConfigBarras.Altura = 0
    ConfigBarras.Margem = 0
    ConfigQRCode.Tipo = 2
    ConfigQRCode.LarguraModulo = 4
    ConfigQRCode.ErrorLevel = 0
    LinhasEntreCupons = 0
    CortaPapel = False
    Left = 1161
    Top = 392
  end
  object frxREL_PROD_LICITACAO: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43208.456788900500000000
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
    Left = 211
    Top = 481
    Datasets = <
      item
        DataSet = frxdbREL_PROD_LICITACAO
        DataSetName = 'frxDBREL_PROD_LICITACAO'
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
    object RelTabelaPrecoCliente: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 22.897650000000000000
        Top = 136.063080000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbREL_PROD_LICITACAO
        DataSetName = 'frxDBREL_PROD_LICITACAO'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 22.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 0.779530000000000000
          Top = 1.716450000000009000
          Width = 56.488250000000000000
          Height = 18.897650000000000000
          DataField = 'PRPL_PRODUTO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_PROD_LICITACAO."PRPL_PRODUTO"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 60.000000000000000000
          Top = 1.716450000000009000
          Width = 598.488250000000000000
          Height = 18.897650000000000000
          DataField = 'PRD_DESCRICAO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBREL_PROD_LICITACAO."PRD_DESCRICAO"]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 661.417750000000000000
          Top = 1.716450000000009000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DataField = 'PRPL_PRECO_VENDA'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_PROD_LICITACAO."PRPL_PRECO_VENDA"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 24.456710000000000000
        Top = 264.567100000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          Top = 1.000000000000000000
          Height = 22.677180000000000000
          AutoWidth = True
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baRight
          Left = 680.315400000000000000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
        end
      end
      object Header1: TfrxHeader
        FillType = ftBrush
        Height = 93.354330708661400000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo1: TfrxMemoView
          Top = 69.826840000000000000
          Width = 755.906000000000000000
          Height = 22.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 0.779530000000000000
          Top = 3.779530000000001000
          Width = 374.173470000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Listagem Tabela de Cliente')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 0.779530000000000000
          Top = 34.015770000000010000
          Width = 374.173470000000000000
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
          Left = 0.779530000000000000
          Top = 53.031540000000010000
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
          Left = 155.740260000000000000
          Top = 53.031540000000010000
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
          Left = 65.811070000000000000
          Top = 53.031540000000010000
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
          Left = 396.850637800000000000
          Top = 3.779530000000001000
          Width = 359.055118110000000000
          Height = 53.897637800000000000
          Memo.UTF8W = (
            '[vNomeEmpresa]')
        end
        object Memo17: TfrxMemoView
          Left = 196.535560000000000000
          Top = 53.031540000000010000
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
        object Memo2: TfrxMemoView
          Left = 0.779530000000000000
          Top = 71.102350000000000000
          Width = 56.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 60.000000000000000000
          Top = 71.102350000000000000
          Width = 598.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Descri'#231#227'o do Produto')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 661.417750000000000000
          Top = 71.102350000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Pre'#231'o Venda')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 219.212740000000000000
        Width = 755.906000000000000000
        object Memo10: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          Memo.UTF8W = (
            'Qtde Registro: [COUNT(MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
  object frxdbREL_PROD_LICITACAO: TfrxDBDataset
    UserName = 'frxDBREL_PROD_LICITACAO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PRPL_EMPRESA=PRPL_EMPRESA'
      'PRPL_ID=PRPL_ID'
      'PRPL_PRODUTO=PRPL_PRODUTO'
      'PRD_DESCRICAO=PRD_DESCRICAO'
      'PRPL_CLIENTE=PRPL_CLIENTE'
      'PRPL_PRECO_VENDA=PRPL_PRECO_VENDA'
      'PRPL_DATA_INICIO=PRPL_DATA_INICIO'
      'PRPL_DATA_TERMINO=PRPL_DATA_TERMINO'
      'PRPL_TIPO_SERVICO=PRPL_TIPO_SERVICO'
      'TPS_DESCRICAO=TPS_DESCRICAO')
    DataSet = fdqryLISTA_PRECO_LICITACAO
    BCDToCurrency = False
    Left = 211
    Top = 433
  end
  object fdqryREL_CLIENTE_NIVER: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCliente
    SQL.Strings = (
      ''
      'SELECT'
      '  tb_cliente.cli_id,'
      '  tb_cliente.cli_rsocial_nome,'
      '  tb_cliente.cli_fantasia_apelido,'
      
        '  (tb_cliente.cli_telefone || '#39'  '#39' || tb_cliente.cli_celular) as' +
        ' cli_telefone,'
      '  tb_cliente.cli_email,'
      
        '  extract(DAY from tb_cliente.cli_dt_nascimento) as cli_niver_di' +
        'a,'
      
        '  extract(month from tb_cliente.cli_dt_nascimento) as cli_niver_' +
        'mes,'
      
        '  case extract(month from tb_cliente.cli_dt_nascimento) when '#39'1'#39 +
        ' then '#39'JANEIRO'#39
      
        '                                                        when '#39'2'#39 +
        ' then '#39'FEVEREIRO'#39
      
        '                                                        when '#39'3'#39 +
        ' then '#39'MARCO'#39
      
        '                                                        when '#39'4'#39 +
        ' then '#39'ABRIL'#39
      
        '                                                        when '#39'5'#39 +
        ' then '#39'MAIO'#39
      
        '                                                        when '#39'6'#39 +
        ' then '#39'JUNHO'#39
      
        '                                                        when '#39'7'#39 +
        ' then '#39'JULHO'#39
      
        '                                                        when '#39'8'#39 +
        ' then '#39'AGOSTO'#39
      
        '                                                        when '#39'9'#39 +
        ' then '#39'SETEMBRO'#39
      
        '                                                        when '#39'10' +
        #39' then '#39'OUTUBRO'#39
      
        '                                                        when '#39'11' +
        #39' then '#39'NOVEMBRO'#39
      
        '                                                        when '#39'12' +
        #39' then '#39'DEZEMBRO'#39
      '  end as cli_mes_extenso'
      'FROM tb_cliente'
      'WHERE'
      '   ('
      '     (tb_cliente.cli_empresa = :cli_empresa)'
      '   and'
      '     (extract(MONTH from tb_cliente.cli_dt_nascimento) = '#39'12'#39')'
      '   )'
      'order by extract(month from tb_cliente.cli_dt_nascimento),'
      '         extract(DAY from tb_cliente.cli_dt_nascimento)'
      '')
    Left = 773
    Top = 436
    ParamData = <
      item
        Name = 'CLI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryREL_CLIENTE_NIVERCLI_ID: TIntegerField
      FieldName = 'CLI_ID'
      Origin = 'CLI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_CLIENTE_NIVERCLI_RSOCIAL_NOME: TStringField
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryREL_CLIENTE_NIVERCLI_FANTASIA_APELIDO: TStringField
      FieldName = 'CLI_FANTASIA_APELIDO'
      Origin = 'CLI_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryREL_CLIENTE_NIVERCLI_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
      Size = 42
    end
    object fdqryREL_CLIENTE_NIVERCLI_EMAIL: TStringField
      FieldName = 'CLI_EMAIL'
      Origin = 'CLI_EMAIL'
      Size = 50
    end
    object fdqryREL_CLIENTE_NIVERCLI_NIVER_DIA: TSmallintField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_NIVER_DIA'
      Origin = 'CLI_NIVER_DIA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_CLIENTE_NIVERCLI_NIVER_MES: TSmallintField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_NIVER_MES'
      Origin = 'CLI_NIVER_MES'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_CLIENTE_NIVERCLI_MES_EXTENSO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_MES_EXTENSO'
      Origin = 'CLI_MES_EXTENSO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 9
    end
  end
  object frxdbREL_CLIENTE_NIVER: TfrxDBDataset
    UserName = 'frxDBREL_CLIENTE_NIVER'
    CloseDataSource = False
    FieldAliases.Strings = (
      'CLI_ID=CLI_ID'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'CLI_FANTASIA_APELIDO=CLI_FANTASIA_APELIDO'
      'CLI_TELEFONE=CLI_TELEFONE'
      'CLI_EMAIL=CLI_EMAIL'
      'CLI_NIVER_DIA=CLI_NIVER_DIA'
      'CLI_NIVER_MES=CLI_NIVER_MES'
      'CLI_MES_EXTENSO=CLI_MES_EXTENSO')
    DataSet = fdqryREL_CLIENTE_NIVER
    BCDToCurrency = False
    Left = 773
    Top = 485
  end
  object frxREL_CLIENTE_NIVER: TfrxReport
    Version = '5.3.16'
    ParentReport = 'Repositorio\Minas Rio\Source\View\Rel\RelatorioPadraoRetrato.fr3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42016.732355763900000000
    ReportOptions.LastChange = 43263.426714375000000000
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
    Left = 773
    Top = 537
    Datasets = <
      item
        DataSet = frxdbREL_CLIENTE_NIVER
        DataSetName = 'frxDBREL_CLIENTE_NIVER'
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
    object RelClienteAniversario: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      TitleBeforeHeader = False
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 112.385841420000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        PrintOnFirstPage = False
        object Memo2: TfrxMemoView
          Align = baClient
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
        object Memo1: TfrxMemoView
          Left = 32.779527560000000000
          Top = 89.708661420000000000
          Width = 45.354320940000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 79.653543310000000000
          Top = 89.708661420000000000
          Width = 342.346630000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Raz'#227'o Social')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 423.638220000000000000
          Top = 89.708661420000000000
          Width = 152.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Telefone/Celular')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 0.779529999999999900
          Top = 4.456710000000001000
          Width = 374.173470000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Listagem Anivers'#225'rio Cliente')
          ParentFont = False
        end
        object vDescFiltro: TfrxMemoView
          Left = 0.779530000000000000
          Top = 34.692950000000010000
          Width = 374.173470000000000000
          Height = 34.015770000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo9: TfrxMemoView
          Left = 0.779530000000000000
          Top = 68.708720000000000000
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
        object Memo26: TfrxMemoView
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
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Date: TfrxMemoView
          Left = 60.811070000000000000
          Top = 68.708763940000000000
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
        object Time: TfrxMemoView
          Left = 194.094620000000000000
          Top = 68.708720000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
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
        object vNomeEmpresa: TfrxMemoView
          Left = 397.291590000000000000
          Top = 4.456710000000001000
          Width = 359.055350000000000000
          Height = 52.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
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
          Left = 578.000000000000000000
          Top = 90.102350000000000000
          Width = 179.267780000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'E-Mail')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 0.779530000000000000
          Top = 89.708661420000000000
          Width = 30.236200940000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Dia')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 18.897637800000000000
        Top = 238.110390000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbREL_CLIENTE_NIVER
        DataSetName = 'frxDBREL_CLIENTE_NIVER'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'microsoft Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object frxDBClienteCLI_ID: TfrxMemoView
          Left = 0.779530000000000000
          Top = 2.559059999999988000
          Width = 30.236200940000000000
          Height = 13.228346460000000000
          DataField = 'CLI_NIVER_DIA'
          DataSet = frxdbREL_CLIENTE_NIVER
          DataSetName = 'frxDBREL_CLIENTE_NIVER'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBREL_CLIENTE_NIVER."CLI_NIVER_DIA"]')
          ParentFont = False
        end
        object frxDBClienteCLI_RSOCIAL_NOME: TfrxMemoView
          Left = 32.779527560000000000
          Top = 2.559059999999988000
          Width = 45.354320940000000000
          Height = 13.228346460000000000
          DataField = 'CLI_ID'
          DataSet = frxdbREL_CLIENTE_NIVER
          DataSetName = 'frxDBREL_CLIENTE_NIVER'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_CLIENTE_NIVER."CLI_ID"]')
          ParentFont = False
        end
        object frxDBClienteCLI_FANTASIA_APELIDO: TfrxMemoView
          Left = 423.638220000000000000
          Top = 2.559059999999988000
          Width = 152.488250000000000000
          Height = 13.228346460000000000
          DataField = 'CLI_TELEFONE'
          DataSet = frxdbREL_CLIENTE_NIVER
          DataSetName = 'frxDBREL_CLIENTE_NIVER'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBREL_CLIENTE_NIVER."CLI_TELEFONE"]')
          ParentFont = False
        end
        object frxDBClienteCLI_LIMITE_CREDITO: TfrxMemoView
          Left = 578.000000000000000000
          Top = 2.559059999999988000
          Width = 179.267780000000000000
          Height = 13.228346460000000000
          DataField = 'CLI_EMAIL'
          DataSet = frxdbREL_CLIENTE_NIVER
          DataSetName = 'frxDBREL_CLIENTE_NIVER'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBREL_CLIENTE_NIVER."CLI_EMAIL"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 79.653543310000000000
          Top = 2.559059999999988000
          Width = 342.346630000000000000
          Height = 13.228346460000000000
          DataField = 'CLI_RSOCIAL_NOME'
          DataSet = frxdbREL_CLIENTE_NIVER
          DataSetName = 'frxDBREL_CLIENTE_NIVER'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBREL_CLIENTE_NIVER."CLI_RSOCIAL_NOME"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 22.677162910000000000
        Top = 362.834880000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          Top = 1.000000000000000000
          Width = 385.000000000000000000
          Height = 18.897650000000000000
          AutoWidth = True
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baRight
          Left = 680.315400000000000000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 192.756030000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBREL_CLIENTE_NIVER."CLI_NIVER_MES"'
        object Memo10: TfrxMemoView
          Width = 755.906000000000000000
          Height = 20.787401574803150000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Memo.UTF8W = (
            'M'#234's: [frxDBREL_CLIENTE_NIVER."CLI_MES_EXTENSO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 279.685220000000000000
        Width = 755.906000000000000000
        object Memo12: TfrxMemoView
          Left = 0.779530000000000000
          Top = 1.314779999999985000
          Width = 203.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Qtde listada: [COUNT(MasterData1)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
    end
  end
  object fdqryLISTA_HISTORICO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCliente
    SQL.Strings = (
      ' select'
      
        '    tb_hospedagem.hos_apartamento,                              ' +
        '                           '
      
        '    tb_hospedagem.hos_id,                                       ' +
        '                           '
      
        '    tb_hospedagem.hos_dt_chegada,                               ' +
        '                           '
      
        '    tb_hospedagem.hos_hr_chegada,                               ' +
        '                           '
      
        '    tb_hospedagem.hos_dt_saida,                                 ' +
        '                           '
      
        '    tb_hospedagem.hos_hr_saida,                                 ' +
        '                           '
      '    tb_hospedagem.hos_dt_lancamento,'
      '    tb_hospedagem.hos_valor_total'
      ' from tb_hospedagem'
      
        '   left outer join tb_cliente on (tb_hospedagem.hos_empresa = tb' +
        '_cliente.cli_empresa) and (tb_hospedagem.hos_cliente = tb_client' +
        'e.cli_id) '
      
        '   left outer join tb_cidade on (tb_cidade.cid_id = tb_cliente.c' +
        'li_cidade)                                                      ' +
        '          '
      
        '   left outer join tb_estado on (tb_estado.est_id = tb_cidade.ci' +
        'd_estado)                                                       ' +
        '          '
      
        ' where                                                          ' +
        '                            '
      
        '   (                                                            ' +
        '                           '
      '      (tb_hospedagem.hos_empresa = :hos_empresa )'
      
        '   and                                                          ' +
        '                           '
      '      (tb_hospedagem.hos_cliente = :hos_cliente)'
      '   and'
      '      (tb_hospedagem.hos_status = '#39'F'#39')'
      
        '   and                                                          ' +
        '                           '
      
        '      (tb_cliente.cli_tipo_pessoa <> '#39'J'#39')                       ' +
        '                        '
      
        '   )                                                            ' +
        '                           '
      
        '   order by tb_hospedagem.hos_dt_chegada desc, tb_hospedagem.hos' +
        '_apartamento')
    Left = 320
    Top = 132
    ParamData = <
      item
        Name = 'HOS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'HOS_CLIENTE'
        ParamType = ptInput
      end>
    object fdqryLISTA_HISTORICOHOS_APARTAMENTO: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'Apto'
      FieldName = 'HOS_APARTAMENTO'
      Origin = 'HOS_APARTAMENTO'
    end
    object fdqryLISTA_HISTORICOHOS_DT_SAIDA: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Sa'#237'da'
      FieldName = 'HOS_DT_SAIDA'
      Origin = 'HOS_DT_SAIDA'
    end
    object fdqryLISTA_HISTORICOHOS_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'HOS_ID'
      Origin = 'HOS_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_HISTORICOHOS_DT_CHEGADA: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Chegada'
      FieldName = 'HOS_DT_CHEGADA'
      Origin = 'HOS_DT_CHEGADA'
    end
    object fdqryLISTA_HISTORICOHOS_HR_CHEGADA: TTimeField
      Alignment = taCenter
      DisplayLabel = 'Hr. Chegada'
      FieldName = 'HOS_HR_CHEGADA'
      Origin = 'HOS_HR_CHEGADA'
    end
    object fdqryLISTA_HISTORICOHOS_HR_SAIDA: TTimeField
      Alignment = taCenter
      DisplayLabel = 'Hr. Sa'#237'da'
      FieldName = 'HOS_HR_SAIDA'
      Origin = 'HOS_HR_SAIDA'
    end
    object fdqryLISTA_HISTORICOHOS_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor (R$)'
      FieldName = 'HOS_VALOR_TOTAL'
      Origin = 'HOS_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_HISTORICO: TDataSource
    DataSet = fdqryLISTA_HISTORICO
    Left = 320
    Top = 181
  end
  object fdqryLISTAR_CLIENTES_EXPORTACAO: TFDQuery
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
      '   )')
    Left = 444
    Top = 541
    ParamData = <
      item
        Name = 'CLI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTAR_CLIENTES_EXPORTACAOCLI_EMPRESA: TIntegerField
      FieldName = 'CLI_EMPRESA'
      Origin = 'CLI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTAR_CLIENTES_EXPORTACAOCLI_ID: TIntegerField
      FieldName = 'CLI_ID'
      Origin = 'CLI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTAR_CLIENTES_EXPORTACAOCLI_TIPO_PESSOA: TStringField
      FieldName = 'CLI_TIPO_PESSOA'
      Origin = 'CLI_TIPO_PESSOA'
      Size = 1
    end
    object fdqryLISTAR_CLIENTES_EXPORTACAOCLI_RSOCIAL_NOME: TStringField
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryLISTAR_CLIENTES_EXPORTACAOCLI_FANTASIA_APELIDO: TStringField
      FieldName = 'CLI_FANTASIA_APELIDO'
      Origin = 'CLI_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryLISTAR_CLIENTES_EXPORTACAOCLI_CNPJ_CPF: TStringField
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      Size = 14
    end
    object fdqryLISTAR_CLIENTES_EXPORTACAOCLI_IE_RG: TStringField
      FieldName = 'CLI_IE_RG'
      Origin = 'CLI_IE_RG'
      Size = 18
    end
    object fdqryLISTAR_CLIENTES_EXPORTACAOCLI_ENDERECO: TStringField
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      Size = 100
    end
    object fdqryLISTAR_CLIENTES_EXPORTACAOCLI_COMPLEMENTO: TStringField
      FieldName = 'CLI_COMPLEMENTO'
      Origin = 'CLI_COMPLEMENTO'
      Size = 80
    end
    object fdqryLISTAR_CLIENTES_EXPORTACAOCLI_NUMERO: TStringField
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      Size = 10
    end
    object fdqryLISTAR_CLIENTES_EXPORTACAOCLI_BAIRRO: TStringField
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      Size = 50
    end
    object fdqryLISTAR_CLIENTES_EXPORTACAOCLI_CIDADE: TIntegerField
      FieldName = 'CLI_CIDADE'
      Origin = 'CLI_CIDADE'
    end
    object fdqryLISTAR_CLIENTES_EXPORTACAOCLI_CEP: TStringField
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      Size = 10
    end
    object fdqryLISTAR_CLIENTES_EXPORTACAOCLI_TELEFONE: TStringField
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
    end
    object fdqryLISTAR_CLIENTES_EXPORTACAOCLI_FAX: TStringField
      FieldName = 'CLI_FAX'
      Origin = 'CLI_FAX'
    end
    object fdqryLISTAR_CLIENTES_EXPORTACAOCLI_CELULAR: TStringField
      FieldName = 'CLI_CELULAR'
      Origin = 'CLI_CELULAR'
    end
    object fdqryLISTAR_CLIENTES_EXPORTACAOCLI_BLOQUEADO: TStringField
      FieldName = 'CLI_BLOQUEADO'
      Origin = 'CLI_BLOQUEADO'
      Size = 1
    end
    object fdqryLISTAR_CLIENTES_EXPORTACAOCLI_EMAIL: TStringField
      FieldName = 'CLI_EMAIL'
      Origin = 'CLI_EMAIL'
      Size = 50
    end
    object fdqryLISTAR_CLIENTES_EXPORTACAOCLI_CONTATO: TStringField
      FieldName = 'CLI_CONTATO'
      Origin = 'CLI_CONTATO'
      Size = 50
    end
    object fdqryLISTAR_CLIENTES_EXPORTACAOCLI_OBSERVACAO: TStringField
      FieldName = 'CLI_OBSERVACAO'
      Origin = 'CLI_OBSERVACAO'
      Size = 2000
    end
    object fdqryLISTAR_CLIENTES_EXPORTACAOCLI_DT_CADASTRO: TDateField
      FieldName = 'CLI_DT_CADASTRO'
      Origin = 'CLI_DT_CADASTRO'
    end
    object fdqryLISTAR_CLIENTES_EXPORTACAOCLI_DT_NASCIMENTO: TDateField
      FieldName = 'CLI_DT_NASCIMENTO'
      Origin = 'CLI_DT_NASCIMENTO'
    end
    object fdqryLISTAR_CLIENTES_EXPORTACAOCLI_NACIONALIDADE: TStringField
      FieldName = 'CLI_NACIONALIDADE'
      Origin = 'CLI_NACIONALIDADE'
      Size = 50
    end
    object fdqryLISTAR_CLIENTES_EXPORTACAOCLI_ESTADO_CIVIL: TStringField
      FieldName = 'CLI_ESTADO_CIVIL'
      Origin = 'CLI_ESTADO_CIVIL'
      Size = 50
    end
    object fdqryLISTAR_CLIENTES_EXPORTACAOCLI_PROFISSAO: TStringField
      FieldName = 'CLI_PROFISSAO'
      Origin = 'CLI_PROFISSAO'
      Size = 80
    end
    object fdqryLISTAR_CLIENTES_EXPORTACAOCLI_LIMITE_CREDITO: TBCDField
      FieldName = 'CLI_LIMITE_CREDITO'
      Origin = 'CLI_LIMITE_CREDITO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTAR_CLIENTES_EXPORTACAOCLI_COMPRADOR_AUTORIZADO_1: TStringField
      FieldName = 'CLI_COMPRADOR_AUTORIZADO_1'
      Origin = 'CLI_COMPRADOR_AUTORIZADO_1'
      Size = 200
    end
    object fdqryLISTAR_CLIENTES_EXPORTACAOCLI_COMPRADOR_AUTORIZADO_2: TStringField
      FieldName = 'CLI_COMPRADOR_AUTORIZADO_2'
      Origin = 'CLI_COMPRADOR_AUTORIZADO_2'
      Size = 200
    end
    object fdqryLISTAR_CLIENTES_EXPORTACAOCLI_TEL_COMP_AUTORIZADO_1: TStringField
      FieldName = 'CLI_TEL_COMP_AUTORIZADO_1'
      Origin = 'CLI_TEL_COMP_AUTORIZADO_1'
      Size = 12
    end
    object fdqryLISTAR_CLIENTES_EXPORTACAOCLI_TEL_COMP_AUTORIZADO_2: TStringField
      FieldName = 'CLI_TEL_COMP_AUTORIZADO_2'
      Origin = 'CLI_TEL_COMP_AUTORIZADO_2'
      Size = 12
    end
    object fdqryLISTAR_CLIENTES_EXPORTACAOCLI_ESPECIAL: TStringField
      FieldName = 'CLI_ESPECIAL'
      Origin = 'CLI_ESPECIAL'
      Size = 1
    end
    object fdqryLISTAR_CLIENTES_EXPORTACAOCLI_ESP_PERCENTUAL_DESCONTO: TBCDField
      FieldName = 'CLI_ESP_PERCENTUAL_DESCONTO'
      Origin = 'CLI_ESP_PERCENTUAL_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTAR_CLIENTES_EXPORTACAOCLI_ALTERAR_FORMA_PAGTO: TStringField
      FieldName = 'CLI_ALTERAR_FORMA_PAGTO'
      Origin = 'CLI_ALTERAR_FORMA_PAGTO'
      Size = 1
    end
    object fdqryLISTAR_CLIENTES_EXPORTACAOCLI_AJUSTAR: TStringField
      FieldName = 'CLI_AJUSTAR'
      Origin = 'CLI_AJUSTAR'
      Size = 1
    end
    object fdqryLISTAR_CLIENTES_EXPORTACAOCLI_AJUSTE: TBCDField
      FieldName = 'CLI_AJUSTE'
      Origin = 'CLI_AJUSTE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTAR_CLIENTES_EXPORTACAOCLI_REGIME: TStringField
      FieldName = 'CLI_REGIME'
      Origin = 'CLI_REGIME'
      Size = 1
    end
    object fdqryLISTAR_CLIENTES_EXPORTACAOCLI_STATUS: TStringField
      FieldName = 'CLI_STATUS'
      Origin = 'CLI_STATUS'
      Size = 1
    end
    object fdqryLISTAR_CLIENTES_EXPORTACAOCLI_EDITADO: TStringField
      FieldName = 'CLI_EDITADO'
      Origin = 'CLI_EDITADO'
      Size = 1
    end
    object fdqryLISTAR_CLIENTES_EXPORTACAOCLI_VENDEDOR: TIntegerField
      FieldName = 'CLI_VENDEDOR'
      Origin = 'CLI_VENDEDOR'
    end
  end
end
