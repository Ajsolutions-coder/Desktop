object DMModoPreparo: TDMModoPreparo
  OldCreateOrder = False
  Height = 300
  Width = 703
  object fdtrnsModoPreparo: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 79
    Top = 32
  end
  object fdqryLISTA_MODO_PREPARO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsModoPreparo
    SQL.Strings = (
      'select '
      '    tb_modo_preparado.mdp_empresa,'
      '    tb_modo_preparado.mdp_id,'
      '    tb_modo_preparado.mdp_descricao'
      'from tb_modo_preparado'
      'where'
      '   (tb_modo_preparado.mdp_empresa =:mdp_empresa)'
      'order by tb_modo_preparado.mdp_descricao')
    Left = 79
    Top = 104
    ParamData = <
      item
        Name = 'MDP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_MODO_PREPAROMDP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'MDP_ID'
      Origin = 'MDP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MODO_PREPAROMDP_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'MDP_DESCRICAO'
      Origin = 'MDP_DESCRICAO'
      Size = 100
    end
  end
  object fdqryTB_MODO_PREPARO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsModoPreparo
    SQL.Strings = (
      'select '
      '    tb_modo_preparado.mdp_empresa,'
      '    tb_modo_preparado.mdp_id,'
      '    tb_modo_preparado.mdp_descricao'
      'from tb_modo_preparado'
      'where '
      '   ('
      '      (tb_modo_preparado.mdp_empresa = :mdp_empresa)'
      '   and '
      '      (tb_modo_preparado.mdp_id = :mdp_id)'
      '   )')
    Left = 239
    Top = 104
    ParamData = <
      item
        Name = 'MDP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'MDP_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_MODO_PREPAROMDP_EMPRESA: TIntegerField
      FieldName = 'MDP_EMPRESA'
      Origin = 'MDP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_MODO_PREPAROMDP_ID: TIntegerField
      FieldName = 'MDP_ID'
      Origin = 'MDP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_MODO_PREPAROMDP_DESCRICAO: TStringField
      FieldName = 'MDP_DESCRICAO'
      Origin = 'MDP_DESCRICAO'
      Size = 100
    end
  end
  object dsLISTA_MODO_PREPARO: TDataSource
    DataSet = fdqryLISTA_MODO_PREPARO
    Left = 79
    Top = 168
  end
  object dsTB_MODO_PREPARO: TDataSource
    DataSet = fdqryTB_MODO_PREPARO
    Left = 239
    Top = 168
  end
  object fdqryPESQUISA_MODO_PREPARO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsModoPreparo
    SQL.Strings = (
      'select '
      '    tb_modo_preparado.mdp_id,'
      '    tb_modo_preparado.mdp_descricao'
      'from tb_modo_preparado'
      'where'
      '   (tb_modo_preparado.mdp_empresa =:mdp_empresa)'
      'order by tb_modo_preparado.mdp_descricao')
    Left = 402
    Top = 104
    ParamData = <
      item
        Name = 'MDP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPESQUISA_MODO_PREPAROMDP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'MDP_ID'
      Origin = 'MDP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_MODO_PREPAROMDP_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      DisplayWidth = 60
      FieldName = 'MDP_DESCRICAO'
      Origin = 'MDP_DESCRICAO'
      Size = 100
    end
  end
  object dsPESQUISA_MODO_PREPARO: TDataSource
    DataSet = fdqryPESQUISA_MODO_PREPARO
    Left = 402
    Top = 168
  end
end
