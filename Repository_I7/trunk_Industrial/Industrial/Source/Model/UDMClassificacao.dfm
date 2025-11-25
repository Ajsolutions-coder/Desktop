object DMClassificacao: TDMClassificacao
  OldCreateOrder = False
  Height = 285
  Width = 621
  object fdtrnsClassificacao: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 56
    Top = 40
  end
  object fdqryTB_CLASSIFICACAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsClassificacao
    SQL.Strings = (
      'select '
      '    tb_classificacao.cla_id,'
      '    tb_classificacao.cla_empresa,'
      '    tb_classificacao.cla_descricao'
      'from tb_classificacao'
      'where '
      '   ('
      '      (tb_classificacao.cla_id = :cla_id)'
      '   )')
    Left = 120
    Top = 112
    ParamData = <
      item
        Name = 'CLA_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_CLASSIFICACAOCLA_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CLA_ID'
      Origin = 'CLA_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CLASSIFICACAOCLA_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'CLA_EMPRESA'
      Origin = 'CLA_EMPRESA'
    end
    object fdqryTB_CLASSIFICACAOCLA_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'CLA_DESCRICAO'
      Origin = 'CLA_DESCRICAO'
      Size = 100
    end
  end
  object dsTB_CLASSIFICACAO: TDataSource
    DataSet = fdqryTB_CLASSIFICACAO
    Left = 120
    Top = 176
  end
  object fdqryPESQUISA_CLASSIFICACAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsClassificacao
    SQL.Strings = (
      'select '
      '    tb_classificacao.cla_id,'
      '    tb_classificacao.cla_descricao'
      'from tb_classificacao'
      'order by tb_classificacao.cla_descricao')
    Left = 448
    Top = 112
    object fdqryPESQUISA_CLASSIFICACAOCLA_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CLA_ID'
      Origin = 'CLA_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_CLASSIFICACAOCLA_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'CLA_DESCRICAO'
      Origin = 'CLA_DESCRICAO'
      Size = 100
    end
  end
  object dsLISTA_CLASSIFICACAO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CLASSIFICACAO
    Left = 280
    Top = 176
  end
  object fdqryLISTA_CLASSIFICACAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsClassificacao
    SQL.Strings = (
      'select '
      '    tb_classificacao.cla_id,'
      '    tb_classificacao.cla_empresa,'
      '    tb_classificacao.cla_descricao'
      'from tb_classificacao'
      'order by tb_classificacao.cla_descricao')
    Left = 280
    Top = 112
    object fdqryLISTA_CLASSIFICACAOCLA_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CLA_ID'
      Origin = 'CLA_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CLASSIFICACAOCLA_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'CLA_EMPRESA'
      Origin = 'CLA_EMPRESA'
    end
    object fdqryLISTA_CLASSIFICACAOCLA_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'CLA_DESCRICAO'
      Origin = 'CLA_DESCRICAO'
      Size = 100
    end
  end
end
