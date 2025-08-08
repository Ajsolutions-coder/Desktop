object DMClienteGrupo: TDMClienteGrupo
  OldCreateOrder = False
  Height = 501
  Width = 844
  object fdtrnsClienteGrupo: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 88
    Top = 40
  end
  object fdqryLISTA_CLIENTE_GRUPO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsClienteGrupo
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
    Left = 88
    Top = 128
    ParamData = <
      item
        Name = 'CLIG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_CLIENTE_GRUPOCLIG_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CLIG_ID'
      Origin = 'CLIG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CLIENTE_GRUPOCLIG_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'CLIG_DESCRICAO'
      Origin = 'CLIG_DESCRICAO'
      Size = 100
    end
  end
  object fdqryTB_CLIENTE_GRUPO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsClienteGrupo
    SQL.Strings = (
      'select '
      '    tb_cliente_grupo.clig_empresa,'
      '    tb_cliente_grupo.clig_id,'
      '    tb_cliente_grupo.clig_descricao'
      'from tb_cliente_grupo'
      'where '
      '   ('
      '      (tb_cliente_grupo.clig_empresa = :clig_empresa)'
      '   and'
      '      (tb_cliente_grupo.clig_id = :clig_id)'
      '   )')
    Left = 272
    Top = 128
    ParamData = <
      item
        Name = 'CLIG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CLIG_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_CLIENTE_GRUPOCLIG_EMPRESA: TIntegerField
      FieldName = 'CLIG_EMPRESA'
      Origin = 'CLIG_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CLIENTE_GRUPOCLIG_ID: TIntegerField
      FieldName = 'CLIG_ID'
      Origin = 'CLIG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CLIENTE_GRUPOCLIG_DESCRICAO: TStringField
      FieldName = 'CLIG_DESCRICAO'
      Origin = 'CLIG_DESCRICAO'
      Size = 100
    end
  end
  object dsLISTA_CLIENTE_GRUPO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CLIENTE_GRUPO
    Left = 88
    Top = 200
  end
  object dsTB_CLIENTE_GRUPO: TDataSource
    DataSet = fdqryTB_CLIENTE_GRUPO
    Left = 272
    Top = 200
  end
  object fdqryPESQUISA_GRUPO_CLIENTE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsClienteGrupo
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
    Top = 136
    ParamData = <
      item
        Name = 'CLIG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_GRUPO_CLIENTECLIG_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      DisplayWidth = 20
      FieldName = 'CLIG_ID'
      Origin = 'CLIG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_GRUPO_CLIENTECLIG_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      DisplayWidth = 80
      FieldName = 'CLIG_DESCRICAO'
      Origin = 'CLIG_DESCRICAO'
      Size = 100
    end
  end
end
