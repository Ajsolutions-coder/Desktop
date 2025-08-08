object DMDRE: TDMDRE
  OldCreateOrder = False
  Height = 363
  Width = 566
  object fdtrnsDRE: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 56
    Top = 24
  end
  object fdqryTB_DRE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDRE
    SQL.Strings = (
      'select '
      '    tb_dre.dre_empresa,'
      '    tb_dre.dre_id,'
      '    tb_dre.dre_status,'
      '    tb_dre.dre_descricao,'
      '    tb_dre.dre_dt_inicial,'
      '    tb_dre.dre_dt_final,'
      '    tb_dre.dre_valor_receita,'
      '    tb_dre.dre_valor_despesa,'
      '    tb_dre.dre_resultado,'
      '    tb_dre.dre_dt_lancamento,'
      '    tb_dre.dre_usuario,'
      '    tb_dre.dre_dt_emissao'
      'from tb_dre'
      'where'
      '  (tb_dre.dre_empresa = :dre_empresa)'
      'and'
      '  (tb_dre.dre_id = :dre_id)')
    Left = 176
    Top = 80
    ParamData = <
      item
        Name = 'DRE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DRE_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_DREDRE_EMPRESA: TIntegerField
      FieldName = 'DRE_EMPRESA'
      Origin = 'DRE_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_DREDRE_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'DRE_ID'
      Origin = 'DRE_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_DREDRE_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'DRE_STATUS'
      Origin = 'DRE_STATUS'
      Size = 1
    end
    object fdqryTB_DREDRE_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DRE_DESCRICAO'
      Origin = 'DRE_DESCRICAO'
      Size = 100
    end
    object fdqryTB_DREDRE_DT_INICIAL: TDateField
      DisplayLabel = 'Data Inicial'
      FieldName = 'DRE_DT_INICIAL'
      Origin = 'DRE_DT_INICIAL'
    end
    object fdqryTB_DREDRE_DT_FINAL: TDateField
      DisplayLabel = 'Data Final'
      FieldName = 'DRE_DT_FINAL'
      Origin = 'DRE_DT_FINAL'
    end
    object fdqryTB_DREDRE_VALOR_RECEITA: TBCDField
      DisplayLabel = 'Total Receita'
      FieldName = 'DRE_VALOR_RECEITA'
      Origin = 'DRE_VALOR_RECEITA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_DREDRE_VALOR_DESPESA: TBCDField
      DisplayLabel = 'Total Despesas'
      FieldName = 'DRE_VALOR_DESPESA'
      Origin = 'DRE_VALOR_DESPESA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_DREDRE_RESULTADO: TBCDField
      DisplayLabel = 'Resultado Per'#237'odo'
      FieldName = 'DRE_RESULTADO'
      Origin = 'DRE_RESULTADO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_DREDRE_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e Hora Lan'#231'amento'
      FieldName = 'DRE_DT_LANCAMENTO'
      Origin = 'DRE_DT_LANCAMENTO'
    end
    object fdqryTB_DREDRE_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'DRE_USUARIO'
      Origin = 'DRE_USUARIO'
    end
    object fdqryTB_DREDRE_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'DRE_DT_EMISSAO'
      Origin = 'DRE_DT_EMISSAO'
    end
  end
  object dsTB_DRE: TDataSource
    DataSet = fdqryTB_DRE
    Left = 176
    Top = 136
  end
  object dsLISTA_DRE: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_DRE
    Left = 56
    Top = 136
  end
  object fdqryLISTA_DRE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDRE
    SQL.Strings = (
      'select '
      '    tb_dre.dre_empresa,'
      '    tb_dre.dre_id,'
      '    tb_dre.dre_status,'
      '    tb_dre.dre_descricao,'
      '    tb_dre.dre_dt_inicial,'
      '    tb_dre.dre_dt_final,'
      '    tb_dre.dre_valor_receita,'
      '    tb_dre.dre_valor_despesa,'
      '    tb_dre.dre_resultado,'
      '    tb_dre.dre_dt_lancamento,'
      '    tb_dre.dre_usuario,'
      '    tb_dre.dre_dt_emissao'
      'from tb_dre'
      'where'
      '  (tb_dre.dre_empresa = :dre_empresa)')
    Left = 56
    Top = 80
    ParamData = <
      item
        Name = 'DRE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_DREDRE_EMPRESA: TIntegerField
      FieldName = 'DRE_EMPRESA'
      Origin = 'DRE_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_DREDRE_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'DRE_ID'
      Origin = 'DRE_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_DREDRE_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'DRE_STATUS'
      Origin = 'DRE_STATUS'
      Size = 1
    end
    object fdqryLISTA_DREDRE_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DRE_DESCRICAO'
      Origin = 'DRE_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_DREDRE_DT_INICIAL: TDateField
      DisplayLabel = 'Data Inicial'
      FieldName = 'DRE_DT_INICIAL'
      Origin = 'DRE_DT_INICIAL'
    end
    object fdqryLISTA_DREDRE_DT_FINAL: TDateField
      DisplayLabel = 'Data Final'
      FieldName = 'DRE_DT_FINAL'
      Origin = 'DRE_DT_FINAL'
    end
    object fdqryLISTA_DREDRE_VALOR_RECEITA: TBCDField
      DisplayLabel = 'Total Receita'
      FieldName = 'DRE_VALOR_RECEITA'
      Origin = 'DRE_VALOR_RECEITA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_DREDRE_VALOR_DESPESA: TBCDField
      DisplayLabel = 'Total Despesas'
      FieldName = 'DRE_VALOR_DESPESA'
      Origin = 'DRE_VALOR_DESPESA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_DREDRE_RESULTADO: TBCDField
      DisplayLabel = 'Resultado Per'#237'odo'
      FieldName = 'DRE_RESULTADO'
      Origin = 'DRE_RESULTADO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_DREDRE_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e Hora Lan'#231'amento'
      FieldName = 'DRE_DT_LANCAMENTO'
      Origin = 'DRE_DT_LANCAMENTO'
    end
    object fdqryLISTA_DREDRE_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'DRE_USUARIO'
      Origin = 'DRE_USUARIO'
    end
    object fdqryLISTA_DREDRE_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'DRE_DT_EMISSAO'
      Origin = 'DRE_DT_EMISSAO'
    end
  end
  object fdqryLISTA_DRE_CONTAS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDRE
    SQL.Strings = (
      'select '
      '    tb_plano_conta.plc_codigo,'
      '    tb_plano_conta.plc_descricao,'
      '    tb_dre_contas.drec_saldo_periodo,'
      '    tb_dre_contas.drec_saldo_total,'
      '    tb_dre_contas.drec_conta,'
      '    tb_plano_conta.plc_tipo_conta,'
      '    tb_plano_conta.plc_pai'
      'from tb_dre_contas'
      
        '   inner join tb_plano_conta on (tb_dre_contas.drec_empresa = tb' +
        '_plano_conta.plc_empresa) and (tb_dre_contas.drec_conta = tb_pla' +
        'no_conta.plc_id)'
      'where '
      '   ('
      '      (tb_dre_contas.drec_empresa = :drec_empresa)'
      '   and '
      '      (tb_dre_contas.drec_dre = :drec_dre)'
      '   )'
      'order by tb_plano_conta.plc_codigo')
    Left = 320
    Top = 80
    ParamData = <
      item
        Name = 'DREC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DREC_DRE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_DRE_CONTASPLC_CODIGO: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PLC_CODIGO'
      Origin = 'PLC_CODIGO'
      Size = 30
    end
    object fdqryLISTA_DRE_CONTASPLC_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PLC_DESCRICAO'
      Origin = 'PLC_DESCRICAO'
      Size = 80
    end
    object fdqryLISTA_DRE_CONTASDREC_SALDO_PERIODO: TBCDField
      DisplayLabel = 'Saldo Periodo'
      FieldName = 'DREC_SALDO_PERIODO'
      Origin = 'DREC_SALDO_PERIODO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_DRE_CONTASDREC_SALDO_TOTAL: TBCDField
      DisplayLabel = 'Saldo Total'
      FieldName = 'DREC_SALDO_TOTAL'
      Origin = 'DREC_SALDO_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_DRE_CONTASDREC_CONTA: TIntegerField
      DisplayLabel = 'Conta'
      FieldName = 'DREC_CONTA'
      Origin = 'DREC_CONTA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_DRE_CONTASPLC_TIPO_CONTA: TStringField
      DisplayLabel = 'Tipo Conta'
      FieldName = 'PLC_TIPO_CONTA'
      Origin = 'PLC_TIPO_CONTA'
      Size = 1
    end
    object fdqryLISTA_DRE_CONTASPLC_PAI: TStringField
      DisplayLabel = 'Pai'
      FieldName = 'PLC_PAI'
      Origin = 'PLC_PAI'
      Size = 30
    end
  end
  object dsLISTA_DRE_CONTAS: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_DRE_CONTAS
    Left = 320
    Top = 137
  end
end
