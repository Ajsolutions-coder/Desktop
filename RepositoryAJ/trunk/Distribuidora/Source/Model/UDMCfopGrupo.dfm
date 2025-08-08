object DMCfopGrupo: TDMCfopGrupo
  OldCreateOrder = False
  Height = 284
  Width = 572
  object fdtrnsCFOPGrupo: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 88
    Top = 48
  end
  object fdqryTB_CFOP_GRUPO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCFOPGrupo
    SQL.Strings = (
      'select '
      '    tb_cfop_grupo.cfopg_id,'
      '    tb_cfop_grupo.cfopg_entrada_saida,'
      '    tb_cfop_grupo.cfopg_descricao'
      'from tb_cfop_grupo'
      'where '
      '   ('
      '      (tb_cfop_grupo.cfopg_id = :cfopg_id)'
      '   )')
    Left = 96
    Top = 128
    ParamData = <
      item
        Name = 'CFOPG_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_CFOP_GRUPOCFOPG_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CFOPG_ID'
      Origin = 'CFOPG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CFOP_GRUPOCFOPG_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'CFOPG_DESCRICAO'
      Origin = 'CFOPG_DESCRICAO'
      Size = 100
    end
    object fdqryTB_CFOP_GRUPOCFOPG_ENTRADA_SAIDA: TStringField
      DisplayLabel = 'Entrada / Sa'#237'da'
      FieldName = 'CFOPG_ENTRADA_SAIDA'
      Origin = 'CFOPG_ENTRADA_SAIDA'
      Size = 1
    end
  end
  object dsTB_CFOP_GRUPO: TDataSource
    DataSet = fdqryTB_CFOP_GRUPO
    Left = 96
    Top = 192
  end
  object fdqryPESQUISA_CFOP_GRUPO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCFOPGrupo
    SQL.Strings = (
      'select '
      '    tb_cfop_grupo.cfopg_id,'
      '    tb_cfop_grupo.cfopg_entrada_saida,'
      '    tb_cfop_grupo.cfopg_descricao'
      'from tb_cfop_grupo'
      'where '
      '   ('
      '      (tb_cfop_grupo.cfopg_entrada_saida = :cfopg_entrada_saida)'
      '   )'
      'order by tb_cfop_grupo.cfopg_id')
    Left = 256
    Top = 128
    ParamData = <
      item
        Name = 'CFOPG_ENTRADA_SAIDA'
        DataType = ftString
        ParamType = ptInput
        Size = 1
        Value = 'E'
      end>
    object fdqryPESQUISA_CFOP_GRUPOCFOPG_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      DisplayWidth = 15
      FieldName = 'CFOPG_ID'
      Origin = 'CFOPG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_CFOP_GRUPOCFOPG_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      DisplayWidth = 60
      FieldName = 'CFOPG_DESCRICAO'
      Origin = 'CFOPG_DESCRICAO'
      Size = 100
    end
  end
end
