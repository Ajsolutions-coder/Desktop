object DMClienteRede: TDMClienteRede
  OldCreateOrder = False
  Height = 364
  Width = 663
  object fdtrnsClienteRede: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 88
    Top = 40
  end
  object fdqryLISTA_CLIENTE_REDE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsClienteRede
    SQL.Strings = (
      'select '
      '    tb_cliente_rede.clir_empresa,'
      '    tb_cliente_rede.clir_id,'
      '    tb_cliente_rede.clir_descricao'
      'from tb_cliente_rede'
      'where '
      '   ('
      '      (tb_cliente_rede.clir_empresa = :clir_empresa)'
      '   )'
      'order by tb_cliente_rede.clir_id desc')
    Left = 88
    Top = 128
    ParamData = <
      item
        Name = 'CLIR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_CLIENTE_REDECLIR_ID: TIntegerField
      Alignment = taCenter
      FieldName = 'CLIR_ID'
      Origin = 'CLIR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CLIENTE_REDECLIR_DESCRICAO: TStringField
      FieldName = 'CLIR_DESCRICAO'
      Origin = 'CLIR_DESCRICAO'
      Size = 100
    end
  end
  object fdqryTB_CLIENTE_REDE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsClienteRede
    SQL.Strings = (
      'select '
      '    tb_cliente_rede.clir_empresa,'
      '    tb_cliente_rede.clir_id,'
      '    tb_cliente_rede.clir_descricao'
      'from tb_cliente_rede'
      'where '
      '   ('
      '      (tb_cliente_rede.clir_empresa = :clir_empresa)'
      '   and'
      '      (tb_cliente_rede.clir_id = :clir_id)'
      '   )')
    Left = 272
    Top = 128
    ParamData = <
      item
        Name = 'CLIR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CLIR_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_CLIENTE_REDECLIR_EMPRESA: TIntegerField
      FieldName = 'CLIR_EMPRESA'
      Origin = 'CLIR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CLIENTE_REDECLIR_ID: TIntegerField
      FieldName = 'CLIR_ID'
      Origin = 'CLIR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CLIENTE_REDECLIR_DESCRICAO: TStringField
      FieldName = 'CLIR_DESCRICAO'
      Origin = 'CLIR_DESCRICAO'
      Size = 100
    end
  end
  object dsLISTA_CLIENTE_REDE: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CLIENTE_REDE
    Left = 88
    Top = 200
  end
  object dsTB_CLIENTE_REDE: TDataSource
    DataSet = fdqryTB_CLIENTE_REDE
    Left = 272
    Top = 200
  end
  object fdqryPESQUISA_REDE_CLIENTE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsClienteRede
    SQL.Strings = (
      'select '
      '    tb_cliente_rede.clir_empresa,'
      '    tb_cliente_rede.clir_id,'
      '    tb_cliente_rede.clir_descricao'
      'from tb_cliente_rede'
      'where '
      '   ('
      '      (tb_cliente_rede.clir_empresa = :clir_empresa)'
      '   )'
      'order by tb_cliente_rede.clir_id desc')
    Left = 491
    Top = 130
    ParamData = <
      item
        Name = 'CLIR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_REDE_CLIENTECLIR_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CLIR_ID'
      Origin = 'CLIR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_REDE_CLIENTECLIR_DESCRICAO: TStringField
      DisplayLabel = 'Nome'
      DisplayWidth = 80
      FieldName = 'CLIR_DESCRICAO'
      Origin = 'CLIR_DESCRICAO'
      Size = 100
    end
  end
  object dsPESQUISA_REDE_CLIENTE: TDataSource
    DataSet = fdqryPESQUISA_REDE_CLIENTE
    Left = 492
    Top = 200
  end
end
