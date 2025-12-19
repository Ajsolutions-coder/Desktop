object DMEstado: TDMEstado
  Height = 466
  Width = 838
  object fdtrnsEstado: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 32
  end
  object fdqryLISTA_ESTADO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEstado
    SQL.Strings = (
      'select '
      '    tb_estado.est_id,'
      '    tb_estado.est_nome,'
      '    tb_estado.est_pais,'
      '    tb_estado.est_sigla,'
      '    tb_estado.est_regiao,'
      '    tb_estado.est_icms_aliq,'
      '    tb_estado.est_icms_aliq_cons_final,'
      '    tb_estado.est_fcp_aliq'
      'from tb_estado'
      'order by tb_estado.est_nome')
    Left = 80
    Top = 104
    object fdqryLISTA_ESTADOEST_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'EST_ID'
      Origin = 'EST_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ESTADOEST_NOME: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'EST_NOME'
      Origin = 'EST_NOME'
      Size = 50
    end
    object fdqryLISTA_ESTADOEST_PAIS: TIntegerField
      DisplayLabel = 'Pa'#237's'
      FieldName = 'EST_PAIS'
      Origin = 'EST_PAIS'
    end
    object fdqryLISTA_ESTADOEST_SIGLA: TStringField
      DisplayLabel = 'Sigla'
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      Size = 2
    end
    object fdqryLISTA_ESTADOEST_REGIAO: TStringField
      DisplayLabel = 'Regi'#227'o'
      FieldName = 'EST_REGIAO'
      Origin = 'EST_REGIAO'
    end
    object fdqryLISTA_ESTADOEST_ICMS_ALIQ: TBCDField
      DisplayLabel = 'Al'#237'quota'
      FieldName = 'EST_ICMS_ALIQ'
      Origin = 'EST_ICMS_ALIQ'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ESTADOEST_ICMS_ALIQ_CONS_FINAL: TBCDField
      DisplayLabel = 'Al'#237'q. Destino'
      FieldName = 'EST_ICMS_ALIQ_CONS_FINAL'
      Origin = 'EST_ICMS_ALIQ_CONS_FINAL'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ESTADOEST_FCP_ALIQ: TBCDField
      DisplayLabel = 'FCP(%)'
      FieldName = 'EST_FCP_ALIQ'
      Origin = 'EST_FCP_ALIQ'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_ESTADO: TDataSource
    DataSet = fdqryLISTA_ESTADO
    Left = 80
    Top = 153
  end
  object fdqryTB_ESTADO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEstado
    SQL.Strings = (
      'select '
      '    tb_estado.est_id,'
      '    tb_estado.est_nome,'
      '    tb_estado.est_pais,'
      '    tb_estado.est_sigla,'
      '    tb_estado.est_regiao,'
      '    tb_estado.est_icms_aliq,'
      '    tb_estado.est_icms_aliq_cons_final,'
      '    tb_estado.est_fcp_aliq'
      'from tb_estado'
      'where '
      '   ('
      '      (tb_estado.est_id = :est_id)'
      '   )')
    Left = 195
    Top = 104
    ParamData = <
      item
        Name = 'EST_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_ESTADOEST_ID: TIntegerField
      FieldName = 'EST_ID'
      Origin = 'EST_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ESTADOEST_NOME: TStringField
      FieldName = 'EST_NOME'
      Origin = 'EST_NOME'
      Size = 50
    end
    object fdqryTB_ESTADOEST_PAIS: TIntegerField
      FieldName = 'EST_PAIS'
      Origin = 'EST_PAIS'
    end
    object fdqryTB_ESTADOEST_SIGLA: TStringField
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      Size = 2
    end
    object fdqryTB_ESTADOEST_REGIAO: TStringField
      FieldName = 'EST_REGIAO'
      Origin = 'EST_REGIAO'
    end
    object fdqryTB_ESTADOEST_ICMS_ALIQ: TBCDField
      FieldName = 'EST_ICMS_ALIQ'
      Origin = 'EST_ICMS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ESTADOEST_ICMS_ALIQ_CONS_FINAL: TBCDField
      FieldName = 'EST_ICMS_ALIQ_CONS_FINAL'
      Origin = 'EST_ICMS_ALIQ_CONS_FINAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ESTADOEST_FCP_ALIQ: TBCDField
      FieldName = 'EST_FCP_ALIQ'
      Origin = 'EST_FCP_ALIQ'
      Precision = 18
      Size = 2
    end
  end
  object dsTB_ESTADO: TDataSource
    DataSet = fdqryTB_ESTADO
    Left = 195
    Top = 153
  end
  object fdqryLISTA_PAIS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEstado
    SQL.Strings = (
      'select '
      '    tb_pais.pai_id,'
      '    tb_pais.pai_sigla,'
      '    tb_pais.pai_nome,'
      '    tb_pais.pai_codigo'
      'from tb_pais')
    Left = 80
    Top = 206
    object fdqryLISTA_PAISPAI_ID: TIntegerField
      FieldName = 'PAI_ID'
      Origin = 'PAI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PAISPAI_SIGLA: TStringField
      FieldName = 'PAI_SIGLA'
      Origin = 'PAI_SIGLA'
      Required = True
      FixedChar = True
      Size = 2
    end
    object fdqryLISTA_PAISPAI_NOME: TStringField
      FieldName = 'PAI_NOME'
      Origin = 'PAI_NOME'
      Required = True
      Size = 50
    end
    object fdqryLISTA_PAISPAI_CODIGO: TStringField
      FieldName = 'PAI_CODIGO'
      Origin = 'PAI_CODIGO'
      Size = 10
    end
  end
  object dsLISTA_PAIS: TDataSource
    DataSet = fdqryLISTA_PAIS
    Left = 80
    Top = 260
  end
  object fdqryPESQUISA_ESTADO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEstado
    SQL.Strings = (
      'select '
      '    tb_estado.est_id,'
      '    tb_estado.est_nome,'
      '    tb_estado.est_pais,'
      '    tb_estado.est_sigla,'
      '    tb_estado.est_regiao,'
      '    tb_estado.est_icms_aliq,'
      '    tb_estado.est_icms_aliq_cons_final,'
      '    tb_estado.est_fcp_aliq'
      'from tb_estado'
      'order by tb_estado.est_nome')
    Left = 328
    Top = 112
    object fdqryPESQUISA_ESTADOEST_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'EST_ID'
      Origin = 'EST_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_ESTADOEST_NOME: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'EST_NOME'
      Origin = 'EST_NOME'
      Size = 50
    end
    object fdqryPESQUISA_ESTADOEST_PAIS: TIntegerField
      DisplayLabel = 'Pa'#237's'
      FieldName = 'EST_PAIS'
      Origin = 'EST_PAIS'
    end
    object fdqryPESQUISA_ESTADOEST_SIGLA: TStringField
      DisplayLabel = 'Sigla'
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      Size = 2
    end
    object fdqryPESQUISA_ESTADOEST_REGIAO: TStringField
      DisplayLabel = 'Regi'#227'o'
      FieldName = 'EST_REGIAO'
      Origin = 'EST_REGIAO'
    end
    object fdqryPESQUISA_ESTADOEST_ICMS_ALIQ: TBCDField
      DisplayLabel = 'Al'#237'quota'
      FieldName = 'EST_ICMS_ALIQ'
      Origin = 'EST_ICMS_ALIQ'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_ESTADOEST_ICMS_ALIQ_CONS_FINAL: TBCDField
      DisplayLabel = 'Al'#237'q. Destino'
      FieldName = 'EST_ICMS_ALIQ_CONS_FINAL'
      Origin = 'EST_ICMS_ALIQ_CONS_FINAL'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_ESTADOEST_FCP_ALIQ: TBCDField
      DisplayLabel = 'FCP(%)'
      FieldName = 'EST_FCP_ALIQ'
      Origin = 'EST_FCP_ALIQ'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsPESQUISA_ESTADO: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_ESTADO
    Left = 328
    Top = 161
  end
end
