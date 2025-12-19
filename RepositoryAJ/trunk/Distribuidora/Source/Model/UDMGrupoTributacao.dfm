object DMGrupoTributacao: TDMGrupoTributacao
  Height = 345
  Width = 575
  object fdtrnsGrupoTributacao: TFDTransaction
    Options.Isolation = xiReadCommitted
    Connection = DMBase.fdconBase
    Left = 72
    Top = 24
  end
  object fdqryTB_GRUPO_TRIBUTACAO: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsGrupoTributacao
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_grupo_tributacao.*'
      'from tb_grupo_tributacao    '
      'where '
      '   ('
      '      (tb_grupo_tributacao.trb_id = :trb_id)'
      '   )')
    Left = 68
    Top = 88
    ParamData = <
      item
        Name = 'TRB_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_GRUPO_TRIBUTACAOTRB_EMPRESA: TIntegerField
      FieldName = 'TRB_EMPRESA'
      Origin = 'TRB_EMPRESA'
      Required = True
    end
    object fdqryTB_GRUPO_TRIBUTACAOTRB_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'TRB_ID'
      Origin = 'TRB_ID'
      Required = True
    end
    object fdqryTB_GRUPO_TRIBUTACAOTRB_DESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'TRB_DESCRICAO'
      Origin = 'TRB_DESCRICAO'
      Size = 100
    end
    object fdqryTB_GRUPO_TRIBUTACAOTRB_NCM: TStringField
      DisplayLabel = 'NCM'
      FieldName = 'TRB_NCM'
      Origin = 'TRB_NCM'
      Size = 10
    end
    object fdqryTB_GRUPO_TRIBUTACAOTRB_PIS_CST_SAI: TStringField
      DisplayLabel = 'PIS CST Sa'#237'da'
      FieldName = 'TRB_PIS_CST_SAI'
      Origin = 'TRB_PIS_CST_SAI'
      Size = 2
    end
    object fdqryTB_GRUPO_TRIBUTACAOTRB_PIS_ALIQ_SAI: TBCDField
      DisplayLabel = 'PIS A'#237'q. Sa'#237'da'
      FieldName = 'TRB_PIS_ALIQ_SAI'
      Origin = 'TRB_PIS_ALIQ_SAI'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_GRUPO_TRIBUTACAOTRB_PIS_NAT: TStringField
      DisplayLabel = 'Nat. PIS'
      FieldName = 'TRB_PIS_NAT'
      Origin = 'TRB_PIS_NAT'
      Size = 3
    end
    object fdqryTB_GRUPO_TRIBUTACAOTRB_PIS_CST_ENT: TStringField
      DisplayLabel = 'PIS Cst Entrada'
      FieldName = 'TRB_PIS_CST_ENT'
      Origin = 'TRB_PIS_CST_ENT'
      Size = 2
    end
    object fdqryTB_GRUPO_TRIBUTACAOTRB_PIS_ALIQ_ENT: TBCDField
      DisplayLabel = 'Pis Aliq. Entrada'
      FieldName = 'TRB_PIS_ALIQ_ENT'
      Origin = 'TRB_PIS_ALIQ_ENT'
      Precision = 18
      Size = 2
    end
    object fdqryTB_GRUPO_TRIBUTACAOTRB_COFINS_CST_SAI: TStringField
      DisplayLabel = 'Cofins CST Sa'#237'da'
      FieldName = 'TRB_COFINS_CST_SAI'
      Origin = 'TRB_COFINS_CST_SAI'
      Size = 2
    end
    object fdqryTB_GRUPO_TRIBUTACAOTRB_COFINS_ALIQ_SAI: TBCDField
      DisplayLabel = 'Cofins Al'#237'q. Sa'#237'da'
      FieldName = 'TRB_COFINS_ALIQ_SAI'
      Origin = 'TRB_COFINS_ALIQ_SAI'
      Precision = 18
      Size = 2
    end
    object fdqryTB_GRUPO_TRIBUTACAOTRB_COFINS_NAT: TStringField
      DisplayLabel = 'Cofins Nat. Cofins'
      FieldName = 'TRB_COFINS_NAT'
      Origin = 'TRB_COFINS_NAT'
      Size = 3
    end
    object fdqryTB_GRUPO_TRIBUTACAOTRB_COFINS_CST_ENT: TStringField
      DisplayLabel = 'Cofins CST Entrada'
      FieldName = 'TRB_COFINS_CST_ENT'
      Origin = 'TRB_COFINS_CST_ENT'
      Size = 2
    end
    object fdqryTB_GRUPO_TRIBUTACAOTRB_COFINS_ALIQ_ENT: TBCDField
      DisplayLabel = 'COFINS Al'#237'q. Entrada '
      FieldName = 'TRB_COFINS_ALIQ_ENT'
      Origin = 'TRB_COFINS_ALIQ_ENT'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_GRUPO_TRIBUTACAOTRB_IPI_CST_ENT: TStringField
      DisplayLabel = 'IPI CST Entrada'
      FieldName = 'TRB_IPI_CST_ENT'
      Origin = 'TRB_IPI_CST_ENT'
      Size = 2
    end
    object fdqryTB_GRUPO_TRIBUTACAOTRB_IPI_ALIQ_ENT: TBCDField
      DisplayLabel = 'IPI Aliq. Entrada'
      FieldName = 'TRB_IPI_ALIQ_ENT'
      Origin = 'TRB_IPI_ALIQ_ENT'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_GRUPO_TRIBUTACAOTRB_IPI_CST_SAI: TStringField
      DisplayLabel = 'IPI CST Sa'#237'da'
      FieldName = 'TRB_IPI_CST_SAI'
      Origin = 'TRB_IPI_CST_SAI'
      Size = 2
    end
    object fdqryTB_GRUPO_TRIBUTACAOTRB_IPI_ALIQ_SAI: TBCDField
      DisplayLabel = 'IPI Al'#237'q. Sa'#237'da'
      FieldName = 'TRB_IPI_ALIQ_SAI'
      Origin = 'TRB_IPI_ALIQ_SAI'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_GRUPO_TRIBUTACAOTRB_IPI_ENQ: TStringField
      DisplayLabel = 'IPI Enq.'
      FieldName = 'TRB_IPI_ENQ'
      Origin = 'TRB_IPI_ENQ'
      Size = 3
    end
    object fdqryTB_GRUPO_TRIBUTACAOTRB_ULTIMA_ALTERACAO: TSQLTimeStampField
      DisplayLabel = #218'ltima altera'#231#227'o'
      FieldName = 'TRB_ULTIMA_ALTERACAO'
      Origin = 'TRB_ULTIMA_ALTERACAO'
    end
  end
  object dsTB_GRUPO_TRIBUTACAO: TDataSource
    DataSet = fdqryTB_GRUPO_TRIBUTACAO
    Left = 68
    Top = 144
  end
  object fdqryPESQUISA_GRUPO_TRIBUTACAO: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsGrupoTributacao
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_grupo_tributacao.trb_empresa,'
      '    tb_grupo_tributacao.trb_id,'
      '    tb_grupo_tributacao.trb_descricao,'
      '    tb_grupo_tributacao.trb_ncm'
      'from tb_grupo_tributacao'
      'where '
      '   ('
      '      (tb_grupo_tributacao.trb_id > 0)'
      '   )'
      'order by tb_grupo_tributacao.trb_descricao')
    Left = 428
    Top = 88
    object fdqryPESQUISA_GRUPO_TRIBUTACAOTRB_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'TRB_ID'
      Origin = 'TRB_ID'
      Required = True
    end
    object fdqryPESQUISA_GRUPO_TRIBUTACAOTRB_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      DisplayWidth = 50
      FieldName = 'TRB_DESCRICAO'
      Origin = 'TRB_DESCRICAO'
      Size = 100
    end
    object fdqryPESQUISA_GRUPO_TRIBUTACAOTRB_NCM: TStringField
      DisplayLabel = 'NCM'
      FieldName = 'TRB_NCM'
      Origin = 'TRB_NCM'
      Size = 10
    end
    object fdqryPESQUISA_GRUPO_TRIBUTACAOTRB_EMPRESA: TIntegerField
      FieldName = 'TRB_EMPRESA'
      Origin = 'TRB_EMPRESA'
      Required = True
      Visible = False
    end
  end
  object dsPESQUISA_GRUPO_TRIBUTACAO: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_GRUPO_TRIBUTACAO
    Left = 428
    Top = 144
  end
  object fdqryTB_GRUPO_TRIB_ITEM: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsGrupoTributacao
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_grupo_trib_item.*'
      'from tb_grupo_trib_item'
      'where '
      '   ('
      
        '      (tb_grupo_trib_item.trbi_grupo_tributacao = :trbi_grupo_tr' +
        'ibutacao)'
      '     and'
      '      (tb_grupo_trib_item.trbi_sequencia = :trbi_sequencia)'
      '  )')
    Left = 240
    Top = 216
    ParamData = <
      item
        Name = 'TRBI_GRUPO_TRIBUTACAO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TRBI_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_GRUPO_TRIB_ITEMTRBI_EMPRESA: TIntegerField
      FieldName = 'TRBI_EMPRESA'
      Origin = 'TRBI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_GRUPO_TRIB_ITEMTRBI_GRUPO_TRIBUTACAO: TIntegerField
      FieldName = 'TRBI_GRUPO_TRIBUTACAO'
      Origin = 'TRBI_GRUPO_TRIBUTACAO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_GRUPO_TRIB_ITEMTRBI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq'
      FieldName = 'TRBI_SEQUENCIA'
      Origin = 'TRBI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_GRUPO_TRIB_ITEMTRBI_ESTADO: TIntegerField
      DisplayLabel = 'Estado'
      FieldName = 'TRBI_ESTADO'
      Origin = 'TRBI_ESTADO'
    end
    object fdqryTB_GRUPO_TRIB_ITEMTRBI_NATUREZA_OPERACAO: TIntegerField
      DisplayLabel = 'Natureza Opera'#231#227'o'
      FieldName = 'TRBI_NATUREZA_OPERACAO'
      Origin = 'TRBI_NATUREZA_OPERACAO'
    end
    object fdqryTB_GRUPO_TRIB_ITEMTRBI_CFOP: TStringField
      DisplayLabel = 'CFOP'
      FieldName = 'TRBI_CFOP'
      Origin = 'TRBI_CFOP'
      Size = 4
    end
    object fdqryTB_GRUPO_TRIB_ITEMTRBI_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'TRBI_TIPO_PRODUTO'
      Origin = 'TRBI_TIPO_PRODUTO'
      Size = 2
    end
    object fdqryTB_GRUPO_TRIB_ITEMTRBI_REGIME_DEST: TStringField
      DisplayLabel = 'Regime Destinat'#225'rio'
      FieldName = 'TRBI_REGIME_DEST'
      Origin = 'TRBI_REGIME_DEST'
      Size = 2
    end
    object fdqryTB_GRUPO_TRIB_ITEMTRBI_ICMS_ORIGEM: TStringField
      DisplayLabel = 'Origem ICMS'
      FieldName = 'TRBI_ICMS_ORIGEM'
      Origin = 'TRBI_ICMS_ORIGEM'
      Size = 1
    end
    object fdqryTB_GRUPO_TRIB_ITEMTRBI_ICMS_CSOSN: TStringField
      DisplayLabel = 'CSOSN'
      FieldName = 'TRBI_ICMS_CSOSN'
      Origin = 'TRBI_ICMS_CSOSN'
      Size = 4
    end
    object fdqryTB_GRUPO_TRIB_ITEMTRBI_ICMS_CST: TStringField
      DisplayLabel = 'CST'
      FieldName = 'TRBI_ICMS_CST'
      Origin = 'TRBI_ICMS_CST'
      Size = 4
    end
    object fdqryTB_GRUPO_TRIB_ITEMTRBI_ICMS_ALIQ: TBCDField
      DisplayLabel = 'Aliq. ICMS'
      FieldName = 'TRBI_ICMS_ALIQ'
      Origin = 'TRBI_ICMS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_GRUPO_TRIB_ITEMTRBI_ICMS_RED_BC: TBCDField
      DisplayLabel = 'Red. BC ICMS'
      FieldName = 'TRBI_ICMS_RED_BC'
      Origin = 'TRBI_ICMS_RED_BC'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryTB_GRUPO_TRIB_ITEMTRBI_ICMS_ST_MVA: TBCDField
      DisplayLabel = 'MVA(%)'
      FieldName = 'TRBI_ICMS_ST_MVA'
      Origin = 'TRBI_ICMS_ST_MVA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_GRUPO_TRIB_ITEMTRBI_ICMS_ST_ALIQ: TBCDField
      DisplayLabel = 'Aliq. ST'
      FieldName = 'TRBI_ICMS_ST_ALIQ'
      Origin = 'TRBI_ICMS_ST_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_GRUPO_TRIB_ITEMTRBI_FCP_ALIQ: TBCDField
      DisplayLabel = 'FCP(%)'
      FieldName = 'TRBI_FCP_ALIQ'
      Origin = 'TRBI_FCP_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_GRUPO_TRIB_ITEMTRBI_MSG_FISCAL: TIntegerField
      DisplayLabel = 'Msg. Fiscal'
      FieldName = 'TRBI_MSG_FISCAL'
      Origin = 'TRBI_MSG_FISCAL'
    end
    object fdqryTB_GRUPO_TRIB_ITEMTRBI_FCP_ST_ALIQ: TBCDField
      DisplayLabel = 'FCP ST(%)'
      FieldName = 'TRBI_FCP_ST_ALIQ'
      Origin = 'TRBI_FCP_ST_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_GRUPO_TRIB_ITEMTRBI_ICMS_MOD_BC: TIntegerField
      DisplayLabel = 'MOD. BC ICMS'
      FieldName = 'TRBI_ICMS_MOD_BC'
      Origin = 'TRBI_ICMS_MOD_BC'
    end
    object fdqryTB_GRUPO_TRIB_ITEMTRBI_ICMS_ST_MOD_BC: TIntegerField
      DisplayLabel = 'MOD. BC ST'
      FieldName = 'TRBI_ICMS_ST_MOD_BC'
      Origin = 'TRBI_ICMS_ST_MOD_BC'
    end
    object fdqryTB_GRUPO_TRIB_ITEMTRBI_COD_BENEF: TStringField
      DisplayLabel = 'C'#243'digo Benefici'#225'rio'
      FieldName = 'TRBI_COD_BENEF'
      Origin = 'TRBI_COD_BENEF'
      Size = 10
    end
    object fdqryTB_GRUPO_TRIB_ITEMTRBI_MOT_DESON: TIntegerField
      DisplayLabel = 'Motvo Desonera'#231#227'o'
      FieldName = 'TRBI_MOT_DESON'
      Origin = 'TRBI_MOT_DESON'
    end
    object fdqryTB_GRUPO_TRIB_ITEMTRBI_DIF_ALIQ: TBCDField
      DisplayLabel = 'Diferimento (%)'
      FieldName = 'TRBI_DIF_ALIQ'
      Origin = 'TRBI_DIF_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_GRUPO_TRIB_ITEMTRBI_ICMS_BC_VALOR: TIntegerField
      DisplayLabel = 'Valor BC ICMS'
      FieldName = 'TRBI_ICMS_BC_VALOR'
      Origin = 'TRBI_ICMS_BC_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_GRUPO_TRIB_ITEMTRBI_ICMS_ST_RED_BC: TBCDField
      DisplayLabel = 'Red. BC ST'
      FieldName = 'TRBI_ICMS_ST_RED_BC'
      Origin = 'TRBI_ICMS_ST_RED_BC'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryTB_GRUPO_TRIB_ITEMTRBI_ICMS_MONO: TBCDField
      DisplayLabel = 'ICMS Monof'#225'sico(R$)'
      FieldName = 'TRBI_ICMS_MONO'
      Origin = 'TRBI_ICMS_MONO'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryTB_GRUPO_TRIB_ITEMTRBI_ICMS_MONO_RETEN: TBCDField
      DisplayLabel = 'ICMS Mono Reten'#231#227'o(R$)'
      FieldName = 'TRBI_ICMS_MONO_RETEN'
      Origin = 'TRBI_ICMS_MONO_RETEN'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryTB_GRUPO_TRIB_ITEMTRBI_ICMS_RED_MONO: TBCDField
      DisplayLabel = 'Red. ICMS Mono'
      FieldName = 'TRBI_ICMS_RED_MONO'
      Origin = 'TRBI_ICMS_RED_MONO'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryTB_GRUPO_TRIB_ITEMTRBI_ICMS_MOT_RED_MONO: TStringField
      DisplayLabel = 'Motivo Redu'#231#227'o ICMS Monof'#225'sico'
      FieldName = 'TRBI_ICMS_MOT_RED_MONO'
      Origin = 'TRBI_ICMS_MOT_RED_MONO'
      Size = 1
    end
    object fdqryTB_GRUPO_TRIB_ITEMTRBI_ICMS_MONO_RET: TBCDField
      DisplayLabel = 'ICMS Mono Retido Ant.'
      FieldName = 'TRBI_ICMS_MONO_RET'
      Origin = 'TRBI_ICMS_MONO_RET'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryTB_GRUPO_TRIB_ITEMTRBI_MONO_DIF_ALIQ: TBCDField
      DisplayLabel = 'Dif. ICMS Monof'#225'sico'
      FieldName = 'TRBI_MONO_DIF_ALIQ'
      Origin = 'TRBI_MONO_DIF_ALIQ'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryTB_GRUPO_TRIB_ITEMTRBI_AJUSTE_FISCAL: TIntegerField
      DisplayLabel = 'Ajuste Fiscal C195/ C197'
      FieldName = 'TRBI_AJUSTE_FISCAL'
      Origin = 'TRBI_AJUSTE_FISCAL'
    end
    object fdqryTB_GRUPO_TRIB_ITEMTRBI_ALIQ_AJUSTE: TBCDField
      DisplayLabel = 'Al'#237'q. Ajuste C195 / C197'
      FieldName = 'TRBI_ALIQ_AJUSTE'
      Origin = 'TRBI_ALIQ_AJUSTE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_GRUPO_TRIB_ITEMTRBI_ULTIMA_ALTERACAO: TSQLTimeStampField
      DisplayLabel = #218'ltima altera'#231#227'o'
      FieldName = 'TRBI_ULTIMA_ALTERACAO'
      Origin = 'TRBI_ULTIMA_ALTERACAO'
    end
    object fdqryTB_GRUPO_TRIB_ITEMTRBI_COD_CRED_PRESUMIDO: TStringField
      DisplayLabel = 'C'#243'digo Cr'#233'dito Presumido'
      FieldName = 'TRBI_COD_CRED_PRESUMIDO'
      Origin = 'TRBI_COD_CRED_PRESUMIDO'
      Size = 10
    end
    object fdqryTB_GRUPO_TRIB_ITEMTRBI_CRED_PRESUMIDO_ALIQ: TBCDField
      DisplayLabel = 'Cr'#233'dito Presumido'
      FieldName = 'TRBI_CRED_PRESUMIDO_ALIQ'
      Origin = 'TRBI_CRED_PRESUMIDO_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object fdqryLISTA_GRUPO_TRIB_ITEM: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsGrupoTributacao
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select     '
      '    tb_grupo_trib_item.*,'
      
        '    (tb_grupo_trib_item.trbi_icms_origem || tb_grupo_trib_item.t' +
        'rbi_icms_cst) as CST,'
      
        '    (tb_grupo_trib_item.trbi_icms_origem || tb_grupo_trib_item.t' +
        'rbi_icms_csosn) as CSOSN,'
      ''
      '    tb_natureza_operacao.nop_descricao, '
      '    tb_estado.est_sigla,'
      '    tb_msg_fiscal.msg_descricao'
      'from tb_grupo_trib_item'
      
        '   left outer join tb_msg_fiscal on (tb_grupo_trib_item.trbi_msg' +
        '_fiscal = tb_msg_fiscal.msg_id)'
      
        '   left outer join tb_natureza_operacao on (tb_grupo_trib_item.t' +
        'rbi_empresa = tb_natureza_operacao.nop_empresa) and (tb_grupo_tr' +
        'ib_item.trbi_natureza_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_estado on (tb_grupo_trib_item.trbi_estado ' +
        '= tb_estado.est_id)'
      'where '
      '   ('
      ''
      
        '      (tb_grupo_trib_item.trbi_grupo_tributacao = :trbi_grupo_tr' +
        'ibutacao)'
      '   )'
      'order by tb_estado.est_sigla, tb_grupo_trib_item.trbi_icms_cst')
    Left = 72
    Top = 216
    ParamData = <
      item
        Name = 'TRBI_GRUPO_TRIBUTACAO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_GRUPO_TRIB_ITEMTRBI_EMPRESA: TIntegerField
      FieldName = 'TRBI_EMPRESA'
      Origin = 'TRBI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_GRUPO_TRIB_ITEMTRBI_GRUPO_TRIBUTACAO: TIntegerField
      FieldName = 'TRBI_GRUPO_TRIBUTACAO'
      Origin = 'TRBI_GRUPO_TRIBUTACAO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_GRUPO_TRIB_ITEMTRBI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'TRBI_SEQUENCIA'
      Origin = 'TRBI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_GRUPO_TRIB_ITEMTRBI_ESTADO: TIntegerField
      DisplayLabel = 'Estado'
      FieldName = 'TRBI_ESTADO'
      Origin = 'TRBI_ESTADO'
    end
    object fdqryLISTA_GRUPO_TRIB_ITEMTRBI_NATUREZA_OPERACAO: TIntegerField
      DisplayLabel = 'Nat. Op.'
      FieldName = 'TRBI_NATUREZA_OPERACAO'
      Origin = 'TRBI_NATUREZA_OPERACAO'
    end
    object fdqryLISTA_GRUPO_TRIB_ITEMTRBI_CFOP: TStringField
      Alignment = taCenter
      DisplayLabel = 'CFOP'
      FieldName = 'TRBI_CFOP'
      Origin = 'TRBI_CFOP'
      Size = 4
    end
    object fdqryLISTA_GRUPO_TRIB_ITEMTRBI_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'TRBI_TIPO_PRODUTO'
      Origin = 'TRBI_TIPO_PRODUTO'
      Size = 2
    end
    object fdqryLISTA_GRUPO_TRIB_ITEMTRBI_REGIME_DEST: TStringField
      DisplayLabel = 'Regime Dest.'
      FieldName = 'TRBI_REGIME_DEST'
      Origin = 'TRBI_REGIME_DEST'
      Size = 2
    end
    object fdqryLISTA_GRUPO_TRIB_ITEMTRBI_ICMS_ORIGEM: TStringField
      DisplayLabel = 'Origem ICMS'
      FieldName = 'TRBI_ICMS_ORIGEM'
      Origin = 'TRBI_ICMS_ORIGEM'
      Size = 1
    end
    object fdqryLISTA_GRUPO_TRIB_ITEMTRBI_ICMS_CSOSN: TStringField
      DisplayLabel = 'CSOSN'
      FieldName = 'TRBI_ICMS_CSOSN'
      Origin = 'TRBI_ICMS_CSOSN'
      Size = 4
    end
    object fdqryLISTA_GRUPO_TRIB_ITEMTRBI_ICMS_CST: TStringField
      Alignment = taCenter
      DisplayLabel = 'CST'
      FieldName = 'TRBI_ICMS_CST'
      Origin = 'TRBI_ICMS_CST'
      Size = 4
    end
    object fdqryLISTA_GRUPO_TRIB_ITEMTRBI_ICMS_ALIQ: TBCDField
      DisplayLabel = 'Aliq. Icms'
      FieldName = 'TRBI_ICMS_ALIQ'
      Origin = 'TRBI_ICMS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_GRUPO_TRIB_ITEMTRBI_ICMS_RED_BC: TBCDField
      DisplayLabel = 'Red. BC'
      FieldName = 'TRBI_ICMS_RED_BC'
      Origin = 'TRBI_ICMS_RED_BC'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_GRUPO_TRIB_ITEMTRBI_ICMS_ST_MVA: TBCDField
      DisplayLabel = 'MVA/Pauta'
      FieldName = 'TRBI_ICMS_ST_MVA'
      Origin = 'TRBI_ICMS_ST_MVA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_GRUPO_TRIB_ITEMTRBI_ICMS_ST_ALIQ: TBCDField
      DisplayLabel = 'Aliq. ST'
      FieldName = 'TRBI_ICMS_ST_ALIQ'
      Origin = 'TRBI_ICMS_ST_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_GRUPO_TRIB_ITEMTRBI_ICMS_ST_RED_BC: TBCDField
      DisplayLabel = 'Red. BC ST'
      FieldName = 'TRBI_ICMS_ST_RED_BC'
      Origin = 'TRBI_ICMS_ST_RED_BC'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_GRUPO_TRIB_ITEMTRBI_FCP_ALIQ: TBCDField
      DisplayLabel = 'FCP%'
      FieldName = 'TRBI_FCP_ALIQ'
      Origin = 'TRBI_FCP_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_GRUPO_TRIB_ITEMTRBI_FCP_ST_ALIQ: TBCDField
      DisplayLabel = 'FCP ST(%)'
      FieldName = 'TRBI_FCP_ST_ALIQ'
      Origin = 'TRBI_FCP_ST_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_GRUPO_TRIB_ITEMTRBI_MSG_FISCAL: TIntegerField
      DisplayLabel = 'Msg'
      FieldName = 'TRBI_MSG_FISCAL'
      Origin = 'TRBI_MSG_FISCAL'
    end
    object fdqryLISTA_GRUPO_TRIB_ITEMNOP_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Natureza Opera'#231#227'o'
      FieldName = 'NOP_DESCRICAO'
      Origin = 'NOP_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_GRUPO_TRIB_ITEMEST_SIGLA: TStringField
      Alignment = taCenter
      DisplayLabel = 'UF'
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      Size = 2
    end
    object fdqryLISTA_GRUPO_TRIB_ITEMMSG_DESCRICAO: TStringField
      DisplayLabel = 'Mensagem'
      FieldName = 'MSG_DESCRICAO'
      Origin = 'MSG_DESCRICAO'
      Size = 2000
    end
    object fdqryLISTA_GRUPO_TRIB_ITEMCST: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CST'
      Origin = 'CST'
      ProviderFlags = []
      ReadOnly = True
      Size = 5
    end
    object fdqryLISTA_GRUPO_TRIB_ITEMTRBI_ICMS_MOD_BC: TIntegerField
      DisplayLabel = 'MOD. BC ICMS'
      FieldName = 'TRBI_ICMS_MOD_BC'
      Origin = 'TRBI_ICMS_MOD_BC'
    end
    object fdqryLISTA_GRUPO_TRIB_ITEMTRBI_ICMS_ST_MOD_BC: TIntegerField
      DisplayLabel = 'MOD. BC ST'
      FieldName = 'TRBI_ICMS_ST_MOD_BC'
      Origin = 'TRBI_ICMS_ST_MOD_BC'
    end
    object fdqryLISTA_GRUPO_TRIB_ITEMTRBI_ICMS_BC_VALOR: TIntegerField
      DisplayLabel = 'Valor BC ICMS'
      FieldName = 'TRBI_ICMS_BC_VALOR'
      Origin = 'TRBI_ICMS_BC_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryLISTA_GRUPO_TRIB_ITEMCSOSN: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CSOSN'
      Origin = 'CSOSN'
      ProviderFlags = []
      ReadOnly = True
      Size = 5
    end
    object fdqryLISTA_GRUPO_TRIB_ITEMTRBI_COD_BENEF: TStringField
      DisplayLabel = 'C'#243'digo Benefici'#225'rio'
      FieldName = 'TRBI_COD_BENEF'
      Origin = 'TRBI_COD_BENEF'
      Size = 10
    end
    object fdqryLISTA_GRUPO_TRIB_ITEMTRBI_MOT_DESON: TIntegerField
      DisplayLabel = 'Motvo Desonera'#231#227'o'
      FieldName = 'TRBI_MOT_DESON'
      Origin = 'TRBI_MOT_DESON'
    end
    object fdqryLISTA_GRUPO_TRIB_ITEMTRBI_ICMS_MONO: TBCDField
      DisplayLabel = 'ICMS Monof'#225'sico(R$)'
      FieldName = 'TRBI_ICMS_MONO'
      Origin = 'TRBI_ICMS_MONO'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_GRUPO_TRIB_ITEMTRBI_ICMS_MONO_RETEN: TBCDField
      DisplayLabel = 'ICMS Mono Reten'#231#227'o(R$)'
      FieldName = 'TRBI_ICMS_MONO_RETEN'
      Origin = 'TRBI_ICMS_MONO_RETEN'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_GRUPO_TRIB_ITEMTRBI_ICMS_RED_MONO: TBCDField
      DisplayLabel = 'Red. ICMS Mono'
      FieldName = 'TRBI_ICMS_RED_MONO'
      Origin = 'TRBI_ICMS_RED_MONO'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_GRUPO_TRIB_ITEMTRBI_ICMS_MOT_RED_MONO: TStringField
      DisplayLabel = 'Motivo Redu'#231#227'o ICMS Monof'#225'sico'
      FieldName = 'TRBI_ICMS_MOT_RED_MONO'
      Origin = 'TRBI_ICMS_MOT_RED_MONO'
      Size = 1
    end
    object fdqryLISTA_GRUPO_TRIB_ITEMTRBI_ICMS_MONO_RET: TBCDField
      DisplayLabel = 'ICMS Mono Retido Ant.'
      FieldName = 'TRBI_ICMS_MONO_RET'
      Origin = 'TRBI_ICMS_MONO_RET'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_GRUPO_TRIB_ITEMTRBI_MONO_DIF_ALIQ: TBCDField
      DisplayLabel = 'Dif. ICMS Monof'#225'sico'
      FieldName = 'TRBI_MONO_DIF_ALIQ'
      Origin = 'TRBI_MONO_DIF_ALIQ'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_GRUPO_TRIB_ITEMTRBI_DIF_ALIQ: TBCDField
      DisplayLabel = 'Diferimento (%)'
      FieldName = 'TRBI_DIF_ALIQ'
      Origin = 'TRBI_DIF_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_GRUPO_TRIB_ITEMTRBI_AJUSTE_FISCAL: TIntegerField
      DisplayLabel = 'Ajuste Fiscal C195/ C197'
      FieldName = 'TRBI_AJUSTE_FISCAL'
      Origin = 'TRBI_AJUSTE_FISCAL'
    end
    object fdqryLISTA_GRUPO_TRIB_ITEMTRBI_ULTIMA_ALTERACAO: TSQLTimeStampField
      DisplayLabel = #218'ltima altera'#231#227'o'
      FieldName = 'TRBI_ULTIMA_ALTERACAO'
      Origin = 'TRBI_ULTIMA_ALTERACAO'
    end
    object fdqryLISTA_GRUPO_TRIB_ITEMTRBI_ALIQ_AJUSTE: TBCDField
      DisplayLabel = 'Al'#237'q. Ajuste C195 / C197'
      FieldName = 'TRBI_ALIQ_AJUSTE'
      Origin = 'TRBI_ALIQ_AJUSTE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_GRUPO_TRIB_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_GRUPO_TRIB_ITEM
    Left = 72
    Top = 264
  end
  object dsTB_GRUPO_TRIB_ITEM: TDataSource
    DataSet = fdqryTB_GRUPO_TRIB_ITEM
    Left = 241
    Top = 264
  end
  object fdqryLISTA_GRUPO_TRIBUTACAO: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsGrupoTributacao
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_grupo_tributacao.*'
      'from tb_grupo_tributacao'
      'where '
      '   ('
      '      (tb_grupo_tributacao.trb_id > 0)'
      '   )'
      'order by tb_grupo_tributacao.trb_descricao')
    Left = 244
    Top = 88
    object fdqryLISTA_GRUPO_TRIBUTACAOTRB_EMPRESA: TIntegerField
      FieldName = 'TRB_EMPRESA'
      Origin = 'TRB_EMPRESA'
      Required = True
    end
    object fdqryLISTA_GRUPO_TRIBUTACAOTRB_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'TRB_ID'
      Origin = 'TRB_ID'
      Required = True
    end
    object fdqryLISTA_GRUPO_TRIBUTACAOTRB_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'TRB_DESCRICAO'
      Origin = 'TRB_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_GRUPO_TRIBUTACAOTRB_PIS_CST_SAI: TStringField
      DisplayLabel = 'PIS CST Sa'#237'da'
      FieldName = 'TRB_PIS_CST_SAI'
      Origin = 'TRB_PIS_CST_SAI'
      Size = 2
    end
    object fdqryLISTA_GRUPO_TRIBUTACAOTRB_PIS_ALIQ_SAI: TBCDField
      DisplayLabel = 'PIS A'#237'q. Sa'#237'da'
      FieldName = 'TRB_PIS_ALIQ_SAI'
      Origin = 'TRB_PIS_ALIQ_SAI'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_GRUPO_TRIBUTACAOTRB_PIS_NAT: TStringField
      DisplayLabel = 'Nat. PIS'
      FieldName = 'TRB_PIS_NAT'
      Origin = 'TRB_PIS_NAT'
      Size = 3
    end
    object fdqryLISTA_GRUPO_TRIBUTACAOTRB_PIS_CST_ENT: TStringField
      DisplayLabel = 'PIS Cst Entrada'
      FieldName = 'TRB_PIS_CST_ENT'
      Origin = 'TRB_PIS_CST_ENT'
      Size = 2
    end
    object fdqryLISTA_GRUPO_TRIBUTACAOTRB_PIS_ALIQ_ENT: TBCDField
      DisplayLabel = 'Pis Aliq. Entrada'
      FieldName = 'TRB_PIS_ALIQ_ENT'
      Origin = 'TRB_PIS_ALIQ_ENT'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_GRUPO_TRIBUTACAOTRB_COFINS_CST_SAI: TStringField
      DisplayLabel = 'Cofins CST Sa'#237'da'
      FieldName = 'TRB_COFINS_CST_SAI'
      Origin = 'TRB_COFINS_CST_SAI'
      Size = 2
    end
    object fdqryLISTA_GRUPO_TRIBUTACAOTRB_COFINS_ALIQ_SAI: TBCDField
      DisplayLabel = 'Cofins Al'#237'q. Sa'#237'da'
      FieldName = 'TRB_COFINS_ALIQ_SAI'
      Origin = 'TRB_COFINS_ALIQ_SAI'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_GRUPO_TRIBUTACAOTRB_COFINS_NAT: TStringField
      DisplayLabel = 'Cofins Nat. Cofins'
      FieldName = 'TRB_COFINS_NAT'
      Origin = 'TRB_COFINS_NAT'
      Size = 3
    end
    object fdqryLISTA_GRUPO_TRIBUTACAOTRB_COFINS_CST_ENT: TStringField
      DisplayLabel = 'Cofins CST Entrada'
      FieldName = 'TRB_COFINS_CST_ENT'
      Origin = 'TRB_COFINS_CST_ENT'
      Size = 2
    end
    object fdqryLISTA_GRUPO_TRIBUTACAOTRB_COFINS_ALIQ_ENT: TBCDField
      DisplayLabel = 'COFINS Al'#237'q. Entrada '
      FieldName = 'TRB_COFINS_ALIQ_ENT'
      Origin = 'TRB_COFINS_ALIQ_ENT'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_GRUPO_TRIBUTACAOTRB_IPI_CST_ENT: TStringField
      DisplayLabel = 'IPI CST Entrada'
      FieldName = 'TRB_IPI_CST_ENT'
      Origin = 'TRB_IPI_CST_ENT'
      Size = 2
    end
    object fdqryLISTA_GRUPO_TRIBUTACAOTRB_IPI_ALIQ_ENT: TBCDField
      DisplayLabel = 'IPI Aliq. Entrada'
      FieldName = 'TRB_IPI_ALIQ_ENT'
      Origin = 'TRB_IPI_ALIQ_ENT'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_GRUPO_TRIBUTACAOTRB_IPI_CST_SAI: TStringField
      DisplayLabel = 'IPI CST Sa'#237'da'
      FieldName = 'TRB_IPI_CST_SAI'
      Origin = 'TRB_IPI_CST_SAI'
      Size = 2
    end
    object fdqryLISTA_GRUPO_TRIBUTACAOTRB_IPI_ALIQ_SAI: TBCDField
      DisplayLabel = 'IPI Al'#237'q. Sa'#237'da'
      FieldName = 'TRB_IPI_ALIQ_SAI'
      Origin = 'TRB_IPI_ALIQ_SAI'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_GRUPO_TRIBUTACAOTRB_IPI_ENQ: TStringField
      DisplayLabel = 'IPI Enq.'
      FieldName = 'TRB_IPI_ENQ'
      Origin = 'TRB_IPI_ENQ'
      Size = 3
    end
    object fdqryLISTA_GRUPO_TRIBUTACAOTRB_ULTIMA_ALTERACAO: TSQLTimeStampField
      DisplayLabel = #218'ltima altera'#231#227'o'
      FieldName = 'TRB_ULTIMA_ALTERACAO'
      Origin = 'TRB_ULTIMA_ALTERACAO'
    end
    object fdqryLISTA_GRUPO_TRIBUTACAOTRB_NCM: TStringField
      DisplayLabel = 'NCM'
      FieldName = 'TRB_NCM'
      Origin = 'TRB_NCM'
      Size = 10
    end
  end
  object dsLISTA_GRUPO_TRIBUTACAO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_GRUPO_TRIBUTACAO
    Left = 244
    Top = 144
  end
end
