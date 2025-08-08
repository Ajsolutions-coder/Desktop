object DMClienteBairro: TDMClienteBairro
  OldCreateOrder = False
  Height = 392
  Width = 723
  object fdtrnsClienteBairro: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 88
    Top = 40
  end
  object fdqryLISTA_CLIENTE_BAIRRO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsClienteBairro
    SQL.Strings = (
      'select '
      '    tb_cliente.cli_empresa,'
      '    tb_cliente.cli_id,'
      '    tb_cliente.cli_bairro'
      'from tb_cliente'
      'where '
      '   ('
      '      (tb_cliente.cli_bairro = :clib_bairro)'
      '   )'
      'order by tb_cliente.cli_bairro desc'
      '')
    Left = 88
    Top = 128
    ParamData = <
      item
        Name = 'CLIB_BAIRRO'
        DataType = ftString
        ParamType = ptInput
        Size = 50
        Value = Null
      end>
    object fdqryLISTA_CLIENTE_BAIRROCLI_EMPRESA: TIntegerField
      FieldName = 'CLI_EMPRESA'
      Origin = 'CLI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CLIENTE_BAIRROCLI_ID: TIntegerField
      FieldName = 'CLI_ID'
      Origin = 'CLI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CLIENTE_BAIRROCLI_BAIRRO: TStringField
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      Size = 50
    end
  end
  object fdqryTB_CLIENTE_BAIRRO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsClienteBairro
    SQL.Strings = (
      'select '
      '    tb_cliente.cli_empresa,'
      '    tb_cliente.cli_bairro'
      ''
      'from tb_cliente'
      ''
      'where '
      '   ('
      '      (tb_cliente.cli_empresa = :cli_empresa)'
      '   and'
      '      (tb_cliente.cli_bairro = :cli_bairro)'
      '   )')
    Left = 272
    Top = 128
    ParamData = <
      item
        Name = 'CLI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CLI_BAIRRO'
        DataType = ftString
        ParamType = ptInput
        Size = 50
      end>
    object fdqryTB_CLIENTE_BAIRROCLI_EMPRESA: TIntegerField
      FieldName = 'CLI_EMPRESA'
      Origin = 'CLI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CLIENTE_BAIRROCLI_BAIRRO: TStringField
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      Size = 50
    end
  end
  object dsLISTA_CLIENTE_BAIRRO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CLIENTE_BAIRRO
    Left = 88
    Top = 200
  end
  object dsTB_CLIENTE_BAIRRO: TDataSource
    DataSet = fdqryTB_CLIENTE_BAIRRO
    Left = 272
    Top = 200
  end
  object fdqryPESQUISA_BAIRRO_CLIENTE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsClienteBairro
    SQL.Strings = (
      'select '
      '    tb_cliente_grupo.clig_empresa,'
      '    tb_cliente_grupo.clig_id,'
      '    tb_cliente_grupo.clig_descricao'
      'from tb_cliente_grupo'
      'where '
      '   ('
      '      (tb_cliente_grupo.clig_empresa = :clig_empresa)'
      '   )'
      'order by tb_cliente_grupo.clig_id desc')
    Left = 448
    Top = 128
    ParamData = <
      item
        Name = 'CLIG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_BAIRRO_CLIENTECLIG_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      DisplayWidth = 20
      FieldName = 'CLIG_ID'
      Origin = 'CLIG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_BAIRRO_CLIENTECLIG_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      DisplayWidth = 80
      FieldName = 'CLIG_DESCRICAO'
      Origin = 'CLIG_DESCRICAO'
      Size = 100
    end
  end
end
