object DMCFOP: TDMCFOP
  OldCreateOrder = False
  Height = 273
  Width = 624
  object fdtrnsCFOP: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 48
    Top = 24
  end
  object fdqryLISTA_CFOP: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCFOP
    SQL.Strings = (
      'select '
      '    tb_cfop.cfop_codigo,'
      '    tb_cfop.cfop_descricao,'
      '    tb_cfop.cfop_entrada_saida,'
      '    tb_cfop.cfop_grupo,'
      '    tb_cfop_grupo.cfopg_descricao'
      'from tb_cfop'
      
        '   left outer join tb_cfop_grupo on (tb_cfop.cfop_grupo = tb_cfo' +
        'p_grupo.cfopg_id)'
      'order by tb_cfop.cfop_codigo')
    Left = 80
    Top = 104
    object fdqryLISTA_CFOPCFOP_CODIGO: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CFOP_CODIGO'
      Origin = 'CFOP_CODIGO'
      Size = 4
    end
    object fdqryLISTA_CFOPCFOP_ENTRADA_SAIDA: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'CFOP_ENTRADA_SAIDA'
      Origin = 'CFOP_ENTRADA_SAIDA'
      Size = 1
    end
    object fdqryLISTA_CFOPCFOP_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'CFOP_DESCRICAO'
      Origin = 'CFOP_DESCRICAO'
      Size = 500
    end
    object fdqryLISTA_CFOPCFOP_GRUPO: TIntegerField
      DisplayLabel = 'Grupo'
      FieldName = 'CFOP_GRUPO'
      Origin = 'CFOP_GRUPO'
    end
    object fdqryLISTA_CFOPCFOPG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Grupo'
      FieldName = 'CFOPG_DESCRICAO'
      Origin = 'CFOPG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object fdqryTB_CFOP: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCFOP
    SQL.Strings = (
      'select '
      '    tb_cfop.cfop_codigo,'
      '    tb_cfop.cfop_descricao,'
      '    tb_cfop.cfop_grupo,'
      '    tb_cfop.cfop_entrada_saida'
      'from tb_cfop'
      '  where'
      '     (tb_cfop.cfop_codigo = :cfop_codigo)'
      '  order by tb_cfop.cfop_codigo ')
    Left = 208
    Top = 104
    ParamData = <
      item
        Name = 'CFOP_CODIGO'
        DataType = ftString
        ParamType = ptInput
        Size = 4
        Value = Null
      end>
    object fdqryTB_CFOPCFOP_CODIGO: TStringField
      FieldName = 'CFOP_CODIGO'
      Origin = 'CFOP_CODIGO'
      Size = 4
    end
    object fdqryTB_CFOPCFOP_DESCRICAO: TStringField
      FieldName = 'CFOP_DESCRICAO'
      Origin = 'CFOP_DESCRICAO'
      Size = 500
    end
    object fdqryTB_CFOPCFOP_ENTRADA_SAIDA: TStringField
      FieldName = 'CFOP_ENTRADA_SAIDA'
      Origin = 'CFOP_ENTRADA_SAIDA'
      Size = 1
    end
    object fdqryTB_CFOPCFOP_GRUPO: TIntegerField
      DisplayLabel = 'Grupo'
      FieldName = 'CFOP_GRUPO'
      Origin = 'CFOP_GRUPO'
    end
  end
  object fdqryPESQUISA_CFOP: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCFOP
    SQL.Strings = (
      'select '
      '    tb_cfop.cfop_codigo,'
      '    tb_cfop.cfop_descricao,'
      '    case tb_cfop.cfop_entrada_saida when '#39'E'#39' then '#39'ENTRADA'#39
      '                                    when '#39'S'#39' then '#39'SA'#205'DA'#39
      '                                    end as cfop_entrada_saida'
      'from tb_cfop'
      'where'
      '    (tb_cfop.cfop_entrada_saida = :cfop_entrada_saida)'
      'order by tb_cfop.cfop_codigo')
    Left = 328
    Top = 104
    ParamData = <
      item
        Name = 'CFOP_ENTRADA_SAIDA'
        DataType = ftString
        ParamType = ptInput
        Size = 1
        Value = Null
      end>
    object fdqryPESQUISA_CFOPCFOP_CODIGO: TStringField
      DisplayLabel = 'CFOP'
      DisplayWidth = 10
      FieldName = 'CFOP_CODIGO'
      Origin = 'CFOP_CODIGO'
      Size = 4
    end
    object fdqryPESQUISA_CFOPCFOP_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      DisplayWidth = 70
      FieldName = 'CFOP_DESCRICAO'
      Origin = 'CFOP_DESCRICAO'
      Size = 500
    end
    object fdqryPESQUISA_CFOPCFOP_ENTRADA_SAIDA: TStringField
      DisplayLabel = 'Tipo'
      DisplayWidth = 10
      FieldName = 'CFOP_ENTRADA_SAIDA'
      Origin = 'CFOP_ENTRADA_SAIDA'
      Size = 8
    end
  end
  object dsLISTA_CFOP: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CFOP
    Left = 80
    Top = 176
  end
  object dsTB_CFOP: TDataSource
    DataSet = fdqryTB_CFOP
    Left = 208
    Top = 176
  end
  object dsPESQUISA_CFOP: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_CFOP
    Left = 336
    Top = 168
  end
  object dsLISTA_PESQUISA_CFOP: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PESQUISA_CFOP
    Left = 474
    Top = 167
  end
  object fdqryLISTA_PESQUISA_CFOP: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCFOP
    SQL.Strings = (
      'select '
      '    tb_cfop.cfop_codigo,'
      '    tb_cfop.cfop_descricao,'
      '    case tb_cfop.cfop_entrada_saida when '#39'E'#39' then '#39'ENTRADA'#39
      '                                    when '#39'S'#39' then '#39'SA'#205'DA'#39
      '                                    end as cfop_entrada_saida'
      'from tb_cfop'
      'order by tb_cfop.cfop_codigo')
    Left = 466
    Top = 103
    object fdqryLISTA_PESQUISA_CFOPCFOP_CODIGO: TStringField
      DisplayLabel = 'CFOP'
      DisplayWidth = 10
      FieldName = 'CFOP_CODIGO'
      Origin = 'CFOP_CODIGO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 4
    end
    object fdqryLISTA_PESQUISA_CFOPCFOP_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      DisplayWidth = 70
      FieldName = 'CFOP_DESCRICAO'
      Origin = 'CFOP_DESCRICAO'
      Size = 500
    end
    object fdqryLISTA_PESQUISA_CFOPCFOP_ENTRADA_SAIDA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo'
      DisplayWidth = 10
      FieldName = 'CFOP_ENTRADA_SAIDA'
      Origin = 'CFOP_ENTRADA_SAIDA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 7
    end
  end
end
