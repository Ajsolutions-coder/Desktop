object DMDevolucaoMotivo: TDMDevolucaoMotivo
  OldCreateOrder = False
  Height = 250
  Width = 671
  object fdtrnsDevolucaoMotivo: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 96
    Top = 24
  end
  object fdqryTB_DEVOLUCAO_MOTIVO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDevolucaoMotivo
    SQL.Strings = (
      'select '
      '    tb_devolucao_motivo.devm_empresa,'
      '    tb_devolucao_motivo.devm_id,'
      '    tb_devolucao_motivo.devm_descricao,'
      '    tb_devolucao_motivo.devm_plano_conta'
      'from tb_devolucao_motivo'
      'where '
      '   ('
      '      (tb_devolucao_motivo.devm_empresa = :devm_empresa)'
      '   and '
      '      (tb_devolucao_motivo.devm_id = :devm_id)'
      '   )')
    Left = 287
    Top = 80
    ParamData = <
      item
        Name = 'DEVM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DEVM_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_DEVOLUCAO_MOTIVODEVM_EMPRESA: TIntegerField
      FieldName = 'DEVM_EMPRESA'
      Origin = 'DEVM_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_DEVOLUCAO_MOTIVODEVM_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'DEVM_ID'
      Origin = 'DEVM_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_DEVOLUCAO_MOTIVODEVM_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DEVM_DESCRICAO'
      Origin = 'DEVM_DESCRICAO'
      Size = 100
    end
    object fdqryTB_DEVOLUCAO_MOTIVODEVM_PLANO_CONTA: TIntegerField
      DisplayLabel = 'Plano de Contas'
      FieldName = 'DEVM_PLANO_CONTA'
      Origin = 'DEVM_PLANO_CONTA'
    end
  end
  object dsTB_DEVOLUCAO_MOTIVO: TDataSource
    DataSet = fdqryTB_DEVOLUCAO_MOTIVO
    Left = 287
    Top = 136
  end
  object fdqryPESQUISA_MOTIVO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDevolucaoMotivo
    SQL.Strings = (
      'select '
      '    tb_devolucao_motivo.devm_empresa,'
      '    tb_devolucao_motivo.devm_id,'
      '    tb_devolucao_motivo.devm_descricao'
      'from tb_devolucao_motivo'
      'where '
      '   ('
      '      (tb_devolucao_motivo.devm_empresa = :devm_empresa)'
      '   )'
      'order by tb_devolucao_motivo.devm_descricao')
    Left = 464
    Top = 80
    ParamData = <
      item
        Name = 'DEVM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_MOTIVODEVM_EMPRESA: TIntegerField
      FieldName = 'DEVM_EMPRESA'
      Origin = 'DEVM_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
    object fdqryPESQUISA_MOTIVODEVM_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'DEVM_ID'
      Origin = 'DEVM_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_MOTIVODEVM_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      DisplayWidth = 150
      FieldName = 'DEVM_DESCRICAO'
      Origin = 'DEVM_DESCRICAO'
      Size = 100
    end
  end
  object fdqryLISTA_DEVOLUCAO_MOTIVO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDevolucaoMotivo
    SQL.Strings = (
      'select '
      '    tb_devolucao_motivo.devm_id,'
      '    tb_devolucao_motivo.devm_descricao,'
      '    tb_plano_conta.plc_codigo'
      'from tb_devolucao_motivo'
      
        '   left outer join tb_plano_conta on (tb_devolucao_motivo.devm_e' +
        'mpresa = tb_plano_conta.plc_empresa) and (tb_devolucao_motivo.de' +
        'vm_plano_conta = tb_plano_conta.plc_id)'
      'where '
      '   ('
      '      (tb_devolucao_motivo.devm_empresa = :devm_empresa)'
      '   )'
      'order by tb_devolucao_motivo.devm_descricao')
    Left = 103
    Top = 80
    ParamData = <
      item
        Name = 'DEVM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_DEVOLUCAO_MOTIVODEVM_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'DEVM_ID'
      Origin = 'DEVM_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_DEVOLUCAO_MOTIVODEVM_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DEVM_DESCRICAO'
      Origin = 'DEVM_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_DEVOLUCAO_MOTIVOPLC_CODIGO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Plano de Contas'
      FieldName = 'PLC_CODIGO'
      Origin = 'PLC_CODIGO'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
  end
  object dsLISTA_DEVOLUCAO_MOTIVO: TDataSource
    DataSet = fdqryLISTA_DEVOLUCAO_MOTIVO
    Left = 103
    Top = 136
  end
end
