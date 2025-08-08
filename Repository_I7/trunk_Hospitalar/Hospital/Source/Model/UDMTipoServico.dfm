object DMTipoServico: TDMTipoServico
  OldCreateOrder = False
  Height = 303
  Width = 624
  object fdtrnsTipoServico: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 32
  end
  object fdqryLISTA_TIPO_SERVICO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsTipoServico
    SQL.Strings = (
      'select '
      '    tb_tipo_servico.tps_empresa,'
      '    tb_tipo_servico.tps_id,'
      '    tb_tipo_servico.tps_descricao'
      'from tb_tipo_servico'
      'where '
      '   ('
      '      (tb_tipo_servico.tps_empresa = :tps_empresa)'
      '   )'
      'order by tb_tipo_servico.tps_descricao')
    Left = 80
    Top = 104
    ParamData = <
      item
        Name = 'TPS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_TIPO_SERVICOTPS_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'TPS_EMPRESA'
      Origin = 'TPS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_TIPO_SERVICOTPS_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'TPS_ID'
      Origin = 'TPS_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_TIPO_SERVICOTPS_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'TPS_DESCRICAO'
      Origin = 'TPS_DESCRICAO'
      Size = 100
    end
  end
  object fdqryTB_TIPO_SERVICO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsTipoServico
    SQL.Strings = (
      'select '
      '    tb_tipo_servico.tps_empresa,'
      '    tb_tipo_servico.tps_id,'
      '    tb_tipo_servico.tps_descricao'
      'from tb_tipo_servico'
      'where '
      '   ('
      '      (tb_tipo_servico.tps_empresa = :tps_empresa)'
      '   and '
      '      (tb_tipo_servico.tps_id = :tps_id)'
      '   )'
      'order by tb_tipo_servico.tps_id desc')
    Left = 224
    Top = 104
    ParamData = <
      item
        Name = 'TPS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TPS_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_TIPO_SERVICOTPS_EMPRESA: TIntegerField
      FieldName = 'TPS_EMPRESA'
      Origin = 'TPS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_TIPO_SERVICOTPS_ID: TIntegerField
      FieldName = 'TPS_ID'
      Origin = 'TPS_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_TIPO_SERVICOTPS_DESCRICAO: TStringField
      FieldName = 'TPS_DESCRICAO'
      Origin = 'TPS_DESCRICAO'
      Size = 100
    end
  end
  object dsLISTA_TIPO_SERVICO: TDataSource
    DataSet = fdqryLISTA_TIPO_SERVICO
    Left = 80
    Top = 168
  end
  object dsTB_TIPO_SERVICO: TDataSource
    DataSet = fdqryTB_TIPO_SERVICO
    Left = 224
    Top = 168
  end
  object fdqryPESQUISA_TIPO_SERVICO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsTipoServico
    SQL.Strings = (
      'select '
      '    tb_tipo_servico.tps_empresa,'
      '    tb_tipo_servico.tps_id,'
      '    tb_tipo_servico.tps_descricao'
      'from tb_tipo_servico'
      'where '
      '   ('
      '      (tb_tipo_servico.tps_empresa = :tps_empresa)'
      '   )'
      'order by tb_tipo_servico.tps_descricao')
    Left = 392
    Top = 112
    ParamData = <
      item
        Name = 'TPS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_TIPO_SERVICOTPS_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'TPS_ID'
      Origin = 'TPS_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_TIPO_SERVICOTPS_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'TPS_DESCRICAO'
      Origin = 'TPS_DESCRICAO'
      Size = 100
    end
    object fdqryPESQUISA_TIPO_SERVICOTPS_EMPRESA: TIntegerField
      FieldName = 'TPS_EMPRESA'
      Origin = 'TPS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
  end
end
