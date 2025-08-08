object DMFechamentoCxFin: TDMFechamentoCxFin
  OldCreateOrder = True
  Height = 522
  Width = 1083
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
      '    tb_fechamento_cx_fin.fcx_valor_diferenca,'
      '    tb_fechamento_cx_fin.fcx_principal'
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
    object fdqryTB_FECHAMENTO_CX_FINFCX_PRINCIPAL: TStringField
      FieldName = 'FCX_PRINCIPAL'
      Origin = 'FCX_PRINCIPAL'
      Size = 1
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
      '    tb_fechamento_cx_fin_item.fcxi_valor_credito,'
      
        '    case when tb_fechamento_cx_fin_item.fcxi_especie_moeda = '#39'DN' +
        #39' then '#39'DINHEIRO'#39
      
        '         when tb_fechamento_cx_fin_item.fcxi_especie_moeda = '#39'CH' +
        #39' then '#39'CHEQUE'#39
      
        '         when tb_fechamento_cx_fin_item.fcxi_especie_moeda = '#39'CC' +
        #39' then '#39'CARTAO CREDITO'#39
      
        '         when tb_fechamento_cx_fin_item.fcxi_especie_moeda = '#39'TB' +
        #39' then '#39'TRAS.BANCARIA'#39
      
        '         when tb_fechamento_cx_fin_item.fcxi_especie_moeda = '#39'CR' +
        #39' then '#39'CREDITO'#39
      
        '         when tb_fechamento_cx_fin_item.fcxi_especie_moeda = '#39'RS' +
        #39' then '#39'RESIDUO'#39
      
        '         when tb_fechamento_cx_fin_item.fcxi_especie_moeda = '#39'PZ' +
        #39' then '#39'PRAZO'#39
      
        '         when tb_fechamento_cx_fin_item.fcxi_especie_moeda = '#39'CD' +
        #39' then '#39'CARTAO DEBITO'#39
      '    end as fcxi_especie_descricao,'
      '    tb_fechamento_cx_fin_item.fcxi_plano_contas'
      'from tb_fechamento_cx_fin_item'
      'where '
      '   ('
      '      (tb_fechamento_cx_fin_item.fcxi_empresa = :fcxi_empresa)'
      '   and '
      
        '      (tb_fechamento_cx_fin_item.fcxi_fechamento = :fcxi_fechame' +
        'nto)'
      '   )'
      'order by tb_fechamento_cx_fin_item.fcxi_valor_moeda desc'
      '')
    Left = 97
    Top = 192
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
    object fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_ESPECIE_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FCXI_ESPECIE_DESCRICAO'
      Origin = 'FCXI_ESPECIE_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 14
    end
    object fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_PLANO_CONTAS: TIntegerField
      FieldName = 'FCXI_PLANO_CONTAS'
      Origin = 'FCXI_PLANO_CONTAS'
    end
  end
  object dsLISTA_FECHAMENTO_CX_ITEM: TDataSource
    DataSet = fdqryLISTA_FECHAMENTO_CX_ITEM
    Left = 97
    Top = 241
  end
  object fdqryLISTA_MOVIMENTO_CAIXA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCxFin
    SQL.Strings = (
      'select distinct'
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
    Left = 296
    Top = 192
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
    Left = 296
    Top = 241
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
    Top = 192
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
    Top = 241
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
  object fdqryREL_FECHA_CX: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCxFin
    SQL.Strings = (
      'select'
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
      '    tb_fechamento_cx_fin.fcx_valor_diferenca,'
      '    (tb_cx_origem.cax_descricao) as cax_descricao_origem,'
      '    (tb_cx_destino.cax_descricao) as cax_descricao_destino,'
      '    tb_usuario.usu_nome'
      'from tb_fechamento_cx_fin'
      
        '   left outer join tb_caixa tb_cx_origem on (tb_fechamento_cx_fi' +
        'n.fcx_empresa = tb_cx_origem.cax_empresa) and (tb_fechamento_cx_' +
        'fin.fcx_caixa = tb_cx_origem.cax_id)'
      
        '   left outer join tb_caixa tb_cx_destino on (tb_fechamento_cx_f' +
        'in.fcx_empresa = tb_cx_destino.cax_empresa) and (tb_fechamento_c' +
        'x_fin.fcx_caixa_destino = tb_cx_destino.cax_id)'
      
        '   left outer join tb_usuario on (tb_fechamento_cx_fin.fcx_usuar' +
        'io = tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_fechamento_cx_fin.fcx_empresa = :fcx_empresa)'
      '   and '
      '      (tb_fechamento_cx_fin.fcx_id = :fcx_id)'
      '   )'
      '')
    Left = 712
    Top = 190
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
    object fdqryREL_FECHA_CXFCX_EMPRESA: TIntegerField
      FieldName = 'FCX_EMPRESA'
      Origin = 'FCX_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_FECHA_CXFCX_ID: TIntegerField
      FieldName = 'FCX_ID'
      Origin = 'FCX_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_FECHA_CXFCX_CAIXA: TIntegerField
      FieldName = 'FCX_CAIXA'
      Origin = 'FCX_CAIXA'
    end
    object fdqryREL_FECHA_CXFCX_CAIXA_DESTINO: TIntegerField
      FieldName = 'FCX_CAIXA_DESTINO'
      Origin = 'FCX_CAIXA_DESTINO'
    end
    object fdqryREL_FECHA_CXFCX_USUARIO: TIntegerField
      FieldName = 'FCX_USUARIO'
      Origin = 'FCX_USUARIO'
    end
    object fdqryREL_FECHA_CXFCX_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'FCX_DT_LANCAMENTO'
      Origin = 'FCX_DT_LANCAMENTO'
    end
    object fdqryREL_FECHA_CXFCX_DT_FECHAMENTO: TDateField
      FieldName = 'FCX_DT_FECHAMENTO'
      Origin = 'FCX_DT_FECHAMENTO'
    end
    object fdqryREL_FECHA_CXFCX_STATUS: TStringField
      FieldName = 'FCX_STATUS'
      Origin = 'FCX_STATUS'
      Size = 1
    end
    object fdqryREL_FECHA_CXFCX_VALOR_TOTAL: TBCDField
      FieldName = 'FCX_VALOR_TOTAL'
      Origin = 'FCX_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryREL_FECHA_CXFCX_VALOR_CAIXA: TBCDField
      FieldName = 'FCX_VALOR_CAIXA'
      Origin = 'FCX_VALOR_CAIXA'
      Precision = 18
      Size = 2
    end
    object fdqryREL_FECHA_CXFCX_VALOR_DIFERENCA: TBCDField
      FieldName = 'FCX_VALOR_DIFERENCA'
      Origin = 'FCX_VALOR_DIFERENCA'
      Precision = 18
      Size = 2
    end
    object fdqryREL_FECHA_CXCAX_DESCRICAO_ORIGEM: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CAX_DESCRICAO_ORIGEM'
      Origin = 'CAX_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryREL_FECHA_CXCAX_DESCRICAO_DESTINO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CAX_DESCRICAO_DESTINO'
      Origin = 'CAX_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryREL_FECHA_CXUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object frxdbREL_FECHA_CX: TfrxDBDataset
    UserName = 'frxDBDatasetRelCxCapa'
    CloseDataSource = False
    FieldAliases.Strings = (
      'FCX_EMPRESA=FCX_EMPRESA'
      'FCX_ID=FCX_ID'
      'FCX_CAIXA=FCX_CAIXA'
      'FCX_CAIXA_DESTINO=FCX_CAIXA_DESTINO'
      'FCX_USUARIO=FCX_USUARIO'
      'FCX_DT_LANCAMENTO=FCX_DT_LANCAMENTO'
      'FCX_DT_FECHAMENTO=FCX_DT_FECHAMENTO'
      'FCX_STATUS=FCX_STATUS'
      'FCX_VALOR_TOTAL=FCX_VALOR_TOTAL'
      'FCX_VALOR_CAIXA=FCX_VALOR_CAIXA'
      'FCX_VALOR_DIFERENCA=FCX_VALOR_DIFERENCA'
      'CAX_DESCRICAO_ORIGEM=CAX_DESCRICAO_ORIGEM'
      'CAX_DESCRICAO_DESTINO=CAX_DESCRICAO_DESTINO'
      'USU_NOME=USU_NOME')
    DataSet = fdqryREL_FECHA_CX
    BCDToCurrency = False
    Left = 712
    Top = 238
  end
  object fdqryREL_FECHA_CX_ITEM: TFDQuery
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
      '    tb_fechamento_cx_fin_item.fcxi_valor_credito,'
      
        '    case when tb_fechamento_cx_fin_item.fcxi_especie_moeda = '#39'DN' +
        #39' then '#39'DINHEIRO'#39
      
        '         when tb_fechamento_cx_fin_item.fcxi_especie_moeda = '#39'CH' +
        #39' then '#39'CHEQUE'#39
      
        '         when tb_fechamento_cx_fin_item.fcxi_especie_moeda = '#39'CC' +
        #39' then '#39'CARTAO CREDITO'#39
      
        '         when tb_fechamento_cx_fin_item.fcxi_especie_moeda = '#39'TB' +
        #39' then '#39'TRAS.BANCARIA'#39
      
        '         when tb_fechamento_cx_fin_item.fcxi_especie_moeda = '#39'CR' +
        #39' then '#39'CREDITO'#39
      
        '         when tb_fechamento_cx_fin_item.fcxi_especie_moeda = '#39'RS' +
        #39' then '#39'RESIDUO'#39
      
        '         when tb_fechamento_cx_fin_item.fcxi_especie_moeda = '#39'PZ' +
        #39' then '#39'PRAZO'#39
      
        '         when tb_fechamento_cx_fin_item.fcxi_especie_moeda = '#39'CD' +
        #39' then '#39'CARTAO DEBITO'#39
      
        '         when tb_fechamento_cx_fin_item.fcxi_especie_moeda = '#39'BL' +
        #39' then '#39'BOLETO'#39
      
        '         when tb_fechamento_cx_fin_item.fcxi_especie_moeda = '#39'PX' +
        #39' then '#39'PIX'#39
      
        '         when tb_fechamento_cx_fin_item.fcxi_especie_moeda = '#39'FT' +
        #39' then '#39'FATURA'#39
      '    end as fcxi_especie_descricao'
      'from tb_fechamento_cx_fin_item'
      'where '
      '   ('
      '      (tb_fechamento_cx_fin_item.fcxi_empresa = :fcxi_empresa)'
      '   and '
      
        '      (tb_fechamento_cx_fin_item.fcxi_fechamento = :fcxi_fechame' +
        'nto)'
      '   )'
      'order by tb_fechamento_cx_fin_item.fcxi_valor_moeda desc'
      '')
    Left = 712
    Top = 291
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
    object IntegerField5: TIntegerField
      FieldName = 'FCXI_EMPRESA'
      Origin = 'FCXI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object IntegerField6: TIntegerField
      FieldName = 'FCXI_FECHAMENTO'
      Origin = 'FCXI_FECHAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object BCDField4: TBCDField
      DisplayLabel = 'Valor D'#233'bito'
      FieldName = 'FCXI_VALOR_DEBITO'
      Origin = 'FCXI_VALOR_DEBITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object BCDField5: TBCDField
      DisplayLabel = 'Valor Cr'#233'dito'
      FieldName = 'FCXI_VALOR_CREDITO'
      Origin = 'FCXI_VALOR_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object BCDField6: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'FCXI_VALOR_MOEDA'
      Origin = 'FCXI_VALOR_MOEDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object BCDField7: TBCDField
      DisplayLabel = 'Valor Caixa'
      FieldName = 'FCXI_VALOR_CAIXA'
      Origin = 'FCXI_VALOR_CAIXA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object BCDField8: TBCDField
      DisplayLabel = 'Diferen'#231'a'
      FieldName = 'FCXI_DIFERENCA'
      Origin = 'FCXI_DIFERENCA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object StringField4: TStringField
      Alignment = taCenter
      DisplayLabel = 'Tipo Moeda'
      FieldName = 'FCXI_ESPECIE_MOEDA'
      Origin = 'FCXI_ESPECIE_MOEDA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 2
    end
    object StringField5: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FCXI_ESPECIE_DESCRICAO'
      Origin = 'FCXI_ESPECIE_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 14
    end
  end
  object frxdbREL_FECHA_CX_ITEM: TfrxDBDataset
    UserName = 'frxDBDatasetRelCxItem'
    CloseDataSource = False
    FieldAliases.Strings = (
      'FCXI_EMPRESA=FCXI_EMPRESA'
      'FCXI_FECHAMENTO=FCXI_FECHAMENTO'
      'FCXI_VALOR_DEBITO=FCXI_VALOR_DEBITO'
      'FCXI_VALOR_CREDITO=FCXI_VALOR_CREDITO'
      'FCXI_VALOR_MOEDA=FCXI_VALOR_MOEDA'
      'FCXI_VALOR_CAIXA=FCXI_VALOR_CAIXA'
      'FCXI_DIFERENCA=FCXI_DIFERENCA'
      'FCXI_ESPECIE_MOEDA=FCXI_ESPECIE_MOEDA'
      'FCXI_ESPECIE_DESCRICAO=FCXI_ESPECIE_DESCRICAO')
    DataSet = fdqryREL_FECHA_CX_ITEM
    BCDToCurrency = False
    Left = 712
    Top = 342
  end
  object frxREL_FECHA_CAIXA: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'CutePDF Writer'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 43722.390796770800000000
    ReportOptions.LastChange = 44224.619868715280000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure mmoLinhaOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '    mmoLinha.Color := $00EBEBEB'
      '  else'
      '    mmoLinha.Color := clWhite;  '
      'end;'
      ''
      'procedure mmLinha1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '    mmoLinha1.Color := $00EBEBEB'
      '  else'
      '    mmoLinha1.Color := clWhite;  '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 712
    Top = 393
    Datasets = <
      item
        DataSet = frxdbREL_FECHA_CX
        DataSetName = 'frxDBDatasetRelCxCapa'
      end
      item
        DataSet = frxdbREL_FECHA_CX_ITEM
        DataSetName = 'frxDBDatasetRelCxItem'
      end
      item
        DataSet = frxdbREL_LISTA_APTO_CX
        DataSetName = 'frxDBDatasetRelListaAptoCx'
      end>
    Variables = <
      item
        Name = ' New Category1'
        Value = Null
      end
      item
        Name = 'vDescFiltros'
        Value = Null
      end
      item
        Name = 'vNomeEmpresa'
        Value = Null
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object ImpressaoTicketFechamentoCaixaHotel: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        Height = 148.535447720000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo2: TfrxMemoView
          Left = 0.779530000000000000
          Top = 54.472480000000000000
          Width = 718.110700000000000000
          Height = 69.921259840000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Top = 128.504020000000000000
          Width = 718.110700000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object frxDBDatasetRelCxCapaFCX_ID: TfrxMemoView
          Left = 45.606370000000000000
          Top = 60.472480000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataField = 'FCX_ID'
          DataSet = frxdbREL_FECHA_CX
          DataSetName = 'frxDBDatasetRelCxCapa'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetRelCxCapa."FCX_ID"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 0.779530000000000000
          Top = 1.779530000000000000
          Width = 494.173470000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Fechamento de Caixa')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 0.779530000000000000
          Top = 35.015770000000000000
          Width = 491.338900000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Fechamento do dia: [frxDBDatasetRelCxCapa."FCX_DT_FECHAMENTO"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo18: TfrxMemoView
          Left = 497.850637800000000000
          Top = 1.779530000000000000
          Width = 253.228278110000000000
          Height = 51.677167800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Left = 0.779530000000000000
          Top = 60.472480000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'C'#243'digo:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 113.756030000000000000
          Top = 81.929190000000000000
          Width = 514.016080000000000000
          Height = 18.897650000000000000
          DataSet = frxdbREL_FECHA_CX
          DataSetName = 'frxDBDatasetRelCxCapa'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              '[frxDBDatasetRelCxCapa."FCX_CAIXA"] - [frxDBDatasetRelCxCapa."CA' +
              'X_DESCRICAO_ORIGEM"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo5: TfrxMemoView
          Left = 0.779530000000000000
          Top = 81.929190000000000000
          Width = 113.385900000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Caixa a ser Fechado:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 94.976500000000000000
          Top = 103.826840000000000000
          Width = 514.016080000000000000
          Height = 18.897650000000000000
          DataSet = frxdbREL_FECHA_CX
          DataSetName = 'frxDBDatasetRelCxCapa'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              '[frxDBDatasetRelCxCapa."FCX_CAIXA_DESTINO"] - [frxDBDatasetRelCx' +
              'Capa."CAX_DESCRICAO_DESTINO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo7: TfrxMemoView
          Left = 1.000000000000000000
          Top = 103.826840000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Caixa de Destino:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 1.000000000000000000
          Top = 126.063080000000000000
          Width = 161.763779530000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Tipo Moeda')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 165.401670000000000000
          Top = 126.063080000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Valor D'#233'bito')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 258.110390000000000000
          Top = 126.063080000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Cr'#233'dito')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 351.378170000000000000
          Top = 126.063080000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Total')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 444.086890000000000000
          Top = 126.063080000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Caixa')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 536.575140000000000000
          Top = 126.063080000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Diferen'#231'a')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo1: TfrxMemoView
          Left = 214.669450000000000000
          Top = 60.472480000000000000
          Width = 415.748300000000000000
          Height = 18.897650000000000000
          DataSet = frxdbREL_FECHA_CX
          DataSetName = 'frxDBDatasetRelCxCapa'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              '[frxDBDatasetRelCxCapa."FCX_USUARIO"] - [frxDBDatasetRelCxCapa."' +
              'USU_NOME"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo30: TfrxMemoView
          Left = 139.842610000000000000
          Top = 60.472480000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Respons'#225'vel:')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 226.771800000000000000
        Width = 718.110700000000000000
        DataSet = frxdbREL_FECHA_CX_ITEM
        DataSetName = 'frxDBDatasetRelCxItem'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 718.110700000000000000
          Height = 22.677180000000000000
          OnBeforePrint = 'mmoLinhaOnBeforePrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'microsoft Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object frxDBDatasetRelCxItemFCXI_ESPECIE_MOEDA: TfrxMemoView
          Left = 1.000000000000000000
          Top = 1.779530000000000000
          Width = 161.763779530000000000
          Height = 18.897650000000000000
          DataField = 'FCXI_ESPECIE_DESCRICAO'
          DataSet = frxdbREL_FECHA_CX_ITEM
          DataSetName = 'frxDBDatasetRelCxItem'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetRelCxItem."FCXI_ESPECIE_DESCRICAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 165.401670000000000000
          Top = 1.779530000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DataField = 'FCXI_VALOR_DEBITO'
          DataSet = frxdbREL_FECHA_CX_ITEM
          DataSetName = 'frxDBDatasetRelCxItem'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelCxItem."FCXI_VALOR_DEBITO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          Left = 258.110390000000000000
          Top = 1.779530000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DataField = 'FCXI_VALOR_CREDITO'
          DataSet = frxdbREL_FECHA_CX_ITEM
          DataSetName = 'frxDBDatasetRelCxItem'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelCxItem."FCXI_VALOR_CREDITO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Left = 351.378170000000000000
          Top = 1.779530000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DataField = 'FCXI_VALOR_MOEDA'
          DataSet = frxdbREL_FECHA_CX_ITEM
          DataSetName = 'frxDBDatasetRelCxItem'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelCxItem."FCXI_VALOR_MOEDA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Left = 444.086890000000000000
          Top = 1.779530000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DataField = 'FCXI_VALOR_CAIXA'
          DataSet = frxdbREL_FECHA_CX_ITEM
          DataSetName = 'frxDBDatasetRelCxItem'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelCxItem."FCXI_VALOR_CAIXA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          Left = 536.575140000000000000
          Top = 1.779530000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DataField = 'FCXI_DIFERENCA'
          DataSet = frxdbREL_FECHA_CX_ITEM
          DataSetName = 'frxDBDatasetRelCxItem'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelCxItem."FCXI_DIFERENCA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 536.693260000000000000
        Width = 718.110700000000000000
      end
      object Footer1: TfrxFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 272.126160000000000000
        Width = 718.110700000000000000
        object Memo29: TfrxMemoView
          Align = baClient
          Width = 718.110700000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 1.000000000000000000
          Top = 2.000000000000000000
          Width = 161.763779530000000000
          Height = 18.897650000000000000
          DataSet = frxdbREL_FECHA_CX_ITEM
          DataSetName = 'frxDBDatasetRelCxItem'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Totalizadores:')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Left = 165.401670000000000000
          Top = 2.000000000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DataSet = frxdbREL_FECHA_CX_ITEM
          DataSetName = 'frxDBDatasetRelCxItem'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetRelCxItem."FCXI_VALOR_DEBITO">,MasterData1)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          Left = 258.110390000000000000
          Top = 2.000000000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DataSet = frxdbREL_FECHA_CX_ITEM
          DataSetName = 'frxDBDatasetRelCxItem'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetRelCxItem."FCXI_VALOR_CREDITO">,MasterData1)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo26: TfrxMemoView
          Left = 351.378170000000000000
          Top = 2.000000000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DataSet = frxdbREL_FECHA_CX_ITEM
          DataSetName = 'frxDBDatasetRelCxItem'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetRelCxItem."FCXI_VALOR_MOEDA">,MasterData1)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo27: TfrxMemoView
          Left = 444.086890000000000000
          Top = 2.000000000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DataSet = frxdbREL_FECHA_CX_ITEM
          DataSetName = 'frxDBDatasetRelCxItem'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetRelCxItem."FCXI_VALOR_CAIXA">,MasterData1)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo28: TfrxMemoView
          Left = 536.575140000000000000
          Top = 2.000000000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DataSet = frxdbREL_FECHA_CX_ITEM
          DataSetName = 'frxDBDatasetRelCxItem'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRelCxCapa."FCX_VALOR_DIFERENCA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object MasterData2: TfrxMasterData
        FillType = ftBrush
        Height = 17.007874020000000000
        Top = 400.630180000000000000
        Width = 718.110700000000000000
        DataSet = frxdbREL_LISTA_APTO_CX
        DataSetName = 'frxDBDatasetRelListaAptoCx'
        RowCount = 0
        object mmoLinha1: TfrxMemoView
          Align = baClient
          Width = 718.110700000000000000
          Height = 17.007874020000000000
          OnBeforePrint = 'mmLinha1OnBeforePrint'
          DataSet = frxdbREL_LISTA_APTO_CX
          DataSetName = 'frxDBDatasetRelListaAptoCx'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object frxDBDatasetRelListaAptoCxFCXH_ID: TfrxMemoView
          Left = 1.779530000000000000
          Top = 2.000000000000000000
          Width = 41.574830000000000000
          Height = 13.228346460000000000
          DataField = 'FCXH_APARTAMENTO'
          DataSet = frxdbREL_LISTA_APTO_CX
          DataSetName = 'frxDBDatasetRelListaAptoCx'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRelListaAptoCx."FCXH_APARTAMENTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDatasetRelListaAptoCxFCXH_STATUS1: TfrxMemoView
          Left = 45.472480000000000000
          Top = 2.000000000000000000
          Width = 71.811070000000000000
          Height = 13.228346460000000000
          DataField = 'FCXH_STATUS'
          DataSet = frxdbREL_LISTA_APTO_CX
          DataSetName = 'frxDBDatasetRelListaAptoCx'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRelListaAptoCx."FCXH_STATUS"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDatasetRelListaAptoCxCLI_RSOCIAL_NOME: TfrxMemoView
          Left = 193.212740000000000000
          Top = 2.000000000000000000
          Width = 309.165327480000000000
          Height = 13.228346460000000000
          DataSet = frxdbREL_LISTA_APTO_CX
          DataSetName = 'frxDBDatasetRelListaAptoCx'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              '[FormatFloat('#39'000000'#39',<frxDBDatasetRelListaAptoCx."FCXH_CLIENTE"' +
              '>)] - [frxDBDatasetRelListaAptoCx."CLI_RSOCIAL_NOME"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo38: TfrxMemoView
          Left = 505.102660000000000000
          Top = 2.000000000000000000
          Width = 71.811070000000000000
          Height = 13.228346460000000000
          DataField = 'FCXH_DT_INICIO'
          DataSet = frxdbREL_LISTA_APTO_CX
          DataSetName = 'frxDBDatasetRelListaAptoCx'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRelListaAptoCx."FCXH_DT_INICIO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo39: TfrxMemoView
          Left = 580.472790000000000000
          Top = 2.000000000000000000
          Width = 71.811070000000000000
          Height = 13.228346460000000000
          DataField = 'FCXH_DT_TERMINO'
          DataSet = frxdbREL_LISTA_APTO_CX
          DataSetName = 'frxDBDatasetRelListaAptoCx'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRelListaAptoCx."FCXH_DT_TERMINO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo41: TfrxMemoView
          Left = 655.283860000000000000
          Top = 2.000000000000000000
          Width = 60.472480000000000000
          Height = 13.228346460000000000
          DataField = 'FCXH_QTDE_HOSPEDE'
          DataSet = frxdbREL_LISTA_APTO_CX
          DataSetName = 'frxDBDatasetRelListaAptoCx'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRelListaAptoCx."FCXH_QTDE_HOSPEDE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo43: TfrxMemoView
          Left = 118.944960000000000000
          Top = 2.000000000000000000
          Width = 71.811070000000000000
          Height = 13.228346460000000000
          DataSet = frxdbREL_LISTA_APTO_CX
          DataSetName = 'frxDBDatasetRelListaAptoCx'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[FormatFloat('#39'000000'#39',<frxDBDatasetRelListaAptoCx."FCXH_ID">)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object Header1: TfrxHeader
        FillType = ftBrush
        Height = 60.472480000000000000
        Top = 317.480520000000000000
        Width = 718.110700000000000000
        object Memo34: TfrxMemoView
          Top = 41.574830000000000000
          Width = 718.110700000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Width = 718.110700000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = 14342874
          HAlign = haCenter
          Memo.UTF8W = (
            'Listagem de Apartamentos')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo32: TfrxMemoView
          Left = 1.779530000000000000
          Top = 39.574830000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          DataSet = frxdbREL_LISTA_APTO_CX
          DataSetName = 'frxDBDatasetRelListaAptoCx'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Apto')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo33: TfrxMemoView
          Left = 45.472480000000000000
          Top = 39.574830000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DataSet = frxdbREL_LISTA_APTO_CX
          DataSetName = 'frxDBDatasetRelListaAptoCx'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Status')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo35: TfrxMemoView
          Left = 193.212740000000000000
          Top = 39.574830000000000000
          Width = 309.165327480000000000
          Height = 18.897650000000000000
          DataSet = frxdbREL_LISTA_APTO_CX
          DataSetName = 'frxDBDatasetRelListaAptoCx'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Cliente')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo36: TfrxMemoView
          Left = 505.102660000000000000
          Top = 39.574830000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DataSet = frxdbREL_LISTA_APTO_CX
          DataSetName = 'frxDBDatasetRelListaAptoCx'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Chegada')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo37: TfrxMemoView
          Left = 580.472790000000000000
          Top = 39.574830000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DataSet = frxdbREL_LISTA_APTO_CX
          DataSetName = 'frxDBDatasetRelListaAptoCx'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Sai/Prev')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo40: TfrxMemoView
          Left = 655.283860000000000000
          Top = 39.574830000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DataSet = frxdbREL_LISTA_APTO_CX
          DataSetName = 'frxDBDatasetRelListaAptoCx'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Hospedes')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo42: TfrxMemoView
          Left = 118.944960000000000000
          Top = 39.574830000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DataSet = frxdbREL_LISTA_APTO_CX
          DataSetName = 'frxDBDatasetRelListaAptoCx'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'd. Hosp.')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object Footer2: TfrxFooter
        FillType = ftBrush
        Height = 34.015770000000000000
        Top = 442.205010000000000000
        Width = 718.110700000000000000
        object Memo48: TfrxMemoView
          Align = baClient
          Width = 718.110700000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo44: TfrxMemoView
          Left = 1.779530000000000000
          Top = 3.779530000000000000
          Width = 83.149660000000000000
          Height = 13.228346460000000000
          DataSet = frxdbREL_LISTA_APTO_CX
          DataSetName = 'frxDBDatasetRelListaAptoCx'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Total Apto:')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo45: TfrxMemoView
          Left = 84.692950000000000000
          Top = 3.779530000000000000
          Width = 71.811070000000000000
          Height = 13.228346460000000000
          DataSet = frxdbREL_LISTA_APTO_CX
          DataSetName = 'frxDBDatasetRelListaAptoCx'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[COUNT(MasterData2)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo46: TfrxMemoView
          Left = 1.779530000000000000
          Top = 18.897650000000000000
          Width = 83.149660000000000000
          Height = 13.228346460000000000
          DataSet = frxdbREL_LISTA_APTO_CX
          DataSetName = 'frxDBDatasetRelListaAptoCx'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Total hospedes:')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo47: TfrxMemoView
          Left = 84.692950000000000000
          Top = 18.897650000000000000
          Width = 71.811070000000000000
          Height = 13.228346460000000000
          DataSet = frxdbREL_LISTA_APTO_CX
          DataSetName = 'frxDBDatasetRelListaAptoCx'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRelListaAptoCx."FCXH_QTDE_HOSPEDE">,MasterData' +
              '2)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
    end
  end
  object fdqryLISTA_APTO_CX: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCxFin
    SQL.Strings = (
      
        ' select                                                         ' +
        '                                                 '
      
        '    case                                                        ' +
        '                                                 '
      
        '         when ((coalesce(tb_hospedagem.hos_id, 0) = 0) and (tb_a' +
        'partamento.ap_status <> '#39'M'#39')) then '#39'L'#39'       '
      
        '         when ((coalesce(tb_hospedagem.hos_id, 0) = 0) and (tb_a' +
        'partamento.ap_status = '#39'M'#39')) then '#39'M'#39'        '
      
        '         when (coalesce(tb_hospedagem.hos_id, 0) > 0) then tb_ho' +
        'spedagem.hos_status                              '
      
        '    end as status,                                              ' +
        '                                                 '
      '    (tb_apartamento.ap_status) as ap_situacao,'
      '    tb_apartamento.ap_status,'
      
        '    tb_apartamento.ap_id,                                       ' +
        '                                                 '
      '    tb_apartamento.ap_descricao,'
      
        '    tb_tipo_ap.tap_abrev,                                       ' +
        '                                                 '
      
        '    tb_tipo_ap.tap_descricao,                                   ' +
        '                                                 '
      
        '    tb_hospedagem.hos_empresa,                                  ' +
        '                                                 '
      
        '    tb_hospedagem.hos_id,                                       ' +
        '                                                 '
      
        '    tb_hospedagem.hos_status,                                   ' +
        '                                                 '
      
        '    tb_hospedagem.hos_dt_inicio,                                ' +
        '                                                 '
      
        '    tb_hospedagem.hos_hr_inicio,                                ' +
        '                                                 '
      
        '    tb_hospedagem.hos_dt_termino,                               ' +
        '                                                 '
      
        '    tb_hospedagem.hos_hr_termino,                               ' +
        '                                                 '
      
        '    tb_hospedagem.hos_dt_chegada,                               ' +
        '                                                 '
      
        '    tb_hospedagem.hos_hr_chegada,                               ' +
        '                                                 '
      
        '    tb_hospedagem.hos_dt_saida,                                 ' +
        '                                                 '
      
        '    tb_hospedagem.hos_hr_saida,                                 ' +
        '                                                 '
      
        '    tb_hospedagem.hos_cliente,                                  ' +
        '                                                 '
      
        '    tb_hospedagem.hos_apartamento,                              ' +
        '                                                 '
      
        '    tb_hospedagem.hos_tipo_apartamento,                         ' +
        '                                                 '
      
        '    tb_hospedagem.hos_convenio,                                 ' +
        '                                                 '
      
        '    tb_hospedagem.hos_dt_lancamento,                            ' +
        '                                                 '
      
        '    tb_hospedagem.hos_usuario,                                  ' +
        '                                                 '
      
        '    tb_hospedagem.hos_pessoa_reservou,                          ' +
        '                                                 '
      
        '    tb_hospedagem.hos_telefone_reservou,                        ' +
        '                                                 '
      
        '    tb_hospedagem.hos_valor_diaria,                             ' +
        '                                                 '
      
        '    tb_hospedagem.hos_desconto,                                 ' +
        '                                                 '
      
        '    tb_hospedagem.hos_observacao,                               ' +
        '                                                 '
      
        '    tb_hospedagem.hos_qtde_hospede,                             ' +
        '                                                 '
      
        '    tb_hospedagem.hos_casal,                                    ' +
        '                                                 '
      
        '    tb_hospedagem.hos_total_diaria,                             ' +
        '                                                 '
      
        '    tb_hospedagem.hos_total_produtos,                           ' +
        '                                                 '
      
        '    tb_hospedagem.hos_valor_total,                              ' +
        '                                                 '
      
        '    tb_hospedagem.hos_valor_receber,                            ' +
        '                                                 '
      
        '    tb_hospedagem.hos_valor_recebido,                           ' +
        '                                                 '
      
        '    tb_hospedagem.hos_valor_dinheiro,                           ' +
        '                                                 '
      
        '    tb_hospedagem.hos_valor_acrescimo,                          ' +
        '                                                 '
      
        '    tb_hospedagem.hos_valor_desconto,                           ' +
        '                                                 '
      
        '    tb_hospedagem.hos_tipo_acrescimo,                           ' +
        '                                                 '
      
        '    tb_hospedagem.hos_tipo_desconto,                            ' +
        '                                                 '
      
        '    tb_hospedagem.hos_acrescimo,                                ' +
        '                                                 '
      
        '    tb_hospedagem.hos_valor_diferenca,                          ' +
        '                                                 '
      
        '    tb_hospedagem.hos_caixa,                                    ' +
        '                                                 '
      
        '    tb_hospedagem.hos_placa,                                    ' +
        '                                                 '
      
        '    tb_hospedagem.hos_dias,                                     ' +
        '                                                 '
      
        '    tb_hospedagem.hos_sub_total,                                ' +
        '                                                 '
      
        '    tb_cliente.cli_rsocial_nome,                                ' +
        '                                                 '
      
        '    tb_caixa.cax_descricao,                                     ' +
        '                                                 '
      '    tb_usuario.usu_nome'
      
        ' from tb_apartamento                                            ' +
        '                                                 '
      
        '   left outer join tb_hospedagem on (tb_apartamento.ap_empresa =' +
        ' tb_hospedagem.hos_empresa) and (tb_apartamento.ap_id = tb_hospe' +
        'dagem.hos_apartamento) and ((:data between tb_hospedagem.hos_dt_' +
        'chegada and tb_hospedagem.hos_dt_saida))'
      
        '   left outer join tb_cliente on (tb_hospedagem.hos_empresa = tb' +
        '_cliente.cli_empresa) and (tb_hospedagem.hos_cliente = tb_client' +
        'e.cli_id) '
      
        '   left outer join tb_usuario on (tb_hospedagem.hos_usuario = tb' +
        '_usuario.usu_id)                                 '
      
        '   left outer join tb_caixa on (tb_hospedagem.hos_empresa = tb_c' +
        'aixa.cax_empresa) and (tb_hospedagem.hos_caixa = tb_caixa.cax_id' +
        ') '
      
        '   left outer join tb_tipo_ap on (tb_apartamento.ap_empresa = tb' +
        '_tipo_ap.tap_empresa) and (tb_apartamento.ap_tipo_ap = tb_tipo_a' +
        'p.tap_id) '
      
        '   where                                                        ' +
        '                                '
      
        '      (                                                         ' +
        '                                '
      '         (tb_apartamento.ap_empresa = :ap_empresa)'
      '       and'
      '         (tb_hospedagem.hos_status = '#39'O'#39')'
      '       and'
      '         (tb_hospedagem.hos_id > 0)'
      '      )'
      ''
      'union all'
      ''
      
        ' select                                                         ' +
        '                                                 '
      
        '    case                                                        ' +
        '                                                 '
      
        '         when ((coalesce(tb_hospedagem.hos_id, 0) = 0) and (tb_a' +
        'partamento.ap_status <> '#39'M'#39')) then '#39'L'#39'       '
      
        '         when ((coalesce(tb_hospedagem.hos_id, 0) = 0) and (tb_a' +
        'partamento.ap_status = '#39'M'#39')) then '#39'M'#39'        '
      
        '         when (coalesce(tb_hospedagem.hos_id, 0) > 0) then tb_ho' +
        'spedagem.hos_status                              '
      
        '    end as status,                                              ' +
        '                                                 '
      '    (tb_apartamento.ap_status) as ap_situacao,'
      '    tb_apartamento.ap_status,'
      
        '    tb_apartamento.ap_id,                                       ' +
        '                                                 '
      '    tb_apartamento.ap_descricao,'
      
        '    tb_tipo_ap.tap_abrev,                                       ' +
        '                                                 '
      
        '    tb_tipo_ap.tap_descricao,                                   ' +
        '                                                 '
      
        '    tb_hospedagem.hos_empresa,                                  ' +
        '                                                 '
      
        '    tb_hospedagem.hos_id,                                       ' +
        '                                                 '
      
        '    tb_hospedagem.hos_status,                                   ' +
        '                                                 '
      
        '    tb_hospedagem.hos_dt_inicio,                                ' +
        '                                                 '
      
        '    tb_hospedagem.hos_hr_inicio,                                ' +
        '                                                 '
      
        '    tb_hospedagem.hos_dt_termino,                               ' +
        '                                                 '
      
        '    tb_hospedagem.hos_hr_termino,                               ' +
        '                                                 '
      
        '    tb_hospedagem.hos_dt_chegada,                               ' +
        '                                                 '
      
        '    tb_hospedagem.hos_hr_chegada,                               ' +
        '                                                 '
      
        '    tb_hospedagem.hos_dt_saida,                                 ' +
        '                                                 '
      
        '    tb_hospedagem.hos_hr_saida,                                 ' +
        '                                                 '
      
        '    tb_hospedagem.hos_cliente,                                  ' +
        '                                                 '
      
        '    tb_hospedagem.hos_apartamento,                              ' +
        '                                                 '
      
        '    tb_hospedagem.hos_tipo_apartamento,                         ' +
        '                                                 '
      
        '    tb_hospedagem.hos_convenio,                                 ' +
        '                                                 '
      
        '    tb_hospedagem.hos_dt_lancamento,                            ' +
        '                                                 '
      
        '    tb_hospedagem.hos_usuario,                                  ' +
        '                                                 '
      
        '    tb_hospedagem.hos_pessoa_reservou,                          ' +
        '                                                 '
      
        '    tb_hospedagem.hos_telefone_reservou,                        ' +
        '                                                 '
      
        '    tb_hospedagem.hos_valor_diaria,                             ' +
        '                                                 '
      
        '    tb_hospedagem.hos_desconto,                                 ' +
        '                                                 '
      
        '    tb_hospedagem.hos_observacao,                               ' +
        '                                                 '
      
        '    tb_hospedagem.hos_qtde_hospede,                             ' +
        '                                                 '
      
        '    tb_hospedagem.hos_casal,                                    ' +
        '                                                 '
      
        '    tb_hospedagem.hos_total_diaria,                             ' +
        '                                                 '
      
        '    tb_hospedagem.hos_total_produtos,                           ' +
        '                                                 '
      
        '    tb_hospedagem.hos_valor_total,                              ' +
        '                                                 '
      
        '    tb_hospedagem.hos_valor_receber,                            ' +
        '                                                 '
      
        '    tb_hospedagem.hos_valor_recebido,                           ' +
        '                                                 '
      
        '    tb_hospedagem.hos_valor_dinheiro,                           ' +
        '                                                 '
      
        '    tb_hospedagem.hos_valor_acrescimo,                          ' +
        '                                                 '
      
        '    tb_hospedagem.hos_valor_desconto,                           ' +
        '                                                 '
      
        '    tb_hospedagem.hos_tipo_acrescimo,                           ' +
        '                                                 '
      
        '    tb_hospedagem.hos_tipo_desconto,                            ' +
        '                                                 '
      
        '    tb_hospedagem.hos_acrescimo,                                ' +
        '                                                 '
      
        '    tb_hospedagem.hos_valor_diferenca,                          ' +
        '                                                 '
      
        '    tb_hospedagem.hos_caixa,                                    ' +
        '                                                 '
      
        '    tb_hospedagem.hos_placa,                                    ' +
        '                                                 '
      
        '    tb_hospedagem.hos_dias,                                     ' +
        '                                                 '
      
        '    tb_hospedagem.hos_sub_total,                                ' +
        '                                                 '
      
        '    tb_cliente.cli_rsocial_nome,                                ' +
        '                                                 '
      
        '    tb_caixa.cax_descricao,                                     ' +
        '                                                 '
      '    tb_usuario.usu_nome'
      
        ' from tb_apartamento                                            ' +
        '                                                 '
      
        '   left outer join tb_hospedagem on (tb_apartamento.ap_empresa =' +
        ' tb_hospedagem.hos_empresa) and (tb_apartamento.ap_id = tb_hospe' +
        'dagem.hos_apartamento)'
      
        '   left outer join tb_cliente on (tb_hospedagem.hos_empresa = tb' +
        '_cliente.cli_empresa) and (tb_hospedagem.hos_cliente = tb_client' +
        'e.cli_id) '
      
        '   left outer join tb_usuario on (tb_hospedagem.hos_usuario = tb' +
        '_usuario.usu_id)                                 '
      
        '   left outer join tb_caixa on (tb_hospedagem.hos_empresa = tb_c' +
        'aixa.cax_empresa) and (tb_hospedagem.hos_caixa = tb_caixa.cax_id' +
        ') '
      
        '   left outer join tb_tipo_ap on (tb_apartamento.ap_empresa = tb' +
        '_tipo_ap.tap_empresa) and (tb_apartamento.ap_tipo_ap = tb_tipo_a' +
        'p.tap_id) '
      
        '   where                                                        ' +
        '                                '
      
        '      (                                                         ' +
        '                                '
      '         (tb_apartamento.ap_empresa = :ap_empresa)'
      '       and'
      '         (tb_hospedagem.hos_fechamento = :hos_fechamento)'
      '      )'
      ''
      '   order by 2, 8')
    Left = 921
    Top = 96
    ParamData = <
      item
        Name = 'DATA'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'AP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'HOS_FECHAMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_APTO_CXSTATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'STATUS'
      Origin = 'STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_APTO_CXAP_SITUACAO: TStringField
      FieldName = 'AP_SITUACAO'
      Origin = 'AP_STATUS'
      Size = 1
    end
    object fdqryLISTA_APTO_CXAP_STATUS: TStringField
      FieldName = 'AP_STATUS'
      Origin = 'AP_STATUS'
      ProviderFlags = []
      Size = 1
    end
    object fdqryLISTA_APTO_CXAP_ID: TIntegerField
      FieldName = 'AP_ID'
      Origin = 'AP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_APTO_CXAP_DESCRICAO: TStringField
      FieldName = 'AP_DESCRICAO'
      Origin = 'AP_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_APTO_CXTAP_ABREV: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TAP_ABREV'
      Origin = 'TAP_ABREV'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_APTO_CXTAP_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TAP_DESCRICAO'
      Origin = 'TAP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_APTO_CXHOS_EMPRESA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_EMPRESA'
      Origin = 'HOS_EMPRESA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_APTO_CXHOS_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_ID'
      Origin = 'HOS_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_APTO_CXHOS_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_STATUS'
      Origin = 'HOS_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_APTO_CXHOS_DT_INICIO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_DT_INICIO'
      Origin = 'HOS_DT_INICIO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_APTO_CXHOS_HR_INICIO: TTimeField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_HR_INICIO'
      Origin = 'HOS_HR_INICIO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_APTO_CXHOS_DT_TERMINO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_DT_TERMINO'
      Origin = 'HOS_DT_TERMINO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_APTO_CXHOS_HR_TERMINO: TTimeField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_HR_TERMINO'
      Origin = 'HOS_HR_TERMINO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_APTO_CXHOS_DT_CHEGADA: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_DT_CHEGADA'
      Origin = 'HOS_DT_CHEGADA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_APTO_CXHOS_HR_CHEGADA: TTimeField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_HR_CHEGADA'
      Origin = 'HOS_HR_CHEGADA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_APTO_CXHOS_DT_SAIDA: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_DT_SAIDA'
      Origin = 'HOS_DT_SAIDA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_APTO_CXHOS_HR_SAIDA: TTimeField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_HR_SAIDA'
      Origin = 'HOS_HR_SAIDA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_APTO_CXHOS_CLIENTE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_CLIENTE'
      Origin = 'HOS_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_APTO_CXHOS_APARTAMENTO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_APARTAMENTO'
      Origin = 'HOS_APARTAMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_APTO_CXHOS_TIPO_APARTAMENTO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_TIPO_APARTAMENTO'
      Origin = 'HOS_TIPO_APARTAMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_APTO_CXHOS_CONVENIO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_CONVENIO'
      Origin = 'HOS_CONVENIO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_APTO_CXHOS_DT_LANCAMENTO: TSQLTimeStampField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_DT_LANCAMENTO'
      Origin = 'HOS_DT_LANCAMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_APTO_CXHOS_USUARIO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_USUARIO'
      Origin = 'HOS_USUARIO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_APTO_CXHOS_PESSOA_RESERVOU: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_PESSOA_RESERVOU'
      Origin = 'HOS_PESSOA_RESERVOU'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_APTO_CXHOS_TELEFONE_RESERVOU: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_TELEFONE_RESERVOU'
      Origin = 'HOS_TELEFONE_RESERVOU'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_APTO_CXHOS_VALOR_DIARIA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_VALOR_DIARIA'
      Origin = 'HOS_VALOR_DIARIA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_APTO_CXHOS_DESCONTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_DESCONTO'
      Origin = 'HOS_DESCONTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_APTO_CXHOS_OBSERVACAO: TBlobField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_OBSERVACAO'
      Origin = 'HOS_OBSERVACAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_APTO_CXHOS_QTDE_HOSPEDE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_QTDE_HOSPEDE'
      Origin = 'HOS_QTDE_HOSPEDE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_APTO_CXHOS_CASAL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_CASAL'
      Origin = 'HOS_CASAL'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_APTO_CXHOS_TOTAL_DIARIA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_TOTAL_DIARIA'
      Origin = 'HOS_TOTAL_DIARIA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_APTO_CXHOS_TOTAL_PRODUTOS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_TOTAL_PRODUTOS'
      Origin = 'HOS_TOTAL_PRODUTOS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_APTO_CXHOS_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_VALOR_TOTAL'
      Origin = 'HOS_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_APTO_CXHOS_VALOR_RECEBER: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_VALOR_RECEBER'
      Origin = 'HOS_VALOR_RECEBER'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_APTO_CXHOS_VALOR_RECEBIDO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_VALOR_RECEBIDO'
      Origin = 'HOS_VALOR_RECEBIDO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_APTO_CXHOS_VALOR_DINHEIRO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_VALOR_DINHEIRO'
      Origin = 'HOS_VALOR_DINHEIRO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_APTO_CXHOS_VALOR_ACRESCIMO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_VALOR_ACRESCIMO'
      Origin = 'HOS_VALOR_ACRESCIMO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_APTO_CXHOS_VALOR_DESCONTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_VALOR_DESCONTO'
      Origin = 'HOS_VALOR_DESCONTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_APTO_CXHOS_TIPO_ACRESCIMO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_TIPO_ACRESCIMO'
      Origin = 'HOS_TIPO_ACRESCIMO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_APTO_CXHOS_TIPO_DESCONTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_TIPO_DESCONTO'
      Origin = 'HOS_TIPO_DESCONTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_APTO_CXHOS_ACRESCIMO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_ACRESCIMO'
      Origin = 'HOS_ACRESCIMO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_APTO_CXHOS_VALOR_DIFERENCA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_VALOR_DIFERENCA'
      Origin = 'HOS_VALOR_DIFERENCA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_APTO_CXHOS_CAIXA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_CAIXA'
      Origin = 'HOS_CAIXA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_APTO_CXHOS_PLACA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_PLACA'
      Origin = 'HOS_PLACA'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_APTO_CXHOS_DIAS: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_DIAS'
      Origin = 'HOS_DIAS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_APTO_CXHOS_SUB_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'HOS_SUB_TOTAL'
      Origin = 'HOS_SUB_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_APTO_CXCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_APTO_CXCAX_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CAX_DESCRICAO'
      Origin = 'CAX_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_APTO_CXUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object frxdbREL_LISTA_APTO_CX: TfrxDBDataset
    UserName = 'frxDBDatasetRelListaAptoCx'
    CloseDataSource = False
    FieldAliases.Strings = (
      'FCXH_EMPRESA=FCXH_EMPRESA'
      'FCXH_ID=FCXH_ID'
      'FCXH_STATUS=FCXH_STATUS'
      'FCXH_DT_INICIO=FCXH_DT_INICIO'
      'FCXH_DT_TERMINO=FCXH_DT_TERMINO'
      'FCXH_CLIENTE=FCXH_CLIENTE'
      'FCXH_APARTAMENTO=FCXH_APARTAMENTO'
      'FCXH_TIPO_APARTAMENTO=FCXH_TIPO_APARTAMENTO'
      'FCXH_USUARIO=FCXH_USUARIO'
      'FCXH_VALOR_DIARIA=FCXH_VALOR_DIARIA'
      'FCXH_QTDE_HOSPEDE=FCXH_QTDE_HOSPEDE'
      'FCXH_CASAL=FCXH_CASAL'
      'FCXH_TOTAL_DIARIA=FCXH_TOTAL_DIARIA'
      'FCXH_TOTAL_PRODUTOS=FCXH_TOTAL_PRODUTOS'
      'FCXH_SUB_TOTAL=FCXH_SUB_TOTAL'
      'FCXH_VALOR_TOTAL=FCXH_VALOR_TOTAL'
      'FCXH_CAIXA=FCXH_CAIXA'
      'FCXH_DIAS=FCXH_DIAS'
      'FCXH_FECHAMENTO_CAIXA=FCXH_FECHAMENTO_CAIXA'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME')
    DataSet = fdqryREL_LISTA_APTO_CX
    BCDToCurrency = False
    Left = 921
    Top = 238
  end
  object fdqryREL_LISTA_APTO_CX: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCxFin
    SQL.Strings = (
      'select '
      '    tb_fechamento_cx_hosp.fcxh_empresa,'
      '    tb_fechamento_cx_hosp.fcxh_id,'
      
        '    case when tb_fechamento_cx_hosp.fcxh_status = '#39'O'#39' then '#39'OCUP' +
        'ADO'#39
      
        '                                                      else '#39'FINA' +
        'LIZADO'#39
      '    end as fcxh_status,'
      '    tb_fechamento_cx_hosp.fcxh_dt_inicio,'
      
        '    case when tb_fechamento_cx_hosp.fcxh_status = '#39'O'#39' then tb_fe' +
        'chamento_cx_hosp.fcxh_dt_saida'
      
        '                                                      else tb_fe' +
        'chamento_cx_hosp.fcxh_dt_termino'
      '    end as fcxh_dt_termino,'
      '    tb_fechamento_cx_hosp.fcxh_cliente,'
      '    tb_fechamento_cx_hosp.fcxh_apartamento,'
      '    tb_fechamento_cx_hosp.fcxh_tipo_apartamento,'
      '    tb_fechamento_cx_hosp.fcxh_usuario,'
      '    tb_fechamento_cx_hosp.fcxh_valor_diaria,'
      '    tb_fechamento_cx_hosp.fcxh_qtde_hospede,'
      '    tb_fechamento_cx_hosp.fcxh_casal,'
      '    tb_fechamento_cx_hosp.fcxh_total_diaria,'
      '    tb_fechamento_cx_hosp.fcxh_total_produtos,'
      '    tb_fechamento_cx_hosp.fcxh_sub_total,'
      '    tb_fechamento_cx_hosp.fcxh_valor_total,'
      '    tb_fechamento_cx_hosp.fcxh_caixa,'
      '    tb_fechamento_cx_hosp.fcxh_dias,'
      '    tb_fechamento_cx_hosp.fcxh_fechamento_caixa,'
      '    tb_cliente.cli_rsocial_nome'
      'from tb_fechamento_cx_hosp'
      
        '   left outer join tb_cliente on (tb_fechamento_cx_hosp.fcxh_emp' +
        'resa = tb_cliente.cli_empresa) and (tb_fechamento_cx_hosp.fcxh_c' +
        'liente = tb_cliente.cli_id)'
      
        '   left outer join tb_usuario on (tb_fechamento_cx_hosp.fcxh_usu' +
        'ario = tb_usuario.usu_id)'
      'where'
      '   (tb_fechamento_cx_hosp.fcxh_empresa = :fcxh_empresa)'
      '  and'
      
        '   (tb_fechamento_cx_hosp.fcxh_fechamento_caixa = :fcxh_fechamen' +
        'to_caixa)'
      'order by tb_fechamento_cx_hosp.fcxh_dt_inicio,'
      '         tb_fechamento_cx_hosp.fcxh_status,'
      '         tb_fechamento_cx_hosp.fcxh_apartamento ')
    Left = 921
    Top = 144
    ParamData = <
      item
        Name = 'FCXH_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'FCXH_FECHAMENTO_CAIXA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryREL_LISTA_APTO_CXFCXH_EMPRESA: TIntegerField
      FieldName = 'FCXH_EMPRESA'
      Origin = 'FCXH_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_LISTA_APTO_CXFCXH_ID: TIntegerField
      FieldName = 'FCXH_ID'
      Origin = 'FCXH_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_LISTA_APTO_CXFCXH_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FCXH_STATUS'
      Origin = 'FCXH_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 10
    end
    object fdqryREL_LISTA_APTO_CXFCXH_DT_INICIO: TDateField
      FieldName = 'FCXH_DT_INICIO'
      Origin = 'FCXH_DT_INICIO'
    end
    object fdqryREL_LISTA_APTO_CXFCXH_DT_TERMINO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'FCXH_DT_TERMINO'
      Origin = 'FCXH_DT_TERMINO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_LISTA_APTO_CXFCXH_CLIENTE: TIntegerField
      FieldName = 'FCXH_CLIENTE'
      Origin = 'FCXH_CLIENTE'
    end
    object fdqryREL_LISTA_APTO_CXFCXH_APARTAMENTO: TIntegerField
      FieldName = 'FCXH_APARTAMENTO'
      Origin = 'FCXH_APARTAMENTO'
    end
    object fdqryREL_LISTA_APTO_CXFCXH_TIPO_APARTAMENTO: TIntegerField
      FieldName = 'FCXH_TIPO_APARTAMENTO'
      Origin = 'FCXH_TIPO_APARTAMENTO'
    end
    object fdqryREL_LISTA_APTO_CXFCXH_USUARIO: TIntegerField
      FieldName = 'FCXH_USUARIO'
      Origin = 'FCXH_USUARIO'
    end
    object fdqryREL_LISTA_APTO_CXFCXH_VALOR_DIARIA: TBCDField
      FieldName = 'FCXH_VALOR_DIARIA'
      Origin = 'FCXH_VALOR_DIARIA'
      Precision = 18
      Size = 2
    end
    object fdqryREL_LISTA_APTO_CXFCXH_QTDE_HOSPEDE: TIntegerField
      FieldName = 'FCXH_QTDE_HOSPEDE'
      Origin = 'FCXH_QTDE_HOSPEDE'
    end
    object fdqryREL_LISTA_APTO_CXFCXH_CASAL: TStringField
      FieldName = 'FCXH_CASAL'
      Origin = 'FCXH_CASAL'
      Size = 1
    end
    object fdqryREL_LISTA_APTO_CXFCXH_TOTAL_DIARIA: TBCDField
      FieldName = 'FCXH_TOTAL_DIARIA'
      Origin = 'FCXH_TOTAL_DIARIA'
      Precision = 18
      Size = 2
    end
    object fdqryREL_LISTA_APTO_CXFCXH_TOTAL_PRODUTOS: TBCDField
      FieldName = 'FCXH_TOTAL_PRODUTOS'
      Origin = 'FCXH_TOTAL_PRODUTOS'
      Precision = 18
      Size = 2
    end
    object fdqryREL_LISTA_APTO_CXFCXH_SUB_TOTAL: TBCDField
      FieldName = 'FCXH_SUB_TOTAL'
      Origin = 'FCXH_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryREL_LISTA_APTO_CXFCXH_VALOR_TOTAL: TBCDField
      FieldName = 'FCXH_VALOR_TOTAL'
      Origin = 'FCXH_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryREL_LISTA_APTO_CXFCXH_CAIXA: TIntegerField
      FieldName = 'FCXH_CAIXA'
      Origin = 'FCXH_CAIXA'
    end
    object fdqryREL_LISTA_APTO_CXFCXH_DIAS: TIntegerField
      FieldName = 'FCXH_DIAS'
      Origin = 'FCXH_DIAS'
    end
    object fdqryREL_LISTA_APTO_CXFCXH_FECHAMENTO_CAIXA: TIntegerField
      FieldName = 'FCXH_FECHAMENTO_CAIXA'
      Origin = 'FCXH_FECHAMENTO_CAIXA'
    end
    object fdqryREL_LISTA_APTO_CXCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsREL_LISTA_APTO_CX: TDataSource
    AutoEdit = False
    DataSet = fdqryREL_LISTA_APTO_CX
    Left = 921
    Top = 190
  end
  object fdqryLISTA_MOVIMENTO_HOSP: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCxFin
    SQL.Strings = (
      'select '
      '    tb_hospedagem.hos_empresa,'
      '    tb_hospedagem.hos_id,'
      '    case when tb_hospedagem.hos_status = '#39'O'#39' then '#39'OCUPADO'#39
      
        '                                                      else '#39'FINA' +
        'LIZADO'#39
      '    end as hos_status,'
      '    tb_hospedagem.hos_dt_inicio,'
      
        '    case when tb_hospedagem.hos_status = '#39'O'#39' then tb_hospedagem.' +
        'hos_dt_saida'
      
        '                                             else tb_hospedagem.' +
        'hos_dt_termino'
      '    end as hos_dt_termino,'
      '    tb_hospedagem.hos_cliente,'
      '    tb_hospedagem.hos_apartamento,'
      '    tb_hospedagem.hos_tipo_apartamento,'
      '    tb_hospedagem.hos_usuario,'
      '    tb_hospedagem.hos_valor_diaria,'
      '    tb_hospedagem.hos_qtde_hospede,'
      '    tb_hospedagem.hos_casal,'
      '    tb_hospedagem.hos_total_diaria,'
      '    tb_hospedagem.hos_total_produtos,'
      '    tb_hospedagem.hos_sub_total,'
      '    tb_hospedagem.hos_valor_total,'
      '    tb_hospedagem.hos_caixa,'
      '    tb_hospedagem.hos_dias,'
      '    tb_hospedagem.hos_fechamento,'
      '    tb_cliente.cli_rsocial_nome'
      'from tb_hospedagem'
      
        '   left outer join tb_cliente on (tb_hospedagem.hos_empresa = tb' +
        '_cliente.cli_empresa) and (tb_hospedagem.hos_cliente = tb_client' +
        'e.cli_id)'
      
        '   left outer join tb_usuario on (tb_hospedagem.hos_usuario = tb' +
        '_usuario.usu_id)'
      'where'
      '   (tb_hospedagem.hos_empresa = :hos_empresa)'
      '  and'
      '   (tb_hospedagem.hos_fechamento = :hos_fechamento)'
      'order by tb_hospedagem.hos_dt_inicio,'
      '         tb_hospedagem.hos_status,'
      '         tb_hospedagem.hos_apartamento')
    Left = 296
    Top = 291
    ParamData = <
      item
        Name = 'HOS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'HOS_FECHAMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_MOVIMENTO_HOSPHOS_EMPRESA: TIntegerField
      FieldName = 'HOS_EMPRESA'
      Origin = 'HOS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MOVIMENTO_HOSPHOS_ID: TIntegerField
      FieldName = 'HOS_ID'
      Origin = 'HOS_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MOVIMENTO_HOSPHOS_STATUS: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      FieldName = 'HOS_STATUS'
      Origin = 'HOS_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 10
    end
    object fdqryLISTA_MOVIMENTO_HOSPHOS_DT_INICIO: TDateField
      Alignment = taCenter
      FieldName = 'HOS_DT_INICIO'
      Origin = 'HOS_DT_INICIO'
    end
    object fdqryLISTA_MOVIMENTO_HOSPHOS_DT_TERMINO: TDateField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      FieldName = 'HOS_DT_TERMINO'
      Origin = 'HOS_DT_TERMINO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_MOVIMENTO_HOSPHOS_CLIENTE: TIntegerField
      FieldName = 'HOS_CLIENTE'
      Origin = 'HOS_CLIENTE'
    end
    object fdqryLISTA_MOVIMENTO_HOSPHOS_APARTAMENTO: TIntegerField
      FieldName = 'HOS_APARTAMENTO'
      Origin = 'HOS_APARTAMENTO'
    end
    object fdqryLISTA_MOVIMENTO_HOSPHOS_TIPO_APARTAMENTO: TIntegerField
      FieldName = 'HOS_TIPO_APARTAMENTO'
      Origin = 'HOS_TIPO_APARTAMENTO'
    end
    object fdqryLISTA_MOVIMENTO_HOSPHOS_USUARIO: TIntegerField
      FieldName = 'HOS_USUARIO'
      Origin = 'HOS_USUARIO'
    end
    object fdqryLISTA_MOVIMENTO_HOSPHOS_VALOR_DIARIA: TBCDField
      FieldName = 'HOS_VALOR_DIARIA'
      Origin = 'HOS_VALOR_DIARIA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_MOVIMENTO_HOSPHOS_QTDE_HOSPEDE: TIntegerField
      FieldName = 'HOS_QTDE_HOSPEDE'
      Origin = 'HOS_QTDE_HOSPEDE'
    end
    object fdqryLISTA_MOVIMENTO_HOSPHOS_CASAL: TStringField
      FieldName = 'HOS_CASAL'
      Origin = 'HOS_CASAL'
      Size = 1
    end
    object fdqryLISTA_MOVIMENTO_HOSPHOS_TOTAL_DIARIA: TBCDField
      FieldName = 'HOS_TOTAL_DIARIA'
      Origin = 'HOS_TOTAL_DIARIA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_MOVIMENTO_HOSPHOS_TOTAL_PRODUTOS: TBCDField
      FieldName = 'HOS_TOTAL_PRODUTOS'
      Origin = 'HOS_TOTAL_PRODUTOS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_MOVIMENTO_HOSPHOS_SUB_TOTAL: TBCDField
      FieldName = 'HOS_SUB_TOTAL'
      Origin = 'HOS_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_MOVIMENTO_HOSPHOS_VALOR_TOTAL: TBCDField
      FieldName = 'HOS_VALOR_TOTAL'
      Origin = 'HOS_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_MOVIMENTO_HOSPHOS_CAIXA: TIntegerField
      FieldName = 'HOS_CAIXA'
      Origin = 'HOS_CAIXA'
    end
    object fdqryLISTA_MOVIMENTO_HOSPHOS_DIAS: TIntegerField
      FieldName = 'HOS_DIAS'
      Origin = 'HOS_DIAS'
    end
    object fdqryLISTA_MOVIMENTO_HOSPHOS_FECHAMENTO: TIntegerField
      FieldName = 'HOS_FECHAMENTO'
      Origin = 'HOS_FECHAMENTO'
    end
    object fdqryLISTA_MOVIMENTO_HOSPCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsLISTA_MOVIMENTO_HOSP: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_MOVIMENTO_HOSP
    Left = 296
    Top = 342
  end
  object fdqryLISTA_REC_HOSP: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCxFin
    SQL.Strings = (
      'select'
      '    tb_recebimento.rec_empresa,'
      '    tb_recebimento.rec_origem,'
      '    tb_recebimento.rec_id_origem,'
      '    tb_recebimento.rec_valor,'
      '    tb_recebimento.rec_especie_moeda'
      'from tb_recebimento'
      
        '   left outer join tb_hospedagem on (tb_hospedagem.hos_empresa =' +
        ' tb_recebimento.rec_empresa) and (tb_hospedagem.hos_id = tb_rece' +
        'bimento.rec_id_origem) and (tb_recebimento.rec_origem = '#39'HOSPEDA' +
        'GEM'#39')'
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_hospedagem.hos_fechamento = :hos_fechamento)'
      '   )'
      '')
    Left = 921
    Top = 291
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'HOS_FECHAMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_REC_HOSPREC_EMPRESA: TIntegerField
      FieldName = 'REC_EMPRESA'
      Origin = 'REC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_REC_HOSPREC_ORIGEM: TStringField
      FieldName = 'REC_ORIGEM'
      Origin = 'REC_ORIGEM'
      Required = True
      Size = 30
    end
    object fdqryLISTA_REC_HOSPREC_ID_ORIGEM: TIntegerField
      FieldName = 'REC_ID_ORIGEM'
      Origin = 'REC_ID_ORIGEM'
    end
    object fdqryLISTA_REC_HOSPREC_VALOR: TBCDField
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_HOSPREC_ESPECIE_MOEDA: TStringField
      FieldName = 'REC_ESPECIE_MOEDA'
      Origin = 'REC_ESPECIE_MOEDA'
      Size = 2
    end
  end
  object dsLISTA_REC_HOSP: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_REC_HOSP
    Left = 921
    Top = 342
  end
  object fdqryTB_CX_PDV_CONFIG: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFechamentoCxFin
    SQL.Strings = (
      'select *'
      'from tb_fechamento_caixa_config'
      'where '
      '   ('
      '      (tb_fechamento_caixa_config.fcg_empresa = :fcg_empresa)'
      '   )')
    Left = 499
    Top = 291
    ParamData = <
      item
        Name = 'FCG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_CX_PDV_CONFIGFCG_EMPRESA: TIntegerField
      FieldName = 'FCG_EMPRESA'
      Origin = 'FCG_EMPRESA'
    end
    object fdqryTB_CX_PDV_CONFIGFCG_TIPO_IMPRESSAO: TStringField
      FieldName = 'FCG_TIPO_IMPRESSAO'
      Origin = 'FCG_TIPO_IMPRESSAO'
      Size = 1
    end
    object fdqryTB_CX_PDV_CONFIGFCG_ARQUIVO_IMPRESSAO: TStringField
      FieldName = 'FCG_ARQUIVO_IMPRESSAO'
      Origin = 'FCG_ARQUIVO_IMPRESSAO'
      Size = 255
    end
    object fdqryTB_CX_PDV_CONFIGFCG_MOSTRAR_PREVIEW: TStringField
      FieldName = 'FCG_MOSTRAR_PREVIEW'
      Origin = 'FCG_MOSTRAR_PREVIEW'
      Size = 1
    end
    object fdqryTB_CX_PDV_CONFIGFCG_MOSTRAR_IMP: TStringField
      FieldName = 'FCG_MOSTRAR_IMP'
      Origin = 'FCG_MOSTRAR_IMP'
      Size = 1
    end
    object fdqryTB_CX_PDV_CONFIGFCG_TIPO_CX: TStringField
      FieldName = 'FCG_TIPO_CX'
      Origin = 'FCG_TIPO_CX'
      Size = 1
    end
    object fdqryTB_CX_PDV_CONFIGFCG_MOVIMENTAR_CAIXA: TStringField
      FieldName = 'FCG_MOVIMENTAR_CAIXA'
      Origin = 'FCG_MOVIMENTAR_CAIXA'
      Size = 1
    end
    object fdqryTB_CX_PDV_CONFIGFCG_CX_PADRAO_SANGRIA: TIntegerField
      FieldName = 'FCG_CX_PADRAO_SANGRIA'
      Origin = 'FCG_CX_PADRAO_SANGRIA'
    end
    object fdqryTB_CX_PDV_CONFIGFCG_CX_PADRAO_SUPRIMENTO: TIntegerField
      FieldName = 'FCG_CX_PADRAO_SUPRIMENTO'
      Origin = 'FCG_CX_PADRAO_SUPRIMENTO'
    end
    object fdqryTB_CX_PDV_CONFIGFCG_INFORMAR_CX_SANGRIA: TStringField
      FieldName = 'FCG_INFORMAR_CX_SANGRIA'
      Origin = 'FCG_INFORMAR_CX_SANGRIA'
      Size = 1
    end
    object fdqryTB_CX_PDV_CONFIGFCG_INFORMAR_CX_SUPRIMENTO: TStringField
      FieldName = 'FCG_INFORMAR_CX_SUPRIMENTO'
      Origin = 'FCG_INFORMAR_CX_SUPRIMENTO'
      Size = 1
    end
  end
  object dsTB_CX_PDV_CONFIG: TDataSource
    DataSet = fdqryTB_CX_PDV_CONFIG
    Left = 499
    Top = 342
  end
end
