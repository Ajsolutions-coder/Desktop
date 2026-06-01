object DMCidade: TDMCidade
  Height = 255
  Width = 675
  object fdtrnsCidade: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 32
  end
  object fdqryTB_CIDADE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCidade
    SQL.Strings = (
      'select *'
      'from tb_cidade'
      'where'
      '  (tb_cidade.cid_id = :cid_id)'
      'order by tb_cidade.cid_nome  ')
    Left = 184
    Top = 104
    ParamData = <
      item
        Name = 'CID_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_CIDADECID_ID: TIntegerField
      FieldName = 'CID_ID'
      Origin = 'CID_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CIDADECID_NOME: TStringField
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      Size = 80
    end
    object fdqryTB_CIDADECID_CODIGO_MUNICIPIO: TStringField
      FieldName = 'CID_CODIGO_MUNICIPIO'
      Origin = 'CID_CODIGO_MUNICIPIO'
      Size = 10
    end
    object fdqryTB_CIDADECID_CEP: TStringField
      FieldName = 'CID_CEP'
      Origin = 'CID_CEP'
      Size = 10
    end
    object fdqryTB_CIDADECID_ESTADO: TIntegerField
      FieldName = 'CID_ESTADO'
      Origin = 'CID_ESTADO'
    end
    object fdqryTB_CIDADECID_REGIAO: TIntegerField
      DisplayLabel = 'Regi'#227'o'
      FieldName = 'CID_REGIAO'
      Origin = 'CID_REGIAO'
    end
    object fdqryTB_CIDADECID_COD_NFSE: TStringField
      FieldName = 'CID_COD_NFSE'
      Origin = 'CID_COD_NFSE'
      Size = 10
    end
    object fdqryTB_CIDADECID_IBS: TBCDField
      FieldName = 'CID_IBS'
      Origin = 'CID_IBS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CIDADECID_GOV_REDUTOR: TBCDField
      FieldName = 'CID_GOV_REDUTOR'
      Origin = 'CID_GOV_REDUTOR'
      Precision = 18
      Size = 2
    end
  end
  object fdqryLISTA_CIDADE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCidade
    SQL.Strings = (
      'select '
      '    tb_cidade.cid_id,'
      '    tb_cidade.cid_nome,'
      '    tb_cidade.cid_codigo_municipio,'
      '    tb_cidade.cid_cep,'
      '    tb_cidade.cid_estado,'
      '    tb_estado.est_id,'
      '    tb_estado.est_sigla'
      'from tb_cidade'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      'order by tb_cidade.cid_nome ')
    Left = 80
    Top = 104
    object fdqryLISTA_CIDADECID_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CID_ID'
      Origin = 'CID_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CIDADECID_NOME: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      Size = 80
    end
    object fdqryLISTA_CIDADECID_CODIGO_MUNICIPIO: TStringField
      DisplayLabel = 'C'#243'digo Municipio'
      FieldName = 'CID_CODIGO_MUNICIPIO'
      Origin = 'CID_CODIGO_MUNICIPIO'
      Size = 10
    end
    object fdqryLISTA_CIDADECID_CEP: TStringField
      DisplayLabel = 'CEP'
      FieldName = 'CID_CEP'
      Origin = 'CID_CEP'
      Size = 10
    end
    object fdqryLISTA_CIDADECID_ESTADO: TIntegerField
      FieldName = 'CID_ESTADO'
      Origin = 'CID_ESTADO'
    end
    object fdqryLISTA_CIDADEEST_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'EST_ID'
      Origin = 'EST_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_CIDADEEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'UF'
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
  end
  object dsLISTA_CIDADE: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CIDADE
    Left = 80
    Top = 176
  end
  object dsTB_CIDADE: TDataSource
    DataSet = fdqryTB_CIDADE
    Left = 184
    Top = 176
  end
  object fdqryLISTA_ESTADO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCidade
    SQL.Strings = (
      'select '
      '    tb_estado.est_id,'
      '    tb_estado.est_nome,'
      '    tb_estado.est_sigla,'
      '    tb_estado.est_pais,'
      '    tb_pais.pai_nome,'
      'tb_estado.est_regiao'
      'from tb_estado'
      
        '   left outer join tb_pais on (tb_estado.est_pais = tb_pais.pai_' +
        'id)'
      'order by tb_estado.est_sigla')
    Left = 293
    Top = 104
    object fdqryLISTA_ESTADOEST_ID: TIntegerField
      FieldName = 'EST_ID'
      Origin = 'EST_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ESTADOEST_NOME: TStringField
      FieldName = 'EST_NOME'
      Origin = 'EST_NOME'
      Size = 50
    end
    object fdqryLISTA_ESTADOEST_SIGLA: TStringField
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      Size = 2
    end
    object fdqryLISTA_ESTADOEST_PAIS: TIntegerField
      FieldName = 'EST_PAIS'
      Origin = 'EST_PAIS'
    end
    object fdqryLISTA_ESTADOPAI_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PAI_NOME'
      Origin = 'PAI_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_ESTADOEST_REGIAO: TStringField
      FieldName = 'EST_REGIAO'
      Origin = 'EST_REGIAO'
    end
  end
  object dsLISTA_ESTADO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_ESTADO
    Left = 301
    Top = 176
  end
  object fdqryPESQUISA_CIDADE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCidade
    SQL.Strings = (
      'select '
      '    tb_cidade.cid_id,'
      '    tb_cidade.cid_nome,'
      '    tb_cidade.cid_codigo_municipio,'
      '    tb_cidade.cid_cep,'
      '    tb_cidade.cid_estado,'
      '    tb_estado.est_id,'
      '    tb_estado.est_sigla'
      'from tb_cidade'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      'order by tb_cidade.cid_nome ')
    Left = 416
    Top = 104
    object fdqryPESQUISA_CIDADECID_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CID_ID'
      Origin = 'CID_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_CIDADECID_NOME: TStringField
      DisplayLabel = 'Nome Cidade'
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      Size = 80
    end
    object fdqryPESQUISA_CIDADECID_CODIGO_MUNICIPIO: TStringField
      DisplayLabel = 'C'#243'digo Munic'#237'pio'
      FieldName = 'CID_CODIGO_MUNICIPIO'
      Origin = 'CID_CODIGO_MUNICIPIO'
      Size = 10
    end
    object fdqryPESQUISA_CIDADEEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'UF'
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
  end
  object dsPESQUISA_CIDADE: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_CIDADE
    Left = 416
    Top = 176
  end
end
