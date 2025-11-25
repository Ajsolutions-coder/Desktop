object DMNCMGrupo: TDMNCMGrupo
  OldCreateOrder = False
  Height = 345
  Width = 575
  object fdtrnsNCMGrupo: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 72
    Top = 24
  end
  object fdqryTB_NCM_GRUPO_TRIB: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNCMGrupo
    SQL.Strings = (
      'select '
      '    tb_ncm_grupo_trib.ncmg_id,'
      '    tb_ncm_grupo_trib.ncmg_descricao,'
      '    tb_ncm_grupo_trib.ncmg_ncm'
      'from tb_ncm_grupo_trib'
      'where'
      'tb_ncm_grupo_trib.ncmg_id = :ncmg_id')
    Left = 68
    Top = 88
    ParamData = <
      item
        Name = 'NCMG_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_NCM_GRUPO_TRIBNCMG_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'NCMG_ID'
      Origin = 'NCMG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NCM_GRUPO_TRIBNCMG_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'NCMG_DESCRICAO'
      Origin = 'NCMG_DESCRICAO'
      Size = 100
    end
    object fdqryTB_NCM_GRUPO_TRIBNCMG_NCM: TStringField
      DisplayLabel = 'NCM'
      FieldName = 'NCMG_NCM'
      Origin = 'NCMG_NCM'
      Size = 10
    end
  end
  object dsTB_NCM_GRUPO_TRIB: TDataSource
    DataSet = fdqryTB_NCM_GRUPO_TRIB
    Left = 68
    Top = 144
  end
  object fdqryPESQUISA_NCM_GRUPO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNCMGrupo
    SQL.Strings = (
      'select '
      '    tb_ncm_grupo_trib.ncmg_id,'
      '    tb_ncm_grupo_trib.ncmg_descricao,'
      '    tb_ncm_grupo_trib.ncmg_ncm'
      'from tb_ncm_grupo_trib')
    Left = 428
    Top = 88
    object fdqryPESQUISA_NCM_GRUPONCMG_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'NCMG_ID'
      Origin = 'NCMG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_NCM_GRUPONCMG_NCM: TStringField
      DisplayLabel = 'NCM'
      DisplayWidth = 12
      FieldName = 'NCMG_NCM'
      Origin = 'NCMG_NCM'
      Required = True
      Size = 10
    end
    object fdqryPESQUISA_NCM_GRUPONCMG_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      DisplayWidth = 50
      FieldName = 'NCMG_DESCRICAO'
      Origin = 'NCMG_DESCRICAO'
      Size = 100
    end
  end
  object fdqryLISTA_NCM_GRUPO_TRIB: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNCMGrupo
    SQL.Strings = (
      'select '
      '    tb_ncm_grupo_trib.ncmg_id,'
      '    tb_ncm_grupo_trib.ncmg_descricao,'
      '    tb_ncm_grupo_trib.ncmg_ncm'
      'from tb_ncm_grupo_trib'
      'order by tb_ncm_grupo_trib.ncmg_descricao')
    Left = 244
    Top = 88
    object fdqryLISTA_NCM_GRUPO_TRIBNCMG_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'NCMG_ID'
      Origin = 'NCMG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NCM_GRUPO_TRIBNCMG_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'NCMG_DESCRICAO'
      Origin = 'NCMG_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_NCM_GRUPO_TRIBNCMG_NCM: TStringField
      DisplayLabel = 'NCM'
      FieldName = 'NCMG_NCM'
      Origin = 'NCMG_NCM'
      Size = 10
    end
  end
  object dsLISTA_NCM_GRUPO_TRIB: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_NCM_GRUPO_TRIB
    Left = 244
    Top = 144
  end
  object fdqryTB_NCM_TRIBUTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNCMGrupo
    SQL.Strings = (
      'select '
      '    tb_ncm_tributo.*'
      'from tb_ncm_tributo'
      'where '
      '   ('
      '      (tb_ncm_tributo.ncmt_empresa = :ncmt_empresa) '
      '     and'
      '      (tb_ncm_tributo.ncmt_grupo_trib = :ncmt_grupo_trib)'
      '     and '
      '      (tb_ncm_tributo.ncmt_ncm = :ncmt_ncm)'
      '     and'
      '      (tb_ncm_tributo.ncmt_estado = :ncmt_estado)'
      '     and'
      '      (tb_ncm_tributo.ncmt_tipo_dest = :ncmt_tipo_dest)'
      '     and'
      '      (tb_ncm_tributo.ncmt_tipo_prod = :ncmt_tipo_prod)'
      '     and'
      '      (tb_ncm_tributo.ncmt_cfop = :ncmt_cfop)'
      '   )')
    Left = 240
    Top = 216
    ParamData = <
      item
        Name = 'NCMT_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NCMT_GRUPO_TRIB'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NCMT_NCM'
        DataType = ftString
        ParamType = ptInput
        Size = 8
        Value = Null
      end
      item
        Name = 'NCMT_ESTADO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'NCMT_TIPO_DEST'
        DataType = ftString
        ParamType = ptInput
        Size = 1
      end
      item
        Name = 'NCMT_TIPO_PROD'
        DataType = ftString
        ParamType = ptInput
        Size = 1
      end
      item
        Name = 'NCMT_CFOP'
        DataType = ftString
        ParamType = ptInput
        Size = 4
      end>
    object fdqryTB_NCM_TRIBUTONCMT_NCM: TStringField
      DisplayLabel = 'Ncm'
      FieldName = 'NCMT_NCM'
      Origin = 'NCMT_NCM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 8
    end
    object fdqryTB_NCM_TRIBUTONCMT_ESTADO: TIntegerField
      DisplayLabel = 'Estado'
      FieldName = 'NCMT_ESTADO'
      Origin = 'NCMT_ESTADO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NCM_TRIBUTONCMT_ICMS_CST: TStringField
      DisplayLabel = 'ICMS CST'
      FieldName = 'NCMT_ICMS_CST'
      Origin = 'NCMT_ICMS_CST'
      Size = 3
    end
    object fdqryTB_NCM_TRIBUTONCMT_ICMS_CSOSN: TStringField
      DisplayLabel = 'CSOSN'
      FieldName = 'NCMT_ICMS_CSOSN'
      Origin = 'NCMT_ICMS_CSOSN'
      Size = 4
    end
    object fdqryTB_NCM_TRIBUTONCMT_ICMS_ALIQ: TBCDField
      DisplayLabel = 'Aliq. ICMS (%)'
      FieldName = 'NCMT_ICMS_ALIQ'
      Origin = 'NCMT_ICMS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NCM_TRIBUTONCMT_ICMS_RED_BC: TBCDField
      DisplayLabel = 'Red. BC. ICMS (%)'
      FieldName = 'NCMT_ICMS_RED_BC'
      Origin = 'NCMT_ICMS_RED_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NCM_TRIBUTONCMT_ICMS_ST_MVA: TBCDField
      DisplayLabel = 'MVA ICMS ST (%)'
      FieldName = 'NCMT_ICMS_ST_MVA'
      Origin = 'NCMT_ICMS_ST_MVA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NCM_TRIBUTONCMT_ICMS_ST_ALIQ: TBCDField
      DisplayLabel = 'Aliq. ICMS ST (%)'
      FieldName = 'NCMT_ICMS_ST_ALIQ'
      Origin = 'NCMT_ICMS_ST_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NCM_TRIBUTONCMT_ICMS_ST_RED_BC: TBCDField
      DisplayLabel = 'Red. BC. ICMS ST (%)'
      FieldName = 'NCMT_ICMS_ST_RED_BC'
      Origin = 'NCMT_ICMS_ST_RED_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NCM_TRIBUTONCMT_ICMS_ST_MOD_BC: TStringField
      DisplayLabel = 'Mod. BC. ICMS ST'
      FieldName = 'NCMT_ICMS_ST_MOD_BC'
      Origin = 'NCMT_ICMS_ST_MOD_BC'
      Size = 1
    end
    object fdqryTB_NCM_TRIBUTONCMT_ICMS_MOD_BC: TStringField
      DisplayLabel = 'Mod. BC. ICMS'
      FieldName = 'NCMT_ICMS_MOD_BC'
      Origin = 'NCMT_ICMS_MOD_BC'
      Size = 1
    end
    object fdqryTB_NCM_TRIBUTONCMT_TIPO_PROD: TStringField
      DisplayLabel = 'Caracter'#237'stica Produto'
      FieldName = 'NCMT_TIPO_PROD'
      Origin = 'NCMT_TIPO_PROD'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 1
    end
    object fdqryTB_NCM_TRIBUTONCMT_TIPO_DEST: TStringField
      DisplayLabel = 'Caracter'#237'stica Dest.'
      FieldName = 'NCMT_TIPO_DEST'
      Origin = 'NCMT_TIPO_DEST'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 1
    end
    object fdqryTB_NCM_TRIBUTONCMT_CFOP: TStringField
      DisplayLabel = 'CFOP'
      FieldName = 'NCMT_CFOP'
      Origin = 'NCMT_CFOP'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Size = 4
    end
    object fdqryTB_NCM_TRIBUTONCMT_ICMS_ORIGEM: TStringField
      FieldName = 'NCMT_ICMS_ORIGEM'
      Origin = 'NCMT_ICMS_ORIGEM'
      Size = 1
    end
    object fdqryTB_NCM_TRIBUTONCMT_GRUPO_TRIB: TIntegerField
      DisplayLabel = 'Grupo tributa'#231#227'o'
      FieldName = 'NCMT_GRUPO_TRIB'
      Origin = 'NCMT_GRUPO_TRIB'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object fdqryTB_NCM_TRIBUTONCMT_MSG_FISCAL: TIntegerField
      DisplayLabel = 'Mensagem Fiscal'
      FieldName = 'NCMT_MSG_FISCAL'
      Origin = 'NCMT_MSG_FISCAL'
    end
    object fdqryTB_NCM_TRIBUTONCMT_FCP_ALIQ: TBCDField
      DisplayLabel = 'FCP (%)'
      FieldName = 'NCMT_FCP_ALIQ'
      Origin = 'NCMT_FCP_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NCM_TRIBUTONCMT_FCP_ST_ALIQ: TBCDField
      DisplayLabel = 'FCP ST Aliq. (%)'
      FieldName = 'NCMT_FCP_ST_ALIQ'
      Origin = 'NCMT_FCP_ST_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NCM_TRIBUTONCMT_OBSERVACAO_NF: TStringField
      FieldName = 'NCMT_OBSERVACAO_NF'
      Origin = 'NCMT_OBSERVACAO_NF'
      Size = 1000
    end
    object fdqryTB_NCM_TRIBUTONCMT_COD_BENEF: TStringField
      FieldName = 'NCMT_COD_BENEF'
      Origin = 'NCMT_COD_BENEF'
      Size = 10
    end
    object fdqryTB_NCM_TRIBUTONCMT_MOT_DESON: TIntegerField
      FieldName = 'NCMT_MOT_DESON'
      Origin = 'NCMT_MOT_DESON'
    end
    object fdqryTB_NCM_TRIBUTONCMT_DIF_ALIQ: TBCDField
      FieldName = 'NCMT_DIF_ALIQ'
      Origin = 'NCMT_DIF_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NCM_TRIBUTONCMT_MVA_AJUSTADO: TBCDField
      DisplayLabel = 'MVA Ajustado'
      FieldName = 'NCMT_MVA_AJUSTADO'
      Origin = 'NCMT_MVA_AJUSTADO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NCM_TRIBUTONCMT_MVA_ICMS_INTERESTADUAL: TBCDField
      DisplayLabel = 'ICMS Interestadual'
      FieldName = 'NCMT_MVA_ICMS_INTERESTADUAL'
      Origin = 'NCMT_MVA_ICMS_INTERESTADUAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NCM_TRIBUTONCMT_MVA_ICMS_INTERNO: TBCDField
      DisplayLabel = 'ICMS Interno'
      FieldName = 'NCMT_MVA_ICMS_INTERNO'
      Origin = 'NCMT_MVA_ICMS_INTERNO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NCM_TRIBUTONCMT_MVA_ORIGINAL: TBCDField
      DisplayLabel = 'MVA Original'
      FieldName = 'NCMT_MVA_ORIGINAL'
      Origin = 'NCMT_MVA_ORIGINAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NCM_TRIBUTONCMT_EMPRESA: TIntegerField
      FieldName = 'NCMT_EMPRESA'
      Origin = 'NCMT_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NCM_TRIBUTONCMT_IPI_ALIQ: TBCDField
      FieldName = 'NCMT_IPI_ALIQ'
      Origin = 'NCMT_IPI_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NCM_TRIBUTONCMT_IPI_CST: TStringField
      FieldName = 'NCMT_IPI_CST'
      Origin = 'NCMT_IPI_CST'
      Size = 2
    end
    object fdqryTB_NCM_TRIBUTONCMT_PRECO_BASE: TFMTBCDField
      FieldName = 'NCMT_PRECO_BASE'
      Origin = 'NCMT_PRECO_BASE'
      Precision = 18
      Size = 6
    end
  end
  object fdqryLISTA_NCM_TRIBUTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNCMGrupo
    SQL.Strings = (
      'select '
      '    tb_ncm_tributo.ncmt_ncm,'
      '    tb_ncm_tributo.ncmt_estado,'
      '    tb_ncm_tributo.ncmt_tipo_prod,'
      '    tb_ncm_tributo.ncmt_tipo_dest,'
      '    tb_ncm_tributo.ncmt_cfop,'
      
        '    (tb_ncm_tributo.ncmt_icms_origem || tb_ncm_tributo.ncmt_icms' +
        '_cst) as ncmt_icms_cst,'
      
        '    (tb_ncm_tributo.ncmt_icms_origem || tb_ncm_tributo.ncmt_icms' +
        '_csosn) as ncmt_icms_csosn,'
      '    tb_ncm_tributo.ncmt_icms_aliq,'
      '    tb_ncm_tributo.ncmt_icms_mod_bc,'
      '    tb_ncm_tributo.ncmt_icms_red_bc,'
      '    tb_ncm_tributo.ncmt_icms_st_mva,'
      '    tb_ncm_tributo.ncmt_icms_st_aliq,'
      '    tb_ncm_tributo.ncmt_icms_st_red_bc,'
      '    tb_ncm_tributo.ncmt_icms_st_mod_bc,'
      '    tb_ncm_tributo.ncmt_fcp_aliq,'
      '    tb_ncm_tributo.ncmt_msg_fiscal,'
      '    tb_ncm_tributo.ncmt_grupo_trib,'
      '    tb_estado.est_sigla,'
      '    tb_estado.est_nome,'
      '    tb_cfop_grupo.cfopg_descricao,'
      '    tb_ncm_grupo_trib.ncmg_descricao,'
      '    tb_ncm_tributo_msg.nmsg_mensagem,'
      '    tb_ncm_tributo.ncmt_preco_base'
      'from tb_ncm_tributo'
      
        '   left outer join tb_estado on (tb_ncm_tributo.ncmt_estado = tb' +
        '_estado.est_id)'
      
        '   left outer join tb_cfop on (tb_ncm_tributo.ncmt_cfop = tb_cfo' +
        'p.cfop_codigo)'
      
        '   left outer join tb_cfop_grupo on (tb_cfop.cfop_grupo = tb_cfo' +
        'p_grupo.cfopg_id)'
      
        '   left outer join tb_ncm_grupo_trib on (tb_ncm_tributo.ncmt_gru' +
        'po_trib = tb_ncm_grupo_trib.ncmg_id)'
      
        '   left outer join tb_ncm_tributo_msg on (tb_ncm_tributo.ncmt_ms' +
        'g_fiscal = tb_ncm_tributo_msg.nmsg_id)'
      'where '
      '   ('
      '      (tb_ncm_tributo.ncmt_empresa = :ncmt_empresa)'
      '     and'
      '      (tb_ncm_tributo.ncmt_ncm = :ncmt_ncm)'
      '     and'
      '      (tb_ncm_tributo.ncmt_grupo_trib = :ncmt_grupo_trib)'
      '   )'
      'order by tb_estado.est_sigla, ncmt_icms_cst ')
    Left = 64
    Top = 216
    ParamData = <
      item
        Name = 'NCMT_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'NCMT_NCM'
        DataType = ftString
        ParamType = ptInput
        Size = 8
        Value = Null
      end
      item
        Name = 'NCMT_GRUPO_TRIB'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_NCM_TRIBUTONCMT_NCM: TStringField
      DisplayLabel = 'Ncm'
      FieldName = 'NCMT_NCM'
      Origin = 'NCMT_NCM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 8
    end
    object fdqryLISTA_NCM_TRIBUTONCMT_ESTADO: TIntegerField
      DisplayLabel = 'Estado'
      FieldName = 'NCMT_ESTADO'
      Origin = 'NCMT_ESTADO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NCM_TRIBUTONCMT_ICMS_ALIQ: TBCDField
      DisplayLabel = 'Aliq. ICMS (%)'
      FieldName = 'NCMT_ICMS_ALIQ'
      Origin = 'NCMT_ICMS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NCM_TRIBUTONCMT_ICMS_MOD_BC: TStringField
      DisplayLabel = 'Mod. BC. ICMS'
      FieldName = 'NCMT_ICMS_MOD_BC'
      Origin = 'NCMT_ICMS_MOD_BC'
      Size = 1
    end
    object fdqryLISTA_NCM_TRIBUTONCMT_ICMS_RED_BC: TBCDField
      DisplayLabel = 'Red. ICMS (%)'
      FieldName = 'NCMT_ICMS_RED_BC'
      Origin = 'NCMT_ICMS_RED_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NCM_TRIBUTONCMT_ICMS_ST_MVA: TBCDField
      DisplayLabel = 'MVA (%)'
      FieldName = 'NCMT_ICMS_ST_MVA'
      Origin = 'NCMT_ICMS_ST_MVA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NCM_TRIBUTONCMT_ICMS_ST_ALIQ: TBCDField
      DisplayLabel = 'Aliq. ST (%)'
      FieldName = 'NCMT_ICMS_ST_ALIQ'
      Origin = 'NCMT_ICMS_ST_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NCM_TRIBUTONCMT_ICMS_ST_RED_BC: TBCDField
      DisplayLabel = 'Red. ST (%)'
      FieldName = 'NCMT_ICMS_ST_RED_BC'
      Origin = 'NCMT_ICMS_ST_RED_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NCM_TRIBUTONCMT_ICMS_ST_MOD_BC: TStringField
      FieldName = 'NCMT_ICMS_ST_MOD_BC'
      Origin = 'NCMT_ICMS_ST_MOD_BC'
      Size = 1
    end
    object fdqryLISTA_NCM_TRIBUTOEST_SIGLA: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'UF'
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_NCM_TRIBUTOEST_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Estado'
      FieldName = 'EST_NOME'
      Origin = 'EST_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_NCM_TRIBUTONCMT_TIPO_PROD: TStringField
      Alignment = taCenter
      DisplayLabel = 'Caracter'#237'stica Produto'
      FieldName = 'NCMT_TIPO_PROD'
      Origin = 'NCMT_TIPO_PROD'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 1
    end
    object fdqryLISTA_NCM_TRIBUTONCMT_TIPO_DEST: TStringField
      Alignment = taCenter
      DisplayLabel = 'Caracter'#237'stica Destinat'#225'rio'
      FieldName = 'NCMT_TIPO_DEST'
      Origin = 'NCMT_TIPO_DEST'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 1
    end
    object fdqryLISTA_NCM_TRIBUTONCMT_CFOP: TStringField
      DisplayLabel = 'CFOP'
      FieldName = 'NCMT_CFOP'
      Origin = 'NCMT_CFOP'
      Size = 4
    end
    object fdqryLISTA_NCM_TRIBUTONCMT_ICMS_CST: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'CST'
      FieldName = 'NCMT_ICMS_CST'
      Origin = 'NCMT_ICMS_CST'
      ProviderFlags = []
      ReadOnly = True
      Size = 4
    end
    object fdqryLISTA_NCM_TRIBUTONCMT_ICMS_CSOSN: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'CSOSN'
      FieldName = 'NCMT_ICMS_CSOSN'
      Origin = 'NCMT_ICMS_CSOSN'
      ProviderFlags = []
      ReadOnly = True
      Size = 5
    end
    object fdqryLISTA_NCM_TRIBUTOCFOPG_DESCRICAO: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Grupo de CFOPs'
      FieldName = 'CFOPG_DESCRICAO'
      Origin = 'CFOPG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_NCM_TRIBUTONCMG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Grupo de Tributa'#231#245'es'
      FieldName = 'NCMG_DESCRICAO'
      Origin = 'NCMG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_NCM_TRIBUTONCMT_GRUPO_TRIB: TIntegerField
      DisplayLabel = 'Grupo Tributa'#231#227'o'
      FieldName = 'NCMT_GRUPO_TRIB'
      Origin = 'NCMT_GRUPO_TRIB'
    end
    object fdqryLISTA_NCM_TRIBUTONCMT_MSG_FISCAL: TIntegerField
      DisplayLabel = 'C'#243'd. Msg'
      FieldName = 'NCMT_MSG_FISCAL'
      Origin = 'NCMT_MSG_FISCAL'
    end
    object fdqryLISTA_NCM_TRIBUTONMSG_MENSAGEM: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Mensagem'
      FieldName = 'NMSG_MENSAGEM'
      Origin = 'NMSG_MENSAGEM'
      ProviderFlags = []
      ReadOnly = True
      Size = 2000
    end
    object fdqryLISTA_NCM_TRIBUTONCMT_FCP_ALIQ: TBCDField
      DisplayLabel = 'FCP (%)'
      FieldName = 'NCMT_FCP_ALIQ'
      Origin = 'NCMT_FCP_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NCM_TRIBUTONCMT_PRECO_BASE: TFMTBCDField
      FieldName = 'NCMT_PRECO_BASE'
      Origin = 'NCMT_PRECO_BASE'
      Precision = 18
      Size = 6
    end
  end
  object dsLISTA_NCM_TRIBUTO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_NCM_TRIBUTO
    Left = 64
    Top = 264
  end
  object dsTB_NCM_TRIBUTO: TDataSource
    DataSet = fdqryTB_NCM_TRIBUTO
    Left = 241
    Top = 264
  end
end
