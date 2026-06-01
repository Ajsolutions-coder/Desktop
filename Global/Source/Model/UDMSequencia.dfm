object DMSequencia: TDMSequencia
  Height = 649
  Width = 734
  object fdtrnsSeq: TFDTransaction
    Options.Isolation = xiReadCommitted
    Connection = DMBase.fdconBase
    Left = 64
    Top = 32
  end
  object fdqryLISTA_SEQ: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSeq
    SQL.Strings = (
      'select '
      '    coalesce(tb_sequencial.seq_empresa, 0) as seq_empresa,'
      '    tb_sequencial.seq_tabela,'
      '    tb_sequencial.seq_sequencial,'
      
        '    coalesce(tb_empresa.emp_fantasia, '#39' TODAS EMPRESAS'#39') as emp_' +
        'fantasia'
      'from tb_sequencial'
      
        '   left outer join tb_empresa on (tb_sequencial.seq_empresa = tb' +
        '_empresa.emp_id)'
      'order by 1, 2')
    Left = 152
    Top = 33
    object fdqryLISTA_SEQSEQ_EMPRESA: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Emp'
      FieldName = 'SEQ_EMPRESA'
      Origin = 'SEQ_EMPRESA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_SEQSEQ_TABELA: TStringField
      DisplayLabel = 'Nome Tabela'
      FieldName = 'SEQ_TABELA'
      Origin = 'SEQ_TABELA'
      Required = True
      Size = 40
    end
    object fdqryLISTA_SEQSEQ_SEQUENCIAL: TIntegerField
      DisplayLabel = #218'lt. ID'
      FieldName = 'SEQ_SEQUENCIAL'
      Origin = 'SEQ_SEQUENCIAL'
    end
    object fdqryLISTA_SEQEMP_FANTASIA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Empresa'
      FieldName = 'EMP_FANTASIA'
      Origin = 'EMP_FANTASIA'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dsLISTA_SEQ: TDataSource
    DataSet = fdqryLISTA_SEQ
    Left = 152
    Top = 88
  end
  object dsLISTA_NOTA_FISCAL_NUMERO: TDataSource
    DataSet = fdqryLISTA_NOTA_FISCAL_NUMERO
    Left = 432
    Top = 115
  end
  object fdqryLISTA_NOTA_FISCAL_NUMERO: TFDQuery
    FieldOptions.UpdatePersistent = True
    IndexFieldNames = 
      'NFN_SERIE;NFN_NUMERO;NFN_NOTA_FISCAL;NFN_MODELO;NFN_EMPRESA;NFN_' +
      'AMBIENTE'
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSeq
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_numero.nfn_empresa,'
      '    tb_nota_fiscal_numero.nfn_nota_fiscal,'
      '    tb_nota_fiscal_numero.nfn_modelo,'
      '    tb_nota_fiscal_numero.nfn_serie,'
      '    tb_nota_fiscal_numero.nfn_numero,'
      '    tb_nota_fiscal_numero.nfn_ambiente'
      'from tb_nota_fiscal_numero'
      'where'
      '  (tb_nota_fiscal_numero.nfn_empresa = :nfn_empresa)'
      '')
    Left = 431
    Top = 51
    ParamData = <
      item
        Name = 'NFN_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_NOTA_FISCAL_NUMERONFN_EMPRESA: TIntegerField
      FieldName = 'NFN_EMPRESA'
      Origin = 'NFN_EMPRESA'
      Required = True
    end
    object fdqryLISTA_NOTA_FISCAL_NUMERONFN_NOTA_FISCAL: TIntegerField
      DisplayLabel = 'Nota Fiscal'
      FieldName = 'NFN_NOTA_FISCAL'
      Origin = 'NFN_NOTA_FISCAL'
      Required = True
    end
    object fdqryLISTA_NOTA_FISCAL_NUMERONFN_MODELO: TStringField
      DisplayLabel = 'Modelo'
      FieldName = 'NFN_MODELO'
      Origin = 'NFN_MODELO'
      Required = True
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_NUMERONFN_SERIE: TIntegerField
      DisplayLabel = 'S'#233'rie'
      FieldName = 'NFN_SERIE'
      Origin = 'NFN_SERIE'
      Required = True
    end
    object fdqryLISTA_NOTA_FISCAL_NUMERONFN_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'NFN_NUMERO'
      Origin = 'NFN_NUMERO'
      Required = True
    end
    object fdqryLISTA_NOTA_FISCAL_NUMERONFN_AMBIENTE: TIntegerField
      DisplayLabel = 'Ambiente'
      FieldName = 'NFN_AMBIENTE'
      Origin = 'NFN_AMBIENTE'
    end
  end
  object fdqryLISTA_CONHEC_TRANSP_NUM: TFDQuery
    FieldOptions.UpdatePersistent = True
    IndexFieldNames = 
      'CTN_AMBIENTE;CTN_CONHEC_TRANSP;CTN_EMPRESA;CTN_MODELO;CTN_NUMERO' +
      ';CTN_SERIE'
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSeq
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_conhec_transp_numero.ctn_empresa,'
      '    tb_conhec_transp_numero.ctn_nota_fiscal,'
      '    tb_conhec_transp_numero.ctn_modelo,'
      '    tb_conhec_transp_numero.ctn_serie,'
      '    tb_conhec_transp_numero.ctn_numero,'
      '    tb_conhec_transp_numero.ctn_ambiente'
      'from tb_conhec_transp_numero'
      'where'
      '('
      '  (tb_conhec_transp_numero.ctn_empresa = :ctn_empresa) '
      ')')
    Left = 446
    Top = 240
    ParamData = <
      item
        Name = 'CTN_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_CONHEC_TRANSP_NUMCTN_EMPRESA: TIntegerField
      FieldName = 'CTN_EMPRESA'
      Origin = 'CTN_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONHEC_TRANSP_NUMCTN_MODELO: TStringField
      DisplayLabel = 'Modelo'
      FieldName = 'CTN_MODELO'
      Origin = 'CTN_MODELO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 2
    end
    object fdqryLISTA_CONHEC_TRANSP_NUMCTN_SERIE: TIntegerField
      DisplayLabel = 'S'#233'rie'
      FieldName = 'CTN_SERIE'
      Origin = 'CTN_SERIE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONHEC_TRANSP_NUMCTN_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'CTN_NUMERO'
      Origin = 'CTN_NUMERO'
      Required = True
    end
    object fdqryLISTA_CONHEC_TRANSP_NUMCTN_AMBIENTE: TIntegerField
      DisplayLabel = 'Ambiente'
      FieldName = 'CTN_AMBIENTE'
      Origin = 'CTN_AMBIENTE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object fdqryLISTA_CONHEC_TRANSP_NUMCTN_NOTA_FISCAL: TIntegerField
      DisplayLabel = 'Conhecimento'
      FieldName = 'CTN_NOTA_FISCAL'
      Origin = 'CTN_NOTA_FISCAL'
    end
  end
  object dsLISTA_CONHEC_TRANSP_NUM: TDataSource
    DataSet = fdqryLISTA_CONHEC_TRANSP_NUM
    Left = 446
    Top = 288
  end
  object fdqryLISTA_MANIFESTO_ELETRONICO_NUM: TFDQuery
    FieldOptions.UpdatePersistent = True
    IndexFieldNames = 
      'MEN_AMBIENTE;MEN_EMPRESA;MEN_MANIFESTO;MEN_MODELO;MEN_NUMERO;MEN' +
      '_SERIE'
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSeq
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_manifesto_eletronico_num.men_empresa,'
      '    tb_manifesto_eletronico_num.men_manifesto,'
      '    tb_manifesto_eletronico_num.men_modelo,'
      '    tb_manifesto_eletronico_num.men_serie,'
      '    tb_manifesto_eletronico_num.men_numero,'
      '    tb_manifesto_eletronico_num.men_ambiente'
      'from tb_manifesto_eletronico_num'
      'where'
      '  (tb_manifesto_eletronico_num.men_empresa = :men_empresa)')
    Left = 446
    Top = 363
    ParamData = <
      item
        Name = 'MEN_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_MANIFESTO_ELETRONICO_NUMMEN_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'MEN_EMPRESA'
      Origin = 'MEN_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MANIFESTO_ELETRONICO_NUMMEN_MANIFESTO: TIntegerField
      DisplayLabel = 'Manifesto'
      FieldName = 'MEN_MANIFESTO'
      Origin = 'MEN_MANIFESTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object fdqryLISTA_MANIFESTO_ELETRONICO_NUMMEN_MODELO: TStringField
      DisplayLabel = 'Modelo'
      FieldName = 'MEN_MODELO'
      Origin = 'MEN_MODELO'
      Required = True
      Size = 2
    end
    object fdqryLISTA_MANIFESTO_ELETRONICO_NUMMEN_SERIE: TIntegerField
      DisplayLabel = 'S'#233'rie'
      FieldName = 'MEN_SERIE'
      Origin = 'MEN_SERIE'
      Required = True
    end
    object fdqryLISTA_MANIFESTO_ELETRONICO_NUMMEN_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'MEN_NUMERO'
      Origin = 'MEN_NUMERO'
      Required = True
    end
    object fdqryLISTA_MANIFESTO_ELETRONICO_NUMMEN_AMBIENTE: TIntegerField
      DisplayLabel = 'Ambiente'
      FieldName = 'MEN_AMBIENTE'
      Origin = 'MEN_AMBIENTE'
    end
  end
  object dsLISTA_MANIFESTO_ELETRONICO_NUM: TDataSource
    DataSet = fdqryLISTA_MANIFESTO_ELETRONICO_NUM
    Left = 446
    Top = 419
  end
  object dsLISTA_NOTA_SERVICO_NUM: TDataSource
    DataSet = fdqryLISTA_NOTA_SERVICO_NUM
    Left = 152
    Top = 315
  end
  object fdqryLISTA_NOTA_SERVICO_NUM: TFDQuery
    FieldOptions.UpdatePersistent = True
    IndexFieldNames = 'NSN_AMBIENTE;NSN_EMPRESA;NSN_NOTA_SERVICO;NSN_NUMERO;NSN_SERIE'
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSeq
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    *'
      'from tb_nota_servico_num'
      'where '
      '   ('
      '      (tb_nota_servico_num.nsn_empresa = :nsn_empresa)'
      '   )')
    Left = 151
    Top = 259
    ParamData = <
      item
        Name = 'NSN_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_NOTA_SERVICO_NUMNSN_EMPRESA: TIntegerField
      FieldName = 'NSN_EMPRESA'
      Origin = 'NSN_EMPRESA'
      Required = True
    end
    object fdqryLISTA_NOTA_SERVICO_NUMNSN_NOTA_SERVICO: TIntegerField
      DisplayLabel = 'Nota Fiscal'
      FieldName = 'NSN_NOTA_SERVICO'
      Origin = 'NSN_NOTA_SERVICO'
    end
    object fdqryLISTA_NOTA_SERVICO_NUMNSN_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'NSN_NUMERO'
      Origin = 'NSN_NUMERO'
    end
    object fdqryLISTA_NOTA_SERVICO_NUMNSN_AMBIENTE: TIntegerField
      DisplayLabel = 'Ambiente'
      FieldName = 'NSN_AMBIENTE'
      Origin = 'NSN_AMBIENTE'
    end
    object fdqryLISTA_NOTA_SERVICO_NUMNSN_SERIE: TStringField
      DisplayLabel = 'S'#233'rie'
      FieldName = 'NSN_SERIE'
      Origin = 'NSN_SERIE'
      Size = 10
    end
  end
end
