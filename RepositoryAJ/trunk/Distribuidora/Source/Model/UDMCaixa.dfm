object DMCaixa: TDMCaixa
  OldCreateOrder = False
  Height = 561
  Width = 887
  object fdtrnsctnCaixa: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 48
    Top = 32
  end
  object fdqryLISTA_CAIXA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsctnCaixa
    SQL.Strings = (
      'select '
      '    tb_caixa.cax_empresa,'
      '    tb_caixa.cax_id,'
      '    tb_caixa.cax_descricao,'
      '    tb_caixa.cax_status,'
      '    tb_caixa.cax_tipo,'
      '    tb_caixa.cax_usuario,'
      '    tb_usuario.usu_nome,'
      '    tb_caixa.cax_sistema'
      'from tb_caixa'
      
        '   left outer join tb_usuario on (tb_caixa.cax_usuario = tb_usua' +
        'rio.usu_id)'
      'where '
      '   ('
      '      (tb_caixa.cax_empresa = :pcax_empresa)'
      '   )'
      'order by tb_caixa.cax_descricao')
    Left = 48
    Top = 104
    ParamData = <
      item
        Name = 'PCAX_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_CAIXACAX_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'CAX_EMPRESA'
      Origin = 'CAX_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
    object fdqryLISTA_CAIXACAX_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CAX_ID'
      Origin = 'CAX_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CAIXACAX_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Conta'
      FieldName = 'CAX_DESCRICAO'
      Origin = 'CAX_DESCRICAO'
      Size = 50
    end
    object fdqryLISTA_CAIXACAX_STATUS: TStringField
      Alignment = taCenter
      DisplayLabel = 'Status'
      FieldName = 'CAX_STATUS'
      Origin = 'CAX_STATUS'
      Size = 1
    end
    object fdqryLISTA_CAIXACAX_TIPO: TStringField
      Alignment = taCenter
      DisplayLabel = 'Tipo'
      FieldName = 'CAX_TIPO'
      Origin = 'CAX_TIPO'
      Size = 1
    end
    object fdqryLISTA_CAIXACAX_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'CAX_USUARIO'
      Origin = 'CAX_USUARIO'
    end
    object fdqryLISTA_CAIXAUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_CAIXACAX_SISTEMA: TStringField
      FieldName = 'CAX_SISTEMA'
      Origin = 'CAX_SISTEMA'
      Size = 1
    end
  end
  object dsLISTA_CAIXA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CAIXA
    Left = 48
    Top = 176
  end
  object dsTB_CAIXA: TDataSource
    DataSet = fdqryTB_CAIXA
    Left = 160
    Top = 176
  end
  object fdqryTB_CAIXA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsctnCaixa
    SQL.Strings = (
      'select'
      '    tb_caixa.cax_empresa,'
      '    tb_caixa.cax_id,'
      '    tb_caixa.cax_descricao,'
      '    tb_caixa.cax_status,'
      '    tb_caixa.cax_tipo,'
      '    tb_caixa.cax_usuario,'
      '    tb_caixa.cax_conta_ativo,'
      '    tb_caixa.cax_sistema,'
      
        '    (select coalesce(valor_saldo, 0) from sp_saldo_conta_caixa(t' +
        'b_caixa.cax_empresa,'
      
        '                                                               t' +
        'b_caixa.cax_id)) as VALOR_SALDO'
      'from tb_caixa'
      'where '
      '   ('
      '      (tb_caixa.cax_empresa = :pcax_empresa)'
      '    and'
      '      (tb_caixa.cax_id = :pcax_id)'
      '   )')
    Left = 160
    Top = 104
    ParamData = <
      item
        Name = 'PCAX_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PCAX_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_CAIXACAX_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'CAX_EMPRESA'
      Origin = 'CAX_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CAIXACAX_ID: TIntegerField
      DisplayLabel = 'C'#243'd. Caixa'
      FieldName = 'CAX_ID'
      Origin = 'CAX_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CAIXACAX_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Caixa'
      FieldName = 'CAX_DESCRICAO'
      Origin = 'CAX_DESCRICAO'
      Size = 50
    end
    object fdqryTB_CAIXACAX_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CAX_STATUS'
      Origin = 'CAX_STATUS'
      Size = 1
    end
    object fdqryTB_CAIXACAX_TIPO: TStringField
      Alignment = taCenter
      DisplayLabel = 'Tipo'
      FieldName = 'CAX_TIPO'
      Origin = 'CAX_TIPO'
      Size = 1
    end
    object fdqryTB_CAIXACAX_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'CAX_USUARIO'
      Origin = 'CAX_USUARIO'
    end
    object fdqryTB_CAIXACAX_CONTA_ATIVO: TIntegerField
      DisplayLabel = 'Conta'
      FieldName = 'CAX_CONTA_ATIVO'
      Origin = 'CAX_CONTA_ATIVO'
    end
    object fdqryTB_CAIXACAX_SISTEMA: TStringField
      FieldName = 'CAX_SISTEMA'
      Origin = 'CAX_SISTEMA'
      Size = 1
    end
    object fdqryTB_CAIXAVALOR_SALDO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_SALDO'
      Origin = 'VALOR_SALDO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryPESQUISA_CAIXA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsctnCaixa
    SQL.Strings = (
      'select '
      '    tb_caixa.cax_empresa,'
      '    tb_caixa.cax_id,'
      '    tb_caixa.cax_descricao,'
      '    tb_caixa.cax_status,'
      '    tb_caixa.cax_tipo'
      'from tb_caixa'
      'where '
      '   ('
      '      (tb_caixa.cax_empresa = :cax_empresa)'
      '    and '
      '      (tb_caixa.cax_status <> '#39'I'#39')'
      '    and '
      '      (tb_caixa.cax_tipo <> '#39'P'#39')'
      '   )'
      'order by tb_caixa.cax_descricao')
    Left = 272
    Top = 104
    ParamData = <
      item
        Name = 'CAX_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_CAIXACAX_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CAX_ID'
      Origin = 'CAX_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_CAIXACAX_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'CAX_DESCRICAO'
      Origin = 'CAX_DESCRICAO'
      Size = 50
    end
    object fdqryPESQUISA_CAIXACAX_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'CAX_TIPO'
      Origin = 'CAX_TIPO'
      Visible = False
      Size = 1
    end
  end
  object fdqryLISTA_MOVIMENTO_CAIXA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsctnCaixa
    SQL.Strings = (
      'select '
      '    tb_movimento_caixa.mov_empresa,'
      '    tb_movimento_caixa.mov_id,'
      '    tb_movimento_caixa.mov_caixa,'
      '    tb_movimento_caixa.mov_debito_credito,'
      '    tb_movimento_caixa.mov_dt_emissao,'
      
        '    case tb_movimento_caixa.mov_debito_credito when '#39'C'#39' then tb_' +
        'movimento_caixa.mov_valor'
      
        '                                               when '#39'D'#39' then tb_' +
        'movimento_caixa.mov_valor * -1'
      '                                               end as mov_valor,'
      '    tb_movimento_caixa.mov_compensado,'
      '    tb_movimento_caixa.mov_fechamento,'
      '    tb_movimento_caixa.mov_dt_compensado,'
      '    tb_movimento_caixa.mov_dt_agendado,'
      '    tb_movimento_caixa.mov_usuario,'
      '    tb_movimento_caixa.mov_dt_lancamento,'
      '    tb_movimento_caixa.mov_historico,'
      '    tb_movimento_caixa.mov_observacao,'
      '    tb_movimento_caixa.mov_status,'
      '    tb_movimento_caixa.mov_plano_conta,'
      '    tb_movimento_caixa.mov_especie_moeda,'
      '    tb_movimento_caixa.mov_origem,'
      '    tb_movimento_caixa.mov_id_origem,'
      '    tb_plano_conta.plc_codigo,'
      '    tb_plano_conta.plc_descricao,'
      '    tb_caixa.cax_descricao,'
      '    tb_usuario.usu_nome'
      'from tb_movimento_caixa'
      
        '   left outer join tb_plano_conta on (tb_movimento_caixa.mov_emp' +
        'resa = tb_plano_conta.plc_empresa) and (tb_movimento_caixa.mov_p' +
        'lano_conta = tb_plano_conta.plc_id)'
      
        '   left outer join tb_caixa on (tb_movimento_caixa.mov_empresa =' +
        ' tb_caixa.cax_empresa) and (tb_movimento_caixa.mov_caixa = tb_ca' +
        'ixa.cax_id)'
      
        '   left outer join tb_usuario on (tb_movimento_caixa.mov_usuario' +
        ' = tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_movimento_caixa.mov_empresa = :mov_empresa)'
      '     and'
      '      (tb_movimento_caixa.mov_caixa = :mov_caixa)'
      '     and'
      '      (tb_movimento_caixa.mov_especie_moeda = '#39'DN'#39')'
      '     and'
      '      (tb_movimento_caixa.mov_status <> '#39'C'#39')'
      '     and'
      '      (tb_movimento_caixa.mov_origem <> '#39'SD.FINAL'#39')'
      '   )'
      'order by tb_movimento_caixa.mov_id desc')
    Left = 87
    Top = 249
    ParamData = <
      item
        Name = 'MOV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MOV_CAIXA'
        ParamType = ptInput
      end>
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_EMPRESA: TIntegerField
      FieldName = 'MOV_EMPRESA'
      Origin = 'MOV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'MOV_ID'
      Origin = 'MOV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_CAIXA: TIntegerField
      DisplayLabel = 'Caixa'
      FieldName = 'MOV_CAIXA'
      Origin = 'MOV_CAIXA'
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_DEBITO_CREDITO: TStringField
      DisplayLabel = 'Tipo Movimento'
      FieldName = 'MOV_DEBITO_CREDITO'
      Origin = 'MOV_DEBITO_CREDITO'
      Size = 1
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_DT_EMISSAO: TDateField
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'MOV_DT_EMISSAO'
      Origin = 'MOV_DT_EMISSAO'
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'MOV_VALOR'
      Origin = 'MOV_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_COMPENSADO: TStringField
      DisplayLabel = 'Compensado'
      FieldName = 'MOV_COMPENSADO'
      Origin = 'MOV_COMPENSADO'
      Size = 1
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_DT_COMPENSADO: TDateField
      DisplayLabel = 'Dt. Compensa'#231#227'o'
      FieldName = 'MOV_DT_COMPENSADO'
      Origin = 'MOV_DT_COMPENSADO'
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_DT_AGENDADO: TDateField
      DisplayLabel = 'Dt. Agendamento'
      FieldName = 'MOV_DT_AGENDADO'
      Origin = 'MOV_DT_AGENDADO'
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'MOV_USUARIO'
      Origin = 'MOV_USUARIO'
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data hora lan'#231'amento'
      FieldName = 'MOV_DT_LANCAMENTO'
      Origin = 'MOV_DT_LANCAMENTO'
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_HISTORICO: TStringField
      DisplayLabel = 'Hist'#243'rico'
      FieldName = 'MOV_HISTORICO'
      Origin = 'MOV_HISTORICO'
      Size = 100
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_OBSERVACAO: TBlobField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'MOV_OBSERVACAO'
      Origin = 'MOV_OBSERVACAO'
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'MOV_STATUS'
      Origin = 'MOV_STATUS'
      Size = 1
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_PLANO_CONTA: TIntegerField
      DisplayLabel = 'Plano de Contas'
      FieldName = 'MOV_PLANO_CONTA'
      Origin = 'MOV_PLANO_CONTA'
    end
    object fdqryLISTA_MOVIMENTO_CAIXAPLC_CODIGO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Plano de Contas'
      FieldName = 'PLC_CODIGO'
      Origin = 'PLC_CODIGO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_MOVIMENTO_CAIXAPLC_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Plano de Contas'
      FieldName = 'PLC_DESCRICAO'
      Origin = 'PLC_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_MOVIMENTO_CAIXACAX_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Caixa'
      FieldName = 'CAX_DESCRICAO'
      Origin = 'CAX_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_MOVIMENTO_CAIXAUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_ESPECIE_MOEDA: TStringField
      Alignment = taCenter
      DisplayLabel = 'Esp'#233'cie Moeda'
      FieldName = 'MOV_ESPECIE_MOEDA'
      Origin = 'MOV_ESPECIE_MOEDA'
      Size = 2
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'MOV_ORIGEM'
      Origin = 'MOV_ORIGEM'
      Size = 30
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_ID_ORIGEM: TIntegerField
      DisplayLabel = 'C'#243'd. Origem'
      FieldName = 'MOV_ID_ORIGEM'
      Origin = 'MOV_ID_ORIGEM'
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_FECHAMENTO: TIntegerField
      DisplayLabel = 'Fechamento'
      FieldName = 'MOV_FECHAMENTO'
      Origin = 'MOV_FECHAMENTO'
    end
  end
  object dsLISTA_MOVIMENTO_CAIXA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_MOVIMENTO_CAIXA
    Left = 87
    Top = 296
  end
end
