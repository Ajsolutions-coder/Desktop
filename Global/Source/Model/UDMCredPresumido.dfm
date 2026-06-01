object DMCredPresumido: TDMCredPresumido
  Height = 480
  Width = 640
  object fdtrnsCredPresumido: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 88
    Top = 40
  end
  object fdqryLISTA_CRED_PRESUMIDO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCredPresumido
    SQL.Strings = (
      'select * from tb_cred_presumido'
      'order by'
      'tb_cred_presumido.crp_codigo'
      '')
    Left = 216
    Top = 184
    object fdqryLISTA_CRED_PRESUMIDOCRP_CODIGO: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CRP_CODIGO'
      Origin = 'CRP_CODIGO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CRED_PRESUMIDOCRP_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'CRP_DESCRICAO'
      Origin = 'CRP_DESCRICAO'
      Size = 1000
    end
    object fdqryLISTA_CRED_PRESUMIDOCRP_APROPRIA_DFE: TStringField
      DisplayLabel = 'Apropria DF-e'
      FieldName = 'CRP_APROPRIA_DFE'
      Origin = 'CRP_APROPRIA_DFE'
      Size = 1
    end
    object fdqryLISTA_CRED_PRESUMIDOCRP_APROPRIA_EVENTO: TStringField
      DisplayLabel = 'Apropria Evento'
      FieldName = 'CRP_APROPRIA_EVENTO'
      Origin = 'CRP_APROPRIA_EVENTO'
      Size = 1
    end
    object fdqryLISTA_CRED_PRESUMIDOCRP_DT_INSC: TSQLTimeStampField
      DisplayLabel = 'Data hora inscri'#231#227'o'
      FieldName = 'CRP_DT_INSC'
      Origin = 'CRP_DT_INSC'
    end
    object fdqryLISTA_CRED_PRESUMIDOCRP_COND_SUSP: TStringField
      DisplayLabel = 'Condi'#231#227'o Suspensiva'
      FieldName = 'CRP_COND_SUSP'
      Origin = 'CRP_COND_SUSP'
      Size = 1
    end
    object fdqryLISTA_CRED_PRESUMIDOCRP_IBS: TStringField
      DisplayLabel = 'IBS'
      FieldName = 'CRP_IBS'
      Origin = 'CRP_IBS'
      Size = 1
    end
    object fdqryLISTA_CRED_PRESUMIDOCRP_CBS: TStringField
      DisplayLabel = 'CBS'
      FieldName = 'CRP_CBS'
      Origin = 'CRP_CBS'
      Size = 1
    end
    object fdqryLISTA_CRED_PRESUMIDOCRP_DEDUZ_CRED_PRES: TStringField
      DisplayLabel = 'Deduz Cr'#233'd. Presumido'
      FieldName = 'CRP_DEDUZ_CRED_PRES'
      Origin = 'CRP_DEDUZ_CRED_PRES'
      Size = 1
    end
    object fdqryLISTA_CRED_PRESUMIDOCRP_INICIO_IBS: TSQLTimeStampField
      DisplayLabel = #205'nicio IBS'
      FieldName = 'CRP_INICIO_IBS'
      Origin = 'CRP_INICIO_IBS'
    end
    object fdqryLISTA_CRED_PRESUMIDOCRP_FIM_IBS: TSQLTimeStampField
      DisplayLabel = 'Fim IBS'
      FieldName = 'CRP_FIM_IBS'
      Origin = 'CRP_FIM_IBS'
    end
    object fdqryLISTA_CRED_PRESUMIDOCRP_INICIO_CBS: TSQLTimeStampField
      DisplayLabel = #205'nicio CBS'
      FieldName = 'CRP_INICIO_CBS'
      Origin = 'CRP_INICIO_CBS'
    end
    object fdqryLISTA_CRED_PRESUMIDOCRP_FIM_CBS: TSQLTimeStampField
      DisplayLabel = 'Fim CBS'
      FieldName = 'CRP_FIM_CBS'
      Origin = 'CRP_FIM_CBS'
    end
    object fdqryLISTA_CRED_PRESUMIDOCRP_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CRP_STATUS'
      Origin = 'CRP_STATUS'
      Size = 1
    end
  end
  object dsLISTA_CRED_PRESUMIDO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CRED_PRESUMIDO
    Left = 216
    Top = 240
  end
  object fdqryTB_CRED_PRESUMIDO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCredPresumido
    SQL.Strings = (
      'select * from tb_cred_presumido'
      'where'
      'tb_cred_presumido.crp_codigo = :crp_codigo'
      '')
    Left = 400
    Top = 184
    ParamData = <
      item
        Name = 'CRP_CODIGO'
        DataType = ftString
        ParamType = ptInput
        Size = 2
        Value = Null
      end>
    object fdqryTB_CRED_PRESUMIDOCRP_CODIGO: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CRP_CODIGO'
      Origin = 'CRP_CODIGO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CRED_PRESUMIDOCRP_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'CRP_DESCRICAO'
      Origin = 'CRP_DESCRICAO'
      Size = 1000
    end
    object fdqryTB_CRED_PRESUMIDOCRP_APROPRIA_DFE: TStringField
      DisplayLabel = 'Apropria DF-e'
      FieldName = 'CRP_APROPRIA_DFE'
      Origin = 'CRP_APROPRIA_DFE'
      Size = 1
    end
    object fdqryTB_CRED_PRESUMIDOCRP_APROPRIA_EVENTO: TStringField
      DisplayLabel = 'Apropria Evento'
      FieldName = 'CRP_APROPRIA_EVENTO'
      Origin = 'CRP_APROPRIA_EVENTO'
      Size = 1
    end
    object fdqryTB_CRED_PRESUMIDOCRP_DT_INSC: TSQLTimeStampField
      DisplayLabel = 'Data hora inscri'#231#227'o'
      FieldName = 'CRP_DT_INSC'
      Origin = 'CRP_DT_INSC'
    end
    object fdqryTB_CRED_PRESUMIDOCRP_COND_SUSP: TStringField
      DisplayLabel = 'Condi'#231#227'o Suspensiva'
      FieldName = 'CRP_COND_SUSP'
      Origin = 'CRP_COND_SUSP'
      Size = 1
    end
    object fdqryTB_CRED_PRESUMIDOCRP_IBS: TStringField
      DisplayLabel = 'IBS'
      FieldName = 'CRP_IBS'
      Origin = 'CRP_IBS'
      Size = 1
    end
    object fdqryTB_CRED_PRESUMIDOCRP_CBS: TStringField
      DisplayLabel = 'CBS'
      FieldName = 'CRP_CBS'
      Origin = 'CRP_CBS'
      Size = 1
    end
    object fdqryTB_CRED_PRESUMIDOCRP_DEDUZ_CRED_PRES: TStringField
      DisplayLabel = 'Deduz Cr'#233'd. Presumido'
      FieldName = 'CRP_DEDUZ_CRED_PRES'
      Origin = 'CRP_DEDUZ_CRED_PRES'
      Size = 1
    end
    object fdqryTB_CRED_PRESUMIDOCRP_INICIO_IBS: TSQLTimeStampField
      DisplayLabel = #205'nicio IBS'
      FieldName = 'CRP_INICIO_IBS'
      Origin = 'CRP_INICIO_IBS'
    end
    object fdqryTB_CRED_PRESUMIDOCRP_FIM_IBS: TSQLTimeStampField
      DisplayLabel = 'Fim IBS'
      FieldName = 'CRP_FIM_IBS'
      Origin = 'CRP_FIM_IBS'
    end
    object fdqryTB_CRED_PRESUMIDOCRP_INICIO_CBS: TSQLTimeStampField
      DisplayLabel = #205'nicio CBS'
      FieldName = 'CRP_INICIO_CBS'
      Origin = 'CRP_INICIO_CBS'
    end
    object fdqryTB_CRED_PRESUMIDOCRP_FIM_CBS: TSQLTimeStampField
      DisplayLabel = 'Fim CBS'
      FieldName = 'CRP_FIM_CBS'
      Origin = 'CRP_FIM_CBS'
    end
    object fdqryTB_CRED_PRESUMIDOCRP_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CRP_STATUS'
      Origin = 'CRP_STATUS'
      Size = 1
    end
  end
  object dsTB_CRED_PRESUMIDO: TDataSource
    DataSet = fdqryTB_CRED_PRESUMIDO
    Left = 400
    Top = 240
  end
  object fdqryPESQUISAR_CRED_PRESUMIDO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCredPresumido
    SQL.Strings = (
      'select * from tb_cred_presumido'
      'order by'
      'tb_cred_presumido.crp_codigo'
      '')
    Left = 208
    Top = 304
    object fdqryPESQUISAR_CRED_PRESUMIDOCRP_CODIGO: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CRP_CODIGO'
      Origin = 'CRP_CODIGO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISAR_CRED_PRESUMIDOCRP_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'CRP_DESCRICAO'
      Origin = 'CRP_DESCRICAO'
      Size = 1000
    end
    object fdqryPESQUISAR_CRED_PRESUMIDOCRP_APROPRIA_DFE: TStringField
      DisplayLabel = 'Apropria DF-e'
      FieldName = 'CRP_APROPRIA_DFE'
      Origin = 'CRP_APROPRIA_DFE'
      Size = 1
    end
    object fdqryPESQUISAR_CRED_PRESUMIDOCRP_APROPRIA_EVENTO: TStringField
      DisplayLabel = 'Apropria Evento'
      FieldName = 'CRP_APROPRIA_EVENTO'
      Origin = 'CRP_APROPRIA_EVENTO'
      Size = 1
    end
    object fdqryPESQUISAR_CRED_PRESUMIDOCRP_DT_INSC: TSQLTimeStampField
      DisplayLabel = 'Data hora inscri'#231#227'o'
      FieldName = 'CRP_DT_INSC'
      Origin = 'CRP_DT_INSC'
    end
    object fdqryPESQUISAR_CRED_PRESUMIDOCRP_COND_SUSP: TStringField
      DisplayLabel = 'Condi'#231#227'o Suspensiva'
      FieldName = 'CRP_COND_SUSP'
      Origin = 'CRP_COND_SUSP'
      Size = 1
    end
    object fdqryPESQUISAR_CRED_PRESUMIDOCRP_IBS: TStringField
      DisplayLabel = 'IBS'
      FieldName = 'CRP_IBS'
      Origin = 'CRP_IBS'
      Size = 1
    end
    object fdqryPESQUISAR_CRED_PRESUMIDOCRP_CBS: TStringField
      DisplayLabel = 'CBS'
      FieldName = 'CRP_CBS'
      Origin = 'CRP_CBS'
      Size = 1
    end
    object fdqryPESQUISAR_CRED_PRESUMIDOCRP_DEDUZ_CRED_PRES: TStringField
      DisplayLabel = 'Deduz Cr'#233'd. Presumido'
      FieldName = 'CRP_DEDUZ_CRED_PRES'
      Origin = 'CRP_DEDUZ_CRED_PRES'
      Size = 1
    end
    object fdqryPESQUISAR_CRED_PRESUMIDOCRP_INICIO_IBS: TSQLTimeStampField
      DisplayLabel = #205'nicio IBS'
      FieldName = 'CRP_INICIO_IBS'
      Origin = 'CRP_INICIO_IBS'
    end
    object fdqryPESQUISAR_CRED_PRESUMIDOCRP_FIM_IBS: TSQLTimeStampField
      DisplayLabel = 'Fim IBS'
      FieldName = 'CRP_FIM_IBS'
      Origin = 'CRP_FIM_IBS'
    end
    object fdqryPESQUISAR_CRED_PRESUMIDOCRP_INICIO_CBS: TSQLTimeStampField
      DisplayLabel = #205'nicio CBS'
      FieldName = 'CRP_INICIO_CBS'
      Origin = 'CRP_INICIO_CBS'
    end
    object fdqryPESQUISAR_CRED_PRESUMIDOCRP_FIM_CBS: TSQLTimeStampField
      DisplayLabel = 'Fim CBS'
      FieldName = 'CRP_FIM_CBS'
      Origin = 'CRP_FIM_CBS'
    end
    object fdqryPESQUISAR_CRED_PRESUMIDOCRP_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CRP_STATUS'
      Origin = 'CRP_STATUS'
      Size = 1
    end
  end
  object dsPESQUISAR_CRED_PRESUMIDO: TDataSource
    DataSet = fdqryPESQUISAR_CRED_PRESUMIDO
    Left = 208
    Top = 360
  end
end
