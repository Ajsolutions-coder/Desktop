object DMBorderoCobranca: TDMBorderoCobranca
  OldCreateOrder = False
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
      '    (select sum(coalesce(tb_bordero_cobranca_item.bci_valor, 0))'
      '     from tb_bordero_cobranca_item'
      
        '     left outer join tb_cliente on (tb_bordero_cobranca_item.bci' +
        '_empresa = tb_cliente.cli_empresa) and (tb_bordero_cobranca_item' +
        '.bci_cliente = tb_cliente.cli_id)'
      '     where'
      
        '        (tb_bordero_cobranca_item.bci_empresa = tb_bordero_cobra' +
        'nca.bdc_empresa)'
      '      and'
      
        '        (tb_bordero_cobranca_item.bci_bordero_cobranca = tb_bord' +
        'ero_cobranca.bdc_id)'
      '      and'
      '        (tb_cliente.cli_status <> '#39'I'#39')'
      '    ) as bdc_valor,'
      '    case tb_bordero_cobranca.bdc_mes when 1 then '#39'JANEIRO'#39
      '                                     when 2 then '#39'FEVEREIRO'#39
      '                                     when 3 then '#39'MAR'#199'O'#39
      '                                     when 4 then '#39'ABRIL'#39
      '                                     when 5 then '#39'MAIO'#39
      '                                     when 6 then '#39'JUNHO'#39
      '                                     when 7 then '#39'JUNHO'#39
      '                                     when 8 then '#39'AGOSTO'#39
      '                                     when 9 then '#39'SETEMBRO'#39
      '                                     when 10 then '#39'OUTUBRO'#39
      '                                     when 11 then '#39'NOVEMBRO'#39
      '                                     when 12 then '#39'DEZEMBRO'#39
      
        '                                     when 13 then '#39'13'#186' TERCEIRO'#39 +
        ' '
      '    end bdc_mes,'
      '    tb_bordero_cobranca.bdc_ano,'
      '    tb_bordero_cobranca.bdc_vcto_pri_parcela,'
      '    tb_bordero_cobranca.bdc_vcto_seg_parcela,'
      '    tb_usuario.usu_login'
      'from tb_bordero_cobranca'
      
        '   left outer join tb_usuario on (tb_bordero_cobranca.bdc_usuari' +
        'o = tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_bordero_cobranca.bdc_empresa = :bdc_empresa)'
      '   )'
      'order by tb_bordero_cobranca.bdc_id desc'
      ''
      ''
      '')
    Left = 80
    Top = 96
    ParamData = <
      item
        Name = 'BDC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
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
    object fdqryLISTA_BORDERO_COBBDC_MES: TStringField
      DisplayLabel = 'M'#234's'
      FieldName = 'BDC_MES'
      Origin = 'BDC_MES'
    end
    object fdqryLISTA_BORDERO_COBBDC_ANO: TIntegerField
      DisplayLabel = 'Ano'
      FieldName = 'BDC_ANO'
      Origin = 'BDC_ANO'
    end
    object fdqryLISTA_BORDERO_COBUSU_LOGIN: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'USU_LOGIN'
      Origin = 'USU_LOGIN'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_COBBDC_VCTO_PRI_PARCELA: TDateField
      DisplayLabel = '1'#170' Parcela'
      FieldName = 'BDC_VCTO_PRI_PARCELA'
      Origin = 'BDC_VCTO_PRI_PARCELA'
    end
    object fdqryLISTA_BORDERO_COBBDC_VCTO_SEG_PARCELA: TDateField
      DisplayLabel = '2'#170' Parcela'
      FieldName = 'BDC_VCTO_SEG_PARCELA'
      Origin = 'BDC_VCTO_SEG_PARCELA'
    end
    object fdqryLISTA_BORDERO_COBBDC_VALOR: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Total'
      FieldName = 'BDC_VALOR'
      Origin = 'BDC_VALOR'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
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
      'select '
      '    tb_bordero_cobranca.bdc_empresa,'
      '    tb_bordero_cobranca.bdc_id,'
      '    tb_bordero_cobranca.bdc_dt_lancamento,'
      '    tb_bordero_cobranca.bdc_dt_emissao,'
      '    tb_bordero_cobranca.bdc_status,'
      '    tb_bordero_cobranca.bdc_valor,'
      '    tb_bordero_cobranca.bdc_mes,'
      '    tb_bordero_cobranca.bdc_ano,'
      '    tb_bordero_cobranca.bdc_vcto_pri_parcela,'
      '    tb_bordero_cobranca.bdc_vcto_seg_parcela,'
      '    tb_bordero_cobranca.bdc_usuario'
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
      
        '      (tb_bordero_cobranca_item.bci_bordero_cobranca = :bci_bord' +
        'ero_cobranca)'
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
        Name = 'BCI_BORDERO_COBRANCA'
        DataType = ftInteger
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
      '    tb_cliente.cli_vcto_boleto,'
      '    tb_cliente.cli_valor_mensalidade,'
      '    tb_cliente.cli_dt_inicio'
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
      'select '
      '    tb_bordero_cobranca_item.bci_empresa,'
      '    tb_bordero_cobranca_item.bci_bordero_cobranca,'
      '    tb_bordero_cobranca_item.bci_sequencial,'
      '    tb_bordero_cobranca_item.bci_cliente,'
      '    tb_bordero_cobranca_item.bci_valor,'
      '    tb_bordero_cobranca_item.bci_gerar,'
      '    tb_bordero_cobranca_item.bci_dt_emissao,'
      '    tb_bordero_cobranca_item.bci_dt_vcto,'
      '    tb_bordero_cobranca_item.bci_recebimento,'
      '    tb_bordero_cobranca_item.bci_status,'
      '    tb_bordero_cobranca_item.bci_vendedor'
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
    Left = 440
    Top = 97
  end
end
