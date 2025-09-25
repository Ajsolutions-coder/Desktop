object DMNCMTributoMsg: TDMNCMTributoMsg
  OldCreateOrder = False
  Height = 422
  Width = 562
  object fdtrnsNCMTributoMsg: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 32
  end
  object fdqryTB_NCM_TRIBUTO_MSG: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNCMTributoMsg
    SQL.Strings = (
      'select '
      '    tb_ncm_tributo_msg.nmsg_id,'
      '    tb_ncm_tributo_msg.nmsg_mensagem'
      'from tb_ncm_tributo_msg'
      'where '
      '   ('
      '      (tb_ncm_tributo_msg.nmsg_id = :nmsg_id)'
      '   )')
    Left = 80
    Top = 96
    ParamData = <
      item
        Name = 'NMSG_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_NCM_TRIBUTO_MSGNMSG_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'NMSG_ID'
      Origin = 'NMSG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NCM_TRIBUTO_MSGNMSG_MENSAGEM: TStringField
      DisplayLabel = 'Mensagem'
      FieldName = 'NMSG_MENSAGEM'
      Origin = 'NMSG_MENSAGEM'
      Size = 2000
    end
  end
  object dsTB_NCM_TRIBUTO_MSG: TDataSource
    DataSet = fdqryTB_NCM_TRIBUTO_MSG
    Left = 80
    Top = 160
  end
  object fdqryPESQUISA_NCM_TRIBUTO_MSG: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNCMTributoMsg
    SQL.Strings = (
      'select '
      '    tb_ncm_tributo_msg.nmsg_id,'
      '    tb_ncm_tributo_msg.nmsg_mensagem'
      'from tb_ncm_tributo_msg')
    Left = 272
    Top = 96
    object fdqryPESQUISA_NCM_TRIBUTO_MSGNMSG_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'NMSG_ID'
      Origin = 'NMSG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_NCM_TRIBUTO_MSGNMSG_MENSAGEM: TStringField
      DisplayLabel = 'Mensagem'
      DisplayWidth = 100
      FieldName = 'NMSG_MENSAGEM'
      Origin = 'NMSG_MENSAGEM'
      Size = 2000
    end
  end
end
