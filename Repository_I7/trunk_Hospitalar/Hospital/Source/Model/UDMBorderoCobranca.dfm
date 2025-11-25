object DMBorderoCobranca: TDMBorderoCobranca
  Height = 595
  Width = 889
  object fdtrnsBorderoCobranca: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 33
  end
  object fdqryLISTA_BORDERO_COB: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoCobranca
    SQL.Strings = (
      'select '
      '    tb_bordero_cobranca.bdc_empresa,'
      '    tb_bordero_cobranca.bdc_id,'
      '    tb_bordero_cobranca.bdc_dt_lancamento,'
      '    tb_bordero_cobranca.bdc_dt_emissao,'
      '    tb_bordero_cobranca.bdc_status,'
      '    tb_bordero_cobranca.bdc_data_ref,'
      '    tb_bordero_cobranca.bdc_dt_inicio,'
      '    tb_bordero_cobranca.bdc_dt_final,'
      '    tb_usuario.usu_login'
      'from tb_bordero_cobranca'
      
        '   left outer join tb_usuario on (tb_bordero_cobranca.bdc_usuari' +
        'o = tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_bordero_cobranca.bdc_empresa = :bdc_empresa)'
      '    and'
      '      (coalesce(tb_bordero_cobranca.bdc_tipo, '#39'P'#39') = '#39'P'#39')'
      '   )'
      'order by tb_bordero_cobranca.bdc_id desc')
    Left = 80
    Top = 96
    ParamData = <
      item
        Name = 'BDC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_BORDERO_COBBDC_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'BDC_EMPRESA'
      Origin = 'BDC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_COBBDC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'BDC_ID'
      Origin = 'BDC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_COBBDC_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Dt. Lan'#231'amento'
      FieldName = 'BDC_DT_LANCAMENTO'
      Origin = 'BDC_DT_LANCAMENTO'
    end
    object fdqryLISTA_BORDERO_COBBDC_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'BDC_DT_EMISSAO'
      Origin = 'BDC_DT_EMISSAO'
    end
    object fdqryLISTA_BORDERO_COBBDC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'BDC_STATUS'
      Origin = 'BDC_STATUS'
      Required = True
      Size = 2
    end
    object fdqryLISTA_BORDERO_COBUSU_LOGIN: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'USU_LOGIN'
      Origin = 'USU_LOGIN'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_COBBDC_DATA_REF: TDateField
      DisplayLabel = 'Data Refer'#234'ncia'
      FieldName = 'BDC_DATA_REF'
      Origin = 'BDC_DATA_REF'
    end
    object fdqryLISTA_BORDERO_COBBDC_DT_INICIO: TDateField
      DisplayLabel = 'Data Inicial'
      FieldName = 'BDC_DT_INICIO'
      Origin = 'BDC_DT_INICIO'
    end
    object fdqryLISTA_BORDERO_COBBDC_DT_FINAL: TDateField
      DisplayLabel = 'Data Final'
      FieldName = 'BDC_DT_FINAL'
      Origin = 'BDC_DT_FINAL'
    end
  end
  object dsLISTA_BORDERO_COB: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_BORDERO_COB
    Left = 80
    Top = 152
  end
  object fdqryTB_BORDERO_COB: TFDQuery
    OnCalcFields = fdqryTB_BORDERO_COBCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoCobranca
    SQL.Strings = (
      'select *'
      'from tb_bordero_cobranca'
      'where '
      '   ('
      '      (tb_bordero_cobranca.bdc_empresa = :bdc_empresa)'
      '   and '
      '      (tb_bordero_cobranca.bdc_id = :bdc_id)'
      '   )')
    Left = 268
    Top = 96
    ParamData = <
      item
        Name = 'BDC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BDC_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_BORDERO_COBBDC_EMPRESA: TIntegerField
      FieldName = 'BDC_EMPRESA'
      Origin = 'BDC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BORDERO_COBBDC_ID: TIntegerField
      FieldName = 'BDC_ID'
      Origin = 'BDC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BORDERO_COBBDC_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'BDC_DT_LANCAMENTO'
      Origin = 'BDC_DT_LANCAMENTO'
    end
    object fdqryTB_BORDERO_COBBDC_DT_EMISSAO: TDateField
      FieldName = 'BDC_DT_EMISSAO'
      Origin = 'BDC_DT_EMISSAO'
    end
    object fdqryTB_BORDERO_COBBDC_STATUS: TStringField
      FieldName = 'BDC_STATUS'
      Origin = 'BDC_STATUS'
      Required = True
      Size = 2
    end
    object fdqryTB_BORDERO_COBBDC_VALOR: TBCDField
      FieldName = 'BDC_VALOR'
      Origin = 'BDC_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_COBBDC_ANO: TIntegerField
      FieldName = 'BDC_ANO'
      Origin = 'BDC_ANO'
    end
    object fdqryTB_BORDERO_COBBDC_USUARIO: TIntegerField
      FieldName = 'BDC_USUARIO'
      Origin = 'BDC_USUARIO'
    end
    object fdqryTB_BORDERO_COBFC_TOTAL_BORDERO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_BORDERO'
    end
    object fdqryTB_BORDERO_COBBDC_MES: TIntegerField
      FieldName = 'BDC_MES'
      Origin = 'BDC_MES'
    end
    object fdqryTB_BORDERO_COBBDC_VCTO_PRI_PARCELA: TDateField
      FieldName = 'BDC_VCTO_PRI_PARCELA'
      Origin = 'BDC_VCTO_PRI_PARCELA'
    end
    object fdqryTB_BORDERO_COBBDC_VCTO_SEG_PARCELA: TDateField
      FieldName = 'BDC_VCTO_SEG_PARCELA'
      Origin = 'BDC_VCTO_SEG_PARCELA'
    end
    object fdqryTB_BORDERO_COBFC_TOTAL_SELECIONADO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_SELECIONADO'
    end
    object fdqryTB_BORDERO_COBBDC_DATA_REF: TDateField
      FieldName = 'BDC_DATA_REF'
      Origin = 'BDC_DATA_REF'
    end
    object fdqryTB_BORDERO_COBBDC_NR_PARCELAS: TIntegerField
      FieldName = 'BDC_NR_PARCELAS'
      Origin = 'BDC_NR_PARCELAS'
    end
    object fdqryTB_BORDERO_COBBDC_CLI_GRUPO: TIntegerField
      FieldName = 'BDC_CLI_GRUPO'
      Origin = 'BDC_CLI_GRUPO'
    end
    object fdqryTB_BORDERO_COBBDC_TIPO: TStringField
      FieldName = 'BDC_TIPO'
      Origin = 'BDC_TIPO'
      Size = 1
    end
    object fdqryTB_BORDERO_COBBDC_DT_INICIO: TDateField
      FieldName = 'BDC_DT_INICIO'
      Origin = 'BDC_DT_INICIO'
    end
    object fdqryTB_BORDERO_COBBDC_DT_FINAL: TDateField
      FieldName = 'BDC_DT_FINAL'
      Origin = 'BDC_DT_FINAL'
    end
    object fdqryTB_BORDERO_COBBDC_FORMA_PGTO: TIntegerField
      FieldName = 'BDC_FORMA_PGTO'
      Origin = 'BDC_FORMA_PGTO'
    end
  end
  object dsTB_BORDERO_COB: TDataSource
    DataSet = fdqryTB_BORDERO_COB
    Left = 268
    Top = 152
  end
  object fdqryLISTA_BORDERO_COB_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoCobranca
    SQL.Strings = (
      'select '
      '    tb_bordero_cobranca_item.bci_empresa,'
      '    tb_bordero_cobranca_item.bci_bordero_cobranca,'
      '    tb_bordero_cobranca_item.bci_sequencial,'
      '    tb_bordero_cobranca_item.bci_cliente,'
      '    tb_bordero_cobranca_item.bci_vendedor,'
      '    tb_vendedor.vdr_comissao,'
      '    tb_bordero_cobranca_item.bci_valor,'
      '    tb_bordero_cobranca_item.bci_gerar,'
      '    tb_bordero_cobranca_item.bci_dt_emissao,'
      '    tb_bordero_cobranca_item.bci_dt_vcto,'
      '    tb_bordero_cobranca_item.bci_recebimento,'
      '    tb_bordero_cobranca_item.bci_parcela,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_fantasia_apelido,'
      '    tb_cliente.cli_email,'
      '    tb_cidade.cid_nome,'
      '    tb_cliente.cli_telefone,'
      '    tb_cliente.cli_celular,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_bordero_cobranca_item.bci_status,'
      '    tb_recebimento.rec_documento,'
      '    tb_recebimento.rec_status,'
      
        '    (case coalesce(tb_recebimento.rec_status, '#39#39') when '#39'AB'#39' then' +
        ' '#39'NAO'#39
      
        '                                                  when '#39'BX'#39' then' +
        ' '#39'SIM'#39
      
        '                                                  when '#39'BL'#39' then' +
        ' '#39'NAO'#39
      
        '                                                  when '#39'PB'#39' then' +
        ' '#39'PAR'#39
      
        '                                                  when '#39#39' then '#39 +
        'NAO'#39
      '    end) as rec_rcbto,'
      '    tb_bordero_cobranca.bdc_mes'
      'from tb_bordero_cobranca_item'
      
        '   left outer join tb_bordero_cobranca on (tb_bordero_cobranca_i' +
        'tem.bci_empresa = tb_bordero_cobranca.bdc_empresa) and (tb_borde' +
        'ro_cobranca_item.bci_bordero_cobranca = tb_bordero_cobranca.bdc_' +
        'id)'
      
        '   left outer join tb_cliente on (tb_bordero_cobranca_item.bci_e' +
        'mpresa = tb_cliente.cli_empresa) and (tb_bordero_cobranca_item.b' +
        'ci_cliente = tb_cliente.cli_id)'
      
        '   left outer join tb_recebimento on (tb_bordero_cobranca_item.b' +
        'ci_empresa = tb_recebimento.rec_empresa) and (tb_bordero_cobranc' +
        'a_item.bci_recebimento = tb_recebimento.rec_id)'
      
        '   left outer join tb_vendedor on (tb_bordero_cobranca_item.bci_' +
        'empresa = tb_vendedor.vdr_empresa) and (tb_bordero_cobranca_item' +
        '.bci_vendedor = tb_vendedor.vdr_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      'where '
      '   ('
      '      (tb_bordero_cobranca_item.bci_empresa = :bci_empresa)'
      '   and '
      
        '      (tb_bordero_cobranca_item.bci_cobranca_origem = :bci_cobra' +
        'nca_origem)'
      '   and'
      '      (tb_cliente.cli_status <> '#39'I'#39')'
      '   )'
      'order by tb_cliente.cli_fantasia_apelido')
    Left = 80
    Top = 224
    ParamData = <
      item
        Name = 'BCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BCI_COBRANCA_ORIGEM'
        DataType = ftLargeint
        ParamType = ptInput
      end>
    object fdqryLISTA_BORDERO_COB_ITEMBCI_EMPRESA: TIntegerField
      FieldName = 'BCI_EMPRESA'
      Origin = 'BCI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_COB_ITEMBCI_BORDERO_COBRANCA: TIntegerField
      FieldName = 'BCI_BORDERO_COBRANCA'
      Origin = 'BCI_BORDERO_COBRANCA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_COB_ITEMBCI_SEQUENCIAL: TIntegerField
      FieldName = 'BCI_SEQUENCIAL'
      Origin = 'BCI_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_COB_ITEMBCI_CLIENTE: TIntegerField
      FieldName = 'BCI_CLIENTE'
      Origin = 'BCI_CLIENTE'
    end
    object fdqryLISTA_BORDERO_COB_ITEMCID_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cidade'
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_BORDERO_COB_ITEMBCI_VALOR: TBCDField
      FieldName = 'BCI_VALOR'
      Origin = 'BCI_VALOR'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_COB_ITEMBCI_GERAR: TStringField
      Alignment = taCenter
      FieldName = 'BCI_GERAR'
      Origin = 'BCI_GERAR'
      Size = 1
    end
    object fdqryLISTA_BORDERO_COB_ITEMBCI_DT_EMISSAO: TDateField
      Alignment = taCenter
      FieldName = 'BCI_DT_EMISSAO'
      Origin = 'BCI_DT_EMISSAO'
    end
    object fdqryLISTA_BORDERO_COB_ITEMBCI_DT_VCTO: TDateField
      Alignment = taCenter
      FieldName = 'BCI_DT_VCTO'
      Origin = 'BCI_DT_VCTO'
    end
    object fdqryLISTA_BORDERO_COB_ITEMBCI_RECEBIMENTO: TIntegerField
      FieldName = 'BCI_RECEBIMENTO'
      Origin = 'BCI_RECEBIMENTO'
    end
    object fdqryLISTA_BORDERO_COB_ITEMCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_BORDERO_COB_ITEMCLI_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_FANTASIA_APELIDO'
      Origin = 'CLI_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_BORDERO_COB_ITEMBCI_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'BCI_STATUS'
      Origin = 'BCI_STATUS'
      Size = 1
    end
    object fdqryLISTA_BORDERO_COB_ITEMREC_DOCUMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_COB_ITEMREC_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_BORDERO_COB_ITEMCLI_EMAIL: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'E-Mail'
      FieldName = 'CLI_EMAIL'
      Origin = 'CLI_EMAIL'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_BORDERO_COB_ITEMBCI_VENDEDOR: TIntegerField
      FieldName = 'BCI_VENDEDOR'
      Origin = 'BCI_VENDEDOR'
    end
    object fdqryLISTA_BORDERO_COB_ITEMVDR_COMISSAO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_COMISSAO'
      Origin = 'VDR_COMISSAO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_COB_ITEMREC_RCBTO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Recebido'
      FieldName = 'REC_RCBTO'
      Origin = 'REC_RCBTO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 3
    end
    object fdqryLISTA_BORDERO_COB_ITEMBCI_PARCELA: TIntegerField
      FieldName = 'BCI_PARCELA'
      Origin = 'BCI_PARCELA'
    end
    object fdqryLISTA_BORDERO_COB_ITEMCLI_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Telefone'
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_COB_ITEMCLI_CELULAR: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Celular'
      FieldName = 'CLI_CELULAR'
      Origin = 'CLI_CELULAR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_COB_ITEMBDC_MES: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'BDC_MES'
      Origin = 'BDC_MES'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object dsLISTA_BORDERO_COB_ITEM: TDataSource
    DataSet = fdqryLISTA_BORDERO_COB_ITEM
    Left = 80
    Top = 280
  end
  object fdqryLISTA_CLIENTES: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoCobranca
    SQL.Strings = (
      'select '
      '    tb_cliente.cli_id,'
      '    tb_cliente.cli_fantasia_apelido,'
      '    tb_cliente.cli_vendedor,'
      '    tb_cliente.cli_gerar_boletos,'
      '    coalesce(tb_cliente.cli_vcto_boleto, 10) as cli_vcto_boleto,'
      '    tb_cliente.cli_valor_mensalidade,'
      '    tb_cliente.cli_dt_inicio,'
      '    tb_cliente.cli_cnpj_cpf'
      'from tb_cliente'
      'where'
      '  ('
      '   (tb_cliente.cli_empresa = :cli_empresa)'
      '   and'
      '   (tb_cliente.cli_status <> '#39'I'#39')'
      '   and'
      '   (tb_cliente.cli_gerar_boletos = '#39'S'#39')'
      '  )')
    Left = 80
    Top = 344
    ParamData = <
      item
        Name = 'CLI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_CLIENTESCLI_ID: TIntegerField
      FieldName = 'CLI_ID'
      Origin = 'CLI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CLIENTESCLI_GERAR_BOLETOS: TStringField
      FieldName = 'CLI_GERAR_BOLETOS'
      Origin = 'CLI_GERAR_BOLETOS'
      Size = 1
    end
    object fdqryLISTA_CLIENTESCLI_VCTO_BOLETO: TIntegerField
      FieldName = 'CLI_VCTO_BOLETO'
      Origin = 'CLI_VCTO_BOLETO'
    end
    object fdqryLISTA_CLIENTESCLI_VALOR_MENSALIDADE: TBCDField
      FieldName = 'CLI_VALOR_MENSALIDADE'
      Origin = 'CLI_VALOR_MENSALIDADE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CLIENTESCLI_VENDEDOR: TIntegerField
      FieldName = 'CLI_VENDEDOR'
      Origin = 'CLI_VENDEDOR'
    end
    object fdqryLISTA_CLIENTESCLI_FANTASIA_APELIDO: TStringField
      FieldName = 'CLI_FANTASIA_APELIDO'
      Origin = 'CLI_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryLISTA_CLIENTESCLI_DT_INICIO: TDateField
      FieldName = 'CLI_DT_INICIO'
      Origin = 'CLI_DT_INICIO'
    end
  end
  object dsLISTA_CLIENTES: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CLIENTES
    Left = 80
    Top = 400
  end
  object fdqryLISTA_BOLETO_CONF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoCobranca
    SQL.Strings = (
      'select '
      '    tb_boleto_conf.bolc_empresa,'
      '    tb_boleto_conf.bolc_id,'
      '    tb_boleto_conf.bolc_padrao,'
      '    tb_boleto_conf.bolc_banco,'
      '    tb_boleto_conf.bolc_banco_nome,'
      '    tb_boleto_conf.bolc_cedente_nome,'
      '    tb_boleto_conf.bolc_cedente_cnpj_cpf,'
      '    tb_boleto_conf.bolc_cedente_cod,'
      '    tb_boleto_conf.bolc_cedente_agencia,'
      '    tb_boleto_conf.bolc_cedente_agencia_dig,'
      '    tb_boleto_conf.bolc_cedente_conta,'
      '    tb_boleto_conf.bolc_cedente_conta_dig,'
      '    tb_boleto_conf.bolc_cedente_convenio,'
      '    tb_boleto_conf.bolc_cedente_endereco,'
      '    tb_boleto_conf.bolc_cedente_numero,'
      '    tb_boleto_conf.bolc_cedente_compl,'
      '    tb_boleto_conf.bolc_cedente_bairro,'
      '    tb_boleto_conf.bolc_cedente_cidade,'
      '    tb_boleto_conf.bolc_cedente_uf,'
      '    tb_boleto_conf.bolc_cedente_cep,'
      '    tb_boleto_conf.bolc_carteira,'
      '    tb_boleto_conf.bolc_tipo_carteira,'
      '    tb_boleto_conf.bolc_variacao,'
      '    tb_boleto_conf.bolc_caminho_remessa,'
      '    tb_boleto_conf.bolc_caminho_retorno,'
      '    tb_boleto_conf.bolc_caminho_logo,'
      '    tb_boleto_conf.bolc_tipo,'
      '    tb_boleto_conf.bolc_visualizar,'
      '    tb_boleto_conf.bolc_especie_doc,'
      '    tb_boleto_conf.bolc_mensagem,'
      '    tb_boleto_conf.bolc_local_pag,'
      '    tb_boleto_conf.bolc_protesto_tipo,'
      '    tb_boleto_conf.bolc_protesto_dias,'
      '    tb_boleto_conf.bolc_juros_tipo,'
      '    tb_boleto_conf.bolc_juros_valor,'
      '    tb_boleto_conf.bolc_juros_dias,'
      '    tb_boleto_conf.bolc_abat_valor,'
      '    tb_boleto_conf.bolc_abat_dias,'
      '    tb_boleto_conf.bolc_desc_valor,'
      '    tb_boleto_conf.bolc_desc_dias,'
      '    tb_boleto_conf.bolc_multa_tipo, '
      '    tb_boleto_conf.bolc_multa_valor,'
      '    tb_boleto_conf.bolc_layout_conv,'
      
        '    (tb_boleto_conf.bolc_cedente_agencia||'#39'-'#39'||tb_boleto_conf.bo' +
        'lc_cedente_agencia_dig) as agencia,'
      
        '    (tb_boleto_conf.bolc_cedente_conta||'#39'-'#39'||tb_boleto_conf.bolc' +
        '_cedente_conta_dig) as conta,'
      '    tb_boleto_conf.bolc_host,'
      '    tb_boleto_conf.bolc_porta,'
      '    tb_boleto_conf.bolc_email,'
      '    tb_boleto_conf.bolc_senha,'
      '    tb_boleto_conf.bolc_msg_email,'
      '    tb_boleto_conf.bolc_email_ssl,'
      '    tb_boleto_conf.bolc_email_tsl'
      'from tb_boleto_conf'
      'where '
      '   ('
      '      (tb_boleto_conf.bolc_empresa = :bolc_empresa)'
      '    and'
      '      (tb_boleto_conf.bolc_id = :bolc_id)'
      '   )')
    Left = 280
    Top = 344
    ParamData = <
      item
        Name = 'BOLC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BOLC_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_BOLETO_CONFBOLC_EMPRESA: TIntegerField
      FieldName = 'BOLC_EMPRESA'
      Origin = 'BOLC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BOLETO_CONFBOLC_ID: TIntegerField
      DisplayLabel = 'Id.'
      FieldName = 'BOLC_ID'
      Origin = 'BOLC_ID'
      Required = True
    end
    object fdqryLISTA_BOLETO_CONFBOLC_BANCO: TIntegerField
      DisplayLabel = 'Banco'
      FieldName = 'BOLC_BANCO'
      Origin = 'BOLC_BANCO'
      Required = True
    end
    object fdqryLISTA_BOLETO_CONFBOLC_BANCO_NOME: TStringField
      DisplayLabel = 'Nome do Banco'
      FieldName = 'BOLC_BANCO_NOME'
      Origin = 'BOLC_BANCO_NOME'
      Size = 80
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_NOME: TStringField
      DisplayLabel = 'Nome Cedente'
      FieldName = 'BOLC_CEDENTE_NOME'
      Origin = 'BOLC_CEDENTE_NOME'
      Size = 80
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ / CPF'
      FieldName = 'BOLC_CEDENTE_CNPJ_CPF'
      Origin = 'BOLC_CEDENTE_CNPJ_CPF'
      Size = 14
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_COD: TStringField
      DisplayLabel = 'C'#243'd. Cedente'
      FieldName = 'BOLC_CEDENTE_COD'
      Origin = 'BOLC_CEDENTE_COD'
      Size = 10
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_CONVENIO: TStringField
      Alignment = taCenter
      DisplayLabel = 'Conv'#234'nio'
      FieldName = 'BOLC_CEDENTE_CONVENIO'
      Origin = 'BOLC_CEDENTE_CONVENIO'
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_ENDERECO: TStringField
      FieldName = 'BOLC_CEDENTE_ENDERECO'
      Origin = 'BOLC_CEDENTE_ENDERECO'
      Size = 100
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_NUMERO: TStringField
      FieldName = 'BOLC_CEDENTE_NUMERO'
      Origin = 'BOLC_CEDENTE_NUMERO'
      Size = 10
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_COMPL: TStringField
      FieldName = 'BOLC_CEDENTE_COMPL'
      Origin = 'BOLC_CEDENTE_COMPL'
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_BAIRRO: TStringField
      FieldName = 'BOLC_CEDENTE_BAIRRO'
      Origin = 'BOLC_CEDENTE_BAIRRO'
      Size = 50
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_CIDADE: TStringField
      FieldName = 'BOLC_CEDENTE_CIDADE'
      Origin = 'BOLC_CEDENTE_CIDADE'
      Size = 80
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_UF: TStringField
      FieldName = 'BOLC_CEDENTE_UF'
      Origin = 'BOLC_CEDENTE_UF'
      Size = 2
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_CEP: TStringField
      FieldName = 'BOLC_CEDENTE_CEP'
      Origin = 'BOLC_CEDENTE_CEP'
      Size = 10
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CARTEIRA: TStringField
      Alignment = taCenter
      DisplayLabel = 'Carteira'
      FieldName = 'BOLC_CARTEIRA'
      Origin = 'BOLC_CARTEIRA'
      Size = 10
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CAMINHO_REMESSA: TStringField
      FieldName = 'BOLC_CAMINHO_REMESSA'
      Origin = 'BOLC_CAMINHO_REMESSA'
      Size = 200
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CAMINHO_RETORNO: TStringField
      FieldName = 'BOLC_CAMINHO_RETORNO'
      Origin = 'BOLC_CAMINHO_RETORNO'
      Size = 200
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_AGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'BOLC_CEDENTE_AGENCIA'
      Origin = 'BOLC_CEDENTE_AGENCIA'
      Required = True
      Size = 15
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_AGENCIA_DIG: TStringField
      DisplayLabel = 'Dig'
      FieldName = 'BOLC_CEDENTE_AGENCIA_DIG'
      Origin = 'BOLC_CEDENTE_AGENCIA_DIG'
      Size = 1
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_CONTA: TStringField
      DisplayLabel = 'Conta'
      FieldName = 'BOLC_CEDENTE_CONTA'
      Origin = 'BOLC_CEDENTE_CONTA'
      Required = True
      Size = 15
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_CONTA_DIG: TStringField
      DisplayLabel = 'Dig'
      FieldName = 'BOLC_CEDENTE_CONTA_DIG'
      Origin = 'BOLC_CEDENTE_CONTA_DIG'
      Size = 1
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CAMINHO_LOGO: TStringField
      FieldName = 'BOLC_CAMINHO_LOGO'
      Origin = 'BOLC_CAMINHO_LOGO'
      Size = 200
    end
    object fdqryLISTA_BOLETO_CONFBOLC_VISUALIZAR: TStringField
      FieldName = 'BOLC_VISUALIZAR'
      Origin = 'BOLC_VISUALIZAR'
      Size = 1
    end
    object fdqryLISTA_BOLETO_CONFBOLC_ESPECIE_DOC: TStringField
      FieldName = 'BOLC_ESPECIE_DOC'
      Origin = 'BOLC_ESPECIE_DOC'
      Size = 4
    end
    object fdqryLISTA_BOLETO_CONFBOLC_TIPO: TStringField
      FieldName = 'BOLC_TIPO'
      Origin = 'BOLC_TIPO'
      Size = 1
    end
    object fdqryLISTA_BOLETO_CONFBOLC_VARIACAO: TStringField
      DisplayLabel = 'Varia'#231#227'o'
      FieldName = 'BOLC_VARIACAO'
      Origin = 'BOLC_VARIACAO'
      Size = 10
    end
    object fdqryLISTA_BOLETO_CONFBOLC_MENSAGEM: TStringField
      DisplayLabel = 'Mensagem'
      FieldName = 'BOLC_MENSAGEM'
      Origin = 'BOLC_MENSAGEM'
      Size = 2000
    end
    object fdqryLISTA_BOLETO_CONFBOLC_LOCAL_PAG: TStringField
      DisplayLabel = 'Local Pagmento'
      FieldName = 'BOLC_LOCAL_PAG'
      Origin = 'BOLC_LOCAL_PAG'
      Size = 2000
    end
    object fdqryLISTA_BOLETO_CONFBOLC_PROTESTO_TIPO: TStringField
      DisplayLabel = 'Protesto Tipo'
      FieldName = 'BOLC_PROTESTO_TIPO'
      Origin = 'BOLC_PROTESTO_TIPO'
      Size = 1
    end
    object fdqryLISTA_BOLETO_CONFBOLC_PROTESTO_DIAS: TIntegerField
      DisplayLabel = 'Protesto Dias'
      FieldName = 'BOLC_PROTESTO_DIAS'
      Origin = 'BOLC_PROTESTO_DIAS'
    end
    object fdqryLISTA_BOLETO_CONFBOLC_JUROS_TIPO: TStringField
      DisplayLabel = 'Juros Tipo'
      FieldName = 'BOLC_JUROS_TIPO'
      Origin = 'BOLC_JUROS_TIPO'
      Size = 1
    end
    object fdqryLISTA_BOLETO_CONFBOLC_JUROS_VALOR: TBCDField
      DisplayLabel = 'Juros Valor'
      FieldName = 'BOLC_JUROS_VALOR'
      Origin = 'BOLC_JUROS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETO_CONFBOLC_JUROS_DIAS: TIntegerField
      DisplayLabel = 'Juros Dias'
      FieldName = 'BOLC_JUROS_DIAS'
      Origin = 'BOLC_JUROS_DIAS'
    end
    object fdqryLISTA_BOLETO_CONFBOLC_ABAT_VALOR: TBCDField
      DisplayLabel = 'Abatimento Valor'
      FieldName = 'BOLC_ABAT_VALOR'
      Origin = 'BOLC_ABAT_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETO_CONFBOLC_ABAT_DIAS: TIntegerField
      DisplayLabel = 'Abatimento Dias'
      FieldName = 'BOLC_ABAT_DIAS'
      Origin = 'BOLC_ABAT_DIAS'
    end
    object fdqryLISTA_BOLETO_CONFBOLC_DESC_VALOR: TBCDField
      DisplayLabel = 'Desconto Valor'
      FieldName = 'BOLC_DESC_VALOR'
      Origin = 'BOLC_DESC_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETO_CONFBOLC_DESC_DIAS: TIntegerField
      DisplayLabel = 'Desconto Dias'
      FieldName = 'BOLC_DESC_DIAS'
      Origin = 'BOLC_DESC_DIAS'
    end
    object fdqryLISTA_BOLETO_CONFBOLC_MULTA_VALOR: TBCDField
      DisplayLabel = 'Multa Valor'
      FieldName = 'BOLC_MULTA_VALOR'
      Origin = 'BOLC_MULTA_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETO_CONFBOLC_MULTA_TIPO: TStringField
      FieldName = 'BOLC_MULTA_TIPO'
      Origin = 'BOLC_MULTA_TIPO'
      Size = 1
    end
    object fdqryLISTA_BOLETO_CONFBOLC_TIPO_CARTEIRA: TStringField
      DisplayLabel = 'Tipo Carteira'
      FieldName = 'BOLC_TIPO_CARTEIRA'
      Origin = 'BOLC_TIPO_CARTEIRA'
      Size = 1
    end
    object fdqryLISTA_BOLETO_CONFBOLC_LAYOUT_CONV: TStringField
      DisplayLabel = 'Layout '
      FieldName = 'BOLC_LAYOUT_CONV'
      Origin = 'BOLC_LAYOUT_CONV'
      Size = 3
    end
    object fdqryLISTA_BOLETO_CONFBOLC_PADRAO: TStringField
      DisplayLabel = 'Padr'#227'o'
      FieldName = 'BOLC_PADRAO'
      Origin = 'BOLC_PADRAO'
      Size = 1
    end
    object fdqryLISTA_BOLETO_CONFAGENCIA: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'AGENCIA'
      Origin = 'AGENCIA'
      ProviderFlags = []
      ReadOnly = True
      Size = 17
    end
    object fdqryLISTA_BOLETO_CONFCONTA: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Conta'
      FieldName = 'CONTA'
      Origin = 'CONTA'
      ProviderFlags = []
      ReadOnly = True
      Size = 17
    end
    object fdqryLISTA_BOLETO_CONFBOLC_HOST: TStringField
      FieldName = 'BOLC_HOST'
      Origin = 'BOLC_HOST'
      Size = 255
    end
    object fdqryLISTA_BOLETO_CONFBOLC_PORTA: TIntegerField
      FieldName = 'BOLC_PORTA'
      Origin = 'BOLC_PORTA'
    end
    object fdqryLISTA_BOLETO_CONFBOLC_EMAIL: TStringField
      FieldName = 'BOLC_EMAIL'
      Origin = 'BOLC_EMAIL'
      Size = 255
    end
    object fdqryLISTA_BOLETO_CONFBOLC_SENHA: TStringField
      FieldName = 'BOLC_SENHA'
      Origin = 'BOLC_SENHA'
    end
    object fdqryLISTA_BOLETO_CONFBOLC_MSG_EMAIL: TBlobField
      DisplayLabel = 'Msg e-mail'
      FieldName = 'BOLC_MSG_EMAIL'
      Origin = 'BOLC_MSG_EMAIL'
    end
    object fdqryLISTA_BOLETO_CONFBOLC_EMAIL_SSL: TStringField
      FieldName = 'BOLC_EMAIL_SSL'
      Origin = 'BOLC_EMAIL_SSL'
      Size = 1
    end
    object fdqryLISTA_BOLETO_CONFBOLC_EMAIL_TSL: TStringField
      FieldName = 'BOLC_EMAIL_TSL'
      Origin = 'BOLC_EMAIL_TSL'
      Size = 1
    end
  end
  object dsLISTA_BOLETO_CONF: TDataSource
    DataSet = fdqryLISTA_BOLETO_CONF
    Left = 280
    Top = 400
  end
  object fdqryTB_BORDERO_COB_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoCobranca
    SQL.Strings = (
      'select *'
      'from tb_bordero_cobranca_item'
      'where '
      '   ('
      '      (tb_bordero_cobranca_item.bci_empresa = :bci_empresa)'
      '   and '
      
        '      (tb_bordero_cobranca_item.bci_bordero_cobranca = :bci_bord' +
        'ero_cobranca)'
      '   and '
      
        '      (tb_bordero_cobranca_item.bci_sequencial = :bci_sequencial' +
        ')'
      '   )')
    Left = 272
    Top = 224
    ParamData = <
      item
        Name = 'BCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BCI_BORDERO_COBRANCA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'BCI_SEQUENCIAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_BORDERO_COB_ITEMBCI_EMPRESA: TIntegerField
      FieldName = 'BCI_EMPRESA'
      Origin = 'BCI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BORDERO_COB_ITEMBCI_BORDERO_COBRANCA: TIntegerField
      FieldName = 'BCI_BORDERO_COBRANCA'
      Origin = 'BCI_BORDERO_COBRANCA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BORDERO_COB_ITEMBCI_SEQUENCIAL: TIntegerField
      FieldName = 'BCI_SEQUENCIAL'
      Origin = 'BCI_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BORDERO_COB_ITEMBCI_CLIENTE: TIntegerField
      FieldName = 'BCI_CLIENTE'
      Origin = 'BCI_CLIENTE'
    end
    object fdqryTB_BORDERO_COB_ITEMBCI_VALOR: TBCDField
      FieldName = 'BCI_VALOR'
      Origin = 'BCI_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_COB_ITEMBCI_GERAR: TStringField
      FieldName = 'BCI_GERAR'
      Origin = 'BCI_GERAR'
      Size = 1
    end
    object fdqryTB_BORDERO_COB_ITEMBCI_DT_EMISSAO: TDateField
      FieldName = 'BCI_DT_EMISSAO'
      Origin = 'BCI_DT_EMISSAO'
    end
    object fdqryTB_BORDERO_COB_ITEMBCI_DT_VCTO: TDateField
      FieldName = 'BCI_DT_VCTO'
      Origin = 'BCI_DT_VCTO'
    end
    object fdqryTB_BORDERO_COB_ITEMBCI_RECEBIMENTO: TIntegerField
      FieldName = 'BCI_RECEBIMENTO'
      Origin = 'BCI_RECEBIMENTO'
    end
    object fdqryTB_BORDERO_COB_ITEMBCI_STATUS: TStringField
      FieldName = 'BCI_STATUS'
      Origin = 'BCI_STATUS'
      Size = 1
    end
    object fdqryTB_BORDERO_COB_ITEMBCI_VENDEDOR: TIntegerField
      FieldName = 'BCI_VENDEDOR'
      Origin = 'BCI_VENDEDOR'
    end
    object fdqryTB_BORDERO_COB_ITEMBCI_PARCELA: TIntegerField
      FieldName = 'BCI_PARCELA'
      Origin = 'BCI_PARCELA'
    end
    object fdqryTB_BORDERO_COB_ITEMBCI_FORMA_PGTO: TIntegerField
      FieldName = 'BCI_FORMA_PGTO'
      Origin = 'BCI_FORMA_PGTO'
    end
  end
  object dsTB_BORDERO_COB_ITEM: TDataSource
    DataSet = fdqryTB_BORDERO_COB_ITEM
    Left = 272
    Top = 280
  end
  object AcBrMail: TACBrMail
    Host = '127.0.0.1'
    Port = '25'
    SetSSL = False
    SetTLS = False
    Attempts = 3
    DefaultCharset = UTF_8
    IDECharset = CP1252
    Left = 272
    Top = 33
  end
  object fdqryLISTA_CARNE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoCobranca
    SQL.Strings = (
      'SELECT DISTINCT'
      '    bci_empresa,'
      '    bci_bordero_cobranca,'
      '    bci_sequencial,'
      '    bci_cliente,'
      '    bci_valor,'
      '    bci_gerar,'
      '    bci_dt_emissao,'
      '    bci_dt_vcto,'
      '    bci_recebimento,'
      '    bci_status,'
      '    bci_vendedor,'
      '    bci_parcela,'
      '    bci_forma_pgto,'
      
        '    COALESCE(bci_data_referencia, bci_dt_emissao) AS bci_data_re' +
        'ferencia'
      'FROM tb_bordero_cobranca_item'
      'INNER JOIN tb_recebimento'
      
        '    ON tb_bordero_cobranca_item.bci_empresa = tb_recebimento.rec' +
        '_empresa'
      
        '    AND tb_bordero_cobranca_item.bci_bordero_cobranca = tb_receb' +
        'imento.rec_id_origem'
      '    AND tb_recebimento.rec_origem = '#39'CARNE'#39
      'WHERE'
      '    ('
      '        (tb_bordero_cobranca_item.bci_empresa = :bci_empresa)'
      
        '        AND (tb_bordero_cobranca_item.bci_cliente = :bci_cliente' +
        ')'
      '    )'
      'ORDER BY tb_bordero_cobranca_item.bci_bordero_cobranca DESC')
    Left = 536
    Top = 224
    ParamData = <
      item
        Name = 'BCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BCI_CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CARNEBCI_EMPRESA: TIntegerField
      FieldName = 'BCI_EMPRESA'
      Origin = 'BCI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CARNEBCI_BORDERO_COBRANCA: TIntegerField
      DisplayLabel = 'N'#186' Carn'#234
      FieldName = 'BCI_BORDERO_COBRANCA'
      Origin = 'BCI_BORDERO_COBRANCA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CARNEBCI_SEQUENCIAL: TIntegerField
      FieldName = 'BCI_SEQUENCIAL'
      Origin = 'BCI_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CARNEBCI_CLIENTE: TIntegerField
      FieldName = 'BCI_CLIENTE'
      Origin = 'BCI_CLIENTE'
    end
    object fdqryLISTA_CARNEBCI_VALOR: TBCDField
      FieldName = 'BCI_VALOR'
      Origin = 'BCI_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CARNEBCI_GERAR: TStringField
      DisplayLabel = 'Impresso'
      FieldName = 'BCI_GERAR'
      Origin = 'BCI_GERAR'
      Size = 1
    end
    object fdqryLISTA_CARNEBCI_DT_EMISSAO: TDateField
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'BCI_DT_EMISSAO'
      Origin = 'BCI_DT_EMISSAO'
    end
    object fdqryLISTA_CARNEBCI_DT_VCTO: TDateField
      FieldName = 'BCI_DT_VCTO'
      Origin = 'BCI_DT_VCTO'
    end
    object fdqryLISTA_CARNEBCI_RECEBIMENTO: TIntegerField
      FieldName = 'BCI_RECEBIMENTO'
      Origin = 'BCI_RECEBIMENTO'
    end
    object fdqryLISTA_CARNEBCI_STATUS: TStringField
      FieldName = 'BCI_STATUS'
      Origin = 'BCI_STATUS'
      Size = 1
    end
    object fdqryLISTA_CARNEBCI_VENDEDOR: TIntegerField
      FieldName = 'BCI_VENDEDOR'
      Origin = 'BCI_VENDEDOR'
    end
    object fdqryLISTA_CARNEBCI_PARCELA: TIntegerField
      DisplayLabel = 'Parcelas'
      FieldName = 'BCI_PARCELA'
      Origin = 'BCI_PARCELA'
    end
    object fdqryLISTA_CARNEBCI_FORMA_PGTO: TIntegerField
      FieldName = 'BCI_FORMA_PGTO'
      Origin = 'BCI_FORMA_PGTO'
    end
    object fdqryLISTA_CARNEBCI_DATA_REFERENCIA: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'BCI_DATA_REFERENCIA'
      Origin = 'BCI_DATA_REFERENCIA'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object dsLISTA_CARNE: TDataSource
    DataSet = fdqryLISTA_CARNE
    Left = 536
    Top = 280
  end
  object fdqryTB_BORDERO_COB_CLIENTE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoCobranca
    SQL.Strings = (
      'select *'
      'from tb_bordero_cobranca_cliente bcc'
      'where '
      '   ('
      '      (bcc.bcc_empresa = :bcc_empresa)'
      '   and '
      '      (bcc.bcc_bordero_cobranca = :bcc_bordero_cobranca)'
      '   and '
      '      (bcc.bcc_cliente = :bcc_cliente)'
      '   )')
    Left = 536
    Top = 344
    ParamData = <
      item
        Name = 'BCC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'BCC_BORDERO_COBRANCA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'BCC_CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_BORDERO_COB_CLIENTEBCC_EMPRESA: TIntegerField
      FieldName = 'BCC_EMPRESA'
      Origin = 'BCC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BORDERO_COB_CLIENTEBCC_BORDERO_COBRANCA: TIntegerField
      FieldName = 'BCC_BORDERO_COBRANCA'
      Origin = 'BCC_BORDERO_COBRANCA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BORDERO_COB_CLIENTEBCC_CLIENTE: TIntegerField
      FieldName = 'BCC_CLIENTE'
      Origin = 'BCC_CLIENTE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BORDERO_COB_CLIENTEBCC_VALOR: TBCDField
      FieldName = 'BCC_VALOR'
      Origin = 'BCC_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_COB_CLIENTEBCC_GERAR: TStringField
      FieldName = 'BCC_GERAR'
      Origin = 'BCC_GERAR'
      Size = 1
    end
    object fdqryTB_BORDERO_COB_CLIENTEBCC_DT_EMISSAO: TDateField
      FieldName = 'BCC_DT_EMISSAO'
      Origin = 'BCC_DT_EMISSAO'
    end
    object fdqryTB_BORDERO_COB_CLIENTEBCC_DIA_VCTO: TIntegerField
      FieldName = 'BCC_DIA_VCTO'
      Origin = 'BCC_DIA_VCTO'
    end
    object fdqryTB_BORDERO_COB_CLIENTEBCC_RECEBIMENTO: TIntegerField
      FieldName = 'BCC_RECEBIMENTO'
      Origin = 'BCC_RECEBIMENTO'
    end
    object fdqryTB_BORDERO_COB_CLIENTEBCC_STATUS: TStringField
      FieldName = 'BCC_STATUS'
      Origin = 'BCC_STATUS'
      Size = 1
    end
    object fdqryTB_BORDERO_COB_CLIENTEBCC_PARCELA: TIntegerField
      FieldName = 'BCC_PARCELA'
      Origin = 'BCC_PARCELA'
    end
    object fdqryTB_BORDERO_COB_CLIENTEBCC_FORMA_PGTO: TIntegerField
      FieldName = 'BCC_FORMA_PGTO'
      Origin = 'BCC_FORMA_PGTO'
    end
  end
  object dsTB_BORDERO_COB_CLIENTE: TDataSource
    DataSet = fdqryTB_BORDERO_COB_CLIENTE
    Left = 536
    Top = 400
  end
  object fdqryLISTA_BORDERO_COB_CLIENTE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoCobranca
    SQL.Strings = (
      'select '
      '    bcc.*,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_fantasia_apelido,'
      '    tb_cliente.cli_email,'
      '    tb_cidade.cid_nome,'
      '    tb_cliente.cli_telefone,'
      '    tb_cliente.cli_celular,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cliente.cli_cep'
      'from tb_bordero_cobranca_cliente bcc'
      
        '   left outer join tb_bordero_cobranca on (bcc.bcc_empresa = tb_' +
        'bordero_cobranca.bdc_empresa) and (bcc.bcc_bordero_cobranca = tb' +
        '_bordero_cobranca.bdc_id)'
      
        '   left outer join tb_cliente on (bcc.bcc_empresa = tb_cliente.c' +
        'li_empresa) and (bcc.bcc_cliente = tb_cliente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      'where '
      '   ('
      '      (bcc.bcc_empresa = :bcc_empresa)'
      '   and '
      '      (bcc.bcc_bordero_cobranca = :bcc_bordero_cobranca)'
      '   )'
      'order by tb_cliente.cli_fantasia_apelido')
    Left = 727
    Top = 344
    ParamData = <
      item
        Name = 'BCC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BCC_BORDERO_COBRANCA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_BORDERO_COB_CLIENTEBCC_EMPRESA: TIntegerField
      FieldName = 'BCC_EMPRESA'
      Origin = 'BCC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_COB_CLIENTEBCC_BORDERO_COBRANCA: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'BCC_BORDERO_COBRANCA'
      Origin = 'BCC_BORDERO_COBRANCA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_COB_CLIENTEBCC_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'BCC_CLIENTE'
      Origin = 'BCC_CLIENTE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_COB_CLIENTEBCC_VALOR: TBCDField
      DisplayLabel = 'Valor R$'
      FieldName = 'BCC_VALOR'
      Origin = 'BCC_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_COB_CLIENTEBCC_GERAR: TStringField
      Alignment = taCenter
      DisplayLabel = 'Gerar'
      FieldName = 'BCC_GERAR'
      Origin = 'BCC_GERAR'
      Size = 1
    end
    object fdqryLISTA_BORDERO_COB_CLIENTEBCC_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'BCC_DT_EMISSAO'
      Origin = 'BCC_DT_EMISSAO'
    end
    object fdqryLISTA_BORDERO_COB_CLIENTEBCC_DIA_VCTO: TIntegerField
      DisplayLabel = 'Dia Vcto'
      FieldName = 'BCC_DIA_VCTO'
      Origin = 'BCC_DIA_VCTO'
    end
    object fdqryLISTA_BORDERO_COB_CLIENTEBCC_RECEBIMENTO: TIntegerField
      FieldName = 'BCC_RECEBIMENTO'
      Origin = 'BCC_RECEBIMENTO'
    end
    object fdqryLISTA_BORDERO_COB_CLIENTEBCC_STATUS: TStringField
      FieldName = 'BCC_STATUS'
      Origin = 'BCC_STATUS'
      Size = 1
    end
    object fdqryLISTA_BORDERO_COB_CLIENTEBCC_PARCELA: TIntegerField
      DisplayLabel = 'N'#186' Parcelas'
      FieldName = 'BCC_PARCELA'
      Origin = 'BCC_PARCELA'
    end
    object fdqryLISTA_BORDERO_COB_CLIENTECLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Cliente'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_BORDERO_COB_CLIENTECLI_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_FANTASIA_APELIDO'
      Origin = 'CLI_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_BORDERO_COB_CLIENTECLI_EMAIL: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'E-Mail'
      FieldName = 'CLI_EMAIL'
      Origin = 'CLI_EMAIL'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_BORDERO_COB_CLIENTECID_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cidade'
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_BORDERO_COB_CLIENTECLI_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Telefone'
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_COB_CLIENTECLI_CELULAR: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Celular'
      FieldName = 'CLI_CELULAR'
      Origin = 'CLI_CELULAR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_COB_CLIENTECLI_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'CPF'
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryLISTA_BORDERO_COB_CLIENTECLI_CEP: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'CEP'
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
  end
  object dsLISTA_BORDERO_COB_CLIENTE: TDataSource
    DataSet = fdqryLISTA_BORDERO_COB_CLIENTE
    Left = 727
    Top = 400
  end
  object fdqryLISTA_RECEBIMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoCobranca
    SQL.Strings = (
      'select'
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_empresa,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_cliente,'
      '    tb_recebimento.rec_dt_vencimento,   '
      '    tb_recebimento.rec_dt_emissao,  '
      '    tb_recebimento.rec_documento,'
      
        '    ( coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_recebi' +
        'mento.rec_valor_desc_cartao, 0)- coalesce(tb_recebimento.rec_val' +
        'or_desconto, 0) + coalesce(tb_recebimento.rec_valor_acrescimo, 0' +
        ') ) as VALOR_DOCUMENTO,'
      
        '    (select coalesce(valor_aberto, 0) from sp_recebimento_aberto' +
        '(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date' +
        ')) as VALOR_ABERTO,'
      '    tb_recebimento.rec_valor, '
      '    tb_recebimento.rec_valor_desconto,'
      '    tb_recebimento.rec_boleto,   '
      '    tb_recebimento.rec_origem,'
      '    tb_recebimento.rec_id_origem,'
      '    tb_recebimento.rec_editado,'
      '    (tb_recebimento.rec_valor_editado) as rec_valor_original,'
      '   CASE Extract(Weekday from tb_recebimento.rec_dt_vencimento)'
      '        WHEN 0 THEN '#39'DOMINGO'#39
      '        WHEN 1 THEN '#39'SEGUNDA-FEIRA'#39
      '        WHEN 2 THEN '#39'TERCA-FEIRA'#39
      '        WHEN 3 THEN '#39'QUARTA-FEIRA'#39
      '        WHEN 4 THEN '#39'QUINTA-FEIRA'#39
      '        WHEN 5 THEN '#39'SEXTA-FEIRA'#39
      '        WHEN 6 THEN '#39'SABADO'#39
      '    END AS NomeDoDiaDaSemana,'
      '    tb_recebimento.rec_parcela,'
      '    tb_recebimento.rec_qtde_parcela'
      'from tb_recebimento'
      ' '
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_origem = :rec_origem)'
      '   and '
      
        '      (tb_recebimento.rec_bordero_cobranca = :rec_bordero_cobran' +
        'ca)'
      '   )'
      'order by tb_recebimento.rec_id')
    Left = 727
    Top = 224
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REC_ORIGEM'
        ParamType = ptInput
      end
      item
        Name = 'REC_BORDERO_COBRANCA'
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
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_CLIENTE: TIntegerField
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
    end
    object fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO: TDateField
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object fdqryLISTA_RECEBIMENTOREC_DT_EMISSAO: TDateField
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
    end
    object fdqryLISTA_RECEBIMENTOREC_DOCUMENTO: TStringField
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqryLISTA_RECEBIMENTOVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOVALOR_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_ABERTO'
      Origin = 'VALOR_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_VALOR: TBCDField
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_VALOR_DESCONTO: TBCDField
      FieldName = 'REC_VALOR_DESCONTO'
      Origin = 'REC_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_BOLETO: TStringField
      FieldName = 'REC_BOLETO'
      Origin = 'REC_BOLETO'
      Size = 1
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
    object fdqryLISTA_RECEBIMENTOREC_EDITADO: TStringField
      FieldName = 'REC_EDITADO'
      Origin = 'REC_EDITADO'
      Size = 1
    end
    object fdqryLISTA_RECEBIMENTOREC_VALOR_ORIGINAL: TBCDField
      FieldName = 'REC_VALOR_ORIGINAL'
      Origin = 'REC_VALOR_EDITADO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTONOMEDODIADASEMANA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOMEDODIADASEMANA'
      Origin = 'NOMEDODIADASEMANA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 13
    end
    object fdqryLISTA_RECEBIMENTOREC_PARCELA: TIntegerField
      FieldName = 'REC_PARCELA'
      Origin = 'REC_PARCELA'
    end
    object fdqryLISTA_RECEBIMENTOREC_QTDE_PARCELA: TIntegerField
      FieldName = 'REC_QTDE_PARCELA'
      Origin = 'REC_QTDE_PARCELA'
    end
  end
  object dsLISTA_RECEBIMENTO: TDataSource
    DataSet = fdqryLISTA_RECEBIMENTO
    Left = 727
    Top = 280
  end
  object fdqryLISTA_BOLETO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoCobranca
    SQL.Strings = (
      'select '
      '    tb_boleto.bol_empresa,'
      '    tb_boleto.bol_id,'
      '    tb_boleto.bol_boleto_conf,'
      '    tb_boleto.bol_remessa,'
      '    tb_boleto.bol_selecionado,'
      '    tb_boleto.bol_status,'
      '    tb_boleto.bol_carteira,'
      '    tb_boleto.bol_documento,'
      '    tb_boleto.bol_parcela,'
      '    tb_boleto.bol_dt_documento,'
      '    tb_boleto.bol_dt_vencimento,'
      '    tb_boleto.bol_especie_doc,'
      '    tb_boleto.bol_dt_lancamento,'
      '    tb_boleto.bol_nosso_numero,'
      '    tb_boleto.bol_valor_documento,'
      '    tb_boleto.bol_sacado_nome,'
      '    tb_boleto.bol_sacado_cnpj_cpf,'
      '    tb_boleto.bol_sacado_endereco,'
      '    tb_boleto.bol_sacado_numero,'
      '    tb_boleto.bol_sacado_compl,'
      '    tb_boleto.bol_sacado_bairro,'
      '    tb_boleto.bol_sacado_cidade,'
      '    tb_boleto.bol_sacado_uf,'
      '    tb_boleto.bol_sacado_cep,'
      '    tb_boleto.bol_local_pag,'
      '    tb_boleto.bol_valor_abatimento,'
      '    tb_boleto.bol_codigo_mora,'
      '    tb_boleto.bol_valor_mora_juros,'
      '    tb_boleto.bol_valor_desconto,'
      '    tb_boleto.bol_percentual_multa,'
      '    tb_boleto.bol_dt_mora_juros,'
      '    tb_boleto.bol_dt_multa,'
      '    tb_boleto.bol_dt_desconto,'
      '    tb_boleto.bol_dt_baixa,'
      '    tb_boleto.bol_dt_abatimento,'
      '    tb_boleto.bol_dt_protesto,'
      '    tb_boleto.bol_dt_antecipacao,'
      '    tb_boleto.bol_dt_ret_desc,'
      '    tb_boleto.bol_tipo_protesto,'
      '    tb_boleto.bol_mensagem,'
      '    tb_boleto.bol_remessa_canc,'
      '    tb_boleto.bol_recebimento,'
      '    tb_boleto_conf.bolc_banco,'
      '    tb_boleto_conf.bolc_banco_nome,'
      '    tb_boleto_conf.bolc_cedente_nome,'
      
        '    (tb_boleto_conf.bolc_cedente_agencia||'#39'-'#39'||tb_boleto_conf.bo' +
        'lc_cedente_agencia_dig) as Agencia,'
      
        '    (tb_boleto_conf.bolc_cedente_conta||'#39'-'#39'||tb_boleto_conf.bolc' +
        '_cedente_conta_dig) as Conta,'
      '    tb_recebimento.rec_cliente,'
      '    tb_boleto.bol_avalista_nome,'
      '    tb_boleto.bol_avalista_cnpj_cpf,'
      '    tb_boleto.bol_avalista_endereco,'
      '    tb_boleto.bol_avalista_numero,'
      '    tb_boleto.bol_avalista_compl,'
      '    tb_boleto.bol_avalista_bairro,'
      '    tb_boleto.bol_avalista_cidade,'
      '    tb_boleto.bol_avalista_uf,'
      '    tb_boleto.bol_avalista_cep,'
      '    tb_boleto.bol_avalista_fone'
      'from tb_boleto'
      
        '   left outer join tb_boleto_conf on (tb_boleto.bol_empresa = tb' +
        '_boleto_conf.bolc_empresa) and (tb_boleto.bol_boleto_conf = tb_b' +
        'oleto_conf.bolc_id)'
      
        '   left outer join tb_recebimento on (tb_boleto.bol_empresa = tb' +
        '_recebimento.rec_empresa) and (tb_boleto.bol_recebimento = tb_re' +
        'cebimento.rec_id)'
      
        '   left outer join tb_cliente on (tb_recebimento.rec_empresa = t' +
        'b_cliente.cli_empresa) and (tb_recebimento.rec_cliente = tb_clie' +
        'nte.cli_id)'
      'where '
      '   ('
      '      (tb_boleto.bol_empresa = :bol_empresa)'
      '   and '
      '      (tb_boleto.bol_status <> '#39'C'#39')'
      '   and'
      '      (tb_boleto.bol_bordero_cobranca = :bol_bordero_cobranca)'
      '   and'
      
        '      ((:cli_cidade = 0) or (tb_cliente.cli_cidade = :cli_cidade' +
        '))'
      '   )'
      'order by tb_boleto.bol_sacado_nome, tb_boleto.bol_recebimento')
    Left = 730
    Top = 118
    ParamData = <
      item
        Name = 'BOL_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BOL_BORDERO_COBRANCA'
        ParamType = ptInput
      end
      item
        Name = 'CLI_CIDADE'
        ParamType = ptInput
      end>
    object fdqryLISTA_BOLETOBOL_EMPRESA: TIntegerField
      FieldName = 'BOL_EMPRESA'
      Origin = 'BOL_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BOLETOBOL_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'BOL_ID'
      Origin = 'BOL_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BOLETOBOL_REMESSA: TIntegerField
      DisplayLabel = 'Remessa'
      FieldName = 'BOL_REMESSA'
      Origin = 'BOL_REMESSA'
    end
    object fdqryLISTA_BOLETOBOL_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'BOL_SELECIONADO'
      Origin = 'BOL_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_BOLETOBOL_DOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'BOL_DOCUMENTO'
      Origin = 'BOL_DOCUMENTO'
    end
    object fdqryLISTA_BOLETOBOL_PARCELA: TIntegerField
      DisplayLabel = 'Parc'
      FieldName = 'BOL_PARCELA'
      Origin = 'BOL_PARCELA'
    end
    object fdqryLISTA_BOLETOBOL_DT_DOCUMENTO: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Documento'
      FieldName = 'BOL_DT_DOCUMENTO'
      Origin = 'BOL_DT_DOCUMENTO'
    end
    object fdqryLISTA_BOLETOBOL_DT_VENCIMENTO: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt.Vencto'
      FieldName = 'BOL_DT_VENCIMENTO'
      Origin = 'BOL_DT_VENCIMENTO'
    end
    object fdqryLISTA_BOLETOBOL_ESPECIE_DOC: TStringField
      DisplayLabel = 'Esp'#233'cie Doc.'
      FieldName = 'BOL_ESPECIE_DOC'
      Origin = 'BOL_ESPECIE_DOC'
      Size = 4
    end
    object fdqryLISTA_BOLETOBOL_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e Hora Impress'#227'o'
      FieldName = 'BOL_DT_LANCAMENTO'
      Origin = 'BOL_DT_LANCAMENTO'
    end
    object fdqryLISTA_BOLETOBOL_VALOR_DOCUMENTO: TBCDField
      DisplayLabel = 'Valor Doc.'
      FieldName = 'BOL_VALOR_DOCUMENTO'
      Origin = 'BOL_VALOR_DOCUMENTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETOBOL_SACADO_NOME: TStringField
      DisplayLabel = 'Nome Sacado'
      FieldName = 'BOL_SACADO_NOME'
      Origin = 'BOL_SACADO_NOME'
      Size = 100
    end
    object fdqryLISTA_BOLETOBOL_SACADO_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ / CPF'
      FieldName = 'BOL_SACADO_CNPJ_CPF'
      Origin = 'BOL_SACADO_CNPJ_CPF'
      Size = 14
    end
    object fdqryLISTA_BOLETOBOL_SACADO_ENDERECO: TStringField
      FieldName = 'BOL_SACADO_ENDERECO'
      Origin = 'BOL_SACADO_ENDERECO'
      Size = 100
    end
    object fdqryLISTA_BOLETOBOL_SACADO_NUMERO: TStringField
      FieldName = 'BOL_SACADO_NUMERO'
      Origin = 'BOL_SACADO_NUMERO'
      Size = 10
    end
    object fdqryLISTA_BOLETOBOL_SACADO_COMPL: TStringField
      FieldName = 'BOL_SACADO_COMPL'
      Origin = 'BOL_SACADO_COMPL'
    end
    object fdqryLISTA_BOLETOBOL_SACADO_BAIRRO: TStringField
      FieldName = 'BOL_SACADO_BAIRRO'
      Origin = 'BOL_SACADO_BAIRRO'
      Size = 50
    end
    object fdqryLISTA_BOLETOBOL_SACADO_CIDADE: TStringField
      FieldName = 'BOL_SACADO_CIDADE'
      Origin = 'BOL_SACADO_CIDADE'
      Size = 80
    end
    object fdqryLISTA_BOLETOBOL_SACADO_UF: TStringField
      FieldName = 'BOL_SACADO_UF'
      Origin = 'BOL_SACADO_UF'
      Size = 2
    end
    object fdqryLISTA_BOLETOBOL_SACADO_CEP: TStringField
      FieldName = 'BOL_SACADO_CEP'
      Origin = 'BOL_SACADO_CEP'
      Size = 10
    end
    object fdqryLISTA_BOLETOBOL_LOCAL_PAG: TStringField
      FieldName = 'BOL_LOCAL_PAG'
      Origin = 'BOL_LOCAL_PAG'
      Size = 100
    end
    object fdqryLISTA_BOLETOBOL_VALOR_ABATIMENTO: TBCDField
      DisplayLabel = 'Valor Abat.'
      FieldName = 'BOL_VALOR_ABATIMENTO'
      Origin = 'BOL_VALOR_ABATIMENTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETOBOL_VALOR_MORA_JUROS: TBCDField
      DisplayLabel = 'Valor Mora Juros'
      FieldName = 'BOL_VALOR_MORA_JUROS'
      Origin = 'BOL_VALOR_MORA_JUROS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETOBOL_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'BOL_VALOR_DESCONTO'
      Origin = 'BOL_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETOBOL_PERCENTUAL_MULTA: TBCDField
      FieldName = 'BOL_PERCENTUAL_MULTA'
      Origin = 'BOL_PERCENTUAL_MULTA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETOBOL_DT_MORA_JUROS: TDateField
      FieldName = 'BOL_DT_MORA_JUROS'
      Origin = 'BOL_DT_MORA_JUROS'
    end
    object fdqryLISTA_BOLETOBOL_DT_DESCONTO: TDateField
      FieldName = 'BOL_DT_DESCONTO'
      Origin = 'BOL_DT_DESCONTO'
    end
    object fdqryLISTA_BOLETOBOL_DT_ABATIMENTO: TDateField
      FieldName = 'BOL_DT_ABATIMENTO'
      Origin = 'BOL_DT_ABATIMENTO'
    end
    object fdqryLISTA_BOLETOBOL_DT_PROTESTO: TDateField
      FieldName = 'BOL_DT_PROTESTO'
      Origin = 'BOL_DT_PROTESTO'
    end
    object fdqryLISTA_BOLETOBOL_MENSAGEM: TStringField
      DisplayWidth = 2000
      FieldName = 'BOL_MENSAGEM'
      Origin = 'BOL_MENSAGEM'
      Size = 2000
    end
    object fdqryLISTA_BOLETOBOLC_BANCO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Banco'
      FieldName = 'BOLC_BANCO'
      Origin = 'BOLC_BANCO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BOLETOBOLC_BANCO_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Banco'
      FieldName = 'BOLC_BANCO_NOME'
      Origin = 'BOLC_BANCO_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_BOLETOBOLC_CEDENTE_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Cedente'
      FieldName = 'BOLC_CEDENTE_NOME'
      Origin = 'BOLC_CEDENTE_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_BOLETOAGENCIA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'AGENCIA'
      Origin = 'AGENCIA'
      ProviderFlags = []
      ReadOnly = True
      Size = 17
    end
    object fdqryLISTA_BOLETOCONTA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Conta'
      FieldName = 'CONTA'
      Origin = 'CONTA'
      ProviderFlags = []
      ReadOnly = True
      Size = 17
    end
    object fdqryLISTA_BOLETOBOL_RECEBIMENTO: TIntegerField
      DisplayLabel = 'C'#243'digo Rec.'
      FieldName = 'BOL_RECEBIMENTO'
      Origin = 'BOL_RECEBIMENTO'
    end
    object fdqryLISTA_BOLETOBOL_NOSSO_NUMERO: TStringField
      DisplayLabel = 'Nosso N'#250'mero'
      FieldName = 'BOL_NOSSO_NUMERO'
      Origin = 'BOL_NOSSO_NUMERO'
      Size = 100
    end
    object fdqryLISTA_BOLETOBOL_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'BOL_STATUS'
      Origin = 'BOL_STATUS'
      Size = 1
    end
    object fdqryLISTA_BOLETOBOL_CARTEIRA: TStringField
      Alignment = taCenter
      DisplayLabel = 'Carteira'
      FieldName = 'BOL_CARTEIRA'
      Origin = 'BOL_CARTEIRA'
      Size = 10
    end
    object fdqryLISTA_BOLETOBOL_REMESSA_CANC: TIntegerField
      DisplayLabel = 'Remessa Canc.'
      FieldName = 'BOL_REMESSA_CANC'
      Origin = 'BOL_REMESSA_CANC'
    end
    object fdqryLISTA_BOLETOBOL_CODIGO_MORA: TStringField
      DisplayLabel = 'C'#243'digo Mora'
      FieldName = 'BOL_CODIGO_MORA'
      Origin = 'BOL_CODIGO_MORA'
      Size = 1
    end
    object fdqryLISTA_BOLETOBOL_TIPO_PROTESTO: TStringField
      DisplayLabel = 'Tipo Protesto'
      FieldName = 'BOL_TIPO_PROTESTO'
      Origin = 'BOL_TIPO_PROTESTO'
      Size = 1
    end
    object fdqryLISTA_BOLETOBOL_DT_BAIXA: TDateField
      DisplayLabel = 'Dt. Baixa'
      FieldName = 'BOL_DT_BAIXA'
      Origin = 'BOL_DT_BAIXA'
    end
    object fdqryLISTA_BOLETOBOL_BOLETO_CONF: TIntegerField
      DisplayLabel = 'Config.'
      FieldName = 'BOL_BOLETO_CONF'
      Origin = 'BOL_BOLETO_CONF'
    end
    object fdqryLISTA_BOLETOREC_CLIENTE: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'd. Sacado'
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BOLETOBOL_DT_ANTECIPACAO: TDateField
      DisplayLabel = 'Dt. Antecipa'#231#227'o'
      FieldName = 'BOL_DT_ANTECIPACAO'
      Origin = 'BOL_DT_ANTECIPACAO'
    end
    object fdqryLISTA_BOLETOBOL_DT_RET_DESC: TDateField
      DisplayLabel = 'Dt. Retorno Desc.'
      FieldName = 'BOL_DT_RET_DESC'
      Origin = 'BOL_DT_RET_DESC'
    end
    object fdqryLISTA_BOLETOBOL_DT_MULTA: TDateField
      DisplayLabel = 'Data Multa'
      FieldName = 'BOL_DT_MULTA'
      Origin = 'BOL_DT_MULTA'
    end
    object fdqryLISTA_BOLETOBOL_AVALISTA_NOME: TStringField
      FieldName = 'BOL_AVALISTA_NOME'
      Origin = 'BOL_AVALISTA_NOME'
      Size = 100
    end
    object fdqryLISTA_BOLETOBOL_AVALISTA_CNPJ_CPF: TStringField
      FieldName = 'BOL_AVALISTA_CNPJ_CPF'
      Origin = 'BOL_AVALISTA_CNPJ_CPF'
      Size = 14
    end
    object fdqryLISTA_BOLETOBOL_AVALISTA_ENDERECO: TStringField
      FieldName = 'BOL_AVALISTA_ENDERECO'
      Origin = 'BOL_AVALISTA_ENDERECO'
      Size = 100
    end
    object fdqryLISTA_BOLETOBOL_AVALISTA_NUMERO: TStringField
      FieldName = 'BOL_AVALISTA_NUMERO'
      Origin = 'BOL_AVALISTA_NUMERO'
      Size = 10
    end
    object fdqryLISTA_BOLETOBOL_AVALISTA_COMPL: TStringField
      FieldName = 'BOL_AVALISTA_COMPL'
      Origin = 'BOL_AVALISTA_COMPL'
    end
    object fdqryLISTA_BOLETOBOL_AVALISTA_BAIRRO: TStringField
      FieldName = 'BOL_AVALISTA_BAIRRO'
      Origin = 'BOL_AVALISTA_BAIRRO'
      Size = 50
    end
    object fdqryLISTA_BOLETOBOL_AVALISTA_CIDADE: TStringField
      FieldName = 'BOL_AVALISTA_CIDADE'
      Origin = 'BOL_AVALISTA_CIDADE'
      Size = 50
    end
    object fdqryLISTA_BOLETOBOL_AVALISTA_UF: TStringField
      FieldName = 'BOL_AVALISTA_UF'
      Origin = 'BOL_AVALISTA_UF'
      Size = 2
    end
    object fdqryLISTA_BOLETOBOL_AVALISTA_CEP: TStringField
      FieldName = 'BOL_AVALISTA_CEP'
      Origin = 'BOL_AVALISTA_CEP'
      Size = 10
    end
    object fdqryLISTA_BOLETOBOL_AVALISTA_FONE: TStringField
      FieldName = 'BOL_AVALISTA_FONE'
      Origin = 'BOL_AVALISTA_FONE'
    end
  end
  object dsLISTA_BOLETO: TDataSource
    DataSet = fdqryLISTA_BOLETO
    Left = 730
    Top = 167
  end
  object fdqryLISTA_EMPRESA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoCobranca
    SQL.Strings = (
      'select'
      
        '    coalesce(emp_titular.cli_vcto_boleto, 10) as emp_vcto_boleto' +
        ','
      '    emp_titular.cli_id as emp_id_empresa,'
      
        '    coalesce(emp_titular.cli_rsocial_nome, '#39'SEM EMPRESA'#39') as emp' +
        '_nome_empresa,'
      '    sum(tb_guias.pev_valor_total) as pev_valor_total'
      'from tb_guias'
      
        '   left outer join tb_cliente emp_titular on (tb_guias.pev_empre' +
        'sa = emp_titular.cli_empresa) and (tb_guias.pev_emp_titular = em' +
        'p_titular.cli_id)'
      'where '
      '   ('
      '      (tb_guias.pev_empresa = :pev_empresa)'
      '   and '
      '      (tb_guias.pev_dt_emissao between :data1 and :data2)'
      '   and '
      '      (tb_guias.pev_status <> '#39'C'#39')'
      '   and'
      '      (emp_titular.cli_status <> '#39'I'#39')'
      '   and'
      '      ((coalesce(emp_titular.cli_id, 0) <> 23888) and'
      '       (coalesce(emp_titular.cli_id, 0) <> 0))'
      '   )'
      ''
      'group by  1,2,3'
      'order by 3')
    Left = 80
    Top = 456
    ParamData = <
      item
        Name = 'PEV_EMPRESA'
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
    object fdqryLISTA_EMPRESAEMP_VCTO_BOLETO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_VCTO_BOLETO'
      Origin = 'EMP_VCTO_BOLETO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_EMPRESAEMP_ID_EMPRESA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_ID_EMPRESA'
      Origin = 'EMP_ID_EMPRESA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_EMPRESAEMP_NOME_EMPRESA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_NOME_EMPRESA'
      Origin = 'EMP_NOME_EMPRESA'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_EMPRESAPEV_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_VALOR_TOTAL'
      Origin = 'PEV_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_EMPRESA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_EMPRESA
    Left = 80
    Top = 504
  end
  object fdqryLISTA_BORDERO_COB_E: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoCobranca
    SQL.Strings = (
      'select '
      '    tb_bordero_cobranca.bdc_empresa,'
      '    tb_bordero_cobranca.bdc_id,'
      '    tb_bordero_cobranca.bdc_dt_lancamento,'
      '    tb_bordero_cobranca.bdc_dt_emissao,'
      '    tb_bordero_cobranca.bdc_status,'
      '    tb_bordero_cobranca.bdc_data_ref,'
      '    tb_bordero_cobranca.bdc_dt_inicio,'
      '    tb_bordero_cobranca.bdc_dt_final,'
      '    tb_usuario.usu_login'
      'from tb_bordero_cobranca'
      
        '   left outer join tb_usuario on (tb_bordero_cobranca.bdc_usuari' +
        'o = tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_bordero_cobranca.bdc_empresa = :bdc_empresa)'
      '    and'
      '      (coalesce(tb_bordero_cobranca.bdc_tipo, '#39'P'#39') = '#39'E'#39')'
      '   )'
      'order by tb_bordero_cobranca.bdc_id desc')
    Left = 280
    Top = 456
    ParamData = <
      item
        Name = 'BDC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_BORDERO_COB_EBDC_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'BDC_EMPRESA'
      Origin = 'BDC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_COB_EBDC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'BDC_ID'
      Origin = 'BDC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_COB_EBDC_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Dt. Lan'#231'amento'
      FieldName = 'BDC_DT_LANCAMENTO'
      Origin = 'BDC_DT_LANCAMENTO'
    end
    object fdqryLISTA_BORDERO_COB_EBDC_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'BDC_DT_EMISSAO'
      Origin = 'BDC_DT_EMISSAO'
    end
    object fdqryLISTA_BORDERO_COB_EBDC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'BDC_STATUS'
      Origin = 'BDC_STATUS'
      Required = True
      Size = 2
    end
    object fdqryLISTA_BORDERO_COB_EUSU_LOGIN: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'USU_LOGIN'
      Origin = 'USU_LOGIN'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_COB_EBDC_DATA_REF: TDateField
      DisplayLabel = 'Data Refer'#234'ncia'
      FieldName = 'BDC_DATA_REF'
      Origin = 'BDC_DATA_REF'
    end
    object fdqryLISTA_BORDERO_COB_EBDC_DT_INICIO: TDateField
      DisplayLabel = 'Data Inicial'
      FieldName = 'BDC_DT_INICIO'
      Origin = 'BDC_DT_INICIO'
    end
    object fdqryLISTA_BORDERO_COB_EBDC_DT_FINAL: TDateField
      DisplayLabel = 'Data Final'
      FieldName = 'BDC_DT_FINAL'
      Origin = 'BDC_DT_FINAL'
    end
  end
  object dsLISTA_BORDERO_COB_E: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_BORDERO_COB_E
    Left = 280
    Top = 504
  end
  object fdqryREL_CARNE_NAO_GERADO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoCobranca
    SQL.Strings = (
      'select '
      '    bcc.*,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_fantasia_apelido,'
      '    tb_cliente.cli_email,'
      '    tb_cidade.cid_nome,'
      '    tb_cliente.cli_telefone,'
      '    tb_cliente.cli_celular,'
      '    tb_cliente.cli_cnpj_cpf'
      'from tb_bordero_cobranca_cliente bcc'
      
        '   left outer join tb_bordero_cobranca on (bcc.bcc_empresa = tb_' +
        'bordero_cobranca.bdc_empresa) and (bcc.bcc_bordero_cobranca = tb' +
        '_bordero_cobranca.bdc_id)'
      
        '   left outer join tb_cliente on (bcc.bcc_empresa = tb_cliente.c' +
        'li_empresa) and (bcc.bcc_cliente = tb_cliente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      'where '
      '   ('
      '      (bcc.bcc_empresa = :bcc_empresa)'
      '   and '
      '      (bcc.bcc_bordero_cobranca = :bcc_bordero_cobranca)'
      '   and'
      '      (bcc.bcc_gerar = '#39'N'#39')'
      '   )'
      'order by tb_cliente.cli_fantasia_apelido')
    Left = 567
    Top = 24
    ParamData = <
      item
        Name = 'BCC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BCC_BORDERO_COBRANCA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryREL_CARNE_NAO_GERADOBCC_EMPRESA: TIntegerField
      FieldName = 'BCC_EMPRESA'
      Origin = 'BCC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_CARNE_NAO_GERADOBCC_BORDERO_COBRANCA: TIntegerField
      FieldName = 'BCC_BORDERO_COBRANCA'
      Origin = 'BCC_BORDERO_COBRANCA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_CARNE_NAO_GERADOBCC_CLIENTE: TIntegerField
      FieldName = 'BCC_CLIENTE'
      Origin = 'BCC_CLIENTE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_CARNE_NAO_GERADOBCC_VALOR: TBCDField
      FieldName = 'BCC_VALOR'
      Origin = 'BCC_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryREL_CARNE_NAO_GERADOBCC_GERAR: TStringField
      FieldName = 'BCC_GERAR'
      Origin = 'BCC_GERAR'
      Size = 1
    end
    object fdqryREL_CARNE_NAO_GERADOBCC_DT_EMISSAO: TDateField
      FieldName = 'BCC_DT_EMISSAO'
      Origin = 'BCC_DT_EMISSAO'
    end
    object fdqryREL_CARNE_NAO_GERADOBCC_DIA_VCTO: TIntegerField
      FieldName = 'BCC_DIA_VCTO'
      Origin = 'BCC_DIA_VCTO'
    end
    object fdqryREL_CARNE_NAO_GERADOBCC_RECEBIMENTO: TIntegerField
      FieldName = 'BCC_RECEBIMENTO'
      Origin = 'BCC_RECEBIMENTO'
    end
    object fdqryREL_CARNE_NAO_GERADOBCC_STATUS: TStringField
      FieldName = 'BCC_STATUS'
      Origin = 'BCC_STATUS'
      Size = 1
    end
    object fdqryREL_CARNE_NAO_GERADOBCC_PARCELA: TIntegerField
      FieldName = 'BCC_PARCELA'
      Origin = 'BCC_PARCELA'
    end
    object fdqryREL_CARNE_NAO_GERADOCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_CARNE_NAO_GERADOCLI_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_FANTASIA_APELIDO'
      Origin = 'CLI_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_CARNE_NAO_GERADOCLI_EMAIL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_EMAIL'
      Origin = 'CLI_EMAIL'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryREL_CARNE_NAO_GERADOCID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryREL_CARNE_NAO_GERADOCLI_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_CARNE_NAO_GERADOCLI_CELULAR: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CELULAR'
      Origin = 'CLI_CELULAR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_CARNE_NAO_GERADOCLI_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
  end
  object frxDBREL_CARNE_NAO_GERADO: TfrxDBDataset
    UserName = 'frxDBDatasetREL_CARNE_NAO_GERADO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'BCC_EMPRESA=BCC_EMPRESA'
      'BCC_BORDERO_COBRANCA=BCC_BORDERO_COBRANCA'
      'BCC_CLIENTE=BCC_CLIENTE'
      'BCC_VALOR=BCC_VALOR'
      'BCC_GERAR=BCC_GERAR'
      'BCC_DT_EMISSAO=BCC_DT_EMISSAO'
      'BCC_DIA_VCTO=BCC_DIA_VCTO'
      'BCC_RECEBIMENTO=BCC_RECEBIMENTO'
      'BCC_STATUS=BCC_STATUS'
      'BCC_PARCELA=BCC_PARCELA'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'CLI_FANTASIA_APELIDO=CLI_FANTASIA_APELIDO'
      'CLI_EMAIL=CLI_EMAIL'
      'CID_NOME=CID_NOME'
      'CLI_TELEFONE=CLI_TELEFONE'
      'CLI_CELULAR=CLI_CELULAR'
      'CLI_CNPJ_CPF=CLI_CNPJ_CPF')
    DataSet = fdqryREL_CARNE_NAO_GERADO
    BCDToCurrency = False
    DataSetOptions = []
    Left = 569
    Top = 82
  end
  object frxREL_CARNE_NAO_GERADO: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 45932.756741817130000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;'
      ''
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 568
    Top = 144
    Datasets = <
      item
        DataSet = frxDBREL_CARNE_NAO_GERADO
        DataSetName = 'frxDBDatasetREL_CARNE_NAO_GERADO'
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
        Name = 'vSaldoInicial'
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
    object RelMovimentoCaixaDiario: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object Movimento_Caixa: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 20.787401570000000000
        Top = 136.063080000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxDBREL_CARNE_NAO_GERADO
        DataSetName = 'frxDBDatasetREL_CARNE_NAO_GERADO'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Top = 1.133858270000020000
          Width = 94.488250000000000000
          Height = 17.763779530000000000
          DataField = 'BCC_CLIENTE'
          DataSet = frxDBREL_CARNE_NAO_GERADO
          DataSetName = 'frxDBDatasetREL_CARNE_NAO_GERADO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_CARNE_NAO_GERADO."BCC_CLIENTE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 97.929190000000000000
          Top = 1.133858270000000000
          Width = 631.181510000000000000
          Height = 17.763779530000000000
          DataField = 'CLI_RSOCIAL_NOME'
          DataSet = frxDBREL_CARNE_NAO_GERADO
          DataSetName = 'frxDBDatasetREL_CARNE_NAO_GERADO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_CARNE_NAO_GERADO."CLI_RSOCIAL_NOME"]')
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
        Height = 22.677180000000000000
        Top = 219.212740000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 3.000000000000000000
          Width = 616.063390000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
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
          Top = 3.000000000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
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
        Height = 55.559079530000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo16: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 36.661429530000000000
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Top = 3.779530000000000000
          Width = 491.338900000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Listagem Carn'#234's n'#227'o Gerados')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Top = 37.370130000000000000
          Width = 94.488250000000000000
          Height = 17.763779530000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 97.929190000000000000
          Top = 37.370130000000000000
          Width = 544.252320000000000000
          Height = 17.763779530000000000
          DataSetName = 'frxDBDatasetREL_MOVIMENTO_CAIXA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Nome Cliente')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
    end
  end
end
