object DMFechamentoCxFin: TDMFechamentoCxFin
  OldCreateOrder = False
  Height = 472
  Width = 908
  object fdtrnsFechamentoCxFin: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 97
    Top = 24
  end
  object fdqryTB_FECHAMENTO_CX_FIN: TFDQuery
    OnCalcFields = fdqryTB_FECHAMENTO_CX_FINCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCxFin
    SQL.Strings = (
      'select '
      '    tb_fechamento_cx_fin.fcx_empresa,'
      '    tb_fechamento_cx_fin.fcx_id,'
      '    tb_fechamento_cx_fin.fcx_caixa,'
      '    tb_fechamento_cx_fin.fcx_caixa_destino,'
      '    tb_fechamento_cx_fin.fcx_usuario,'
      '    tb_fechamento_cx_fin.fcx_dt_lancamento,'
      '    tb_fechamento_cx_fin.fcx_dt_fechamento,'
      '    tb_fechamento_cx_fin.fcx_status,'
      '    tb_fechamento_cx_fin.fcx_valor_total,'
      '    tb_fechamento_cx_fin.fcx_valor_caixa,'
      '    tb_fechamento_cx_fin.fcx_valor_diferenca'
      'from tb_fechamento_cx_fin'
      'where '
      '   ('
      '      (tb_fechamento_cx_fin.fcx_empresa = :fcx_empresa)'
      '   and '
      '      (tb_fechamento_cx_fin.fcx_id = :fcx_id)'
      '   )')
    Left = 97
    Top = 96
    ParamData = <
      item
        Name = 'FCX_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FCX_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_FECHAMENTO_CX_FINFCX_EMPRESA: TIntegerField
      FieldName = 'FCX_EMPRESA'
      Origin = 'FCX_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_FECHAMENTO_CX_FINFCX_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'FCX_ID'
      Origin = 'FCX_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_FECHAMENTO_CX_FINFCX_CAIXA: TIntegerField
      DisplayLabel = 'Caixa'
      FieldName = 'FCX_CAIXA'
      Origin = 'FCX_CAIXA'
    end
    object fdqryTB_FECHAMENTO_CX_FINFCX_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'FCX_USUARIO'
      Origin = 'FCX_USUARIO'
    end
    object fdqryTB_FECHAMENTO_CX_FINFCX_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'FCX_DT_LANCAMENTO'
      Origin = 'FCX_DT_LANCAMENTO'
    end
    object fdqryTB_FECHAMENTO_CX_FINFCX_DT_FECHAMENTO: TDateField
      DisplayLabel = 'Dt. Fechamento'
      FieldName = 'FCX_DT_FECHAMENTO'
      Origin = 'FCX_DT_FECHAMENTO'
    end
    object fdqryTB_FECHAMENTO_CX_FINFCX_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'FCX_STATUS'
      Origin = 'FCX_STATUS'
      Size = 1
    end
    object fdqryTB_FECHAMENTO_CX_FINFCX_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'FCX_VALOR_TOTAL'
      Origin = 'FCX_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_FECHAMENTO_CX_FINFCX_VALOR_CAIXA: TBCDField
      DisplayLabel = 'Valor Caixa'
      FieldName = 'FCX_VALOR_CAIXA'
      Origin = 'FCX_VALOR_CAIXA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_FECHAMENTO_CX_FINFCX_VALOR_DIFERENCA: TBCDField
      DisplayLabel = 'Valor Diferen'#231'a'
      FieldName = 'FCX_VALOR_DIFERENCA'
      Origin = 'FCX_VALOR_DIFERENCA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_FECHAMENTO_CX_FINFC_VALOR_TOTAL: TCurrencyField
      DisplayLabel = 'Valor Total'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_FECHAMENTO_CX_FINFC_VALOR_CAIXA: TCurrencyField
      DisplayLabel = 'Valor Caixa'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_CAIXA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_FECHAMENTO_CX_FINFC_VALOR_DIFERENCA: TCurrencyField
      DisplayLabel = 'Diferen'#231'a'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_DIFERENCA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_FECHAMENTO_CX_FINFCX_CAIXA_DESTINO: TIntegerField
      DisplayLabel = 'Caixa Destino'
      FieldName = 'FCX_CAIXA_DESTINO'
      Origin = 'FCX_CAIXA_DESTINO'
    end
    object fdqryTB_FECHAMENTO_CX_FINFC_VALOR_DEBITO: TCurrencyField
      DisplayLabel = 'Valor D'#233'bito'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_DEBITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_FECHAMENTO_CX_FINFC_VALOR_CREDITO: TCurrencyField
      DisplayLabel = 'Valor Cr'#233'dito'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
  end
  object fdqryLISTA_FECHAMENTO_CX_FIN: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCxFin
    SQL.Strings = (
      'select '
      '    tb_fechamento_cx_fin.fcx_empresa,'
      '    tb_fechamento_cx_fin.fcx_id,'
      '    tb_fechamento_cx_fin.fcx_caixa,'
      '    tb_fechamento_cx_fin.fcx_usuario,'
      '    tb_fechamento_cx_fin.fcx_dt_lancamento,'
      '    tb_fechamento_cx_fin.fcx_dt_fechamento,'
      '    tb_fechamento_cx_fin.fcx_status,'
      '    tb_fechamento_cx_fin.fcx_valor_total,'
      '    tb_fechamento_cx_fin.fcx_valor_caixa,'
      '    tb_fechamento_cx_fin.fcx_valor_diferenca,'
      '    tb_caixa.cax_descricao,'
      '    tb_usuario.usu_nome'
      'from tb_fechamento_cx_fin'
      
        '   left outer join tb_caixa on (tb_fechamento_cx_fin.fcx_empresa' +
        ' = tb_caixa.cax_empresa) and (tb_fechamento_cx_fin.fcx_caixa = t' +
        'b_caixa.cax_id)'
      
        '   left outer join tb_usuario on (tb_fechamento_cx_fin.fcx_usuar' +
        'io = tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_fechamento_cx_fin.fcx_empresa = :fcx_empresa)'
      '   )'
      'order by tb_fechamento_cx_fin.fcx_id desc')
    Left = 296
    Top = 96
    ParamData = <
      item
        Name = 'FCX_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_FECHAMENTO_CX_FINFCX_EMPRESA: TIntegerField
      FieldName = 'FCX_EMPRESA'
      Origin = 'FCX_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FECHAMENTO_CX_FINFCX_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'FCX_ID'
      Origin = 'FCX_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FECHAMENTO_CX_FINFCX_CAIXA: TIntegerField
      DisplayLabel = 'Caixa'
      FieldName = 'FCX_CAIXA'
      Origin = 'FCX_CAIXA'
    end
    object fdqryLISTA_FECHAMENTO_CX_FINFCX_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'FCX_USUARIO'
      Origin = 'FCX_USUARIO'
    end
    object fdqryLISTA_FECHAMENTO_CX_FINFCX_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'FCX_DT_LANCAMENTO'
      Origin = 'FCX_DT_LANCAMENTO'
    end
    object fdqryLISTA_FECHAMENTO_CX_FINFCX_DT_FECHAMENTO: TDateField
      DisplayLabel = 'Dt. Fechamento'
      FieldName = 'FCX_DT_FECHAMENTO'
      Origin = 'FCX_DT_FECHAMENTO'
    end
    object fdqryLISTA_FECHAMENTO_CX_FINFCX_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'FCX_STATUS'
      Origin = 'FCX_STATUS'
      Size = 1
    end
    object fdqryLISTA_FECHAMENTO_CX_FINFCX_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'FCX_VALOR_TOTAL'
      Origin = 'FCX_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FECHAMENTO_CX_FINFCX_VALOR_CAIXA: TBCDField
      DisplayLabel = 'Valor Caixa'
      FieldName = 'FCX_VALOR_CAIXA'
      Origin = 'FCX_VALOR_CAIXA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FECHAMENTO_CX_FINFCX_VALOR_DIFERENCA: TBCDField
      DisplayLabel = 'Valor Diferen'#231'a'
      FieldName = 'FCX_VALOR_DIFERENCA'
      Origin = 'FCX_VALOR_DIFERENCA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FECHAMENTO_CX_FINCAX_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Caixa'
      FieldName = 'CAX_DESCRICAO'
      Origin = 'CAX_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_FECHAMENTO_CX_FINUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dsTB_FECHAMENTO_CX_FIN: TDataSource
    DataSet = fdqryTB_FECHAMENTO_CX_FIN
    Left = 97
    Top = 144
  end
  object dsLISTA_FECHAMENTO_CX_FIN: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_FECHAMENTO_CX_FIN
    Left = 296
    Top = 144
  end
  object fdqryLISTA_FECHAMENTO_CX_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCxFin
    SQL.Strings = (
      'select '
      '    tb_fechamento_cx_fin_item.fcxi_empresa,'
      '    tb_fechamento_cx_fin_item.fcxi_fechamento,'
      '    tb_fechamento_cx_fin_item.fcxi_especie_moeda,'
      '    tb_fechamento_cx_fin_item.fcxi_valor_moeda,'
      '    tb_fechamento_cx_fin_item.fcxi_valor_caixa,'
      '    tb_fechamento_cx_fin_item.fcxi_diferenca,'
      '    tb_fechamento_cx_fin_item.fcxi_valor_debito,'
      '    tb_fechamento_cx_fin_item.fcxi_valor_credito'
      'from tb_fechamento_cx_fin_item'
      'where '
      '   ('
      '      (tb_fechamento_cx_fin_item.fcxi_empresa = :fcxi_empresa)'
      '   and '
      
        '      (tb_fechamento_cx_fin_item.fcxi_fechamento = :fcxi_fechame' +
        'nto)'
      '   )'
      'order by tb_fechamento_cx_fin_item.fcxi_valor_moeda desc')
    Left = 98
    Top = 194
    ParamData = <
      item
        Name = 'FCXI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FCXI_FECHAMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_EMPRESA: TIntegerField
      FieldName = 'FCXI_EMPRESA'
      Origin = 'FCXI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_FECHAMENTO: TIntegerField
      FieldName = 'FCXI_FECHAMENTO'
      Origin = 'FCXI_FECHAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_VALOR_DEBITO: TBCDField
      DisplayLabel = 'Valor D'#233'bito'
      FieldName = 'FCXI_VALOR_DEBITO'
      Origin = 'FCXI_VALOR_DEBITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_VALOR_CREDITO: TBCDField
      DisplayLabel = 'Valor Cr'#233'dito'
      FieldName = 'FCXI_VALOR_CREDITO'
      Origin = 'FCXI_VALOR_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_VALOR_MOEDA: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'FCXI_VALOR_MOEDA'
      Origin = 'FCXI_VALOR_MOEDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_VALOR_CAIXA: TBCDField
      DisplayLabel = 'Valor Caixa'
      FieldName = 'FCXI_VALOR_CAIXA'
      Origin = 'FCXI_VALOR_CAIXA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_DIFERENCA: TBCDField
      DisplayLabel = 'Diferen'#231'a'
      FieldName = 'FCXI_DIFERENCA'
      Origin = 'FCXI_DIFERENCA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_ESPECIE_MOEDA: TStringField
      Alignment = taCenter
      DisplayLabel = 'Tipo Moeda'
      FieldName = 'FCXI_ESPECIE_MOEDA'
      Origin = 'FCXI_ESPECIE_MOEDA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 2
    end
  end
  object dsLISTA_FECHAMENTO_CX_ITEM: TDataSource
    DataSet = fdqryLISTA_FECHAMENTO_CX_ITEM
    Left = 98
    Top = 244
  end
  object fdqryLISTA_MOVIMENTO_CAIXA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCxFin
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
      '      (tb_movimento_caixa.mov_fechamento = :mov_fechamento)'
      '   )'
      '   order by tb_movimento_caixa.mov_id desc')
    Left = 295
    Top = 194
    ParamData = <
      item
        Name = 'MOV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MOV_FECHAMENTO'
        DataType = ftInteger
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
    Left = 295
    Top = 244
  end
  object fdqryLISTA_BORDERO_PAG: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCxFin
    SQL.Strings = (
      'select '
      '    tb_bordero_pagamento.bdp_empresa,'
      '    tb_bordero_pagamento.bdp_id,'
      '    tb_bordero_pagamento.bdp_fornecedor,'
      '    tb_bordero_pagamento.bdp_dt_lancamento,'
      '    tb_bordero_pagamento.bdp_dt_emissao,'
      '    tb_bordero_pagamento.bdp_qtde_cheque_emitido,'
      '    tb_bordero_pagamento.bdp_valor_cheque_emitido,'
      '    tb_bordero_pagamento.bdp_quantidade_pagamento,'
      '    tb_bordero_pagamento.bdp_valor_pagamento,'
      '    tb_bordero_pagamento.bdp_quantidade_credito,'
      '    tb_bordero_pagamento.bdp_valor_credito,'
      '    tb_bordero_pagamento.bdp_quantidade_juros,'
      '    tb_bordero_pagamento.bdp_valor_juros,'
      '    tb_bordero_pagamento.bdp_valor_mov_bancaria,'
      '    tb_bordero_pagamento.bdp_valor_total_pagar,'
      '    tb_bordero_pagamento.bdp_valor_pago_dinheiro,'
      '    tb_bordero_pagamento.bdp_valor_pago_cartao,'
      '    tb_bordero_pagamento.bdp_qtde_cheque_rec,'
      '    tb_bordero_pagamento.bdp_valor_pago_cheque_rec,'
      '    tb_bordero_pagamento.bdp_valor_pago_total,'
      '    tb_bordero_pagamento.bdp_usuario,'
      '    tb_bordero_pagamento.bdp_status,'
      '    tb_fornecedor.for_rsocial_nome'
      'from tb_bordero_pagamento'
      
        '   left outer join tb_fornecedor on (tb_bordero_pagamento.bdp_em' +
        'presa = tb_fornecedor.for_empresa) and (tb_bordero_pagamento.bdp' +
        '_fornecedor = tb_fornecedor.for_id)'
      'where '
      '   ('
      '      (tb_bordero_pagamento.bdp_empresa = :bdp_empresa)'
      '   and '
      '      (tb_bordero_pagamento.bdp_fechamento = :bdp_fechamento)'
      '   )'
      'order by tb_bordero_pagamento.bdp_id desc')
    Left = 496
    Top = 96
    ParamData = <
      item
        Name = 'BDP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BDP_FECHAMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_BORDERO_PAGBDP_EMPRESA: TIntegerField
      FieldName = 'BDP_EMPRESA'
      Origin = 'BDP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_PAGBDP_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'BDP_STATUS'
      Origin = 'BDP_STATUS'
      Size = 1
    end
    object fdqryLISTA_BORDERO_PAGBDP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'BDP_ID'
      Origin = 'BDP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_PAGBDP_FORNECEDOR: TIntegerField
      DisplayLabel = 'C'#243'd. Forn.'
      FieldName = 'BDP_FORNECEDOR'
      Origin = 'BDP_FORNECEDOR'
    end
    object fdqryLISTA_BORDERO_PAGBDP_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'BDP_DT_LANCAMENTO'
      Origin = 'BDP_DT_LANCAMENTO'
    end
    object fdqryLISTA_BORDERO_PAGBDP_DT_EMISSAO: TDateField
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'BDP_DT_EMISSAO'
      Origin = 'BDP_DT_EMISSAO'
    end
    object fdqryLISTA_BORDERO_PAGBDP_QTDE_CHEQUE_EMITIDO: TIntegerField
      DisplayLabel = 'Qtde. Cheque Pr'#243'prio'
      FieldName = 'BDP_QTDE_CHEQUE_EMITIDO'
      Origin = 'BDP_QTDE_CHEQUE_EMITIDO'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_BORDERO_PAGBDP_VALOR_CHEQUE_EMITIDO: TBCDField
      DisplayLabel = 'Valor Cheque Pr'#243'prio'
      FieldName = 'BDP_VALOR_CHEQUE_EMITIDO'
      Origin = 'BDP_VALOR_CHEQUE_EMITIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_PAGBDP_QUANTIDADE_PAGAMENTO: TIntegerField
      FieldName = 'BDP_QUANTIDADE_PAGAMENTO'
      Origin = 'BDP_QUANTIDADE_PAGAMENTO'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_BORDERO_PAGBDP_VALOR_PAGAMENTO: TBCDField
      DisplayLabel = 'Valor Pagamentos'
      FieldName = 'BDP_VALOR_PAGAMENTO'
      Origin = 'BDP_VALOR_PAGAMENTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_PAGBDP_QUANTIDADE_CREDITO: TIntegerField
      FieldName = 'BDP_QUANTIDADE_CREDITO'
      Origin = 'BDP_QUANTIDADE_CREDITO'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_BORDERO_PAGBDP_VALOR_CREDITO: TBCDField
      DisplayLabel = 'Valor Cr'#233'dito'
      FieldName = 'BDP_VALOR_CREDITO'
      Origin = 'BDP_VALOR_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_PAGBDP_QUANTIDADE_JUROS: TIntegerField
      FieldName = 'BDP_QUANTIDADE_JUROS'
      Origin = 'BDP_QUANTIDADE_JUROS'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_BORDERO_PAGBDP_VALOR_JUROS: TBCDField
      DisplayLabel = 'Valor Juros'
      FieldName = 'BDP_VALOR_JUROS'
      Origin = 'BDP_VALOR_JUROS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_PAGBDP_VALOR_TOTAL_PAGAR: TBCDField
      DisplayLabel = 'Total '#224' Pagar'
      FieldName = 'BDP_VALOR_TOTAL_PAGAR'
      Origin = 'BDP_VALOR_TOTAL_PAGAR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_PAGBDP_VALOR_PAGO_DINHEIRO: TBCDField
      DisplayLabel = 'Valor Dinheiro'
      FieldName = 'BDP_VALOR_PAGO_DINHEIRO'
      Origin = 'BDP_VALOR_PAGO_DINHEIRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_PAGBDP_QTDE_CHEQUE_REC: TIntegerField
      FieldName = 'BDP_QTDE_CHEQUE_REC'
      Origin = 'BDP_QTDE_CHEQUE_REC'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_BORDERO_PAGBDP_VALOR_PAGO_CHEQUE_REC: TBCDField
      DisplayLabel = 'Valor Cheque Terceiros'
      FieldName = 'BDP_VALOR_PAGO_CHEQUE_REC'
      Origin = 'BDP_VALOR_PAGO_CHEQUE_REC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_PAGBDP_VALOR_PAGO_TOTAL: TBCDField
      DisplayLabel = 'Total Pago'
      FieldName = 'BDP_VALOR_PAGO_TOTAL'
      Origin = 'BDP_VALOR_PAGO_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_PAGBDP_USUARIO: TIntegerField
      FieldName = 'BDP_USUARIO'
      Origin = 'BDP_USUARIO'
    end
    object fdqryLISTA_BORDERO_PAGFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_BORDERO_PAGBDP_VALOR_PAGO_CARTAO: TBCDField
      DisplayLabel = 'Valor Cart'#227'o'
      FieldName = 'BDP_VALOR_PAGO_CARTAO'
      Origin = 'BDP_VALOR_PAGO_CARTAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_PAGBDP_VALOR_MOV_BANCARIA: TBCDField
      DisplayLabel = 'Mov. Banc'#225'ria'
      FieldName = 'BDP_VALOR_MOV_BANCARIA'
      Origin = 'BDP_VALOR_MOV_BANCARIA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_BORDERO_PAG: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_BORDERO_PAG
    Left = 496
    Top = 144
  end
  object fdqryLISTA_BORDERO_REC: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCxFin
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
      '    tb_bordero_recebimento.bdr_valor_mov_bancaria,'
      '    tb_bordero_recebimento.bdr_valor_recebido_dinheiro,'
      '    tb_bordero_recebimento.bdr_valor_recebido_cartao,'
      '    tb_bordero_recebimento.bdr_valor_recebido_total,'
      '    tb_bordero_recebimento.bdr_valor_total_receber,'
      '    tb_bordero_recebimento.bdr_usuario,'
      '    tb_bordero_recebimento.bdr_status,'
      '    tb_cliente.cli_rsocial_nome'
      'from tb_bordero_recebimento'
      
        '   left outer join tb_cliente on (tb_bordero_recebimento.bdr_emp' +
        'resa = tb_cliente.cli_empresa) and (tb_bordero_recebimento.bdr_c' +
        'liente = tb_cliente.cli_id)'
      'where '
      '   ('
      '      (tb_bordero_recebimento.bdr_empresa = :bdr_empresa)'
      '   and '
      '      (tb_bordero_recebimento.bdr_fechamento = :bdr_fechamento)'
      '   )'
      'order by tb_bordero_recebimento.bdr_id desc')
    Left = 496
    Top = 194
    ParamData = <
      item
        Name = 'BDR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BDR_FECHAMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_BORDERO_RECBDR_EMPRESA: TIntegerField
      FieldName = 'BDR_EMPRESA'
      Origin = 'BDR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_RECBDR_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'BDR_STATUS'
      Origin = 'BDR_STATUS'
      Required = True
      Size = 1
    end
    object fdqryLISTA_BORDERO_RECBDR_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'BDR_ID'
      Origin = 'BDR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_RECBDR_CLIENTE: TIntegerField
      DisplayLabel = 'C'#243'd. Cliente'
      FieldName = 'BDR_CLIENTE'
      Origin = 'BDR_CLIENTE'
    end
    object fdqryLISTA_BORDERO_RECCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_BORDERO_RECBDR_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'BDR_DT_LANCAMENTO'
      Origin = 'BDR_DT_LANCAMENTO'
    end
    object fdqryLISTA_BORDERO_RECBDR_DT_EMISSAO: TDateField
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'BDR_DT_EMISSAO'
      Origin = 'BDR_DT_EMISSAO'
    end
    object fdqryLISTA_BORDERO_RECBDR_QUANTIDADE_CHEQUE: TIntegerField
      DisplayLabel = 'Qtde Cheques'
      FieldName = 'BDR_QUANTIDADE_CHEQUE'
      Origin = 'BDR_QUANTIDADE_CHEQUE'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_BORDERO_RECBDR_VALOR_CHEQUE: TBCDField
      DisplayLabel = 'Valor Cheque'
      FieldName = 'BDR_VALOR_CHEQUE'
      Origin = 'BDR_VALOR_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_RECBDR_QUANTIDADE_RECEBIMENTO: TIntegerField
      DisplayLabel = 'Qtde Rec.'
      FieldName = 'BDR_QUANTIDADE_RECEBIMENTO'
      Origin = 'BDR_QUANTIDADE_RECEBIMENTO'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_BORDERO_RECBDR_VALOR_RECEBIMENTO: TBCDField
      DisplayLabel = 'Valor Recebimentos'
      FieldName = 'BDR_VALOR_RECEBIMENTO'
      Origin = 'BDR_VALOR_RECEBIMENTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_RECBDR_QUANTIDADE_CREDITO: TIntegerField
      DisplayLabel = 'Qtde Cr'#233'dito'
      FieldName = 'BDR_QUANTIDADE_CREDITO'
      Origin = 'BDR_QUANTIDADE_CREDITO'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_BORDERO_RECBDR_VALOR_CREDITO: TBCDField
      DisplayLabel = 'Valor Cr'#233'dito'
      FieldName = 'BDR_VALOR_CREDITO'
      Origin = 'BDR_VALOR_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_RECBDR_QUANTIDADE_JUROS: TIntegerField
      DisplayLabel = 'Qtde Juros'
      DisplayWidth = 10
      FieldName = 'BDR_QUANTIDADE_JUROS'
      Origin = 'BDR_QUANTIDADE_JUROS'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_BORDERO_RECBDR_VALOR_JUROS: TBCDField
      DisplayLabel = 'Valor Juros'
      FieldName = 'BDR_VALOR_JUROS'
      Origin = 'BDR_VALOR_JUROS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO: TBCDField
      DisplayLabel = 'Valor Dinheiro'
      FieldName = 'BDR_VALOR_RECEBIDO_DINHEIRO'
      Origin = 'BDR_VALOR_RECEBIDO_DINHEIRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_RECBDR_VALOR_RECEBIDO_CARTAO: TBCDField
      DisplayLabel = 'Valor Cart'#227'o'
      FieldName = 'BDR_VALOR_RECEBIDO_CARTAO'
      Origin = 'BDR_VALOR_RECEBIDO_CARTAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_RECBDR_USUARIO: TIntegerField
      FieldName = 'BDR_USUARIO'
      Origin = 'BDR_USUARIO'
    end
    object fdqryLISTA_BORDERO_RECBDR_VALOR_RECEBIDO_TOTAL: TBCDField
      DisplayLabel = 'Total Recebido'
      FieldName = 'BDR_VALOR_RECEBIDO_TOTAL'
      Origin = 'BDR_VALOR_RECEBIDO_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_RECBDR_VALOR_TOTAL_RECEBER: TBCDField
      DisplayLabel = 'Total '#224' Receber'
      FieldName = 'BDR_VALOR_TOTAL_RECEBER'
      Origin = 'BDR_VALOR_TOTAL_RECEBER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_RECBDR_VALOR_MOV_BANCARIA: TBCDField
      DisplayLabel = 'Mov. Banc'#225'ria'
      FieldName = 'BDR_VALOR_MOV_BANCARIA'
      Origin = 'BDR_VALOR_MOV_BANCARIA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_BORDERO_REC: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_BORDERO_REC
    Left = 496
    Top = 244
  end
  object fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCxFin
    SQL.Strings = (
      'select '
      '    tb_fechamento_cx_fin_cheque.fcxc_empresa,'
      '    tb_fechamento_cx_fin_cheque.fcxc_fechamento,'
      '    tb_fechamento_cx_fin_cheque.fcxc_cheque_recebido,'
      '    tb_cheque_recebido.chr_empresa,'
      '    tb_cheque_recebido.chr_id,'
      '    tb_cheque_recebido.chr_cliente,'
      '    tb_cheque_recebido.chr_status,'
      '    tb_cheque_recebido.chr_situacao,'
      '    tb_cheque_recebido.chr_numero_cheque,'
      '    tb_cheque_recebido.chr_banco,'
      '    tb_cheque_recebido.chr_numero_agencia,'
      '    tb_cheque_recebido.chr_numero_conta,'
      '    tb_cheque_recebido.chr_titular,'
      '    tb_cheque_recebido.chr_valor_cheque,'
      '    tb_cheque_recebido.chr_dt_emissao,'
      '    tb_cheque_recebido.chr_dt_vencimento,'
      '    tb_cheque_recebido.chr_vencimento_original,'
      '    tb_cheque_recebido.chr_usuario,'
      '    tb_cheque_recebido.chr_dt_lancamento,'
      '    tb_cheque_recebido.chr_tipo_cheque,'
      '    tb_cheque_recebido.chr_origem,'
      '    tb_cheque_recebido.chr_id_origem,'
      '    tb_cheque_recebido.chr_bordero_deposito,'
      '    tb_cheque_recebido.chr_bordero_pagamento,'
      '    tb_cheque_recebido.chr_selecionado,'
      '    tb_cheque_recebido.chr_observacao,'
      '    tb_cheque_recebido.chr_cmc7,'
      '    tb_cheque_recebido.chr_caixa,'
      '    tb_cheque_recebido.chr_fechamento,'
      '    tb_cliente.cli_rsocial_nome'
      'from tb_fechamento_cx_fin_cheque'
      
        '   left outer join tb_cheque_recebido on (tb_fechamento_cx_fin_c' +
        'heque.fcxc_empresa = tb_cheque_recebido.chr_empresa) and (tb_fec' +
        'hamento_cx_fin_cheque.fcxc_cheque_recebido = tb_cheque_recebido.' +
        'chr_id)'
      
        '   left outer join tb_cliente on (tb_cheque_recebido.chr_empresa' +
        ' = tb_cliente.cli_empresa) and (tb_cheque_recebido.chr_cliente =' +
        ' tb_cliente.cli_id)'
      'where '
      '   ('
      '      (tb_fechamento_cx_fin_cheque.fcxc_empresa = :fcxc_empresa)'
      '   and '
      
        '      (tb_fechamento_cx_fin_cheque.fcxc_fechamento = :fcxc_fecha' +
        'mento)'
      '   )'
      
        '   order by tb_fechamento_cx_fin_cheque.fcxc_cheque_recebido des' +
        'c')
    Left = 712
    Top = 96
    ParamData = <
      item
        Name = 'FCXC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FCXC_FECHAMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUEFCXC_EMPRESA: TIntegerField
      FieldName = 'FCXC_EMPRESA'
      Origin = 'FCXC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUEFCXC_FECHAMENTO: TIntegerField
      FieldName = 'FCXC_FECHAMENTO'
      Origin = 'FCXC_FECHAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUEFCXC_CHEQUE_RECEBIDO: TIntegerField
      FieldName = 'FCXC_CHEQUE_RECEBIDO'
      Origin = 'FCXC_CHEQUE_RECEBIDO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_ID: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CHR_ID'
      Origin = 'CHR_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_CLIENTE: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cliente'
      FieldName = 'CHR_CLIENTE'
      Origin = 'CHR_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_STATUS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status'
      FieldName = 'CHR_STATUS'
      Origin = 'CHR_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_SITUACAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Situa'#231#227'o'
      FieldName = 'CHR_SITUACAO'
      Origin = 'CHR_SITUACAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_NUMERO_CHEQUE: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'N'#250'mero Cheque'
      FieldName = 'CHR_NUMERO_CHEQUE'
      Origin = 'CHR_NUMERO_CHEQUE'
      ProviderFlags = []
      ReadOnly = True
      Size = 15
    end
    object fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_BANCO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Banco'
      FieldName = 'CHR_BANCO'
      Origin = 'CHR_BANCO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_NUMERO_AGENCIA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'CHR_NUMERO_AGENCIA'
      Origin = 'CHR_NUMERO_AGENCIA'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_NUMERO_CONTA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Conta'
      FieldName = 'CHR_NUMERO_CONTA'
      Origin = 'CHR_NUMERO_CONTA'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_TITULAR: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Titular'
      FieldName = 'CHR_TITULAR'
      Origin = 'CHR_TITULAR'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_VALOR_CHEQUE: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor'
      FieldName = 'CHR_VALOR_CHEQUE'
      Origin = 'CHR_VALOR_CHEQUE'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_DT_EMISSAO: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'CHR_DT_EMISSAO'
      Origin = 'CHR_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_DT_VENCIMENTO: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dt. Vencimento'
      FieldName = 'CHR_DT_VENCIMENTO'
      Origin = 'CHR_DT_VENCIMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_VENCIMENTO_ORIGINAL: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Venc. Original'
      FieldName = 'CHR_VENCIMENTO_ORIGINAL'
      Origin = 'CHR_VENCIMENTO_ORIGINAL'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_USUARIO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'CHR_USUARIO'
      Origin = 'CHR_USUARIO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_DT_LANCAMENTO: TSQLTimeStampField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'CHR_DT_LANCAMENTO'
      Origin = 'CHR_DT_LANCAMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_TIPO_CHEQUE: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo Cheque'
      FieldName = 'CHR_TIPO_CHEQUE'
      Origin = 'CHR_TIPO_CHEQUE'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_ORIGEM: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Origem'
      FieldName = 'CHR_ORIGEM'
      Origin = 'CHR_ORIGEM'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_ID_ORIGEM: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Id Origem'
      FieldName = 'CHR_ID_ORIGEM'
      Origin = 'CHR_ID_ORIGEM'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_BORDERO_DEPOSITO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'BDR. DEP.'
      FieldName = 'CHR_BORDERO_DEPOSITO'
      Origin = 'CHR_BORDERO_DEPOSITO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_BORDERO_PAGAMENTO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'BDR. PAG.'
      FieldName = 'CHR_BORDERO_PAGAMENTO'
      Origin = 'CHR_BORDERO_PAGAMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_SELECIONADO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Sel.'
      FieldName = 'CHR_SELECIONADO'
      Origin = 'CHR_SELECIONADO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_OBSERVACAO: TBlobField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'CHR_OBSERVACAO'
      Origin = 'CHR_OBSERVACAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_CMC7: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'CMC7'
      FieldName = 'CHR_CMC7'
      Origin = 'CHR_CMC7'
      ProviderFlags = []
      ReadOnly = True
      Size = 34
    end
    object fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_CAIXA: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Caixa'
      FieldName = 'CHR_CAIXA'
      Origin = 'CHR_CAIXA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_FECHAMENTO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Fechamento'
      FieldName = 'CHR_FECHAMENTO'
      Origin = 'CHR_FECHAMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsLISTA_FECHAMENTO_CX_FIN_CHEQUE: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUE
    Left = 712
    Top = 144
  end
  object rdprtFechCxFin: TRDprint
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
    OpcoesPreview.CaptionPreview = 'Impress'#227'o de Romaneio'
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
    CaptionSetup = 'Impress'#227'o de Romaneio'
    TitulodoRelatorio = 'Impress'#227'o de Romaneio'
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
    TamanhoQteColunas = 96
    TamanhoQteLPP = Seis
    NumerodeCopias = 1
    FonteTamanhoPadrao = S12cpp
    FonteEstiloPadrao = []
    Orientacao = poPortrait
    FonteGrafica = sCourierNew
    ReduzParaCaber = True
    OnNewPage = rdprtFechCxFinNewPage
    Left = 256
    Top = 24
  end
  object fdqryLISTA_MOV_PERIODO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCxFin
    SQL.Strings = (
      'select'
      '    tb_movimento_caixa.mov_empresa,'
      '    tb_movimento_caixa.mov_id,'
      '    tb_movimento_caixa.mov_caixa,'
      '    tb_movimento_caixa.mov_debito_credito,'
      '    tb_fechamento_cx_fin.fcx_dt_fechamento,'
      
        '    case tb_movimento_caixa.mov_debito_credito when '#39'C'#39' then tb_' +
        'movimento_caixa.mov_valor'
      
        '                                               when '#39'D'#39' then tb_' +
        'movimento_caixa.mov_valor * -1'
      '                                               end as mov_valor,'
      '    tb_movimento_caixa.mov_compensado,'
      '    tb_movimento_caixa.mov_fechamento,'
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
      
        '   left outer join tb_fechamento_cx_fin on (tb_movimento_caixa.m' +
        'ov_empresa = tb_fechamento_cx_fin.fcx_empresa) and (tb_movimento' +
        '_caixa.mov_fechamento = tb_fechamento_cx_fin.fcx_id)'
      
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
      
        '      (tb_fechamento_cx_fin.fcx_dt_fechamento between :dataini a' +
        'nd :datafim)'
      '   )'
      '   order by tb_movimento_caixa.mov_id desc')
    Left = 712
    Top = 194
    ParamData = <
      item
        Name = 'MOV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATAINI'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATAFIM'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_MOV_PERIODOMOV_EMPRESA: TIntegerField
      FieldName = 'MOV_EMPRESA'
      Origin = 'MOV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MOV_PERIODOMOV_ID: TIntegerField
      FieldName = 'MOV_ID'
      Origin = 'MOV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MOV_PERIODOMOV_CAIXA: TIntegerField
      FieldName = 'MOV_CAIXA'
      Origin = 'MOV_CAIXA'
    end
    object fdqryLISTA_MOV_PERIODOMOV_DEBITO_CREDITO: TStringField
      FieldName = 'MOV_DEBITO_CREDITO'
      Origin = 'MOV_DEBITO_CREDITO'
      Size = 1
    end
    object fdqryLISTA_MOV_PERIODOFCX_DT_FECHAMENTO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'FCX_DT_FECHAMENTO'
      Origin = 'FCX_DT_FECHAMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_MOV_PERIODOMOV_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'MOV_VALOR'
      Origin = 'MOV_VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_MOV_PERIODOMOV_COMPENSADO: TStringField
      FieldName = 'MOV_COMPENSADO'
      Origin = 'MOV_COMPENSADO'
      Size = 1
    end
    object fdqryLISTA_MOV_PERIODOMOV_FECHAMENTO: TIntegerField
      FieldName = 'MOV_FECHAMENTO'
      Origin = 'MOV_FECHAMENTO'
    end
    object fdqryLISTA_MOV_PERIODOMOV_USUARIO: TIntegerField
      FieldName = 'MOV_USUARIO'
      Origin = 'MOV_USUARIO'
    end
    object fdqryLISTA_MOV_PERIODOMOV_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'MOV_DT_LANCAMENTO'
      Origin = 'MOV_DT_LANCAMENTO'
    end
    object fdqryLISTA_MOV_PERIODOMOV_HISTORICO: TStringField
      FieldName = 'MOV_HISTORICO'
      Origin = 'MOV_HISTORICO'
      Size = 100
    end
    object fdqryLISTA_MOV_PERIODOMOV_OBSERVACAO: TBlobField
      FieldName = 'MOV_OBSERVACAO'
      Origin = 'MOV_OBSERVACAO'
    end
    object fdqryLISTA_MOV_PERIODOMOV_STATUS: TStringField
      FieldName = 'MOV_STATUS'
      Origin = 'MOV_STATUS'
      Size = 1
    end
    object fdqryLISTA_MOV_PERIODOMOV_PLANO_CONTA: TIntegerField
      FieldName = 'MOV_PLANO_CONTA'
      Origin = 'MOV_PLANO_CONTA'
    end
    object fdqryLISTA_MOV_PERIODOMOV_ESPECIE_MOEDA: TStringField
      FieldName = 'MOV_ESPECIE_MOEDA'
      Origin = 'MOV_ESPECIE_MOEDA'
      Size = 2
    end
    object fdqryLISTA_MOV_PERIODOMOV_ORIGEM: TStringField
      FieldName = 'MOV_ORIGEM'
      Origin = 'MOV_ORIGEM'
      Size = 30
    end
    object fdqryLISTA_MOV_PERIODOMOV_ID_ORIGEM: TIntegerField
      FieldName = 'MOV_ID_ORIGEM'
      Origin = 'MOV_ID_ORIGEM'
    end
    object fdqryLISTA_MOV_PERIODOPLC_CODIGO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PLC_CODIGO'
      Origin = 'PLC_CODIGO'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryLISTA_MOV_PERIODOPLC_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PLC_DESCRICAO'
      Origin = 'PLC_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_MOV_PERIODOCAX_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CAX_DESCRICAO'
      Origin = 'CAX_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_MOV_PERIODOUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object fdqryLISTA_MOV_PERIODO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCxFin
    SQL.Strings = (
      'select '
      '    tb_fechamento_cx_fin_item.fcxi_empresa,'
      '    tb_fechamento_cx_fin_item.fcxi_fechamento,'
      '    tb_fechamento_cx_fin_item.fcxi_especie_moeda,'
      '    tb_fechamento_cx_fin_item.fcxi_valor_moeda,'
      '    tb_fechamento_cx_fin_item.fcxi_valor_caixa,'
      '    tb_fechamento_cx_fin_item.fcxi_diferenca,'
      '    tb_fechamento_cx_fin_item.fcxi_valor_debito,'
      '    tb_fechamento_cx_fin_item.fcxi_valor_credito'
      'from tb_fechamento_cx_fin_item'
      
        '   left outer join tb_fechamento_cx_fin on (tb_fechamento_cx_fin' +
        '_item.fcxi_empresa = tb_fechamento_cx_fin.fcx_empresa) and (tb_f' +
        'echamento_cx_fin_item.fcxi_fechamento = tb_fechamento_cx_fin.fcx' +
        '_id)'
      
        '   left outer join tb_caixa on (tb_fechamento_cx_fin.fcx_empresa' +
        ' = tb_caixa.cax_empresa) and (tb_fechamento_cx_fin.fcx_caixa = t' +
        'b_caixa.cax_id)'
      'where '
      '   ('
      '      (tb_fechamento_cx_fin_item.fcxi_empresa = :fcxi_empresa)'
      '   and'
      
        '      (tb_fechamento_cx_fin.fcx_dt_fechamento between :dataini a' +
        'nd :datafim)'
      '   )'
      'order by tb_fechamento_cx_fin_item.fcxi_valor_moeda desc')
    Left = 712
    Top = 244
    ParamData = <
      item
        Name = 'FCXI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATAINI'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATAFIM'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_MOV_PERIODO_ITEMFCXI_EMPRESA: TIntegerField
      FieldName = 'FCXI_EMPRESA'
      Origin = 'FCXI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MOV_PERIODO_ITEMFCXI_FECHAMENTO: TIntegerField
      FieldName = 'FCXI_FECHAMENTO'
      Origin = 'FCXI_FECHAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MOV_PERIODO_ITEMFCXI_ESPECIE_MOEDA: TStringField
      FieldName = 'FCXI_ESPECIE_MOEDA'
      Origin = 'FCXI_ESPECIE_MOEDA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 2
    end
    object fdqryLISTA_MOV_PERIODO_ITEMFCXI_VALOR_MOEDA: TBCDField
      FieldName = 'FCXI_VALOR_MOEDA'
      Origin = 'FCXI_VALOR_MOEDA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_MOV_PERIODO_ITEMFCXI_VALOR_CAIXA: TBCDField
      FieldName = 'FCXI_VALOR_CAIXA'
      Origin = 'FCXI_VALOR_CAIXA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_MOV_PERIODO_ITEMFCXI_DIFERENCA: TBCDField
      FieldName = 'FCXI_DIFERENCA'
      Origin = 'FCXI_DIFERENCA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_MOV_PERIODO_ITEMFCXI_VALOR_DEBITO: TBCDField
      FieldName = 'FCXI_VALOR_DEBITO'
      Origin = 'FCXI_VALOR_DEBITO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_MOV_PERIODO_ITEMFCXI_VALOR_CREDITO: TBCDField
      FieldName = 'FCXI_VALOR_CREDITO'
      Origin = 'FCXI_VALOR_CREDITO'
      Precision = 18
      Size = 2
    end
  end
  object fdqryLISTA_MOV_PERIODO_CHEQUE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCxFin
    SQL.Strings = (
      'select '
      '    tb_fechamento_cx_fin_cheque.fcxc_empresa,'
      '    tb_fechamento_cx_fin_cheque.fcxc_fechamento,'
      '    tb_fechamento_cx_fin_cheque.fcxc_cheque_recebido,'
      '    tb_cheque_recebido.chr_empresa,'
      '    tb_cheque_recebido.chr_id,'
      '    tb_cheque_recebido.chr_cliente,'
      '    tb_cheque_recebido.chr_status,'
      '    tb_cheque_recebido.chr_situacao,'
      '    tb_cheque_recebido.chr_numero_cheque,'
      '    tb_cheque_recebido.chr_banco,'
      '    tb_cheque_recebido.chr_numero_agencia,'
      '    tb_cheque_recebido.chr_numero_conta,'
      '    tb_cheque_recebido.chr_titular,'
      '    tb_cheque_recebido.chr_valor_cheque,'
      '    tb_cheque_recebido.chr_dt_emissao,'
      '    tb_cheque_recebido.chr_dt_vencimento,'
      '    tb_cheque_recebido.chr_vencimento_original,'
      '    tb_cheque_recebido.chr_usuario,'
      '    tb_cheque_recebido.chr_dt_lancamento,'
      '    tb_cheque_recebido.chr_tipo_cheque,'
      '    tb_cheque_recebido.chr_origem,'
      '    tb_cheque_recebido.chr_id_origem,'
      '    tb_cheque_recebido.chr_bordero_deposito,'
      '    tb_cheque_recebido.chr_bordero_pagamento,'
      '    tb_cheque_recebido.chr_selecionado,'
      '    tb_cheque_recebido.chr_observacao,'
      '    tb_cheque_recebido.chr_cmc7,'
      '    tb_cheque_recebido.chr_caixa,'
      '    tb_cheque_recebido.chr_fechamento,'
      '    tb_cliente.cli_rsocial_nome'
      'from tb_fechamento_cx_fin_cheque'
      
        '   left outer join tb_fechamento_cx_fin on (tb_fechamento_cx_fin' +
        '_cheque.fcxc_empresa = tb_fechamento_cx_fin.fcx_empresa) and (tb' +
        '_fechamento_cx_fin_cheque.fcxc_fechamento = tb_fechamento_cx_fin' +
        '.fcx_id)'
      
        '   left outer join tb_cheque_recebido on (tb_fechamento_cx_fin_c' +
        'heque.fcxc_empresa = tb_cheque_recebido.chr_empresa) and (tb_fec' +
        'hamento_cx_fin_cheque.fcxc_cheque_recebido = tb_cheque_recebido.' +
        'chr_id)'
      
        '   left outer join tb_cliente on (tb_cheque_recebido.chr_empresa' +
        ' = tb_cliente.cli_empresa) and (tb_cheque_recebido.chr_cliente =' +
        ' tb_cliente.cli_id)'
      'where '
      '   ('
      '      (tb_fechamento_cx_fin_cheque.fcxc_empresa = :fcxc_empresa)'
      '    and'
      
        '      (tb_fechamento_cx_fin.fcx_dt_fechamento between :datainici' +
        'al and :datafinal)'
      '   )'
      
        '   order by tb_fechamento_cx_fin_cheque.fcxc_cheque_recebido des' +
        'c')
    Left = 712
    Top = 296
    ParamData = <
      item
        Name = 'FCXC_EMPRESA'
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
      end>
    object fdqryLISTA_MOV_PERIODO_CHEQUEFCXC_EMPRESA: TIntegerField
      FieldName = 'FCXC_EMPRESA'
      Origin = 'FCXC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MOV_PERIODO_CHEQUEFCXC_FECHAMENTO: TIntegerField
      FieldName = 'FCXC_FECHAMENTO'
      Origin = 'FCXC_FECHAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MOV_PERIODO_CHEQUEFCXC_CHEQUE_RECEBIDO: TIntegerField
      FieldName = 'FCXC_CHEQUE_RECEBIDO'
      Origin = 'FCXC_CHEQUE_RECEBIDO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MOV_PERIODO_CHEQUECHR_EMPRESA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_EMPRESA'
      Origin = 'CHR_EMPRESA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_MOV_PERIODO_CHEQUECHR_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_ID'
      Origin = 'CHR_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_MOV_PERIODO_CHEQUECHR_CLIENTE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_CLIENTE'
      Origin = 'CHR_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_MOV_PERIODO_CHEQUECHR_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_STATUS'
      Origin = 'CHR_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_MOV_PERIODO_CHEQUECHR_SITUACAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_SITUACAO'
      Origin = 'CHR_SITUACAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_MOV_PERIODO_CHEQUECHR_NUMERO_CHEQUE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_NUMERO_CHEQUE'
      Origin = 'CHR_NUMERO_CHEQUE'
      ProviderFlags = []
      ReadOnly = True
      Size = 15
    end
    object fdqryLISTA_MOV_PERIODO_CHEQUECHR_BANCO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_BANCO'
      Origin = 'CHR_BANCO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_MOV_PERIODO_CHEQUECHR_NUMERO_AGENCIA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_NUMERO_AGENCIA'
      Origin = 'CHR_NUMERO_AGENCIA'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_MOV_PERIODO_CHEQUECHR_NUMERO_CONTA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_NUMERO_CONTA'
      Origin = 'CHR_NUMERO_CONTA'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryLISTA_MOV_PERIODO_CHEQUECHR_TITULAR: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_TITULAR'
      Origin = 'CHR_TITULAR'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_MOV_PERIODO_CHEQUECHR_VALOR_CHEQUE: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_VALOR_CHEQUE'
      Origin = 'CHR_VALOR_CHEQUE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_MOV_PERIODO_CHEQUECHR_DT_EMISSAO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_DT_EMISSAO'
      Origin = 'CHR_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_MOV_PERIODO_CHEQUECHR_DT_VENCIMENTO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_DT_VENCIMENTO'
      Origin = 'CHR_DT_VENCIMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_MOV_PERIODO_CHEQUECHR_VENCIMENTO_ORIGINAL: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_VENCIMENTO_ORIGINAL'
      Origin = 'CHR_VENCIMENTO_ORIGINAL'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_MOV_PERIODO_CHEQUECHR_USUARIO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_USUARIO'
      Origin = 'CHR_USUARIO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_MOV_PERIODO_CHEQUECHR_DT_LANCAMENTO: TSQLTimeStampField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_DT_LANCAMENTO'
      Origin = 'CHR_DT_LANCAMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_MOV_PERIODO_CHEQUECHR_TIPO_CHEQUE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_TIPO_CHEQUE'
      Origin = 'CHR_TIPO_CHEQUE'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_MOV_PERIODO_CHEQUECHR_ORIGEM: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_ORIGEM'
      Origin = 'CHR_ORIGEM'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryLISTA_MOV_PERIODO_CHEQUECHR_ID_ORIGEM: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_ID_ORIGEM'
      Origin = 'CHR_ID_ORIGEM'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_MOV_PERIODO_CHEQUECHR_BORDERO_DEPOSITO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_BORDERO_DEPOSITO'
      Origin = 'CHR_BORDERO_DEPOSITO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_MOV_PERIODO_CHEQUECHR_BORDERO_PAGAMENTO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_BORDERO_PAGAMENTO'
      Origin = 'CHR_BORDERO_PAGAMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_MOV_PERIODO_CHEQUECHR_SELECIONADO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_SELECIONADO'
      Origin = 'CHR_SELECIONADO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_MOV_PERIODO_CHEQUECHR_OBSERVACAO: TBlobField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_OBSERVACAO'
      Origin = 'CHR_OBSERVACAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_MOV_PERIODO_CHEQUECHR_CMC7: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_CMC7'
      Origin = 'CHR_CMC7'
      ProviderFlags = []
      ReadOnly = True
      Size = 34
    end
    object fdqryLISTA_MOV_PERIODO_CHEQUECHR_CAIXA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_CAIXA'
      Origin = 'CHR_CAIXA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_MOV_PERIODO_CHEQUECHR_FECHAMENTO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_FECHAMENTO'
      Origin = 'CHR_FECHAMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_MOV_PERIODO_CHEQUECLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object rdprntFechCxFinPer: TRDprint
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
    OpcoesPreview.CaptionPreview = 'Impress'#227'o de Romaneio'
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
    CaptionSetup = 'Impress'#227'o de Romaneio'
    TitulodoRelatorio = 'Impress'#227'o de Romaneio'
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
    TamanhoQteColunas = 96
    TamanhoQteLPP = Seis
    NumerodeCopias = 1
    FonteTamanhoPadrao = S12cpp
    FonteEstiloPadrao = []
    Orientacao = poPortrait
    FonteGrafica = sCourierNew
    ReduzParaCaber = True
    OnNewPage = rdprntFechCxFinPerNewPage
    Left = 400
    Top = 24
  end
end
