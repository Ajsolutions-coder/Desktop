object DMUnidadeMedida: TDMUnidadeMedida
  OldCreateOrder = False
  Height = 408
  Width = 534
  object fdtrnsUnidadeMedida: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 72
    Top = 40
  end
  object fdqryLISTA_UNIDADE_MEDIDA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsUnidadeMedida
    SQL.Strings = (
      'select '
      '    tb_unidade_medida.un_sigla,'
      '    tb_unidade_medida.un_descricao,'
      
        '    coalesce(tb_unidade_medida.un_fracionado, '#39'N'#39') as un_fracion' +
        'ado'
      'from tb_unidade_medida'
      'order by tb_unidade_medida.un_sigla desc')
    Left = 80
    Top = 120
    object fdqryLISTA_UNIDADE_MEDIDAUN_SIGLA: TStringField
      DisplayLabel = 'Sigla'
      FieldName = 'UN_SIGLA'
      Origin = 'UN_SIGLA'
      Size = 3
    end
    object fdqryLISTA_UNIDADE_MEDIDAUN_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'UN_DESCRICAO'
      Origin = 'UN_DESCRICAO'
      Size = 80
    end
    object fdqryLISTA_UNIDADE_MEDIDAUN_FRACIONADO: TStringField
      Alignment = taCenter
      DisplayLabel = 'Fracionado'
      FieldName = 'UN_FRACIONADO'
      Origin = 'UN_FRACIONADO'
      Size = 1
    end
  end
  object fdqryTB_UNIDADE_MEDIDA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsUnidadeMedida
    SQL.Strings = (
      'select '
      '    tb_unidade_medida.un_sigla,'
      '    tb_unidade_medida.un_descricao,'
      '    tb_unidade_medida.un_fracionado'
      'from tb_unidade_medida'
      'where'
      '(tb_unidade_medida.un_sigla = :un_sigla)')
    Left = 264
    Top = 120
    ParamData = <
      item
        Name = 'UN_SIGLA'
        DataType = ftString
        ParamType = ptInput
        Size = 3
        Value = Null
      end>
    object fdqryTB_UNIDADE_MEDIDAUN_SIGLA: TStringField
      DisplayLabel = 'Sigla'
      FieldName = 'UN_SIGLA'
      Origin = 'UN_SIGLA'
      Size = 3
    end
    object fdqryTB_UNIDADE_MEDIDAUN_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'UN_DESCRICAO'
      Origin = 'UN_DESCRICAO'
      Size = 80
    end
    object fdqryTB_UNIDADE_MEDIDAUN_FRACIONADO: TStringField
      FieldName = 'UN_FRACIONADO'
      Origin = 'UN_FRACIONADO'
      Size = 1
    end
  end
  object dsLISTA_UNIDADE_MEDIDA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_UNIDADE_MEDIDA
    Left = 80
    Top = 184
  end
  object dsTB_UNIDADE_MEDIDA: TDataSource
    DataSet = fdqryTB_UNIDADE_MEDIDA
    Left = 264
    Top = 184
  end
  object fdqryPESQUISA_UNIDADE_MEDIDA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsUnidadeMedida
    SQL.Strings = (
      'select '
      '    tb_unidade_medida.un_sigla,'
      '    tb_unidade_medida.un_descricao'
      'from tb_unidade_medida'
      'order by tb_unidade_medida.un_sigla desc')
    Left = 96
    Top = 264
    object fdqryPESQUISA_UNIDADE_MEDIDAUN_SIGLA: TStringField
      DisplayLabel = 'Sigla'
      FieldName = 'UN_SIGLA'
      Origin = 'UN_SIGLA'
      Size = 3
    end
    object fdqryPESQUISA_UNIDADE_MEDIDAUN_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'UN_DESCRICAO'
      Origin = 'UN_DESCRICAO'
      Size = 80
    end
  end
  object dsPESQUISA_UNIDADE_MEDIDA: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_UNIDADE_MEDIDA
    Left = 96
    Top = 328
  end
end
