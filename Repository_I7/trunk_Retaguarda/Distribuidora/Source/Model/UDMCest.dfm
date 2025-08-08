object DMCEST: TDMCEST
  OldCreateOrder = False
  Height = 214
  Width = 466
  object fdtrnsCEST: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 40
    Top = 24
  end
  object fdqryLISTA_CEST: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCEST
    SQL.Strings = (
      'select '
      '    tb_cest.cest_codigo,'
      '    tb_cest.cest_ncm,'
      '    tb_cest.cest_descricao'
      'from tb_cest')
    Left = 144
    Top = 24
    object fdqryLISTA_CESTCEST_CODIGO: TStringField
      DisplayLabel = 'CEST'
      FieldName = 'CEST_CODIGO'
      Origin = 'CEST_CODIGO'
      Required = True
      Size = 7
    end
    object fdqryLISTA_CESTCEST_NCM: TStringField
      DisplayLabel = 'NCM'
      FieldName = 'CEST_NCM'
      Origin = 'CEST_NCM'
      Required = True
      Size = 8
    end
    object fdqryLISTA_CESTCEST_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'CEST_DESCRICAO'
      Origin = 'CEST_DESCRICAO'
      Size = 512
    end
  end
  object fdqryTB_CEST: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCEST
    SQL.Strings = (
      'select '
      '    tb_cest.cest_codigo,'
      '    tb_cest.cest_ncm,'
      '    tb_cest.cest_descricao'
      'from tb_cest'
      'where'
      '  (tb_cest.cest_codigo = :cest_codigo)'
      ' and'
      '  (tb_cest.cest_ncm = :cest_ncm)')
    Left = 256
    Top = 24
    ParamData = <
      item
        Name = 'CEST_CODIGO'
        DataType = ftString
        ParamType = ptInput
        Size = 7
        Value = Null
      end
      item
        Name = 'CEST_NCM'
        DataType = ftString
        ParamType = ptInput
        Size = 8
      end>
    object fdqryTB_CESTCEST_CODIGO: TStringField
      DisplayLabel = 'CEST'
      FieldName = 'CEST_CODIGO'
      Origin = 'CEST_CODIGO'
      Required = True
      Size = 7
    end
    object fdqryTB_CESTCEST_NCM: TStringField
      DisplayLabel = 'NCM'
      FieldName = 'CEST_NCM'
      Origin = 'CEST_NCM'
      Required = True
      Size = 8
    end
    object fdqryTB_CESTCEST_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'CEST_DESCRICAO'
      Origin = 'CEST_DESCRICAO'
      Size = 512
    end
  end
  object dsLISTA_CEST: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CEST
    Left = 144
    Top = 80
  end
  object dsTB_CEST: TDataSource
    DataSet = fdqryTB_CEST
    Left = 256
    Top = 80
  end
  object fdqryPESQUISA_CEST: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCEST
    SQL.Strings = (
      'select '
      '    tb_cest.cest_codigo,'
      '    tb_cest.cest_ncm,'
      '    tb_cest.cest_descricao'
      'from tb_cest')
    Left = 368
    Top = 24
    object fdqryPESQUISA_CESTCEST_CODIGO: TStringField
      DisplayLabel = 'CEST'
      FieldName = 'CEST_CODIGO'
      Origin = 'CEST_CODIGO'
      Required = True
      Size = 7
    end
    object fdqryPESQUISA_CESTCEST_NCM: TStringField
      DisplayLabel = 'NCM'
      FieldName = 'CEST_NCM'
      Origin = 'CEST_NCM'
      Required = True
      Size = 8
    end
    object fdqryPESQUISA_CESTCEST_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'CEST_DESCRICAO'
      Origin = 'CEST_DESCRICAO'
      Size = 512
    end
  end
end
