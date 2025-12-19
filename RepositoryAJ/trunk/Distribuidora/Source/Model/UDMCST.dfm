object DMCST: TDMCST
  Height = 480
  Width = 640
  object fdtransCST: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 56
    Top = 24
  end
  object fdqryTB_CST: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtransCST
    SQL.Strings = (
      'select * from tb_CST'
      'where tb_CST.cst_codigo = :cst_codigo')
    Left = 176
    Top = 56
    ParamData = <
      item
        Name = 'CST_CODIGO'
        DataType = ftString
        ParamType = ptInput
        Size = 3
        Value = Null
      end>
    object fdqryTB_CSTCST_CODIGO: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CST_CODIGO'
      Origin = 'CST_CODIGO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 3
    end
    object fdqryTB_CSTCST_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'CST_DESCRICAO'
      Origin = 'CST_DESCRICAO'
      Size = 500
    end
    object fdqryTB_CSTCST_EXIGE_TRIBUTACAO: TStringField
      DisplayLabel = 'Exige Tributa'#231#227'o'
      FieldName = 'CST_EXIGE_TRIBUTACAO'
      Origin = 'CST_EXIGE_TRIBUTACAO'
      Size = 1
    end
    object fdqryTB_CSTCST_REDUCAO_BC: TStringField
      DisplayLabel = 'Redu'#231#227'o BC'
      FieldName = 'CST_REDUCAO_BC'
      Origin = 'CST_REDUCAO_BC'
      Size = 1
    end
    object fdqryTB_CSTCST_REDUCAO_ALIQUOTA: TStringField
      DisplayLabel = 'Redu'#231#227'o Al'#237'quota'
      FieldName = 'CST_REDUCAO_ALIQUOTA'
      Origin = 'CST_REDUCAO_ALIQUOTA'
      Size = 1
    end
    object fdqryTB_CSTCST_TRANSFERENCIA_CREDITO: TStringField
      DisplayLabel = 'Transfer'#234'ncia de Cr'#233'dito'
      FieldName = 'CST_TRANSFERENCIA_CREDITO'
      Origin = 'CST_TRANSFERENCIA_CREDITO'
      Size = 1
    end
    object fdqryTB_CSTCST_DIFERIMENTO: TStringField
      DisplayLabel = 'Diferimento'
      FieldName = 'CST_DIFERIMENTO'
      Origin = 'CST_DIFERIMENTO'
      Size = 1
    end
    object fdqryTB_CSTCST_MONOFASICA: TStringField
      DisplayLabel = 'Monof'#225'sica'
      FieldName = 'CST_MONOFASICA'
      Origin = 'CST_MONOFASICA'
      Size = 1
    end
    object fdqryTB_CSTCST_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CST_STATUS'
      Origin = 'CST_STATUS'
      Size = 1
    end
    object fdqryTB_CSTCST_CPRES_IBS_ZFM: TStringField
      DisplayLabel = 'Cr'#233'dito Presumido IBS ZFM'
      FieldName = 'CST_CPRES_IBS_ZFM'
      Origin = 'CST_CPRES_IBS_ZFM'
      Size = 1
    end
    object fdqryTB_CSTCST_AJUSTE_CREDITO: TStringField
      DisplayLabel = 'Ajuste Cr'#233'dito'
      FieldName = 'CST_AJUSTE_CREDITO'
      Origin = 'CST_AJUSTE_CREDITO'
      Size = 1
    end
  end
  object fdqryPESQUISA_CST: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtransCST
    SQL.Strings = (
      'select * from tb_CST'
      'order by tb_CST.CST_CODIGO')
    Left = 168
    Top = 208
    object fdqryPESQUISA_CSTCST_CODIGO: TStringField
      DisplayLabel = 'C'#243'digo'
      DisplayWidth = 10
      FieldName = 'CST_CODIGO'
      Origin = 'CST_CODIGO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 3
    end
    object fdqryPESQUISA_CSTCST_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'CST_DESCRICAO'
      Origin = 'CST_DESCRICAO'
      Size = 500
    end
    object fdqryPESQUISA_CSTCST_EXIGE_TRIBUTACAO: TStringField
      DisplayLabel = 'Exige Tributa'#231#227'o'
      FieldName = 'CST_EXIGE_TRIBUTACAO'
      Origin = 'CST_EXIGE_TRIBUTACAO'
      Size = 1
    end
    object fdqryPESQUISA_CSTCST_REDUCAO_BC: TStringField
      DisplayLabel = 'Redu'#231#227'o BC'
      FieldName = 'CST_REDUCAO_BC'
      Origin = 'CST_REDUCAO_BC'
      Size = 1
    end
    object fdqryPESQUISA_CSTCST_REDUCAO_ALIQUOTA: TStringField
      DisplayLabel = 'Redu'#231#227'o Al'#237'quota'
      FieldName = 'CST_REDUCAO_ALIQUOTA'
      Origin = 'CST_REDUCAO_ALIQUOTA'
      Size = 1
    end
    object fdqryPESQUISA_CSTCST_TRANSFERENCIA_CREDITO: TStringField
      DisplayLabel = 'Transfer'#234'ncia de Cr'#233'dito'
      FieldName = 'CST_TRANSFERENCIA_CREDITO'
      Origin = 'CST_TRANSFERENCIA_CREDITO'
      Size = 1
    end
    object fdqryPESQUISA_CSTCST_DIFERIMENTO: TStringField
      DisplayLabel = 'Diferimento'
      FieldName = 'CST_DIFERIMENTO'
      Origin = 'CST_DIFERIMENTO'
      Size = 1
    end
    object fdqryPESQUISA_CSTCST_MONOFASICA: TStringField
      DisplayLabel = 'Monof'#225'sica'
      FieldName = 'CST_MONOFASICA'
      Origin = 'CST_MONOFASICA'
      Size = 1
    end
  end
  object dsPESQUISA_CST: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_CST
    Left = 168
    Top = 272
  end
  object dsTB_CST: TDataSource
    DataSet = fdqryTB_CST
    Left = 176
    Top = 120
  end
  object fdqryLISTA_CST: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtransCST
    SQL.Strings = (
      'select * from tb_CST'
      'order by tb_CST.cst_codigo')
    Left = 288
    Top = 56
    object fdqryLISTA_CSTCST_CODIGO: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CST_CODIGO'
      Origin = 'CST_CODIGO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 3
    end
    object fdqryLISTA_CSTCST_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'CST_DESCRICAO'
      Origin = 'CST_DESCRICAO'
      Size = 500
    end
    object fdqryLISTA_CSTCST_EXIGE_TRIBUTACAO: TStringField
      DisplayLabel = 'Exige Tributa'#231#227'o'
      FieldName = 'CST_EXIGE_TRIBUTACAO'
      Origin = 'CST_EXIGE_TRIBUTACAO'
      Size = 1
    end
    object fdqryLISTA_CSTCST_REDUCAO_BC: TStringField
      DisplayLabel = 'Redu'#231#227'o BC'
      FieldName = 'CST_REDUCAO_BC'
      Origin = 'CST_REDUCAO_BC'
      Size = 1
    end
    object fdqryLISTA_CSTCST_REDUCAO_ALIQUOTA: TStringField
      DisplayLabel = 'Redu'#231#227'o Al'#237'quota'
      FieldName = 'CST_REDUCAO_ALIQUOTA'
      Origin = 'CST_REDUCAO_ALIQUOTA'
      Size = 1
    end
    object fdqryLISTA_CSTCST_TRANSFERENCIA_CREDITO: TStringField
      DisplayLabel = 'Transfer'#234'ncia de Cr'#233'dito'
      FieldName = 'CST_TRANSFERENCIA_CREDITO'
      Origin = 'CST_TRANSFERENCIA_CREDITO'
      Size = 1
    end
    object fdqryLISTA_CSTCST_DIFERIMENTO: TStringField
      DisplayLabel = 'Diferimento'
      FieldName = 'CST_DIFERIMENTO'
      Origin = 'CST_DIFERIMENTO'
      Size = 1
    end
    object fdqryLISTA_CSTCST_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CST_STATUS'
      Origin = 'CST_STATUS'
      Size = 1
    end
    object fdqryLISTA_CSTCST_CPRES_IBS_ZFM: TStringField
      DisplayLabel = 'Cr'#233'dito Presumido IBS ZFM'
      FieldName = 'CST_CPRES_IBS_ZFM'
      Origin = 'CST_CPRES_IBS_ZFM'
      Size = 1
    end
    object fdqryLISTA_CSTCST_AJUSTE_CREDITO: TStringField
      DisplayLabel = 'Ajuste Cr'#233'dito'
      FieldName = 'CST_AJUSTE_CREDITO'
      Origin = 'CST_AJUSTE_CREDITO'
      Size = 1
    end
    object fdqryLISTA_CSTCST_MONOFASICA: TStringField
      DisplayLabel = 'Monof'#225'sica'
      FieldName = 'CST_MONOFASICA'
      Origin = 'CST_MONOFASICA'
      Size = 1
    end
  end
  object dsLISTA_CST: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CST
    Left = 288
    Top = 120
  end
end
