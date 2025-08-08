object DMBanco: TDMBanco
  OldCreateOrder = False
  Height = 293
  Width = 589
  object fdtrnsBanco: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 56
    Top = 24
  end
  object fdqryLISTA_BANCO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBanco
    SQL.Strings = (
      'select '
      '    tb_banco.bco_codigo_banco,'
      '    tb_banco.bco_nome_banco,'
      '    tb_banco.bco_nome_instituicao,'
      '    tb_banco.bco_site'
      'from tb_banco'
      'order by tb_banco.bco_codigo_banco')
    Left = 64
    Top = 120
    object fdqryLISTA_BANCOBCO_CODIGO_BANCO: TStringField
      DisplayLabel = 'C'#243'digo Banco'
      DisplayWidth = 13
      FieldName = 'BCO_CODIGO_BANCO'
      Origin = 'BCO_CODIGO_BANCO'
      Size = 10
    end
    object fdqryLISTA_BANCOBCO_NOME_BANCO: TStringField
      DisplayLabel = 'Nome'
      DisplayWidth = 40
      FieldName = 'BCO_NOME_BANCO'
      Origin = 'BCO_NOME_BANCO'
      Size = 80
    end
    object fdqryLISTA_BANCOBCO_NOME_INSTITUICAO: TStringField
      DisplayLabel = 'Nome Institui'#231#227'o'
      DisplayWidth = 40
      FieldName = 'BCO_NOME_INSTITUICAO'
      Origin = 'BCO_NOME_INSTITUICAO'
      Size = 80
    end
  end
  object fdqryTB_BANCO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBanco
    SQL.Strings = (
      'select '
      '    tb_banco.bco_codigo_banco,'
      '    tb_banco.bco_nome_banco,'
      '    tb_banco.bco_nome_instituicao,'
      '    tb_banco.bco_site'
      'from tb_banco'
      '    where (tb_banco.bco_codigo_banco = :bco_codigo_banco)')
    Left = 184
    Top = 120
    ParamData = <
      item
        Name = 'BCO_CODIGO_BANCO'
        DataType = ftString
        ParamType = ptInput
        Size = 10
        Value = Null
      end>
    object fdqryTB_BANCOBCO_CODIGO_BANCO: TStringField
      FieldName = 'BCO_CODIGO_BANCO'
      Origin = 'BCO_CODIGO_BANCO'
      Required = True
      Size = 10
    end
    object fdqryTB_BANCOBCO_NOME_BANCO: TStringField
      FieldName = 'BCO_NOME_BANCO'
      Origin = 'BCO_NOME_BANCO'
      Size = 80
    end
    object fdqryTB_BANCOBCO_NOME_INSTITUICAO: TStringField
      FieldName = 'BCO_NOME_INSTITUICAO'
      Origin = 'BCO_NOME_INSTITUICAO'
      Size = 80
    end
    object fdqryTB_BANCOBCO_SITE: TStringField
      FieldName = 'BCO_SITE'
      Origin = 'BCO_SITE'
      Size = 80
    end
  end
  object dsLISTA_BANCO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_BANCO
    Left = 72
    Top = 176
  end
  object dsTB_BANCO: TDataSource
    DataSet = fdqryTB_BANCO
    Left = 184
    Top = 176
  end
  object fdqryPESQUISA_BANCO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBanco
    SQL.Strings = (
      'select '
      '    tb_banco.bco_codigo_banco,'
      '    tb_banco.bco_nome_banco,'
      '    tb_banco.bco_nome_instituicao,'
      '    tb_banco.bco_site'
      'from tb_banco'
      'order by tb_banco.bco_codigo_banco')
    Left = 312
    Top = 120
    object fdqryPESQUISA_BANCOBCO_CODIGO_BANCO: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'BCO_CODIGO_BANCO'
      Origin = 'BCO_CODIGO_BANCO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 10
    end
    object fdqryPESQUISA_BANCOBCO_NOME_BANCO: TStringField
      DisplayLabel = 'Nome Banco'
      DisplayWidth = 40
      FieldName = 'BCO_NOME_BANCO'
      Origin = 'BCO_NOME_BANCO'
      Size = 80
    end
    object fdqryPESQUISA_BANCOBCO_NOME_INSTITUICAO: TStringField
      DisplayLabel = 'Institui'#231#227'o'
      DisplayWidth = 40
      FieldName = 'BCO_NOME_INSTITUICAO'
      Origin = 'BCO_NOME_INSTITUICAO'
      Size = 80
    end
  end
end
