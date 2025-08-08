object DmPlanoContas: TDmPlanoContas
  OldCreateOrder = False
  Height = 410
  Width = 796
  object fdtrnsPlanoContas: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 56
    Top = 8
  end
  object fdqryLISTA_PLANO_CONTAS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPlanoContas
    SQL.Strings = (
      'select '
      '    tb_plano_conta.plc_id,'
      '    tb_plano_conta.plc_status, '
      '    tb_plano_conta.plc_codigo,'
      '    tb_plano_conta.plc_pai,'
      '    tb_plano_conta.plc_nivel_1,'
      '    tb_plano_conta.plc_nivel_2,'
      '    tb_plano_conta.plc_nivel_3,'
      '    tb_plano_conta.plc_descricao,'
      '    tb_plano_conta.plc_tipo_conta,'
      '    tb_plano_conta.plc_usuario,'
      '    tb_plano_conta.plc_dt_cadastro'
      'from tb_plano_conta'
      'where '
      '   ('
      '      (tb_plano_conta.plc_empresa = :plc_empresa)'
      '   )'
      '   order by tb_plano_conta.plc_codigo, tb_plano_conta.plc_id')
    Left = 216
    Top = 72
    ParamData = <
      item
        Name = 'PLC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_PLANO_CONTASPLC_ID: TIntegerField
      DisplayLabel = 'Id'
      FieldName = 'PLC_ID'
      Origin = 'PLC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PLANO_CONTASPLC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PLC_STATUS'
      Origin = 'PLC_STATUS'
      Size = 1
    end
    object fdqryLISTA_PLANO_CONTASPLC_CODIGO: TStringField
      DisplayLabel = 'C'#243'digo'
      DisplayWidth = 30
      FieldName = 'PLC_CODIGO'
      Origin = 'PLC_CODIGO'
      Size = 30
    end
    object fdqryLISTA_PLANO_CONTASPLC_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PLC_DESCRICAO'
      Origin = 'PLC_DESCRICAO'
      Size = 80
    end
    object fdqryLISTA_PLANO_CONTASPLC_TIPO_CONTA: TStringField
      DisplayLabel = 'Tipo Conta'
      FieldName = 'PLC_TIPO_CONTA'
      Origin = 'PLC_TIPO_CONTA'
      Size = 1
    end
    object fdqryLISTA_PLANO_CONTASPLC_PAI: TStringField
      FieldName = 'PLC_PAI'
      Origin = 'PLC_PAI'
      Size = 30
    end
    object fdqryLISTA_PLANO_CONTASPLC_NIVEL_1: TIntegerField
      FieldName = 'PLC_NIVEL_1'
      Origin = 'PLC_NIVEL_1'
    end
    object fdqryLISTA_PLANO_CONTASPLC_NIVEL_2: TIntegerField
      FieldName = 'PLC_NIVEL_2'
      Origin = 'PLC_NIVEL_2'
    end
    object fdqryLISTA_PLANO_CONTASPLC_NIVEL_3: TIntegerField
      FieldName = 'PLC_NIVEL_3'
      Origin = 'PLC_NIVEL_3'
    end
    object fdqryLISTA_PLANO_CONTASPLC_USUARIO: TIntegerField
      FieldName = 'PLC_USUARIO'
      Origin = 'PLC_USUARIO'
    end
    object fdqryLISTA_PLANO_CONTASPLC_DT_CADASTRO: TSQLTimeStampField
      FieldName = 'PLC_DT_CADASTRO'
      Origin = 'PLC_DT_CADASTRO'
    end
  end
  object fdqryTB_PLANO_CONTAS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPlanoContas
    SQL.Strings = (
      'select '
      '    tb_plano_conta.plc_empresa,'
      '    tb_plano_conta.plc_id,'
      '    tb_plano_conta.plc_codigo,'
      '    tb_plano_conta.plc_pai,'
      '    tb_plano_conta.plc_nivel_1,'
      '    tb_plano_conta.plc_nivel_2,'
      '    tb_plano_conta.plc_nivel_3,'
      '    tb_plano_conta.plc_descricao,'
      '    tb_plano_conta.plc_tipo_conta,'
      '    tb_plano_conta.plc_usuario,'
      '    tb_plano_conta.plc_dt_cadastro,'
      '    tb_plano_conta.plc_status'
      'from tb_plano_conta'
      'where '
      '   ('
      '      (tb_plano_conta.plc_empresa = :plc_empresa)'
      '    and'
      '      (tb_plano_conta.plc_id = :plc_id)'
      '   )'
      '   order by tb_plano_conta.plc_codigo')
    Left = 61
    Top = 73
    ParamData = <
      item
        Name = 'PLC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PLC_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_PLANO_CONTASPLC_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'PLC_EMPRESA'
      Origin = 'PLC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PLANO_CONTASPLC_NIVEL_1: TIntegerField
      DisplayLabel = 'Nivel 1'
      FieldName = 'PLC_NIVEL_1'
      Origin = 'PLC_NIVEL_1'
    end
    object fdqryTB_PLANO_CONTASPLC_NIVEL_2: TIntegerField
      DisplayLabel = 'Nivel 2'
      FieldName = 'PLC_NIVEL_2'
      Origin = 'PLC_NIVEL_2'
    end
    object fdqryTB_PLANO_CONTASPLC_NIVEL_3: TIntegerField
      DisplayLabel = 'Nivel 3'
      FieldName = 'PLC_NIVEL_3'
      Origin = 'PLC_NIVEL_3'
    end
    object fdqryTB_PLANO_CONTASPLC_DESCRICAO: TStringField
      DisplayLabel = 'Desri'#231#227'o'
      FieldName = 'PLC_DESCRICAO'
      Origin = 'PLC_DESCRICAO'
      Size = 80
    end
    object fdqryTB_PLANO_CONTASPLC_TIPO_CONTA: TStringField
      DisplayLabel = 'Tipo Conta'
      FieldName = 'PLC_TIPO_CONTA'
      Origin = 'PLC_TIPO_CONTA'
      Size = 1
    end
    object fdqryTB_PLANO_CONTASPLC_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'PLC_USUARIO'
      Origin = 'PLC_USUARIO'
    end
    object fdqryTB_PLANO_CONTASPLC_DT_CADASTRO: TSQLTimeStampField
      DisplayLabel = 'Data hora lan'#231'amento'
      FieldName = 'PLC_DT_CADASTRO'
      Origin = 'PLC_DT_CADASTRO'
    end
    object fdqryTB_PLANO_CONTASPLC_CODIGO: TStringField
      FieldName = 'PLC_CODIGO'
      Origin = 'PLC_CODIGO'
      Size = 30
    end
    object fdqryTB_PLANO_CONTASPLC_ID: TIntegerField
      FieldName = 'PLC_ID'
      Origin = 'PLC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PLANO_CONTASPLC_PAI: TStringField
      FieldName = 'PLC_PAI'
      Origin = 'PLC_PAI'
      Size = 30
    end
    object fdqryTB_PLANO_CONTASPLC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PLC_STATUS'
      Origin = 'PLC_STATUS'
      Size = 1
    end
  end
  object dsTB_PLANO_CONTAS: TDataSource
    DataSet = fdqryTB_PLANO_CONTAS
    Left = 61
    Top = 129
  end
  object dsLISTA_PLANO_CONTAS: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PLANO_CONTAS
    Left = 216
    Top = 128
  end
  object fdqryPESQUISAR_PLANO_CONTAS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPlanoContas
    SQL.Strings = (
      'select '
      '    tb_plano_conta.plc_empresa,'
      '    tb_plano_conta.plc_id,'
      '    tb_plano_conta.plc_codigo,'
      '    tb_plano_conta.plc_pai,'
      '    tb_plano_conta.plc_descricao,'
      '    case tb_plano_conta.plc_tipo_conta when '#39'A'#39' then '#39'ATIVO'#39
      '                                       when '#39'P'#39' then '#39'PASSIVO'#39' '
      '                                       when '#39'R'#39' then '#39'RECEITAS'#39
      '                                       when '#39'D'#39' then '#39'DESPESAS'#39
      
        '                                       when '#39'T'#39' then '#39'RECEITAS E' +
        ' DESPESAS'#39
      '    end as plc_tipo_conta'
      '                '
      'from tb_plano_conta'
      'where '
      '   ('
      '     (tb_plano_conta.plc_empresa = :plc_empresa)'
      '    and '
      '     ((tb_plano_conta.plc_tipo_conta = :plc_tipo_conta) '
      '      or'
      '      (tb_plano_conta.plc_tipo_conta = '#39'T'#39')) '
      '    )'
      'order by tb_plano_conta.plc_codigo')
    Left = 392
    Top = 72
    ParamData = <
      item
        Name = 'PLC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PLC_TIPO_CONTA'
        DataType = ftString
        ParamType = ptInput
        Size = 1
      end>
    object fdqryPESQUISAR_PLANO_CONTASPLC_CODIGO: TStringField
      DisplayLabel = 'C'#243'digo'
      DisplayWidth = 30
      FieldName = 'PLC_CODIGO'
      Origin = 'PLC_CODIGO'
      Size = 30
    end
    object fdqryPESQUISAR_PLANO_CONTASPLC_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      DisplayWidth = 30
      FieldName = 'PLC_DESCRICAO'
      Origin = 'PLC_DESCRICAO'
      Size = 80
    end
    object fdqryPESQUISAR_PLANO_CONTASPLC_TIPO_CONTA: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo Conta'
      DisplayWidth = 20
      FieldName = 'PLC_TIPO_CONTA'
      Origin = 'PLC_TIPO_CONTA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 19
    end
    object fdqryPESQUISAR_PLANO_CONTASPLC_ID: TIntegerField
      DisplayLabel = 'Id'
      DisplayWidth = 10
      FieldName = 'PLC_ID'
      Origin = 'PLC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
    object fdqryPESQUISAR_PLANO_CONTASPLC_EMPRESA: TIntegerField
      FieldName = 'PLC_EMPRESA'
      Origin = 'PLC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
  end
  object fdqryRel_Plano_Contas: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPlanoContas
    SQL.Strings = (
      'select '
      '    tb_plano_conta.plc_id,'
      '    tb_plano_conta.plc_codigo,'
      '    tb_plano_conta.plc_pai,'
      '    tb_plano_conta.plc_descricao,'
      '    tb_plano_conta.plc_tipo_conta,'
      '    tb_plano_conta.plc_usuario,'
      '    tb_plano_conta.plc_dt_cadastro,'
      
        '    (select valor from sp_plano_contas_valor(:plc_empresa, :psta' +
        'tus, :ptipo_data, :pData_Inicial, :pData_Final, tb_plano_conta.p' +
        'lc_codigo, :pCaixa)) as Valor'
      'from tb_plano_conta'
      'where '
      '   ('
      '      (tb_plano_conta.plc_empresa = :plc_empresa)'
      '      and'
      
        '      ((select valor from sp_plano_contas_valor(:plc_empresa, :p' +
        'status, :ptipo_data, :pData_Inicial, :pData_Final, tb_plano_cont' +
        'a.plc_codigo, :pCaixa)) > 0)'
      '   )'
      '   order by tb_plano_conta.plc_codigo')
    Left = 64
    Top = 216
    ParamData = <
      item
        Name = 'PLC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PSTATUS'
        DataType = ftString
        ParamType = ptInput
        Size = 1
      end
      item
        Name = 'PTIPO_DATA'
        DataType = ftString
        ParamType = ptInput
        Size = 1
      end
      item
        Name = 'PDATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'PDATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'PCAIXA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryRel_Plano_ContasPLC_ID: TIntegerField
      FieldName = 'PLC_ID'
      Origin = 'PLC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRel_Plano_ContasPLC_CODIGO: TStringField
      DisplayWidth = 30
      FieldName = 'PLC_CODIGO'
      Origin = 'PLC_CODIGO'
      Size = 30
    end
    object fdqryRel_Plano_ContasPLC_PAI: TStringField
      DisplayWidth = 30
      FieldName = 'PLC_PAI'
      Origin = 'PLC_PAI'
      Size = 10
    end
    object fdqryRel_Plano_ContasPLC_DESCRICAO: TStringField
      FieldName = 'PLC_DESCRICAO'
      Origin = 'PLC_DESCRICAO'
      Size = 80
    end
    object fdqryRel_Plano_ContasPLC_TIPO_CONTA: TStringField
      FieldName = 'PLC_TIPO_CONTA'
      Origin = 'PLC_TIPO_CONTA'
      Size = 1
    end
    object fdqryRel_Plano_ContasPLC_USUARIO: TIntegerField
      FieldName = 'PLC_USUARIO'
      Origin = 'PLC_USUARIO'
    end
    object fdqryRel_Plano_ContasPLC_DT_CADASTRO: TSQLTimeStampField
      FieldName = 'PLC_DT_CADASTRO'
      Origin = 'PLC_DT_CADASTRO'
    end
    object fdqryRel_Plano_ContasVALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR'
      Origin = 'VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryRel_Plano_Contas_Mov: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPlanoContas
    SQL.Strings = (
      'select '
      '    tb_movimento_caixa.mov_id,'
      '    tb_movimento_caixa.mov_valor,'
      '    tb_movimento_caixa.mov_dt_emissao,'
      '    tb_movimento_caixa.mov_dt_compensado,'
      '    tb_movimento_caixa.mov_dt_agendado,'
      '    tb_movimento_caixa.mov_debito_credito,'
      '    tb_movimento_caixa.mov_caixa,'
      '    tb_movimento_caixa.mov_plano_conta,'
      '    tb_plano_conta.plc_codigo,'
      '    tb_plano_conta.plc_descricao,'
      '    tb_caixa.cax_descricao,'
      '    tb_movimento_caixa.mov_historico'
      'from tb_movimento_caixa'
      
        '   left outer join tb_plano_conta on (tb_movimento_caixa.mov_emp' +
        'resa = tb_plano_conta.plc_empresa) and (tb_movimento_caixa.mov_p' +
        'lano_conta = tb_plano_conta.plc_id)'
      
        '   left outer join tb_caixa on (tb_movimento_caixa.mov_empresa =' +
        ' tb_caixa.cax_empresa) and (tb_movimento_caixa.mov_caixa = tb_ca' +
        'ixa.cax_id)'
      'where '
      '   ('
      '      (tb_movimento_caixa.mov_empresa = :mov_empresa)'
      '   and '
      '      (tb_movimento_caixa.mov_plano_conta = :mov_plano_conta)'
      '   and '
      '      (tb_movimento_caixa.mov_status = '#39'P'#39')'
      '   and '
      
        '      (tb_movimento_caixa.mov_dt_compensado between :pdata_inici' +
        'al and :pdata_final)'
      '   )'
      'order by tb_movimento_caixa.mov_dt_compensado')
    Left = 216
    Top = 216
    ParamData = <
      item
        Name = 'MOV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MOV_PLANO_CONTA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PDATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'PDATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryRel_Plano_Contas_MovMOV_VALOR: TBCDField
      FieldName = 'MOV_VALOR'
      Origin = 'MOV_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Plano_Contas_MovMOV_DT_EMISSAO: TDateField
      FieldName = 'MOV_DT_EMISSAO'
      Origin = 'MOV_DT_EMISSAO'
    end
    object fdqryRel_Plano_Contas_MovMOV_DT_COMPENSADO: TDateField
      FieldName = 'MOV_DT_COMPENSADO'
      Origin = 'MOV_DT_COMPENSADO'
    end
    object fdqryRel_Plano_Contas_MovMOV_DEBITO_CREDITO: TStringField
      FieldName = 'MOV_DEBITO_CREDITO'
      Origin = 'MOV_DEBITO_CREDITO'
      Size = 1
    end
    object fdqryRel_Plano_Contas_MovMOV_CAIXA: TIntegerField
      FieldName = 'MOV_CAIXA'
      Origin = 'MOV_CAIXA'
    end
    object fdqryRel_Plano_Contas_MovMOV_PLANO_CONTA: TIntegerField
      FieldName = 'MOV_PLANO_CONTA'
      Origin = 'MOV_PLANO_CONTA'
    end
    object fdqryRel_Plano_Contas_MovPLC_CODIGO: TStringField
      AutoGenerateValue = arDefault
      DisplayWidth = 30
      FieldName = 'PLC_CODIGO'
      Origin = 'PLC_CODIGO'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryRel_Plano_Contas_MovPLC_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PLC_DESCRICAO'
      Origin = 'PLC_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryRel_Plano_Contas_MovMOV_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'MOV_ID'
      Origin = 'MOV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRel_Plano_Contas_MovCAX_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CAX_DESCRICAO'
      Origin = 'CAX_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryRel_Plano_Contas_MovMOV_HISTORICO: TStringField
      FieldName = 'MOV_HISTORICO'
      Origin = 'MOV_HISTORICO'
      Size = 100
    end
    object fdqryRel_Plano_Contas_MovMOV_DT_AGENDADO: TDateField
      DisplayLabel = 'Dt. Agendado'
      FieldName = 'MOV_DT_AGENDADO'
      Origin = 'MOV_DT_AGENDADO'
    end
  end
  object fdqryRel_Plano_Contas_Rec: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPlanoContas
    SQL.Strings = (
      'select '
      '    tb_recebimento_item.rit_recebimento,'
      '    tb_recebimento_item.rit_valor,'
      '    tb_recebimento_item.rit_dt_acao,'
      '    tb_recebimento.rec_dt_emissao,'
      '    tb_recebimento.rec_documento,'
      '    tb_recebimento.rec_cliente,'
      
        '    coalesce(tb_cliente.cli_fantasia_apelido, tb_cliente.cli_rso' +
        'cial_nome) as cli_rsocial_nome'
      'from tb_recebimento_item'
      
        '   left outer join tb_recebimento on (tb_recebimento_item.rit_re' +
        'cebimento = tb_recebimento.rec_id) and (tb_recebimento_item.rit_' +
        'empresa = tb_recebimento.rec_empresa)'
      
        '   left outer join tb_cliente on (tb_recebimento.rec_empresa = t' +
        'b_cliente.cli_empresa) and (tb_recebimento.rec_cliente = tb_clie' +
        'nte.cli_id)'
      'where'
      '   ('
      '      (tb_recebimento_item.rit_empresa = :pempresa)'
      '   and '
      '      (tb_recebimento.rec_plano_contas = :pplano_contas)'
      '   and '
      
        '      (tb_recebimento_item.rit_dt_acao between :pdata_inicial an' +
        'd :pdata_final)'
      '   and '
      '      (tb_recebimento_item.rit_acao = '#39'RC'#39')'
      '   )')
    Left = 64
    Top = 272
    ParamData = <
      item
        Name = 'PEMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PPLANO_CONTAS'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PDATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'PDATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryRel_Plano_Contas_RecRIT_RECEBIMENTO: TIntegerField
      FieldName = 'RIT_RECEBIMENTO'
      Origin = 'RIT_RECEBIMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRel_Plano_Contas_RecRIT_VALOR: TBCDField
      FieldName = 'RIT_VALOR'
      Origin = 'RIT_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Plano_Contas_RecRIT_DT_ACAO: TDateField
      FieldName = 'RIT_DT_ACAO'
      Origin = 'RIT_DT_ACAO'
    end
    object fdqryRel_Plano_Contas_RecREC_DT_EMISSAO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRel_Plano_Contas_RecREC_DOCUMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRel_Plano_Contas_RecREC_CLIENTE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRel_Plano_Contas_RecCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object fdqryRel_Plano_Contas_Pag: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPlanoContas
    SQL.Strings = (
      'select '
      '    tb_pagamento_item.pit_pagamento,'
      '    tb_pagamento_item.pit_valor,'
      '    tb_pagamento_item.pit_dt_acao,'
      '    tb_pagamento.pag_dt_emissao,'
      '    tb_pagamento.pag_documento,'
      '    tb_pagamento.pag_fornecedor,'
      '    tb_fornecedor.for_rsocial_nome'
      'from tb_pagamento_item'
      
        '   left outer join tb_pagamento on (tb_pagamento_item.pit_pagame' +
        'nto = tb_pagamento.pag_id) and (tb_pagamento_item.pit_empresa = ' +
        'tb_pagamento.pag_empresa)'
      
        '   left outer join tb_fornecedor on (tb_pagamento.pag_empresa = ' +
        'tb_fornecedor.for_empresa) and (tb_pagamento.pag_fornecedor = tb' +
        '_fornecedor.for_id)'
      'where'
      '   ('
      '      (tb_pagamento_item.pit_empresa = :pempresa)'
      '   and '
      '      (tb_pagamento.pag_plano_contas = :pplano_contas)'
      '   and '
      
        '      (tb_pagamento_item.pit_dt_acao between :pdata_inicial and ' +
        ':pdata_final)'
      '   and '
      '      (tb_pagamento_item.pit_acao = '#39'PG'#39')'
      '   )')
    Left = 216
    Top = 272
    ParamData = <
      item
        Name = 'PEMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PPLANO_CONTAS'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PDATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'PDATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryRel_Plano_Contas_PagPIT_PAGAMENTO: TIntegerField
      FieldName = 'PIT_PAGAMENTO'
      Origin = 'PIT_PAGAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRel_Plano_Contas_PagPIT_VALOR: TBCDField
      FieldName = 'PIT_VALOR'
      Origin = 'PIT_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Plano_Contas_PagPIT_DT_ACAO: TDateField
      FieldName = 'PIT_DT_ACAO'
      Origin = 'PIT_DT_ACAO'
    end
    object fdqryRel_Plano_Contas_PagPAG_DT_EMISSAO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'PAG_DT_EMISSAO'
      Origin = 'PAG_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRel_Plano_Contas_PagPAG_DOCUMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PAG_DOCUMENTO'
      Origin = 'PAG_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRel_Plano_Contas_PagPAG_FORNECEDOR: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PAG_FORNECEDOR'
      Origin = 'PAG_FORNECEDOR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRel_Plano_Contas_PagFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object fdqrySALDO_PLANO_CONTAS: TFDQuery
    Connection = DMBase.fdconBase
    FetchOptions.AssignedValues = [evRowsetSize]
    FetchOptions.RowsetSize = 10
    SQL.Strings = (
      'select'
      '       sp_plano_contas.conta_id,'
      '       sp_plano_contas.conta_codigo,'
      '       sp_plano_contas.conta_desc,'
      '       sp_plano_contas.conta_pai, '
      '       sp_plano_contas.conta_tipo, '
      '       sp_plano_contas.saldo_ant,'
      '       sp_plano_contas.debito,'
      '       sp_plano_contas.credito,'
      '       sp_plano_contas.saldo_periodo,'
      
        '       (sp_plano_contas.conta_codigo || '#39'                       ' +
        '          '#39' || sp_plano_contas.conta_desc) as descricao'
      'from sp_plano_contas(:empresa, :dt_inicial, :dt_final)'
      'order by sp_plano_contas.conta_codigo, sp_plano_contas.conta_id')
    Left = 401
    Top = 224
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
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
    object fdqrySALDO_PLANO_CONTASCONTA_ID: TIntegerField
      DisplayLabel = 'Id.'
      FieldName = 'CONTA_ID'
      Origin = 'CONTA_ID'
    end
    object fdqrySALDO_PLANO_CONTASCONTA_CODIGO: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CONTA_CODIGO'
      Origin = 'CONTA_CODIGO'
      Size = 30
    end
    object fdqrySALDO_PLANO_CONTASCONTA_DESC: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'CONTA_DESC'
      Origin = 'CONTA_DESC'
      Size = 80
    end
    object fdqrySALDO_PLANO_CONTASSALDO_ANT: TBCDField
      DisplayLabel = 'Saldo Anterior'
      FieldName = 'SALDO_ANT'
      Origin = 'SALDO_ANT'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySALDO_PLANO_CONTASDEBITO: TBCDField
      DisplayLabel = 'D'#233'bito'
      FieldName = 'DEBITO'
      Origin = 'DEBITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySALDO_PLANO_CONTASCREDITO: TBCDField
      DisplayLabel = 'Cr'#233'dito'
      FieldName = 'CREDITO'
      Origin = 'CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySALDO_PLANO_CONTASSALDO_PERIODO: TBCDField
      DisplayLabel = 'Saldo Per'#237'odo'
      FieldName = 'SALDO_PERIODO'
      Origin = 'SALDO_PERIODO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySALDO_PLANO_CONTASCONTA_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'CONTA_TIPO'
      Origin = 'CONTA_TIPO'
      Size = 1
    end
    object fdqrySALDO_PLANO_CONTASCONTA_PAI: TStringField
      DisplayLabel = 'Pai'
      FieldName = 'CONTA_PAI'
      Origin = 'CONTA_PAI'
      Size = 30
    end
    object fdqrySALDO_PLANO_CONTASDESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DESCRICAO'
      Origin = 'DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 118
    end
  end
  object dsSALDO_PLANO_CONTAS: TDataSource
    AutoEdit = False
    DataSet = fdqrySALDO_PLANO_CONTAS
    Left = 401
    Top = 272
  end
  object frxdbdtstSALDO_PLANO_CONTAS: TfrxDBDataset
    UserName = 'frxDBSALDO_PLANO_CONTAS'
    CloseDataSource = False
    FieldAliases.Strings = (
      'CONTA_ID=CONTA_ID'
      'CONTA_CODIGO=CONTA_CODIGO'
      'CONTA_DESC=CONTA_DESC'
      'SALDO_ANT=SALDO_ANT'
      'DEBITO=DEBITO'
      'CREDITO=CREDITO'
      'SALDO_PERIODO=SALDO_PERIODO'
      'CONTA_TIPO=CONTA_TIPO'
      'CONTA_PAI=CONTA_PAI'
      'DESCRICAO=DESCRICAO')
    DataSet = fdqrySALDO_PLANO_CONTAS
    BCDToCurrency = False
    Left = 576
    Top = 220
  end
  object frxSALDO_PLANO_CONTAS: TfrxReport
    Version = '5.4.6'
    ParentReport = 'Repositorio\Minas Rio\Source\View\Rel\RelatorioPadraoRetrato.fr3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42016.732355763900000000
    ReportOptions.LastChange = 42636.403968518500000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      '                                             '
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;  '
      'end;'
      ''
      
        'procedure Memo23OnBeforePrint(Sender: TfrxComponent);           ' +
        '           '
      'begin'
      
        '                                                                ' +
        '                            '
      'end;    '
      ''
      ''
      'procedure Memo3OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '                                    '
      'end;'
      ''
      'procedure Memo17OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '                                                                ' +
        '   '
      'end;'
      ''
      'procedure GroupFooter1OnBeforePrint(Sender: TfrxComponent);'
      'begin                                           '
      
        '                                                                ' +
        '         '
      'end;'
      ''
      
        'procedure Footer1OnBeforePrint(Sender: TfrxComponent);          ' +
        '  '
      
        'begin                                                           ' +
        '                 '
      'end;'
      ''
      'begin                                                     '
      ''
      'end.')
    Left = 576
    Top = 272
    Datasets = <
      item
        DataSet = frxdbdtstSALDO_PLANO_CONTAS
        DataSetName = 'frxDBSALDO_PLANO_CONTAS'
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
    object RelGerenciamentoPositivacao: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 18.897637800000000000
        Top = 177.637910000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstSALDO_PLANO_CONTAS
        DataSetName = 'frxDBSALDO_PLANO_CONTAS'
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
        object frxDBClienteCLI_RSOCIAL_NOME: TfrxMemoView
          Left = 0.952380950000000000
          Top = 1.889763780000010000
          Width = 351.323748100000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstSALDO_PLANO_CONTAS
          DataSetName = 'frxDBSALDO_PLANO_CONTAS'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBSALDO_PLANO_CONTAS."DESCRICAO"]')
          ParentFont = False
        end
        object frxDBClienteCLI_LIMITE_CREDITO: TfrxMemoView
          Left = 355.984230950000000000
          Top = 1.889763780000010000
          Width = 97.930427140000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBSALDO_PLANO_CONTAS."SALDO_ANT"]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 652.079160000000000000
          Top = 2.000000000000000000
          Width = 97.930427140000000000
          Height = 15.118110240000000000
          DataField = 'SALDO_PERIODO'
          DataSet = frxdbdtstSALDO_PLANO_CONTAS
          DataSetName = 'frxDBSALDO_PLANO_CONTAS'
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBSALDO_PLANO_CONTAS."SALDO_PERIODO"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 460.134200000000000000
          Top = 1.889763780000010000
          Width = 90.371367140000000000
          Height = 15.118110240000000000
          DataSet = DMCliente.frxdbdtstREL_POSITIVACAO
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
            '[frxDBSALDO_PLANO_CONTAS."DEBITO"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 556.063390000000000000
          Top = 1.889763780000010000
          Width = 90.371367140000000000
          Height = 15.118110240000000000
          DataField = 'CREDITO'
          DataSet = frxdbdtstSALDO_PLANO_CONTAS
          DataSetName = 'frxDBSALDO_PLANO_CONTAS'
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBSALDO_PLANO_CONTAS."CREDITO"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 18.897632910000000000
        Top = 302.362400000000000000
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
      object Footer1: TfrxFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 219.212740000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'Footer1OnBeforePrint'
        object Memo1: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 5.559060000000000000
          Top = 3.779529999999994000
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
        object Memo14: TfrxMemoView
          Left = 460.134200000000000000
          Top = 3.779529999999994000
          Width = 90.371367140000000000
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
            '[SUM(<frxDBSALDO_PLANO_CONTAS."DEBITO">,MasterData1)]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 556.063390000000000000
          Top = 3.779529999999994000
          Width = 90.371367140000000000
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
            '[SUM(<frxDBSALDO_PLANO_CONTAS."CREDITO">,MasterData1)]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 99.779534880000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo23: TfrxMemoView
          Width = 374.173470000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Saldo do Plano de Contas')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 1.779530000000000000
          Top = 55.252010000000000000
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
          Left = 153.740260000000000000
          Top = 55.252053939999990000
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
          Top = 79.543294880000000000
          Width = 752.126470000000000000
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
          Left = 0.952380950000000000
          Top = 81.252010000000000000
          Width = 49.133850940000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 111.605924260000000000
          Top = 81.118149290000000000
          Width = 237.937848100000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Descri'#231#227'o da Conta')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 355.984230950000000000
          Top = 81.252010000000000000
          Width = 97.930427140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Saldo Anterior')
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
          Left = 1.779530000000000000
          Top = 30.133890000000000000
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
        object Memo2: TfrxMemoView
          Left = 652.079160000000000000
          Top = 81.488250000000000000
          Width = 97.930427140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Saldo Per'#237'odo')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 460.134200000000000000
          Top = 81.252010000000000000
          Width = 90.371367140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'D'#233'bito')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 556.063390000000000000
          Top = 81.252010000000000000
          Width = 90.371367140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Cr'#233'dito')
          ParentFont = False
        end
      end
    end
  end
  object fdqryRel_Plano_Contas_Banc: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPlanoContas
    SQL.Strings = (
      'select '
      '    tb_conta_bancaria_mov.cbcm_empresa,'
      '    tb_conta_bancaria_mov.cbcm_id,'
      '    tb_conta_bancaria_mov.cbcm_valor,'
      '    tb_conta_bancaria_mov.cbcm_dt_emissao,'
      '    tb_conta_bancaria_mov.cbcm_dt_compensado,'
      '    tb_conta_bancaria_mov.cbcm_dt_agendado,'
      '    tb_conta_bancaria_mov.cbcm_debito_credito,'
      '    tb_conta_bancaria_mov.cbcm_plano_conta,'
      '    tb_plano_conta.plc_codigo,'
      '    tb_plano_conta.plc_descricao,'
      '    tb_conta_bancaria.cbc_numero_conta,'
      '    tb_conta_bancaria_mov.cbcm_historico'
      'from tb_conta_bancaria_mov'
      
        '   left outer join tb_plano_conta on (tb_conta_bancaria_mov.cbcm' +
        '_empresa = tb_plano_conta.plc_empresa) and (tb_conta_bancaria_mo' +
        'v.cbcm_plano_conta = tb_plano_conta.plc_id)'
      
        '   left outer join tb_conta_bancaria on (tb_conta_bancaria_mov.c' +
        'bcm_empresa = tb_conta_bancaria.cbc_empresa) and (tb_conta_banca' +
        'ria_mov.cbcm_banco = tb_conta_bancaria.cbc_banco) and (tb_conta_' +
        'bancaria_mov.cbcm_banco_agencia = tb_conta_bancaria.cbc_banco_ag' +
        'encia) and (tb_conta_bancaria_mov.cbcm_numero_conta = tb_conta_b' +
        'ancaria.cbc_numero_conta)'
      'where '
      '   ('
      '      (tb_conta_bancaria_mov.cbcm_empresa = :mov_empresa)'
      '   and '
      
        '      (tb_conta_bancaria_mov.cbcm_plano_conta = :mov_plano_conta' +
        ')'
      '   and '
      '      (tb_conta_bancaria_mov.cbcm_status = '#39'P'#39')'
      '   and '
      
        '      (tb_conta_bancaria_mov.cbcm_dt_compensado between :pdata_i' +
        'nicial and :pdata_final)'
      '   )'
      'order by tb_conta_bancaria_mov.cbcm_dt_compensado')
    Left = 216
    Top = 344
    ParamData = <
      item
        Name = 'MOV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MOV_PLANO_CONTA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PDATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'PDATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryRel_Plano_Contas_BancCBCM_EMPRESA: TIntegerField
      FieldName = 'CBCM_EMPRESA'
      Origin = 'CBCM_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRel_Plano_Contas_BancCBCM_ID: TIntegerField
      FieldName = 'CBCM_ID'
      Origin = 'CBCM_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRel_Plano_Contas_BancCBCM_VALOR: TBCDField
      FieldName = 'CBCM_VALOR'
      Origin = 'CBCM_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Plano_Contas_BancCBCM_DT_EMISSAO: TDateField
      FieldName = 'CBCM_DT_EMISSAO'
      Origin = 'CBCM_DT_EMISSAO'
    end
    object fdqryRel_Plano_Contas_BancCBCM_DT_COMPENSADO: TDateField
      FieldName = 'CBCM_DT_COMPENSADO'
      Origin = 'CBCM_DT_COMPENSADO'
    end
    object fdqryRel_Plano_Contas_BancCBCM_DT_AGENDADO: TDateField
      FieldName = 'CBCM_DT_AGENDADO'
      Origin = 'CBCM_DT_AGENDADO'
    end
    object fdqryRel_Plano_Contas_BancCBCM_DEBITO_CREDITO: TStringField
      FieldName = 'CBCM_DEBITO_CREDITO'
      Origin = 'CBCM_DEBITO_CREDITO'
      Size = 1
    end
    object fdqryRel_Plano_Contas_BancCBCM_PLANO_CONTA: TIntegerField
      FieldName = 'CBCM_PLANO_CONTA'
      Origin = 'CBCM_PLANO_CONTA'
    end
    object fdqryRel_Plano_Contas_BancPLC_CODIGO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PLC_CODIGO'
      Origin = 'PLC_CODIGO'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryRel_Plano_Contas_BancPLC_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PLC_DESCRICAO'
      Origin = 'PLC_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryRel_Plano_Contas_BancCBC_NUMERO_CONTA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CBC_NUMERO_CONTA'
      Origin = 'CBC_NUMERO_CONTA'
      ProviderFlags = []
      ReadOnly = True
      Size = 15
    end
    object fdqryRel_Plano_Contas_BancCBCM_HISTORICO: TStringField
      FieldName = 'CBCM_HISTORICO'
      Origin = 'CBCM_HISTORICO'
      Size = 100
    end
  end
end
