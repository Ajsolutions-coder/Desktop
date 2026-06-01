object DMFormula: TDMFormula
  Height = 480
  Width = 640
  object fdtransFormula: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 56
  end
  object fdqryPESQUISA_FORMULA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtransFormula
    SQL.Strings = (
      'select * from tb_formula'
      'where'
      'tb_formula.frm_status = '#39'A'#39)
    Left = 200
    Top = 128
    object fdqryPESQUISA_FORMULAFRM_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'FRM_STATUS'
      Origin = 'FRM_STATUS'
      Size = 1
    end
    object fdqryPESQUISA_FORMULAFRM_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'FRM_ID'
      Origin = 'FRM_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_FORMULAFRM_TITULO: TStringField
      DisplayLabel = 'T'#237'tulo'
      FieldName = 'FRM_TITULO'
      Origin = 'FRM_TITULO'
      Size = 50
    end
    object fdqryPESQUISA_FORMULAFRM_DESCRICAO: TMemoField
      DisplayLabel = 'Descri'#231#227'o Detalhada'
      FieldName = 'FRM_DESCRICAO'
      Origin = 'FRM_DESCRICAO'
      BlobType = ftMemo
    end
    object fdqryPESQUISA_FORMULAFRM_FORMULA: TMemoField
      DisplayLabel = 'F'#243'rmula'
      FieldName = 'FRM_FORMULA'
      Origin = 'FRM_FORMULA'
      BlobType = ftMemo
    end
  end
  object dsPESQUISA_FORMULA: TDataSource
    DataSet = fdqryPESQUISA_FORMULA
    Left = 200
    Top = 192
  end
  object fdqryTB_FORMULA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtransFormula
    SQL.Strings = (
      'select * from tb_formula'
      'where'
      'tb_formula.frm_id = :frm_id')
    Left = 200
    Top = 272
    ParamData = <
      item
        Name = 'FRM_ID'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_FORMULAFRM_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'FRM_STATUS'
      Origin = 'FRM_STATUS'
      Size = 1
    end
    object fdqryTB_FORMULAFRM_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'FRM_ID'
      Origin = 'FRM_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_FORMULAFRM_TITULO: TStringField
      DisplayLabel = 'T'#237'tulo'
      FieldName = 'FRM_TITULO'
      Origin = 'FRM_TITULO'
      Size = 50
    end
    object fdqryTB_FORMULAFRM_DESCRICAO: TMemoField
      DisplayLabel = 'Descri'#231#227'o Detalhada'
      FieldName = 'FRM_DESCRICAO'
      Origin = 'FRM_DESCRICAO'
      BlobType = ftMemo
    end
    object fdqryTB_FORMULAFRM_FORMULA: TMemoField
      DisplayLabel = 'F'#243'rmula'
      FieldName = 'FRM_FORMULA'
      Origin = 'FRM_FORMULA'
      BlobType = ftMemo
    end
  end
  object dsLISTA_FORMULA: TDataSource
    DataSet = fdqryLISTA_FORMULA
    Left = 384
    Top = 328
  end
  object fdqryLISTA_FORMULA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtransFormula
    SQL.Strings = (
      'select * from tb_formula')
    Left = 384
    Top = 272
    object fdqryLISTA_FORMULAFRM_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'FRM_STATUS'
      Origin = 'FRM_STATUS'
      Size = 1
    end
    object fdqryLISTA_FORMULAFRM_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'FRM_ID'
      Origin = 'FRM_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FORMULAFRM_TITULO: TStringField
      DisplayLabel = 'T'#237'tulo'
      FieldName = 'FRM_TITULO'
      Origin = 'FRM_TITULO'
      Size = 50
    end
    object fdqryLISTA_FORMULAFRM_DESCRICAO: TMemoField
      DisplayLabel = 'Descri'#231#227'o Detalhada'
      FieldName = 'FRM_DESCRICAO'
      Origin = 'FRM_DESCRICAO'
      BlobType = ftMemo
    end
    object fdqryLISTA_FORMULAFRM_FORMULA: TMemoField
      DisplayLabel = 'F'#243'rmula'
      FieldName = 'FRM_FORMULA'
      Origin = 'FRM_FORMULA'
      BlobType = ftMemo
    end
  end
  object dsTB_FORMULA: TDataSource
    DataSet = fdqryTB_FORMULA
    Left = 200
    Top = 328
  end
end
