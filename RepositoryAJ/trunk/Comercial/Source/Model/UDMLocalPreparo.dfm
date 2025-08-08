object DMLocalPrepraro: TDMLocalPrepraro
  OldCreateOrder = False
  Height = 322
  Width = 558
  object fdtrnsLocalPreparo: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 56
    Top = 24
  end
  object fdqryTB_LOCAL_PREPARO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsLocalPreparo
    SQL.Strings = (
      'select '
      '    tb_local_preparo.loc_empresa,'
      '    tb_local_preparo.loc_id,'
      '    tb_local_preparo.loc_descricao,'
      '    tb_local_preparo.loc_status,'
      '    tb_local_preparo.loc_impressora,'
      '    tb_local_preparo.loc_modelo,'
      '    tb_local_preparo.loc_mostrar_impressora'
      'from tb_local_preparo'
      'where '
      '   ('
      '      (tb_local_preparo.loc_empresa = :loc_empresa)'
      '   and '
      '      (tb_local_preparo.loc_id = :loc_id)'
      '   )'
      'order by tb_local_preparo.loc_descricao')
    Left = 96
    Top = 112
    ParamData = <
      item
        Name = 'LOC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'LOC_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_LOCAL_PREPAROLOC_EMPRESA: TIntegerField
      FieldName = 'LOC_EMPRESA'
      Origin = 'LOC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_LOCAL_PREPAROLOC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'LOC_ID'
      Origin = 'LOC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_LOCAL_PREPAROLOC_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'LOC_DESCRICAO'
      Origin = 'LOC_DESCRICAO'
      Required = True
      Size = 100
    end
    object fdqryTB_LOCAL_PREPAROLOC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'LOC_STATUS'
      Origin = 'LOC_STATUS'
      Size = 1
    end
    object fdqryTB_LOCAL_PREPAROLOC_IMPRESSORA: TStringField
      DisplayLabel = 'Impressora'
      FieldName = 'LOC_IMPRESSORA'
      Origin = 'LOC_IMPRESSORA'
      Size = 200
    end
    object fdqryTB_LOCAL_PREPAROLOC_MODELO: TStringField
      FieldName = 'LOC_MODELO'
      Origin = 'LOC_MODELO'
    end
    object fdqryTB_LOCAL_PREPAROLOC_MOSTRAR_IMPRESSORA: TStringField
      FieldName = 'LOC_MOSTRAR_IMPRESSORA'
      Origin = 'LOC_MOSTRAR_IMPRESSORA'
      Size = 1
    end
  end
  object dsTB_LOCAL_PREPARO: TDataSource
    AutoEdit = False
    DataSet = fdqryTB_LOCAL_PREPARO
    Left = 96
    Top = 160
  end
  object fdqryPESQUISA_LOCAL_PREPARO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsLocalPreparo
    SQL.Strings = (
      'select '
      '    tb_local_preparo.loc_empresa,'
      '    tb_local_preparo.loc_id,'
      '    tb_local_preparo.loc_descricao,'
      '    tb_local_preparo.loc_status,'
      '    tb_local_preparo.loc_impressora'
      'from tb_local_preparo'
      'where '
      '   ('
      '      (tb_local_preparo.loc_empresa = :loc_empresa)'
      '    and'
      '      (tb_local_preparo.loc_status <> '#39'I'#39')'
      '   )'
      'order by tb_local_preparo.loc_descricao')
    Left = 440
    Top = 112
    ParamData = <
      item
        Name = 'LOC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_LOCAL_PREPAROLOC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'LOC_ID'
      Origin = 'LOC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_LOCAL_PREPAROLOC_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      DisplayWidth = 40
      FieldName = 'LOC_DESCRICAO'
      Origin = 'LOC_DESCRICAO'
      Required = True
      Size = 100
    end
    object fdqryPESQUISA_LOCAL_PREPAROLOC_IMPRESSORA: TStringField
      DisplayLabel = 'Impressora'
      DisplayWidth = 40
      FieldName = 'LOC_IMPRESSORA'
      Origin = 'LOC_IMPRESSORA'
      Size = 200
    end
    object fdqryPESQUISA_LOCAL_PREPAROLOC_EMPRESA: TIntegerField
      FieldName = 'LOC_EMPRESA'
      Origin = 'LOC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
  end
  object dsPESQUISA_LOCAL_PREPARO: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_LOCAL_PREPARO
    Left = 440
    Top = 160
  end
  object fdqryLISTA_LOCAL_PREPARO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsLocalPreparo
    SQL.Strings = (
      'select '
      '    tb_local_preparo.loc_empresa,'
      '    tb_local_preparo.loc_id,'
      '    tb_local_preparo.loc_descricao,'
      '    tb_local_preparo.loc_status,'
      '    tb_local_preparo.loc_impressora'
      'from tb_local_preparo'
      'where '
      '   ('
      '      (tb_local_preparo.loc_empresa = :loc_empresa)'
      '   )'
      'order by tb_local_preparo.loc_descricao')
    Left = 248
    Top = 112
    ParamData = <
      item
        Name = 'LOC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_LOCAL_PREPAROLOC_EMPRESA: TIntegerField
      FieldName = 'LOC_EMPRESA'
      Origin = 'LOC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_LOCAL_PREPAROLOC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'LOC_ID'
      Origin = 'LOC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_LOCAL_PREPAROLOC_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'LOC_DESCRICAO'
      Origin = 'LOC_DESCRICAO'
      Required = True
      Size = 100
    end
    object fdqryLISTA_LOCAL_PREPAROLOC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'LOC_STATUS'
      Origin = 'LOC_STATUS'
      Size = 1
    end
    object fdqryLISTA_LOCAL_PREPAROLOC_IMPRESSORA: TStringField
      DisplayLabel = 'Impressora'
      FieldName = 'LOC_IMPRESSORA'
      Origin = 'LOC_IMPRESSORA'
      Size = 200
    end
  end
  object dsLISTA_LOCAL_PREPARO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_LOCAL_PREPARO
    Left = 248
    Top = 160
  end
end
