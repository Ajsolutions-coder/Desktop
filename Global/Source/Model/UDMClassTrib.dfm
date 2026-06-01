object DMClassTrib: TDMClassTrib
  Height = 480
  Width = 640
  object fdtransClassTrib: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 56
    Top = 24
  end
  object fdqryPESQUISA_CLASS_TRIB: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtransClassTrib
    SQL.Strings = (
      'SELECT'
      
        '  TB_CST.CST_CODIGO || '#39' - '#39' || TB_CST.CST_DESCRICAO AS SITUACAO' +
        ','
      '  TB_CLASS_TRIB.*,'
      '  TB_CST.*'
      'FROM TB_CLASS_TRIB'
      'LEFT JOIN TB_CST'
      '  ON TB_CST.CST_CODIGO = TB_CLASS_TRIB.CTRB_CST'
      'where '
      '  TB_CST.CST_STATUS = '#39'A'#39
      '  and'
      '   TB_CLASS_TRIB.CTRB_STATUS = '#39'A'#39
      'ORDER BY TB_CLASS_TRIB.CTRB_CST, TB_CLASS_TRIB.CTRB_CODIGO;')
    Left = 168
    Top = 201
    object fdqryPESQUISA_CLASS_TRIBCTRB_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CTRB_STATUS'
      Origin = 'CTRB_STATUS'
      Size = 1
    end
    object fdqryPESQUISA_CLASS_TRIBCTRB_CODIGO: TStringField
      DisplayLabel = 'CClassTrib'
      FieldName = 'CTRB_CODIGO'
      Origin = 'CTRB_CODIGO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_CLASS_TRIBCTRB_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Classifica'#231#227'o Tribut'#225'ria'
      FieldName = 'CTRB_DESCRICAO'
      Origin = 'CTRB_DESCRICAO'
      Size = 1000
    end
    object fdqryPESQUISA_CLASS_TRIBCTRB_PERC_REDUCAO_IBS: TBCDField
      DisplayLabel = 'Redu'#231#227'o IBS (%)'
      FieldName = 'CTRB_PERC_REDUCAO_IBS'
      Origin = 'CTRB_PERC_REDUCAO_IBS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_CLASS_TRIBCTRB_PERC_REDUCAO_CBS: TBCDField
      DisplayLabel = 'Redu'#231#227'o CBS (%)'
      FieldName = 'CTRB_PERC_REDUCAO_CBS'
      Origin = 'CTRB_PERC_REDUCAO_CBS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_CLASS_TRIBCTRB_REDUCAO_BC: TStringField
      DisplayLabel = 'Redu'#231#227'o de BC'
      FieldName = 'CTRB_REDUCAO_BC'
      Origin = 'CTRB_REDUCAO_BC'
      Size = 1
    end
    object fdqryPESQUISA_CLASS_TRIBCTRB_TRIBUTACAO_REGULAR: TStringField
      DisplayLabel = 'Tributa'#231#227'o Regular'
      FieldName = 'CTRB_TRIBUTACAO_REGULAR'
      Origin = 'CTRB_TRIBUTACAO_REGULAR'
      Size = 1
    end
    object fdqryPESQUISA_CLASS_TRIBCTRB_CREDITO_PRESUMIDO: TStringField
      DisplayLabel = 'Cr'#233'dito Presumido'
      FieldName = 'CTRB_CREDITO_PRESUMIDO'
      Origin = 'CTRB_CREDITO_PRESUMIDO'
      Size = 1
    end
    object fdqryPESQUISA_CLASS_TRIBCTRB_ESTORNO_CREDITO: TStringField
      DisplayLabel = 'Estorno Cr'#233'dito'
      FieldName = 'CTRB_ESTORNO_CREDITO'
      Origin = 'CTRB_ESTORNO_CREDITO'
      Size = 1
    end
    object fdqryPESQUISA_CLASS_TRIBCST_STATUS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status CST'
      FieldName = 'CST_STATUS'
      Origin = 'CST_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryPESQUISA_CLASS_TRIBCTRB_CST: TStringField
      DisplayLabel = 'CST'
      FieldName = 'CTRB_CST'
      Origin = 'CTRB_CST'
      Required = True
      Size = 10
    end
    object fdqryPESQUISA_CLASS_TRIBCST_CODIGO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'CST'
      FieldName = 'CST_CODIGO'
      Origin = 'CST_CODIGO'
      ProviderFlags = []
      ReadOnly = True
      Size = 3
    end
    object fdqryPESQUISA_CLASS_TRIBCST_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Situa'#231#227'o Tribut'#225'ria'
      FieldName = 'CST_DESCRICAO'
      Origin = 'CST_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 500
    end
    object fdqryPESQUISA_CLASS_TRIBCST_EXIGE_TRIBUTACAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Exige Tributa'#231#227'o'
      FieldName = 'CST_EXIGE_TRIBUTACAO'
      Origin = 'CST_EXIGE_TRIBUTACAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryPESQUISA_CLASS_TRIBCST_REDUCAO_BC: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Redu'#231#227'o BC'
      FieldName = 'CST_REDUCAO_BC'
      Origin = 'CST_REDUCAO_BC'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryPESQUISA_CLASS_TRIBCST_REDUCAO_ALIQUOTA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Redu'#231#227'o Al'#237'quota'
      FieldName = 'CST_REDUCAO_ALIQUOTA'
      Origin = 'CST_REDUCAO_ALIQUOTA'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryPESQUISA_CLASS_TRIBCST_TRANSFERENCIA_CREDITO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Transfer'#234'ncia de Cr'#233'dito'
      FieldName = 'CST_TRANSFERENCIA_CREDITO'
      Origin = 'CST_TRANSFERENCIA_CREDITO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryPESQUISA_CLASS_TRIBCST_DIFERIMENTO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Diferimento'
      FieldName = 'CST_DIFERIMENTO'
      Origin = 'CST_DIFERIMENTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryPESQUISA_CLASS_TRIBCST_MONOFASICA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Monof'#225'sica'
      FieldName = 'CST_MONOFASICA'
      Origin = 'CST_MONOFASICA'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryPESQUISA_CLASS_TRIBCST_CPRES_IBS_ZFM: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cr'#233'dito Presumido IBS ZFM'
      FieldName = 'CST_CPRES_IBS_ZFM'
      Origin = 'CST_CPRES_IBS_ZFM'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryPESQUISA_CLASS_TRIBCST_AJUSTE_CREDITO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Ajuste Cr'#233'dito'
      FieldName = 'CST_AJUSTE_CREDITO'
      Origin = 'CST_AJUSTE_CREDITO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryPESQUISA_CLASS_TRIBCTRB_NFE: TStringField
      DisplayLabel = 'NF-e'
      FieldName = 'CTRB_NFE'
      Origin = 'CTRB_NFE'
      Size = 1
    end
    object fdqryPESQUISA_CLASS_TRIBCTRB_NFCE: TStringField
      DisplayLabel = 'NFC-e'
      FieldName = 'CTRB_NFCE'
      Origin = 'CTRB_NFCE'
      Size = 1
    end
    object fdqryPESQUISA_CLASS_TRIBCTRB_CTE: TStringField
      DisplayLabel = 'CT-e'
      FieldName = 'CTRB_CTE'
      Origin = 'CTRB_CTE'
      Size = 1
    end
    object fdqryPESQUISA_CLASS_TRIBCTRB_CTE_OS: TStringField
      DisplayLabel = 'CTe-OS'
      FieldName = 'CTRB_CTE_OS'
      Origin = 'CTRB_CTE_OS'
      Size = 1
    end
    object fdqryPESQUISA_CLASS_TRIBCTRB_NF3E: TStringField
      DisplayLabel = 'NF3-e'
      FieldName = 'CTRB_NF3E'
      Origin = 'CTRB_NF3E'
      Size = 1
    end
    object fdqryPESQUISA_CLASS_TRIBCTRB_BPE: TStringField
      DisplayLabel = 'BP-e'
      FieldName = 'CTRB_BPE'
      Origin = 'CTRB_BPE'
      Size = 1
    end
    object fdqryPESQUISA_CLASS_TRIBCTRB_NFCOM: TStringField
      DisplayLabel = 'NFCom'
      FieldName = 'CTRB_NFCOM'
      Origin = 'CTRB_NFCOM'
      Size = 1
    end
    object fdqryPESQUISA_CLASS_TRIBCTRB_NFSE: TStringField
      DisplayLabel = 'NFS-e'
      FieldName = 'CTRB_NFSE'
      Origin = 'CTRB_NFSE'
      Size = 1
    end
    object fdqryPESQUISA_CLASS_TRIBCTRB_BPE_TM: TStringField
      DisplayLabel = 'BPe-TM'
      FieldName = 'CTRB_BPE_TM'
      Origin = 'CTRB_BPE_TM'
      Size = 1
    end
    object fdqryPESQUISA_CLASS_TRIBCTRB_BPE_TA: TStringField
      DisplayLabel = 'BPe-TA'
      FieldName = 'CTRB_BPE_TA'
      Origin = 'CTRB_BPE_TA'
      Size = 1
    end
    object fdqryPESQUISA_CLASS_TRIBCTRB_NFAG: TStringField
      DisplayLabel = 'NFAg'
      FieldName = 'CTRB_NFAG'
      Origin = 'CTRB_NFAG'
      Size = 1
    end
    object fdqryPESQUISA_CLASS_TRIBCTRB_NFSVIA: TStringField
      DisplayLabel = 'NFSVia'
      FieldName = 'CTRB_NFSVIA'
      Origin = 'CTRB_NFSVIA'
      Size = 1
    end
    object fdqryPESQUISA_CLASS_TRIBCTRB_NFABI: TStringField
      DisplayLabel = 'NFAbi'
      FieldName = 'CTRB_NFABI'
      Origin = 'CTRB_NFABI'
      Size = 1
    end
    object fdqryPESQUISA_CLASS_TRIBCTRB_NFGAS: TStringField
      DisplayLabel = 'NFGas'
      FieldName = 'CTRB_NFGAS'
      Origin = 'CTRB_NFGAS'
      Size = 1
    end
    object fdqryPESQUISA_CLASS_TRIBCTRB_DERE: TStringField
      DisplayLabel = 'DERE'
      FieldName = 'CTRB_DERE'
      Origin = 'CTRB_DERE'
      Size = 1
    end
    object fdqryPESQUISA_CLASS_TRIBSITUACAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Situa'#231#227'o Tribut'#225'ria'
      FieldName = 'SITUACAO'
      Origin = 'SITUACAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 506
    end
    object fdqryPESQUISA_CLASS_TRIBCTRB_LEGISLACAO: TStringField
      DisplayLabel = 'Legisla'#231#227'o'
      FieldName = 'CTRB_LEGISLACAO'
      Origin = 'CTRB_LEGISLACAO'
      Size = 200
    end
    object fdqryPESQUISA_CLASS_TRIBCTRB_TIPO_ALIQ: TStringField
      DisplayLabel = 'Tipo Aliquota'
      FieldName = 'CTRB_TIPO_ALIQ'
      Origin = 'CTRB_TIPO_ALIQ'
    end
    object fdqryPESQUISA_CLASS_TRIBCTRB_ANEXO: TIntegerField
      DisplayLabel = 'Anexo'
      FieldName = 'CTRB_ANEXO'
      Origin = 'CTRB_ANEXO'
    end
  end
  object dsPESQUISA_CLASS_TRIB: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_CLASS_TRIB
    Left = 168
    Top = 265
  end
  object fdqryTB_CLASS_TRIB: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtransClassTrib
    SQL.Strings = (
      'select * from tb_CLASS_TRIB'
      'where tb_CLASS_TRIB.ctrb_codigo = :ctrb_codigo')
    Left = 176
    Top = 64
    ParamData = <
      item
        Name = 'CTRB_CODIGO'
        DataType = ftString
        ParamType = ptInput
        Size = 20
        Value = Null
      end>
    object fdqryTB_CLASS_TRIBCTRB_CODIGO: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CTRB_CODIGO'
      Origin = 'CTRB_CODIGO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CLASS_TRIBCTRB_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'CTRB_DESCRICAO'
      Origin = 'CTRB_DESCRICAO'
      Size = 1000
    end
    object fdqryTB_CLASS_TRIBCTRB_REDUCAO_BC: TStringField
      DisplayLabel = 'Redu'#231#227'o BC'
      FieldName = 'CTRB_REDUCAO_BC'
      Origin = 'CTRB_REDUCAO_BC'
      Size = 1
    end
    object fdqryTB_CLASS_TRIBCTRB_TRIBUTACAO_REGULAR: TStringField
      DisplayLabel = 'Tributa'#231#227'o Regular'
      FieldName = 'CTRB_TRIBUTACAO_REGULAR'
      Origin = 'CTRB_TRIBUTACAO_REGULAR'
      Size = 1
    end
    object fdqryTB_CLASS_TRIBCTRB_CREDITO_PRESUMIDO: TStringField
      DisplayLabel = 'Cr'#233'dito Presumido'
      FieldName = 'CTRB_CREDITO_PRESUMIDO'
      Origin = 'CTRB_CREDITO_PRESUMIDO'
      Size = 1
    end
    object fdqryTB_CLASS_TRIBCTRB_PERC_REDUCAO_IBS: TBCDField
      DisplayLabel = 'Redu'#231#227'o IBS (%)'
      FieldName = 'CTRB_PERC_REDUCAO_IBS'
      Origin = 'CTRB_PERC_REDUCAO_IBS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CLASS_TRIBCTRB_PERC_REDUCAO_CBS: TBCDField
      DisplayLabel = 'Redu'#231#227'o CBS (%)'
      FieldName = 'CTRB_PERC_REDUCAO_CBS'
      Origin = 'CTRB_PERC_REDUCAO_CBS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CLASS_TRIBCTRB_CST: TStringField
      DisplayLabel = 'CST'
      FieldName = 'CTRB_CST'
      Origin = 'CTRB_CST'
      Required = True
      Size = 10
    end
    object fdqryTB_CLASS_TRIBCTRB_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CTRB_STATUS'
      Origin = 'CTRB_STATUS'
      Size = 1
    end
    object fdqryTB_CLASS_TRIBCTRB_ESTORNO_CREDITO: TStringField
      DisplayLabel = 'Estorno Cr'#233'dito'
      FieldName = 'CTRB_ESTORNO_CREDITO'
      Origin = 'CTRB_ESTORNO_CREDITO'
      Size = 1
    end
    object fdqryTB_CLASS_TRIBCTRB_NFE: TStringField
      DisplayLabel = 'NF-e'
      FieldName = 'CTRB_NFE'
      Origin = 'CTRB_NFE'
      Size = 1
    end
    object fdqryTB_CLASS_TRIBCTRB_NFCE: TStringField
      DisplayLabel = 'NFC-e'
      FieldName = 'CTRB_NFCE'
      Origin = 'CTRB_NFCE'
      Size = 1
    end
    object fdqryTB_CLASS_TRIBCTRB_CTE: TStringField
      DisplayLabel = 'CT-e'
      FieldName = 'CTRB_CTE'
      Origin = 'CTRB_CTE'
      Size = 1
    end
    object fdqryTB_CLASS_TRIBCTRB_CTE_OS: TStringField
      DisplayLabel = 'CTe-OS'
      FieldName = 'CTRB_CTE_OS'
      Origin = 'CTRB_CTE_OS'
      Size = 1
    end
    object fdqryTB_CLASS_TRIBCTRB_NF3E: TStringField
      DisplayLabel = 'NF3-e'
      FieldName = 'CTRB_NF3E'
      Origin = 'CTRB_NF3E'
      Size = 1
    end
    object fdqryTB_CLASS_TRIBCTRB_BPE: TStringField
      DisplayLabel = 'BP-e'
      FieldName = 'CTRB_BPE'
      Origin = 'CTRB_BPE'
      Size = 1
    end
    object fdqryTB_CLASS_TRIBCTRB_NFCOM: TStringField
      DisplayLabel = 'NFCom'
      FieldName = 'CTRB_NFCOM'
      Origin = 'CTRB_NFCOM'
      Size = 1
    end
    object fdqryTB_CLASS_TRIBCTRB_NFSE: TStringField
      DisplayLabel = 'NFS-e'
      FieldName = 'CTRB_NFSE'
      Origin = 'CTRB_NFSE'
      Size = 1
    end
    object fdqryTB_CLASS_TRIBCTRB_BPE_TM: TStringField
      DisplayLabel = 'BPe-TM'
      FieldName = 'CTRB_BPE_TM'
      Origin = 'CTRB_BPE_TM'
      Size = 1
    end
    object fdqryTB_CLASS_TRIBCTRB_BPE_TA: TStringField
      DisplayLabel = 'BPe-TA'
      FieldName = 'CTRB_BPE_TA'
      Origin = 'CTRB_BPE_TA'
      Size = 1
    end
    object fdqryTB_CLASS_TRIBCTRB_NFAG: TStringField
      DisplayLabel = 'NFAg'
      FieldName = 'CTRB_NFAG'
      Origin = 'CTRB_NFAG'
      Size = 1
    end
    object fdqryTB_CLASS_TRIBCTRB_NFSVIA: TStringField
      DisplayLabel = 'NFSVia'
      FieldName = 'CTRB_NFSVIA'
      Origin = 'CTRB_NFSVIA'
      Size = 1
    end
    object fdqryTB_CLASS_TRIBCTRB_NFABI: TStringField
      DisplayLabel = 'NFAbi'
      FieldName = 'CTRB_NFABI'
      Origin = 'CTRB_NFABI'
      Size = 1
    end
    object fdqryTB_CLASS_TRIBCTRB_NFGAS: TStringField
      DisplayLabel = 'NFGas'
      FieldName = 'CTRB_NFGAS'
      Origin = 'CTRB_NFGAS'
      Size = 1
    end
    object fdqryTB_CLASS_TRIBCTRB_DERE: TStringField
      DisplayLabel = 'DERE'
      FieldName = 'CTRB_DERE'
      Origin = 'CTRB_DERE'
      Size = 1
    end
    object fdqryTB_CLASS_TRIBCTRB_LEGISLACAO: TStringField
      DisplayLabel = 'URL Legisla'#231#227'o'
      FieldName = 'CTRB_LEGISLACAO'
      Origin = 'CTRB_LEGISLACAO'
      Size = 200
    end
    object fdqryTB_CLASS_TRIBCTRB_TIPO_ALIQ: TStringField
      DisplayLabel = 'Tipo Aliquota'
      FieldName = 'CTRB_TIPO_ALIQ'
      Origin = 'CTRB_TIPO_ALIQ'
    end
    object fdqryTB_CLASS_TRIBCTRB_ANEXO: TIntegerField
      DisplayLabel = 'Anexo'
      FieldName = 'CTRB_ANEXO'
      Origin = 'CTRB_ANEXO'
    end
  end
  object dsTB_CLASS_TRIB: TDataSource
    DataSet = fdqryTB_CLASS_TRIB
    Left = 176
    Top = 128
  end
  object fdqryLISTA_CLASS_TRIB: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtransClassTrib
    SQL.Strings = (
      'SELECT'
      
        '  TB_CST.CST_CODIGO || '#39' - '#39' || TB_CST.CST_DESCRICAO AS SITUACAO' +
        ','
      '  TB_CLASS_TRIB.*,'
      '  TB_CST.*'
      'FROM TB_CLASS_TRIB'
      'LEFT JOIN TB_CST'
      '  ON TB_CST.CST_CODIGO = TB_CLASS_TRIB.CTRB_CST    '
      'ORDER BY TB_CLASS_TRIB.CTRB_CST, TB_CLASS_TRIB.CTRB_CODIGO;')
    Left = 320
    Top = 65
    object fdqryLISTA_CLASS_TRIBCTRB_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CTRB_STATUS'
      Origin = 'CTRB_STATUS'
      Size = 1
    end
    object fdqryLISTA_CLASS_TRIBCTRB_CODIGO: TStringField
      DisplayLabel = 'CClassTrib'
      FieldName = 'CTRB_CODIGO'
      Origin = 'CTRB_CODIGO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CLASS_TRIBCTRB_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Classifica'#231#227'o Tribut'#225'ria'
      FieldName = 'CTRB_DESCRICAO'
      Origin = 'CTRB_DESCRICAO'
      Size = 1000
    end
    object fdqryLISTA_CLASS_TRIBCTRB_PERC_REDUCAO_IBS: TBCDField
      DisplayLabel = 'Redu'#231#227'o IBS (%)'
      FieldName = 'CTRB_PERC_REDUCAO_IBS'
      Origin = 'CTRB_PERC_REDUCAO_IBS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CLASS_TRIBCTRB_PERC_REDUCAO_CBS: TBCDField
      DisplayLabel = 'Redu'#231#227'o CBS (%)'
      FieldName = 'CTRB_PERC_REDUCAO_CBS'
      Origin = 'CTRB_PERC_REDUCAO_CBS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CLASS_TRIBCTRB_REDUCAO_BC: TStringField
      DisplayLabel = 'Redu'#231#227'o de BC'
      FieldName = 'CTRB_REDUCAO_BC'
      Origin = 'CTRB_REDUCAO_BC'
      Size = 1
    end
    object fdqryLISTA_CLASS_TRIBCTRB_TRIBUTACAO_REGULAR: TStringField
      DisplayLabel = 'Tributa'#231#227'o Regular'
      FieldName = 'CTRB_TRIBUTACAO_REGULAR'
      Origin = 'CTRB_TRIBUTACAO_REGULAR'
      Size = 1
    end
    object fdqryLISTA_CLASS_TRIBCTRB_CREDITO_PRESUMIDO: TStringField
      DisplayLabel = 'Cr'#233'dito Presumido'
      FieldName = 'CTRB_CREDITO_PRESUMIDO'
      Origin = 'CTRB_CREDITO_PRESUMIDO'
      Size = 1
    end
    object fdqryLISTA_CLASS_TRIBCTRB_ESTORNO_CREDITO: TStringField
      DisplayLabel = 'Estorno Cr'#233'dito'
      FieldName = 'CTRB_ESTORNO_CREDITO'
      Origin = 'CTRB_ESTORNO_CREDITO'
      Size = 1
    end
    object fdqryLISTA_CLASS_TRIBCST_STATUS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status CST'
      FieldName = 'CST_STATUS'
      Origin = 'CST_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_CLASS_TRIBCTRB_CST: TStringField
      DisplayLabel = 'CST'
      FieldName = 'CTRB_CST'
      Origin = 'CTRB_CST'
      Required = True
      Size = 10
    end
    object fdqryLISTA_CLASS_TRIBCST_CODIGO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'CST'
      FieldName = 'CST_CODIGO'
      Origin = 'CST_CODIGO'
      ProviderFlags = []
      ReadOnly = True
      Size = 3
    end
    object fdqryLISTA_CLASS_TRIBCST_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Situa'#231#227'o Tribut'#225'ria'
      FieldName = 'CST_DESCRICAO'
      Origin = 'CST_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 500
    end
    object fdqryLISTA_CLASS_TRIBCST_EXIGE_TRIBUTACAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Exige Tributa'#231#227'o'
      FieldName = 'CST_EXIGE_TRIBUTACAO'
      Origin = 'CST_EXIGE_TRIBUTACAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_CLASS_TRIBCST_REDUCAO_BC: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Redu'#231#227'o BC'
      FieldName = 'CST_REDUCAO_BC'
      Origin = 'CST_REDUCAO_BC'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_CLASS_TRIBCST_REDUCAO_ALIQUOTA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Redu'#231#227'o Al'#237'quota'
      FieldName = 'CST_REDUCAO_ALIQUOTA'
      Origin = 'CST_REDUCAO_ALIQUOTA'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_CLASS_TRIBCST_TRANSFERENCIA_CREDITO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Transfer'#234'ncia de Cr'#233'dito'
      FieldName = 'CST_TRANSFERENCIA_CREDITO'
      Origin = 'CST_TRANSFERENCIA_CREDITO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_CLASS_TRIBCST_DIFERIMENTO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Diferimento'
      FieldName = 'CST_DIFERIMENTO'
      Origin = 'CST_DIFERIMENTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_CLASS_TRIBCST_MONOFASICA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Monof'#225'sica'
      FieldName = 'CST_MONOFASICA'
      Origin = 'CST_MONOFASICA'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_CLASS_TRIBCST_CPRES_IBS_ZFM: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cr'#233'dito Presumido IBS ZFM'
      FieldName = 'CST_CPRES_IBS_ZFM'
      Origin = 'CST_CPRES_IBS_ZFM'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_CLASS_TRIBCST_AJUSTE_CREDITO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Ajuste Cr'#233'dito'
      FieldName = 'CST_AJUSTE_CREDITO'
      Origin = 'CST_AJUSTE_CREDITO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_CLASS_TRIBCTRB_NFE: TStringField
      DisplayLabel = 'NF-e'
      FieldName = 'CTRB_NFE'
      Origin = 'CTRB_NFE'
      Size = 1
    end
    object fdqryLISTA_CLASS_TRIBCTRB_NFCE: TStringField
      DisplayLabel = 'NFC-e'
      FieldName = 'CTRB_NFCE'
      Origin = 'CTRB_NFCE'
      Size = 1
    end
    object fdqryLISTA_CLASS_TRIBCTRB_CTE: TStringField
      DisplayLabel = 'CT-e'
      FieldName = 'CTRB_CTE'
      Origin = 'CTRB_CTE'
      Size = 1
    end
    object fdqryLISTA_CLASS_TRIBCTRB_CTE_OS: TStringField
      DisplayLabel = 'CTe-OS'
      FieldName = 'CTRB_CTE_OS'
      Origin = 'CTRB_CTE_OS'
      Size = 1
    end
    object fdqryLISTA_CLASS_TRIBCTRB_NF3E: TStringField
      DisplayLabel = 'NF3-e'
      FieldName = 'CTRB_NF3E'
      Origin = 'CTRB_NF3E'
      Size = 1
    end
    object fdqryLISTA_CLASS_TRIBCTRB_BPE: TStringField
      DisplayLabel = 'BP-e'
      FieldName = 'CTRB_BPE'
      Origin = 'CTRB_BPE'
      Size = 1
    end
    object fdqryLISTA_CLASS_TRIBCTRB_NFCOM: TStringField
      DisplayLabel = 'NFCom'
      FieldName = 'CTRB_NFCOM'
      Origin = 'CTRB_NFCOM'
      Size = 1
    end
    object fdqryLISTA_CLASS_TRIBCTRB_NFSE: TStringField
      DisplayLabel = 'NFS-e'
      FieldName = 'CTRB_NFSE'
      Origin = 'CTRB_NFSE'
      Size = 1
    end
    object fdqryLISTA_CLASS_TRIBCTRB_BPE_TM: TStringField
      DisplayLabel = 'BPe-TM'
      FieldName = 'CTRB_BPE_TM'
      Origin = 'CTRB_BPE_TM'
      Size = 1
    end
    object fdqryLISTA_CLASS_TRIBCTRB_BPE_TA: TStringField
      DisplayLabel = 'BPe-TA'
      FieldName = 'CTRB_BPE_TA'
      Origin = 'CTRB_BPE_TA'
      Size = 1
    end
    object fdqryLISTA_CLASS_TRIBCTRB_NFAG: TStringField
      DisplayLabel = 'NFAg'
      FieldName = 'CTRB_NFAG'
      Origin = 'CTRB_NFAG'
      Size = 1
    end
    object fdqryLISTA_CLASS_TRIBCTRB_NFSVIA: TStringField
      DisplayLabel = 'NFSVia'
      FieldName = 'CTRB_NFSVIA'
      Origin = 'CTRB_NFSVIA'
      Size = 1
    end
    object fdqryLISTA_CLASS_TRIBCTRB_NFABI: TStringField
      DisplayLabel = 'NFAbi'
      FieldName = 'CTRB_NFABI'
      Origin = 'CTRB_NFABI'
      Size = 1
    end
    object fdqryLISTA_CLASS_TRIBCTRB_NFGAS: TStringField
      DisplayLabel = 'NFGas'
      FieldName = 'CTRB_NFGAS'
      Origin = 'CTRB_NFGAS'
      Size = 1
    end
    object fdqryLISTA_CLASS_TRIBCTRB_DERE: TStringField
      DisplayLabel = 'DERE'
      FieldName = 'CTRB_DERE'
      Origin = 'CTRB_DERE'
      Size = 1
    end
    object fdqryLISTA_CLASS_TRIBSITUACAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Situa'#231#227'o Tribut'#225'ria'
      FieldName = 'SITUACAO'
      Origin = 'SITUACAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 506
    end
    object fdqryLISTA_CLASS_TRIBCTRB_ANEXO: TIntegerField
      DisplayLabel = 'Anexo'
      FieldName = 'CTRB_ANEXO'
      Origin = 'CTRB_ANEXO'
    end
    object fdqryLISTA_CLASS_TRIBCTRB_LEGISLACAO: TStringField
      DisplayLabel = 'Legisla'#231#227'o'
      FieldName = 'CTRB_LEGISLACAO'
      Origin = 'CTRB_LEGISLACAO'
      Size = 200
    end
    object fdqryLISTA_CLASS_TRIBCTRB_TIPO_ALIQ: TStringField
      DisplayLabel = 'Tipo Aliquota'
      FieldName = 'CTRB_TIPO_ALIQ'
      Origin = 'CTRB_TIPO_ALIQ'
    end
  end
  object dsLITA_CLASS_TRIB: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CLASS_TRIB
    Left = 320
    Top = 129
  end
  object fdqryANEXO_NCM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtransClassTrib
    SQL.Strings = (
      'select '
      '  tb_anexos.*,'
      '  tb_ncm.ncm_descricao '
      'from tb_anexos'
      
        'left outer join tb_ncm on (tb_anexos.anx_ncm_nbs = tb_ncm.ncm_co' +
        'digo)'
      'where'
      '  tb_anexos.anx_codigo = :anx_codigo '
      'order by  tb_anexos.anx_ncm_nbs')
    Left = 360
    Top = 200
    ParamData = <
      item
        Name = 'ANX_CODIGO'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end>
    object fdqryANEXO_NCMANX_CODIGO: TIntegerField
      DisplayLabel = 'Anexo'
      FieldName = 'ANX_CODIGO'
      Origin = 'ANX_CODIGO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryANEXO_NCMANX_NCM_NBS: TStringField
      DisplayLabel = 'NCM / NBS'
      FieldName = 'ANX_NCM_NBS'
      Origin = 'ANX_NCM_NBS'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 10
    end
    object fdqryANEXO_NCMANX_TIPO_ANEXO: TStringField
      DisplayLabel = 'Tipo Anexo'
      FieldName = 'ANX_TIPO_ANEXO'
      Origin = 'ANX_TIPO_ANEXO'
      Size = 10
    end
    object fdqryANEXO_NCMANX_INICIO_VIG: TSQLTimeStampField
      DisplayLabel = 'In'#237'cio Vig'#234'ncia'
      FieldName = 'ANX_INICIO_VIG'
      Origin = 'ANX_INICIO_VIG'
    end
    object fdqryANEXO_NCMANX_FIM_VIG: TSQLTimeStampField
      DisplayLabel = 'Fim Vig'#234'ncia'
      FieldName = 'ANX_FIM_VIG'
      Origin = 'ANX_FIM_VIG'
    end
    object fdqryANEXO_NCMNCM_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o NCM'
      FieldName = 'NCM_DESCRICAO'
      Origin = 'NCM_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2000
    end
  end
  object dsANEXO_NCM: TDataSource
    AutoEdit = False
    DataSet = fdqryANEXO_NCM
    Left = 360
    Top = 264
  end
end
