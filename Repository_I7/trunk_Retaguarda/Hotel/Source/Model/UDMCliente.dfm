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
      
        '    coalesce(tb_vendedor.vdr_fantasia_apelido, tb_vendedor.vdr_f' +
        'antasia_apelido) as vdr_fantasia_apelido,'
      '    tb_regiao.reg_descricao,'
      '    tb_cliente_grupo.clig_descricao,'
      '    tb_cliente.cli_grupo,'
      '    tb_cliente.cli_nome_mae,'
      '    tb_cliente.cli_convenio,'
      '    tb_convenio.con_descricao'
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
      
        '   left outer join tb_convenio on (tb_cliente.cli_empresa = tb_c' +
        'onvenio.con_empresa) and (tb_cliente.cli_convenio = tb_convenio.' +
        'con_id)'
      'where'
      '   ('
      '      (tb_cliente.cli_empresa = :cli_empresa)'
      '    and'
      '      ((coalesce(tb_cliente.cli_rsocial_nome, '#39#39') <> '#39#39'))'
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
    object fdqryLISTA_CLIENTECLI_CONVENIO: TIntegerField
      DisplayLabel = 'Conv'#234'nio'
      FieldName = 'CLI_CONVENIO'
      Origin = 'CLI_CONVENIO'
    end
    object fdqryLISTA_CLIENTECON_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Conv'#234'nio'
      FieldName = 'CON_DESCRICAO'
      Origin = 'CON_DESCRICAO'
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
      '    tb_cidade.cid_nome    '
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
    object fdqryTB_CLIENTECLI_CONVENIO: TIntegerField
      FieldName = 'CLI_CONVENIO'
      Origin = 'CLI_CONVENIO'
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
    Top = 77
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
    Top = 127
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
    Top = 175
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
    Left = 602
    Top = 223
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
    Top = 127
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
    Top = 175
  end
end
