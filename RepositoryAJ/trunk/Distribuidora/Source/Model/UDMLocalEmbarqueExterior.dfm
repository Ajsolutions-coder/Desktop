object DMLocalEmbarqueExterior: TDMLocalEmbarqueExterior
  OldCreateOrder = False
  Height = 448
  Width = 606
  object fdtrnsLocalEmbarque: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 64
    Top = 24
  end
  object fdqryLISTA_LOCAL_EMBARQUE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsLocalEmbarque
    SQL.Strings = (
      'select '
      '    tb_local_embarque.lem_id,'
      '    tb_local_embarque.lem_estado,'
      '    tb_local_embarque.lem_localembarque'
      'from tb_local_embarque'
      'order by tb_local_embarque.lem_localembarque')
    Left = 73
    Top = 120
    object fdqryLISTA_LOCAL_EMBARQUELEM_ID: TIntegerField
      FieldName = 'LEM_ID'
      Origin = 'LEM_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_LOCAL_EMBARQUELEM_ESTADO: TStringField
      FieldName = 'LEM_ESTADO'
      Origin = 'LEM_ESTADO'
      Size = 2
    end
    object fdqryLISTA_LOCAL_EMBARQUELEM_LOCALEMBARQUE: TStringField
      FieldName = 'LEM_LOCALEMBARQUE'
      Origin = 'LEM_LOCALEMBARQUE'
      Size = 100
    end
  end
  object fdqryTB_LOCAL_EMBARQUE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsLocalEmbarque
    SQL.Strings = (
      'select '
      '    tb_local_embarque.lem_id,'
      '    tb_local_embarque.lem_estado,'
      '    tb_local_embarque.lem_localembarque'
      'from tb_local_embarque'
      'where '
      '    (tb_local_embarque.lem_id = :lem_id)')
    Left = 229
    Top = 120
    ParamData = <
      item
        Name = 'LEM_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_LOCAL_EMBARQUELEM_ID: TIntegerField
      FieldName = 'LEM_ID'
      Origin = 'LEM_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_LOCAL_EMBARQUELEM_ESTADO: TStringField
      FieldName = 'LEM_ESTADO'
      Origin = 'LEM_ESTADO'
      Size = 2
    end
    object fdqryTB_LOCAL_EMBARQUELEM_LOCALEMBARQUE: TStringField
      FieldName = 'LEM_LOCALEMBARQUE'
      Origin = 'LEM_LOCALEMBARQUE'
      Size = 100
    end
  end
  object dsLISTA_LOCAL_EMBARQUE: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_LOCAL_EMBARQUE
    Left = 73
    Top = 176
  end
  object dsTB_LOCAL_EMBARQUE: TDataSource
    DataSet = fdqryTB_LOCAL_EMBARQUE
    Left = 229
    Top = 176
  end
  object fdqryPESQUISA_LOCAL_EMBARQUE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsLocalEmbarque
    SQL.Strings = (
      'select '
      '    tb_local_embarque.lem_id,'
      '    tb_local_embarque.lem_estado,'
      '    tb_local_embarque.lem_localembarque'
      'from tb_local_embarque'
      'order by tb_local_embarque.lem_localembarque')
    Left = 394
    Top = 120
    object fdqryPESQUISA_LOCAL_EMBARQUELEM_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'LEM_ID'
      Origin = 'LEM_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_LOCAL_EMBARQUELEM_ESTADO: TStringField
      FieldName = 'LEM_ESTADO'
      Origin = 'LEM_ESTADO'
      Size = 2
    end
    object fdqryPESQUISA_LOCAL_EMBARQUELEM_LOCALEMBARQUE: TStringField
      FieldName = 'LEM_LOCALEMBARQUE'
      Origin = 'LEM_LOCALEMBARQUE'
      Size = 100
    end
  end
end
